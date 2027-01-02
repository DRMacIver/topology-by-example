/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LocalColor
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.System
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxAction
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SeriesUpper
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeAction
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroAction
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The automorphisms of the memory act on the iteration

The automorphisms of the memory rename the atoms of the codes. By induction, this action preserves
every stage of the full iteration, including the last one. At the first stage this holds for the
coded Cohen order. At a later stage, the moved generic filter gives the same reals, every real
gets the moved colour, and the decoding of the codes is moved along.

Hence every stage has the supports and the action needed for the localization of colours, where the
supports are those of the codes. In particular, each colour used in the iteration is empty or the
set of labels of an index.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms SplitModel.Rounds
open FormulaMeta Supported

/-- The supports of a poset of codes with a preserved action are those of the codes. -/
theorem AtomAction.supported_canonical {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}
    {P : ForcingPoset V} (T : AtomAction D) (h : ∀ e, (T.motion e).Preserves P)
    (hP : P.P ⊆ Syntax.W V (atoms D)) : (T.supported h hP).Canonical :=
  fun _ _ ↦ ⟨rfl, rfl⟩

namespace System

variable {M : CTM.{u}} {D : Memory M.carrier} (J : MainSystem D) {α β : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The stages of the iteration, including the last one. -/
abbrev stage (hα : α ∈ insert (fullFrame D).L (fullFrame D).L) : ForcingPoset M.carrier :=
  (fullFrame D).poset J.book J.mem J.func α hα

theorem stage_sub_master (hα : α ∈ insert (fullFrame D).L (fullFrame D).L) :
    (stage J hα).P ⊆ master D :=
  (fullFrame D).conds_mono ((fullFrame D).stage_mem hα) (fullFrame D).L_mem
    ((fullFrame D).stage_subset hα)

theorem stage_sub_codes (hα : α ∈ insert (fullFrame D).L (fullFrame D).L) :
    (stage J hα).P ⊆ Syntax.W M.carrier (atoms D) :=
  (stage_sub_master J hα).trans (conds_subset_codes rfl rfl)

/-- The action of the automorphisms of the memory on the codes. -/
abbrev motion (D : Memory M.carrier) (e : Memory.Aut D) :
    Motion M.carrier (Syntax.W M.carrier (atoms D)) := (AtomAction.standard D).motion e

/-- The order at a stage is invariant if the earlier iteration is preserved. -/
theorem order_image (hβ : β ∈ aleph1In M.carrier)
    (h : ∀ e, (motion D e).Preserves (J.cut hβ)) (e : Memory.Aut D)
    (hG : IsGeneric (J.cut hβ) G) {x y : ZFSet.{u}} (hx : x ∈ (fullFrame D).W)
    (hy : y ∈ (fullFrame D).W) :
    ZFSet.pair ((motion D e).fn x) ((motion D e).fn y) ∈ J.order hβ ((motion D e).fn '' G) ↔
      ZFSet.pair x y ∈ J.order hβ G := by
  let T := AtomAction.standard D
  have hP := stage_sub_codes J (ZFSet.mem_insert_of_mem _ hβ)
  let S := T.supported h hP
  have hS : S.Canonical := T.supported_canonical h hP
  have hc : HasCCC M.carrier (J.cut hβ) := J.ccc β hβ
  have hG' : IsGeneric (J.cut hβ) ((motion D e).fn '' G) := (S.act e).isGeneric hc hG
  by_cases h0 : β = ∅
  · rw [J.zero hβ h0 hG, J.zero hβ h0 hG']
    exact Zero.order_image T e hx hy
  let N := (M.extend _ hG).carrier
  let N' := (M.extend _ hG').carrier
  have hN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hN' : M.carrier ⊆ N' := subset_genericExtension _ hG'.one_mem
  obtain ⟨C, hC, hθ, t, ht, hT, B, hB, hv⟩ := J.product hβ h0 hG
  obtain ⟨C', hC', hθ', t', ht', hT', B', hB', hv'⟩ := J.product hβ h0 hG'
  have hsub := main_sub J hβ
  have hcol := hS.isColoring (master_mem D) hsub hG.subset hθ
  have hcol' := hS.isColoring (master_mem D) hsub hG'.subset hθ'
  have hreals : SameReals N N' := (S.act e).sameReals hc hG hG'
  have hfam (a) (ha : a ∈ D.L) : apply t' (e.b a) = apply t a := by
    rw [hT.value ha, hT'.value ((e.b_mem a).2 ha)]
    exact S.family_image e hc hG hG' ha rfl rfl hC hC' hcol hcol'
  have hmoves : Decode.Moves M.carrier (atoms D) D.L (genericSet (J.cut hβ) G)
      (genericSet (J.cut hβ) ((motion D e).fn '' G)) (motion D e).fn e.b := by
    refine Decode.Moves.of_syntax D.memI D.memL rfl (T.isLocal e)
      (fun _ ↦ Concrete.rename_mem e) (T.motion_mem e) (T.motion_eq e) e.b_mem (T.label e)
      (fun p hp ↦ hP (hG.subset ((mem_genericSet hG.subset).1 hp))) fun p ↦ ?_
    rw [mem_genericSet hG.subset, mem_genericSet hG'.subset]
    exact (motion D e).fn.injective.mem_set_image
  refine S.order_image e hc hG hG' (N := N) (N' := N') rfl rfl hC hC' hcol hcol'
    (fun _ ha ↦ hT.value ha) (fun _ ha ↦ hT'.value ha) B B' hB hB'
    (fun ξ hξ ↦ (T.motion_mem e ξ).2 hξ) (fun ξ hξ ↦ ?_) hx hy
  have hmξ := (T.motion_mem e ξ).2 hξ
  exact hmoves.relabel (hN D.memL) ht hT.func (hN' D.memL) ht' hT'.func hreals hfam hN hN' hξ
    (hv ξ hξ) (trans B'.Q.P_mem (apply_mem_codomain B'.func hmξ)) (hv' _ hmξ)

/-- **The automorphisms of the memory preserve every stage of the iteration.** -/
theorem preserves (hα : α ∈ insert (fullFrame D).L (fullFrame D).L) (e : Memory.Aut D) :
    (motion D e).Preserves (stage J hα) :=
  Motion.preserves_stages (m := motion D) (fun e ↦ (AtomAction.standard D).actsOn rfl rfl e)
    J.mem J.func J.ccc (fun _ hβ h e _ hG _ hx _ hy ↦ order_image J hβ h e hG hx hy) α hα e

/-- Every stage has the supports of its codes and the action of the automorphisms. -/
def supported (hα : α ∈ insert (fullFrame D).L (fullFrame D).L) : Supported D (stage J hα) :=
  (AtomAction.standard D).supported (preserves J hα) (stage_sub_codes J hα)

/-- **The supports at every stage are canonical.** -/
theorem canonical (hα : α ∈ insert (fullFrame D).L (fullFrame D).L) :
    (supported J hα).Canonical :=
  (AtomAction.standard D).supported_canonical _ _

/-- The conditions at an index, in terms of the atoms of a code. -/
theorem mem_supported_on (hα : α ∈ insert (fullFrame D).L (fullFrame D).L)
    {E B p : ZFSet.{u}} : p ∈ (supported J hα).on E B ↔
      p ∈ (stage J hα).P ∧ Syntax.support (atoms D) p ⊆ alphabet (aleph1In M.carrier) E B :=
  (AtomAction.standard D).mem_supported_on _ _

/-- The conditions of the iteration at an index are those of the full iteration supported
there. -/
theorem small_eq_on {k : ZFSet.{u}} (hk : k ∈ D.I) (K : SmallSystem hk)
    (hα : α ∈ insert (fullFrame D).L (fullFrame D).L) :
    ((cutFrame hk).poset K.book K.mem K.func α hα).P =
      (supported J hα).on (own D k) (D.active k) := by
  ext p
  rw [mem_supported_on]
  exact mem_cutFrame_conds hk hα

/-- **Each colour at a stage is empty or the set of labels of an index.** -/
theorem rightColors : J.RightColors := by
  intro β hβ _ G hG V C _ hθ x hx
  have hα : β ∈ insert (fullFrame D).L (fullFrame D).L := ZFSet.mem_insert_of_mem _ hβ
  exact ((canonical J hα).isColoring (master_mem D) (main_sub J hβ) hG.subset hθ).cases
    (D.movable M.countable) (J.ccc β hβ) Formula.X_mem hG hx

end System

assert_standard_axioms System.preserves
assert_standard_axioms System.canonical
assert_standard_axioms System.small_eq_on
assert_standard_axioms System.rightColors

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
