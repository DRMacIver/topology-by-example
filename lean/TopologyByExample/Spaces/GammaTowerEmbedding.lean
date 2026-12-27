/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerIncrements
public import TopologyByExample.Spaces.GammaTowerQSet

/-!
# The open Ψ-subspace of successors and isolated integers

Normality of this particular open subspace already implies the
existence of an uncountable Q-set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter Order Topology Cardinal

variable (C : Chain)

theorem continuous_includePsi : Continuous C.includePsi := by
  refine continuous_def.mpr fun U hu ↦ C.increments.isOpen_iff.mpr fun i hi ↦ ?_
  rw [mem_preimage, includePsi_tip] at hi
  have hs : C.marked.old ⁻¹' C.block (succ i, i) 0 ⊆ C.marked.old ⁻¹' U := by
    rw [old_preimage, interval_succ]
    exact singleton_subset_iff.mpr hi
  have he := C.marked.eventual (C.block_compact (succ i, i) 0) hu hs
  obtain ⟨k, hk⟩ := eventually_atTop.mp he
  refine (finite_Iio k).subset fun n hn ↦ mem_Iio.mpr (lt_of_not_ge ?_)
  intro h
  apply hn.2
  change C.marked.added n ∈ U
  exact hk n h ((C.successor_added i 0 n).mpr ⟨hn.1, Nat.zero_le _⟩)

theorem open_includePsi : IsOpenMap C.includePsi := by
  intro U hu
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ ⟨x, hx, rfl⟩
  rcases C.increments.cases_space x with ⟨n, rfl⟩ | ⟨i, rfl⟩
  · refine mem_of_superset ((C.marked.isolated n).mem_nhds rfl) ?_
    exact singleton_subset_iff.mpr ⟨_, hx, rfl⟩
  obtain ⟨k, hk⟩ := (C.increments.isOpen_iff.mp hu i hx).bddAbove
  rw [includePsi_tip]
  refine mem_of_superset ((C.block_open (succ i, i) (k + 1)).mem_nhds
    ((C.successor_old i _ _).mpr rfl)) ?_
  intro y hy
  rcases C.marked.covers y with ⟨z, rfl⟩ | ⟨n, rfl⟩
  · obtain rfl := (C.successor_old _ _ _).mp hy
    exact ⟨_, hx, C.includePsi_tip _⟩
  obtain ⟨hn, hn'⟩ := (C.successor_added _ _ _).mp hy
  exact ⟨C.increments.pt n, by_contra fun h ↦
    (Nat.not_succ_le_self k) (hn'.trans (hk ⟨hn, h⟩)), rfl⟩

theorem psi_embedding : IsOpenEmbedding C.includePsi :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap C.continuous_includePsi
    C.includePsi_injective C.open_includePsi

theorem psi_range : range C.includePsi =
    range C.marked.added ∪ range fun i ↦ C.marked.old (succ i) := by
  refine Subset.antisymm ?_ (union_subset ?_ ?_)
  · rintro _ ⟨x, rfl⟩
    rcases C.increments.cases_space x with ⟨n, rfl⟩ | ⟨i, rfl⟩
    · exact Or.inl ⟨n, rfl⟩
    exact Or.inr ⟨i, (C.includePsi_tip _).symm⟩
  · exact range_subset_iff.mpr fun n ↦ ⟨_, C.includePsi_pt n⟩
  exact range_subset_iff.mpr fun i ↦ ⟨_, C.includePsi_tip i⟩

theorem psi_normal (h : CompletelyNormalSpace C.Space) :
    NormalSpace C.increments.Space :=
  @CompletelyNormalSpace.toNormalSpace _ _
    C.psi_embedding.isEmbedding.isInducing.completelyNormalSpace

theorem largeQ_of_normal (h : NormalSpace C.increments.Space) : LargeQ := by
  refine ⟨C.increments.codes, ?_, C.increments.qSet h⟩
  intro hc
  have he : #OmegaOne = ℵ₁ := by rw [OmegaOne, mk_toType, Ordinal.card_omega]
  exact aleph0_lt_aleph_one.not_ge
    ((C.increments.cardinality_codes.trans he).ge.trans hc.le_aleph0)

theorem largeQ_of_completelyNormal (h : CompletelyNormalSpace C.Space) : LargeQ :=
  C.largeQ_of_normal (C.psi_normal h)

end TopologyByExample.GammaTowers.Chain
