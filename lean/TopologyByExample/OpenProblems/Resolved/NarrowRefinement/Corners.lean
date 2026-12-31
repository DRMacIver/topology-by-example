/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NarrowRefinement.Uniform
public import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# Selecting a small family of translating neighborhoods

The closing argument in `LindelofGroupCellularity`, by Deklan Webster, supplies a family of at
most continuum many boxes meeting every prescribed box. The two-sided colours allow this
argument to work for ω-narrow groups. The proof of `corners` is adapted from the lemma `corner`
of that file.

The file adapted here was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster. This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NarrowRefinement

open TopologicalSpace

/-- For each row there is a matching corner in a fixed small set of rows.
Adapted from the corner argument of Deklan Webster in LindelofGroupCellularity. -/
theorem corners {I : Type} (f : I → I → ℕ) :
    ∃ H : Set I, #H ≤ 𝔠 ∧ ∀ c, ∃ a ∈ H, ∃ b, f a b = f a c ∧ f c b = f c a := by
  classical
  cases isEmpty_or_nonempty I with
  | inl h => exact ⟨∅, by simp, fun c ↦ (h.false c).elim⟩
  | inr h =>
    let col (s : ℕ → I) (b : I) := fun n ↦ f (s n) b
    let F (s : ℕ → I) := range (invFun (col s))
    have hF (s) : #(F s) ≤ 𝔠 := by
      refine mk_range_le.trans ?_
      rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]
    obtain ⟨H, hi, hH, hcl⟩ := CardinalFunctions.CountableSpread.exists_closed_under
      aleph0_le_continuum continuum_power_aleph0 F hF (Classical.choice h)
    refine ⟨H, hH, fun c ↦ ?_⟩
    let g : H → ℕ := fun a ↦ f c a
    have : Nonempty H := ⟨⟨_, hi⟩⟩
    let s : ℕ → I := fun n ↦ (invFun g n).val
    let b := invFun (col s) (col s c)
    have hb : b ∈ H := hcl s (fun n ↦ (invFun g n).property) (mem_range_self _)
    let n := f c b
    exact ⟨s n, (invFun g n).property, b, congrFun (apply_invFun_apply (f := col s)
      (a := c)) n, (apply_invFun_apply (f := g) (a := (⟨b, hb⟩ : H))).symm⟩

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- An identity neighborhood and the points at which two of its translates fit into O. -/
abbrev Spot (O : Set G) :=
  {p : G × N G // ∀ v ∈ p.2.val, ∀ w ∈ p.2.val, p.1 * v * w ∈ O}

theorem fit {O : Set G} (hO : IsOpen O) {x : G} (hx : x ∈ O) :
    ∃ V : N G, ∀ v ∈ V.val, ∀ w ∈ V.val, x * v * w ∈ O := by
  let U : N G := ⟨(fun u ↦ x * u) ⁻¹' O, hO.preimage (by fun_prop), by simpa using hx⟩
  exact ⟨small U, fun _ hv _ hw ↦ by rw [mul_assoc]; exact mul_small hv hw⟩

/-- A symmetric choice is unnecessary, but each orientation of the box must be tested. -/
def screen {O : Set G} (p : Spot O) : N G :=
  both p.val.2 ⟨(fun u ↦ p.val.1⁻¹ * u * p.val.1) ⁻¹' p.val.2.val,
    p.val.2.property.1.preimage (by fun_prop), by simpa using p.val.2.property.2⟩

variable (h : IsOmegaNarrowGroup G)

include h in
theorem seed (O : Set G) :
    ∃ S : Set (N G), #S ≤ 𝔠 ∧ ∀ W : Set G, IsOpen W → W ⊆ O → W.Nonempty →
      ∃ x ∈ W, ∃ V ∈ S, ∀ u ∈ V.val, x * u ∈ O := by
  obtain ⟨H, hh, hc⟩ := corners (fun p q : Spot O ↦ color h (screen p) q.val.1)
  refine ⟨(fun p : Spot O ↦ p.val.2) '' H, mk_image_le.trans hh, ?_⟩
  rintro W hw hs ⟨x, hx⟩
  obtain ⟨V, hv⟩ := fit hw hx
  let c : Spot O := ⟨(x, V), fun _ ha _ hb ↦ hs (hv _ ha _ hb)⟩
  obtain ⟨a, ha, b, he, he'⟩ := hc c
  have hu : b.val.1⁻¹ * x ∈ a.val.2.val := (both_close he).1.1
  have hu' : x⁻¹ * (a.val.1 * b.val.1⁻¹) * x ∈ V.val :=
    (both_close (show color h (screen c) a.val.1 = color h (screen c) b.val.1
      from he'.symm)).2.2
  refine ⟨a.val.1 * (b.val.1⁻¹ * x), ?_, a.val.2, mem_image_of_mem _ ha,
    fun u hu'' ↦ a.property _ hu u hu''⟩
  simpa only [mul_one, mul_assoc, mul_inv_cancel_left] using hv _ hu' _ V.property.2

end TopologyByExample.OpenProblems.Resolved.NarrowRefinement
