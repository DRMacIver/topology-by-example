/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Keep the homology arguments for a topological collar and omit the smooth version.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
module

public import DifferentialGeometry.External.CanonicalTopology.Topology.Homology.Homotopy
public import DifferentialGeometry.Topology.PiecewiseLinear.BoundaryCollarInward

@[expose] public section

open Set Topology TopologicalSpace
open scoped ContinuousMap

namespace DifferentialGeometry.Topology

universe u


private noncomputable def boundaryCollarPhi (δ : ℝ) (t : ℝ) : ℝ :=
  if t ≤ δ / 2 then t / 2 + δ / 4 else t

private theorem continuous_boundaryCollarPhi (δ : ℝ) :
    Continuous (boundaryCollarPhi δ) := by
  unfold boundaryCollarPhi
  refine Continuous.if (p := fun t : ℝ => t ≤ δ / 2) ?_ ?_ ?_
  · intro t ht
    change t ∈ frontier (Iic (δ / 2)) at ht
    rw [frontier_Iic] at ht
    have ht' : t = δ / 2 := by simpa using ht
    subst t
    ring
  · continuity
  · continuity

private theorem boundaryCollarPhi_mem {δ ε t : ℝ} (hδ : 0 < δ) (hδε : δ < ε)
    (ht : t ∈ Icc (0 : ℝ) ε) : boundaryCollarPhi δ t ∈ Icc (0 : ℝ) ε := by
  by_cases h : t ≤ δ / 2
  · simp only [boundaryCollarPhi, h, ite_true]
    constructor <;> linarith [ht.1, ht.2]
  · simp only [boundaryCollarPhi, h, ite_false]
    exact ht

private theorem boundaryCollarPhi_pos {δ t : ℝ} (hδ : 0 < δ) (ht : 0 ≤ t) :
    0 < boundaryCollarPhi δ t := by
  by_cases h : t ≤ δ / 2
  · simp only [boundaryCollarPhi, h, ite_true]
    linarith
  · simp only [boundaryCollarPhi, h, ite_false]
    have h' : δ / 2 < t := lt_of_not_ge h
    linarith

private theorem boundaryCollarPhi_eq_self {δ t : ℝ} (h : δ / 2 ≤ t) :
    boundaryCollarPhi δ t = t := by
  by_cases h' : t ≤ δ / 2
  · have ht : t = δ / 2 := le_antisymm h' h
    subst t
    simp only [boundaryCollarPhi, le_refl, ite_true]
    ring
  · simp only [boundaryCollarPhi, h', ite_false]

private theorem boundaryCollarQuotient_mem {δ ε s t : ℝ} (hδ : 0 < δ) (hδε : δ < ε)
    (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) ε) :
    (1 - s) * t + s * boundaryCollarPhi δ t ∈ Icc (0 : ℝ) ε := by
  have hp := boundaryCollarPhi_mem hδ hδε ht
  constructor <;> nlinarith [hs.1, hs.2, ht.1, ht.2, hp.1, hp.2]

private theorem boundaryCollarQuotient_pos {δ s t : ℝ} (hδ : 0 < δ)
    (hs : s ∈ Icc (0 : ℝ) 1) (ht : 0 ≤ t) (h : 0 < s ∨ 0 < t) :
    0 < (1 - s) * t + s * boundaryCollarPhi δ t := by
  have hp := boundaryCollarPhi_pos hδ ht
  rcases h with hs0 | ht0
  · have hleft : 0 ≤ (1 - s) * t := mul_nonneg (sub_nonneg.mpr hs.2) ht
    have hright : 0 < s * boundaryCollarPhi δ t := mul_pos hs0 hp
    nlinarith
  · by_cases hs1 : s < 1
    · have hleft : 0 < (1 - s) * t := mul_pos (sub_pos.mpr hs1) ht0
      have hright : 0 ≤ s * boundaryCollarPhi δ t := mul_nonneg hs.1 hp.le
      nlinarith
    · have hseq : s = 1 := le_antisymm hs.2 (le_of_not_gt hs1)
      have hright : 0 < s * boundaryCollarPhi δ t := by
        rw [hseq]
        simpa using hp
      nlinarith

private noncomputable def boundaryCollarQfun (δ ε : ℝ) (hδ : 0 < δ) (hδε : δ < ε)
    (s : unitInterval) (t : Icc (0 : ℝ) ε) : Icc (0 : ℝ) ε :=
  ⟨(1 - (s : ℝ)) * (t : ℝ) + (s : ℝ) * boundaryCollarPhi δ (t : ℝ),
    boundaryCollarQuotient_mem hδ hδε s.2 t.2⟩

private theorem boundaryCollarQfun_zero (δ ε : ℝ) (hδ : 0 < δ) (hδε : δ < ε)
    (t : Icc (0 : ℝ) ε) :
    (boundaryCollarQfun δ ε hδ hδε 0 t : ℝ) = (t : ℝ) := by
  change (1 - (0 : ℝ)) * (t : ℝ) + (0 : ℝ) * boundaryCollarPhi δ (t : ℝ) = (t : ℝ)
  ring

private theorem continuous_boundaryCollarQfun (δ ε : ℝ) (hδ : 0 < δ) (hδε : δ < ε) :
    Continuous (fun p : unitInterval × Icc (0 : ℝ) ε =>
      boundaryCollarQfun δ ε hδ hδε p.1 p.2) := by
  apply Continuous.subtype_mk
  have hs : Continuous (fun p : unitInterval × Icc (0 : ℝ) ε => (p.1 : ℝ)) :=
    continuous_subtypeVal.comp continuous_fst
  have ht : Continuous (fun p : unitInterval × Icc (0 : ℝ) ε => (p.2 : ℝ)) :=
    continuous_subtypeVal.comp continuous_snd
  have hφ : Continuous (fun p : unitInterval × Icc (0 : ℝ) ε =>
      boundaryCollarPhi δ (p.2 : ℝ)) :=
    (continuous_boundaryCollarPhi δ).comp ht
  exact ((continuous_const.sub hs).mul ht).add (hs.mul hφ)

theorem bijective_integralSingularHomologyMap_of_twoSidedCollar
    {B X : Type*} [TopologicalSpace B] [TopologicalSpace X]
    [CompactSpace B] [T2Space X]
    {e : B → X} (c : VanKampen.TwoSidedCollarSeparation.TwoSidedCollar e)
    {K A : Set X} (hfront : frontier K ⊆ Set.range e)
    (hside : ∀ p : B × ℝ, c.toFun p ∈ K ↔ p.2 ≤ 0)
    (hAi : interior K ⊆ A) (hAK : A ⊆ K) (k : ℕ) :
    Function.Bijective (integralSingularHomologyMap k
      (⟨inclusion hAK, continuous_inclusion hAK⟩ : C(A, K))) :=
  (integralSingularHomologyHomotopyEquiv k
    (c.intermediateDomainHomotopyEquiv hfront hside hAi hAK)).bijective

theorem injective_integralSingularHomologyMap_of_homotopy_leftInverse
    {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    (i : C(X, Y)) (q : C(Y, Z)) (j : C(Z, X)) (k : ℕ)
    (h : (ContinuousMap.id X).Homotopic (j.comp (q.comp i))) :
    Function.Injective (integralSingularHomologyMap k i) := by
  have hleft : (integralSingularHomologyMap k j).comp
      ((integralSingularHomologyMap k q).comp (integralSingularHomologyMap k i)) =
      LinearMap.id := by
    rw [← integralSingularHomologyMap_comp, ← integralSingularHomologyMap_comp]
    exact (integralSingularHomologyMap_homotopic k h).symm.trans
      (integralSingularHomologyMap_id k)
  intro a b hab
  have hqa : (integralSingularHomologyMap k q) ((integralSingularHomologyMap k i) a) =
      (integralSingularHomologyMap k q) ((integralSingularHomologyMap k i) b) :=
    congrArg (integralSingularHomologyMap k q) hab
  have hja := congrArg (integralSingularHomologyMap k j) hqa
  have ha : (integralSingularHomologyMap k j)
      ((integralSingularHomologyMap k q) ((integralSingularHomologyMap k i) a)) = a := by
    simpa only [LinearMap.comp_apply, LinearMap.id_apply] using
      LinearMap.congr_fun hleft a
  have hb : (integralSingularHomologyMap k j)
      ((integralSingularHomologyMap k q) ((integralSingularHomologyMap k i) b)) = b := by
    simpa only [LinearMap.comp_apply, LinearMap.id_apply] using
      LinearMap.congr_fun hleft b
  exact ha.symm.trans (hja.trans hb)


end DifferentialGeometry.Topology
