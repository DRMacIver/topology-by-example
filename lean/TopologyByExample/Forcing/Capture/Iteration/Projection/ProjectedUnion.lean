/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.WitnessLimit

/-!
# Projecting a union over a covered sequence of cuts

A Borel approximation need only be exact after fixing the generic
assignment. The ordinal at which it becomes exact is allowed to depend
on that assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection.Regular

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureWide

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i δ f X m H x D U : ZFSet.{u}} {K : C.Iter f δ} {c : Cuts M.carrier i δ x}
  {hT : tuples M.carrier X m ∈ M.carrier} {hD : D ∈ M.carrier}

/-- The projection of the union is Borel at the first cut. -/
theorem projected_union (h : Regular (orders K c) X m (step K c hT hD) H)
    (I : C.Iter f i) (hi : i ∈ δ) (hc : C.Sound f δ) (hm : Mixing K)
    (hsafe : ∀ j, ∀ hj : j ∈ δ, Safe (K.stage _ hj))
    (hts : ∀ j, ∀ hj : j ∈ δ, TraceStable (K.stage _ hj) X)
    (ha : ∀ n, ∀ hn : n ∈ ZFSet.omega, Answers (K.stage _ (c.inside n hn))
      (K.stage _ (c.inside _ (next_nat hn))))
    (he : ∀ F ∈ D, Code K.poset (tuples M.carrier X m) F)
    (hu : ∀ k ∈ U, ∃ n ∈ ZFSet.omega, k ∈ apply x n)
    (hsup : ∀ F ∈ D, Depends K (tuples M.carrier X m) F U) :
    Borel I.augmented X m (projected K i (tuples M.carrier X m) (ZFSet.sUnion D)) := by
  have heq := c.first
  subst i
  have hsub := K.ord.isTransitive _ hi
  have hE := plain_code (C.sys.tail K.mem) hT (Code.union hD he)
  refine Borel.of_happens (I.rho_code K hT hE.mem) h.vertices h.arity ?_
  intro J hj
  obtain ⟨G, L, hg, hl, rfl⟩ := Product.exists_eq_joint hj
  have hs := pattern_of_generic (C := C) hl
  have hw := (hsafe _ hi).prepared.fixed hl
  obtain ⟨α, hα, hstop⟩ :=
    h.stop_at hw hs (System.total_mem hl) hsafe hts (h.persists hc hs)
  have h₀ : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  have hA : Borel I.augmented X m
      ((orders K c).layer (tuples M.carrier X m) (apply H α) ∅) := h.good hα _ h₀
  have hv : M.carrier ⊆ (M.extend _ hj).carrier := subset_genericExtension _ hj.one_mem
  refine (hA.happens h.vertices h.arity hj).of_iff ?_
  intro t ht
  rw [tuples_ext hv h.vertices h.arity] at ht
  rw [projected, I.happens_rho K hsub hg hl ht,
    ← I.seen_generic hl hj (trans hT ht) hA.toCode]
  have hclosed := (h.closed_iff hc hs hα ht).mpr (hstop _ ht)
  exact ⟨h.sound_at hc hm hs he ht hα _ h₀ _ hg,
    h.complete_at I hsub hc hm hs he ht hα ha hclosed hu hsup hg⟩

end TopologyByExample.Forcing.CaptureProjection.Regular
