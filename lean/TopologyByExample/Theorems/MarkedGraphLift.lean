/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedGraphRecognition

/-!
# Lifting isomorphisms of marked graphs

Each unsigned isomorphism lifts to a homeomorphism. The lift on an edge
is linear and its orientation on each loop may be chosen independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.MarkedGraph

open CWComplexes FinGraph MarkedCoarsening

variable {G H : FinGraph} {M : Set G.V} {N : Set H.V} {p : G.V ≃ H.V} {q : G.E ≃ H.E}

/-- A choice of which coordinates to reverse, compatible with the endpoints. -/
def Signed (p : G.V ≃ H.V) (q : G.E ≃ H.E) (s : G.E → Bool) : Prop :=
  ∀ e, if s e then
    p (G.src e) = H.tgt (q e) ∧ p (G.tgt e) = H.src (q e)
  else p (G.src e) = H.src (q e) ∧ p (G.tgt e) = H.tgt (q e)

/-- A compatible choice of signs, with freely specified orientations on loops. -/
theorem Matches.signs (h : Matches M N p q) (a : G.E → Bool) :
    ∃ s, Signed p q s ∧ ∀ e, G.src e = G.tgt e → s e = a e := by
  let s (e : G.E) := if G.src e = G.tgt e then a e else decide (p (G.src e) ≠ H.src (q e))
  refine ⟨s, fun e ↦ ?_, fun e he ↦ by simp [s, he]⟩
  have he := h.endpoints e
  simp only [s]
  have hp := p.injective
  by_cases hl : G.src e = G.tgt e
  · grind
  have hn := mt (@hp (G.src e) (G.tgt e)) hl
  grind

/-- Optionally reverse the open interval. -/
def orient (b : Bool) (r : Ioo (0 : ℝ) 1) : Ioo (0 : ℝ) 1 :=
  if b then ⟨1 - r.val, sub_pos.mpr r.property.2, sub_lt_self _ r.property.1⟩ else r

private theorem orient_twice (b : Bool) (r) : orient b (orient b r) = r := by
  cases b
  · rfl
  exact Subtype.ext (sub_sub_cancel 1 r.val)

/-- Piecewise linear map with prescribed vertex and edge maps and signs. -/
def linear (p : G.V ≃ H.V) (q : G.E ≃ H.E) (s : G.E → Bool) : G.Space → H.Space
  | .vtx v => .vtx (p v)
  | .edgePt e r => .edgePt (q e) (orient (s e) r)

/-- The piecewise linear map is a bijection even before imposing incidence. -/
def linearEquiv (p : G.V ≃ H.V) (q : G.E ≃ H.E) (s : G.E → Bool) :
    G.Space ≃ H.Space where
  toFun := linear p q s
  invFun := linear p.symm q.symm (s ∘ q.symm)
  left_inv x := by cases x <;> simp [linear, orient_twice]
  right_inv x := by cases x <;> simp [linear, orient_twice]

variable {s : G.E → Bool}

private theorem linear_edge (hs : Signed p q s) (e : G.E) :
    linear p q s ∘ G.edge e = if s e then H.edge (q e) ∘ unitInterval.symm else H.edge (q e) := by
  have he := hs e
  funext t
  simp only [comp_apply]
  split <;> rename_i hb
  · rw [ite_eq_left hb] at he
    rw [comp_apply]
    rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
    · rw [edge_zero, unitInterval.symm_zero, edge_one, linear, he.1]
    · rw [edge_one, unitInterval.symm_one, edge_zero, linear, he.2]
    rw [edge_of_mem_Ioo e h₀ h₁, edge_of_mem_Ioo (G := H) (q e) (t := unitInterval.symm t)
      (sub_pos.mpr h₁) (sub_lt_self 1 h₀), linear, hb]
    rfl
  rw [ite_eq_right hb] at he
  rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
  · rw [edge_zero, edge_zero, linear, he.1]
  · rw [edge_one, edge_one, linear, he.2]
  rw [edge_of_mem_Ioo e h₀ h₁, edge_of_mem_Ioo (q e) h₀ h₁, linear, orient, ite_eq_right hb]

/-- A compatible choice of signs makes the linear bijection a homeomorphism. -/
def linearHomeomorph (hs : Signed p q s) : G.Space ≃ₜ H.Space :=
  Continuous.homeoOfEquivCompactToT2 (f := linearEquiv p q s)
    ((FinGraph.continuous_iff (linear p q s)).mpr fun e ↦ by
      rw [linear_edge hs]
      split
      · exact (continuous_edge _).comp unitInterval.continuous_symm
      exact continuous_edge _)

/-- Lift a signed isomorphism to a homeomorphism between the marked graphs. -/
def lift (h : Matches M N p q) (hs : Signed p q s) : Realize G M ≃ₜ Realize H N :=
  coarsen (linearHomeomorph hs) fun x ↦ by
    rw [(closed_vertices G M).closure_eq, (closed_vertices H N).closure_eq]
    change linear p q s x ∈ vertices H N ↔ _
    cases x with
    | vtx v => exact (mem_vertices.trans (h.1 v)).trans mem_vertices.symm
    | edgePt e r =>
      constructor <;> rintro ⟨v, _, hv⟩ <;> cases hv

/-- A lift acts on vertices as prescribed. -/
theorem lift_vertex (h : Matches M N p q) (hs : Signed p q s) (v : G.V) :
    lift h hs (mk (.vtx v)) = mk (.vtx (p v)) := rfl

/-- A lift acts on closed edges by the prescribed signed reparametrisation. -/
theorem lift_edge (h : Matches M N p q) (hs : Signed p q s) (e : G.E) :
    unmark (lift h hs) ∘ G.edge e =
      if s e then H.edge (q e) ∘ unitInterval.symm else H.edge (q e) :=
  linear_edge hs e

/-- A fixed point of a lift requires a fixed vertex or a fixed edge. -/
theorem fixed_of_lift {p : G.V ≃ G.V} {q : G.E ≃ G.E}
    (h : Matches M M p q) (hs : Signed p q s) (x : Realize G M) (hx : lift h hs x = x) :
    (∃ v, p v = v) ∨ ∃ e, q e = e := by
  obtain ⟨x⟩ := x
  have he : linear p q s x = x := congrArg val hx
  cases x with
  | vtx v => exact Or.inl ⟨v, Space.vtx.inj he⟩
  | edgePt e r => exact Or.inr ⟨e, (Space.edgePt.inj he).1⟩

/-- Homeomorphism classification by unsigned isomorphisms of marked graphs. -/
theorem homeomorphic_iff [Nonempty G.E] [Nonempty H.E] (hm : Recognizable G M)
    (hn : Recognizable H N) :
    Nonempty (Realize G M ≃ₜ Realize H N) ↔ ∃ p q, Matches M N p q := by
  constructor
  · rintro ⟨f⟩
    obtain ⟨p, q, h, _⟩ := induced hm hn f
    exact ⟨p, q, h⟩
  rintro ⟨p, q, h⟩
  obtain ⟨s, hs, _⟩ := h.signs (fun _ ↦ false)
  exact ⟨lift h hs⟩

end TopologyByExample.MarkedGraph
