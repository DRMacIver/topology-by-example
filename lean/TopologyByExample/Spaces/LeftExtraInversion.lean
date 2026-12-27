/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraTranslations
public import TopologyByExample.Spaces.LeftDeletionCompact

/-!
# Compact-open inversion on left deletion lines

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule}

/-- Sufficiently small positive translations carry a compact set
into any prescribed open superset. -/
theorem eventually_maps {t : ℕ → ℝ} (hp : ∀ n, 0 < t n) (ht : Tendsto t atTop (𝓝 0))
    {K U : Set (Line I)} (hk : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U) :
    ∀ᶠ n in atTop, MapsTo (shift I (t n)) K U := by
  refine hk.induction_on (p := fun A ↦ ∀ᶠ n in atTop, MapsTo (shift I (t n)) A U)
    (Eventually.of_forall fun _ ↦ mapsTo_empty _ _) ?_ ?_ ?_
  · exact fun _ _ hab h ↦ h.mono fun _ hn ↦ hn.mono_left hab
  · exact fun _ _ ha hb ↦ (ha.and hb).mono fun _ hn ↦ hn.1.union hn.2
  intro x hx
  obtain ⟨a, ha, hg⟩ := compact_gaps hk x hx
  obtain ⟨b, hb, hU⟩ := right (hu.mem_nhds (hs hx))
  obtain ⟨c, hc, hc'⟩ := exists_between hb
  refine ⟨K ∩ val ⁻¹' Ioo a c, inter_mem_nhdsWithin _ ((continuous_val.tendsto x)
    (Ioo_mem_nhds ha hc)), ?_⟩
  filter_upwards [ht.eventually (gt_mem_nhds (sub_pos.mpr hc'))] with n hn
  rintro y ⟨hy, ha', hc''⟩
  apply hU
  change (shift I (t n) y).val ∈ Ico x.val b
  rw [shift_val]
  exact ⟨(hg y hy ha').trans (le_add_of_nonneg_right (hp n).le), by linarith⟩

theorem not_compact_open (I : Rule) : ¬CompactOpenHomeoGroup (Line I) := by
  intro h
  let : TopologicalSpace (Line I ≃ₜ Line I) := compactOpenHomeoTopology (Line I)
  obtain ⟨t, -, hp, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  have he : Tendsto (fun n ↦ shift I (t n)) atTop (𝓝 (Homeomorph.refl _)) := by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    exact fun _ hk _ hu hs ↦ eventually_maps hp ht hk hu hs
  have hi := (h.continuous_symm.tendsto _).comp he
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at hi
  let x : Line I := ⟨0⟩
  apply not_from_left (x := x) (u := fun n ↦ (shift I (t n)).symm x)
  · exact fun n ↦ sub_lt_self _ (hp n)
  refine tendsto_nhds.mpr fun U hu hx ↦ ?_
  exact (hi {x} isCompact_singleton U hu (by simpa using hx)).mono fun n hn ↦
    hn (mem_singleton x)

end TopologyByExample.LeftDeletion.Line
