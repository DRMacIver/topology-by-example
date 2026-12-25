/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.TwoLevel
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Algebra.Order.Field

/-!
# Rows of isolated points

The space `Sp s u` has isolated points `t ξ j`, points `a n` that are limits of the row of all
`t ξ j` with `s ξ j = n`, and points `x ξ` that are limits of the sequence `t ξ j` along the
ultrafilter `u ξ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.RowSpace

/-- The points: `a n` is the limit of a row, `t ξ j` is isolated, and `x ξ` is the limit of a
sequence along an ultrafilter. -/
inductive Sp {Ξ : Type} (s : Ξ → ℕ → ℕ) (u : Ξ → Ultrafilter ℕ) : Type
  /-- The limit of a row. -/
  | a (n : ℕ)
  /-- An isolated point. -/
  | t (ξ : Ξ) (j : ℕ)
  /-- The limit of a sequence along an ultrafilter. -/
  | x (ξ : Ξ)

variable {Ξ : Type} {s : Ξ → ℕ → ℕ} {u : Ξ → Ultrafilter ℕ}

namespace Sp

/-- The punctured neighbourhoods of a point. -/
def filt : Sp s u → Filter (Sp s u)
  | a n => map (fun p : Ξ × ℕ ↦ t p.1 p.2) (cofinite ⊓ 𝓟 {p | s p.1 p.2 = n})
  | t _ _ => ⊥
  | x ξ => map (t ξ) (u ξ)

instance : TopologicalSpace (Sp s u) := TwoLevel.topology filt

/-- The row of a point. -/
def row : Sp s u → Option ℕ
  | a n => some n
  | t ξ j => some (s ξ j)
  | x _ => none

theorem mem_filt_a {n : ℕ} {U : Set (Sp s u)} :
    U ∈ filt (a n) ↔ {p : Ξ × ℕ | s p.1 p.2 = n ∧ t p.1 p.2 ∉ U}.Finite := by
  simp only [filt, mem_map, mem_inf_principal, mem_cofinite]
  refine iff_of_eq (congrArg _ ?_)
  ext p
  simp

theorem filt_bot (p : Sp s u) : ∀ᶠ q in filt p, filt q = ⊥ := by
  cases p with
  | a n => exact eventually_map.mpr (Eventually.of_forall fun _ ↦ rfl)
  | t ξ j => trivial
  | x ξ => exact eventually_map.mpr (Eventually.of_forall fun _ ↦ rfl)

theorem nhds_eq (p : Sp s u) : 𝓝 p = pure p ⊔ filt p := TwoLevel.nhds_eq filt_bot p

/-- For an infinite sequence without repetitions, a finite set of indices meets a row in finitely
many points. -/
theorem finite_row (hs : ∀ ξ, Function.Injective (s ξ)) {T : Set Ξ} (hT : T.Finite) (n : ℕ) :
    {p : Ξ × ℕ | s p.1 p.2 = n ∧ p.1 ∈ T}.Finite := by
  refine Set.Finite.of_finite_image (f := Prod.fst) (hT.subset ?_) ?_
  · rintro _ ⟨p, hp, rfl⟩
    exact hp.2
  · rintro ⟨ξ, i⟩ hp ⟨η, j⟩ hq (rfl : ξ = η)
    exact Prod.ext rfl (hs ξ (hp.1.trans hq.1.symm))

/-- Each set in a free ultrafilter is infinite. -/
theorem eventually_notMem (hu : ∀ ξ, (u ξ : Filter ℕ) ≤ cofinite) (ξ : Ξ) {J : Set ℕ}
    (hJ : J.Finite) : ∀ᶠ j in (u ξ : Filter ℕ), j ∉ J :=
  hu ξ hJ.compl_mem_cofinite

theorem singleton_compl (hu : ∀ ξ, (u ξ : Filter ℕ) ≤ cofinite) (p q : Sp s u) :
    {p}ᶜ ∈ filt q := by
  cases q with
  | a n =>
    refine mem_filt_a.mpr ?_
    cases p with
    | t ξ j =>
      refine (finite_singleton (ξ, j)).subset ?_
      rintro ⟨η, k⟩ ⟨-, h⟩
      simpa using h
    | _ => simp
  | t ξ j => trivial
  | x ξ =>
    cases p with
    | t η j =>
      refine mem_map.mpr (mem_of_superset (eventually_notMem hu ξ (finite_singleton j)) ?_)
      intro k hk h
      simp only [mem_singleton_iff, t.injEq] at h
      exact hk h.2
    | _ => exact mem_map.mpr (Eventually.of_forall (by simp))

/-- The space is a Tychonoff space. -/
theorem t35Space (hs : ∀ ξ, Function.Injective (s ξ))
    (hu : ∀ ξ, (u ξ : Filter ℕ) ≤ cofinite) : T35Space (Sp s u) := by
  let D : Sp s u → Set (Sp s u) := fun p ↦ match p with
    | a n => {q | ∃ ξ j, s ξ j = n ∧ q = t ξ j}
    | t _ _ => ∅
    | x ξ => range (t ξ)
  refine TwoLevel.t35Space filt_bot (singleton_compl hu) D (fun p ↦ ?_) (fun p q hpq ↦ ?_)
  · cases p with
    | a n =>
      refine mem_filt_a.mpr (finite_empty.subset ?_)
      rintro p ⟨h, h'⟩
      exact h' ⟨p.1, p.2, h, rfl⟩
    | t ξ j => trivial
    | x ξ => exact mem_map.mpr (Eventually.of_forall fun j ↦ ⟨j, rfl⟩)
  · cases p with
    | t ξ j => simp [D]
    | a n =>
      cases q with
      | a m =>
        refine mem_filt_a.mpr (finite_empty.subset ?_)
        rintro p ⟨h, h'⟩
        obtain ⟨ξ, j, hj, he⟩ := notMem_compl_iff.mp h'
        obtain ⟨h1, h2⟩ := t.inj he
        exact hpq (by rw [← hj, ← h, h1, h2])
      | t η j => trivial
      | x η =>
        have h : ∀ᶠ j in (u η : Filter ℕ), s η j ≠ n :=
          ((hs η).tendsto_cofinite.mono_left (hu η)).eventually
            (finite_singleton n).compl_mem_cofinite
        refine mem_map.mpr (h.mono fun j hj ↦ ?_)
        rintro ⟨ξ, k, hk, he⟩
        obtain ⟨h1, h2⟩ := t.inj he
        exact hj (by rw [h1, h2, hk])
    | x ξ =>
      cases q with
      | a m =>
        refine mem_filt_a.mpr ((finite_row hs (finite_singleton ξ) m).subset ?_)
        rintro p ⟨h, h'⟩
        obtain ⟨j, hj⟩ := notMem_compl_iff.mp h'
        exact ⟨h, (t.inj hj).1.symm⟩
      | t η j => trivial
      | x η =>
        refine mem_map.mpr (Eventually.of_forall fun j ↦ ?_)
        rintro ⟨k, hk⟩
        exact hpq (by rw [(t.inj hk).1])

/-- Continuity of a map on the space. -/
theorem continuous_iff {Z : Type*} [TopologicalSpace Z] {g : Sp s u → Z} :
    Continuous g ↔
      (∀ n, Tendsto (fun p : Ξ × ℕ ↦ g (t p.1 p.2)) (cofinite ⊓ 𝓟 {p | s p.1 p.2 = n})
        (𝓝 (g (a n)))) ∧
      ∀ ξ, Tendsto (fun j ↦ g (t ξ j)) (u ξ) (𝓝 (g (x ξ))) := by
  have h (p : Sp s u) : ContinuousAt g p ↔ Tendsto g (filt p) (𝓝 (g p)) := by
    rw [ContinuousAt, nhds_eq, tendsto_sup, and_iff_right (tendsto_pure_nhds g p)]
  rw [continuous_iff_continuousAt]
  constructor
  · exact fun H ↦ ⟨fun n ↦ tendsto_map'_iff.mp ((h _).mp (H (a n))),
      fun ξ ↦ tendsto_map'_iff.mp ((h _).mp (H (x ξ)))⟩
  · rintro ⟨h1, h2⟩ (n | ⟨ξ, j⟩ | ξ)
    · exact (h _).mpr (tendsto_map'_iff.mpr (h1 n))
    · exact (h _).mpr tendsto_bot
    · exact (h _).mpr (tendsto_map'_iff.mpr (h2 ξ))

/-- A function is continuous if it is constant on almost all of each row and along each of the
ultrafilters. -/
theorem continuous_of_eventually {Z : Type*} [TopologicalSpace Z] {g : Sp s u → Z}
    (h1 : ∀ n, {p : Ξ × ℕ | s p.1 p.2 = n ∧ g (t p.1 p.2) ≠ g (a n)}.Finite)
    (h2 : ∀ ξ, ∀ᶠ j in (u ξ : Filter ℕ), g (t ξ j) = g (x ξ)) : Continuous g := by
  refine continuous_iff.mpr ⟨fun n ↦ ?_, fun ξ ↦ ?_⟩
  · refine tendsto_nhds_of_eventually_eq (mem_inf_principal.mpr ?_)
    refine mem_cofinite.mpr ((h1 n).subset fun p hp ↦ ?_)
    simpa using hp
  · exact tendsto_nhds_of_eventually_eq (h2 ξ)

/-- The row of a point tends to infinity along each of the ultrafilters. -/
theorem tendsto_row (hs : ∀ ξ, Function.Injective (s ξ))
    (hu : ∀ ξ, (u ξ : Filter ℕ) ≤ cofinite) (ξ : Ξ) : Tendsto (s ξ) (u ξ) atTop := by
  rw [← Nat.cofinite_eq_atTop]
  exact (hs ξ).tendsto_cofinite.mono_left (hu ξ)

end Sp

end TopologyByExample.OpenProblems.Resolved.RowSpace
