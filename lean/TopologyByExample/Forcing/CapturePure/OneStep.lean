/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CapturePure.TreeValue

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
  intro s hs G hG T E t hT ht hE
  obtain ⟨n, hn, hsn⟩ := hs.value I.last_mem (ZFSet.mem_irrefl _)
  obtain ⟨A, D⟩ := I.decision hE.mem (trans hT ht)
  obtain ⟨y, hy, hys, hd⟩ := (hs.tail I.prev.mem I.mem (sub_succ _)).spans D hc
  have hN := opposite_code I.augmented hT hE.mem
  have hYes := L.pull_code hG hT (I.slice_code hy hT hE).mem
  have hNo := L.pull_code hG hT (I.slice_code hy hT hN).mem
  have ht' : t ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem (trans hT ht)
  obtain ⟨a, ha, hstem, hf | hr⟩ := CaptureRank.value_decide hYes ht' (L.table.numbering.stem_at n)
  · exact .inl (L.witness_of_value hG hs.fn hn hsn hT ht hE hy hys
      (CaptureRank.value_iff.mpr ⟨a, ha, hstem, hf⟩))
  right
  refine L.witness_of_value hG hs.fn hn hsn hT ht hN hy hys
    (CaptureRank.value_iff.mpr ⟨a, ha, hstem,
      (CaptureEvents.forces_iff (M := M.extend _ hG) hNo ht').mpr ?_⟩)
  intro K hK hak
  have hn := hr.false hYes hK.toIsFilter hak
  exact (L.happens_pull hG hK ht).mpr
    ((D.slices (L.assemble_generic hG hK) hy hd hT ht hE).resolve_left
      fun h ↦ hn ((L.happens_pull hG hK ht).mpr h))

end Link

/-- Each scheduled coordinate gives pure answers over the preceding cut. -/
theorem Built.one_answers {C : Plan M.carrier} (B : C.Built R Z d f (insert j j))
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) :
    Answers B.iter.prev B.iter := by
  obtain ⟨m, U, X, -, L⟩ := B.link
  exact L.answers hc

end Plan

end TopologyByExample.Forcing.CaptureIteration
