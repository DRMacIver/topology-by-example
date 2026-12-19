/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Products of Fréchet–Urysohn groups with first-countable spaces

Translations by a sequence approaching the identity force a sequence
through a decreasing family of sets accumulating at the same point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.FrechetJoin

open TopologicalSpace

variable {G : Type*} [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G]
  [T2Space G] [FrechetUrysohnSpace G]

omit [T2Space G] in
private theorem approaching (h : ¬DiscreteTopology G) :
    ∃ d : ℕ → G, (∀ n, d n ≠ 0) ∧ Tendsto d atTop (𝓝 0) := by
  have hz : (0 : G) ∈ closure ({0}ᶜ : Set G) := by
    by_contra hn
    have ho : IsOpen ({0} : Set G) := by
      apply isOpen_iff_mem_nhds.mpr
      rintro x (rfl : x = 0)
      rw [closure_compl] at hn
      exact mem_interior_iff_mem_nhds.mp (notMem_compl_iff.mp hn)
    exact h (discreteTopology_of_isOpen_singleton_zero ho)
  exact FrechetUrysohnSpace.closure_subset_seqClosure _ hz

private theorem diagonal {x : G} {A : ℕ → Set G} (h : ¬DiscreteTopology G)
    (hx : ∀ n, x ∈ closure (A n)) :
    ∃ (k : ℕ → ℕ) (u : ℕ → G), Tendsto k atTop atTop ∧ Tendsto u atTop (𝓝 x) ∧
      ∀ i, u i ∈ A (k i) := by
  obtain ⟨d, hd, ht⟩ := approaching h
  have ht' : Tendsto (fun n ↦ d n + x) atTop (𝓝 x) := by
    simpa only [zero_add] using ht.add_const x
  have hne (n) : d n + x ≠ x := fun he ↦ hd n (add_right_cancel (he.trans (zero_add x).symm))
  choose U W hu hw he using fun n ↦ t2_separation_nhds (hne n)
  let B := ⋃ n, U n ∩ ((d n + ·) '' A n)
  have hx' : x ∈ closure B := by
    apply isClosed_closure.mem_of_tendsto ht'
    apply Eventually.of_forall
    intro n
    apply mem_closure_iff_nhds.mpr
    intro N hN
    have hp : (d n + ·) ⁻¹' (N ∩ U n) ∈ 𝓝 x :=
      (continuous_const_add (d n)).continuousAt (inter_mem hN (hu n))
    obtain ⟨z, ⟨hzN, hzu⟩, hz⟩ := mem_closure_iff_nhds.mp (hx n) _ hp
    exact ⟨d n + z, hzN, mem_iUnion.mpr ⟨n, hzu, z, hz, rfl⟩⟩
  obtain ⟨z, hz, hz'⟩ := FrechetUrysohnSpace.closure_subset_seqClosure B hx'
  choose k hk using fun i ↦ mem_iUnion.mp (hz i)
  have hl : Tendsto k atTop atTop := by
    refine tendsto_atTop.mpr fun n ↦ ?_
    have hW : ∀ᶠ i in atTop, ∀ m ∈ Iio n, z i ∈ W m :=
      (eventually_all_finite (finite_Iio n)).mpr fun m _ ↦ hz'.eventually (hw m)
    exact hW.mono fun i hi ↦ not_lt.mp fun h' ↦
      disjoint_left.mp (he (k i)) (hk i).1 (hi (k i) h')
  refine ⟨k, fun i ↦ -(d (k i)) + z i, hl, ?_, ?_⟩
  · simpa only [neg_zero, zero_add, comp_def] using (ht.comp hl).neg.add hz'
  intro i
  obtain ⟨u, hu, he⟩ := (hk i).2
  change d (k i) + u = z i at he
  change -d (k i) + z i ∈ _
  rw [← he, neg_add_cancel_left]
  exact hu

/-- A Hausdorff Fréchet–Urysohn group times a first-countable space is
Fréchet–Urysohn. The group is written additively and need not be commutative. -/
theorem product_first_countable {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y] :
    FrechetUrysohnSpace (G × Y) := by
  by_cases h : DiscreteTopology G
  · infer_instance
  refine ⟨fun S ⟨x, y⟩ hxy ↦ ?_⟩
  obtain ⟨V, hV⟩ := (𝓝 y).exists_antitone_basis
  let A (n : ℕ) := {z : G | ∃ w ∈ V n, (z, w) ∈ S}
  have hx : ∀ n, x ∈ closure (A n) := by
    intro n
    apply mem_closure_iff_nhds.mpr
    intro N hN
    obtain ⟨p, hp, hp'⟩ := mem_closure_iff_nhds.mp hxy _ (prod_mem_nhds hN (hV.mem n))
    exact ⟨p.1, hp.1, p.2, hp.2, hp'⟩
  obtain ⟨k, u, hk, hu, ha⟩ := diagonal h hx
  choose v hv hs using ha
  have hv' : Tendsto v atTop (𝓝 y) := by
    apply hV.toHasBasis.tendsto_right_iff.mpr
    intro n _
    exact (hk.eventually (eventually_ge_atTop n)).mono fun i hi ↦ hV.antitone hi (hv i)
  exact ⟨fun i ↦ (u i, v i), hs, hu.prodMk_nhds hv'⟩

section

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [T2Space X] [FrechetUrysohnSpace X] [AdmitsTopologicalGroupStructure X]
  [FirstCountableTopology Y]

/-- Transfer to a product when the left factor admits a suitable group structure. -/
theorem product_group_left : FrechetUrysohnSpace (X × Y) := by
  obtain ⟨_, _⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have : T2Space (Additive X) := ‹T2Space X›
  have : FrechetUrysohnSpace (Additive X) := ‹FrechetUrysohnSpace X›
  exact product_first_countable (G := Additive X) (Y := Y)

/-- Transfer to a product when the right factor admits a suitable group structure. -/
theorem product_group_right : FrechetUrysohnSpace (Y × X) := by
  have : FrechetUrysohnSpace (X × Y) := product_group_left
  exact (Homeomorph.prodComm Y X).isInducing.frechetUrysohnSpace

end

end TopologyByExample.FrechetJoin
