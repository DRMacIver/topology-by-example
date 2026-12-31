/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointRelativeApprox
public import TopologyByExample.Theorems.FixedPointArcSteps
import Mathlib.Tactic.Linarith

/-!
# Small ambient motions past a protected segment

Make two successive approximate changes in a common chart. Each is
supported in an open region where every isotopy is small. Parameters
mapping into the protected set stay there throughout, including at
the intermediate stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

omit [CompactSpace X] in
private theorem combine_small_motions {O U W : Set X} {F G : Isotopy X}
    (hf : F ∈ Isotopy.supportedIn (O ∩ U)) (hg : G ∈ Isotopy.supportedIn (O ∩ W))
    {ε : ℝ} (hu : BoundsMotion U (ε / 2)) (hw : BoundsMotion W (ε / 2)) :
    F.trans G ∈ Isotopy.supportedIn O ∧ ∀ t y, dist ((F.trans G).map t y) y < ε := by
  have h₁ := hu F (fun t x hx ↦ hf t x fun h ↦ hx h.2)
  have h₂ := hw G (fun t x hx ↦ hg t x fun h ↦ hx h.2)
  exact ⟨Isotopy.trans_mem_supportedIn (fun t x hx ↦ hf t x fun h ↦ hx h.1)
    (fun t x hx ↦ hg t x fun h ↦ hx h.1), fun t y ↦ (dist_triangle _ (F.map t y) _).trans_lt
      ((add_lt_add (h₂ _ _) (h₁ _ _)).trans_eq (add_halves _))⟩

/-- An arbitrarily small ambient motion approximates any sufficiently
nearby target agreeing wherever the original arc meets the protected
subset of a line. -/
theorem OnChartLines.relative_nearby (hm : 4 ≤ m)
    (hX : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {v : V} {i : Fin m} (hv : v i = 0)
    {L : Set V} (hl : IsCompact L) (hsub : ∀ y ∈ L, ∃ s : ℝ, y = s • v)
    {e : V → X} (he : IsOpenEmbedding e)
    {a : I → V} (hb : OnChartLines m (e ∘ a)) (ha : Continuous a) {ε : ℝ} (hε : 0 < ε) :
    ∃ r : ℝ, 0 < r ∧ ∀ c : I → V, Continuous c →
      (∀ s, a s ∈ L → c s = a s) → (∀ s, dist (a s) (c s) < r) →
      ∀ δ : ℝ, 0 < δ → ∃ H : Isotopy X,
        H ∈ Isotopy.supportedIn (range e ∩ (e '' L)ᶜ) ∧
        (∀ t y, dist (H.map t y) y < ε) ∧ ∀ s, dist (H.map 1 (e (a s))) (e (c s)) < δ := by
  obtain ⟨U, W, r, hu, hw, hU, hW, hr, hstep⟩ :=
    two_arc_steps he ha hb.embedding (half_pos hε)
  refine ⟨r, hr, fun c hc hfix hnear δ hδ ↦ ?_⟩
  obtain ⟨g, hg, hg₀, hg₁, hg₂⟩ := hstep c hc hnear
  obtain ⟨ρ, hρ, hgoal⟩ := arc_image_control he.continuous hc hδ
  let τ := min r (ρ / 9)
  have hτ : 0 < τ := lt_min hr (by linarith)
  have hmove (s) (h : τ ≤ dist (a s) (g s)) : a s ≠ g s :=
    dist_pos.mp (hτ.trans_le h)
  obtain ⟨F, hf, d, hd, heq, hdist⟩ := hb.relative_approx hm hX hv hl hsub he ha hg
    (fun s h ↦ hg₀ _ (hfix _ h)) hu hτ (fun s h ↦ hg₁ s (hmove s h))
  have hb' : OnChartLines m (e ∘ d) := by
    rw [show e ∘ d = F.map 1 ∘ e ∘ a from funext heq]
    exact hb.move _
  have hd' (s) (h : d s ∈ L) : c s = d s := by
    have hf' : F.map 1 (e (d s)) = e (d s) := hf _ _ fun h' ↦
      h'.1.2 (mem_image_of_mem e h)
    have he' : d s = a s := he.injective ((F.map 1).injective (hf'.trans (heq _)))
    rw [he'] at h ⊢
    exact hfix s h
  obtain ⟨G, hg', q, -, hq, hq'⟩ := hb'.relative_approx hm hX hv hl hsub he hd hc hd' hw
    (show 0 < 3 * τ from by linarith) (hg₂ d τ (min_le_left _ _) hdist)
  obtain ⟨h₁, h₂⟩ := combine_small_motions hf hg' hU hW
  refine ⟨F.trans G, h₁, h₂, fun s ↦ ?_⟩
  change dist (G.map 1 (F.map 1 (e (a s)))) _ < δ
  rw [← heq, ← hq]
  exact hgoal _ _ (by linarith only [hq' s, show τ ≤ ρ / 9 from min_le_right _ _])

end TopologyByExample.FixedPointIndex
