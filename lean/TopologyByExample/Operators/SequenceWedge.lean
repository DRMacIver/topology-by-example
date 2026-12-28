/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Theorems.QuasiRegular
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.CozeroComplements
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Theorems.ConnectednessExtremes
import all TopologyByExample.Theorems.CozeroComplements
import Mathlib.Topology.Separation.Connected

/-!
# Attaching a sequence at a point of a strongly connected space

The isolated terms form a cozero set. A disjoint cozero set avoids its
limit and hence vanishes on the whole strongly connected summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology OnePoint

namespace TopologyByExample.SequenceWedge

open WedgeAt

variable {Y : Type*} [TopologicalSpace Y] {y : Y}

/-- Attach a sequence converging to a designated point. -/
abbrev Space (y : Y) := WedgeAt (OnePoint ℕ) Y ∞ y

omit [TopologicalSpace Y] in
theorem countable [Countable Y] : Countable (Space y) := by
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  apply countable_univ_iff.mp
  rw [← WedgeAt.range_inl_union_range_inr]
  exact (countable_range _).union (countable_range _)

theorem t1 [T1Space Y] : T1Space (Space y) :=
  (t1Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩

theorem compact [CompactSpace Y] : CompactSpace (Space y) := by
  refine ⟨?_⟩
  rw [← WedgeAt.range_inl_union_range_inr]
  exact (isCompact_range WedgeAt.continuous_inl).union (isCompact_range WedgeAt.continuous_inr)

private theorem open_nat {a : OnePoint ℕ} (ha : a ≠ ∞) : IsOpen ({a} : Set (OnePoint ℕ)) := by
  obtain ⟨n, rfl⟩ := OnePoint.ne_infty_iff_exists.mp ha
  simpa using isOpenMap_coe {n} (isOpen_discrete _)

private theorem open_spike {a : OnePoint ℕ} (ha : a ≠ ∞) :
    IsOpen ({inl a} : Set (Space y)) := by
  simpa using isOpen_image_inl_of_notMem (y₀ := y) (open_nat ha) (show ∞ ∉ {a} from ha.symm)

private theorem spike : IsCozero ({∞}ᶜ : Set (OnePoint ℕ)) := by
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  let A := ({∞}ᶜ : Set (OnePoint ℕ))
  change IsCozero A
  simpa using isCozero_sUnion ((to_countable A).image fun a ↦ ({a} : Set (OnePoint ℕ)))
    (forall_mem_image.mpr fun _ ha ↦
      clopen_zero (IsClopen.compl ⟨isClosed_singleton, open_nat ha⟩))

theorem not_cozero [T1Space Y] [Nontrivial Y] [StronglyConnectedSpace Y] :
    ¬ CozeroComplementedSpace (Space y) := by
  intro h
  obtain ⟨V, hv, hd, hc⟩ := h.out _ (spike.preimage continuous_retractLeft)
  have hn : glue ∉ V := by
    intro hg
    have he : ({∞} : Set (OnePoint ℕ)) = inl ⁻¹' V := by
      ext a
      constructor
      · rintro rfl
        simpa only [mem_preimage, inl_base] using hg
      · intro ha
        by_contra hax
        exact disjoint_left.mp hd (by simpa using hax) ha
    exact OnePoint.nhdsNE_infty_neBot.ne ((isOpen_singleton_iff_punctured_nhds _).mp
      (he.symm ▸ hv.isOpen.preimage WedgeAt.continuous_inl))
  obtain ⟨z, hz⟩ := exists_ne y
  have hop := isOpen_image_inr_of_notMem (x₀ := (∞ : OnePoint ℕ)) isOpen_compl_singleton
    (by simp : y ∉ ({y}ᶜ : Set Y))
  obtain ⟨_, ⟨b, _, rfl⟩, hb⟩ := hc.inter_open_nonempty _ hop ⟨_, z, hz, rfl⟩
  have hb' : inr b ∈ V := hb.resolve_left (by simp)
  obtain ⟨f, hf, he⟩ := hv
  apply (Set.ext_iff.mp he _).mp _ hb'
  have hk : f (inr b) = f (inr y) :=
    StronglyConnectedSpace.apply_eq_apply ⟨f ∘ inr, hf.comp WedgeAt.continuous_inr⟩ b y
  exact hk.trans (by simpa using (Set.ext_iff.mp he _).mpr hn)

theorem submaximal [T1Space Y] [Nontrivial Y] [StronglyConnectedSpace Y]
    (h : SubmaximalSpace Y) : SubmaximalSpace (Space y) := by
  have : ConnectedSpace Y := ⟨inferInstance⟩
  intro D hd
  refine (WedgeAt.isOpen_iff _).mpr ⟨?_, h _ ?_⟩
  · have ha : ({∞}ᶜ : Set (OnePoint ℕ)) ⊆ inl ⁻¹' D := by
      intro a hm
      obtain ⟨_, rfl, hx⟩ := hd.inter_open_nonempty _ (open_spike hm) (singleton_nonempty _)
      exact hx
    by_cases he : glue ∈ D
    · rw [eq_univ_of_forall (s := inl ⁻¹' D) (fun a ↦ by
        by_cases hm : a = ∞
        · simpa [hm] using he
        exact ha hm)]
      exact isOpen_univ
    have hh : inl ⁻¹' D = ({∞}ᶜ : Set (OnePoint ℕ)) :=
      Subset.antisymm (by rintro _ hm rfl; exact he (by simpa using hm)) ha
    rw [hh]
    exact isOpen_compl_singleton
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨z, hz, hy⟩ := (dense_compl_singleton y).inter_open_nonempty U hu hn
  have ho := isOpen_image_inr_of_notMem (x₀ := (∞ : OnePoint ℕ))
    (hu.inter isOpen_compl_singleton) (by simp : y ∉ U ∩ {y}ᶜ)
  obtain ⟨_, ⟨b, hb, rfl⟩, hm⟩ := hd.inter_open_nonempty _ ho ⟨_, z, ⟨hz, hy⟩, rfl⟩
  exact ⟨b, hb.1, hm⟩

theorem quasiRegular [T1Space Y] (h : QuasiRegularSpace Y) : QuasiRegularSpace (Space y) := by
  have : T1Space (Space y) := t1
  intro U hu hn
  by_cases ha : (inl ⁻¹' U).Nonempty
  · obtain ⟨a, ha, hm⟩ := (dense_compl_singleton (∞ : OnePoint ℕ)).inter_open_nonempty _
      (hu.preimage WedgeAt.continuous_inl) ha
    exact ⟨_, open_spike hm, singleton_nonempty _, isClosed_singleton.closure_eq.subset.trans
      (singleton_subset_iff.mpr ha)⟩
  have hb : (inr ⁻¹' U).Nonempty := by
    obtain ⟨x, hx⟩ := hn
    rcases WedgeAt.range_inl_union_range_inr.symm.subset (mem_univ (x : Space y)) with
      ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact (ha ⟨a, hx⟩).elim
    exact ⟨b, hx⟩
  obtain ⟨A, ho, hn, hs⟩ := h _ (hu.preimage WedgeAt.continuous_inr) hb
  have hy : y ∉ A := fun hy ↦ ha ⟨∞, by simpa using hs (subset_closure hy)⟩
  refine ⟨_, isOpen_image_inr_of_notMem ho hy, hn.image _, ?_⟩
  rw [closure_image_inr isClosed_singleton]
  exact image_subset_iff.mpr hs

end TopologyByExample.SequenceWedge
