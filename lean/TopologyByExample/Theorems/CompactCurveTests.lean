/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointCurves
public import TopologyByExample.Theorems.FiniteDimensionTorsion
import all TopologyByExample.Theorems.CollectionwisePairs
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CurveHomology
import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
import TopologyByExample.Theorems.DispersionSupport
import all TopologyByExample.Theorems.LocalOrderHomology
import TopologyByExample.Theorems.OrbitIntervals
import TopologyByExample.Theorems.SeparationMore

/-!
# Compact tests for dimension one using closed specialisations

A map from a compact first-countable space lands in a compact closed
subspace admitting a retraction to its closed points. The retraction need
only exist on the support of the particular homotopy or homology relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.CompactCurveTests

variable {X : Type*} [TopologicalSpace X]

/-- Pulling a shrinking back along the retraction preserves refinement, since
every neighbourhood of a closed specialisation contains the original point. -/
theorem pullback (r : ClosedPointRetraction X) {n : ℕ}
    (h : CoveringDimLe (ClosedPointRetraction.Points X) n) : CoveringDimLe X n := by
  intro m U ho hc
  obtain ⟨V, hv, hsub, hcov, hord⟩ := h m (fun i ↦ Subtype.val ⁻¹' U i)
    (fun i ↦ (ho i).preimage continuous_subtypeVal)
    (iUnion_eq_univ_iff.mpr fun p ↦ iUnion_eq_univ_iff.mp hc p.val)
  exact ⟨fun i ↦ r.r ⁻¹' V i, fun i ↦ (hv i).preimage r.continuous,
    fun i x hx ↦ (r.specializes x).mem_open (ho i) (hsub i hx),
    iUnion_eq_univ_iff.mpr fun x ↦ iUnion_eq_univ_iff.mp hcov (r.r x), fun x ↦ hord (r.r x)⟩

/-- A countable dispersion set bounds the dimension of a compact space
retracting onto its closed points. -/
theorem dim_of_dispersion [CompactSpace X] [HasCountableDispersionSet X]
    (r : ClosedPointRetraction X) : DimAtMostOneSpace X := by
  have := r.t2
  have : CompactSpace (ClosedPointRetraction.Points X) := r.surjective.compactSpace r.continuous
  have : HasCountableDispersionSet (ClosedPointRetraction.Points X) :=
    Theorems.DispersionSetOnlyMainClosures.hasCountableDispersionSet_of_continuous_injective
      continuous_subtypeVal Subtype.val_injective inferInstance
  exact ⟨pullback r PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne.out⟩

variable (sep : CollectionwiseHausdorffSpace X ∨ PseudonormalSpace X)
  (dim : DimAtMostOneSpace X ∨ HasCountableDispersionSet X)
  (pts : ∀ x : X, ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y)

include sep dim pts

/-- Factor through a compact closed subspace with a closed-point retraction. -/
private theorem factor {A : Type*} [TopologicalSpace A] [CompactSpace A]
    [FirstCountableTopology A] (f : C(A, X)) :
    ∃ (K : Set X) (_ : DimAtMostOneSpace K) (_ : ClosedPointRetraction K)
      (g : C(A, K)), (ContinuousMap.subtypeVal K).comp g = f := by
  let K := closure (range f)
  have hc : IsClosed K := isClosed_closure
  have hs : OrbitIntervals.SeparatesClosedPoints X := by
    rcases sep with h | h
    · exact OrbitIntervals.separates_of_collectionwiseHausdorff
    · exact OrbitIntervals.separates_of_pseudonormal
  have : CompactSpace K := isCompact_iff_compactSpace.mp
    (OrbitIntervals.compact_closure_of_sequential hs f.continuous fun x _ ↦ pts x)
  have hk (x : K) : ∃ y ∈ closure ({x} : Set K), IsClosed ({y} : Set K) := by
    obtain ⟨y, hy, hxy⟩ := pts x
    let z : K := ⟨y, hxy.mem_closed hc x.property⟩
    refine ⟨z, specializes_iff_mem_closure.mp (IsInducing.subtypeVal.specializes_iff.mp hxy), ?_⟩
    have he : ({z} : Set K) = Subtype.val ⁻¹' ({y} : Set X) := by
      ext w
      exact Subtype.val_injective.eq_iff.symm
    rw [he]
    exact hy.preimage continuous_subtypeVal
  have hr : Nonempty (ClosedPointRetraction K) := by
    rcases sep with h | h
    · have : CollectionwiseHausdorffSpace K :=
        CollectionwiseHausdorffSpace.of_closed hc.isClosedEmbedding_subtypeVal
      exact ClosedPointRetraction.of_collectionwiseHausdorff hk
    · have : PseudonormalSpace K :=
        PseudonormalSpace.of_isClosedEmbedding hc.isClosedEmbedding_subtypeVal
      exact ClosedPointRetraction.of_pseudonormal hk
  obtain ⟨r⟩ := hr
  have hd : DimAtMostOneSpace K := by
    rcases dim with h | h
    · exact ⟨PolishSpaces.coveringDimLe_of_isClosedEmbedding hc.isClosedEmbedding_subtypeVal h.out⟩
    · have : HasCountableDispersionSet K :=
        Theorems.DispersionSetOnlyMainClosures.hasCountableDispersionSet_of_continuous_injective
          continuous_subtypeVal Subtype.val_injective h
      exact dim_of_dispersion r
  exact ⟨K, hd, r,
    ⟨_, f.continuous.codRestrict (fun a ↦ subset_closure (mem_range_self a))⟩, rfl⟩

/-- Every higher homotopy group vanishes by testing one based cube at a time. -/
theorem aspherical : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have trivial (f : GenLoop (Fin n) X x) : GenLoop.Homotopic f GenLoop.const := by
    obtain ⟨K, hd, r, g, he⟩ := factor sep dim pts f.val
    let i := ContinuousMap.subtypeVal K
    have hx : i (g 0) = x :=
      (DFunLike.congr_fun he 0).trans (f.property _ ⟨⟨0, by omega⟩, Or.inl rfl⟩)
    let p : GenLoop (Fin n) K (g 0) := ⟨g, fun y hy ↦
      Subtype.ext ((DFunLike.congr_fun he y).trans ((f.property y hy).trans hx.symm))⟩
    have h := r.aspherical.out (g 0) n hn
    have hh : GenLoop.Homotopic p GenLoop.const := Quotient.exact (h.elim ⟦p⟧ ⟦GenLoop.const⟧)
    change g.HomotopicRel (ContinuousMap.const _ (g 0)) (Cube.boundary _) at hh
    have hc := hh.comp_continuousMap i
    change i.comp g = f.val at he
    rw [he, ContinuousMap.comp_const, hx] at hc
    exact hc
  exact ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦
    Quotient.sound ((trivial p).trans (trivial q).symm)⟩

/-- A loop and the contraction of its power have a common compact support. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x a n hn h ↦ ?_⟩
  obtain ⟨f, ⟨g, he, y, ⟨H⟩⟩, hf⟩ :=
    MonotoneLight.loopPower x a n (Nat.pos_of_ne_zero hn) h
  let p : C(Circle ⊕ (I × Circle), X) :=
    ⟨Sum.elim f H, continuous_sum_dom.mpr ⟨f.continuous, H.continuous⟩⟩
  have : FirstCountableTopology (Circle ⊕ (I × Circle)) := DispersionCompact.firstCountable_sum
  obtain ⟨K, hd, R, q, hq⟩ := factor sep dim pts p
  let i := ContinuousMap.subtypeVal K
  let r : C(Circle, K) := ⟨fun z ↦ q (.inl z), q.continuous.comp continuous_inl⟩
  let s : C(I × Circle, K) := ⟨fun u ↦ q (.inr u), q.continuous.comp continuous_inr⟩
  have hr : i.comp r = f := ContinuousMap.ext fun z ↦ DFunLike.congr_fun hq (.inl z)
  have hs (u : I × Circle) : i (s u) = H u := DFunLike.congr_fun hq (.inr u)
  let d : C(Circle, K) := ⟨fun z ↦ r (z ^ n), by fun_prop⟩
  have hd' : d.Nullhomotopic := by
    refine ⟨s (1, 1), ⟨⟨s, fun z ↦ Subtype.ext ?_, fun z ↦ Subtype.ext ?_⟩⟩⟩
    · exact (hs _).trans ((H.apply_zero z).trans
        ((he z).trans (DFunLike.congr_fun hr (z ^ n)).symm))
    · exact (hs _).trans ((H.apply_one z).trans ((H.apply_one 1).symm.trans (hs _).symm))
  have := R.weakHausdorff
  have := R.dimAtMostOne
  let e := R.homotopyEquiv
  have ht := MonotoneLight.nullhomotopic_of_power n hn (e.toFun.comp r)
    (e.toFun.comp d) (fun _ ↦ rfl) (hd'.comp_right e.toFun)
  obtain ⟨b, hb⟩ := ht.comp_right e.invFun
  have hnull : r.Nullhomotopic := ⟨b, (e.left_inv.symm.comp (.refl r)).trans hb⟩
  apply hf
  rw [← hr]
  exact hnull.comp_right i

/-- A torsion class and its relation descend from the same compact model. -/
theorem homology : TorsionFreeHomologySpace X := by
  constructor
  rintro (_ | j)
  · exact LocalOrderHomology.zero_torsion
  intro v k hk hv
  obtain ⟨A, t, ha, hT, hc, hp, hs, f, z, hz, hz'⟩ :=
    finite_homology_support _ (Nat.succ_pos j) (k : ℤ) v (by simpa using hv)
  obtain ⟨K, hd, r, p, he⟩ := factor sep dim pts f
  have hw : k • singularHomologyMap ℤ p (j + 1) z = 0 := by
    rw [← map_nsmul, show k • z = 0 by simpa using hz', map_zero]
  rw [← hz, ← he, singularHomologyMap_comp, ConcreteCategory.comp_apply,
    r.torsionFreeHomology.out _ _ k hk hw, map_zero]

end TopologyByExample.CompactCurveTests
