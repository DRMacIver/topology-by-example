/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Iteration

/-!
# Propagation of the induction hypotheses along the iteration

On a reserved stage the row is a singleton. On a colouring stage
the row is also a singleton, but now the generic supplies the
specialisation of the initial segment. The block stages are the
only stages where the new row can contain earlier points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {M : CTM.{u}} {p : Layout M.carrier} {b : Book M} {G : Set ZFSet.{u}}
  {N : ZFSet.{u} → CTM.{u}} {d a : ZFSet.{u}}

namespace Along

variable (s : Along p b G N d)

include s

theorem step (ha : a ∈ d) (hs : Sound (N a).carrier a (history M p G a)) :
    Advance (N a).carrier (N (insert a a)).carrier a (history M p G a)
      (history M p G (insert a a)) := by
  let I := fsFrame M.carrier
  have ha' := ZFSet.mem_insert_of_mem d ha
  have hd := s.levels.stage ha'
  have o := s.levels.ordinal ha'
  have hJ := s.history_mem (s.levels.next ha)
  have hu := s.levels.mono (s.levels.next ha) (ZFSet.mem_insert _ _)
  have he : Same a (history M p G a) (history M p G (insert a a)) :=
    s.levels.same (s.levels.next ha) (ZFSet.mem_insert _ _)
  by_cases hB : a ∈ p.block
  · obtain ⟨hm, hf⟩ := s.slot ha (p.disjoint _ hB)
    exact (s.blocks ha hB).advance (s.labels ha) targets_sub (s.request_countable ha)
      hu hm hf (fun _ ht ↦ square_on (I := I) hB ht) hJ (p.block_not_limit _ hB) o hs he
      square_lower
  have hn : Next a (history M p G a) (history M p G (insert a a)) (fun _ ↦ False) :=
    ⟨he, square_lower, fun _ ht ↦ square_off hB ht⟩
  refine hn.isolated hd hu hJ o hs.rows ?_
  by_cases hA : a ∈ p.free
  · exact hs.special_up (p.free_not_limit _ hA) hu
  obtain ⟨hm, hf⟩ := s.slot ha hA
  have hc := (colourRule_iff hd (s.history_mem ha')).mp ((s.rule ha hA).2 hB)
  exact hc.special (s.labels ha) hu hm hf

theorem course : Course N (history M p G) d where
  ord := s.levels.ordinal (ZFSet.mem_insert _ _)
  stage _ h := s.levels.stage h
  mem _ h := s.history_mem h
  low _ _ := square_lower
  mono _ h _ h' := s.levels.mono h h'
  same _ h _ h' := s.levels.same h h'
  step _ ha := s.step ha
  traces _ h := s.levels.traces h (b.hasCCC (s.levels.bound _ h))

theorem sound : Sound (N d).carrier d (history M p G d) :=
  (s.course.holds (ZFSet.mem_insert _ _)).toSound

end Along

end TopologyByExample.Forcing.DowCompacta
