/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphInvolutions.Projections

/-!
# Lifting involutions along connected projections

An involution of a finite graph may lift only after passing to a further projection.
We use a restricted fibre product, followed by a thickening by four-cycles, to prescribe
exactly which vertices are fixed. Every moved vertex is nonadjacent to its mate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.GraphInvolutions

namespace Graph

variable {G H : Graph}

/-- An involutive graph automorphism. -/
structure Flip (G : Graph) where
  /-- The vertex map. -/
  toFun : G.V → G.V
  /-- Applying the map twice returns every vertex. -/
  twice : Involutive toFun
  /-- The map takes edges to edges. -/
  map : ∀ {x y}, G.edge x y → G.edge (toFun x) (toFun y)

namespace Flip

instance : CoeFun (Flip G) (fun _ ↦ G.V → G.V) := ⟨toFun⟩

/-- The identity involution. -/
def identity (G : Graph) : G.Flip where
  toFun := id
  twice _ := rfl
  map h := h

/-- A vertex has a fixed star if all its neighbours, including itself, are fixed. -/
def FixedStar (t : G.Flip) (x : G.V) : Prop := ∀ y, G.edge x y → t y = y

/-- A vertex whose star is fixed is itself fixed. -/
theorem FixedStar.self {t : G.Flip} {x : G.V} (h : t.FixedStar x) : t x = x := h x (G.loop x)

/-- The only vertices adjacent to their mates are the fixed vertices. -/
def Separated (t : G.Flip) : Prop := ∀ x, G.edge x (t x) → t x = x

variable (π : G.Proj H) (t : H.Flip)

/-- The graph of pairs over the involution of the base. Over each fixed star keep just
the diagonal. -/
private def pairs : Graph where
  V := {p : G.V × G.V // π p.2 = t (π p.1) ∧ (t.FixedStar (π p.1) → p.2 = p.1)}
  finite := inferInstance
  edge p q := G.edge p.val.1 q.val.1 ∧ G.edge p.val.2 q.val.2
  loop _ := ⟨G.loop _, G.loop _⟩
  flip h := ⟨G.flip h.1, G.flip h.2⟩

private theorem pair_reverse (p : (pairs π t).V) : π p.val.1 = t (π p.val.2) := by
  rw [p.property.1, t.twice]

private theorem pair_diag (p : (pairs π t).V) (h : t.FixedStar (π p.val.2)) :
    p.val.1 = p.val.2 := by
  have he : π p.val.1 = π p.val.2 := (pair_reverse π t p).trans h.self
  exact (p.property.2 (he.symm ▸ h)).symm

private def swap : (pairs π t).Flip where
  toFun p := ⟨(p.val.2, p.val.1), pair_reverse π t p, pair_diag π t p⟩
  twice _ := rfl
  map he := ⟨he.2, he.1⟩

private theorem pair_edge {x y : G.V} (hxy : G.edge x y) :
    ∃ p q : (pairs π t).V, p.val.1 = x ∧ q.val.1 = y ∧ (pairs π t).edge p q := by
  have hd (hx : t (π x) = π x) (hy : t (π y) = π y) :
      ∃ p q : (pairs π t).V, p.val.1 = x ∧ q.val.1 = y ∧ (pairs π t).edge p q :=
    ⟨⟨(x, x), hx.symm, fun _ ↦ rfl⟩, ⟨(y, y), hy.symm, fun _ ↦ rfl⟩, rfl, rfl, hxy, hxy⟩
  by_cases hx : t.FixedStar (π x)
  · exact hd hx.self (hx _ (π.map hxy))
  by_cases hy : t.FixedStar (π y)
  · exact hd (hy _ (π.map (G.flip hxy))) hy.self
  obtain ⟨a, b, ha, hb, he⟩ := π.lift (t.map (π.map hxy))
  exact ⟨⟨(x, a), ha, fun h ↦ (hx h).elim⟩, ⟨(y, b), hb, fun h ↦ (hy h).elim⟩,
    rfl, rfl, hxy, he⟩

private def fst : (pairs π t).Proj G where
  toFun p := p.val.1
  map h := h.1
  lift := pair_edge π t
  fibre x := by
    intro P hp p hx q hy hP
    change p.val.1 = x at hx
    change q.val.1 = x at hy
    subst x
    have he : q.val.1 = p.val.1 := hy
    by_cases h : t.FixedStar (π p.val.1)
    · have he' := q.property.2 (he.symm ▸ h)
      have hpq : p = q := Subtype.ext (Prod.ext he.symm
        ((p.property.2 h).trans (he'.trans he).symm))
      exact hpq ▸ hP
    let R (z : G.V) := ∃ r : (pairs π t).V, r.val.1 = p.val.1 ∧ r.val.2 = z ∧ P r
    have hh : π q.val.2 = t (π p.val.1) := by rw [q.property.1, he]
    have hR : R q.val.2 := by
      refine π.fibre (t (π p.val.1)) R ?_ _ p.property.1 _ hh ⟨p, rfl, rfl, hP⟩
      rintro u _ v hv huv ⟨r, hr, rfl, hPr⟩
      let s : (pairs π t).V := ⟨(p.val.1, v), hv, fun hs ↦ (h hs).elim⟩
      exact ⟨s, rfl, rfl, hp r hr s rfl ⟨by rw [hr]; exact G.loop _, huv⟩ hPr⟩
    obtain ⟨r, hr, hr', hPr⟩ := hR
    have hrq : r = q := Subtype.ext (Prod.ext (hr.trans he.symm) hr')
    exact hrq ▸ hPr

private abbrev Square := Bool × Bool

private def opp (k : Square) : Square := (!k.1, !k.2)

private theorem opp_opp (k : Square) : opp (opp k) = k := by simp [opp]

private def squareEdge (k l : Square) : Prop := k.1 = l.1 ∨ k.2 = l.2

private theorem opp_edge {k l : Square} (h : squareEdge k l) : squareEdge (opp k) (opp l) :=
  h.imp (congrArg not) (congrArg not)

private theorem opp_far (k : Square) : ¬squareEdge k (opp k) := by
  simp [squareEdge, opp]

variable (s : Set G.V)

private def thicken : Graph where
  V := {p : G.V × Square // p.1 ∈ s → p.2 = (false, false)}
  finite := inferInstance
  edge p q := G.edge p.val.1 q.val.1 ∧
    (p.val.1 ∈ s ∨ q.val.1 ∈ s ∨ squareEdge p.val.2 q.val.2)
  loop x := ⟨G.loop _, Or.inr (Or.inr (Or.inl rfl))⟩
  flip := by
    rintro p q ⟨h, hp | hq | hk⟩
    · exact ⟨G.flip h, Or.inr (Or.inl hp)⟩
    · exact ⟨G.flip h, Or.inl hq⟩
    · exact ⟨G.flip h, Or.inr (Or.inr (hk.imp Eq.symm Eq.symm))⟩

private def collapse : (thicken s).Proj G where
  toFun p := p.val.1
  map h := h.1
  lift {x y} he :=
    ⟨⟨(x, false, false), fun _ ↦ rfl⟩, ⟨(y, false, false), fun _ ↦ rfl⟩,
      rfl, rfl, he, Or.inr (Or.inr (Or.inl rfl))⟩
  fibre x := by
    intro P hp p hx q hy hP
    change p.val.1 = x at hx
    change q.val.1 = x at hy
    by_cases h : x ∈ s
    · exact hp p hx q hy ⟨by rw [hx, hy]; exact G.loop _, Or.inl (hx.symm ▸ h)⟩ hP
    let r : (thicken s).V :=
      ⟨(x, p.val.2.1, q.val.2.2), fun hr ↦ (h hr).elim⟩
    have hr : P r :=
      hp p hx r rfl ⟨by rw [hx]; exact G.loop _, Or.inr (Or.inr (Or.inl rfl))⟩ hP
    exact hp r rfl q hy ⟨by rw [hy]; exact G.loop _, Or.inr (Or.inr (Or.inr rfl))⟩ hr

private theorem thicken_lift (f : G.Flip) (hf : ∀ x ∈ s, f x = x) :
    ∃ F : (thicken s).Flip, F.Separated ∧ (∀ z, collapse s (F z) = f (collapse s z)) ∧
      ∀ z, F z = z ↔ collapse s z ∈ s := by
  classical
  have hs (x : G.V) : f x ∈ s ↔ x ∈ s :=
    ⟨fun hx ↦ (f.twice x).symm ▸ (hf _ hx).symm ▸ hx, fun hx ↦ (hf _ hx).symm ▸ hx⟩
  let w (p : (thicken s).V) : (thicken s).V :=
    ⟨(f p.val.1, if p.val.1 ∈ s then p.val.2 else opp p.val.2), by
      intro h
      have h' := (hs _).mp h
      exact (ite_eq_left h').trans (p.property h')⟩
  have hfix (p : (thicken s).V) (hp : p.val.1 ∈ s) : w p = p :=
    Subtype.ext (Prod.ext (hf _ hp) (ite_eq_left hp))
  have hfar (p : (thicken s).V) (hp : p.val.1 ∉ s) : ¬(thicken s).edge p (w p) := by
    rintro ⟨_, h | h | h⟩
    · exact hp h
    · exact hp ((hs _).mp h)
    · exact opp_far _ ((show (w p).val.2 = opp p.val.2 from ite_eq_right hp) ▸ h)
  have hinv : Involutive w := by
    intro p
    by_cases hp : p.val.1 ∈ s
    · rw [hfix _ hp, hfix _ hp]
    · exact Subtype.ext (Prod.ext (f.twice _)
        (by simp [w, hs, hp, opp_opp]))
  have hmap : ∀ {p q}, (thicken s).edge p q → (thicken s).edge (w p) (w q) := by
    rintro p q ⟨h, h'⟩
    refine ⟨f.map h, ?_⟩
    by_cases hp : p.val.1 ∈ s
    · exact Or.inl ((hs _).mpr hp)
    by_cases hq : q.val.1 ∈ s
    · exact Or.inr (Or.inl ((hs _).mpr hq))
    exact Or.inr (Or.inr (by
      simpa [w, hp, hq] using opp_edge ((h'.resolve_left hp).resolve_left hq)))
  refine ⟨⟨w, hinv, hmap⟩, ?_, fun _ ↦ rfl, ?_⟩
  · intro p he
    exact hfix p (by_contra fun hp ↦ hfar p hp he)
  · intro p
    refine ⟨fun he ↦ by_contra fun hp ↦ hfar p hp ?_, hfix p⟩
    change w p = p at he
    rw [he]
    exact (thicken s).loop _

/-- An involution lifts, after a further connected projection, so that it fixes exactly
the vertices over a prescribed set mapping into fixed stars. Every moved vertex can
be kept nonadjacent to its mate. -/
theorem lift (hs : ∀ x ∈ s, t.FixedStar (π x)) :
    ∃ (K : Graph) (q : K.Proj G) (F : K.Flip), F.Separated ∧
      (∀ z, π (q (F z)) = t (π (q z))) ∧ ∀ z, F z = z ↔ q z ∈ s := by
  let B := (fst π t) ⁻¹' s
  have hd (p : (pairs π t).V) (hp : p ∈ B) : swap π t p = p := by
    have h := p.property.2 (hs _ hp)
    exact Subtype.ext (Prod.ext h h.symm)
  obtain ⟨F, hF, hc, hf⟩ := thicken_lift B (swap π t) hd
  refine ⟨thicken B, (fst π t).comp (collapse B), F, hF, ?_, hf⟩
  intro z
  change π ((fst π t) (collapse B (F z))) = _
  rw [hc]
  exact (collapse B z).property.1

end Flip

end Graph

end TopologyByExample.GraphInvolutions
