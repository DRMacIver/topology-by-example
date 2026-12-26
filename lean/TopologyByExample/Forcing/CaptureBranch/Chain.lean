/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.Successor
public import TopologyByExample.Forcing.CaptureIteration.Reflect
public import TopologyByExample.Forcing.CaptureFan.Centred

/-!
# The successor chain condition for both kinds of row

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H K : Set ZFSet.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X a b c x t s T E F Y S L D : ZFSet.{u}}

/-- The countable chain condition pulls back along a dense map which
lifts common lower bounds. -/
theorem dense_ccc {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
    {π : ZFSet.{u} → ZFSet.{u}} (D : DenseMap P Q π) (hc : HasCCC V Q) : HasCCC V P := by
  refine ReflectsCompat.ccc (R := fun p t ↦ p ∈ P.P ∧ t = π p) ?_ hc
  refine ⟨D.graph, fun _ h ↦ ⟨_, D.mem _ h, h, rfl⟩, ?_⟩
  rintro p q _ _ hp hq ⟨_, rfl⟩ ⟨_, rfl⟩ ⟨t, -, htp, htq⟩
  obtain ⟨r, hrp, hrq, -⟩ := D.common hp hq htp htq
  exact ⟨_, hrp.mem_left, hrp, hrq⟩

/-- A ccc prefix with a ccc quotient gives the chain condition at the
next stage. -/
theorem successor_ccc (I : C.Iter f (insert j j)) (hc : HasCCC M.carrier I.prev.poset)
    (h : ∀ G, ∀ hg : IsGeneric I.prev.poset G,
      HasCCC (M.extend _ hg).carrier (I.quotient I.prev hg)) : HasCCC M.carrier I.poset := by
  intro A ha ht
  have hj := I.prev.mem
  have hd : Definable2 M.carrier fun u p ↦ I.prev.poset.Le u (restrict p j) := by
    zfdef [le_def I.prev.poset]
  obtain ⟨S, hs, -, hsc, hh⟩ := CaptureWide.possible hc ha hd
    (fun _ _ h _ h' ↦ h.trans h') (by
      intro G hg
      let Q := I.quotient I.prev hg
      let B := A ∩ Q.P
      have hb : B ∈ (M.extend _ hg).carrier :=
        TransitiveModel.inter_mem (subset_genericExtension _ hg.one_mem ha) Q.P_mem
      have hanti : Q.IsAntichain B := by
        refine ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2, ?_⟩
        intro p hp q hq hn h
        obtain ⟨r, -, hrp, hrq⟩ := h
        have h₁ := ((I.quotient_le I.prev hg).mp hrp).2.2
        have h₂ := ((I.quotient_le I.prev hg).mp hrq).2.2
        exact ht.2 p (ZFSet.mem_inter.mp hp).1 q (ZFSet.mem_inter.mp hq).1 hn
          ⟨_, h₁.mem_left, h₁, h₂⟩
      refine ⟨_, hb, fun _ h ↦ (ZFSet.mem_inter.mp h).1, h _ hg _ hb hanti, ?_⟩
      intro u hu p hp hh
      exact ZFSet.mem_inter.mpr ⟨hp, (I.mem_quotient I.prev hg).mpr
        ⟨I.mem_iff.mp (ht.1 hp), hg.upward hu hh.mem_right hh⟩⟩)
  refine isCountableIn_of_subset ha hs ?_ hsc
  intro p hp
  have hu := I.prev.mem_iff.mpr ((I.mem_iff.mp (ht.1 hp)).cut I.prev.mem)
  exact hh _ hu _ hp (.refl hu)

/-- Tree stages have the countable chain condition. -/
theorem Link.ccc {I : C.Iter f (insert j j)} (B : Link I U X) : HasCCC M.carrier I.poset :=
  successor_ccc I B.table.tree.ccc fun _ hg ↦ dense_ccc (B.dense hg) (B.system hg).ccc

/-- The analogous chain condition at a fan stage. -/
theorem fan_ccc {I : C.Iter f (insert j j)} (B : Plan.Link I m U X)
    (hc : HasCCC M.carrier I.prev.poset) : HasCCC M.carrier I.poset :=
  successor_ccc I hc fun _ hg ↦ dense_ccc (B.dense hg)
    (isSigmaCentredIn_implies_hasCCC _ (B.system hg).isSigmaCentred)


end TopologyByExample.Forcing.CaptureBranch
