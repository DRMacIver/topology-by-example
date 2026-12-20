/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiftHull.Sequence

/-!
# Cofinal hulls along a sequence

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LiftHull

-- The topology is parametrized by a choice of generators.
set_option linter.concreteInstances false

variable [F : Family] {u : ℕ → Point} {z : Point} {t : ℝ} {A B : Gen}

/-- The active generators along a sequence. -/
def active (u : ℕ → Point) : Set Gen :=
  {A ∈ F.member | ∃ᶠ n in atTop, u n ∈ hull A.carrier}

/-- Every limit of a sequence escaping finite sets descends from each active generator. -/
theorem active_desc (hz : Tendsto u atTop (𝓝 z)) (hu : Tendsto u atTop cofinite)
    (ha : A ∈ active u) : z ∈ desc A.carrier := by
  have hs := (closed_hull_subset ha.1 (sdiff_subset (s := A.carrier) (t := {z})))
  have hm : z ∈ hull (A.carrier \ {z}) := by
    refine hs.mem_of_frequently_of_tendsto ?_ hz
    refine (ha.2.and_eventually (hu.eventually (eventually_cofinite_ne z))).mono ?_
    rintro n ⟨hn, hne⟩
    have hsub : A.carrier ⊆ (A.carrier \ {z}) ∪ {z} :=
      fun _ h ↦ or_iff_not_imp_right.mpr fun he ↦ ⟨h, he⟩
    have hh := hull_mono hsub hn
    rw [hull_union, hull_of_finite (finite_singleton _)] at hh
    exact hh.resolve_right hne
  exact desc_mono sdiff_subset ((mem_hull.mp hm).resolve_left fun h ↦ h.2 rfl)

/-- An active level cannot exceed the limiting height. -/
theorem active_level (ht : Tendsto (height ∘ u) atTop (𝓝 t)) (hu : Tendsto u atTop cofinite)
    (ha : A ∈ active u) : A.level ≤ t := by
  by_contra! hh
  obtain ⟨c, htc, hc⟩ := exists_between hh
  have hm := A.limit _ (Ioi_mem_nhds hc)
  obtain ⟨n, hn, hs, hx⟩ := (ha.2.and_eventually
    ((ht.eventually (Iio_mem_nhds htc)).and (hu.eventually hm.eventually_cofinite_notMem))).exists
  rcases mem_hull.mp hn with h | h
  · exact hx ⟨h, not_lt.mpr (show height (u n) < c from hs).le⟩
  exact (A.lt_height_of_mem_desc h).not_ge ((show height (u n) < c from hs).trans hc).le

/-- A point above the limiting height that does not cluster is missed by an active hull. -/
theorem missing_active (ht : Tendsto (height ∘ u) atTop (𝓝 t)) (hu : Tendsto u atTop cofinite)
    (hz : t < height z) (hn : ¬ MapClusterPt z atTop u) :
    ∃ A ∈ active u, z ∉ hull A.carrier := by
  by_contra! hh
  apply hn
  refine mapClusterPt_iff_frequently.mpr fun V hv ↦ ?_
  obtain ⟨U, hs, ho, hzu⟩ := mem_nhds_iff.mp hv
  obtain ⟨_, ⟨a, L, P, hl, rfl⟩, hx, hsub⟩ := basis.exists_subset_of_mem_open hzu ho
  have he : ∀ᶠ n in atTop, ∀ A ∈ L, u n ∉ hull A.carrier := by
    refine (eventually_all_finset L).mpr fun A ha ↦ ?_
    by_contra h
    exact hx.2.1 A ha (hh A ⟨hl A ha, h⟩)
  refine ((ht.eventually (Iio_mem_nhds (hz.trans hx.1))).and
    (he.and (hu.eventually P.eventually_cofinite_notMem))).frequently.mono ?_
  exact fun _ h ↦ hs (hsub h)

/-- Among terms belonging to an active hull, sufficiently late ones belong
simultaneously to every active hull of no higher priority. -/
theorem frequent_below (hz : Tendsto u atTop (𝓝 z)) (hu : Tendsto u atTop cofinite)
    (ha : A ∈ active u) :
    ∃ᶠ n in atTop, ∀ B ∈ active u, B.rank ≤ A.rank → u n ∈ hull B.carrier := by
  refine (ha.2.and_eventually (eventual_agreement ha.1 hz)).mono ?_
  rintro n ⟨hn, he⟩ B hb hr
  have hsub := desc_inter_subset (F.ok.thin A ha.1 B hb.1 hr)
    ⟨active_desc hz hu ha, active_desc hz hu hb⟩
  exact hull_subset_hull inter_subset_right
    (he hn _ inter_subset_left (desc_subset_hull _ hsub))

/-- No active hull can have maximum priority when none of the terms cluster. -/
theorem no_maximum (hz : Tendsto u atTop (𝓝 z)) (hu : Tendsto u atTop cofinite)
    (ht : Tendsto (height ∘ u) atTop (𝓝 t)) (hs : ∀ n, t < height (u n))
    (hn : ∀ n, ¬ MapClusterPt (u n) atTop u)
    (ha : A ∈ active u) : ∃ B ∈ active u, A.rank < B.rank := by
  by_contra! hh
  obtain ⟨e, he, hm⟩ := exists_seq_forall_of_frequently (frequent_below hz hu ha)
  obtain ⟨B, hb, hmiss⟩ := missing_active (ht.comp he) (hu.comp he) (hs (e 0))
    (fun h ↦ hn (e 0) (h.of_comp he))
  have hbu : B ∈ active u := ⟨hb.1, he.frequently hb.2⟩
  exact hmiss (hm 0 B hbu (hh B hbu))

/-- In particular every active level is strictly below the limiting height. -/
theorem active_level_lt (hz : Tendsto u atTop (𝓝 z)) (hu : Tendsto u atTop cofinite)
    (ht : Tendsto (height ∘ u) atTop (𝓝 t)) (hs : ∀ n, t < height (u n))
    (hn : ∀ n, ¬ MapClusterPt (u n) atTop u)
    (ha : A ∈ active u) : A.level < t := by
  obtain ⟨B, hb, h₁⟩ := no_maximum hz hu ht hs hn ha
  obtain ⟨C, hc, h₂⟩ := no_maximum hz hu ht hs hn hb
  have hbc : B.level ≤ C.level := (Prod.Lex.le_iff.mp h₂.le).elim le_of_lt fun h ↦ h.1.le
  refine lt_of_lt_of_le ?_ (active_level ht hu hc)
  rcases Prod.Lex.lt_iff.mp h₁ with h | ⟨h, h'⟩
  · exact lt_of_lt_of_le h hbc
  rcases Prod.Lex.lt_iff.mp h₂ with k | ⟨_, k'⟩
  · exact lt_of_eq_of_lt h k
  · have he : A.down < B.down := h'
    have hf : B.down < C.down := k'
    exact False.elim (by revert he hf; cases A.down <;> cases B.down <;> cases C.down <;> decide)

/-- A single subsequence eventually belongs to every active hull. -/
theorem active_subsequence (hz : Tendsto u atTop (𝓝 z)) (hu : Tendsto u atTop cofinite)
    (h : (active u).Nonempty) :
    ∃ e : ℕ → ℕ, Tendsto e atTop atTop ∧
      ∀ A ∈ active u, ∀ᶠ n in atTop, u (e n) ∈ hull A.carrier := by
  obtain ⟨a, ha, hc⟩ := exists_cofinal h
  choose e he hm using fun n ↦ frequently_atTop.mp (frequent_below hz hu (ha n)) n
  exact ⟨e, tendsto_atTop_mono he tendsto_id,
    fun A hA ↦ (hc A hA).mono fun n hn ↦ hm n A hA hn⟩

end TopologyByExample.LiftHull
