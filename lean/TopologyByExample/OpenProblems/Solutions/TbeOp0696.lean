/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.Solutions.TbeOp0696.Cover

/-!
# The fixed-point property for both hyperspaces of a dendroid

R. Cauty, *Sur l'approximation interne des dendroïdes par des arbres* (preprint, 2007),
p. 1, Corollary 1, states both conclusions as applications of the approximation
theorem (Theorem 1). See also R. Mańka, *Results and Problems in Fixed Point
Theory for Tree-Like Continua*, Topology Proceedings 39 (2012), 113–130,
Corollary 3.7 on p. 120.

We use the small retractions proved for TBE-OP-0058 and TBE-OP-0718. On a finite
arc hull, small paths and unions over connected parameter spaces yield the
controlled fillings needed to apply Brouwer's theorem. Pushing compact sets
forward along the small retractions then gives approximate fixed points on
the original hyperspace. Compactness gives a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric TopologicalSpace
open TopologyByExample.OpenProblems.ContinuaAndDimension

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0696

open TbeOp0508 TbeOp0718 Family

/-- Taking direct images under small tree retractions gives approximate fixed
points in either hyperspace of the dendroid. -/
theorem dendroid {X : Type} [MetricSpace X] {P : Prop} (hX : IsDendroid X) :
    HasFixedPointProperty (Family X P) := by
  have : CompactSpace X := hX.1.1.2.1
  have : CompactSpace (Family X P) := Family.compact
  intro f hf
  apply fixedPoint_of_approx hf
  intro ε hε
  obtain ⟨T, _, hd⟩ := exists_tree hX (finite_empty : (∅ : Set X).Finite) hε
  let r (x : X) : T.carrier := ⟨T.map x, T.mem x⟩
  have hr : Continuous r := T.map.continuous.subtype_mk _
  let i : T.carrier → X := Subtype.val
  have hi : Continuous i := continuous_subtypeVal
  obtain ⟨A, hA⟩ := tree hX T (push r hr ∘ f ∘ push i hi)
    ((continuous_push hr).comp (hf.comp (continuous_push hi)))
  let B := push i hi A
  have heq : pts B = T.map '' pts (f B) := by
    have he : pts A = r '' pts (f B) := congrArg pts hA.symm
    change i '' pts A = _
    rw [he, image_image]
  refine ⟨B, ?_⟩
  change hausdorffDist (pts B) (pts (f B)) ≤ ε
  rw [heq]
  refine hausdorffDist_le_of_mem_dist hε.le ?_ ?_
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨x, hx, (dist_comm _ _).le.trans (hd x).le⟩
  · exact fun x hx ↦ ⟨_, mem_image_of_mem _ hx, (hd x).le⟩

/-- The hyperspace of subcontinua of a dendroid has the fixed-point property. -/
theorem subcontinua : DendroidSubcontinuaHyperspaceFPP := by
  intro X _ hX
  have : MetrizableSpace X := hX.1.2
  let : MetricSpace X := metrizableSpaceMetric X
  have : CompactSpace X := hX.1.1.2.1
  exact fixedPoint_of_homeomorph (Family.connected X) (dendroid hX)

/-- The full Vietoris hyperspace of a dendroid has the fixed-point property. -/
theorem full : DendroidVietorisHyperspaceFPP := by
  intro X _ hX
  have : MetrizableSpace X := hX.1.2
  let : MetricSpace X := metrizableSpaceMetric X
  have : CompactSpace X := hX.1.1.2.1
  exact fixedPoint_of_homeomorph (Family.all X) (dendroid hX)

end TopologyByExample.OpenProblems.Solutions.TbeOp0696
