/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Reflect
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Tags
public import TopologyByExample.Forcing.Capture.Frame.Rank.Boolean

/-!
# Pure truth at a successor and the value at the last stem

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c U ξ e : ZFSet.{u}}

open CaptureEvents CapturePatterns

variable {G : Set ZFSet.{u}} {I : C.Iter f (insert j j)}

namespace Link

variable (L : Link I m U X)

/-- At a fan the tags represent the trees with the specified stem. -/
theorem guideTags (hg : IsGeneric I.prev.poset G) (hk : k ∈ C.indices) :
    GuideTags I hg (L.system hg).poset (lastTree G X j) k
      (fun p ↦ (L.system hg).Stem p (apply m k)) :=
  (L.lastMap hg).guideTags hk (fun _ hξ ↦ (L.table.tree hg hk hξ).2)
    (fun _ hp hs ↦ L.table.tag hg hk hp hs)

/-- The pure value at the tree stem is existence of a matching successor condition
forcing the event with its prefix in the filter. -/
theorem value_iff (hG : IsGeneric I.prev.poset G) (hs : IsFunction s)
    (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code I.poset T E) :
    CaptureRank.Value (L.system hG) (At (L.pull hG T E)) (apply m n) t ↔
    ∃ p ∈ I.poset.P, restrict p j ∈ G ∧ Matches j (insert j j) s p C.indices ∧
      CaptureEvents.Forces I.poset E p t := by
  rw [CaptureRank.value_iff]
  exact (L.dense hG).value_iff (L.guideTags hG hn) hs hn hsn hT ht hE

/-- A single old pattern covering a deciding antichain lets us compute the matching
witness test by taking a tree value in the prefix extension. -/
theorem value_slice (hG : IsGeneric I.prev.poset G) (hs : IsFunction s)
    (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code I.augmented T E) (D : I.Decision E t A)
    (hy : y ∈ (C.sys.tail I.mem).P) (hys : y ⊆ s) (hd : Spans (ran A) y) :
    CaptureRank.Value (L.system hG) (At (L.pull hG T (I.slice y T E))) (apply m n) t ↔
      I.Witness j G s E t := by
  rw [L.value_iff hG hs hn hsn hT ht (I.slice_code hy hT hE)]
  unfold Iter.Witness
  simp only [D.supported_slice hs hy hys hd hE ht]

end Link

end Plan

end TopologyByExample.Forcing.CaptureIteration
