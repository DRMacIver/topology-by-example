/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiftHull.Active
public import TopologyByExample.Spaces.LiftHull.Maximal

/-!
# Coherence from maximality of a family of closed generators

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LiftHull

-- The topology is parametrized by a choice of generators.
set_option linter.concreteInstances false

variable [F : Family] {u : ℕ → Point} {z : Point} {t : ℝ} {K S : Set Point}

/-- A sequence in a compact set cannot avoid clustering at all its terms.
Adjoining a further descending generator would violate maximality. -/
theorem cluster_term (hm : Maximal Admissible F.member) (hk : IsCompact K)
    (hu : ∀ n, u n ∈ K) : ∃ n, MapClusterPt (u n) atTop u := by
  by_contra! hn
  obtain ⟨s, z, t, hs, hnc, hz, hco, ht, hhigh⟩ := thin_sequence hk u hu hn
  obtain ⟨G, hg, _⟩ := missing_active ht hco (hhigh 0) (hnc 0)
  obtain ⟨e, he, he'⟩ := active_subsequence hz hco ⟨G, hg⟩
  let R : Gen := {
    carrier := range (s ∘ e)
    level := t
    down := true
    infinite := range_infinite (hco.comp he)
    countable := countable_range _
    limit := fun _ hv ↦ finite_exceptions (P := fun x ↦ height x ∈ _)
      ((ht.comp he).eventually hv)
    side := by
      rintro _ ⟨n, rfl⟩
      exact hhigh _ }
  have level (A : Gen) (ha : A ∈ active s) : A.level < R.level :=
    active_level_lt hz hco ht hhigh hnc ha
  have miss (A : Gen) (ha : A ∈ F.member) (hi : A ∉ active s) :
      (R.carrier ∩ hull A.carrier).Finite := by
    have h : ∀ᶠ n in atTop, s n ∉ hull A.carrier := by
      by_contra h
      exact hi ⟨ha, h⟩
    exact (finite_exceptions (s := s ∘ e) (P := fun x ↦ x ∉ hull A.carrier)
      (he.eventually h)).subset fun _ hx ↦ ⟨hx.1, not_not.mpr hx.2⟩
  have hit (A : Gen) (ha : A ∈ active s) : (R.carrier \ desc A.carrier).Finite := by
    have hf := A.limit _ (Iio_mem_nhds (level A ha))
    have ha' := (hco.comp he).eventually hf.eventually_cofinite_notMem
    refine finite_exceptions (s := s ∘ e) (P := fun x ↦ x ∈ desc A.carrier) ?_
    filter_upwards [he' A ha, ha'] with n hn he
    exact (mem_hull.mp hn).resolve_left fun h ↦ he ⟨h, not_lt.mpr (hhigh _).le⟩
  have hr : R.carrier ⊆ K := by rintro _ ⟨n, rfl⟩; exact hs _
  refine not_subset_compact hk (add_generator F.ok R ?_ ?_ ?_ hm) hr
  · rintro _ ⟨n, rfl⟩
    obtain ⟨B, hb, hmiss⟩ := missing_active ht hco (hhigh (e n)) (hnc (e n))
    exact ⟨B, hb.1, level B hb, fun h ↦ hmiss (desc_subset_hull _ h), hit B hb⟩
  · intro A ha hrank
    have hle : A.level ≤ R.level :=
      (Prod.Lex.le_iff.mp hrank).elim le_of_lt fun h ↦ h.1.le
    rcases hle.lt_or_eq with h | h
    · exact thin_of_lt h
    by_cases hd : A.down = true
    · by_cases hh : (A.carrier ∩ desc R.carrier).Nonempty
      · obtain ⟨x, hx, hx'⟩ := hh
        obtain ⟨B, hb, hl, hxb, hf⟩ := F.ok.witness A ha hd x hx
        by_cases hba : B ∈ active s
        · have hd' : desc R.carrier ⊆ desc B.carrier :=
            desc_subset_of_finite_sdiff ((hit B hba).subset
              (sdiff_subset_sdiff subset_rfl (desc_subset_hull _)))
          exact (hxb (hd' hx')).elim
        refine hf.subset fun y hy ↦ ⟨hy.1, fun hy' ↦ ?_⟩
        exact not_mem_desc_of_finite (miss B hb hba)
          (desc_inter_subset (thin_of_lt (hl.trans_eq h)) ⟨hy.2, hy'⟩)
      · rw [not_nonempty_iff_eq_empty.mp hh]
        exact finite_empty
    · refine (finite_empty (α := Point)).subset fun y hy ↦ ?_
      have hs : height y ≤ A.level := by simpa [hd] using A.side y hy.1
      exact ((R.lt_height_of_mem_desc hy.2).not_ge (hs.trans_eq h)).elim
  · intro A ha hrank
    have hle : R.level ≤ A.level :=
      (Prod.Lex.le_iff.mp hrank).elim le_of_lt fun h ↦ h.1.le
    exact (miss A ha fun h ↦ (level A h).not_ge hle).subset
      (inter_subset_inter subset_rfl (desc_subset_hull _))

/-- Every subset of a compact set is compact for a maximal family. -/
theorem compact_of_subset (hm : Maximal Admissible F.member)
    (hk : IsCompact K) (hs : S ⊆ K) : IsCompact S := by
  refine ((compact_countable hk).mono hs).isLindelof.isCompact
    (IsCountablyCompact.of_seq_clusterPt ?_)
  intro s h
  obtain ⟨e, he, hs'⟩ := exists_seq_forall_of_frequently h.frequently
  obtain ⟨n, hn⟩ := cluster_term hm hk (u := s ∘ e) (fun n ↦ hs (hs' n))
  exact ⟨s (e n), hs' n, hn.of_comp he⟩

/-- Every maximal family gives a coherent topology. -/
theorem coherentSpace (hm : Maximal Admissible F.member) : CoherentSpace Point where
  isCompact_inter _ _ hk _ _ _ := compact_of_subset hm hk inter_subset_left

end TopologyByExample.LiftHull
