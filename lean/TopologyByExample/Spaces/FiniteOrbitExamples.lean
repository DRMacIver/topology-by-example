/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.Sum
public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# Finite examples for homeomorphism actions

Two levels indexed by the same finite set can be joined by a matching or by every
possible edge. Permutations of the indices give automorphisms in either case.
In the matching case we can add an isolated point to force a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FiniteOrbitExamples

open FinitePoset Topology.IsUpperSet

private inductive Point (D E : Type) (full : Bool) where
  | lo (d : D)
  | hi (d : D)
  | extra (e : E)

open Point

variable {D E : Type} {c : Bool}

private instance [Finite D] [Finite E] : Finite (Point D E c) := by
  let := Fintype.ofFinite D
  let := Fintype.ofFinite E
  let f : D ⊕ D ⊕ E → Point D E c := Sum.elim lo (Sum.elim hi extra)
  apply Finite.of_surjective f
  rintro (d | d | e)
  · exact ⟨.inl d, rfl⟩
  · exact ⟨.inr (.inl d), rfl⟩
  · exact ⟨.inr (.inr e), rfl⟩

private instance : PartialOrder (Point D E c) where
  le x y := x = y ∨ ∃ i j : D, x = lo i ∧ y = hi j ∧ (c = true ∨ i = j)
  le_refl _ := Or.inl rfl
  le_trans := by
    rintro _ _ _ (rfl | ⟨_, _, rfl, rfl, _⟩) h
    · exact h
    rcases h with rfl | ⟨_, _, h, _⟩
    · exact Or.inr ⟨_, _, rfl, rfl, by assumption⟩
    · cases h
  le_antisymm := by
    rintro _ _ (rfl | ⟨_, _, rfl, rfl, _⟩) h
    · rfl
    rcases h with h | ⟨_, _, h, _⟩ <;> cases h

private instance : TopologicalSpace (Point D E c) := Topology.upperSet _

private instance : Topology.IsUpperSet (Point D E c) := ⟨rfl⟩

private instance : T0Space (Point D E c) := by
  apply (t0Space_iff_inseparable _).mpr
  intro x y h
  exact le_antisymm (specializes_iff_le.mp h.ge) (specializes_iff_le.mp h.le)

private theorem lower_le (d : D) : (lo d : Point D E c) ≤ hi d :=
  Or.inr ⟨_, _, rfl, rfl, Or.inr rfl⟩

private theorem not_open (d : D) : ¬ OpenOrbitsSpace (Point D E c) := by
  intro h
  obtain ⟨e, he⟩ := (isOpen_iff_isUpperSet.mp (h.out (lo d))) (lower_le d)
    ⟨Homeomorph.refl _, rfl⟩
  have hle : e (lo d) ≤ e (hi d) := (preservesOrder_toEquiv e _ _).mpr (lower_le d)
  rw [he] at hle
  rcases hle with h' | ⟨_, _, h', _⟩
  · cases e.injective (he.trans h')
  · cases h'

private def move (p : Equiv.Perm D) : Point D E c → Point D E c
  | lo d => lo (p d)
  | hi d => hi (p d)
  | extra e => extra e

private def action (p : Equiv.Perm D) : Equiv.Perm (Point D E c) where
  toFun := move p
  invFun := move p.symm
  left_inv := by rintro (_ | _ | _) <;> simp [move]
  right_inv := by rintro (_ | _ | _) <;> simp [move]

private theorem preserves (p : Equiv.Perm D) :
    PreservesOrder (action (E := E) (c := c) p) := by
  have mono (q : Equiv.Perm D) : Monotone (move (E := E) (c := c) q) := by
    rintro _ _ (rfl | ⟨i, j, rfl, rfl, h⟩)
    · exact le_rfl
    · exact Or.inr ⟨_, _, rfl, rfl, h.imp_right (congrArg q)⟩
  intro x y
  refine ⟨fun h ↦ ?_, fun h ↦ mono p h⟩
  have h' : (action p).symm (action p x) ≤ (action p).symm (action p y) := mono p.symm h
  simpa only [Equiv.symm_apply_apply] using h'

private theorem nonabelian : ¬ AbelianHomeomorphismGroup (Point (Fin 3) E c) := by
  intro h
  have he := abelianHomeomorphismGroup_iff.mp h _ _ (preserves (Equiv.swap 0 1))
    (preserves (Equiv.swap 1 2)) (lo 0)
  change (lo ((Equiv.swap 0 1) ((Equiv.swap 1 2) 0)) : Point (Fin 3) E c) =
    lo ((Equiv.swap 1 2) ((Equiv.swap 0 1) 0)) at he
  exact (by decide : (Equiv.swap (0 : Fin 3) 1) ((Equiv.swap 1 2) 0) ≠
    (Equiv.swap 1 2) ((Equiv.swap 0 1) 0)) (Point.lo.inj he)

private theorem no_fixed (p : Equiv.Perm D) (hp : ∀ d, p d ≠ d) :
    ¬ HomeomorphismFixedPointProperty (Point D Empty c) := by
  intro h
  obtain ⟨x, hx⟩ := homeomorphismFixedPointProperty_iff.mp h _ (preserves p)
  cases x with
  | lo d => exact hp d (Point.lo.inj hx)
  | hi d => exact hp d (Point.hi.inj hx)
  | extra e => exact e.elim

private theorem disconnected (i : D) (x : Point D E false) (hl : x ≠ lo i) (hh : x ≠ hi i) :
    ¬ PreconnectedSpace (Point D E false) := by
  let s : Set (Point D E false) := {y | y = lo i ∨ y = hi i}
  have hc : IsClopen s := by
    constructor
    · apply isClosed_iff_isLower.mpr
      rintro _ _ (rfl | ⟨d, e, rfl, rfl, h⟩) hx
      · exact hx
      · have hx : e = i := by simpa [s] using hx
        exact Or.inl (congrArg lo ((h.resolve_left (by decide)).trans hx))
    · apply isOpen_iff_isUpperSet.mpr
      rintro _ _ (rfl | ⟨d, e, rfl, rfl, h⟩) hx
      · exact hx
      · have hx : d = i := by simpa [s] using hx
        exact Or.inr (congrArg hi ((h.resolve_left (by decide)).symm.trans hx))
  intro h
  rcases preconnectedSpace_iff_clopen.mp h s hc with hs | hs
  · have : lo i ∈ s := Or.inl rfl
    rw [hs] at this
    exact this
  · have : x ∈ s := hs.symm ▸ Set.mem_univ x
    exact this.elim hl hh

private theorem connected (i : D) : PreconnectedSpace (Point D Empty true) := by
  apply preconnectedSpace_iff_clopen.mpr
  intro s hs
  have mem (a b : D) : lo a ∈ s ↔ hi b ∈ s := by
    have h : (lo a : Point D Empty true) ≤ hi b := Or.inr ⟨_, _, rfl, rfl, Or.inl rfl⟩
    exact ⟨isOpen_iff_isUpperSet.mp hs.2 h, isClosed_iff_isLower.mp hs.1 h⟩
  have all (x : Point D Empty true) : x ∈ s ↔ lo i ∈ s := by
    cases x with
    | lo a => exact (mem a i).trans (mem i i).symm
    | hi a => exact (mem i a).symm
    | extra e => exact e.elim
  by_cases h : lo i ∈ s
  · exact Or.inr (Set.eq_univ_of_forall fun x ↦ (all x).mpr h)
  · exact Or.inl (Set.eq_empty_of_forall_notMem fun x hx ↦ h ((all x).mp hx))

private def cycle : Equiv.Perm (Fin 3) := (Equiv.swap 0 1).trans (Equiv.swap 1 2)

/-- Three disjoint Sierpiński spaces. -/
theorem row_01101100001000000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬ AbelianHomeomorphismGroup X ∧ ¬ OpenOrbitsSpace X ∧
      ¬ HomeomorphismFixedPointProperty X ∧ ¬ PreconnectedSpace X ∧ Finite X :=
  ⟨Point (Fin 3) Empty false, inferInstance, inferInstance, nonabelian, not_open 0,
    no_fixed cycle (by decide), disconnected 0 (hi 1) (by simp) (by simp), inferInstance⟩

/-- Two three-element antichains, with each lower point below every upper point. -/
theorem row_01101100001000000011001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬ AbelianHomeomorphismGroup X ∧ ¬ HomeomorphismFixedPointProperty X ∧
      PreconnectedSpace X ∧ Finite X :=
  ⟨Point (Fin 3) Empty true, inferInstance, inferInstance, nonabelian,
    no_fixed cycle (by decide), connected 0, inferInstance⟩

private theorem edge (e : Point D E false ≃ₜ Point D E false) (i : D) :
    ∃ j, e (lo i) = lo j ∧ e (hi i) = hi j := by
  have h : e (lo i) ≤ e (hi i) := (preservesOrder_toEquiv e _ _).mpr (lower_le i)
  rcases h with h | ⟨j, k, hj, hk, h⟩
  · cases e.injective h
  · obtain rfl := h.resolve_left (by decide)
    exact ⟨j, hj, hk⟩

private theorem fixed_extra [Subsingleton E] (e : Point D E false ≃ₜ Point D E false)
    (x : E) : e (extra x) = extra x := by
  cases hx : e (extra x) with
  | lo i =>
    obtain ⟨j, hj, _⟩ := edge e.symm i
    rw [← hx, e.symm_apply_apply] at hj
    cases hj
  | hi i =>
    obtain ⟨j, _, hj⟩ := edge e.symm i
    rw [← hx, e.symm_apply_apply] at hj
    cases hj
  | extra y => exact congrArg extra (Subsingleton.elim y x)

private theorem on_edges (e : Point D E false ≃ₜ Point D E false) :
    ∃ f : D → D, Function.Injective f ∧ ∀ i, e (lo i) = lo (f i) ∧ e (hi i) = hi (f i) := by
  obtain ⟨f, hf⟩ := Classical.axiomOfChoice (edge e)
  refine ⟨f, ?_, hf⟩
  intro i j h
  exact Point.lo.inj (e.injective ((hf i).1.trans ((congrArg lo h).trans (hf j).1.symm)))

private theorem abelian [Subsingleton E] : AbelianHomeomorphismGroup (Point Bool E false) := by
  constructor
  intro e g
  obtain ⟨f, hf, hfe⟩ := on_edges e
  obtain ⟨k, hk, hkg⟩ := on_edges g
  have comm : ∀ u v : Bool → Bool, Function.Injective u → Function.Injective v →
      ∀ i, v (u i) = u (v i) := by decide
  apply Homeomorph.ext
  intro x
  change g (e x) = e (g x)
  cases x with
  | lo d => rw [(hfe d).1, (hkg d).1, (hkg _).1, (hfe _).1, comm f k hf hk]
  | hi d => rw [(hfe d).2, (hkg d).2, (hkg _).2, (hfe _).2, comm f k hf hk]
  | extra x => rw [fixed_extra e, fixed_extra g, fixed_extra e]

/-- Three disjoint Sierpiński spaces and an isolated point. -/
theorem row_01101100001010000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬ AbelianHomeomorphismGroup X ∧ ¬ OpenOrbitsSpace X ∧
      HomeomorphismFixedPointProperty X ∧ ¬ PreconnectedSpace X ∧ Finite X :=
  ⟨Point (Fin 3) Unit false, inferInstance, inferInstance, nonabelian, not_open 0,
    ⟨fun e ↦ ⟨extra (), fixed_extra e ()⟩⟩,
    disconnected 0 (extra ()) (by simp) (by simp), inferInstance⟩

/-- Two disjoint Sierpiński spaces. -/
theorem row_01111100001000000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ AbelianHomeomorphismGroup X ∧ ¬ OpenOrbitsSpace X ∧
      ¬ HomeomorphismFixedPointProperty X ∧ ¬ PreconnectedSpace X ∧ Finite X :=
  ⟨Point Bool Empty false, inferInstance, inferInstance, abelian, not_open false,
    no_fixed (Equiv.swap true false) (by decide),
    disconnected false (hi true) (by simp) (by simp), inferInstance⟩

/-- Two disjoint Sierpiński spaces and an isolated point. -/
theorem row_01111100001010000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬ RigidSpace X ∧ AbelianHomeomorphismGroup X ∧ ¬ OpenOrbitsSpace X ∧
      HomeomorphismFixedPointProperty X ∧ ¬ PreconnectedSpace X ∧ Finite X := by
  refine ⟨Point Bool Unit false, inferInstance, inferInstance, ?_, abelian, not_open false,
    ⟨fun e ↦ ⟨extra (), fixed_extra e ()⟩⟩,
    disconnected false (extra ()) (by simp) (by simp), inferInstance⟩
  intro h
  have he := rigidSpace_iff.mp h _ (preserves (Equiv.swap true false)) (lo true)
  exact (by decide : Equiv.swap true false true ≠ true) (Point.lo.inj he)

/-- One Sierpiński space and an isolated point. -/
theorem row_11111100001010000010001 :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ RigidSpace X ∧ ¬ PreconnectedSpace X ∧ Finite X := by
  refine ⟨Point Unit Unit false, inferInstance, inferInstance, ?_,
    disconnected () (extra ()) (by simp) (by simp), inferInstance⟩
  constructor
  intro e
  apply Homeomorph.ext
  intro x
  obtain ⟨⟨⟩, hl, hh⟩ := edge e ()
  cases x with
  | lo i => exact hl
  | hi i => exact hh
  | extra i => exact fixed_extra e i

end TopologyByExample.FiniteOrbitExamples
