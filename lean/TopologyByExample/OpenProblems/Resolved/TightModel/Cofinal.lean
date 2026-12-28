/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.BuildLadder

/-!
# Stationary tests for a ladder built from a name

A stationary domain supplies long possibilities on every cone.
Cofinality of the bounds along generic branches and tallness on
stationary sets give the ground test for insertion.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel CohenSymmetry StationaryIdeal

namespace IdealRead

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B L U X Y S J R T D f g t s r i j k b a p Ω δ α β γ : ZFSet.{u}}

open TreeTrace

namespace Schedule

variable {M : CTM.{u}} {E : Data M.carrier} {C : ZFSet.{u}} (h : Schedule E f g C)
  {G : Set ZFSet.{u}} (hg : IsGeneric E.treePoset G)

include h

include hg in
/-- The bounds belong to the named ideal on the given branch. -/
theorem on_branch (ht : t ∈ G) : h.ladder.bound t ∈ E.ideal G :=
  (E.accepts_iff (hg.subset ht) (h.accepted (hg.subset ht)).1).mp
    (h.accepted (hg.subset ht)).2 G hg ht

include hg in
/-- An ideal member is almost covered by a bound arbitrarily high on the branch. -/
theorem cofinal (ha : A ∈ E.ideal G) (hr : r ∈ G) :
    ∃ t ∈ G, r ⊆ t ∧ AlmostSub A (h.ladder.bound t) := by
  have := M.model
  obtain ⟨ha, s, hs, hsa⟩ := mem_trace.mp ha
  obtain ⟨a, ha', has, har⟩ := hg.directed hs hr
  have hle := @souslinTreePoset_le_iff _ _ E.T E.tree E.souslin
  obtain ⟨hav, hsub, hc⟩ := (mem_cntSubsetsIn aleph1In_mem).mp ha
  obtain ⟨δ, hδ, had⟩ := countable_cut hav hc hsub
  have hi := apply_mem_codomain h.inj.1 ha
  have ho := isOrdinal_aleph1In (M := M.carrier)
  have hb := union_mem_of_isOrdinal ho (E.souslin.isOrdinal_dom (hg.subset ha'))
    (union_mem_of_isOrdinal ho hδ (isLimitOrdinal_aleph1In.2.2 _ hi))
  obtain ⟨α, hα, hβα⟩ := h.club.2.1 _ hb
  have hu := (ho.mem (h.club.1 hα)).subset_of_mem hβα
  obtain ⟨t, ht, he, hat⟩ := E.at_level hg ha' (h.club.1 hα)
    (fun _ h ↦ hu (ZFSet.mem_union.mpr (.inl h)))
  refine ⟨t, ht, fun _ h ↦ hat ((hle.mp har).2.2 h), h.covers (hg.subset ht)
    (he.symm ▸ hα) ha ⟨?_, E.accept_mono (fun _ h ↦ hat ((hle.mp has).2.2 h))
      (E.accept_label (hg.subset hs) hsa), _, ?_, graph h.inj.1 ha⟩⟩
  · rw [he]
    exact fun _ h ↦ hu (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl (had h)))))
  rw [he]
  exact hu (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))))

/-- Every cone has stationarily many possible long labels. -/
theorem rich (hv : E.Valid) : h.ladder.Rich := by
  intro r hr
  obtain ⟨G, hg, hrg⟩ := exists_generic M E.treePoset hr
  refine ⟨ZFSet.sep_subset, fun D hd hcl ↦ ?_⟩
  have he := ccc_aleph1In_eq M _ (souslinTreePoset_hasCCC _ E.tree E.souslin) hg
  have hcl' : IsClubIn (M.extend _ hg).carrier D := by
    unfold IsClubIn IsClubInAt
    rw [he]
    exact hcl
  obtain ⟨i, hi, hid⟩ := (hv _ hg).1.2 D (subset_genericExtension _ hg.one_mem hd) hcl'
  obtain ⟨hi, s, hs, hsi⟩ := mem_trace.mp hi
  obtain ⟨a, ha, has, har⟩ := hg.directed hs hrg
  have hle := @souslinTreePoset_le_iff _ _ E.T E.tree E.souslin
  obtain ⟨t, ht, he, hat⟩ := E.souslin.2.2.2.2.1 _ (hg.subset ha) _
    (union_mem_of_isOrdinal isOrdinal_aleph1In (E.souslin.isOrdinal_dom (hg.subset ha)) hi)
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  refine ⟨i, ZFSet.mem_sep.mpr ⟨hi, t, ht, fun _ h ↦ hat ((hle.mp har).2.2 h), ?_,
    E.mono _ (hg.subset hs) _ ht (fun _ h ↦ hat ((hle.mp has).2.2 h)) i hsi⟩, hid⟩
  rw [he]
  exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

/-- Every stationary ground projection contains infinitely many
witnesses below one bound, as required for the insertion argument. -/
theorem thick (hv : E.Valid) : h.ladder.Thick := by
  have := M.model
  intro R hr hsub hx hst
  obtain ⟨G, hg, hstat⟩ := some_stationary E.tree E.souslin hr hsub hst
  have := (M.extend _ hg).model
  have hm : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have htr := trace_mem hg (W := (M.extend _ hg).carrier) (hm aleph1In_mem)
    (hm hr) (genericSet_mem_genericExtension _ hg.toIsFilter)
  have hle := @souslinTreePoset_le_iff _ _ E.T E.tree E.souslin
  obtain ⟨A, ha, hs, hinf⟩ := (hv G hg).2.2 _ htr (by
    intro i hi
    obtain ⟨hi, y, hy, hyi⟩ := mem_trace.mp hi
    obtain ⟨s, hs, hsy, hsi⟩ := hx _ _ hyi
    exact mem_trace.mpr ⟨hi, s, hg.upward hy hs (hle.mpr ⟨hg.subset hy, hs, hsy⟩), hsi⟩) hstat
  obtain ⟨Y, hy, hyr, hcy, hlabel⟩ := labels E.tree E.souslin hg hr
    (trans (E.ideal_mem hg) ha) (((hv G hg).2.1.1 _ ha).2) hs
  obtain ⟨r, hr, hread⟩ := above_labels E.tree E.souslin hg hy hcy (fun _ h ↦ hsub (hyr h))
  obtain ⟨t, ht, hrt, hcov⟩ := h.cofinal hg ha hr
  refine ⟨t, hg.subset ht, fun hf ↦ hinf ((hf.union hcov).subset ?_)⟩
  intro i hi
  by_cases hi' : i ∈ h.ladder.bound t
  · obtain ⟨y, hy, hyi⟩ := hlabel i hi
    obtain ⟨hi, hti⟩ := ZFSet.mem_sep.mp hi'
    exact .inl ⟨hi, hti, y, hg.subset hy, fun _ h ↦ hrt (hread y hy i hyi h), hyr hyi⟩
  exact .inr ⟨hi, hi'⟩

end Schedule

end IdealRead

end TopologyByExample.Forcing.TreePromises
