/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ScheepersOmega.Basic
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.UrysohnsLemma
import TopologyByExample.Theorems.TinyBundle006

/-!
# A Cantor set obstructs both diagonal selections

View Cantor space as a binary matrix. For each row, the cells specified by the
first occurrence of a one are pairwise disjoint. A choice of one cell per row
has nonempty intersection. In a metric superspace, separate each cell from its
relative complement and from points sufficiently far from Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology Metric
open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Resolved.ScheepersOmega

private def cell (n m : ℕ) : Set (ℕ → Bool) :=
  {b | b (Nat.pair n m) = true} ∩
    ⋂ j ∈ Finset.range m, {b | b (Nat.pair n j) = false}

private theorem clopen_cell (n m : ℕ) : IsClopen (cell n m) := by
  refine IsClopen.inter ((isClopen_discrete {true}).preimage (continuous_apply _)) ?_
  exact isClopen_biInter_finset fun j _ ↦
    (isClopen_discrete {false}).preimage (continuous_apply _)

private theorem avoid_cell (b : ℕ → Bool) (n : ℕ) : ∀ᶠ m in atTop, b ∉ cell n m := by
  by_cases h : ∃ j, b (Nat.pair n j) = true
  · obtain ⟨j, hj⟩ := h
    filter_upwards [eventually_gt_atTop j] with m hm hmem
    have hz : b (Nat.pair n j) = false :=
      mem_iInter₂.mp hmem.2 j (Finset.mem_range.mpr hm)
    exact Bool.false_ne_true (hz.symm.trans hj)
  exact .of_forall fun m hm ↦ h ⟨m, hm.1⟩

private theorem meet_cells (k : ℕ → ℕ) : ∃ b, ∀ n, b ∈ cell n (k n) := by
  let b (i : ℕ) := decide ((Nat.unpair i).2 = k (Nat.unpair i).1)
  refine ⟨b, fun n ↦ ⟨?_, mem_iInter₂.mpr fun j hj ↦ ?_⟩⟩
  · simp [b]
  · simp [b, (Finset.mem_range.mp hj).ne]

variable {X : Type} [MetricSpace X]

private theorem rows {e : (ℕ → Bool) → X} (he : IsEmbedding e) :
    ∃ f : ℕ → ℕ → CpSpace X,
      (∀ n x, ∀ᶠ m in atTop, (f n m).val x = 0) ∧
      (∀ k : ℕ → ℕ, ∃ x, ∀ n, (f n (k n)).val x = 1) := by
  let r (m : ℕ) : ℝ := 1 / (m + 1 : ℝ)
  let far (m : ℕ) := {x | r m ≤ infDist x (range e)}
  have sep (n m : ℕ) : ∃ g : C(X, ℝ), EqOn g 0 (e '' (cell n m)ᶜ ∪ far m) ∧
      EqOn g 1 (e '' cell n m) ∧ ∀ x, g x ∈ Icc (0 : ℝ) 1 := by
    have hc := clopen_cell n m
    have hf : IsClosed (far m) := isClosed_le continuous_const (continuous_infDist_pt _)
    apply exists_continuous_zero_one_of_isClosed
      ((hc.compl.isClosed.isCompact.image he.continuous).isClosed.union hf)
      (hc.isClosed.isCompact.image he.continuous).isClosed
    rw [disjoint_left]
    rintro _ h ⟨b, hb, rfl⟩
    rcases h with h | h
    · exact (he.injective.mem_set_image.mp h) hb
    change r m ≤ infDist (e b) (range e) at h
    rw [infDist_zero_of_mem (mem_range_self b)] at h
    exact not_le_of_gt (by unfold r; positivity) h
  choose g hz ho _ using sep
  refine ⟨fun n m ↦ ⟨g n m, (g n m).continuous⟩, fun n x ↦ ?_, fun k ↦ ?_⟩
  · by_cases hx : x ∈ range e
    · obtain ⟨b, rfl⟩ := hx
      filter_upwards [avoid_cell b n] with m hm
      exact hz n m (.inl (mem_image_of_mem _ hm))
    have hc := (isCompact_range he.continuous).isClosed
    have hp := (hc.notMem_iff_infDist_pos (range_nonempty _)).mp hx
    have ht : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    filter_upwards [ht.eventually (gt_mem_nhds hp)] with m hm
    exact hz n m (.inr hm.le)
  obtain ⟨b, hb⟩ := meet_cells k
  exact ⟨e b, fun n ↦ ho n _ (mem_image_of_mem _ (hb n))⟩

/-- In a metric space containing a Cantor set, both selection properties fail. -/
public theorem cantor_obstruction {e : (ℕ → Bool) → X} (he : IsEmbedding e) :
    ¬Diagonal (origin X) ∧ ¬SelectionS1 (gammaCovers X) (omegaCovers X) := by
  obtain ⟨f, ht, hm⟩ := rows he
  have hone (n m) : ∃ x, (f n m).val x = 1 := by
    obtain ⟨x, hx⟩ := hm (fun _ ↦ m)
    exact ⟨x, hx n⟩
  constructor
  · intro h
    have hn (n m) : f n m ≠ origin X := by
      obtain ⟨x, hx⟩ := hone n m
      intro hf
      rw [hf] at hx
      exact zero_ne_one hx
    have hz (n) : Tendsto (f n) atTop (𝓝 (origin X)) := by
      apply (tendsto_subtype_rng (p := fun g : X → ℝ ↦ Continuous g)).mpr
      exact tendsto_pi_nhds.mpr fun x ↦
        tendsto_const_nhds.congr' ((ht n x).mono fun _ hm ↦ hm.symm)
    obtain ⟨k, hk⟩ := h f hn hz
    obtain ⟨x, hx⟩ := hm k
    have hv : Continuous (fun g : CpSpace X ↦ g.val) := continuous_subtypeVal
    have hc : IsClosed {g : CpSpace X | g.val x = 1} :=
      isClosed_eq ((continuous_apply x).comp hv) continuous_const
    have hs : (range fun n ↦ f n (k n)) ⊆ {g : CpSpace X | g.val x = 1} := by
      rintro _ ⟨n, rfl⟩
      exact hx n
    exact zero_ne_one (closure_minimal hs hc hk)
  intro h
  let U (n m : ℕ) := {x | (f n m).val x ≠ 1}
  have ha (n) : range (U n) ∈ gammaCovers X := by
    have hp (m) : U n m ≠ univ := by
      obtain ⟨x, hx⟩ := hone n m
      exact fun hu ↦ (show x ∈ U n m from hu.symm ▸ mem_univ x) hx
    have hg := isGammaCover_range_of_eventually (U n) hp fun x ↦
      (ht n x).mono fun _ hx ↦ ne_of_eq_of_ne hx zero_ne_one
    refine ⟨⟨hg.toIsCover, ?_⟩, hg⟩
    rintro _ ⟨m, rfl⟩
    exact (isClosed_eq (f n m).property continuous_const).isOpen_compl
  obtain ⟨V, hv, hc⟩ := h (fun n ↦ range (U n)) ha
  choose k hk using hv
  obtain ⟨x, hx⟩ := hm k
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hc.1.covers x
  rw [← hk n] at hn
  exact hn (hx n)

end TopologyByExample.OpenProblems.Resolved.ScheepersOmega
