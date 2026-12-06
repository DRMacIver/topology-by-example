/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.ConditionallyCompleteLattice.WithTop
public import Mathlib.Order.WellFounded
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.WithTop
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.WellOrder
public import TopologyByExample.Theorems.WithTopology

/-!
# High-weight and Boolean ZFC compact Hausdorff spaces

This file defines four landmark compact Hausdorff spaces of weight greater than `𝔠` (all with
underlying types in `Type`, using `Set ℝ : Type` of cardinality `2^𝔠 > 𝔠`) and establishes enough
direct properties on each to determine all 28 properties of the Compact Hausdorff spaces study:

1. `TopologyByExample.CantorCubeTwoToC.Space`: the Cantor cube `Set ℝ → Bool` (`2^{2^𝔠}`), a
   non-scattered, zero-dimensional dyadic compactum containing `βℕ` with weight `> 𝔠`.
2. `TopologyByExample.FortTwoToC.Space`: the one-point compactification
   `OnePoint (WithDiscreteTopology (Set ℝ))`, a scattered, hereditarily paracompact Eberlein
   compactum of cardinality and weight `> 𝔠` that fails ccc and first countability.
3. `TopologyByExample.StoneCechUncountable.Space`: the Stone–Čech compactification `Ultrafilter ℝ`
   (`βD(𝔠)`), a non-scattered extremally disconnected compactum containing `βℕ` that fails ccc and
   has weight `> 𝔠`.
4. `TopologyByExample.ClosedOrdinalCPlus.Space`: the closed ordinal space `[0, 𝔠⁺]` realized in
   `Type` as `WithTop CPlus`, a scattered linearly orderable compactum with a nontrivial convergent
   sequence that fails countable tightness, hereditary paracompactness, ccc, cardinality `≤ 𝔠`,
   and weight `≤ 𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function OnePoint

namespace TopologyByExample

/-! ### Cardinal arithmetic helpers -/

/-- `𝔠 < #(Set ℝ)` (in `Type 0`, `#(Set ℝ) = 2^𝔠`). -/
private theorem continuum_lt_mk_set_real : 𝔠 < #(Set ℝ) := by
  rw [Cardinal.mk_set, Cardinal.mk_real]
  exact Cardinal.cantor 𝔠

/-- `¬(#(Set ℝ) ≤ 𝔠)`. -/
private theorem not_mk_set_real_le_continuum : ¬(#(Set ℝ) ≤ 𝔠) :=
  not_le_of_gt continuum_lt_mk_set_real

/-- `Set ℝ` is infinite. -/
private theorem infinite_set_real : Infinite (Set ℝ) := by
  rw [← Cardinal.aleph0_le_mk_iff]
  exact le_of_lt (Cardinal.aleph0_lt_continuum.trans continuum_lt_mk_set_real)

/-- `Set ℝ` is uncountable. -/
private theorem uncountable_set_real : Uncountable (Set ℝ) := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  exact Cardinal.aleph0_lt_continuum.trans continuum_lt_mk_set_real

/-- If `#α ≤ 𝔠` (with `α : Type`), then `#(α × ℕ) ≤ 𝔠`. -/
private theorem mk_prod_nat_le_continuum {α : Type} (hα : #α ≤ 𝔠) : #(α × ℕ) ≤ 𝔠 := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
  calc
    #α * ℵ₀ ≤ 𝔠 * ℵ₀ := mul_le_mul_left hα ℵ₀
    _ = 𝔠 := by rw [mul_comm, Cardinal.aleph0_mul_continuum]

/-- If `#α ≤ 𝔠` (with `α : Type`), then `#(Finset α) ≤ 𝔠`. -/
private theorem mk_finset_le_continuum {α : Type} (hα : #α ≤ 𝔠) : #(Finset α) ≤ 𝔠 := by
  classical
  let φ : Finset α → (ℕ → Option α) := fun F n ↦
    if h : n < F.card then Option.some (F.equivFin.symm ⟨n, h⟩).val else none
  have hφ : Injective φ := by
    intro F₁ F₂ h
    ext a
    constructor
    · intro ha
      let i := F₁.equivFin ⟨a, ha⟩
      have hi := congrFun h i.val
      have hia : (F₁.equivFin.symm i).val = a :=
        congrArg Subtype.val (F₁.equivFin.symm_apply_apply _)
      simp only [φ, i.isLt, dite_true, Fin.eta, hia] at hi
      split_ifs at hi with h2
      have hval : a = (F₂.equivFin.symm ⟨i.val, h2⟩).val := Option.some.inj hi
      rw [hval]
      exact (F₂.equivFin.symm ⟨i.val, h2⟩).property
    · intro ha
      let i := F₂.equivFin ⟨a, ha⟩
      have hi := congrFun h i.val
      have hia : (F₂.equivFin.symm i).val = a :=
        congrArg Subtype.val (F₂.equivFin.symm_apply_apply _)
      simp only [φ, i.isLt, dite_true, Fin.eta, hia] at hi
      split_ifs at hi with h1
      have hval : (F₁.equivFin.symm ⟨i.val, h1⟩).val = a := Option.some.inj hi
      rw [← hval]
      exact (F₁.equivFin.symm ⟨i.val, h1⟩).property
  have hle : #(Finset α) ≤ #(ℕ → Option α) := Cardinal.mk_le_of_injective hφ
  refine hle.trans ?_
  rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_option, Cardinal.lift_id, Cardinal.lift_id]
  have hopt : #α + 1 ≤ 𝔠 := by
    calc
      #α + 1 ≤ 𝔠 + 𝔠 := add_le_add hα
        (le_of_lt (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum))
      _ = 𝔠 := Cardinal.add_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)
  calc
    (#α + 1) ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right hopt
    _ = 𝔠 := by
      rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul,
        Cardinal.mul_eq_self le_rfl]

private theorem eq_of_pair_finset_equiv {α β : Type} (F : β → Finset α)
    {b₁ b₂ : β} {a₁ a₂ : α} (h1 : a₁ ∈ F b₁) (h2 : a₂ ∈ F b₂)
    (hb : b₁ = b₂)
    (hn : ((F b₁).equivFin ⟨a₁, h1⟩).val = ((F b₂).equivFin ⟨a₂, h2⟩).val) : a₁ = a₂ := by
  subst hb
  exact congrArg Subtype.val ((F b₁).equivFin.injective (Fin.ext hn))

private theorem eq_of_pair_inj {α β γ : Type} (P : β → α → Prop)
    (ι : ∀ b : β, {a : α // P b a} → γ) (hι : ∀ b, Injective (ι b))
    {b₁ b₂ : β} {a₁ a₂ : α} (h1 : P b₁ a₁) (h2 : P b₂ a₂)
    (hb : b₁ = b₂) (hg : ι b₁ ⟨a₁, h1⟩ = ι b₂ ⟨a₂, h2⟩) : a₁ = a₂ := by
  subst hb
  exact congrArg Subtype.val (hι b₁ hg)

/-! ### 1. Cantor cube `2^{2^𝔠}` (`Set ℝ → Bool`) -/

namespace CantorCubeTwoToC

/-- The Cantor cube of weight `2^𝔠`: the product `Set ℝ → Bool` in `Type`. -/
abbrev Space : Type := Set ℝ → Bool

/-- `2^{2^𝔠}` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `2^{2^𝔠}` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `2^{2^𝔠}` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨fun _ ↦ false⟩

/-- `2^{2^𝔠}` is dyadic (witnessed by the identity map on `Set ℝ → Bool`). -/
theorem dyadicSpace : DyadicSpace Space :=
  ⟨⟨inferInstance, inferInstance, Or.inr ⟨Set ℝ, id, continuous_id, surjective_id⟩⟩⟩

/-- `2^{2^𝔠}` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := inferInstance

/-- `2^{2^𝔠}` contains a copy of `βℕ` via `u ↦ fun S ↦ decide ((Nat.cast ⁻¹' S) ∈ u)`. -/
theorem containsBetaNat : ContainsBetaNat Space := by
  classical
  let emb : Ultrafilter ℕ → Space := fun u S ↦ decide (((Nat.cast : ℕ → ℝ) ⁻¹' S) ∈ u)
  have hemb_cont : Continuous emb := by
    refine continuous_pi fun S ↦ ?_
    let A : Set ℕ := (Nat.cast : ℕ → ℝ) ⁻¹' S
    have hclopen : IsClopen {u : Ultrafilter ℕ | A ∈ u} :=
      ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩
    rw [continuous_iff_continuousAt]
    intro u
    by_cases hu : A ∈ u
    · have hev : (fun v ↦ emb v S) =ᶠ[𝓝 u] fun _ ↦ true := by
        filter_upwards [hclopen.isOpen.mem_nhds hu] with v hv
        simp only [emb, A, hv, decide_true]
      exact continuousAt_const.congr hev.symm
    · have hev : (fun v ↦ emb v S) =ᶠ[𝓝 u] fun _ ↦ false := by
        filter_upwards [hclopen.isClosed.isOpen_compl.mem_nhds hu] with v hv
        have hv' : A ∉ v := hv
        simp only [emb, A, hv', decide_false]
      exact continuousAt_const.congr hev.symm
  have hemb_inj : Injective emb := by
    intro u v huv
    apply Ultrafilter.coe_injective
    ext A
    have hval := congrFun huv ((Nat.cast : ℕ → ℝ) '' A)
    have hpre : (Nat.cast : ℕ → ℝ) ⁻¹' ((Nat.cast : ℕ → ℝ) '' A) = A :=
      Nat.cast_injective.preimage_image A
    simp only [emb, hpre, decide_eq_decide] at hval
    exact hval
  exact ⟨⟨emb, (hemb_cont.isClosedEmbedding hemb_inj).isEmbedding⟩⟩

/-- `2^{2^𝔠}` does not have weight at most `𝔠`: every basis element containing the all-`false`
function contains a basic cylinder determined by finitely many coordinates, so a basis of size
`≤ 𝔠` can control at most `𝔠` coordinates, contradicting `#(Set ℝ) = 2^𝔠 > 𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  classical
  rintro ⟨⟨B, hB, hBcard⟩⟩
  let z : Space := fun _ ↦ false
  have hcyl : ∀ b : B, z ∈ b.val →
      ∃ F : Finset (Set ℝ), {f : Space | ∀ t ∈ F, f t = false} ⊆ b.val := by
    intro b hzb
    obtain ⟨F, t, ht, hFt⟩ := isOpen_pi_iff.1 (hB.isOpen b.property) z hzb
    refine ⟨F, fun f hf ↦ hFt fun s hs ↦ ?_⟩
    rw [hf s hs]
    exact (ht s hs).2
  let F : B → Finset (Set ℝ) := fun b ↦
    if h : z ∈ b.val then Classical.choose (hcyl b h) else ∅
  have hFspec : ∀ b : B, z ∈ b.val → {f : Space | ∀ t ∈ F b, f t = false} ⊆ b.val := by
    intro b hzb
    dsimp only [F]
    rw [dite_eq_left_of_eq_true (eq_true hzb)]
    exact Classical.choose_spec (hcyl b hzb)
  have hcov : ∀ s : Set ℝ, ∃ b : B, s ∈ F b := by
    intro s
    have hUo : IsOpen {f : Space | f s = false} :=
      show IsOpen ((fun f : Space ↦ f s) ⁻¹' {false}) from
        (isOpen_discrete _).preimage (continuous_apply s)
    obtain ⟨U, hUB, hzU, hUsub⟩ := hB.isOpen_iff.1 hUo z rfl
    refine ⟨⟨U, hUB⟩, ?_⟩
    by_contra hsF
    let g : Space := fun t ↦ if t = s then true else false
    have hg : g ∈ U := hFspec ⟨U, hUB⟩ hzU fun t ht ↦ by
      have hts : t ≠ s := fun h ↦ hsF (h ▸ ht)
      simp only [g, hts, ite_false]
    have hgs : g s = false := hUsub hg
    simp only [g, ite_true] at hgs
    exact Bool.false_ne_true hgs.symm
  let φ : Set ℝ → B × ℕ := fun s ↦
    let b := Classical.choose (hcov s)
    let hs : s ∈ F b := Classical.choose_spec (hcov s)
    (b, ((F b).equivFin ⟨s, hs⟩).val)
  have hφ : Injective φ := fun s₁ s₂ h ↦
    eq_of_pair_finset_equiv F (Classical.choose_spec (hcov s₁)) (Classical.choose_spec (hcov s₂))
      (congrArg Prod.fst h) (congrArg Prod.snd h)
  have hle : #(Set ℝ) ≤ #(B × ℕ) := Cardinal.mk_le_of_injective hφ
  exact not_mk_set_real_le_continuum (hle.trans (mk_prod_nat_le_continuum hBcard))

/-- `2^{2^𝔠}` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨fun _ ↦ false, fun _ ↦ true, fun h ↦ Bool.false_ne_true (congrFun h ∅)⟩⟩

/-- `2^{2^𝔠}` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

/-- `2^{2^𝔠}` is not scattered: it has no isolated points. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := by
  classical
  intro h
  have : Infinite (Set ℝ) := infinite_set_real
  refine univ_nonempty.ne_empty (h.eq_empty_of_preperfect univ ?_)
  rw [preperfect_iff_nhds]
  intro x _ U hU
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.1 hU
  obtain ⟨F, t, ht, hFt⟩ := isOpen_pi_iff.1 hVo x hxV
  obtain ⟨s, hsF⟩ := Infinite.exists_notMem_finset F
  let y : Space := fun r ↦ if r = s then !x r else x r
  have hyV : y ∈ V := hFt fun r hr ↦ by
    have hrs : r ≠ s := fun heq ↦ hsF (heq ▸ hr)
    simpa only [y, hrs, ite_false] using (ht r hr).2
  have hyx : y ≠ x := fun heq ↦ by
    have hxs := congrFun heq s
    simp only [y, ite_true] at hxs
    cases h : x s <;> simp [h] at hxs
  exact ⟨y, ⟨hVU hyV, mem_univ y⟩, hyx⟩

end CantorCubeTwoToC

/-! ### 2. Fort space of cardinality `2^𝔠` (`OnePoint (WithDiscreteTopology (Set ℝ))`) -/

namespace FortTwoToC

/-- The Fort space of cardinality `2^𝔠`: the one-point compactification of `Set ℝ` with the
discrete topology, living in `Type`. -/
abbrev Space : Type := OnePoint (WithDiscreteTopology (Set ℝ))

private theorem uncountable_base : Uncountable (WithDiscreteTopology (Set ℝ)) := by
  have : Uncountable (Set ℝ) := uncountable_set_real
  exact (WithTopology.equiv (Set ℝ) ⊥).symm.injective.uncountable

/-- The Fort space of cardinality `2^𝔠` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- The Fort space of cardinality `2^𝔠` is Hausdorff. -/
theorem t2Space : T2Space Space := FortSpaces.t2Space

/-- The Fort space of cardinality `2^𝔠` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨OnePoint.infty⟩

/-- The Fort space of cardinality `2^𝔠` is Eberlein compact. -/
theorem eberleinCompactSpace : EberleinCompactSpace Space :=
  CompactHausdorff.fort_eberleinCompact

/-- The Fort space of cardinality `2^𝔠` is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace Space :=
  CompactHausdorff.fort_hereditarilyParacompact

/-- The Fort space of cardinality `2^𝔠` is scattered. -/
theorem scatteredSpace : ScatteredSpace Space :=
  scatteredSpace_of_forall_ne_isOpen_singleton OnePoint.infty fun x hx ↦ by
    rcases x with _ | a
    · exact absurd rfl hx
    · exact FortSpaces.isOpen_singleton_coe a

/-- The Fort space of cardinality `2^𝔠` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space :=
  FortSpaces.zeroDimensionalSpace

/-- The Fort space of cardinality `2^𝔠` does not have weight at most `𝔠`: every isolated singleton
must belong to any topological basis. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  rintro ⟨⟨B, hB, hBcard⟩⟩
  let emb : Set ℝ → Space := fun s ↦
    OnePoint.some ((WithTopology.equiv (Set ℝ) ⊥).symm s)
  have hemb_inj : Injective emb :=
    OnePoint.coe_injective.comp (WithTopology.equiv (Set ℝ) ⊥).symm.injective
  have hmem : ∀ s : Set ℝ, ({emb s} : Set Space) ∈ B := by
    intro s
    have hopen : IsOpen ({emb s} : Set Space) := FortSpaces.isOpen_singleton_coe _
    obtain ⟨U, hUB, hmemU, hUsub⟩ := hB.isOpen_iff.1 hopen (emb s) rfl
    have hEq : U = {emb s} := Subset.antisymm hUsub (singleton_subset_iff.2 hmemU)
    exact hEq ▸ hUB
  let φ : Set ℝ → B := fun s ↦ ⟨{emb s}, hmem s⟩
  have hφ : Injective φ := fun s₁ s₂ h ↦
    hemb_inj (singleton_injective (congrArg Subtype.val h))
  exact not_mk_set_real_le_continuum ((Cardinal.mk_le_of_injective hφ).trans hBcard)

/-- The Fort space of cardinality `2^𝔠` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum : ¬(#Space ≤ 𝔠) := by
  intro hle
  let emb : Set ℝ → Space := fun s ↦
    OnePoint.some ((WithTopology.equiv (Set ℝ) ⊥).symm s)
  have hemb_inj : Injective emb :=
    OnePoint.coe_injective.comp (WithTopology.equiv (Set ℝ) ⊥).symm.injective
  exact not_mk_set_real_le_continuum ((Cardinal.mk_le_of_injective hemb_inj).trans hle)

/-- The Fort space of cardinality `2^𝔠` does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  have : Uncountable (WithDiscreteTopology (Set ℝ)) := uncountable_base
  FortSpaces.not_countableChainCondition

/-- The Fort space of cardinality `2^𝔠` is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space :=
  have : Uncountable (WithDiscreteTopology (Set ℝ)) := uncountable_base
  FortSpaces.not_firstCountableTopology

/-- The Fort space of cardinality `2^𝔠` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨OnePoint.infty, OnePoint.some ((WithTopology.equiv (Set ℝ) ⊥).symm ∅),
    (OnePoint.coe_ne_infty _).symm⟩⟩

/-- The Fort space of cardinality `2^𝔠` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : ScatteredSpace Space := scatteredSpace
  have : T2Space Space := t2Space
  have : TotallyDisconnectedSpace Space := inferInstance
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

end FortTwoToC

/-! ### 3. Stone–Čech compactification of a discrete space of size `𝔠` (`Ultrafilter ℝ`) -/

namespace StoneCechUncountable

/-- The Stone–Čech compactification `βD(𝔠)` of the discrete continuum `ℝ`, in `Type`. -/
abbrev Space : Type := Ultrafilter ℝ

/-- `βD(𝔠)` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `βD(𝔠)` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `βD(𝔠)` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨pure 0⟩

/-- `βD(𝔠)` is extremally disconnected. -/
theorem extremallyDisconnected : ExtremallyDisconnected Space :=
  extremallyDisconnected_ultrafilter ℝ

/-- `βD(𝔠)` contains a copy of `βℕ` via `Ultrafilter.map (Nat.cast : ℕ → ℝ)`. -/
theorem containsBetaNat : ContainsBetaNat Space := by
  let f : Ultrafilter ℕ → Space := fun u ↦ u.map (Nat.cast : ℕ → ℝ)
  have hf_cont : Continuous f := by
    refine ultrafilterBasis_is_basis.continuous_iff.2 ?_
    rintro _ ⟨A, rfl⟩
    exact ultrafilter_isOpen_basic ((Nat.cast : ℕ → ℝ) ⁻¹' A)
  have hf_inj : Injective f := by
    intro u v huv
    apply Ultrafilter.coe_injective
    ext A
    have hpre : (Nat.cast : ℕ → ℝ) ⁻¹' ((Nat.cast : ℕ → ℝ) '' A) = A :=
      Nat.cast_injective.preimage_image A
    have hmem : ((Nat.cast : ℕ → ℝ) '' A ∈ f u) ↔ ((Nat.cast : ℕ → ℝ) '' A ∈ f v) := by
      rw [huv]
    simp only [f, Ultrafilter.mem_map, hpre] at hmem
    exact hmem
  exact ⟨⟨f, (hf_cont.isClosedEmbedding hf_inj).isEmbedding⟩⟩

/-- `βD(𝔠)` does not satisfy the countable chain condition: the principal ultrafilters `{pure r}`
for `r : ℝ` form an uncountable pairwise disjoint family of nonempty open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  have hopen : ∀ r : ℝ, IsOpen ({(pure r : Space)} : Set Space) := by
    intro r
    have hEq : ({(pure r : Space)} : Set Space) = {u : Space | ({r} : Set ℝ) ∈ u} := by
      ext u
      simp only [mem_singleton_iff, mem_ofPred_eq]
      constructor
      · rintro rfl; exact mem_singleton r
      · intro hu; exact Ultrafilter.eq_of_le (Filter.le_pure_iff.2 hu)
    rw [hEq]
    exact ultrafilter_isOpen_basic {r}
  let U : ℝ → Set Space := fun r ↦ {pure r}
  have hU_inj : Injective U := fun r₁ r₂ heq ↦
    Ultrafilter.pure_injective (singleton_injective heq)
  have hcnt : (range U).Countable := h (range U)
    (forall_mem_range.2 fun r ↦ ⟨hopen r, singleton_nonempty _⟩)
    (by
      rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ hne
      exact disjoint_singleton.2 fun heq ↦ hne (congrArg singleton heq))
  have hreal : (Set.univ : Set ℝ).Countable :=
    countable_of_injective_of_countable_image hU_inj.injOn (by simpa using hcnt)
  exact Cardinal.not_countable_real hreal

/-- `βD(𝔠)` does not have weight at most `𝔠`: every basic clopen set `{u | S ∈ u}` (`S : Set ℝ`)
is compact and open, hence a finite union of basis elements, so `#(Set ℝ) ≤ #(Finset B)`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  classical
  rintro ⟨⟨B, hB, hBcard⟩⟩
  have hfin : ∀ S : Set ℝ, ∃ F : Finset B,
      {u : Space | S ∈ u} = ⋃ V ∈ F, V.val := by
    intro S
    have hcl : IsClosed {u : Space | S ∈ u} := ultrafilter_isClosed_basic S
    have hop : IsOpen {u : Space | S ∈ u} := ultrafilter_isOpen_basic S
    have hcov : ∀ u : {u : Space | S ∈ u}, ∃ V : B, u.val ∈ V.val ∧ V.val ⊆ {v | S ∈ v} := by
      intro u
      obtain ⟨V, hVB, huV, hVsub⟩ := hB.isOpen_iff.1 hop u.val u.property
      exact ⟨⟨V, hVB⟩, huV, hVsub⟩
    choose V hVmem hVsub using hcov
    obtain ⟨t, ht⟩ := hcl.isCompact.elim_finite_subcover
      (fun u : {u : Space | S ∈ u} ↦ (V u).val) (fun u ↦ hB.isOpen (V u).property)
      (fun u hu ↦ mem_iUnion.2 ⟨⟨u, hu⟩, hVmem ⟨u, hu⟩⟩)
    refine ⟨t.image V, Subset.antisymm ?_ ?_⟩
    · intro u hu
      obtain ⟨v, hvt, huv⟩ := mem_iUnion₂.1 (ht hu)
      exact mem_iUnion₂.2 ⟨V v, Finset.mem_image_of_mem V hvt, huv⟩
    · refine iUnion₂_subset fun W hW ↦ ?_
      rcases Finset.mem_image.1 hW with ⟨v, _, rfl⟩
      exact hVsub v
  choose F hF using hfin
  have hF_inj : Injective F := by
    intro S₁ S₂ hEq
    have hset : {u : Space | S₁ ∈ u} = {u : Space | S₂ ∈ u} := by
      rw [hF S₁, hF S₂, hEq]
    ext r
    have hr : (pure r : Space) ∈ {u : Space | S₁ ∈ u} ↔
        (pure r : Space) ∈ {u : Space | S₂ ∈ u} := by rw [hset]
    simpa only [mem_ofPred_eq, Ultrafilter.mem_pure] using hr
  exact not_mk_set_real_le_continuum
    ((Cardinal.mk_le_of_injective hF_inj).trans (mk_finset_le_continuum hBcard))

/-- `βD(𝔠)` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space :=
  not_scatteredSpace_ultrafilter ℝ

/-- `βD(𝔠)` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨pure 0, pure 1, fun h ↦ zero_ne_one (Ultrafilter.pure_injective h)⟩⟩

/-- `βD(𝔠)` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : ExtremallyDisconnected Space := extremallyDisconnected
  have : TotallyDisconnectedSpace Space := inferInstance
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

end StoneCechUncountable

/-! ### 4. Closed ordinal space `[0, 𝔠⁺]` in `Type` (`WithTop CPlus`) -/

namespace ClosedOrdinalCPlus

/-- The well-ordered initial segment of `Set ℝ` consisting of elements with at most `𝔠`
predecessors under `WellOrderingRel`: a `Type 0` model of the ordinal `𝔠⁺`. -/
def CPlus : Type := {x : Set ℝ // #{y : Set ℝ | WellOrderingRel y x} ≤ 𝔠}

namespace CPlus

private theorem wo : IsWellOrder (Set ℝ) WellOrderingRel := inferInstance

/-- The well-order linear order on `CPlus` inherited from `WellOrderingRel` on `Set ℝ`. -/
instance instLinearOrder : LinearOrder CPlus where
  le a b := WellOrderingRel a.val b.val ∨ a = b
  lt a b := WellOrderingRel a.val b.val
  le_refl _ := Or.inr rfl
  le_trans a b c hab hbc := by
    rcases hab with h1 | rfl
    · rcases hbc with h2 | rfl
      · exact Or.inl (_root_.trans h1 h2)
      · exact Or.inl h1
    · exact hbc
  lt_iff_le_not_ge a b := by
    constructor
    · intro h
      refine ⟨Or.inl h, fun hba ↦ ?_⟩
      rcases hba with h' | rfl
      · exact irrefl_of WellOrderingRel _ (_root_.trans h h')
      · exact irrefl_of WellOrderingRel _ h
    · rintro ⟨h | rfl, hna⟩
      · exact h
      · exact False.elim (hna (Or.inr rfl))
  le_antisymm a b hab hba := by
    rcases hab with h1 | rfl
    · rcases hba with h2 | rfl
      · exact False.elim (irrefl_of WellOrderingRel _ (_root_.trans h1 h2))
      · rfl
    · rfl
  le_total a b := by
    rcases trichotomous_of WellOrderingRel a.val b.val with h | h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr (Subtype.ext h))
    · exact Or.inr (Or.inl h)
  toDecidableLE := Classical.decRel _

/-- `CPlus` is well-ordered under `<`. -/
instance instWellFoundedLT : WellFoundedLT CPlus :=
  ⟨(InvImage.wf Subtype.val wo.wf).apply⟩

/-- `CPlus` has cardinality strictly greater than `𝔠`. -/
theorem not_card_le_continuum : ¬(#CPlus ≤ 𝔠) := by
  intro hle
  let T : Set (Set ℝ) := {x : Set ℝ | ¬(#{y : Set ℝ | WellOrderingRel y x} ≤ 𝔠)}
  have hTne : T.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have hall : ∀ x : Set ℝ, #{y : Set ℝ | WellOrderingRel y x} ≤ 𝔠 := by
      intro x
      by_contra hx
      have : x ∈ T := hx
      rw [hemp] at this
      exact notMem_empty x this
    let φ : Set ℝ → CPlus := fun x ↦ ⟨x, hall x⟩
    have hφ : Injective φ := fun _ _ h ↦ congrArg Subtype.val h
    exact not_mk_set_real_le_continuum ((Cardinal.mk_le_of_injective hφ).trans hle)
  let m : Set ℝ := wo.wf.min T hTne
  have hmT : m ∈ T := wo.wf.min_mem T hTne
  have hpred : ∀ y : Set ℝ, WellOrderingRel y m → #{z : Set ℝ | WellOrderingRel z y} ≤ 𝔠 := by
    intro y hym
    by_contra hyT
    exact wo.wf.not_lt_min T hyT hym
  let ψ : {y : Set ℝ | WellOrderingRel y m} → CPlus := fun y ↦ ⟨y.val, hpred y.val y.property⟩
  have hψ : Injective ψ := fun _ _ h ↦ Subtype.ext (congrArg (Subtype.val : CPlus → Set ℝ) h)
  exact hmT ((Cardinal.mk_le_of_injective hψ).trans hle)

/-- `CPlus` is nonempty. -/
instance instNonempty : Nonempty CPlus := by
  by_contra h
  rw [not_nonempty_iff] at h
  have h0 : #CPlus = 0 := Cardinal.mk_eq_zero CPlus
  exact not_card_le_continuum (h0 ▸ zero_le)

/-- `CPlus` has a least element. -/
instance instOrderBot : OrderBot CPlus := WellFoundedLT.toOrderBot CPlus

/-- `CPlus` is a conditionally complete linear order with a least element. -/
instance instConditionallyCompleteLinearOrderBot : ConditionallyCompleteLinearOrderBot CPlus :=
  WellFoundedLT.conditionallyCompleteLinearOrderBot CPlus

/-- `CPlus` is a successor order. -/
instance instSuccOrder : SuccOrder CPlus := SuccOrder.ofLinearWellFoundedLT CPlus

/-- The order topology on `CPlus`. -/
instance instTopologicalSpace : TopologicalSpace CPlus := Preorder.topology CPlus

/-- `CPlus` carries its order topology. -/
instance instOrderTopology : OrderTopology CPlus := ⟨rfl⟩

/-- Every strict initial segment `Iio a` of `CPlus` has cardinality at most `𝔠`. -/
theorem card_Iio_le_continuum (a : CPlus) : #(Iio a) ≤ 𝔠 := by
  let φ : Iio a → {y : Set ℝ | WellOrderingRel y a.val} := fun b ↦
    ⟨b.val.val, show WellOrderingRel b.val.val a.val from b.property⟩
  have hφ : Injective φ := fun _ _ h ↦
    Subtype.ext (Subtype.ext
      (congrArg (Subtype.val : {y : Set ℝ | WellOrderingRel y a.val} → Set ℝ) h))
  exact (Cardinal.mk_le_of_injective hφ).trans a.property

/-- Every closed initial segment `Iic a` of `CPlus` has cardinality at most `𝔠`. -/
theorem card_Iic_le_continuum (a : CPlus) : #(Iic a) ≤ 𝔠 := by
  have hEq : Iic a = insert a (Iio a) := (insert_Iio (a := a)).symm
  rw [hEq]
  have hle : #(insert a (Iio a) : Set CPlus) ≤ #(Iio a) + 1 := Cardinal.mk_insert_le
  refine hle.trans ?_
  calc
    #(Iio a) + 1 ≤ 𝔠 + 𝔠 := add_le_add (card_Iio_le_continuum a)
      (le_of_lt (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum))
    _ = 𝔠 := Cardinal.add_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)

/-- `CPlus` has no greatest element. -/
instance instNoMaxOrder : NoMaxOrder CPlus := ⟨fun a ↦ by
  by_contra! h
  let φ : CPlus → Iic a := fun b ↦ ⟨b, h b⟩
  have hφ : Injective φ := fun _ _ heq ↦ congrArg Subtype.val heq
  exact not_card_le_continuum ((Cardinal.mk_le_of_injective hφ).trans (card_Iic_le_continuum a))⟩

/-- Every subset of `CPlus` of cardinality at most `𝔠` is bounded above. -/
theorem bddAbove_of_card_le_continuum {S : Set CPlus} (hS : #S ≤ 𝔠) : BddAbove S := by
  classical
  by_contra hnot
  rw [not_bddAbove_iff] at hnot
  have hemb : ∀ s : S, ∃ ι : Iio s.val → ℝ, Injective ι := by
    intro s
    have hle : #(Iio s.val) ≤ #ℝ := (card_Iio_le_continuum s.val).trans_eq Cardinal.mk_real.symm
    obtain ⟨f⟩ := (Cardinal.le_def _ _).1 hle
    exact ⟨f, f.injective⟩
  choose ι hι using hemb
  choose up hupS hupGt using hnot
  let φ : CPlus → S × ℝ := fun x ↦
    let s : S := ⟨up x, hupS x⟩
    (s, ι s ⟨x, hupGt x⟩)
  have hφ : Injective φ := fun x₁ x₂ h ↦
    eq_of_pair_inj (fun (s : S) (x : CPlus) ↦ x ∈ Iio s.val) ι hι
      (b₁ := ⟨up x₁, hupS x₁⟩) (b₂ := ⟨up x₂, hupS x₂⟩)
      (hupGt x₁) (hupGt x₂) (congrArg Prod.fst h) (congrArg Prod.snd h)
  have hle : #CPlus ≤ #(S × ℝ) := Cardinal.mk_le_of_injective hφ
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_real] at hle
  have hmul : #S * 𝔠 ≤ 𝔠 := by
    calc
      #S * 𝔠 ≤ 𝔠 * 𝔠 := mul_le_mul_left hS 𝔠
      _ = 𝔠 := Cardinal.mul_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)
  exact not_card_le_continuum (hle.trans hmul)

/-- Every countable subset of `CPlus` is bounded above. -/
theorem bddAbove_of_countable {S : Set CPlus} (hS : S.Countable) : BddAbove S := by
  have : Countable S := hS.to_subtype
  exact bddAbove_of_card_le_continuum
    (Cardinal.mk_le_aleph0.trans (le_of_lt Cardinal.aleph0_lt_continuum))

/-- `CPlus` is ω-bounded: the closure of every countable set is compact. -/
theorem omegaBounded : ∀ S : Set CPlus, S.Countable → IsCompact (closure S) :=
  omegaBounded_of_countable_bddAbove fun _ ↦ bddAbove_of_countable

/-- `CPlus` is countably compact. -/
instance instCountablyCompactSpace : CountablyCompactSpace CPlus :=
  countablyCompactSpace_of_omegaBounded omegaBounded

/-- `CPlus` is not compact (a compact linear order has a greatest element). -/
theorem not_compactSpace : ¬CompactSpace CPlus := fun _ ↦ by
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_isGreatest (univ_nonempty (α := CPlus))
  obtain ⟨y, hy⟩ := exists_gt x
  exact (hy.trans_le (hx (mem_univ y))).false

/-- `CPlus` is not paracompact (a paracompact countably compact space is compact). -/
theorem not_paracompactSpace : ¬ParacompactSpace CPlus := fun _ ↦
  not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

end CPlus

/-- The closed ordinal space `[0, 𝔠⁺]`, realized in `Type` as `WithTop CPlus`. -/
abbrev Space : Type := WithTop CPlus

/-- `[0, 𝔠⁺]` is compact. -/
theorem compactSpace : CompactSpace Space := compactSpace_withTop

/-- `[0, 𝔠⁺]` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `[0, 𝔠⁺]` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨⊤⟩

/-- `[0, 𝔠⁺]` is linearly orderable. -/
theorem linearlyOrderable :
    ∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- Every closed initial segment `Iic a` in `[0, 𝔠⁺]` is open. -/
private theorem isOpen_Iic_space (a : Space) : IsOpen (Iic a) := by
  induction a using WithTop.recTopCoe with
  | top =>
    have hEq : Iic (⊤ : Space) = Set.univ := Iic_top
    rw [hEq]
    exact isOpen_univ
  | coe c =>
    have hEq : Iic (c : Space) = Iio ((Order.succ c : CPlus) : Space) := by
      ext x
      induction x using WithTop.recTopCoe with
      | top =>
        simp only [mem_Iic, mem_Iio, top_le_iff, WithTop.coe_ne_top, not_top_lt]
      | coe d =>
        simp only [mem_Iic, mem_Iio, WithTop.coe_le_coe, WithTop.coe_lt_coe, Order.lt_succ_iff]
    rw [hEq]
    exact isOpen_Iio

/-- `[0, 𝔠⁺]` is scattered: every nonempty subset has a least element, which is isolated in it. -/
theorem scatteredSpace : ScatteredSpace Space :=
  scatteredSpace_of_isOpen_Iic isOpen_Iic_space

/-- Every successor point `(Order.succ c : Space)` is isolated in `[0, 𝔠⁺]`. -/
private theorem isOpen_singleton_coe_succ (c : CPlus) :
    IsOpen ({((Order.succ c : CPlus) : Space)} : Set Space) := by
  have hEq : ({((Order.succ c : CPlus) : Space)} : Set Space) =
      Ioo (c : Space) ((Order.succ (Order.succ c) : CPlus) : Space) := by
    ext x
    induction x using WithTop.recTopCoe with
    | top =>
      simp only [mem_singleton_iff, mem_Ioo, WithTop.top_ne_coe, not_top_lt, and_false]
    | coe d =>
      simp only [mem_singleton_iff, mem_Ioo, WithTop.coe_eq_coe, WithTop.coe_lt_coe,
        Order.lt_succ_iff]
      exact ⟨fun h ↦ ⟨h ▸ Order.lt_succ c, h.le⟩,
        fun ⟨h1, h2⟩ ↦ le_antisymm h2 (Order.succ_le_of_lt h1)⟩
  rw [hEq]
  exact isOpen_Ioo

/-- `[0, 𝔠⁺]` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum : ¬(#Space ≤ 𝔠) := fun hle ↦
  CPlus.not_card_le_continuum ((Cardinal.mk_le_of_injective WithTop.coe_injective).trans hle)

/-- `[0, 𝔠⁺]` does not have weight at most `𝔠`: every isolated successor singleton must belong to
any topological basis. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  rintro ⟨⟨B, hB, hBcard⟩⟩
  let emb : CPlus → Space := fun c ↦ ((Order.succ c : CPlus) : Space)
  have hemb_inj : Injective emb := WithTop.coe_injective.comp Order.succ_injective
  have hmem : ∀ c : CPlus, ({emb c} : Set Space) ∈ B := by
    intro c
    obtain ⟨U, hUB, hcU, hUsub⟩ :=
      hB.isOpen_iff.1 (isOpen_singleton_coe_succ c) (emb c) rfl
    have hEq : U = {emb c} := Subset.antisymm hUsub (singleton_subset_iff.2 hcU)
    exact hEq ▸ hUB
  let φ : CPlus → B := fun c ↦ ⟨{emb c}, hmem c⟩
  have hφ : Injective φ := fun c₁ c₂ h ↦
    hemb_inj (singleton_injective (congrArg Subtype.val h))
  exact CPlus.not_card_le_continuum ((Cardinal.mk_le_of_injective hφ).trans hBcard)

/-- `[0, 𝔠⁺]` does not have countable tightness: `⊤` lies in the closure of `CPlus`, yet every
countable subset of `CPlus` is bounded above in `CPlus`. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space := by
  rintro ⟨hCT⟩
  let A : Set Space := range (WithTop.some : CPlus → Space)
  have htop_cl : (⊤ : Space) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo htopU
    rcases CompactHausdorff.orderTopology_nhds_cases (hUo.mem_nhds htopU) with
      hall | ⟨a, ha, hsub⟩ | ⟨b, hb, _⟩ | ⟨_, b, _, hb, _⟩
    · exact ⟨((⊥ : CPlus) : Space), hall _, ⟨⊥, rfl⟩⟩
    · induction a using WithTop.recTopCoe with
      | top => exact False.elim (lt_irrefl (⊤ : Space) ha)
      | coe c =>
        refine ⟨((Order.succ c : CPlus) : Space),
          hsub (WithTop.coe_lt_coe.2 (Order.lt_succ c)), ⟨Order.succ c, rfl⟩⟩
    · exact False.elim (not_top_lt hb)
    · exact False.elim (not_top_lt hb)
  obtain ⟨C, hCA, hCc, htopC⟩ := hCT A ⊤ htop_cl
  let S : Set CPlus := (WithTop.some : CPlus → Space) ⁻¹' C
  have hSc : S.Countable := hCc.preimage WithTop.coe_injective
  obtain ⟨b, hb⟩ := CPlus.bddAbove_of_countable hSc
  obtain ⟨x, hxIoi, hxC⟩ := mem_closure_iff.1 htopC (Ioi (b : Space)) isOpen_Ioi
    (WithTop.coe_lt_top b)
  rcases hCA hxC with ⟨c, rfl⟩
  have hcb : c ≤ b := hb hxC
  have hbc : b < c := WithTop.coe_lt_coe.1 hxIoi
  exact not_lt_of_ge hcb hbc

/-- `[0, 𝔠⁺]` is not hereditarily paracompact: its open subspace `CPlus` is not paracompact. -/
theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace Space := fun ⟨hHP⟩ ↦ by
  have : ParacompactSpace (range (WithTop.some : CPlus → Space)) := hHP _
  let e : CPlus ≃ₜ range (WithTop.some : CPlus → Space) :=
    (WithTop.isEmbedding_coe (ι := CPlus)).toHomeomorph
  exact CPlus.not_paracompactSpace ((Homeomorph.paracompactSpace_iff e).2 inferInstance)

/-- `[0, 𝔠⁺]` does not satisfy the countable chain condition: its successor points form an
uncountable pairwise disjoint family of nonempty open singletons. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  let U : CPlus → Set Space := fun c ↦ {((Order.succ c : CPlus) : Space)}
  have hU_inj : Injective U := fun c₁ c₂ heq ↦
    Order.succ_injective (WithTop.coe_injective (singleton_injective heq))
  have hcnt : (range U).Countable := h (range U)
    (forall_mem_range.2 fun c ↦ ⟨isOpen_singleton_coe_succ c, singleton_nonempty _⟩)
    (by
      rintro _ ⟨c₁, rfl⟩ _ ⟨c₂, rfl⟩ hne
      exact disjoint_singleton.2 fun heq ↦ hne (congrArg singleton heq))
  have hCcnt : (Set.univ : Set CPlus).Countable :=
    countable_of_injective_of_countable_image hU_inj.injOn (by simpa using hcnt)
  have : Countable CPlus := countable_univ_iff.1 hCcnt
  exact CPlus.not_card_le_continuum
    (Cardinal.mk_le_aleph0.trans (le_of_lt Cardinal.aleph0_lt_continuum))

/-- `[0, 𝔠⁺]` contains a nontrivial convergent sequence (the strictly increasing sequence
`0 < 1 < 2 < ⋯` in `CPlus` converging to its supremum). -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  let seq : ℕ → CPlus := Nat.rec ⊥ fun _ c ↦ Order.succ c
  have hmono : StrictMono seq := strictMono_nat_of_lt_succ fun n ↦ Order.lt_succ (seq n)
  have hbdd : BddAbove (range seq) := CPlus.bddAbove_of_countable (countable_range seq)
  have hlim : Tendsto seq atTop (𝓝 (⨆ n, seq n)) := tendsto_atTop_ciSup hmono.monotone hbdd
  refine ⟨⟨WithTop.some ∘ seq, ((⨆ n, seq n : CPlus) : Space),
    WithTop.coe_injective.comp hmono.injective, ?_⟩⟩
  exact ((WithTop.isEmbedding_coe (ι := CPlus)).continuous.tendsto _).comp hlim

/-- `[0, 𝔠⁺]` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨((⊥ : CPlus) : Space), ⊤, WithTop.coe_ne_top⟩⟩

/-- `[0, 𝔠⁺]` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : ScatteredSpace Space := scatteredSpace
  have : TotallyDisconnectedSpace Space := inferInstance
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

end ClosedOrdinalCPlus

end TopologyByExample
