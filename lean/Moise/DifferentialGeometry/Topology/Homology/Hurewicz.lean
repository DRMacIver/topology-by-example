/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Keep degree-one Hurewicz for a space homotopy equivalent to a circle.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
module

public import DifferentialGeometry.Topology.Homology.LiftedSphere
public import DifferentialGeometry.External.CanonicalTopology.Topology.LoopSpace.Basic
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Covering.AddCircle
public import DifferentialGeometry.Topology.FundamentalGroup.Circle
public import DifferentialGeometry.Topology.Homology.HurewiczOne

@[expose] public section

noncomputable section

universe u

namespace DifferentialGeometry.Topology

private noncomputable def loopCircleLiftedSphereHomeomorph :
    loopCircle ≃ₜ liftedHomotopySphere.{u} 0 :=
  (AddCircle.homeomorphCircle one_ne_zero).trans
    ((Complex.orthonormalBasisOneI.repr.toHomeomorph.subtype fun z => by
      change z ∈ Metric.sphere (0 : ℂ) 1 ↔
        Complex.orthonormalBasisOneI.repr z ∈ Metric.sphere 0 1
      rw [mem_sphere_zero_iff_norm, mem_sphere_zero_iff_norm,
        Complex.orthonormalBasisOneI.repr.norm_map]).trans Homeomorph.ulift.symm)

theorem intAddMonoidHom_injective_of_surjective (f : ℤ →+ ℤ)
    (hs : Function.Surjective f) : Function.Injective f := by
  have hf (z : ℤ) : f z = z * f 1 := by
    conv_lhs => rw [show z = z • (1 : ℤ) by simp]
    rw [map_zsmul]
    simp
  obtain ⟨n, hn⟩ := hs 1
  have hmul : n * f 1 = 1 := by rw [← hf n]; exact hn
  have hnonzero : f 1 ≠ 0 := by
    intro h
    simp [h] at hmul
  intro a b hab
  have hab' : a * f 1 = b * f 1 := by
    calc
      a * f 1 = f a := (hf a).symm
      _ = f b := hab
      _ = b * f 1 := hf b
  exact mul_right_cancel₀ hnonzero hab'

theorem hurewiczOne_bijective_of_homotopyEquiv_circle
    {Y : Type u} [TopologicalSpace Y] [PathConnectedSpace Y]
    (h : Nonempty (ContinuousMap.HomotopyEquiv Y loopCircle)) (x : Y) :
    Function.Bijective (hurewiczOne x) := by
  obtain ⟨e⟩ := h
  let eH : integralSingularHomology 1 Y ≃+ ℤ :=
    ((integralSingularHomologyHomotopyEquiv 1
      (e.trans loopCircleLiftedSphereHomeomorph.toHomotopyEquiv)).trans
      (integralLiftedSphereTopEquiv 0)).toAddEquiv
  let eG : FundamentalGroup Y x ≃* Multiplicative ℤ :=
    (fundamentalGroupMulEquivOfHomotopyEquiv e x (e x) rfl).trans
      ((FundamentalGroup.fundamentalGroupMulEquivOfPath
        (PathConnectedSpace.somePath (e x) (0 : loopCircle))).trans
        fundamentalGroupUnitAddCircleEquivInt)
  let F : Multiplicative ℤ →* Multiplicative ℤ :=
    eH.toMultiplicative.toMonoidHom.comp
      ((hurewiczOne x).comp eG.symm.toMonoidHom)
  let f : ℤ →+ ℤ := MonoidHom.toAdditiveRight F
  have hFsurj : Function.Surjective F :=
    eH.toMultiplicative.surjective.comp
      ((hurewiczOne_surjective x).comp eG.symm.surjective)
  have hfsurj : Function.Surjective f := by
    intro z
    obtain ⟨a, ha⟩ := hFsurj (Multiplicative.ofAdd z)
    refine ⟨Multiplicative.toAdd a, ?_⟩
    change Multiplicative.toAdd (F a) = z
    exact congrArg Multiplicative.toAdd ha
  have hfinj : Function.Injective f :=
    intAddMonoidHom_injective_of_surjective f hfsurj
  have hFinj : Function.Injective F := by
    intro a b hab
    apply Multiplicative.toAdd.injective
    exact hfinj (congrArg Multiplicative.toAdd hab)
  refine ⟨?_, hurewiczOne_surjective x⟩
  intro a b hab
  apply eG.injective
  apply hFinj
  simpa [F] using congrArg eH.toMultiplicative hab

end DifferentialGeometry.Topology
