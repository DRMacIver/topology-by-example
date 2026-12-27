/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.SparseTwin044
public import Mathlib.Topology.Baire.Lemmas

/-!
# Countable sets whose cofinite subsets have dense neighbourhoods

A countable dense set for a coarser separable topology provides closed
sets witnessing failure of countable metacompactness in a Baire
countable-deletion refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If a coarser separable topology has only uncountable nonempty open sets
and the finer topology is obtained by countable deletions, every open set
containing cofinitely many points of an old countable dense set is dense. -/
theorem dense_of_cofinite [SeparableSpace Y] [T1Space Y]
    {f : X → Y} (hf : Bijective f)
    (ho : ∀ V : Set Y, IsOpen V → V.Nonempty → ¬V.Countable)
    (hw : ∀ U : Set X, IsOpen U → ∀ x ∈ U,
      ∃ V : Set Y, IsOpen V ∧ f x ∈ V ∧ (f ⁻¹' V \ U).Countable) :
    ∃ D : Set X, D.Countable ∧ ∀ U : Set X, IsOpen U → (D \ U).Finite → Dense U := by
  obtain ⟨S, hs, hd⟩ := exists_countable_dense Y
  refine ⟨f ⁻¹' S, hs.preimage hf.1, fun U hu hfin ↦ ?_⟩
  refine dense_iff_inter_open.mpr fun A ha ⟨x, hx⟩ ↦ ?_
  obtain ⟨V, hv, hxv, hc⟩ := hw A ha x hx
  have hn : (V \ f '' (f ⁻¹' S \ U)).Nonempty := by
    exact not_subset.mp fun h ↦ ho V hv ⟨_, hxv⟩ ((hfin.image f).countable.mono h)
  obtain ⟨y, ⟨hyv, hy⟩, hys⟩ :=
    hd.inter_open_nonempty _ (hv.sdiff (hfin.image f).isClosed) hn
  obtain ⟨p, rfl⟩ := hf.2 y
  have hp : p ∈ U := by_contra fun e ↦ hy ⟨p, ⟨hys, e⟩, rfl⟩
  obtain ⟨W, hw, hpw, he⟩ := hw U hu p hp
  by_contra h
  apply ho _ (hv.inter hw) ⟨_, hyv, hpw⟩
  apply ((hc.union he).image f).mono
  intro y hym
  obtain ⟨q, rfl⟩ := hf.2 y
  refine ⟨q, ?_, rfl⟩
  by_cases hqa : q ∈ A
  · exact .inr ⟨hym.2, fun hqu ↦ h ⟨q, hqa, hqu⟩⟩
  exact .inl ⟨hym.1, hqa⟩

variable [CountableSetsClosed X] [Nonempty X] [BaireSpace X]

/-- Countable metacompactness would expand decreasing closed tails to
dense open sets with empty intersection. -/
theorem not_countablyMetacompact_of_cofinite {D : Set X} (hd : D.Countable)
    (ht : ∀ U : Set X, IsOpen U → (D \ U).Finite → Dense U) :
    ¬CountablyMetacompactSpace X := by
  intro _
  obtain ⟨q, hq⟩ := countable_iff_exists_subset_range.mp hd
  let F (n : ℕ) := D \ q '' Iic n
  have hc (n : ℕ) : IsClosed (F n) := CountableSetsClosed.out _ (hd.mono sdiff_subset)
  have hm : Antitone F := fun _ _ h ↦
    sdiff_subset_sdiff Subset.rfl (image_mono (Iic_subset_Iic.mpr h))
  have he : ⋂ n, F n = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨n, rfl⟩ := hq (mem_iInter.mp hx 0).1
    exact (mem_iInter.mp hx n).2 ⟨n, mem_Iic.mpr le_rfl, rfl⟩
  obtain ⟨U, hu, hf, he⟩ := exists_open_supersets_of_countablyMetacompactSpace F hc hm he
  have hd (n : ℕ) : Dense (U n) := by
    refine ht _ (hu n) (((finite_Iic n).image q).subset ?_)
    exact fun x hx ↦ by_contra fun e ↦ hx.2 (hf n ⟨hx.1, e⟩)
  exact (dense_iInter_of_isOpen_nat hu hd).nonempty.ne_empty he

end TopologyByExample.CountableDeletion
