/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Answers

/-!
# Pure decision at arbitrary limits

If matching truth fails, failures at all the chosen cuts can be forced
simultaneously. Any positive deciding condition met by a generic through
the result agrees with the pattern from one of those cuts on. This is
impossible, so the fused condition supports the negative event.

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

/-- A matched condition covering the deciding antichain turns any actual positive
answer above it into a matching answer at some cut. -/
theorem Cuts.witness_later (H : Cuts M.carrier i δ x) (I : C.Iter f i)
    (K : C.Iter f δ) (h : i ⊆ δ)
    (hc : C.Sound f δ)
    (D : K.Decision E t A) (hE : Code K.augmented T E) (hs : C.Pattern i s)
    (hu : ∀ p w, ZFSet.pair p w ∈ A → w ⊆ s → dom p ⊆ X)
    (hx : ∀ k ∈ X, ∃ n ∈ ZFSet.omega, k ∈ apply x n)
    (hm : Matches i δ s p C.indices) (hd : X \ i ⊆ dom p)
    (hG : IsGeneric K.poset G) (hpg : p ∈ G) (he : K.Seen s E G t) :
    ∃ n ∈ ZFSet.omega, K.Witness (apply x n) (C.project (apply x n) G) s E t := by
  obtain ⟨y, hy, hys, hd'⟩ := (hs.tail I.mem K.mem h).spans D hc
  obtain ⟨q, hqg, w, ha, hw⟩ := D.hit_span hy hd' hG
  obtain ⟨hq, hw'⟩ := ZFSet.pair_mem_prod.mp (D.max.1.1 ha)
  have hws : w ⊆ s := fun _ h ↦ hys (hw h)
  obtain ⟨u, hu', hf⟩ := he
  have hpos := D.positive hs.fn hf (hG.toIsFilter.compat hu' hqg) ha hws
  have hq' := hu _ _ ha hws
  obtain ⟨n, hn, hm'⟩ := H.eventually_matches (K.mem_iff.mp (hG.subset hpg))
    (K.mem_iff.mp hq) hm (fun _ hk hi ↦ hd (ZFSet.mem_sdiff.mpr ⟨hq' hk, hi⟩))
    (fun _ hk ↦ hx _ (hq' hk))
  have hv := H.inside n hn
  exact ⟨n, hn, q, hq, K.cut_mem_project (K.stage _ hv)
    (K.ord.isTransitive _ hv) hG hqg, hm', w, hw', hws, hE.forces hpos⟩

/-- When failure holds at all the chosen cuts there can be no actual positive answer. -/
theorem Cuts.not_seen (H : Cuts M.carrier i δ x) (I : C.Iter f i)
    (K : C.Iter f δ) (h : i ⊆ δ)
    (hc : C.Sound f δ) (D : K.Decision E t A)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code K.augmented T E) (hs : C.Pattern i s)
    (hu : ∀ p w, ZFSet.pair p w ∈ A → w ⊆ s → dom p ⊆ X)
    (hx : ∀ k ∈ X, ∃ n ∈ ZFSet.omega, k ∈ apply x n)
    (hm : Matches i δ s p C.indices) (hd : X \ i ⊆ dom p)
    (hG : IsGeneric K.poset G) (hpg : p ∈ G) (hf : (H.failure K hT hE.mem).Along s t G) :
    ¬ K.Seen s E G t := by
  intro he
  obtain ⟨n, hn, hw⟩ := H.witness_later I K h hc D hE hs hu hx hm hd hG hpg he
  have J := K.stage _ (H.inside n hn)
  have h' := K.ord.isTransitive _ (H.inside n hn)
  have hs' := hs.tail I.mem J.mem (H.lower hn)
  exact (J.seen_failure K h' hs' (hc.cut h') hT ht hE.mem
    (K.project_generic J h' hG)).mp (hf n hn) hw

/-- Pure decisions pass to a limit on the interval starting at `i`. -/
theorem Mixing.limit_answers_from {K₀ : C.Iter f δ} (B : Mixing K₀)
    (hl : ∀ j ∈ δ, insert j j ∈ δ) (I : C.Iter f i) (hi : i ∈ δ)
    (hc : C.Sound f δ)
    (ha : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ J : C.Iter f k, i ⊆ k → k ⊆ j →
      Answers J (K₀.stage j hj)) : Answers I K₀ := by
  intro s hs G hG T E t hT ht hE
  by_cases hpos : K₀.Witness i G s E t
  · exact .inl hpos
  right
  have h := K₀.ord.isTransitive _ hi
  obtain ⟨q, hq, hf⟩ := (I.seen_failure K₀ h hs (hc.cut h) hT ht hE.mem hG).mpr hpos
  obtain ⟨A, D⟩ := K₀.decision hE.mem (trans hT ht)
  obtain ⟨X, hm, hX, hxc, hu⟩ := D.active_support (hs.tail I.mem K₀.mem h) hc
  obtain ⟨x, H, hx⟩ := exists_cuts K₀.mem K₀.ord hl hi hm hX hxc
  have h₀ : I.Supported s (C.failure f δ T E (apply x ∅)) q t := by
    rw [H.first]
    exact hf
  have hm' := sdiff_mem hm I.mem
  have hsub := interval_sub (fun _ h ↦ h : i ⊆ i) hX
  have hcnt := isCountableIn_of_subset hm' hm (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)
    hxc
  obtain ⟨p, hp, he, hm, hd, hp'⟩ := B.follow I h (H.failure K₀ hT hE.mem) hc hT ht hs
    hm' hsub hcnt (hG.subset hq) h₀ (B.failure_propagates_from H I hc ha hs hT ht hE)
  have hs' := hs.tail I.mem K₀.mem h
  refine ⟨p, hp, he.symm ▸ hq, hm, (K₀.supported_iff hp hs' hc (trans hT ht)
    (opposite_code _ hT hE.mem)).mpr ?_⟩
  intro L hL hpL
  exact (K₀.seen_opposite hL hs' hc hT ht hE).mpr
    (H.not_seen I K₀ h hc D hT ht hE hs hu hx hm hd hL hpL (hp' L hL hpL))

/-- At any limit ordinal the induction hypothesis on shorter segments gives pure answers. -/
theorem Mixing.limit_answers {K₀ : C.Iter f δ} (B : Mixing K₀)
    (hl : ∀ j ∈ δ, insert j j ∈ δ) (I : C.Iter f i) (hi : i ∈ δ)
    (hc : C.Sound f δ)
    (ha : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ J : C.Iter f k, k ⊆ j →
      Answers J (K₀.stage j hj)) : Answers I K₀ :=
  B.limit_answers_from hl I hi hc (fun j hj k J _ ↦ ha j hj k J)

/-- Specialization to iterations of fans. -/
theorem Built.limit_answers {C : Plan M.carrier} (B : C.Built R Z d f δ)
    (hl : ∀ j ∈ δ, insert j j ∈ δ) (I : C.Iter f i) (hi : i ∈ δ)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (ha : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ J : C.Iter f k, k ⊆ j →
      Answers J (B.iter.stage j hj)) : Answers I B.iter :=
  B.mixing.limit_answers hl I hi hc ha

end Plan

end TopologyByExample.Forcing.CaptureIteration
