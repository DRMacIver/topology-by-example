/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.WeightBridge
public import TopologyByExample.Spaces.OmegaOne

/-!
# The product of `ℵ₁` circles has weight `ℵ₁`

The torus `𝕋^{ω₁}`, the product of `ℵ₁` copies of the circle group indexed by `OmegaOne`, is a
compact Hausdorff abelian topological group. This file computes its weight in the catalogue's
sense (`topWeight`, the least cardinality of a basis):

* it is at most `ℵ₁`, because the finite intersections of the cylinders `eval i ⁻¹' V`, with
  `i ∈ ω₁` and `V` in a countable basis of the circle, form a basis indexed by finite subsets of a
  set of size `ℵ₁` (`topWeight_le_aleph_one`);
* it is not second countable (indeed not first countable at the identity), because a countable
  family of neighbourhoods of the identity constrains only countably many coordinates
  (`not_secondCountableTopology`); hence its weight is at least `ℵ₁`.

These are standard facts, written out here by the agents; no source was read in writing this
file. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal TopologicalSpace Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2831

/-- The product of `ℵ₁` circles, indexed by `OmegaOne`. -/
abbrev Torus : Type := OmegaOne → Circle

/-- `OmegaOne` has cardinality `ℵ₁`. -/
private theorem mk_omegaOne : #OmegaOne = aleph 1 := by
  unfold OmegaOne
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- The basic open sets: finite intersections of cylinders over a countable basis of the
circle. -/
def cylinderInter (s : Finset (OmegaOne × Set Circle)) : Set Torus :=
  ⋂ p ∈ s, (fun x : Torus => x p.1) ⁻¹' p.2

/-- The finite sets of (coordinate, basic open set) pairs that index the basis. -/
def basisIndex : Set (Finset (OmegaOne × Set Circle)) :=
  {s | ∀ p ∈ s, p.2 ∈ countableBasis Circle}

/-- The finite intersections of basic cylinders form a basis of the torus. -/
theorem isTopologicalBasis_cylinderInter :
    IsTopologicalBasis (cylinderInter '' basisIndex) := by
  classical
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨s, hs, rfl⟩
    refine isOpen_biInter_finset fun p hp => ?_
    exact (isOpen_of_mem_countableBasis (hs p hp)).preimage (continuous_apply p.1)
  · intro x U hxU hU
    obtain ⟨_, ⟨V, F, hV, rfl⟩, hxS, hSU⟩ :=
      (isTopologicalBasis_pi fun _ : OmegaOne =>
        isBasis_countableBasis Circle).exists_subset_of_mem_open hxU hU
    refine ⟨cylinderInter (F.image fun i => (i, V i)), ⟨_, ?_, rfl⟩, ?_, ?_⟩
    · intro p hp
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hp
      exact hV i hi
    · simp only [cylinderInter, mem_iInter₂, mem_preimage, Finset.mem_image]
      rintro p ⟨i, hi, rfl⟩
      exact hxS i hi
    · intro y hy
      apply hSU
      intro i hi
      simp only [cylinderInter, mem_iInter₂, mem_preimage, Finset.mem_image] at hy
      exact hy (i, V i) ⟨i, hi, rfl⟩

/-- There are at most `ℵ₁` indices of basic open sets. -/
theorem mk_basisIndex_le : #basisIndex ≤ aleph 1 := by
  classical
  have hcb : (countableBasis Circle).Countable := countable_countableBasis Circle
  let g : Finset (OmegaOne × countableBasis Circle) → Finset (OmegaOne × Set Circle) :=
    fun t => t.map (Function.Embedding.prodMap (Function.Embedding.refl _)
      (Function.Embedding.subtype _))
  have hsurj : basisIndex ⊆ range g := by
    intro s hs
    refine ⟨s.attach.image fun p => (p.val.1, ⟨p.val.2, hs p.val p.property⟩), ?_⟩
    ext q
    simp only [g, Finset.mem_map, Finset.mem_image, Finset.mem_attach, true_and,
      Function.Embedding.prodMap, Function.Embedding.coeFn_mk, Prod.exists]
    constructor
    · rintro ⟨i, v, ⟨p, hp⟩, rfl⟩
      simp only [Prod.mk.injEq] at hp
      obtain ⟨rfl, rfl⟩ := hp
      exact p.property
    · intro hq
      exact ⟨q.1, ⟨q.2, hs q hq⟩, ⟨⟨q, hq⟩, rfl⟩, rfl⟩
  have : Nonempty (countableBasis Circle) := by
    obtain ⟨t, ht, -⟩ := mem_sUnion.1
      ((isBasis_countableBasis Circle).sUnion_eq.symm ▸ mem_univ (1 : Circle))
    exact ⟨⟨t, ht⟩⟩
  calc #basisIndex ≤ #(range g) := Cardinal.mk_le_mk_of_subset hsurj
    _ ≤ #(Finset (OmegaOne × countableBasis Circle)) := Cardinal.mk_range_le
    _ = #(OmegaOne × countableBasis Circle) := Cardinal.mk_finset_of_infinite _
    _ ≤ aleph 1 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_omegaOne]
      calc aleph 1 * #(countableBasis Circle) ≤ max (aleph 1) #(countableBasis Circle) :=
            Cardinal.mul_le_max_of_aleph0_le_left Cardinal.aleph0_lt_aleph_one.le
        _ ≤ aleph 1 := max_le le_rfl
            ((Cardinal.mk_le_aleph0_iff.2 hcb.to_subtype).trans Cardinal.aleph0_lt_aleph_one.le)

/-- The weight of the torus `𝕋^{ω₁}` is at most `ℵ₁`. -/
theorem topWeight_le_aleph_one : topWeight Torus ≤ aleph 1 := by
  unfold topWeight
  refine (csInf_le'
    (s := {κ : Cardinal.{0} | ∃ B : Set (Set Torus), IsTopologicalBasis B ∧ #B = κ})
    (a := #(cylinderInter '' basisIndex)) ?_).trans ?_
  · exact ⟨_, isTopologicalBasis_cylinderInter, rfl⟩
  · exact Cardinal.mk_image_le.trans mk_basisIndex_le

/-- The torus `𝕋^{ω₁}` is not first countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Torus := by
  classical
  intro h
  obtain ⟨c, hc⟩ : ∃ c : Circle, c ≠ 1 := by
    refine ⟨Circle.exp Real.pi, fun h' => ?_⟩
    obtain ⟨n, hn⟩ := Circle.exp_eq_one.1 h'
    have h2 : (1 : ℝ) = 2 * n := by
      have hpi : Real.pi ≠ 0 := Real.pi_pos.ne'
      have : Real.pi * (1 - 2 * n) = 0 := by linarith
      rcases mul_eq_zero.1 this with h | h
      · exact absurd h hpi
      · linarith
    have : (1 : ℤ) = 2 * n := by exact_mod_cast h2
    omega
  obtain ⟨s, hs⟩ := (𝓝 (1 : Torus)).exists_antitone_basis
  have hbox : ∀ n, ∃ F : Finset OmegaOne, ∀ y : Torus, (∀ i ∈ F, y i = 1) → y ∈ s n := by
    intro n
    obtain ⟨_, ⟨V, F, hV, rfl⟩, hxS, hSU⟩ :=
      (isTopologicalBasis_pi fun _ : OmegaOne =>
        isTopologicalBasis_opens (α := Circle)).mem_nhds_iff.1 (hs.mem n)
    refine ⟨F, fun y hy => hSU fun i hi => ?_⟩
    rw [hy i hi]
    exact hxS i hi
  choose F hF using hbox
  obtain ⟨i, hi⟩ : ∃ i : OmegaOne, i ∉ ⋃ n, (F n : Set OmegaOne) := by
    by_contra h'
    push Not at h'
    exact not_countable_univ
      (eq_univ_of_forall h' ▸ countable_iUnion fun n => (F n).countable_toSet)
  have hnhd : (fun x : Torus => x i) ⁻¹' {c}ᶜ ∈ 𝓝 (1 : Torus) :=
    (isOpen_compl_singleton.preimage (continuous_apply i)).mem_nhds (by simpa using hc.symm)
  obtain ⟨n, -, hn⟩ := hs.toHasBasis.mem_iff.1 hnhd
  have hy : Function.update (1 : Torus) i c ∈ s n := hF n _ fun j hj => by
    have hji : j ≠ i := fun h => hi (mem_iUnion.2 ⟨n, h ▸ hj⟩)
    simp [Function.update_of_ne hji]
  simpa using hn hy

/-- The torus `𝕋^{ω₁}` is not second countable. -/
theorem not_secondCountableTopology : ¬ SecondCountableTopology Torus := fun _ =>
  not_firstCountableTopology inferInstance

/-- The weight of the torus `𝕋^{ω₁}` is exactly `ℵ₁`. -/
theorem topWeight_eq_aleph_one : topWeight Torus = aleph 1 :=
  le_antisymm topWeight_le_aleph_one
    (not_lt.1 fun h => not_secondCountableTopology (CompactAbelian.topWeight_lt_aleph_one_iff.1 h))

end TopologyByExample.OpenProblems.Solutions.TbeOp2831
