/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Algebra.Group.Action.Basic
public import Mathlib.Basic.Countable.Basic
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Logic.Equiv.List
import Mathlib.Tactic.Choose

/-!
# Colouring countable actions

If every nonidentity element has only finitely many fixed points, finite patches
of the action can be placed disjointly on the space. We can therefore arrange
for every finite pattern to occur away from every prescribed finite set.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

/-- The first coordinate is used for separation and the second for markers. -/
public abbrev Color := Fin 3 × Fin 3

variable (G : Type) {X : Type} [Group G] [MulAction G X]

/-- Any prescribed finite pattern occurs infinitely often. -/
@[expose] public def Rich (c : X → Color) : Prop :=
  ∀ (t : Finset G) (f : G → Color) (s : Set X), s.Finite →
    ∃ x ∉ s, ∀ g ∈ t, c (g • x) = f g

private theorem patch [Infinite X]
    (fin : ∀ g : G, g ≠ 1 → {x : X | g • x = x}.Finite)
    (t : Finset G) (s d : Set X) (hs : s.Finite) (hd : d.Finite) :
    ∃ x ∉ s, (∀ g : t, g.val • x ∉ d) ∧
      Function.Injective (fun g : t ↦ g.val • x) := by
  let bad (g h : t) := {x : X | g ≠ h ∧ g.val • x = h.val • x}
  have hb (g h : t) : (bad g h).Finite := by
    by_cases e : g = h
    · simp [bad, e]
    refine (fin (h.val⁻¹ * g.val) ?_).subset ?_
    · exact fun hh ↦ e (Subtype.ext (inv_mul_eq_one.mp hh).symm)
    · intro x hx
      change (h.val⁻¹ * g.val) • x = x
      rw [mul_smul, hx.2, inv_smul_smul]
  have hd' (g : t) : ((fun x ↦ g.val • x) ⁻¹' d).Finite :=
    hd.preimage (MulAction.injective _).injOn
  obtain ⟨x, hx⟩ := ((hs.union (finite_iUnion hd')).union
    (finite_iUnion fun g ↦ finite_iUnion (hb g))).exists_notMem
  refine ⟨x, fun h ↦ hx (.inl (.inl h)), fun g h ↦ ?_, fun g h he ↦ ?_⟩
  · exact hx (.inl (.inr (mem_iUnion.mpr ⟨g, h⟩)))
  · by_contra hn
    exact hx (.inr (mem_iUnion.mpr ⟨g, mem_iUnion.mpr ⟨h, hn, he⟩⟩))

/-- There exists a colouring with all finite patterns. -/
public theorem rich_exists (X : Type) [Countable G] [Countable X] [Infinite X]
    [MulAction G X] (fin : ∀ g : G, g ≠ 1 → {x : X | g • x = x}.Finite) :
    ∃ c : X → Color, Rich G c := by
  classical
  let P := (Σ t : Finset G, ↥t → Color) × Finset X
  let : Nonempty P := ⟨⟨⟨∅, fun _ ↦ (0, 0)⟩, ∅⟩⟩
  obtain ⟨a, ha⟩ := exists_surjective_nat P
  let t (n : ℕ) := (a n).1.1
  have step (n : ℕ) (u : ∀ m : ℕ, m < n → X) :
      ∃ x ∉ (a n).2, (∀ (m : ℕ) (hm : m < n) (g : t n) (h : t m),
        g.val • x ≠ h.val • u m hm) ∧
      Function.Injective (fun g : t n ↦ g.val • x) := by
    let d (m : Fin n) := range (fun h : t m.val ↦ h.val • u m.val m.isLt)
    have hd (m : Fin n) : (d m).Finite := finite_range _
    obtain ⟨x, hx, hnew, hi⟩ := patch G fin (t n) _ _
      (a n).2.finite_toSet (finite_iUnion hd)
    exact ⟨x, hx, fun m hm g h e ↦ hnew g (mem_iUnion.mpr ⟨⟨m, hm⟩, h, e.symm⟩), hi⟩
  choose pick hp using step
  let p := WellFoundedLT.fix (motive := fun _ ↦ X) pick
  have h (n : ℕ) : p n ∉ (a n).2 ∧ (∀ m < n, ∀ (g : t n) (j : t m),
      g.val • p n ≠ j.val • p m) ∧
      Function.Injective (fun g : t n ↦ g.val • p n) := by
    rw [show p n = pick n (fun m _ ↦ p m) from WellFoundedLT.fix_eq _ n]
    exact hp n (fun m _ ↦ p m)
  let z (i : Σ n, ↥(t n)) := i.2.val • p i.1
  have hz : Function.Injective z := by
    rintro ⟨n, g⟩ ⟨m, j⟩ e
    rcases lt_trichotomy n m with l | rfl | l
    · exact ((h m).2.1 n l j g e.symm).elim
    · exact congrArg (Sigma.mk n) ((h n).2.2 e)
    · exact ((h n).2.1 m l g j e).elim
  let w (i : Σ n, ↥(t n)) := (a i.1).1.2 i.2
  let c := Function.extend z w (fun _ ↦ (0, 0))
  have realizes (q : P) : ∃ x ∉ q.2, ∀ g : q.1.1, c (g.val • x) = q.1.2 g := by
    obtain ⟨n, rfl⟩ := ha q
    exact ⟨p n, (h n).1, fun g ↦ hz.extend_apply w (fun _ ↦ (0, 0)) ⟨n, g⟩⟩
  refine ⟨c, fun u f s hs ↦ ?_⟩
  obtain ⟨x, hx, he⟩ := realizes ⟨⟨u, fun g ↦ f g.val⟩, hs.toFinset⟩
  exact ⟨x, fun hh ↦ hx (hs.mem_toFinset.mpr hh), fun g hg ↦ he ⟨g, hg⟩⟩

end TopologyByExample.OpenProblems.Resolved.ContactRigid
