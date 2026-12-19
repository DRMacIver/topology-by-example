/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LargeCirclePower
import TopologyByExample.Theorems.PuncturedPlane
import TopologyByExample.Theorems.SparseTwin007
import all TopologyByExample.Theorems.ContinuumPowerCDH

/-!
# Cylinders over circle powers

The product of a circle power with the real line embeds as an open subspace
of a circle power with one extra coordinate. It inherits strong local
homogeneity. The continuum power obstruction to countable dense homogeneity
survives on the cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.CirclePowerCylinder

/-- The cylinder over the circle power indexed by ι. -/
abbrev Space (ι : Type*) := (ι → Circle) × ℝ

variable {ι : Type*}

/-- Strong local homogeneity passes to the open chart in the extra circle coordinate. -/
theorem slh : StronglyLocallyHomogeneousSpace (Space ι) := by
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  let f : (ι ⊕ Unit → Circle) ≃ₜ (ι → Circle) × Circle :=
    (_root_.Homeomorph.sumPiEquivProdPi ι Unit (fun _ ↦ Circle)).trans
      ((_root_.Homeomorph.refl _).prodCongr (_root_.Homeomorph.funUnique Unit Circle))
  have : StronglyLocallyHomogeneousSpace ((ι → Circle) × Circle) :=
    (Homeomorph.stronglyLocallyHomogeneousSpace_iff f).mp LargeCirclePower.slh
  have h : IsOpenEmbedding (Prod.map (id : (ι → Circle) → _) (fun t : ℝ ↦ e t)) :=
    IsOpenEmbedding.id.prodMap (e.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe)
  exact (Homeomorph.stronglyLocallyHomogeneousSpace_iff h.isEmbedding.toHomeomorph).mpr
    (HomeoGroups.slh_open h.isOpen_range)

/-- A countable local base cannot restrict all the circle coordinates. -/
theorem not_first [Uncountable ι] : ¬FirstCountableTopology (Space ι) := by
  classical
  intro h
  have : FirstCountableTopology (ι → Circle) :=
    (isEmbedding_prodMkLeft (X := ι → Circle) (0 : ℝ)).firstCountableTopology
  let z : ι → Circle := fun _ ↦ 1
  obtain ⟨U, hu, hb⟩ := (nhds_basis_opens z).exists_antitone_subbasis
  choose F V hv hs using fun n ↦ isOpen_pi_iff.mp (hu n).2 z (hu n).1
  have hc : (⋃ n, (F n : Set ι)).Countable := countable_iUnion fun n ↦
    (F n).finite_toSet.countable
  obtain ⟨a, _, ha⟩ := not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  have ho : {f : ι → Circle | f a ≠ -1} ∈ 𝓝 z :=
    (isClosed_singleton.isOpen_compl.preimage (continuous_apply a)).mem_nhds Circle.one_ne_neg_one
  obtain ⟨n, _, hn⟩ := hb.toHasBasis.mem_iff.mp ho
  let y : ι → Circle := Function.update z a (-1)
  have hy : y ∈ U n := by
    apply hs n
    intro i hi
    have hia : i ≠ a := fun h ↦ ha (mem_iUnion.mpr ⟨n, h ▸ hi⟩)
    simpa only [y, Function.update_of_ne hia] using (hv n i hi).2
  exact hn hy (Function.update_self ..)

/-- Failure of first countability in the cylinder over the continuum power. -/
theorem continuum_not_first : ¬ FirstCountableTopology (Space unitInterval) := by
  have : Uncountable unitInterval := aleph0_lt_mk_iff.mp
    (by rw [mk_unitInterval]; exact aleph0_lt_continuum)
  exact not_first

/-- Failure of first countability when the index set is the power set of the line. -/
theorem large_not_first : ¬ FirstCountableTopology (Space (Set ℝ)) := by
  have : Uncountable (Set ℝ) := (singleton_injective (α := ℝ)).uncountable
  exact not_first

/-- A continuum power times a separable nonempty factor has a countable dense set containing a
point that no sequence of the remaining points approaches, and another in
which every point is approached by such a sequence. -/
theorem product_not_cdh {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nontrivial X] [T1Space X] [SeparableSpace X] [Nonempty Y] [SeparableSpace Y] :
    ¬CountableDenseHomogeneousSpace ((unitInterval → X) × Y) := by
  obtain ⟨e⟩ : Nonempty (unitInterval ↪ ℕ → Bool) := (Cardinal.le_def _ _).mp (by
    rw [← power_def, mk_bool, mk_nat, two_power_aleph0, mk_unitInterval])
  have : SeparableSpace (unitInterval → X) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨d, hd⟩ := exists_dense_seq (unitInterval → X)
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨A, ha, hda, hno⟩ := ContinuumPower.obstruction a b hab d hd
  obtain ⟨B, hb, hdb, hall⟩ := ContinuumPower.approximants a b hab d hd
  obtain ⟨Q, hq, hdq⟩ := exists_countable_dense Y
  obtain ⟨q⟩ := ‹Nonempty Y›
  let x : (unitInterval → X) × Y := (fun _ ↦ a, q)
  intro h
  obtain ⟨g, hg⟩ := h.out (insert x (A ×ˢ Q)) (B ×ˢ Q)
    ((ha.prod hq).insert x) ((hda.prod hdq).mono (subset_insert _ _)) (hb.prod hq) (hdb.prod hdq)
  have hx : g x ∈ B ×ˢ Q := hg ▸ mem_image_of_mem g (mem_insert x _)
  obtain ⟨u, hu, ht⟩ := hall (g x).1 hx.1
  let v (n : ℕ) : (unitInterval → X) × Y := (u n, (g x).2)
  have hv : Tendsto v atTop (𝓝 (g x)) := ht.prodMk_nhds tendsto_const_nhds
  apply hno (fun n ↦ (g.symm (v n)).1)
  · intro n
    have hm : v n ∈ g '' insert x (A ×ˢ Q) := hg.symm ▸ (show v n ∈ B ×ˢ Q from
      ⟨(hu n).1, hx.2⟩)
    obtain ⟨z, hz, he⟩ := hm
    rcases hz with rfl | hz
    · exact False.elim ((hu n).2 (congrArg Prod.fst he.symm))
    · rw [← he, g.symm_apply_apply]
      exact hz.1
  · have hm := g.symm.continuous.continuousAt.tendsto.comp hv
    rw [g.symm_apply_apply] at hm
    exact hm.fst_nhds

/-- The continuum power of the circle times a line fails countable dense homogeneity. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace (Space unitInterval) := by
  have := Circle.nontrivial
  exact product_not_cdh

end TopologyByExample.CirclePowerCylinder
