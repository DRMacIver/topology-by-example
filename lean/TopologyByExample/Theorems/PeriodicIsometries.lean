/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.IsometricSMul
public import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Topology.Algebra.GroupCompletion
import Mathlib.Topology.MetricSpace.Completion
import Mathlib.Topology.Separation.CompletelyRegular
import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
import TopologyByExample.Theorems.CountableRootsOfUnity

/-!
# Periodic isometries with finitely many dense orbits

Give the acting group the pseudometric of one dense orbit. The completion
is a compact abelian group, and a continuous character takes countably many
values on it, since there are only finitely many orbits of the torsion
subgroup. If the space is connected, these characters are constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set UniformSpace Additive Multiplicative

namespace TopologyByExample.HomeoGroups.AbelianOrbit

private theorem trivial_of_character {G Y B : Type*} [Group G] [TopologicalSpace Y]
    [PreconnectedSpace Y] [MulAction G Y] [CommGroup B] [TopologicalSpace B]
    [IsTopologicalGroup B] [T2Space B] [CompactSpace B] (ht : ∀ g : G, IsOfFinOrder g)
    (ho : ∃ S : Set Y, S.Finite ∧ ∀ x, ∃ y ∈ S, ∃ g : G, g • y = x)
    (φ : G →* B) {u : Y → B} (hu : Continuous u) (hs : Function.Surjective u)
    (he : ∀ g y, u (g • y) = φ g * u y) (b : B) : b = 1 := by
  by_contra hb
  obtain ⟨χ, hχ⟩ := OpenProblems.Solutions.CompactAbelian.charsSeparate_of_compact B b hb
  let v (x : Y) := (χ (u x) : ℂ)
  have hv : Continuous v := (χ.continuous.comp hu).subtypeVal
  obtain ⟨S, hS, hc⟩ := ho
  have hcnt : (range v).Countable := by
    refine ((countable_setOf_isOfFinOrder ℂ).image2 (hS.countable.image v) (· * ·)).mono ?_
    rintro _ ⟨x, rfl⟩
    obtain ⟨y, hy, g, rfl⟩ := hc x
    refine ⟨(χ (φ g) : ℂ), ?_, v y, mem_image_of_mem _ hy, ?_⟩
    · obtain ⟨n, hn, hg⟩ := (ht g).exists_pow_eq_one
      exact isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, by
        rw [← Circle.coe_pow, ← map_pow, ← map_pow, hg, map_one, map_one, Circle.coe_one]⟩
    · simp only [v, he, map_mul, Circle.coe_mul]
  have hsub := hcnt.isTotallyDisconnected _ Subset.rfl (isPreconnected_range hv)
  obtain ⟨x, hx⟩ := hs b
  obtain ⟨y, hy⟩ := hs 1
  have hxy : v x = v y := hsub (mem_range_self x) (mem_range_self y)
  exact hχ (Circle.ext (by simpa only [v, hx, hy, map_one] using hxy))

private theorem orbit_extension {A Y : Type*} [PseudoMetricSpace A] [PseudoMetricSpace Y]
    [CompactSpace Y] {e : A → Y} (he : Isometry e) (hd : DenseRange e) :
    ∃ u : Y → Completion A, Isometry u ∧ Function.Surjective u ∧ ∀ a, u (e a) = ↑a := by
  let i := he.isUniformInducing.isDenseInducing hd
  let u := i.extend ((↑) : A → Completion A)
  have hu : Continuous u :=
    (uniformContinuous_uniformly_extend he.isUniformInducing hd
      (Completion.uniformContinuous_coe A)).continuous
  have heq (a : A) : u (e a) = ↑a := i.extend_eq (Completion.continuous_coe A) a
  refine ⟨u, Isometry.of_dist_eq ?_, ?_, heq⟩
  · exact hd.induction_on₂ (isClosed_eq (by fun_prop) (by fun_prop)) fun a b ↦ by
      rw [heq, heq, Completion.dist_eq, he.dist_eq]
  intro c
  exact Completion.denseRange_coe.induction_on c
    (show IsClosed (range u) from (isCompact_range hu).isClosed) fun a ↦ ⟨e a, heq a⟩

private theorem uniform_of_dist {A : Type*} [AddCommGroup A] [PseudoMetricSpace A]
    (h : ∀ a b c : A, dist (a + b) (a + c) = dist b c) : IsUniformAddGroup A := by
  refine ⟨Metric.uniformContinuous_iff.mpr fun ε hε ↦
    ⟨ε / 2, half_pos hε, fun u v huv ↦ ?_⟩⟩
  rw [Prod.dist_eq, max_lt_iff] at huv
  have d (a b c : A) : dist (a - c) (b - c) = dist a b := by
    rw [← h c, add_sub_cancel, add_sub_cancel]
  have e (a b c : A) : dist (c - a) (c - b) = dist a b := by
    rw [← h (a + b - c), show a + b - c + (c - a) = b by abel,
      show a + b - c + (c - b) = a by abel, dist_comm]
  refine lt_of_le_of_lt (dist_triangle _ (v.1 - u.2) _) ?_
  rw [d, e]
  exact add_halves ε ▸ add_lt_add huv.1 huv.2

/-- On a preconnected compact pseudometric space a periodic abelian group
of isometries with finitely many dense orbits forces all distances to vanish. -/
theorem dist_eq_zero_of_periodic {G Y : Type*} [CommGroup G] [PseudoMetricSpace Y]
    [CompactSpace Y] [PreconnectedSpace Y] [MulAction G Y] [IsIsometricSMul G Y]
    (ht : ∀ g : G, IsOfFinOrder g)
    (ho : ∃ S : Set Y, S.Finite ∧ ∀ x, ∃ y ∈ S, ∃ g : G, g • y = x)
    (hd : ∀ x : Y, Dense (range fun g : G ↦ g • x)) (x y : Y) : dist x y = 0 := by
  let e (a : Additive G) := a.toMul • x
  let : PseudoMetricSpace (Additive G) := .induced e inferInstance
  have he : Isometry e := fun _ _ ↦ rfl
  have hd' : DenseRange e := hd x
  have : IsUniformAddGroup (Additive G) := uniform_of_dist fun a b c ↦ by
    rw [← he.dist_eq, ← he.dist_eq b c]
    simp only [e, toMul_add, mul_smul, dist_smul]
  obtain ⟨u, hu, hs, heq⟩ := orbit_extension he hd'
  have : CompactSpace (Completion (Additive G)) := by
    constructor
    rw [← Set.range_eq_univ.mpr hs]
    exact isCompact_range hu.continuous
  let φ : G →* Multiplicative (Completion (Additive G)) :=
    { toFun g := ofAdd (↑(ofMul g) : Completion (Additive G))
      map_one' := congrArg ofAdd Completion.coe_zero
      map_mul' g h := congrArg ofAdd (Completion.coe_add (ofMul g) (ofMul h)) }
  have hu' (g : G) (z : Y) : ofAdd (u (g • z)) = φ g * ofAdd (u z) := by
    change u (g • z) = (↑(ofMul g) : Completion (Additive G)) + u z
    refine hd'.induction_on (p := fun w ↦ u (g • w) = ↑(ofMul g) + u w) z
      (isClosed_eq (hu.continuous.comp (continuous_const_smul g))
        (continuous_const.add hu.continuous)) fun a ↦ ?_
    rw [show g • e a = e (ofMul g + a) from
      (mul_smul g a.toMul x).symm, heq, heq, Completion.coe_add]
  have hh := trivial_of_character ht ho φ (continuous_ofAdd.comp hu.continuous)
    (ofAdd.surjective.comp hs) hu'
  rw [← hu.dist_eq, ofAdd.injective ((hh (ofAdd (u x))).trans (hh (ofAdd (u y))).symm),
    dist_self]

end TopologyByExample.HomeoGroups.AbelianOrbit
