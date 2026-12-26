/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureProjection.Guide
public import TopologyByExample.Forcing.CaptureLocate.Successors

/-!
# Positivity at fan and tree coordinates

At a fan coordinate it suffices to examine countably many stem indices.
At a tree coordinate, one condition can decide a whole Borel test since
no reals are added. A guide containing this condition detects positivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRank

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {j f X m E Y U n x : ZFSet.{u}} {I : C.Iter f (insert j j)}

/-- Every possible tuple at a fan coordinate has a witness at a natural-number guide. -/
theorem Realizes.fan (h : Realizes I E ∅ x) (B : Link I n U Y)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (ht : x ∈ tuples M.carrier X m)
    (he : Code I.poset (tuples M.carrier X m) E) :
    ∃ k ∈ ZFSet.omega, Realizes I E {ZFSet.pair j k} x := by
  obtain ⟨p, hp, -, hf⟩ := h
  obtain ⟨G, hG, hpg⟩ := exists_generic M _ hp
  have hg := I.prev_generic hG
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  have ha : B.assemble hg (B.trees hG) = G :=
    (B.dense hg).inverse_image (I.quotient_generic I.prev (sub_succ j) hG)
  have hw : Happens (B.pull hg (tuples M.carrier X m) E) (B.trees hG) x := by
    rw [B.happens_pull hg (B.generic hG) ht, ha]
    exact hf.truth he.mem (trans hT ht) hG hpg
  obtain ⟨q, hq, hAt⟩ := hw
  have hP := (B.generic hG).subset hq
  obtain ⟨hL, s, hstem⟩ := (B.system hg).mem_trees.mp hP
  obtain ⟨k, hk, hks⟩ := B.table.numbering.onto s (hL.2.1 hstem.1)
  have hk' : k ∈ C.indices := omega_subset_aleph1In hk
  have hfn := C.sys.function (single_pattern I.last_mem hk')
  refine ⟨_, hk, realizes_of_match hk' ((B.value_iff hg hfn hk'
    (ZFSet.mem_singleton.mpr rfl) hT ht he).mp ?_)⟩
  rw [hks, CaptureRank.value_iff]
  exact ⟨_, hP, hstem, (B.pull_code hg hT he.mem).forces hAt⟩

/-- Countably many guides suffice to detect positivity at a fan coordinate. -/
theorem fan_guide (B : Link I n U Y) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Borel I.poset X m E) (hp : ¬ Thin M.carrier X m (Realizes I E ∅)) :
    ∃ k ∈ ZFSet.omega, ¬ Thin M.carrier X m (Realizes I E {ZFSet.pair j k}) := by
  by_contra! hn
  have hj := I.prev.mem
  have hev := he.mem
  have hs : Definable2 M.carrier fun y x ↦ y = {x} :=
    (Delta0Pred.isUPair trans nonempty 1 1 0).toDefinable.of_iff fun _ _ ↦
      by rw [ZFSet.pair_eq_singleton]
  have hd : Definable2 M.carrier fun k x ↦ Realizes I E {ZFSet.pair j k} x := by
    zfdef [def_realizes I]
    exact .app1 hs (fun _ h ↦ singleton_mem h) (.pair (.const hj) (.var 0))
  obtain ⟨D, hD, hs, hc, hh⟩ := thin_union hx (trans omega_mem hm) omega_mem
    isCountableIn_omega hd hn
  exact hp ⟨_, hD, hs, hc, fun _ ht hdis hav h ↦ hh _ ht hdis hav (h.fan B hx hm ht he.toCode)⟩

/-- The guide criterion for a fan coordinate. -/
theorem fan_detects (B : Link I n U Y) (hx : X ∈ M.carrier) : Detects I X := by
  intro m hm E he hp
  obtain ⟨k, hk, hh⟩ := fan_guide B hx hm he hp
  exact ⟨_, omega_subset_aleph1In hk, hh⟩

/-- At a tree coordinate a single marked region decides the entire Borel test.
The guide of such a region detects its positivity at every finite arity. -/
theorem tree_detects (B : CaptureBranch.Link I U Y) (hc : HasCCC M.carrier I.poset)
    (hx : X ∈ M.carrier) : Detects I X := by
  intro m hm E he hp
  obtain ⟨G, hG, hpos⟩ := positive_somewhere hc hx hm he.toCode hp
  have hg := I.prev_generic hG
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hm' := trans (omega_mem (M := M.carrier)) hm
  have hT := tuples_mem _ hx _ hm'
  have ha : B.assemble hg (B.branches hG) = G :=
    (B.dense hg).inverse_image (I.quotient_generic I.prev (sub_succ j) hG)
  let A := eval (tuples M.carrier X m) E G
  have hA : A ∈ (M.extend _ hg).carrier := by
    have h := ((borel_iff hx hm).mp he).2 _ hG
    rw [(B.fixed hG).borel_eq (hv hx) hm] at h
    exact trans (borel_mem _ (hv hx) _ (hv hm')) h
  have hc' := const_code (B.system hg).poset hA
    (show A ⊆ tuples M.carrier X m from ZFSet.sep_subset)
  obtain ⟨p, hp, hh⟩ := same_of_eq (hv hT) (B.pull_code hg hT he.mem) hc' (B.generic hG) (by
    ext x
    rw [hc'.eval_iff, happens_const (B.generic hG).toIsFilter]
    unfold A eval
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right fun ht ↦ by rw [B.happens_pull hg (B.generic hG) ht, ha])
  have hP := (B.generic hG).subset hp
  obtain ⟨k, hk, -, hmark⟩ := (B.table.tree.data _ hg).entry hP
  refine ⟨_, hk, ?_⟩
  rintro ⟨D, hD, hs, ⟨e, hev, hi⟩, h⟩
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨x, ht, hdis, hav, hxa⟩ := hpos _ (hsub hD) hs ⟨_, hsub hev, hi⟩
  rw [tuples_ext hsub hx hm] at ht
  have hfn := C.sys.function (single_pattern I.last_mem hk)
  refine h _ ht hdis hav (realizes_of_match hk ((B.value_iff hg hfn hk
    (ZFSet.mem_singleton.mpr rfl) hT ht he.toCode).mp ?_))
  exact ⟨_, hP, hmark, (hh.forces ht).mpr (hc'.forces (ZFSet.pair_mem_prod.mpr ⟨hP, hxa⟩))⟩

end TopologyByExample.Forcing.CaptureProjection
