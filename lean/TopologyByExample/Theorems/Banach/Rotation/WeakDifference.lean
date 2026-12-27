/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Exponent

/-!
# Weak continuity of mixed differences on bounded sets

Asymptotic additivity gives cancellation of the energy of the weakly
null remainder. Its norm has a limit along any ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation.Geometry

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable (G : Geometry E) {p : ℝ} {ι : Type*} {l : Filter ι} {u : ι → E}

/-- A power which turns the asymptotic sum into addition. -/
def PowerSum (p : ℝ) : Prop :=
  ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → G.combine a b ^ p = a ^ p + b ^ p

theorem energy_limit (hp : 0 < p) (h : G.PowerSum p) (x : E) (hw : WeakTendsto u l 0)
    {b : ℝ} (hb : Tendsto (fun i ↦ ‖u i‖) l (𝓝 b)) (hn : 0 ≤ b) :
    Tendsto (fun i ↦ energy p (x + u i)) l (𝓝 (energy p x + b ^ p)) := by
  have hl := (G.limit_add x hw hb hn).rpow_const (p := p) (.inr hp.le)
  rw [h _ _ (norm_nonneg _) hn] at hl
  exact hl

/-- Mixed differences have the expected weak limit, even if the energies
of the vectors themselves fail to converge to the energy of the limit. -/
theorem mixed_limit (hp : 0 < p) (h : G.PowerSum p) (x : E) {U : Ultrafilter ι} {y : E}
    (hw : WeakTendsto u U y) {C : ℝ} (hc : ∀ i, ‖u i‖ ≤ C) :
    Tendsto (fun i ↦ mixed (energy p) x (u i)) U (𝓝 (mixed (energy p) x y)) := by
  let v (i : ι) := u i - y
  have hv : WeakTendsto v U 0 := by
    have ht := hw.sub (WeakTendsto.const (x := y))
    rwa [sub_self] at ht
  obtain ⟨b, hb, ht⟩ := (isCompact_Icc (a := 0) (b := C + ‖y‖)).ultrafilter_le_nhds'
    (U.map (fun i ↦ ‖v i‖)) (show _ ∈ Filter.map (fun i ↦ ‖v i‖) U from
      mem_map.mpr (Eventually.of_forall fun i ↦
        ⟨norm_nonneg _, (norm_sub_le _ _).trans (add_le_add_left (hc i) _)⟩))
  have h₁ := G.energy_limit hp h (x + y) hv (b := b) ht hb.1
  have h₂ := G.energy_limit hp h y hv (b := b) ht hb.1
  have hl := (h₁.sub_const (energy p x)).sub h₂
  have he : energy p (x + y) + b ^ p - energy p x - (energy p y + b ^ p) =
      mixed (energy p) x y := by unfold mixed; abel
  rw [he] at hl
  apply hl.congr
  intro i
  simp only [v, add_assoc, add_sub_cancel, mixed]

end TopologyByExample.Banach.Rotation.Geometry
