/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Ground
public import TopologyByExample.Forcing.Cardinals.CountableUnions
public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Internal.InductiveClosure

/-!
# Induction over an internal countably generated closure

Restrict the general induction principle for internal rules to rules
with countable sets of premises. Induction still applies
to external predicates, for example truth in every generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {I X T A B C D E F H K x y z p q r t m α β : ZFSet.{u}}

variable {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A closed subset together with its unrestricted induction principle. -/
structure Hull (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (B : ZFSet.{u}) : Prop where
  /-- The hull belongs to the ground model. -/
  mem : B ∈ V
  /-- The domain. -/
  sub : B ⊆ I
  /-- Closure under the rule. -/
  step : ∀ C ∈ V, C ⊆ B → IsCountableIn V C → ∀ x ∈ I, R C x → x ∈ B
  /-- Induction on the formation of the elements. -/
  ind : ∀ P : ZFSet.{u} → Prop, (∀ C ∈ V, C ⊆ B → IsCountableIn V C →
    (∀ y ∈ C, P y) → ∀ x ∈ I, R C x → P x) → ∀ x ∈ B, P x

/-- The empty set of premises is available for a generator. -/
theorem Hull.base (h : Hull V I R B) (hx : x ∈ I) (hr : R ∅ x) : x ∈ B :=
  h.step _ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty _ hx hr

/-- A rule with one premise may use the singleton of that premise. -/
theorem Hull.one (h : Hull V I R B) (hy : y ∈ B) (hx : x ∈ I) (hr : R {y} x) : x ∈ B :=
  h.step _ (singleton_mem (trans h.mem hy)) (fun _ he ↦ (ZFSet.mem_singleton.mp he).symm ▸ hy)
    (isCountableIn_singleton (trans h.mem hy)) _ hx hr

/-- Construct a hull for any definable rule. -/
theorem hull (hi : I ∈ V) (hr : Definable2 V R) : ∃ B, Hull V I R B := by
  have hd : Definable2 V fun C x ↦ IsCountableIn V C ∧ R C x := by
    zfdef [hr, definable1_isCountableIn]
  obtain ⟨B, h⟩ := inductiveClosure hi hd
  refine ⟨B, h.mem, h.sub, fun C hc hs hn x hx he ↦ h.step C hc hs x hx ⟨hn, he⟩, ?_⟩
  exact fun P hp ↦ h.ind P fun C hc hs ih x hx he ↦ hp C hc hs he.1 ih x hx he.2

end TopologyByExample.Forcing.CaptureEvents
