/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Basic
public import Mathlib.Topology.Clopen
public import Mathlib.Data.Finset.Max

/-!
# A topology from two families of binary coordinates

All coordinates of the first family are active. The set of active coordinates of
the second family is a parameter, so we can enlarge it one stage at a time.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.ClopenRefinement

variable {I J X : Type*} (a : I → X → Bool) (f : J → X → Bool)

/-- The cylinder determined by two finite sets of coordinates and their prescribed values. -/
def cylinder (F : Finset I) (G : Finset J) (p : I → Bool) (q : J → Bool) : Set X :=
  {y | (∀ i ∈ F, a i y = p i) ∧ (∀ j ∈ G, f j y = q j)}

/-- The cylinder at a point. -/
def basic (F : Finset I) (G : Finset J) (x : X) : Set X :=
  cylinder a f F G (fun i ↦ a i x) (fun j ↦ f j x)

/-- The prescribed point always belongs to its cylinder. -/
theorem mem_basic (F : Finset I) (G : Finset J) (x : X) :
    x ∈ basic a f F G x :=
  ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩

open scoped Classical in
/-- The topology of finite prescriptions, with only the stages in `L` active. -/
@[instance_reducible] def stage (L : Set J) : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ (F : Finset I) (G : Finset J), ↑G ⊆ L ∧ basic a f F G x ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨∅, ∅, by rw [Finset.coe_empty]; exact empty_subset _, subset_univ _⟩
  isOpen_inter := by
    intro U V hu hv x hx
    obtain ⟨F, G, hg, hs⟩ := hu x hx.1
    obtain ⟨F', G', hg', hs'⟩ := hv x hx.2
    refine ⟨F ∪ F', G ∪ G', ?_, fun y hy ↦ ⟨hs ?_, hs' ?_⟩⟩
    · rw [Finset.coe_union]
      exact union_subset hg hg'
    · exact ⟨fun _ hi ↦ hy.1 _ (Finset.mem_union_left _ hi),
        fun _ hi ↦ hy.2 _ (Finset.mem_union_left _ hi)⟩
    · exact ⟨fun _ hi ↦ hy.1 _ (Finset.mem_union_right _ hi),
        fun _ hi ↦ hy.2 _ (Finset.mem_union_right _ hi)⟩
  isOpen_sUnion := by
    intro S hs x hx
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp hx
    obtain ⟨F, G, hg, h⟩ := hs V hv x hx
    exact ⟨F, G, hg, h.trans (subset_sUnion_of_mem hv)⟩

variable {a f} {L M : Set J} {U : Set X}

/-- An open neighborhood contains a cylinder using only active coordinates. -/
theorem exists_basic (h : IsOpen[stage a f L] U) {x : X} (hx : x ∈ U) :
    ∃ (F : Finset I) (G : Finset J), ↑G ⊆ L ∧ basic a f F G x ⊆ U :=
  h x hx

/-- Every active cylinder is open. -/
theorem basic_open (a : I → X → Bool) (f : J → X → Bool)
    (F : Finset I) {G : Finset J} (hg : ↑G ⊆ L) (x : X) :
    IsOpen[stage a f L] (basic a f F G x) := by
  intro y hy
  exact ⟨F, G, hg, fun _ hz ↦ ⟨fun _ hi ↦ (hz.1 _ hi).trans (hy.1 _ hi),
    fun _ hi ↦ (hz.2 _ hi).trans (hy.2 _ hi)⟩⟩

/-- The basic topology can only get finer when coordinates are activated. -/
theorem stage_mono (h : L ⊆ M) (ho : IsOpen[stage a f L] U) : IsOpen[stage a f M] U := by
  intro x hx
  obtain ⟨F, G, hg, hs⟩ := exists_basic ho hx
  exact ⟨F, G, hg.trans h, hs⟩

/-- Only the values on active coordinates affect a stage. -/
theorem stage_congr (a : I → X → Bool) {g : J → X → Bool} (he : EqOn f g L) :
    stage a f L = stage a g L := by
  have eq_basic (F : Finset I) (G : Finset J) (hg : ↑G ⊆ L) (x : X) :
      basic a f F G x = basic a g F G x := by
    ext y
    exact and_congr_right fun _ ↦ forall_congr' fun j ↦ forall_congr' fun hj ↦ by
      change f j y = f j x ↔ g j y = g j x
      rw [he (hg hj)]
  apply TopologicalSpace.ext
  funext U
  apply propext
  constructor <;> intro ho x hx
  · obtain ⟨F, G, hg, hs⟩ := exists_basic ho hx
    exact ⟨F, G, hg, (eq_basic F G hg x) ▸ hs⟩
  · obtain ⟨F, G, hg, hs⟩ := exists_basic ho hx
    exact ⟨F, G, hg, (eq_basic F G hg x).symm ▸ hs⟩

/-- Prescribing an initial coordinate gives an open set at every stage. -/
theorem initial_open (a : I → X → Bool) (f : J → X → Bool) (L : Set J) (i : I) (b : Bool) :
    IsOpen[stage a f L] {x | a i x = b} := by
  intro x hx
  exact ⟨{i}, ∅, by rw [Finset.coe_empty]; exact empty_subset _,
    fun _ hy ↦ (hy.1 i (Finset.mem_singleton_self _)).trans hx⟩

/-- Once activated, a stage coordinate splits the space into clopen fibers. -/
theorem activated_clopen (a : I → X → Bool) (f : J → X → Bool) {j : J} (hj : j ∈ L) :
    @IsClopen X (stage a f L) {x | f j x = true} := by
  let := stage a f L
  have ho (b : Bool) : IsOpen {x | f j x = b} := by
    intro x hx
    exact ⟨∅, {j}, by simpa only [Finset.coe_singleton, singleton_subset_iff] using hj,
      fun _ hy ↦ (hy.2 j (Finset.mem_singleton_self _)).trans hx⟩
  refine ⟨isOpen_compl_iff.mp ?_, ho _⟩
  simpa only [compl_ofPred, Bool.not_eq_true] using ho false

/-- Every nonempty open set contains a cylinder in the *original* binary coordinates.
Only active coordinates may be prescribed. -/
def Refines (a : I → X → Bool) (t f : J → X → Bool) (L : Set J) : Prop :=
  ∀ U, IsOpen[stage a f L] U → U.Nonempty →
    ∃ (F : Finset I) (G : Finset J) (p : I → Bool) (q : J → Bool),
      ↑G ⊆ L ∧ cylinder a t F G p q ⊆ U

end TopologyByExample.ClopenRefinement
