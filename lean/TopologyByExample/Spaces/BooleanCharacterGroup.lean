/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Algebra.Group.Subgroup
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesExamples
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.LinearAlgebra.Countable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# The Boolean group of finite sums of coordinate characters

The coordinate projections on the Cantor group generate a countable group of
continuous characters with the topology of pointwise convergence. No finite
set of tests distinguishes all the projections. In contrast, a convergent
sequence of characters agrees with its limit eventually, by Baire category
and a finite cover by translates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- A family of continuous homomorphisms from a compact Hausdorff group into
a discrete group is sequentially discrete in the topology of pointwise convergence. -/
theorem sequentiallyDiscrete_of_compact_homomorphisms
    {X K D : Type*} [TopologicalSpace X] [TopologicalSpace K] [TopologicalSpace D]
    [AddGroup K] [IsTopologicalAddGroup K] [CompactSpace K] [T2Space K]
    [AddGroup D] [DiscreteTopology D] {f : X → K → D} (hf : IsEmbedding f)
    (hc : ∀ x, Continuous (f x)) (ha : ∀ x a b, f x (a + b) = f x a + f x b) :
    SequentiallyDiscreteSpace X := by
  constructor
  intro u x hu
  have pointwise (a : K) : ∀ᶠ n in atTop, f (u n) a = f x a :=
    (((continuous_apply a).comp hf.continuous).continuousAt.tendsto.comp hu).eventually
      ((isOpen_discrete {f x a}).mem_nhds rfl)
  let F (N : ℕ) := ⋂ n ≥ N, {a : K | f (u n) a = f x a}
  have closed (N : ℕ) : IsClosed (F N) :=
    isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ isClosed_eq (hc _) (hc _)
  have cover : ⋃ N, F N = univ := by
    refine eq_univ_of_forall fun a ↦ ?_
    obtain ⟨N, hN⟩ := eventually_atTop.1 (pointwise a)
    exact mem_iUnion.mpr ⟨N, mem_iInter₂.mpr hN⟩
  obtain ⟨N, a, haN⟩ := nonempty_interior_of_iUnion_of_closed closed cover
  let V (b : K) := {z : K | z + b ∈ interior (F N)}
  have openV (b : K) : IsOpen (V b) :=
    isOpen_interior.preimage (continuous_id.add continuous_const)
  have coverV : univ ⊆ ⋃ b, V b := by
    intro z _
    refine mem_iUnion.mpr ⟨-z + a, ?_⟩
    change z + (-z + a) ∈ interior (F N)
    rwa [add_neg_cancel_left]
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V openV coverV
  have agree : ∀ᶠ n in atTop, ∀ b ∈ s, f (u n) b = f x b :=
    (eventually_all_finset s).mpr fun b _ ↦ pointwise b
  filter_upwards [eventually_ge_atTop N, agree] with n hn hnb
  apply hf.injective
  funext z
  obtain ⟨b, hb, hz⟩ := mem_iUnion₂.mp (hs (mem_univ z))
  have he : f (u n) (z + b) = f x (z + b) :=
    mem_iInter₂.mp (interior_subset (show z + b ∈ interior (F N) from hz)) n hn
  rw [ha, ha, hnb b hb] at he
  exact add_right_cancel he

namespace BooleanCharacterGroup

/-- The compact group on which the characters are evaluated. -/
abbrev Test := ℕ → ZMod 2

/-- The coordinate characters generate an additive subgroup of the full function group. -/
def subgroup : AddSubgroup (Test → ZMod 2) :=
  AddSubgroup.closure (range fun n : ℕ ↦ fun z : Test ↦ z n)

/-- The coordinate characters and their finite sums, with the topology of pointwise convergence. -/
abbrev Space := ↥subgroup

/-- The character topology is induced by the inclusion in the product. -/
theorem inducing : IsInducing (fun x : Space ↦ x.val) := IsInducing.subtypeVal

/-- Every character in the generated subgroup is continuous. -/
theorem continuous_character (x : Space) : Continuous x.val := by
  refine AddSubgroup.closure_induction (p := fun f _ ↦ Continuous f) ?_ continuous_const
    (fun _ _ _ _ hf hg ↦ hf.add hg) (fun _ _ hf ↦ hf.neg) x.property
  rintro _ ⟨n, rfl⟩
  exact continuous_apply n

/-- Every character is additive on the test group. -/
theorem character_add (x : Space) (a b : Test) : x.val (a + b) = x.val a + x.val b := by
  refine AddSubgroup.closure_induction (p := fun f _ ↦ f (a + b) = f a + f b) ?_ ?_ ?_ ?_
    x.property
  · rintro _ ⟨n, rfl⟩
    rfl
  · simp
  · intro f g _ _ hf hg
    simp only [Pi.add_apply, hf, hg, add_add_add_comm]
  · intro f _ hf
    simp [hf, add_comm]

/-- The group is countable since it lies in the integer span of the projections. -/
theorem countable : Countable Space := by
  let p : ℕ → Test → ZMod 2 := fun n z ↦ z n
  have h : subgroup ≤ (Submodule.span ℤ (range p)).toAddSubgroup :=
    (AddSubgroup.closure_le _).mpr Submodule.subset_span
  have hcount : Countable (Submodule.span ℤ (range p)) := inferInstance
  exact countable_coe_iff.mpr ((countable_coe_iff.mp hcount).mono h)

/-- Addition and inversion are continuous in the subspace topology. -/
theorem group : AdmitsTopologicalGroupStructure Space :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

/-- A pointwise convergent sequence of these characters is eventually constant. -/
theorem sequentiallyDiscrete : SequentiallyDiscreteSpace Space :=
  sequentiallyDiscrete_of_compact_homomorphisms IsEmbedding.subtypeVal
    continuous_character character_add

/-- The character reading the given coordinate. -/
def projection (n : ℕ) : Space :=
  ⟨fun z ↦ z n, AddSubgroup.subset_closure ⟨n, rfl⟩⟩

/-- The test supported on a single coordinate distinguishes its projection from all others. -/
theorem projection_injective : Function.Injective projection := by
  intro i j h
  by_contra hij
  have e := congrFun (congrArg (fun x : Space ↦ x.val) h) (fun k ↦ if i = k then 1 else 0)
  simp [projection, hij] at e

instance : Nontrivial Space := projection_injective.nontrivial

/-- In any sequence of projections, two terms at distinct indices agree
on the finite set of tests defining a given neighbourhood of zero. -/
theorem exists_difference {U : Set Space} (hU : U ∈ 𝓝 0) (b : ℕ → ℕ) :
    ∃ i j, i ≠ j ∧ projection (b i) - projection (b j) ∈ U := by
  rw [inducing.nhds_eq_comap] at hU
  obtain ⟨W, hW, hWX⟩ := hU
  rw [nhds_pi, Filter.mem_pi'] at hW
  obtain ⟨s, V, hV, hs⟩ := hW
  obtain ⟨i, j, hij, e⟩ :=
    Finite.exists_ne_map_eq_of_infinite (fun n : ℕ ↦ fun z : s ↦ z.val (b n))
  refine ⟨i, j, hij, hWX (hs ?_)⟩
  intro z hz
  change z (b i) - z (b j) ∈ V z
  rw [show z (b i) = z (b j) from congrFun e ⟨z, hz⟩, sub_self]
  exact mem_of_mem_nhds (hV z)

/-- Adding a nonzero difference of projections to a character leaves any
prescribed finite set of test values unchanged. -/
theorem no_isolated : ¬ HasIsolatedPoint Space := by
  rintro ⟨⟨x, hx⟩⟩
  have hU : (fun y : Space ↦ x + y) ⁻¹' ({x} : Set Space) ∈ 𝓝 (0 : Space) :=
    (hx.preimage (continuous_const.add continuous_id)).mem_nhds (add_zero x)
  obtain ⟨i, j, hij, he⟩ := exists_difference hU id
  change x + (projection i - projection j) = x at he
  have hzero : projection i - projection j = 0 :=
    add_left_cancel (he.trans (add_zero x).symm)
  exact hij (projection_injective (sub_eq_zero.mp hzero))

end BooleanCharacterGroup

end TopologyByExample
