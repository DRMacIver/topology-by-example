/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Coding compact dynamical systems by a full shift

An orbit is recorded by observing one continuous symbol at each step. Existence of
every itinerary follows from the possibility of prepending one symbol at a time.
For uniqueness it suffices that a continuous function separating points increases
strictly on distinct pairs having the same symbol. There is no uniform expansion
constant and no triangle inequality to check.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set

namespace TopologyByExample.SymbolicDynamics

variable {X A : Type*} [TopologicalSpace X] [TopologicalSpace A]
variable {f : X → X} {p : X → A}

/-- The observations of a forward orbit, beginning at time zero. -/
def itinerary (f : X → X) (p : X → A) (x : X) (n : ℕ) : A := p (f^[n] x)

omit [TopologicalSpace X] [TopologicalSpace A] in
/-- Advancing the system drops the first symbol. -/
theorem itinerary_map (f : X → X) (p : X → A) (x : X) (n : ℕ) :
    itinerary f p (f x) n = itinerary f p x (n + 1) := rfl

/-- Each finite-time observation is continuous. -/
theorem continuous_itinerary (hf : Continuous f) (hp : Continuous p) :
    Continuous (itinerary f p) :=
  continuous_pi fun n ↦ hp.comp (hf.iterate n)

omit [TopologicalSpace X] [TopologicalSpace A] in
/-- If any symbol can be prepended, any finite word can be realised. -/
theorem exists_prefix [Nonempty X] (h : ∀ a y, ∃ x, p x = a ∧ f x = y)
    (u : ℕ → A) (n : ℕ) : ∃ x, ∀ i < n, itinerary f p x i = u i := by
  induction n generalizing u with
  | zero => exact ⟨Classical.arbitrary _, fun _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩
  | succ n ih =>
    obtain ⟨y, hy⟩ := ih (fun k ↦ u (k + 1))
    obtain ⟨x, hx, rfl⟩ := h (u 0) y
    refine ⟨x, ?_⟩
    rintro (_ | i) hi
    · exact hx
    · exact hy i (Nat.lt_of_succ_lt_succ hi)

variable [CompactSpace X] [T2Space A]

/-- Compactness turns finite realisability into realisability of every itinerary. -/
theorem surjective_itinerary [Nonempty X] (hf : Continuous f) (hp : Continuous p)
    (h : ∀ a y, ∃ x, p x = a ∧ f x = y) : Surjective (itinerary f p) := by
  intro u
  let C := fun n : ℕ ↦ {x | ∀ i < n, itinerary f p x i = u i}
  have hcl (n : ℕ) : IsClosed (C n) := by
    simp only [C, ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq (hp.comp (hf.iterate i)) continuous_const
  have hsub (n : ℕ) : C (n + 1) ⊆ C n := fun _ hx i hi ↦ hx i (Nat.lt_succ_of_lt hi)
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed C
    hsub (fun n ↦ exists_prefix h u n) (hcl 0).isCompact hcl
  exact ⟨x, funext fun i ↦ mem_iInter.mp hx (i + 1) i (Nat.lt_succ_self i)⟩

/-- Strict increase on pairs with a common symbol makes the itinerary injective.
Maximise on the compact set of pairs with equal itineraries. -/
theorem injective_itinerary (hf : Continuous f) (hp : Continuous p) {d : X → X → ℝ}
    (hd : Continuous (uncurry d)) (hzero : ∀ x, d x x = 0)
    (hpos : ∀ x y, x ≠ y → 0 < d x y)
    (hinc : ∀ x y, p x = p y → x ≠ y → d x y < d (f x) (f y)) :
    Injective (itinerary f p) := by
  intro x y hxy
  by_contra hne
  let S := {z : X × X | itinerary f p z.1 = itinerary f p z.2}
  have hc := continuous_itinerary hf hp
  have hs : IsCompact S := (isClosed_eq (hc.comp continuous_fst)
    (hc.comp continuous_snd)).isCompact
  obtain ⟨⟨a, b⟩, hab, hmax⟩ :=
    hs.exists_isMaxOn (show S.Nonempty from ⟨(x, y), hxy⟩) hd.continuousOn
  change itinerary f p a = itinerary f p b at hab
  have hne' : a ≠ b := by
    intro he
    have hle : d x y ≤ d a b := hmax (show (x, y) ∈ S from hxy)
    rw [he, hzero] at hle
    exact (hpos _ _ hne).not_ge hle
  have hfS : (f a, f b) ∈ S := funext fun n ↦ congrFun hab (n + 1)
  exact (hinc a b (congrFun hab 0) hne').not_ge (hmax hfS)

/-- Disjoint inverse branches covering a nonempty compact space give a conjugacy to
the full one-sided shift provided each branch strictly decreases a continuous
function separating points. -/
theorem exists_homeomorph_shift [Nonempty X] [T2Space X] [Finite A]
    (hf : Continuous f) (g : A → X → X) (hg : ∀ a, Continuous (g a))
    (hr : ∀ a x, f (g a x) = x) (hu : ∀ x, ∃! a, g a (f x) = x)
    {d : X → X → ℝ} (hd : Continuous (uncurry d)) (hzero : ∀ x, d x x = 0)
    (hpos : ∀ x y, x ≠ y → 0 < d x y)
    (hdec : ∀ a x y, x ≠ y → d (g a x) (g a y) < d x y) :
    ∃ e : X ≃ₜ (ℕ → A), (∀ x n, e (f x) n = e x (n + 1)) ∧
      ∀ a x, e (g a x) 0 = a := by
  choose p hp huniq using hu
  have hiff (x : X) (a : A) : p x = a ↔ g a (f x) = x :=
    ⟨fun h ↦ h ▸ hp x, fun h ↦ (huniq x a h).symm⟩
  have hcont : Continuous p := by
    rw [continuous_iff_isClosed]
    intro s _
    have heq : p ⁻¹' s = ⋃ a ∈ s, {x | g a (f x) = x} := by
      ext x
      simp only [mem_preimage, mem_iUnion, mem_ofPred_eq, ← hiff]
      exact ⟨fun h ↦ ⟨_, h, rfl⟩, fun ⟨a, ha, h⟩ ↦ h.symm ▸ ha⟩
    rw [heq]
    exact (Set.toFinite s).isClosed_biUnion fun a _ ↦ isClosed_eq ((hg a).comp hf) continuous_id
  have hprefix (a : A) (x : X) : p (g a x) = a := (hiff _ _).mpr (by rw [hr])
  have hsurj := surjective_itinerary hf hcont fun a y ↦ ⟨g a y, hprefix a y, hr a y⟩
  have hinj : Injective (itinerary f p) := by
    refine injective_itinerary hf hcont hd hzero hpos ?_
    intro x y hxy hne
    have hgy := (hiff y (p x)).mp hxy.symm
    have hne' : f x ≠ f y := fun h ↦ hne ((hp x).symm.trans ((congrArg (g (p x)) h).trans hgy))
    simpa only [hp x, hgy] using hdec (p x) (f x) (f y) hne'
  let E := Equiv.ofBijective _ (show Bijective (itinerary f p) from ⟨hinj, hsurj⟩)
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := E) (continuous_itinerary hf hcont),
    itinerary_map f p, hprefix⟩

end TopologyByExample.SymbolicDynamics
