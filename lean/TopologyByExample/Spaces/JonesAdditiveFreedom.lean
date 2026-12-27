/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveCritical
public import TopologyByExample.Spaces.JonesAdditiveEncoding
public import TopologyByExample.Spaces.JonesAdditiveLinearization

/-!
# Freedom at all but countably many inputs

For each old finite schema, avoid the critical values of its coordinate
projections. At a remaining input a tangent direction can adjust a
height while preserving all old equations in that schema.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff
open JonesGraph

variable {A : Set Law} {n k : ℕ}

namespace Schema

variable (p : Schema A n k)

/-- The exceptional real values for the old equations of one schema. -/
def exceptional : Set ℝ :=
  ⋃ i : Fin n, {t | ∃ z ∈ p.old, z i = t ∧ ∀ v, Tangent p.old z v → v i = 0}

theorem countable_exceptional : p.exceptional.Countable := by
  apply countable_iUnion
  intro i
  have h : ContDiff ℝ ω (fun z : Vec n ↦ z i) := contDiff_apply ℝ _ i
  refine (regular_values p.old h).mono ?_
  rintro _ ⟨z, hz, rfl, ht⟩
  refine ⟨z, hz, rfl, fun v hv ↦ ?_⟩
  rw [(hasFDerivAt_apply (𝕜 := ℝ) i z).fderiv]
  exact ht v hv

theorem pin_exceptional {q : Plane} {z : Vec n} {a : Vec k}
    (hs : Solvable A) (hi : Injective z) (ho : p.obstruction (.pin q) z a) :
    q.1 ∈ p.exceptional := by
  obtain ⟨f, hf⟩ := hs
  have hz := p.solves_old ho.1
  have hnew : ∃ r, p.label r = none := by
    by_contra! hn
    apply p.contradiction ho (f ∘ z)
    intro r
    cases h : p.label r with
    | none => exact (hn r h).elim
    | some u =>
      have he : p.law (.pin q) r = u := by simp [law, h]
      rw [residual, he]
      exact hf _ u.property _ _ _ (hz r u h)
  have hx (r) (hr : p.label r = none) : z (p.i r) = q.1 := by
    simpa [law, hr, Law.test, sub_eq_zero] using ho.1 r
  obtain ⟨r, hr⟩ := hnew
  apply mem_iUnion.mpr
  refine ⟨p.i r, z, hz, hx r hr, fun v hv ↦ ?_⟩
  by_contra hn
  let c := (q.2 - f q.1) / v (p.i r)
  apply p.contradiction ho (fun i ↦ f (z i) + c * v i)
  intro s
  cases h : p.label s with
  | some u => exact p.shifted hf hz hv h _ _
  | none =>
    have he : p.i s = p.i r := hi ((hx s h).trans (hx r hr).symm)
    have hl : p.law (.pin q) s = .pin q := by simp [law, h]
    rw [residual, hl, Law.residual, Law.linear, Law.offset, he, hx r hr]
    dsimp [c]
    rw [div_mul_cancel₀ _ hn]
    ring

end Schema

/-- All but countably many inputs admit any prescribed output while
retaining the previous system of graph constraints. -/
theorem countable_exceptions (hs : Solvable A) (hc : A.Countable) :
    {x : ℝ | ∃ y, ¬Solvable (insert (.pin (x, y)) A)}.Countable := by
  have : Countable A := hc.to_subtype
  apply (countable_iUnion (fun n ↦ countable_iUnion (fun k ↦
    countable_iUnion (fun p : Schema A n k ↦ p.countable_exceptional)))).mono
  rintro x ⟨y, hy⟩
  obtain ⟨n, k, p, z, a, hi, ho⟩ := Row.failed hy
  exact mem_iUnion₂.mpr ⟨n, k, mem_iUnion.mpr ⟨p, p.pin_exceptional hs hi ho⟩⟩

end TopologyByExample.JonesAdditive
