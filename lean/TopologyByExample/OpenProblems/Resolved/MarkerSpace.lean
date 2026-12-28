/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.CompactMarkers
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Choose
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A hereditarily disconnected Gδ set of markers

At each scale, finitely many balls suffice. Each fiber of the reference
map acquires at most countably many points across all scales. Their
distances from the reference point tend to zero. The resulting set
is Gδ and meets the complement of the fixed points in every nontrivial
subcontinuum containing a fixed point.

This implements the role of the sets in Section 3 of van Mill and Pol,
*A complete C-space whose square is strongly infinite-dimensional* (2006).

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.VanMillPol

open Metric

variable {K : Type} [MetricSpace K] [CompactSpace K]

private theorem markers_at_scale (F : Reference K) {Z : Set K}
    (hz : IsClosed Z) (hn : NestedOn Z) (r : ℝ) (hr : 0 < r) :
    ∃ M : Set K, IsGδ M ∧ M ⊆ Z ∧ (∀ a, (M ∩ F.f ⁻¹' {a}).Countable) ∧
      (∀ y ∈ M, F.f y ≠ y ∧ dist y (F.f y) ≤ 2 * r) ∧
      ∀ C ⊆ Z, IsCompact C → IsPreconnected C → ∀ x ∈ C, F.f x = x →
        (∃ y ∈ C, 2 * r < dist y x) → (C ∩ M).Nonempty := by
  choose B hg hs hi hb hh using fun c : K ↦ ball_markers F hz hn c r hr
  obtain ⟨E, he⟩ := isCompact_univ.elim_finite_subcover (fun c : K ↦ ball c (r / 2))
    (fun _ ↦ isOpen_ball) (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_ball_self (half_pos hr)⟩)
  let M := ⋃ c : E, B c.val
  refine ⟨M, IsGδ.iUnion (fun c ↦ hg c.val), iUnion_subset (fun c ↦ hs c.val), ?_, ?_, ?_⟩
  · intro a
    unfold M
    rw [iUnion_inter]
    apply countable_iUnion
    intro c
    apply Set.Subsingleton.countable
    exact fun x hx y hy ↦ hi _ hx.1 hy.1 ((show F.f x = a from hx.2).trans
      (show F.f y = a from hy.2).symm)
  · intro y hy
    obtain ⟨c, hc⟩ := mem_iUnion.mp hy
    exact hb c.val y hc
  intro C hcz hc hp x hx hfx hfar
  obtain ⟨c, hec, hxc⟩ := mem_iUnion₂.mp (he (mem_univ x))
  have hdist := mem_ball.mp hxc
  have hout : ∃ y ∈ C, r < dist y c := by
    obtain ⟨y, hy, hy'⟩ := hfar
    exact ⟨y, hy, by linarith [dist_triangle y c x, dist_comm c x]⟩
  obtain ⟨z, hz', hm⟩ := hh c C hcz hc hp x hx hfx hdist hout
  exact ⟨z, hz', mem_iUnion.mpr ⟨⟨c, hec⟩, hm⟩⟩

omit [CompactSpace K] in
private theorem disconnected (F : Reference K) (U : Set K)
    (hc : ∀ a, (U ∩ F.f ⁻¹' {a}).Countable) : TotallyDisconnectedSpace U := by
  refine totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mpr fun x ↦ ?_
  have hpre := isPreconnected_connectedComponent (x := x)
  have hpc := hpre.image Subtype.val continuous_subtypeVal.continuousOn
  have hsub : Subtype.val '' connectedComponent x ⊆ U ∩ F.f ⁻¹' {F.f x.val} := by
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨y.property, F.same hpc _ (mem_image_of_mem _ hy) _
      (mem_image_of_mem _ mem_connectedComponent)⟩
  have ht : (connectedComponent x).Countable :=
    countable_of_injective_of_countable_image Subtype.val_injective.injOn ((hc _).mono hsub)
  intro a ha b hb
  by_contra hne
  obtain ⟨r, hr, hno⟩ := ((ht.image (dist a)).dense_compl ℝ).inter_open_nonempty _
    isOpen_Ioo (nonempty_Ioo.mpr (dist_pos.mpr hne))
  have hord := (hpre.image (dist a) (continuous_const.dist continuous_id).continuousOn)
  exact hno (hord.ordConnected.out
    (show 0 ∈ dist a '' connectedComponent x from ⟨a, ha, dist_self _⟩)
    (mem_image_of_mem _ hb) ⟨hr.1.le, hr.2.le⟩)

/-- Add markers at all scales. Their union with the distinguished points is
a Gδ set and is hereditarily disconnected. It detects every nontrivial
continuum through one of the distinguished points. -/
theorem marker_space (F : Reference K) {Z : Set K} (hz : IsClosed Z) (hn : NestedOn Z) :
    ∃ U : Set K, IsGδ U ∧ TotallyDisconnectedSpace U ∧ U ⊆ Z ∧
      Z ∩ {x | F.f x = x} ⊆ U ∧
      ∀ C ⊆ Z, IsCompact C → IsPreconnected C → ∀ x ∈ C, F.f x = x →
        (∃ y ∈ C, y ≠ x) → ∃ y ∈ C, y ∈ U ∧ F.f y ≠ y := by
  let r (n : ℕ) := 1 / (n + 1 : ℝ)
  have hr (n) : 0 < r n := by unfold r; positivity
  have ha : Antitone r := by
    intro n m h
    exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right h 1)
  have small {d : ℝ} (hd : 0 < d) : ∃ n, 2 * r n < d := by
    have h : Tendsto (fun n ↦ 2 * r n) atTop (𝓝 0) := by
      simpa only [mul_zero] using
        (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul 2
    exact (h.eventually (gt_mem_nhds hd)).exists
  choose M hg hs hc hb hh using fun n ↦ markers_at_scale F hz hn (r n) (hr n)
  let P := Z ∩ {x | F.f x = x}
  let U := P ∪ ⋃ n, M n
  have hu : U ⊆ Z := union_subset inter_subset_left (iUnion_subset hs)
  refine ⟨U, ?_, disconnected F U ?_, hu, subset_union_left, ?_⟩
  · let D (n : ℕ) := {x | dist x (F.f x) ≤ 2 * r n}
    have hd (n) : IsGδ (D n) := F.tests {z | dist z.1 z.2 ≤ 2 * r n}
      (isClosed_le (continuous_fst.dist continuous_snd) continuous_const)
    have he : U = Z ∩ ⋂ n, (D n ∪ ⋃ i : Fin n, M i.val) := by
      ext x
      constructor
      · intro hx
        refine ⟨hu hx, mem_iInter.mpr fun n ↦ ?_⟩
        rcases hx with hp | h
        · left
          have hf : F.f x = x := hp.2
          change dist x (F.f x) ≤ 2 * r n
          rw [hf, dist_self]
          exact mul_nonneg (by norm_num) (hr n).le
        obtain ⟨m, hm⟩ := mem_iUnion.mp h
        rcases lt_or_ge m n with hmn | hnm
        · exact Or.inr (mem_iUnion.mpr ⟨⟨m, hmn⟩, hm⟩)
        exact Or.inl ((hb m x hm).2.trans
          (mul_le_mul_of_nonneg_left (ha hnm) (by norm_num)))
      rintro ⟨hx, hx'⟩
      by_cases he : x = F.f x
      · exact Or.inl ⟨hx, he.symm⟩
      obtain ⟨n, hn'⟩ := small (dist_pos.mpr he)
      obtain ⟨i, hi⟩ := mem_iUnion.mp ((mem_iInter.mp hx' n).resolve_left hn'.not_ge)
      exact Or.inr (mem_iUnion.mpr ⟨i.val, hi⟩)
    rw [he]
    exact hz.isGδ.inter (IsGδ.iInter fun n ↦ (hd n).union (IsGδ.iUnion fun i ↦ hg i.val))
  · intro a
    have ht : (P ∩ F.f ⁻¹' {a}).Subsingleton := by
      intro x hx y hy
      have hx' : F.f x = x := hx.1.2
      have hy' : F.f y = y := hy.1.2
      exact hx'.symm.trans (((show F.f x = a from hx.2).trans
        (show F.f y = a from hy.2).symm).trans hy')
    unfold U
    rw [union_inter_distrib_right, iUnion_inter]
    exact ht.countable.union (countable_iUnion fun n ↦ hc n a)
  · rintro C hcz hcmp hp x hx hfx ⟨y, hy, hne⟩
    obtain ⟨n, hn'⟩ := small (dist_pos.mpr hne)
    obtain ⟨z, hz', hm⟩ := hh n C hcz hcmp hp x hx hfx ⟨y, hy, hn'⟩
    exact ⟨z, hz', Or.inr (mem_iUnion.mpr ⟨n, hm⟩), (hb n z hm).1⟩

end TopologyByExample.OpenProblems.Resolved.VanMillPol
