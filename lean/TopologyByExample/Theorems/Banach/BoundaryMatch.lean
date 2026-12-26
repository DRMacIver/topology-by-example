/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BoundaryStep

/-!
# Relative uniqueness of absorbing boundaries in the Hilbert cube

An alternating construction with summable errors matches the two
boundaries by an ambient homeomorphism. We may prescribe its values
on a compact subset of the complement. The same argument gives
arbitrarily small corrections of a prescribed ambient homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.Banach

open Unknot

variable {F G A B : Set Cube}

private theorem agrees_limit {h : Cube ≃ₜ Cube} {m : ℕ → BoundaryMatch F G A B}
    (hm : ∀ n, (m n).Extends (m (n + 1))) (ht : Tendsto (fun n ↦ (m n).h) atTop (𝓝 h))
    (n : ℕ) : EqOn h (m n).h ((m n).s ∪ A) := by
  intro x hx
  apply tendsto_nhds_unique (((continuous_at_point x).tendsto h).comp ht)
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop n] with k hk
  have hnk : (m n).Extends (m k) := by
    induction k, hk using Nat.le_induction with
    | base => exact .refl _
    | succ k _ ih => exact ih.trans (hm k)
  exact (hnk.2.2 hx).symm

/-- Match two absorbing boundaries in an arbitrary neighbourhood of a
specified homeomorphism, keeping its values on a compact subset of the
first complement whose image lies in the second complement. -/
theorem match_boundaries_near (hf : IsAbsorbingBoundary F) (hg : IsAbsorbingBoundary G)
    {e : Cube ≃ₜ Cube} (ha : IsCompact A) (ha' : A ⊆ Fᶜ) (hb' : e '' A ⊆ Gᶜ)
    {U : Set (Cube ≃ₜ Cube)} (hu : U ∈ 𝓝 e) :
    ∃ h ∈ U, h '' F = G ∧ EqOn h e A := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable (Cube ≃ₜ Cube)
  let M := BoundaryMatch F G A (e '' A)
  let start : M := ⟨e, ∅, ∅, isCompact_empty, isCompact_empty, empty_subset _,
    empty_subset _, image_empty _, rfl⟩
  obtain ⟨P, hp, hP⟩ := hf.sigmaCompact
  obtain ⟨Q, hq, hQ⟩ := hg.sigmaCompact
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hu
  let ρ := fun n : ℕ ↦ (r / 2) / 2 / 2 ^ n
  have hstep (n : ℕ) (m : M) :
      ∃ l : M, m.Extends l ∧ P n ⊆ l.s ∧ Q n ⊆ l.t ∧ l.h ∈ Metric.ball m.h (ρ n) :=
    m.add_pair hf hg ha' hb' ha (ha.image e.continuous)
      (hp n) ((subset_iUnion P n).trans hP.subset)
      (hq n) ((subset_iUnion Q n).trans hQ.subset)
      (Metric.ball_mem_nhds _ (by unfold ρ; positivity))
  choose step hnext using hstep
  let m : ℕ → M := Nat.rec start step
  have hm (n) : (m n).Extends (m (n + 1)) := (hnext n (m n)).1
  have hb (n) : dist (m n).h (m (n + 1)).h ≤ ρ n :=
    (dist_comm _ _).trans_le (Metric.mem_ball.mp (hnext n (m n)).2.2.2).le
  obtain ⟨h, ht⟩ := cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric_two
    (f := fun n ↦ (m n).h) hb)
  refine ⟨h, hs ?_, subset_antisymm ?_ ?_, fun x hx ↦ agrees_limit hm ht 0 (.inr hx)⟩
  · rw [Metric.mem_ball, dist_comm]
    exact (dist_le_of_le_geometric_two_of_tendsto₀ hb ht).trans_lt (half_lt_self hr)
  · rintro _ ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hP.symm.subset hx)
    have hxn := (hnext n (m n)).2.1 hn
    rw [agrees_limit hm ht (n + 1) (.inl hxn)]
    exact (m (n + 1)).ht ((m (n + 1)).matched.subset (mem_image_of_mem _ hxn))
  · intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hQ.symm.subset hy)
    obtain ⟨x, hx, he⟩ := (m (n + 1)).matched.symm.subset ((hnext n (m n)).2.2.1 hn)
    exact ⟨x, (m (n + 1)).hs hx, (agrees_limit hm ht (n + 1) (.inl hx)).trans he⟩

/-- Any two absorbing boundaries are ambiently homeomorphic. -/
theorem match_boundaries (hf : IsAbsorbingBoundary F) (hg : IsAbsorbingBoundary G) :
    ∃ h : Cube ≃ₜ Cube, h '' F = G := by
  obtain ⟨h, -, he, -⟩ := match_boundaries_near hf hg (e := Homeomorph.refl Cube)
    isCompact_empty (empty_subset _) (by rw [image_empty]; exact empty_subset _) univ_mem
  exact ⟨h, he⟩

/-- A homeomorphism between compact subsets of the two complements extends
to an ambient homeomorphism carrying the first boundary onto the second. -/
theorem match_boundaries_extending (hf : IsAbsorbingBoundary F) (hg : IsAbsorbingBoundary G)
    (hka : IsCompact A) (hkb : IsCompact B) (ha : A ⊆ Fᶜ) (hb : B ⊆ Gᶜ) (d : A ≃ₜ B) :
    ∃ h : Cube ≃ₜ Cube, h '' F = G ∧ ∀ x : A, h x = d x := by
  obtain ⟨e, he⟩ := extend_homeomorph (hf.isZSet hka (.inr ha)) (hg.isZSet hkb (.inr hb)) d
  have hm : e '' A ⊆ Gᶜ := by
    rintro _ ⟨x, hx, rfl⟩
    rw [he ⟨x, hx⟩]
    exact hb (d _).property
  obtain ⟨h, -, hfg, hag⟩ := match_boundaries_near hf hg hka ha hm univ_mem
  exact ⟨h, hfg, fun x ↦ (hag x.property).trans (he x)⟩

end TopologyByExample.Banach
