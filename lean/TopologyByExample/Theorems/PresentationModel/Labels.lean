/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationModel.Diagram

/-!
# Normalized labels on a presentation model

Restriction to the bouquet of circles identifies normalized edge labels
obeying the triangle rule with generator images killing the relators.
The labels on the crowns are determined by prefix products.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationModel

/-! ## Labels on the relator crowns

A choice of images of the generators gives a label to each side of a
graph circle. The triangle rule along an entire crown forces the labels
to its cone point. Existence of the labels is equivalent to the relator
equation for the given generator images.
-/

section

open Set Function

namespace Diagram

variable {I J : Type} {G : Type*} [Group G] (D : Diagram I J) (a : I → G)

section Walk

/-- The signed image of a letter. -/
def signed (x : I × Bool) : G := cond x.2 (a x.1) (a x.1)⁻¹

/-- The inverse prefix product at a position. -/
def walk (w : List (I × Bool)) (k : ℕ) : G :=
  (FreeGroup.lift a (FreeGroup.mk (w.take k)))⁻¹

private theorem walk_zero (w : List (I × Bool)) : walk a w 0 = 1 := by
  simp [walk, FreeGroup.lift_mk]

private theorem walk_succ (w : List (I × Bool)) (k : Fin w.length) :
    walk a w (k.val + 1) = (signed a (w.get k))⁻¹ * walk a w k := by
  unfold walk
  rw [List.take_succ_eq_append_getElem k.isLt, FreeGroup.lift_mk, FreeGroup.lift_mk,
    List.map_append, List.prod_append, mul_inv_rev]
  simp [signed]

private theorem rotate_lt {n : ℕ} (k : Fin n) (h : k.val + 1 < n) :
    finRotate _ k = ⟨k.val + 1, h⟩ := by
  cases n with
  | zero => exact k.elim0
  | succ n => exact finRotate_of_lt (Nat.lt_of_succ_lt_succ h)

private theorem rotate_last {n : ℕ} (k : Fin n) (h : k.val + 1 = n) :
    finRotate _ k = ⟨0, Nat.zero_le k.val |>.trans_lt k.isLt⟩ := by
  rcases k with ⟨k, hk⟩
  change k + 1 = n at h
  subst n
  exact finRotate_last'

private theorem walked (w : List (I × Bool)) (hw : 0 < w.length)
    (f : Fin w.length → G) (h0 : f ⟨0, hw⟩ = 1)
    (h : ∀ k, f k = signed a (w.get k) * f (finRotate _ k)) :
    (∀ k, f k = walk a w k) ∧ FreeGroup.lift a (FreeGroup.mk w) = 1 := by
  have he (k : Fin w.length) : f k = walk a w k := by
    rcases k with ⟨k, hk⟩
    induction k with
    | zero => exact h0.trans (walk_zero _ _).symm
    | succ k ih =>
      let i : Fin w.length := ⟨k, Nat.lt_of_succ_lt hk⟩
      have hs := h i
      rw [rotate_lt i hk] at hs
      rw [walk_succ a w i, ← ih i.isLt, hs, inv_mul_cancel_left]
  refine ⟨he, ?_⟩
  let k : Fin w.length := ⟨w.length - 1, by omega⟩
  have hk : k.val + 1 = w.length := by dsimp [k]; omega
  have hs := h k
  rw [he k, rotate_last k hk, h0, mul_one] at hs
  have hf := walk_succ a w k
  rw [hs, hk, inv_mul_cancel] at hf
  simpa [walk] using hf

private theorem walk_step (w : List (I × Bool)) (h : FreeGroup.lift a (FreeGroup.mk w) = 1)
    (k : Fin w.length) :
    walk a w k = signed a (w.get k) * walk a w (finRotate _ k).val := by
  have e : walk a w (finRotate _ k).val = walk a w (k.val + 1) := by
    rcases lt_or_eq_of_le (Nat.succ_le_of_lt k.isLt) with hk | hk
    · rw [rotate_lt k hk]
    change k.val + 1 = _ at hk
    rw [rotate_last k hk, hk, walk_zero]
    simp [walk, h]
  rw [e, walk_succ, mul_inv_cancel_left]

end Walk

/-- The relations imposed on the images of the generators. -/
def Kills : Prop := ∀ j, FreeGroup.lift a (FreeGroup.mk (D.word j)) = 1

/-- In the bouquet only the labels from a generator vertex to its positive
edge are free. Their inverses are the positive generator images. -/
def graph : Option I → I × Bool → G
  | some i, (_, true) => (a i)⁻¹
  | _, _ => 1

/-- Label of the path traversing a single graph edge. -/
def step (u : D.Arc) : G :=
  graph a (D.source u) (D.side u) * (graph a (D.source (D.next u)) (D.side u))⁻¹

theorem two_steps (j : J) (k : D.Pos j) :
    D.step a ⟨j, k, false⟩ * D.step a ⟨j, k, true⟩ = signed a ((D.word j).get k) := by
  simp only [step, source, side, next]
  rcases (D.word j).get k with ⟨i, _ | _⟩ <;> simp [graph, signed]

/-- Forced labels from crown minima to cone tips. -/
def rise : D.Arc → G
  | ⟨j, k, false⟩ => walk a (D.word j) k
  | ⟨j, k, true⟩ => D.step a ⟨j, k, true⟩ * walk a (D.word j) (finRotate _ k).val

theorem rise_step (h : D.Kills a) (u : D.Arc) :
    D.rise a u = D.step a u * D.rise a (D.next u) := by
  rcases u with ⟨j, k, _ | _⟩
  · rw [next, rise, rise, ← mul_assoc, two_steps]
    exact walk_step _ _ (h j) k
  · rfl

theorem rise_start (j : J) : D.rise a ⟨j, D.first j, false⟩ = 1 :=
  walk_zero _ _

theorem eq_rise (f : D.Arc → G) (h0 : ∀ j, f ⟨j, D.first j, false⟩ = 1)
    (h : ∀ u, f u = D.step a u * f (D.next u)) : f = D.rise a ∧ D.Kills a := by
  have hw (j : J) := walked a (D.word j) (D.pos j)
    (fun k ↦ f ⟨j, k, false⟩) (h0 j) (by
      intro k
      rw [h ⟨j, k, false⟩, next, h ⟨j, k, true⟩, next, ← mul_assoc, two_steps])
  refine ⟨?_, fun j ↦ (hw j).2⟩
  funext u
  rcases u with ⟨j, k, _ | _⟩
  · exact (hw j).1 k
  · rw [h, next]
    exact congrArg (_ * ·) ((hw j).1 (finRotate _ k))

end Diagram

end

/-! ## Normalized charts on a presentation model

Triangle equations and the tree normalization force every label in the
model from the labels on the four-point circles. Conversely the graph
labels extend if the relators evaluate to the identity.
-/

section

open Set Function

namespace Diagram

variable {I J : Type} {G : Type*} [Group G] {H : Type*} [Group H] {D : Diagram I J}

open Point

/-- Triangle equations and the five families of tree edges. Only labels
on strictly increasing pairs are used. -/
structure Chart (L : D.Point → D.Point → G) : Prop where
  cocycle : ∀ x y z, x < y → y < z → L x y * L y z = L x z
  up : ∀ u, L (low u) (vertex (D.source u)) = 1
  across : ∀ u, L (high u) (edge (D.side u)) = 1
  base : ∀ e, L D.root (edge e) = 1
  back : ∀ i, L (vertex (some i)) (edge (i, false)) = 1
  cone : ∀ j, L (low ⟨j, D.first j, false⟩) (tip j) = 1

/-- The positive generator images read off the graph. -/
def images (L : D.Point → D.Point → G) (i : I) : G :=
  (L (vertex (some i)) (edge (i, true)))⁻¹

/-- The implied assignment of all labels using the restriction to the bouquet.
Values on incomparable or equal pairs play no role. -/
def label (D : Diagram I J) (a : I → G) : D.Point → D.Point → G
  | low u, high w => graph a (D.source u) (D.side w)
  | low u, edge e => graph a (D.source u) e
  | low u, tip _ => D.rise a u
  | high u, tip _ => (graph a (D.source u) (D.side u))⁻¹ * D.rise a u
  | vertex v, edge e => graph a v e
  | _, _ => 1

theorem images_label (D : Diagram I J) (a : I → G) : images (D.label a) = a := by
  funext i
  simp [images, label, graph]

namespace Chart

variable {L : D.Point → D.Point → G} (h : Chart L)

include h

theorem map (φ : G →* H) : Chart (fun x y ↦ φ (L x y)) where
  cocycle x y z a b := by rw [← map_mul, h.cocycle x y z a b]
  up u := by rw [h.up, map_one]
  across u := by rw [h.across, map_one]
  base e := by rw [h.base, map_one]
  back i := by rw [h.back, map_one]
  cone j := by rw [h.cone, map_one]

theorem graph_eq (v : Option I) (e : I × Bool) (he : Hits v e) :
    L (vertex v) (edge e) = graph (images L) v e := by
  rcases e with ⟨i, _ | _⟩ <;> rcases he with rfl | rfl
  · exact h.base _
  · exact h.back _
  · exact h.base _
  · simp [images, graph]

theorem low_edge (u : D.Arc) (e : I × Bool) (he : Hits (D.source u) e) :
    L (low u) (edge e) = graph (images L) (D.source u) e := by
  rw [← h.cocycle (low u) (vertex (D.source u)) (edge e) rfl he, h.up, one_mul]
  exact h.graph_eq _ _ he

theorem low_high (u w : D.Arc) (he : low u < high w) :
    L (low u) (high w) = graph (images L) (D.source u) (D.side w) := by
  have hw : high w < edge (D.side w) := rfl
  have h' := h.cocycle _ _ _ he hw
  rwa [h.across, mul_one, h.low_edge _ _ (he.trans hw)] at h'

theorem cone_eq (u w : D.Arc) (he : low u < high w) :
    L (low u) (tip u.1) = graph (images L) (D.source u) (D.side w) * L (high w) (tip w.1) := by
  have hw : high w < tip w.1 := rfl
  have e : w.1 = u.1 := he.trans hw
  conv_lhs => rw [← e]
  rw [← h.cocycle _ _ _ he hw, h.low_high _ _ he]

theorem forced : (fun u : D.Arc ↦ L (low u) (tip u.1)) = D.rise (images L) ∧ D.Kills (images L) :=
  D.eq_rise _ _ h.cone fun u ↦ by
    rw [h.cone_eq u u (.inl rfl), h.cone_eq (D.next u) u (.inr rfl),
      step, mul_assoc, inv_mul_cancel_left]

theorem eq (x y : D.Point) (he : x < y) : L x y = D.label (images L) x y := by
  have e (u : D.Arc) : L (low u) (tip u.1) = D.rise (images L) u := congrFun h.forced.1 u
  cases x <;> cases y <;> simp only [lt_iff, Below] at he
  · exact h.low_high _ _ he
  · subst_vars
    exact h.up _
  · exact h.low_edge _ _ he
  · subst_vars
    exact e _
  · subst_vars
    exact h.across _
  · rename_i u j
    subst j
    rw [label, ← e, h.cone_eq u u (.inl rfl), inv_mul_cancel_left]
  · exact h.graph_eq _ _ he

omit h in
theorem label_chart (a : I → G) (h : D.Kills a) : Chart (D.label a) where
  cocycle := by
    intro x y z hxy hyz
    cases y <;> cases x <;> simp only [lt_iff, Below] at hxy <;> try contradiction
    · cases z <;> simp only [lt_iff, Below] at hyz
      · subst_vars
        simp [label]
      · rcases hxy with rfl | rfl
        · simp [label]
        · rw [label, label, label, rise_step _ _ h]
          simp only [step, mul_assoc, inv_mul_cancel_left, mul_inv_cancel_left]
    · subst_vars
      cases z <;> simp only [lt_iff, Below] at hyz
      simp [label]
  up _ := rfl
  across _ := rfl
  base e := by rcases e with ⟨i, _ | _⟩ <;> rfl
  back _ := rfl
  cone _ := D.rise_start a _

end Chart

end Diagram

end

end TopologyByExample.PresentationModel
