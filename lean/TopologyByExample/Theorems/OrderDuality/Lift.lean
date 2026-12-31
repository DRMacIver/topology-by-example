/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.Cover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lifting chamber systems to a covering poset

The two cofaces of a triangle lift through any of its vertices. They are
the only possible cofaces upstairs, since simplices in a vertex star are
determined by their projections. The induced order on each simplex is
unchanged, so the signed incidence numbers are preserved as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Relation

namespace TopologyByExample.FinitePoset.Dual

open TopologyByExample.FiniteT0.Lefschetz (Chain)
open OrderHomologyR

variable {P Q : Type*} [PartialOrder P] [PartialOrder Q] {π : P → Q}

namespace OrderCover

variable (h : OrderCover π) {k : ℕ}

include h in
theorem inj_simplex (s : Chain P k) : Set.InjOn π s.carrier := by
  classical
  apply Finset.card_image_iff.mp
  exact (h.push s).card_eq.trans s.card_eq.symm

theorem contains {s : Chain P k} {x y : P} (hx : x ∈ s.carrier)
    (xy : x ≤ y ∨ y ≤ x) (hy : π y ∈ (h.push s).carrier) : y ∈ s.carrier := by
  classical
  obtain ⟨b, hb, eq⟩ := Finset.mem_image.mp hy
  rw [← h.lift_proj xy, ← eq, h.lift_proj (s.isChain.total hx hb)]
  exact hb

theorem coface (r : Chain P 3) (b : Chain Q 4) (sub : (h.push r).carrier ⊆ b.carrier) :
    ∃ t, r.carrier ⊆ t.carrier ∧ h.push t = b := by
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (r.card_eq.symm ▸ (by decide : 0 < 3))
  obtain ⟨t, ht, rfl⟩ := h.lift_simplex (x := x) (s := b) (sub (h.mem_push hx))
  exact ⟨t, h.reflect hx ht sub, rfl⟩

theorem incidence_push (r : Chain P k) (t : Chain P (k + 1)) (sub : r.carrier ⊆ t.carrier) :
    incidence (h.push r) (h.push t) = incidence r t := by
  classical
  have card : (t.carrier \ r.carrier).card = 1 := by
    rw [Finset.card_sdiff_of_subset sub, t.card_eq, r.card_eq, Nat.add_sub_cancel_left]
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < (t.carrier \ r.carrier).card by omega)
  obtain ⟨ht, hr⟩ := Finset.mem_sdiff.mp hx
  have eq : r.carrier = t.carrier.erase x := Finset.eq_of_subset_of_card_le
    (fun a ha ↦ Finset.mem_erase.mpr ⟨fun e ↦ hr (e ▸ ha), sub ha⟩)
    (by rw [Finset.card_erase_of_mem ht, t.card_eq, r.card_eq]; omega)
  have ep : (h.push r).carrier = (h.push t).carrier.erase (π x) := by
    apply Finset.eq_of_subset_of_card_le
    · intro a ha
      obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp ha
      exact Finset.mem_erase.mpr ⟨fun e ↦ hr (h.inj_simplex t (sub hy) ht e ▸ hy),
        h.mem_push (sub hy)⟩
    · rw [Finset.card_erase_of_mem (h.mem_push ht), (h.push t).card_eq, (h.push r).card_eq]
      omega
  rw [incidence_erase _ _ _ (h.mem_push ht) ep.symm, incidence_erase _ _ _ ht eq.symm,
    sign_eq_rankIn, sign_eq_rankIn]
  congr 1
  unfold FiniteT0.Lefschetz.rankIn
  change ((t.carrier.image π).filter (· < π x)).card = _
  rw [Finset.filter_image, Finset.card_image_iff.mpr
    ((h.inj_simplex t).mono (Finset.filter_subset _ _))]
  congr 1
  ext y
  simp only [Finset.mem_filter]
  refine ⟨fun ⟨hy, lt⟩ ↦ ⟨hy, ?_⟩, fun ⟨hy, lt⟩ ↦ ⟨hy, h.strict lt⟩⟩
  exact lt_of_le_of_ne ((t.isChain.total hy ht).resolve_right fun le ↦ lt.not_ge (h.mono le))
    (fun e ↦ lt.ne (congrArg π e))

/-- Compatibility of the two ordered cofaces with projection. -/
structure Lifts (D : Chambers Q (Chain Q 4) (Chain Q 3))
    (U : Chambers P (Chain P 4) (Chain P 3)) : Prop where
  /-- True incidence in the cover. -/
  genuine : U.Genuine
  /-- The left chamber projects to the left chamber. -/
  left : ∀ r, h.push (U.left r) = D.left (h.push r)
  /-- The right chamber projects to the right chamber. -/
  right : ∀ r, h.push (U.right r) = D.right (h.push r)

variable {D : Chambers Q (Chain Q 4) (Chain Q 3)}
  {U : Chambers P (Chain P 4) (Chain P 3)}

theorem lift_chambers (d : D.Genuine) : ∃ U, h.Lifts D U := by
  choose l hl pl using fun r ↦ h.coface r (D.left (h.push r)) ((d.touch _ _).mp (Or.inl rfl))
  choose u hu pu using fun r ↦ h.coface r (D.right (h.push r)) ((d.touch _ _).mp (Or.inr rfl))
  let up : Chambers P (Chain P 4) (Chain P 3) := {
    inc := fun x t ↦ x ∈ t.carrier
    vertex := fun t ↦ Finset.card_pos.mp (by rw [t.card_eq]; decide)
    chain := fun t _ _ hx hy ↦ t.isChain.total hx hy
    extend := by
      intro x y z xy yz
      obtain ⟨b, bx, by', bz⟩ := D.extend _ _ _ (h.mono xy) (h.mono yz)
      obtain ⟨t, ht, rfl⟩ := h.lift_simplex ((d.inc _ _).mp by')
      exact ⟨t, h.contains ht (Or.inr xy) ((d.inc _ _).mp bx), ht,
        h.contains ht (Or.inl yz) ((d.inc _ _).mp bz)⟩
    left := l
    right := u
    common := by
      intro r
      obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < r.carrier.card by rw [r.card_eq]; decide)
      exact ⟨x, hl r hx, hu r hx⟩ }
  refine ⟨up, ⟨fun _ _ ↦ Iff.rfl, ?_, ?_⟩, pl, pu⟩
  · intro r eq
    exact d.sep _ ((pl r).symm.trans ((congrArg h.push eq).trans (pu r)))
  intro c r
  change c = l r ∨ c = u r ↔ _
  constructor
  · rintro (rfl | rfl)
    · exact hl r
    · exact hu r
  intro sub
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < r.carrier.card by rw [r.card_eq]; decide)
  rcases (d.touch _ _).mpr (h.push_sub sub) with he | he
  · exact Or.inl (h.inj_star x (sub hx) (hl r hx) (he.trans (pl r).symm))
  · exact Or.inr (h.inj_star x (sub hx) (hu r hx) (he.trans (pu r).symm))

variable {h}

theorem Lifts.adj (L : h.Lifts D U) (d : D.Genuine) {x : P} {a b : Chain P 4}
    (ha : x ∈ a.carrier) (hb : x ∈ b.carrier) (edge : D.Adj (h.push a) (h.push b)) :
    U.Adj a b := by
  have step (u v : Chain P 4) (hu : x ∈ u.carrier) (hv : x ∈ v.carrier) (r : Chain Q 3)
      (left : h.push u = D.left r) (right : h.push v = D.right r) :
      ∃ t, u = U.left t ∧ v = U.right t := by
    have hx : π x ∈ r.carrier := (d.star _ _).mp
      ⟨(d.inc _ _).mpr (left ▸ h.mem_push hu), (d.inc _ _).mpr (right ▸ h.mem_push hv)⟩
    obtain ⟨t, ht, rfl⟩ := h.lift_simplex hx
    obtain ⟨hl, hr⟩ := (L.genuine.star _ _).mpr ht
    exact ⟨t, h.inj_star x hu ((L.genuine.inc _ _).mp hl) (left.trans (L.left t).symm),
      h.inj_star x hv ((L.genuine.inc _ _).mp hr) (right.trans (L.right t).symm)⟩
  rcases edge with ⟨r, ⟨l, u⟩ | ⟨l, u⟩⟩
  · obtain ⟨t, ht⟩ := step a b ha hb r l u
    exact ⟨t, Or.inl ht⟩
  · obtain ⟨t, ht⟩ := step b a hb ha r l u
    exact ⟨t, Or.inr ht⟩

theorem Lifts.links (L : h.Lifts D U) (d : D.Genuine) (links : D.Links) : U.Links := by
  intro x y xy a b xa ya xb yb
  simp only [L.genuine.inc] at xa ya xb yb
  have path := links _ _ (h.mono xy) (h.push a) (h.push b)
    ((d.inc _ _).mpr (h.mem_push xa)) ((d.inc _ _).mpr (h.mem_push ya))
    ((d.inc _ _).mpr (h.mem_push xb)) ((d.inc _ _).mpr (h.mem_push yb))
  clear yb
  generalize eq : h.push b = t at path
  induction path generalizing b with
  | refl =>
    have e := h.inj_star x xb xa eq
    subst b
    exact .refl
  | @tail c t _ edge ih =>
    rcases edge with ⟨adj, xc, yc, _, yt⟩
    obtain ⟨s, xs, rfl⟩ := h.lift_simplex (x := x) ((d.inc _ _).mp xc)
    subst t
    exact (ih s xs rfl).tail ⟨L.adj d xs xb adj, (L.genuine.inc _ _).mpr xs,
      (L.genuine.inc _ _).mpr (h.contains xs (Or.inl xy) ((d.inc _ _).mp yc)),
      (L.genuine.inc _ _).mpr xb,
      (L.genuine.inc _ _).mpr (h.contains xb (Or.inl xy) ((d.inc _ _).mp yt))⟩

/-- Lift a compatible choice of chamber signs. -/
def Lifts.orientation (L : h.Lifts D U) (sgn : Chain Q 4 → ℤ) (unit : ∀ t, sgn t * sgn t = 1)
    (opp : ∀ r, incidence r (D.left r) * sgn (D.left r) =
      -(incidence r (D.right r) * sgn (D.right r))) : U.Orientation (boundary ℤ P 3) := by
  have l (r) := (L.genuine.touch (U.left r) r).mp (Or.inl rfl)
  have u (r) := (L.genuine.touch (U.right r) r).mp (Or.inr rfl)
  refine U.orientationOfPair (fun t ↦ sgn (h.push t)) (fun t ↦ unit _) L.genuine.sep l
    (fun r t ↦ (L.genuine.touch t r).mpr) ?_
  intro r
  rw [← h.incidence_push _ _ (l r), ← h.incidence_push _ _ (u r), L.left, L.right]
  exact opp _

assert_standard_axioms lift_chambers
assert_standard_axioms Lifts.links
assert_standard_axioms Lifts.orientation

end OrderCover

end TopologyByExample.FinitePoset.Dual
