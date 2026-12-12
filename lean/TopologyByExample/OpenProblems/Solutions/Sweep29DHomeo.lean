/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples

/-!
# Shared lemmas for small homeomorphism-group witnesses

General facts used by several open-row witnesses of the homeomorphism-group study:

* `compactOpenHomeoGroup_sum_left`, `compactOpenHomeoGroup_sum_right`: if the homeomorphism
  group of `X ⊕ Y` is a topological group in the compact-open topology, so is that of each
  summand. The embedding `f ↦ f ⊕ id` is a group homomorphism, and composing it with the
  restriction to the left summand recovers the (inducing) map `f ↦ inl ∘ f`.
* `withUpper_rigid`: the upper (right order) topology on a well-ordered set is rigid, since
  homeomorphisms preserve the specialization order and a well-order has no nontrivial
  automorphism.
* Properties of the upper topology on `ω₁` (`Topology.WithUpper OmegaOne`): rigid, not
  separable (so countable dense homogeneity holds vacuously), compact, connected, not `T₁`.
* `not_preconnectedSpace_sum`: a sum of two nonempty spaces is not connected.
* `rightOrderIntegers_not_slh`: the upper topology on `ℤ` is not strongly locally homogeneous.

All arguments are short arguments of our own; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo

open TopologyByExample TopologyByExample.HomeoGroups

universe u v

section CompactOpen

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

private theorem sumMapLeft_trans (f g : X ≃ₜ X) :
    sumMapLeft (Y := Y) (f.trans g) = (sumMapLeft (Y := Y) f).trans (sumMapLeft g) := by
  ext z; cases z <;> rfl

private theorem sumMapLeft_symm (f : X ≃ₜ X) :
    sumMapLeft (Y := Y) f.symm = (sumMapLeft (Y := Y) f).symm := by
  ext z; cases z <;> rfl

/-- If `Homeo(X ⊕ Y)` is a topological group in the compact-open topology, so is `Homeo(X)`. -/
theorem compactOpenHomeoGroup_sum_left [hco : CompactOpenHomeoGroup (X ⊕ Y)] :
    CompactOpenHomeoGroup X := by
  let tX : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let tXY : TopologicalSpace ((X ⊕ Y) ≃ₜ (X ⊕ Y)) := compactOpenHomeoTopology (X ⊕ Y)
  have hcomp : Continuous (fun p : ((X ⊕ Y) ≃ₜ (X ⊕ Y)) × ((X ⊕ Y) ≃ₜ (X ⊕ Y)) ↦
      p.1.trans p.2) := hco.continuous_comp
  have hsymm : Continuous (fun f : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ f.symm) := hco.continuous_symm
  -- the embedding `ι : f ↦ f ⊕ id` is continuous
  have hι : Continuous (sumMapLeft (X := X) (Y := Y)) := by
    refine continuous_induced_rng.2 (ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_)
    have hK₁ : IsCompact (Sum.inl ⁻¹' K : Set X) := IsClosedEmbedding.inl.isCompact_preimage hK
    have heq : {f : X ≃ₜ X | MapsTo ((sumMapLeft (Y := Y) f).toContinuousMap) K U} =
        {f : X ≃ₜ X | MapsTo f.toContinuousMap (Sum.inl ⁻¹' K) (Sum.inl ⁻¹' U)} ∩
          {_f | MapsTo (id : Y → Y) (Sum.inr ⁻¹' K) (Sum.inr ⁻¹' U)} := by
      ext f
      simp only [mem_ofPred_eq, mem_inter_iff, MapsTo, mem_preimage,
        Homeomorph.coe_toContinuousMap, id]
      constructor
      · intro h
        exact ⟨fun x hx ↦ h hx, fun y hy ↦ h hy⟩
      · rintro ⟨h₁, h₂⟩ (x | y) hz
        · exact h₁ hz
        · exact h₂ hz
    change IsOpen {f : X ≃ₜ X | MapsTo ((sumMapLeft (Y := Y) f).toContinuousMap) K U}
    rw [heq]
    refine IsOpen.inter ((ContinuousMap.isOpen_setOfPred_mapsTo hK₁
      (hU.preimage continuous_inl)).preimage continuous_induced_dom) ?_
    by_cases h : MapsTo (id : Y → Y) (Sum.inr ⁻¹' K) (Sum.inr ⁻¹' U)
    · simp [h]
    · simp [h]
  -- the map `A : f ↦ inl ∘ f` is inducing and factors through `ι`
  let inl' : C(X, X ⊕ Y) := ⟨Sum.inl, continuous_inl⟩
  let A : (X ≃ₜ X) → C(X, X ⊕ Y) := fun f ↦ inl'.comp f.toContinuousMap
  have hA : IsInducing A :=
    (ContinuousMap.isInducing_postcomp inl' IsEmbedding.inl.isInducing).comp
      (IsInducing.induced _)
  let P : C(X ⊕ Y, X ⊕ Y) → C(X, X ⊕ Y) := fun G ↦ G.comp inl'
  have hP : Continuous P := ContinuousMap.continuous_precomp _
  have hAι : ∀ f : X ≃ₜ X, A f = P (sumMapLeft (Y := Y) f).toContinuousMap := fun f ↦ by
    ext x; rfl
  refine ⟨?_, ?_⟩
  · change Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2)
    rw [hA.continuous_iff]
    have : (A ∘ fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) =
        fun p ↦ P ((sumMapLeft (Y := Y) p.1).trans (sumMapLeft p.2)).toContinuousMap := by
      funext p
      simp only [comp_apply, hAι, sumMapLeft_trans]
    rw [this]
    exact hP.comp (continuous_induced_dom.comp
      (hcomp.comp ((hι.comp continuous_fst).prodMk (hι.comp continuous_snd))))
  · change Continuous (fun f : X ≃ₜ X ↦ f.symm)
    rw [hA.continuous_iff]
    have : (A ∘ fun f : X ≃ₜ X ↦ f.symm) =
        fun f ↦ P (sumMapLeft (Y := Y) f).symm.toContinuousMap := by
      funext f
      simp only [comp_apply, hAι, sumMapLeft_symm]
    rw [this]
    exact hP.comp (continuous_induced_dom.comp (hsymm.comp hι))

/-- If `Homeo(X ⊕ Y)` is a topological group in the compact-open topology, so is `Homeo(Y)`. -/
theorem compactOpenHomeoGroup_sum_right [CompactOpenHomeoGroup (X ⊕ Y)] :
    CompactOpenHomeoGroup Y := by
  have : CompactOpenHomeoGroup (Y ⊕ X) :=
    TopologyByExample.Homeomorph.compactOpenHomeoGroup_of_homeomorph (Homeomorph.sumComm X Y)
  exact compactOpenHomeoGroup_sum_left (X := Y) (Y := X)

/-- A sum with a summand whose homeomorphism group is not compact-open topological fails the
same property (left summand). -/
theorem not_compactOpenHomeoGroup_sum_left (h : ¬CompactOpenHomeoGroup X) :
    ¬CompactOpenHomeoGroup (X ⊕ Y) := fun _ ↦ h (compactOpenHomeoGroup_sum_left (Y := Y))

/-- A sum with a summand whose homeomorphism group is not compact-open topological fails the
same property (right summand). -/
theorem not_compactOpenHomeoGroup_sum_right (h : ¬CompactOpenHomeoGroup Y) :
    ¬CompactOpenHomeoGroup (X ⊕ Y) := fun _ ↦ h (compactOpenHomeoGroup_sum_right (X := X))

/-- A sum of two nonempty spaces is not connected. -/
theorem not_preconnectedSpace_sum [Nonempty X] [Nonempty Y] : ¬PreconnectedSpace (X ⊕ Y) := by
  intro h
  rcases isClopen_iff.1 (isClopen_range_inl (X := X) (Y := Y)) with h₁ | h₁
  · obtain ⟨x⟩ := ‹Nonempty X›
    exact (h₁ ▸ mem_range_self x : Sum.inl x ∈ (∅ : Set (X ⊕ Y)))
  · obtain ⟨y⟩ := ‹Nonempty Y›
    have : Sum.inr y ∈ range (Sum.inl : X → X ⊕ Y) := h₁ ▸ mem_univ _
    obtain ⟨x, hx⟩ := this
    exact Sum.inl_ne_inr hx

/-- A space without a countable dense subset is countable dense homogeneous (vacuously). -/
theorem cdh_of_not_separableSpace (h : ¬SeparableSpace X) :
    CountableDenseHomogeneousSpace X :=
  ⟨fun D₁ _ hc hd _ _ ↦ (h ⟨⟨D₁, hc, hd⟩⟩).elim⟩

end CompactOpen

section Upper

/-- The upper (right order) topology on a well-ordered set is rigid. -/
theorem withUpper_rigid {α : Type u} [LinearOrder α] [WellFoundedLT α] :
    RigidSpace (WithUpper α) := by
  refine ⟨fun h ↦ ?_⟩
  have hle : ∀ x y : WithUpper α, h x ≤ h y ↔ x ≤ y := fun x y ↦ by
    rw [← Topology.IsUpper.specializes_iff, ← Topology.IsUpper.specializes_iff]
    refine ⟨fun hs ↦ ?_, fun hs ↦ hs.map h.continuous⟩
    have h1 := hs.map h.symm.continuous
    rwa [h.symm_apply_apply, h.symm_apply_apply] at h1
  let e : α ≃o α :=
    { toEquiv := (WithUpper.toUpper.trans h.toEquiv).trans WithUpper.ofUpper
      map_rel_iff' := fun {a b} ↦ hle (WithUpper.toUpper a) (WithUpper.toUpper b) }
  have he : e = OrderIso.refl α := Subsingleton.elim _ _
  ext x
  have := congrArg (fun k : α ≃o α ↦ k (WithUpper.ofUpper x)) he
  exact this

/-- The upper topology on `ω₁`. -/
abbrev UpperOmegaOne : Type := WithUpper OmegaOne

/-- The upper topology on `ω₁` is rigid. -/
theorem upperOmegaOne_rigid : RigidSpace UpperOmegaOne := withUpper_rigid

/-- The upper topology on `ω₁` is not separable. -/
theorem upperOmegaOne_not_separableSpace : ¬SeparableSpace UpperOmegaOne :=
  RightOrderTopologies.not_separableSpace fun _ hs ↦ OmegaOne.bddAbove_of_countable hs

/-- The upper topology on `ω₁` is countable dense homogeneous (vacuously). -/
theorem upperOmegaOne_cdh : CountableDenseHomogeneousSpace UpperOmegaOne :=
  cdh_of_not_separableSpace upperOmegaOne_not_separableSpace

/-- The upper topology on `ω₁` is compact (it has a least element). -/
theorem upperOmegaOne_compactSpace : CompactSpace UpperOmegaOne :=
  RightOrderTopologies.compactSpace ⟨⊥, isBot_bot⟩

/-- Upper topologies on linear orders are connected. -/
theorem withUpper_preconnectedSpace {α : Type u} [LinearOrder α] :
    PreconnectedSpace (WithUpper α) :=
  (preconnectedSpace_iff_clopen (α := WithUpper α)).2 fun U hU ↦ by
    by_cases hU' : U.Nonempty
    · right
      by_contra hne
      have hUc : Uᶜ.Nonempty := Set.nonempty_compl.2 hne
      obtain ⟨x, hxU, hxUc⟩ :=
        Topology.IsUpper.inter_nonempty_of_isOpen hU.isOpen hU.isClosed.isOpen_compl hU' hUc
      exact hxUc hxU
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hU')

/-- Upper topologies on nontrivial linear orders are not `T₁`. -/
theorem withUpper_not_t1Space {α : Type u} [LinearOrder α] [Nontrivial α] :
    ¬T1Space (WithUpper α) := by
  intro _
  obtain ⟨a, b, hab⟩ := exists_pair_ne α
  rcases lt_or_gt_of_ne hab with h | h
  · have hs : WithUpper.toUpper b ⤳ WithUpper.toUpper a :=
      (Topology.IsUpper.specializes_iff).2 h.le
    exact hab (congrArg WithUpper.ofUpper hs.eq).symm
  · have hs : WithUpper.toUpper a ⤳ WithUpper.toUpper b :=
      (Topology.IsUpper.specializes_iff).2 h.le
    exact hab (congrArg WithUpper.ofUpper hs.eq)

instance : Nontrivial OmegaOne := by
  have : Uncountable OmegaOne := OmegaOne.instUncountable
  infer_instance

/-- A rigid space with two points is not homogeneous. -/
theorem not_homogeneous_of_rigid {X : Type u} [TopologicalSpace X] [RigidSpace X]
    [Nontrivial X] : ¬HomogeneousSpace X := by
  intro hh
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨h, hh⟩ := hh.out a b
  rw [RigidSpace.out h] at hh
  exact hab hh

end Upper

/-- The upper topology on `ℤ` is not strongly locally homogeneous. -/
theorem rightOrderIntegers_not_slh : ¬StronglyLocallyHomogeneousSpace RightOrderIntegers := by
  intro _
  have : AbelianHomeomorphismGroup RightOrderIntegers := RightOrderIntegers.abelian
  have : DiscreteTopology RightOrderIntegers := slh_abelian_t0_discrete
  exact RightOrderIntegers.not_t1 inferInstance

end TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
