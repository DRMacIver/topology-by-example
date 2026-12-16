/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastEdge
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Two critical edges with a unique common strict upper bound

Extend the two edges alternately. Each pair of steps forces four more
points below the common bound, while every other principal ideal gains
at most three points. Eventually the common bound must be fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.Edge

open Set Stretch McCord.Realization

variable {X : Type} [PartialOrder X] {a b c z : X}

/-- Endpoints already secured by a cut that survives either next subdivision. -/
@[expose] def secured (a b c z : X) : Set X :=
  {x | x ≤ z ∧ ∃ u v : X, ∃ e : u ⋖ v, Critical e ∧ u ≠ b ∧ u ≠ c ∧
    v ≠ a ∧ v ≠ b ∧ v ≠ c ∧ (x = u ∨ x = v)}

variable [Finite X]

private theorem growth (h : a ⋖ b) (hc : Critical h) (hz : b < z) (ne : b ≠ c) :
    (secured a b c z).ncard + 2 ≤
      (secured (old a : Stretch h) (old c) peak (old z)).ncard := by
  let s : Set (Stretch h) := old '' secured a b c z
  have hb : old b ∉ s := by
    rintro ⟨x, ⟨_, u, v, _, _, ub, _, _, vb, _, e⟩, eq⟩
    have he := old_injective eq
    rcases e with rfl | rfl
    · exact ub he
    · exact vb he
  have hv : valley ∉ insert (old b) s := by simp [s]
  have sub : insert valley (insert (old b) s) ⊆
      secured (old a : Stretch h) (old c) peak (old z) := by
    rintro x (rfl | rfl | ⟨x, ⟨hx, u, v, e, he, ub, uc, va, vb, vc, eq⟩, rfl⟩)
    · exact ⟨hz.le, _, _, finish h, hc.finish, by simp, by simp, by simp [h.1.ne'],
        by simp [ne], by simp, Or.inl rfl⟩
    · exact ⟨⟨hz.le, fun _ ↦ hz.ne'⟩, _, _, finish h, hc.finish, by simp, by simp,
        by simp [h.1.ne'], by simp [ne], by simp, Or.inr rfl⟩
    · exact ⟨⟨hx, fun _ ↦ hz.ne'⟩, _, _, lift h e vb, Critical.lift h e vb ub va he,
        by simp [uc], by simp, by simp [va], by simp [vc], by simp,
        eq.imp (congrArg old) (congrArg old)⟩
  have t := ncard_le_ncard sub
  rw [ncard_insert_of_notMem hv, ncard_insert_of_notMem hb,
    show s.ncard = _ from ncard_image_of_injective _ old_injective] at t
  exact t

private theorem bound (h : a ⋖ b) (x : Stretch h) (y : X)
    (hy : ∀ w, old w ≤ x → w ≤ y) :
    (Iic x).ncard ≤ (Iic y).ncard + 2 := by
  let s : Set (Stretch h) := old '' Iic y
  have sub : Iic x ⊆ insert peak (insert valley s) := by
    rintro (w | _ | _) hw
    · exact Or.inr (Or.inr ⟨w, hy w hw, rfl⟩)
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
  exact (ncard_le_ncard sub).trans ((ncard_insert_le _ _).trans
    (Nat.add_le_add_right ((ncard_insert_le _ _).trans (Nat.add_le_add_right ncard_image_le 1)) 1))

private theorem slow (h : a ⋖ b) (y : X) (hy : ¬ b < y) :
    (Iic (old y : Stretch h)).ncard ≤ (Iic y).ncard + 1 := by
  have sub : Iic (old y : Stretch h) ⊆ insert valley (old '' Iic y) := by
    rintro (w | _ | _) hw
    · exact Or.inr ⟨w, hw.1, rfl⟩
    · exact (hy hw).elim
    · exact Or.inl rfl
  exact (ncard_le_ncard sub).trans ((ncard_insert_le _ _).trans (Nat.add_le_add_right
    ncard_image_le 1))

/-- Two critical edges and bounds on the principal ideals after subdivision. -/
structure Ready (a b c z : X) (m n t : ℕ) : Prop where
  left : a ⋖ b
  right : a ⋖ c
  first : Critical left
  second : Critical right
  diff : b ≠ c
  bz : b < z
  cz : c < z
  unique : ∀ y, b < y → c < y → y = z
  size : t ≤ (secured a b c z).ncard
  small : (Iic a).ncard + 2 ≤ m
  tiny : (Iic a).ncard + 2 ≤ n
  one : ∀ y, ¬ b < y → (Iic y).ncard ≤ m
  two : ∀ y, ¬ c < y → (Iic y).ncard ≤ n

variable {m n t : ℕ}

theorem Ready.step (r : Ready a b c z m n t) :
    Ready (old a : Stretch r.left) (old c) peak (old z) (n + 2) (m + 1) (t + 2) := by
  have ca := r.right.1.ne'
  have cb := Ne.symm r.diff
  have above (y : X) (hy : c < y) : (old c : Stretch r.left) < old y :=
    lt_of_le_of_ne ⟨hy.le, fun e ↦ (ca e).elim⟩ (fun e ↦ hy.ne (old_injective e))
  have base := slow r.left a (not_lt_of_ge r.left.1.le)
  refine ⟨lift r.left r.right cb, start r.left,
    Critical.lift r.left r.right cb r.left.1.ne ca r.second, r.first.start,
    by simp, above z r.cz, lt_of_le_of_ne r.bz (by simp), ?_,
    (Nat.add_le_add_right r.size 2).trans (growth r.left r.first r.bz r.diff),
    by have := r.tiny; omega, by have := r.small; omega, ?_, ?_⟩
  · rintro (y | _ | _) u v
    · exact congrArg old (r.unique y v.le
        (lt_of_le_of_ne u.le.1 (fun e ↦ u.ne (congrArg old e))))
    · exact (v.ne rfl).elim
    · exact False.elim v.le
  · rintro (y | _ | _) hy
    · exact (bound r.left (old y) y (fun _ h ↦ h.1)).trans
        (Nat.add_le_add_right (r.two y (fun t ↦ hy (above y t))) 2)
    · exact (bound r.left peak a (fun _ h ↦ h)).trans (r.tiny.trans (by omega))
    · exact (bound r.left valley a (fun w h ↦ (show w < a from h).le)).trans
        (r.tiny.trans (by omega))
  · rintro (y | _ | _) hy
    · have u : ¬ b < y := fun e ↦ hy (lt_of_le_of_ne e (by simp))
      exact (slow r.left y u).trans (Nat.add_le_add_right (r.one y u) 1)
    · exact (bound r.left peak a (fun _ h ↦ h)).trans (r.small.trans (by omega))
    · exact (bound r.left valley a (fun w h ↦ (show w < a from h).le)).trans
        (r.small.trans (by omega))

/-- The new peak and valley follow the original points in the enumeration. -/
@[expose] def subdivide (p : Model) {a b : p.carrier} (h : a ⋖ b) : Model :=
  let e : Stretch h ≃ p.carrier ⊕ Bool :=
    { toFun := by rintro (u | _ | _); exacts [Sum.inl u, Sum.inr true, Sum.inr false]
      invFun := Sum.elim old (fun i ↦ if i then peak else valley)
      left_inv := by rintro (x | _ | _) <;> rfl
      right_inv := by rintro (x | (_ | _)) <;> rfl }
  letI : TopologicalSpace (Stretch h) := Topology.upperSet _
  letI : DecidableEq p.carrier := fun x y ↦
    decidable_of_iff (p.label x = p.label y) p.label.injective.eq_iff
  letI : DecidableLT p.carrier := fun x y ↦
    decidable_of_iff (x ≤ y ∧ ¬ y ≤ x) lt_iff_le_not_ge.symm
  { carrier := Stretch h
    topology := Topology.upperSet _
    upper := ⟨rfl⟩
    width := p.width + 2
    label := e.toEmbedding.trans ((p.label.sumMap finTwoEquiv.symm.toEmbedding).trans
      finSumFinEquiv.toEmbedding)
    points := p.points.map old ++ [peak, valley]
    nodup := by
      refine List.nodup_append.mpr ⟨p.nodup.map old_injective, by simp, ?_⟩
      simp
    complete := by rintro (x | _ | _) <;> simp [p.complete]
    compareLE := fun x y ↦ by
      cases x <;> cases y <;> change Decidable (rel _ _) <;> simp only [rel]
      · exact inferInstanceAs (Decidable (_ ≤ _ ∧ (_ = a → _ ≠ b)))
      all_goals infer_instance }

/-- A specified order with the fixed-point property and the original homotopy type. -/
structure FixedModel (p : Model) where
  /-- The enumerated subdivision. -/
  model : Model
  /-- A maximal point available for further attachments. -/
  anchor : {x : model.carrier // IsMax x}
  /-- Every monotone endomorphism has a fixed point. -/
  fixed : OrderFixedPointProperty model.carrier
  /-- Subdivision leaves the realization homotopy equivalent to the input. -/
  same : Nonempty (ContinuousMap.HomotopyEquiv (OfFinite model.carrier) (OfFinite p.carrier))

theorem Ready.done (r : Ready a b c z m n t) (hm : m < t) (hn : n < t) :
    OrderFixedPointProperty X := by
  apply orderFixedPointProperty_of_forced z (secured a b c z)
  · rintro x ⟨_, u, v, e, he, _, _, _, _, _, rfl | rfl⟩
    · exact he.ends.1
    · exact he.ends.2
  · exact fun _ hx ↦ hx.1
  · intro y hy
    by_cases hb : b < y
    · exact lt_of_le_of_lt (r.two y (fun hc ↦ hy (r.unique y hb hc))) (hn.trans_le r.size)
    · exact lt_of_le_of_lt (r.one y hb) (hm.trans_le r.size)

/-- A method that suffices when both ideals are within the given number of rounds. -/
abbrev Solver (i : ℕ) := ∀ (p : Model) {a b c z : p.carrier} {m n t : ℕ},
  Ready a b c z m n t → m < t + i → n < t + i → FixedModel p

/-- Extend first one arm and then the other. -/
@[expose] def round (i : ℕ) (next : Solver i) : Solver (i + 1) := by
  intro p a b c z m n t r hm hn
  let q := subdivide p (a := a) (b := b) r.left
  let u := subdivide q (a := old a) (b := old c) r.step.left
  let y := next u (a := old (old a)) (b := old peak) (c := peak) (z := old (old z))
    (m := m + 1 + 2) (n := n + 2 + 1) (t := t + 2 + 2) r.step.step (by omega) (by omega)
  refine ⟨y.model, y.anchor, y.fixed, ?_⟩
  obtain ⟨e⟩ := y.same
  exact ⟨(e.trans (Stretch.equiv r.step.left)).trans (Stretch.equiv r.left)⟩

/-- Subdivide both edges once per round, alternating the two arms. -/
@[expose] def iterate : (i : ℕ) → Solver i
  | 0 => by
    intro p a b c z m n t r hm hn
    refine ⟨p, ⟨z, ?_⟩, r.done hm hn, ⟨ContinuousMap.HomotopyEquiv.refl _⟩⟩
    intro y hy
    exact le_of_eq (r.unique y (r.bz.trans_le hy) (r.cz.trans_le hy))
  | i + 1 => round i (iterate i)

/-- Three rounds beyond the original size suffice for both ideal bounds. -/
@[expose] def fixedModel (p : Model) {a b c z : p.carrier}
    (edges : ∃ (h : a ⋖ b) (k : a ⋖ c), Critical h ∧ Critical k ∧ b ≠ c ∧ b < z ∧ c < z ∧
      ∀ y, b < y → c < y → y = z) : FixedModel p := by
  let n := p.size + 2
  have card : (univ : Set p.carrier).ncard = p.size := by rw [Set.ncard_univ, p.card]
  have small : (Iic a).ncard + 2 ≤ n :=
    Nat.add_le_add_right ((ncard_le_ncard (subset_univ _)).trans_eq card) 2
  have all (y : p.carrier) : (Iic y).ncard ≤ n :=
    ((ncard_le_ncard (subset_univ _)).trans_eq card).trans (Nat.le_add_right _ 2)
  have r : Ready a b c z n n 0 := by
    obtain ⟨h, k, hb, hc, ne, bz, cz, unique⟩ := edges
    exact ⟨h, k, hb, hc, ne, bz, cz, unique, Nat.zero_le _, small, small,
      fun y _ ↦ all y, fun y _ ↦ all y⟩
  exact iterate (n + 1) p r (by omega) (by omega)

assert_standard_axioms fixedModel

end TopologyByExample.FinitePoset.Edge
