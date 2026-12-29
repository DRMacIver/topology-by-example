/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Programme
public import TopologyByExample.Forcing.DowCompacta.Coordinates
public import TopologyByExample.Forcing.DowCompacta.Extensions
public import TopologyByExample.Forcing.DowCompacta.Read
public import TopologyByExample.Forcing.DowCompacta.Limits

/-!
# The neighbourhood relation along a generic iteration

Consider an initial segment on which the frame has accepted all
neighbourhood stages. The rows and the sets of centres are computed
inside the successive extensions. The rule for the book supplies the
required presentation of the order on labels at each of these stages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {M : CTM.{u}}

/-- The relation up to a stage as read from the ambient filter. -/
def history (M : CTM.{u}) (p : Layout M.carrier) (G : Set ZFSet.{u}) (a : ZFSet.{u}) :=
  square (aleph1In M.carrier) p.v p.block (cut (fsFrame M.carrier) G a) a

/-- The set named for the stage, interpreted in the intermediate extension. -/
def request (M : CTM.{u}) (p : Layout M.carrier) (G : Set ZFSet.{u}) (a : ZFSet.{u}) :=
  targets a (apply p.v (apply p.m a))
    ((fsFrame M.carrier).eval (apply p.raw a) (cut (fsFrame M.carrier) G a))

/-- An initial segment where the prescribed names are good. -/
structure Along (p : Layout M.carrier) (b : Book M) (G : Set ZFSet.{u})
    (N : ZFSet.{u} → CTM.{u}) (d : ZFSet.{u}) : Prop where
  levels : Levels (fsFrame M.carrier) b.mem b.func G N d
  runs : ∀ a ∈ d, ∀ ha : a ∈ aleph2In M.carrier, Follows p b a ha
  accepted : ∀ a ∈ d, a ∉ p.free → b.Good a

namespace Along

variable {p : Layout M.carrier} {b : Book M} {G : Set ZFSet.{u}} {N : ZFSet.{u} → CTM.{u}}
  {d a : ZFSet.{u}} (s : Along p b G N d)

include s

theorem history_mem (ha : a ∈ insert d d) : history M p G a ∈ (N a).carrier :=
  square_mem (s.levels.ground ha aleph1In_mem) (s.levels.ground ha p.v_mem)
    (s.levels.ground ha p.block_mem) (s.levels.cut_mem ha) (s.levels.stage ha)

theorem labels (ha : a ∈ d) : Labels (N a).carrier a (aleph1In M.carrier) (apply p.v a) :=
  (p.labels a (s.levels.lt ha)).mono (s.levels.ground (ZFSet.mem_insert_of_mem _ ha))
    (trans aleph2In_mem (s.levels.lt ha))

theorem name_mem (ha : a ∈ d) :
    (fsFrame M.carrier).eval (apply p.raw a) (cut (fsFrame M.carrier) G a) ∈ (N a).carrier :=
  (fsFrame M.carrier).eval_mem_ext (s.levels.ground (ZFSet.mem_insert_of_mem _ ha))
    (apply_mem_codomain p.func (s.levels.lt ha)) (s.levels.cut_mem (ZFSet.mem_insert_of_mem _ ha))

theorem enumeration_mem (ha : a ∈ d) : apply p.v (apply p.m a) ∈ (N a).carrier :=
  s.levels.ground (ZFSet.mem_insert_of_mem _ ha)
    (apply_mem p.v_mem (apply_mem p.m_mem (trans aleph2In_mem (s.levels.lt ha))))

theorem request_mem (ha : a ∈ d) : request M p G a ∈ (N a).carrier :=
  targets_mem (s.levels.stage (ZFSet.mem_insert_of_mem _ ha)) (s.enumeration_mem ha)
    (s.name_mem ha)

theorem request_countable (ha : a ∈ d) : IsCountableIn (N a).carrier (request M p G a) :=
  targets_countable (s.levels.stage (ZFSet.mem_insert_of_mem _ ha)) (s.enumeration_mem ha)
    (s.name_mem ha)

theorem rule (ha : a ∈ d) (hn : a ∉ p.free) :
    let I := fsFrame M.carrier
    Rule (N a).carrier I.W p.v p.block p.m a (cut I G a)
      (I.eval (apply p.raw a) (cut I G a)) (I.eval (apply b.f a) (cut I G a)) := by
  have ha' := ZFSet.mem_insert_of_mem d ha
  dsimp only
  rw [s.levels.ext _ ha', s.levels.filter_eq ha']
  exact s.runs _ ha (s.levels.lt ha) hn _ (s.levels.gen a ha')

theorem blocks (ha : a ∈ d) (hB : a ∈ p.block) :
    let ha' := ZFSet.mem_insert_of_mem d ha
    let I := fsFrame M.carrier
    Copy (blockOrder (s.levels.stage ha') (s.history_mem ha') (s.request_mem ha))
      I.W (apply p.v a) (I.eval (apply b.f a) (cut I G a)) :=
  (blockRule_iff _ _ _).mp ((s.rule ha (p.disjoint _ hB)).1 hB)

theorem slot (ha : a ∈ d) (hn : a ∉ p.free) :
    let I := fsFrame M.carrier
    let H := I.coord (cut I G (insert a a)) a
    H ∈ (N (insert a a)).carrier ∧
      Slot (N a).carrier I.W (I.eval (apply b.f a) (cut I G a)) H :=
  s.levels.slot (s.levels.next ha) (ZFSet.mem_insert _ _) (s.levels.lt ha) (s.accepted _ ha hn)

end Along

end TopologyByExample.Forcing.DowCompacta
