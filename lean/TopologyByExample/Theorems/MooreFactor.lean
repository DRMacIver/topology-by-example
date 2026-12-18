/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteFactor
public import TopologyByExample.Theorems.MooreLog
public import TopologyByExample.Theorems.LoopPower
import TopologyByExample.Theorems.TinyBundle020

/-!
# Detecting torsion by a two-dimensional Moore space

Parametrize the cone of the degree n map as a compact subset of the product
of an interval and two complex planes. Every map of this cone to the circle
has a continuous argument. Consequently every map of the cone into a weak
Hausdorff space of dimension at most one factors through a dendrite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.MonotoneLight

noncomputable section

private def cylinder (n : ℕ) : C(I × Circle, I × ℂ × ℂ) where
  toFun a :=
    let t := ((a.1 : ℝ) : ℂ)
    (a.1, (1 - t) * ((a.2 ^ n : Circle) : ℂ), t * (1 - t) * (a.2 : ℂ))
  continuous_toFun := by fun_prop

private abbrev Cone (n : ℕ) := range (cylinder n)

private def proj (n : ℕ) : C(I × Circle, Cone n) :=
  ⟨_, (cylinder n).continuous.rangeFactorization⟩

private theorem proj_top (n : ℕ) (z : Circle) : proj n (1, z) = proj n (1, 1) := by
  apply Subtype.ext
  change cylinder n (1, z) = cylinder n (1, 1)
  simp [cylinder]

private theorem proj_base (n : ℕ) (z : Circle) :
    (proj n (0, z)).val = (0, ((z ^ n : Circle) : ℂ), 0) := by
  change cylinder n (0, z) = _
  simp [cylinder]

private theorem descends {Z : Type*} (n : ℕ) (g : I × Circle → Z)
    (ht : ∀ z, g (1, z) = g (1, 1))
    (hb : ∀ z w : Circle, z ^ n = w ^ n → g (0, z) = g (0, w)) :
    FactorsThrough g (proj n) := by
  rintro ⟨t, z⟩ ⟨t', w⟩ h
  have h' : cylinder n (t, z) = cylinder n (t', w) := congrArg Subtype.val h
  have htt : t = t' := congrArg Prod.fst h'
  subst t'
  by_cases h0 : t = 0
  · subst t
    have he := congrArg Subtype.val h
    rw [proj_base, proj_base] at he
    exact hb z w (Subtype.ext (congrArg (fun a ↦ a.2.1) he))
  by_cases h1 : t = 1
  · subst t
    exact (ht z).trans (ht w).symm
  have ht0 : ((t : ℝ) : ℂ) ≠ 0 := by
    exact_mod_cast (show (t : ℝ) ≠ 0 from fun he ↦ h0 (Subtype.ext he))
  have ht1 : ((t : ℝ) : ℂ) ≠ 1 := by
    exact_mod_cast (show (t : ℝ) ≠ 1 from fun he ↦ h1 (Subtype.ext he))
  have he : z = w :=
    Subtype.ext (mul_left_cancel₀ (mul_ne_zero ht0 (sub_ne_zero.mpr ht1.symm))
      (congrArg (fun a ↦ a.2.2) h'))
  rw [he]

private theorem proj_quotient (n : ℕ) : IsQuotientMap (proj n) :=
  IsQuotientMap.of_surjective_continuous rangeFactorization_surjective (proj n).continuous

private theorem cone_lift (n : ℕ) (h : C(Cone n, Circle)) :
    ∃ g : C(Cone n, ℝ), ∀ x, Circle.exp (g x) = h x := by
  have ht (z : Circle) : h (proj n (1, z)) = h (proj n (1, 1)) :=
    congrArg h (proj_top n z)
  have hb (z w : Circle) (he : z ^ n = w ^ n) : h (proj n (0, z)) = h (proj n (0, w)) := by
    exact congrArg h (Subtype.ext (by rw [proj_base, proj_base, he]))
  obtain ⟨g, hg, hgt, hgb⟩ := moore_log n (h.comp (proj n)) ht hb
  have hf := descends n g hgt hgb
  refine ⟨(proj_quotient n).lift g hf, fun x ↦ ?_⟩
  obtain ⟨a, rfl⟩ := (proj_quotient n).surjective x
  exact (congrArg Circle.exp (DFunLike.congr_fun ((proj_quotient n).lift_comp g hf) a)).trans
    (hg a)
variable {X : Type*} [TopologicalSpace X] [WeakHausdorffSpace X] [DimAtMostOneSpace X]

/-- If going around a circle map any positive number of times gives a
nullhomotopic map, the original circle map is nullhomotopic. -/
theorem nullhomotopic_of_power (n : ℕ) (hn : n ≠ 0) (f g : C(Circle, X))
    (he : ∀ z, g z = f (z ^ n)) (hg : g.Nullhomotopic) : f.Nullhomotopic := by
  have : NeZero n := ⟨hn⟩
  have : LocallyConnectedSpace Circle :=
    (Circle.isCoveringMap_exp.isQuotientMap (fun z ↦ ⟨_, Circle.exp_arg z⟩)).locallyConnectedSpace
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hq := proj_quotient n
  have : CompactSpace (Cone n) := hq.surjective.compactSpace (proj n).continuous
  have : ConnectedSpace (Cone n) := hq.surjective.connectedSpace (proj n).continuous
  have : SecondCountableTopology (Cone n) :=
    secondCountable_of_compact_surjection (proj n).continuous hq.surjective
  have : LocallyConnectedSpace (Cone n) := hq.isCoinducing.locallyConnectedSpace
  obtain ⟨x, ⟨H⟩⟩ := hg
  have hf : FactorsThrough H.toContinuousMap (proj n) := by
    refine descends n _ (fun z ↦ (H.apply_one z).trans (H.apply_one 1).symm) ?_
    intro z w h
    exact (H.apply_zero z).trans ((he z).trans
      ((congrArg f h).trans ((he w).symm.trans (H.apply_zero w).symm)))
  let F := hq.lift H.toContinuousMap hf
  let r : C(Circle, Circle) := ⟨(· ^ n), continuous_pow n⟩
  have hr : IsQuotientMap r := (Circle.isQuotientCoveringMap_npow n).toIsQuotientMap
  let b : C(Circle, Cone n) :=
    ⟨fun z ↦ proj n (0, z), (proj n).continuous.comp (continuous_const.prodMk continuous_id)⟩
  have hb : FactorsThrough b r := by
    intro z w h
    change z ^ n = w ^ n at h
    change proj n (0, z) = proj n (0, w)
    exact Subtype.ext (by rw [proj_base, proj_base, h])
  let i := hr.lift b hb
  have hfi : F.comp i = f := by
    apply ContinuousMap.ext
    intro y
    obtain ⟨z, rfl⟩ := hr.surjective y
    change F (i (r z)) = f (z ^ n)
    rw [show i (r z) = b z from DFunLike.congr_fun (hr.lift_comp b hb) z]
    exact (DFunLike.congr_fun (hq.lift_comp H.toContinuousMap hf) (0, z)).trans
      ((H.apply_zero z).trans (he z))
  rw [← hfi]
  exact (nullhomotopic (cone_lift n) F).comp_left i

/-- Every fundamental group of a weak Hausdorff space of dimension at most one
is torsion-free. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x a n hn h ↦ ?_⟩
  obtain ⟨f, ⟨g, he, hg⟩, hf⟩ := loopPower x a n (Nat.pos_of_ne_zero hn) h
  exact hf (nullhomotopic_of_power n hn f g he hg)

end

end TopologyByExample.MonotoneLight
