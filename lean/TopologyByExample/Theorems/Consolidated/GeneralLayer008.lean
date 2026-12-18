/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Consolidated.GeneralLayer017

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer008`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp3157/Expansion.lean
section _Consolidated_001

/-!
# Point-finite clopen expansions

The Cantor–Bendixson ranks of a countable scattered set give an isolating neighborhood
at each point. Refining these neighborhoods by the earlier members in an enumeration
makes the family point-finite in the ambient space.

Support for TBE-OP-3157.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.OpenProblems.Solutions.TbeOp0635

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3157

private theorem clopen_nhds {x : Space} {V : Set Space} (hV : V ∈ 𝓝 x) :
    ∃ W : Set Space, IsClopen W ∧ x ∈ W ∧ W ⊆ V := by
  have hb := ultrafilterBasis_is_basis.induced (Subtype.val : Space → Ultrafilter ℕ)
  obtain ⟨_, ⟨_, ⟨A, rfl⟩, rfl⟩, hx, hs⟩ := hb.mem_nhds_iff.mp hV
  exact ⟨_, ⟨(ultrafilter_isClosed_basic A).preimage continuous_subtypeVal,
    (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal⟩, hx, hs⟩

private def rank {D : Set Space} (x : D) : Ordinal :=
  sInf {α | x.val ∉ derivedSet (cbLevel D α)}

private theorem in_level {D : Set Space} {y : D} {α : Ordinal} (h : α ≤ rank y) :
    y.val ∈ cbLevel D α := by
  rw [cbLevel_eq]
  refine ⟨y.property, mem_iInter.mpr fun β => ?_⟩
  by_contra hb
  exact (β.property.trans_le h).not_ge (csInf_le' (s := {γ | y.val ∉ derivedSet (cbLevel D γ)}) hb)

private theorem isolating {D : Set Space} (hD : D.Countable) (x : D) :
    ∃ W : Set Space, IsClopen W ∧ x.val ∈ W ∧ ∀ y : D, y.val ∈ W → y ≠ x → rank y < rank x := by
  have he : {α | x.val ∉ derivedSet (cbLevel D α)}.Nonempty := by
    refine ⟨Order.succ (cbHeight D), ?_⟩
    change x.val ∉ derivedSet (cbLevel D (Order.succ (cbHeight D)))
    rw [cbLevel_succ_cbHeight (scattered_countable hD)]
    simp [derivedSet, AccPt]
  have hr : x.val ∉ derivedSet (cbLevel D (rank x)) := csInf_mem he
  change ¬ AccPt x.val (𝓟 (cbLevel D (rank x))) at hr
  rw [accPt_iff_nhds] at hr
  push Not at hr
  obtain ⟨N, hN, h⟩ := hr
  obtain ⟨W, hW, hx, hs⟩ := clopen_nhds hN
  refine ⟨W, hW, hx, fun y hy hne => lt_of_not_ge fun hle => ?_⟩
  exact hne (Subtype.ext (h y.val ⟨hs hy, in_level hle⟩))

/-- Each countable subset has a point-finite expansion by clopen sets in the ambient space. -/
theorem pointFinite_clopen {D : Set Space} (hD : D.Countable) :
    ∃ U : D → Set Space, (∀ x, IsClopen (U x) ∧ x.val ∈ U x) ∧
      ∀ t, {x | t ∈ U x}.Finite := by
  classical
  choose W hc hw hr using isolating hD
  obtain ⟨e, hinj⟩ := hD.to_subtype.exists_injective_nat
  let S (x : D) := e ⁻¹' Iic (e x)
  have hS (x : D) : (S x).Finite := (finite_Iic (e x)).preimage hinj.injOn
  let C (x z : D) := if x.val ∈ W z then W z else (W z)ᶜ
  let U (x : D) := ⋂ z ∈ S x, C x z
  have hC (x z : D) : IsClopen (C x z) := by
    dsimp [C]
    split_ifs
    · exact hc z
    · exact (hc z).compl
  have hu {x : D} {t : Space} (h : t ∈ U x) {z : D} (hz : e z ≤ e x) :
      t ∈ W z ↔ x.val ∈ W z := by
    have hm : t ∈ C x z := mem_iInter₂.mp h z hz
    by_cases hx : x.val ∈ W z <;> simp_all [C]
  refine ⟨U, fun x => ⟨(hS x).isClopen_biInter (fun z _ => hC x z),
    mem_iInter₂.mpr (fun z _ => by by_cases hx : x.val ∈ W z <;> simp [C, hx])⟩, fun t => ?_⟩
  let A := {x : D | t ∈ U x}
  rcases A.eq_empty_or_nonempty with h | h
  · change A.Finite
    simp [h]
  have hm := csInf_mem (h.image (fun x : D => rank x))
  obtain ⟨x, hx, heq⟩ := hm
  apply (hS x).subset
  intro y hy
  change e y ≤ e x
  by_contra! hlt
  have htx := (hu hx (le_refl (e x))).mpr (hw x)
  have hyw := (hu hy hlt.le).mp htx
  have hdrop := hr x y hyw (fun h => hlt.ne (congrArg e h.symm))
  have hmin := csInf_le' (s := rank '' A) (mem_image_of_mem rank hy)
  exact hdrop.not_ge (heq.trans_le hmin)

end TopologyByExample.OpenProblems.Solutions.TbeOp3157

end

end _Consolidated_001
