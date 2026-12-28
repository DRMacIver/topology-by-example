/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceJoint

/-!
# The amalgamation at every prefix

For the list construction following A. Dow's *Compact C-closed spaces need not
be sequential*, realize all the requested changes to high splits while
simultaneously extending the old and reflected conditions. A prefix generic can
be extended through the proposed condition before verifying its comparison.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run.Request

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote

variable {W : Run.{u}} {N p q u β : ZFSet.{u}} {C : W.Request N p}

private def Raises (C : W.Request N p) (β v : ZFSet.{u}) :=
  ∀ a ∈ W.κ, ∀ j ∈ W.O, j ∉ N → β = slot W.O a j → β ∈ dom p → C.Boost β j v

private theorem pick (h : W.Cut N) (hp : p ∈ W.G) (hq : q ∈ W.G)
    (hd : W.Prepared p) (hs : W.Reflected N p q) (hc : C.Covers q)
    (hβ : β ∈ W.κ) (hm : β ∈ dom p ∪ dom q) :
    ∃ v ∈ W.O, Raises C β v ∧ C.Works q β v := by
  classical
  by_cases hex : ∃ a ∈ W.κ, ∃ j ∈ W.O, j ∉ N ∧ β = slot W.O a j ∧ β ∈ dom p
  · obtain ⟨a, ha, j, hj, hn, rfl, hmp⟩ := hex
    have hnq : slot W.O a j ∉ dom q := fun hx ↦ hn (h.tree a ha j hj (hs.supp hx))
    have ho : W.Ordinary (slot W.O a j) := by
      intro b hb he
      have hj' := (Slots.unique ha hb (ZFSet.mem_insert_of_mem _ hj)
        (ZFSet.mem_insert _ _) he).2
      exact ZFSet.mem_irrefl _ (hj' ▸ hj)
    obtain ⟨v, hv, hh⟩ := C.boost h hp ha hj hn hmp
    refine ⟨v, hv, ?_, longer hp hq ho hv ?_⟩
    · intro b hb l hl _ he _
      have hj' := (Slots.unique ha hb (ZFSet.mem_insert_of_mem _ hj)
        (ZFSet.mem_insert_of_mem _ hl) he).2
      rwa [← hj']
    · rintro x (rfl | rfl) hx
      · exact hh.1
      · exact (hnq hx).elim
  have hr (v) : Raises C β v :=
    fun a ha j hj hn he hx ↦ (hex ⟨a, ha, j, hj, hn, he, hx⟩).elim
  by_cases hmq : β ∈ dom q
  · have hv := W.code_mem hq hmq
    by_cases hmp : β ∈ dom p
    · by_cases ho : W.Ordinary β
      · refine ⟨_, hv, hr _, longer hp hq ho hv ?_⟩
        rintro x (rfl | rfl) hx
        · exact hs.list β hx hmq ho
        · exact fun _ hy ↦ hy
      · unfold Ordinary at ho
        push Not at ho
        obtain ⟨a, ha, rfl⟩ := ho
        obtain ⟨v, hv', hv''⟩ := W.combine hp hq hmp hmq
        exact ⟨_, hv', hr _, joint h hp hq hd hs hc ha hmp hmq hv''⟩
    · refine ⟨_, hv, hr _, unchanged hβ hv ?_⟩
      rintro x (rfl | rfl) hx
      · exact (hmp hx).elim
      · rfl
  · have hv := W.code_mem hp ((ZFSet.mem_union.mp hm).resolve_right hmq)
    refine ⟨_, hv, hr _, unchanged hβ hv ?_⟩
    rintro x (rfl | rfl) hx
    · rfl
    · exact (hmq hx).elim

/-- The local comparison in every prefix generic. The full generic containing
u is chosen separately for each prefix, with no need to contain p or q. -/
theorem checks (hu : u ∈ W.Q.P) (hr : C.Applied u)
    (hw : ∀ β ∈ dom u, C.Works q β (apply u β)) :
    Checks W.B p q u := by
  intro β hβ hm _ K hK hku hkp hkq x hx hxm
  obtain ⟨G, hG, hu', he⟩ := Book.exists_extend W.B.index_top (W.B.index_lt hβ)
    (W.B.index_subset (W.B.index_lt hβ)) hK hu hku
  rw [← he] at hkp hkq ⊢
  exact hw β hm hβ ⟨G, hG⟩ ⟨u, hu', hr⟩ hkp.1 hkq.1 x hx hxm

/-- Simultaneous strengthening with the prescribed high split extensions. -/
theorem amalgamate (h : W.Cut N) (hp : p ∈ W.G) (hq : q ∈ W.G)
    (hd : W.Prepared p) (hs : W.Reflected N p q) (hc : C.Covers q) :
    ∃ u ∈ W.Q.P, W.Q.Le u p ∧ W.Q.Le u q ∧ C.Applied u := by
  classical
  have aux {x β : ZFSet.{u}} (hx : x ∈ W.G) (hm : β ∈ dom x) : β ∈ W.κ :=
    (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp (W.generic.subset hx)).2.1
      (Book.dom_apply W.B.index_top (W.generic.subset hx) hm).2)).1
  choose! f hf hr hw using fun β (hm : β ∈ dom p ∪ dom q) ↦
    pick h hp hq hd hs hc ((ZFSet.mem_union.mp hm).elim (aux hp) (aux hq)) hm
  obtain ⟨u, hu, he, hv⟩ := assign (W.generic.subset hp) (W.generic.subset hq) f hf
  have hr' : C.Applied u := by
    intro a ha j hj hn hm
    have hx : slot W.O a j ∈ dom p ∪ dom q := ZFSet.mem_union.mpr (.inl hm)
    have hy : slot W.O a j ∈ dom u := he.symm ▸ hx
    exact ⟨hy, by rw [hv _ hy]; exact hr _ hx _ ha _ hj hn rfl hm⟩
  have hcheck : Checks W.B p q u := by
    refine checks hu hr' (fun β hm ↦ ?_)
    rw [hv _ hm]
    exact hw β (he ▸ hm)
  obtain ⟨h1, h2⟩ := merge (W.generic.subset hp) (W.generic.subset hq) hu he hcheck
  exact ⟨_, hu, h1, h2, hr'⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Run.Request
