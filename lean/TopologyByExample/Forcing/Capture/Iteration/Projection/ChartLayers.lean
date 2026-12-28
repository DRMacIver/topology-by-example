/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.ChartUnions
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Seeded

/-!
# Measurable graphs on the domains of a projection recurrence

At each countable approximation, measurability of a graph follows
from its measurability on the initial domains and the propagation
of measurability to the preceding cut. It suffices for the actual
graphs to be internal at the individual cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection.Regular

open TransitiveModel ForcingPoset CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureRecurrence CaptureFrame

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i δ f X S b m H x α : ZFSet.{u}} {K : C.Iter f δ} {c : Cuts M.carrier i δ x}
  {R : Step M.carrier} {a T : ZFSet.{u} → ZFSet.{u}}

/-- Borel measurability on all countable approximating domains. -/
theorem chart_layers (h : Regular (orders K c) X m R H)
    (hr : Seeded K c (tuples M.carrier X m) R a) (hs : Base M.carrier X S)
    (hb : b ∈ M.carrier)
    (v : ∀ n, ∀ hn : n ∈ ZFSet.omega, ZFSet.{u} → (K.stage _ (c.inside n hn)).augmented.ElementName
      (T n))
    (hv : ∀ n, ∀ hn : n ∈ ZFSet.omega, VariableFamily S (v n hn))
    (ha : ∀ n, ∀ hn : n ∈ ZFSet.omega, AlongChart X S (tuples M.carrier X m) b (a n) (v n hn))
    (hp : ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ E,
      Borel (K.stage _ (c.inside _ (next_nat hn))).augmented X m E →
      AlongChart X S (tuples M.carrier X m) b E (v _ (next_nat hn)) →
      AlongChart X S (tuples M.carrier X m) b
        (C.rho f (apply x n) (apply x (insert n n)) (tuples M.carrier X m) E) (v n hn))
    (hα : α ∈ aleph1In M.carrier) :
    ∀ n, ∀ hn : n ∈ ZFSet.omega, AlongChart X S (tuples M.carrier X m) b
      ((orders K c).layer (tuples M.carrier X m) (apply H α) n) (v n hn) := by
  revert hα
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα n hn
    have hv' := trans (omega_mem (M := M.carrier)) hn
    have hd : Definable2 M.carrier fun β E ↦ E = R.out (apply H β) n := by
      zfdef [h.def_step]
    refine AlongChart.indexed hs (hv n hn) h.params hb (trans aleph1In_mem hα)
      (isCountableIn_of_mem_aleph1In hα) hd (fun _ hβ ↦ (h.output (smaller hα hβ) hn).toCode)
      ?_ (fun _ _ _ ↦ h.interpret hα hn)
    intro β hβ
    have hβ' := smaller hα hβ
    rw [hr]
    exact (ha _ hn).or (hp _ hn _ (h.good hβ' _ (next_nat hn))
      (ih _ hβ hβ' _ (next_nat hn))) hs

end TopologyByExample.Forcing.CaptureProjection.Regular
