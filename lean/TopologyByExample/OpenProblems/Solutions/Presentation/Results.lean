/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Presentation.Extension
public import TopologyByExample.OpenProblems.Solutions.Presentation.Transport
public import TopologyByExample.OpenProblems.Solutions.Presentation.Sphere
public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes

/-!
# An acyclic compact connected CW complex that is not aspherical

For the two relations a² = b³ = (b⁻¹a)⁵, the exponent matrix gives
acyclicity. In the five-sheeted cover, one lifted face has its boundary
filled by the other faces. Mark that face by an essential double loop and
all others by its basepoint. Gluing the two fillings gives a sphere whose
image under the marking is essential. This settles TBE-OP-4973 and
TBE-OP-4988 with the same space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation

namespace Five

open Detection

/-- Mark the lift of the second face starting at vertex zero. -/
def marking : Marking Y where
  base := y₀
  cell j i := if j = true ∧ i = 0 then test else .const _ y₀
  bottom j i t := by split <;> simp
  top j i t := by split <;> simp
  side j i u := by split <;> simp

open MapCone

/-- The images of the two generator loops in the fundamental group of the cone. -/
def gen (j : Bool) : FundamentalGroup Space (incl attaching o) :=
  FundamentalGroup.fromPath (.mk ((petalLoop j).map (continuous_incl attaching)))

namespace Marking.Extension

variable {Z : Type} [TopologicalSpace Z] {m : Marking Z} (E : m.Extension)

/-- The chosen lift of the basepoint for a given label. -/
def vertex (i : Fin 5) : (forget (s := E.labels)) ⁻¹' {incl attaching o} :=
  ⟨(E.graphMap (tip i)).val, rfl⟩

/-- The two generators act on the basepoint fibre by the prescribed permutations. -/
theorem monodromy_gen (j : Bool) (i : Fin 5) :
    E.covering.monodromy (gen j).asHom (E.vertex i) = E.vertex (stepPerm j i) := by
  let p := ((generator j).path i).map (continuous_subtypeVal.comp E.graphMap.continuous)
  exact E.covering.monodromy_map (.mk p)

end Marking.Extension

/-- The two generator loops do not commute, as seen on the lift labelled zero. -/
theorem not_abelian : ¬AbelianFundamentalGroupSpace Space := by
  obtain ⟨E⟩ := marking.exists_extension
  intro h
  let := E.covering.fundamentalGroupMulAction (incl attaching o)
  have he := congrArg (fun g : FundamentalGroup Space (incl attaching o) ↦ g • E.vertex 0)
    (h.out _ (gen true) (gen false))
  rw [mul_smul, mul_smul] at he
  change E.covering.monodromy (gen true).asHom
      (E.covering.monodromy (gen false).asHom (E.vertex 0)) =
    E.covering.monodromy (gen false).asHom
      (E.covering.monodromy (gen true).asHom (E.vertex 0)) at he
  simp only [E.monodromy_gen] at he
  have hpos := congrArg (fun z ↦ z.val.val.2.1.1) he
  change ((2 : Fin 5).val : ℝ) = ((1 : Fin 5).val : ℝ) at hpos
  norm_num at hpos

/-- The acyclic complex has nontrivial fundamental group. -/
theorem not_simplyConnected : ¬SimplyConnectedSpace Space :=
  fun _ ↦ not_abelian CWComplexes.simplyConnected_abelianFundamentalGroup

private theorem unmarked_null (E : marking.Extension) (j : Bool) (i : Fin 5)
    (h : ¬(j = true ∧ i = 0)) : ((lifted j).map E.graphMap).Null i := by
  intro hc
  have he (x) : E.mark (E.disk j i x) = marking.base := by
    change marking.cell j i x = marking.base
    simp [marking, h]
  let H : C(I × I, {z // E.mark z = marking.base}) :=
    ⟨fun x ↦ ⟨E.disk j i x, he x⟩, (E.disk j i).continuous.subtype_mk _⟩
  exact null_of_square H (fun s ↦ Subtype.ext (E.disk_top j i s))
    (fun t ↦ Subtype.ext (E.disk_side j i t)) (((lifted j).map E.graphMap).loop i hc)
    (fun s ↦ Subtype.ext (E.disk_bottom j i s))

/-- The marked face and a second filling of its boundary detect a sphere. -/
theorem cover_not_aspherical (E : marking.Extension) : ¬AsphericalSpace (Sheets E.labels) := by
  have h := last_lifted E.graphMap (unmarked_null E) (closes true 0)
  exact not_aspherical_of_test E.mark (E.disk true 0) (fun _ _ ↦ rfl)
    (E.disk_top true 0) (E.disk_side true 0)
    (((lifted true).map E.graphMap).loop 0 (closes true 0)) (E.disk_bottom true 0) h

/-- Asphericity would pass to the five-sheeted covering. -/
theorem not_aspherical : ¬AsphericalSpace Space := by
  obtain ⟨E⟩ := marking.exists_extension
  intro h
  exact cover_not_aspherical E (CWManifolds.aspherical_of_isCoveringMap_aspherical E.covering)

/-- A contraction would force the fundamental group to be trivial. -/
theorem not_contractible : ¬ContractibleSpace Space :=
  fun _ ↦ not_simplyConnected CWComplexes.contractible_simplyConnected

end Five

open OpenProblems.FrontierMined Five

/-- TBE-OP-4973. An acyclic compact connected CW complex need not be contractible. -/
theorem tbe_op_4973 : CompactConnectedCwComplexesRowMUA2x012NotContractibleAndAcyclic := by
  have := acyclic.pathConnected
  exact ⟨Space, inferInstance, acyclic, compact, inferInstance, not_contractible, cw⟩

/-- TBE-OP-4988. An acyclic compact connected CW complex need not be aspherical. -/
theorem tbe_op_4988 : CompactConnectedCwComplexesRowMUA2x027NotAsphericalAndAcyclic := by
  have := acyclic.pathConnected
  exact ⟨Space, inferInstance, acyclic, not_aspherical, compact, inferInstance, cw⟩

end TopologyByExample.Presentation
