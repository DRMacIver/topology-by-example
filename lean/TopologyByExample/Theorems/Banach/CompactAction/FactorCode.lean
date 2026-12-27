/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CompactAction.FactorCurve

/-!
# Encoding scalar quotients on translated curves

Take the image of the weak unit ball under a family of continuous
functions indexed by a group element and a scalar function i. Along
the ith target segment, each coordinate is either constant or equal
to i. The coordinate indexed by the identity and i is always i there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped InnerProductSpace

namespace TopologyByExample.Banach.EberleinFactor

open WeakUnitBall

/-- Encode the scalar functions along all translates of their respective segments. -/
def code (x : X) (k : G × I) : ℝ :=
  k.2 (max 0 ((⟪k.1.val (root (some k.2)), vec x⟫_ℝ - 1 / 2) / (3 / 5 - 1 / 2)))

/-- The coding map is weakly continuous. -/
theorem continuous_code : Continuous code := by
  apply continuous_pi
  intro k
  have hc : Continuous fun x : X ↦ WeakSpace.pairing ℝ H x.val
      (innerSL ℝ (k.1.val (root (some k.2)))) := by fun_prop
  exact k.2.continuous.comp (continuous_const.max
    ((hc.sub continuous_const).div_const (3 / 5 - 1 / 2)))

/-- The code transforms by translation of its first index. -/
theorem code_action (g : G) (x : X) (k : G × I) :
    code (action g x) k = code x (g⁻¹ * k.1, k.2) := by
  have h (u v : H) : ⟪u, g.val v⟫_ℝ = ⟪g.val.symm u, v⟫_ℝ := by
    simpa only [g.val.apply_symm_apply] using g.val.inner_map_map (g.val.symm u) v
  unfold code
  rw [show vec (action g x) = g.val (vec x) from rfl, h]
  rfl

private theorem diagonal {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (i : I) (g : G)
    (hg : g.val (root (some i)) = root (some i)) :
    code (target i t) (g, i) = i t := by
  change i (max 0 ((⟪g.val (root (some i)), radius t • root (some i)⟫_ℝ - 1 / 2) /
    (3 / 5 - 1 / 2))) = _
  rw [hg, inner_smul_right, real_inner_self_eq_norm_sq, norm_root, one_pow, mul_one,
    rescale_radius ht]

private theorem off_diagonal (t : ℝ) (i j : I) (g : G)
    (hg : ⟪g.val (root (some j)), root (some i)⟫_ℝ ≤ 3 / 5) :
    code (target i t) (g, j) = j 0 := by
  have h : 0 ≤ radius t := le_trans (by norm_num) (radius_mem t).1
  change j (max 0 ((⟪g.val (root (some j)), radius t • root (some i)⟫_ℝ - 1 / 2) /
    (3 / 5 - 1 / 2))) = _
  rw [inner_smul_right, max_eq_left]
  apply div_nonpos_of_nonpos_of_nonneg _ (by norm_num)
  linarith [(radius_mem t).2, mul_le_mul_of_nonneg_left hg h]

/-- The code induces exactly the prescribed equivalence relation on each segment. -/
theorem code_target_iff (i : I) {s t : ℝ} (hs : s ∈ Icc (0 : ℝ) 1)
    (ht : t ∈ Icc (0 : ℝ) 1) :
    code (target i s) = code (target i t) ↔ i s = i t := by
  constructor
  · intro h
    exact (diagonal hs i 1 rfl).symm.trans ((congrFun h (1, i)).trans (diagonal ht i 1 rfl))
  · intro h
    funext ⟨g, j⟩
    rcases inner_alternative g j i with ⟨hg, rfl⟩ | hg
    · rw [diagonal hs _ g hg, diagonal ht _ g hg, h]
    · rw [off_diagonal _ _ _ g hg, off_diagonal _ _ _ g hg]

end TopologyByExample.Banach.EberleinFactor
