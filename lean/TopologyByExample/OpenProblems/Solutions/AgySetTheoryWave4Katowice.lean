/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Cardinals.GchConsistency
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Uniform Katowice Clopen-Counting and Knaster Property `(K)` Consistency Results

This module formalizes four genuine consistency resolutions (half-awards):

1. `TBE-OP-0070` (`UniformKatowiceProblem`, `consistent_not` under CH, paired with
   `TopologyByExample.Forcing.chIndependentOfZFC`): we prove in ZFC that for every infinite type
   `κ`, the compact space `U(κ)` of uniform ultrafilters on `κ` has exactly `2 ^ #κ` clopen sets
   (upper bound from compactness and finite-union closure of the standard clopen basis; lower
   bound by partitioning `κ` into `#κ` pieces of size `#κ` and extending the co-small filter on
   each piece). Since `ℕ* ≃ₜ U(ℕ)`, CH yields `2^{ℵ₀} = ℵ₁ < 2^{ℵ₁} ≤ 2^{#κ}` for every
   uncountable `κ`, refuting `ℕ* ≃ₜ U(κ)`.
2. `TBE-OP-0103` (`DistinctUniformUltrafilterSpacesHomeomorphic`, `consistent_not` under GCH,
   paired with `TopologyByExample.Cardinals.gchConsistentWithZFC`): under GCH, `κ ↦ 2 ^ κ` is
   strictly increasing on infinite cardinals, so `U(κ) ≃ₜ U(μ)` implies `#κ = #μ`.
3. `TBE-OP-0355` (`ProductiveCCCImpliesPropertyK`, `consistent` under `MA(ℵ₁)`, paired with
   `TopologyByExample.Forcing.martinAxiomAleph1IndependentOfZFC`): Kunen's theorem that `MA(ℵ₁)`
   implies every ccc forcing poset satisfies Knaster's property `K₂` (`HasPropertyK`).
4. `TBE-OP-0524` (`PropertyKImpliesTwoPowAlephZeroEqTwoPowAlephOne`, `consistent` under
   `SuslinLine.ExistsBinarySouslinTree`, paired with
   `TopologyByExample.Forcing.binarySouslinTreeIndependentOfZFC`): a binary `ω₁`-Suslin tree
   under the prefix extension order is ccc (every forcing antichain is a tree antichain) yet
   fails Knaster's property `K₂` (every pairwise compatible subset is a chain, hence countable).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave4Katowice

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.BetaNatAndUltrafilters
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-! ### 1. Cardinality of the clopen algebra of `U(κ)` (TBE-OP-0070, TBE-OP-0103) -/

/-- The subspace `U(κ)` of uniform ultrafilters on `κ`. -/
abbrev UniformU (κ : Type) : Type :=
  {U : Ultrafilter κ // ∀ A : Set κ, A ∈ U → #A = #κ}

private theorem isClosed_uniformU_set (κ : Type) :
    IsClosed {U : Ultrafilter κ | ∀ A : Set κ, A ∈ U → #A = #κ} := by
  rw [← isOpen_compl_iff]
  rw [isOpen_iff_forall_mem_open]
  intro U hU
  simp only [mem_compl_iff, mem_ofPred_eq, not_forall] at hU
  obtain ⟨A, hAU, hAne⟩ := hU
  refine ⟨{V : Ultrafilter κ | A ∈ V}, ?_, ultrafilter_isOpen_basic A, hAU⟩
  intro V hAV hVunif
  exact hAne (hVunif A hAV)

private theorem exists_mem_finset_of_biUnion_mem {α ι : Type*} {U : Ultrafilter α}
    (t : Finset ι) (A : ι → Set α) (hmem : (⋃ u ∈ t, A u) ∈ U) :
    ∃ u ∈ t, A u ∈ U := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty] at hmem
    exact (U.empty_notMem hmem).elim
  | @insert u s hus ih =>
    rw [Finset.set_biUnion_insert] at hmem
    rcases Ultrafilter.union_mem_iff.mp hmem with hu | hs
    · exact ⟨u, Finset.mem_insert_self u s, hu⟩
    · obtain ⟨w, hws, hw⟩ := ih hs
      exact ⟨w, Finset.mem_insert_of_mem hws, hw⟩

/-- For every infinite type `κ`, the uniform ultrafilter space `U(κ)` has exactly `2 ^ #κ`
clopen subsets. -/
theorem card_clopen_uniformU (κ : Type) [Infinite κ] :
    #{C : Set (UniformU κ) | IsClopen C} = (2 : Cardinal.{0}) ^ #κ := by
  classical
  have hcompU : CompactSpace (UniformU κ) :=
    isCompact_iff_compactSpace.mp (isClosed_uniformU_set κ).isCompact
  let clopenOf : Set κ → Set (UniformU κ) := fun A =>
    Subtype.val ⁻¹' {U : Ultrafilter κ | A ∈ U}
  have hclopenOf : ∀ A : Set κ, IsClopen (clopenOf A) := fun A =>
    ⟨(ultrafilter_isClosed_basic A).preimage continuous_subtypeVal,
      (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal⟩
  refine le_antisymm ?_ ?_
  · -- Upper bound: compactness and finite-union closure of `{clopenOf A}` make `clopenOf`
    -- surject onto all clopen subsets of `U(κ)`.
    have hsurj : ∀ C : Set (UniformU κ), IsClopen C → ∃ A : Set κ, clopenOf A = C := by
      intro C hC
      have hCcomp : IsCompact C := hC.1.isCompact
      have hcov : ∀ u : C, ∃ A : Set κ, u.val ∈ clopenOf A ∧ clopenOf A ⊆ C := by
        intro u
        have hopen : IsOpen C := hC.2
        obtain ⟨W, hWo, hWC⟩ := isOpen_induced_iff.mp hopen
        have huW : u.val.val ∈ W := by
          have : u.val ∈ Subtype.val ⁻¹' W := by rw [hWC]; exact u.property
          exact this
        obtain ⟨_, ⟨A, rfl⟩, huA, hAW⟩ :=
          ultrafilterBasis_is_basis.exists_subset_of_mem_open huW hWo
        refine ⟨A, huA, fun v hv => ?_⟩
        rw [← hWC]
        exact hAW hv
      choose A huA hAC using hcov
      obtain ⟨t, ht⟩ := hCcomp.elim_finite_subcover (fun u : C => clopenOf (A u))
        (fun u => (hclopenOf (A u)).2) (fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, huA ⟨x, hx⟩⟩)
      refine ⟨⋃ u ∈ t, A u, ?_⟩
      ext v
      constructor
      · intro hv
        obtain ⟨u, _, hvu⟩ := exists_mem_finset_of_biUnion_mem t A hv
        exact hAC u hvu
      · intro hv
        obtain ⟨u, hut, hvu⟩ := mem_iUnion₂.mp (ht hv)
        exact Filter.mem_of_superset hvu (subset_biUnion_of_mem hut)
    let f : Set κ → {C : Set (UniformU κ) // IsClopen C} := fun A => ⟨clopenOf A, hclopenOf A⟩
    have hf_surj : Function.Surjective f := by
      rintro ⟨C, hC⟩
      obtain ⟨A, hA⟩ := hsurj C hC
      exact ⟨A, Subtype.ext hA⟩
    calc #{C : Set (UniformU κ) | IsClopen C}
        ≤ #(Set κ) := Cardinal.mk_le_of_surjective hf_surj
      _ = (2 : Cardinal.{0}) ^ #κ := Cardinal.mk_set
  · -- Lower bound: partition `κ` into `#κ` pairwise disjoint sets `P i` of size `#κ`.
    have hinfκ : ℵ₀ ≤ #κ := Cardinal.aleph0_le_mk κ
    have hprod : #(κ × κ) = #κ := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mul_eq_self hinfκ]
    obtain ⟨e⟩ := Cardinal.eq.mp hprod.symm
    let P : κ → Set κ := fun i => e.symm '' ({i} ×ˢ univ)
    have hPcard : ∀ i : κ, #(P i) = #κ := by
      intro i
      have hinj : Function.Injective (fun j : κ => e.symm (i, j)) :=
        fun j₁ j₂ h => (Prod.mk.inj (e.symm.injective h)).2
      have hEq : P i = range (fun j : κ => e.symm (i, j)) := by
        ext x
        simp only [P, mem_image, mem_prod, mem_singleton_iff, mem_univ, and_true, mem_range]
        constructor
        · rintro ⟨⟨_, j⟩, rfl, rfl⟩; exact ⟨j, rfl⟩
        · rintro ⟨j, rfl⟩; exact ⟨(i, j), rfl, rfl⟩
      rw [hEq, Cardinal.mk_range_eq _ hinj]
    have hPdisj : ∀ i j : κ, i ≠ j → Disjoint (P i) (P j) := by
      intro i j hij
      rw [disjoint_left]
      rintro _ ⟨⟨_, a⟩, ⟨rfl, _⟩, rfl⟩ ⟨⟨_, b⟩, ⟨rfl, _⟩, h⟩
      exact hij (Prod.mk.inj (e.symm.injective h)).1.symm
    let g : Set κ → {C : Set (UniformU κ) // IsClopen C} := fun S =>
      ⟨clopenOf (⋃ i ∈ S, P i), hclopenOf _⟩
    have hg_inj : Function.Injective g := by
      intro S₁ S₂ hEq
      by_contra hne
      have hdiff : (∃ i, i ∈ S₁ ∧ i ∉ S₂) ∨ (∃ i, i ∈ S₂ ∧ i ∉ S₁) := by
        by_contra h
        push Not at h
        exact hne (Set.ext fun i => ⟨h.1 i, h.2 i⟩)
      suffices hsep : ∀ T₁ T₂ : Set κ, (∃ i, i ∈ T₁ ∧ i ∉ T₂) →
          clopenOf (⋃ i ∈ T₁, P i) ≠ clopenOf (⋃ i ∈ T₂, P i) by
        rcases hdiff with h1 | h2
        · exact hsep S₁ S₂ h1 (congrArg Subtype.val hEq)
        · exact hsep S₂ S₁ h2 (congrArg Subtype.val hEq.symm)
      rintro T₁ T₂ ⟨i, hi1, hi2⟩ hclEq
      -- Build the proper filter `{B | #(P i \ B) < #κ}` and extend it to a uniform ultrafilter.
      let ℱ : Filter κ :=
        { sets := {B : Set κ | #(P i \ B : Set κ) < #κ}
          univ_sets := by
            simp only [mem_ofPred_eq, sdiff_univ, Cardinal.mk_eq_zero]
            exact Cardinal.aleph0_pos.trans_le hinfκ
          sets_of_superset := fun hB hBC =>
            lt_of_le_of_lt (Cardinal.mk_le_mk_of_subset (sdiff_subset_sdiff_right hBC)) hB
          inter_sets := fun {B C} hB hC => by
            have hsub : P i \ (B ∩ C) ⊆ (P i \ B) ∪ (P i \ C) := by
              intro x hx
              simp only [Set.mem_sdiff, mem_inter_iff, mem_union] at hx ⊢
              tauto
            calc #(P i \ (B ∩ C) : Set κ)
                ≤ #((P i \ B) ∪ (P i \ C) : Set κ) := Cardinal.mk_le_mk_of_subset hsub
              _ ≤ #(P i \ B : Set κ) + #(P i \ C : Set κ) := Cardinal.mk_union_le _ _
              _ < #κ := Cardinal.add_lt_of_lt hinfκ hB hC }
      have hneBot : NeBot ℱ := by
        rw [Filter.neBot_iff]
        intro hbot
        have hempty : (∅ : Set κ) ∈ ℱ := by rw [hbot]; trivial
        change #(P i \ ∅ : Set κ) < #κ at hempty
        rw [sdiff_empty, hPcard i] at hempty
        exact lt_irrefl _ hempty
      let U : Ultrafilter κ := Ultrafilter.of ℱ
      have hUle : (U : Filter κ) ≤ ℱ := Ultrafilter.of_le ℱ
      have hUunif : ∀ B : Set κ, B ∈ U → #B = #κ := by
        intro B hBU
        refine le_antisymm (Cardinal.mk_set_le B) ?_
        by_contra hlt
        have hBc : Bᶜ ∈ ℱ := by
          change #(P i \ Bᶜ : Set κ) < #κ
          have hsub : P i \ Bᶜ ⊆ B := fun x hx => not_not.mp hx.2
          exact lt_of_le_of_lt (Cardinal.mk_le_mk_of_subset hsub) (not_le.mp hlt)
        have hBcU : Bᶜ ∈ U := hUle hBc
        exact U.empty_notMem (by simpa using U.inter_mem hBU hBcU)
      let u : UniformU κ := ⟨U, hUunif⟩
      have hu1 : u ∈ clopenOf (⋃ j ∈ T₁, P j) := by
        refine hUle ?_
        change #(P i \ ⋃ j ∈ T₁, P j : Set κ) < #κ
        have hemp : P i \ ⋃ j ∈ T₁, P j = ∅ := by
          ext x
          simp only [Set.mem_sdiff, mem_empty_iff_false, iff_false, not_and, not_not]
          exact fun hx => subset_biUnion_of_mem hi1 hx
        rw [hemp, Cardinal.mk_eq_zero]
        exact Cardinal.aleph0_pos.trans_le hinfκ
      have hu2 : u ∉ clopenOf (⋃ j ∈ T₂, P j) := by
        intro hmem
        have hcompl : (⋃ j ∈ T₂, P j)ᶜ ∈ ℱ := by
          change #(P i \ (⋃ j ∈ T₂, P j)ᶜ : Set κ) < #κ
          have hemp : P i \ (⋃ j ∈ T₂, P j)ᶜ = ∅ := by
            ext x
            simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_iUnion₂, mem_empty_iff_false,
              iff_false, not_and, not_exists]
            intro hxi j hj hxPj
            exact disjoint_left.mp (hPdisj i j (fun h => hi2 (h ▸ hj))) hxi hxPj
          rw [hemp, Cardinal.mk_eq_zero]
          exact Cardinal.aleph0_pos.trans_le hinfκ
        have hint := U.inter_mem hmem (hUle hcompl)
        rw [inter_compl_self] at hint
        exact U.empty_notMem hint
      exact hu2 (hclEq ▸ hu1)
    calc (2 : Cardinal.{0}) ^ #κ
        = #(Set κ) := Cardinal.mk_set.symm
      _ ≤ #{C : Set (UniformU κ) | IsClopen C} := Cardinal.mk_le_of_injective hg_inj

/-- Homeomorphic spaces have the same number of clopen subsets. -/
private theorem card_clopen_congr {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) :
    #{C : Set X | IsClopen C} = #{D : Set Y | IsClopen D} := by
  refine Cardinal.eq.mpr ⟨{
    toFun := fun C => ⟨e.symm ⁻¹' C.val,
      ⟨C.property.1.preimage e.symm.continuous, C.property.2.preimage e.symm.continuous⟩⟩
    invFun := fun D => ⟨e ⁻¹' D.val,
      ⟨D.property.1.preimage e.continuous, D.property.2.preimage e.continuous⟩⟩
    left_inv := fun C => Subtype.ext (by ext x; simp)
    right_inv := fun D => Subtype.ext (by ext y; simp) }⟩

/-- The Stone–Čech remainder `ℕ*` is homeomorphic to `U(ℕ)`. -/
private def betaNatRemainderHomeoUniformNat : BetaNatRemainder ≃ₜ UniformU ℕ :=
  Homeomorph.setCongr
    (s := {U : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter U})
    (t := {U : Ultrafilter ℕ | ∀ A : Set ℕ, A ∈ U → #A = #ℕ}) <| by
    ext U
    change SetTheory.IsFreeUltrafilter U ↔ ∀ A : Set ℕ, A ∈ U → #A = #ℕ
    constructor
    · intro hfree A hAU
      refine le_antisymm (Cardinal.mk_set_le A) ?_
      rw [Cardinal.mk_nat, Cardinal.aleph0_le_mk_iff]
      by_contra hfin
      rw [not_infinite_iff_finite] at hfin
      have hAfin : A.Finite := Set.finite_coe_iff.mp hfin
      have hAc : Aᶜ ∈ U := hfree (by simpa [Filter.mem_cofinite] using hAfin)
      have hint := U.inter_mem hAU hAc
      rw [inter_compl_self] at hint
      exact U.empty_notMem hint
    · intro hunif S hScof
      have hScfin : Sᶜ.Finite := hScof
      by_contra hSnot
      have hScU : Sᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.mpr hSnot
      have hcard := hunif Sᶜ hScU
      rw [Cardinal.mk_nat] at hcard
      exact (Cardinal.lt_aleph0_iff_finite.mpr hScfin.to_subtype).ne hcard

/-- Under CH (`𝔠 = ℵ₁`), `ℕ*` is not homeomorphic to `U(κ)` for any uncountable `κ`
(`TBE-OP-0070`). -/
theorem not_uniformKatowiceProblem_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ UniformKatowiceProblem := by
  rintro ⟨κ, hκunc, ⟨e⟩⟩
  have hκinf : Infinite κ := not_finite_iff_infinite.mp fun hfin => hκunc inferInstance
  have hcl : (2 : Cardinal.{0}) ^ ℵ₀ = (2 : Cardinal.{0}) ^ #κ := by
    have h1 := card_clopen_congr (betaNatRemainderHomeoUniformNat.symm.trans e)
    rw [card_clopen_uniformU ℕ, card_clopen_uniformU κ, Cardinal.mk_nat] at h1
    exact h1
  have hκge : ℵ₁ ≤ #κ := by
    by_contra hlt
    exact hκunc (Cardinal.mk_le_aleph0_iff.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt)))
  have hpow : (2 : Cardinal.{0}) ^ ℵ₁ ≤ (2 : Cardinal.{0}) ^ #κ :=
    Cardinal.power_le_power_left two_ne_zero hκge
  rw [← hcl, Cardinal.two_power_aleph0, hCH] at hpow
  exact (Cardinal.cantor ℵ₁).not_ge hpow

/-- Under GCH, distinct infinite cardinals have non-homeomorphic uniform ultrafilter spaces
(`TBE-OP-0103`). -/
theorem not_distinctUniformUltrafilterSpacesHomeomorphic_of_gch (hGCH : Cardinals.GCH.{0}) :
    ¬ DistinctUniformUltrafilterSpacesHomeomorphic := by
  rintro ⟨κ, μ, hκinf, hμinf, hne, ⟨e⟩⟩
  have hcl : (2 : Cardinal.{0}) ^ #κ = (2 : Cardinal.{0}) ^ #μ := by
    have h := card_clopen_congr e
    rw [card_clopen_uniformU κ, card_clopen_uniformU μ] at h
    exact h
  suffices hlt_contra : ∀ (α β : Type), Infinite α → Infinite β → #α < #β →
      (2 : Cardinal.{0}) ^ #α ≠ (2 : Cardinal.{0}) ^ #β by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact hlt_contra κ μ hκinf hμinf hlt hcl
    · exact hlt_contra μ κ hμinf hκinf hgt hcl.symm
  intro α β hα _ hlt heq
  have hle : Order.succ #α ≤ #β := Order.succ_le_of_lt hlt
  have hlt2 : (2 : Cardinal.{0}) ^ #α < (2 : Cardinal.{0}) ^ #β := by
    rw [hGCH #α (Cardinal.aleph0_le_mk α)]
    exact lt_of_le_of_lt hle (Cardinal.cantor #β)
  exact hlt2.ne heq

/-! ### 2. `MA(ℵ₁)` implies Knaster's property `(K)` for every ccc poset (TBE-OP-0355) -/

/-- Kunen's theorem: under `MA(ℵ₁)`, every ccc forcing poset satisfies Knaster's property `K₂`. -/
theorem hasPropertyK_of_maAlephOne (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    (P : Type) [Preorder P] (hccc : SetTheory.CCC P) : HasPropertyK P := by
  classical
  intro X hXunc
  -- Extract an injective `ω₁`-sequence `x : OmegaOne → P` inside `X`.
  have hXge : ℵ₁ ≤ #X := by
    by_contra hlt
    exact hXunc (Cardinal.le_aleph0_iff_set_countable.mp
      (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt)))
  have hω1card : #TopologyByExample.OmegaOne = ℵ₁ := TopologyByExample.OrdinalCardinalities.omegaOne
  obtain ⟨e⟩ : Nonempty (TopologyByExample.OmegaOne ↪ X) :=
    (Cardinal.le_def _ _).mp (hω1card ▸ hXge)
  let x : TopologyByExample.OmegaOne → P := fun α => (e α).val
  have hxmem : ∀ α, x α ∈ X := fun α => (e α).property
  have hxinj : Function.Injective x := fun α β h => e.injective (Subtype.ext h)
  -- Step 1: Find `p₀ : P` above which every condition is compatible with cofinally many `x β`.
  have hex_good : ∃ p₀ : P, ∀ q : P, p₀ ≤ q → ∀ α : TopologyByExample.OmegaOne,
      ∃ β : TopologyByExample.OmegaOne, α ≤ β ∧ SetTheory.Compatible q (x β) := by
    by_contra hbad
    push Not at hbad
    let W : Set P := {q : P | ∃ α : TopologyByExample.OmegaOne,
      ∀ β : TopologyByExample.OmegaOne, α ≤ β → ¬ SetTheory.Compatible q (x β)}
    have hW_cof : ∀ p : P, ∃ q ∈ W, p ≤ q := fun p => by
      obtain ⟨q, hpq, α, hα⟩ := hbad p
      exact ⟨q, ⟨α, hα⟩, hpq⟩
    -- Take a maximal forcing antichain `A ⊆ W` by Zorn's lemma.
    let AntiW : Set (Set P) := {A | A ⊆ W ∧ SetTheory.IsForcingAntichain A}
    obtain ⟨A, ⟨hAW, hAanti⟩, hAmax⟩ := zorn_subset AntiW fun c hc hchain => by
      refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
      · exact sUnion_subset fun s hs => (hc hs).1
      · rintro p ⟨s, hsc, hps⟩ q ⟨t, htc, hqt⟩ hpq
        rcases hchain.total hsc htc with hst | hts
        · exact (hc htc).2 p (hst hps) q hqt hpq
        · exact (hc hsc).2 p hps q (hts hqt) hpq
    have hAcount : A.Countable := hccc A hAanti
    have hα_of : ∀ q : A, ∃ α : TopologyByExample.OmegaOne,
        ∀ β : TopologyByExample.OmegaOne, α ≤ β → ¬ SetTheory.Compatible q.val (x β) :=
      fun q => hAW q.property
    choose αOf hαOf using hα_of
    -- Find `α* : OmegaOne` strictly above all `αOf q` for `q ∈ A` (using countability of `A`).
    have hbdd : ∃ αstar : TopologyByExample.OmegaOne, ∀ q : A, αOf q ≤ αstar := by
      let S : Set TopologyByExample.OmegaOne := ⋃ q : A, Iic (αOf q)
      have hScount : S.Countable := by
        have : Countable A := hAcount.to_subtype
        exact countable_iUnion fun q => OmegaOne.countable_Iic (αOf q)
      have hS_ne_univ : S ≠ univ := by
        intro huniv
        have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
          rw [← Cardinal.mk_univ, ← huniv]
          exact Cardinal.le_aleph0_iff_set_countable.mpr hScount
        rw [hω1card] at hle
        exact Cardinal.aleph0_lt_aleph_one.not_ge hle
      obtain ⟨αstar, hαnot⟩ : ∃ αstar : TopologyByExample.OmegaOne, αstar ∉ S := by
        by_contra h
        push Not at h
        exact hS_ne_univ (eq_univ_iff_forall.mpr h)
      refine ⟨αstar, fun q => ?_⟩
      by_contra hnot
      exact hαnot (mem_iUnion.mpr ⟨q, le_of_lt (not_le.mp hnot)⟩)
    obtain ⟨αstar, hαstar⟩ := hbdd
    obtain ⟨w, hwW, hxw⟩ := hW_cof (x αstar)
    -- By maximality of `A`, `w` must be compatible with some `q ∈ A`.
    have hcompat : ∃ q ∈ A, SetTheory.Compatible w q := by
      by_contra hno
      push Not at hno
      have hwin : insert w A ∈ AntiW := by
        refine ⟨insert_subset hwW hAW, ?_⟩
        intro a ha b hb hab
        rcases mem_insert_iff.mp ha with rfl | haA <;>
          rcases mem_insert_iff.mp hb with rfl | hbA
        · exact (hab rfl).elim
        · exact hno b hbA
        · rintro ⟨r, hbr, hwr⟩; exact hno a haA ⟨r, hwr, hbr⟩
        · exact hAanti a haA b hbA hab
      have heq : insert w A = A := le_antisymm (hAmax hwin (subset_insert w A)) (subset_insert w A)
      have hwA : w ∈ A := heq ▸ mem_insert w A
      exact hno w hwA ⟨w, le_rfl, le_rfl⟩
    obtain ⟨q, hqA, r, hwr, hqr⟩ := hcompat
    exact hαOf ⟨q, hqA⟩ αstar (hαstar ⟨q, hqA⟩) ⟨r, hqr, hxw.trans hwr⟩
  obtain ⟨p₀, hp₀⟩ := hex_good
  -- Step 2: Apply `MA(ℵ₁)` to the subposet `P' := {p : P // p₀ ≤ p}` with dense sets
  -- `D α := {p : P' | ∃ β ≥ α, x β ≤ p.val}`.
  let P' : Type := {p : P // p₀ ≤ p}
  have hP'ne : Nonempty P' := ⟨⟨p₀, le_rfl⟩⟩
  have hP'ccc : SetTheory.CCC P' := by
    intro A hA
    have himg : SetTheory.IsForcingAntichain (Subtype.val '' A) := by
      rintro _ ⟨a, haA, rfl⟩ _ ⟨b, hbA, rfl⟩ hab ⟨r, har, hbr⟩
      exact hA a haA b hbA (fun h => hab (congrArg Subtype.val h))
        ⟨⟨r, a.property.trans har⟩, har, hbr⟩
    exact ((hccc _ himg).preimage Subtype.val_injective).mono (subset_preimage_image _ _)
  let Dset : TopologyByExample.OmegaOne → Set P' :=
    fun α => {p : P' | ∃ β : TopologyByExample.OmegaOne, α ≤ β ∧ x β ≤ p.val}
  let 𝒟 : Set (Set P') := range Dset
  have h𝒟dense : ∀ d ∈ 𝒟, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨α, rfl⟩
    refine ⟨?_, ?_⟩
    · rintro p q hpq ⟨β, hαβ, hxβ⟩
      exact ⟨β, hαβ, hxβ.trans hpq⟩
    · intro p
      obtain ⟨β, hαβ, r, hpr, hxr⟩ := hp₀ p.val p.property α
      exact ⟨⟨r, p.property.trans hpr⟩, ⟨β, hαβ, hxr⟩, hpr⟩
  have h𝒟card : #𝒟 ≤ ℵ₁ := by
    calc #𝒟 ≤ #TopologyByExample.OmegaOne := Cardinal.mk_range_le
      _ = ℵ₁ := hω1card
  obtain ⟨G, hGfilt, hGmeet⟩ := hMA P' hP'ccc 𝒟 h𝒟dense h𝒟card
  let B : Set P := {y : P | ∃ β : TopologyByExample.OmegaOne, y = x β ∧ ∃ p ∈ G, x β ≤ p.val}
  refine ⟨B, ?_, ?_, ?_⟩
  · rintro _ ⟨β, rfl, _⟩; exact hxmem β
  · -- `B` is uncountable because `{β | x β ∈ B}` is cofinal in `OmegaOne`.
    intro hBcount
    let idx : Set TopologyByExample.OmegaOne := {β | x β ∈ B}
    have hidx_count : idx.Countable := hBcount.preimage hxinj
    have hScount : (⋃ β : idx, Iic β.val).Countable := by
      have : Countable idx := hidx_count.to_subtype
      exact countable_iUnion fun β => OmegaOne.countable_Iic β.val
    have huniv : (⋃ β : idx, Iic β.val) = univ := by
      apply eq_univ_iff_forall.mpr
      intro α
      obtain ⟨p, hpG, β, hαβ, hxp⟩ := hGmeet (Dset α) ⟨α, rfl⟩
      exact mem_iUnion.mpr ⟨⟨β, ⟨β, rfl, p, hpG, hxp⟩⟩, hαβ⟩
    have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
      rw [← Cardinal.mk_univ, ← huniv]
      exact Cardinal.le_aleph0_iff_set_countable.mpr hScount
    rw [hω1card] at hle
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  · -- Any two elements of `B` have a common upper bound via directedness of `G`.
    rintro _ ⟨β₁, rfl, p₁, hp₁G, hx₁p₁⟩ _ ⟨β₂, rfl, p₂, hp₂G, hx₂p₂⟩
    obtain ⟨q, _, hp₁q, hp₂q⟩ := hGfilt.2.1 p₁ hp₁G p₂ hp₂G
    exact ⟨q.val, hx₁p₁.trans hp₁q, hx₂p₂.trans hp₂q⟩

/-- Under `MA(ℵ₁)`, productive ccc vacuously implies Knaster's property `(K)` (`TBE-OP-0355`). -/
theorem productiveCCCImpliesPropertyK_of_maAlephOne (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    ProductiveCCCImpliesPropertyK :=
  fun _ P _ hccc => hasPropertyK_of_maAlephOne hMA P hccc

/-! ### 3. Suslin tree refutes property `(K)` for ccc posets (TBE-OP-0524) -/

/-- Under `ExistsBinarySouslinTree`, a normal binary `ω₁`-Suslin tree under prefix extension is a
ccc poset that fails Knaster's property `K₂`. -/
theorem exists_ccc_not_hasPropertyK_of_binarySouslinTree
    (h : SuslinLine.ExistsBinarySouslinTree) :
    ∃ (P : Type) (_ : Preorder P), SetTheory.CCC P ∧ ¬ HasPropertyK P := by
  classical
  obtain ⟨T⟩ := h
  let po : PartialOrder T.Node :=
    { le := T.Prefix
      lt := fun a b => T.Prefix a b ∧ ¬ T.Prefix b a
      le_refl := T.prefix_refl
      le_trans := fun _ _ _ => T.prefix_trans
      lt_iff_le_not_ge := fun _ _ => Iff.rfl
      le_antisymm := fun s t hst hts => by
        apply Subtype.ext
        funext a
        have hheq : T.height s = T.height t := le_antisymm hst.1 hts.1
        by_cases ha : a < T.height s
        · exact hst.2 a ha
        · rw [T.zero s a (not_lt.mp ha), T.zero t a (hheq ▸ not_lt.mp ha)] }
  have hcomp_iff : ∀ s t : T.Node,
      @SetTheory.Compatible T.Node po.toPreorder s t ↔ T.Prefix s t ∨ T.Prefix t s := by
    intro s t
    constructor
    · rintro ⟨r, hsr, htr⟩
      rcases le_total (T.height s) (T.height t) with hle | hle
      · left
        refine ⟨hle, fun a ha => (hsr.2 a ha).trans (htr.2 a (ha.trans_le hle)).symm⟩
      · right
        refine ⟨hle, fun a ha => (htr.2 a ha).trans (hsr.2 a (ha.trans_le hle)).symm⟩
    · rintro (hst | hts)
      · exact ⟨t, hst, T.prefix_refl t⟩
      · exact ⟨s, T.prefix_refl s, hts⟩
  refine ⟨T.Node, po.toPreorder, ?_, ?_⟩
  · -- Every forcing antichain is a tree antichain, hence countable.
    intro A hA
    refine T.antichains A fun s hs t ht hst hpre => ?_
    exact hA s hs t ht hst ((hcomp_iff s t).mpr (Or.inl hpre))
  · -- `T.Node` is uncountable, yet every pairwise compatible subset is a countable chain.
    intro hK
    have huniv_unc : ¬ (univ : Set T.Node).Countable := by
      intro hc
      obtain ⟨t₀⟩ := (inferInstance : Nonempty T.Node)
      have hsurj : Function.Surjective T.height := by
        intro α
        rcases le_total (T.height t₀) α with hle | hle
        · obtain ⟨x, hx, _⟩ := T.normal t₀ α hle; exact ⟨x, hx⟩
        · obtain ⟨x, hx, _⟩ := T.initial t₀ α hle; exact ⟨x, hx⟩
      have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
        calc #TopologyByExample.OmegaOne ≤ #T.Node := Cardinal.mk_le_of_surjective hsurj
          _ ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)
      rw [TopologyByExample.OrdinalCardinalities.omegaOne] at hle
      exact Cardinal.aleph0_lt_aleph_one.not_ge hle
    obtain ⟨C, -, hCunc, hCcomp⟩ := hK univ huniv_unc
    have hCchain : ∀ s ∈ C, ∀ t ∈ C, T.Prefix s t ∨ T.Prefix t s :=
      fun s hs t ht => (hcomp_iff s t).mp (hCcomp s hs t ht)
    -- Every `x ∈ C` has a strict successor `y ∈ C` above it.
    have hsucc : ∀ x ∈ C, ∃ y ∈ C, T.Prefix x y ∧ T.height x < T.height y := by
      intro x hx
      by_contra hno
      push Not at hno
      have hsub : C ⊆ {z : T.Node | T.height z ≤ T.height x} := by
        intro z hz
        rcases hCchain x hx z hz with hxz | hzx
        · exact hno z hz hxz
        · exact hzx.1
      have hinj : Function.Injective (fun z : C => T.height z.val) := by
        intro a b heq
        have heq' : T.height a.val = T.height b.val := heq
        rcases hCchain a.val a.property b.val b.property with hab | hba
        · exact Subtype.ext (po.le_antisymm a.val b.val hab
            ⟨heq'.ge, fun i hi => (hab.2 i (heq' ▸ hi)).symm⟩)
        · exact Subtype.ext (po.le_antisymm b.val a.val hba
            ⟨heq'.le, fun i hi => (hba.2 i (heq' ▸ hi)).symm⟩).symm
      have : Countable C := countable_univ_iff.mp
        (((OmegaOne.countable_Iic (T.height x)).preimage hinj).mono fun z _ => hsub z.property)
      exact hCunc (countable_coe_iff.mp inferInstance)
    -- Choose the off-chain child of each `x ∈ C`; these form an uncountable antichain.
    have hoff : ∀ x ∈ C, ∃ c : T.Node, T.height c = Order.succ (T.height x) ∧
        T.Prefix x c ∧ ∀ y ∈ C, ¬ T.Prefix c y := by
      intro x hx
      obtain ⟨y, hyC, hxy, hlt⟩ := hsucc x hx
      rcases T.binary y (T.height x) hlt with hneg | hpos
      · refine ⟨T.right x, T.height_right x, T.prefix_right x, fun z hzC hrz => ?_⟩
        have hzval : z.val (T.height x) = 1 := by
          have hh : T.height x < T.height (T.right x) := by
            rw [T.height_right]; exact Order.lt_succ _
          rw [← hrz.2 _ hh, T.right_value]
        rcases hCchain y hyC z hzC with hyz | hzy
        · have := hyz.2 (T.height x) hlt
          rw [hneg, hzval] at this; norm_num at this
        · have hxltz : T.height x < T.height z := by
            have hh : T.height x < T.height (T.right x) := by
              rw [T.height_right]; exact Order.lt_succ _
            exact hh.trans_le hrz.1
          have := hzy.2 (T.height x) hxltz
          rw [hzval, hneg] at this; norm_num at this
      · refine ⟨T.left x, T.height_left x, T.prefix_left x, fun z hzC hlz => ?_⟩
        have hzval : z.val (T.height x) = -1 := by
          have hh : T.height x < T.height (T.left x) := by
            rw [T.height_left]; exact Order.lt_succ _
          rw [← hlz.2 _ hh, T.left_value]
        rcases hCchain y hyC z hzC with hyz | hzy
        · have := hyz.2 (T.height x) hlt
          rw [hpos, hzval] at this; norm_num at this
        · have hxltz : T.height x < T.height z := by
            have hh : T.height x < T.height (T.left x) := by
              rw [T.height_left]; exact Order.lt_succ _
            exact hh.trans_le hlz.1
          have := hzy.2 (T.height x) hxltz
          rw [hzval, hpos] at this; norm_num at this
    choose off hoff_ht hoff_pre hoff_miss using hoff
    let A : Set T.Node := range fun x : C => off x.val x.property
    have hAanti : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ T.Prefix s t := by
      rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne hpre
      rcases hCchain x.val x.property y.val y.property with hxy | hyx
      · have hlt : T.height x.val < T.height y.val := by
          rcases eq_or_lt_of_le hxy.1 with heq | hlt
          · exfalso
            have hxyeq : x = y := Subtype.ext (po.le_antisymm x.val y.val hxy
              ⟨heq.ge, fun a ha => (hxy.2 a (heq ▸ ha)).symm⟩)
            exact hne (by subst hxyeq; rfl)
          · exact hlt
        have hle : T.height (off x.val x.property) ≤ T.height y.val := by
          rw [hoff_ht x.val x.property]; exact Order.succ_le_of_lt hlt
        refine hoff_miss x.val x.property y.val y.property ⟨hle, fun a ha => ?_⟩
        exact (hpre.2 a ha).trans ((hoff_pre y.val y.property).2 a (ha.trans_le hle)).symm
      · have hle : T.height (off y.val y.property) ≤ T.height (off x.val x.property) := by
          rw [hoff_ht y.val y.property, hoff_ht x.val x.property]
          exact Order.succ_le_succ hyx.1
        exact hne (po.le_antisymm (off x.val x.property) (off y.val y.property) hpre
          ⟨hle, fun a ha => (hpre.2 a (ha.trans_le hle)).symm⟩)
    have hoff_inj : Function.Injective (fun x : C => off x.val x.property) := by
      intro x y heq
      have hheq : T.height x.val = T.height y.val := by
        have h1 := congrArg T.height heq
        rw [hoff_ht x.val x.property, hoff_ht y.val y.property] at h1
        exact Order.succ_injective h1
      rcases hCchain x.val x.property y.val y.property with hxy | hyx
      · exact Subtype.ext (po.le_antisymm x.val y.val hxy
          ⟨hheq.ge, fun a ha => (hxy.2 a (hheq ▸ ha)).symm⟩)
      · exact Subtype.ext (po.le_antisymm y.val x.val hyx
          ⟨hheq.le, fun a ha => (hyx.2 a (hheq ▸ ha)).symm⟩).symm
    have : Countable C := countable_univ_iff.mp
      (((T.antichains A hAanti).preimage hoff_inj).mono
        (show univ ⊆ (fun x : C => off x.val x.property) ⁻¹' A from fun x _ => ⟨x, rfl⟩))
    exact hCunc (countable_coe_iff.mp inferInstance)

/-- Under `ExistsBinarySouslinTree`, statement `(K)` fails, so
`PropertyKImpliesTwoPowAlephZeroEqTwoPowAlephOne` holds vacuously (`TBE-OP-0524`). -/
theorem propertyKImpliesTwoPowAlephZeroEqTwoPowAlephOne_of_binarySouslinTree
    (h : SuslinLine.ExistsBinarySouslinTree) :
    PropertyKImpliesTwoPowAlephZeroEqTwoPowAlephOne := by
  intro hK
  obtain ⟨P, _, hccc, hnotK⟩ := exists_ccc_not_hasPropertyK_of_binarySouslinTree h
  exact (hnotK (hK P hccc)).elim

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave4Katowice
