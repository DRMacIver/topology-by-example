/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Seeded

/-!
# Pointwise persistence for projection recurrences

Once an approximation is closed at a tuple along a fixed assignment,
all subsequent approximations are bounded by it there. Monotonicity
is needed only at that tuple.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection.Regular

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRecurrence CaptureRank CaptureStart

variable {M : CTM.{u}} {C : Plan M.carrier true} {G : Set ZFSet.{u}}
  {i δ f X m n H x s α β t : ZFSet.{u}} {K : C.Iter f δ} {c : Cuts M.carrier i δ x}
  {R : Step M.carrier} {a : ZFSet.{u} → ZFSet.{u}}
  (h : Regular (orders K c) X m R H) (hr : Seeded K c (tuples M.carrier X m) R a)
include h hr

/-- Monotonicity at a fixed tuple and assignment. -/
theorem seeded_mono (hc : C.Sound f δ) (hs : C.Pattern i s)
    (hα : α ∈ aleph1In M.carrier) (hβ : β ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m)
    (hl : ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G, IsGeneric (K.stage _ (c.inside n hn)).poset G →
      (K.stage _ (c.inside n hn)).Seen s
        ((orders K c).layer (tuples M.carrier X m) (apply H α) n) G t →
      (K.stage _ (c.inside n hn)).Seen s
        ((orders K c).layer (tuples M.carrier X m) (apply H β) n) G t)
    (hn : n ∈ ZFSet.omega) (hg : IsGeneric (K.stage _ (c.inside n hn)).poset G) :
    (K.stage _ (c.inside n hn)).Seen s (R.out (apply H α) n) G t →
    (K.stage _ (c.inside n hn)).Seen s (R.out (apply H β) n) G t := by
  rw [h.seen_seeded hr hc hs hn hα ht hg, h.seen_seeded hr hc hs hn hβ ht hg]
  exact fun w ↦ w.imp_right fun q ↦ q.of_seen (cut_pattern K c hs (next_nat hn))
    (hc.cut (K.ord.isTransitive _ (c.inside _ (next_nat hn)))) (trans h.params ht)
    (h.good hβ _ (next_nat hn)).toCode (hl _ (next_nat hn))

/-- A closed layer contains every approximation at that tuple. -/
theorem seeded_bound (hc : C.Sound f δ) (hs : C.Pattern i s) (hα : α ∈ aleph1In M.carrier)
    (ht : t ∈ tuples M.carrier X m) (hclosed : ClosedAt K c X m R H s α t)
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
    exact hclosed _ hn _ hg (h.seeded_mono hr hc hs hγ' hα ht (ih _ hγ hγ') hn hg ho)

/-- If a tuple changes, it changed at every earlier stage at some cut. -/
theorem seeded_persists (hc : C.Sound f δ) (hs : C.Pattern i s) :
    Persistent M.carrier X m (ActiveAt K c X m R H s) := by
  intro β hβ α hα t ht hch
  by_contra hn
  have hα' := smaller hβ hα
  have hclosed := (h.closed_iff hc hs hα' ht).mpr hn
  refine (h.closed_iff hc hs hβ ht).mp ?_ hch
  intro n hn G hg ho
  exact (h.seen_layer hc hs hn hβ ht hg).mpr ⟨_, hα,
    h.seeded_mono hr hc hs hβ hα' ht (h.seeded_bound hr hc hs hα' ht hclosed hβ) hn hg ho⟩

end TopologyByExample.Forcing.CaptureProjection.Regular
