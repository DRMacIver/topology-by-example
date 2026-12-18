/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Maps.Proper.CompactlyGenerated
import Mathlib.Topology.TietzeExtension

/-!
# Prescribing rotations at a discrete sequence of radii

For a sequence of sets accumulating at the same point, select one witness in each set.
The reciprocal distances of these witnesses form a closed discrete sequence, so Tietze
extension applied to arguments interpolates arbitrary rotations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter

namespace TopologyByExample.TwistedDisk

private theorem choose_near (p : ℂ) (s : Set ℂ) (h : p ∈ closure (s \ {p}))
    {ε : ℝ} (hε : 0 < ε) (b : ℝ) :
    ∃ q ∈ s, q ≠ p ∧ dist q p < ε ∧ b < 1 / dist q p := by
  have hb : 0 < max b 1 := lt_max_of_lt_right zero_lt_one
  obtain ⟨q, ⟨hq, hne⟩, hdist⟩ := Metric.mem_closure_iff.mp h
    (min ε (1 / max b 1)) (lt_min hε (by positivity))
  rw [dist_comm] at hdist
  have hqp : q ≠ p := hne
  exact ⟨q, hq, hqp, (lt_min_iff.mp hdist).1, lt_of_le_of_lt (le_max_left _ _)
    ((lt_one_div hb (dist_pos.mpr hqp)).mpr (lt_min_iff.mp hdist).2)⟩

private theorem interpolate {r : ℕ → ℝ} (hm : StrictMono r) (hg : ∀ n : ℕ, (n : ℝ) < r n)
    (a : ℕ → Circle) :
    ∃ u : ℝ → Circle, ContinuousOn u (Ioi 0) ∧ ∀ n, u (1 / r n) = a n := by
  have hr : Continuous r := continuous_of_discreteTopology
  have ht : Tendsto r atTop atTop :=
    tendsto_atTop_mono (fun n ↦ (hg n).le) tendsto_natCast_atTop_atTop
  have hp : IsProperMap r := isProperMap_iff_tendsto_cocompact.mpr
    ⟨hr, ht.mono_left cocompact_le_atTop |>.mono_right atTop_le_cocompact⟩
  have he : IsClosedEmbedding r :=
    .of_continuous_injective_isClosedMap hr hm.injective hp.isClosedMap
  let angles : C(ℕ, ℝ) := ⟨fun n ↦ Complex.arg (a n), continuous_of_discreteTopology⟩
  obtain ⟨g, hg'⟩ := angles.exists_extension' he
  refine ⟨fun t ↦ Circle.exp (g (1 / t)), ?_, fun n ↦ ?_⟩
  · exact Circle.exp.continuous.comp_continuousOn <|
      g.continuous.comp_continuousOn (continuousOn_const.div (continuousOn_id' _)
        fun _ hx ↦ ne_of_gt hx)
  · have hgn : g (r n) = Complex.arg (a n) := congrFun hg' n
    simp only [one_div_one_div, hgn, Circle.exp_arg]

/-- Meet each request within its tolerance, allowing arbitrary prescribed rotations
depending on the witness chosen to meet it. -/
public theorem interpolate_rotations (p : ℂ) (s : ℕ → Set ℂ)
    (h : ∀ n, p ∈ closure (s n \ {p})) (ε : ℕ → ℝ) (hε : ∀ n, 0 < ε n)
    (a : ℕ → ℂ → Circle) :
    ∃ u : ℝ → Circle, ContinuousOn u (Ioi 0) ∧
      ∀ n, ∃ q ∈ s n, q ≠ p ∧ dist q p < ε n ∧ u (dist q p) = a n q := by
  choose f hf using fun n ↦ choose_near p (s n) (h n) (hε n)
  let q : ℕ → ℂ := Nat.rec (f 0 0) fun n z ↦ f (n + 1) (max (n + 1 : ℕ) (1 / dist z p))
  let r : ℕ → ℝ := fun n ↦ 1 / dist (q n) p
  have hs (n : ℕ) : q n ∈ s n ∧ q n ≠ p ∧ dist (q n) p < ε n ∧ (n : ℝ) < r n := by
    cases n with
    | zero => simpa [r, q] using hf 0 0
    | succ n =>
      obtain ⟨h₁, h₂, h₃, h₄⟩ := hf (n + 1) (max (n + 1 : ℕ) (r n))
      exact ⟨h₁, h₂, h₃, lt_of_le_of_lt (le_max_left _ _) h₄⟩
  have hm : StrictMono r := strictMono_nat_of_lt_succ fun n ↦
    lt_of_le_of_lt (le_max_right _ _) (hf (n + 1) (max (n + 1 : ℕ) (r n))).2.2.2
  obtain ⟨u, hu, hval⟩ := interpolate hm (fun n ↦ (hs n).2.2.2) (fun n ↦ a n (q n))
  refine ⟨u, hu, fun n ↦ ⟨q n, (hs n).1, (hs n).2.1, (hs n).2.2.1, ?_⟩⟩
  simpa [r] using hval n

end TopologyByExample.TwistedDisk
