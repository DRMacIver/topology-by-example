/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Basic

/-!
# Weak limits of nets

Pointwise convergence after application of continuous linear forms,
with rules for weak operator limits and changing normalizations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {ι κ : Type*} {l : Filter ι} {f g : ι → E} {x y : E}

/-- Convergence in the weak topology, expressed in the original normed space. -/
def WeakTendsto (f : ι → E) (l : Filter ι) (x : E) : Prop :=
  ∀ φ : StrongDual ℝ E, Tendsto (fun i ↦ φ (f i)) l (𝓝 (φ x))

namespace WeakTendsto

theorem const : WeakTendsto (fun _ : ι ↦ x) l x := fun _ ↦ tendsto_const_nhds

theorem of_tendsto (h : Tendsto f l (𝓝 x)) : WeakTendsto f l x :=
  fun φ ↦ (φ.continuous.tendsto x).comp h

theorem of_weakSpace (h : Tendsto (fun i ↦ toWeakSpace ℝ E (f i)) l (𝓝 (toWeakSpace ℝ E x))) :
    WeakTendsto f l x := by
  intro φ
  have hc : Continuous fun w : WeakSpace ℝ E ↦ WeakSpace.pairing ℝ E w φ := by fun_prop
  exact (hc.tendsto _).comp h

theorem unique [l.NeBot] (h : WeakTendsto f l x) (k : WeakTendsto f l y) : x = y := by
  obtain ⟨φ, -, he⟩ := exists_dual_vector'' ℝ (x - y)
  rw [map_sub, tendsto_nhds_unique (h φ) (k φ), sub_self] at he
  exact sub_eq_zero.mp (norm_eq_zero.mp he.symm)

theorem congr' (h : WeakTendsto f l x) (he : f =ᶠ[l] g) : WeakTendsto g l x :=
  fun φ ↦ (h φ).congr' (he.fun_comp φ)

theorem mono_left {m : Filter ι} (h : WeakTendsto f l x) (hm : m ≤ l) : WeakTendsto f m x :=
  fun φ ↦ (h φ).mono_left hm

theorem comp {u : κ → ι} {m : Filter κ} (h : WeakTendsto f l x) (hu : Tendsto u m l) :
    WeakTendsto (fun j ↦ f (u j)) m x := fun φ ↦ (h φ).comp hu

theorem map {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (h : WeakTendsto f l x) (L : E →L[ℝ] F) :
    WeakTendsto (fun i ↦ L (f i)) l (L x) := fun φ ↦ h (φ.comp L)

theorem add (h : WeakTendsto f l x) (k : WeakTendsto g l y) :
    WeakTendsto (fun i ↦ f i + g i) l (x + y) := by
  intro φ
  simpa only [map_add] using (h φ).add (k φ)

theorem sub (h : WeakTendsto f l x) (k : WeakTendsto g l y) :
    WeakTendsto (fun i ↦ f i - g i) l (x - y) := by
  intro φ
  simpa only [map_sub] using (h φ).sub (k φ)

theorem smul {a : ι → ℝ} {r : ℝ} (h : WeakTendsto f l x) (ha : Tendsto a l (𝓝 r)) :
    WeakTendsto (fun i ↦ a i • f i) l (r • x) := by
  intro φ
  simpa only [map_smul, smul_eq_mul] using ha.mul (h φ)

theorem norm_le [l.NeBot] (h : WeakTendsto f l x) {r : ℝ}
    (hb : ∀ᶠ i in l, ‖f i‖ ≤ r) : ‖x‖ ≤ r := by
  obtain ⟨φ, hφ, he⟩ := exists_dual_vector'' ℝ x
  change φ x = ‖x‖ at he
  rw [← he]
  apply le_of_tendsto (h φ)
  filter_upwards [hb] with i hi
  exact (le_abs_self _).trans ((Real.norm_eq_abs _).symm.le.trans
    ((φ.le_opNorm _).trans ((mul_le_of_le_one_left (norm_nonneg _) hφ).trans hi)))

end WeakTendsto

end TopologyByExample.Banach
