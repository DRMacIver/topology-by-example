/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanZigzag

/-!
# No universal fan and no common model for fans or dendroids

For every countable ordinal there is a fan whose derivative of that order, taken along the points
reachable from the vertex in boundedly many steps of small oscillation, is nonempty. A path
connected compact metrizable space bounds that order for its continuous images, and also for its
subspaces when any two of its subcontinua have a preconnected intersection. Consequently

* no dendroid maps continuously onto every dendroid;
* no fan maps continuously onto every fan;
* no fan contains a copy of every fan.

These answers follow from a theorem of J. Krasinkiewicz and P. Minc, *Nonexistence of universal
continua for certain classes of curves*, Bull. Acad. Polon. Sci. 24 (1976).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace Ordinal
open TopologyByExample.FanGlue TopologyByExample.FanRank TopologyByExample.FanBound
open TopologyByExample.FanZigzag TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Resolved.Fans

/-- Compact sets shrinking to a point have a compact union together with that point. -/
theorem isCompact_insert_iUnion {X : Type*} [MetricSpace X] {z : X} {Z : ℕ → Set X}
    (hZ : ∀ k, IsCompact (Z k)) {ε : ℕ → ℝ} (hε : Tendsto ε atTop (𝓝 0))
    (hsub : ∀ k, Z k ⊆ Metric.closedBall z (ε k)) : IsCompact (insert z (⋃ k, Z k)) := by
  rw [isCompact_iff_ultrafilter_le_nhds']
  intro F hF
  by_cases h : ∃ k, Z k ∈ F
  · obtain ⟨k, hk⟩ := h
    obtain ⟨x, hx, hxF⟩ := (hZ k).ultrafilter_le_nhds' F hk
    exact ⟨x, .inr (mem_iUnion.mpr ⟨k, hx⟩), hxF⟩
  · push Not at h
    refine ⟨z, .inl rfl, ?_⟩
    rw [(Metric.nhds_basis_ball (x := z)).ge_iff]
    intro r hr
    obtain ⟨K, hK⟩ := eventually_atTop.mp (hε.eventually (gt_mem_nhds hr))
    have h1 : ∀ᶠ x in F, ∀ k ∈ Finset.range K, x ∉ Z k :=
      (eventually_all_finset _).mpr fun k _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr (h k)
    have h2 : ∀ᶠ x in F, x ∈ insert z (⋃ k, Z k) := hF
    filter_upwards [h1, h2] with x hx hx'
    rcases hx' with rfl | hx'
    · exact Metric.mem_ball_self hr
    · obtain ⟨k, hk⟩ := mem_iUnion.mp hx'
      have hKk : K ≤ k := by
        by_contra hlt
        exact hx k (Finset.mem_range.mpr (not_le.mp hlt)) hk
      exact Metric.mem_ball.mpr ((Metric.mem_closedBall.mp (hsub k hk)).trans_lt (hK k hKk))

/-- The subsets of a set of labels along which derivatives are taken. -/
noncomputable abbrev coarseIn (Z : Set Label) (n : ℕ) : Set Z := Subtype.val ⁻¹' Coarse Linf n

/-- Every good label lies in the derivative of a given countable order of some small countable
compact set of good labels. -/
theorem exists_labels (α : Ordinal.{0}) (hα : α < ω₁) :
    ∀ z, Good z → ∀ ε > 0, ∃ Z : Set Label, IsCompact Z ∧ Z.Countable ∧ (∀ w ∈ Z, Good w) ∧
      Z ⊆ Metric.closedBall z ε ∧ ∃ h : z ∈ Z, (⟨z, h⟩ : Z) ∈ derived (coarseIn Z) α := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
  intro z hz ε hε
  rcases eq_or_ne α 0 with rfl | h0
  · refine ⟨{z}, isCompact_singleton, countable_singleton z, ?_, ?_, rfl, ?_⟩
    · rintro w rfl
      exact hz
    · exact singleton_subset_iff.mpr (Metric.mem_closedBall_self hε.le)
    · exact mem_derived.mpr fun β hβ ↦ (not_lt_bot hβ).elim
  have : Countable (Iio α) := (Cardinal.countable_Iio_of_lt_omega_one hα).to_subtype
  have : Nonempty (Iio α) := ⟨⟨0, bot_lt_iff_ne_bot.mpr h0⟩⟩
  obtain ⟨b, hb⟩ := exists_surjective_nat (Iio α)
  let η (k : ℕ) : ℝ := ε / 2 * (1 / ((k : ℝ) + 1))
  have hη (k : ℕ) : 0 < η k := by positivity
  choose w hwG hwd hwC using fun k ↦ exists_zigzag hz k (hη k)
  have hbα (k : ℕ) : (b k.unpair.1 : Ordinal.{0}) < α := (b k.unpair.1).property
  choose Z hZc hZn hZG hZs hwZ hwD using fun k ↦
    ih (b k.unpair.1) (hbα k) ((hbα k).trans hα) (w k) (hwG k) (η k) (hη k)
  have hlim : Tendsto (fun k ↦ η k + η k) atTop (𝓝 0) := by
    have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul (ε / 2)
    simpa only [mul_zero, add_zero] using h.add h
  have hsub (k : ℕ) : Z k ⊆ Metric.closedBall z (η k + η k) := fun x hx ↦
    (dist_triangle x (w k) z).trans (add_le_add (hZs k hx) (hwd k))
  have hle (k : ℕ) : η k + η k ≤ ε := by
    have h1 : 1 / ((k : ℝ) + 1) ≤ 1 := by
      rw [div_le_one (by positivity)]
      linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
    have h2 : η k ≤ ε / 2 * 1 := mul_le_mul_of_nonneg_left h1 (by positivity)
    linarith
  refine ⟨insert z (⋃ k, Z k), isCompact_insert_iUnion hZc hlim hsub,
    (countable_iUnion hZn).insert z, ?_, ?_, mem_insert _ _, ?_⟩
  · rintro x (rfl | hx)
    · exact hz
    · obtain ⟨k, hk⟩ := mem_iUnion.mp hx
      exact hZG k x hk
  · rintro x (rfl | hx)
    · exact Metric.mem_closedBall_self hε.le
    · obtain ⟨k, hk⟩ := mem_iUnion.mp hx
      exact Metric.closedBall_subset_closedBall (hle k) (hsub k hk)
  refine mem_derived.mpr fun β hβ n ↦ ?_
  have hZk (k : ℕ) : Z k ⊆ insert z (⋃ k, Z k) :=
    (subset_iUnion Z k).trans (subset_insert _ _)
  have hmem (k : ℕ) : (⟨w k, hZk k (hwZ k)⟩ : ↥(insert z (⋃ k, Z k))) ∈
      derived (coarseIn (insert z (⋃ k, Z k))) (b k.unpair.1) :=
    map_mem_derived (R := coarseIn (insert z (⋃ k, Z k))) (S := coarseIn (Z k))
      (f := inclusion (hZk k)) (continuous_inclusion (hZk k)) (fun n ↦ ⟨n, fun _ h ↦ h⟩) _ _
      (hwD k)
  obtain ⟨i, hi⟩ := hb ⟨β, hβ⟩
  rw [Metric.mem_closure_iff]
  intro r hr
  obtain ⟨K, hK⟩ := eventually_atTop.mp (hlim.eventually (gt_mem_nhds hr))
  let k := Nat.pair i (max n K)
  have hk1 : max n K ≤ k := Nat.right_le_pair _ _
  have hk2 : b k.unpair.1 = ⟨β, hβ⟩ := by rw [Nat.unpair_pair, hi]
  refine ⟨⟨w k, hZk k (hwZ k)⟩, ⟨?_, fun h ↦ hwC k (coarse_mono ((le_max_left _ _).trans hk1) h)⟩,
    ?_⟩
  · have h := hmem k
    rwa [hk2] at h
  · rw [dist_comm]
    have h := hK k ((le_max_right _ _).trans hk1)
    exact ((hsub k (hwZ k)).trans_lt h : dist (w k) z < r)

/-- There is a good label. -/
theorem exists_good : ∃ z, Good z := by
  let γ (s : unitInterval) : ℝ × Linf := ((s : ℝ), 0)
  have hγ : Continuous γ := continuous_subtypeVal.prodMk continuous_const
  refine ⟨(⟨⟨range γ, isCompact_range hγ⟩, range_nonempty γ⟩, γ 1), 0, γ, hγ, ?_, ?_, rfl, rfl,
    rfl, fun s n _ ↦ rfl⟩
  · intro s t h
    exact Subtype.ext (congrArg Prod.fst h)
  · rfl

/-- For every countable ordinal there is a fan with a nonempty derivative of that order. -/
theorem exists_fan_derived {α : Ordinal.{0}} (hα : α < ω₁) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ T2Space Y ∧ PathConnectedSpace Y ∧
      IsFanSpace Y ∧ ∃ (q : Y → ℝ) (v : Y), Continuous q ∧ (derived (Steps q v) α).Nonempty := by
  obtain ⟨z, hz⟩ := exists_good
  obtain ⟨Z, hZc, hZn, hZG, -, hzZ, hzD⟩ := exists_labels α hα z hz 1 one_pos
  obtain ⟨Y, _, h1, h2, h3, h4, q, v, f, hq, hf, h⟩ :=
    exists_fan hZc hZn ⟨z, hzZ⟩ fun w hw ↦ (hZG w hw).isArcLabel
  exact ⟨Y, _, h1, h2, h3, h4, q, v, hq, _,
    map_mem_derived (R := Steps q v) hf (fun n ↦ ⟨n, h n⟩) α _ hzD⟩

theorem pathConnectedSpace_of_isDendroid {M : Type} [TopologicalSpace M] (hM : IsDendroid M) :
    PathConnectedSpace M := by
  have : ArcConnectedSpace M := hM.2.1
  have : ConnectedSpace M := hM.1.1.2.2.1
  have : Nonempty M := inferInstance
  refine ⟨this, fun x y ↦ ?_⟩
  by_cases h : x = y
  · exact h ▸ Joined.refl x
  · obtain ⟨p, -⟩ := ArcConnectedSpace.exists_arc x y h
    exact ⟨p⟩

/-- For every dendroid there is a fan that is neither a continuous image nor a subspace of it. -/
theorem exists_fan_of_isDendroid {M : Type} [TopologicalSpace M] (hM : IsDendroid M) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), IsFanSpace Y ∧
      (¬ ∃ f : M → Y, Continuous f ∧ Function.Surjective f) ∧ ¬ ∃ f : Y → M, IsEmbedding f := by
  have : CompactSpace M := hM.1.1.2.1
  have : MetrizableSpace M := hM.1.2
  have : PathConnectedSpace M := pathConnectedSpace_of_isDendroid hM
  obtain ⟨α, hα, h⟩ := exists_bound.{0, 0} M
  obtain ⟨Y, _, h1, h2, h3, h4, q, v, hq, hne⟩ := exists_fan_derived hα
  obtain ⟨k1, k2⟩ := h Y q hq v hne
  exact ⟨Y, _, h4, k1, k2 hM.2.2.2⟩

/-- No dendroid maps continuously onto every dendroid. -/
theorem op1631 : ¬ MartinezCommonModelForDendroids := by
  rintro ⟨M, _, hM, h⟩
  obtain ⟨Y, _, hY, h1, -⟩ := exists_fan_of_isDendroid hM
  exact h1 (h Y hY.1)

/-- No fan maps continuously onto every fan. -/
theorem op2498 : ¬ MartinezCommonModelForFans := by
  rintro ⟨M, _, hM, h⟩
  obtain ⟨Y, _, hY, h1, -⟩ := exists_fan_of_isDendroid hM.1
  exact h1 (h Y hY)

/-- No fan contains a topological copy of every fan. -/
theorem op1632 : ¬ MartinezUniversalFan := by
  rintro ⟨M, _, hM, h⟩
  obtain ⟨Y, _, hY, -, h1⟩ := exists_fan_of_isDendroid hM.1
  exact h1 (h Y hY)

end TopologyByExample.OpenProblems.Resolved.Fans
