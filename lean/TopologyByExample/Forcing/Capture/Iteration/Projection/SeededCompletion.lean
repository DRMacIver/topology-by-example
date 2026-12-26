/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.SeededPersistence
public import TopologyByExample.Forcing.Capture.Iteration.Projection.FailureThread

/-!
# Completion by meeting an initial event

Suppose every final generic has a prefix meeting an initial event at
the given assignment. In a closed approximation an omitted tuple
would force such an omission at every cut by fusion, contradicting
that hypothesis. Applying the rank bound makes one approximation
sufficient for all tuples simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRecurrence CaptureWide

variable {M : CTM.{u}} {C : Plan M.carrier true} {G L : Set ZFSet.{u}}
  {i δ f X m H x s α t T : ZFSet.{u}} {K : C.Iter f δ} {c : Cuts M.carrier i δ x}
  {R : Step M.carrier} {a : ZFSet.{u} → ZFSet.{u}}

/-- A tuple meets an initial event at some prefix of each final generic. -/
def MeetsSeed (K : C.Iter f δ) (x : ZFSet.{u}) (a : ZFSet.{u} → ZFSet.{u}) (s t : ZFSet.{u}) :=
  ∀ G, IsGeneric K.poset G → ∃ n ∈ ZFSet.omega,
    Happens (a n) (joint (C.project (apply x n) G) (C.follows (apply x n) s)) t

namespace Regular

variable (h : Regular (orders K c) X m R H) (hr : Seeded K c (tuples M.carrier X m) R a)
include h hr

/-- The initial cut sees the whole domain at a closed approximation. -/
theorem seeded_complete (I : C.Iter f i) (hi : i ⊆ δ)
    (hc : C.Sound f δ) (hm : Mixing K) (hs : C.Pattern i s)
    (hα : α ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m)
    (ha : ∀ n, ∀ hn : n ∈ ZFSet.omega, Answers (K.stage _ (c.inside n hn))
      (K.stage _ (c.inside _ (next_nat hn))))
    (hclosed : ClosedAt K c X m R H s α t) (hseed : MeetsSeed K x a s t)
    (hg : IsGeneric I.poset G) :
    I.Seen s ((orders K c).layer (tuples M.carrier X m) (apply H α) ∅) G t := by
  have heq := c.first
  subst i
  by_contra hn
  have h₀ : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  have hf := (I.seen_opposite hg hs (hc.cut hi) h.params ht (h.good hα _ h₀).toCode).mpr hn
  rw [← I.neg_eq] at hf
  obtain ⟨p, hp, hf⟩ := hf
  obtain ⟨q, hq, -, -, -, hall⟩ :=
    hm.follow I hi ((h.layers hα).complements h.params) hc h.params ht hs
      (empty_mem _) (ZFSet.empty_subset _) isCountableIn_empty (hg.subset hp) hf
      (h.seeded_propagates hr hc hs ha hα ht hclosed)
  obtain ⟨F, hF, hqF⟩ := exists_generic M K.poset hq
  obtain ⟨n, hn', hh⟩ := hseed F hF
  have J := K.stage _ (c.inside _ hn')
  have hsub := K.ord.isTransitive _ (c.inside _ hn')
  have hG := K.project_generic J hsub hF
  have hfail : J.Seen s (C.neg f (apply x n) (tuples M.carrier X m)
      ((orders K c).layer (tuples M.carrier X m) (apply H α) n))
      (C.project (apply x n) F) t := hall _ hF hqF n hn'
  rw [J.neg_eq, J.seen_opposite hG (cut_pattern K c hs hn') (hc.cut hsub)
    h.params ht (h.good hα n hn').toCode] at hfail
  exact hfail (hclosed _ hn' _ hG ((h.seen_seeded hr hc hs hn' hα ht hG).mpr (.inl hh)))

/-- At the first augmented point, some countable stage covers all tuples. -/
theorem seeded_full (I : C.Iter f i) (hi : i ∈ δ)
    (hc : C.Sound f δ) (hm : Mixing K)
    (hsafe : ∀ j, ∀ hj : j ∈ δ, Safe (K.stage _ hj))
    (hts : ∀ j, ∀ hj : j ∈ δ, TraceStable (K.stage _ hj) X)
    (ha : ∀ n, ∀ hn : n ∈ ZFSet.omega, Answers (K.stage _ (c.inside n hn))
      (K.stage _ (c.inside _ (next_nat hn))))
    (hg : IsGeneric I.poset G) (hl : IsGeneric (C.sys.tail I.mem) L)
    (hj : IsGeneric I.augmented (joint G L))
    (he : ∀ t ∈ tuples M.carrier X m, MeetsSeed K x a (System.total hl) t) :
    ∃ α ∈ aleph1In M.carrier, ∀ t ∈ tuples M.carrier X m,
      Happens ((orders K c).layer (tuples M.carrier X m) (apply H α) ∅) (joint G L) t := by
  have heq := c.first
  subst i
  have hs := pattern_of_generic (C := C) hl
  obtain ⟨α, hα, hstop⟩ := h.stop_at ((hsafe _ hi).prepared.fixed hl) hs
    (System.total_mem hl) hsafe hts (h.seeded_persists hr hc hs)
  refine ⟨α, hα, fun t ht ↦ ?_⟩
  have h₀ : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  exact (I.seen_generic hl hj (trans h.params ht) (h.good hα _ h₀).toCode).mp
    (h.seeded_complete hr I (K.ord.isTransitive _ hi) hc hm hs hα ht ha
      ((h.closed_iff hc hs hα ht).mpr (hstop _ ht)) (he t ht) hg)

end Regular

end TopologyByExample.Forcing.CaptureProjection
