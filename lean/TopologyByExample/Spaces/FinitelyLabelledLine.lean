/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LayeredTopology
public import TopologyByExample.Operators.WidelyConnectedRefinements
public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.AlmostHereditarilyLindelof
public import TopologyByExample.Theorems.OmegaResolvable

/-!
# A finitely labelled line

Label a real number by itself together with a finite set of real numbers,
choosing the additional labels so that each finite list occurs densely.
The size of the gap between a point and the other members of its label
gives a countable cover by closed discrete sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LabelLine

/-- The label at a point includes the point itself. -/
def label (x : ℝ) : Finset ℝ := insert x ((exists_dense_labelling ℝ).choose x)

/-- The real line with open tests for label membership. -/
abbrev Space := Layered label

instance : Nontrivial Space :=
  ⟨⟨0⟩, ⟨1⟩, fun h ↦ zero_ne_one (congrArg Layered.base h)⟩

/-- Test for a finite subset of the label over a given ordinary set. -/
def patch (V : Set ℝ) (F : Finset ℝ) : Set Space :=
  {x | x.base ∈ V ∧ F ⊆ label x.base}

theorem isOpen_patch {V : Set ℝ} (ho : IsOpen V) (F : Finset ℝ) :
    IsOpen (patch V F) :=
  Layered.isOpen_above ho F

private theorem hit {V : Set ℝ} (ho : IsOpen V) (hn : V.Nonempty) (F : Finset ℝ) :
    (patch V F).Nonempty := by
  obtain ⟨x, hx, he⟩ := ((exists_dense_labelling ℝ).choose_spec F).inter_open_nonempty _ ho hn
  change (exists_dense_labelling ℝ).choose x = F at he
  subst F
  exact ⟨⟨x⟩, hx, Finset.subset_insert _ _⟩

/-- The test for a label has dense trace on every ordinary open set. -/
theorem mem_closure_patch {V : Set ℝ} (ho : IsOpen V) (F : Finset ℝ)
    {x : Space} (hx : x.base ∈ V) : x ∈ closure (patch V F) := by
  refine Layered.mem_closure_iff'.mpr fun W hw hxw ↦ ?_
  obtain ⟨y, ⟨hy, hyw⟩, hf⟩ := hit (ho.inter hw) ⟨x.base, hx, hxw⟩ (F ∪ label x.base)
  exact ⟨y, ⟨hy, (Finset.union_subset_iff.mp hf).1⟩, hyw, (Finset.union_subset_iff.mp hf).2⟩

private theorem thick {U : Set Space} (ho : IsOpen U) {x} (hx : x ∈ U) :
    ∃ V : Set ℝ, IsOpen V ∧ x.base ∈ V ∧ Layered.base ⁻¹' V ⊆ closure U := by
  obtain ⟨V, hv, hxv, hs⟩ := Layered.isOpen_iff.mp ho x hx
  have ht : patch V (label x.base) ⊆ U := fun y hy ↦ hs y hy.1 hy.2
  exact ⟨V, hv, hxv, fun _ hy ↦ closure_mono ht (mem_closure_patch hv _ hy)⟩

private theorem ordinary_open {U : Set Space} (hu : IsClopen U) :
    IsOpen (Layered.mk ⁻¹' U) := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨V, hv, hxv, hs⟩ := thick hu.isOpen hx
  rw [hu.isClosed.closure_eq] at hs
  exact ⟨V, fun y hy ↦ hs (show (Layered.mk y : Space) ∈ _ from hy), hv, hxv⟩

theorem preconnectedSpace : PreconnectedSpace Space := by
  refine preconnectedSpace_iff_clopen.mpr fun s hs ↦ ?_
  have hc : IsClopen (Layered.mk ⁻¹' s) :=
    ⟨isOpen_compl_iff.mp (ordinary_open hs.compl), ordinary_open hs⟩
  have hsurj := (Layered.equiv label).symm.surjective
  exact (isClopen_iff.mp hc).imp
    (fun h ↦ hsurj.preimage_injective (h.trans preimage_empty.symm))
    fun h ↦ hsurj.preimage_injective (h.trans preimage_univ.symm)

/-- The two ordinary rays witness disconnection at every point. -/
theorem cutPointSpace : CutPointSpace Space := by
  let := preconnectedSpace
  exact cutPointSpace_of_continuous_equiv_real (Layered.equiv label) Layered.continuous_base

theorem compression : SeparableCompression Space :=
  .of_injection Layered.continuous_base Layered.base_injective

theorem almostHereditarilyLindelof : AlmostHereditarilyLindelof Space := by
  intro C ho
  choose U hu hx using fun x : ⋃₀ C ↦ mem_sUnion.mp x.property
  choose V hv hy hs using fun x ↦ thick (ho _ (hu x)) (hx x)
  obtain ⟨T, ht, he⟩ := eq_open_union_countable V hv
  refine ⟨U '' T, image_subset_iff.mpr (fun i _ ↦ hu i), ht.image _, fun x h ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (he.symm.subset (mem_iUnion.mpr ⟨⟨x, h⟩, hy _⟩))
  exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hi, hs i hxi⟩

theorem not_separable : ¬ SeparableSpace Space := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Space
  have hu : (⋃ z ∈ D, (label z.base : Set ℝ)) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨z, hz, hzd⟩ := hd.inter_open_nonempty _
      (isOpen_patch isOpen_univ {x}) (hit isOpen_univ univ_nonempty _)
    exact mem_iUnion₂.mpr ⟨z, hzd, hz.2 (Finset.mem_singleton_self _)⟩
  exact not_countable_univ (α := ℝ) (hu ▸ hc.biUnion fun z _ ↦ (label z.base).countable_toSet)

theorem sigmaPointFinite : HasSigmaPointFiniteBase Space := by
  obtain ⟨V, hv, -⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
    (mem_univ (0 : ℝ)) isOpen_univ
  obtain ⟨B, he⟩ := (countable_countableBasis ℝ).exists_eq_range ⟨V, hv⟩
  have hb := isBasis_countableBasis ℝ
  rw [he] at hb
  refine ⟨fun n ↦ range (patch (B n)), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · intro U hu
    obtain ⟨n, F, rfl⟩ := mem_iUnion.mp hu
    exact isOpen_patch (hb.isOpen (mem_range_self n)) F
  · intro x U hx hu
    obtain ⟨W, hw, hxw, hs⟩ := Layered.isOpen_iff.mp hu x hx
    obtain ⟨_, ⟨n, rfl⟩, hxn, ht⟩ := hb.exists_subset_of_mem_open hxw hw
    exact ⟨_, mem_iUnion.mpr ⟨n, label x.base, rfl⟩, ⟨hxn, Finset.Subset.refl _⟩,
      fun y h ↦ hs y (ht h.1) h.2⟩
  · intro n x
    refine ((label x.base).powerset.finite_toSet.image (patch (B n))).subset ?_
    rintro _ ⟨⟨F, rfl⟩, hx⟩
    exact ⟨F, Finset.mem_powerset.mpr hx.2, rfl⟩

/-- Separate points by a fixed lower bound on the gap to the rest of the label. -/
theorem sigmaClosedDiscrete : SigmaClosedDiscreteSpace Space := by
  let D (n : ℕ) := {x : Space | ∀ y ∈ label x.base, dist x.base y < 1 / (n + 1 : ℝ) → y = x.base}
  refine ⟨D, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · let S := (label x.base : Set ℝ) \ {x.base}
    have hc : IsClosed S := (label x.base).finite_toSet.sdiff.isClosed
    obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (hc.isOpen_compl.mem_nhds
      (show x.base ∈ Sᶜ from fun h ↦ h.2 rfl))
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    refine mem_iUnion.mpr ⟨n, fun y hy h ↦ ?_⟩
    by_contra he
    exact hs (Metric.mem_ball.mpr ((dist_comm _ _).trans_lt (h.trans hn))) ⟨hy, he⟩
  · refine isClosed_and_discrete_iff.mpr fun z ↦ disjoint_principal_right.mpr ?_
    have hp : 0 < 1 / (n + 1 : ℝ) := by positivity
    refine mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr
      ⟨patch (Metric.ball z.base _) {z.base},
        (isOpen_patch Metric.isOpen_ball _).mem_nhds
          ⟨Metric.mem_ball_self hp, Finset.singleton_subset_iff.mpr (Finset.mem_insert_self _ _)⟩,
        ?_⟩
    rintro y ⟨hy, hz⟩ hd
    exact hz (Layered.base_injective (hd z.base (hy.2 (Finset.mem_singleton_self _))
      (Metric.mem_ball.mp hy.1)).symm)

/-- Group points by the size of the auxiliary label. -/
theorem omegaResolvable : OmegaResolvableSpace Space := by
  let f := (exists_dense_labelling ℝ).choose
  let c (x : Space) := (Nat.unpair (f x.base).card).1
  refine ⟨fun i ↦ c ⁻¹' {i}, fun i ↦ dense_iff_inter_open.mpr ?_, ?_⟩
  · intro U hu hn
    obtain ⟨x, hx⟩ := hn
    obtain ⟨V, hv, hxv, hs⟩ := Layered.isOpen_iff.mp hu x hx
    obtain ⟨T, ht, hsub, he⟩ := exists_superset_ncard_eq (label x.base).finite_toSet
      (Nat.right_le_pair i _)
    obtain ⟨y, hy, hf⟩ := ((exists_dense_labelling ℝ).choose_spec ht.toFinset).inter_open_nonempty
      V hv ⟨x.base, hxv⟩
    change f y = ht.toFinset at hf
    refine ⟨⟨y⟩, hs _ hy ?_, ?_⟩
    · change label x.base ⊆ insert y (f y)
      rw [hf]
      exact Finset.Subset.trans (fun _ hz ↦ ht.mem_toFinset.mpr (hsub hz))
        (Finset.subset_insert _ _)
    · change (Nat.unpair (f y).card).1 = i
      rw [hf, ← ncard_eq_toFinset_card T ht, he, Nat.unpair_pair]
  exact fun i j hij ↦ (disjoint_singleton.mpr hij).preimage c

end TopologyByExample.LabelLine
