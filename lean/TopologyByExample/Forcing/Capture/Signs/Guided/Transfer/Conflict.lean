/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.Transfers
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Stabilize

/-!
# Propagating a failure of transfer

At each cut record the conjunction of the projected upper event and
the failure of the proposed lower conclusion. Transfer between the
earlier cuts gives propagation of this conjunction. Neither the
transfer nor the propagation needs to hold at other assignments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.CutEvents

open TransitiveModel CaptureEvents CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j δ f s E T t x : ZFSet.{u}} {G : Set ZFSet.{u}}
  {I : C.Iter f i} {J : C.Iter f j} {K : C.Iter f δ}
  (R : CutEvents K T)

/-- The upper event is purely true but the proposed conclusion fails here. -/
def conflict (hT : T ∈ M.carrier) (hE : E ∈ M.carrier) : CutEvents K T where
  atCut i := C.rho f i δ T E ∩ C.neg f i T (R.atCut i)
  mem _ hi := inter_mem (C.rho_mem K.book hi K.mem hT hE) (C.neg_mem K.book hi hT (R.mem _ hi))
  defn := by
    have hm : ∀ i ∈ M.carrier, C.rho f i δ T E ∈ M.carrier :=
      fun _ hi ↦ C.rho_mem K.book hi K.mem hT hE
    have hn : ∀ i ∈ M.carrier, C.neg f i T (R.atCut i) ∈ M.carrier :=
      fun _ hi ↦ C.neg_mem K.book hi hT (R.mem _ hi)
    have hd : Definable2 M.carrier fun A i ↦ A = C.neg f i T (R.atCut i) := by
      unfold Definable2
      refine Def4.app (C.neg_def K.book) (.var 0) (.var 1) (.const hT) ?_
      zfdef [R.defn, R.mem]
    refine CaptureTraces.definable_op₁ _ (fun _ hi ↦ inter_mem (hm _ hi) (hn _ hi)) ?_
    have h : Definable2 M.carrier fun z i ↦ z ∈ C.rho f i δ T E ∧ z ∈ C.neg f i T (R.atCut i) := by
      zfdef [C.rho_below_def K.book K.mem hT hE, hm, hd, hn]
    exact h.of_iff fun _ _ ↦ ZFSet.mem_inter.symm
  code i hi := by
    let I := K.stage i hi
    rw [I.neg_eq]
    exact (I.rho_code K hT hE).inter (opposite_code _ hT (R.code i hi).mem)

theorem seen_conflict (hi : i ∈ δ) (hg : IsGeneric I.poset G)
    (hs : C.Pattern i s) (hc : C.Sound f i) (hT : T ∈ M.carrier) (ht : t ∈ T)
    (hE : E ∈ M.carrier) :
    I.Seen s ((R.conflict hT hE).atCut i) G t ↔
      K.Witness i G s E t ∧ ¬ I.Seen s (R.atCut i) G t := by
  dsimp only [conflict]
  rw [I.neg_eq, I.seen_meet hg hs hc (trans hT ht) (I.rho_code K hT hE)
    (opposite_code _ hT (R.code i hi).mem), I.seen_opposite hg hs hc hT ht (R.code i hi),
    I.seen_rho K (K.ord.isTransitive _ hi) hg hs hc hT ht hE]

/-- Transfer on a single intervening segment propagates the conflict. -/
theorem conflict_step (hi : i ∈ δ) (hj : j ∈ δ) (hij : i ⊆ j)
    (hg : IsGeneric I.poset G) (hs : C.Pattern i s) (hc : C.Sound f i)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : E ∈ M.carrier)
    (ha : Answers I J) (hr : Transfers I J s (R.atCut i) (R.atCut j) t)
    (he : I.Seen s ((R.conflict hT hE).atCut i) G t) :
    I.Seen s (C.rho f i j T ((R.conflict hT hE).atCut j)) G t := by
  obtain ⟨hw, hn⟩ := (R.seen_conflict hi hg hs hc hT ht hE).mp he
  have h₁ := I.witness_iterate J K hij (K.ord.isTransitive _ hj) hs.fn hT ht hE hw
  have h₂ := hr.failure ha hs hg hT ht (R.code j hj) hn
  rw [I.seen_rho J hij hg hs hc hT ht ((R.conflict hT hE).code j hj).mem]
  dsimp only [conflict]
  rw [J.neg_eq]
  exact h₁.inter h₂ hij hg hs hc hT ht (J.rho_code K hT hE)
    (opposite_code _ hT (R.code j hj).mem)

end TopologyByExample.Forcing.CaptureIteration.Plan.CutEvents
