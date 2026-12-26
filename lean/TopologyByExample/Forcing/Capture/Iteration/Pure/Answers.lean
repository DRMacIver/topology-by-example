/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Negation

/-!
# Pure decisions and propagation of negative answers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c x : ZFSet.{u}}

open CaptureEvents CapturePatterns

variable {G : Set ZFSet.{u}}

/-- At every prefix generic and every remaining pattern the segment can
give a pure answer to any event. -/
def Answers (I : C.Iter f i) (K : C.Iter f δ) :=
  ∀ ⦃s⦄, C.Pattern i s → ∀ ⦃G⦄, IsGeneric I.poset G →
    ∀ ⦃T E t⦄, T ∈ M.carrier → t ∈ T → Code K.augmented T E →
      K.Witness i G s E t ∨ K.Witness i G s (opposite K.augmented T E) t

/-- A known absence of one answer yields the other answer. -/
theorem Answers.of_not {I : C.Iter f i} {K : C.Iter f δ} (h : Answers I K)
    (hs : C.Pattern i s) (hG : IsGeneric I.poset G) (hT : T ∈ M.carrier)
    (ht : t ∈ T) (hE : Code K.augmented T E) (hn : ¬ K.Witness i G s E t) :
    K.Witness i G s (opposite K.augmented T E) t :=
  (h hs hG hT ht hE).resolve_left hn

/-- A segment of zero length gives pure answers. -/
theorem answers_self (I : C.Iter f i) (hc : C.Sound f i) :
    Answers I I := by
  intro s hs G hG T E t hT ht hE
  rw [I.witness_self hG, I.witness_self hG, I.seen_opposite hG hs hc hT ht hE]
  exact Classical.em _

/-- If the shorter segment gives pure answers, a failure at the earlier cut gives
a projected failure at the later cut. No decision at the upper endpoint is used. -/
theorem Mixing.failure_step {K₀ : C.Iter f δ} (B : Mixing K₀) (I : C.Iter f i) (J : C.Iter f j)
    (hij : i ⊆ j) (hδ : j ⊆ δ) (hc : C.Sound f δ)
    (ha : Answers I J) (hs : C.Pattern i s) (hG : IsGeneric I.poset G)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code K₀.augmented T E)
    (h : I.Seen s (C.failure f δ T E i) G t) :
    I.Seen s (C.rho f i j T (C.failure f δ T E j)) G t := by
  have hc' := hc.cut (fun _ h ↦ hδ (hij h))
  have hn := (I.seen_failure K₀ (fun _ h ↦ hδ (hij h)) hs hc' hT ht hE.mem hG).mp h
  rw [I.seen_rho J hij hG hs hc' hT ht (J.failure_code K₀ hT hE.mem).mem, failure, J.neg_eq]
  exact ha.of_not hs hG hT ht (J.rho_code K₀ hT hE.mem) fun hw ↦
    hn ((B.witness_compose I J hij hδ hc hT ht hE hs).mp hw)

/-- Propagation only uses decisions between the initial cut and the endpoint. -/
theorem Mixing.failure_propagates_from {K₀ : C.Iter f δ} (B : Mixing K₀) (H : Cuts M.carrier i δ x)
    (I : C.Iter f i) (hc : C.Sound f δ)
    (ha : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ J : C.Iter f k, i ⊆ k → k ⊆ j →
      Answers J (K₀.stage j hj)) (hs : C.Pattern i s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code K₀.augmented T E) :
    (H.failure K₀ hT hE.mem).Propagates s t := by
  intro n hn G hG h
  have J := K₀.stage _ (H.inside n hn)
  have hδ := H.inside _ (next_nat hn)
  exact B.failure_step J (K₀.stage _ hδ) (H.step n hn)
    (K₀.ord.isTransitive _ hδ) hc (ha _ hδ _ J (H.lower hn) (H.step n hn))
    (hs.tail I.mem J.mem (H.lower hn)) hG hT ht hE h

/-- Answers on all shorter segments suffice for failure to propagate along the cuts. -/
theorem Mixing.failure_propagates {K₀ : C.Iter f δ} (B : Mixing K₀) (H : Cuts M.carrier i δ x)
    (I : C.Iter f i) (hc : C.Sound f δ)
    (ha : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ J : C.Iter f k, k ⊆ j →
      Answers J (K₀.stage j hj)) (hs : C.Pattern i s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code K₀.augmented T E) :
    (H.failure K₀ hT hE.mem).Propagates s t :=
  B.failure_propagates_from H I hc (fun j hj k J _ ↦ ha j hj k J) hs hT ht hE

/-- Specialization to iterations of fans. -/
theorem Built.failure_step {C : Plan M.carrier} (B : C.Built R Z d f δ)
    (I : C.Iter f i) (J : C.Iter f j)
    (hij : i ⊆ j) (hδ : j ⊆ δ) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (ha : Answers I J) (hs : C.Pattern i s) (hG : IsGeneric I.poset G)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code B.iter.augmented T E)
    (h : I.Seen s (C.failure f δ T E i) G t) :
    I.Seen s (C.rho f i j T (C.failure f δ T E j)) G t :=
  B.mixing.failure_step I J hij hδ hc ha hs hG hT ht hE h

/-- Specialization to iterations of fans. -/
theorem Built.failure_propagates {C : Plan M.carrier} (B : C.Built R Z d f δ)
    (H : Cuts M.carrier i δ x)
    (I : C.Iter f i) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (ha : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ J : C.Iter f k, k ⊆ j →
      Answers J (B.iter.stage j hj)) (hs : C.Pattern i s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code B.iter.augmented T E) :
    (H.failure B.iter hT hE.mem).Propagates s t :=
  B.mixing.failure_propagates H I hc ha hs hT ht hE

end Plan

end TopologyByExample.Forcing.CaptureIteration
