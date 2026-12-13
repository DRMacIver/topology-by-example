/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.TestGraph
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Threads

/-!
# Lifting across vertex cylinders

Pull a test graph back to the inverse limit of the covering graphs. Every nonempty
clopen part of one vertex cylinder that is saturated for adjacency within that
cylinder meets, across an edge, the cylinder of each neighboring vertex.
Indeed the clopen test factors through a finite stage, where the one-edge
lifting property and connectedness of the base fibers apply.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace CoverTower

variable {T : Tower} (C : CoverTower T) {B : Graph} {n : ℕ} (f : CEpi (T.obj n) B)

/-- Threads over one vertex of the test graph. -/
def sheet (i : B.V) : Set C.seq.Point :=
  {x | f (C.r n (x.val n)) = i}

theorem sheet_nonempty (i : B.V) : (C.sheet f i).Nonempty := by
  obtain ⟨v, hv⟩ := f.onto i
  obtain ⟨u, hu⟩ := (C.r n).onto v
  obtain ⟨x, hx⟩ := C.seq.proj_onto n u
  exact ⟨x, by change x.val n = u at hx; simp [sheet, hx, hu, hv]⟩

theorem sheet_clopen (i : B.V) : IsClopen (C.sheet f i) := by
  let U := {v : (C.seq.obj n).V | f (C.r n v) = i}
  exact ⟨(isClosed_discrete U).preimage (C.seq.continuous_proj _),
    (isOpen_discrete U).preimage (C.seq.continuous_proj _)⟩

theorem sheet_adj {i j : B.V} {x y : C.seq.Point}
    (hx : x ∈ C.sheet f i) (hy : y ∈ C.sheet f j) (h : C.seq.Adj x y) : B.adj i j := by
  rw [← (show f (C.r n (x.val n)) = i from hx), ← (show f (C.r n (y.val n)) = j from hy)]
  exact f.hom ((C.r n).hom (h n))

theorem mem_sheet_iff {m : ℕ} (h : n ≤ m) (i : B.V) (x : C.seq.Point) :
    x ∈ C.sheet f i ↔ (f.comp (T.π h)) (C.r m (x.val m)) = i := by
  exact iff_of_eq (congrArg (fun y ↦ f y = i) ((C.proj x).property h).symm)

theorem sheet_hit {i j : B.V} (hij : B.adj i j) {U : Set C.seq.Point} (hu : IsClopen U)
    (hn : ∃ x ∈ C.sheet f i, x ∈ U)
    (hs : ∀ x ∈ C.sheet f i, ∀ y ∈ C.sheet f i, C.seq.Adj x y → (x ∈ U ↔ y ∈ U)) :
    ∃ x ∈ C.sheet f i, x ∈ U ∧ ∃ y ∈ C.sheet f j, C.seq.Adj x y := by
  obtain ⟨m, h, hm⟩ := C.seq.clopen_stage hu n
  let g := f.comp (T.π h)
  let P (a : (C.r m).E.V) := ∃ x : C.seq.Point, x.val m = a ∧ x ∈ U
  have hp (x : C.seq.Point) : P (x.val m) ↔ x ∈ U := by
    constructor
    · rintro ⟨y, he, hy⟩
      exact (hm y x he).mp hy
    · exact fun hx ↦ ⟨x, rfl, hx⟩
  have hc (a b : (C.r m).E.V) (ha : g (C.r m a) = i) (hb : g (C.r m b) = i)
      (hab : (C.r m).E.adj a b) : P a ↔ P b := by
    obtain ⟨x, y, rfl, rfl, he⟩ := C.seq.edge_lift m a b hab
    rw [hp, hp]
    exact hs x ((C.mem_sheet_iff f h _ x).mpr ha) y ((C.mem_sheet_iff f h _ y).mpr hb) he
  obtain ⟨z, hz, hz'⟩ := hn
  obtain ⟨a, b, ha, hai, hbj, hab⟩ := (C.r m).lift_across g hij P
    ⟨z.val m, (C.mem_sheet_iff f h i z).mp hz, (hp z).mpr hz'⟩ hc
  obtain ⟨x, y, rfl, rfl, he⟩ := C.seq.edge_lift m a b hab
  exact ⟨x, (C.mem_sheet_iff f h _ x).mpr hai, (hp x).mp ha, y,
    (C.mem_sheet_iff f h _ y).mpr hbj, he⟩

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
