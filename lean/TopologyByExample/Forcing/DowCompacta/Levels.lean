/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Courses
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept
public import TopologyByExample.Forcing.Iteration.FiniteSupport.LateNames

/-!
# The intermediate models determined by a generic filter

At each stage we retain the actual filter below it. Naming the levels
of the chain separately avoids a dependent choice of a bound for each
restriction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FSFrame

variable {M : CTM.{u}} {I : FSFrame M.carrier} {G : Set ZFSet.{u}} {book d b a : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
  {N : ZFSet.{u} → CTM.{u}}

/-- The set of members of the ambient filter below `b`. -/
def cut {V : Set ZFSet.{u}} [TransitiveModel V] (J : FSFrame V)
    (G : Set ZFSet.{u}) (b : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (· ∈ G) (J.conds b)

/-- The extensions by the restrictions of `G` through stage `d`. -/
structure Levels (I : FSFrame M.carrier) (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) (G : Set ZFSet.{u})
    (N : ZFSet.{u} → CTM.{u}) (d : ZFSet.{u}) : Prop where
  bound : ∀ b ∈ insert d d, b ∈ insert I.L I.L
  gen : ∀ b, ∀ h : b ∈ insert d d, IsGeneric (I.poset book hb hbf b (bound _ h)) (I.res G b)
  ext : ∀ b, ∀ h : b ∈ insert d d, N b = M.extend _ (gen b h)

theorem extension_eq {P : ForcingPoset M.carrier} {K : Set ZFSet.{u}}
    (h : IsGeneric P G) (k : IsGeneric P K) (he : G = K) : M.extend _ h = M.extend _ k := by
  subst K
  rfl

theorem exists_levels (hd : d ∈ insert I.L I.L) (hG : IsGeneric (I.poset book hb hbf d hd) G) :
    ∃ N, Levels I hb hbf G N d ∧ N d = M.extend _ hG := by
  classical
  have hs (a : ZFSet.{u}) (ha : a ∈ insert d d) : a ∈ insert I.L I.L ∧ a ⊆ d := by
    rcases ZFSet.mem_insert_iff.mp ha with rfl | ha
    · exact ⟨hd, fun _ h ↦ h⟩
    exact ⟨I.stage_of_mem hd ha, (I.ordinal hd).isTransitive _ ha⟩
  have hg (a) (ha : a ∈ insert d d) :=
    I.iter_generic_restrict hb hbf hd (hs a ha).1 (hs a ha).2 hG
  let N (a : ZFSet.{u}) := if h : a ∈ insert d d then M.extend _ (hg a h) else M
  have he (a) (ha : a ∈ insert d d) : N a = M.extend _ (hg a ha) := dite_eq_left ha
  refine ⟨N, ⟨fun a ha ↦ (hs a ha).1, hg, he⟩, ?_⟩
  have heq : I.res G d = G := Set.ext fun _ ↦ ⟨And.left, fun h ↦ ⟨h, hG.subset h⟩⟩
  rw [he d (ZFSet.mem_insert d d)]
  exact extension_eq _ _ heq

namespace Levels

variable (l : Levels I hb hbf G N d)
include l

theorem ground (ha : a ∈ insert d d) : M.carrier ⊆ (N a).carrier := by
  rw [l.ext a ha]
  exact subset_genericExtension _ (l.gen a ha).one_mem

theorem stage (ha : a ∈ insert d d) : a ∈ (N a).carrier :=
  l.ground ha (I.stage_mem (l.bound a ha))

theorem ordinal (ha : a ∈ insert d d) : a.IsOrdinal := I.ordinal (l.bound _ ha)

theorem before (hb' : b ∈ insert d d) (ha : a ∈ b) : a ∈ insert d d :=
  (ZFSet.isOrdinal_succ (l.ordinal (ZFSet.mem_insert d d))).isTransitive _ hb' ha

theorem filter_eq (ha : a ∈ insert d d) :
    cut I G a = genericSet (I.poset book hb hbf a (l.bound _ ha)) (I.res G a) := by
  ext p
  rw [cut, ZFSet.mem_sep, mem_genericSet (l.gen a ha).subset]
  exact and_comm

theorem cut_mem (ha : a ∈ insert d d) : cut I G a ∈ (N a).carrier := by
  rw [l.ext a ha, l.filter_eq ha]
  exact genericSet_mem_genericExtension _ (l.gen a ha).toIsFilter

theorem mono (hb' : b ∈ insert d d) (ha : a ∈ b) : (N a).carrier ⊆ (N b).carrier := by
  have ha' := l.before hb' ha
  rw [l.ext _ ha', l.ext _ hb']
  have he := I.res_res (l.bound a ha') (l.bound b hb') ((l.ordinal hb').isTransitive _ ha) G
  have hk := I.iter_generic_restrict hb hbf (l.bound b hb') (l.bound a ha')
    ((l.ordinal hb').isTransitive _ ha) (l.gen b hb')
  have hs := I.extension_res_subset hb hbf (l.bound b hb') (l.bound a ha') (l.gen b hb') hk
  exact (congrArg CTM.carrier (extension_eq hk (l.gen a ha') he)).symm.subset.trans hs

end Levels

end TopologyByExample.Forcing.DowCompacta
