/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Products
public import TopologyByExample.Forcing.Capture.Mixed.Single.Decisions
public import TopologyByExample.Forcing.Capture.Mixed.Tails.Test
public import TopologyByExample.Forcing.Capture.Mixed.Walk.Models

/-!
# Countably many tasks for the product with the patterns

Let `K` be a model in the tower of a walk with endpoint `i`. We look for conditions of the vertical
order at `i` which are master conditions over `K` for the product of this order with the pattern
order (`Walk.joint`).

* `Walk.traces`: the traces on `K` of the dense subsets of the product in `K` form a countable
  family in the universe at the supremum of the cuts.
* `Walk.decide`: so do suitable patterns which decide the trace of the pattern filter on `K`.
* `Walk.Duties`, `Walk.duties`: one sequence in this universe lists all pairs of such a trace and
  such a pattern. Each pair is a task.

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

open CaptureMarks (Quiet Master product_relation_mem)
open CapturePatterns (prod_compat)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {Λ : Layout M}
  {U : ForcingPoset V}

/-- Enumerating a nonempty countable family internally. -/
theorem serial (ha : A ∈ V) (hc : IsCountableIn V A) (hx : x ∈ A) :
    ∃ η, Series V η ∧ (∀ n, η n ∈ A) ∧ ∀ x ∈ A, ∃ n, η n = x := by
  have hd : Definable3 V fun w _ y ↦ y = w := by zfdef
  obtain ⟨F, hf, η, v, he, hv, -, hs, hh⟩ :=
    NoNewReals.exists_graph_run ha hx ha hc hx hd fun _ hw _ _ ↦ ⟨_, hw, rfl⟩
  refine ⟨_, ⟨_, hf, he⟩, hv, fun x hx ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hh x hx 0
  exact ⟨_, (hs n).trans hn⟩

namespace Walk

variable (w : Walk Λ X)

/-- The product used at the endpoint. -/
abbrev joint := prodPoset w.Q (Λ.patternsAt w.hg)

/-- Pattern parameters in the ground model. -/
theorem pattern (hk : K ∈ w.T) :
    (Λ.pat w.hi).P ∈ K ∧ (Λ.pat w.hi).le ∈ K ∧ (Λ.pat w.hi).one ∈ K :=
  w.history.guide.pattern (w.s.chain.model K hk) (w.params _ hk).1 w.hi (w.params _ hk).2

/-- Pattern parameters in the endpoint model. -/
theorem pattern_view (hk : K ∈ w.T) :
    (Λ.patternsAt w.hg).P ∈ Λ.view w.hg K ∧ (Λ.patternsAt w.hg).le ∈ Λ.view w.hg K := by
  have h := w.history.guide.sub w.hg (w.s.chain.model K hk) (w.params _ hk).1 (w.params _ hk).2
  exact ⟨h (w.pattern hk).1, h (w.pattern hk).2.1⟩

/-- The traces of all dense product sets form a countable family
in the universe where we build the thread. -/
theorem traces (hk : K ∈ w.T) : Traced w.world.carrier w.joint (Λ.view w.hg K) := by
  obtain ⟨hp, hl, -⟩ := w.pattern hk
  have h := w.knows hk
  have ht : (Λ.hor w.index).one ∈ K := by
    rw [Λ.top, ← Λ.top w.hi]
    exact (w.supports hk).knows.top
  exact (w.supports hk).product w.hg ht (Λ.pat w.hi) hp hl w.P h.points h.order w.cut
    (w.visible hk)

/-- A countable family deciding the model trace of the pattern generic. -/
theorem decide (hk : K ∈ w.T) :
    ∃ A ∈ w.world.carrier, A ⊆ (Λ.patternsAt w.hg).P ∧ IsCountableIn w.world.carrier A ∧
      (∀ p ∈ A, Decides (Λ.patternsAt w.hg) (Λ.view w.hg K) p) ∧
        ∀ v ∈ (Λ.patternsAt w.hg).P, ∃ p ∈ A, (Λ.patternsAt w.hg).Compat v p := by
  have h := w.history.guide
  have hm := w.s.chain.model K hk
  obtain ⟨A, ha, hs, hc, hh, hv⟩ := decisions (h.ccc_before w.hi) (h.quiet_before w.hi)
    hm.elem.1 hm.elem.2.1
  refine ⟨_, w.ground ha, hs, count_later w.ground hc, ?_, hv⟩
  intro p hp t ht ht'
  have hu := (w.supports hk).knows.old (h.ccc w.hi) w.hg (w.pattern hk).1 ht ht'
  exact hh p hp t hu ht'

/-- A task consists of a dense trace and a deciding condition. -/
structure Duties (K : ZFSet.{u}) (η : ℕ → ZFSet.{u}) : Prop where
  list : Series w.world.carrier η
  each : ∀ n, ∃ D ∈ Λ.view w.hg K, D ⊆ w.joint.P ∧ w.joint.IsDense D ∧
    ∃ t ∈ (Λ.patternsAt w.hg).P, Decides (Λ.patternsAt w.hg) (Λ.view w.hg K) t ∧
      η n = ZFSet.pair (D ∩ Λ.view w.hg K) t
  covers : ∀ D ∈ Λ.view w.hg K, D ⊆ w.joint.P → w.joint.IsDense D →
    ∀ v ∈ (Λ.patternsAt w.hg).P, ∃ n t, (Λ.patternsAt w.hg).Compat v t ∧
      Decides (Λ.patternsAt w.hg) (Λ.view w.hg K) t ∧ η n = ZFSet.pair (D ∩ Λ.view w.hg K) t

/-- Both lists can be combined and enumerated at the supremum. -/
theorem duties (hk : K ∈ w.T) : ∃ η, w.Duties K η := by
  obtain ⟨Z, hz, hc, he⟩ := w.traces hk
  obtain ⟨A, ha, hs, hc', hh, hv⟩ := w.decide hk
  have h := w.knows hk
  have hp : w.joint.P ∈ Λ.view w.hg K := model_prod_mem h.toModel h.points (w.pattern_view hk).1
  have hd : w.joint.IsDense w.joint.P := fun _ h ↦ ⟨_, h, .refl h⟩
  have hx := (he _).mpr ⟨_, hp, fun _ h ↦ h, hd, rfl⟩
  obtain ⟨t, ht, -⟩ := hv _ (Λ.patternsAt w.hg).one_mem_P
  obtain ⟨η, hη, hm, hη'⟩ := serial (prod_mem hz ha) (isCountableIn_prod hz ha hc hc')
    (ZFSet.pair_mem_prod.mpr ⟨hx, ht⟩)
  refine ⟨_, hη, fun n ↦ ?_, fun D hD hs hd v hv' ↦ ?_⟩
  · obtain ⟨z, hZ, t, ht, hn⟩ := ZFSet.mem_prod.mp (hm n)
    obtain ⟨D, hD, hsub, hd, rfl⟩ := (he _).mp hZ
    exact ⟨_, hD, hsub, hd, _, hs ht, hh _ ht, hn⟩
  obtain ⟨t, ht, ht'⟩ := hv v hv'
  obtain ⟨n, hn⟩ := hη' _ (ZFSet.pair_mem_prod.mpr ⟨(he _).mpr ⟨_, hD, hs, hd, rfl⟩, ht⟩)
  exact ⟨_, _, ht', hh _ ht, hn⟩

end Walk

end TopologyByExample.Forcing.CaptureMixed
