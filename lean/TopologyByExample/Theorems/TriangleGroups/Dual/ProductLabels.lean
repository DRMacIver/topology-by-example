/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.FiniteOrbits
public import TopologyByExample.Theorems.TriangleGroups.Dual.Action
public import TopologyByExample.Theorems.TriangleGroups.Dual.Labels

/-!
# Finite labels for the nine bidegrees of a product of surfaces

An independent pair of finite-index subgroups acts on each bidegree.
Keep the two orbit indices and the bidegree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual.Product

variable {t u : Signature} (K : Subgroup t.D) (J : Subgroup u.D) [K.FiniteIndex] [J.FiniteIndex]

/-- Vertex orbits. -/
def labels₀ : Labels (fun g : K ↦ tr₀ g.val) :=
  letI := act₀ K
  haveI := finite₀ K
  Labels.ofAction K (Vertex t)

/-- Edge orbits. -/
def labels₁ : Labels (fun g : K ↦ tr₁ g.val) :=
  letI := act₁ K
  haveI := finite₁ K
  Labels.ofAction K (Edge t)

/-- Chamber orbits. -/
def labels₂ : Labels (fun g : K ↦ tr₂ g.val) :=
  letI := act₂ K
  haveI := finite₂ K
  Labels.ofAction K t.W

/-- In each total degree take the disjoint union of the bidegree labels. -/
def productLabels : ∀ n, Labels (fun g : K × J ↦ move g.1.val g.2.val n)
  | 0 => (labels₀ K).pair (labels₀ J)
  | 1 => ((labels₁ K).pair (labels₀ J)).sum ((labels₀ K).pair (labels₁ J))
  | 2 => ((labels₂ K).pair (labels₀ J)).sum
    (((labels₁ K).pair (labels₁ J)).sum ((labels₀ K).pair (labels₂ J)))
  | 3 => ((labels₂ K).pair (labels₁ J)).sum ((labels₁ K).pair (labels₂ J))
  | 4 => (labels₂ K).pair (labels₂ J)
  | _ + 5 => {
    I := Empty
    π := id
    rep := id
    section_eq := fun _ ↦ rfl
    eq := fun x ↦ Empty.elim x }

theorem trace_eq (F₀ : Module.End ℤ (Ch (Vertex t))) (F₁ : Module.End ℤ (Ch (Edge t)))
    (F₂ : Module.End ℤ (Ch t.W)) :
    surfaceTrace K F₀ F₁ F₂ =
      (labels₀ K).trace F₀ - (labels₁ K).trace F₁ + (labels₂ K).trace F₂ := rfl

end TopologyByExample.TriangleGroups.Dual.Product
