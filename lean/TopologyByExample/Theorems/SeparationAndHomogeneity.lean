/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
/-!
# Dowker spaces and homogeneity

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems

universe u

/-- A topological space `X` is a *Dowker space* if it is normal and `T₁`, yet fails to be
countably paracompact (equivalently, `X × I` is not normal). -/
def IsDowkerSpace (X : Type u) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧ ¬ CountablyParacompactSpace X

/-- A topological space `X` is *homogeneous* if for all `x, y : X` there exists a
self-homeomorphism sending `x` to `y`. -/
def IsHomogeneousSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x y : X, ∃ h : X ≃ₜ X, h x = y

end TopologyByExample.OpenProblems
