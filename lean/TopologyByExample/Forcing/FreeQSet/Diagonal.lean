/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Align
import TopologyByExample.Forcing.HechlerSplitting.Coupling

/-!
# Deciding all visible parts on the diagonal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u v

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type v} {G : ι → Set ZFSet.{u}}

open Book

/-- Strengthening the earlier part preserves a decision. -/
theorem Shows.mono {hβ : β ∈ aleph2In M.carrier} {p q : ZFSet.{u}}
    (h : Shows B T A δ hβ p i t) (hle : (B.poset (B.index_lt hβ)).Le q p) :
    Shows B T A δ hβ q i t :=
  fun _ hg hq ↦ h _ hg (hg.upward hq hle.mem_right hle)

/-- An earlier condition can decide the view of a prescribed label. -/
theorem Names.refine (h : Names B T A) (hβ : β ∈ aleph2In M.carrier)
    (hd : δ ∈ M.carrier) (hi : i ∈ aleph1In M.carrier) {p : ZFSet.{u}}
    (hp : p ∈ fsDomain M.carrier β) : ∃ q, (B.poset (B.index_lt hβ)).Le q p ∧
      (∅ ∈ β → ∃ t, Shows B T A δ hβ q i t) := by
  by_cases hpos : ∅ ∈ β
  · obtain ⟨G, hg, hpg⟩ := exists_generic M (B.poset (B.index_lt hβ)) hp
    obtain ⟨v, hv, t, hs⟩ := h.decide hβ hpos hg hd hi
    obtain ⟨q, -, hq, hq'⟩ := hg.directed hpg hv
    exact ⟨q, hq, fun _ ↦ ⟨t, hs.mono hq'⟩⟩
  exact ⟨p, (B.poset (B.index_lt hβ)).le_refl _ hp, fun h ↦ (hpos h).elim⟩

/-- There is a diagonal refinement deciding all the visible parts. -/
theorem Names.diagonal (h : Names B T A) (hk : K ∈ M.carrier) (hα : B.Index α)
    {p : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier α) (ι : Type v) :
    ∃ q, (B.poset hα).Le q p ∧ Decided B T A K (fun _ : ι ↦ q) := by
  induction α using ZFSet.inductionOn generalizing p with
  | h α ih =>
    by_cases hlim : ∀ β ∈ α, insert β β ∈ α
    · rcases ZFSet.eq_empty_or_nonempty α with rfl | ⟨ε, hε⟩
      · refine ⟨p, (B.poset hα).le_refl _ hp, fun β hβ hpos _ ↦ ⟨∅, fun _ G hG _ ↦ ?_⟩⟩
        rw [column, missing hα hp (ZFSet.notMem_empty _)]
        exact ((h.entry _ hβ hpos).2.2 G hG).zero
      obtain ⟨β, hβ, -, hpβ⟩ := exists_stage_above hα hε hlim hp
      have hi := B.index_of_mem hα hβ
      have hs := B.subset_of_mem hα hβ
      obtain ⟨q, hle, hA⟩ := ih β hβ hi hpβ
      exact ⟨q, (fsIter_le_iff_of_mem hα hi hs hle.mem_left hpβ).mpr hle, hA⟩
    push Not at hlim
    obtain ⟨β, hβ, hn⟩ := hlim
    obtain rfl := eq_succ_of_notMem (B.index_ordinal hα) hβ hn
    have h2 := B.index_subset hα hβ
    have hi := B.index_lt h2
    let P := B.poset hi
    have hp' := restrict_mem_domain hα hi (subset_insert_self β) hp
    have hi' := label_mem hα hp β
    obtain ⟨u, hu, hs⟩ := h.refine h2 (inter_mem hk aleph1In_mem) hi' hp'
    obtain ⟨q, hqu, ha⟩ := ih β hβ hi hu.mem_left
    have hq := hqu.mem_left
    have hle := insert_le h2 hq hi' hp (P.le_trans hqu hu) fun good _ ↦
      (fsNameMem_iff_forall_generic M B.mem B.func hi (B.name_mem h2) hq hi' hi').mpr
        fun H hh _ ↦ (rel_isPre h2 good hh).refl _ hi'
    refine ⟨_, hle, ha.attach h h2 (fun _ ↦ hq) (x := fun _ ↦ apply p β) (fun _ ↦ hi')
      fun hpos _ ↦ ?_⟩
    obtain ⟨t, ht⟩ := hs hpos
    exact ⟨t, fun _ ↦ ht.mono hqu⟩

end TopologyByExample.Forcing.FreeQSet
