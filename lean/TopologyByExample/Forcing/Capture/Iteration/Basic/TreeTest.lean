/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.BookDef
public import TopologyByExample.Forcing.Capture.Iteration.Basic.FanCode
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Formula

/-!
# The uniform tests on trees and tree names

To test for a condition with a specified stem, one can use prefix
closure and membership of each successor set above the stem in the
node ultrafilter. Unbounded splitting is then automatic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

open TreePoset CaptureFormula
open CreatureQSet (lab lab_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
variable {T S U s t p a b : ZFSet.{u}}

/-- The set of labels available at a node is a term in a uniform formula. -/
theorem labels_term {x y : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → ZFSet.{u}} (hx : Term x) (hy : Term y) :
    Term fun V _ ρ ↦ lab (x V ρ) (y V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = lab (ρ 1) (ρ 2) := by
    refine by_members₂ (f := fun _ _ ↦ lab) (fun _ _ _ hp _ ht ↦ lab_mem hp ht) ?_
    have hd : Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ ZFSet.omega ∧
        insert (ZFSet.pair (dom (ρ 2)) (ρ 0)) (ρ 2) ∈ ρ 1 := by
      uform [Term.domain]
    exact hd.of_iff fun _ _ _ _ ↦ by rw [lab, ZFSet.mem_sep, snoc]
  exact ⟨fun V _ ρ h ↦ lab_mem (hx.mem V ρ h) (hy.mem V ρ h),
    app₃ (R := fun _ _ y x z ↦ y = lab x z) h (.var 0) hx.shift hy.shift⟩

/-- The test on a tree, its prescribed stem, the filter code and the set of all nodes. -/
def treeTest : Requirement.{u} where
  test := fun _ _ T s U D ↦ T ⊆ D ∧ (∀ t ∈ T, ∀ v ∈ D, v ⊆ t → v ∈ T) ∧
    s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧ ∀ t ∈ T, s ⊆ t → lab T t ∈ fanAt U t
  uniform := by uform [labels_term, fan_term]

/-- The inclusion test comparing two trees. -/
def subTest : Requirement.{u} where
  test := fun _ _ T S _ _ ↦ T ⊆ S
  uniform := by uform

/-- The value of the uniform tree test is the expected condition and stem statement. -/
theorem tree_iff (hU : U ∈ V) (hu : IsFamily V U) (hT : T ∈ V) :
    treeTest.test V T s U (finSeqs ZFSet.omega) ↔
      T ∈ (familySystem hU hu).poset.P ∧ (familySystem hU hu).Stem T s := by
  let F := familySystem hU hu
  constructor
  · rintro ⟨hs, hc, ht⟩
    have ht' : F.Stem T s := ht
    refine ⟨F.mem_poset.mpr ⟨⟨hT, hs, ?_, _, ht'.laver hs⟩, _, ht'⟩, ht'⟩
    intro t ht m hm
    have hω := finSeqs_dom_mem_omega (hs ht)
    have ho := isOrdinal_omega.mem hω
    exact hc t ht _ (restrict_mem_finSeqs (hs ht) (ho.isTransitive m hm)
      (isOrdinal_omega.isTransitive _ hω hm)) fun _ h ↦ (mem_restrict.mp h).1
  rintro ⟨hp, ht⟩
  have hl := (F.mem_poset.mp hp).1
  exact ⟨hl.2.1, fun _ h _ hv hs ↦ hl.prefix_mem h hv hs, ht⟩

/-- Canonical names with the empty top are definable terms. -/
theorem check_term {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) :
    DefTerm V (fun ρ ↦ check ∅ (t ρ)) :=
  .app1 ((definable2_check (M := V) (empty_mem V)).reindex
    (fun | 0 => 1 | _ => 0) |>.of_iff fun _ _ ↦ Iff.rfl)
    (fun _ h ↦ check_mem (empty_mem _) h) ht

/-- Global validity of a tree name at the indicated stem. -/
def Good (V : Set ZFSet.{u}) (P l U s a : ZFSet.{u}) :=
  treeTest.Forced V P l ∅ a (check ∅ s) U (check ∅ (finSeqs ZFSet.omega))

/-- A forced comparison of tree names. -/
def ForcedSub (V : Set ZFSet.{u}) (P l p a b : ZFSet.{u}) :=
  subTest.Forced V P l p a b a b

/-- Uniform definability of global validity. -/
theorem good_def : Def5 V (Good V) :=
  treeTest.forced_term (.var 0) (.var 1) (.const (empty_mem _)) (.var 4) (check_term (.var 3))
    (.var 2) (.const (check_mem (empty_mem _) (finSeqs_mem_of_mem omega_mem)))

/-- Uniform definability of forced comparison. -/
theorem sub_def : Def5 V (ForcedSub V) :=
  subTest.forced_term (.var 0) (.var 1) (.var 2) (.var 3) (.var 4) (.var 3) (.var 4)

variable {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- A name evaluating to a family of nonprincipal ultrafilters in every generic extension. -/
structure FanName (P : ForcingPoset M.carrier) (U : ZFSet.{u}) : Prop extends Name P U where
  filters : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend _ hG).carrier (val G U)

/-- The assignment of node ultrafilters in the prefix extension. -/
def FanName.system (H : FanName P U) (hG : IsGeneric P G) :
    CaptureFan.System (M.extend _ hG).carrier :=
  familySystem (H.toName.value hG) (H.filters G hG)

/-- A constant assignment gives the ordinary constant system. -/
theorem FanName.constant (H : FanName P U) (hG : IsGeneric P G)
    (h : Narrow.IsUltra (M.extend _ hG).carrier (val G U)) :
    H.system hG = CaptureFan.const (H.toName.value hG) h :=
  family_const _ _ h

/-- For an assignment given by a graph, the node filters are its values. -/
theorem FanName.graph (H : FanName P U) (hG : IsGeneric P G)
    (h : IsFunction (val G U)) (t : ZFSet.{u}) :
    (H.system hG).fan t = apply (val G U) t := fanAt_graph h

/-- Global validity of the name is exactly validity at that stem in every extension. -/
theorem good_iff (ho : P.one = ∅) (H : FanName P U) (hs : s ∈ finSeqs ZFSet.omega)
    (ha : Name P a) : Good M.carrier P.P P.le U s a ↔
      ∀ G, ∀ hG : IsGeneric P G, val G a ∈ (H.system hG).poset.P ∧
        (H.system hG).Stem (val G a) s := by
  have hS := finSeqs_mem_of_mem (omega_mem (M := M.carrier))
  rw [Good, treeTest.forced_iff ha (check_name ho (trans hS hs)) H.toName
    (check_name ho hS) (ho ▸ P.one_mem_P)]
  refine forall₂_congr fun G hG ↦ ?_
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  rw [val_check h0, val_check h0, tree_iff (H.toName.value hG) (H.filters G hG) (ha.value hG)]
  exact ⟨fun h ↦ h h0, fun h _ ↦ h⟩

/-- Forcing a comparison means inclusion in every extension through the given condition. -/
theorem sub_iff (ha : Name P a) (hb : Name P b) (hp : p ∈ P.P) :
    ForcedSub M.carrier P.P P.le p a b ↔ ∀ G, IsGeneric P G → p ∈ G → val G a ⊆ val G b :=
  subTest.forced_iff ha hb ha hb hp

/-- True comparisons are forced somewhere in the current generic filter. -/
theorem sub_truth (ha : Name P a) (hb : Name P b) (hG : IsGeneric P G) :
    val G a ⊆ val G b ↔ ∃ p ∈ G, ForcedSub M.carrier P.P P.le p a b :=
  subTest.truth ha hb ha hb hG

end TopologyByExample.Forcing.CaptureIteration
