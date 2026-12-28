/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.MayerExact
public import TopologyByExample.Theorems.CellLike.SuspensionLift

/-!
# Suspension isomorphism for a union of two acyclic pieces

After quotienting by constants, the connecting correspondence
has full domain and range under the connectedness assumption
on the overlap. In particular a union along an acyclic overlap
is again acyclic.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace CoverSquare

variable {X U V Y : SSet.{0}} {i : X ⟶ U} {j : X ⟶ V} {f : U ⟶ Y} {g : V ⟶ Y}
  {p q : ℕ} {x x' : H X} {y y' : H Y} {h : CoverSquare i j f g}

theorem reducedPrimitive (hx : ScalarZero X) {b : Co U} (hb : Normal p b)
    (hd : d (pull i b) = 0) :
    ∃ c, Normal p c ∧ d c = d b ∧ (p = 0 → cl (pull i c) = 0) := by
  cases p with
  | succ p => exact ⟨b, hb, rfl, fun he ↦ (Nat.succ_ne_zero _ he).elim⟩
  | zero =>
    rcases hx.normal (hb.pull i) hd with he | he
    · exact ⟨b, hb, rfl, fun _ ↦ by rw [he, map_zero]⟩
    · refine ⟨_, hb.add (Normal.one U), by rw [map_add, d_unitCo, add_zero], fun _ ↦ ?_⟩
      rw [map_add, pull_unitCo, he, twice_zero, map_zero]

variable (h)

theorem exists_left [Mono g] (hx : ScalarZero X) (hu : Acyclic U) (hv : Acyclic V)
    (hy : Pure (p + 1) y.val) : ∃ x, Nonempty (h.Link p x y) := by
  have hn := Normal.from_class hy
  obtain ⟨z, hz, hd⟩ := (hn.pull g).primitive (by rw [d_pull, y.d_val, map_zero])
    (hv.zero (hn.pull g).pure.on_cl (Nat.succ_pos p))
  obtain ⟨w, hw, hg⟩ := hz.extend g
  let a := y.val + d w
  have ha : Normal (p + 1) a := hn.add hw.diff
  have hc : d a = 0 := by unfold a; rw [map_add, y.d_val, d_d, add_zero]
  have hv' : pull g a = 0 := by
    unfold a
    rw [map_add, ← d_pull, hg, hd, twice_zero]
  obtain ⟨b, hb, hd'⟩ := (ha.pull f).primitive (by rw [d_pull, hc, map_zero])
    (hu.zero (ha.pull f).pure.on_cl (Nat.succ_pos p))
  obtain ⟨c, hc', hc'', he⟩ := reducedPrimitive (i := i) hx hb (by
    rw [d_pull, hd', ← pull_comp, h.comm, pull_comp, hv', map_zero])
  refine ⟨_, ⟨⟨a, c, ha, hc', hc, hv', hc''.trans hd', rfl, ?_, he⟩⟩⟩
  unfold a
  rw [map_add, H.cl_val_eq, cl_d, add_zero]

theorem exists_right [Mono i] [Mono f] (hx : Pure p x.val) (he : p = 0 → x = 0) :
    ∃ y, Nonempty (h.Link p x y) := by
  obtain ⟨b, hb, hi⟩ := (Normal.from_class hx).extend i
  obtain ⟨a, ha, hf, hg⟩ := h.glue hb.diff (by rw [← d_pull, hi, x.d_val])
  have hd : d a = 0 := by
    apply h.ext
    · rw [← d_pull, hf, d_d, map_zero]
    · rw [← d_pull, hg, map_zero, map_zero]
  exact ⟨_, ⟨⟨a, b, ha, hb, hd, hg, hf.symm, by rw [hi, H.cl_val_eq], rfl, he⟩⟩⟩

variable [Mono i] [Mono f] [Mono g]
  (hx : ScalarZero X) (hu : Acyclic U) (hv : Acyclic V)

/-- The reduced suspension isomorphism given by the connecting map. -/
def suspension : Suspension X Y where
  rel n x y := Nonempty (h.Link n x y)
  zero n := ⟨Link.zero h n⟩
  add a b := ⟨a.some.add b.some⟩
  left a b := a.some.left hu hv b.some
  right a b := a.some.right b.some
  target _ _ hn he := by
    obtain ⟨y, u⟩ := h.exists_right hn he
    exact ⟨y, u.some.target, u⟩
  source _ _ hn := by
    obtain ⟨x, u⟩ := h.exists_left hx hu hv hn
    exact ⟨x, u.some.source, u.some.reduced, u⟩
  natural := by intro p q a x y u; exact u.some.action a

include hu hv h in
theorem acyclic (ha : Acyclic X) : Acyclic Y := by
  refine ⟨⟨hu.point.some ≫ f⟩, h.scalar ha.scalar hu.scalar hv.scalar, ?_⟩
  rw [positiveAcyclic_iff]
  intro n a hn _
  obtain ⟨x, u⟩ := h.exists_left ha.scalar hu hv hn.on_cl
  apply u.some.right_zero
  exact (Nat.eq_zero_or_pos n).elim u.some.reduced (ha.zero u.some.source)

end CoverSquare

end TopologyByExample.CellLike
