/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProductCoordinates
import TopologyByExample.Theorems.Consolidated.TbeOp0381

/-!
# Projection fibres meeting prescribed open sets densely

In a power of a second-countable space, each countable coordinate set
can be enlarged so that each of a list of open sets for the resulting
coordinates meets every projection fibre densely or misses it entirely.
Use countable closure under finite tests on the retained coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ProductCoordinates

variable {J X : Type*}

/-- A finite prescription avoiding D which, together with the condition
V on the coordinates in s, guarantees membership in W. -/
private def witness (W : Set (J → X)) (s : Finset J) (V : Set (s → X)) (D : Set J) : Prop :=
  ∃ (t : Finset J) (x : J → X), Disjoint (t : Set J) D ∧
    ∀ z, project s z ∈ V → EqOn z x t → z ∈ W

private theorem choose_test (W : Set (J → X)) (s : Finset J) (V : Set (s → X)) :
    ∃ D : Set J, D.Countable ∧
      (witness W s V D → ∀ C : Set J, C.Countable → witness W s V C) := by
  by_cases h : ∀ C : Set J, C.Countable → witness W s V C
  · exact ⟨∅, countable_empty, fun _ ↦ h⟩
  push Not at h
  obtain ⟨C, hc, h⟩ := h
  exact ⟨C, hc, fun hw ↦ (h hw).elim⟩

variable [TopologicalSpace X] [SecondCountableTopology X]

private theorem witness_of_open {W : Set (J → X)} (ho : IsOpen W)
    {x : J → X} (hx : x ∈ W) {M : Set J} {i : J} (hi : i ∈ M) :
    ∃ s : Finset J, i ∈ s ∧ (s : Set J) ⊆ M ∧ ∃ V ∈ countableBasis (s → X),
      project s x ∈ V ∧ witness W s V M := by
  classical
  obtain ⟨t, A, ha, ht⟩ := isOpen_pi_iff.mp ho x hx
  let s := insert i (t.filter (· ∈ M))
  let U := {j : s | j.val ∈ t}.pi (fun j ↦ A j.val)
  have hu : IsOpen U :=
    isOpen_set_pi (toFinite _) fun j hj ↦ (ha j.val hj).1
  have hxu : project s x ∈ U := fun j hj ↦ (ha j.val hj).2
  obtain ⟨V, hv, hxv, hsub⟩ := (isBasis_countableBasis _).exists_subset_of_mem_open hxu hu
  refine ⟨s, Finset.mem_insert_self .., ?_, V, hv, hxv, t.filter (· ∉ M), x,
    disjoint_left.mpr (fun _ h ↦ (Finset.mem_filter.mp h).2), ?_⟩
  · intro j hj
    rcases Finset.mem_insert.mp hj with rfl | h
    · exact hi
    exact (Finset.mem_filter.mp h).2
  intro z hz he
  apply ht
  intro j hj
  by_cases h : j ∈ M
  · have hs : j ∈ s := Finset.mem_insert_of_mem (Finset.mem_filter.mpr ⟨hj, h⟩)
    exact hsub hz ⟨j, hs⟩ hj
  rw [he (show j ∈ t.filter (· ∉ M) from Finset.mem_filter.mpr ⟨hj, h⟩)]
  exact (ha j hj).2

omit [SecondCountableTopology X] in
private theorem dense_of_witness {W : Set (J → X)} {M : Set J} (hm : M.Countable)
    {x : J → X} {s : Finset J} (hs : (s : Set J) ⊆ M) {V : Set (s → X)}
    (hx : project s x ∈ V) (hw : ∀ C : Set J, C.Countable → witness W s V C) :
    Dense (replace M (project M x) ⁻¹' W) := by
  classical
  apply dense_iff_inter_open.mpr
  intro U hu hne
  obtain ⟨z, hz⟩ := hne
  obtain ⟨t, A, ha, ht⟩ := isOpen_pi_iff.mp hu z hz
  obtain ⟨r, y, hd, hr⟩ := hw _ (hm.union t.finite_toSet.countable)
  let w := (r : Set J).piecewise y z
  refine ⟨w, ht ?_, hr _ ?_ ?_⟩
  · intro j hj
    have hn : j ∉ (r : Set J) := fun h ↦ disjoint_left.mp hd h (.inr hj)
    simpa only [w, piecewise_eq_of_notMem _ _ _ hn] using (ha j hj).2
  · have he : project s (replace M (project M x) w) = project s x :=
      funext fun j ↦ replace_of_mem (hs j.property)
    rwa [he]
  · intro j hj
    have hn : j ∉ M := fun h ↦ disjoint_left.mp hd hj (.inl h)
    rw [replace_of_notMem hn]
    exact piecewise_eq_of_mem _ _ _ hj

private theorem choose_operator (W : J → ℕ → Set (J → X)) (n : ℕ) (s : Finset J) :
    ∃ D : Set J, D.Countable ∧ ∀ i ∈ s, ∀ V ∈ countableBasis (s → X),
      witness (W i n) s V D → ∀ C : Set J, C.Countable → witness (W i n) s V C := by
  choose d hd h using fun i : s ↦ fun V : countableBasis (s → X) ↦
    choose_test (W i.val n) s V.val
  refine ⟨⋃ i, ⋃ V, d i V, countable_iUnion fun i ↦ countable_iUnion (hd i), ?_⟩
  rintro i hi V hv ⟨t, x, ht, hw⟩
  exact h ⟨i, hi⟩ ⟨V, hv⟩ ⟨t, x, ht.mono_right
    (fun _ hj ↦ mem_iUnion.mpr ⟨⟨i, hi⟩, mem_iUnion.mpr ⟨⟨V, hv⟩, hj⟩⟩), hw⟩

/-- Enlarge a countable selection of coordinates. For each prescribed open set
indexed by one of the resulting coordinates, fixing the resulting coordinates
of any of its points leaves a dense set of choices in the other coordinates. -/
theorem exists_dense_sections (W : J → ℕ → Set (J → X)) (ho : ∀ i n, IsOpen (W i n))
    {S : Set J} (hS : S.Countable) :
    ∃ M : Set J, S ⊆ M ∧ M.Countable ∧ ∀ i ∈ M, ∀ n, ∀ x ∈ W i n,
      Dense (replace M (project M x) ⁻¹' W i n) := by
  choose op hc hp using choose_operator W
  obtain ⟨M, hs, hm, h⟩ := ScreenableDowker.exists_countable_closed op hc hS
  refine ⟨M, hs, hm, fun i hi n x hx ↦ ?_⟩
  obtain ⟨s, hi', hsub, V, hv, hxv, t, y, ht, hy⟩ :=
    witness_of_open (ho i n) hx hi
  exact dense_of_witness hm hsub hxv
    (hp n s i hi' V hv ⟨t, y, ht.mono_right (h n s hsub), hy⟩)

end TopologyByExample.ProductCoordinates
