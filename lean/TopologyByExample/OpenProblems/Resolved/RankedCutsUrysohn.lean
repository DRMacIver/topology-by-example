/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Connected.Basic
public import TopologyByExample.Theorems.DispersionPoint
import all TopologyByExample.Theorems.SparseTwin004
import TopologyByExample.Theorems.Consolidated.GeneralLayer020

/-!
# The ranked-cut filter space is Urysohn

The ranked cuts answering TBE-OP-0622 already give disjoint closed neighbourhoods. Separate two
points by a cut. Its omitted boundary misses a point of every member of the filter, so it is not
in the filter, and a second cut separates the same points without omitting any point of that
boundary. The corresponding sides of the two cuts intersect in neighbourhoods with disjoint
closures. The filter is free as well.

If the nondegenerate connected subsets of a Hausdorff space are the members of a filter, they are
all dense, so the filter is not an ultrafilter.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.FilterCuts

variable {I X : Type}

/-- Two cuts separate `x` from `y` by closed neighbourhoods if no point is on both boundaries. -/
private theorem disjoint_closures [TopologicalSpace X] {c : I → X → Option Bool}
    (side : ∀ i b, IsOpen {x | c i x = some b}) {i j : I}
    (h : ∀ z, c i z = none → (c j z).isSome) :
    Disjoint (closure ({z | c i z = some false} ∩ {z | c j z = some false}))
      (closure ({z | c i z = some true} ∩ {z | c j z = some true})) := by
  have avoid (k : I) (b : Bool) : closure {z | c k z = some b} ⊆ {z | c k z = some !b}ᶜ :=
    closure_minimal (fun z hz hw ↦ by simp_all) (side k _).isClosed_compl
  refine Set.disjoint_left.mpr fun z hz hw ↦ ?_
  have hi₀ := avoid i false (closure_mono inter_subset_left hz)
  have hj₀ := avoid j false (closure_mono inter_subset_right hz)
  have hi₁ := avoid i true (closure_mono inter_subset_left hw)
  have hj₁ := avoid j true (closure_mono inter_subset_right hw)
  have none_of {k : I} (h₀ : z ∈ {z | c k z = some !false}ᶜ)
      (h₁ : z ∈ {z | c k z = some !true}ᶜ) : c k z = none := by
    cases e : c k z with
    | none => rfl
    | some b => cases b <;> simp_all
  have := h z (none_of hi₀ hi₁)
  rw [none_of hj₀ hj₁] at this
  exact Bool.false_ne_true this

/-- Under the hypotheses of `topology_of_cuts` the space is Urysohn and the filter is free. -/
public theorem urysohn_topology_of_cuts (c : I → X → Option Bool) (r : I → ℕ) (F : Filter X)
    (large : ∀ S ∈ F, Set.Nontrivial S)
    (realize : ∀ S ∈ F, ∀ (K : Finset I) (v : I → Bool),
      ∃ x ∈ S, ∀ t ∈ K, c t x = some (v t))
    (skip : ∀ S ∈ F, ∀ (i : I) (K : Finset I) (v : I → Bool),
      i ∉ K → (∀ t ∈ K, r i ≤ r t) → ∃ x ∈ S, c i x = none ∧ ∀ t ∈ K, c t x = some (v t))
    (sep : ∀ S ∉ F, ∀ x y, x ≠ y →
      ∃ i, c i x = some false ∧ c i y = some true ∧ ∀ z ∈ S, (c i z).isSome) :
    ∃ _ : TopologicalSpace X, T25Space X ∧
      ∀ S : Set X, S ∈ F ↔ IsConnected S ∧ S.Nontrivial := by
  let := cutTopology c
  have disj (i : I) : Disjoint {x | c i x = some false} {x | c i x = some true} :=
    Set.disjoint_left.mpr fun x hx hy ↦ by simp_all
  refine ⟨cutTopology c, ⟨fun x y hxy ↦ ?_⟩, fun S ↦ ⟨fun hs ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨i, hx, hy, -⟩ := sep ∅ (fun h ↦ (large _ h).nonempty.ne_empty rfl) x y hxy
    have hb : {z | c i z = none} ∉ F := fun h ↦ by
      obtain ⟨z, hz, hv⟩ := realize _ h {i} (fun _ ↦ false)
      have := hv i (Finset.mem_singleton_self i)
      simp_all
    obtain ⟨j, hx', hy', hj⟩ := sep _ hb x y hxy
    rw [Filter.disjoint_iff]
    exact ⟨_, mem_lift' (((side_open c i _).inter (side_open c j _)).mem_nhds ⟨hx, hx'⟩),
      _, mem_lift' (((side_open c i _).inter (side_open c j _)).mem_nhds ⟨hy, hy'⟩),
      disjoint_closures (side_open c) hj⟩
  · exact ⟨⟨(large S hs).nonempty, preconnected r (realize S hs) (skip S hs)⟩, large S hs⟩
  · by_contra hs
    obtain ⟨x, hx, y, hy, hxy⟩ := h.2
    obtain ⟨i, hix, hiy, cover⟩ := sep S hs x y hxy
    have sub : S ⊆ {z | c i z = some false} ∪ {z | c i z = some true} := fun z hz ↦ by
      obtain ⟨b, hb⟩ := Option.isSome_iff_exists.mp (cover z hz)
      cases b
      · exact .inl hb
      · exact .inr hb
    obtain ⟨z, -, hz, hw⟩ := h.1.2 _ _ (side_open c i false) (side_open c i true) sub
      ⟨x, hx, hix⟩ ⟨y, hy, hiy⟩
    exact Set.disjoint_left.mp (disj i) hz hw

/-- The filter of a family of ranked cuts contains the complement of every point. -/
private theorem compl_singleton_mem [Nontrivial X] {c : I → X → Option Bool} {r : I → ℕ}
    {F : Filter X}
    (skip : ∀ S ∈ F, ∀ (i : I) (K : Finset I) (v : I → Bool),
      i ∉ K → (∀ t ∈ K, r i ≤ r t) → ∃ x ∈ S, c i x = none ∧ ∀ t ∈ K, c t x = some (v t))
    (sep : ∀ S ∉ F, ∀ x y, x ≠ y →
      ∃ i, c i x = some false ∧ c i y = some true ∧ ∀ z ∈ S, (c i z).isSome) (x : X) :
    {x}ᶜ ∈ F := by
  by_contra h
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨i, hi, -, si⟩ := sep _ h a b hab
  obtain ⟨j, -, hj, sj⟩ := sep _ h b a hab.symm
  have hij : i ≠ j := by
    rintro rfl
    simp_all
  -- A boundary point of either cut is `x`, whatever side of the other cut is prescribed.
  have clash {i j : I} (hij : i ≠ j) (hr : r i ≤ r j)
      (si : ∀ z ∈ ({x}ᶜ : Set X), (c i z).isSome) : False := by
    have at_x (b : Bool) : c j x = some b := by
      obtain ⟨z, -, hz, hv⟩ := skip univ univ_mem i {j} (fun _ ↦ b)
        (by simpa using hij) (by simpa using hr)
      have : z = x := by
        by_contra hn
        have := si z hn
        simp_all
      exact this ▸ hv j (Finset.mem_singleton_self j)
    exact Bool.false_ne_true (Option.some.inj ((at_x false).symm.trans (at_x true)))
  rcases le_total (r i) (r j) with hr | hr
  · exact clash hij hr si
  · exact clash hij.symm hr sj

/-- A Urysohn topology on the countable plane whose nondegenerate connected sets are the members
of a proper free filter. -/
public theorem exists_urysohn_filter :
    ∃ (F : Filter (ℕ × ℕ)) (_ : TopologicalSpace (ℕ × ℕ)),
      F.NeBot ∧ F ≤ cofinite ∧ T25Space (ℕ × ℕ) ∧
        ∀ S : Set (ℕ × ℕ), S ∈ F ↔ IsConnected S ∧ S.Nontrivial := by
  obtain ⟨I, c, r, F, large, realize, skip, sep⟩ := exists_cuts
  obtain ⟨t, ht, sets⟩ := urysohn_topology_of_cuts c r F large realize skip sep
  refine ⟨F, t, ⟨fun h ↦ ?_⟩, le_cofinite_iff_compl_singleton_mem.mpr
    (compl_singleton_mem skip sep), ht, sets⟩
  exact (large ∅ (h ▸ mem_bot)).nonempty.ne_empty rfl

/-- If the nondegenerate connected subsets of a T₁ space form a filter, each of them is dense.
A point outside the closure of such a set would be isolated after being added to it. -/
public theorem dense_of_mem_connected_filter {X : Type*} [TopologicalSpace X] [T1Space X]
    {F : Filter X} (sets : ∀ S : Set X, S ∈ F ↔ IsConnected S ∧ S.Nontrivial) {S : Set X}
    (hS : S ∈ F) : Dense S := by
  intro v
  by_contra hv
  have hvS : v ∉ S := fun h ↦ hv (subset_closure h)
  obtain ⟨s, hs⟩ := ((sets S).mp hS).1.nonempty
  have hT := ((sets _).mp (mem_of_superset hS (subset_insert v S))).1.isPreconnected
  obtain ⟨z, hzT, hz, hzv⟩ := hT (closure S)ᶜ {v}ᶜ isClosed_closure.isOpen_compl
    isOpen_compl_singleton
    (fun z hz ↦ hz.elim (fun h ↦ .inl (h ▸ hv)) fun h ↦ .inr fun e ↦ hvS (e ▸ h))
    ⟨v, mem_insert _ _, hv⟩ ⟨s, mem_insert_of_mem _ hs, fun e ↦ hvS (e ▸ hs)⟩
  exact hzT.elim hzv fun h ↦ hz (subset_closure h)

/-- The nondegenerate connected subsets of a Hausdorff space with at least two points are not the
members of an ultrafilter. -/
public theorem not_ultrafilter_connected {X : Type*} [TopologicalSpace X] [T2Space X]
    [Nontrivial X] (F : Ultrafilter X) :
    ¬ ∀ S : Set X, S ∈ F ↔ IsConnected S ∧ S.Nontrivial := by
  intro sets
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation hxy
  rcases F.mem_or_compl_mem U with h | h
  · obtain ⟨z, hz, hw⟩ := (dense_of_mem_connected_filter (F := F) sets h).exists_mem_open hV ⟨y, hy⟩
    exact Set.disjoint_left.mp hd hz hw
  · obtain ⟨z, hz, hw⟩ := (dense_of_mem_connected_filter (F := F) sets h).exists_mem_open hU ⟨x, hx⟩
    exact hz hw

/-- A connected space whose nondegenerate connected subsets are the members of a filter is
biconnected. -/
public theorem biconnectedSpace_of_connected_filter {X : Type*} [TopologicalSpace X]
    [ConnectedSpace X] {F : Filter X} (sets : ∀ S : Set X, S ∈ F ↔ IsConnected S ∧ S.Nontrivial) :
    BiconnectedSpace X where
  partition_subsingleton A B hA hB hd _ := by
    by_contra! h
    have ha := h.1
    have hb := h.2
    have := (sets _).mp (inter_mem ((sets A).mpr ⟨⟨ha.nonempty, hA⟩, ha⟩)
      ((sets B).mpr ⟨⟨hb.nonempty, hB⟩, hb⟩))
    exact this.2.nonempty.ne_empty hd.inter_eq

/-- If the filter is free, deleting a finite set leaves a nondegenerate connected set. -/
public theorem compl_finite_of_connected_filter {X : Type*} [TopologicalSpace X]
    {F : Filter X} (sets : ∀ S : Set X, S ∈ F ↔ IsConnected S ∧ S.Nontrivial)
    (free : ⋂₀ F.sets = ∅) {E : Set X} (hE : E.Finite) :
    IsConnected Eᶜ ∧ Eᶜ.Nontrivial := by
  refine (sets _).mp (le_cofinite_iff_compl_singleton_mem.mpr (fun x ↦ ?_) hE.compl_mem_cofinite)
  have hx : x ∉ ⋂₀ F.sets := by simp [free]
  obtain ⟨S, hS, hn⟩ : ∃ S ∈ F, x ∉ S := by simpa using hx
  exact mem_of_superset hS fun y hy e ↦ hn (e ▸ hy)

end TopologyByExample.FilterCuts
