/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreSymmetry.Charts
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Translations on the labelled space

Left translation preserves the order. Continuity on each level extends
to joint continuity by taking downward closures. This gives continuity
of the translation map into the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.CoreSymmetry

namespace Space

variable {G : Type*} [Group G] {w : ℕ → G}

/-- Left action on all copies of the group. -/
def move (a : G) : Space w → Space w
  | base x => base (a * x)
  | arm x k i => arm (a * x) k i

theorem move_chart (w : ℕ → G) (a : G) (i : Level) (x : G) :
    move a (chart w i x) = chart w i (a * x) := by
  rcases i with _ | ⟨k, j⟩ <;> rfl

theorem move_one (p : Space w) : move 1 p = p := by cases p <;> simp [move]

theorem move_mul (a b : G) (p : Space w) : move (a * b) p = move a (move b p) := by
  cases p <;> simp [move, mul_assoc]

theorem move_pow (a : G) (n : ℕ) : (move a : Space w → Space w)^[n] = move (a ^ n) := by
  induction n with
  | zero => exact funext fun p ↦ by simp [move_one]
  | succ n ih =>
    rw [iterate_succ, ih, pow_succ]
    exact funext fun p ↦ (move_mul _ _ p).symm

theorem move_below (a : G) {p q : Space w} (h : Below p q) :
    Below (move a p) (move a q) := by
  cases p <;> cases q <;> simp only [move, Below, mul_assoc, mul_right_inj] at * <;> assumption

variable [TopologicalSpace G] [ContinuousMul G]

theorem continuous_move (w : ℕ → G) : Continuous (uncurry (move (w := w))) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_prod_iff.mpr ?_
  intro a p ha
  obtain ⟨i, x, rfl⟩ := chart_covers p
  have h := (open_preimage hu i).preimage (continuous_mul (M := G))
  obtain ⟨V, W, hv, hw, hae, hxe, hs⟩ := isOpen_prod_iff.mp h a x
    (show chart w i (a * x) ∈ U from (move_chart w a i x) ▸ ha)
  refine ⟨V, box w i W, hv, open_box w i hw, hae, mem_box i hxe, ?_⟩
  rintro ⟨b, q⟩ ⟨hb, y, hy, hq⟩
  apply lower hu (move_below b hq)
  rw [move_chart]
  exact hs (show (b, y) ∈ V ×ˢ W from ⟨hb, hy⟩)

/-- Translation by a group element, as a homeomorphism. -/
def translate (w : ℕ → G) (a : G) : Space w ≃ₜ Space w where
  toFun := move a
  invFun := move a⁻¹
  left_inv p := by rw [← move_mul, inv_mul_cancel, move_one]
  right_inv p := by rw [← move_mul, mul_inv_cancel, move_one]
  continuous_toFun := (continuous_move w).comp (continuous_const.prodMk continuous_id)
  continuous_invFun := (continuous_move w).comp (continuous_const.prodMk continuous_id)

theorem translate_injective (w : ℕ → G) : Injective (translate w) := by
  intro a b h
  have he := DFunLike.congr_fun h (base 1)
  change base (w := w) (a * 1) = base (b * 1) at he
  simpa using he

theorem trans_translate (a b : G) :
    (translate w a).trans (translate w b) = translate w (b * a) := by
  ext p
  exact (move_mul b a p).symm

theorem symm_translate (a : G) : (translate w a).symm = translate w a⁻¹ := by
  ext p
  rfl

theorem translate_one (w : ℕ → G) : translate w 1 = Homeomorph.refl _ :=
  Homeomorph.ext move_one

theorem continuous_translate (w : ℕ → G) :
    let _ := compactOpenHomeoTopology (Space w)
    Continuous (translate w) := by
  let _ := compactOpenHomeoTopology (Space w)
  rw [continuous_induced_rng]
  exact ContinuousMap.continuous_of_continuous_uncurry _ (continuous_move w)

end Space

end TopologyByExample.CoreSymmetry
