/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Logic.WellOrdering
public import TopologyByExample.Forcing.Model.MultipleChoice
public import TopologyByExample.Forcing.Model.Rank
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Data.Set.Card
import Mathlib.Data.Set.Finite.Lemmas

/-!
# From multiple choice to Choice in transitive ZF

A finite set of distinct pure sets has a set of distinguishing
elements of strictly lower rank. Use multiple choice on this set,
select a unique cut recursively, and reduce to a proper nonempty side.
Rank decreases in the first recursion and finite size in the second.
This is the step using well-foundedness of membership. The relation
being analysed already belongs to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

namespace MultipleChoice

variable {T f R E : ZFSet.{u}}

/-- A finite nonempty set contains a member of largest rank. -/
theorem cuts_rank (hf : {x | x ∈ E}.Finite) (hn : E ≠ ∅) : (cuts E).rank < E.rank := by
  obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty E).resolve_left hn
  obtain ⟨x, hx, hmax⟩ := Set.exists_max_image _ ZFSet.rank hf ⟨x, hx⟩
  refine lt_of_le_of_lt (ZFSet.rank_le_iff.mpr ?_) (ZFSet.rank_lt_of_mem hx)
  intro z hz
  obtain ⟨y, hy, hzy⟩ := (mem_cuts.mp hz).1
  exact lt_of_lt_of_le (ZFSet.rank_lt_of_mem hzy) (hmax y hy)

theorem cuts_subset (ht : T.IsTransitive) (he : E ⊆ T) : cuts E ⊆ T := by
  intro z hz
  obtain ⟨x, hx, hzx⟩ := (mem_cuts.mp hz).1
  exact ht.mem_trans hzx (he hx)

/-- On a finite nonempty set the inductive relation has a unique value. -/
theorem unique {E : ZFSet.{u}} (ht : T ∈ M) (htt : T.IsTransitive)
    (hf : ∀ B ∈ powersetIn M T, B ≠ ∅ → apply f B ∈ finSubsetsIn M B ∧ apply f B ≠ ∅)
    (hr : ∀ E ∈ powersetIn M T, ∀ x ∈ E, ZFSet.pair E x ∈ R ↔ rule f E x R)
    (he : E ∈ finSubsetsIn M T) (hn : E ≠ ∅) :
    ∃! x, x ∈ E ∧ ZFSet.pair E x ∈ R := by
  obtain ⟨hs, hfin⟩ := (mem_finSubsetsIn_iff ht).mp he
  have hm := mem_of_mem_finSubsetsIn ht he
  have he := (mem_powersetIn ht).mpr ⟨hm, hs⟩
  by_cases hc : cuts E = ∅
  · obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty E).resolve_left hn
    exact ⟨x, ⟨hx, (hr E he x hx).mpr (.inl fun _ hy ↦ eq_of_no_cuts hc hy hx)⟩,
      fun _ hy ↦ eq_of_no_cuts hc hy.1 hx⟩
  have hd := cuts_mem hm
  have hds := cuts_subset htt hs
  obtain ⟨hf', hn'⟩ := hf _ ((mem_powersetIn ht).mpr ⟨hd, hds⟩) hc
  obtain ⟨hsub, hff⟩ := (mem_finSubsetsIn_iff hd).mp hf'
  have hlt : (apply f (cuts E)).rank < E.rank :=
    lt_of_le_of_lt (ZFSet.rank_mono hsub) (cuts_rank hfin hn)
  obtain ⟨z, ⟨hz, hzr⟩, hz'⟩ := unique (E := apply f (cuts E)) ht htt hf hr
    (mem_finSubsetsIn_of_finite ht hff (fun _ hh ↦ hds (hsub hh))) hn'
  obtain ⟨⟨x, hx, hzx⟩, y, hy, hzy⟩ := mem_cuts.mp (hsub hz)
  have hsn : side E z ≠ ∅ := fun e ↦
    ZFSet.notMem_empty x (e ▸ mem_side.mpr ⟨hx, hzx⟩)
  have hss : side E z ⊆ E := ZFSet.sep_subset
  have hrank := ZFSet.rank_mono hss
  have hcard : {a | a ∈ side E z}.ncard < {a | a ∈ E}.ncard :=
    Set.ncard_lt_ncard ⟨fun _ ha ↦ hss ha,
      fun h ↦ hzy (mem_side.mp (h hy)).2⟩ hfin
  obtain ⟨w, ⟨hw, hwr⟩, hw'⟩ := unique (E := side E z) ht htt hf hr
    (mem_finSubsetsIn_of_finite ht (hfin.subset fun _ ha ↦ hss ha)
      (fun _ ha ↦ hs (hss ha))) hsn
  refine ⟨w, ⟨hss hw, (hr _ he w (hss hw)).mpr
    (.inr ⟨z, hz, hzr, (mem_side.mp hw).2, hwr⟩)⟩, ?_⟩
  rintro v ⟨hv, hvr⟩
  rcases (hr _ he v hv).mp hvr with h | ⟨z', hz₁, hz₂, hzv, hvr⟩
  · exact (h w (hss hw)).symm
  obtain rfl := hz' _ ⟨hz₁, hz₂⟩
  exact hw' v ⟨mem_side.mpr ⟨hv, hzv⟩, hvr⟩
termination_by (E.rank, {x | x ∈ E}.ncard)
decreasing_by
  · exact Prod.Lex.left _ _ hlt
  · rcases hrank.eq_or_lt with h | h
    · rw [h]
      exact Prod.Lex.right _ hcard
    exact Prod.Lex.left _ _ h

end MultipleChoice

theorem MultipleChoiceIn.functions (h : MultipleChoiceIn M) : ChoiceFunctionsIn M := by
  intro A ha hn
  let T := tc (ZFSet.sUnion A)
  have ht : T ∈ M := tc_mem (sUnion_mem ha)
  let D := ZFSet.sep (fun E ↦ E ≠ ∅) (powersetIn M T)
  have hd : D ∈ M := sep_mem_of_definable (by zfdef) (powersetIn_mem ht)
  obtain ⟨f, hf, hs⟩ := h D hd (fun _ he ↦ (ZFSet.mem_sep.mp he).2)
  have hu := sUnion_mem hd
  obtain ⟨hm, hfn⟩ := (mem_funsIn hd (finSubsetsIn_mem hu)).mp hf
  have choose : ∀ B ∈ powersetIn M T, B ≠ ∅ →
      apply f B ∈ finSubsetsIn M B ∧ apply f B ≠ ∅ := by
    intro B hb hne
    have hbd : B ∈ D := ZFSet.mem_sep.mpr ⟨hb, hne⟩
    exact ⟨mem_finSubsetsIn_of_finite (trans hd hbd)
      (finite_of_mem_finSubsetsIn hu (apply_mem_codomain hfn hbd)) (hs B hbd).1, (hs B hbd).2⟩
  obtain ⟨R, hr, he⟩ := MultipleChoice.exists_relation ht hm
  have hsub : ∀ E ∈ A, E ⊆ T :=
    fun E he _ hx ↦ subset_tc _ (ZFSet.mem_sUnion.mpr ⟨E, he, hx⟩)
  have hex : ∀ E ∈ A, ∃! x, x ∈ apply f E ∧ ZFSet.pair (apply f E) x ∈ R := by
    intro E hE
    obtain ⟨x, hx⟩ := hn E hE
    obtain ⟨hf, hne⟩ := choose E ((mem_powersetIn ht).mpr ⟨trans ha hE, hsub E hE⟩)
      (fun e ↦ ZFSet.notMem_empty x (e ▸ hx))
    obtain ⟨hs, hff⟩ := (mem_finSubsetsIn_iff (trans ha hE)).mp hf
    exact MultipleChoice.unique ht (isTransitive_tc _) choose he
      (mem_finSubsetsIn_of_finite ht hff (fun _ h ↦ hsub E hE (hs h))) hne
  have hlim : ∀ E ∈ A, apply f E ⊆ E := by
    intro E hE
    obtain ⟨x, hx⟩ := hn E hE
    exact (hs E (ZFSet.mem_sep.mpr ⟨(mem_powersetIn ht).mpr ⟨trans ha hE, hsub E hE⟩,
      fun e ↦ ZFSet.notMem_empty x (e ▸ hx)⟩)).1
  obtain ⟨g, hg, hfn, he⟩ := exists_graph_of_definable ha ht
    (P := fun E x ↦ x ∈ apply f E ∧ ZFSet.pair (apply f E) x ∈ R) (by zfdef)
    (fun E h ↦ by
      obtain ⟨x, hx, _⟩ := hex E h
      exact ⟨x, hsub E h (hlim E h hx.1), hx⟩)
    (fun E h _ _ _ _ hx hy ↦ (hex E h).unique hx hy)
  exact ⟨g, hg, T, ht, hfn, fun E h ↦ hlim E h (he E h).1⟩

theorem MultipleChoiceIn.choice (h : MultipleChoiceIn M) : ChoiceIn M :=
  h.functions.wellOrder

theorem ChoiceIn.multiple (h : ChoiceIn M) : MultipleChoiceIn M := by
  intro A ha hn
  obtain ⟨f, hf, B, hb, hfn, he⟩ := h.functions A ha fun E hh ↦
    (ZFSet.eq_empty_or_nonempty E).resolve_left (hn E hh)
  have hu := sUnion_mem ha
  have hp := finSubsetsIn_mem hu
  obtain ⟨g, hg, hgn, he'⟩ := exists_graph_of_definable ha hp
    (P := fun E F ↦ F = {apply f E}) (by zfdef) (fun E hh ↦
      ⟨_, insert_mem_finSubsetsIn hu (ZFSet.mem_sUnion.mpr ⟨E, hh, he E hh⟩)
        (empty_mem_finSubsetsIn hu), rfl⟩)
    (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
  refine ⟨g, (mem_funsIn ha hp).mpr ⟨hg, hgn⟩, fun E hh ↦ ?_⟩
  rw [he' E hh]
  exact ⟨fun _ hy ↦ (ZFSet.mem_singleton.mp hy).symm ▸ he E hh, fun e ↦
    ZFSet.notMem_empty (apply f E) (e ▸ ZFSet.mem_singleton.mpr rfl)⟩

theorem multipleChoice_iff_choice : MultipleChoiceIn M ↔ ChoiceIn M :=
  ⟨MultipleChoiceIn.choice, ChoiceIn.multiple⟩

end TopologyByExample.Forcing
