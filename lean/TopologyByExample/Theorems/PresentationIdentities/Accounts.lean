/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationHomology.Derivative

/-!
# Identities among relations and the Fox boundary

An identity is a list of conjugates of signed relators whose product is
the identity in the free group. Its signed count records the translates of
the relators in the group ring. Vanishing of all such counts is equivalent
to injectivity of the lifted boundary, by a choice of representatives and
an additive splitting on generator edges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function MonoidAlgebra

namespace TopologyByExample.PresentationHomology.Identities

universe u v w

variable {I : Type u} {J : Type v} {G : Type w} [Group G]

/-- A signed, based occurrence of a defining relation. -/
structure Entry (I : Type u) (J : Type v) where
  /-- The conjugating word. -/
  stem : FreeGroup I
  /-- Index in the family of defining relations. -/
  face : J
  /-- Use the given relation for true, its inverse for false. -/
  pos : Bool

/-- The signed translate indexed by the face and base point. -/
def charge (j : J) (g : G) (s : Bool) : J →₀ ℤ[G] :=
  cond s (Finsupp.single j (of ℤ G g)) (-Finsupp.single j (of ℤ G g))

variable (a : I → G) (r : J → FreeGroup I)

/-- Based relator in the free group. -/
def factor (t : Entry I J) : FreeGroup I :=
  t.stem * cond t.pos (r t.face) (r t.face)⁻¹ * t.stem⁻¹

/-- Record of one term, including the base point in the presented group. -/
def value (t : Entry I J) : J →₀ ℤ[G] := charge t.face (FreeGroup.lift a t.stem) t.pos

/-- An identity among relations has zero value if the signed count at
every translate of each relator vanishes. -/
def Balanced : Prop :=
  ∀ L : List (Entry I J), (L.map (factor r)).prod = 1 → (L.map (value a)).sum = 0

namespace Entry

/-- Change the orientation of one occurrence. -/
def reverse (t : Entry I J) : Entry I J := ⟨t.stem, t.face, !t.pos⟩

theorem factor_reverse (t : Entry I J) : factor r t.reverse = (factor r t)⁻¹ := by
  rcases t with ⟨u, j, _ | _⟩ <;> simp [factor, reverse, mul_assoc]

theorem value_reverse (t : Entry I J) : value a t.reverse = -(value a t) := by
  rcases t with ⟨u, j, _ | _⟩ <;> simp [value, charge, reverse]

end Entry

variable {a r}

theorem factor_rel (p : Presents a r) (t : Entry I J) : FreeGroup.lift a (factor r t) = 1 := by
  rcases t with ⟨u, j, _ | _⟩ <;> simp [factor, p.rel]

theorem boundary_value (p : Presents a r) (t : Entry I J) :
    boundary ℤ a r (value a t) = deriv ℤ a (factor r t) := by
  rcases t with ⟨u, j, _ | _⟩
  · change _ = deriv ℤ a (u * (r j)⁻¹ * u⁻¹)
    rw [deriv_conj ℤ (show FreeGroup.lift a (r j)⁻¹ = 1 by rw [map_inv, p.rel, inv_one]) u,
      deriv_inv, p.rel, inv_one, map_one, one_smul]
    simp [value, charge]
  · exact (boundary_single ℤ a r j _).trans (deriv_conj ℤ (p.rel j) u).symm

theorem boundary_sum (p : Presents a r) (L : List (Entry I J)) :
    boundary ℤ a r (L.map (value a)).sum = deriv ℤ a (L.map (factor r)).prod := by
  induction L with
  | nil => simp
  | cons t L ih =>
    rw [List.map_cons, List.map_cons, List.prod_cons, List.sum_cons, map_add,
      boundary_value p, ih, deriv_mul, factor_rel p, map_one, one_smul]

theorem balanced_of_injective (p : Presents a r) (h : Injective (boundary ℤ a r)) :
    Balanced a r := by
  intro L hL
  exact h (by rw [boundary_sum p, hL, deriv_one, map_zero])

section

/-- An expression for a loop and its value. -/
def Account (a : I → G) (r : J → FreeGroup I) (x : FreeGroup I) (b : J →₀ ℤ[G]) : Prop :=
  ∃ L : List (Entry I J), (L.map (factor r)).prod = x ∧ (L.map (value a)).sum = b

namespace Account

variable {x y : FreeGroup I} {b c : J →₀ ℤ[G]}

theorem one : Account a r 1 0 := ⟨[], rfl, rfl⟩

theorem single (t : Entry I J) : Account a r (factor r t) (value a t) :=
  ⟨[t], by simp, by simp⟩

theorem mul (h : Account a r x b) (k : Account a r y c) : Account a r (x * y) (b + c) := by
  obtain ⟨L, rfl, rfl⟩ := h
  obtain ⟨M, rfl, rfl⟩ := k
  exact ⟨L ++ M, by simp, by simp⟩

theorem inv (h : Account a r x b) : Account a r x⁻¹ (-b) := by
  obtain ⟨L, rfl, rfl⟩ := h
  induction L with
  | nil => simpa using (one (a := a) (r := r))
  | cons t L ih =>
    simpa [Entry.factor_reverse, Entry.value_reverse, add_comm] using
      ih.mul (single t.reverse)

theorem unique (p : Balanced a r) (h : Account a r x b) (k : Account a r x c) : b = c := by
  obtain ⟨L, he, hv⟩ := h.mul k.inv
  rw [mul_inv_cancel] at he
  exact sub_eq_zero.mp (by rw [sub_eq_add_neg, ← hv, p L he])

theorem exists_of_rel (p : Presents a r) (h : FreeGroup.lift a x = 1) :
    ∃ b, Account a r x b := by
  refine Subgroup.closure_induction (fun y hy ↦ ?_) ⟨_, one⟩ (fun x y _ _ hx hy ↦ ?_)
    (fun x _ hx ↦ ?_) ((p.exact _).1 h)
  · obtain ⟨_, ⟨j, rfl⟩, hj⟩ := Group.mem_conjugatesOfSet_iff.mp hy
    obtain ⟨w, rfl⟩ := isConj_iff.mp hj
    exact ⟨_, single ⟨w, j, true⟩⟩
  · obtain ⟨b, hb⟩ := hx
    obtain ⟨c, hc⟩ := hy
    exact ⟨_, hb.mul hc⟩
  · obtain ⟨b, hb⟩ := hx
    exact ⟨_, hb.inv⟩

end Account

variable (a r)

/-- Extend an additive labeling of lifted generator edges. -/
def paint (b : I → G → J →₀ ℤ[G]) : (I →₀ ℤ[G]) →ₗ[ℤ] J →₀ ℤ[G] :=
  Finsupp.lsum ℤ fun i ↦ extend ℤ (b i)

theorem paint_single (b : I → G → J →₀ ℤ[G]) (i : I) (g : G) :
    paint b (Finsupp.single i (of ℤ G g)) = b i g := by
  rw [paint, Finsupp.lsum_single, extend_of]

variable {a r} (s : G → FreeGroup I) (b : I → G → J →₀ ℤ[G])
    (hb : ∀ i g, Account a r (s g * FreeGroup.of i * (s (g * a i))⁻¹) (b i g))

include hb in
theorem path (x : FreeGroup I) (g : G) :
    Account a r (s g * x * (s (g * FreeGroup.lift a x))⁻¹)
      (paint b (of ℤ G g • deriv ℤ a x)) := by
  induction x generalizing g with
  | one =>
    rw [map_one, mul_one, mul_one, mul_inv_cancel, deriv_one, smul_zero, map_zero]
    exact Account.one
  | of i =>
    rw [FreeGroup.lift_apply_of, deriv_of, Finsupp.smul_single, smul_eq_mul, mul_one,
      paint_single]
    exact hb i g
  | inv_of i hi =>
    have e := (hi (g * (a i)⁻¹)).inv
    rw [FreeGroup.lift_apply_of, inv_mul_cancel_right, mul_inv_rev, inv_inv,
      mul_inv_rev, ← mul_assoc] at e
    rw [deriv_inv, smul_neg, smul_smul, ← map_mul, map_neg, map_inv, FreeGroup.lift_apply_of]
    exact e
  | mul x y hx hy =>
    have e := (hx g).mul (hy (g * FreeGroup.lift a x))
    rw [mul_assoc (s g * x), ← mul_assoc (s (g * FreeGroup.lift a x))⁻¹,
      inv_mul_cancel_left, ← mul_assoc (s g * x), mul_assoc (s g), mul_assoc g] at e
    rw [deriv_mul, smul_add, smul_smul, ← map_mul, map_add, map_mul]
    exact e

include hb in
theorem paint_column (p : Presents a r) (h : Balanced a r)
    (hs : ∀ g, FreeGroup.lift a (s g) = g) (j : J) (g : G) :
    paint b (of ℤ G g • deriv ℤ a (r j)) = Finsupp.single j (of ℤ G g) := by
  have he := path s b hb (r j) g
  rw [p.rel, mul_one] at he
  have hf := he.unique h (Account.single ⟨s g, j, true⟩)
  simpa [value, charge, hs] using hf

include hb in
theorem paint_boundary (p : Presents a r) (h : Balanced a r)
    (hs : ∀ g, FreeGroup.lift a (s g) = g) (v : J →₀ ℤ[G]) :
    paint b (boundary ℤ a r v) = v := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy]
  | single j y =>
    induction y using MonoidAlgebra.induction_linear with
    | zero => simp
    | add x y hx hy => rw [Finsupp.single_add, map_add, map_add, hx, hy]
    | single g c =>
      have he : single g c = c • of ℤ G g := by rw [of_apply, smul_single', mul_one]
      rw [he, ← Finsupp.smul_single, map_zsmul, map_zsmul, boundary_single,
        paint_column s b hb p h hs]

end

theorem injective_of_balanced (p : Presents a r) (h : Balanced a r) :
    Injective (boundary ℤ a r) := by
  choose s hs using p.onto
  have e (i : I) (g : G) :
      ∃ b, Account a r (s g * FreeGroup.of i * (s (g * a i))⁻¹) b := by
    apply Account.exists_of_rel p
    rw [map_mul, map_mul, map_inv, hs, hs, FreeGroup.lift_apply_of, mul_inv_cancel]
  choose b hb using e
  exact (show LeftInverse (paint b) (boundary ℤ a r) from paint_boundary s b hb p h hs).injective

/-- Independence of lifted relators is equivalent to vanishing of the counts
in every identity among relations. -/
theorem injective_iff_balanced (p : Presents a r) :
    Injective (boundary ℤ a r) ↔ Balanced a r :=
  ⟨balanced_of_injective p, injective_of_balanced p⟩

end TopologyByExample.PresentationHomology.Identities
