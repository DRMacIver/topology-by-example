/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Incidence
public import TopologyByExample.Forcing.DowCompacta.Projection

/-!
# Reading the iterand generic inside two intermediate extensions

The filter at a coordinate belongs to every later level and meets
the dense sets of its own level. The two levels are described by
restrictions of a single generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {M : CTM.{u}} {I : FSFrame M.carrier} {G : Set ZFSet.{u}} {book d a b : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
  {N : ZFSet.{u} → CTM.{u}}

theorem cut_eq {hd : d ∈ insert I.L I.L} (hg : IsGeneric (I.poset book hb hbf d hd) G) :
    cut I G d = genericSet (I.poset book hb hbf d hd) G := by
  ext p
  rw [cut, ZFSet.mem_sep, mem_genericSet hg.subset]
  exact and_iff_right_of_imp fun h ↦ hg.subset h

theorem Levels.lt (l : Levels I hb hbf G N d) (ha : a ∈ d) : a ∈ I.L := by
  rcases ZFSet.mem_insert_iff.mp (l.bound d (ZFSet.mem_insert d d)) with rfl | h
  · exact ha
  exact I.L_ord.isTransitive _ h ha

theorem Levels.next (l : Levels I hb hbf G N d) (ha : a ∈ d) : insert a a ∈ insert d d := by
  have o := l.ordinal (ZFSet.mem_insert d d)
  by_cases h : insert a a ∈ d
  · exact ZFSet.mem_insert_of_mem _ h
  exact ZFSet.mem_insert_iff.mpr (.inl (eq_succ_of_notMem o ha h))

theorem Levels.slot (l : Levels I hb hbf G N d) (hb' : b ∈ insert d d) (ha : a ∈ b)
    (haL : a ∈ I.L) (hgood : I.Good a (I.le book a) (apply book a)) :
    I.coord (cut I G b) a ∈ (N b).carrier ∧
      Slot (N a).carrier I.W (I.eval (apply book a) (cut I G a)) (I.coord (cut I G b) a) := by
  have ha' := l.before hb' ha
  have hs := (l.ordinal hb').isTransitive _ ha
  have he := I.res_res (l.bound a ha') (l.bound b hb') hs G
  have hk := I.iter_generic_restrict hb hbf (l.bound b hb') (l.bound a ha') hs (l.gen b hb')
  have heq := extension_eq hk (l.gen a ha') he
  obtain ⟨hm, hsub, h0, hu, hd, hh⟩ := I.stage_filter (hb := hb) (hbf := hbf)
    haL (l.bound _ hb') ha hgood (l.gen b hb') hk
  rw [l.ext _ ha', l.ext _ hb', l.filter_eq ha', l.filter_eq hb', ← heq, ← he]
  exact ⟨hm, hsub, h0, hu, hd, hh⟩

end TopologyByExample.Forcing.DowCompacta
