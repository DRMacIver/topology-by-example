/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.Coverage
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Agreement

/-!
# The part of an antichain matching a generic suffix

In the extension by a suffix pattern the matching conditions in a
ground-model antichain project injectively to an antichain of the
earlier order. This makes them a countable set in the extension and
hence an old countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G H H' : Set ZFSet.{u}}
variable {i j k f g p q r s t A X Y B E D Z : ZFSet.{u}}

open CaptureIteration CaptureStart

variable {C : Plan M.carrier true} {I : C.Iter f i} {J : C.Iter f j}

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-- Projection onto the earlier order counts a set with pairwise
incompatible projections. -/
theorem count_project (hv : M.carrier ⊆ W) (J : C.Iter f j)
    (hc : HasCCC W (J.poset.lift hv)) (hb : B ∈ W)
    (hs : ∀ p ∈ B, restrict p j ∈ J.poset.P)
    (ha : ∀ p ∈ B, ∀ q ∈ B, J.poset.Compat (restrict p j) (restrict q j) → p = q) :
    IsCountableIn W B := by
  have hj := hv J.mem
  let D := ZFSet.sep (fun a ↦ ∃ p ∈ B, a = restrict p j) J.poset.P
  have hd : D ∈ W := sep_mem_of_definable (by zfdef) (hv J.poset.P_mem)
  have ht : IsCountableIn W D := by
    refine hc _ hd ⟨ZFSet.sep_subset, ?_⟩
    intro a ha' b hb' hn h
    obtain ⟨-, p, hp, rfl⟩ := ZFSet.mem_sep.mp ha'
    obtain ⟨-, q, hq, rfl⟩ := ZFSet.mem_sep.mp hb'
    exact hn (congrArg (fun x ↦ restrict x j) (ha _ hp _ hq h))
  refine SouslinPair.countable_of_relation hb hd ht (R := fun p a ↦ a = restrict p j)
    (by zfdef) (fun _ hp ↦ ⟨_, ZFSet.mem_sep.mpr ⟨hs _ hp, _, hp, rfl⟩, rfl⟩) ?_
  rintro p hp q hq _ - rfl he
  exact ha p hp q hq ⟨_, hs p hp, J.poset.le_refl _ (hs p hp),
    he.symm ▸ J.poset.le_refl _ (hs q hq)⟩

/-- The part of an antichain agreeing with the suffix is countable. -/
theorem project_thin (I : C.Iter f i) (J : C.Iter f j) (h : j ⊆ i)
    (hj : Safe J) (hH : IsGeneric (C.sys.tail J.mem) H)
    (ha : A ∈ M.carrier) (ht : I.poset.IsAntichain A) :
    ∃ B ∈ M.carrier, B ⊆ A ∧ IsCountableIn M.carrier B ∧
      ∀ p ∈ A, Agree (guide p C.indices) (System.total hH) → p ∈ B := by
  let W := M.extend _ hH
  have hf := hj.prepared.fixed hH
  let B := ZFSet.sep (fun p ↦ Agree (guide p C.indices) (System.total hH)) A
  have hb : B ∈ W.carrier := by
    have hs : System.total hH ∈ W.carrier := System.total_mem hH
    have hd := hf.sub C.indices_mem
    exact sep_mem_of_definable (by
      zfdef [guideOn_def hd, guideOn_internal hd, agree_def (V := W.carrier)]) (hf.sub ha)
  have hc : IsCountableIn W.carrier B := by
    refine count_project hf.sub J (hj.stays hH) hb (fun p hp ↦
      J.mem_iff.mpr ((I.mem_iff.mp (ht.1 (ZFSet.mem_sep.mp hp).1)).cut J.mem)) ?_
    intro p hp q hq hcomp
    obtain ⟨hp, hpa⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨hq, hqa⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨r, -, hrp, hrq⟩ := hcomp
    have hagr : Agree (restrict (guide p C.indices) (i \ j))
        (restrict (guide q C.indices) (i \ j)) := by
      intro k a b hk hk'
      obtain ⟨hu, hv⟩ := ZFSet.mem_sdiff.mp (pair_mem_restrict.mp hk).2
      have hh := System.total_func hH (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)
      obtain ⟨c, hc, -⟩ := hh.2 k (ZFSet.mem_sdiff.mpr ⟨I.sub hu, hv⟩)
      exact (hpa k a c (pair_mem_restrict.mp hk).1 hc).trans
        (hqa k b c (pair_mem_restrict.mp hk').1 hc).symm
    obtain ⟨u, hup, huq, -⟩ := I.meet_over J h (I.mem_iff.mp (ht.1 hp))
      (I.mem_iff.mp (ht.1 hq)) hrp hrq hagr
    exact Classical.byContradiction fun hn ↦ ht.2 p hp q hq hn ⟨u, hup.mem_left, hup, huq⟩
  have hm := hf.old _ ha _ hb ZFSet.sep_subset hc
  exact ⟨B, hm, ZFSet.sep_subset, hf.down hm hc, fun _ hp h ↦ ZFSet.mem_sep.mpr ⟨hp, h⟩⟩

end TopologyByExample.Forcing.CaptureWide
