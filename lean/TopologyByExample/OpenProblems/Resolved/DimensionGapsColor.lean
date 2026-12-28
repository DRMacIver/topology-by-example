/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsPin
public import TopologyByExample.OpenProblems.Resolved.DimensionGapsRefine
import Mathlib.Tactic

/-!
# A five-cycle of copies of a graph

Change the projection on a rectangle around the marked clique. One colour
remains intact. Every other vertex can reach that copy in its fiber without
passing through any further marked vertex.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172

namespace Color

/-- Reflexive five-cycle. -/
def E (i j : Fin 5) := i = j ∨ i + 1 = j ∨ j + 1 = i

/-- The five-cycle has diameter two. -/
theorem diam (i j : Fin 5) : ∃ k, E i k ∧ E k j := by
  revert i j
  unfold E
  decide

/-- Every clique misses the closed neighborhood of some colour. -/
theorem spare_color (K : Fin 5 → Prop) (i : Fin 5) (hi : K i)
    (hk : ∀ i j, K i → K j → E i j) : ∃ s, ∀ j, K j → ¬ E j s := by
  by_cases h : ∃ j, K j ∧ j ≠ i
  · obtain ⟨j, hj, hn⟩ := h
    have aux : ∀ a b, E a b → b ≠ a → ∃ s, ∀ k, E a k → E b k → ¬ E k s := by
      unfold E
      decide
    obtain ⟨s, hs⟩ := aux i j (hk _ _ hi hj) hn
    exact ⟨s, fun k h' ↦ hs k (hk _ _ hi h') (hk _ _ hj h')⟩
  have aux : ∀ a, ∃ s, ¬ E a s := by unfold E; decide
  obtain ⟨s, hs⟩ := aux i
  exact ⟨s, fun j hj ↦ (show j = i from by_contra fun hn ↦ h ⟨j, hj, hn⟩).symm ▸ hs⟩

variable (D : Graph)

/-- The strong product with the five-cycle. -/
def graph : Graph where
  V := D.V × Fin 5
  finite := inferInstance
  nonempty := inferInstance
  adj x y := D.adj x.1 y.1 ∧ E x.2 y.2
  refl x := ⟨D.refl _, Or.inl rfl⟩
  symm := by
    rintro x y ⟨h, e⟩
    exact ⟨D.symm h, by unfold E at *; tauto⟩
  conn P h x y := by
    obtain ⟨j, hi, hj⟩ := diam x.2 y.2
    exact (h x (x.1, j) ⟨D.refl _, hi⟩).trans
      ((h (x.1, j) (x.1, y.2) ⟨D.refl _, hj⟩).trans
        (D.conn (fun u ↦ P (u, y.2))
          (fun u v huv ↦ h _ _ ⟨huv, Or.inl rfl⟩) x.1 y.1))

/-- Forget the colour. -/
def down : CEpi (graph D) D where
  f x := x.1
  onto u := ⟨(u, 0), rfl⟩
  hom h := h.1
  lift u v h := ⟨(u, 0), (v, 0), rfl, rfl, h, Or.inl rfl⟩
  fibers a P h x y hx hy := by
    obtain ⟨j, hi, hj⟩ := diam x.2 y.2
    exact (h x (a, j) hx rfl ⟨hx.symm ▸ D.refl _, hi⟩).trans
      (h (a, j) y rfl hy ⟨hy ▸ D.refl _, hj⟩)

/-- Constant colours provide preferred lifts. -/
theorem core : Core (down D) :=
  core_section (fun x ↦ (x, 0)) (fun _ ↦ rfl) (fun _ _ h ↦ ⟨h, Or.inl rfl⟩)

variable {D} {A : Graph} (t : CEpi D A) (o : D.V) (s : Fin 5)
    (K : D.V → Prop)

/-- Closed graph neighborhood of the projected marks. -/
def N (K : D.V → Prop) (x : D.V) := ∃ z, K z ∧ D.adj x z

/-- Change all colours except the spare over the closed neighborhood. -/
def alter (x : (graph D).V) : A.V := by
  classical
  exact if N (D := D) K x.1 ∧ x.2 ≠ s then t o else t x.1

private theorem untouched (x : D.V) : alter t o s K (x, s) = t x := by simp [alter]

variable (H : (graph D).V → Prop)
    (hk : ∀ x y, K x → K y → D.adj x y) (ho : K o)
    (hm : ∀ x, H x → K x.1) (hs : ∀ x, H x → ¬ E x.2 s)

include hk ho hs in
private theorem fibers (a : A.V) (keep : Prop) :
    Joined (graph D) (fun x ↦ alter t o s K x = a ∧ (H x → keep)) := by
  classical
  intro P e
  let U (x : (graph D).V) := alter t o s K x = a ∧ (H x → keep)
  have free (d : D.V) (hd : t d = a) : U (d, s) :=
    ⟨(untouched _ _ _ _ _).trans hd, fun h ↦ (hs _ h (.inl rfl)).elim⟩
  have lift (x : (graph D).V) (hx : U x) : ∃ d, t d = a ∧ (P x ↔ P (d, s)) := by
    obtain ⟨j, hj, hj', eq⟩ := (show ∀ i l, ∃ j, E i j ∧ E j l ∧ j ≠ l from by
      unfold E; decide) x.2 s
    have avoid (d : D.V) : H (d, j) → keep := fun h ↦ (hs _ h hj').elim
    by_cases hn : N (D := D) K x.1
    · by_cases he : x.2 = s
      · exact ⟨x.1, by simpa [alter, he] using hx.1, by rw [← he]; exact Iff.rfl⟩
      have ha : t o = a := by simpa [alter, hn, he] using hx.1
      obtain ⟨z, hz, hxz⟩ := hn
      have hoz := hk z o hz ho
      have u : U (z, j) := ⟨by
        have hzn : N (D := D) K z := ⟨z, hz, D.refl _⟩
        simpa [alter, hzn, eq] using ha, avoid _⟩
      exact ⟨o, ha, (e _ _ hx u ⟨hxz, hj⟩).trans
        (e _ _ u (free o ha) ⟨hoz, hj'⟩)⟩
    · have ha : t x.1 = a := by simpa [alter, hn] using hx.1
      have u : U (x.1, j) := ⟨by simpa [alter, hn] using ha, avoid _⟩
      exact ⟨x.1, ha, (e _ _ hx u ⟨D.refl _, hj⟩).trans
        (e _ _ u (free _ ha) ⟨D.refl _, hj'⟩)⟩
  intro x y hx hy
  obtain ⟨u, hu, hxu⟩ := lift x hx
  obtain ⟨v, hv, hyv⟩ := lift y hy
  exact hxu.trans ((t.fibers a (fun d ↦ P (d, s))
    (fun _ _ ha hb h ↦ e _ _ (free _ ha) (free _ hb) ⟨h, .inl rfl⟩)
    u v hu hv).trans hyv.symm)

include hk ho hm hs in
private theorem change (ht : Core t) (three : ∀ x y z w, D.adj x y → D.adj y z → D.adj z w →
    A.adj (t x) (t w)) :
    ∃ p : CEpi (graph D) A, Spare p H (t o) ∧
      ∀ x, p x = t x.1 ∨ p x = t o ∧ A.adj (t o) (t x.1) := by
  classical
  have near (x y : (graph D).V) (hn : N (D := D) K x.1) (he : (graph D).adj x y) :
      A.adj (t o) (t y.1) := by
    obtain ⟨z, hz, hx⟩ := hn
    exact three o z x.1 y.1 (hk o z ho hz) (D.symm hx) he.1
  have hom (x y : (graph D).V) (he : (graph D).adj x y) :
      A.adj (alter t o s K x) (alter t o s K y) := by
    unfold alter
    split_ifs with h h' h'
    · exact A.refl _
    · exact near x y h.1 he
    · exact A.symm (near y x h'.1 ((graph D).symm he))
    · exact t.hom he.1
  let p : CEpi (graph D) A := {
    f := alter t o s K
    onto := fun y ↦ by
      obtain ⟨x, rfl⟩ := t.onto y
      exact ⟨(x, s), untouched _ _ _ _ _⟩
    hom := fun h ↦ hom _ _ h
    lift := fun x y he ↦ by
      obtain ⟨u, v, rfl, rfl, h⟩ := t.lift _ _ he
      exact ⟨(u, s), (v, s), untouched _ _ _ _ _, untouched _ _ _ _ _, h, .inl rfl⟩
    fibers := fun a P e x y hx hy ↦ fibers t o s K H hk ho hs a True P
      (fun i j hi hj ↦ e i j hi.1 hj.1) x y ⟨hx, fun _ ↦ trivial⟩ ⟨hy, fun _ ↦ trivial⟩ }
  refine ⟨p, ⟨?_, fibers t o s K H hk ho hs, ?_⟩, ?_⟩
  · intro x hx y h
    have hn : N (D := D) K y.1 := ⟨x.1, hm _ hx, D.symm h.1⟩
    exact ite_eq_left ⟨hn, fun he ↦ hs _ hx (he ▸ h.2)⟩
  · exact ⟨D, t, fun x ↦ (x, s), ht, untouched _ _ _ _, fun x hx ↦ hs _ hx (.inl rfl),
      fun _ _ h ↦ ⟨h, .inl rfl⟩⟩
  · intro x
    change alter t o s K x = _ ∨ alter t o s K x = _ ∧ _
    unfold alter
    split_ifs with h
    · exact Or.inr ⟨rfl, near x x h.1 ((graph D).refl x)⟩
    exact Or.inl rfl

/-- A preferred projection which can be changed around any marked clique,
with all changes moving values by at most one edge. -/
theorem reserve (A : Graph) :
    ∃ (R : Graph) (r : CEpi R A), Core r ∧
      ∀ (H : R.V → Prop) (x : R.V), H x → (∀ u v, H u → H v → R.adj u v) →
        ∃ p : CEpi R A, Spare p H (r x) ∧
          ∀ y, p y = r y ∨ p y = r x ∧ A.adj (r x) (r y) := by
  let D := Refine.graph (Refine.graph A)
  let t : CEpi D A := (Refine.down A).comp (Refine.down (Refine.graph A))
  have ht : Core t := (Refine.core A).comp (Refine.core _)
  refine ⟨graph D, t.comp (down D), ht.comp (core D), fun H x hx hc ↦ ?_⟩
  let K (d : D.V) := ∃ i, H (d, i)
  let L (i : Fin 5) := ∃ d, H (d, i)
  have clique (i j) (hi : L i) (hj : L j) : E i j := by
    obtain ⟨u, hu⟩ := hi
    obtain ⟨v, hv⟩ := hj
    exact (hc (u, i) (v, j) hu hv).2
  obtain ⟨s, hs⟩ := spare_color L x.2 ⟨x.1, hx⟩ clique
  have hk (u v) (hu : K u) (hv : K v) : D.adj u v := by
    obtain ⟨i, hi⟩ := hu
    obtain ⟨j, hj⟩ := hv
    exact (hc (u, i) (v, j) hi hj).1
  exact change t x.1 s K H hk ⟨x.2, hx⟩ (fun y hy ↦ ⟨_, hy⟩)
    (fun y hy ↦ hs _ ⟨_, hy⟩) ht (fun _ _ _ _ ↦ Refine.three A)

end Color

end TopologyByExample.OpenProblems.Resolved.SquareTower
