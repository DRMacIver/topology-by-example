/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Angle
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Sheets
public import TopologyByExample.OpenProblems.Opit2Ch18To37

/-!
# The adjacency quotient cannot be circle-like

An arbitrarily fine map to the circle would distinguish the disjoint compact
cylinders of any two nonadjacent test vertices. Use a point over the second
cycle as the cut for a real argument on the first. The first-gap argument
forces two nonadjacent neighbors to have overlapping images. No cofinality
assumption on the covering tower is needed for this obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Opit2Ch18To37

namespace CoverTower

variable {T : Tower} (C : CoverTower T) {X : Type} [MetricSpace X]

/-- A circle-like adjacency quotient admits a map to the circle separating the
vertex cylinders for each nonadjacent pair in any one test graph. -/
theorem sheet_separation {B : Graph} {n : ℕ} (f : CEpi (T.obj n) B)
    (q : C.seq.Point → X) (hq : Continuous q)
    (he : ∀ x y, q x = q y ↔ C.seq.Adj x y) (hc : IsCircleLikeContinuum X) :
    ∃ g : C.seq.Point → Circle, Continuous g ∧
      (∀ x y, C.seq.Adj x y → g x = g y) ∧
      ∀ i j, ∀ x ∈ C.sheet f i, ∀ y ∈ C.sheet f j, g x = g y → B.adj i j := by
  have sep (p : B.V × B.V) : ∃ δ : ℝ, 0 < δ ∧
      ∀ x ∈ C.sheet f p.1, ∀ y ∈ C.sheet f p.2, dist (q x) (q y) < δ → B.adj p.1 p.2 := by
    by_cases h : B.adj p.1 p.2
    · exact ⟨1, zero_lt_one, fun _ _ _ _ _ ↦ h⟩
    have hk := (C.sheet_clopen f p.1).isClosed.isCompact.prod
      (C.sheet_clopen f p.2).isClosed.isCompact
    have hd : Continuous (fun z : C.seq.Point × C.seq.Point ↦ dist (q z.1) (q z.2)) :=
      (hq.comp continuous_fst).dist (hq.comp continuous_snd)
    obtain ⟨⟨u, v⟩, ⟨hu, hv⟩, hmin⟩ := hk.exists_isMinOn
      ((C.sheet_nonempty f _).prod (C.sheet_nonempty f _)) hd.continuousOn
    have hn : q u ≠ q v := fun h' ↦ h (C.sheet_adj f hu hv ((he u v).mp h'))
    exact ⟨_, dist_pos.mpr hn, fun x hx y hy hlt ↦
      (hlt.not_ge (hmin (show (x, y) ∈ _ from ⟨hx, hy⟩))).elim⟩
  choose δ hδ hsep using sep
  obtain ⟨p, hp⟩ := Finite.exists_min δ
  obtain ⟨g, hg, -, hg'⟩ := hc.2 _ (hδ p)
  refine ⟨g ∘ q, hg.comp hq, fun x y h ↦ congrArg g ((he x y).mpr h), ?_⟩
  intro i j x hx y hy hxy
  exact hsep (i, j) x hx y hy ((hg' _ _ _ hxy rfl).trans_le (hp _))

/-- On one cycle every real argument respecting adjacency identifies points
lying over a nonadjacent pair. -/
theorem sheet_angle {n : ℕ} (f : CEpi (T.obj n) Test.graph)
    (a : C.seq.Point → ℝ) (ha : ∀ x y, C.seq.Adj x y → a x = a y)
    (hcont : ∀ i, ∀ x ∈ C.sheet f (Test.node false i), ContinuousAt a x) :
    ∃ i j, ¬Test.graph.adj (Test.node false i) (Test.node false j) ∧
      ∃ x ∈ C.sheet f (Test.node false i), ∃ y ∈ C.sheet f (Test.node false j), a x = a y := by
  let U (i : Fin 8) := C.sheet f (Test.node false i)
  let A (i : Fin 8) := a '' U i
  let E (i j : Fin 8) := Test.graph.adj (Test.node false i) (Test.node false j)
  have hA (i : Fin 8) : IsCompact (A i) :=
    (C.sheet_clopen f _).isClosed.isCompact.image_of_continuousOn
      (fun x hx ↦ (hcont i x hx).continuousWithinAt)
  have hn (i : Fin 8) : (A i).Nonempty := (C.sheet_nonempty f _).image _
  have ht : ∀ i j, E i j → ∀ t, t ∉ A i → (∃ z ∈ A i, z < t) → ∃ w ∈ A j, w < t := by
    rintro i j hij t hmiss ⟨_, ⟨x, hx, rfl⟩, hlt⟩
    have hu : IsClopen (U i ∩ a ⁻¹' Iio t) :=
      Angle.clopen_sublevel (C.sheet_clopen f _) (hcont i) hmiss
    have hs (u : C.seq.Point) (h : u ∈ U i) (v : C.seq.Point) (h' : v ∈ U i)
        (hadj : C.seq.Adj u v) :
        u ∈ U i ∩ a ⁻¹' Iio t ↔ v ∈ U i ∩ a ⁻¹' Iio t := by
      simp only [mem_inter_iff, h, h', mem_preimage, ha u v hadj]
    obtain ⟨u, -, hu', v, hv, huv⟩ := C.sheet_hit f hij hu ⟨x, hx, hx, hlt⟩ hs
    exact ⟨_, ⟨v, hv, rfl⟩, by rw [← ha u v huv]; exact hu'.2⟩
  obtain ⟨i, t, hi⟩ := Angle.common_value E A hA hn ht
  obtain ⟨j, k, hj, hk, hjk⟩ := Test.neighbors false i
  obtain ⟨x, hx, hx'⟩ := hi j hj
  obtain ⟨y, hy, hy'⟩ := hi k hk
  exact ⟨j, k, hjk, x, hx, y, hy, hx'.trans hy'.symm⟩

/-- Any metric model of the adjacency quotient over a generic base fails
the circle-like approximation condition. -/
theorem not_circleLike (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V)
    (q : C.seq.Point → X) (hq : Continuous q) (he : ∀ x y, q x = q y ↔ C.seq.Adj x y) :
    ¬IsCircleLikeContinuum X := by
  intro hc
  obtain ⟨n, ⟨f⟩⟩ := Tower.test_graph hT h0 Test.graph
  obtain ⟨g, hg, hadj, hsep⟩ := C.sheet_separation f q hq he hc
  obtain ⟨p, hp⟩ := C.sheet_nonempty f (Test.node true 0)
  let a := Angle.cut (g p) ∘ g
  have hcont (i : Fin 8) (x : C.seq.Point) (hx : x ∈ C.sheet f (Test.node false i)) :
      ContinuousAt a x := by
    have h : g x ≠ g p := fun e ↦ Test.across i 0 (hsep _ _ x hx p hp e)
    exact (Angle.continuousAt_cut h).comp hg.continuousAt
  obtain ⟨i, j, hne, x, hx, y, hy, heq⟩ := C.sheet_angle f a
    (fun x y h ↦ congrArg (Angle.cut (g p)) (hadj x y h)) hcont
  exact hne (hsep _ _ x hx y hy (Angle.injective_cut _ heq))

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
