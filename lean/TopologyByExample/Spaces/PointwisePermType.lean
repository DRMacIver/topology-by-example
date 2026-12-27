/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermMetrizable
public import TopologyByExample.Spaces.PointwisePermFresh
public import TopologyByExample.Theorems.PointwiseCountableType

/-!
# Compact sets of countable character

An outer base at a compact set containing the identity must test
all but finitely many coordinates, since compact sets have finite
images under each evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

theorem type_iff : PointwiseCountableType d.Space ↔ Countable d.I := by
  refine ⟨?_, fun hi ↦ @pointwiseCountableType_of_firstCountable _ _ (d.first_iff.mpr hi)⟩
  intro h
  by_contra hi
  obtain ⟨K, h1, hk, hb⟩ := h 1
  obtain ⟨U, hu⟩ := (𝓝ˢ K).exists_antitone_basis
  choose F hf using fun n ↦ d.refine (mem_nhdsSet_iff_forall.mp (hu.mem n) 1 h1)
  let S := ⋃ n, (F n : Set d.I)
  have hs : S.Countable := countable_iUnion (fun n ↦ (F n).countable_toSet)
  have fresh (T : Set d.I) (ht : T.Countable) : ∃ x, x ∉ T := by
    by_contra! he
    exact hi (countable_univ_iff.mp (ht.mono (fun i _ ↦ he i)))
  obtain ⟨x, hx⟩ := fresh S hs
  let r (g) := d.code g x
  have hfin : (r '' K).Finite :=
    (hk.image ((continuous_apply _).comp d.embedding.continuous)).finite_of_discrete
  obtain ⟨y, hy⟩ := fresh _ (hs.union
    (hfin.countable.preimage (WithTopology.toTopology_injective ⊥)))
  have hxy : d.transposition x y ∉ K := by
    intro hm
    exact hy (Or.inr ⟨_, hm,
      congrArg (WithTopology.toTopology ⊥) (d.transposition_apply x y)⟩)
  obtain ⟨n, hn⟩ := hu.mem_iff.mp
    (isClosed_singleton.isOpen_compl.mem_nhdsSet.mpr (subset_compl_singleton_iff.mpr hxy))
  have outside {z : d.I} (hz : z ∉ S) : z ∉ F n := fun h ↦ hz (mem_iUnion.mpr ⟨n, h⟩)
  have hm := d.swap_mem (outside hx) (outside (mt Or.inl hy)) 1
  rw [one_mul] at hm
  exact hn (hf n hm) rfl

theorem countable_of_cech (h : CechCompleteSpace d.Space) : Countable d.I :=
  d.type_iff.mp pointwiseCountableType_of_cechComplete

end Data

end TopologyByExample.PointwisePerm
