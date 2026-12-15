/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# The box topology

The box topology on an indexed product `∀ i, X i` has as a basis all products `Set.pi univ U` of
open sets `U i`, one for each coordinate. It is finer than the product topology, and Mathlib does
not define it. This file defines it and proves the small amount of theory that the box products
below need.

* `TopologyByExample.BoxProduct.boxTopology`: the topology.
* `isOpen_pi`, `isTopologicalBasis`, `mem_nhds_iff`: boxes form a basis.
* `boxTopology_le_pi`: the box topology is finer than the product topology; hence it is `T₁` and
  `T₂` when the factors are.
* `continuous_iff`, `isInducing_of_forall_exists_eq_preimage`: criteria for continuity into a box
  product and for being inducing, in terms of boxes only.
* `isClosedEmbedding_map`: coordinatewise closed embeddings induce a closed embedding of box
  products.
* `isClosedEmbedding_extend`: extending a family `ι → Z` along an injection `ι → J` by a constant
  is a closed embedding of box products (for `T₁` `Z`). In particular reindexing along an injection
  of the index set.

The definition has the same body as the local copies used in the problem statements, so those
agree with it definitionally.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.BoxProduct

universe u v w

/-- The box product topology on an indexed product `∀ i, X i`. -/
abbrev boxTopology {ι : Type u} (X : ι → Type v) [∀ i, TopologicalSpace (X i)] :
    TopologicalSpace (∀ i, X i) :=
  generateFrom {S : Set (∀ i, X i) |
    ∃ U : ∀ i, Set (X i), (∀ i, IsOpen (U i)) ∧ S = Set.pi univ U}

section Basic

variable {ι : Type u} {X : ι → Type v} [∀ i, TopologicalSpace (X i)]

/-- A box of open sets is open in the box topology. -/
theorem isOpen_pi {U : ∀ i, Set (X i)} (hU : ∀ i, IsOpen (U i)) :
    IsOpen[boxTopology X] (Set.pi univ U) :=
  isOpen_generateFrom_of_mem ⟨U, hU, rfl⟩

/-- The boxes of open sets form a basis of the box topology. -/
theorem isTopologicalBasis :
    @IsTopologicalBasis _ (boxTopology X)
      {S : Set (∀ i, X i) | ∃ U : ∀ i, Set (X i), (∀ i, IsOpen (U i)) ∧ S = Set.pi univ U} := by
  refine @IsTopologicalBasis.mk _ (boxTopology X) _ ?_ ?_ rfl
  · rintro t₁ ⟨U, hU, rfl⟩ t₂ ⟨V, hV, rfl⟩ x hx
    refine ⟨Set.pi univ fun i => U i ∩ V i, ⟨_, fun i => (hU i).inter (hV i), rfl⟩, ?_, ?_⟩
    · rwa [Set.pi_inter_distrib]
    · rw [Set.pi_inter_distrib]
  · refine Set.eq_univ_of_forall fun x =>
      ⟨Set.pi univ fun _ => univ, ⟨_, fun _ => isOpen_univ, rfl⟩, by simp⟩

/-- Neighbourhoods in the box topology: every neighbourhood of `x` contains a box of open sets
containing `x`. -/
theorem mem_nhds_iff {x : ∀ i, X i} {s : Set (∀ i, X i)} :
    s ∈ @nhds _ (boxTopology X) x ↔
      ∃ U : ∀ i, Set (X i), (∀ i, IsOpen (U i)) ∧ x ∈ Set.pi univ U ∧ Set.pi univ U ⊆ s := by
  rw [@IsTopologicalBasis.mem_nhds_iff _ (boxTopology X) _ _ _ isTopologicalBasis]
  constructor
  · rintro ⟨t, ⟨U, hU, rfl⟩, hx, hs⟩
    exact ⟨U, hU, hx, hs⟩
  · rintro ⟨U, hU, hx, hs⟩
    exact ⟨_, ⟨U, hU, rfl⟩, hx, hs⟩

/-- The box topology is finer than the product topology. -/
theorem boxTopology_le_pi :
    boxTopology X ≤ (Pi.topologicalSpace : TopologicalSpace (∀ i, X i)) := by
  refine continuous_id_iff_le.1 ?_
  refine @continuous_pi (∀ i, X i) ι X (boxTopology X) _ _ fun i => ?_
  rw [@continuous_def]
  intro V hV
  classical
  change IsOpen[boxTopology X] ((fun f : ∀ i, X i => f i) ⁻¹' V)
  have : (fun f : ∀ i, X i => f i) ⁻¹' V =
      Set.pi univ (Function.update (fun _ => (univ : Set _)) i V) := by
    ext f
    simp only [mem_preimage, mem_pi, mem_univ, true_implies]
    constructor
    · intro h j
      by_cases hj : j = i
      · subst hj; simpa using h
      · simp [hj]
    · intro h
      simpa using h i
  rw [this]
  refine isOpen_pi fun j => ?_
  by_cases hj : j = i
  · subst hj; simpa using hV
  · simp [hj]

/-- The identity from the box topology to the product topology is continuous. -/
theorem continuous_id_pi :
    Continuous[boxTopology X, Pi.topologicalSpace] (id : (∀ i, X i) → ∀ i, X i) :=
  continuous_id_iff_le.2 boxTopology_le_pi

/-- Each coordinate projection is continuous for the box topology. -/
theorem continuous_eval (i : ι) :
    Continuous[boxTopology X, _] (fun f : ∀ i, X i => f i) :=
  @Continuous.comp (∀ i, X i) (∀ i, X i) (X i) (boxTopology X) Pi.topologicalSpace _ _ _
    (continuous_apply i) continuous_id_pi

/-- The box topology on a product of `T₁` spaces is `T₁`. -/
theorem t1Space [∀ i, T1Space (X i)] : @T1Space _ (boxTopology X) :=
  @T1Space.mk _ (boxTopology X) fun x =>
    (isClosed_singleton (x := x) (X := ∀ i, X i)).mono boxTopology_le_pi

/-- The box topology on a product of Hausdorff spaces is Hausdorff. -/
theorem t2Space [∀ i, T2Space (X i)] : @T2Space _ (boxTopology X) :=
  @T2Space.of_injective_continuous _ _ (boxTopology X) _ _ id injective_id continuous_id_pi

/-- A map into a box product is continuous as soon as the preimage of every box is open. -/
theorem continuous_iff {Y : Type w} {tY : TopologicalSpace Y} {f : Y → ∀ i, X i} :
    Continuous[tY, boxTopology X] f ↔
      ∀ U : ∀ i, Set (X i), (∀ i, IsOpen (U i)) → IsOpen[tY] (f ⁻¹' Set.pi univ U) := by
  rw [continuous_generateFrom_iff]
  constructor
  · intro h U hU
    exact h _ ⟨U, hU, rfl⟩
  · rintro h _ ⟨U, hU, rfl⟩
    exact h U hU

/-- A map between box products that is continuous, and such that every box of the domain is the
preimage of a box of the codomain, is inducing. -/
theorem isInducing_of_forall_exists_eq_preimage {A : ι → Type w} [∀ i, TopologicalSpace (A i)]
    {J : Type*} {Y : J → Type*} [∀ j, TopologicalSpace (Y j)] {f : (∀ i, A i) → ∀ j, Y j}
    (hf : Continuous[boxTopology A, boxTopology Y] f)
    (h : ∀ O : ∀ i, Set (A i), (∀ i, IsOpen (O i)) →
      ∃ W : ∀ j, Set (Y j), (∀ j, IsOpen (W j)) ∧ f ⁻¹' Set.pi univ W = Set.pi univ O) :
    @IsInducing _ _ (boxTopology A) (boxTopology Y) f := by
  refine @IsInducing.mk _ _ (boxTopology A) (boxTopology Y) _ ?_
  rw [induced_generateFrom_eq]
  refine le_antisymm ?_ ?_
  · rw [le_generateFrom_iff_subset_isOpen]
    rintro _ ⟨_, ⟨W, hW, rfl⟩, rfl⟩
    exact continuous_iff.1 hf W hW
  · refine generateFrom_anti ?_
    rintro _ ⟨O, hO, rfl⟩
    obtain ⟨W, hW, hWO⟩ := h O hO
    exact ⟨_, ⟨W, hW, rfl⟩, hWO⟩

/-- Coordinatewise closed embeddings give a closed embedding of box products. -/
theorem isClosedEmbedding_map {A : ι → Type w} [∀ i, TopologicalSpace (A i)] {e : ∀ i, A i → X i}
    (he : ∀ i, IsClosedEmbedding (e i)) :
    @IsClosedEmbedding _ _ (boxTopology A) (boxTopology X) (Pi.map e) := by
  have hcont : Continuous[boxTopology A, boxTopology X] (Pi.map e) := by
    rw [continuous_iff]
    intro U hU
    have : Pi.map e ⁻¹' Set.pi univ U = Set.pi univ fun i => e i ⁻¹' U i := by
      ext f; simp [Pi.map]
    rw [this]
    exact isOpen_pi fun i => (hU i).preimage (he i).continuous
  have hind : @IsInducing _ _ (boxTopology A) (boxTopology X) (Pi.map e) := by
    refine isInducing_of_forall_exists_eq_preimage hcont fun O hO => ?_
    have : ∀ i, ∃ W : Set (X i), IsOpen W ∧ e i ⁻¹' W = O i := fun i =>
      (he i).isInducing.isOpen_iff.1 (hO i)
    choose W hW hWO using this
    refine ⟨W, hW, ?_⟩
    ext f; simp [Pi.map, ← hWO]
  have hrange : range (Pi.map e) = Set.pi univ fun i => range (e i) := by
    ext g
    constructor
    · rintro ⟨f, rfl⟩ i _
      exact ⟨f i, rfl⟩
    · intro hg
      choose f hf using fun i => hg i (mem_univ i)
      exact ⟨f, funext hf⟩
  have hinj : Injective (Pi.map e) := fun f g h =>
    funext fun i => (he i).injective (congrFun h i)
  refine @IsClosedEmbedding.mk _ _ (boxTopology A) (boxTopology X) _ ?_ ?_
  · exact @IsEmbedding.mk _ _ (boxTopology A) (boxTopology X) _ hind hinj
  · rw [hrange]
    exact (isClosed_set_pi fun i _ => (he i).isClosed_range).mono boxTopology_le_pi

end Basic

section Extend

variable {ι : Type u} {J : Type v} {Z : Type w} [TopologicalSpace Z]

/-- Extending a family `ι → Z` along an injection `φ : ι → J` by a constant is a closed embedding
of box products, when `Z` is `T₁`. (When `φ` is a bijection this is the homeomorphism induced by
reindexing.) -/
theorem isClosedEmbedding_extend [T1Space Z] {φ : ι → J} (hφ : Injective φ) (c : Z) :
    @IsClosedEmbedding _ _ (boxTopology fun _ : ι => Z) (boxTopology fun _ : J => Z)
      (fun f => Function.extend φ f fun _ => c) := by
  classical
  have hcont : Continuous[boxTopology fun _ : ι => Z, boxTopology fun _ : J => Z]
      (fun f => Function.extend φ f fun _ => c) := by
    rw [continuous_iff]
    intro W hW
    by_cases H : ∀ j, j ∉ range φ → c ∈ W j
    · have : (fun f : ι → Z => Function.extend φ f fun _ => c) ⁻¹' Set.pi univ W =
          Set.pi univ fun α => W (φ α) := by
        ext f
        simp only [mem_preimage, mem_pi, mem_univ, true_implies]
        constructor
        · intro h α
          simpa [hφ.extend_apply] using h (φ α)
        · intro h j
          by_cases hj : ∃ α, φ α = j
          · obtain ⟨α, rfl⟩ := hj
            simpa [hφ.extend_apply] using h α
          · rw [Function.extend_apply' _ _ _ hj]
            exact H j hj
      rw [this]
      exact isOpen_pi fun α => hW (φ α)
    · have : (fun f : ι → Z => Function.extend φ f fun _ => c) ⁻¹' Set.pi univ W = ∅ := by
        ext f
        simp only [mem_preimage, mem_pi, mem_univ, true_implies, mem_empty_iff_false, iff_false]
        intro h
        apply H
        intro j hj
        simpa [Function.extend_apply' _ _ _ hj] using h j
      rw [this]
      exact @isOpen_empty _ (boxTopology fun _ : ι => Z)
  have hind : @IsInducing _ _ (boxTopology fun _ : ι => Z) (boxTopology fun _ : J => Z)
      (fun f => Function.extend φ f fun _ => c) := by
    refine isInducing_of_forall_exists_eq_preimage hcont fun O hO => ?_
    refine ⟨Function.extend φ O fun _ => univ, fun j => ?_, ?_⟩
    · by_cases hj : ∃ α, φ α = j
      · obtain ⟨α, rfl⟩ := hj
        rw [hφ.extend_apply]
        exact hO α
      · rw [Function.extend_apply' _ _ _ hj]
        exact isOpen_univ
    · ext f
      simp only [mem_preimage, mem_pi, mem_univ, true_implies]
      constructor
      · intro h α
        have := h (φ α)
        rwa [hφ.extend_apply, hφ.extend_apply] at this
      · intro h j
        by_cases hj : ∃ α, φ α = j
        · obtain ⟨α, rfl⟩ := hj
          rw [hφ.extend_apply, hφ.extend_apply]
          exact h α
        · rw [Function.extend_apply' _ _ _ hj, Function.extend_apply' _ _ _ hj]
          trivial
  have hinj : Injective fun f : ι → Z => Function.extend φ f fun _ => c := fun f g h =>
    funext fun α => by simpa [hφ.extend_apply] using congrFun h (φ α)
  have hrange : range (fun f : ι → Z => Function.extend φ f fun _ => c) =
      Set.pi univ (Function.extend φ (fun _ => (univ : Set Z)) fun _ => ({c} : Set Z)) := by
    ext g
    constructor
    · rintro ⟨f, rfl⟩ j _
      by_cases hj : ∃ α, φ α = j
      · obtain ⟨α, rfl⟩ := hj
        simp [hφ.extend_apply]
      · simp [Function.extend_apply' _ _ _ hj]
    · intro hg
      refine ⟨fun α => g (φ α), funext fun j => ?_⟩
      by_cases hj : ∃ α, φ α = j
      · obtain ⟨α, rfl⟩ := hj
        simp [hφ.extend_apply]
      · have := hg j (mem_univ j)
        rw [Function.extend_apply' _ _ _ hj] at this
        change Function.extend φ _ _ j = g j
        rw [Function.extend_apply' _ _ _ hj]
        exact (mem_singleton_iff.1 this).symm
  refine @IsClosedEmbedding.mk _ _ (boxTopology fun _ : ι => Z) (boxTopology fun _ : J => Z) _
    (@IsEmbedding.mk _ _ (boxTopology fun _ : ι => Z) (boxTopology fun _ : J => Z) _ hind hinj) ?_
  rw [hrange]
  refine (isClosed_set_pi fun j _ => ?_).mono boxTopology_le_pi
  by_cases hj : ∃ α, φ α = j
  · obtain ⟨α, rfl⟩ := hj
    rw [hφ.extend_apply]
    exact isClosed_univ
  · rw [Function.extend_apply' _ _ _ hj]
    exact isClosed_singleton

end Extend

end TopologyByExample.BoxProduct
