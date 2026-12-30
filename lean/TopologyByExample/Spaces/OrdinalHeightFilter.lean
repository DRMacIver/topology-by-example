/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.StarSeparated

/-!
# An ordinal plank with one point of high character

An extra point on an ω-bounded plank uses an ordinal cutoff and a
separate height cutoff in each of continuum many columns. Countably
many points stay in a compact part of the plank, but a diagonal choice
of heights defeats every proposed base of size at most continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OrdinalHeightFilter

/-- The discrete collection of columns, each of countable height. -/
abbrev Columns := WithDiscreteTopology (ℝ × ℕ)

/-- The plank before adjoining the extra point. -/
abbrev Plank := OmegaOne × OnePoint Columns

/-- Add one point to the plank. -/
inductive Space
  | old (x : Plank)
  | tip

open Space

/-- An ordinal tail times the upper parts of the discrete columns. -/
def strip (b : OmegaOne) (f : ℝ → ℕ) : Set Plank :=
  Ioi b ×ˢ (OnePoint.some '' {d : Columns | f d.ofTopology.1 ≤ d.ofTopology.2})

private theorem strip_anti {b b' : OmegaOne} {f f' : ℝ → ℕ} (hb : b ≤ b') (hf : f ≤ f') :
    strip b' f' ⊆ strip b f := by
  rintro x ⟨ha, d, hd, he⟩
  exact ⟨hb.trans_lt ha, d, (hf _).trans hd, he⟩

/-- Open sets containing the tip must include a whole strip. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (tip ∈ U → ∃ b f, strip b f ⊆ old ⁻¹' U)
  isOpen_univ := ⟨by simp, fun _ ↦ ⟨⊥, 0, fun _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ h k := by
    refine ⟨h.1.inter k.1, fun ht ↦ ?_⟩
    obtain ⟨b, f, hf⟩ := h.2 ht.1
    obtain ⟨c, g, hg⟩ := k.2 ht.2
    refine ⟨b ⊔ c, f ⊔ g, fun x hx ↦ ?_⟩
    exact ⟨hf (strip_anti le_sup_left le_sup_left hx), hg (strip_anti le_sup_right le_sup_right hx)⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h _ hU).1
    intro ht
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp ht
    obtain ⟨b, f, hf⟩ := (h _ hU).2 hu
    exact ⟨b, f, hf.trans (preimage_mono (subset_sUnion_of_mem hU))⟩

/-- The extra point is distinct from the old points. -/
theorem nontrivial : Nontrivial Space :=
  ⟨old (⊥, OnePoint.infty), tip, by simp⟩

private theorem old_injective : Function.Injective old := fun _ _ h ↦ Space.old.inj h

private theorem old_open : IsOpenMap old := by
  intro U hU
  exact ⟨by rwa [preimage_image_eq _ old_injective], by simp⟩

/-- The basic neighbourhood of the tip given by a strip. -/
private def basic (b : OmegaOne) (f : ℝ → ℕ) : Set Space :=
  insert tip (old '' strip b f)

private theorem basic_trace (b : OmegaOne) (f : ℝ → ℕ) :
    old ⁻¹' basic b f = strip b f := by
  ext x
  simp [basic]

private theorem basic_open (b : OmegaOne) (f : ℝ → ℕ) : IsOpen (basic b f) := by
  constructor
  · rw [basic_trace]
    exact isOpen_Ioi.prod (OnePoint.isOpen_image_coe.mpr (isOpen_discrete _))
  · exact fun _ ↦ ⟨b, f, (basic_trace b f).symm.subset⟩

private theorem separate (x : Plank) :
    ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧ old x ∈ U ∧ tip ∈ V ∧ Disjoint U V := by
  refine ⟨old '' (Iic x.1 ×ˢ univ), basic x.1 0,
    old_open _ ((OmegaOne.isOpen_Iic x.1).prod isOpen_univ), basic_open _ _,
    ⟨x, ⟨mem_Iic.mpr le_rfl, mem_univ _⟩, rfl⟩, mem_insert _ _, ?_⟩
  rw [disjoint_left]
  rintro _ ⟨y, hy, rfl⟩ h
  have ht : y ∈ strip x.1 0 := (basic_trace _ _).subset h
  exact (mem_Iic.mp hy.1).not_gt (mem_Ioi.mp ht.1)

/-- The ordinal cutoff separates the tip from each old point. -/
theorem t2 : T2Space Space := by
  constructor
  rintro (x | _) (y | _) h
  · obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
      t2_separation (show x ≠ y from fun e ↦ h (congrArg old e))
    exact ⟨_, _, old_open _ hu, old_open _ hv, mem_image_of_mem _ hx,
      mem_image_of_mem _ hy, disjoint_image_of_injective old_injective hd⟩
  · exact separate x
  · obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := separate y
    exact ⟨V, U, hv, hu, hy, hx, hd.symm⟩
  · exact (h rfl).elim

/-- Every countable subset lies in a compact initial part together with the tip. -/
theorem omegaBounded (S : Set Space) (hs : S.Countable) : IsCompact (closure S) := by
  let := t2
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ((hs.preimage old_injective).image Prod.fst)
  have ho : Continuous old := continuous_def.mpr fun _ hu ↦ hu.1
  have hc : IsCompact (insert tip (old '' (Iic b ×ˢ univ))) :=
    (((OmegaOne.isCompact_Iic b).prod isCompact_univ).image ho).insert _
  refine hc.of_isClosed_subset isClosed_closure (closure_minimal ?_ hc.isClosed)
  rintro (x | _) hx
  · exact mem_insert_of_mem _ ⟨x, ⟨hb ⟨x, hx, rfl⟩, mem_univ _⟩, rfl⟩
  · exact mem_insert _ _

/-- Countable compactness gives finite point stars. -/
theorem stronglyStarCompact : StarCover.StronglyStarCompact Space := by
  let := countablyCompactSpace_of_omegaBounded omegaBounded
  exact StarCover.StronglyStarCompact.of_countablyCompact

/-- There are at most continuum many points in the extended plank. -/
theorem cardinalityAtMostContinuum : #Space ≤ 𝔠 := by
  let e : Space ≃ Option Plank :=
    { toFun := fun x ↦ match x with
        | old y => some y
        | tip => none
      invFun := fun x ↦ match x with
        | some y => old y
        | none => tip
      left_inv := by rintro (_ | _) <;> rfl
      right_inv := by rintro (_ | _) <;> rfl }
  have hc : #Columns = 𝔠 := by
    let h : Columns ≃ ℝ × ℕ :=
      ⟨WithTopology.ofTopology, WithTopology.toTopology ⊥, fun _ ↦ rfl, fun _ ↦ rfl⟩
    rw [mk_congr h, mk_prod, lift_id, lift_id, mk_real, mk_nat, continuum_mul_aleph0]
  have hα : #(OnePoint Columns) = 𝔠 := by
    change #(Option Columns) = 𝔠
    rw [mk_option, hc, add_one_eq aleph0_le_continuum]
  rw [mk_congr e, mk_option, mk_prod, lift_id, lift_id, Cardinals.Standard.mk_omegaOne, hα]
  exact (add_le_add (mul_le_mul' aleph_one_le_continuum le_rfl) le_rfl).trans_eq
    (by rw [continuum_mul_self, add_one_eq aleph0_le_continuum])

/-- Assign a different column to each basic neighbourhood of the tip and
raise the height threshold there by one. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  intro h
  obtain ⟨B, hB, hc⟩ := h.out
  let T := {U ∈ B | tip ∈ U}
  have hT : #T ≤ #ℝ :=
    (mk_le_mk_of_subset (show T ⊆ B from fun _ h ↦ h.1)).trans (hc.trans_eq mk_real.symm)
  obtain ⟨e⟩ := hT
  choose b f hf using fun U : T ↦ (hB.isOpen U.property.1).2 U.property.2
  let g : ℝ → ℕ := Function.extend e (fun U ↦ f U (e U) + 1) 0
  obtain ⟨V, hv, ht, hs⟩ := hB.exists_subset_of_mem_open
    (show tip ∈ basic ⊥ g from mem_insert _ _) (basic_open _ _)
  let U : T := ⟨V, hv, ht⟩
  obtain ⟨a, ha⟩ := exists_gt (b U)
  let d : Columns := WithTopology.toTopology ⊥ (e U, f U (e U))
  have hx : (a, ↑d) ∈ strip (b U) (f U) := ⟨ha, d, le_refl (f U (e U)), rfl⟩
  have hy : (a, ↑d) ∈ strip ⊥ g := (basic_trace _ _).subset (hs (hf U hx))
  obtain ⟨d', hd, he⟩ := hy.2
  obtain rfl := OnePoint.coe_injective he
  change g (e U) ≤ f U (e U) at hd
  rw [show g (e U) = f U (e U) + 1 from e.injective.extend_apply _ _ U] at hd
  exact (Nat.not_succ_le_self _) hd

end TopologyByExample.OrdinalHeightFilter
