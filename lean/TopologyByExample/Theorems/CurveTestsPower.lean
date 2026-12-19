/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveTests
public import TopologyByExample.Theorems.MooreFactor
import all TopologyByExample.Theorems.MooreFactor
import all TopologyByExample.Theorems.LoopPower
import all TopologyByExample.Theorems.PairLoops
import all TopologyByExample.Theorems.HomologyPairs

/-!
# Power relations in compact tests

Attach a disk by a power of the standard circle map. A factorisation up to free
homotopy of a map on this compact space suffices to test for torsion of that order.
Putting the tests together gives both the homotopy and the homology conclusions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.CurveTests

open MonotoneLight

universe u

variable {X : Type u} [TopologicalSpace X] {P : ∀ Y : Type u, TopologicalSpace Y → Prop}

/-- A fixed exponent can be tested on free homotopy classes of circle maps. -/
theorem null_of_power (n : ℕ)
    (k : ∀ x : X, ∀ a : FundamentalGroup X x, a ^ n = 1 → a = 1)
    (f g : C(Circle, X)) (he : ∀ z, g z = f (z ^ n)) (hg : g.Nullhomotopic) :
    f.Nullhomotopic := by
  let F := f.comp AddCircle.homeomorphCircle'.toContinuousMap
  let q (j : ℕ) := (turns j).map F.continuous
  obtain ⟨z, ⟨H⟩⟩ := hg.comp_left AddCircle.homeomorphCircle'.toContinuousMap
  let r := (turns 1).map (g.comp AddCircle.homeomorphCircle'.toContinuousMap).continuous
  have hr := LocalHomotopy.cancel_path r (H.evalAt _)
    (Path.Homotopic.map_trans_evalAt H (turns 1))
  have heq (t : I) : r t = q n t := by
    change g (AddCircle.homeomorphCircle' (turns 1 t)) =
      f (AddCircle.homeomorphCircle' (turns n t))
    rw [turns_apply, turns_apply, pow_one, he]
  have hq := LocalHomotopy.contract_image r (q n) (ContinuousMap.id _)
    (r.source.symm.trans ((heq 0).trans (q n).source)) hr heq
  have hp : FundamentalGroup.map F _ (FundamentalGroup.fromPath (.mk (turns 1))) ^ n = 1 := by
    rw [← map_pow, ← turns_pow]
    exact CategoryTheory.End.ext (Path.Homotopic.Quotient.eq.mpr hq)
  refine null_of_loop (p := q 1) _ (fun t ↦ ?_) ?_
  · change f _ = f (AddCircle.homeomorphCircle' (turns 1 t))
    rw [turns_apply, pow_one]
  · exact Path.Homotopic.Quotient.eq.mp (congrArg CategoryTheory.End.asHom (k _ _ hp))

/-- The absence of elements of order dividing a fixed positive integer passes the
compact test, even when the factorisations are only up to free homotopy. -/
theorem Factors.power (h : Factors P X) (n : ℕ) (hn : n ≠ 0)
    (k : ∀ Y : Type u, ∀ s : TopologicalSpace Y, P Y s →
      ∀ y : Y, ∀ a : FundamentalGroup Y y, a ^ n = 1 → a = 1)
    (x : X) (a : FundamentalGroup X x) (ha : a ^ n = 1) : a = 1 := by
  obtain ⟨f, ⟨d, he, y, ⟨H⟩⟩, hf⟩ := loopPower x a n (Nat.pos_of_ne_zero hn) ha
  have : NeZero n := ⟨hn⟩
  have : LocallyConnectedSpace Circle :=
    (Circle.isCoveringMap_exp.isQuotientMap (fun z ↦ ⟨_, Circle.exp_arg z⟩)).locallyConnectedSpace
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hq := proj_quotient n
  have : CompactSpace (Cone n) := hq.surjective.compactSpace (proj n).continuous
  have : SecondCountableTopology (Cone n) :=
    secondCountable_of_compact_surjection (proj n).continuous hq.surjective
  have : LocallyConnectedSpace (Cone n) := hq.isCoinducing.locallyConnectedSpace
  have fac : FactorsThrough H.toContinuousMap (proj n) := by
    refine descends n _ (fun z ↦ (H.apply_one z).trans (H.apply_one 1).symm) ?_
    intro z w hz
    exact (H.apply_zero z).trans ((he z).trans
      ((congrArg f hz).trans ((he w).symm.trans (H.apply_zero w).symm)))
  let F := hq.lift H.toContinuousMap fac
  let r : C(Circle, Circle) := ⟨(· ^ n), continuous_pow n⟩
  have hr : IsQuotientMap r := (Circle.isQuotientCoveringMap_npow n).toIsQuotientMap
  let b : C(Circle, Cone n) :=
    ⟨fun z ↦ proj n (0, z), (proj n).continuous.comp (continuous_const.prodMk continuous_id)⟩
  have hb : FactorsThrough b r := by
    intro z w hz
    change z ^ n = w ^ n at hz
    change proj n (0, z) = proj n (0, w)
    exact Subtype.ext (by rw [proj_base, proj_base, hz])
  let j := hr.lift b hb
  have hj (z : Circle) : j (r z) = b z := DFunLike.congr_fun (hr.lift_comp b hb) z
  have hF : F.comp j = f := by
    apply ContinuousMap.ext
    intro w
    obtain ⟨z, rfl⟩ := hr.surjective w
    change F (j (r z)) = f (z ^ n)
    rw [hj]
    exact (DFunLike.congr_fun (hq.lift_comp H.toContinuousMap fac) (0, z)).trans
      ((H.apply_zero z).trans (he z))
  obtain ⟨Y, s, hy, p, i, hfp⟩ := h.small F
  have hpb : (p.comp b).Nullhomotopic := by
    refine ⟨p (proj n (1, 1)), ⟨⟨p.comp (proj n), fun _ ↦ rfl, ?_⟩⟩⟩
    exact fun z ↦ congrArg p (proj_top n z)
  have hp := null_of_power n (k Y s hy) (p.comp j) (p.comp b)
    (fun z ↦ congrArg p (hj z).symm) hpb
  obtain ⟨v, hv⟩ := hp.comp_right i
  apply hf
  rw [← hF]
  exact ⟨v, (hfp.comp (.refl j)).trans hv⟩

/-- The common homotopy and integral homology consequences of compact curve tests. -/
theorem conclusion (h : Factors Curve X) :
    AsphericalSpace X ∧ TorsionFreeFundamentalGroupSpace X ∧ CurveHomology.Conclusion X := by
  refine ⟨⟨fun x n hn ↦ ?_⟩, ⟨fun x a n hn ↦ ?_⟩, h.homology ?_⟩
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show n ≠ 0 by omega)
    apply h.homotopy j _ x
    intro Y s hy y
    obtain ⟨ht, hd⟩ := hy
    have : WeakHausdorffSpace Y := ⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩
    exact MonotoneLight.aspherical.out y _ hn
  · apply h.power n hn _ x a
    intro Y s hy y b hb
    obtain ⟨ht, hd⟩ := hy
    have : WeakHausdorffSpace Y := ⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩
    exact MonotoneLight.torsionFree.out y b n hn hb
  · intro Y s hy
    obtain ⟨ht, hd⟩ := hy
    have : WeakHausdorffSpace Y := ⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩
    exact CurveHomology.of_compact_test CurveHomology.weak_test

/-- Both standard hypotheses give all the conclusions through the same test. -/
theorem of_alternatives
    (h : (WeakHausdorffSpace X ∧ DimAtMostOneSpace X) ∨
      (UniqueSequentialLimitsSpace X ∧ HasCountableDispersionSet X)) :
    AsphericalSpace X ∧ TorsionFreeFundamentalGroupSpace X ∧ CurveHomology.Conclusion X := by
  apply conclusion
  apply of_strict
  rcases h with ⟨hw, hd⟩ | ⟨hu, hc⟩
  · exact CurveHomology.weak_test
  · exact CurveHomology.dispersion_test

end TopologyByExample.CurveTests
