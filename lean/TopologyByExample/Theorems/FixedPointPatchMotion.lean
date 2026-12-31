/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPatchSteps
public import TopologyByExample.Theorems.FixedPointPatchApprox
import Mathlib.Tactic.Linarith

/-!
# Small arc motions fixing the complement of a patch

Use the two interpolation steps successively. The first motion
preserves the patch, so the actual intermediate arc is eligible
as a starting arc for the second change.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- An arbitrarily small ambient isotopy within the patch can approximate
any sufficiently close target agreeing at the prescribed parameters
and remaining inside the patch elsewhere. -/
theorem OnChartLines.patch_nearby (hm : 4 ≤ m)
    (hX : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {O : Set X} (ho : IsOpen O) {e : V → X} (he : IsOpenEmbedding e)
    {a : I → V} (hb : OnChartLines m (e ∘ a)) (ha : Continuous a)
    {S : Set I} {p : I → X} (ha' : ∀ s, e (a s) ∉ O ↔ s ∈ S)
    (hfix : EqOn (e ∘ a) p S)
    (hcv : ∀ s ∈ frontier S, ∃ T : Set V, IsOpen T ∧ p s ∈ e '' T ∧ Convex ℝ (T ∩ e ⁻¹' O))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ r : ℝ, 0 < r ∧ ∀ c : I → V, Continuous c → EqOn c a S → (∀ s ∉ S, e (c s) ∈ O) →
      (∀ s, dist (a s) (c s) < r) → ∀ δ : ℝ, 0 < δ →
      ∃ H ∈ Isotopy.supportedIn (range e ∩ O), (∀ t y, dist (H.map t y) y < ε) ∧
        ∀ s, dist (H.map 1 (e (a s))) (e (c s)) < δ := by
  obtain ⟨U, W, r, hu, hw, hU, hW, hr, hstep⟩ :=
    two_patch_steps ho he ha hb.embedding ha' hfix hcv (half_pos hε)
  refine ⟨r, hr, fun c hc hca hc' hnear δ hδ ↦ ?_⟩
  obtain ⟨g, hg, hg₁, hg₂⟩ := hstep c hc hca hc' hnear
  obtain ⟨ρ, hρ, hgoal⟩ := arc_image_control he.continuous hc hδ
  let τ := min r (ρ / 9)
  have hτ : 0 < τ := lt_min hr (by linarith)
  obtain ⟨F, hF, hf, d, hd, heq, hdist⟩ := hb.patch_approx hm hX he ha hg ho hu hU hτ
    (fun s h ↦ hg₁ s (dist_pos.mp (hτ.trans_le h)))
  have hb' : OnChartLines m (e ∘ d) := by
    rw [show e ∘ d = F.map 1 ∘ e ∘ a from funext heq]
    exact hb.move _
  have hd' (s) (hs : s ∉ S) : e (d s) ∈ O := by
    rw [heq]
    have hO : e (a s) ∈ O := not_not.mp (mt (ha' s).mp hs)
    exact (Isotopy.mapsTo_supportedIn hF 1 ⟨mem_range_self _, hO⟩).2
  obtain ⟨G, hG, hg', q, -, hq, hq'⟩ := hb'.patch_approx hm hX he hd hc ho hw hW
    (show 0 < 3 * τ by linarith) (hg₂ d hd' τ (min_le_left _ _) hdist)
  refine ⟨F.trans G, Isotopy.trans_mem_supportedIn hF hG, fun t y ↦ ?_, fun s ↦ ?_⟩
  · exact (dist_triangle _ (F.map t y) _).trans_lt
      ((add_lt_add (hg' t (F.map t y)) (hf t y)).trans_eq (add_halves _))
  change dist (G.map 1 (F.map 1 (e (a s)))) _ < δ
  rw [← heq, ← hq]
  exact hgoal _ _ (by linarith only [hq' s, show τ ≤ ρ / 9 from min_le_right _ _])

end TopologyByExample.FixedPointIndex
