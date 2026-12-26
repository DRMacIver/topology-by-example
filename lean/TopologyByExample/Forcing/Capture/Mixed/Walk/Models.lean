/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Walk.Orders

/-!
# Models at the supremum and at the endpoint

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

open CaptureNoNew

open CaptureFlow

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {Λ : Layout M}

namespace Walk

variable (w : Walk Λ X)

/-- Conditions in this model seen from the endpoint. -/
abbrev seen (K : ZFSet.{u}) := w.Q.P ∩ Λ.view w.hg K

/-- Earlier generic at a rung. -/
theorem local_gen (n : ℕ) : IsGeneric (Λ.hor (w.rung n)) (part (Λ.hor (w.rung n)) w.G) :=
  (Λ.cut (w.rung n) w.hi (w.large n)).generic w.hg

/-- The tower at a rung, lifted just to that rung. -/
abbrev localTail (n : ℕ) :=
  family (Λ.hor (w.rung n)) (part (Λ.hor (w.rung n)) w.G) (w.s.tail n)

/-- A collection of models lifted to the endpoint. -/
abbrev lifted (T : ZFSet.{u}) := family (Λ.hor w.hi) w.G T

/-- The foremost model at a rung read from the endpoint. -/
abbrev front (n : ℕ) := Λ.view w.hg (w.s.ν n)

/-- Each member of the tower lifts to a model containing the final order. -/
theorem knows (hk : K ∈ w.T) : Knows w.Q w.θ (Λ.view w.hg K) :=
  w.history.guide.knows_here w.hg (w.s.chain.model _ hk) (w.params _ hk).1 (w.params _ hk).2

/-- An old order is also available when its index belongs to the model. -/
theorem knows_old (hk : K ∈ w.T) (ha : w.s.η n ∈ K) :
    Knows (w.far n) w.θ (Λ.view w.hg K) :=
  w.history.guide.knows_old w.hg (w.s.chain.model _ hk) (w.params _ hk).1
    (w.params _ hk).2 (w.rung n) ha (w.large n)

/-- Model conditions come from the supremum, even if the endpoint
is later. -/
theorem visible (hk : K ∈ w.T) :
    w.seen K = w.P.P ∩ Λ.view w.here K := by
  have h := w.history.guide
  by_cases hv : Short w.full.carrier w.i
  · have hs := (short_iff (h.ccc w.hi) w.hg (trans Λ.mem w.hi) w.s.ord).mp hv
    have he : w.endCut = w.i := by
      have hi := short_sup (w.s.chain.model _ hk) (w.params _ hk).2 w.s.ord hs
      have hu : w.i ⊆ w.endCut := by
        intro j hj
        rw [← hi] at hj
        obtain ⟨a, ha, hj⟩ := ZFSet.mem_sUnion.mp hj
        exact w.s.ordinal.mem_trans hj (w.s.bound hk ha)
      exact ZFSet.ext fun _ ↦ ⟨fun h ↦ w.s.le h, fun h ↦ hu h⟩
    have eq (j) (hj : j ∈ Λ.δ) (hs : j ⊆ w.i) (he : j = w.i) :
        w.seen K = (Λ.order ((Λ.cut hj w.hi hs).generic w.hg)).P ∩
          Λ.view ((Λ.cut hj w.hi hs).generic w.hg) K := by
      subst j
      have hw := Λ.old_eq w.hg w.hi hs
      rw [old_here] at hw
      change (Λ.order w.hg).P ∩ genericSubmodel _ _ _ =
        (later (Λ.order _) ((Λ.cut w.hi w.hi hs).extension w.G)
          (W := w.full.carrier)).P ∩ genericSubmodel _ _ (part _ w.G)
      rw [← hw, part_self w.hg.toIsFilter]
    exact eq _ w.index w.s.le he
  exact h.prefix w.hg w.s.limit hv (w.s.chain.model _ hk) (w.params _ hk).1
    (w.params _ hk).2 w.index w.s.le (w.s.bound hk)

/-- The same models give identical master conditions at each rung. -/
theorem same_master (n : ℕ) :
    masters (w.far n) (w.localTail n) = masters (w.far n) (w.lifted (w.s.tail n)) := by
  refine same_masters fun K hK ↦ ?_
  have hk := (ZFSet.mem_sep.mp hK).1
  exact (w.history.transfer _ w.hg _ (w.rung n) (w.large n) _ _
    (w.s.chain.model _ hk) (w.params _ hk).1 (w.params _ hk).2 (w.s.inside hK)).2.2

/-- A condition of the head model belongs to every model in the tail. -/
theorem common (hx : x ∈ w.front n) : ∀ K ∈ w.lifted (w.s.tail n), x ∈ K := by
  intro K hk
  obtain ⟨N, hn, rfl⟩ := (lifts_family _ _ _ _).mp hk
  obtain ⟨hn', rfl | h⟩ := ZFSet.mem_sep.mp hn
  · exact hx
  exact view_mono _ w.hg.one_mem (w.s.chain.subset (w.s.member _) hn' h) hx

end Walk

end TopologyByExample.Forcing.CaptureMixed
