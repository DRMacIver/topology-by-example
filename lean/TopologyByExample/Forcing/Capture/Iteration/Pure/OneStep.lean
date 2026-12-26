/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.TreeValue
public import TopologyByExample.Forcing.Capture.Iteration.Pure.GuideAnswers
public import TopologyByExample.Forcing.Capture.Steps.Fan.GuideRows

/-!
# A pure decision over a single coordinate

After fixing a covering pattern, the two complementary slices cover all
prefix generics. A pure decision of the positive slice on the last tree
therefore forces one of the two slices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W y z v c U ξ e : ZFSet.{u}}

open CaptureEvents CapturePatterns

variable {G : Set ZFSet.{u}} {I : C.Iter f (insert j j)}

namespace Link

variable (L : Link I m U X)

/-- A tree value of any slice gives a matching witness. -/
theorem witness_of_value (hG : IsGeneric I.prev.poset G) (hs : IsFunction s)
    (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code I.augmented T E)
    (hy : y ∈ (C.sys.tail I.mem).P) (hys : y ⊆ s)
    (hv : CaptureRank.Value (L.system hG) (At (L.pull hG T (I.slice y T E))) (apply m n) t) :
    I.Witness j G s E t := by
  obtain ⟨p, hp, hg, hm, hf⟩ :=
    (L.value_iff hG hs hn hsn hT ht (I.slice_code hy hT hE)).mp hv
  exact ⟨p, hp, hg, hm, y, hy, hys, I.forces_of_slice hE hf⟩

include L in
/-- Pure decision for one successor stage at the prescribed number. -/
theorem answers (hc : C.Sound f (insert j j)) : Answers I.prev I := by
  refine Answers.of_guides hc fun G hg ↦ ⟨_, _, L.dense hg, fun n hn ↦ ?_⟩
  exact ⟨_, (L.system hg).decisions (L.table.numbering.stem_at n), (L.guideTags hg hn).tag⟩

end Link

/-- Each scheduled coordinate gives pure answers over the preceding cut. -/
theorem Built.one_answers {C : Plan M.carrier} (B : C.Built R Z d f (insert j j))
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) :
    Answers B.iter.prev B.iter := by
  obtain ⟨m, U, X, -, L⟩ := B.link
  exact L.answers hc

end Plan

end TopologyByExample.Forcing.CaptureIteration
