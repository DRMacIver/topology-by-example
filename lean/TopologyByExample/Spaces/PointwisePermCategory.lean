/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermLevels
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The category of the finitary subgroup

Each cylinder has infinite image at an untested coordinate, so compact
subsets have empty interior. The finite support levels are nowhere dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

theorem nowhereLocallyCompact : NowhereLocallyCompactSpace d.Space := by
  constructor
  intro K hk
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro g hg
  obtain ⟨F, hf⟩ := d.refine (mem_interior_iff_mem_nhds.mp hg)
  obtain ⟨x, hx⟩ := F.finite_toSet.exists_notMem
  let T := (fun f ↦ d.code f x) '' K
  have ht : T.Finite :=
    (hk.image ((continuous_apply x).comp d.embedding.continuous)).finite_of_discrete
  have hi : Function.Injective (d.code g) :=
    (WithTopology.equiv d.I ⊥).symm.injective.comp (d.act g).injective
  obtain ⟨y, hy⟩ := (F.finite_toSet.union (ht.preimage hi.injOn)).exists_notMem
  apply hy
  refine Or.inr ⟨g * d.transposition x y, hf (d.swap_mem hx (mt Or.inl hy) g), ?_⟩
  exact congrArg (WithTopology.toTopology ⊥) (congrArg (d.act g) (d.transposition_apply x y))

theorem discrete_nowhere {D : Set d.Space} (hd : IsDiscrete D) : IsNowhereDense D := by
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro a ha
  obtain ⟨g, hg, hdg⟩ := mem_closure_iff.mp (interior_subset ha) _ isOpen_interior ha
  obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd g hdg
  have hu : interior (closure D) ∩ V ⊆ {g} := by
    intro p hp
    have hm := hv.closure_inter (show p ∈ closure D ∩ V from ⟨interior_subset hp.1, hp.2⟩)
    rwa [inter_comm, he, isClosed_singleton.closure_eq] at hm
  have hn : g ∈ interior {g} :=
    interior_maximal hu (isOpen_interior.inter hv)
      ⟨hg, (show g ∈ V ∩ D from he.symm ▸ mem_singleton g).1⟩
  rw [d.nowhereLocallyCompact.out {g} isCompact_singleton] at hn
  exact hn

theorem finitePart_meagre : IsMeagre d.finitePart := by
  rw [d.finitePart_eq]
  exact isMeagre_iUnion (fun n ↦ (d.discrete_nowhere (d.levels n).2).isMeagre)

theorem level_nowhere (n : ℕ) : IsNowhereDense (d.level n) := by
  induction n with
  | zero =>
    have he : d.level 0 = d.exactLevel 0 := by
      ext g
      simp [level, exactLevel]
    rw [he]
    exact d.discrete_nowhere (d.levels _).2
  | succ n ih =>
    apply (ih.union (d.discrete_nowhere (d.levels (n+1)).2)).mono
    intro g hg
    change (moved (d.act g)).encard ≤ ↑(n+1) at hg
    rcases hg.eq_or_lt with he | hl
    · exact Or.inr he
    left
    have hf := finite_of_encard_le_coe hg
    rw [hf.encard_eq_coe_toFinset_card, ENat.natCast_lt_natCast] at hl
    change (moved (d.act g)).encard ≤ ↑n
    rw [hf.encard_eq_coe_toFinset_card, ENat.natCast_le_natCast]
    exact Nat.le_of_lt_succ hl

theorem meagre (h : d.Finitary) : ¬ ¬ IsMeagre (Set.univ : Set d.Space) :=
  not_not.mpr (d.finitePart_meagre.mono (fun g _ ↦ h g))

end Data

end TopologyByExample.PointwisePerm
