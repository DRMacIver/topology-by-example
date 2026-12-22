/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart11
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# A simply connected order complex with torsion

Suspend the face order of a triangulated projective plane. The two
contractible principal opens about the poles meet in the original order.
The realisation is simply connected and rationally acyclic, while the
nonzero first integral homology of the plane survives in degree two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CWTube.Torsion

open FinitePoset FinitePoset.HomologyCert.Examples CWComplexes McCord

/-- The non-Hausdorff suspension of the projective plane order. -/
abbrev P := Suspension ProjectivePlane.code.Space

private abbrev cap (b : Bool) := Ici (Suspension.bot b : P)

private abbrev middle := (cap false ∩ cap true : Set P)

private theorem open_cap (b : Bool) : IsOpen (cap b) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)

private theorem cover : cap false ∪ cap true = univ := by
  apply eq_univ_of_forall
  rintro ((_ | _) | x)
  · exact Or.inl (show false = false from rfl)
  · exact Or.inr (show true = true from rfl)
  · exact Or.inl (Suspension.bot_le_of false x)

private def equator : ProjectivePlane.code.Space ≃ₜ middle := by
  let f : ProjectivePlane.code.Space → middle := fun x ↦
    ⟨Suspension.of x, Suspension.bot_le_of false x, Suspension.bot_le_of true x⟩
  have hf : Function.Bijective f := by
    constructor
    · exact fun _ _ h ↦ Suspension.of.inj (congrArg Subtype.val h)
    · rintro ⟨(b | x), h, k⟩
      · change false = b at h
        change true = b at k
        exact (Bool.false_ne_true (h.trans k.symm)).elim
      · exact ⟨x, rfl⟩
  let e : ProjectivePlane.code.Space ≃o middle :=
    ⟨Equiv.ofBijective f hf, Iff.rfl⟩
  exact homeomorphOfOrderIso e

private instance (b : Bool) : ContractibleSpace (cap b) := contractibleSpace_Ici _

private instance : PathConnectedSpace middle :=
  have := projectivePlane_rationallyAcyclic.pathConnected
  equator.surjective.pathConnectedSpace equator.continuous

private theorem simply_model : SimplyConnectedSpace P := by
  have : SimplyConnectedSpace (cap false) := SimplyConnectedSpace.ofContractible _
  have : SimplyConnectedSpace (cap true) := SimplyConnectedSpace.ofContractible _
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (open_cap false) (open_cap true) cover

private def comparison : WeakComparison (Realization P) (WithUpperSet P) :=
  Realization.weakComparison

private def upper : WeakComparison (WithUpperSet P) P :=
  WeakComparison.ofHomeomorph Topology.IsUpperSet.WithUpperSetHomeomorph

/-- The overlap is path connected, so van Kampen applies to the two cones. -/
theorem simply : SimplyConnectedSpace (Realization P) :=
  (comparison.simplyConnectedSpace_iff.trans upper.simplyConnectedSpace_iff).mpr simply_model

private def shift (R : Type) [CommRing R] {n : ℕ} (hn : 1 ≤ n) :
    SingularHomology R (Realization P) (n + 1) ≃ₗ[R]
      SingularHomology R ProjectivePlane.code.Space n :=
  (comparison.homologyEquiv R _).trans ((upper.homologyEquiv R _).trans
    ((mayerVietorisIsoOfContractibleCover R (open_cap false) (open_cap true) cover hn).trans
      (Homeomorph.singularHomologyEquiv R equator.symm _)))

/-- Rational acyclicity survives suspension. -/
theorem rational : RationallyAcyclicSpace (Realization P) := by
  have := simply
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  match n with
  | 0 => omega
  | 1 =>
    have := mayerVietoris_trivial_H1_of_pathConnected_inter ℚ
      (open_cap false) (open_cap true) cover
    exact ((comparison.homologyEquiv ℚ 1).trans (upper.homologyEquiv ℚ 1)).toEquiv.subsingleton
  | m + 2 =>
    have := projectivePlane_rationallyAcyclic.vanish (m + 1) (by omega)
    exact (shift ℚ (show 1 ≤ m + 1 by omega)).toEquiv.subsingleton

/-- Only degree zero contributes to Euler characteristic. -/
theorem euler : ¬EulerCharacteristicZeroSpace (Realization P) :=
  have := rational
  rationallyAcyclic_not_eulerCharacteristicZero

/-- The nonzero first integral homology of the plane survives in degree two. -/
theorem second : ¬Subsingleton (SingularHomology ℤ (Realization P) 2) := fun _ ↦
  projectivePlane_not_subsingleton_H₁ (shift ℤ (show 1 ≤ 1 from le_rfl)).symm.toEquiv.subsingleton

/-- Integral homology has torsion because rational acyclicity holds but acyclicity fails. -/
theorem torsion : ¬TorsionFreeHomologySpace (Realization P) := by
  intro h
  have := rational
  exact second (rationallyAcyclic_torsionFreeHomology_acyclic.vanish 2 (by decide))

end TopologyByExample.CWTube.Torsion
