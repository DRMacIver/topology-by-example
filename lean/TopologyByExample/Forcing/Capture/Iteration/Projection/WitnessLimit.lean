/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.AtStep
public import TopologyByExample.Forcing.Capture.Iteration.Projection.FailureThread
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Later

/-!
# Matching witnesses at a limit

For a single assignment the approximation always implies the desired
projection. Conversely, after stabilization a counterexample produces
a thread of failures. A condition matching the assignment and forcing
the union can be combined with one realizing the thread. Some member
of the union must then hold and has a matching witness at a later cut,
contradicting that failure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection.Regular

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier true} {G : Set ZFSet.{u}}
  {i δ f X m H x s α t D U : ZFSet.{u}} {K : C.Iter f δ} {c : Cuts M.carrier i δ x}
  {hT : tuples M.carrier X m ∈ M.carrier} {hD : D ∈ M.carrier}
  (h : Regular (orders K c) X m (step K c hT hD) H)
include h

/-- Every positive answer in a layer gives a matching witness for the union. -/
theorem sound_at (hc : C.Sound f δ) (hm : Mixing K) (hs : C.Pattern i s)
    (he : ∀ F ∈ D, Code K.poset (tuples M.carrier X m) F) (ht : t ∈ tuples M.carrier X m)
    (hα : α ∈ aleph1In M.carrier) :
    ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ L, IsGeneric (K.stage _ (c.inside n hn)).poset L →
    (K.stage _ (c.inside n hn)).Seen s
      ((orders K c).layer (tuples M.carrier X m) (apply H α) n) L t →
    K.Witness (apply x n) L s
      (plain K.poset (C.sys.tail K.mem) (tuples M.carrier X m) (ZFSet.sUnion D)) t := by
  have hu := Code.union hD he
  have hU := plain_code (C.sys.tail K.mem) hT hu
  revert hα
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα n hn L hl hseen
    obtain ⟨β, hβ, ho⟩ := (h.seen_layer hc hs hn hα ht hl).mp hseen
    have hβ' := smaller hα hβ
    rcases (h.seen_out hc hs hn hβ' ht hl).mp ho with ⟨F, hF, hw⟩ | hw
    · refine hw.imp (trans hT ht) (plain_code _ hT (he _ hF)) hU ?_
      intro A hA
      obtain ⟨_, _, _, hh, rfl⟩ := Product.exists_eq_joint hA
      rw [happens_plain (he _ hF) hh, happens_plain hu hh]
      exact fun hf ↦ happens_union.mpr ⟨_, hF, hf⟩
    have I := K.stage _ (c.inside n hn)
    have J := K.stage _ (c.inside _ (next_nat hn))
    have hj := K.ord.isTransitive _ (c.inside _ (next_nat hn))
    have hp := cut_pattern K c hs (next_nat hn)
    refine (hm.witness_compose I J (c.step _ hn) hj hc hT ht hU (cut_pattern K c hs hn)).mp ?_
    refine hw.of_seen hp (hc.cut hj) (trans hT ht) (J.rho_code K hT hU.mem) ?_
    intro A hA ha
    exact (J.seen_rho K hj hA hp (hc.cut hj) hT ht hU.mem).mpr
      (ih _ hβ hβ' _ (next_nat hn) _ hA ha)

/-- A closed layer gives all matching witnesses at the first cut. -/
theorem complete_at (I : C.Iter f i) (hi : i ⊆ δ)
    (hc : C.Sound f δ) (hm : Mixing K) (hs : C.Pattern i s)
    (he : ∀ F ∈ D, Code K.poset (tuples M.carrier X m) F) (ht : t ∈ tuples M.carrier X m)
    (hα : α ∈ aleph1In M.carrier)
    (ha : ∀ n, ∀ hn : n ∈ ZFSet.omega, Answers (K.stage _ (c.inside n hn))
      (K.stage _ (c.inside _ (next_nat hn))))
    (hclosed : ClosedAt K c X m (step K c hT hD) H s α t)
    (hu : ∀ k ∈ U, ∃ n ∈ ZFSet.omega, k ∈ apply x n)
    (hsup : ∀ F ∈ D, Depends K (tuples M.carrier X m) F U)
    (hg : IsGeneric I.poset G)
    (hw : K.Witness i G s
      (plain K.poset (C.sys.tail K.mem) (tuples M.carrier X m) (ZFSet.sUnion D)) t) :
    I.Seen s ((orders K c).layer (tuples M.carrier X m) (apply H α) ∅) G t := by
  have heq := c.first
  subst i
  by_contra hn
  have h₀ : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  have hf := (I.seen_opposite hg hs (hc.cut hi) hT ht (h.good hα _ h₀).toCode).mpr hn
  rw [← I.neg_eq] at hf
  obtain ⟨r, hr, hf⟩ := hf
  obtain ⟨q, hq, heq, hmatch, -, hall⟩ :=
    hm.follow I hi ((h.layers hα).complements hT) hc hT ht hs
      (empty_mem _) (ZFSet.empty_subset _) isCountableIn_empty (hg.subset hr) hf
      (h.propagates hc hs ha hα ht hclosed)
  obtain ⟨p, hp, hpg, hmatch', hforce⟩ := hw
  have htail : ∅ ∈ (C.sys.tail K.mem).P := (C.sys.tail K.mem).one_mem_P
  have hE := Code.union hD he
  have hf := ((plain_reads _ hE).support htail hs.fn (ZFSet.empty_subset _) hp ht).mp hforce
  obtain ⟨u, hup, huq, -⟩ := K.meet_generic I hi hg (K.mem_iff.mp hp) (K.mem_iff.mp hq)
    hpg (heq.symm ▸ hr) (hmatch'.agree hmatch hs.fn)
  obtain ⟨L, hL, hul⟩ := exists_generic M K.poset hup.mem_left
  obtain ⟨F, hF, hits⟩ := happens_union.mp (hf.truth hE.mem (trans hT ht) hL
    (hL.upward hul hp hup))
  obtain ⟨n, hN, hwu⟩ := later c hs hu (hsup _ hF) ht hL (he _ hF) hits
  have J := K.stage _ (c.inside _ hN)
  have hsub := K.ord.isTransitive _ (c.inside _ hN)
  have hG := K.project_generic J hsub hL
  have hfail : J.Seen s (C.neg f (apply x n) (tuples M.carrier X m)
      ((orders K c).layer (tuples M.carrier X m) (apply H α) n))
      (C.project (apply x n) L) t := hall _ hL (hL.upward hul hq huq) n hN
  rw [J.neg_eq, J.seen_opposite hG (cut_pattern K c hs hN) (hc.cut hsub)
    hT ht (h.good hα n hN).toCode] at hfail
  exact hfail (hclosed _ hN _ hG ((h.seen_out hc hs hN hα ht hG).mpr (.inl ⟨_, hF, hwu⟩)))

end TopologyByExample.Forcing.CaptureProjection.Regular
