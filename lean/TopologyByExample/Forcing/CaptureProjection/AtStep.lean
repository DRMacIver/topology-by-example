/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureProjection.SeenChanges
public import TopologyByExample.Forcing.CaptureProjection.Step

/-!
# The projection recurrence at a fixed assignment

The output either comes from one of the original events or from the
next cut. The second alternative is monotone for implications at all
prefix generics along this assignment. Consequently an unchanged tuple
can never change again.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection.Regular

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRecurrence CaptureRank CaptureStart

variable {M : CTM.{u}} {C : Plan M.carrier true} {G : Set ZFSet.{u}}
  {i δ f X m n H x s α β t D : ZFSet.{u}} {K : C.Iter f δ} {c : Cuts M.carrier i δ x}
  {hT : tuples M.carrier X m ∈ M.carrier} {hD : D ∈ M.carrier}
  (h : Regular (orders K c) X m (step K c hT hD) H)
include h

/-- Read the output as immediate witnesses or a witness for the next layer. -/
theorem seen_out (hc : C.Sound f δ) (hs : C.Pattern i s)
    (hn : n ∈ ZFSet.omega) (hα : α ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m)
    (hg : IsGeneric (K.stage _ (c.inside n hn)).poset G) :
    (K.stage _ (c.inside n hn)).Seen s ((step K c hT hD).out (apply H α) n) G t ↔
      (∃ F ∈ D, K.Witness (apply x n) G s
        (plain K.poset (C.sys.tail K.mem) (tuples M.carrier X m) F) t) ∨
      (K.stage _ (c.inside _ (next_nat hn))).Witness (apply x n) G s
        ((orders K c).layer (tuples M.carrier X m) (apply H α) (insert n n)) t := by
  have I := K.stage _ (c.inside n hn)
  have J := K.stage _ (c.inside _ (next_nat hn))
  have hp := cut_pattern K c hs hn
  have hi := K.ord.isTransitive _ (c.inside n hn)
  have hc' := hc.cut hi
  have ht' := trans hT ht
  rw [I.seen_joint hg hp hc' ht' (h.output hα hn).toCode, happens_step]
  refine or_congr (exists_congr fun F ↦ and_congr_right fun hF ↦ ?_) ?_
  · have he := plain_mem K.poset (C.sys.tail K.mem) hT _ (trans hD hF)
    exact (I.seen_joint hg hp hc' ht' (I.rho_code K hT he)).symm.trans
      (I.seen_rho K hi hg hp hc' hT ht he)
  have he := (h.good hα _ (next_nat hn)).mem
  exact (I.seen_joint hg hp hc' ht' (I.rho_code J hT he)).symm.trans
    (I.seen_rho J (c.step n hn) hg hp hc' hT ht he)

/-- The operator is monotone at a tuple, tested only at this assignment. -/
theorem out_mono (hc : C.Sound f δ) (hs : C.Pattern i s)
    (hα : α ∈ aleph1In M.carrier) (hβ : β ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m)
    (hl : ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G, IsGeneric (K.stage _ (c.inside n hn)).poset G →
      (K.stage _ (c.inside n hn)).Seen s
        ((orders K c).layer (tuples M.carrier X m) (apply H α) n) G t →
      (K.stage _ (c.inside n hn)).Seen s
        ((orders K c).layer (tuples M.carrier X m) (apply H β) n) G t)
    (hn : n ∈ ZFSet.omega) (hg : IsGeneric (K.stage _ (c.inside n hn)).poset G) :
    (K.stage _ (c.inside n hn)).Seen s ((step K c hT hD).out (apply H α) n) G t →
    (K.stage _ (c.inside n hn)).Seen s ((step K c hT hD).out (apply H β) n) G t := by
  rw [h.seen_out hc hs hn hα ht hg, h.seen_out hc hs hn hβ ht hg]
  exact fun w ↦ w.imp_right fun q ↦ q.of_seen (cut_pattern K c hs (next_nat hn))
    (hc.cut (K.ord.isTransitive _ (c.inside _ (next_nat hn)))) (trans hT ht)
    (h.good hβ _ (next_nat hn)).toCode (hl _ (next_nat hn))

/-- An unchanged layer contains every approximation at that tuple. -/
theorem bounded_at (hc : C.Sound f δ) (hs : C.Pattern i s) (hα : α ∈ aleph1In M.carrier)
    (ht : t ∈ tuples M.carrier X m) (hclosed : ClosedAt K c X m (step K c hT hD) H s α t)
    (hβ : β ∈ aleph1In M.carrier) :
    ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G, IsGeneric (K.stage _ (c.inside n hn)).poset G →
      (K.stage _ (c.inside n hn)).Seen s
        ((orders K c).layer (tuples M.carrier X m) (apply H β) n) G t →
      (K.stage _ (c.inside n hn)).Seen s
        ((orders K c).layer (tuples M.carrier X m) (apply H α) n) G t := by
  revert hβ
  induction β using ZFSet.inductionOn with
  | h β ih =>
    intro hβ n hn G hg hseen
    obtain ⟨γ, hγ, ho⟩ := (h.seen_layer hc hs hn hβ ht hg).mp hseen
    have hγ' := smaller hβ hγ
    exact hclosed _ hn _ hg (h.out_mono hc hs hγ' hα ht (ih _ hγ hγ') hn hg ho)

/-- If a tuple changes, it changed at every earlier stage at some cut. -/
theorem persists (hc : C.Sound f δ) (hs : C.Pattern i s) :
    Persistent M.carrier X m (ActiveAt K c X m (step K c hT hD) H s) := by
  intro β hβ α hα t ht hch
  by_contra hn
  have hα' := smaller hβ hα
  have hclosed := (h.closed_iff hc hs hα' ht).mpr hn
  refine (h.closed_iff hc hs hβ ht).mp ?_ hch
  intro n hn G hg ho
  exact (h.seen_layer hc hs hn hβ ht hg).mpr ⟨_, hα,
    h.out_mono hc hs hβ hα' ht (h.bounded_at hc hs hα' ht hclosed hβ) hn hg ho⟩

end TopologyByExample.Forcing.CaptureProjection.Regular
