/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Trace

/-!
# Congruences modulo filtered coboundaries

The first calculation allows a primitive in the same filtration as the
leading term. The second allows it one step lower. Treat both by the
same congruence, keeping the lower bound on the primitive explicit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X : SSet.{0}} {p q r s : ℕ} {f : E ⟶ B} {C : Charts f X}
  {a b c a' b' : Co E} {u : B.nonDegenerate p → H X}

/-- Equality in filtration p up to higher terms and a coboundary with
primitive in filtration r. -/
def EqF (f : E ⟶ B) (p r : ℕ) (a b : Co E) : Prop :=
  ∃ t, W f r t ∧ W f (p + 1) (a + b + d t)

namespace EqF

theorem refl (a : Co E) : EqF f p r a a :=
  ⟨0, W.zero _ _, by rw [twice_zero, map_zero, zero_add]; exact W.zero _ _⟩

theorem of_eq (h : a = b) : EqF f p r a b := h ▸ refl _

theorem of_higher (h : W f (p + 1) a) : EqF f p r a 0 :=
  ⟨0, W.zero _ _, by rw [map_zero, add_zero, add_zero]; exact h⟩

theorem of_boundary (h : W f r a) : EqF f p r (d a) 0 :=
  ⟨a, h, by rw [add_zero, twice_zero]; exact W.zero _ _⟩

theorem weaken (h : EqF f p r a b) (hp : q ≤ p) (hr : s ≤ r) : EqF f q s a b := by
  obtain ⟨t, ht, he⟩ := h
  exact ⟨t, ht.mono hr, he.mono (Nat.succ_le_succ hp)⟩

theorem symm (h : EqF f p r a b) : EqF f p r b a := by
  unfold EqF
  rw [add_comm b a]
  exact h

theorem add (h : EqF f p r a b) (g : EqF f p r a' b') : EqF f p r (a + a') (b + b') := by
  obtain ⟨v, hv, he⟩ := h
  obtain ⟨w, hw, he'⟩ := g
  exact ⟨_, hv.add hw, by
    rw [map_add, add_add_add_comm a a', add_add_add_comm (a + b)]
    exact he.add he'⟩

theorem smul (h : EqF f p r a b) (u : F) : EqF f p r (u • a) (u • b) := by
  obtain ⟨v, hv, he⟩ := h
  exact ⟨_, hv.smul u, by rw [map_smul, ← smul_add, ← smul_add]; exact he.smul _⟩

theorem cancel (h : EqF f p r a b) : EqF f p r (a + b) 0 := by
  simpa only [twice_zero] using h.add (refl b)

theorem uncancel (h : EqF f p r (a + b) 0) : EqF f p r a b := by
  simpa only [cancel_right, zero_add] using h.add (refl b)

theorem trans (h : EqF f p r a b) (g : EqF f p r b c) : EqF f p r a c := by
  have he := (h.add g).add (refl b)
  rw [cancel_right, add_comm b c, cancel_right] at he
  exact he

theorem sum {ι : Type*} {t : Finset ι} {v w : ι → Co E}
    (h : ∀ i ∈ t, EqF f p r (v i) (w i)) :
    EqF f p r (∑ i ∈ t, v i) (∑ i ∈ t, w i) := by
  classical
  induction t using Finset.induction_on with
  | empty => rw [Finset.sum_empty, Finset.sum_empty]; exact refl _
  | @insert i t hi ih =>
    rw [Finset.sum_insert hi, Finset.sum_insert hi]
    exact (h _ (Finset.mem_insert_self _ _)).add (ih fun j hj ↦ h _ (Finset.mem_insert_of_mem hj))

theorem cup_right (h : EqF f p r a b) (hw : W f q c) (hd : W f s (d c))
    (hr : p + q + 1 ≤ r + s) : EqF f (p + q) (r + q) (cup a c) (cup b c) := by
  obtain ⟨t, ht, he⟩ := h
  refine ⟨_, ht.on_cup hw, ?_⟩
  rw [d_cup, ← add_assoc, ← LinearMap.add_apply, ← map_add, ← LinearMap.add_apply, ← map_add]
  exact ((he.on_cup hw).mono (by omega)).add ((ht.on_cup hd).mono hr)

theorem cup_left (h : EqF f p r a b) (hw : W f q c) (hd : W f s (d c))
    (hr : q + p + 1 ≤ s + r) : EqF f (q + p) (q + r) (cup c a) (cup c b) := by
  obtain ⟨t, ht, he⟩ := h
  refine ⟨_, hw.on_cup ht, ?_⟩
  rw [d_cup, add_comm (cup (d c) t), ← add_assoc, ← map_add, ← map_add]
  exact (hw.on_cup he).add ((hd.on_cup ht).mono hr)

theorem on_part (h : EqF f p r a b) (n : ℕ) :
    EqF f p r (part n a) (part n b) := by
  obtain ⟨t, ht, he⟩ := h
  have hz := he.on_part n
  rw [map_add, map_add] at hz
  cases n with
  | zero => exact ⟨0, W.zero _ _, by rw [map_zero]; rwa [part_zero_d] at hz⟩
  | succ n => exact ⟨_, ht.on_part n, by rwa [part_d] at hz⟩

end EqF

theorem Layer.congr (h : Layer C p a u) (he : EqF f p p a b) : Layer C p b u := by
  obtain ⟨t, ht, hw⟩ := he
  have g := ((Layer.higher C hw).add (Layer.boundary C ht)).add h
  rw [cancel_right, add_comm a b, cancel_right, add_zero, zero_add] at g
  exact g

theorem Layer.eqF (h : Layer C p a u) (g : Layer C p b u) : EqF f p p a b :=
  (h.cancel g).exact_of_zero

theorem Trace.commute {c : Co X} (h : Trace C b c) {z : Co B} (hz : Pure p z) (hn : Nrm z)
    (hb : Pure q b) (hc : Pure q c) (hd : d c = 0) :
    EqF f p p (cup b (pull f z)) (cup (pull f z) b) :=
  (h.layer_left hz hn hb hc hd).eqF (h.layer hz hn hb hc hd)

end TopologyByExample.CellLike
