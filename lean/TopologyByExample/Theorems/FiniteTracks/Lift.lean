/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteTracks.Match
public import TopologyByExample.Theorems.FiniteTracks.Motion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Realizing simultaneous homotopies of finite tracks

Compactness of the time interval gives a common radius for a moving
ball about one path that misses every other path, throughout nearby
values of the homotopy parameter. This permits individual corrections
of all paths, covering the whole parameter interval by connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tracks

variable {ι X V : Type} [MetricSpace X] [NormedAddCommGroup V] [Finite ι]

private theorem clearance {e : V → X} (he : IsOpenEmbedding e) (u : C(I, V))
    (H : ι → C(I × I, X)) (i : ι) (a : I)
    (h : ∀ j, j ≠ i → ∀ t, e (u t) ≠ H j (a, t)) :
    ∃ r : ℝ, 0 < r ∧
      ∀ᶠ b in 𝓝 a, ∀ j, j ≠ i → ∀ t, H j (b, t) ∉ e '' ball (u t) r := by
  have hu : ∀ᶠ q in 𝓝 (a, (0 : V)), ∀ j, j ≠ i → ∀ t ∈ (univ : Set I),
      e (u t + q.2) ≠ H j (q.1, t) := by
    refine eventually_all.mpr fun j ↦ ?_
    by_cases hj : j = i
    · exact Eventually.of_forall fun _ hji ↦ (hji hj).elim
    have hh : ∀ᶠ q in 𝓝 (a, (0 : V)), ∀ t ∈ (univ : Set I), e (u t + q.2) ≠ H j (q.1, t) := by
      apply isCompact_univ.eventually_forall_of_forall_eventually
      intro t _
      have ho : IsOpen {p : (I × V) × I | e (u p.2 + p.1.2) ≠ H j (p.1.1, p.2)} :=
        isOpen_ne_fun
          (he.continuous.comp ((u.continuous.comp continuous_snd).add continuous_fst.snd))
          ((H j).continuous.comp (continuous_fst.fst.prodMk continuous_snd))
      apply ho.mem_nhds
      simpa only [mem_ofPred_eq, add_zero] using h j hj t
    exact hh.mono fun _ hv _ ↦ hv
  obtain ⟨A, ha, B, hb, hsub⟩ := mem_nhds_prod_iff.mp hu
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hb
  refine ⟨r, hr, ?_⟩
  filter_upwards [ha] with b hba
  rintro j hj t ⟨x, hx, hxe⟩
  have hm : x - u t ∈ B := hs (mem_ball_zero_iff.mpr (by rwa [← dist_eq_norm]))
  have hne := hsub (show (b, x - u t) ∈ A ×ˢ B from ⟨hba, hm⟩) j hj t trivial
  exact hne (by simpa only [add_sub_cancel] using hxe)

/-- Lift a finite system of path homotopies with fixed ends, having no
coincidences at equal parameters, to an ambient isotopy loop taking one
system to the other. Each homotopy takes place in a single chart. -/
theorem match_square [NormedSpace ℝ V] [ProperSpace V] [TietzeExtension.{0, 0} V]
    {e : ι → V → X} (he : ∀ i, IsOpenEmbedding (e i)) (G : ι → C(I × I, V))
    (h₀ : ∀ i a b, G i (a, 0) = G i (b, 0))
    (h₁ : ∀ i a b, G i (a, 1) = G i (b, 1))
    (h : ∀ i j, i ≠ j → ∀ p, e i (G i p) ≠ e j (G j p)) :
    Matches (fun i t ↦ e i (G i (0, t))) (fun i t ↦ e i (G i (1, t))) := by
  let H (i : ι) : C(I × I, X) :=
    ⟨fun p ↦ e i (G i p), (he i).continuous.comp (G i).continuous⟩
  let P (a : I) (i : ι) (t : I) := H i (a, t)
  apply Matches.of_near P
  intro a
  suffices ∀ᶠ b in 𝓝 a, ∀ i, MatchesAt (P a) (P b) i from
    this.mono (fun _ hb ↦ Matches.of_individual hb)
  refine eventually_all.mpr fun i ↦ ?_
  let u (b : I) : C(I, V) :=
    ⟨fun t ↦ G i (b, t), (G i).continuous.comp (continuous_const.prodMk continuous_id)⟩
  obtain ⟨r, hr, hd⟩ := clearance (he i) (u a) H i a
    (fun j hji t ↦ h i j hji.symm (a, t))
  have hc : ∀ᶠ b in 𝓝 a, ∀ t ∈ (univ : Set I), dist (G i (b, t)) (u a t) < r / 2 := by
    apply isCompact_univ.eventually_forall_of_forall_eventually
    intro t _
    have hf := (G i).continuous.dist ((u a).continuous.comp continuous_snd)
    exact hf.continuousAt.eventually
      (gt_mem_nhds (show dist (G i (a, t)) (G i (a, t)) < r / 2 by
        rw [dist_self]; exact half_pos hr))
  filter_upwards [hd, hc] with b hb hcb
  obtain ⟨F, hF, hf, hfix⟩ := match_paths (u := u a) (v := u b) (he i) hr
    (h₀ _ _ _) (h₁ _ _ _) (fun t ↦ (hcb t trivial).le)
  exact ⟨F, hF, hf, fun j hj t ↦ ⟨hfix t _ (hd.self_of_nhds j hj t), hfix t _ (hb j hj t)⟩⟩

assert_standard_axioms match_square

end TopologyByExample.FixedPointIndex.Tracks
