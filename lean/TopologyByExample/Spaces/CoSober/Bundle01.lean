/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.General.Bundle10
public import TopologyByExample.Theorems.DomainTheory.Bundle02
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.CoSober.Bundle01`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CoSober.Basic
section _Consolidated_001

/-!
# Basic facts about saturated sets, `k`-irreducibility and co-sober spaces

This file collects the general facts about the catalogue's notion of a co-sober space
(`SpmAndArxivSurveys.IsCoSoberSpace`) used by the solutions of the co-sober problems
(TBE-OP-4381, 3867, 3868, 3104).

* `CoSober.IsKIrr K`: the `k`-irreducibility condition appearing inside `IsCoSoberSpace`, namely
  that `K` is not the union of two nonempty compact saturated proper subsets.
* `CoSober.isSaturatedSet_iff`: a set is saturated (an intersection of open sets) exactly when it
  is an upper set for the specialization order `SpecLe`.
* `CoSober.IsKIrr.eq_or_eq`: the decomposition property for possibly empty compact saturated
  pieces.
* `CoSober.isKIrr_univ`: a KC space in which any two nonempty open sets meet is itself
  `k`-irreducible; `CoSober.not_isCoSoberSpace` deduces that such a space that is moreover compact
  and `T₁` with at least two points is not co-sober. This is Lemma 2.2 of Xu, Xu, Ji and Qiu,
  *Kernel retracts of co-sober spaces* (arXiv:2611.01531, preprint), and Lemma 4.7 of the same
  authors' *Smyth power space of a co-sober space is not always co-sober* (arXiv:2608.02047,
  preprint); both preprints were read directly.
* `CoSober.isCoSoberSpace_of_homeomorph`: co-sobriety is invariant under homeomorphisms.

The KC property is the library's class `TopologyByExample.KCSpace`
(`Theorems/UniqueSequentialLimits.lean`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CoSober

open SpmAndArxivSurveys

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The `k`-irreducibility condition of the catalogue: whenever `K` is the union of two nonempty
compact saturated sets, it equals one of them. -/
def IsKIrr (K : Set X) : Prop :=
  ∀ K₁ K₂ : Set X, K₁.Nonempty → IsCompact K₁ → IsSaturatedSet K₁ →
    K₂.Nonempty → IsCompact K₂ → IsSaturatedSet K₂ → K = K₁ ∪ K₂ → K = K₁ ∨ K = K₂

/-- Unfolding of the catalogue's co-sobriety in terms of `IsKIrr`. -/
theorem isCoSoberSpace_iff :
    IsCoSoberSpace X ↔ T0Space X ∧ ∀ K : Set X, K.Nonempty → IsCompact K → IsSaturatedSet K →
      IsKIrr K → ∃! x : X, K = {y : X | SpecLe x y} :=
  Iff.rfl

/-- `SpecLe x y` holds exactly when every open set containing `x` contains `y`. -/
theorem specLe_iff_forall_isOpen {x y : X} :
    SpecLe x y ↔ ∀ U : Set X, IsOpen U → x ∈ U → y ∈ U := by
  rw [SpecLe, ← specializes_iff_mem_closure, specializes_iff_forall_open]

/-- `SpecLe x y` is the specialization `y ⤳ x`. -/
theorem specLe_iff_specializes {x y : X} : SpecLe x y ↔ y ⤳ x := by
  rw [SpecLe, specializes_iff_mem_closure]

/-- `SpecLe` is reflexive. -/
theorem specLe_refl (x : X) : SpecLe x x := subset_closure rfl

/-- `SpecLe` is transitive. -/
theorem specLe_trans {x y z : X} (h₁ : SpecLe x y) (h₂ : SpecLe y z) : SpecLe x z := by
  rw [specLe_iff_specializes] at *
  exact h₂.trans h₁

/-- Continuous maps preserve `SpecLe`. -/
theorem specLe_map {f : X → Y} (hf : Continuous f) {x y : X} (h : SpecLe x y) :
    SpecLe (f x) (f y) := by
  rw [specLe_iff_specializes] at *
  exact h.map hf

/-- In a `T₁` space `SpecLe` is equality. -/
theorem specLe_iff_eq [T1Space X] {x y : X} : SpecLe x y ↔ x = y := by
  rw [SpecLe, closure_singleton, mem_singleton_iff]

/-- A set is saturated exactly when it is an upper set for the specialization order. -/
theorem isSaturatedSet_iff {K : Set X} :
    IsSaturatedSet K ↔ ∀ x ∈ K, ∀ y : X, SpecLe x y → y ∈ K := by
  unfold IsSaturatedSet
  constructor
  · intro h x hx y hxy
    rw [h]
    rintro U ⟨hU, hKU⟩
    exact specLe_iff_forall_isOpen.mp hxy U hU (hKU hx)
  · intro h
    refine subset_antisymm (fun x hx U hU ↦ hU.2 hx) (fun y hy ↦ ?_)
    by_contra hyK
    have hU : ∀ x ∈ K, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ y ∉ U := by
      intro x hx
      by_contra hn
      push Not at hn
      exact hyK (h x hx y (specLe_iff_forall_isOpen.mpr fun U hUo hxU ↦ hn U hUo hxU))
    choose U hUo hxU hyU using hU
    have hmem := hy (⋃ x, ⋃ hx : x ∈ K, U x hx)
      ⟨isOpen_iUnion fun x ↦ isOpen_iUnion fun hx ↦ hUo x hx,
        fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, hxU x hx⟩⟩
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp hmem
    exact hyU x hx hyx

/-- Every subset of a `T₁` space is saturated. -/
theorem isSaturatedSet_of_t1Space [T1Space X] (K : Set X) : IsSaturatedSet K :=
  isSaturatedSet_iff.mpr fun _ hx _ hxy ↦ (specLe_iff_eq.mp hxy) ▸ hx

/-- The empty set is saturated. -/
theorem isSaturatedSet_empty : IsSaturatedSet (∅ : Set X) :=
  isSaturatedSet_iff.mpr fun _ hx ↦ hx.elim

/-- A point saturation `{y | SpecLe x y}` is saturated. -/
theorem isSaturatedSet_specLe (x : X) : IsSaturatedSet {y : X | SpecLe x y} :=
  isSaturatedSet_iff.mpr fun _ hy _ hyz ↦ specLe_trans hy hyz

/-- Unions of two saturated sets are saturated. -/
theorem IsSaturatedSet.union {K L : Set X} (hK : IsSaturatedSet K) (hL : IsSaturatedSet L) :
    IsSaturatedSet (K ∪ L) := by
  rw [isSaturatedSet_iff] at *
  rintro x (hx | hx) y hxy
  · exact Or.inl (hK x hx y hxy)
  · exact Or.inr (hL x hx y hxy)

/-- Intersections of two saturated sets are saturated. -/
theorem IsSaturatedSet.inter {K L : Set X} (hK : IsSaturatedSet K) (hL : IsSaturatedSet L) :
    IsSaturatedSet (K ∩ L) := by
  rw [isSaturatedSet_iff] at *
  exact fun x hx y hxy ↦ ⟨hK x hx.1 y hxy, hL x hx.2 y hxy⟩

/-- Open sets are saturated. -/
theorem IsOpen.isSaturatedSet {U : Set X} (hU : IsOpen U) : IsSaturatedSet U :=
  isSaturatedSet_iff.mpr fun _ hx _ hxy ↦ specLe_iff_forall_isOpen.mp hxy U hU hx

/-- Continuous preimages of saturated sets are saturated. -/
theorem IsSaturatedSet.preimage {f : X → Y} (hf : Continuous f) {K : Set Y}
    (hK : IsSaturatedSet K) : IsSaturatedSet (f ⁻¹' K) := by
  rw [isSaturatedSet_iff] at *
  exact fun x hx y hxy ↦ hK (f x) hx (f y) (specLe_map hf hxy)

/-- A point saturation is compact. -/
theorem isCompact_specLe (x : X) : IsCompact {y : X | SpecLe x y} := by
  apply isCompact_of_finite_subcover
  intro ι U hU hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (specLe_refl x))
  refine ⟨{i}, fun y hy ↦ ?_⟩
  simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
  exact specLe_iff_forall_isOpen.mp hy (U i) (hU i) hi

/-- A point saturation is `k`-irreducible. -/
theorem isKIrr_specLe (x : X) : IsKIrr {y : X | SpecLe x y} := by
  intro K₁ K₂ _ _ hK₁ _ _ hK₂ h
  have hx : x ∈ K₁ ∪ K₂ := h ▸ specLe_refl x
  rw [isSaturatedSet_iff] at hK₁ hK₂
  rcases hx with hx | hx
  · left
    refine subset_antisymm (fun y hy ↦ hK₁ x hx y hy) ?_
    rw [h]; exact subset_union_left
  · right
    refine subset_antisymm (fun y hy ↦ hK₂ x hx y hy) ?_
    rw [h]; exact subset_union_right

/-- The decomposition property of a `k`-irreducible set for possibly empty pieces. -/
theorem IsKIrr.eq_or_eq {K K₁ K₂ : Set X} (hK : IsKIrr K) (h₁ : IsCompact K₁)
    (hs₁ : IsSaturatedSet K₁) (h₂ : IsCompact K₂) (hs₂ : IsSaturatedSet K₂)
    (h : K = K₁ ∪ K₂) : K = K₁ ∨ K = K₂ := by
  rcases K₁.eq_empty_or_nonempty with rfl | hne₁
  · right; simpa using h
  rcases K₂.eq_empty_or_nonempty with rfl | hne₂
  · left; simpa using h
  exact hK K₁ K₂ hne₁ h₁ hs₁ hne₂ h₂ hs₂ h

/-- A `k`-irreducible set that is a finite union of compact saturated sets is one of them. -/
theorem IsKIrr.exists_eq_of_finset {ι : Type*} {K : Set X} (hK : IsKIrr K) (s : Finset ι)
    (hs : s.Nonempty) (L : ι → Set X) (hc : ∀ i ∈ s, IsCompact (L i))
    (hsat : ∀ i ∈ s, IsSaturatedSet (L i)) (h : K = ⋃ i ∈ s, L i) : ∃ i ∈ s, K = L i := by
  classical
  induction s using Finset.induction_on generalizing K with
  | empty => exact absurd hs (by simp)
  | insert j s hj ih =>
    rw [Finset.set_biUnion_insert] at h
    rcases s.eq_empty_or_nonempty with rfl | hsne
    · exact ⟨j, Finset.mem_insert_self _ _, by simpa using h⟩
    have hcs : IsCompact (⋃ i ∈ s, L i) :=
      s.isCompact_biUnion fun i hi ↦ hc i (Finset.mem_insert_of_mem hi)
    have hsats : IsSaturatedSet (⋃ i ∈ s, L i) := by
      rw [isSaturatedSet_iff]
      intro x hx y hxy
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨i, hi, isSaturatedSet_iff.mp
        (hsat i (Finset.mem_insert_of_mem hi)) x hxi y hxy⟩
    rcases hK.eq_or_eq (hc j (Finset.mem_insert_self _ _))
      (hsat j (Finset.mem_insert_self _ _)) hcs hsats h with h' | h'
    · exact ⟨j, Finset.mem_insert_self _ _, h'⟩
    · have hK' : IsKIrr (⋃ i ∈ s, L i) := h' ▸ hK
      obtain ⟨i, hi, hi'⟩ := ih hK' hsne (fun i hi ↦ hc i (Finset.mem_insert_of_mem hi))
        (fun i hi ↦ hsat i (Finset.mem_insert_of_mem hi)) rfl
      exact ⟨i, Finset.mem_insert_of_mem hi, h'.trans hi'⟩

/-- In a KC space in which any two nonempty open sets meet, the whole space is `k`-irreducible. -/
theorem isKIrr_univ [KCSpace X] [PreirreducibleSpace X] :
    IsKIrr (univ : Set X) := by
  intro K₁ K₂ _ hc₁ _ _ hc₂ _ h
  by_contra hne
  push Not at hne
  have ho₁ : IsOpen K₁ᶜ := (KCSpace.isClosed_of_isCompact K₁ hc₁).isOpen_compl
  have ho₂ : IsOpen K₂ᶜ := (KCSpace.isClosed_of_isCompact K₂ hc₂).isOpen_compl
  have hn₁ : K₁ᶜ.Nonempty := nonempty_compl.mpr (Ne.symm hne.1)
  have hn₂ : K₂ᶜ.Nonempty := nonempty_compl.mpr (Ne.symm hne.2)
  obtain ⟨x, hx₁, hx₂⟩ := nonempty_preirreducible_inter ho₁ ho₂ hn₁ hn₂
  have : x ∈ K₁ ∪ K₂ := h ▸ mem_univ x
  rcases this with h₁ | h₂
  · exact hx₁ h₁
  · exact hx₂ h₂

/-- A compact `T₁` KC space with at least two points in which any two nonempty open sets meet is
not co-sober: the whole space is `k`-irreducible but is not the saturation of a point. -/
theorem not_isCoSoberSpace [CompactSpace X] [T1Space X] [KCSpace X] [PreirreducibleSpace X]
    [Nontrivial X] : ¬IsCoSoberSpace X := by
  intro h
  obtain ⟨x, hx, -⟩ := h.2 univ univ_nonempty isCompact_univ (isSaturatedSet_of_t1Space _)
    isKIrr_univ
  obtain ⟨y, hy⟩ := exists_ne x
  have : y ∈ {z : X | SpecLe x z} := hx ▸ mem_univ y
  exact hy (specLe_iff_eq.mp this).symm

/-- Homeomorphisms preserve `SpecLe`. -/
theorem specLe_homeomorph (e : X ≃ₜ Y) {x y : X} : SpecLe (e x) (e y) ↔ SpecLe x y := by
  rw [specLe_iff_specializes, specLe_iff_specializes]
  exact e.isInducing.specializes_iff

/-- Co-sobriety is invariant under homeomorphisms. -/
theorem isCoSoberSpace_of_homeomorph (e : X ≃ₜ Y) (h : IsCoSoberSpace X) : IsCoSoberSpace Y := by
  obtain ⟨hT0, hK⟩ := h
  refine ⟨e.symm.isEmbedding.t0Space, fun K hne hc hsat hirr ↦ ?_⟩
  have hirr' : IsKIrr (e ⁻¹' K) := by
    intro K₁ K₂ hn₁ hc₁ hs₁ hn₂ hc₂ hs₂ hu
    have himg : K = e.symm ⁻¹' K₁ ∪ e.symm ⁻¹' K₂ := by
      rw [← preimage_union, ← hu]; ext y; simp
    rcases hirr _ _ (hn₁.preimage e.symm.surjective) (e.symm.isCompact_preimage.mpr hc₁)
      (IsSaturatedSet.preimage e.symm.continuous hs₁) (hn₂.preimage e.symm.surjective)
      (e.symm.isCompact_preimage.mpr hc₂) (IsSaturatedSet.preimage e.symm.continuous hs₂) himg with
      h' | h'
    · left; rw [h']; ext x; simp
    · right; rw [h']; ext x; simp
  obtain ⟨x, hx, huniq⟩ := hK (e ⁻¹' K) (hne.preimage e.surjective)
    (e.isCompact_preimage.mpr hc) (IsSaturatedSet.preimage e.continuous hsat) hirr'
  have key : ∀ x' : X, e ⁻¹' K = {y | SpecLe x' y} ↔ K = {z | SpecLe (e x') z} := by
    intro x'
    constructor
    · intro hx'
      ext z
      have := congrArg (e.symm z ∈ ·) hx'
      simp only [mem_preimage, Homeomorph.apply_symm_apply, mem_ofPred_eq, eq_iff_iff] at this
      rw [this, mem_ofPred_eq, ← specLe_homeomorph e, Homeomorph.apply_symm_apply]
    · intro hx'
      ext y
      rw [mem_preimage, hx', mem_ofPred_eq, mem_ofPred_eq, specLe_homeomorph]
  refine ⟨e x, (key x).mp hx, fun z hz ↦ ?_⟩
  have := huniq (e.symm z) ((key _).mpr (by simpa using hz))
  rw [← this, Homeomorph.apply_symm_apply]

/-- In a `T₀` space, a set that is the saturation of some point is the saturation of a unique
point. -/
theorem existsUnique_of_eq_specLe [T0Space X] {S : Set X} {x : X}
    (hx : S = {y : X | SpecLe x y}) : ∃! x : X, S = {y : X | SpecLe x y} := by
  refine ⟨x, hx, fun x' hx' ↦ ?_⟩
  have h₁ : x ∈ {y : X | SpecLe x' y} := hx' ▸ hx ▸ specLe_refl x
  have h₂ : x' ∈ {y : X | SpecLe x y} := hx ▸ hx' ▸ specLe_refl x'
  rw [mem_ofPred_eq, specLe_iff_specializes] at h₁ h₂
  exact (inseparable_iff_specializes_and.mpr ⟨h₂, h₁⟩).eq

end TopologyByExample.OpenProblems.Solutions.CoSober

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CoSober.VanDouwen
section _Consolidated_002

/-!
# Van Douwen's space is KC, `k`-irreducible and not co-sober

Van Douwen's countable compact `T₁` space `TopologyByExample.VanDouwen.Space d`, in which any two
nonempty open sets meet, is the seed space of both co-sober counterexamples of Xu, Xu, Ji and Qiu.
This file proves the facts about it that those counterexamples use.

* `VanDouwen.kcSpace`: every compact set is closed. Xu–Xu–Ji–Qiu (*Kernel retracts of co-sober
  spaces*, arXiv:2611.01531, preprint, Proposition 3.3) obtain this from the Fréchet property and
  uniqueness of sequential limits through a lemma of Künzi and van der Zypen. The proof here is
  more direct: a point `x` in the closure of a compact set `K` but outside it is the label of a
  family member `A` meeting `K` in an infinite set; an accumulation point of `A ∩ K` in `K` would
  have to be `x`, because every subset of `A` together with `x` is closed.
* `VanDouwen.isKIrr_univ` and `VanDouwen.not_isCoSoberSpace`: the whole space is `k`-irreducible,
  so the space is not co-sober (Lemma 2.2 of the same preprint).
* `VanDouwen.eq_singleton_of_isKIrr`: a proper nonempty compact `k`-irreducible subset is a
  singleton (Proposition 3.4 of the same preprint). The proof follows the preprint: a proper
  closed set lies in finitely many family members with their labels; `k`-irreducibility selects
  one of them, and inside a single member with its label any second point can be split off.
  Instead of the preprint's sets `Q_a` we cover `K` by the compact sets `K ∩ (A ∪ {label A})`.

The preprint arXiv:2611.01531 was read directly. Van Douwen's space and its properties are
imported from the library (`Spaces/VanDouwen*.lean`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.CoSober.VanDouwen

open TopologyByExample.VanDouwen MADSlicing SpmAndArxivSurveys

variable (d : LabelledFamily)

/-- Van Douwen's space is KC: every compact subset is closed. -/
theorem kcSpace : KCSpace (Space d) := by
  refine ⟨fun K hK ↦ ?_⟩
  rw [← closure_subset_iff_isClosed]
  intro x hx
  by_contra hxK
  obtain ⟨A, hA, hinf, hL⟩ := exists_supported_label_of_mem_closure d hx hxK
  obtain ⟨y, hyK, hy⟩ := Set.Infinite.exists_accPt_of_subset_isCompact (X := Space d) hinf hK
    inter_subset_right
  have hyx : y ≠ d.label A := fun h ↦ hxK (hL ▸ h ▸ hyK)
  let C : Set (Space d) := insert (d.label A) ((A ∩ K) \ {y})
  have hC : IsClosed C := isClosed_insert_label d hA (sdiff_subset.trans inter_subset_left)
  have hyC : y ∉ C := by
    rintro (h | h)
    · exact hyx h
    · exact h.2 rfl
  obtain ⟨z, ⟨hzC, hzAK⟩, hzy⟩ := accPt_iff_nhds.mp hy _ (hC.isOpen_compl.mem_nhds hyC)
  exact hzC (Or.inr ⟨hzAK, hzy⟩)

attribute [local instance] kcSpace

/-- The whole of van Douwen's space is `k`-irreducible. -/
theorem isKIrr_univ : IsKIrr (univ : Set (Space d)) := CoSober.isKIrr_univ

/-- Van Douwen's space is not co-sober. -/
theorem not_isCoSoberSpace : ¬IsCoSoberSpace (Space d) := CoSober.not_isCoSoberSpace

/-- A proper nonempty compact `k`-irreducible subset of van Douwen's space is a singleton. -/
theorem eq_singleton_of_isKIrr {K : Set (Space d)} (hne : K.Nonempty) (hK : IsCompact K)
    (hKu : K ≠ univ) (hirr : IsKIrr K) : ∃ q, K = {q} := by
  classical
  have hcl : IsClosed K := KCSpace.isClosed_of_isCompact K hK
  obtain ⟨x, hx⟩ := nonempty_compl.mpr hKu
  obtain ⟨F, hF, hFA, hKF⟩ := exists_finite_hull_of_isOpen d hcl.isOpen_compl hx
  rw [compl_compl] at hKF
  have hcov : K = ⋃ A ∈ hF.toFinset, K ∩ insert (d.label A) A := by
    refine subset_antisymm (fun y hy ↦ ?_) (iUnion₂_subset fun _ _ ↦ inter_subset_left)
    obtain ⟨A, hA, hyA⟩ := mem_iUnion₂.mp (hKF hy)
    exact mem_iUnion₂.mpr ⟨A, hF.mem_toFinset.mpr hA, hy, hyA⟩
  have hFne : hF.toFinset.Nonempty := by
    obtain ⟨y, hy⟩ := hne
    obtain ⟨A, hA, -⟩ := mem_iUnion₂.mp (hKF hy)
    exact ⟨A, hF.mem_toFinset.mpr hA⟩
  obtain ⟨A, hA, hKA⟩ := hirr.exists_eq_of_finset hF.toFinset hFne _
    (fun A hA ↦ (isCompact_insert_label d (hFA (hF.mem_toFinset.mp hA))).inter_left hcl)
    (fun _ _ ↦ isSaturatedSet_of_t1Space _) hcov
  have hA' : A ∈ d.family := hFA (hF.mem_toFinset.mp hA)
  have hsub : K ⊆ insert (d.label A) A := by rw [hKA]; exact inter_subset_right
  obtain ⟨p, hp⟩ := hne
  refine ⟨p, subset_antisymm (fun q hq ↦ ?_) (singleton_subset_iff.mpr hp)⟩
  by_contra hqp
  rw [mem_singleton_iff] at hqp
  -- one of the two distinct points `p, q` is not the label; split it off
  have key : ∀ u ∈ K, ∀ v ∈ K, u ≠ v → u ≠ d.label A → False := by
    intro u hu v hv huv hul
    have huA : u ∈ A := (hsub hu).resolve_left hul
    let L : Set (Space d) := K ∩ insert (d.label A) (A \ {u})
    have hLc : IsCompact L :=
      ((isCompact_insert_label d hA').of_isClosed_subset
        (isClosed_insert_label d hA' sdiff_subset)
        (insert_subset_insert sdiff_subset)).inter_left hcl
    have hvL : v ∈ L := by
      refine ⟨hv, ?_⟩
      rcases hsub hv with h | h
      · exact Or.inl h
      · exact Or.inr ⟨h, fun h' ↦ huv h'.symm⟩
    have hKuL : K = {u} ∪ L := by
      refine subset_antisymm (fun w hw ↦ ?_) (union_subset (singleton_subset_iff.mpr hu)
        inter_subset_left)
      by_cases hwu : w = u
      · exact Or.inl hwu
      · refine Or.inr ⟨hw, ?_⟩
        rcases hsub hw with h | h
        · exact Or.inl h
        · exact Or.inr ⟨h, hwu⟩
    rcases hirr {u} L (singleton_nonempty u) isCompact_singleton (isSaturatedSet_of_t1Space _)
      ⟨v, hvL⟩ hLc (isSaturatedSet_of_t1Space _) hKuL with h | h
    · exact huv (by rw [h] at hv; exact hv.symm)
    · rw [h] at hu
      rcases hu.2 with h' | h'
      · exact hul h'
      · exact h'.2 rfl
  by_cases hpl : p = d.label A
  · exact key q hq p hp hqp (fun h ↦ hqp (h.trans hpl.symm))
  · exact key p hp q hq (Ne.symm hqp) hpl

end TopologyByExample.OpenProblems.Solutions.CoSober.VanDouwen

end

end _Consolidated_002
