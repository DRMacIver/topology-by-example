/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster, David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Theorems.Consolidated.TbeOp0555
public import TopologyByExample.Theorems.DowkerAlephTwo.Space
public import TopologyByExample.Theorems.KappaDowker
public import TopologyByExample.Theorems.SmallDiagonalReflection
import TopologyByExample.Theorems.Morita.ConjecturesBC
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer012
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0381

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.SetTheoreticFlagship`

Consolidated from 23 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgySetTheoryFlagship2.lean
section _Consolidated_001

/-!
# Flagship Set-Theoretic Topology Consistency Resolutions under CH (Batch 2)

This module proves two classical Continuum Hypothesis results resolving two S-tier open problems
from `SetTheoreticFlagship` as consistent half-awards (paired with
`TopologyByExample.Forcing.chIndependentOfZFC`):

1. `TBE-OP-0041` (`HusekSmallDiagonalMetrizable`, `consistent` under CH; I. Juhász and
   Z. Szentmiklóssy, *Convergent free sequences in compact spaces*, Proc. AMS 116 (1992),
   1153–1160): by `SmallDiagonalReflection.metrizable_of_separable_closures`, it suffices to show
   that the closure `K = closure S` of every countable subset `S ⊆ X` is metrizable. Under CH,
   the complements of closures of subsets of `S` form a family of at most `2^{ℵ₀} = ℵ₁` open
   subsets of `K` separating ordered pairs, so `SmallDiagonalReflection.metrizable_of_fibres`
   implies `MetrizableSpace K`.
2. `TBE-OP-0068` (`SzymanskiOmegaStarHomeomorphicOmega1Star`, `consistent_not` under CH):
   under CH, `#BetaNatRemainder ≤ 2 ^ 𝔠 = 2 ^ ℵ₁ < 2 ^ 2 ^ ℵ₁ = #(Ultrafilter OmegaOne)`,
   so `ω*` and `ω₁*` have different cardinalities and cannot be homeomorphic.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryFlagship2

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SetTheoreticFlagship

/-! ### 1. Hušek's small diagonal problem under CH (TBE-OP-0041) -/

/-- Under CH (`𝔠 = ℵ₁`), every compact Hausdorff space with a small diagonal is metrizable
(I. Juhász and Z. Szentmiklóssy, 1992). -/
theorem husekSmallDiagonalMetrizable_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    HusekSmallDiagonalMetrizable := by
  classical
  intro X _ _ _ hSD
  refine SmallDiagonalReflection.metrizable_of_separable_closures hSD fun S hScount => ?_
  let K : Type := closure S
  have : CompactSpace K := isCompact_iff_compactSpace.mp (isClosed_closure (s := S)).isCompact
  let S' : Set K := {z : K | z.val ∈ S}
  have hS'count : S'.Countable := hScount.preimage Subtype.val_injective
  have hS'dense : Dense S' := by
    rw [dense_iff_closure_eq]
    ext z
    simp only [mem_univ, iff_true]
    rw [mem_closure_iff]
    intro U hUo hzU
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨x, hxV, hxS⟩ := mem_closure_iff.mp z.property V hVo hzU
    exact ⟨⟨x, subset_closure hxS⟩, hxV, hxS⟩
  have hcard_omegaOne : #TopologyByExample.OmegaOne = ℵ₁ :=
    TopologyByExample.OrdinalCardinalities.omegaOne
  have hcard_pow : #(Set S') ≤ #TopologyByExample.OmegaOne := by
    have hle : #S' ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hS'count
    calc #(Set S') = (2 : Cardinal.{0}) ^ #S' := Cardinal.mk_set
      _ ≤ (2 : Cardinal.{0}) ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero hle
      _ = Cardinal.continuum.{0} := Cardinal.two_power_aleph0
      _ = ℵ₁ := hCH
      _ = #TopologyByExample.OmegaOne := hcard_omegaOne.symm
  obtain ⟨ιinj⟩ : Nonempty (Set S' ↪ TopologyByExample.OmegaOne) := by rwa [← Cardinal.le_def]
  let enum : TopologyByExample.OmegaOne → Set S' := Function.invFun ιinj
  have henum : Function.Surjective enum :=
    Function.LeftInverse.surjective (Function.leftInverse_invFun ιinj.injective)
  let U : TopologyByExample.OmegaOne → Set K := fun α =>
    (closure ((Subtype.val : S' → K) '' enum α))ᶜ
  have hUo : ∀ α, IsOpen (U α) := fun _ => isClosed_closure.isOpen_compl
  have hsep : ∀ y z : K, y ≠ z → ∃ α, y ∈ U α ∧ z ∉ U α := by
    intro y z hyz
    obtain ⟨V, W, hVo, hWo, hyV, hzW, hVW⟩ := t2_separation hyz
    let A : Set S' := {s : S' | s.val ∈ W}
    obtain ⟨α, hα⟩ := henum A
    have himg : (Subtype.val : S' → K) '' A = W ∩ S' := by
      ext x
      simp only [mem_image, A, mem_ofPred_eq, Subtype.exists, exists_and_right,
        exists_eq_right, mem_inter_iff]
      tauto
    refine ⟨α, ?_, ?_⟩
    · simp only [U, hα, himg, mem_compl_iff]
      intro hycl
      obtain ⟨w, hwV, hwW, _⟩ := mem_closure_iff.mp hycl V hVo hyV
      exact disjoint_left.mp hVW hwV hwW
    · simp only [U, hα, himg, mem_compl_iff, not_not]
      rw [mem_closure_iff]
      intro O hOo hzO
      obtain ⟨w, hwOW, hwS⟩ := mem_closure_iff.mp (hS'dense z) (O ∩ W) (hOo.inter hWo) ⟨hzO, hzW⟩
      exact ⟨w, hwOW.1, hwOW.2, hwS⟩
  refine SmallDiagonalReflection.metrizable_of_fibres
    (SmallDiagonalReflection.restrict_small hSD (closure S)) continuous_id U hUo hsep fun y => ?_
  change MetrizableSpace ({y} : Set K)
  infer_instance

/-! ### 2. Szymański's problem refuted under CH (TBE-OP-0068) -/

/-- Under CH (`𝔠 = ℵ₁`), `ω*` and `ω₁*` have different cardinalities and cannot be homeomorphic. -/
theorem not_szymanskiOmegaStarHomeomorphicOmega1Star_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ SzymanskiOmegaStarHomeomorphicOmega1Star := by
  rintro ⟨e⟩
  have hcard_omegaOne : #TopologyByExample.OmegaOne = ℵ₁ :=
    TopologyByExample.OrdinalCardinalities.omegaOne
  have : Infinite TopologyByExample.OmegaOne := by
    rw [← Cardinal.aleph0_le_mk_iff, hcard_omegaOne]
    exact Cardinal.aleph0_le_aleph 1
  have hle_nat : #BetaNatRemainder ≤ (2 : Cardinal.{0}) ^ ℵ₁ := by
    calc #BetaNatRemainder ≤ #(Ultrafilter ℕ) := Cardinal.mk_subtype_le _
      _ = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ #ℕ := Cardinal.mk_ultrafilter_of_infinite
      _ = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ ℵ₀ := by rw [Cardinal.mk_nat]
      _ = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} := by rw [Cardinal.two_power_aleph0]
      _ = (2 : Cardinal.{0}) ^ ℵ₁ := by rw [hCH]
  have hrem_eq : #(BetaDiscreteRemainder TopologyByExample.OmegaOne) = #BetaNatRemainder :=
    (Cardinal.mk_congr e.toEquiv).symm
  have hsum : #(Ultrafilter TopologyByExample.OmegaOne) ≤
      #(BetaDiscreteRemainder TopologyByExample.OmegaOne) + #TopologyByExample.OmegaOne := by
    classical
    let f : Ultrafilter TopologyByExample.OmegaOne →
        BetaDiscreteRemainder TopologyByExample.OmegaOne ⊕ TopologyByExample.OmegaOne :=
      fun U =>
        if h : ∃ x : TopologyByExample.OmegaOne, U = pure x then
          Sum.inr h.choose
        else
          Sum.inl ⟨U, fun x hx => h ⟨x, hx⟩⟩
    have hfinj : Function.Injective f := by
      intro U V hUV
      dsimp only [f] at hUV
      by_cases hU : ∃ x : TopologyByExample.OmegaOne, U = pure x
      · by_cases hV : ∃ x : TopologyByExample.OmegaOne, V = pure x
        · simp only [dite_eq_left hU, dite_eq_left hV] at hUV
          have hch : hU.choose = hV.choose := Sum.inr.inj hUV
          rw [hU.choose_spec, hV.choose_spec, hch]
        · simp only [dite_eq_left hU, dite_eq_right hV] at hUV
          exact (Sum.inr_ne_inl hUV).elim
      · by_cases hV : ∃ x : TopologyByExample.OmegaOne, V = pure x
        · simp only [dite_eq_right hU, dite_eq_left hV] at hUV
          exact (Sum.inl_ne_inr hUV).elim
        · simp only [dite_eq_right hU, dite_eq_right hV] at hUV
          exact congrArg Subtype.val (Sum.inl.inj hUV)
    have hle := Cardinal.mk_le_of_injective hfinj
    simpa only [Cardinal.add_mk_eq_max', le_max_iff, Cardinal.mk_sum, Cardinal.lift_eq_id,
        id_eq] using hle
  have hlt : (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ ℵ₁ :=
    Cardinal.cantor ((2 : Cardinal.{0}) ^ ℵ₁)
  have hge : (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ ℵ₁ ≤ (2 : Cardinal.{0}) ^ ℵ₁ := by
    calc (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ ℵ₁
        = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ #TopologyByExample.OmegaOne := by
          rw [hcard_omegaOne]
      _ = #(Ultrafilter TopologyByExample.OmegaOne) := Cardinal.mk_ultrafilter_of_infinite.symm
      _ ≤ #(BetaDiscreteRemainder TopologyByExample.OmegaOne) + #TopologyByExample.OmegaOne := hsum
      _ = #BetaNatRemainder + ℵ₁ := by rw [hrem_eq, hcard_omegaOne]
      _ ≤ (2 : Cardinal.{0}) ^ ℵ₁ + (2 : Cardinal.{0}) ^ ℵ₁ :=
          add_le_add hle_nat (Cardinal.cantor ℵ₁).le
      _ = (2 : Cardinal.{0}) ^ ℵ₁ := by
          rw [Cardinal.add_eq_self]
          exact (Cardinal.aleph0_le_aleph 1).trans (Cardinal.cantor ℵ₁).le
  exact hlt.not_ge hge

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryFlagship2

end
end _Consolidated_001

-- Source: AgySetTheorySuslinOstaszewski.lean
section _Consolidated_002

/-!
# Refutations of Fremlin's and Gruenhage's Problems via Suslin and Ostaszewski Spaces

This module proves two S-tier consistent negative resolutions (half-awards) from
`SetTheoreticFlagship`:

1. `TBE-OP-0039` (`FremlinPerfectlyNormalCompacta`, `consistent_not` under
   `SuslinLine.ExistsBinarySouslinTree`, paired with
   `TopologyByExample.Forcing.binarySouslinTreeIndependentOfZFC`): we prove in ZFC that every
   compact Hausdorff perfectly normal space admitting a continuous at-most-2-to-1 map to a
   metrizable space is separable (choosing a minimal closed `K` mapping onto `range f` via
   Zorn's lemma, observing `K` is separable while `f` is injective on the `F_σ`-set `Kᶜ`). The
   compact Suslin interval `SuslinProductCone.Interval` therefore refutes Fremlin's problem.
2. `TBE-OP-0065` (`GruenhageFirstCountableBasis`, `consistent_not` under `◇`, paired with
   `TopologyByExample.Forcing.diamondIndependentOfZFC`): in Ostaszewski's space
   `Ostaszewski.OstaszewskiSpace`, every open set is countable or co-countable, so no two
   disjoint uncountable subsets can be separated by a relatively open set. Yet every uncountable
   discrete space and every uncountable subspace of `ℝ` or `SorgenfreyLine` splits into two
   disjoint uncountable subsets separated by an open set.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheorySuslinOstaszewski

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SetTheoreticFlagship

/-! ### 1. Fremlin's problem refuted by a Suslin line (TBE-OP-0039) -/

/-- Any compact Hausdorff perfectly normal space admitting a continuous at-most-2-to-1 map to a
metrizable space is separable. -/
theorem separableSpace_of_compact_perfectlyNormal_atMostTwoToOne
    {X M : Type} [TopologicalSpace X] [TopologicalSpace M]
    [CompactSpace X] [PerfectlyNormalSpace X] [MetrizableSpace M]
    (f : X → M) (hf : Continuous f) (h2 : ∀ y : M, #(f ⁻¹' {y}) ≤ 2) :
    SeparableSpace X := by
  classical
  -- Step 1: By Zorn's lemma, choose a minimal closed `K ⊆ X` with `f '' K = range f`.
  let 𝒮 : Set (Set X) := {K : Set X | IsClosed K ∧ f '' K = range f}
  have hzorn : ∃ K ∈ 𝒮, ∀ L ∈ 𝒮, L ⊆ K → L = K := by
    obtain ⟨K, hKmem, hKmin⟩ := zorn_superset 𝒮 fun c hc𝒮 hchain => by
      by_cases hne : c.Nonempty
      · refine ⟨⋂₀ c, ⟨isClosed_sInter fun L hL => (hc𝒮 hL).1, ?_⟩,
          fun L hL => sInter_subset_of_mem hL⟩
        apply Subset.antisymm (image_subset_range f _)
        rintro y ⟨x₀, rfl⟩
        have : Nonempty c := hne.to_subtype
        let t : c → Set X := fun L => L.val ∩ f ⁻¹' {f x₀}
        have htcl : ∀ L : c, IsClosed (t L) := fun L =>
          (hc𝒮 L.property).1.inter (isClosed_singleton.preimage hf)
        have htdir : Directed (· ⊇ ·) t := fun L₁ L₂ => by
          rcases hchain.total L₁.property L₂.property with hsub | hsub
          · exact ⟨L₁, Subset.rfl, inter_subset_inter_left _ hsub⟩
          · exact ⟨L₂, inter_subset_inter_left _ hsub, Subset.rfl⟩
        have htne : ∀ L : c, (t L).Nonempty := fun L => by
          have hy : f x₀ ∈ f '' L.val := by
            rw [(hc𝒮 L.property).2]
            exact mem_range_self x₀
          obtain ⟨z, hzL, hfz⟩ := hy
          exact ⟨z, hzL, hfz⟩
        obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
          t htdir htne (fun L => (htcl L).isCompact) htcl
        obtain ⟨L₀, hL₀⟩ := hne
        exact ⟨z, fun L hL => (mem_iInter.mp hz ⟨L, hL⟩).1, (mem_iInter.mp hz ⟨L₀, hL₀⟩).2⟩
      · refine ⟨univ, ⟨isClosed_univ, image_univ⟩, fun L hL => (hne ⟨L, hL⟩).elim⟩
    exact ⟨K, hKmem, fun L hL hLK => le_antisymm hLK (hKmin hL hLK)⟩
  obtain ⟨K, ⟨hKclosed, hKimg⟩, hKmin⟩ := hzorn
  -- Step 2: `K` is separable because `range f` is compact metrizable hence separable.
  have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range hf)
  have : SecondCountableTopology (range f) := inferInstance
  have : SeparableSpace (range f) := inferInstance
  obtain ⟨DM, hDMcount, hDMdense⟩ := TopologicalSpace.exists_countable_dense (range f)
  have hpick : ∀ y : range f, ∃ x ∈ K, f x = y.val := fun y => by
    have : y.val ∈ f '' K := by rw [hKimg]; exact y.property
    exact this
  let D : Set X := (fun y : range f => (hpick y).choose) '' DM
  have hDcount : D.Countable := hDMcount.image _
  have hDK : D ⊆ K := by
    rintro _ ⟨y, _, rfl⟩
    exact (hpick y).choose_spec.1
  have hclDK : closure D ⊆ K := closure_minimal hDK hKclosed
  have hclDimg : f '' closure D = range f := by
    apply Subset.antisymm (image_subset_range f _)
    have hfcl : IsClosed (f '' closure D) := (isClosed_closure.isCompact.image hf).isClosed
    have hDMsub : ((↑) : range f → M) '' DM ⊆ f '' closure D := by
      rintro _ ⟨y, hyDM, rfl⟩
      exact ⟨(hpick y).choose, subset_closure ⟨y, hyDM, rfl⟩, (hpick y).choose_spec.2⟩
    intro y hy
    apply closure_minimal hDMsub hfcl
    have hy' : (⟨y, hy⟩ : range f) ∈ closure DM := by
      rw [hDMdense.closure_eq]; trivial
    exact image_closure_subset_closure_image continuous_subtypeVal ⟨⟨y, hy⟩, hy', rfl⟩
  have hclD_eq : closure D = K := hKmin (closure D) ⟨isClosed_closure, hclDimg⟩ hclDK
  have hKsep : IsSeparable K := ⟨D, hDcount, hclD_eq.symm.subset⟩
  -- Step 3: On `Kᶜ`, `f` is injective because every image point already has a preimage in `K`.
  have hfinj : InjOn f Kᶜ := by
    intro x₁ hx₁ x₂ hx₂ hfeq
    by_contra hne
    have hmem : f x₁ ∈ f '' K := by rw [hKimg]; exact mem_range_self x₁
    obtain ⟨z, hzK, hfz⟩ := hmem
    have hzx₁ : z ≠ x₁ := fun h => hx₁ (h ▸ hzK)
    have hzx₂ : z ≠ x₂ := fun h => hx₂ (h ▸ hzK)
    let g : Fin 3 → ↥(f ⁻¹' {f x₁}) := fun i =>
      match i with
      | ⟨0, _⟩ => ⟨x₁, rfl⟩
      | ⟨1, _⟩ => ⟨x₂, hfeq.symm⟩
      | ⟨2, _⟩ => ⟨z, hfz⟩
    have hginj : Function.Injective g := by
      intro i j hij
      have hval : (g i).val = (g j).val := congrArg Subtype.val hij
      fin_cases i <;> fin_cases j <;> dsimp only [g] at hval
      · rfl
      · exact (hne hval).elim
      · exact (hzx₁ hval.symm).elim
      · exact (hne hval.symm).elim
      · rfl
      · exact (hzx₂ hval.symm).elim
      · exact (hzx₁ hval).elim
      · exact (hzx₂ hval).elim
      · rfl
    have h3le : (3 : Cardinal.{0}) ≤ #(f ⁻¹' {f x₁}) := by
      simpa only [Cardinal.mk_fintype, Fintype.card_fin,
          Nat.cast_ofNat] using Cardinal.mk_le_of_injective hginj
    have h3le2 : (3 : Cardinal.{0}) ≤ 2 := h3le.trans (h2 (f x₁))
    norm_num at h3le2
  -- Step 4: Since `X` is perfectly normal, `K` is `G_δ`, so `Kᶜ` is a countable union of closed
  -- compact sets each embedding into `M`.
  obtain ⟨U, hUopen, hUeq⟩ := hKclosed.isGδ.eq_iInter_nat
  have hKc_sep : IsSeparable Kᶜ := by
    have hKceq : Kᶜ = ⋃ n : ℕ, (U n)ᶜ := by
      rw [hUeq, compl_iInter]
    rw [hKceq]
    refine IsSeparable.iUnion fun n => ?_
    have hFclosed : IsClosed (U n)ᶜ := (hUopen n).isClosed_compl
    have hFsub : (U n)ᶜ ⊆ Kᶜ := compl_subset_compl.mpr (hUeq.symm ▸ iInter_subset U n)
    have hFcomp : IsCompact (U n)ᶜ := hFclosed.isCompact
    have : CompactSpace ↥(U n)ᶜ := isCompact_iff_compactSpace.mp hFcomp
    have hF_inj : Function.Injective (fun x : ↥(U n)ᶜ => f x.val) :=
      fun a b hab => Subtype.ext (hfinj (hFsub a.property) (hFsub b.property) hab)
    have hF_emb : IsInducing (fun x : ↥(U n)ᶜ => f x.val) :=
      (hf.comp continuous_subtypeVal).isClosedEmbedding hF_inj |>.isInducing
    have : CompactSpace (f '' (U n)ᶜ) := isCompact_iff_compactSpace.mp (hFcomp.image hf)
    have : SecondCountableTopology (f '' (U n)ᶜ) := inferInstance
    let g : ↥(U n)ᶜ → f '' (U n)ᶜ := fun x => ⟨f x.val, mem_image_of_mem f x.property⟩
    have hg_ind : IsInducing g := by
      refine ⟨?_⟩
      change instTopologicalSpaceSubtype = induced g (induced Subtype.val _)
      rw [induced_compose]
      exact hF_emb.eq_induced
    have : SecondCountableTopology ↥(U n)ᶜ := hg_ind.secondCountableTopology
    exact IsSeparable.of_subtype (U n)ᶜ
  exact isSeparable_univ_iff.mp (by rw [← union_compl_self K]; exact hKsep.union hKc_sep)

/-- Under the existence of a normal binary Souslin tree, the compact Suslin interval refutes
`FremlinPerfectlyNormalCompacta` (D. H. Fremlin). -/
theorem not_fremlinPerfectlyNormalCompacta_of_binarySouslinTree
    (h : SuslinLine.ExistsBinarySouslinTree) : ¬ FremlinPerfectlyNormalCompacta := by
  intro hFrem
  obtain ⟨M, _, _, f, hf, h2⟩ :=
    hFrem (SuslinProductCone.Interval h) inferInstance inferInstance inferInstance
  exact SuslinProductCone.interval_not_separable h
    (separableSpace_of_compact_perfectlyNormal_atMostTwoToOne f hf h2)

/-! ### 2. Gruenhage's basis problem refuted by Ostaszewski's space under ◇ (TBE-OP-0065) -/

/-- Every open subset of Ostaszewski's space is countable or co-countable. -/
private theorem isOpen_countable_or_compl_countable (h : OrdinalCombinatorics.Diamond)
    {U : Set (Ostaszewski.OstaszewskiSpace h)} (hUo : IsOpen U) :
    U.Countable ∨ Uᶜ.Countable := by
  let D := Ostaszewski.chosenDiamondData h
  let e := Ostaszewski.ostaszewskiHomeomorph h
  let F : Set (Ostaszewski.RawSpace D) := e.symm ⁻¹' Uᶜ
  have hFclosed : IsClosed F := hUo.isClosed_compl.preimage e.symm.continuous
  rcases Ostaszewski.countable_or_tail_subset_of_isClosed D hFclosed with hFc | ⟨γ, hγ⟩
  · refine Or.inr ?_
    have hpre : Uᶜ = e ⁻¹' F := by
      ext x; simp only [mem_compl_iff, preimage_compl, mem_preimage, Homeomorph.symm_apply_apply, F]
    rw [hpre]
    exact hFc.preimage e.injective
  · refine Or.inl ?_
    have hsub : U ⊆ e ⁻¹' CHScattered.belowOf (Ostaszewski.unitStageData D) γ := by
      intro x hxU
      by_contra hnot
      have hxF : e x ∈ F := hγ hnot
      simp only [F, mem_preimage, e.symm_apply_apply, mem_compl_iff] at hxF
      exact hxF hxU
    exact ((Conj3ScatteredNormalZD.countable_below γ).preimage e.injective).mono hsub

/-- Every uncountable subset of `ℝ` has a rational cut with uncountably many points on both
sides. -/
private theorem exists_rat_split_uncountable {T : Set ℝ} (hT : ¬ T.Countable) :
    ∃ q : ℚ, ¬ (T ∩ Iio (q : ℝ)).Countable ∧ ¬ (T ∩ Ioi (q : ℝ)).Countable := by
  by_contra h
  push Not at h
  let QL : Set ℚ := {q : ℚ | (T ∩ Iio (q : ℝ)).Countable}
  let QR : Set ℚ := {q : ℚ | (T ∩ Ioi (q : ℝ)).Countable}
  have hcover : ∀ q : ℚ, q ∈ QL ∨ q ∈ QR := by
    intro q
    by_cases hL : q ∈ QL
    · exact Or.inl hL
    · exact Or.inr (h q hL)
  have hQL_ne_univ : QL ≠ univ := by
    intro huniv
    apply hT
    have hsub : T ⊆ ⋃ q : ℚ, (T ∩ Iio (q : ℝ)) := by
      intro x hxT
      obtain ⟨q, hxq⟩ := exists_rat_gt x
      exact mem_iUnion.mpr ⟨q, hxT, hxq⟩
    refine (countable_iUnion fun q : ℚ => ?_).mono hsub
    have hq : q ∈ QL := huniv.symm ▸ mem_univ q
    exact hq
  have hQR_ne_univ : QR ≠ univ := by
    intro huniv
    apply hT
    have hsub : T ⊆ ⋃ q : ℚ, (T ∩ Ioi (q : ℝ)) := by
      intro x hxT
      obtain ⟨q, hqx⟩ := exists_rat_lt x
      exact mem_iUnion.mpr ⟨q, hxT, hqx⟩
    refine (countable_iUnion fun q : ℚ => ?_).mono hsub
    have hq : q ∈ QR := huniv.symm ▸ mem_univ q
    exact hq
  have hQL_ne : QL.Nonempty := by
    have ⟨q, hq⟩ : ∃ q : ℚ, q ∉ QR := by
      by_contra hall; push Not at hall
      exact hQR_ne_univ (eq_univ_iff_forall.mpr hall)
    exact ⟨q, (hcover q).resolve_right hq⟩
  have hQR_ne : QR.Nonempty := by
    have ⟨q, hq⟩ : ∃ q : ℚ, q ∉ QL := by
      by_contra hall; push Not at hall
      exact hQL_ne_univ (eq_univ_iff_forall.mpr hall)
    exact ⟨q, (hcover q).resolve_left hq⟩
  have hle : ∀ a ∈ QL, ∀ b ∈ QR, (a : ℝ) ≤ (b : ℝ) := by
    intro a ha b hb
    by_contra hlt
    have hba : (b : ℝ) < (a : ℝ) := lt_of_not_ge hlt
    apply hT
    have hsub : T ⊆ (T ∩ Iio (a : ℝ)) ∪ (T ∩ Ioi (b : ℝ)) := by
      intro x hxT
      by_cases hxa : x < (a : ℝ)
      · exact Or.inl ⟨hxT, hxa⟩
      · exact Or.inr ⟨hxT, lt_of_lt_of_le hba (not_lt.mp hxa)⟩
    exact (ha.union hb).mono hsub
  let A : Set ℝ := ((↑) : ℚ → ℝ) '' QL
  have hAne : A.Nonempty := hQL_ne.image _
  have hAbdd : BddAbove A := by
    obtain ⟨b, hb⟩ := hQR_ne
    refine ⟨(b : ℝ), ?_⟩
    rintro _ ⟨a, ha, rfl⟩
    exact hle a ha b hb
  let r : ℝ := sSup A
  have hleft : (T ∩ Iio r).Countable := by
    have hsub : T ∩ Iio r ⊆ ⋃ a ∈ QL, (T ∩ Iio (a : ℝ)) := by
      rintro x ⟨hxT, hxr⟩
      obtain ⟨_, ⟨a, ha, rfl⟩, hxa⟩ := (lt_csSup_iff hAbdd hAne).mp hxr
      exact mem_biUnion ha ⟨hxT, hxa⟩
    exact ((countable_univ.mono (subset_univ QL)).biUnion fun a ha => ha).mono hsub
  have hright : (T ∩ Ioi r).Countable := by
    have hsub : T ∩ Ioi r ⊆ ⋃ b ∈ QR, (T ∩ Ioi (b : ℝ)) := by
      rintro x ⟨hxT, hrx⟩
      obtain ⟨b, hrb, hbx⟩ := exists_rat_btwn hrx
      have hbnotL : b ∉ QL := fun hbL =>
        hrb.not_ge (le_csSup hAbdd ⟨b, hbL, rfl⟩)
      exact mem_biUnion ((hcover b).resolve_left hbnotL) ⟨hxT, hbx⟩
    exact ((countable_univ.mono (subset_univ QR)).biUnion fun b hb => hb).mono hsub
  apply hT
  have hsub : T ⊆ (T ∩ Iio r) ∪ {r} ∪ (T ∩ Ioi r) := by
    intro x hxT
    rcases lt_trichotomy x r with hlt | rfl | hgt
    · exact Or.inl (Or.inl ⟨hxT, hlt⟩)
    · exact Or.inl (Or.inr rfl)
    · exact Or.inr ⟨hxT, hgt⟩
  exact ((hleft.union (countable_singleton r)).union hright).mono hsub

/-- Under `◇`, Ostaszewski's space refutes `GruenhageFirstCountableBasis`. -/
theorem not_gruenhageFirstCountableBasis_of_diamond (h : OrdinalCombinatorics.Diamond) :
    ¬ GruenhageFirstCountableBasis := by
  intro hGru
  let X := Ostaszewski.OstaszewskiSpace h
  have hXuncount : ¬ Countable X := by
    intro _
    have hle : #X ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [Ostaszewski.cardinal_ostaszewskiSpace h] at hle
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  have hno_sep : ∀ {S₁ S₂ U : Set X}, ¬ S₁.Countable → ¬ S₂.Countable →
      IsOpen U → S₁ ⊆ U → Disjoint U S₂ → False := by
    intro S₁ S₂ U hS₁ hS₂ hUo hsub hdisj
    rcases isOpen_countable_or_compl_countable h hUo with hUc | hUcc
    · exact hS₁ (hUc.mono hsub)
    · exact hS₂ (hUcc.mono hdisj.subset_compl_left)
  rcases hGru X hXuncount inferInstance inferInstance inferInstance with
      ⟨D, hDu, hDdisc⟩ | ⟨S, T, hSu, ⟨e⟩⟩ | ⟨S, T, hSu, ⟨e⟩⟩
  · -- Case 1: uncountable discrete subspace `D` splits into two disjoint uncountable parts.
    have hDinf : ℵ₀ ≤ #D := by
      have hlt : ℵ₀ < #D := by
        by_contra hle
        exact hDu (Cardinal.le_aleph0_iff_set_countable.mp (not_lt.mp hle))
      exact hlt.le
    have heq : #(D ⊕ D) = #D := by
      simp only [Cardinal.mk_sum, Cardinal.lift_id]
      exact Cardinal.add_eq_self hDinf
    obtain ⟨φ⟩ := Cardinal.eq.mp heq
    let D₁ : Set X := Subtype.val '' (φ '' range Sum.inl)
    let D₂ : Set X := Subtype.val '' (φ '' range Sum.inr)
    have hD₁u : ¬ D₁.Countable := by
      intro hc
      apply hDu
      have hinj : Function.Injective (fun d : D => (φ (Sum.inl d)).val) :=
        fun a b hab => Sum.inl.inj (φ.injective (Subtype.ext hab))
      have hpre : (univ : Set D) ⊆ (fun d : D => (φ (Sum.inl d)).val) ⁻¹' D₁ := fun d _ =>
        ⟨φ (Sum.inl d), ⟨Sum.inl d, ⟨d, rfl⟩, rfl⟩, rfl⟩
      have : Countable D := countable_univ_iff.mp ((hc.preimage hinj).mono hpre)
      exact countable_coe_iff.mp inferInstance
    have hD₂u : ¬ D₂.Countable := by
      intro hc
      apply hDu
      have hinj : Function.Injective (fun d : D => (φ (Sum.inr d)).val) :=
        fun a b hab => Sum.inr.inj (φ.injective (Subtype.ext hab))
      have hpre : (univ : Set D) ⊆ (fun d : D => (φ (Sum.inr d)).val) ⁻¹' D₂ := fun d _ =>
        ⟨φ (Sum.inr d), ⟨Sum.inr d, ⟨d, rfl⟩, rfl⟩, rfl⟩
      have : Countable D := countable_univ_iff.mp ((hc.preimage hinj).mono hpre)
      exact countable_coe_iff.mp inferInstance
    have hdisj : Disjoint D₁ D₂ := by
      rw [disjoint_left]
      rintro x ⟨a, ⟨_, ⟨d₁, rfl⟩, rfl⟩, rfl⟩ ⟨b, ⟨_, ⟨d₂, rfl⟩, rfl⟩, hba⟩
      have hab : φ (Sum.inl d₁) = φ (Sum.inr d₂) := Subtype.ext hba.symm
      exact Sum.inl_ne_inr (φ.injective hab)
    have hopen_each : ∀ d : D₁, ∃ U : Set X, IsOpen U ∧ d.val ∈ U ∧ U ∩ D = {d.val} := by
      intro d
      obtain ⟨a, -, hda⟩ := d.property
      have hdD : d.val ∈ D := hda ▸ a.property
      have hsing : IsOpen ({(⟨d.val, hdD⟩ : D)} : Set D) := by
        have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hDdisc
        exact isOpen_discrete _
      obtain ⟨U, hUo, hUD⟩ := isOpen_induced_iff.mp hsing
      have hdU : d.val ∈ U := by
        have : (⟨d.val, hdD⟩ : D) ∈ Subtype.val ⁻¹' U := by rw [hUD]; rfl
        exact this
      refine ⟨U, hUo, hdU, ?_⟩
      ext x
      simp only [mem_inter_iff, mem_singleton_iff]
      constructor
      · rintro ⟨hxU, hxD⟩
        have : (⟨x, hxD⟩ : D) ∈ ({(⟨d.val, hdD⟩ : D)} : Set D) := by rw [← hUD]; exact hxU
        exact congrArg Subtype.val (mem_singleton_iff.mp this)
      · rintro rfl
        exact ⟨hdU, hdD⟩
    choose U hUo hUmem hUint using hopen_each
    refine hno_sep hD₁u hD₂u (isOpen_iUnion hUo)
      (fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, hUmem ⟨x, hx⟩⟩) ?_
    rw [disjoint_left]
    intro x hxU hxD₂
    obtain ⟨d, hxd⟩ := mem_iUnion.mp hxU
    have hxD₂' := hxD₂
    obtain ⟨b, -, hxb⟩ := hxD₂'
    have hxD : x ∈ D := hxb ▸ b.property
    have hxeq : x = d.val := mem_singleton_iff.mp (hUint d ▸ ⟨hxd, hxD⟩)
    exact disjoint_left.mp hdisj d.property (hxeq ▸ hxD₂)
  · -- Case 2: uncountable subspace `S ≃ₜ T ⊆ ℝ`.
    have hTu : ¬ T.Countable := fun hc => by
      have : Countable T := hc.to_subtype
      have : Countable S := Countable.of_equiv T e.symm.toEquiv
      exact hSu (countable_coe_iff.mp inferInstance)
    obtain ⟨q, hL, hR⟩ := exists_rat_split_uncountable hTu
    let A : Set T := {t : T | t.val < (q : ℝ)}
    have hAo : IsOpen A := isOpen_Iio.preimage continuous_subtypeVal
    have hpre_o : IsOpen (e ⁻¹' A) := hAo.preimage e.continuous
    obtain ⟨U, hUo, hUS⟩ := isOpen_induced_iff.mp hpre_o
    let S₁ : Set X := Subtype.val '' (e ⁻¹' A)
    let S₂ : Set X := Subtype.val '' (e ⁻¹' {t : T | (q : ℝ) < t.val})
    have hS₁u : ¬ S₁.Countable := fun hc => hL <| by
      have hsub : T ∩ Iio (q : ℝ) ⊆ (fun x : S => (e x).val) '' (Subtype.val ⁻¹' S₁) := by
        rintro y ⟨hyT, hyq⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, by simp only [Homeomorph.apply_symm_apply]⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, rfl⟩
        change (e (e.symm ⟨y, hyT⟩)).val < (q : ℝ)
        simpa only [Homeomorph.apply_symm_apply, mem_Iio] using hyq
      exact ((hc.preimage Subtype.val_injective).image _).mono hsub
    have hS₂u : ¬ S₂.Countable := fun hc => hR <| by
      have hsub : T ∩ Ioi (q : ℝ) ⊆ (fun x : S => (e x).val) '' (Subtype.val ⁻¹' S₂) := by
        rintro y ⟨hyT, hyq⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, by simp only [Homeomorph.apply_symm_apply]⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, rfl⟩
        change (q : ℝ) < (e (e.symm ⟨y, hyT⟩)).val
        simpa only [Homeomorph.apply_symm_apply, mem_Ioi] using hyq
      exact ((hc.preimage Subtype.val_injective).image _).mono hsub
    refine hno_sep hS₁u hS₂u hUo ?_ ?_
    · rintro _ ⟨x, hx, rfl⟩
      exact (hUS.symm ▸ hx : x ∈ Subtype.val ⁻¹' U)
    · rw [disjoint_left]
      rintro _ hxU ⟨x, hxR, rfl⟩
      have hxL : (e x).val < (q : ℝ) := by
        have hmem : x ∈ Subtype.val ⁻¹' U := hxU
        rw [hUS] at hmem
        exact hmem
      have hxR' : (q : ℝ) < (e x).val := hxR
      exact (lt_asymm hxL hxR').elim
  · -- Case 3: uncountable subspace `S ≃ₜ T ⊆ SorgenfreyLine`.
    let Treal : Set ℝ := SorgenfreyLine.toReal '' T
    have hTu : ¬ Treal.Countable := fun hc => by
      have hTc : T.Countable :=
        (hc.preimage SorgenfreyLine.toReal.injective).mono (subset_preimage_image _ _)
      have : Countable T := hTc.to_subtype
      have : Countable S := Countable.of_equiv T e.symm.toEquiv
      exact hSu (countable_coe_iff.mp inferInstance)
    obtain ⟨q, hL, hR⟩ := exists_rat_split_uncountable hTu
    let qS : TopologyByExample.SorgenfreyLine := SorgenfreyLine.toReal.symm (q : ℝ)
    let A : Set T := {t : T | qS ≤ t.val}
    have hAo : IsOpen A := (SorgenfreyLine.isOpen_Ici qS).preimage continuous_subtypeVal
    have hpre_o : IsOpen (e ⁻¹' A) := hAo.preimage e.continuous
    obtain ⟨U, hUo, hUS⟩ := isOpen_induced_iff.mp hpre_o
    let S₁ : Set X := Subtype.val '' (e ⁻¹' A)
    let S₂ : Set X := Subtype.val '' (e ⁻¹' {t : T | t.val < qS})
    have hS₁u : ¬ S₁.Countable := fun hc => hR <| by
      have hsub : Treal ∩ Ioi (q : ℝ) ⊆
          (fun x : S => SorgenfreyLine.toReal (e x).val) '' (Subtype.val ⁻¹' S₁) := by
        rintro _ ⟨⟨y, hyT, rfl⟩, hyq⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, by simp only [Homeomorph.apply_symm_apply]⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, rfl⟩
        change qS ≤ (e (e.symm ⟨y, hyT⟩)).val
        rw [e.apply_symm_apply, ← SorgenfreyLine.toReal_le_toReal]
        simpa only [map_ratCast, qS] using hyq.le
      exact ((hc.preimage Subtype.val_injective).image _).mono hsub
    have hS₂u : ¬ S₂.Countable := fun hc => hL <| by
      have hsub : Treal ∩ Iio (q : ℝ) ⊆
          (fun x : S => SorgenfreyLine.toReal (e x).val) '' (Subtype.val ⁻¹' S₂) := by
        rintro _ ⟨⟨y, hyT, rfl⟩, hyq⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, by simp only [Homeomorph.apply_symm_apply]⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, rfl⟩
        change (e (e.symm ⟨y, hyT⟩)).val < qS
        rw [e.apply_symm_apply, ← SorgenfreyLine.toReal_lt_toReal]
        simpa only [map_ratCast, mem_Iio, qS] using hyq
      exact ((hc.preimage Subtype.val_injective).image _).mono hsub
    refine hno_sep hS₁u hS₂u hUo ?_ ?_
    · rintro _ ⟨x, hx, rfl⟩
      exact (hUS.symm ▸ hx : x ∈ Subtype.val ⁻¹' U)
    · rw [disjoint_left]
      rintro _ hxU ⟨x, hxL, rfl⟩
      have hxR : qS ≤ (e x).val := by
        have hmem : x ∈ Subtype.val ⁻¹' U := hxU
        rw [hUS] at hmem
        exact hmem
      have hxL' : (e x).val < qS := hxL
      exact (not_lt_of_ge hxR hxL').elim

end TopologyByExample.OpenProblems.Solutions.AgySetTheorySuslinOstaszewski

end
end _Consolidated_002

-- Source: Escape.lean
section _Consolidated_003

/-!
# Sequentially compact factors with a prescribed missing ultrafilter limit

A formalisation of the known CH counterexample (the negative direction under CH) related to
TBE-OP-0011, due to
J. E. Vaughan, *Products of perfectly normal, sequentially compact spaces*,
J. London Math. Soc. (2) 14 (1976), 517–520, doi:10.1112/jlms/s2-14.3.517.
We give a direct construction in a Boolean cube. This does not resolve TBE-OP-0011: we do not
address the ZFC question or consistency of the positive direction.

For each free ultrafilter on the naturals build a space whose distinguished sequence
cannot converge along it. Under CH, schedule the sequences of countable ordinals so
that each is treated at some stage above its range. At a stage where no previous
clopen set captures a subsequence, partition the previous points according to the
first clopen set in a countable enumeration containing them. A union of cells captures
a subsequence while still avoiding the ultrafilter.

Use the first clopen set hit infinitely often to extract a subsequence. Its
members agree eventually with the limit on each earlier coordinate. Each later
coordinate preserves convergence because membership of an earlier point in
its cell of the partition depends on only finitely many earlier coordinates.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

noncomputable section
open Set Filter Function Topology Cardinal
open scoped Ordinal

namespace TopologyByExample.OpenProblems.Solutions.Escape

private abbrev I := OmegaOne

private theorem schedule (ch : Cardinal.continuum.{0} = ℵ₁) :
    ∃ s : I → ℕ → I, ∀ u : ℕ → I, ∃ i, s i = u ∧ ∀ n, u n < i := by
  have hi : #I = 𝔠 := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [mk_toType, Ordinal.card_omega, ch]
  have he : #((ℕ → I) × I) = #I := by
    simp only [mk_prod, mk_arrow, lift_id, hi, mk_nat, continuum_power_aleph0,
      mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine ⟨fun i ↦ (e.symm i).1, fun u ↦ ?_⟩
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range u)
  have h : ∃ b, a < e (u, b) := by
    by_contra! h
    have hc : (range (fun b ↦ e (u, b))).Countable :=
      (OmegaOne.countable_Iic a).mono (by rintro _ ⟨b, rfl⟩; exact h b)
    exact not_countable_univ (α := I) ((hc.preimage
      (show Injective (fun b ↦ e (u, b)) from fun _ _ h ↦ (Prod.mk.inj (e.injective h)).2)).mono
        (fun x _ ↦ show e (u, x) ∈ range (fun b ↦ e (u, b)) from ⟨x, rfl⟩))
  obtain ⟨b, hb⟩ := h
  exact ⟨e (u, b), by simp, fun n ↦ lt_of_le_of_lt (ha (mem_range_self n)) hb⟩

private abbrev Free := {p : Ultrafilter ℕ // (p : Filter ℕ) ≤ atTop}

private theorem split (p : Ultrafilter ℕ) (v : ℕ → ℕ) (hv : Tendsto v atTop atTop) :
    ∃ D : Set ℕ, D ∉ p ∧ ∃ᶠ n in atTop, v n ∈ D := by
  obtain ⟨φ, hφ, h⟩ := strictMono_subseq_of_tendsto_atTop hv
  let D := range (fun k ↦ v (φ (2 * k)))
  rcases p.mem_or_compl_mem D with hd | hd
  · refine ⟨Dᶜ, fun hc ↦ ?_, frequently_atTop.mpr fun n ↦
      ⟨φ (2 * n + 1), le_trans (by simp only [id]; omega) (hφ.id_le _), ?_⟩⟩
    · obtain ⟨_, ha, hb⟩ := Ultrafilter.nonempty_of_mem (inter_mem hd hc)
      exact hb ha
    · rintro ⟨k, hk⟩
      have := h.injective hk
      omega
  · refine ⟨D, fun hc ↦ ?_, frequently_atTop.mpr fun n ↦
      ⟨φ (2 * n), le_trans (by simp only [id]; omega) (hφ.id_le _), n, rfl⟩⟩
    obtain ⟨_, ha, hb⟩ := Ultrafilter.nonempty_of_mem (inter_mem hc hd)
    exact hb ha

private def e : ℕ ↪ I := Infinite.natEmbedding I

private theorem small (p : Free) (x : I) : ∀ᶠ n in (p.val : Filter ℕ), e n ≠ x := by
  apply p.property
  by_cases h : ∃ n, e n = x
  · obtain ⟨n, rfl⟩ := h
    exact (eventually_gt_atTop n).mono fun _ hm ↦ e.injective.ne hm.ne'
  · exact Eventually.of_forall (not_exists.mp h)

/-- The first member of an enumeration containing a point has a locally constant
index, provided the point is covered. -/
private theorem ranks {i : I} (B : ℕ → Set I) (hb : ∀ x < i, ∃ k, x ∈ B k) :
    ∃ r : I → ℕ, (∀ x < i, x ∈ B (r x)) ∧
    ∀ x < i, ∀ v : ℕ → I, (∀ᶠ n in atTop, v n < i) →
      (∀ k, ∀ᶠ n in atTop, v n ∈ B k ↔ x ∈ B k) → ∀ᶠ n in atTop, r (v n) = r x := by
  classical
  let r (x : I) := if h : x < i then Nat.find (hb x h) else 0
  have mem (x) (h : x < i) : x ∈ B (r x) := by
    simpa only [r, dite_eq_left h] using Nat.find_spec (hb x h)
  have least (x) (h : x < i) (k) (hk : x ∈ B k) : r x ≤ k := by
    simpa only [r, dite_eq_left h] using Nat.find_min' (hb x h) hk
  refine ⟨r, mem, fun x hx v hv ha ↦ ?_⟩
  have hfin : ∀ᶠ n in atTop, ∀ k ∈ Iic (r x), v n ∈ B k ↔ x ∈ B k :=
    (eventually_all_finite (finite_Iic _)).mpr fun k _ ↦ ha k
  filter_upwards [hv, hfin] with n hn hn'
  have h := least _ hn _ ((hn' _ (mem_Iic.mpr le_rfl)).mpr (mem _ hx))
  exact le_antisymm h (least _ hx _ ((hn' _ h).mp (mem _ hn)))

/-- One coordinate of the cube. It omits almost all terms of the distinguished
sequence along the given ultrafilter, captures the scheduled sequence if still
needed, and respects limits already determined by the earlier coordinates. -/
private structure Stage (p : Free) (i : I) (u : ℕ → I) (a : ∀ j, j < i → Set I)
    (U : Set I) : Prop where
  diag : i ∈ U
  bound : U ⊆ Iic i
  avoid : ∀ᶠ n in (p.val : Filter ℕ), e n ∉ U
  capture : (∀ j (h : j < i), j ∈ a j h) → (∀ n, u n < i) →
    (∀ j (h : j < i), ∀ᶠ n in atTop, u n ∉ a j h) → ∃ᶠ n in atTop, u n ∈ U
  stable : ∀ x < i, ∀ v : ℕ → I, (∀ᶠ n in atTop, v n < i) →
    (∀ j (h : j < i), ∀ᶠ n in atTop, v n ∈ a j h ↔ x ∈ a j h) →
    ∀ᶠ n in atTop, v n ∈ U ↔ x ∈ U

private theorem step (p : Free) (i : I) (u : ℕ → I) (a : ∀ j, j < i → Set I) :
    ∃ U, Stage p i u a U := by
  by_cases h : (∀ j (h : j < i), j ∈ a j h) ∧ (∀ n, u n < i) ∧
      (∀ j (h : j < i), ∀ᶠ n in atTop, u n ∉ a j h)
  · obtain ⟨hd, hu, he⟩ := h
    obtain ⟨g, hg⟩ := Set.Countable.exists_surjective
      (show (Iio i).Nonempty from ⟨u 0, hu 0⟩) (OmegaOne.countable_Iio i)
    let B := fun k ↦ a (g k).val (g k).property
    have cover : ∀ x < i, ∃ k, x ∈ B k := by
      intro x hx
      obtain ⟨k, hk⟩ := hg ⟨x, hx⟩
      exact ⟨k, by simpa only [B, hk] using hd x hx⟩
    obtain ⟨r, hr, hs⟩ := ranks B cover
    have ht : Tendsto (r ∘ u) atTop atTop := by
      refine tendsto_atTop.2 fun m ↦ ?_
      have hf : ∀ᶠ n in atTop, ∀ k ∈ Iic m, u n ∉ B k :=
        (eventually_all_finite (finite_Iic _)).mpr fun k _ ↦ he _ _
      filter_upwards [hf] with n hn
      exact le_of_not_ge fun h ↦ hn _ h (hr _ (hu n))
    obtain ⟨D, hD, hf⟩ := split (p.val.map (r ∘ e)) _ ht
    refine ⟨insert i {x | x < i ∧ r x ∈ D}, ⟨mem_insert _ _, ?_, ?_, ?_, ?_⟩⟩
    · rintro x (rfl | h)
      · exact mem_Iic.mpr le_rfl
      · exact h.1.le
    · have hm : ∀ᶠ n in (p.val : Filter ℕ), r (e n) ∉ D :=
        (p.val.mem_or_compl_mem ((r ∘ e) ⁻¹' D)).resolve_left hD
      filter_upwards [small p i, hm] with n hn hm'
      exact fun h ↦ h.elim hn fun h ↦ hm' h.2
    · exact fun _ _ _ ↦ hf.mono fun n hn ↦ Or.inr ⟨hu n, hn⟩
    · intro x hx v hv ha
      filter_upwards [hv, hs x hx v hv (fun k ↦ ha _ _)] with n hn hn'
      simp only [mem_insert_iff, hn.ne, hx.ne, mem_ofPred_eq, hn, hx, hn',
        true_and, false_or]
  · refine ⟨{i}, ⟨mem_singleton _, singleton_subset_iff.mpr (mem_Iic.mpr le_rfl),
      small p i, ?_, ?_⟩⟩
    · exact fun hd hu he ↦ (h ⟨hd, hu, he⟩).elim
    · intro x hx v hv _
      exact hv.mono fun _ hn ↦ iff_of_false hn.ne hx.ne

private def cells (p : Free) (s : I → ℕ → I) : I → Set I :=
  wellFounded_lt.fix fun i a ↦ (step p i (s i) a).choose

private theorem stage (p : Free) (s : I → ℕ → I) (i : I) :
    Stage p i (s i) (fun j _ ↦ cells p s j) (cells p s i) := by
  unfold cells
  rw [WellFounded.fix_eq]
  exact (step _ _ _ _).choose_spec

private theorem first (p : Free) (s : I → ℕ → I)
    (hs : ∀ u : ℕ → I, ∃ i, s i = u ∧ ∀ n, u n < i) (u : ℕ → I) :
    ∃ i, (∃ᶠ n in atTop, u n ∈ cells p s i) ∧
      ∀ j < i, ∀ᶠ n in atTop, u n ∉ cells p s j := by
  let A := {i | ∃ᶠ n in atTop, u n ∈ cells p s i}
  have ha : A.Nonempty := by
    by_contra h
    obtain ⟨i, rfl, hi⟩ := hs u
    exact h ⟨i, (stage p s i).capture (fun j _ ↦ (stage p s j).diag) hi
      (fun j _ ↦ not_frequently.mp fun hj ↦ h ⟨j, hj⟩)⟩
  refine ⟨wellFounded_lt.min A ha, wellFounded_lt.min_mem A ha, fun j hj ↦ ?_⟩
  exact not_frequently.mp fun h ↦ wellFounded_lt.not_lt_min A h hj

private theorem subsequence (p : Free) (s : I → ℕ → I)
    (hs : ∀ u : ℕ → I, ∃ i, s i = u ∧ ∀ n, u n < i) (u : ℕ → I) :
    ∃ i, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ j, ∀ᶠ n in atTop, u (φ n) ∈ cells p s j ↔ i ∈ cells p s j := by
  obtain ⟨i, hi, hmin⟩ := first p s hs u
  obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop hi
  refine ⟨i, φ, hφ, fun j ↦ ?_⟩
  refine wellFounded_lt.induction (C := fun k : I ↦
    ∀ᶠ n in atTop, u (φ n) ∈ cells p s k ↔ i ∈ cells p s k) j ?_
  intro j ih
  rcases lt_trichotomy j i with hj | rfl | hj
  · exact (hφ.tendsto_atTop.eventually (hmin j hj)).mono fun _ hn ↦
      iff_of_false hn fun h' ↦ hj.not_ge ((stage p s j).bound h')
  · exact Eventually.of_forall fun n ↦ iff_of_true (h n) (stage p s _).diag
  · exact (stage p s j).stable i hj _ (Eventually.of_forall fun n ↦
      lt_of_le_of_lt ((stage p s i).bound (h n)) hj) ih

open scoped Classical in
private def point (p : Free) (s : I → ℕ → I) (i : I) : I → Bool :=
  fun j ↦ decide (i ∈ cells p s j)

private abbrev Factor (s : I → ℕ → I) (p : Free) := ↥(range (point p s))

private def embed (s : I → ℕ → I) (p : Free) (i : I) : Factor s p :=
  ⟨point p s i, mem_range_self i⟩

private theorem compact (s : I → ℕ → I)
    (hs : ∀ u : ℕ → I, ∃ i, s i = u ∧ ∀ n, u n < i) (p : Free) :
    SeqCompactSpace (Factor s p) := by
  apply isSeqCompact_univ_iff.mp
  intro x _
  choose u hu using fun n ↦ (x n).property
  obtain ⟨i, φ, hφ, h⟩ := subsequence p s hs u
  refine ⟨embed s p i, mem_univ _, φ, hφ, tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr ?_)⟩
  intro j
  apply tendsto_const_nhds.congr'
  filter_upwards [h j] with n hn
  change point p s i j = (x (φ n)).val j
  rw [← hu]
  exact decide_eq_decide.mpr hn.symm

/-- Under CH the product of sequentially compact Tychonoff spaces need not
be countably compact. Each candidate ultrafilter limit fails in its own factor. -/
public theorem negative (ch : Cardinal.continuum.{0} = ℵ₁) :
    ¬ SetTheoreticFlagship.ScarboroughStoneProblem := by
  intro hall
  obtain ⟨s, hs⟩ := schedule ch
  have := hall Free (Factor s) fun p ↦ ⟨inferInstance, inferInstance, compact s hs p⟩
  let x : ℕ → ∀ p, Factor s p := fun n p ↦ embed s p (e n)
  obtain ⟨y, _, hy⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt x (by simp)
  obtain ⟨q, hq, ht⟩ := mapClusterPt_iff_ultrafilter.mp hy
  let p : Free := ⟨q, hq⟩
  obtain ⟨i, hi⟩ := (y p).property
  have h := tendsto_pi_nhds.mp (tendsto_subtype_rng.mp (tendsto_pi_nhds.mp ht p)) i
  have h' : ∀ᶠ n in (q : Filter ℕ), point p s (e n) i = (y p).val i :=
    h.eventually (show ∀ᶠ b in 𝓝 ((y p).val i), b = (y p).val i by
      rw [nhds_discrete]
      exact eventually_pure.mpr rfl)
  obtain ⟨n, hn, hn'⟩ := (h'.and (stage p s i).avoid).exists
  rw [← hi] at hn
  simp only [point, hn', decide_false, (stage p s i).diag, decide_true, Bool.false_eq_true] at hn

/-- The library's countable transitive model certificate for the hypothesis of
`negative`. The certified sentence expresses CH. -/
public def chConsistent : Forcing.ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  Forcing.chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.Escape

end
end _Consolidated_003

-- Source: TbeOp0006.lean
section _Consolidated_004

/-!
# Michael's Lindelöf product problem under CH (TBE-OP-0006)

Formalizes the classic Continuum Hypothesis construction of a regular `T₁` Lindelöf space `X`
whose product with the irrationals `ℕ → ℕ` is not Lindelöf, due to E. Michael (*Paracompactness
and the Lindelöf property in finite and countable Cartesian products*, Compositio Math. 23 (1971),
199–214; building on his 1963 Michael line).

Working inside Cantor space `C = ℕ → Bool`, let `Q` be the countable dense set of eventually-false
sequences and let `encode : (ℕ → ℕ) → C` send a sequence of run-lengths of `false` to the
corresponding sequence with infinitely many `true` entries. Every open set `U ⊆ C` containing `Q`
pulls back along `encode` to a dense open subset of `ℕ → ℕ`. Under CH (`𝔠 = ℵ₁`), there are at
most `ℵ₁` open subsets of `C` containing `Q`; a transfinite recursion of length `ω₁` using the
Baire property of `ℕ → ℕ` selects distinct points `f α : ℕ → ℕ` such that `encode (f α)` lies in
all earlier open supersets of `Q`. Equipping `Q ⊕ ω₁` with the Michael-type topology (isolating
each point of `ω₁` and keeping `C`-neighbourhoods at `Q`) gives a zero-dimensional (hence regular
`T₁`) Lindelöf space `X`, while `{(inr α, f α) | α < ω₁}` is an uncountable closed discrete subset
of `X × (ℕ → ℕ)`.

Combined with the library's certified consistency of CH (`Forcing.chIndependentOfZFC`), this gives
a consistent positive resolution (`side: consistent`) of `TBE-OP-0006`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0006

open TopologyByExample.OpenProblems.SetTheoreticFlagship

private abbrev Cantor := ℕ → Bool
private abbrev Baire := ℕ → ℕ

/-- The countable dense subset of `ℕ → Bool` consisting of eventually-`false` sequences. -/
private def QSet : Set Cantor :=
  {x : Cantor | ∃ N : ℕ, ∀ n ≥ N, x n = false}

private theorem countable_QSet : QSet.Countable := by
  have hsub : QSet ⊆ ⋃ N : ℕ, {x : Cantor | ∀ n ≥ N, x n = false} := by
    intro x ⟨N, hN⟩
    exact mem_iUnion.mpr ⟨N, hN⟩
  refine (countable_iUnion fun N => ?_).mono hsub
  have hinj : Function.Injective (fun x : {x : Cantor // ∀ n ≥ N, x n = false} =>
      fun i : Fin N => x.val i.val) := by
    rintro ⟨x, hx⟩ ⟨y, hy⟩ hxy
    apply Subtype.ext
    funext n
    by_cases hn : n < N
    · exact congrFun hxy ⟨n, hn⟩
    · have hge : n ≥ N := le_of_not_gt hn
      exact (hx n hge).trans (hy n hge).symm
  have : Countable {x : Cantor // ∀ n ≥ N, x n = false} := hinj.countable
  exact Set.to_countable _

/-- Cumulative positions of the `true` entries coded by run lengths `f : ℕ → ℕ`. -/
private def truePos (f : Baire) : ℕ → ℕ
  | 0 => f 0
  | k + 1 => truePos f k + f (k + 1) + 1

private theorem truePos_strictMono (f : Baire) : StrictMono (truePos f) :=
  strictMono_nat_of_lt_succ fun k => by simp only [truePos, Order.lt_add_one_iff,
      le_add_iff_nonneg_right, zero_le]

private theorem le_truePos (f : Baire) (k : ℕ) : k ≤ truePos f k := by
  induction k with
  | zero => exact Nat.zero_le _
  | succ k ih =>
    simp only [truePos]
    omega

private theorem truePos_congr {f g : Baire} {k : ℕ} (h : ∀ j ≤ k, f j = g j) :
    truePos f k = truePos g k := by
  induction k with
  | zero => exact h 0 le_rfl
  | succ k ih =>
    simp only [truePos, ih fun j hj => h j (Nat.le_succ_of_le hj), h (k + 1) le_rfl]

/-- Continuous injection from Baire space `ℕ → ℕ` into `Cantor \ QSet`. -/
private def encode (f : Baire) : Cantor :=
  fun n => decide (∃ k ≤ n, truePos f k = n)

private theorem encode_truePos (f : Baire) (k : ℕ) : encode f (truePos f k) = true := by
  simp only [encode, decide_eq_true_eq]
  exact ⟨k, le_truePos f k, rfl⟩

private theorem encode_eq_true_iff (f : Baire) (n : ℕ) :
    encode f n = true ↔ ∃ k, truePos f k = n := by
  simp only [encode, decide_eq_true_eq]
  exact ⟨fun ⟨k, _, hk⟩ => ⟨k, hk⟩, fun ⟨k, hk⟩ => ⟨k, hk ▸ le_truePos f k, hk⟩⟩

private theorem encode_not_mem_QSet (f : Baire) : encode f ∉ QSet := by
  rintro ⟨N, hN⟩
  have h1 : encode f (truePos f N) = true := encode_truePos f N
  have h2 : encode f (truePos f N) = false := hN (truePos f N) (le_truePos f N)
  rw [h1] at h2
  exact Bool.noConfusion h2

private theorem encode_congr {f g : Baire} {n : ℕ} (h : ∀ j ≤ n, f j = g j) :
    encode f n = encode g n := by
  simp only [encode]
  congr 1
  refine propext ⟨?_, ?_⟩
  · rintro ⟨k, hk, heq⟩
    exact ⟨k, hk, (truePos_congr fun j hj => h j (hj.trans hk)).symm.trans heq⟩
  · rintro ⟨k, hk, heq⟩
    exact ⟨k, hk, (truePos_congr fun j hj => h j (hj.trans hk)).trans heq⟩

private theorem continuous_encode : Continuous encode := by
  refine continuous_pi fun n => ?_
  have hfactor : (fun f : Baire => encode f n) =
      (fun v : Fin (n + 1) → ℕ =>
        encode (fun j => if hj : j < n + 1 then v ⟨j, hj⟩ else 0) n) ∘
      (fun f : Baire => fun i : Fin (n + 1) => f i.val) := by
    funext f
    simp only [Function.comp_apply]
    apply encode_congr
    intro j hj
    have hlt : j < n + 1 := Nat.lt_succ_of_le hj
    simp only [hlt, ↓reduceDIte]
  rw [hfactor]
  exact continuous_of_discreteTopology.comp (continuous_pi fun i => continuous_apply i.val)

private theorem truePos_eq_of_encode_eq {f g : Baire} (h : encode f = encode g) :
    ∀ k, truePos f k = truePos g k := by
  intro k
  induction k using Nat.strong_induction_on with
  | ind k ih =>
    have h1 : ∃ j, truePos g j = truePos f k :=
      (encode_eq_true_iff g _).mp (congrFun h.symm (truePos f k) ▸ encode_truePos f k)
    have h2 : ∃ j, truePos f j = truePos g k :=
      (encode_eq_true_iff f _).mp (congrFun h (truePos g k) ▸ encode_truePos g k)
    obtain ⟨j1, hj1⟩ := h1
    obtain ⟨j2, hj2⟩ := h2
    have hle1 : k ≤ j1 := by
      by_contra hlt
      have hlt' : j1 < k := Nat.lt_of_not_ge hlt
      have heq : truePos f j1 = truePos f k := (ih j1 hlt').trans hj1
      exact hlt'.ne ((truePos_strictMono f).injective heq)
    have hle2 : k ≤ j2 := by
      by_contra hlt
      have hlt' : j2 < k := Nat.lt_of_not_ge hlt
      have heq : truePos g j2 = truePos g k := (ih j2 hlt').symm.trans hj2
      exact hlt'.ne ((truePos_strictMono g).injective heq)
    have hle_fg : truePos g k ≤ truePos f k := hj1 ▸ (truePos_strictMono g).monotone hle1
    have hle_gf : truePos f k ≤ truePos g k := hj2 ▸ (truePos_strictMono f).monotone hle2
    exact le_antisymm hle_gf hle_fg

private theorem injective_encode : Function.Injective encode := by
  intro f g h
  have hpos := truePos_eq_of_encode_eq h
  funext k
  cases k with
  | zero => exact hpos 0
  | succ k =>
    have h1 := hpos (k + 1)
    have h0 := hpos k
    simp only [truePos] at h1
    omega

/-- Cylinder neighbourhood of `f` on the first `m` coordinates. -/
private def cyl (m : ℕ) (f : Baire) : Set Baire :=
  {g : Baire | ∀ i < m, g i = f i}

private theorem mem_cyl (m : ℕ) (f : Baire) : f ∈ cyl m f := fun _ _ => rfl

private theorem isOpen_cyl (m : ℕ) (f : Baire) : IsOpen (cyl m f) := by
  have heq : cyl m f = ⋂ i : Fin m, (fun g : Baire => g i.val) ⁻¹' {f i.val} := by
    ext g
    simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff, Fin.forall_iff]
  rw [heq]
  exact isOpen_iInter_of_finite fun i =>
    (isOpen_discrete ({f i.val} : Set ℕ)).preimage (continuous_apply i.val)

private theorem exists_cyl_subset {W : Set Baire} {f : Baire} (hW : IsOpen W) (hf : f ∈ W) :
    ∃ m : ℕ, cyl m f ⊆ W := by
  rw [isOpen_pi_iff] at hW
  obtain ⟨I, u, hu, hsub⟩ := hW f hf
  refine ⟨I.sup id + 1, fun g hg => hsub ?_⟩
  intro i hi
  have hlt : i < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  rw [hg i hlt]
  exact (hu i hi).2

/-- Every open superset of `QSet` in `Cantor` pulls back to a dense open set in `Baire`. -/
private theorem dense_preimage_encode {U : Set Cantor} (hU : IsOpen U) (hQ : QSet ⊆ U) :
    Dense (encode ⁻¹' U) := by
  rw [dense_iff_inter_open]
  intro W hW ⟨f₀, hf₀⟩
  obtain ⟨m, hm⟩ := exists_cyl_subset hW hf₀
  let c₀ : Cantor := fun n => decide (∃ k < m, truePos f₀ k = n)
  have hc₀Q : c₀ ∈ QSet := by
    refine ⟨(Finset.range m).sup (truePos f₀) + 1, fun n hn => ?_⟩
    simp only [c₀, decide_eq_false_iff_not]
    rintro ⟨k, hk, rfl⟩
    have hle : truePos f₀ k ≤ (Finset.range m).sup (truePos f₀) :=
      Finset.le_sup (Finset.mem_range.mpr hk)
    omega
  have hc₀U : c₀ ∈ U := hQ hc₀Q
  rw [isOpen_pi_iff] at hU
  obtain ⟨I, u, hu, hsubU⟩ := hU c₀ hc₀U
  let N : ℕ := I.sup id + 1
  let f : Baire := fun k => if k < m then f₀ k else N
  have hfW : f ∈ W := hm fun i hi => by simp only [hi, ↓reduceIte, f]
  have hfU : encode f ∈ U := by
    refine hsubU fun n hn => ?_
    have hnN : n < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hn)
    have hagree : encode f n = c₀ n := by
      apply Bool.eq_iff_iff.mpr
      rw [encode_eq_true_iff]
      simp only [c₀, decide_eq_true_eq]
      constructor
      · rintro ⟨k, hk⟩
        by_cases hkm : k < m
        · refine ⟨k, hkm, ?_⟩
          rw [← hk]
          exact truePos_congr fun j hj => by simp only [lt_of_le_of_lt hj hkm, ↓reduceIte, f]
        · exfalso
          have hmk : m ≤ k := le_of_not_gt hkm
          have hge : N ≤ truePos f m := by
            cases m with
            | zero => simp only [truePos, not_lt_zero, ↓reduceIte, Std.le_refl, f]
            | succ m' =>
              simp only [truePos, f, lt_self_iff_false, ↓reduceIte]
              omega
          have hle : truePos f m ≤ truePos f k := (truePos_strictMono f).monotone hmk
          omega
      · rintro ⟨k, hkm, hk⟩
        refine ⟨k, ?_⟩
        rw [← hk]
        exact truePos_congr fun j hj => by simp only [lt_of_le_of_lt hj hkm, ↓reduceIte, f]
    rw [hagree]
    exact (hu n hn).2
  exact ⟨f, hfW, hfU⟩

/-- Direct Baire category theorem for `ℕ → ℕ`: any countable intersection of dense open sets
is nonempty. -/
private theorem baire_iInter_nonempty (W : ℕ → Set Baire)
    (hopen : ∀ n, IsOpen (W n)) (hdense : ∀ n, Dense (W n)) :
    (⋂ n, W n).Nonempty := by
  have step : ∀ n (m : ℕ) (f : Baire),
      ∃ p : ℕ × Baire, m < p.1 ∧ p.2 ∈ cyl m f ∧ cyl p.1 p.2 ⊆ W n := by
    intro n m f
    obtain ⟨g, hgC, hgW⟩ := dense_iff_inter_open.mp (hdense n) (cyl m f) (isOpen_cyl m f)
      ⟨f, mem_cyl m f⟩
    obtain ⟨k, hk⟩ := exists_cyl_subset (hopen n) hgW
    refine ⟨(max (m + 1) k, g), by omega, hgC, fun h hh => hk fun i hi => hh i (by omega)⟩
  let seq : ℕ → ℕ × Baire := Nat.rec (0, fun _ => 0) fun n prev =>
    (step n prev.1 prev.2).choose
  have hstep : ∀ n, (seq n).1 < (seq (n + 1)).1 ∧
      (seq (n + 1)).2 ∈ cyl (seq n).1 (seq n).2 ∧
      cyl (seq (n + 1)).1 (seq (n + 1)).2 ⊆ W n := fun n =>
    (step n (seq n).1 (seq n).2).choose_spec
  have hmono : StrictMono (fun n => (seq n).1) := strictMono_nat_of_lt_succ fun n => (hstep n).1
  have hge_id : ∀ n, n ≤ (seq n).1 := fun n => by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => have := (hstep n).1; omega
  have hcompat : ∀ a b, a ≤ b → ∀ i < (seq a).1, (seq b).2 i = (seq a).2 i := by
    intro a b hab
    induction b with
    | zero =>
      have ha : a = 0 := Nat.eq_zero_of_le_zero hab
      subst ha
      intro _ _; rfl
    | succ b ih =>
      rcases Nat.eq_or_lt_of_le hab with rfl | hlt
      · intro _ _; rfl
      · intro i hi
        have hab' : a ≤ b := Nat.le_of_lt_succ hlt
        have hlt_b : i < (seq b).1 := lt_of_lt_of_le hi (hmono.monotone hab')
        exact ((hstep b).2.1 i hlt_b).trans (ih hab' i hi)
  let f : Baire := fun i => (seq (i + 1)).2 i
  refine ⟨f, mem_iInter.mpr fun n => (hstep n).2.2 fun i hi => ?_⟩
  by_cases hle : i + 1 ≤ n + 1
  · have hlt_i : i < (seq (i + 1)).1 := lt_of_lt_of_le (Nat.lt_succ_self i) (hge_id (i + 1))
    exact (hcompat (i + 1) (n + 1) hle i hlt_i).symm
  · exact hcompat (n + 1) (i + 1) (le_of_not_ge hle) i hi

/-- The complement of a singleton in `ℕ → ℕ` is dense open. -/
private theorem dense_compl_singleton (g : Baire) : Dense ({g}ᶜ : Set Baire) := by
  rw [dense_iff_inter_open]
  intro W hW ⟨f, hf⟩
  obtain ⟨m, hm⟩ := exists_cyl_subset hW hf
  let h : Baire := fun i => if i < m then f i else g i + 1
  refine ⟨h, hm fun i hi => by simp only [hi, ↓reduceIte, h], ?_⟩
  intro heq
  have := congrFun heq m
  simp only [lt_self_iff_false, ↓reduceIte, Nat.add_eq_left, one_ne_zero, h] at this

/-- Any countable family of open supersets of `QSet` and any countable set of forbidden Baire
points leaves a point of `ℕ → ℕ` whose `encode`-image lies in all of them. -/
private theorem exists_baire_avoiding {ι : Type} [Countable ι]
    (U : ι → Set Cantor) (hUopen : ∀ i, IsOpen (U i)) (hUQ : ∀ i, QSet ⊆ U i)
    (F : Set Baire) (hF : F.Countable) :
    ∃ f : Baire, f ∉ F ∧ ∀ i, encode f ∈ U i := by
  have : Countable F := hF.to_subtype
  let J := Option (ι ⊕ F)
  have : Countable J := inferInstance
  let W : J → Set Baire := fun j => match j with
    | none => univ
    | some (Sum.inl i) => encode ⁻¹' U i
    | some (Sum.inr x) => {x.val}ᶜ
  have hWopen : ∀ j, IsOpen (W j) := by
    rintro (_ | i | x)
    · exact isOpen_univ
    · exact (hUopen i).preimage continuous_encode
    · exact isClosed_singleton.isOpen_compl
  have hWdense : ∀ j, Dense (W j) := by
    rintro (_ | i | x)
    · exact dense_univ
    · exact dense_preimage_encode (hUopen i) (hUQ i)
    · exact dense_compl_singleton x.val
  obtain ⟨e, he⟩ := exists_surjective_nat J
  obtain ⟨f, hf⟩ := baire_iInter_nonempty (fun n => W (e n))
    (fun n => hWopen (e n)) (fun n => hWdense (e n))
  refine ⟨f, ?_, ?_⟩
  · intro hfF
    obtain ⟨n, hn⟩ := he (some (Sum.inr ⟨f, hfF⟩))
    have hmem : f ∈ W (e n) := mem_iInter.mp hf n
    rw [hn] at hmem
    exact hmem rfl
  · intro i
    obtain ⟨n, hn⟩ := he (some (Sum.inl i))
    have hmem : f ∈ W (e n) := mem_iInter.mp hf n
    rw [hn] at hmem
    exact hmem

/-- Open subsets of `Cantor` have cardinality at most `𝔠`. -/
private theorem mk_opens_cantor_le_continuum :
    #{U : Set Cantor // IsOpen U} ≤ Cardinal.continuum.{0} := by
  obtain ⟨B, hBcount, _, hBbasis⟩ := exists_countable_basis Cantor
  have : Countable B := hBcount.to_subtype
  have hinj : Function.Injective (fun U : {U : Set Cantor // IsOpen U} =>
      {b : B | b.val ⊆ U.val}) := by
    rintro ⟨U₁, hU₁⟩ ⟨U₂, hU₂⟩ heq
    dsimp only at heq
    apply Subtype.ext
    ext x
    constructor <;> intro hx
    · obtain ⟨b, hbB, hxb, hbU⟩ := hBbasis.exists_subset_of_mem_open hx hU₁
      have hmem : (⟨b, hbB⟩ : B) ∈ {b : B | b.val ⊆ U₂} := by
        rw [← heq]
        exact hbU
      exact hmem hxb
    · obtain ⟨b, hbB, hxb, hbU⟩ := hBbasis.exists_subset_of_mem_open hx hU₂
      have hmem : (⟨b, hbB⟩ : B) ∈ {b : B | b.val ⊆ U₁} := by
        rw [heq]
        exact hbU
      exact hmem hxb
  calc #{U : Set Cantor // IsOpen U}
      ≤ #(Set B) := Cardinal.mk_le_of_injective hinj
    _ = 2 ^ #B := Cardinal.mk_set
    _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left (by norm_num) (Cardinal.mk_le_aleph0)
    _ = Cardinal.continuum.{0} := Cardinal.two_power_aleph0

/-- Well-ordered index type of order type `ω₁` in `Type 0`. -/
private abbrev Omega1 : Type := (Cardinal.aleph.{0} 1).ord.ToType

private theorem mk_Omega1 : #Omega1 = ℵ₁ := by
  rw [Cardinal.mk_toType, Cardinal.card_ord]

private theorem not_countable_Omega1 : ¬ Countable Omega1 := by
  intro hc
  have hle : #Omega1 ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [mk_Omega1] at hle
  exact (Cardinal.aleph0_lt_aleph_one).not_ge hle

private theorem countable_Iio_Omega1 (α : Omega1) : (Set.Iio α).Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable]
  let o : Ordinal.{0} := (Ordinal.ToType.mk.symm α).val
  have ho : o < (Cardinal.aleph.{0} 1).ord := (Ordinal.ToType.mk.symm α).property
  have hcard : #(Set.Iio α) = o.card := by
    have heq : #(Set.Iio α) = #o.ToType := by
      refine Cardinal.mk_congr
        ⟨fun x => Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm x.val).val,
            Ordinal.ToType.mk.symm.strictMono x.property⟩,
          fun y => ⟨Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm y).val,
            (Ordinal.ToType.mk.symm y).property.trans ho⟩, ?_⟩, ?_, ?_⟩
      · change Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm y).val, _⟩ < α
        rw [← Ordinal.ToType.mk.symm.strictMono.lt_iff_lt, OrderIso.symm_apply_apply]
        exact (Ordinal.ToType.mk.symm y).property
      · intro x
        ext
        simp only [OrderIso.symm_apply_apply, Subtype.coe_eta, OrderIso.apply_symm_apply]
      · intro y
        apply Ordinal.ToType.mk.symm.injective
        ext
        simp only [OrderIso.symm_apply_apply, Subtype.coe_eta, OrderIso.apply_symm_apply]
    rw [heq, Cardinal.mk_toType]
  rw [hcard]
  exact Cardinal.lt_aleph_one_iff.mp (Cardinal.lt_ord.mp ho)

/-- Under CH, there is a family `f : Omega1 → Baire` of distinct Baire points whose `encode`-images
are `ω₁`-concentrated around `QSet`: every open `U ⊆ Cantor` containing `QSet` contains
`encode (f α)` for all sufficiently large `α : Omega1`. -/
private theorem exists_concentrated_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ f : Omega1 → Baire, Function.Injective f ∧
      ∀ U : Set Cantor, IsOpen U → QSet ⊆ U →
        ∃ α₀ : Omega1, ∀ α : Omega1, α₀ ≤ α → encode (f α) ∈ U := by
  let OpenQ := {U : Set Cantor // IsOpen U ∧ QSet ⊆ U}
  have hOpenQ_ne : Nonempty OpenQ := ⟨⟨univ, isOpen_univ, subset_univ _⟩⟩
  have hOpenQ_le : #OpenQ ≤ #Omega1 := by
    have h1 : #OpenQ ≤ #{U : Set Cantor // IsOpen U} :=
      Cardinal.mk_le_of_injective (f := fun U : OpenQ => (⟨U.val, U.property.1⟩ : {U // IsOpen U}))
        (fun U₁ U₂ h => Subtype.ext (by simpa only [Subtype.mk.injEq] using h))
    exact h1.trans (mk_opens_cantor_le_continuum.trans (by rw [hCH, mk_Omega1]))
  obtain ⟨ιinj⟩ : Nonempty (OpenQ ↪ Omega1) := by rwa [← Cardinal.le_def]
  let enumU : Omega1 → OpenQ := Function.invFun ιinj
  have henumU : Function.Surjective enumU :=
    Function.LeftInverse.surjective (Function.leftInverse_invFun ιinj.injective)
  let step : ∀ α : Omega1, (∀ β : Omega1, β < α → Baire) → Baire := fun α prev => by
    have hIio : (Set.Iio α).Countable := countable_Iio_Omega1 α
    have hIic : (Set.Iic α).Countable := by
      have : Set.Iic α = insert α (Set.Iio α) := by
        ext β; simp only [mem_Iic, le_iff_eq_or_lt, eq_comm, insert_Iio]
      rw [this]
      exact hIio.insert α
    have : Countable (Set.Iic α) := hIic.to_subtype
    let F : Set Baire := range (fun β : Set.Iio α => prev β.val β.property)
    have hF : F.Countable := by
      have : Countable (Set.Iio α) := hIio.to_subtype
      exact countable_range _
    exact (exists_baire_avoiding (fun β : Set.Iic α => (enumU β.val).val)
      (fun β => (enumU β.val).property.1) (fun β => (enumU β.val).property.2) F hF).choose
  let f : Omega1 → Baire := (wellFounded_lt (α := Omega1)).fix step
  have hf_spec : ∀ α : Omega1,
      (∀ β : Omega1, β < α → f α ≠ f β) ∧
      (∀ β : Omega1, β ≤ α → encode (f α) ∈ (enumU β).val) := by
    intro α
    have hfix : f α = step α (fun β _ => f β) :=
      WellFounded.fix_eq (wellFounded_lt (α := Omega1)) step α
    rw [hfix]
    have hIio : (Set.Iio α).Countable := countable_Iio_Omega1 α
    have hIic : (Set.Iic α).Countable := by
      have : Set.Iic α = insert α (Set.Iio α) := by
        ext β; simp only [mem_Iic, le_iff_eq_or_lt, eq_comm, insert_Iio]
      rw [this]
      exact hIio.insert α
    have : Countable (Set.Iic α) := hIic.to_subtype
    have : Countable (Set.Iio α) := hIio.to_subtype
    have hchoose := (exists_baire_avoiding (fun β : Set.Iic α => (enumU β.val).val)
      (fun β => (enumU β.val).property.1) (fun β => (enumU β.val).property.2)
      (range (fun β : Set.Iio α => f β.val)) (countable_range _)).choose_spec
    constructor
    · intro β hβα heq
      exact hchoose.1 ⟨⟨β, hβα⟩, heq.symm⟩
    · intro β hβα
      exact hchoose.2 ⟨β, hβα⟩
  refine ⟨f, ?_, ?_⟩
  · intro α β hab
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exact absurd hab.symm ((hf_spec β).1 α hlt)
    · rfl
    · exact absurd hab ((hf_spec α).1 β hgt)
  · intro U hU hQ
    obtain ⟨α₀, hα₀⟩ := henumU ⟨U, hU, hQ⟩
    refine ⟨α₀, fun α hle => ?_⟩
    have := (hf_spec α).2 α₀ hle
    rwa [hα₀] at this

/-- The underlying type of the Michael-Cantor space: `QSet ⊕ Omega1`. -/
private abbrev MichaelSpace := QSet ⊕ Omega1

/-- Map embedding `MichaelSpace` into `Cantor`, parameterized by `f : Omega1 → Baire`. -/
private def toCantor (f : Omega1 → Baire) : MichaelSpace → Cantor
  | Sum.inl q => q.val
  | Sum.inr α => encode (f α)

private theorem injective_toCantor {f : Omega1 → Baire} (hf : Function.Injective f) :
    Function.Injective (toCantor f) := by
  rintro (q₁ | α₁) (q₂ | α₂) h
  · exact congrArg Sum.inl (Subtype.ext h)
  · change q₁.val = encode (f α₂) at h
    exact absurd (h ▸ q₁.property) (encode_not_mem_QSet (f α₂))
  · change encode (f α₁) = q₂.val at h
    exact absurd (h.symm ▸ q₂.property) (encode_not_mem_QSet (f α₁))
  · exact congrArg Sum.inr (hf (injective_encode h))

/-- Michael-type topology on `QSet ⊕ Omega1`: points of `Omega1` are isolated, while points of
`QSet` inherit open neighbourhoods from `Cantor`. -/
private abbrev michaelTopology (f : Omega1 → Baire) : TopologicalSpace MichaelSpace where
  IsOpen S := ∀ q : QSet, Sum.inl q ∈ S →
    ∃ U : Set Cantor, IsOpen U ∧ q.val ∈ U ∧ toCantor f ⁻¹' U ⊆ S
  isOpen_univ := fun _ _ => ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter S T hS hT := fun q ⟨hqS, hqT⟩ => by
    obtain ⟨U₁, hU₁, hq₁, hsub₁⟩ := hS q hqS
    obtain ⟨U₂, hU₂, hq₂, hsub₂⟩ := hT q hqT
    exact ⟨U₁ ∩ U₂, hU₁.inter hU₂, ⟨hq₁, hq₂⟩, fun x hx => ⟨hsub₁ hx.1, hsub₂ hx.2⟩⟩
  isOpen_sUnion ℱ hℱ := fun q ⟨S, hSℱ, hqS⟩ => by
    obtain ⟨U, hU, hqU, hsub⟩ := hℱ S hSℱ q hqS
    exact ⟨U, hU, hqU, hsub.trans (subset_sUnion_of_mem hSℱ)⟩

private theorem continuous_toCantor (f : Omega1 → Baire) :
    @Continuous MichaelSpace Cantor (michaelTopology f) _ (toCantor f) := by
  let _ := michaelTopology f
  refine continuous_def.mpr fun U hU => ?_
  intro q hq
  exact ⟨U, hU, hq, Subset.rfl⟩

private theorem isOpen_singleton_inr (f : Omega1 → Baire) (α : Omega1) :
    @IsOpen MichaelSpace (michaelTopology f) {Sum.inr α} := by
  intro q hq
  cases (show Sum.inl q = Sum.inr α from hq)

private theorem isClosed_singleton_inr (f : Omega1 → Baire) (α : Omega1) :
    @IsClosed MichaelSpace (michaelTopology f) {Sum.inr α} := by
  let _ := michaelTopology f
  rw [← isOpen_compl_iff]
  intro q _
  refine ⟨{encode (f α)}ᶜ, isClosed_singleton.isOpen_compl, ?_, ?_⟩
  · intro heq
    exact encode_not_mem_QSet (f α) (heq ▸ q.property)
  · intro x hx heqx
    subst heqx
    exact hx rfl

private theorem t1Space_michael {f : Omega1 → Baire} (hf : Function.Injective f) :
    @T1Space MichaelSpace (michaelTopology f) := by
  let _ := michaelTopology f
  refine ⟨fun x => ?_⟩
  rcases x with q | α
  · have heq : ({Sum.inl q} : Set MichaelSpace) = toCantor f ⁻¹' {q.val} := by
      ext y
      simp only [mem_singleton_iff, mem_preimage]
      exact ⟨fun h => h ▸ rfl, fun h => injective_toCantor hf h⟩
    rw [heq]
    exact isClosed_singleton.preimage (continuous_toCantor f)
  · exact isClosed_singleton_inr f α

private theorem regularSpace_michael (f : Omega1 → Baire) :
    @RegularSpace MichaelSpace (michaelTopology f) := by
  let _ := michaelTopology f
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => ?_
  obtain ⟨S, hSsub, hSopen, hxS⟩ := mem_nhds_iff.mp hs
  rcases x with q | α
  · obtain ⟨U, hUopen, hqU, hsub⟩ := hSopen q hxS
    obtain ⟨K, ⟨hKnhds, hKclosed⟩, hKU⟩ :=
      (closed_nhds_basis q.val).mem_iff.mp (hUopen.mem_nhds hqU)
    refine ⟨toCantor f ⁻¹' K, (continuous_toCantor f).continuousAt.preimage_mem_nhds hKnhds,
      hKclosed.preimage (continuous_toCantor f), ((preimage_mono hKU).trans hsub).trans hSsub⟩
  · refine ⟨{Sum.inr α}, (isOpen_singleton_inr f α).mem_nhds rfl,
      isClosed_singleton_inr f α, (singleton_subset_iff.mpr hxS).trans hSsub⟩

private theorem lindelofSpace_michael {f : Omega1 → Baire}
    (hconc : ∀ U : Set Cantor, IsOpen U → QSet ⊆ U →
      ∃ α₀ : Omega1, ∀ α : Omega1, α₀ ≤ α → encode (f α) ∈ U) :
    @LindelofSpace MichaelSpace (michaelTopology f) := by
  let _ := michaelTopology f
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} V hVopen hVcov => ?_⟩
  have hQpick : ∀ q : QSet, ∃ i : ι, ∃ U : Set Cantor,
      IsOpen U ∧ q.val ∈ U ∧ toCantor f ⁻¹' U ⊆ V i := fun q => by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hVcov (mem_univ (Sum.inl q)))
    obtain ⟨U, hUopen, hqU, hsub⟩ := hVopen i q hi
    exact ⟨i, U, hUopen, hqU, hsub⟩
  choose iQ UQ hUQopen hqUQ hUQsub using hQpick
  let U : Set Cantor := ⋃ q : QSet, UQ q
  have hUopen : IsOpen U := isOpen_iUnion hUQopen
  have hQU : QSet ⊆ U := fun c hc => mem_iUnion.mpr ⟨⟨c, hc⟩, hqUQ ⟨c, hc⟩⟩
  obtain ⟨α₀, hα₀⟩ := hconc U hUopen hQU
  have hApick : ∀ α : Omega1, ∃ i : ι, Sum.inr α ∈ V i := fun α =>
    mem_iUnion.mp (hVcov (mem_univ (Sum.inr α)))
  choose iA hiA using hApick
  let t : Set ι := range iQ ∪ iA '' Set.Iio α₀
  have ht : t.Countable := by
    have : Countable QSet := countable_QSet.to_subtype
    exact (countable_range iQ).union ((countable_Iio_Omega1 α₀).image iA)
  refine ⟨t, ht, fun x _ => ?_⟩
  rcases x with q | α
  · refine mem_biUnion (Or.inl ⟨q, rfl⟩) ?_
    exact hUQsub q (hqUQ q)
  · by_cases hle : α₀ ≤ α
    · obtain ⟨q, hq⟩ := mem_iUnion.mp (hα₀ α hle)
      exact mem_biUnion (Or.inl ⟨q, rfl⟩) (hUQsub q hq)
    · exact mem_biUnion (Or.inr ⟨α, lt_of_not_ge hle, rfl⟩) (hiA α)

private theorem not_lindelof_prod_baire (f : Omega1 → Baire) :
    ¬ @LindelofSpace (MichaelSpace × Baire)
        (@instTopologicalSpaceProd _ _ (michaelTopology f) _) := by
  let _ : TopologicalSpace MichaelSpace := michaelTopology f
  let Δ : Set (MichaelSpace × Baire) := range (fun α : Omega1 => (Sum.inr α, f α))
  have hΔclosed : IsClosed Δ := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    rintro ⟨x, y⟩ hxy
    rcases x with q | α
    · have hne : q.val ≠ encode y := fun heq => encode_not_mem_QSet y (heq ▸ q.property)
      obtain ⟨U, V, hU, hV, hqU, hyV, hdisj⟩ := t2_separation hne
      refine ⟨(toCantor f ⁻¹' U) ×ˢ (encode ⁻¹' V), ?_,
        (hU.preimage (continuous_toCantor f)).prod (hV.preimage continuous_encode),
        ⟨hqU, hyV⟩⟩
      rintro ⟨x', y'⟩ ⟨h1, h2⟩ ⟨α, heq⟩
      have h1' : encode (f α) ∈ U := by
        have := congrArg Prod.fst heq
        dsimp only at this
        simpa only [← this, mem_preimage, toCantor] using h1
      have h2' : encode (f α) ∈ V := by
        have := congrArg Prod.snd heq
        dsimp only at this
        simpa only [← this, mem_preimage] using h2
      exact disjoint_left.mp hdisj h1' h2'
    · have hne : y ≠ f α := fun heq => hxy ⟨α, Prod.ext rfl heq.symm⟩
      refine ⟨({Sum.inr α} : Set MichaelSpace) ×ˢ ({f α}ᶜ : Set Baire), ?_,
        (isOpen_singleton_inr f α).prod isClosed_singleton.isOpen_compl, ⟨rfl, hne⟩⟩
      rintro ⟨x', y'⟩ ⟨hx', hy'⟩ ⟨β, heq⟩
      have hx'' : Sum.inr β = Sum.inr α := (congrArg Prod.fst heq).trans hx'
      have hβα : β = α := Sum.inr.inj hx''
      subst hβα
      exact hy' (congrArg Prod.snd heq).symm
  intro hL
  let V : Option Omega1 → Set (MichaelSpace × Baire)
    | none => Δᶜ
    | some α => ({Sum.inr α} : Set MichaelSpace) ×ˢ (univ : Set Baire)
  have hVopen : ∀ i, IsOpen (V i) := by
    rintro (_ | α)
    · exact hΔclosed.isOpen_compl
    · exact (isOpen_singleton_inr f α).prod isOpen_univ
  have hVcov : (univ : Set (MichaelSpace × Baire)) ⊆ ⋃ i, V i := by
    rintro ⟨x, y⟩ _
    by_cases hmem : (x, y) ∈ Δ
    · obtain ⟨α, hα⟩ := hmem
      refine mem_iUnion.mpr ⟨some α, ?_⟩
      exact ⟨(congrArg Prod.fst hα).symm, trivial⟩
    · exact mem_iUnion.mpr ⟨none, hmem⟩
  obtain ⟨t, htcount, htcov⟩ :=
    isLindelof_iff_countable_subcover.mp hL.isLindelof_univ V hVopen hVcov
  have hall : ∀ α : Omega1, some α ∈ t := by
    intro α
    obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (htcov (mem_univ (Sum.inr α, f α)))
    rcases i with _ | β
    · exact absurd ⟨α, rfl⟩ hi
    · have hβα : α = β := Sum.inr.inj hi.1
      rwa [hβα]
  have hinj : Function.Injective (fun α : Omega1 => (⟨some α, hall α⟩ : t)) :=
    fun _ _ h => Option.some.inj (congrArg Subtype.val h)
  have : Countable t := htcount.to_subtype
  exact not_countable_Omega1 hinj.countable

/-- Under CH (`𝔠 = ℵ₁`), there exists a regular `T₁` Lindelöf space whose product with the
irrationals `ℕ → ℕ` is not Lindelöf (Michael 1971). -/
theorem michael_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    MichaelLindelofProductProblem := by
  obtain ⟨f, hfinj, hconc⟩ := exists_concentrated_of_ch hCH
  exact ⟨MichaelSpace, michaelTopology f, regularSpace_michael f, t1Space_michael hfinj,
    lindelofSpace_michael hconc, not_lindelof_prod_baire f⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0006

end
end _Consolidated_004

-- Source: TbeOp0010.lean
section _Consolidated_005

/-!
# Completely separable MAD family under CH (TBE-OP-0010)

Formalizes the Continuum Hypothesis construction of a completely separable maximal almost disjoint
(MAD) family on `ℕ` (S. H. Hechler, *Short complete nested sequences in βℕ \ ℕ and small maximal
almost-disjoint families*, General Topology and its Applications 2 (1972), 139–149; P. Erdős and
S. Shelah, *Separability properties of almost-disjoint families of sets*, Israel J. Math. 12
(1972), 207–214).

Starting from a countably infinite partition of `ℕ` into infinite slices
`slice n = range (Nat.pair n)`, we enumerate `Set ℕ` in order type `ω₁` under CH (`𝔠 = ℵ₁`). At
stage `α < ω₁`, whenever the `α`-th subset `X` is not covered up to a finite set by finitely many
previously chosen family members, diagonalization over the countably many earlier members produces
an infinite subset `a ⊆ X` almost disjoint from all earlier members. The resulting family is
infinite, pairwise almost disjoint, completely separable, and therefore maximal.

Combined with `TopologyByExample.Forcing.chIndependentOfZFC`, this yields a consistent positive
resolution (`side: consistent`) of `TBE-OP-0010` (`ErdosShelahCompletelySeparableMad`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0010

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SetTheoreticFlagship
open TopologyByExample.CardinalCharacteristics

/-- Well-ordered index type of order type `ω₁` in `Type 0`. -/
private abbrev Omega1 : Type := (Cardinal.aleph.{0} 1).ord.ToType

private theorem mk_Omega1 : #Omega1 = ℵ₁ := by
  rw [Cardinal.mk_toType, Cardinal.card_ord]

private theorem countable_Iio_Omega1 (α : Omega1) : (Set.Iio α).Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable]
  let o : Ordinal.{0} := (Ordinal.ToType.mk.symm α).val
  have ho : o < (Cardinal.aleph.{0} 1).ord := (Ordinal.ToType.mk.symm α).property
  have hcard : #(Set.Iio α) = o.card := by
    have heq : #(Set.Iio α) = #o.ToType := by
      refine Cardinal.mk_congr
        ⟨fun x => Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm x.val).val,
            Ordinal.ToType.mk.symm.strictMono x.property⟩,
          fun y => ⟨Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm y).val,
            (Ordinal.ToType.mk.symm y).property.trans ho⟩, ?_⟩, ?_, ?_⟩
      · change Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm y).val, _⟩ < α
        rw [← Ordinal.ToType.mk.symm.strictMono.lt_iff_lt, OrderIso.symm_apply_apply]
        exact (Ordinal.ToType.mk.symm y).property
      · intro x; ext; simp only [OrderIso.symm_apply_apply, Subtype.coe_eta,
          OrderIso.apply_symm_apply]
      · intro y; apply Ordinal.ToType.mk.symm.injective; ext; simp only [OrderIso.symm_apply_apply,
          Subtype.coe_eta, OrderIso.apply_symm_apply]
    rw [heq, Cardinal.mk_toType]
  rw [hcard]
  exact Cardinal.lt_aleph_one_iff.mp (Cardinal.lt_ord.mp ho)

/-- Base pairwise-disjoint family of infinite subsets of `ℕ`. -/
private def slice (n : ℕ) : Set ℕ := range (Nat.pair n)

private theorem infinite_slice (n : ℕ) : (slice n).Infinite :=
  infinite_range_of_injective fun _ _ h => (Prod.mk.inj (Nat.unpair_pair n _ ▸
    Nat.unpair_pair n _ ▸ congrArg Nat.unpair h)).2

private theorem disjoint_slice {m n : ℕ} (hmn : m ≠ n) : Disjoint (slice m) (slice n) := by
  rw [disjoint_left]
  rintro _ ⟨a, rfl⟩ ⟨b, hab⟩
  have h := congrArg Nat.unpair hab
  rw [Nat.unpair_pair, Nat.unpair_pair] at h
  exact hmn (Prod.mk.inj h).1.symm

private theorem injective_slice : Function.Injective slice := by
  intro m n h
  by_contra hmn
  exact disjoint_left.mp (disjoint_slice hmn) ⟨0, rfl⟩ (h ▸ ⟨0, rfl⟩)

/-- Diagonalization lemma: given a countable family `ℬ ⊆ Set ℕ` and a set `X ⊆ ℕ` not covered up
to a finite set by finitely many members of `ℬ`, there is an infinite `a ⊆ X` almost disjoint from
every member of `ℬ`. -/
private theorem exists_infinite_subset_ad (ℬ : Set (Set ℕ)) (hℬ : ℬ.Countable) (X : Set ℕ)
    (hX : ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ ℬ → (X \ ⋃ b ∈ F, b).Infinite) :
    ∃ a : Set ℕ, a.Infinite ∧ a ⊆ X ∧ ∀ b ∈ ℬ, AlmostDisjoint a b := by
  classical
  by_cases hne : ℬ.Nonempty
  · have : Nonempty ℬ := hne.to_subtype
    have : Countable ℬ := hℬ.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat ℬ
    have hpick : ∀ (n m : ℕ), ∃ k : ℕ, m < k ∧ k ∈ X ∧ ∀ i < n, k ∉ (e i).val := by
      intro n m
      let F : Finset (Set ℕ) := (Finset.range n).image fun i => (e i).val
      have hFsub : (↑F : Set (Set ℕ)) ⊆ ℬ := by
        intro s hs
        rw [Finset.mem_coe, Finset.mem_image] at hs
        obtain ⟨i, _, rfl⟩ := hs
        exact (e i).property
      have hinf : (X \ ⋃ b ∈ F, b).Infinite := hX F hFsub
      obtain ⟨k, hk, hgt⟩ := hinf.exists_gt m
      refine ⟨k, hgt, hk.1, fun i hi hki => hk.2 ?_⟩
      exact mem_iUnion₂.mpr ⟨(e i).val, Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr hi, rfl⟩, hki⟩
    let x : ℕ → ℕ := Nat.rec (hpick 0 0).choose fun n prev => (hpick (n + 1) prev).choose
    have hx0 : x 0 ∈ X := (hpick 0 0).choose_spec.2.1
    have hxstep : ∀ n, x n < x (n + 1) ∧ x (n + 1) ∈ X ∧ ∀ i < n + 1, x (n + 1) ∉ (e i).val :=
      fun n => (hpick (n + 1) (x n)).choose_spec
    have hmono : StrictMono x := strictMono_nat_of_lt_succ fun n => (hxstep n).1
    refine ⟨range x, infinite_range_of_injective hmono.injective, ?_, ?_⟩
    · rintro _ ⟨n, rfl⟩
      cases n with
      | zero => exact hx0
      | succ n => exact (hxstep n).2.1
    · intro b hb
      obtain ⟨i, hi⟩ := he ⟨b, hb⟩
      have hsub : range x ∩ b ⊆ x '' (Iic i) := by
        rintro _ ⟨⟨n, rfl⟩, hnb⟩
        refine ⟨n, ?_, rfl⟩
        by_contra hgt
        have hlt : i < n := lt_of_not_ge hgt
        cases n with
        | zero => omega
        | succ m =>
          exact (hxstep m).2.2 i hlt (by simpa only [hi] using hnb)
      exact ((finite_Iic i).image x).subset hsub
  · have hℬempty : ℬ = ∅ := not_nonempty_iff_eq_empty.mp hne
    have hXinf : X.Infinite := by
      simpa using hX ∅ (by simp)
    exact ⟨X, hXinf, Subset.rfl, fun b hb => (hℬempty ▸ hb).elim⟩

/-- Under CH (`𝔠 = ℵ₁`), there exists a completely separable MAD family on `ℕ` (Hechler 1972;
Erdős–Shelah 1972). -/
theorem completely_separable_mad_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ErdosShelahCompletelySeparableMad := by
  classical
  have hle : #(Set ℕ) ≤ #Omega1 := by
    rw [Cardinal.mk_set_nat, hCH, mk_Omega1]
  obtain ⟨ιinj⟩ : Nonempty (Set ℕ ↪ Omega1) := by rwa [← Cardinal.le_def]
  let enumX : Omega1 → Set ℕ := Function.invFun ιinj
  have henumX : Function.Surjective enumX :=
    Function.LeftInverse.surjective (Function.leftInverse_invFun ιinj.injective)
  let base : Set (Set ℕ) := range slice
  have hbase_count : base.Countable := countable_range slice
  -- Transfinite recursion building `A : Omega1 → Option (Set ℕ)`.
  let stageFamily (α : Omega1) (prev : ∀ β : Omega1, β < α → Option (Set ℕ)) : Set (Set ℕ) :=
    base ∪ {a : Set ℕ | ∃ β : Omega1, ∃ h : β < α, prev β h = some a}
  have hstage_count : ∀ α prev, (stageFamily α prev).Countable := by
    intro α prev
    refine hbase_count.union ?_
    have hIio : (Set.Iio α).Countable := countable_Iio_Omega1 α
    have : Countable (Set.Iio α) := hIio.to_subtype
    have hsub : {a : Set ℕ | ∃ β : Omega1, ∃ h : β < α, prev β h = some a} ⊆
        (fun x : Set.Iio α => (prev x.val x.property).getD ∅) '' univ := by
      rintro a ⟨β, hβα, hprev⟩
      exact ⟨⟨β, hβα⟩, trivial, by simp only [hprev, Option.getD_some]⟩
    exact (countable_univ.image _).mono hsub
  let step : ∀ α : Omega1, (∀ β : Omega1, β < α → Option (Set ℕ)) → Option (Set ℕ) :=
    fun α prev =>
      if h : ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ stageFamily α prev →
          (enumX α \ ⋃ b ∈ F, b).Infinite then
        some (exists_infinite_subset_ad (stageFamily α prev)
          (hstage_count α prev) (enumX α) h).choose
      else
        none
  let A : Omega1 → Option (Set ℕ) := (wellFounded_lt (α := Omega1)).fix step
  let stageA (α : Omega1) : Set (Set ℕ) :=
    base ∪ {a : Set ℕ | ∃ β : Omega1, β < α ∧ A β = some a}
  have hA_fix : ∀ α : Omega1, A α = step α (fun β _ => A β) := fun α =>
    WellFounded.fix_eq (wellFounded_lt (α := Omega1)) step α
  have hA_some : ∀ {α : Omega1} {a : Set ℕ}, A α = some a →
      a.Infinite ∧ a ⊆ enumX α ∧ ∀ b ∈ stageA α, AlmostDisjoint a b := by
    intro α a hAa
    rw [hA_fix α] at hAa
    dsimp only [step] at hAa
    split_ifs at hAa with hcond
    have heq : a = (exists_infinite_subset_ad (stageFamily α (fun β _ => A β))
        (hstage_count α (fun β _ => A β)) (enumX α) hcond).choose := (Option.some.inj hAa).symm
    subst heq
    have hspec := (exists_infinite_subset_ad (stageFamily α (fun β _ => A β))
        (hstage_count α (fun β _ => A β)) (enumX α) hcond).choose_spec
    exact ⟨hspec.1, hspec.2.1, fun b hb => hspec.2.2 b (by simpa [stageFamily, stageA] using hb)⟩
  have hA_of_uncovered : ∀ α : Omega1,
      (∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ stageA α →
        (enumX α \ ⋃ b ∈ F, b).Infinite) →
      ∃ a : Set ℕ, A α = some a ∧ a ⊆ enumX α := by
    intro α hcond
    have hcond' : ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ stageFamily α (fun β _ => A β) →
        (enumX α \ ⋃ b ∈ F, b).Infinite := by
      simpa [stageFamily, stageA] using hcond
    have hAa : A α = some (exists_infinite_subset_ad (stageFamily α (fun β _ => A β))
        (hstage_count α (fun β _ => A β)) (enumX α) hcond').choose := by
      rw [hA_fix α]
      dsimp only [step]
      exact dite_eq_left hcond'
    exact ⟨_, hAa, (hA_some hAa).2.1⟩
  let 𝒜 : Set (Set ℕ) := base ∪ {a : Set ℕ | ∃ α : Omega1, A α = some a}
  have hstage_sub : ∀ α : Omega1, stageA α ⊆ 𝒜 := by
    intro α b hb
    rcases hb with hb | ⟨β, _, hAβ⟩
    · exact Or.inl hb
    · exact Or.inr ⟨β, hAβ⟩
  have h𝒜_inf : 𝒜.Infinite := (infinite_range_of_injective injective_slice).mono subset_union_left
  have h𝒜_ad : CardinalCharacteristics.IsAlmostDisjointFamily 𝒜 := by
    refine ⟨?_, ?_⟩
    · rintro a (⟨n, rfl⟩ | ⟨α, hAa⟩)
      · exact infinite_slice n
      · exact (hA_some hAa).1
    · rintro a ha b hb hne
      rcases ha with ⟨m, rfl⟩ | ⟨α, hAa⟩ <;> rcases hb with ⟨n, rfl⟩ | ⟨β, hAb⟩
      · have hmn : m ≠ n := fun h => hne (congrArg slice h)
        change (slice m ∩ slice n).Finite
        rw [(disjoint_slice hmn).inter_eq]
        exact finite_empty
      · have had := (hA_some hAb).2.2 (slice m) (Or.inl ⟨m, rfl⟩)
        simpa only [AlmostDisjoint, inter_comm] using had
      · exact (hA_some hAa).2.2 (slice n) (Or.inl ⟨n, rfl⟩)
      · rcases lt_trichotomy α β with hlt | rfl | hgt
        · have had := (hA_some hAb).2.2 a (Or.inr ⟨α, hlt, hAa⟩)
          simpa only [AlmostDisjoint, inter_comm] using had
        · exact absurd (Option.some.inj (hAa.symm.trans hAb)) hne
        · exact (hA_some hAa).2.2 b (Or.inr ⟨β, hgt, hAb⟩)
  have h𝒜_cs : ∀ X : Set ℕ,
      (∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (X \ ⋃ a ∈ F, a).Infinite) →
      ∃ a ∈ 𝒜, a ⊆ X := by
    intro X hX
    obtain ⟨α, rfl⟩ := henumX X
    obtain ⟨a, hAa, haX⟩ := hA_of_uncovered α fun F hF => hX F (hF.trans (hstage_sub α))
    exact ⟨a, Or.inr ⟨α, hAa⟩, haX⟩
  have h𝒜_mad : IsMADFamily 𝒜 := by
    refine ⟨h𝒜_inf, h𝒜_ad, ?_⟩
    intro 𝒜' h𝒜'ad hsub
    apply Subset.antisymm _ hsub
    intro X hX'
    by_contra hXnot
    have hXinf : X.Infinite := h𝒜'ad.1 X hX'
    have huncov : ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (X \ ⋃ a ∈ F, a).Infinite := by
      intro F hF
      have hfin : (X ∩ ⋃ a ∈ F, a).Finite := by
        rw [inter_iUnion₂]
        exact F.finite_toSet.biUnion fun a ha =>
          h𝒜'ad.2 X hX' a (hsub (hF ha)) (fun heq => hXnot (heq ▸ hF ha))
      have heq : X \ ⋃ a ∈ F, a = X \ (X ∩ ⋃ a ∈ F, a) := by
        ext n; simp only [mem_sdiff, mem_iUnion, exists_prop, not_exists, not_and,
            sdiff_inf_self_left]
      rw [heq]
      exact hXinf.sdiff hfin
    obtain ⟨a, ha𝒜, haX⟩ := h𝒜_cs X huncov
    have hfin : (X ∩ a).Finite := h𝒜'ad.2 X hX' a (hsub ha𝒜) (fun heq => hXnot (heq ▸ ha𝒜))
    rw [inter_eq_right.mpr haX] at hfin
    exact h𝒜_ad.1 a ha𝒜 hfin
  exact ⟨𝒜, h𝒜_mad, h𝒜_cs⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0010

end
end _Consolidated_005

-- Source: TbeOp0019.lean
section _Consolidated_006

/-!
# TBE-OP-0019

The construction and proof are in `TopologyByExample.Theorems.KappaDowker`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0019

open TopologyByExample.KappaDowker

/-- **Atsuji–Rudin.** A normal `T₁` space whose product with every normal `T₁` space is normal is
discrete. -/
theorem proved : SetTheoreticFlagship.MoritaConjectureA :=
  fun X _ _ _ ↦ discrete_of_normal_products X

end TopologyByExample.OpenProblems.Solutions.TbeOp0019

end
end _Consolidated_006

-- Source: TbeOp0020.lean
section _Consolidated_007

/-!
# TBE-OP-0020: `𝔡 = ℵ₁` implies `𝔞 = ℵ₁`

Roitman's problem (*Open Problems in Topology II*, Ch. 19, Problem 12, p. 183) asks whether
`𝔡 = ℵ₁` implies `𝔞 = ℵ₁`. We prove `RoitmanDEqAleph1ImpliesAEqAleph1`: it does, in ZFC. This is
Theorem 1.1 of J. de J. Pelayo Gómez, *𝔡 = ω₁ implies 𝔞 = ω₁*, arXiv:2610.00639v1 (2026), an
unrefereed preprint. The formal proof follows the recursion of Sections 3 and 4 of that paper.

From a dominating family of size `ℵ₁` we index functions `dd β` (`β < ω₁`) so that every function
is eventually dominated by `dd β` for uncountably many `β`, and fix a bijection
`e : ω₁ ≃ ω₁ × ω₁`. Each `dd γ` determines a partition of `ℕ` into finite intervals
`block (dd γ) j`. Stage `ξ`, with `e ξ = (α, β)`, has to deal with the set `gset a α (dd β)`.
This is the set of points that lie below `dd β k` whenever they lie in the `k`-th earlier member
`a η`, `η < α`. If `α ≤ ξ` and this set misses only finitely many intervals of the `α`-th
partition, the new member `a ξ` contains its trace on infinitely many of those intervals.
Maximality follows: if an infinite `y` were almost disjoint from every member, two applications
of domination would give a stage whose member meets `y` infinitely often.

The formal proof departs from the paper's argument in a few places. These changes are the
agents' own:
* The paper keeps reserved index sets `R^α_ξ`, decreasing modulo finite sets, with
  pseudo-intersections at limit stages. Here the invariant `Inv` has finite character instead:
  for each `γ` and each finite set `F` of indices `≥ γ` already built, infinitely many intervals
  of the `γ`-th partition miss every member indexed by `F`. Limit stages are then automatic
  (`Inv.of_lt`).
* Eventual domination is used throughout, in place of a pointwise dominating family normalised by
  `d(n) ≥ n`. The intervals are defined so that this normalisation is not needed.
* The paper's well-ordering `Γ` of `ω₁ × ω₁` with `Γ(α, β) ≥ α` is replaced by an arbitrary
  bijection, using the fact that each dominating function occurs uncountably often.
* A stage acts when its set misses only finitely many intervals. The paper's test is whether the
  set meets infinitely many reserved intervals.
Only Theorem 1.1 is formalised, not the paper's preservation and indestructibility results.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0020

open Set Cardinal Function Filter
open TopologyByExample (OmegaOne)

/-! ### Interval partitions of `ℕ` -/

/-- The endpoints of the interval partition of `ℕ` attached to `d`. -/
def endpt (d : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j + 1 => max (d (endpt d j)) (endpt d j) + 1

/-- The `j`-th interval of the partition of `ℕ` attached to `d`. -/
def block (d : ℕ → ℕ) (j : ℕ) : Set ℕ := Ico (endpt d j) (endpt d (j + 1))

/-- Consecutive endpoints increase. -/
theorem endpt_lt_succ (d : ℕ → ℕ) (j : ℕ) : endpt d j < endpt d (j + 1) := by
  simp only [endpt]; omega

/-- The endpoints are strictly increasing. -/
theorem endpt_strictMono (d : ℕ → ℕ) : StrictMono (endpt d) :=
  strictMono_nat_of_lt_succ (endpt_lt_succ d)

/-- The `j`-th endpoint is at least `j`. -/
theorem le_endpt (d : ℕ → ℕ) (j : ℕ) : j ≤ endpt d j := (endpt_strictMono d).le_apply

/-- Points of the `j`-th interval are at least `j`. -/
theorem le_of_mem_block {d : ℕ → ℕ} {j x : ℕ} (h : x ∈ block d j) : j ≤ x :=
  (le_endpt d j).trans h.1

/-- Every interval is nonempty. -/
theorem block_nonempty (d : ℕ → ℕ) (j : ℕ) : (block d j).Nonempty :=
  ⟨endpt d j, le_rfl, endpt_lt_succ d j⟩

/-- Every interval is finite. -/
theorem block_finite (d : ℕ → ℕ) (j : ℕ) : (block d j).Finite := finite_Ico _ _

/-- A point bounded by `d` lands in the next interval. -/
theorem mem_block_of_le {d : ℕ → ℕ} {j x : ℕ} (h₁ : endpt d j ≤ x)
    (h₂ : x ≤ d (endpt d j)) : x ∈ block d j := by
  refine ⟨h₁, ?_⟩
  simp only [endpt]; omega

/-- A set meeting infinitely many intervals of a partition is infinite. -/
theorem infinite_of_meets {d : ℕ → ℕ} {S : Set ℕ} {T : Set ℕ} (hT : T.Infinite)
    (h : ∀ j ∈ T, (S ∩ block d j).Nonempty) : S.Infinite := by
  intro hS
  obtain ⟨M, hM⟩ := hS.bddAbove
  obtain ⟨j, hjT, hj⟩ := hT.exists_gt M
  obtain ⟨x, hxS, hx⟩ := h j hjT
  have := hM hxS
  have := le_of_mem_block hx
  omega

/-- A finite set meets only finitely many intervals. -/
theorem finite_meets {d : ℕ → ℕ} {Z : Set ℕ} (hZ : Z.Finite) :
    {j | (Z ∩ block d j).Nonempty}.Finite := by
  obtain ⟨M, hM⟩ := hZ.bddAbove
  refine (finite_Iic M).subset ?_
  rintro j ⟨x, hxZ, hx⟩
  exact (le_of_mem_block hx).trans (hM hxZ)

/-! ### Enumerations of countable initial segments -/

/-- `Iio α` is countable, so it has an enumeration by `ℕ` (with `none` allowed). -/
theorem exists_enum (α : OmegaOne) : ∃ s : ℕ → Option OmegaOne,
    (∀ k η, s k = some η → η < α) ∧ ∀ η < α, ∃ k, s k = some η := by
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  obtain ⟨u, hu⟩ := exists_surjective_nat (Option (Iio α))
  refine ⟨fun k => (u k).map Subtype.val, ?_, ?_⟩
  · intro k η h
    obtain ⟨⟨η', hη'⟩, -, rfl⟩ := Option.map_eq_some_iff.mp h
    exact hη'
  · intro η hη
    obtain ⟨k, hk⟩ := hu (some ⟨η, hη⟩)
    exact ⟨k, by simp only [hk, Option.map_some]⟩

/-- An enumeration of `Iio α` (with `none` allowed). -/
noncomputable def enum (α : OmegaOne) : ℕ → Option OmegaOne := Classical.choose (exists_enum α)

/-- The enumeration only lists indices below `α`. -/
theorem enum_lt {α η : OmegaOne} {k : ℕ} (h : enum α k = some η) : η < α :=
  (Classical.choose_spec (exists_enum α)).1 k η h

/-- The enumeration lists every index below `α`. -/
theorem exists_enum_eq {α η : OmegaOne} (h : η < α) : ∃ k, enum α k = some η :=
  (Classical.choose_spec (exists_enum α)).2 η h

/-- The `k`-th member of the family `{a η | η < α}`. -/
noncomputable def cset (a : OmegaOne → Set ℕ) (α : OmegaOne) (k : ℕ) : Set ℕ :=
  (enum α k).elim ∅ a

/-- The set of points lying below `g k` whenever they lie in the `k`-th member of
`{a η | η < α}`. -/
noncomputable def gset (a : OmegaOne → Set ℕ) (α : OmegaOne) (g : ℕ → ℕ) : Set ℕ :=
  {x | ∀ k, x ∈ cset a α k → x < g k}

/-- `cset a α` depends only on the values of `a` below `α`. -/
theorem cset_congr {a a' : OmegaOne → Set ℕ} {α : OmegaOne} (h : ∀ η < α, a η = a' η) (k : ℕ) :
    cset a α k = cset a' α k := by
  unfold cset
  cases hk : enum α k with
  | none => rfl
  | some η => exact h η (enum_lt hk)

/-- `gset a α g` depends only on the values of `a` below `α`. -/
theorem gset_congr {a a' : OmegaOne → Set ℕ} {α : OmegaOne} (h : ∀ η < α, a η = a' η)
    (g : ℕ → ℕ) : gset a α g = gset a' α g := by
  simp only [gset, cset_congr h]

/-- `gset a α g` is almost disjoint from every `a η` with `η < α`. -/
theorem gset_inter_finite (a : OmegaOne → Set ℕ) {α η : OmegaOne} (h : η < α) (g : ℕ → ℕ) :
    (gset a α g ∩ a η).Finite := by
  obtain ⟨k, hk⟩ := exists_enum_eq h
  refine (finite_Iio (g k)).subset ?_
  rintro x ⟨hx, hxη⟩
  exact hx k (by simp only [cset, hk, Option.elim_some, hxη])

/-! ### The invariant and the successor step -/

section Construction

variable (dd : OmegaOne → ℕ → ℕ) (e : OmegaOne ≃ OmegaOne × OmegaOne)

/-- The invariant of the construction on the indices in `P`. -/
def Inv (a : OmegaOne → Set ℕ) (P : Set OmegaOne) : Prop :=
  (∀ η ∈ P, (a η).Infinite) ∧ (∀ η ∈ P, ∀ η' ∈ P, η ≠ η' → (a η ∩ a η').Finite) ∧
    ∀ (γ : OmegaOne) (F : Finset OmegaOne), (∀ η ∈ F, η ∈ P ∧ γ ≤ η) →
      {j | ∀ η ∈ F, Disjoint (a η) (block (dd γ) j)}.Infinite

/-- The invariant depends only on the values on `P`. -/
theorem Inv.congr {a a' : OmegaOne → Set ℕ} {P : Set OmegaOne} (h : ∀ η ∈ P, a η = a' η)
    (ha : Inv dd a P) : Inv dd a' P := by
  obtain ⟨h1, h2, h3⟩ := ha
  refine ⟨fun η hη => h η hη ▸ h1 η hη, fun η hη η' hη' hne => ?_, fun γ F hF => ?_⟩
  · rw [← h η hη, ← h η' hη']; exact h2 η hη η' hη' hne
  · refine (h3 γ F hF).mono fun j hj η hη => ?_
    rw [← h η (hF η hη).1]; exact hj η hη

/-- The invariant passes to limits: it holds below `ξ` once it holds up to each
`η < ξ`. -/
theorem Inv.of_lt {a : OmegaOne → Set ℕ} {ξ : OmegaOne} (h : ∀ η < ξ, Inv dd a (Iic η)) :
    Inv dd a (Iio ξ) := by
  refine ⟨fun η hη => (h η hη).1 η (mem_Iic.2 le_rfl), fun η hη η' hη' hne => ?_, fun γ F hF => ?_⟩
  · exact (h (max η η') (max_lt hη hη')).2.1 η (mem_Iic.2 (le_max_left _ _)) η'
      (mem_Iic.2 (le_max_right _ _)) hne
  · rcases F.eq_empty_or_nonempty with rfl | hne
    · simpa only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true,
        ofPred_true] using infinite_univ
    · have hm := (hF _ (F.max'_mem hne)).1
      exact (h _ hm).2.2 γ F fun η hη => ⟨F.le_max' η hη, (hF η hη).2⟩

/-- The condition under which stage `ξ` must catch the set `gset a α (dd β)`. -/
def Cond (a : OmegaOne → Set ℕ) (ξ : OmegaOne) : Prop :=
  (e ξ).1 ≤ ξ ∧ {j | Disjoint (gset a (e ξ).1 (dd (e ξ).2)) (block (dd (e ξ).1) j)}.Finite

/-- The successor step, given the interval partition index `ρ` and the set `H` to work in. -/
theorem exists_step_core (b : OmegaOne → Set ℕ) (ξ : OmegaOne) (hb : Inv dd b (Iio ξ))
    (ρ : OmegaOne) (H : Set ℕ) (hH : ∀ η < ρ, (H ∩ b η).Finite)
    (hHc : {j | ¬ (H ∩ block (dd ρ) j).Nonempty}.Finite) :
    ∃ S ⊆ H, Inv dd (update b ξ S) (Iic ξ) ∧ {j | H ∩ block (dd ρ) j ⊆ S}.Infinite := by
  obtain ⟨Ex, hEx⟩ : ∃ Ex : ℕ → Finset OmegaOne,
      Ex = fun m => (Finset.range m).biUnion fun k => (enum ξ k).toFinset := ⟨_, rfl⟩
  have Ex_lt : ∀ {m η}, η ∈ Ex m → η < ξ := by
    intro m η h
    simp only [hEx, Finset.mem_biUnion, Option.mem_toFinset, Option.mem_def] at h
    obtain ⟨k, -, hk⟩ := h
    exact enum_lt hk
  have Ex_mono : Monotone Ex := by
    intro m m' hmm' η h
    simp only [hEx, Finset.mem_biUnion, Finset.mem_range] at h ⊢
    obtain ⟨k, hk, h⟩ := h
    exact ⟨k, by omega, h⟩
  have Ex_cover : ∀ F : Finset OmegaOne, (∀ η ∈ F, η < ξ) → ∃ m, F ⊆ Ex m := by
    intro F hF
    induction F using Finset.induction_on with
    | empty => exact ⟨0, by simp only [Finset.empty_subset]⟩
    | insert η F hηF ih =>
      obtain ⟨m, hm⟩ := ih fun x hx => hF x (Finset.mem_insert_of_mem hx)
      obtain ⟨k, hk⟩ := exists_enum_eq (hF η (Finset.mem_insert_self _ _))
      refine ⟨max m (k + 1), ?_⟩
      intro x hx
      rcases Finset.mem_insert.mp hx with rfl | hx
      · apply Ex_mono (le_max_right m (k + 1))
        simp only [hEx, Finset.mem_biUnion, Finset.mem_range, Option.mem_toFinset,
          Option.mem_def]
        exact ⟨k, by omega, hk⟩
      · exact Ex_mono (le_max_left _ _) (hm hx)
  obtain ⟨v, hv⟩ := (OmegaOne.countable_Iic ξ).exists_eq_range ⟨ξ, (mem_Iic.2 le_rfl)⟩
  obtain ⟨γs, hγs⟩ : ∃ γs : ℕ → OmegaOne, γs = fun n => v n.unpair.1 := ⟨_, rfl⟩
  obtain ⟨Fs, hFs⟩ : ∃ Fs : ℕ → Finset OmegaOne,
      Fs = fun n => (Ex n).filter fun η => γs n ≤ η := ⟨_, rfl⟩
  obtain ⟨Es, hEs⟩ : ∃ Es : ℕ → Finset OmegaOne,
      Es = fun n => (Ex n).filter fun η => ρ ≤ η := ⟨_, rfl⟩
  have hJ : ∀ n lo, ∃ j, ((H ∩ block (dd ρ) j).Nonempty ∧
      ∀ η ∈ Es n, Disjoint (b η) (block (dd ρ) j)) ∧ lo ≤ endpt (dd ρ) j := by
    intro n lo
    have hinf := (hb.2.2 ρ (Es n) fun η hη => by
      simp only [hEs, Finset.mem_filter] at hη; exact ⟨Ex_lt hη.1, hη.2⟩).sdiff hHc
    obtain ⟨j, hj, hlo⟩ := hinf.exists_gt lo
    exact ⟨j, ⟨not_not.mp hj.2, hj.1⟩, hlo.le.trans (le_endpt _ _)⟩
  have hI : ∀ n lo, ∃ i, (∀ η ∈ Fs n, Disjoint (b η) (block (dd (γs n)) i)) ∧
      lo ≤ endpt (dd (γs n)) i := by
    intro n lo
    have hinf := hb.2.2 (γs n) (Fs n) fun η hη => by
      simp only [hFs, Finset.mem_filter] at hη; exact ⟨Ex_lt hη.1, hη.2⟩
    obtain ⟨i, hi, hlo⟩ := hinf.exists_gt lo
    exact ⟨i, hi, hlo.le.trans (le_endpt _ _)⟩
  choose J hJ hJle using hJ
  choose II hI hIle using hI
  obtain ⟨lo, -, hlos⟩ : ∃ lo : ℕ → ℕ, lo 0 = 0 ∧ ∀ n, lo (n + 1) =
      endpt (dd (γs n)) (II n (endpt (dd ρ) (J n (lo n) + 1)) + 1) :=
    ⟨fun n => Nat.rec 0 (fun n l => endpt (dd (γs n)) (II n (endpt (dd ρ) (J n l + 1)) + 1)) n,
      rfl, fun n => rfl⟩
  obtain ⟨j, hjdef⟩ : ∃ j : ℕ → ℕ, ∀ n, j n = J n (lo n) := ⟨_, fun _ => rfl⟩
  obtain ⟨i, hidef⟩ : ∃ i : ℕ → ℕ, ∀ n, i n = II n (endpt (dd ρ) (j n + 1)) :=
    ⟨_, fun _ => rfl⟩
  have hJn : ∀ n, (H ∩ block (dd ρ) (j n)).Nonempty ∧
      ∀ η ∈ Es n, Disjoint (b η) (block (dd ρ) (j n)) := fun n => by
    rw [hjdef]; exact hJ n (lo n)
  have hIn : ∀ n, ∀ η ∈ Fs n, Disjoint (b η) (block (dd (γs n)) (i n)) := fun n => by
    rw [hidef]; exact hI n _
  have f1 : ∀ n, lo n ≤ endpt (dd ρ) (j n) := fun n => by rw [hjdef]; exact hJle n (lo n)
  have f2 : ∀ n, endpt (dd ρ) (j n + 1) ≤ endpt (dd (γs n)) (i n) := fun n => by
    rw [hidef]; exact hIle n _
  have f3 : ∀ n, lo (n + 1) = endpt (dd (γs n)) (i n + 1) := fun n => by
    rw [hlos, hidef, hjdef]
  have f4 : ∀ n, endpt (dd (γs n)) (i n) < lo (n + 1) := fun n => by
    rw [f3]; exact endpt_lt_succ _ _
  have f5 : ∀ n, endpt (dd ρ) (j n) < endpt (dd ρ) (j n + 1) := fun n => endpt_lt_succ _ _
  have lo_strict : StrictMono lo := strictMono_nat_of_lt_succ fun n => by
    have := f1 n; have := f2 n; have := f4 n; have := f5 n; omega
  have j_strict : StrictMono j := strictMono_nat_of_lt_succ fun n => by
    have h1 : endpt (dd ρ) (j n) < endpt (dd ρ) (j (n + 1)) := by
      have := f1 (n + 1); have := f2 n; have := f4 n; have := f5 n; omega
    exact (endpt_strictMono _).lt_iff_lt.mp h1
  set S : Set ℕ := ⋃ n, H ∩ block (dd ρ) (j n) with hS
  have hSH : S ⊆ H := iUnion_subset fun n => inter_subset_left
  have hblockS : ∀ n, H ∩ block (dd ρ) (j n) ⊆ S :=
    fun n => subset_iUnion (fun n => H ∩ block (dd ρ) (j n)) n
  have hSinf : S.Infinite := by
    refine infinite_of_meets (d := dd ρ) (infinite_range_of_injective j_strict.injective) ?_
    rintro _ ⟨n, rfl⟩
    obtain ⟨x, hx⟩ := (hJn n).1
    exact ⟨x, hblockS n hx, hx.2⟩
  have hSdisj : ∀ n, Disjoint S (block (dd (γs n)) (i n)) := by
    intro n
    rw [Set.disjoint_left]
    intro x hxS hx
    simp only [hS, mem_iUnion] at hxS
    obtain ⟨m, hxm⟩ := hxS
    have a1 : endpt (dd ρ) (j m) ≤ x := hxm.2.1
    have a2 : x < endpt (dd ρ) (j m + 1) := hxm.2.2
    have b1 : endpt (dd (γs n)) (i n) ≤ x := hx.1
    have b2 : x < endpt (dd (γs n)) (i n + 1) := hx.2
    have c1 := f1 m; have c2 := f2 m; have c3 := f4 m; have c4 := f1 n; have c5 := f2 n
    have c6 := f5 n; have c7 := f3 n
    rcases lt_trichotomy m n with hmn | rfl | hmn
    · have := lo_strict.monotone (by omega : m + 1 ≤ n); omega
    · omega
    · have := lo_strict.monotone (by omega : n + 1 ≤ m); omega
  have hSad : ∀ η < ξ, (S ∩ b η).Finite := by
    intro η hη
    by_cases hρη : ρ ≤ η
    · obtain ⟨N, hN⟩ := Ex_cover {η} (by simpa only [Finset.mem_singleton, forall_eq] using hη)
      refine ((Finset.range N).finite_toSet.biUnion
        fun n _ => block_finite (dd ρ) (j n)).subset ?_
      rintro x ⟨hxS, hxη⟩
      simp only [hS, mem_iUnion] at hxS
      obtain ⟨n, hxn⟩ := hxS
      simp only [mem_iUnion, Finset.coe_range, mem_Iio, exists_prop]
      refine ⟨n, ?_, hxn.2⟩
      by_contra hn
      have hmem : η ∈ Es n := by
        simp only [hEs, Finset.mem_filter]
        exact ⟨Ex_mono (by omega) (hN (Finset.mem_singleton_self η)), hρη⟩
      exact Set.disjoint_left.mp ((hJn n).2 η hmem) hxη hxn.2
    · exact (hH η (not_le.mp hρη)).subset (inter_subset_inter_left _ hSH)
  refine ⟨S, hSH, ⟨?_, ?_, ?_⟩, ?_⟩
  · intro η hη
    rcases eq_or_ne η ξ with rfl | hne
    · simpa only [update_self] using hSinf
    · rw [update_of_ne hne]; exact hb.1 η (lt_of_le_of_ne hη hne)
  · intro η hη η' hη' hne
    by_cases h1 : η = ξ <;> by_cases h2 : η' = ξ
    · exact absurd (h1.trans h2.symm) hne
    · subst h1; rw [update_self, update_of_ne h2]; exact hSad η' (lt_of_le_of_ne hη' h2)
    · subst h2; rw [update_self, update_of_ne h1, inter_comm]
      exact hSad η (lt_of_le_of_ne hη h1)
    · rw [update_of_ne h1, update_of_ne h2]
      exact hb.2.1 η (lt_of_le_of_ne hη h1) η' (lt_of_le_of_ne hη' h2) hne
  · intro γ F hF
    by_cases hγ : γ ≤ ξ
    · obtain ⟨k, rfl⟩ : γ ∈ range v := hv ▸ hγ
      obtain ⟨m, hm⟩ := Ex_cover (F.erase ξ) fun η hη =>
        lt_of_le_of_ne (hF η (Finset.mem_of_mem_erase hη)).1 (Finset.ne_of_mem_erase hη)
      obtain ⟨nn, hnn⟩ : ∃ nn : ℕ → ℕ, nn = fun t => Nat.pair k (m + t) := ⟨_, rfl⟩
      have hnn_strict : StrictMono nn := fun t t' h => by
        rw [hnn]; exact Nat.pair_lt_pair_right k (by omega)
      have hγn : ∀ t, γs (nn t) = v k := fun t => by simp only [hγs, hnn, Nat.unpair_pair]
      have hi_strict : StrictMono fun t => i (nn t) := by
        intro t t' htt'
        have hlt := hnn_strict htt'
        have h1 := f4 (nn t); have h2 := f1 (nn t'); have h3 := f2 (nn t')
        have h4 := f5 (nn t')
        have h5 := lo_strict.monotone (by omega : nn t + 1 ≤ nn t')
        rw [hγn] at h1 h3
        have : endpt (dd (v k)) (i (nn t)) < endpt (dd (v k)) (i (nn t')) := by omega
        exact (endpt_strictMono _).lt_iff_lt.mp this
      refine (infinite_range_of_injective hi_strict.injective).mono ?_
      rintro _ ⟨t, rfl⟩ η hη
      rcases eq_or_ne η ξ with rfl | hne
      · rw [update_self]; have := hSdisj (nn t); rwa [hγn] at this
      · rw [update_of_ne hne]
        have hmem : η ∈ Fs (nn t) := by
          simp only [hFs, Finset.mem_filter, hγn]
          refine ⟨Ex_mono ?_ (hm (Finset.mem_erase.mpr ⟨hne, hη⟩)), (hF η hη).2⟩
          have := Nat.right_le_pair k (m + t); simp only [hnn]; omega
        have := hIn (nn t) η hmem
        rwa [hγn] at this
    · have hF0 : F = ∅ := Finset.eq_empty_of_forall_notMem fun η hη =>
        hγ ((hF η hη).2.trans (hF η hη).1)
      subst hF0; simpa only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true,
          ofPred_true] using infinite_univ
  · exact (infinite_range_of_injective j_strict.injective).mono
      (by rintro _ ⟨n, rfl⟩; exact hblockS n)

/-- The successor step of the construction. -/
theorem exists_step (b : OmegaOne → Set ℕ) (ξ : OmegaOne) (hb : Inv dd b (Iio ξ)) :
    ∃ S : Set ℕ, Inv dd (update b ξ S) (Iic ξ) ∧ (Cond dd e b ξ →
      {j | gset b (e ξ).1 (dd (e ξ).2) ∩ block (dd (e ξ).1) j ⊆ S}.Infinite) := by
  by_cases hc : Cond dd e b ξ
  · have hfin : {j | ¬ (gset b (e ξ).1 (dd (e ξ).2) ∩ block (dd (e ξ).1) j).Nonempty}.Finite :=
      hc.2.subset fun j hj =>
        Set.disjoint_iff_inter_eq_empty.mpr (Set.not_nonempty_iff_eq_empty.mp hj)
    obtain ⟨S, -, hS, hS'⟩ := exists_step_core dd b ξ hb (e ξ).1 _
      (fun η hη => gset_inter_finite b hη _) hfin
    exact ⟨S, hS, fun _ => hS'⟩
  · obtain ⟨S, -, hS, -⟩ := exists_step_core dd b ξ hb ⊥ univ
      (fun η hη => absurd hη not_lt_bot) (by simp [block_nonempty])
    exact ⟨S, hS, fun h => absurd h hc⟩

open scoped Classical in
/-- The value chosen at stage `ξ` from the earlier values `b`. -/
noncomputable def stepVal (ξ : OmegaOne) (b : OmegaOne → Set ℕ) : Set ℕ :=
  if h : Inv dd b (Iio ξ) then Classical.choose (exists_step dd e b ξ h) else ∅

open scoped Classical in
/-- The almost disjoint family, defined by recursion on `ω₁`. -/
noncomputable def fam : OmegaOne → Set ℕ :=
  wellFounded_lt.fix fun ξ rec => stepVal dd e ξ fun η => if h : η < ξ then rec η h else ∅

/-- The recursion equation of `fam`. -/
theorem fam_eq (ξ : OmegaOne) :
    fam dd e ξ = stepVal dd e ξ fun η => if _ : η < ξ then fam dd e η else ∅ := by
  rw [fam, WellFounded.fix_eq]

/-- Every initial segment of `fam` satisfies the invariant, and stage `ξ` catches its set
when `Cond` holds. -/
theorem fam_spec (ξ : OmegaOne) : Inv dd (fam dd e) (Iic ξ) ∧ (Cond dd e (fam dd e) ξ →
    {j | gset (fam dd e) (e ξ).1 (dd (e ξ).2) ∩ block (dd (e ξ).1) j ⊆ fam dd e ξ}.Infinite) := by
  induction ξ using WellFoundedLT.induction
  rename_i ξ ih
  obtain ⟨b, hb⟩ : ∃ b : OmegaOne → Set ℕ, b = fun η => if _ : η < ξ then fam dd e η else ∅ :=
    ⟨_, rfl⟩
  have hbξ : ∀ η < ξ, b η = fam dd e η := fun η h => by simp only [hb, dite_eq_ite, h, ↓reduceIte]
  have hInvb : Inv dd b (Iio ξ) :=
    (Inv.of_lt dd fun η h => (ih η h).1).congr dd fun η h => (hbξ η h).symm
  have heq : fam dd e ξ = Classical.choose (exists_step dd e b ξ hInvb) := by
    rw [fam_eq, ← hb]; simp only [stepVal, hInvb, ↓reduceDIte]
  obtain ⟨h1, h2⟩ := Classical.choose_spec (exists_step dd e b ξ hInvb)
  rw [← heq] at h1 h2
  have hagree : ∀ η ∈ Iic ξ, update b ξ (fam dd e ξ) η = fam dd e η := by
    intro η hη
    rcases eq_or_ne η ξ with rfl | hne
    · simp only [update_self]
    · rw [update_of_ne hne]; exact hbξ η (lt_of_le_of_ne hη hne)
  refine ⟨h1.congr dd hagree, fun hc => ?_⟩
  have hg : ∀ η < (e ξ).1, b η = fam dd e η := fun η h => hbξ η (lt_of_lt_of_le h hc.1)
  have hc' : Cond dd e b ξ := by
    refine ⟨hc.1, ?_⟩; rw [gset_congr hg]; exact hc.2
  have := h2 hc'
  rwa [gset_congr hg] at this

/-- No infinite set is almost disjoint from every member of the family. -/
theorem not_almostDisjoint_all
    (hdd : ∀ g : ℕ → ℕ, ¬ {β | ∃ N, ∀ n ≥ N, g n ≤ dd β n}.Countable)
    (y : Set ℕ) (hy : y.Infinite) (had : ∀ η, (y ∩ fam dd e η).Finite) : False := by
  set a := fam dd e with ha
  choose nxt hnxt hnxtlt using fun n => hy.exists_gt n
  have hne : ∀ s : Set OmegaOne, ¬ s.Countable → s.Nonempty :=
    fun s hs => Set.ne_empty_iff_nonempty.1 fun h => hs (h ▸ countable_empty)
  obtain ⟨α, N, hN⟩ := hne _ (hdd nxt)
  have hmeet : ∀ j ≥ N, (y ∩ block (dd α) j).Nonempty := by
    intro j hj
    refine ⟨nxt (endpt (dd α) j), hnxt _, mem_block_of_le (hnxtlt _).le ?_⟩
    exact hN _ (hj.trans (le_endpt _ _))
  have hfin : ∀ k, (y ∩ cset a α k).Finite := by
    intro k
    unfold cset
    cases enum α k with
    | none => simp only [Option.elim_none, empty_subset, inf_of_le_right, finite_empty]
    | some η => exact had η
  have htr : ∀ k, ∃ t, ∀ x ∈ y ∩ cset a α k, x < t := by
    intro k
    obtain ⟨M, hM⟩ := (hfin k).bddAbove
    exact ⟨M + 1, fun x hx => Nat.lt_succ_of_le (hM hx)⟩
  choose t ht using htr
  have hbad : {β | e.symm (α, β) < α}.Countable := by
    refine (OmegaOne.countable_Iio α).preimage (f := fun β => e.symm (α, β)) ?_
    intro β β' h
    simpa only using congrArg Prod.snd (e.symm.injective h)
  obtain ⟨β, ⟨M, hM⟩, hβ⟩ := hne ({β | ∃ N, ∀ n ≥ N, t n ≤ dd β n} \
      {β | e.symm (α, β) < α}) fun h => hdd t ((h.union hbad).mono fun x hx => by
    by_cases hxt : x ∈ {β | e.symm (α, β) < α}
    · exact Or.inr hxt
    · exact Or.inl ⟨hx, hxt⟩)
  have heξ : e (e.symm (α, β)) = (α, β) := e.apply_symm_apply _
  set ξ := e.symm (α, β) with hξ
  set G := gset a α (dd β) with hG
  have hyG : (y \ G).Finite := by
    refine ((Finset.range M).finite_toSet.biUnion fun k _ => hfin k).subset ?_
    rintro x ⟨hxy, hxG⟩
    obtain ⟨k, hk, hlt⟩ : ∃ k, x ∈ cset a α k ∧ ¬ x < dd β k := by
      by_contra hc
      simp only [not_exists, not_and, not_not] at hc
      exact hxG (by rw [hG]; exact fun k hk => hc k hk)
    simp only [mem_iUnion, Finset.coe_range, mem_Iio, exists_prop]
    refine ⟨k, ?_, hxy, hk⟩
    by_contra hkM
    exact hlt ((ht k x ⟨hxy, hk⟩).trans_le (hM k (by omega)))
  obtain ⟨B, hB⟩ := hyG.bddAbove
  have hinG : ∀ j, N + B < j → ∀ x ∈ y ∩ block (dd α) j, x ∈ G := by
    intro j hj x hx
    by_contra hxG
    have := hB ⟨hx.1, hxG⟩
    have := le_of_mem_block hx.2
    omega
  have hcond : Cond dd e a ξ := by
    simp only [Cond, heξ]
    refine ⟨not_lt.mp hβ, (finite_Iic (N + B)).subset fun j hj => ?_⟩
    by_contra hjB
    simp only [mem_Iic, not_le] at hjB
    obtain ⟨x, hx⟩ := hmeet j (by omega)
    exact Set.disjoint_left.mp hj (hinG j hjB x hx) hx.2
  have hT := (fam_spec dd e ξ).2 hcond
  simp only [heξ] at hT
  refine (infinite_of_meets (d := dd α) (hT.sdiff (finite_Iic (N + B))) ?_) (had ξ)
  rintro j ⟨hjT, hjB⟩
  simp only [mem_Iic, not_le] at hjB
  obtain ⟨x, hx⟩ := hmeet j (by omega)
  exact ⟨x, ⟨hx.1, hjT ⟨hinG j hjB x hx, hx.2⟩⟩, hx.2⟩

end Construction

/-- `ω₁` has cardinality `ℵ₁`. -/
theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  unfold OmegaOne
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- **Pelayo Gómez's theorem.** If `𝔡 = ℵ₁` then `𝔞 = ℵ₁`. -/
theorem proved : SetTheoreticFlagship.RoitmanDEqAleph1ImpliesAEqAleph1 := by
  intro hd
  obtain ⟨D, hD, hDcard⟩ := CardinalCharacteristics.exists_dominating_cardinal_eq
  rw [hd] at hDcard
  obtain ⟨enumD⟩ : Nonempty (OmegaOne ≃ D) := Cardinal.eq.mp (mk_omegaOne.trans hDcard.symm)
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ OmegaOne × OmegaOne) := by
    refine Cardinal.eq.mp ?_
    rw [Cardinal.mk_prod, Cardinal.lift_id, mk_omegaOne,
      Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)]
  set dd : OmegaOne → ℕ → ℕ := fun β => (enumD (e β).1 : ℕ → ℕ) with hdd_def
  have hdd : ∀ g : ℕ → ℕ, ¬ {β | ∃ N, ∀ n ≥ N, g n ≤ dd β n}.Countable := by
    intro g hc
    obtain ⟨f, hf, hgf⟩ := hD g
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp hgf
    set α₀ := enumD.symm ⟨f, hf⟩
    have hinj : Injective fun γ : OmegaOne => e.symm (α₀, γ) := fun γ γ' h => by
      simpa only using congrArg Prod.snd (e.symm.injective h)
    have hsub : range (fun γ : OmegaOne => e.symm (α₀, γ)) ⊆ {β | ∃ N, ∀ n ≥ N, g n ≤ dd β n} := by
      rintro _ ⟨γ, rfl⟩
      refine ⟨N, fun n hn => ?_⟩
      simp only [hdd_def, Equiv.apply_symm_apply, α₀]
      exact hN n hn
    have hcount : (univ : Set OmegaOne).Countable := by
      simpa only [preimage_range] using (hc.mono hsub).preimage hinj
    exact not_countable (countable_univ_iff.mp hcount)
  set a := fam dd e with ha
  have hinf : ∀ η, (a η).Infinite := fun η => (fam_spec dd e η).1.1 η (mem_Iic.2 le_rfl)
  have had : ∀ η η', η ≠ η' → (a η ∩ a η').Finite := fun η η' hne =>
    (fam_spec dd e (max η η')).1.2.1 η (mem_Iic.2 (le_max_left _ _)) η'
      (mem_Iic.2 (le_max_right _ _)) hne
  have hinj : Injective a := fun η η' h => by
    by_contra hne
    have := had η η' hne
    rw [h, inter_self] at this
    exact hinf η' this
  have hMAD : CardinalCharacteristics.IsMADFamily (range a) := by
    refine ⟨infinite_range_of_injective hinj, ⟨?_, ?_⟩, fun A' hA' hsub => ?_⟩
    · rintro _ ⟨η, rfl⟩; exact hinf η
    · rintro _ ⟨η, rfl⟩ _ ⟨η', rfl⟩ hne
      exact had η η' fun h => hne (h ▸ rfl)
    · refine Subset.antisymm (fun y hy => ?_) hsub
      by_contra hny
      exact not_almostDisjoint_all dd e hdd y (hA'.1 y hy) fun η =>
        hA'.2 y hy (a η) (hsub ⟨η, rfl⟩) fun h => hny ⟨η, h.symm⟩
  refine le_antisymm ?_ CardinalCharacteristics.aleph_one_le_almostDisjointNumber
  calc CardinalCharacteristics.almostDisjointNumber ≤ #(range a) :=
        CardinalCharacteristics.almostDisjointNumber_le_of_witness hMAD
    _ = ℵ₁ := by rw [Cardinal.mk_range_eq a hinj, mk_omegaOne]

end TopologyByExample.OpenProblems.Solutions.TbeOp0020

end
end _Consolidated_007

-- Source: TbeOp0067/Extension.lean
section _Consolidated_008

/-!
# Adding a countable dense set to a Dowker space

Suppose continuum many clopen sets suffice to separate disjoint closed sets of a
Dowker space. Adjoin a countable set of isolated points, indexed by finite binary
patterns. At the old points require open traces and agreement with finitely many
coordinates on the new points. The old space is a closed subspace, and clopen
separators extend coordinate by coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.SeparableDowker

variable {X ι : Type}

/-- Countable subsets of a set of size at most continuum can be coded by reals. -/
theorem countableSubsets_le (h : #X ≤ 𝔠) : #{s : Set X // s.Countable} ≤ 𝔠 := by
  calc
    _ ≤ #{s : Set X // #s ≤ ℵ₀} :=
      mk_subtype_le_of_subset fun _ hs ↦ le_aleph0_iff_set_countable.mpr hs
    _ ≤ max #X ℵ₀ ^ ℵ₀ := mk_bounded_set_le X ℵ₀
    _ ≤ 𝔠 ^ ℵ₀ := power_le_power_right (max_le h aleph0_le_continuum)
    _ = 𝔠 := continuum_power_aleph0

private abbrev Code := Finset ℕ × Finset (Finset ℕ) × ℕ

open Classical in
private def trace (s : Set ℕ) (t : Finset ℕ) := t.filter fun n ↦ n ∈ s

private def reads (s : Set ℕ) (c : Code) : Prop := trace s c.1 ∈ c.2.1

private theorem realize (e : ι ↪ Set ℕ) (s : Finset ι) (p : ι → Prop) (n : ℕ) :
    ∃ c : Code, n ≤ c.2.2 ∧ ∀ i ∈ s, reads (e i) c ↔ p i := by
  classical
  have hsep (i j : ι) : ∃ k, (k ∈ e i ↔ k ∈ e j) → i = j := by
    by_contra! h
    exact (h 0).2 (e.injective (Set.ext fun k ↦ (h k).1))
  choose k hk using hsep
  let t := (s ×ˢ s).image (fun ij ↦ k ij.1 ij.2)
  let f := fun i ↦ trace (e i) t
  refine ⟨(t, (s.filter p).image f, n), le_rfl, fun i hi ↦ ?_⟩
  change f i ∈ (s.filter p).image f ↔ p i
  constructor
  · intro h
    obtain ⟨j, hj, he⟩ := Finset.mem_image.mp h
    obtain ⟨hjs, hp⟩ := Finset.mem_filter.mp hj
    have hkt : k j i ∈ t := Finset.mem_image.mpr ⟨(j, i), Finset.mem_product.mpr ⟨hjs, hi⟩, rfl⟩
    have hji := hk j i (by
      have := Finset.ext_iff.mp he (k j i)
      simpa only [trace, Finset.mem_filter, hkt, true_and, f] using this)
    exact hji ▸ hp
  · exact fun hp ↦ Finset.mem_image.mpr ⟨i, Finset.mem_filter.mpr ⟨hi, hp⟩, rfl⟩

variable (U : ι → Set X) (e : ι ↪ Set ℕ)

private def Extension (_U : ι → Set X) (_e : ι ↪ Set ℕ) := X ⊕ Code

private def old (x : X) : Extension U e := Sum.inl x
private def fresh (c : Code) : Extension U e := Sum.inr c

variable [TopologicalSpace X]

private instance : TopologicalSpace (Extension U e) where
  IsOpen A := IsOpen (old U e ⁻¹' A) ∧ ∀ x, old U e x ∈ A →
    ∃ (s : Finset ι) (n : ℕ), ∀ c : Code, n ≤ c.2.2 →
      (∀ i ∈ s, reads (e i) c ↔ x ∈ U i) → fresh U e c ∈ A
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨∅, 0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter A B hA hB := by
    classical
    refine ⟨hA.1.inter hB.1, fun x hx ↦ ?_⟩
    obtain ⟨s, n, hs⟩ := hA.2 x hx.1
    obtain ⟨t, m, ht⟩ := hB.2 x hx.2
    exact ⟨s ∪ t, max n m, fun c hc h ↦
      ⟨hs c (le_trans (le_max_left _ _) hc) fun i hi ↦ h i (Finset.mem_union_left _ hi),
        ht c (le_trans (le_max_right _ _) hc) fun i hi ↦ h i (Finset.mem_union_right _ hi)⟩⟩
  isOpen_sUnion D hD := by
    refine ⟨?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun A hA ↦ (hD A hA).1
    obtain ⟨A, hA, hxA⟩ := mem_sUnion.mp hx
    obtain ⟨s, n, hs⟩ := (hD A hA).2 x hxA
    exact ⟨s, n, fun c hc h ↦ mem_sUnion.mpr ⟨A, hA, hs c hc h⟩⟩

private theorem old_closed : IsClosedEmbedding (old U e) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨⟨fun _ h ↦ h.1⟩, Sum.inl_injective, fun A hA ↦ ?_⟩
  refine isOpen_compl_iff.mp ⟨?_, fun _ _ ↦ ⟨∅, 0, fun c _ _ ↦ ?_⟩⟩
  · rw [preimage_compl, preimage_image_eq _ (show Injective (old U e) from Sum.inl_injective)]
    exact hA.isOpen_compl
  · rintro ⟨_, _, h⟩
    cases h

private instance [T1Space X] : T1Space (Extension U e) where
  t1 z := by
    cases z with
    | inl x =>
      change IsClosed ({old U e x} : Set (Extension U e))
      simpa only [image_singleton] using
        (old_closed U e).isClosedMap _ (isClosed_singleton (x := x))
    | inr c =>
      refine isOpen_compl_iff.mp ⟨?_, fun _ _ ↦ ⟨∅, c.2.2 + 1, fun d hd _ h ↦ ?_⟩⟩
      · convert isOpen_univ using 1
        ext x
        exact iff_of_true (fun h ↦ by cases h) trivial
      · have he : d = c := Sum.inr.inj h
        exact Nat.not_succ_le_self _ (he ▸ hd)

private instance : SeparableSpace (Extension U e) := by
  refine ⟨range (fresh U e), countable_range _, dense_iff_inter_open.mpr ?_⟩
  rintro A hA ⟨z, hz⟩
  cases z with
  | inr c => exact ⟨_, hz, c, rfl⟩
  | inl x =>
    obtain ⟨s, n, hs⟩ := hA.2 x hz
    obtain ⟨c, hn, hc⟩ := realize e s (fun i ↦ x ∈ U i) n
    exact ⟨_, hs c hn hc, c, rfl⟩

private def cut (i : ι) : Set (Extension U e) :=
  {z | Sum.elim (fun x ↦ x ∈ U i) (reads (e i)) z}

private theorem cut_clopen (i : ι) (hi : IsClopen (U i)) : IsClopen (cut U e i) := by
  classical
  refine ⟨isOpen_compl_iff.mp ⟨hi.isClosed.isOpen_compl, fun x hx ↦
    ⟨{i}, 0, fun c _ hc h ↦ hx ((hc i (Finset.mem_singleton_self _)).mp h)⟩⟩,
    hi.isOpen, fun x hx ↦
      ⟨{i}, 0, fun c _ hc ↦ (hc i (Finset.mem_singleton_self _)).mpr hx⟩⟩

private theorem isolated (A : Set (Extension U e)) :
    IsOpen (A ∩ (range (old U e))ᶜ) := by
  have h x : old U e x ∉ A ∩ (range (old U e))ᶜ := fun hx ↦ hx.2 ⟨x, rfl⟩
  exact ⟨by rw [show old U e ⁻¹' (A ∩ (range (old U e))ᶜ) = ∅ from
    eq_empty_iff_forall_notMem.mpr h]; exact isOpen_empty, fun x hx ↦ (h x hx).elim⟩

private theorem separate {A B : Set (Extension U e)} (hA : IsClosed A) (hB : IsClosed B)
    (hd : Disjoint A B) (i : ι) (hi : IsClopen (U i)) (ha : old U e ⁻¹' A ⊆ U i)
    (hb : Disjoint (U i) (old U e ⁻¹' B)) : SeparatedNhds A B := by
  let Q := cut U e i
  let D := (range (old U e))ᶜ
  have hQ : IsClopen Q := cut_clopen U e i hi
  refine ⟨(Q \ B) ∪ (A ∩ D), (Qᶜ \ A) ∪ (B ∩ D),
    (hQ.isOpen.sdiff hB).union (isolated U e A),
    (hQ.compl.isOpen.sdiff hA).union (isolated U e B), ?_, ?_, ?_⟩
  · intro z hz
    by_cases h : z ∈ range (old U e)
    · obtain ⟨x, rfl⟩ := h
      exact Or.inl ⟨ha hz, disjoint_left.mp hd hz⟩
    exact Or.inr ⟨hz, h⟩
  · intro z hz
    by_cases h : z ∈ range (old U e)
    · obtain ⟨x, rfl⟩ := h
      exact Or.inl ⟨disjoint_right.mp hb hz, disjoint_right.mp hd hz⟩
    exact Or.inr ⟨hz, h⟩
  · exact disjoint_left.mpr fun _ h k ↦ h.elim
      (fun a ↦ k.elim (fun b ↦ b.1 a.1) (fun b ↦ a.2 b.1))
      (fun a ↦ k.elim (fun b ↦ b.2 a.1) (fun b ↦ disjoint_left.mp hd a.1 b.1))

/-- A Dowker space with a family of at most continuum many clopen separators has
a separable Dowker extension. Only the sets actually used need be clopen. -/
theorem of_separators [T1Space X] (hX : ¬ CountablyParacompactSpace X) (hι : #ι ≤ 𝔠)
    (hU : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ i, IsClopen (U i) ∧ ((A ⊆ U i ∧ Disjoint (U i) B) ∨ (B ⊆ U i ∧ Disjoint (U i) A))) :
    OpenProblems.SetTheoreticFlagship.SeparableDowkerSpaceZfc := by
  have he : Nonempty (ι ↪ Set ℕ) := by
    change #ι ≤ #(Set ℕ)
    rwa [mk_set, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ := he
  refine ⟨Extension U e, inferInstance, ⟨⟨?_⟩, inferInstance, fun h ↦
    hX (old_closed U e).countablyParacompactSpace⟩, inferInstance⟩
  intro A B hA hB hd
  have hc := (old_closed U e).continuous
  obtain ⟨i, hi, h | h⟩ := hU _ _ (hA.preimage hc) (hB.preimage hc) (hd.preimage _)
  · exact separate U e hA hB hd i hi h.1 h.2
  · exact (separate U e hB hA hd.symm i hi h.1 h.2).symm

end TopologyByExample.SeparableDowker

end
end _Consolidated_008

-- Source: TbeOp0377.lean
section _Consolidated_009

/-!
# TBE-OP-0377: a hereditarily normal Dowker space in ZFC

Problem 45 of Watson's chapter of *Open Problems in Topology* (van Mill and Reed, eds., 1990)
asks whether ZFC proves the existence of a hereditarily normal Dowker space, that is, a
hereditarily normal `T₁` space that is not countably paracompact. Z. Balogh answered yes
(*A small Dowker space in ZFC*, Proc. Amer. Math. Soc. 124 (1996), 2555–2560): he constructed
in ZFC a hereditarily normal, σ-relatively discrete space of cardinality continuum whose product
with the unit interval is not normal.

**This file contains no new mathematics.** All of the work is in the library's existing
formalization of Balogh's construction (`TopologyByExample.Spaces.BaloghLayers` and
`TopologyByExample.Spaces.BaloghSpaces`), which defines the space `TopologyByExample.Balogh.Space`
and proves that it is `T₁`, that it is completely normal (separated sets have disjoint
neighbourhoods, which is equivalent to hereditary normality), and that it is not countably
metacompact. Since a countably paracompact space is countably metacompact and a completely normal
space is normal, this file only assembles those facts into the catalogue statement.

Watson's problem was read directly. Balogh's paper itself was not read: its abstract was seen
only through a search summary. That his space was built to be hereditarily normal is also
stated in the introduction of P. Nyikos, *A screenable, σ-relatively discrete Dowker space*
(manuscript on the author's web page, read). Hereditary normality is not taken on trust from
these sources: it is proved in the library's formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0377

open TopologyByExample.OpenProblems.SetTheoreticFlagship

/-- **TBE-OP-0377** holds: Balogh's space is a hereditarily (completely) normal Dowker space,
constructed in ZFC. -/
theorem proved : HereditarilyNormalDowkerSpaceZfc :=
  ⟨Balogh.Space, inferInstance,
    ⟨inferInstance, inferInstance, fun _ ↦ Balogh.not_countablyMetacompactSpace inferInstance⟩,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0377

end
end _Consolidated_009

-- Source: TbeOp0042.lean
section _Consolidated_010

/-!
# Morita's conjecture M(b)

Problem TBE-OP-0042 asks whether a normal `T₁` space `X` must be metrizable when `X × Y` is
normal for every normal `T₁` space `Y` whose product with every metrizable space is normal. The
answer is yes, in ZFC. The argument of K. Chiba, T. C. Przymusiński and M. E. Rudin (Topology
Appl. 22 (1986), Proposition 1 and Lemma 3) reduces a positive answer to the existence, for every
uncountable cardinal `κ`, of a normal space whose products with all metrizable spaces are normal
and which has an increasing open `ω₁`-cover with no refinement by at most `κ` closed sets;
Z. Balogh (Topology Appl. 115 (2001), Theorem 1) constructed such spaces.

The proof is assembled in `TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`, which
describes which parts follow the two papers and which are our own arguments.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp0042.proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0042

/-- **Chiba–Przymusiński–Rudin and Balogh.** A normal `T₁` space whose product with every normal
`T₁` space having normal products with all metrizable spaces is normal, is metrizable. -/
theorem proved : SetTheoreticFlagship.MoritaConjectureB :=
  Morita.moritaConjectureB

end TopologyByExample.OpenProblems.Solutions.TbeOp0042

end
end _Consolidated_010

-- Source: TbeOp0066.lean
section _Consolidated_011

/-!
# Morita's conjecture M(c)

Problem TBE-OP-0066 asks whether a normal `T₁` space `X` must be metrizable and a countable union
of closed locally compact subspaces when `X × Y` is normal for every normal `T₁` countably
paracompact space `Y`. The answer is yes, in ZFC. Here it is derived from Morita's conjecture
M(b) (TBE-OP-0042, proved following K. Chiba, T. C. Przymusiński and M. E. Rudin (Topology Appl.
22 (1986)) and Z. Balogh (Topology Appl. 115 (2001))) through the implication M(b) ⇒ M(c)
formalized in `TopologyByExample.OpenProblems.Solutions.Morita.BImpliesC`. That implication is
due to Morita; its formalization is our own reconstruction (see that file).

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp0066.proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0066

/-- **Morita's conjecture M(c).** A normal `T₁` space whose product with every normal `T₁`
countably paracompact space is normal is metrizable and a countable union of closed locally
compact subspaces. -/
theorem proved : SetTheoreticFlagship.MoritaConjectureC :=
  Morita.moritaConjectureC

end TopologyByExample.OpenProblems.Solutions.TbeOp0066

end
end _Consolidated_011

-- Source: TbeOp0067/Splitting.lean
section _Consolidated_012

/-!
# A splitting construction under CH

We use a version of the trace construction of Carvalho and Rodrigues
(arXiv:2612.09821, §§3–4). At each countable ordinal we split countably many
tests. They include the countable sets coded below this stage and both pieces
of every earlier split. Thus after entering a trace an infinite test can still
avoid any prescribed finite collection of later traces.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.SeparableDowker.Trace

local notation "Ω" => OmegaOne

/-- Choose distinct representatives of countably many infinite sets. -/
private theorem transversal {ι : Type} [Countable ι] (S : ι → Set Ω)
    (hS : ∀ i, (S i).Infinite) : ∃ f : ι → Ω, Injective f ∧ ∀ i, f i ∈ S i := by
  obtain ⟨r, hr⟩ := exists_injective_nat ι
  have pick (i : ι) (prev : ∀ j, r j < r i → Ω) :
      ∃ x ∈ S i, ∀ j (h : r j < r i), x ≠ prev j h := by
    have : Finite {j // r j < r i} := ((finite_Iio (r i)).preimage hr.injOn).to_subtype
    obtain ⟨x, hx, hn⟩ := (hS i).exists_notMem_finite
      (finite_range (fun j : {j // r j < r i} ↦ prev j.val j.property))
    exact ⟨x, hx, fun j h e ↦ hn ⟨⟨j, h⟩, e.symm⟩⟩
  choose step hstep hd using pick
  let f := (measure r).wf.fix (C := fun _ ↦ Ω) step
  have hf (i) : f i = step i (fun j _ ↦ f j) := WellFounded.fix_eq _ _ _
  have hne {i j} (h : r j < r i) : f i ≠ f j := by
    rw [hf i]
    exact hd i _ j h
  refine ⟨f, fun i j h ↦ hr ?_, fun i ↦ ?_⟩
  · exact le_antisymm (le_of_not_gt fun H ↦ hne H h) (le_of_not_gt fun H ↦ hne H h.symm)
  · rw [hf]
    exact hstep _ _

private theorem split_tests {T : Set (Set Ω)} (hT : T.Countable) (δ : Ω) :
    ∃ A ⊆ Iio δ, ∀ S ∈ T, S ⊆ Iio δ → S.Infinite →
      (S ∩ A).Infinite ∧ (S \ A).Infinite := by
  let I := {S : Set Ω // S ∈ T ∧ S ⊆ Iio δ ∧ S.Infinite}
  have : Countable I := (hT.mono (show {S | S ∈ T ∧ S ⊆ Iio δ ∧ S.Infinite} ⊆ T
    from fun _ h ↦ h.1)).to_subtype
  obtain ⟨f, hf, hm⟩ := transversal (fun t : I × Bool × ℕ ↦ t.1.val) fun t ↦ t.1.property.2.2
  let A : Set Ω := {x | ∃ i n, f (i, true, n) = x}
  refine ⟨A, ?_, fun S hS hs hi ↦ ?_⟩
  · rintro _ ⟨i, n, rfl⟩
    exact i.property.2.1 (hm (i, true, n))
  · let i : I := ⟨S, hS, hs, hi⟩
    have hinf (b : Bool) : (range fun n ↦ f (i, b, n)).Infinite :=
      infinite_range_of_injective fun _ _ e ↦ congrArg (fun t ↦ t.2.2) (hf e)
    constructor
    · refine (hinf true).mono ?_
      rintro _ ⟨n, rfl⟩
      exact ⟨hm (i, true, n), i, n, rfl⟩
    · refine (hinf false).mono ?_
      rintro _ ⟨n, rfl⟩
      refine ⟨hm (i, false, n), ?_⟩
      rintro ⟨j, k, e⟩
      cases hf e

private structure Stage (δ : Ω) where
  tests : Set (Set Ω)
  small : tests.Countable
  cut : Set Ω
  below : cut ⊆ Iio δ
  split : ∀ S ∈ tests, S ⊆ Iio δ → S.Infinite →
    (S ∩ cut).Infinite ∧ (S \ cut).Infinite

private def pieces {δ : Ω} (s : Stage δ) : Set (Set Ω) :=
  ((fun S ↦ S ∩ s.cut) '' s.tests) ∪ ((fun S ↦ S \ s.cut) '' s.tests)

private theorem pieces_countable {δ : Ω} (s : Stage δ) : (pieces s).Countable :=
  (s.small.image _).union (s.small.image _)

variable (B : Ω → Set Ω)

private def step (δ : Ω) (prev : ∀ η, η < δ → Stage η) : Stage δ := by
  let T : Set (Set Ω) := B '' Iio δ ∪ ⋃ η, ⋃ h : η < δ, pieces (prev η h)
  have h := OmegaOne.countable_Iio δ
  have ht : T.Countable := (h.image B).union (h.biUnion fun η hη ↦ pieces_countable (prev η hη))
  exact ⟨T, ht, (split_tests ht δ).choose, (split_tests ht δ).choose_spec.1,
    (split_tests ht δ).choose_spec.2⟩

private def stage : ∀ δ, Stage δ := wellFounded_lt.fix (step B)

private theorem tests_eq (δ : Ω) :
    (stage B δ).tests = B '' Iio δ ∪ ⋃ η < δ, pieces (stage B η) := by
  unfold stage
  rw [WellFounded.fix_eq]
  rfl

private def cut (δ : Ω) : Set Ω := (stage B δ).cut

/-- After entering one cut, removing finitely many later cuts leaves infinitely
many points, and the remainder is a test at every subsequent stage. -/
private theorem survives {δ i : Ω} (hi : i < δ) (hb : B i ⊆ Iio δ) (hinf : (B i).Infinite)
    (F : Finset Ω) (hf : ∀ η ∈ F, δ < η) :
    ∃ S ⊆ B i ∩ cut B δ, S.Infinite ∧ (∀ η ∈ F, Disjoint S (cut B η)) ∧
      ∀ ζ, δ < ζ → (∀ η ∈ F, η < ζ) → S ∈ (stage B ζ).tests := by
  induction F using Finset.induction_on_max with
  | empty =>
    have ht : B i ∈ (stage B δ).tests := by
      rw [tests_eq]
      exact Or.inl (mem_image_of_mem B hi)
    refine ⟨_, Subset.rfl, ((stage B δ).split _ ht hb hinf).1, by simp, fun ζ hζ _ ↦ ?_⟩
    rw [tests_eq]
    exact Or.inr (mem_iUnion₂.mpr ⟨δ, hζ, Or.inl ⟨B i, ht, rfl⟩⟩)
  | insert η F hmax ih =>
    have hη := hf η (Finset.mem_insert_self _ _)
    obtain ⟨S, hs, hsi, hd, ht⟩ := ih fun j hj ↦ hf j (Finset.mem_insert_of_mem hj)
    have htest := ht η hη hmax
    have hsub : S ⊆ Iio η := fun _ hx ↦ lt_trans (hb (hs hx).1) hη
    refine ⟨S \ cut B η, sdiff_subset.trans hs,
      ((stage B η).split _ htest hsub hsi).2, ?_, fun ζ _ hζ ↦ ?_⟩
    · intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact disjoint_sdiff_left
      · exact (hd j hj).mono_left sdiff_subset
    · rw [tests_eq]
      exact Or.inr (mem_iUnion₂.mpr ⟨η, hζ η (Finset.mem_insert_self _ _),
        Or.inr ⟨S, htest, rfl⟩⟩)

/-- A countable ordinal above a prescribed starting point, closed under a
countable-valued correspondence. -/
private theorem close_under (T : Ω → Set Ω) (ht : ∀ θ, (T θ).Countable) (b : Ω) :
    ∃ δ, b < δ ∧ ∀ θ < δ, T θ ⊆ Iio δ := by
  have hnext (a : Ω) : ∃ u, a < u ∧ ∀ θ ≤ a, T θ ⊆ Iio u := by
    obtain ⟨v, hv⟩ := OmegaOne.bddAbove_of_countable
      ((OmegaOne.countable_Iic a).biUnion fun θ _ ↦ ht θ)
    obtain ⟨u, hu⟩ := exists_gt (max a v)
    exact ⟨u, (le_max_left _ _).trans_lt hu, fun θ hθ _ hx ↦
      (hv (mem_iUnion₂.mpr ⟨θ, hθ, hx⟩)).trans_lt ((le_max_right _ _).trans_lt hu)⟩
  choose next hlt hstep using hnext
  let t (n : ℕ) : Ω := Nat.rec b (fun _ a ↦ next a) n
  have hbound := OmegaOne.bddAbove_of_countable (countable_range t)
  refine ⟨⨆ n, t n, (hlt b).trans_le (le_ciSup hbound 1), fun θ hθ x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hθ
  exact lt_of_lt_of_le (hstep (t n) θ hn.le hx) (le_ciSup hbound (n + 1))

/-- Cardinality of the first uncountable ordinal. -/
theorem mk_omega : #Ω = ℵ₁ := by
  change #(Ordinal.omega (1 : Ordinal.{0})).ToType = ℵ₁
  rw [mk_toType, Ordinal.card_omega]

private theorem enumerate (h : continuum.{0} = ℵ₁) :
    ∃ B : Ω → Set Ω, (∀ i, (B i).Countable) ∧ ∀ S : Set Ω, S.Countable → ∃ i, B i = S := by
  have he : Nonempty ({S : Set Ω // S.Countable} ↪ Ω) := by
    change #{S : Set Ω // S.Countable} ≤ #Ω
    exact (countableSubsets_le (mk_omega.le.trans aleph_one_le_continuum)).trans_eq
      (h.trans mk_omega.symm)
  obtain ⟨e⟩ := he
  have : Nonempty {S : Set Ω // S.Countable} := ⟨∅, countable_empty⟩
  exact ⟨fun i ↦ (invFun e i).val, fun i ↦ (invFun e i).property, fun S hS ↦
    ⟨e ⟨S, hS⟩, congrArg Subtype.val (leftInverse_invFun e.injective ⟨S, hS⟩)⟩⟩

private theorem test_above (hen : ∀ S : Set Ω, S.Countable → ∃ i, B i = S)
    {U : Set Ω} (hU : ¬BddAbove U) (θ : Ω) :
    ∃ i, B i ⊆ U ∩ Ioi θ ∧ (B i).Infinite := by
  have hi : (U ∩ Ioi θ).Infinite := by
    intro hf
    obtain ⟨b, hb⟩ := hf.bddAbove
    obtain ⟨x, hx, h⟩ := not_bddAbove_iff.mp hU (max b θ)
    exact (not_le.mpr ((le_max_left _ _).trans_lt h))
      (hb ⟨hx, (le_max_right _ _).trans_lt h⟩)
  let f := hi.natEmbedding _
  obtain ⟨i, h⟩ := hen _ (countable_range (fun n ↦ (f n).val))
  refine ⟨i, ?_⟩
  rw [h]
  exact ⟨range_subset_iff.mpr fun n ↦ (f n).property,
    infinite_range_of_injective (Subtype.val_injective.comp f.injective)⟩

/-- Every tail of the trace at δ meets U even after deleting finitely many
later traces. -/
def Hits (A : Ω → Set Ω) (δ : Ω) (U : Set Ω) : Prop :=
  ∀ θ < δ, ∀ F : Finset Ω, (∀ η ∈ F, δ < η) →
    ∃ ξ ∈ U, θ < ξ ∧ ξ ∈ A δ ∧ ∀ η ∈ F, ξ ∉ A η

private theorem hits_of_closed {U : Set Ω} (i : Ω → Ω)
    (hs : ∀ θ, B (i θ) ⊆ U ∩ Ioi θ) (hi : ∀ θ, (B (i θ)).Infinite)
    {δ : Ω} (hc : ∀ θ < δ, insert (i θ) (B (i θ)) ⊆ Iio δ) : Hits (cut B) δ U := by
  intro θ hθ F hF
  have hh := hc θ hθ
  obtain ⟨S, hsub, hinf, hd, _⟩ := survives B (show i θ < δ from hh (mem_insert _ _))
    (fun x hx ↦ hh (mem_insert_of_mem _ hx)) (hi θ) F hF
  obtain ⟨x, hx⟩ := hinf.nonempty
  obtain ⟨hB, hA⟩ := hsub hx
  exact ⟨x, (hs θ hB).1, (hs θ hB).2, hA, fun η hη ↦ disjoint_left.mp (hd η hη) hx⟩

/-- A system of traces that simultaneously meet any pair of unbounded sets. -/
structure System where
  /-- The trace assigned to an ordinal. -/
  A : Ω → Set Ω
  /-- The trace lies below the ordinal. -/
  below : ∀ δ, A δ ⊆ Iio δ
  /-- Simultaneous hits occur arbitrarily high. -/
  hits : ∀ U V : Set Ω, ¬BddAbove U → ¬BddAbove V → ∀ b, ∃ δ,
    b < δ ∧ Hits A δ U ∧ Hits A δ V

/-- The continuum hypothesis supplies the trace system. -/
theorem exists_system (h : continuum.{0} = ℵ₁) : Nonempty System := by
  obtain ⟨B, hc, he⟩ := enumerate h
  refine ⟨cut B, fun δ ↦ (stage B δ).below, fun U V hU hV b ↦ ?_⟩
  choose i hi hi' using test_above B he hU
  choose j hj hj' using test_above B he hV
  obtain ⟨δ, hδ, ht⟩ := close_under (fun θ ↦
    insert (i θ) (B (i θ)) ∪ insert (j θ) (B (j θ)))
    (fun _ ↦ ((hc _).insert _).union ((hc _).insert _)) b
  exact ⟨δ, hδ, hits_of_closed B i hi hi' (fun θ hθ ↦ subset_union_left.trans (ht θ hθ)),
    hits_of_closed B j hj hj' (fun θ hθ ↦ subset_union_right.trans (ht θ hθ))⟩

end TopologyByExample.SeparableDowker.Trace

end
end _Consolidated_012

-- Source: TbeOp0067/Walk.lean
section _Consolidated_013

/-!
# The walk space when the continuum is at least aleph two

We use the library's construction of the Carvalho–Rodrigues Dowker space.
One side of each disjoint closed pair in its core is Lindelöf. Countably many
basic clopens covering this side and avoiding the other give a clopen separator.
Only sequences from a base of size at most aleph two are required.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set
open Cardinal hiding univ

namespace TopologyByExample.SeparableDowker

open DowkerAlephTwo

private abbrev Index := Option (Pt × Omega2)

private def basic : Index → Set Pt
  | none => ∅
  | some (p, γ) => if γ < p.o then G p.o p.z γ else {p}

private theorem exists_basic {A B : Set Pt} (hB : IsClosed B) (hd : Disjoint A B)
    (p : Pt) : ∃ i, IsClopen (basic i) ∧ Disjoint (basic i) B ∧ (p ∈ A → p ∈ basic i) := by
  by_cases hp : p ∈ A
  · have hpB := disjoint_left.mp hd hp
    by_cases hE : p.o ∈ E
    · obtain ⟨γ, hγ, h⟩ := IsClosed.exists_avoid hB hpB hE
      refine ⟨some (p, γ), ?_⟩
      rw [basic, ite_eq_left hγ]
      refine ⟨⟨isClosed_G _ _ hγ, isOpen_G _ _ hγ⟩, disjoint_left.mpr ?_, fun _ ↦ Or.inl rfl⟩
      rintro ⟨ξ, k⟩ (he | ⟨h₁, h₂, hk⟩)
      · exact he.symm ▸ hpB
      · change k = _ at hk
        rw [hk]
        exact h ξ h₁ h₂
    · refine ⟨some (p, p.o), ?_⟩
      rw [basic, ite_eq_right (lt_irrefl _)]
      exact ⟨⟨isClosed_singleton, isOpen_singleton_of_not_mem hE⟩,
        disjoint_singleton_left.mpr hpB, fun _ ↦ rfl⟩
  · exact ⟨none, isClopen_empty, disjoint_bot_left, fun h ↦ (hp h).elim⟩

private theorem clopen_union (U : ℕ → Set Pt) (hU : ∀ n, IsClopen (U n)) :
    IsClopen (⋃ n, U n) := by
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_iUnion fun n ↦ (hU n).isOpen⟩
  intro p hp hE
  choose γ hγ h using fun n ↦ IsClosed.exists_avoid (hU n).isClosed
    (show p ∉ U n from fun H ↦ hp (mem_iUnion.mpr ⟨n, H⟩)) hE
  obtain ⟨b, hb, hbγ⟩ := exists_bound_of_mem_E hE (countable_range γ)
    (forall_mem_range.mpr hγ)
  refine ⟨b, hb, fun ξ hξ hξp hmem ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
  exact h n ξ ((hbγ _ ⟨n, rfl⟩).trans hξ) hξp hn

private def separator (f : ℕ → Index) : Set core :=
  Subtype.val ⁻¹' ⋃ n, basic (f n)

private theorem bounded_separator {A B : Set core} (hA : IsClosed A) (hB : IsClosed B)
    (hd : Disjoint A B) (hb : ¬ Big (Subtype.val '' A)) :
    ∃ f, IsClopen (separator f) ∧ A ⊆ separator f ∧ Disjoint (separator f) B := by
  obtain ⟨β, hβ⟩ := exists_subset_Le_of_not_big hb
  have hL := (isLindelof_le β).of_isClosed_subset (isClosed_image_core hA) hβ
  have hd' : Disjoint (Subtype.val '' A) (Subtype.val '' B) :=
    (disjoint_image_iff Subtype.val_injective).mpr hd
  choose i hi hiB hiA using exists_basic (isClosed_image_core hB) hd'
  have : Nonempty Pt := ⟨⟨β, 0⟩⟩
  obtain ⟨g, hg⟩ := hL.indexed_countable_subcover (fun p ↦ basic (i p))
    (fun p ↦ (hi p).isOpen) fun p hp ↦ mem_iUnion.mpr ⟨p, hiA p hp⟩
  exact ⟨i ∘ g, (clopen_union _ fun n ↦ hi (g n)).preimage continuous_subtypeVal,
    image_subset_iff.mp hg, disjoint_image_right.mp (disjoint_iUnion_left.mpr fun n ↦ hiB (g n))⟩

private theorem mk_sequences (h : ℵ_ 2 ≤ continuum.{0}) : #(ℕ → Index) ≤ 𝔠 := by
  have hI : #Index ≤ 𝔠 := by
    rw [show Index = Option (Pt × Omega2) by rfl, mk_option, mk_prod, lift_id, lift_id, mk_pt,
      mk_omega2, succ_aleph, one_add_one_eq_two]
    exact (add_le_add ((mul_le_mul' h h).trans_eq continuum_mul_self) le_rfl).trans_eq
      (Cardinal.add_eq_left aleph0_le_continuum (one_le_aleph0.trans aleph0_le_continuum))
  rw [mk_arrow, lift_id, mk_nat, lift_aleph0]
  exact (power_le_power_right hI).trans_eq continuum_power_aleph0

/-- If the continuum is at least aleph two, the walk core has a separable Dowker extension. -/
theorem of_aleph_two_le (h : ℵ_ 2 ≤ continuum.{0}) :
    OpenProblems.SetTheoreticFlagship.SeparableDowkerSpaceZfc := by
  apply of_separators separator not_countablyParacompactSpace_core (mk_sequences h)
  intro A B hA hB hd
  by_cases ha : Big (Subtype.val '' A)
  · have hb : ¬ Big (Subtype.val '' B) :=
      core_spec (isClosed_image_core hA) (isClosed_image_core hB) (Subtype.coe_image_subset _ _)
        (Subtype.coe_image_subset _ _) ((disjoint_image_iff Subtype.val_injective).mpr hd) ha
    obtain ⟨f, hf, hs⟩ := bounded_separator hB hA hd.symm hb
    exact ⟨f, hf, Or.inr hs⟩
  · obtain ⟨f, hf, hs⟩ := bounded_separator hA hB hd ha
    exact ⟨f, hf, Or.inl hs⟩

end TopologyByExample.SeparableDowker

end
end _Consolidated_013

-- Source: TbeOp0555/ReadBasis.lean
section _Consolidated_014

/-!
# Reading a coded neighborhood basis

The relational conditions for a basis are invariant under an arbitrary labeling
of the points. The conditions on open sets and on their closures use the whole
power set in the ambient universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

variable {G : Type} {X U R : ZFSet.{0}}

/-- The basic neighborhood with index `a` at the point labeled by `x`. -/
def patch (l : G ≃ X) (R a : ZFSet.{0}) (x : G) : Set G :=
  {y | Trip R a (l x).val (l y).val}

/-- A topology described by the indicated pointwise basis. -/
def Presents [TopologicalSpace G] (l : G ≃ X) (U R : ZFSet.{0}) : Prop :=
  ∀ A : Set G, IsOpen A ↔ ∀ x ∈ A, ∃ a ∈ U, patch l R a x ⊆ A

theorem label_surj (l : G ≃ X) {z : ZFSet.{0}} (hz : z ∈ X) :
    ∃ x, (l x).val = z := ⟨l.symm ⟨z, hz⟩, by simp only [Equiv.apply_symm_apply]⟩

theorem label_inj (l : G ≃ X) {x y : G} (h : (l x).val = (l y).val) : x = y :=
  l.injective (Subtype.ext h)

theorem BasisData.topology (h : BasisData X U R) (l : G ≃ X) :
    ∃ _ : TopologicalSpace G, Presents l U R := by
  let T : TopologicalSpace G := {
    IsOpen := fun A ↦ ∀ x ∈ A, ∃ a ∈ U, patch l R a x ⊆ A
    isOpen_univ := by
      obtain ⟨a, ha, _⟩ := h.1
      exact fun _ _ ↦ ⟨a, ha, subset_univ _⟩
    isOpen_inter := by
      intro A B hA hB x hx
      obtain ⟨a, ha, ea⟩ := hA x hx.1
      obtain ⟨b, hb, eb⟩ := hB x hx.2
      obtain ⟨c, hc, ec⟩ := h.2.2.1 a ha b hb _ (l x).property
      refine ⟨c, hc, ?_⟩
      intro y hy
      exact (ec _ (l y).property hy).imp (fun v ↦ ea v) (fun v ↦ eb v)
    isOpen_sUnion := by
      intro S hS x hx
      obtain ⟨A, hA, hx⟩ := mem_sUnion.mp hx
      obtain ⟨a, ha, ea⟩ := hS A hA x hx
      exact ⟨a, ha, ea.trans (subset_sUnion_of_mem hA)⟩ }
  exact ⟨T, fun _ ↦ Iff.rfl⟩

variable {l : G ≃ X} [TopologicalSpace G]

theorem BasisData.open_patch (h : BasisData X U R) (hp : Presents l U R)
    {a : ZFSet.{0}} (ha : a ∈ U) (x : G) :
    IsOpen (patch l R a x) ∧ x ∈ patch l R a x := by
  refine ⟨(hp _).mpr ?_, h.2.1 a ha _ (l x).property⟩
  intro y hy
  obtain ⟨b, hb, eb⟩ := h.2.2.2 a ha _ (l x).property _ (l y).property hy
  exact ⟨b, hb, fun z hz ↦ eb _ (l z).property hz⟩

theorem Presents.opens (hp : Presents l U R) (O : ZFSet.{0}) :
    OpenData X U R O ↔ IsOpen {x | (l x).val ∈ O} := by
  rw [hp]
  constructor
  · intro ho x hx
    obtain ⟨a, ha, e⟩ := ho _ (l x).property hx
    exact ⟨a, ha, fun y hy ↦ e _ (l y).property hy⟩
  · intro ho x hx
    obtain ⟨x, rfl⟩ := label_surj l hx
    intro h
    obtain ⟨a, ha, e⟩ := ho x h
    refine ⟨a, ha, ?_⟩
    intro y hy
    obtain ⟨y, rfl⟩ := label_surj l hy
    exact fun h ↦ e h

theorem BasisData.closes (h : BasisData X U R) (hp : Presents l U R)
    (O : ZFSet.{0}) (x : G) :
    CloseData X U R O (l x).val ↔ x ∈ closure {y | (l y).val ∈ O} := by
  rw [mem_closure_iff]
  constructor
  · intro hc A hA hx
    obtain ⟨a, ha, e⟩ := (hp A).mp hA x hx
    obtain ⟨z, hz, h1, h2⟩ := hc a ha
    obtain ⟨z, rfl⟩ := label_surj l hz
    exact ⟨z, e h1, h2⟩
  · intro hc a ha
    obtain ⟨ho, hx⟩ := h.open_patch hp ha x
    obtain ⟨y, h1, h2⟩ := hc _ ho hx
    exact ⟨_, (l y).property, h1, h2⟩


theorem BasisData.space (h : BasisData X U R) (hp : Presents l U R) (e : G) :
    SpaceData univ X (l e).val U R ↔ T2Space G ∧ ¬ IsOpen ({e} : Set G) ∧
      ExtremallyDisconnected G := by
  classical
  constructor
  · rintro ⟨hsep, hd, he⟩
    refine ⟨⟨?_⟩, ?_, ⟨?_⟩⟩
    · intro x y hxy
      obtain ⟨a, ha, b, hb, hab⟩ := hsep _ (l x).property _ (l y).property
        (fun eq ↦ hxy (label_inj l eq))
      obtain ⟨oa, xa⟩ := h.open_patch hp ha x
      obtain ⟨ob, yb⟩ := h.open_patch hp hb y
      exact ⟨_, _, oa, ob, xa, yb, Set.disjoint_left.mpr fun z ↦ hab _ (l z).property⟩
    · intro ho
      obtain ⟨a, ha, ea⟩ := (hp _).mp ho e rfl
      obtain ⟨x, hx, ex, hn⟩ := hd a ha
      obtain ⟨x, rfl⟩ := label_surj l hx
      exact hn (congrArg (fun z ↦ (l z).val) (show x = e from ea ex))
    · intro A hA
      let O := ZFSet.range fun x : A ↦ (l x).val
      have eo : {y | (l y).val ∈ O} = A := by
        ext y
        change (l y).val ∈ O ↔ y ∈ A
        unfold O
        rw [ZFSet.mem_range]
        exact ⟨fun ⟨x, hx⟩ ↦ label_inj l hx ▸ x.property, fun hy ↦ ⟨⟨y, hy⟩, rfl⟩⟩
      rw [← eo] at hA ⊢
      refine (hp _).mpr ?_
      intro x hx
      obtain ⟨a, ha, ea⟩ := he O trivial ((hp.opens O).mpr hA) _ (l x).property
        ((h.closes hp O x).mpr hx)
      exact ⟨a, ha, fun y hy ↦ (h.closes hp O y).mp (ea _ (l y).property hy)⟩
  · rintro ⟨ht, hd, he⟩
    refine ⟨?_, ?_, ?_⟩
    · intro x hx y hy
      obtain ⟨x, rfl⟩ := label_surj l hx
      obtain ⟨y, rfl⟩ := label_surj l hy
      intro hn
      obtain ⟨A, B, hA, hB, xa, yb, hab⟩ := t2_separation (show x ≠ y from
        fun eq ↦ hn (congrArg (fun z ↦ (l z).val) eq))
      obtain ⟨a, ha, ea⟩ := (hp A).mp hA x xa
      obtain ⟨b, hb, eb⟩ := (hp B).mp hB y yb
      refine ⟨a, ha, b, hb, ?_⟩
      intro z hz
      obtain ⟨z, rfl⟩ := label_surj l hz
      exact fun za zb ↦ Set.disjoint_left.mp hab (ea za) (eb zb)
    · intro a ha
      obtain ⟨oa, ea⟩ := h.open_patch hp ha e
      by_contra! hn
      apply hd
      have eq : patch l R a e = {e} := Set.Subset.antisymm
        (fun x hx ↦ label_inj l (hn _ (l x).property hx)) (singleton_subset_iff.mpr ea)
      exact eq ▸ oa
    · intro O _ ho x hx
      obtain ⟨x, rfl⟩ := label_surj l hx
      intro cx
      obtain ⟨a, ha, ea⟩ := (hp _).mp (he.open_closure _ ((hp.opens _).mp ho)) x
        ((h.closes hp O x).mp cx)
      refine ⟨a, ha, ?_⟩
      intro y hy
      obtain ⟨y, rfl⟩ := label_surj l hy
      exact fun ey ↦ (h.closes hp O y).mpr (ea ey)

end TopologyByExample.OpenProblems.Solutions.TbeOp0555

end
end _Consolidated_014

-- Source: TbeOp0067/Layers.lean
section _Consolidated_015

/-!
# A layered space from a trace system

A point above the bottom level requires a tail of its trace in the preceding
level, with finitely many later traces removed. We follow the layered method
of Carvalho and Rodrigues (arXiv:2612.09821, §§3–4). Unbounded levels of a
closed set propagate upward, so two uncountable closed sets must meet.

In a countable initial segment we number the traces, making them disjoint by
deleting the earlier numbered traces from each one. This assigns each point
at most one parent. Propagating one prescribed color down the resulting edges
until the other closed set is reached gives a countable clopen separator.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.SeparableDowker.Trace

local notation "Ω" => OmegaOne

variable {s : System} {δ η : Ω} {P Q : Ω → Prop}

/-- A condition holds along a tail of the trace after deleting finitely many later traces. -/
def Near (s : System) (δ : Ω) (P : Ω → Prop) : Prop :=
  ⊥ < δ → ∃ θ < δ, ∃ F : Finset Ω, (∀ η ∈ F, δ < η) ∧
    ∀ ξ, θ < ξ → ξ ∈ s.A δ → (∀ η ∈ F, ξ ∉ s.A η) → P ξ

/-- A weaker condition also holds near the given ordinal. -/
theorem Near.mono (hp : Near s δ P) (h : ∀ ξ, P ξ → Q ξ) : Near s δ Q := by
  intro hd
  obtain ⟨θ, hθ, F, hf, hP⟩ := hp hd
  exact ⟨θ, hθ, F, hf, fun ξ hx ha hF ↦ h ξ (hP ξ hx ha hF)⟩

/-- Two tail conditions hold simultaneously after a common cutoff. -/
theorem Near.and (hp : Near s δ P) (hq : Near s δ Q) :
    Near s δ (fun ξ ↦ P ξ ∧ Q ξ) := by
  intro hd
  obtain ⟨θ, hθ, F, hf, hP⟩ := hp hd
  obtain ⟨θ', hθ', F', hf', hQ⟩ := hq hd
  refine ⟨max θ θ', max_lt hθ hθ', F ∪ F', fun η hη ↦ ?_, fun ξ hx ha hF ↦ ?_⟩
  · exact (Finset.mem_union.mp hη).elim (hf η) (hf' η)
  · exact ⟨hP ξ ((le_max_left _ _).trans_lt hx) ha fun η hη ↦ hF η (Finset.mem_union_left _ hη),
      hQ ξ ((le_max_right _ _).trans_lt hx) ha fun η hη ↦ hF η (Finset.mem_union_right _ hη)⟩

/-- A trace is large for its own tail conditions. -/
theorem near_mem (s : System) (δ : Ω) : Near s δ (fun ξ ↦ ξ ∈ s.A δ) :=
  fun hd ↦ ⟨⊥, hd, ∅, by simp, fun _ _ h _ ↦ h⟩

private theorem near_gt (s : System) (h : η < δ) : Near s δ (fun ξ ↦ η < ξ) :=
  fun _ ↦ ⟨η, h, ∅, by simp, fun _ h _ _ ↦ h⟩

private theorem near_avoid (s : System) (h : η ≠ δ) : Near s δ (fun ξ ↦ ξ ∉ s.A η) := by
  rcases lt_or_gt_of_ne h with h | h
  · exact (near_gt s h).mono fun _ hx ha ↦ hx.asymm (s.below η ha)
  · exact fun hd ↦ ⟨⊥, hd, {η}, by simpa only [Finset.mem_singleton, forall_eq] using h,
      fun _ _ _ hF ↦ hF η (Finset.mem_singleton_self _)⟩

private theorem near_avoid_finite {T : Set Ω} (ht : T.Finite) (hd : δ ∉ T) (s : System) :
    Near s δ (fun ξ ↦ ∀ η ∈ T, ξ ∉ s.A η) := by
  induction T, ht using Set.Finite.induction_on with
  | empty => exact (near_mem s δ).mono fun _ _ _ h ↦ (notMem_empty _ h).elim
  | @insert η T _ _ ih =>
    have hne : η ≠ δ := fun h ↦ hd (h ▸ mem_insert η T)
    have hT : δ ∉ T := fun h ↦ hd (mem_insert_of_mem _ h)
    refine ((near_avoid s hne).and (ih hT)).mono ?_
    intro ξ hx i hi
    rcases Set.mem_insert_iff.mp hi with rfl | hi
    · exact hx.1
    · exact hx.2 i hi

/-- Points have a countable ordinal coordinate and a natural number level. -/
structure Point (_s : System) where
  /-- Ordinal coordinate. -/
  o : Ω
  /-- Level. -/
  n : ℕ

instance : TopologicalSpace (Point s) where
  IsOpen U := ∀ δ n, (⟨δ, n + 1⟩ : Point s) ∈ U → Near s δ fun ξ ↦ (⟨ξ, n⟩ : Point s) ∈ U
  isOpen_univ δ _ _ := (near_mem s δ).mono fun _ _ ↦ trivial
  isOpen_inter _ _ hU hV δ n h := (hU δ n h.1).and (hV δ n h.2)
  isOpen_sUnion S hS δ n h := by
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp h
    exact (hS U hU δ n hu).mono fun _ hx ↦ mem_sUnion.mpr ⟨U, hU, hx⟩

instance : T1Space (Point s) where
  t1 p := by
    apply isOpen_compl_iff.mp
    intro δ n _
    by_cases h : p.o < δ
    · exact (near_gt s h).mono fun ξ hx he ↦ hx.ne (congrArg Point.o (mem_singleton_iff.mp he)).symm
    · exact (near_mem s δ).mono fun ξ hx he ↦
        h ((congrArg Point.o (mem_singleton_iff.mp he)) ▸ s.below δ hx)

private def level (F : Set (Point s)) (n : ℕ) : Set Ω := {ξ | (⟨ξ, n⟩ : Point s) ∈ F}

variable {F G : Set (Point s)} {n : ℕ}

private theorem mem_of_hits (hF : IsClosed F) (hd : ⊥ < δ)
    (hh : Hits s.A δ (level F n)) : (⟨δ, n + 1⟩ : Point s) ∈ F := by
  by_contra hn
  obtain ⟨θ, hθ, T, ht, hp⟩ := hF.isOpen_compl δ n hn hd
  obtain ⟨ξ, hξ, h, ha, hT⟩ := hh θ hθ T ht
  exact hp ξ h ha hT hξ

private theorem higher (hF : IsClosed F) (hn : ¬BddAbove (level F n)) {m : ℕ} (h : n ≤ m) :
    ¬BddAbove (level F m) := by
  induction m, h using Nat.le_induction with
  | base => exact hn
  | succ m _ ih =>
    apply not_bddAbove_iff.mpr
    intro b
    obtain ⟨δ, hd, hh, _⟩ := s.hits _ _ ih ih b
    exact ⟨δ, mem_of_hits hF (bot_le.trans_lt hd) hh, hd⟩

private theorem unbounded_level (h : ¬ F.Countable) : ∃ n, ¬BddAbove (level F n) := by
  by_contra! hf
  apply h
  have hc (n : ℕ) : (level F n).Countable := by
    obtain ⟨β, hβ⟩ := hf n
    exact (OmegaOne.countable_Iic β).mono fun _ hx ↦ hβ hx
  refine (countable_iUnion fun n ↦ (hc n).image (fun ξ ↦ (⟨ξ, n⟩ : Point s))).mono ?_
  rintro ⟨ξ, n⟩ hξ
  exact mem_iUnion.mpr ⟨n, ξ, hξ, rfl⟩

/-- Two disjoint closed sets cannot both be uncountable. -/
theorem countable_or (hF : IsClosed F) (hG : IsClosed G) (hd : Disjoint F G) :
    F.Countable ∨ G.Countable := by
  by_contra! h
  obtain ⟨m, hm⟩ := unbounded_level h.1
  obtain ⟨n, hn⟩ := unbounded_level h.2
  obtain ⟨δ, hδ, hf, hg⟩ := s.hits _ _ (higher hF hm (le_max_left m n))
    (higher hG hn (le_max_right m n)) ⊥
  exact disjoint_left.mp hd (mem_of_hits hF hδ hf) (mem_of_hits hG hδ hg)

private theorem uncountable_tail (s : System) (n : ℕ) :
    ¬ {p : Point s | n < p.n}.Countable := by
  intro h
  have hc := h.image Point.o
  apply (not_countable_univ (α := Ω))
  apply hc.mono
  intro ξ _
  exact ⟨⟨ξ, n + 1⟩, Nat.lt_succ_self _, rfl⟩

/-- The tails of the levels give a decreasing sequence witnessing failure of
countable paracompactness. -/
theorem not_countablyParacompact (s : System) : ¬CountablyParacompactSpace (Point s) := by
  intro h
  have : CountablyMetacompactSpace (Point s) :=
    countablyMetacompactSpace_of_countablyParacompactSpace
  let T (n : ℕ) := {p : Point s | n < p.n}
  have ht (n) : IsClosed (T n) := by
    apply isOpen_compl_iff.mp
    intro δ m h
    exact (near_mem s δ).mono fun _ _ hm ↦ h (Nat.lt_succ_of_lt hm)
  have hm : Antitone T := fun _ _ h _ h' ↦ lt_of_le_of_lt h h'
  have he : ⋂ n, T n = ∅ := eq_empty_iff_forall_notMem.mpr fun p hp ↦
    (lt_irrefl p.n) (mem_iInter.mp hp p.n)
  obtain ⟨U, hu, hs, he'⟩ := exists_open_supersets_of_countablyMetacompactSpace T ht hm he
  have hc (n) : (U n)ᶜ.Countable :=
    (countable_or (ht n) (hu n).isClosed_compl (disjoint_compl_right.mono_left (hs n))).resolve_left
      (uncountable_tail s n)
  have hall := countable_iUnion hc
  rw [← compl_iInter, he', compl_empty] at hall
  exact uncountable_tail s 0 (hall.mono (subset_univ _))

/-- In a countable initial segment, thin each trace to a set of children
without changing its filter of tails. Each child has at most one parent. -/
private theorem children (s : System) (β : Ω) :
    ∃ R : Ω → Ω → Prop, (∀ δ ≤ β, Near s δ (R δ)) ∧
      (∀ {δ ξ}, R δ ξ → ξ < δ) ∧ (∀ {δ η ξ}, R δ ξ → R η ξ → δ = η) := by
  obtain ⟨r, hr⟩ := countable_iff_exists_injOn.mp (OmegaOne.countable_Iic β)
  let T (δ : Ω) := {η | η ≤ β ∧ r η < r δ}
  let R (δ ξ : Ω) := δ ≤ β ∧ ξ ∈ s.A δ ∧ ∀ η ∈ T δ, ξ ∉ s.A η
  refine ⟨R, fun δ hδ ↦ ?_, fun {_ _} h ↦ s.below _ h.2.1, ?_⟩
  · have ht : (T δ).Finite := by
      refine Set.Finite.of_finite_image (s := T δ) (f := r) ?_ (hr.mono (fun _ h ↦ h.1))
      exact (finite_Iio (r δ)).subset (image_subset_iff.mpr fun _ h ↦ h.2)
    have hd : δ ∉ T δ := fun h ↦ (lt_irrefl _) h.2
    exact ((near_mem s δ).and (near_avoid_finite ht hd s)).mono fun _ h ↦ ⟨hδ, h⟩
  · intro δ η ξ h k
    rcases lt_trichotomy (r δ) (r η) with hl | he | hg
    · exact (k.2.2 δ ⟨h.1, hl⟩ h.2.1).elim
    · exact hr h.1 k.1 he
    · exact (h.2.2 η ⟨k.1, hg⟩ k.2.1).elim

private inductive Paint (F G : Set (Point s)) (R : Ω → Ω → Prop) : Point s → Prop where
  | seed {p} : p ∈ F → Paint F G R p
  | descend {δ ξ n} : R δ ξ → Paint F G R ⟨δ, n + 1⟩ → (⟨ξ, n⟩ : Point s) ∉ G →
      Paint F G R ⟨ξ, n⟩

/-- The small side of a disjoint closed pair can be covered by a countable
clopen set missing the other side. -/
theorem countable_separator (hF : IsClosed F) (hG : IsClosed G) (hd : Disjoint F G)
    (hc : F.Countable) :
    ∃ C : Set (Point s), C.Countable ∧ IsClopen C ∧ F ⊆ C ∧ Disjoint C G := by
  obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image Point.o)
  obtain ⟨R, hR, hlt, hu⟩ := children s β
  let C : Set (Point s) := {p | Paint F G R p}
  have hbound (p) (hp : Paint F G R p) : p.o ≤ β := by
    induction hp with
    | seed h => exact hb (mem_image_of_mem Point.o h)
    | descend h _ _ ih => exact (hlt h).le.trans ih
  have hCG : Disjoint C G := by
    refine disjoint_left.mpr fun p hp ↦ ?_
    cases hp with
    | seed h => exact disjoint_left.mp hd h
    | descend _ _ h => exact h
  refine ⟨C, ?_, ⟨isOpen_compl_iff.mp ?_, ?_⟩, fun _ h ↦ Paint.seed h, hCG⟩
  · have hprod := (OmegaOne.countable_Iic β).prod (countable_univ (α := ℕ))
    apply (hprod.image (fun p ↦ (⟨p.1, p.2⟩ : Point s))).mono
    intro p hp
    exact ⟨(p.o, p.n), ⟨hbound p hp, trivial⟩, rfl⟩
  · intro δ n hp
    rcases le_or_gt δ β with hδ | hδ
    · have hn : (⟨δ, n + 1⟩ : Point s) ∉ F := fun h ↦ hp (Paint.seed h)
      refine ((hR δ hδ).and (hF.isOpen_compl δ n hn)).mono ?_
      intro ξ hx h
      cases h with
      | seed h => exact hx.2 h
      | descend he h _ =>
        obtain rfl := hu hx.1 he
        exact hp h
    · exact (near_gt s hδ).mono fun _ hξ h ↦ hξ.not_ge (hbound _ h)
  · intro δ n hp
    have hn := disjoint_left.mp hCG hp
    exact ((hR δ (hbound _ hp)).and (hG.isOpen_compl δ n hn)).mono fun _ hx ↦
      Paint.descend hx.1 hp hx.2

private theorem mk_point_le (s : System) : #(Point s) ≤ 𝔠 := by
  calc
    _ ≤ #(Ω × ℕ) := mk_le_of_injective (f := fun p ↦ (p.o, p.n)) (by
      rintro ⟨_, _⟩ ⟨_, _⟩ h
      simpa only [Point.mk.injEq, Prod.mk.injEq] using h)
    _ ≤ 𝔠 := by
      rw [mk_prod, lift_id, lift_id, mk_omega, mk_nat]
      exact (mul_le_mul' aleph_one_le_continuum aleph0_le_continuum).trans_eq continuum_mul_self

/-- A trace system yields a separable Dowker space by using its countable
clopen separators as coordinates. -/
theorem of_system (s : System) :
    OpenProblems.SetTheoreticFlagship.SeparableDowkerSpaceZfc := by
  apply of_separators (fun i : {C : Set (Point s) // C.Countable} ↦ i.val)
    (not_countablyParacompact s) (countableSubsets_le (mk_point_le s))
  intro F G hF hG hd
  rcases countable_or hF hG hd with h | h
  · obtain ⟨C, hc, ho, hs⟩ := countable_separator hF hG hd h
    exact ⟨⟨C, hc⟩, ho, Or.inl hs⟩
  · obtain ⟨C, hc, ho, hs⟩ := countable_separator hG hF hd.symm h
    exact ⟨⟨C, hc⟩, ho, Or.inr hs⟩

/-- Under CH the layered space has a separable Dowker extension. -/
theorem of_ch (h : continuum.{0} = ℵ₁) :
    OpenProblems.SetTheoreticFlagship.SeparableDowkerSpaceZfc :=
  of_system (exists_system h).some

end TopologyByExample.SeparableDowker.Trace

end
end _Consolidated_015

-- Source: TbeOp0555/ReadGroup.lean
section _Consolidated_016

/-!
# Recovering a group law and testing its continuity

A ternary relation for multiplication recovers a group structure on the label type.
Continuity of both operations is equivalent to the pointwise condition on the basis.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

variable {G : Type} {X U R P e : ZFSet.{0}}

/-- A group law and unit agree with the given code on all point labels. -/
def Represents [Group G] (l : G ≃ X) (e P : ZFSet.{0}) : Prop :=
  (l 1).val = e ∧ ∀ x y z, Trip P (l x).val (l y).val (l z).val ↔ x * y = z

theorem GroupData.read (h : GroupData X e P) (l : G ≃ X) :
    ∃ _ : Group G, Represents l e P := by
  classical
  obtain ⟨i, hi⟩ := label_surj l h.1
  have hm (x y : G) : ∃ z, Trip P (l x).val (l y).val (l z).val ∧
      ∀ t, Trip P (l x).val (l y).val (l t).val → z = t := by
    obtain ⟨z, hz, h1, h2⟩ := h.2.1 _ (l x).property _ (l y).property
    obtain ⟨z, rfl⟩ := label_surj l hz
    exact ⟨z, h1, fun t ht ↦ label_inj l (h2 _ (l t).property ht).symm⟩
  choose mul hmul uniq using hm
  have hv (x : G) : ∃ y, mul y x = i := by
    obtain ⟨y, hy, h1⟩ := h.2.2.2.1 _ (l x).property
    obtain ⟨y, rfl⟩ := label_surj l hy
    exact ⟨y, uniq y x i (hi.symm ▸ h1)⟩
  choose inv hinv using hv
  let g : Group G := {
    mul := mul
    one := i
    inv := inv
    one_mul := fun x ↦ uniq i x x (by rw [hi]; exact (h.2.2.1 _ (l x).property).1)
    mul_one := fun x ↦ uniq x i x (by rw [hi]; exact (h.2.2.1 _ (l x).property).2)
    inv_mul_cancel := hinv
    mul_assoc := fun x y z ↦ (uniq x (mul y z) (mul (mul x y) z)
      (h.2.2.2.2 _ (l x).property _ (l y).property _ (l z).property _ (l (mul x y)).property
        _ (l (mul y z)).property _ (l (mul (mul x y) z)).property
        (hmul _ _) (hmul _ _) (hmul _ _))).symm }
  exact ⟨g, hi, fun x y z ↦ ⟨uniq x y z, fun he ↦ he ▸ hmul x y⟩⟩

variable [Group G] {l : G ≃ X}

theorem Represents.data (h : Represents l e P) : GroupData X e P := by
  refine ⟨h.1 ▸ (l 1).property, ?_, ?_, ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨x, rfl⟩ := label_surj l hx
    obtain ⟨y, rfl⟩ := label_surj l hy
    refine ⟨_, (l (x * y)).property, (h.2 _ _ _).mpr rfl, ?_⟩
    intro z hz
    obtain ⟨z, rfl⟩ := label_surj l hz
    exact fun he ↦ congrArg (fun t ↦ (l t).val) ((h.2 _ _ _).mp he).symm
  · intro x hx
    obtain ⟨x, rfl⟩ := label_surj l hx
    rw [← h.1]
    exact ⟨(h.2 _ _ _).mpr (one_mul _), (h.2 _ _ _).mpr (mul_one _)⟩
  · intro x hx
    obtain ⟨x, rfl⟩ := label_surj l hx
    exact ⟨_, (l x⁻¹).property, h.1 ▸ (h.2 _ _ _).mpr (inv_mul_cancel x)⟩
  · intro x hx y hy z hz a ha b hb c hc
    obtain ⟨x, rfl⟩ := label_surj l hx
    obtain ⟨y, rfl⟩ := label_surj l hy
    obtain ⟨z, rfl⟩ := label_surj l hz
    obtain ⟨a, rfl⟩ := label_surj l ha
    obtain ⟨b, rfl⟩ := label_surj l hb
    obtain ⟨c, rfl⟩ := label_surj l hc
    simp only [h.2]
    rintro rfl rfl rfl
    exact (mul_assoc _ _ _).symm


variable [TopologicalSpace G]

private theorem decode_continuity (h : Represents l e P) (hb : BasisData X U R)
    (hp : Presents l U R) : ContinuousData X e P U R → IsTopologicalGroup G := by
  rintro ⟨hm, hi⟩
  refine { continuous_mul := continuous_def.mpr ?_, continuous_inv := continuous_def.mpr ?_ }
  · intro A hA
    refine isOpen_prod_iff.mpr ?_
    intro x y hxy
    obtain ⟨a, ha, ea⟩ := (hp A).mp hA (x * y) hxy
    obtain ⟨b, ha', c, hc, ec⟩ := hm _ (l x).property _ (l y).property _ (l (x * y)).property
      ((h.2 _ _ _).mpr rfl) a ha
    obtain ⟨ob, xb⟩ := hb.open_patch hp ha' x
    obtain ⟨oc, yc⟩ := hb.open_patch hp hc y
    refine ⟨_, _, ob, oc, xb, yc, ?_⟩
    rintro ⟨s, t⟩ ⟨hs, ht⟩
    exact ea (ec _ (l s).property _ (l t).property _ (l (s * t)).property hs ht
      ((h.2 _ _ _).mpr rfl))
  · intro A hA
    refine (hp _).mpr ?_
    intro x hx
    obtain ⟨a, ha, ea⟩ := (hp A).mp hA x⁻¹ hx
    obtain ⟨b, hb', eb⟩ := hi _ (l x).property _ (l x⁻¹).property
      (h.1 ▸ (h.2 _ _ _).mpr (inv_mul_cancel x)) a ha
    refine ⟨b, hb', ?_⟩
    intro s hs
    exact ea (eb _ (l s).property _ (l s⁻¹).property hs
      (h.1 ▸ (h.2 _ _ _).mpr (inv_mul_cancel s)))

private theorem encode_continuity (h : Represents l e P) (hb : BasisData X U R)
    (hp : Presents l U R) : IsTopologicalGroup G → ContinuousData X e P U R := by
  intro ht
  constructor
  · intro x hx y hy z hz
    obtain ⟨x, rfl⟩ := label_surj l hx
    obtain ⟨y, rfl⟩ := label_surj l hy
    obtain ⟨z, rfl⟩ := label_surj l hz
    rw [h.2]
    rintro rfl a ha
    obtain ⟨oa, xa⟩ := hb.open_patch hp ha (x * y)
    obtain ⟨B, C, ob, oc, xb, yc, he⟩ :=
      isOpen_prod_iff.mp (oa.preimage continuous_mul) x y xa
    obtain ⟨b, hb', eb⟩ := (hp B).mp ob x xb
    obtain ⟨c, hc, ec⟩ := (hp C).mp oc y yc
    refine ⟨b, hb', c, hc, ?_⟩
    intro s hs t ht w hw
    obtain ⟨s, rfl⟩ := label_surj l hs
    obtain ⟨t, rfl⟩ := label_surj l ht
    obtain ⟨w, rfl⟩ := label_surj l hw
    rw [h.2]
    rintro es et rfl
    change s * t ∈ patch l R a (x * y)
    have hh : (s, t) ∈ B ×ˢ C := ⟨eb es, ec et⟩
    have hst := he hh
    exact hst
  · intro x hx y hy
    obtain ⟨x, rfl⟩ := label_surj l hx
    obtain ⟨y, rfl⟩ := label_surj l hy
    rw [← h.1, h.2, mul_eq_one_iff_eq_inv]
    rintro rfl a ha
    obtain ⟨oa, xa⟩ := hb.open_patch hp ha x⁻¹
    have c : IsOpen {y : G | y⁻¹ ∈ patch l R a x⁻¹} := oa.preimage continuous_inv
    have mx : x ∈ {y : G | y⁻¹ ∈ patch l R a x⁻¹} := xa
    obtain ⟨b, hb', eb⟩ := (hp _).mp c x mx
    refine ⟨b, hb', ?_⟩
    intro s hs t ht
    obtain ⟨s, rfl⟩ := label_surj l hs
    obtain ⟨t, rfl⟩ := label_surj l ht
    rw [h.2, mul_eq_one_iff_eq_inv]
    rintro es rfl
    change s⁻¹ ∈ patch l R a x⁻¹
    exact eb es

theorem Represents.continuity (h : Represents l e P) (hb : BasisData X U R)
    (hp : Presents l U R) : ContinuousData X e P U R ↔ IsTopologicalGroup G := by
  exact ⟨decode_continuity h hb hp, encode_continuity h hb hp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0555

end
end _Consolidated_016

-- Source: TbeOp1298.lean
section _Consolidated_017

/-!
# A countable Hausdorff space without a T₁-complement

Apply the descending-intersection theorem to a crowded refinement of the rationals in which
discrete subsets are closed. A complement would have a minimal infinite closed set.
Transversality makes this set discrete in the original topology, contradicting crowdedness
and the prescribed common closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1298

/-- The countable crowded Hausdorff witness gives a negative answer to Watson's question. -/
public theorem disproved : ¬ SetTheoreticFlagship.WatsonT1ComplementHausdorff := by
  intro all
  obtain ⟨t, ht, crowd, _, hD⟩ := ComplementWitness.exists_topology
  let : TopologicalSpace ℚ := t
  let : T2Space ℚ := ht
  have dc (D : Set ℚ) (hd : DiscreteTopology D) : IsClosed D :=
    hD D (isDiscrete_iff_discreteTopology.mpr hd)
  obtain ⟨mu, hmu, hd, hc⟩ := all ℚ t ht
  have common := Minimal.common_closed t mu hc
  let : TopologicalSpace ℚ := t
  exact Minimal.no_complement (t := t) crowd dc mu hd common
    (Intersection.infinite_inter (t := t) mu hmu dc common)

end TopologyByExample.OpenProblems.Solutions.TbeOp1298

end _Consolidated_017

-- Source: TbeOp0067.lean
section _Consolidated_018

/-!
# A separable Dowker space

Under CH we adapt the ordinal trace construction of Carvalho and Rodrigues
(arXiv:2612.09821v1, §§3–4). For a larger continuum we use the closed core of
their walk space (§6) via Lucas Wiman's formalization in `DowkerAlephTwo`.
In each case we bound the size of a family of clopen separators by the continuum.
This lets us adjoin a countable dense set of isolated points while preserving
normality and keeping the Dowker subspace closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.SeparableDowker

/-- There exists a separable normal T₁ space that is not countably paracompact. -/
theorem proved : OpenProblems.SetTheoreticFlagship.SeparableDowkerSpaceZfc := by
  rcases lt_or_eq_of_le aleph_one_le_continuum.{0} with h | h
  · apply of_aleph_two_le
    simpa only [succ_aleph, one_add_one_eq_two] using Order.succ_le_of_lt h
  · exact Trace.of_ch h.symm

end TopologyByExample.SeparableDowker

end
end _Consolidated_018

-- Source: TbeOp0555/WriteGroup.lean
section _Consolidated_019

/-!
# Coding an arbitrary topological group

Use the group multiplication graph and an index for each open set. At points
outside that open set the index specifies the entire space as a neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

variable {G : Type} {X : ZFSet.{0}}

private theorem product_code [Group G] (l : G ≃ X) :
    ∃ P, Represents l (l 1).val P := by
  let P := ZFSet.range fun p : G × G ↦
    ZFSet.pair (l p.1).val (ZFSet.pair (l p.2).val (l (p.1 * p.2)).val)
  refine ⟨P, rfl, ?_⟩
  intro x y z
  rw [Trip, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨a, b⟩, he⟩
    obtain ⟨ha, hb, hz⟩ := (show (l a).val = (l x).val ∧ (l b).val = (l y).val ∧
        (l (a * b)).val = (l z).val from by simpa only [ZFSet.pair_inj] using he)
    rw [← label_inj l ha, ← label_inj l hb]
    exact label_inj l hz
  · rintro rfl
    exact ⟨(x, y), rfl⟩

variable [TopologicalSpace G]

private theorem basis_code (l : G ≃ X) : ∃ U R, BasisData X U R ∧ Presents l U R := by
  classical
  let get (a : ZFSet.{0}) : Set G := {y | (l y).val ∈ a}
  let U := ZFSet.sep (fun a ↦ IsOpen (get a)) X.powerset
  let R := ZFSet.sep (fun p ↦ ∃ a x y, p = ZFSet.pair a (ZFSet.pair x y) ∧ (x ∈ a → y ∈ a))
    (U.prod (X.prod X))
  have mem (a x y : ZFSet.{0}) (ha : a ∈ U) (hx : x ∈ X) (hy : y ∈ X) :
      Trip R a x y ↔ (x ∈ a → y ∈ a) := by
    rw [Trip, ZFSet.mem_sep]
    simp only [ZFSet.pair_mem_prod, ha, hx, hy, ZFSet.pair_inj]
    simp only [and_self, ↓existsAndEq, true_and]
  have code (A : Set G) (hA : IsOpen A) : ∃ a ∈ U, get a = A := by
    let a := ZFSet.range fun x : A ↦ (l x).val
    have he : get a = A := by
      ext x
      change (l x).val ∈ a ↔ _
      rw [ZFSet.mem_range]
      exact ⟨fun ⟨y, hy⟩ ↦ label_inj l hy ▸ y.property, fun hx ↦ ⟨⟨x, hx⟩, rfl⟩⟩
    refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr ?_, he.symm ▸ hA⟩, he⟩
    intro z hz
    obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp hz
    exact (l x).property
  have cyc (a) (ha : a ∈ U) (x : G) :
      IsOpen (patch l R a x) ∧ x ∈ patch l R a x := by
    refine ⟨?_, (mem a _ _ ha (l x).property (l x).property).mpr id⟩
    by_cases h : (l x).val ∈ a
    · have eq : patch l R a x = get a := Set.ext fun y ↦ by
        rw [patch, mem_ofPred_eq, mem _ _ _ ha (l x).property (l y).property]
        exact ⟨fun f ↦ f h, fun hy _ ↦ hy⟩
      rw [eq]
      exact (ZFSet.mem_sep.mp ha).2
    · have eq : patch l R a x = univ := eq_univ_of_forall fun y ↦
        (mem _ _ _ ha (l x).property (l y).property).mpr fun hx ↦ (h hx).elim
      rw [eq]
      exact isOpen_univ
  have inside (x : G) (A : Set G) (hA : IsOpen A) (hx : x ∈ A) :
      ∃ a ∈ U, patch l R a x ⊆ A := by
    obtain ⟨a, ha, rfl⟩ := code A hA
    exact ⟨a, ha, fun y hy ↦ (mem _ _ _ ha (l x).property (l y).property).mp hy hx⟩
  refine ⟨U, R, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · obtain ⟨a, ha, _⟩ := code _ isOpen_univ
    exact ⟨a, ha, rfl⟩
  · exact fun a ha x hx ↦ (mem _ _ _ ha hx hx).mpr id
  · intro a ha b hb x hx
    obtain ⟨x, rfl⟩ := label_surj l hx
    obtain ⟨oa, xa⟩ := cyc a ha x
    obtain ⟨ob, xb⟩ := cyc b hb x
    obtain ⟨c, hc, ec⟩ := inside x _ (oa.inter ob) ⟨xa, xb⟩
    refine ⟨c, hc, ?_⟩
    intro y hy
    obtain ⟨y, rfl⟩ := label_surj l hy
    exact fun e ↦ ec e
  · intro a ha x hx y hy
    obtain ⟨x, rfl⟩ := label_surj l hx
    obtain ⟨y, rfl⟩ := label_surj l hy
    intro hxy
    obtain ⟨b, hb, eb⟩ := inside y _ (cyc a ha x).1 hxy
    refine ⟨b, hb, ?_⟩
    intro z hz
    obtain ⟨z, rfl⟩ := label_surj l hz
    exact fun e ↦ eb e
  · intro A
    refine ⟨fun hA x hx ↦ inside x _ hA hx, fun h ↦ isOpen_iff_forall_mem_open.mpr ?_⟩
    intro x hx
    obtain ⟨a, ha, ea⟩ := h x hx
    exact ⟨_, ea, cyc a ha x⟩

/-- Code both the algebraic and the topological structure on a given set of labels. -/
theorem write [Group G] (l : G ≃ X) :
    ∃ P U R, Represents l (l 1).val P ∧ BasisData X U R ∧ Presents l U R := by
  obtain ⟨P, hp⟩ := product_code l
  obtain ⟨U, R, hb, hu⟩ := basis_code l
  exact ⟨P, U, R, hp, hb, hu⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0555

end
end _Consolidated_019

-- Source: TbeOp0555/Bridge.lean
section _Consolidated_020

/-!
# The ambient interpretation of the group sentence

An arbitrary group of cardinality ℵ₁ can be labeled by the ordinals below ω₁.
In the opposite direction, relabel the elements of the carrier by a small type
and recover the structure and all its required properties from the relations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

private theorem card_labels (X : ZFSet.{0}) : #(Shrink.{0} X) = X.card := by
  apply Cardinal.lift_inj.{0, 1}.mp
  have h := (Cardinal.lift_mk_eq.{0, 1, 0}).mpr
    (show Nonempty (Shrink.{0} X ≃ X) from ⟨(equivShrink X).symm⟩)
  simpa only [ZFSet.cardinalMk_coe_sort, Cardinal.lift_id, Cardinal.lift_lift] using h

/-- In the ambient universe the internal existence assertion is equivalent to the
stated problem, including cardinality, separation and nondiscreteness. -/
theorem faithful : ExistsGroup Set.univ ↔
    SetTheoreticFlagship.SimonExtremallyDisconnectedGroupAlephOne := by
  classical
  constructor
  · rintro ⟨X, _, e, _, P, _, U, _, R, _, hle, hge, dg, hb, hc, hs⟩
    let G := Shrink.{0} X
    let l : G ≃ X := (equivShrink X).symm
    obtain ⟨g, hr⟩ := dg.read l
    obtain ⟨t, hp⟩ := hb.topology l
    have ht := (hr.continuity hb hp).mp hc
    rw [← hr.1] at hs
    obtain ⟨h2, hd, he⟩ := (hb.space hp 1).mp hs
    refine ⟨G, g, t, ht, h2, he, fun h ↦ hd (discreteTopology_iff_isOpen_singleton_one.mp h),
      (card_labels X).trans ?_⟩
    rw [← card_aleph1In_univ]
    exact le_antisymm (hasInjectionIn_univ_iff.mp hle) (hasInjectionIn_univ_iff.mp hge)
  · rintro ⟨G, g, t, ht, h2, he, hd, hcard⟩
    let X := aleph1In (Set.univ : Set ZFSet.{0})
    have hc : #G = #(Shrink.{0} X) := hcard.trans
      ((card_labels X).trans card_aleph1In_univ).symm
    obtain ⟨k⟩ := Cardinal.eq.mp hc
    let l : G ≃ X := k.trans (equivShrink X).symm
    obtain ⟨P, U, R, hr, hb, hp⟩ := write l
    have hi : HasInjectionIn Set.univ X X := hasInjectionIn_univ_iff.mpr le_rfl
    exact ⟨X, trivial, _, trivial, P, trivial, U, trivial, R, trivial, hi, hi, hr.data, hb,
      (hr.continuity hb hp).mpr ht, (hb.space hp 1).mpr
        ⟨h2, fun h ↦ hd (discreteTopology_iff_isOpen_singleton_one.mpr h), he⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0555

end
end _Consolidated_020

-- Source: TbeOp0375.lean
section _Consolidated_021

/-!
# TBE-OP-0375: a locally compact linearly Lindelöf space need not be Lindelöf

Arhangel'skii and Buzyakova asked whether every locally compact Hausdorff linearly Lindelöf
space is Lindelöf (`SetTheoreticFlagship.ArhangelskiiBuzyakovaLocallyCompactLinearlyLindelof`).
K. Kunen, *Locally compact linearly Lindelöf spaces*, Comment. Math. Univ. Carolinae 43 (2002),
155–158, answered no in ZFC: removing a suitable point `p` from an inverse limit of spaces of
ultrafilters on the cardinals `ℶ_n`, taken through good ultrafilters, leaves a locally compact
linearly Lindelöf space that is not Lindelöf. We formalize this example as `Space`, with the
changes described in the docstrings of the supporting modules.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

/-- **Kunen (2002).** Not every locally compact Hausdorff linearly Lindelöf space is
Lindelöf. -/
theorem disproved : ¬ SetTheoreticFlagship.ArhangelskiiBuzyakovaLocallyCompactLinearlyLindelof :=
  fun h ↦ not_lindelofSpace (h Space inferInstance inferInstance linearlyLindelofSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp0375

end
end _Consolidated_021

-- Source: TbeOp0555.lean
section _Consolidated_022

/-!
# Simon’s consistency question for groups of cardinality ℵ₁

The question reported by M. Hrušák and J. T. Moore in *Open Problems in
Topology II*, chapter 10, p. 113 (the discussion of Problem 10), allows a
consistency answer. It asks for a nondiscrete extremally disconnected group
of size ℵ₁. As printed, it puts no lower bound on the size of nonempty open
sets. Indeed, the example below has a countable open subgroup.

We use the classical selective-ultrafilter construction discussed there
(Sirota and Louveau, see also O. Sipacheva, *Free Boolean Topological Groups*,
arXiv:1612.04878, Theorem 8.2(i)). Take the group of all subsets of
the naturals, with symmetric difference. Each neighborhood of the identity
contains all finite subsets of some member of the ultrafilter. CH gives
the required size.

For a stronger example under diamond in which every countable set is closed
discrete, see C. A. Martínez-Ranero and U. A. Ramos-García, *On a construction
of Malykhin*, Topology Proceedings 53 (2019), Theorem 1.1.

The closed sentence directly expresses the existence of a group with the
specified topological and cardinal properties. The construction is carried
out inside a generic extension preserving CH. The forcing orders infinite
subsets of the naturals by almost inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open SetTheoreticFlagship Forcing

/-- A countable transitive model satisfying the group sentence. -/
theorem sentence_model : ∃ N : CTM.{0}, Satisfies N.carrier sentence := by
  obtain ⟨N, hN⟩ := group_model
  exact ⟨N, satisfies_sentence.mpr hN⟩

/-- Positive answer to the consistency question as printed. -/
def consistent : ConsistentWithZFC SimonExtremallyDisconnectedGroupAlephOne where
  sentence := sentence
  isSentence := sentence_closed
  faithful := satisfies_sentence.trans faithful
  model := sentence_model

/-- The group sentence cannot be refuted in the project's ZFC proof system. -/
theorem not_provable_not : ¬Provable zfcTheory (.not sentence) :=
  consistent.not_provable_not

end TopologyByExample.OpenProblems.Solutions.TbeOp0555

end
end _Consolidated_022

-- Source: TbeOp0381.lean
section _Consolidated_023

/-!
# A screenable normal space that is not collectionwise normal

Problem TBE-OP-0381 (Tall's Question E1 in *Open Problems in Topology*) asks for a screenable
normal `T₁` space, constructed without extra set-theoretic hypotheses, that is not collectionwise
normal. The answer is yes. Balogh constructed in ZFC a normal screenable space that is not
countably metacompact (a screenable Dowker space), and Rudin had shown that a normal screenable
non-paracompact space yields a normal screenable space that is not collectionwise normal.

We formalize Balogh's space (`TopologyByExample.ScreenableDowker.exists_screenable_dowker`) and
a form of Rudin's step that uses the Dowker property of Balogh's space
(`TopologyByExample.ScreenableDowker.exists_screenable_normal_not_cwn_of_dowker`): many copies
of the space, forming a discrete family of closed sets, are placed among isolated points whose
neighbourhoods are arranged so that normality and screenability survive while the copies cannot
be separated by disjoint open sets.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp0381.proved`: the problem's statement.

## References and sources

* F. D. Tall, "Tall's problems", in *Open Problems in Topology* (J. van Mill and G. M. Reed,
  eds.), North-Holland (1990), Chapter 3, Question E1, p. 28 (the question).
* Z. Balogh, "A normal screenable nonparacompact space in ZFC", Proc. Amer. Math. Soc. 126
  (1998), 1835–1844 (the space).
* M. E. Rudin, "Collectionwise normality in screenable spaces", Proc. Amer. Math. Soc. 87
  (1983), 347–350 (the step to non-collectionwise normality).
* P. Nyikos, "A screenable, σ-relatively discrete Dowker space" and its expanded version "Some
  screenable, σ-relatively discrete Dowker spaces", manuscripts (2010) on the author's web page
  (an exposition of Balogh's construction and proof).

Tall's question and Nyikos's two manuscripts were read directly. Balogh's paper was not read: its
construction and proof are formalized from Nyikos's exposition, which keeps Balogh's numbering
and includes the two corrections to Balogh's paper noted there (J. Chaber's zbMATH review of
the paper was also consulted).
The main departures from the exposition: countable elementary submodels are replaced by explicit
countable closure sets (`TopologyByExample.ScreenableDowker.exists_countable_closed`); the
transfinite construction of Lemma 5.1 is replaced by an application of Zorn's lemma; traces of
family requests also restrict the index set, so that there are only `𝔠` control pairs.

Rudin's paper was not obtained (only its abstract, through zbMATH, was read), so the step to
non-collectionwise normality is not a transcription of her proof. Nyikos describes her technique
in one sentence (a discrete family of copies of the space immersed in a sea of isolated points);
from that description a construction was reconstructed with the help of an OpenAI Codex run, and
then checked, simplified and formalized here. It uses copies indexed by `Set (X × ℕ)` and, from
the input space, an increasing open cover `W n` such that open sets containing the complements
`(W n)ᶜ` always have a common point, rather than non-paracompactness alone.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0381

open TopologyByExample.ScreenableDowker

/-- **Balogh, with Rudin's reduction.** There is a screenable normal `T₁` space that is not
collectionwise normal. -/
theorem proved : SetTheoreticFlagship.TallScreenableNormalNonCwn := by
  obtain ⟨X, _, W, hN, hT, hscr, hWo, hWm, hWu, hD⟩ := exists_screenable_dowker
  obtain ⟨Z, _, hZ⟩ := exists_screenable_normal_not_cwn_of_dowker hscr W hWo hWm hWu hD
  exact ⟨Z, inferInstance, hZ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0381

end
end _Consolidated_023
