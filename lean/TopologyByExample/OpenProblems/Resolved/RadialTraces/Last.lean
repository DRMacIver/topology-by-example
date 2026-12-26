/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.SouslinFree.Preserve
public import TopologyByExample.Forcing.QSetIteration.Hit
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# The last iterand of a finite support iteration

Package the last coordinates used in SouslinFree.Preserve as an actual generic filter.
Every real in the successor model has a monotone membership table for this filter.
This permits the use of Dow's argument over the intermediate model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Book

variable {M : CTM.{u}} {b : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The generic filter of the last coordinate and the table reading each real. -/
theorem last_filter (hβ : β ∈ aleph2In M.carrier) (hg : b.Good β)
    (hG : IsGeneric (b.poset (b.index_succ hβ)) G)
    (hK : IsGeneric (b.poset (b.index_lt hβ)) (b.res G β)) :
    let P := fsStagePoset M b.mem b.func (b.index_lt hβ) (name_mem hβ) hg.1 hK
    ∃ H ∈ (M.extend _ hG).carrier, IsGeneric P {q | q ∈ H} ∧
      ∀ x ∈ (M.extend _ hG).carrier, ∃ Y ∈ (M.extend _ hK).carrier,
        (∀ q r j, P.Le r q → ZFSet.pair q j ∈ Y → ZFSet.pair r j ∈ Y) ∧
        ∀ j ∈ ZFSet.omega.{u}, j ∈ x ↔ ∃ q ∈ H, ZFSet.pair q j ∈ Y := by
  intro P
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hi := b.index_succ hβ
  have hil := b.index_lt hβ
  have hKG := extend_mono hi hil hs hG hK
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  let g := genericSet (b.poset hi) G
  have hgm : g ∈ (M.extend _ hG).carrier := genericSet_mem_genericExtension _ hG.toIsFilter
  let H := ZFSet.sep (fun r ↦ ∃ p ∈ g, ∃ q ∈ P.P, ZFSet.pair β q ∈ p ∧
    ZFSet.pair q r ∈ P.le) P.P
  have hH : H ∈ (M.extend _ hG).carrier := by
    refine sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.bex 3
      ((PureDelta0.pair_mem 5 0 1).and (PureDelta0.pair_mem 0 2 6)))).toDefinable1
        (M := (M.extend _ hG).carrier) [g, P.P, β, P.le] ?_).of_iff fun _ _ ↦ Iff.rfl)
          (hKG P.P_mem)
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨hgm, hKG P.P_mem, hMG (b.index_mem hil), hKG P.le_mem⟩
  have hm (r : ZFSet.{u}) : r ∈ H ↔ ∃ p ∈ G, β ∈ dom p ∧ P.Le (apply p β) r := by
    constructor
    · intro h
      obtain ⟨-, p, hp, q, -, he, hl⟩ := ZFSet.mem_sep.mp h
      have hp := (mem_genericSet hG.subset).mp hp
      refine ⟨p, hp, mem_dom.mpr ⟨_, he⟩, ?_⟩
      rwa [apply_eq_of_mem ((mem_fsDomain (b.index_mem hi)).mp (hG.subset hp)).2.2.1 he]
    · rintro ⟨p, hp, hd, hl⟩
      exact ZFSet.mem_sep.mpr ⟨hl.mem_right, p, (mem_genericSet hG.subset).mpr hp,
        _, hl.mem_left, (dom_apply hi (hG.subset hp) hd).2, hl⟩
  have htop {p} (hp : p ∈ G) (hd : β ∈ dom p) : apply p β ∈ H :=
    (hm _).mpr ⟨p, hp, hd, P.le_refl _ (dom_apply hi (hG.subset hp) hd).1⟩
  refine ⟨H, hH, ⟨⟨fun _ h ↦ (ZFSet.mem_sep.mp h).1, ?_, ?_, ?_⟩, ?_⟩, ?_⟩
  · obtain ⟨p, hp, hd, -⟩ := exists_top hβ hG hG.one_mem
    exact (hm _).mpr ⟨p, hp, hd, P.le_one _ (dom_apply hi (hG.subset hp) hd).1⟩
  · intro q r hq _ hl
    obtain ⟨p, hp, hd, h⟩ := (hm q).mp hq
    exact (hm r).mpr ⟨p, hp, hd, P.le_trans h hl⟩
  · intro q r hq hr
    obtain ⟨p, hp, hd, h⟩ := (hm q).mp hq
    obtain ⟨p', hp', hd', h'⟩ := (hm r).mp hr
    obtain ⟨s, hsG, hsp, hsp'⟩ := hG.directed hp hp'
    have hsd := ((mem_fsIterLe_iff (b.index_subset hi) (b.index_mem hi)).mp hsp).2.2.1 hd
    have hsk := restrict_mem_res hi hil hs hG hsG
    exact ⟨_, htop hsG hsd, P.le_trans (rel_of_le hβ hg hK hsp hd hsk) h,
      P.le_trans (rel_of_le hβ hg hK hsp' hd' hsk) h'⟩
  · intro D hD hd
    obtain ⟨q, hq, hqd, hqD⟩ := exists_top_mem hβ hG hK hD fun p hp ↦ by
      obtain ⟨r, hr, hl⟩ := hd p hp
      exact ⟨r, hr, hl.mem_left, hl⟩
    exact ⟨_, htop hq hqd, hqD⟩
  · intro x hx
    obtain ⟨Y, hY, hy, he⟩ := exists_succ_table hβ hg hG hK omega_mem hx
    refine ⟨Y, hY, hy, fun j hj ↦ (he j hj).trans ⟨?_, ?_⟩⟩
    · rintro ⟨p, hp, hd, hj⟩
      exact ⟨_, htop hp hd, hj⟩
    · rintro ⟨q, hq, hj⟩
      obtain ⟨p, hp, hd, hl⟩ := (hm q).mp hq
      exact ⟨p, hp, hd, hy _ _ _ hl hj⟩

end TopologyByExample.Forcing.Dow
