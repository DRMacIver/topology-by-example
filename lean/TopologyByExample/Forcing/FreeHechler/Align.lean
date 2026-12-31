/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Submodel
import TopologyByExample.Forcing.HechlerSplitting.Coupling

/-!
# Deciding the stems of a finite support condition

Strengthen the lower part to decide the stem at the last coordinate, then recur on
the shorter iteration. The process terminates even if strengthening enlarges the support.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α A p : ZFSet.{u}}

/-- Each stem is decided by the earlier part of the condition. -/
@[expose] def Aligned (B : Book M) (A p : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ i, ZFSet.pair β i ∈ p →
    ∃ s, ∀ G, ∀ hg : IsGeneric (B.poset (B.index_lt hβ)) G, restrict p β ∈ G →
      HasStem (M.extend _ hg).carrier (val G (B.reading A β)) i s

/-- The conditions which decide their stems are dense. -/
theorem HasPresentations.align (h : B.HasPresentations A)
    (hα : B.Index α) (hp : p ∈ fsDomain M.carrier α) :
    ∃ q ∈ fsDomain M.carrier α, (B.poset hα).Le q p ∧ B.Aligned A q := by
  induction α using ZFSet.inductionOn generalizing p with
  | h α ih =>
    by_cases hlim : ∀ β ∈ α, insert β β ∈ α
    · rcases ZFSet.eq_empty_or_nonempty α with rfl | ⟨ε, hε⟩
      · exact ⟨p, hp, (B.poset hα).le_refl _ hp, fun _ _ _ hx ↦
          (ZFSet.notMem_empty _ (pair_mem_condition hα hp hx).1).elim⟩
      obtain ⟨β, hβ, -, hpβ⟩ := exists_stage_above hα hε hlim hp
      have hi := B.index_of_mem hα hβ
      have hs := B.subset_of_mem hα hβ
      obtain ⟨q, hq, hle, hA⟩ := ih β hβ hi hpβ
      exact ⟨q, domain_mono hα hi hs hq, (fsIter_le_iff_of_mem hα hi hs hq hpβ).mpr hle, hA⟩
    push Not at hlim
    obtain ⟨β, hβ, hn⟩ := hlim
    obtain rfl := eq_succ_of_notMem (B.index_ordinal hα) hβ hn
    have h2 := B.index_subset hα hβ
    have hi := B.index_lt h2
    let P := B.poset hi
    have hp' := restrict_mem_domain hα hi (subset_insert_self β) hp
    have hi' : apply p β ∈ aleph1In M.carrier := by
      by_cases hd : β ∈ dom p
      · exact (dom_apply hα hp hd).1
      rw [apply_eq_empty_of_notMem_dom hd]
      exact omega_subset_aleph1In ZFSet.omega_zero
    obtain ⟨G, hg, hpg⟩ := exists_generic M P hp'
    obtain ⟨v, hv, s, hs⟩ := h.decide h2 hg hi'
    obtain ⟨u, hu, h1, h3⟩ := hg.directed hpg hv
    obtain ⟨q, hq, hqu, ha⟩ := ih β hβ hi (hg.subset hu)
    have hle := insert_le h2 hq hi' hp (P.le_trans hqu h1) fun good _ ↦
      (fsNameMem_iff_forall_generic M B.mem B.func hi (B.name_mem h2) hq hi' hi').mpr
        fun H hh _ ↦ (rel_isPre h2 good hh).refl _ hi'
    have eq := B.restrict_insert h2 hq hi' hle.mem_left
    refine ⟨_, hle.mem_left, hle, fun δ hδ i hδi ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hδi with he | hδi
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨s, fun H hh hmem ↦ hs H hh (hh.upward (eq ▸ hmem : q ∈ H)
        (hg.subset hv) (P.le_trans hqu h3))⟩
    have hsub := B.subset_of_mem hi (pair_mem_condition hi hq hδi).1
    rw [← restrict_restrict_of_subset hsub, eq]
    exact ha _ hδ _ hδi

end TopologyByExample.Forcing.Book
