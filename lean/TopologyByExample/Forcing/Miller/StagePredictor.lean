/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ApproximationStage
public import TopologyByExample.Forcing.Miller.Schedule
public import TopologyByExample.Forcing.Miller.Step

/-!
# Approximating final reals at a single Miller coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace MillerApprox

open TransitiveModel

attribute [local instance] millerTreeIteration

namespace Site

/-- The branch at a single coordinate supplies a predictor. Every real in the
final extension has a sequence of approximations in the earlier model, valid
for all prefix lengths prescribed by functions in that model. -/
theorem predictor (a : Site.{u}) {G H : Set ZFSet.{u}} (hG : IsGeneric a.R G)
    (hH : IsGeneric (millerPoset (a.M.extend _ (a.cut_generic hG)).carrier) H)
    (hact : ∀ p ∈ G, a.α ∈ dom p → val (a.cut G) (apply p a.α) ∈ H) :
    let N := a.M.extend _ (a.cut_generic hG)
    ∃ d ∈ omegaFunsIn (N.extend _ hH).carrier, ∀ x ∈ (a.M.extend _ hG).carrier,
      ∃ A ∈ funsIn N.carrier ZFSet.omega (powersetIn N.carrier ZFSet.omega),
        ∀ b ∈ omegaFunsIn N.carrier, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
          ∀ j ∈ apply b n, (j ∈ x ↔ j ∈ apply A n) :=
  a.stage_predictor hG hH hact fun x hx hn ↦
    a.schedule G hG x hx hn (a.step hx hn)

end Site

end MillerApprox

end TopologyByExample.Forcing
