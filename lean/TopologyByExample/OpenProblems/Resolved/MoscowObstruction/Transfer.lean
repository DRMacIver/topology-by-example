/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MoscowObstruction.Limits
public import TopologyByExample.OpenProblems.Resolved.MoscowObstruction.Crossing
import Mathlib.Tactic

/-!
# Transfer from one level to the next

After applying the Moscow property, two small changes of variable can be removed.
A third change identifies the resulting function with an arbitrary difference at
the next level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MoscowObstruction

/-- View a function on the base as a function on one block of the full product. -/
def liftAt (k : ℕ) (f : C(Base, ℝ)) : C(Stage, ℝ) where
  toFun x := f (x k).1
  continuous_toFun := f.continuous.comp (continuous_fst.comp (continuous_apply _))

/-- Motion reading one of the two tests. -/
def probe (d : ℝ) (n k : ℕ) (v : Vertex) : Motion Stage :=
  tr (liftAt k (test d n v))

theorem probes (d : ℝ) (n k : ℕ) (i : Row) (j : ℝ) :
    (probe d n k (.inl i))⁻¹ * probe d n k (.inr j) = tr (liftAt k (initial d n i j)) :=
  tr_sub _ _

theorem strip (d : ℝ) (n k : ℕ) (i : Row) (j : ℝ) :
    tr (liftAt k (finalGap d n i j)) =
      ((pre (toggle k (.inl i)))⁻¹)⁻¹ *
        ((pre (toggle k (.inl i)) * probe d n k (.inl i))⁻¹ *
          (pre (toggle k (.inr j)) * probe d n k (.inr j))) *
      (pre (toggle k (.inr j)))⁻¹ := by
  unfold probe
  rw [pre_tr, pre_tr, inv_inv, mul_inv_rev, ← mul_assoc, ← mul_assoc, ← mul_assoc,
    mul_inv_cancel, one_mul, mul_assoc, mul_inv_cancel, mul_one, tr_sub]
  congr 1
  ext x
  simp [liftAt, finalGap, toggle, same]

theorem reindex (d : ℝ) (n k : ℕ) (i r : Row) (j s : ℝ) :
    ∃ e : Block Base ≃ₜ Block Base,
      tr (liftAt k (initial d (n + 1) r s)) =
        ((pre (single k e))⁻¹)⁻¹ * tr (liftAt k (finalGap d n i j)) *
          (pre (single k e))⁻¹ := by
  obtain ⟨e, he⟩ := match_ranges _ _ (initial_finite _ _ _ _) (range_eq d n i r j s)
  refine ⟨e, ?_⟩
  rw [inv_inv, pre_tr, mul_assoc, mul_inv_cancel, mul_one]
  congr 1
  ext x
  simp only [liftAt, ContinuousMap.coe_mk, ContinuousMap.comp_apply,
    Homeomorph.coe_toContinuousMap, same, he]


variable {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
  (φ : Motion Stage →* H) (hc : Continuous φ) (hm : IsMoscowSpace H)

include hc hm in
private theorem step (d : ℝ) (n k : ℕ) {V : Set H} (hv : V ∈ 𝓝 (1 : H))
    (hsmall : ∀ e, φ ((pre (single k e))⁻¹) ∈ V) :
    ∃ i j y, Near V (φ (tr (liftAt k (initial d n i j)))) y ∧
      Near V y (φ (tr (liftAt k (finalGap d n i j)))) := by
  have ht : Tendsto φ (𝓝 1) (𝓝 1) := by simpa using hc.tendsto 1
  obtain ⟨i, j, h⟩ := crossing hm (ht.comp (rows k)) (ht.comp (columns k))
    (fun i ↦ φ (probe d n k (.inl i))) (fun j ↦ φ (probe d n k (.inr j))) hv
  let a := pre (toggle k (.inl i))
  let b := pre (toggle k (.inr j))
  refine ⟨i, j, φ ((a * probe d n k (.inl i))⁻¹ * (b * probe d n k (.inr j))), ?_, ?_⟩
  · rw [← probes]
    simpa only [map_mul, map_inv, Function.comp_apply, a, b] using h
  · refine ⟨φ (a⁻¹), hsmall _, φ (b⁻¹), hsmall _, ?_⟩
    rw [strip]
    simp only [map_mul, map_inv, a, b]

include hc hm in
/-- An arbitrary fixed neighbourhood suffices to account for the errors at all levels,
provided one works in a late enough block. -/
theorem propagate (d : ℝ) (U : Set H)
    (hu : ∀ k i j, φ (tr (liftAt k (initial d 0 i j))) ∈ U)
    (n : ℕ) {W : Set H} (hw : W ∈ 𝓝 (1 : H)) :
    ∀ᶠ k in atTop, ∀ i j, ∃ x ∈ U, Near W x (φ (tr (liftAt k (initial d n i j)))) := by
  induction n generalizing W with
  | zero =>
    exact Eventually.of_forall fun k i j ↦ ⟨_, hu k i j,
      1, mem_of_mem_nhds hw, 1, mem_of_mem_nhds hw, by simp⟩
  | succ n ih =>
    obtain ⟨B, hb, hbw⟩ := halve hw
    obtain ⟨V, hv, hvb⟩ := halve hb
    have hs : Tendsto (fun g ↦ φ (g⁻¹)) (𝓝 1) (𝓝 1) := by
      have ht : Continuous (fun g ↦ φ (g⁻¹)) := hc.comp continuous_inv
      have hf := ht.tendsto 1
      rw [inv_one, map_one] at hf
      exact hf
    filter_upwards [ih hv, late (hs hv)] with k hk hl
    obtain ⟨i, j, y, h₁, h₂⟩ := step φ hc hm d n k hv hl
    obtain ⟨x, hu', hx⟩ := hk i j
    intro r s
    obtain ⟨e, he⟩ := reindex d n k i r j s
    refine ⟨x, hu', Near.chain hbw (Near.chain hvb hx h₁) (Near.chain hvb h₂ ?_)⟩
    refine ⟨φ ((pre (single k e))⁻¹), hl e, φ ((pre (single k e))⁻¹), hl e, ?_⟩
    rw [he]
    simp only [map_mul, map_inv]

end TopologyByExample.OpenProblems.Resolved.MoscowObstruction
