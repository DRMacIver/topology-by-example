/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.UnitInterval

/-!
# An extension by shared and private intervals

All original points share an open interval copy. Each member of a designated
subset also has a private interval copy in all its neighbourhoods. Each copy
has the topology of the closed unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.SharedInterval

variable {K : Type}

/-- Original points and open copies of the unit interval. -/
inductive Space (D : Set K)
  /-- An original point. -/
  | old (x : K)
  /-- The index is `none` for the common interval and `some d` for the private one at `d`. -/
  | strip (i : Option D) (t : I)

open Space

variable {D : Set K}

instance : Nonempty (Space D) := ⟨strip none 0⟩

/-- Add the common interval and all the private intervals indexed by the set. -/
def E (D : Set K) (U : Set K) : Set (Space D) :=
  {z | match z with
    | old x => x ∈ U
    | strip none _ => True
    | strip (some d) _ => d.val ∈ U}

/-- Enlarging the trace enlarges its expansion. -/
theorem E_mono (D : Set K) : Monotone (E D) := by
  intro U V h
  rintro (x | ⟨(_ | d), t⟩) hx
  · exact h hx
  · exact trivial
  · exact h hx

variable [TopologicalSpace K]

instance : TopologicalSpace (Space D) where
  IsOpen W := IsOpen (old ⁻¹' W) ∧ (∀ i, IsOpen (strip i ⁻¹' W)) ∧
    (∀ x, old x ∈ W → ∀ t, strip none t ∈ W) ∧
    ∀ d : D, old d.val ∈ W → ∀ t, strip (some d) t ∈ W
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ, fun _ _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h g := ⟨h.1.inter g.1, fun i ↦ (h.2.1 i).inter (g.2.1 i),
    fun x hx t ↦ ⟨h.2.2.1 x hx.1 t, g.2.2.1 x hx.2 t⟩,
    fun d hd t ↦ ⟨h.2.2.2 d hd.1 t, g.2.2.2 d hd.2 t⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, fun i ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).2.1 i
    · rintro x ⟨U, hu, hx⟩ t
      exact ⟨U, hu, (h U hu).2.2.1 x hx t⟩
    · rintro d ⟨U, hu, hd⟩ t
      exact ⟨U, hu, (h U hu).2.2.2 d hd t⟩

/-- Expanding an open subset of the original space yields an open set. -/
theorem open_E (D : Set K) {U : Set K} (h : IsOpen U) : IsOpen (E D U) := by
  refine ⟨h, ?_, fun _ _ _ ↦ trivial, fun _ hx _ ↦ hx⟩
  rintro (_ | d)
  · exact isOpen_univ
  · by_cases hd : d.val ∈ U <;> simp [E, hd]

/-- An open set meeting the original space contains the expansion of its trace. -/
theorem subset_E {W : Set (Space D)} (h : IsOpen W) {x : K} (hx : old x ∈ W) :
    E D (old ⁻¹' W) ⊆ W := by
  rintro (y | ⟨(_ | d), t⟩) hy
  · exact hy
  · exact h.2.2.1 x hx t
  · exact h.2.2.2 d hy t

/-- Expansions of open neighbourhoods form a basis at an original point. -/
theorem basis_old (D : Set K) (x : K) :
    (𝓝 (old (D := D) x)).HasBasis (fun U : Set K ↦ IsOpen U ∧ x ∈ U) (E D) := by
  constructor
  intro W
  constructor
  · intro h
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
    exact ⟨old ⁻¹' V, ⟨ho.1, hx⟩, (subset_E ho hx).trans hv⟩
  · rintro ⟨U, ⟨hu, hx⟩, h⟩
    exact Filter.mem_of_superset ((open_E D hu).mem_nhds hx) h

/-- Every common interval point specialises to every original point. -/
theorem common (D : Set K) (t : I) (x : K) : strip (D := D) none t ⤳ old x :=
  specializes_iff_forall_open.mpr fun _ h hx ↦ h.2.2.1 x hx t

/-- Every private interval point specialises to its own original point. -/
theorem private_strip (d : D) (t : I) : strip (some d) t ⤳ old d.val :=
  specializes_iff_forall_open.mpr fun _ h hx ↦ h.2.2.2 d hx t

/-- The original space is a closed subspace. -/
theorem oldEmbedding (D : Set K) : IsClosedEmbedding (old (D := D)) := by
  have hi : Function.Injective (old (D := D)) := fun _ _ h ↦ old.inj h
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U hu
  apply isOpen_compl_iff.mp
  refine ⟨?_, ?_, fun _ _ _ ↦ ?_, fun _ _ _ ↦ ?_⟩
  · rw [preimage_compl, preimage_image_eq _ hi]
    exact hu.isOpen_compl
  · intro i
    rw [preimage_compl, show strip i ⁻¹' (old '' U : Set (Space D)) = ∅ by ext; simp]
    simp
  · simp
  · simp

/-- Each interval is an open subspace with its ordinary topology. -/
theorem stripEmbedding (i : Option D) : IsOpenEmbedding (strip i) := by
  have hi : Function.Injective (strip i) := fun _ _ h ↦ (strip.inj h).2
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.2.1 i) hi ?_
  intro U hu
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [show old ⁻¹' (strip i '' U) = ∅ by ext; simp]
    exact isOpen_empty
  · intro j
    by_cases h : i = j
    · subst j
      rwa [preimage_image_eq _ hi]
    · rw [show strip j ⁻¹' (strip i '' U) = ∅ by ext; simp [h]]
      exact isOpen_empty
  · simp
  · simp

/-- Original points and points in any single interval are distinguished
by their own topologies, and the open intervals distinguish the layers. -/
theorem t0 [T0Space K] (D : Set K) : T0Space (Space D) := by
  apply (t0Space_iff_inseparable _).mpr
  intro x y h
  have hmem (i : Option D) := inseparable_iff_forall_isOpen.mp h _
    (stripEmbedding i).isOpen_range
  rcases x with x | ⟨i, t⟩ <;> rcases y with y | ⟨j, u⟩
  · exact congrArg old ((oldEmbedding D).isInducing.inseparable_iff.mp h).eq
  · obtain ⟨_, he⟩ := (hmem j).mpr (mem_range_self u)
    cases he
  · obtain ⟨_, he⟩ := (hmem i).mp (mem_range_self t)
    cases he
  · obtain ⟨_, he⟩ := (hmem i).mp (mem_range_self t)
    have hij := (strip.inj he).1
    subst j
    exact congrArg (strip i) ((stripEmbedding i).isInducing.inseparable_iff.mp h).eq

private theorem strip_closure {i j : Option D} {t : I} {V : Set I}
    (h : strip j t ∈ closure (strip i '' V)) : i = j ∧ t ∈ closure V := by
  obtain ⟨_, ⟨s, rfl⟩, u, _, he⟩ := mem_closure_iff.mp h _
    (stripEmbedding j).isOpen_range (mem_range_self t)
  have hij := (strip.inj he).1
  subst j
  exact ⟨rfl, by rwa [(stripEmbedding i).isEmbedding.closure_eq_preimage_closure_image]⟩

private theorem shrink_strip {z : I} {i : Option D} {U : Set (Space D)}
    (hu : IsOpen U) (hz : strip i z ∈ U) :
    ∃ V, IsOpen V ∧ strip i z ∈ V ∧ interior (closure V) ⊆ U := by
  obtain ⟨s, hs⟩ := exists_ne z
  obtain ⟨V, ⟨hv, ho⟩, hsub⟩ := (hasBasis_opens_closure z).mem_iff.mp
    (((hu.2.1 i).inter (isOpen_compl_singleton (x := s))).mem_nhds ⟨hz, hs.symm⟩)
  refine ⟨_, (stripEmbedding i).isOpenMap _ ho, mem_image_of_mem _ hv, ?_⟩
  rintro (x | ⟨j, t⟩) hx
  · have h := (common D s x).mem_open isOpen_interior hx
    exact ((hsub (strip_closure (interior_subset h)).2).2 rfl).elim
  · obtain ⟨he, ht⟩ := strip_closure (interior_subset hx)
    subst j
    exact (hsub ht).1

private theorem private_closure {d : D} {t : I} {V : Set K}
    (h : strip (some d) t ∈ closure (E D V)) : d.val ∈ V := by
  obtain ⟨_, ⟨_, rfl⟩, hv⟩ := mem_closure_iff.mp h _
    (stripEmbedding (some d)).isOpen_range (mem_range_self t)
  exact hv

private theorem semiregular_of_trace (D : Set K)
    (h : ∀ U : Set K, IsOpen U → ∀ x ∈ U, ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧
      ∀ W : Set K, IsOpen W → W ∩ D ⊆ V → W ⊆ U) : SemiregularSpace (Space D) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ hr ↦ hr.isOpen) ?_)
  intro z U hz hu
  have small : ∃ V, IsOpen V ∧ z ∈ V ∧ interior (closure V) ⊆ U := by
    cases z with
    | strip i t => exact shrink_strip hu hz
    | old x =>
      obtain ⟨V, hv, ho, hx, htest⟩ := h _ hu.1 x hz
      refine ⟨E D V, open_E D ho, hx, ?_⟩
      apply Subset.trans _ (subset_E hu hz)
      rintro (y | ⟨(_ | d), t⟩) hy
      · have hw : IsOpen (interior (closure (E D V))) := isOpen_interior
        refine htest _ hw.1 ?_ hy
        rintro a ⟨ha, hd⟩
        exact private_closure (interior_subset (hw.2.2.2 ⟨a, hd⟩ ha 0))
      · exact trivial
      · exact hv (private_closure (interior_subset hy))
  obtain ⟨V, hv, hx, hs⟩ := small
  exact ⟨_, isRegularOpen_interior_closure V, interior_maximal subset_closure hv hx, hs⟩

/-- If every original point has a private interval then each open expansion
is regular open, regardless of the topology of the original space. -/
theorem semiregular_univ (K : Type) [TopologicalSpace K] :
    SemiregularSpace (Space (univ : Set K)) := by
  apply semiregular_of_trace
  exact fun U hu x hx ↦ ⟨U, Subset.rfl, hu, hx, fun _ _ hw _ hy ↦ hw ⟨hy, trivial⟩⟩

/-- A dense family of private intervals suffices over a regular base. -/
theorem semiregular [RegularSpace K] (hd : Dense D) : SemiregularSpace (Space D) := by
  apply semiregular_of_trace
  intro U hu x hx
  obtain ⟨V, ⟨hv, ho⟩, hsub⟩ := (hasBasis_opens_closure x).mem_iff.mp (hu.mem_nhds hx)
  refine ⟨V, subset_closure.trans hsub, ho, hv, ?_⟩
  intro W hw hwd y hy
  apply hsub
  apply mem_closure_iff.mpr
  intro A ha hya
  obtain ⟨a, ⟨haw, haa⟩, had⟩ := hd.inter_open_nonempty _ (hw.inter ha) ⟨y, hy, hya⟩
  exact ⟨a, haa, hwd ⟨haw, had⟩⟩

end TopologyByExample.SharedInterval
