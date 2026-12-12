/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Tangent.Dual
public import Mathlib.Analysis.Normed.Operator.Basic

/-!
# Conjugation on the dual of the space of paths

The commutator estimate makes the action continuous in operator norm. Control of each
functional evaluation only needs a bound valid eventually on the path in question.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322.Tangent

open Filter Set Topology

noncomputable section

variable {G : Type} [Group G] [TopologicalSpace G] {L : EscapeLength G} {u : Filter G}

theorem conj_bound (L : EscapeLength G) (g : G) :
    ∃ C : ℝ, 0 < C ∧ ∀ x, L (g⁻¹ * x * g) ≤ C * L x := by
  obtain ⟨C, hc, h⟩ := L.conj {g⁻¹} isCompact_singleton
  exact ⟨C, hc, fun x => by simpa using h g⁻¹ rfl x⟩

/-- Change variables by conjugation on paths. -/
def twist (g : G) (p : Path L u) : Path L u where
  val i := g⁻¹ * p.val i * g
  radius := (conj_bound L g).choose * p.radius
  pos := mul_pos (conj_bound L g).choose_spec.1 p.pos
  bound := by
    filter_upwards [p.bound] with i hi
    rw [mul_assoc (conj_bound L g).choose]
    exact ((conj_bound L g).choose_spec.2 _).trans
      (mul_le_mul_of_nonneg_left hi (conj_bound L g).choose_spec.1.le)

theorem twist_dual (g : G) (F : dual L u) :
    ∃ H : dual L u, ∀ p, value H p = value F (twist g p) := by
  apply exists_value _ ((conj_bound L g).choose * ‖F‖)
  · intro p
    refine (value_bound F _).trans_eq ?_
    change (conj_bound L g).choose * p.radius * ‖F‖ = _
    ring
  · intro p q r h
    apply value_mul
    filter_upwards [h] with i hi
    simp only [twist, hi, mul_assoc, mul_inv_cancel_left]

/-- Conjugation as a linear operator on functionals. -/
def linearAction (L : EscapeLength G) (u : Filter G) (g : G) :
    dual L u →ₗ[ℂ] dual L u where
  toFun F := (twist_dual g F).choose
  map_add' F F' := by
    apply dual_ext
    intro p
    rw [value_add, (twist_dual g _).choose_spec, (twist_dual g _).choose_spec,
      (twist_dual g _).choose_spec, value_add]
  map_smul' c F := by
    apply dual_ext
    intro p
    rw [RingHom.id_apply, value_smul, (twist_dual g _).choose_spec,
      (twist_dual g _).choose_spec, value_smul]

/-- The bounded operator associated to conjugation by a fixed element. -/
def act (L : EscapeLength G) (u : Filter G) (g : G) :
    dual L u →L[ℂ] dual L u :=
  (linearAction L u g).mkContinuous (conj_bound L g).choose <| by
    intro F
    apply dual_norm_le (mul_nonneg (conj_bound L g).choose_spec.1.le (norm_nonneg _))
    intro p
    change ‖value (twist_dual g F).choose p‖ ≤ _
    rw [(twist_dual g F).choose_spec]
    refine (value_bound F _).trans_eq ?_
    change (conj_bound L g).choose * p.radius * ‖F‖ = _
    ring

private theorem value_act (g : G) (F : dual L u) (p : Path L u) :
    value (act L u g F) p = value F (twist g p) := (twist_dual g F).choose_spec p

/-- The action induced on the dual by conjugation. -/
def representation (L : EscapeLength G) (u : Filter G) :
    G →* (dual L u →L[ℂ] dual L u) where
  toFun := act L u
  map_one' := by
    apply ContinuousLinearMap.ext
    intro F
    apply dual_ext
    intro p
    change value (act L u 1 F) p = value F p
    rw [value_act]
    exact value_congr F (Eventually.of_forall fun i => by simp [twist])
  map_mul' g h := by
    apply ContinuousLinearMap.ext
    intro F
    apply dual_ext
    intro p
    change value (act L u (g * h) F) p = value (act L u g (act L u h F)) p
    rw [value_act, value_act, value_act]
    exact value_congr F (Eventually.of_forall fun i => by simp [twist, mul_assoc])

theorem value_representation (g : G) (F : dual L u) (p : Path L u) :
    value (representation L u g F) p = value F (twist g p) := value_act g F p

theorem path_small (hu : u ≤ 𝓝 (1 : G)) (p : Path L u) :
    Tendsto (fun i => L (p.val i)) u (𝓝 0) := by
  have h : Tendsto L.val u (𝓝 0) := L.one ▸ (L.continuous.tendsto 1).mono_left hu
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le'
    tendsto_const_nhds (by simpa using h.const_mul p.radius)
    (Eventually.of_forall fun i => L.nonneg _) p.bound

private theorem norm_change (hu : u ≤ 𝓝 (1 : G)) {C r : ℝ} (hc : 0 < C) (hr : 0 < r)
    (h : ∀ x y : G, L x < r → L y < r → L (x * y * x⁻¹ * y⁻¹) ≤ C * L x * L y)
    (g : G) (hg : L g < r) :
    ‖representation L u g - 1‖ ≤ C * L g := by
  have hp := mul_nonneg hc.le (L.nonneg g)
  apply ContinuousLinearMap.opNorm_le_bound _ hp
  intro F
  apply dual_norm_le (mul_nonneg hp (norm_nonneg _))
  intro p
  change ‖value (representation L u g F - F) p‖ ≤ _
  rw [value_sub, value_representation]
  by_cases he : g = 1
  · subst g
    have ht : value F (twist (1 : G) p) = value F p :=
      value_congr F (Eventually.of_forall fun i => by simp [twist])
    rw [ht, sub_self, norm_zero]
    exact mul_nonneg p.pos.le (mul_nonneg hp (norm_nonneg _))
  let q : Path L u :=
    { val := fun i => g⁻¹ * p.val i * g * (p.val i)⁻¹
      radius := C * L g * p.radius
      pos := mul_pos (mul_pos hc (L.pos g he)) p.pos
      bound := by
        filter_upwards [p.bound, (path_small hu p).eventually (gt_mem_nhds hr)] with i hi hi'
        have e := h g⁻¹ (p.val i) (by rwa [L.inv]) hi'
        rw [inv_inv, L.inv] at e
        rw [mul_assoc (C * L g)]
        exact e.trans (mul_le_mul_of_nonneg_left hi hp) }
  have eq := value_mul F q p (twist g p) (Eventually.of_forall fun i => by
    simp [q, twist])
  rw [eq, add_sub_cancel_right]
  refine (value_bound F q).trans_eq ?_
  change C * L g * p.radius * ‖F‖ = _
  ring

private theorem continuous_of_bound [IsTopologicalGroup G] {D : Type} [NormedRing D]
    (f : G →* D) (C : ℝ) (h : ∀ᶠ g in 𝓝 (1 : G), ‖f g - 1‖ ≤ C * L g) :
    Continuous f := by
  have hL := L.continuous.tendsto 1
  rw [L.one] at hL
  have atOne : Tendsto f (𝓝 1) (𝓝 1) := by
    apply tendsto_iff_norm_sub_tendsto_zero.mpr
    exact squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) h
      (by simpa using hL.const_mul C)
  rw [continuous_iff_continuousAt]
  intro g
  have t : Tendsto (fun x => g⁻¹ * x) (𝓝 g) (𝓝 1) := by
    simpa [Pi.mul_def] using ((continuous_const (y := g⁻¹)).mul continuous_id).tendsto g
  have ht := (tendsto_const_nhds (x := f g)).mul (atOne.comp t)
  simp only [Function.comp_def, ← map_mul, mul_inv_cancel_left] at ht
  simpa only [ContinuousAt, mul_one] using ht

/-- A local quadratic commutator estimate gives continuity in operator norm. -/
theorem continuous_representation [IsTopologicalGroup G] (hu : u ≤ 𝓝 (1 : G))
    (h : CommBound L) : Continuous (representation L u) := by
  obtain ⟨C, r, hc, hr, h⟩ := h
  have hL := L.continuous.tendsto 1
  rw [L.one] at hL
  refine continuous_of_bound (L := L) (D := dual L u →L[ℂ] dual L u)
    (representation L u) C ?_
  exact (hL.eventually (gt_mem_nhds hr)).mono fun g hg => norm_change hu hc hr h g hg

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0322.Tangent
