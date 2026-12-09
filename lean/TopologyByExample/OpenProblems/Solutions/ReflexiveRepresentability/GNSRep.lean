/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ReflexiveRepresentability.GNS
public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# Groups embedded by a positive definite function are reflexively representable

Let `G` be an abelian topological group and `φ` a continuous positive definite function on `G`
whose GNS map `x ↦ gnsVec φ x` is a topological embedding. Then the translation representation
on the GNS Hilbert space is a topological embedding of `G` into the linear isometry group with
the strong operator topology, so `G` is reflexively representable.

## Main results

* `isReflexivelyRep_of_posDefFun`

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function NormedSpace
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.ReflexiveRepresentability

variable {G : Type} [AddCommGroup G] (φ : PosDefFun G)

/-- The GNS representation, as a map to the surjective linear isometries. -/
noncomputable def gnsLinIsoOp (g : Multiplicative G) : LinIsoOp (GNSSpace φ) :=
  ⟨gnsRep φ g.toAdd, fun x y => map_add _ x y, fun c x => map_smul _ c x,
    ⟨fun x y hxy => by
      have := congrArg (gnsRep φ (-g.toAdd)) hxy
      simpa [← gnsRep_add_apply, gnsRep_zero_apply] using this,
    fun x => ⟨gnsRep φ (-g.toAdd) x, by rw [← gnsRep_add_apply, add_neg_cancel,
      gnsRep_zero_apply]⟩⟩,
    norm_gnsRep_apply φ _⟩

/-- A group whose topology is induced by the GNS map of a continuous positive definite function
is reflexively representable. -/
theorem isReflexivelyRep_of_posDefFun [TopologicalSpace G] [IsTopologicalAddGroup G] [T0Space G]
    (hφ : Continuous φ.toFun) (hind : IsInducing (gnsVec φ)) :
    IsReflexivelyRep (Multiplicative G) := by
  have hcont : Continuous (gnsLinIsoOp φ) := by
    refine Continuous.subtype_mk (continuous_pi fun v => ?_) _
    exact (continuous_gnsRep_apply φ hφ v).comp continuous_toAdd
  have hcomp : (fun g : Multiplicative G => gnsVec φ g.toAdd) =
      (fun T : LinIsoOp (GNSSpace φ) => T.val (gnsVec φ 0)) ∘ gnsLinIsoOp φ := by
    ext g
    simp [gnsLinIsoOp, gnsRep_gnsVec]
  have hind' : IsInducing (fun g : Multiplicative G => gnsVec φ g.toAdd) :=
    hind.comp (Homeomorph.ofAdd.symm.isInducing)
  have hindh : IsInducing (gnsLinIsoOp φ) := by
    rw [hcomp] at hind'
    exact IsInducing.of_comp hcont ((continuous_apply _).comp continuous_subtypeVal) hind'
  have : T0Space (Multiplicative G) := inferInstanceAs (T0Space G)
  refine ⟨GNSSpace φ, inferInstance, inferInstance, gnsLinIsoOp φ,
    ⟨inferInstance, fun Φ => ?_⟩, ⟨hcont, fun v => gnsRep_zero_apply φ v,
      fun g₁ g₂ v => gnsRep_add_apply φ _ _ v⟩, ⟨hindh, hindh.injective⟩⟩
  obtain ⟨v, hv⟩ := inclusionInDoubleDual_surjective_of_completeSpace (E := GNSSpace φ) Φ
  exact ⟨v, fun ψ => by rw [← hv]; rfl⟩

end TopologyByExample.ReflexiveRepresentability
