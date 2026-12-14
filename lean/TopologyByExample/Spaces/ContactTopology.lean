/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactGraph
public import Mathlib.Topology.Separation.Hausdorff

/-!
# A Hausdorff topology realizing the contact graph

At finitely many translates we may require that the colours of a nearby vertex
be contained in those of the given vertex. For two vertices in contact, the
union of their states at every translate is legal. Realizing finitely many of
these unions on a leaf gives a point in the closures of both neighbourhoods.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.Spaces.ContactGraph.Paint

open Incidence (Model)

variable {M : Model} {A : Type} (P : Paint M A)

/-- A basic neighbourhood compares the colours at a finite set of translates. -/
def basic (x : V M A) (T : Set M.G) : Set (V M A) :=
  {y | ∀ t ∈ T, P.c (shift t y) ⊆ P.c (shift t x)}

/-- The topology of finite shift tests. -/
@[instance_reducible] def topology : TopologicalSpace (V M A) where
  IsOpen U := ∀ x ∈ U, ∃ T : Set M.G, T.Finite ∧ P.basic x T ⊆ U
  isOpen_univ _ _ := ⟨∅, finite_empty, subset_univ _⟩
  isOpen_inter _ _ hU hW x hx := by
    obtain ⟨T, hT, h⟩ := hU x hx.1
    obtain ⟨S, hS, k⟩ := hW x hx.2
    exact ⟨T ∪ S, hT.union hS, fun _ hy ↦
      ⟨h (fun t ht ↦ hy t (Or.inl ht)), k (fun t ht ↦ hy t (Or.inr ht))⟩⟩
  isOpen_sUnion _ hs x hx := by
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hx
    obtain ⟨T, hT, h⟩ := hs U hU x hu
    exact ⟨T, hT, h.trans (subset_sUnion_of_mem hU)⟩

/-- An open set contains a finite basic neighbourhood of each of its points. -/
theorem isOpen_iff {U : Set (V M A)} :
    @IsOpen _ P.topology U ↔ ∀ x ∈ U, ∃ T : Set M.G, T.Finite ∧ P.basic x T ⊆ U :=
  Iff.rfl

/-- Finite basic neighbourhoods are open by transitivity of inclusion of states. -/
theorem isOpen_basic (x : V M A) {T : Set M.G} (hT : T.Finite) :
    @IsOpen _ P.topology (P.basic x T) :=
  P.isOpen_iff.mpr fun _ hy ↦ ⟨T, hT, fun _ hz t ht ↦ (hz t ht).trans (hy t ht)⟩

/-- Each test on a single translate is open. -/
theorem isOpen_test (t : M.G) (s : Set (Fin 4)) :
    @IsOpen _ P.topology {x | P.c (shift t x) ⊆ s} := by
  refine P.isOpen_iff.mpr fun _ hx ↦ ⟨{t}, finite_singleton _, fun _ hy ↦ ?_⟩
  exact (hy t (mem_singleton _)).trans hx

/-- The open test for the marker colour. -/
theorem isOpen_marker : @IsOpen _ P.topology {x | P.c x ⊆ {3}} := by
  simpa only [shift_one] using P.isOpen_test 1 {3}

/-- Disjoint states at one translate separate two vertices. -/
theorem t2 : @T2Space (V M A) P.topology := by
  let := P.topology
  constructor
  intro x y hxy
  obtain ⟨t, ht⟩ := P.sep x y hxy
  refine ⟨_, _, P.isOpen_test t (P.c (shift t x)), P.isOpen_test t (P.c (shift t y)),
    Subset.rfl, Subset.rfl, Set.disjoint_left.mpr ?_⟩
  intro z hx hy
  obtain ⟨i, hi⟩ := (P.valid.legal (shift t z)).1
  exact Set.disjoint_left.mp ht (hx hi) (hy hi)

/-- Pulling back a basic neighbourhood multiplies its indices on the right. -/
theorem continuous_shift (g : M.G) :
    letI := P.topology
    Continuous (shift g : V M A → V M A) := by
  let := P.topology
  refine continuous_def.mpr fun U hU ↦ P.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨T, hT, h⟩ := P.isOpen_iff.mp hU (shift g x) hx
  refine ⟨(fun t ↦ t * g) '' T, hT.image _, fun y hy ↦ @h (shift g y) ?_⟩
  intro t ht
  rw [← shift_mul, ← shift_mul]
  exact hy (t * g) ⟨t, ht, rfl⟩

/-- Left translation is a homeomorphism. -/
def shiftHomeomorph (g : M.G) :
    @Homeomorph (V M A) (V M A) P.topology P.topology := by
  let := P.topology
  exact {
    toFun := shift g
    invFun := shift g⁻¹
    left_inv x := by rw [← shift_mul, inv_mul_cancel, shift_one]
    right_inv x := by rw [← shift_mul, mul_inv_cancel, shift_one]
    continuous_toFun := P.continuous_shift g
    continuous_invFun := P.continuous_shift g⁻¹ }

/-- Translation preserves open sets. -/
theorem isOpenMap_shift (g : M.G) :
    letI := P.topology
    IsOpenMap (shift g : V M A → V M A) :=
  by
    let := P.topology
    exact (P.shiftHomeomorph g).isOpenMap

/-- A limit of vertices passing a singleton test retains that colour. -/
private theorem mem_of_mem_closure_test (t : M.G) (i : Fin 4) {z : V M A}
    (hz : z ∈ @closure _ P.topology {w | P.c (shift t w) ⊆ {i}}) :
    i ∈ P.c (shift t z) := by
  let := P.topology
  by_contra hn
  have hz' : P.c (shift t z) ⊆ {i}ᶜ := by
    intro j hj hji
    exact hn ((mem_singleton_iff.mp hji) ▸ hj)
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hz _ (P.isOpen_test t {i}ᶜ) hz'
  obtain ⟨j, hj⟩ := (P.valid.legal (shift t w)).1
  exact hw hj (hw' hj)

/-- If the states at a vertex contain the specified states of a basic neighbourhood,
then any further finite requirements at the vertex can be met inside that neighbourhood. -/
private theorem mem_closure_basic {x z : V M A} {T : Set M.G} (hT : T.Finite)
    (h : ∀ t ∈ T, P.c (shift t x) ⊆ P.c (shift t z)) :
    z ∈ @closure _ P.topology (P.basic x T) := by
  classical
  let := P.topology
  refine mem_closure_iff.mpr fun U hU hz ↦ ?_
  obtain ⟨S, hS, k⟩ := P.isOpen_iff.mp hU z hz
  let d := fun t : M.G ↦ P.c (shift t (if t ∈ T then x else z))
  obtain ⟨b, hb⟩ := P.rich (T ∪ S) (hT.union hS) d fun _ _ ↦ P.valid.legal _
  have hb' (t : M.G) (ht : t ∈ T ∪ S) : P.c (shift t (.leaf b)) = d t := hb t ht
  refine ⟨.leaf b, k ?_, ?_⟩
  · intro t ht
    rw [hb' t (Or.inr ht)]
    by_cases ht' : t ∈ T
    · simpa only [d, ht', ↓reduceIte] using h t ht'
    · simp [d, ht']
  · intro t ht
    rw [hb' t (Or.inl ht)]
    simp [d, ht]

/-- At vertices in contact even the union of the two full states is legal. -/
private theorem legal_union {x y : V M A} (h : Touch x y) : Legal (P.c x ∪ P.c y) := by
  refine ⟨(P.valid.legal x).1.mono subset_union_left, ?_⟩
  rintro ⟨hx | hy, hx' | hy'⟩
  · exact (P.valid.legal x).2 ⟨hx, hx'⟩
  · exact P.valid.compatible x y h hx hy'
  · exact P.valid.compatible y x (ContactGraph.symm h) hy hx'
  · exact (P.valid.legal y).2 ⟨hy, hy'⟩

/-- The contact relation is determined by intersections of closures of neighbourhoods. -/
theorem touch_iff (x y : V M A) :
    letI := P.topology
    Touch x y ↔ ∀ U W : Set (V M A), IsOpen U → IsOpen W → x ∈ U → y ∈ W →
      (closure U ∩ closure W).Nonempty := by
  let := P.topology
  constructor
  · intro h U W hU hW hx hy
    obtain ⟨T, hT, hu⟩ := P.isOpen_iff.mp hU x hx
    obtain ⟨S, hS, hw⟩ := P.isOpen_iff.mp hW y hy
    let d := fun t : M.G ↦ P.c (shift t x) ∪ P.c (shift t y)
    obtain ⟨b, hb⟩ := P.rich (T ∪ S) (hT.union hS) d fun t _ ↦
      P.legal_union ((touch_shift t x y).mpr h)
    have hb' (t : M.G) (ht : t ∈ T ∪ S) : P.c (shift t (.leaf b)) = d t := hb t ht
    refine ⟨.leaf b, closure_mono hu (P.mem_closure_basic hT ?_),
      closure_mono hw (P.mem_closure_basic hS ?_)⟩
    · intro t ht
      rw [hb' t (Or.inl ht)]
      exact subset_union_left
    · intro t ht
      rw [hb' t (Or.inr ht)]
      exact subset_union_right
  · intro h
    by_contra hn
    obtain ⟨t, hx, hy⟩ := P.apart x y hn
    obtain ⟨z, hz, hz'⟩ := h _ _ (P.isOpen_test t {0}) (P.isOpen_test t {2})
      (by simp [hx]) (by simp [hy])
    exact (P.valid.legal (shift t z)).2
      ⟨P.mem_of_mem_closure_test t 0 hz, P.mem_of_mem_closure_test t 2 hz'⟩

end TopologyByExample.Spaces.ContactGraph.Paint
