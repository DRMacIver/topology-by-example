/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Int.Order.Basic
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Order.CompleteLatticeIntervals
public import Mathlib.Order.PiLex
public import Mathlib.SetTheory.Cardinal.Cofinality.Basic
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Order.Compact
public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.ConsolidatedPart05
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.ConsolidatedPart02
public import TopologyByExample.Forcing.Examples.BucketDGCH
public import TopologyByExample.Forcing.Examples.HigherSouslinGCH
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.MengerNonSigmaCompactRealSet
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.SparseGapGrid
import all TopologyByExample.Spaces.SparseGapGrid
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.EventualBounds

/-!
# `TopologyByExample.Cardinals.ConsolidatedPart06`

Consolidated from 20 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Cardinals.LargePowerTail
section _Consolidated_001

/-!
# Final segments in a cube of smaller weight

For every successor cardinal λ between the continuum and its power set,
choose λ distinct points in the Cantor cube of weight continuum, with λ
points in each basic open set. Refinement by final segments of the chosen
enumeration preserves the countable chain condition and raises the density
to λ while keeping character and Lindelöf degree at most the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set Function

namespace TopologyByExample.Cardinals

/-- Enumerate every finite prescription cofinally often. Encode the index
on infinitely many copies of each coordinate, so that the prescribed finite
changes still leave an injective map. -/
theorem exists_cofinal_cube_embedding {κ μ : Cardinal.{0}} (hm : ℵ₀ ≤ μ) (hk : μ ≤ κ)
    (hs : Order.succ κ ≤ 2 ^ μ) :
    ∃ φ : SuccOrdIdx κ ↪ CantorCube μ, ∀ V : Set (CantorCube μ), IsOpen V → V.Nonempty →
      ∀ α : SuccOrdIdx κ, ∃ β ≥ α, φ β ∈ V := by
  classical
  have hmk : #(SuccOrdIdx κ) ≤ #(CantorCube μ) := by
    rw [mk_succOrdIdx]
    simpa [CantorCube] using hs
  obtain ⟨code⟩ := (Cardinal.le_def _ _).mp hmk
  have hsk := hk.trans (Order.le_succ κ)
  have he : #(SuccOrdIdx κ) = #(SuccOrdIdx κ × CantorCylIdx μ) := by
    rw [mk_prod, lift_id, lift_id, mk_succOrdIdx, mk_cantorCylIdx hm,
      mul_eq_max (hm.trans hsk) hm, max_eq_left hsk]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let cyl := fun α ↦ (e α).2
  have hr : #(μ.out × ℕ) = #μ.out := by
    rw [mk_prod, lift_id, lift_id, mk_out, mk_nat, mul_eq_max hm le_rfl, max_eq_left hm]
  obtain ⟨r⟩ := Cardinal.eq.mp hr
  let φ : SuccOrdIdx κ → CantorCube μ := fun α i ↦
    if hi : i ∈ (cyl α).1 then (cyl α).2 ⟨i, hi⟩ else code α (r.symm i).1
  have hinj : Injective φ := by
    intro α β h
    apply code.injective
    funext i
    have hfin := ((cyl α).1 ∪ (cyl β).1).finite_toSet
    have hj : Injective (fun n : ℕ ↦ r (i, n)) := fun _ _ heq ↦
      congrArg Prod.snd (r.injective heq)
    obtain ⟨n, hn⟩ := (hfin.preimage hj.injOn).exists_notMem
    have hn' : r (i, n) ∉ (cyl α).1 ∧ r (i, n) ∉ (cyl β).1 := by simpa using hn
    simpa [φ, hn'.1, hn'.2] using congrFun h (r (i, n))
  refine ⟨⟨φ, hinj⟩, ?_⟩
  intro V hV ⟨x, hx⟩ α
  obtain ⟨F, t, ht, hsub⟩ := isOpen_pi_iff.mp hV x hx
  let c : CantorCylIdx μ := ⟨F, fun i ↦ x i.val⟩
  let g : SuccOrdIdx κ → SuccOrdIdx κ := fun a ↦ e.symm (a, c)
  have hg : ∃ a, α ≤ g a := by
    by_contra! h
    let f : SuccOrdIdx κ → Iio α := fun a ↦ ⟨g a, h a⟩
    have hf : Injective f := fun _ _ hxy ↦
      congrArg Prod.fst (e.symm.injective (congrArg Subtype.val hxy))
    have hle := (mk_le_of_injective hf).trans (mk_Iio_succOrdIdx_le α)
    rw [mk_succOrdIdx] at hle
    exact (Order.lt_succ κ).not_ge hle
  obtain ⟨a, ha⟩ := hg
  refine ⟨g a, ha, hsub fun i hi ↦ ?_⟩
  change i ∈ F at hi
  change φ (g a) i ∈ t i
  have hv : φ (g a) i = x i := by
    dsimp only [φ]
    rw [show cyl (g a) = c by simp [cyl, g], dite_eq_left (show i ∈ c.1 from hi)]
  exact hv.symm ▸ (ht i hi).2

/-- Any two disjoint nonempty opens in a cofinal final-segment refinement
have disjoint nonempty open witnesses in the ambient space. -/
theorem FinalSegTop.cellularity_le_density_of_cofinal {κ : Cardinal.{0}} {Y : Type}
    [TopologicalSpace Y] {φ : SuccOrdIdx κ → Y}
    (hcof : ∀ V : Set Y, IsOpen V → V.Nonempty → ∀ α : SuccOrdIdx κ, ∃ β ≥ α, φ β ∈ V) :
    cellularity (FinalSegTop κ φ) ≤ density Y := by
  rw [cellularity_le_iff (aleph0_le_density Y)]
  intro S ho hd
  obtain ⟨D, hD, hcard⟩ := (density_le_iff (aleph0_le_density Y)).mp le_rfl
  have h (U : S) : ∃ (x : FinalSegTop κ φ) (V : Set Y) (d : D), IsOpen V ∧ d.val ∈ V ∧
      ∀ y : FinalSegTop κ φ, x.idx ≤ y.idx → φ y.idx ∈ V → y ∈ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    obtain ⟨V, hv, hxv, hsub⟩ := FinalSegTop.isOpen_iff.mp (ho _ U.property).1 x hx
    obtain ⟨d, hdv, hdd⟩ := dense_iff_inter_open.mp hD V hv ⟨_, hxv⟩
    exact ⟨x, V, ⟨d, hdd⟩, hv, hdv, hsub⟩
  choose x V d hv hmem hsub using h
  refine le_trans (mk_le_of_injective (f := d) ?_) hcard
  intro U W he
  by_contra hne
  have hdisj := Set.disjoint_left.mp (hd U.property W.property (fun h ↦ hne (Subtype.ext h)))
  obtain ⟨β, hb, hu, hw⟩ := hcof (V U ∩ V W) ((hv U).inter (hv W))
    ⟨(d U).val, hmem U, he.symm ▸ hmem W⟩ (max (x U).idx (x W).idx)
  exact hdisj (hsub U ⟨β⟩ ((le_max_left _ _).trans hb) hu)
    (hsub W ⟨β⟩ ((le_max_right _ _).trans hb) hw)

/-- Raise density to any successor in the indicated range. A Katětov
summand pins character and Lindelöf degree at the continuum. -/
theorem exists_wideTail {κ : Cardinal.{0}} (hk : 𝔠 ≤ κ)
    (hs : Order.succ κ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ κ, Order.succ κ, 𝔠, 𝔠, Order.succ κ] := by
  have hc : (ℵ₀ : Cardinal.{0}) ≤ 𝔠 := aleph0_le_continuum
  obtain ⟨φ, hφ⟩ := exists_cofinal_cube_embedding hc hk hs
  have : Infinite (FinalSegTop κ φ) := FinalSegTop.infinite (hc.trans hk)
  have : T2Space (FinalSegTop κ φ) := FinalSegTop.t2Space_of_injective φ.injective
  have hpow := (Cardinal.cantor (𝔠 : Cardinal.{0})).le
  have : Infinite (KatetovDenseSub 𝔠 𝔠) := KatetovDenseSub.infinite hc le_rfl hpow
  have hsk := hk.trans (Order.le_succ κ)
  have hχ : character (FinalSegTop κ φ) ≤ 𝔠 :=
    FinalSegTop.character_le.trans (CantorCube.character_eq hc).le
  have hL : lindelofDegree (FinalSegTop κ φ) ≤ 𝔠 :=
    FinalSegTop.lindelofDegree_le_weight.trans (CantorCube.weight_eq hc).le
  have hcc : cellularity (FinalSegTop κ φ) ≤ ℵ₀ :=
    (FinalSegTop.cellularity_le_density_of_cofinal hφ).trans
      (CantorCube.density_le_of_le_two_pow le_rfl Cardinal.two_power_aleph0.ge)
  refine ⟨FinalSegTop κ φ ⊕ KatetovDenseSub 𝔠 𝔠, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_katetovDenseSub hc le_rfl hpow]
  fin_cases i <;> simp [classicSixVec, hcc, FinalSegTop.density_eq (hc.trans hk),
    FinalSegTop.weight_eq (hc.trans hk) ((CantorCube.character_eq hc).le.trans hsk), hL, hχ,
    FinalSegTop.card_eq (hc.trans hk), hsk]

end TopologyByExample.Cardinals

end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerPlateauBase
section _Consolidated_002

/-!
# Separable cubes at intermediate indices

For an infinite θ at most the continuum the cube of weight θ is separable.
We use this both in the final-segment refinement and in adjoining a large
independent family of tests at a point of a separable Lindelöf space of size θ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function Filter
open scoped Topology

namespace TopologyByExample.Cardinals

/-- A ccc example of any successor density above θ and at most its power set,
with Lindelöf degree and character θ. -/
theorem exists_plateauTail {θ κ : Cardinal.{0}} (hc : ℵ₀ ≤ θ) (hθ : θ ≤ 𝔠) (hk : θ ≤ κ)
    (hs : Order.succ κ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ κ, Order.succ κ, θ, θ, Order.succ κ] := by
  obtain ⟨φ, hφ⟩ := exists_cofinal_cube_embedding hc hk hs
  have : Infinite (FinalSegTop κ φ) := FinalSegTop.infinite (hc.trans hk)
  have : T2Space (FinalSegTop κ φ) := FinalSegTop.t2Space_of_injective φ.injective
  have hpow := (Cardinal.cantor θ).le
  have : Infinite (KatetovDenseSub θ θ) := KatetovDenseSub.infinite hc le_rfl hpow
  have hsk := hk.trans (Order.le_succ κ)
  have hχ : character (FinalSegTop κ φ) ≤ θ :=
    FinalSegTop.character_le.trans (CantorCube.character_eq hc).le
  have hL : lindelofDegree (FinalSegTop κ φ) ≤ θ :=
    FinalSegTop.lindelofDegree_le_weight.trans (CantorCube.weight_eq hc).le
  have hcc : cellularity (FinalSegTop κ φ) ≤ ℵ₀ :=
    (FinalSegTop.cellularity_le_density_of_cofinal hφ).trans
      (CantorCube.density_le_of_le_two_pow le_rfl (hθ.trans Cardinal.two_power_aleph0.ge))
  refine ⟨FinalSegTop κ φ ⊕ KatetovDenseSub θ θ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_katetovDenseSub hc le_rfl hpow]
  fin_cases i <;> simp [classicSixVec, hcc, FinalSegTop.density_eq (hc.trans hk),
    FinalSegTop.weight_eq (hc.trans hk) ((CantorCube.character_eq hc).le.trans hsk), hL, hχ,
    FinalSegTop.card_eq (hc.trans hk), hsk]

/-- The independent apex over the union of a countable dense set, the zero
function and the single-coordinate indicators in the Cantor cube. -/
theorem exists_plateauApex {θ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (hc : θ ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, 2 ^ θ, ℵ₀, 2 ^ θ, θ] := by
  classical
  let D := countableDenseCubeSet θ hc
  obtain ⟨hd, hm⟩ := CountableDenseCube.dense_spec θ hc
  let e (i : θ.out) : CantorCube θ := fun j ↦ decide (j = i)
  let z : CantorCube θ := fun _ ↦ false
  let Y := D ∪ insert z (range e)
  have he : Injective e := by
    intro i j h
    simpa [e] using congrFun h i
  have hy : #Y = θ := by
    refine le_antisymm ?_ ?_
    · have hr : #(range e) ≤ θ := mk_range_le.trans (mk_out θ).le
      have hi : #(insert z (range e) : Set (CantorCube θ)) ≤ θ := mk_insert_le.trans
        ((add_le_add hr (one_le_aleph0.trans hθ)).trans (add_eq_self hθ).le)
      exact (mk_union_le _ _).trans
        ((add_le_add (hm.trans hθ) hi).trans (add_eq_self hθ).le)
    · have hs : range e ⊆ Y := (subset_insert _ _).trans subset_union_right
      exact (mk_out θ).ge.trans ((mk_range_eq e he).ge.trans (mk_le_mk_of_subset hs))
  have : Infinite Y := aleph0_le_mk_iff.mp (hθ.trans hy.ge)
  have hL : lindelofDegree Y = ℵ₀ := by
    have ht' : Tendsto (fun i j : θ.out ↦ decide (j = i)) cofinite
        (𝓝 (fun _ : θ.out ↦ false)) := by
      rw [tendsto_pi_nhds]
      intro i
      apply tendsto_const_nhds.congr'
      filter_upwards [show {i}ᶜ ∈ (cofinite : Filter θ.out) by simp] with j hj
      have hne : i ≠ j := fun h ↦ hj (mem_singleton_iff.mpr h.symm)
      simp [hne]
    have ht : Tendsto e cofinite (𝓝 z) := ht'
    have hD : D.Countable := le_aleph0_iff_set_countable.mp hm
    exact lindelofDegree_eq_aleph0_iff.mpr (isLindelof_iff_lindelofSpace.mp
      (hD.isLindelof.union ht.isCompact_insert_range_of_cofinite.isLindelof))
  have hdY : density Y = ℵ₀ := by
    let E : Set Y := Subtype.val ⁻¹' D
    have hdE : Dense E := by
      rw [dense_iff_inter_open]
      rintro W hw ⟨x, hx⟩
      obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hw
      obtain ⟨y, hyv, hyd⟩ := hd.inter_open_nonempty V hv ⟨x.val, hx⟩
      exact ⟨⟨y, Or.inl hyd⟩, hyv, hyd⟩
    have hE : #E ≤ ℵ₀ := by
      rw [← mk_image_eq_of_injOn _ E Subtype.val_injective.injOn]
      exact (mk_le_mk_of_subset (image_preimage_subset _ _)).trans hm
    exact le_antisymm ((density_le_of_dense hdE).trans (max_le le_rfl hE)) (aleph0_le_density _)
  let w : DiscreteWitness Y :=
    { idx := θ.out
      pt := fun i ↦ ⟨e i, Or.inr (Or.inr (mem_range_self i))⟩
      openSet := fun i ↦ {x | x.val i = true}
      isOpen_openSet := fun i ↦ isOpen_induced_iff.mpr
        ⟨{f : CantorCube θ | f i = true}, IsOpen.preimage
          (continuous_apply i : Continuous fun f : CantorCube θ ↦ f i)
          (isOpen_discrete ({true} : Set Bool)), rfl⟩
      mem_openSet_iff := by
        intro i j
        change decide (j = i) = true ↔ i = j
        simp [eq_comm]
      mk_idx_eq := (mk_out θ).trans hy.symm
      infinite := inferInstance }
  refine ⟨IndepTailApex Y w, inferInstance, inferInstance, inferInstance, ?_⟩
  have hcell := le_antisymm ((cellularity_le_density Y).trans hdY.le) (aleph0_le_cellularity _)
  rw [classicSixVec_indepTailApex, hcell, hdY, hL, card_eq_mk, hy]

end TopologyByExample.Cardinals

end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerWalk
section _Consolidated_003

/-!
# A coloring by walks at an infinite successor cardinal

For every cofinal family of finite blocks in κ⁺ and every natural number n,
some two blocks have all cross colors at least n. This is a finite version
of Todorčević's coloring theorem in *Walks on Ordinals and Their Characteristics*,
Theorem 6.3.6. See also Lambie-Hanson and Rinot, *Knaster and friends I*,
Corollary 4.8, https://arxiv.org/abs/1809.08480.

The walk from β down to α steps first to the point in [α, β) of least
rank in a chosen injection of β into κ. A counting argument gives
arbitrarily long intervals of targets on which the first step stays
constant for every starting point in some higher block. Adjoin those
first steps to the blocks and induct on the required walk length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.ColorWalk

variable {κ : Cardinal.{0}}

/-- A family with a nonempty finite block entirely above each cutoff. -/
def CofinalBlocks (A : Set (Finset (SuccOrdIdx κ))) : Prop :=
  ∀ γ, ∃ b ∈ A, b.Nonempty ∧ ∀ β ∈ b, γ < β

/-- Two strictly ordered blocks can be found with arbitrarily high
colors on all cross pairs. -/
def High (d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ) : Prop :=
  ∀ A : Set (Finset (SuccOrdIdx κ)), CofinalBlocks A → ∀ n : ℕ,
    ∃ a ∈ A, ∃ b ∈ A, a.Nonempty ∧ b.Nonempty ∧
      ∀ α ∈ a, ∀ β ∈ b, α < β ∧ n ≤ d α β

variable (hk : ℵ₀ ≤ κ)

private def enumeration (β : SuccOrdIdx κ) : Iio β ↪ OrdIdx κ :=
  ((Cardinal.le_def _ _).mp ((mk_Iio_succOrdIdx_le β).trans_eq (mk_ordIdx κ).symm)).some

include hk in
private theorem nonempty_idx : Nonempty (OrdIdx κ) := by
  have : Infinite (OrdIdx κ) := aleph0_le_mk_iff.mp (by rwa [mk_ordIdx])
  infer_instance

private def label (hk : ℵ₀ ≤ κ) (β α : SuccOrdIdx κ) : OrdIdx κ :=
  if h : α < β then enumeration β ⟨α, h⟩ else (nonempty_idx hk).some

private theorem label_injective {β α γ : SuccOrdIdx κ} (ha : α < β) (hg : γ < β)
    (he : label hk β α = label hk β γ) : α = γ := by
  rw [label, label, dite_eq_left ha, dite_eq_left hg] at he
  exact congrArg Subtype.val ((enumeration β).injective he)

/-- The first step down from β towards α. -/
private def step (hk : ℵ₀ ≤ κ) (α β : SuccOrdIdx κ) : SuccOrdIdx κ :=
  if h : α < β then argminOn (label hk β) (Ico α β) ⟨α, le_rfl, h⟩ else β

private theorem step_mem {α β : SuccOrdIdx κ} (h : α < β) : step hk α β ∈ Ico α β := by
  rw [step, dite_eq_left h]
  exact argminOn_mem _ _ _

private theorem label_le {α β γ : SuccOrdIdx κ} (h : γ ∈ Ico α β) :
    label hk β (step hk α β) ≤ label hk β γ := by
  rw [step, dite_eq_left (h.1.trans_lt h.2)]
  exact not_lt.mp (not_lt_argminOn _ _ h)

private theorem label_mono {α δ β : SuccOrdIdx κ} (ha : α ≤ δ) (hb : δ < β) :
    label hk β (step hk α β) ≤ label hk β (step hk δ β) :=
  label_le hk ⟨ha.trans (step_mem hk hb).1, (step_mem hk hb).2⟩

private theorem step_eq_of_between {α δ ε β : SuccOrdIdx κ}
    (h₁ : α ≤ δ) (h₂ : δ ≤ ε) (h₃ : ε < β) (he : step hk α β = step hk ε β) :
    step hk δ β = step hk ε β := by
  have hd := h₂.trans_lt h₃
  exact label_injective hk (step_mem hk hd).2 (step_mem hk h₃).2
    (le_antisymm (label_mono hk h₂ h₃) (he ▸ label_mono hk h₁ hd))

/-- Number of strict steps required to reach α from β, zero if β ≤ α. -/
private def walk (hk : ℵ₀ ≤ κ) (α β : SuccOrdIdx κ) : ℕ :=
  if h : α < β then walk hk α (step hk α β) + 1 else 0
termination_by β
decreasing_by exact (step_mem hk h).2

include hk in
private theorem bound {I : Type} (hi : #I ≤ κ) (f : I → SuccOrdIdx κ) :
    ∃ γ, ∀ i, f i < γ := by
  obtain ⟨γ, hγ⟩ := exists_strict_upper_bound_succOrdIdx hk ((mk_range_le (f := f)).trans hi)
  exact ⟨γ, fun i ↦ hγ _ (mem_range_self i)⟩

include hk in
/-- Choose κ successive intervals, with right endpoints prescribed by
a function of their left endpoints. -/
private theorem intervals (D : SuccOrdIdx κ → SuccOrdIdx κ) :
    ∃ g : OrdIdx κ → SuccOrdIdx κ, ∀ i j, i < j → D (g i) < g j := by
  have hb (j : OrdIdx κ) : #(Iio j) ≤ κ :=
    (mk_subtype_le _).trans_eq (mk_ordIdx κ)
  let F (j : OrdIdx κ) (p : ∀ i, i < j → SuccOrdIdx κ) :=
    (bound hk (hb j) (fun i ↦ D (p i.val i.property))).choose
  let g := wellFounded_lt.fix F
  refine ⟨g, fun i j hij ↦ ?_⟩
  have he : g j = F j (fun k _ ↦ g k) := WellFounded.fix_eq _ _ _
  rw [he]
  exact (bound hk (hb j) (fun k ↦ D (g k.val))).choose_spec ⟨i, hij⟩

/-- One fixed upper bound for the labels of arbitrarily high cutoffs. -/
private theorem uniform_bound {A : Set (Finset (SuccOrdIdx κ))} (hA : CofinalBlocks A) :
    ∃ j : OrdIdx κ, ∀ γ : SuccOrdIdx κ, ∃ η > γ, ∃ b ∈ A,
      b.Nonempty ∧ ∀ β ∈ b, η < β ∧ label hk β η ≤ j := by
  by_contra! h
  choose γ hγ using h
  obtain ⟨η, hη⟩ := bound hk (mk_ordIdx κ).le γ
  obtain ⟨b, hb, hne, hβ⟩ := hA η
  obtain ⟨β, _, hmax⟩ := b.exists_max_image (fun x ↦ label hk x η) hne
  obtain ⟨x, hx, hlt⟩ := hγ _ η (hη (label hk β η)) b hb hne
  exact (hmax x hx).not_gt (hlt (hβ x hx))

/-- For every requested right endpoint past a fixed cutoff, one can find
a higher block whose walks have constant first step throughout the interval. -/
private theorem stable {A : Set (Finset (SuccOrdIdx κ))} (hA : CofinalBlocks A) :
    ∃ γ, ∀ δ, γ < δ → ∃ b ∈ A, b.Nonempty ∧
      ∀ β ∈ b, δ < β ∧ step hk γ β = step hk δ β := by
  classical
  obtain ⟨j, hj⟩ := uniform_bound hk hA
  by_contra! h
  choose D hD hd using h
  obtain ⟨g, hg⟩ := intervals hk D
  obtain ⟨γ, hγ⟩ := bound hk (mk_ordIdx κ).le (fun i ↦ D (g i))
  obtain ⟨η, hη, b, hb, hne, hβ⟩ := hj γ
  have hb' (i : OrdIdx κ) (x : b) : D (g i) < x.val :=
    (hγ i).trans (hη.trans (hβ _ x.property).1)
  have change (i : OrdIdx κ) : ∃ x : b,
      label hk x.val (step hk (g i) x.val) < label hk x.val (step hk (D (g i)) x.val) := by
    obtain ⟨x, hx, hne'⟩ := hd (g i) b hb hne
    have hx' := hb' i ⟨x, hx⟩
    refine ⟨⟨x, hx⟩, lt_of_le_of_ne (label_mono hk (hD _).le hx') ?_⟩
    intro he
    exact hne' hx' (label_injective hk (step_mem hk ((hD _).trans hx')).2
      (step_mem hk hx').2 he)
  choose x hx using change
  have hle (i : OrdIdx κ) : label hk (x i).val (step hk (g i) (x i).val) ≤ j := by
    have hi : g i ≤ η := ((hD _).trans ((hγ i).trans hη)).le
    have hβi := hβ _ (x i).property
    exact (label_le hk ⟨hi, hβi.1⟩).trans hβi.2
  let f : OrdIdx κ → (b × Iic j) := fun i ↦ ⟨x i, ⟨_, hle i⟩⟩
  have hn (i k : OrdIdx κ) (hik : i < k) : f i ≠ f k := by
    intro he
    have he₁ : x i = x k := congrArg Prod.fst he
    have he₂ : label hk (x i).val (step hk (g i) (x i).val) =
        label hk (x k).val (step hk (g k) (x k).val) := congrArg (fun p ↦ p.2.val) he
    rw [← he₁] at he₂
    exact (hx i).not_ge (he₂.symm ▸
      label_mono hk (hg i k hik).le ((hD _).trans (hb' k (x i))))
  have hinj : Injective f := by
    intro i k he
    rcases lt_trichotomy i k with h | h | h
    · exact absurd he (hn i k h)
    · exact h
    · exact absurd he.symm (hn k i h)
  have hI : #(Iic j) < κ := by
    have hlt := Cardinal.mk_Iic_lt j (by rw [mk_ordIdx, Ordinal.type_toType])
      ((mk_ordIdx κ).symm ▸ hk)
    rwa [mk_ordIdx] at hlt
  have hf := mk_le_of_injective hinj
  rw [mk_ordIdx, mk_prod, lift_id, lift_id] at hf
  exact (Cardinal.mul_lt_of_lt hk ((lt_aleph0_of_finite b).trans_le hk) hI).not_ge hf

/-- Enlarge each chosen block by a lower cutoff and its first steps to
that cutoff. Each application of the induction hypothesis to the enlarged
blocks pays for one further step between the original blocks. -/
private theorem high_walk : High (walk hk) := by
  classical
  intro A hA n
  induction n generalizing A with
  | zero =>
    obtain ⟨γ, -⟩ := exists_strict_upper_bound_succOrdIdx hk
      (show #(∅ : Set (SuccOrdIdx κ)) ≤ κ by simp)
    obtain ⟨a, ha, hne, -⟩ := hA γ
    obtain ⟨b, hb, hne', hβ⟩ := hA (a.max' hne)
    exact ⟨a, ha, b, hb, hne, hne', fun α hα x hx ↦
      ⟨(a.le_max' α hα).trans_lt (hβ x hx), Nat.zero_le _⟩⟩
  | succ n ih =>
    obtain ⟨γ, hγ⟩ := stable hk hA
    choose b hb hne hstep using fun i : Ioi γ ↦ hγ i.val i.property
    let E (i : Ioi γ) := insert i.val (b i ∪ (b i).image (step hk i.val))
    have hcof : CofinalBlocks (range E) := by
      intro α
      obtain ⟨δ, hd⟩ := exists_strict_upper_bound_succOrdIdx hk
        (show #({γ, α} : Set (SuccOrdIdx κ)) ≤ κ from
          (Cardinal.lt_aleph0_iff_set_finite.mpr (by simp)).le.trans hk)
      let i : Ioi γ := ⟨δ, hd γ (by simp)⟩
      have hai : α < i.val := hd α (by simp)
      refine ⟨E i, mem_range_self _, Finset.insert_nonempty _ _, fun x hx ↦ ?_⟩
      rw [Finset.mem_insert] at hx
      rcases hx with rfl | hx
      · exact hai
      rcases Finset.mem_union.mp hx with hx | hx
      · exact hai.trans (hstep i x hx).1
      obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hx
      exact hai.trans_le (step_mem hk (hstep i y hy).1).1
    obtain ⟨_, ⟨i, rfl⟩, _, ⟨j, rfl⟩, -, -, hc⟩ := ih _ hcof
    refine ⟨b i, hb i, b j, hb j, hne i, hne j, ?_⟩
    intro α ha β hβ
    have hα : α ∈ E i := Finset.mem_insert_of_mem (Finset.mem_union_left _ ha)
    have hαj : α < j.val := (hc α hα _ (Finset.mem_insert_self _ _)).1
    have hβj := hstep j β hβ
    have hlt := hαj.trans hβj.1
    have he := step_eq_of_between hk (i.property.trans (hstep i α ha).1).le hαj.le hβj.1 hβj.2
    refine ⟨hlt, ?_⟩
    rw [walk, dite_eq_left hlt, he]
    exact Nat.succ_le_succ (hc α hα _ (Finset.mem_insert_of_mem
      (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hβ)))).2

include hk in
/-- The symmetrised walk length is unbounded across finite blocks on
every infinite successor cardinal. -/
theorem exists_high :
    ∃ d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ, (∀ α β, d α β = d β α) ∧ High d := by
  refine ⟨fun α β ↦ max (walk hk α β) (walk hk β α), fun _ _ ↦ max_comm _ _, ?_⟩
  intro A ha n
  obtain ⟨a, ha, b, hb, hna, hnb, h⟩ := high_walk hk A ha n
  exact ⟨a, ha, b, hb, hna, hnb, fun α hα β hβ ↦
    ⟨(h α hα β hβ).1, (h α hα β hβ).2.trans (le_max_left _ _)⟩⟩

end TopologyByExample.Cardinals.ColorWalk

end

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.LargePowerMarkers
section _Consolidated_004

/-!
# Finite sets of labelled coordinates with compatible unions

Use the walk coloring to constrain the simultaneous heights of labels
on different coordinates. Give each finite set a fresh marker and increase
colors to allow its own marker at arbitrary height. We show that among
more than κ many compatible finite sets there are two whose union is
compatible. This is the chain condition for the ensuing topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.ColorWalk

/-- A finite set of labelled coordinates. A coordinate may occur at
several heights. -/
abbrev Labels (κ : Cardinal.{0}) := Finset (SuccOrdIdx κ × ℕ)

variable {κ : Cardinal.{0}}

/-- A finite set satisfies the coloring bounds if the smaller height
of two labels on distinct coordinates never exceeds their color. -/
def Good (d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ) (p : Labels κ) : Prop :=
  ∀ x ∈ p, ∀ y ∈ p, x.1 ≠ y.1 → min x.2 y.2 ≤ d x.1 y.1

theorem Good.mono {d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ} {p q : Labels κ}
    (h : Good d p) (hs : q ⊆ p) : Good d q :=
  fun x hx y hy ↦ h x (hs hx) y (hs hy)

/-- A high coloring with a supply of distinct markers for finite sets. -/
structure Scheme (κ : Cardinal.{0}) where
  /-- Color of a pair. -/
  d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ
  /-- The color is symmetric. -/
  symm : ∀ α β, d α β = d β α
  /-- Arbitrarily high cross colors. -/
  high : High d
  /-- The fresh coordinate for every finite set. -/
  mark : Labels κ ↪ SuccOrdIdx κ
  /-- The marker does not already occur in its set. -/
  fresh : ∀ p, ∀ x ∈ p, mark p ≠ x.1
  /-- The marker can be added at any height. -/
  allows : ∀ p, ∀ x ∈ p, x.2 ≤ d (mark p) x.1

theorem mk_labels (hk : ℵ₀ ≤ κ) : #(Labels κ) = Order.succ κ := by
  have hlo := hk.trans (Order.le_succ κ)
  have : Infinite (SuccOrdIdx κ) := aleph0_le_mk_iff.mp (by rwa [mk_succOrdIdx])
  rw [Labels, mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_nat, mk_succOrdIdx,
    mul_eq_max hlo le_rfl, max_eq_left hlo]

private theorem markers (hk : ℵ₀ ≤ κ) :
    ∃ m : Labels κ ↪ SuccOrdIdx κ, ∀ p, ∀ x ∈ p, m p ≠ x.1 := by
  have hlo := hk.trans (Order.le_succ κ)
  have he : #(Labels κ × ℕ) = #(SuccOrdIdx κ) := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_labels hk, mk_succOrdIdx,
      mul_eq_max hlo le_rfl, max_eq_left hlo]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  have h (p : Labels κ) : ∃ n : ℕ, ∀ x ∈ p, e (p, n) ≠ x.1 := by
    have hi : Injective (fun n : ℕ ↦ e (p, n)) :=
      fun _ _ h ↦ congrArg Prod.snd (e.injective h)
    obtain ⟨n, hn⟩ := ((p.image Prod.fst).finite_toSet.preimage hi.injOn).exists_notMem
    exact ⟨n, fun x hx he ↦ hn (Finset.mem_image.mpr ⟨x, hx, he.symm⟩)⟩
  choose n hn using h
  exact ⟨⟨fun p ↦ e (p, n p), fun _ _ he ↦ congrArg Prod.fst (e.injective he)⟩, hn⟩

/-- Increasing colors preserves every lower bound supplied by the walk
coloring, so the marker requirements can be imposed simultaneously. -/
theorem exists_scheme (hk : ℵ₀ ≤ κ) : Nonempty (Scheme κ) := by
  obtain ⟨d, hsym, hd⟩ := exists_high hk
  obtain ⟨m, hm⟩ := markers hk
  let H : SuccOrdIdx κ → ℕ := extend m (fun p ↦ p.sup Prod.snd) (fun _ ↦ 0)
  refine ⟨⟨fun a b ↦ max (d a b) (max (H a) (H b)), ?_, ?_, m, hm, ?_⟩⟩
  · intro a b
    rw [hsym a b, max_comm (H a)]
  · intro A ha n
    obtain ⟨a, ha, b, hb, hna, hnb, h⟩ := hd A ha n
    exact ⟨a, ha, b, hb, hna, hnb, fun α hα β hβ ↦
      ⟨(h α hα β hβ).1, (h α hα β hβ).2.trans (le_max_left _ _)⟩⟩
  · intro p x hx
    refine le_trans ?_ ((le_max_left _ _).trans (le_max_right _ _))
    rw [show H (m p) = p.sup Prod.snd from m.injective.extend_apply _ _ _]
    exact Finset.le_sup (f := Prod.snd) hx

theorem Scheme.insert_good (s : Scheme κ) {p : Labels κ} (hp : Good s.d p) (n : ℕ) :
    Good s.d (insert (s.mark p, n) p) := by
  intro x hx y hy hne
  rcases Finset.mem_insert.mp hx with rfl | hx <;> rcases Finset.mem_insert.mp hy with rfl | hy
  · exact absurd rfl hne
  · exact (min_le_right _ _).trans (s.allows p y hy)
  · rw [s.symm]
    exact (min_le_left _ _).trans (s.allows p x hx)
  · exact hp x hx y hy hne

private theorem fiber_bound (hk : ℵ₀ ≤ κ) {I J : Type} (f : I → J) (hj : #J ≤ κ)
    (hf : ∀ j, #{i | f i = j} ≤ κ) : #I ≤ κ := by
  have h : (univ : Set I) ⊆ ⋃ j, {i | f i = j} := fun i _ ↦ mem_iUnion.mpr ⟨f i, rfl⟩
  rw [← mk_univ]
  exact (mk_le_mk_of_subset h).trans ((mk_iUnion_le _).trans
    ((mul_le_mul' hj (ciSup_le' hf)).trans (mul_eq_self hk).le))

private theorem good_of_cross (s : Scheme κ) {p q : Labels κ} (hp : Good s.d p)
    (hq : Good s.d q) (h : ∀ x ∈ p, ∀ y ∈ q, min x.2 y.2 ≤ s.d x.1 y.1) :
    Good s.d (p ∪ q) := by
  intro x hx y hy hne
  rcases Finset.mem_union.mp hx with hx | hx <;> rcases Finset.mem_union.mp hy with hy | hy
  · exact hp x hx y hy hne
  · exact h x hx y hy
  · rw [s.symm, min_comm]
    exact h y hy x hx
  · exact hq x hx y hy hne

private theorem good_of_erase {d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ} {p q : Labels κ}
    {z : SuccOrdIdx κ × ℕ} (hp : Good d p) (hq : Good d q) (hz : z ∈ p) (hz' : z ∈ q)
    (h : Good d (p.erase z ∪ q.erase z)) : Good d (p ∪ q) := by
  intro x hx y hy hne
  by_cases he : x = z
  · subst x
    rcases Finset.mem_union.mp hy with hy | hy
    · exact hp z hz y hy hne
    · exact hq z hz' y hy hne
  by_cases he' : y = z
  · subst y
    rcases Finset.mem_union.mp hx with hx | hx
    · exact hp x hx z hz hne
    · exact hq x hx z hz' hne
  rw [← Finset.erase_union_distrib] at h
  exact h x (Finset.mem_erase.mpr ⟨he, hx⟩) y (Finset.mem_erase.mpr ⟨he', hy⟩) hne

/-- At fixed bounds on size and height, incompatible sets form a small
family. Cofinal supports contradict the high coloring. Otherwise split by
a common label and apply induction after erasing that label. -/
private theorem bounded_incompatible (hk : ℵ₀ ≤ κ) (s : Scheme κ) (m n : ℕ)
    {I : Type} (f : I → Labels κ) (hg : ∀ i, Good s.d (f i))
    (hn : ∀ i, ∀ x ∈ f i, x.2 ≤ n) (hm : ∀ i, (f i).card ≤ m)
    (hs : ∀ i j, Good s.d (f i ∪ f j) → i = j) : #I ≤ κ := by
  induction m generalizing I with
  | zero =>
    have : Subsingleton I := ⟨fun i j ↦ hs i j (by
      rw [Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero (hm i)), Finset.empty_union]
      exact hg j)⟩
    exact (lt_aleph0_of_finite I).le.trans hk
  | succ m ih =>
    by_cases he : ∃ i, f i = ∅
    · obtain ⟨i, hi⟩ := he
      have hall (j : I) : i = j := hs i j (by rw [hi, Finset.empty_union]; exact hg j)
      have : Subsingleton I := ⟨fun j k ↦ (hall j).symm.trans (hall k)⟩
      exact (lt_aleph0_of_finite I).le.trans hk
    let B (i : I) := (f i).image Prod.fst
    by_cases hc : CofinalBlocks (range B)
    · obtain ⟨_, ⟨i, rfl⟩, _, ⟨j, rfl⟩, hi, -, h⟩ := s.high _ hc n
      have hij : i = j := hs i j (good_of_cross s (hg i) (hg j) fun x hx y hy ↦
        (min_le_left _ _).trans ((hn i x hx).trans
          (h _ (Finset.mem_image_of_mem _ hx) _ (Finset.mem_image_of_mem _ hy)).2))
      subst j
      obtain ⟨x, hx⟩ := hi
      exact absurd (h x hx x hx).1 (lt_irrefl _)
    unfold CofinalBlocks at hc
    push Not at hc
    obtain ⟨γ, hγ⟩ := hc
    have hsmall (i : I) : ∃ x : Iic γ × ℕ, (x.1.val, x.2) ∈ f i := by
      have hne := Finset.ne_empty_iff_nonempty.mp (show f i ≠ ∅ from fun h ↦ he ⟨i, h⟩)
      obtain ⟨a, ha, hal⟩ := hγ (B i) (mem_range_self i) (hne.image _)
      obtain ⟨⟨b, k⟩, hb, rfl⟩ := Finset.mem_image.mp ha
      exact ⟨⟨⟨b, hal⟩, k⟩, hb⟩
    choose z hz using hsmall
    have hj : #(Iic γ × ℕ) ≤ κ := by
      rw [mk_prod, lift_id, lift_id, mk_nat]
      exact (mul_le_mul' (mk_Iic_succOrdIdx_le hk γ) hk).trans (mul_eq_self hk).le
    refine fiber_bound hk z hj fun a ↦ ?_
    let J := {i | z i = a}
    let w := (a.1.val, a.2)
    have hw (i : J) : w ∈ f i.val := by
      simpa only [show z i.val = a from i.property] using hz i.val
    refine ih (fun i : J ↦ (f i.val).erase w)
      (fun i ↦ (hg i.val).mono (Finset.erase_subset _ _))
      (fun i x hx ↦ hn _ _ (Finset.mem_of_mem_erase hx)) ?_ ?_
    · intro i
      rw [Finset.card_erase_of_mem (hw i)]
      exact Nat.sub_le_iff_le_add.mpr (hm i.val)
    · exact fun i j h ↦ Subtype.ext
        (hs i.val j.val (good_of_erase (hg _) (hg _) (hw i) (hw j) h))

/-- A family of good sets with pairwise bad unions has size at most κ. -/
theorem incompatible_le (hk : ℵ₀ ≤ κ) (s : Scheme κ) {I : Type} (f : I → Labels κ)
    (hg : ∀ i, Good s.d (f i)) (hs : ∀ i j, Good s.d (f i ∪ f j) → i = j) : #I ≤ κ := by
  let b (i : I) := ((f i).card, (f i).sup Prod.snd)
  apply fiber_bound hk b ((Cardinal.mk_le_aleph0 (α := ℕ × ℕ)).trans hk)
  intro a
  refine bounded_incompatible hk s a.1 a.2 (fun i ↦ f i.val) (fun i ↦ hg i.val)
    ?_ ?_ (fun i j h ↦ Subtype.ext (hs _ _ h))
  · intro i x hx
    rw [← i.property]
    exact Finset.le_sup (f := Prod.snd) hx
  · intro i
    exact (congrArg Prod.fst i.property).le

end TopologyByExample.Cardinals.ColorWalk

end

end _Consolidated_004

-- Source: TopologyByExample.Cardinals.LargePowerColorSpace
section _Consolidated_005

/-!
# First-countable spaces of successor size and smaller cellularity

A point is a nonempty finite set of labelled coordinates satisfying the
walk coloring bound. Its basic neighbourhoods require every other point
to extend that set and to include its marker with a sufficiently high
label. Distinct points separate by taking heights above the color of their
two markers. Too many disjoint open sets would give incompatible finite
sets, contrary to the coloring theorem.

The singleton labels witness the full Lindelöf degree, and all coordinates
must occur in any dense family. A discrete summand fixes the exact cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals

namespace ColorWalk

variable {κ : Cardinal.{0}}

/-- Nonempty finite sets of labels satisfying the pairwise color bounds. -/
@[ext]
structure Point (s : Scheme κ) where
  /-- The labels at the point. -/
  val : Labels κ
  /-- Every point carries at least one label. -/
  ne : val.Nonempty
  /-- Pairwise compatibility. -/
  good : Good s.d val

variable {s : Scheme κ}

/-- Basic neighbourhoods require a high label at the marker of the centre. -/
def basic (p : Point s) (n : ℕ) : Set (Point s) :=
  {q | q = p ∨ (p.val ⊆ q.val ∧ ∃ k ≥ n, (s.mark p.val, k) ∈ q.val)}

theorem self_mem (p : Point s) (n : ℕ) : p ∈ basic p n := Or.inl rfl

theorem subset_of_mem {p q : Point s} {n : ℕ} (h : q ∈ basic p n) : p.val ⊆ q.val := by
  rcases h with rfl | h
  · exact Finset.Subset.refl _
  · exact h.1

theorem basic_mono (p : Point s) {m n : ℕ} (hmn : m ≤ n) : basic p n ⊆ basic p m := by
  rintro q (rfl | ⟨h, k, hk, hx⟩)
  · exact self_mem _ _
  · exact Or.inr ⟨h, k, hmn.trans hk, hx⟩

instance : TopologicalSpace (Point s) where
  IsOpen U := ∀ p ∈ U, ∃ n, basic p n ⊆ U
  isOpen_univ p _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hU hV p hp := by
    obtain ⟨n, hn⟩ := hU p hp.1
    obtain ⟨m, hm⟩ := hV p hp.2
    exact ⟨max n m, subset_inter ((basic_mono _ (le_max_left _ _)).trans hn)
      ((basic_mono _ (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hu, hp⟩ := mem_sUnion.mp hp
    obtain ⟨n, hn⟩ := hS U hu p hp
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set (Point s)} :
    IsOpen U ↔ ∀ p ∈ U, ∃ n, basic p n ⊆ U := Iff.rfl

theorem open_basic (p : Point s) (n : ℕ) : IsOpen (basic p n) := by
  apply open_iff.mpr
  rintro q (rfl | ⟨h, k, hk, hx⟩)
  · exact ⟨n, Set.Subset.rfl⟩
  refine ⟨0, fun r hr ↦ ?_⟩
  have hs := subset_of_mem hr
  exact Or.inr ⟨Finset.Subset.trans h hs, k, hk, hs hx⟩

private theorem eq_of_high {p q : Point s} {n : ℕ} (h : q ∈ basic p n)
    (hn : q.val.sup Prod.snd < n) : q = p := by
  rcases h with he | ⟨-, k, hk, hx⟩
  · exact he
  · exact absurd (hk.trans (Finset.le_sup (f := Prod.snd) hx)) hn.not_ge

instance : T2Space (Point s) where
  t2 p q hpq := by
    let a := s.mark p.val
    let b := s.mark q.val
    let n := max (max (p.val.sup Prod.snd) (q.val.sup Prod.snd)) (s.d a b) + 1
    have hpa : p.val.sup Prod.snd < n := Nat.lt_succ_of_le
      ((le_max_left _ _).trans (le_max_left _ _))
    have hqb : q.val.sup Prod.snd < n := Nat.lt_succ_of_le
      ((le_max_right _ _).trans (le_max_left _ _))
    have hc : s.d a b < n := Nat.lt_succ_of_le (le_max_right _ _)
    refine ⟨_, _, open_basic p n, open_basic q n, self_mem _ _, self_mem _ _, ?_⟩
    rw [Set.disjoint_left]
    intro r hp hq
    rcases hp with rfl | ⟨-, k, hk, hx⟩
    · exact hpq (eq_of_high hq hpa)
    rcases hq with rfl | ⟨-, l, hl, hy⟩
    · exact hqb.not_ge (hk.trans (Finset.le_sup (f := Prod.snd) hx))
    have hab : a ≠ b := fun he ↦ hpq (Point.ext (s.mark.injective he))
    exact hc.not_ge ((le_min hk hl).trans (r.good _ hx _ hy hab))

theorem character_eq (s : Scheme κ) : character (Point s) = ℵ₀ := by
  refine le_antisymm ?_ (aleph0_le_character _)
  rw [character_le_iff le_rfl]
  intro p
  refine ⟨range (basic p), ?_, ?_, mk_range_le.trans mk_nat.le⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨open_basic _ _, self_mem _ _⟩
  · intro U ho hp
    obtain ⟨n, hn⟩ := open_iff.mp ho p hp
    exact ⟨_, mem_range_self n, hn⟩

theorem cellularity_le (hk : ℵ₀ ≤ κ) (s : Scheme κ) : cellularity (Point s) ≤ κ := by
  rw [cellularity_le_iff hk]
  intro S ho hd
  have h (U : S) : ∃ p : Point s, ∃ n, basic p n ⊆ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    exact ⟨x, open_iff.mp (ho _ U.property).1 x hx⟩
  choose p n hsub using h
  let f (U : S) := insert (s.mark (p U).val, n U) (p U).val
  refine incompatible_le hk s f (fun U ↦ s.insert_good (p U).good (n U)) ?_
  intro U V hgood
  by_contra hne
  let q : Point s := ⟨f U ∪ f V, (Finset.insert_nonempty _ _).mono
    (Finset.subset_union_left), hgood⟩
  have hq (W : S) (hw : f W ⊆ q.val) : q ∈ W.val :=
    hsub W (Or.inr ⟨Finset.Subset.trans (Finset.subset_insert _ _) hw, n W, le_rfl,
      hw (Finset.mem_insert_self _ _)⟩)
  have hdisj := hd U.property V.property (fun h ↦ hne (Subtype.ext h))
  exact Set.disjoint_left.mp hdisj (hq U Finset.subset_union_left)
    (hq V Finset.subset_union_right)

/-- The singleton at height zero over each coordinate. -/
def singletonPoint (s : Scheme κ) (α : SuccOrdIdx κ) : Point s where
  val := {(α, 0)}
  ne := Finset.singleton_nonempty _
  good := by
    intro x hx y hy
    rw [Finset.mem_singleton] at hx hy
    exact fun hne ↦ absurd (congrArg Prod.fst (hx.trans hy.symm)) hne

theorem singleton_injective (s : Scheme κ) : Injective (singletonPoint s) := by
  intro α β h
  have he : ({(α, 0)} : Labels κ) = {(β, 0)} := congrArg Point.val h
  exact congrArg Prod.fst (Finset.singleton_injective he)

theorem infinite (hk : ℵ₀ ≤ κ) (s : Scheme κ) : Infinite (Point s) := by
  have : Infinite (SuccOrdIdx κ) := aleph0_le_mk_iff.mp (by
    rw [mk_succOrdIdx]
    exact hk.trans (Order.le_succ κ))
  exact Infinite.of_injective _ (singleton_injective s)

theorem card_eq (hk : ℵ₀ ≤ κ) (s : Scheme κ) : card (Point s) = Order.succ κ := by
  have := infinite hk s
  rw [card_eq_mk]
  refine le_antisymm ?_ ((mk_succOrdIdx κ).ge.trans (mk_le_of_injective (singleton_injective s)))
  have hi : Injective (Point.val (s := s)) := fun _ _ h ↦ Point.ext h
  exact (mk_le_of_injective hi).trans_eq (mk_labels hk)

/-- Every coordinate occurs in at least one member of a dense family. -/
theorem density_eq (hk : ℵ₀ ≤ κ) (s : Scheme κ) : density (Point s) = Order.succ κ := by
  refine le_antisymm ((density_le_card _).trans (card_eq hk s).le) ?_
  obtain ⟨D, hd, hm⟩ := exists_dense_mk_le_density (Point s)
  let F (p : D) : Set (SuccOrdIdx κ) := ↑(p.val.val.image Prod.fst)
  have hall : (univ : Set (SuccOrdIdx κ)) ⊆ ⋃ p, F p := by
    intro α _
    let x := singletonPoint s α
    obtain ⟨q, hq, hD⟩ := hd.inter_open_nonempty (basic x 0) (open_basic _ _)
      ⟨x, self_mem _ _⟩
    refine mem_iUnion.mpr ⟨⟨q, hD⟩, ?_⟩
    exact Finset.mem_image.mpr ⟨(α, 0), subset_of_mem hq (Finset.mem_singleton_self _), rfl⟩
  have hfin (p : D) : #(F p) ≤ density (Point s) :=
    (lt_aleph0_iff_set_finite.mpr (Finset.finite_toSet _)).le.trans (aleph0_le_density _)
  rw [← mk_succOrdIdx, ← mk_univ]
  exact (mk_le_mk_of_subset hall).trans ((mk_iUnion_le _).trans
    ((mul_le_mul' hm (ciSup_le' hfin)).trans (mul_eq_self (aleph0_le_density _)).le))

theorem weight_eq (hk : ℵ₀ ≤ κ) (s : Scheme κ) : weight (Point s) = Order.succ κ := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    ((density_eq hk s).ge.trans (density_le_weight _))
  rw [card_eq hk, character_eq, max_eq_left (hk.trans (Order.le_succ κ))]

/-- At height one the basic cover can cover a height-zero singleton
only with its own basic neighbourhood. -/
theorem lindelofDegree_eq (hk : ℵ₀ ≤ κ) (s : Scheme κ) :
    lindelofDegree (Point s) = Order.succ κ := by
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hk s).le) ?_
  have hcov : (⋃ p : Point s, basic p 1) = Set.univ :=
    eq_univ_of_forall fun p ↦ mem_iUnion.mpr ⟨p, self_mem p 1⟩
  obtain ⟨J, hj, hJ⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl
    (fun p ↦ open_basic p 1) hcov
  simp only [lift_id] at hj
  have hmem (α : SuccOrdIdx κ) : singletonPoint s α ∈ J := by
    have hx : singletonPoint s α ∈ ⋃ p ∈ J, basic p 1 := hJ.symm ▸ mem_univ _
    obtain ⟨p, hp, h⟩ := mem_iUnion₂.mp hx
    have he := eq_of_high h (by simp [singletonPoint])
    exact he.symm ▸ hp
  let f (α : SuccOrdIdx κ) : J := ⟨singletonPoint s α, hmem α⟩
  have hi : Injective f := fun _ _ h ↦ singleton_injective s (congrArg Subtype.val h)
  exact (mk_succOrdIdx κ).ge.trans ((mk_le_of_injective hi).trans hj)

end ColorWalk

/-- For every infinite κ a first-countable Hausdorff space has cellularity κ
and density, weight, Lindelöf degree and cardinality all equal to κ⁺. -/
theorem exists_walk_space {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, Order.succ κ, Order.succ κ, Order.succ κ, ℵ₀, Order.succ κ] := by
  obtain ⟨s⟩ := ColorWalk.exists_scheme hk
  have := ColorWalk.infinite hk s
  have := DiscreteCard.infinite hk
  refine ⟨ColorWalk.Point s ⊕ DiscreteCard κ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, ColorWalk.cellularity_le hk, ColorWalk.density_eq hk,
    ColorWalk.weight_eq hk, ColorWalk.lindelofDegree_eq hk, ColorWalk.character_eq,
    ColorWalk.card_eq hk, DiscreteCard.cellularity_eq hk, DiscreteCard.density_eq hk,
    DiscreteCard.weight_eq hk, DiscreteCard.lindelofDegree_eq hk, DiscreteCard.character_eq,
    DiscreteCard.card_eq hk, Order.le_succ κ]

assert_standard_axioms exists_walk_space

end TopologyByExample.Cardinals

end

end _Consolidated_005

-- Source: TopologyByExample.Cardinals.SpacesHigherSuslin
section _Consolidated_006

/-!
# Higher Souslin Trees, Compact Souslin Continua, and Bucket B of the GCH Core

This module generalizes the normal binary `ω₁`-Souslin tree (`SuslinLine.BinarySouslinTree`) to any
cardinal successor `Order.succ κ` and builds the compact Hausdorff `κ⁺`-Souslin continuum
`HigherSuslinContinuum T`, resolving all **4 profiles of Bucket B** (`L < c = χ < d = w = |X|`)
under `GCH` together with normal binary `κ⁺`-Souslin trees at `κ ∈ {ℵ₁, ℵ₂, ℵ₃}`:

1. `(1, 2, 2, 0, 1, 2)`: `HigherSuslinPinned T₁` (`κ = ℵ₁ = 𝔠`)
2. `(2, 3, 3, 0, 2, 3)`: `HigherSuslinPinned T₂` (`κ = ℵ₂`)
3. `(2, 3, 3, 1, 2, 3)`: `HigherSuslinPinned T₂ ⊕ NiemytzkiSub 𝔠`
4. `(3, 4, 4, 2, 3, 4)`: `HigherSuslinPinned T₃ ⊕ DiscreteCard ℵ₂`

Together with the `286` GCH witnesses already proved in `ClassicSixWitnesses`, this lifts verified
GCH-core coverage to `290 / 304` (`95.4%`). The consistency of `GCH ∧ ExistsHigherSouslinTrees123`
with `ZFC` is established in `TopologyByExample.Forcing.Examples.HigherSouslinGCH`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal Filter
open scoped Cardinal Ordinal Topology

namespace TopologyByExample.Cardinals

/-! ### Part 0: `NoMaxOrder` on `SuccOrdIdx κ` for Infinite `κ` -/

theorem noMaxOrder_succOrdIdx {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    NoMaxOrder (SuccOrdIdx κ) := by
  refine ⟨fun a ↦ ?_⟩
  have hlt : ordOf a + 1 < (Order.succ κ).ord := by
    rw [Cardinal.lt_ord]
    have h1 : (ordOf a).card ≤ κ := card_ordOf_le a
    have hadd : (ordOf a + 1).card ≤ κ := by
      rw [Ordinal.card_add, Ordinal.card_one]
      calc
        (ordOf a).card + 1 ≤ κ + 1 := add_le_add_left h1 1
        _ = max κ 1 := Cardinal.add_eq_max hκ
        _ = κ := max_eq_left (Cardinal.one_lt_aleph0.le.trans hκ)
    exact Order.lt_succ_iff.mpr hadd
  exact ⟨ofOrd (ordOf a + 1) hlt, ordOf_lt_iff.mp (by rw [ordOf_ofOrd]; exact Order.lt_succ _)⟩

theorem lt_succ_succOrdIdx {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (a : SuccOrdIdx κ) : a < Order.succ a := by
  have : NoMaxOrder (SuccOrdIdx κ) := noMaxOrder_succOrdIdx hκ
  exact Order.lt_succ a

theorem succ_le_succ_succOrdIdx {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    {a b : SuccOrdIdx κ} : Order.succ a ≤ Order.succ b ↔ a ≤ b := by
  have : NoMaxOrder (SuccOrdIdx κ) := noMaxOrder_succOrdIdx hκ
  exact Order.succ_le_succ_iff

/-! ### Part 1: Normal Binary `κ⁺`-Souslin Trees -/

/-- Initial-segment extension of coded binary sequences of ordinal length `< (Order.succ κ).ord`. -/
def HigherIsPrefix {κ : Cardinal.{0}} {N : Set (Lex (SuccOrdIdx κ → ℤ))}
    (height : N → SuccOrdIdx κ) (s t : N) : Prop :=
  height s ≤ height t ∧ ∀ a < height s, s.val a = t.val a

/-- A normal binary `(Order.succ κ)`-Souslin tree, specified purely in terms of padded binary
sequences and order: nodes have lengths in `SuccOrdIdx κ`, take values `±1` below their length
and `0` from their length on, are closed under initial segments, split binary at every node,
extend to every higher level `< (Order.succ κ).ord`, and have all antichains of size `≤ κ`. -/
structure HigherBinarySouslinTree (κ : Cardinal.{0}) where
  /-- The family of padded binary sequences. -/
  nodes : Set (Lex (SuccOrdIdx κ → ℤ))
  /-- At least one node exists. -/
  nonempty : nodes.Nonempty
  /-- The ordinal length of a node in `SuccOrdIdx κ`. -/
  height : nodes → SuccOrdIdx κ
  /-- Letters before the length are binary (`-1` or `1`). -/
  binary : ∀ t a, a < height t → t.val a = -1 ∨ t.val a = 1
  /-- The padding after the length is zero. -/
  zero : ∀ t a, height t ≤ a → t.val a = 0
  /-- Initial segments belong to the tree. -/
  initial : ∀ t a, a ≤ height t → ∃ s, height s = a ∧ HigherIsPrefix height s t
  /-- Every node has both binary immediate successors. -/
  split : ∀ t (e : ℤ), (e = -1 ∨ e = 1) →
    ∃ s, height s = Order.succ (height t) ∧ HigherIsPrefix height t s ∧ s.val (height t) = e
  /-- Every node extends to every higher level `< (Order.succ κ).ord`. -/
  normal : ∀ t a, height t ≤ a → ∃ s, height s = a ∧ HigherIsPrefix height t s
  /-- Every family of pairwise incompatible nodes has cardinality at most `κ`. -/
  antichains : ∀ A : Set nodes,
    (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬HigherIsPrefix height s t) → #A ≤ κ

/-- Existence of a normal binary `(Order.succ κ)`-Souslin tree. -/
def ExistsHigherBinarySouslinTree (κ : Cardinal.{0}) : Prop :=
  Nonempty (HigherBinarySouslinTree κ)

/-- Simultaneous existence of normal binary `κ⁺`-Souslin trees at `κ = ℵ₁, ℵ₂, ℵ₃`. -/
def ExistsHigherSouslinTrees123 : Prop :=
  ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} 1) ∧
  ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} 2) ∧
  ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} 3)

namespace HigherBinarySouslinTree

variable {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)

/-- Nodes ordered lexicographically, with terminating `0` strictly between `-1` and `1`. -/
abbrev Node : Type := T.nodes

instance : Nonempty T.Node := T.nonempty.to_subtype

/-- Initial-segment extension within the tree. -/
abbrev Prefix : T.Node → T.Node → Prop := HigherIsPrefix T.height

theorem prefix_refl (t : T.Node) : T.Prefix t t := ⟨le_rfl, fun _ _ ↦ rfl⟩

theorem prefix_trans {s t u : T.Node} (hst : T.Prefix s t) (htu : T.Prefix t u) :
    T.Prefix s u :=
  ⟨hst.1.trans htu.1, fun a ha ↦ (hst.2 a ha).trans (htu.2 a (ha.trans_le hst.1))⟩

theorem prefix_antisymm {s t : T.Node} (hst : T.Prefix s t) (hts : T.Prefix t s) : s = t := by
  have hh : T.height s = T.height t := le_antisymm hst.1 hts.1
  apply Subtype.ext
  apply ofLex.injective
  funext a
  by_cases ha : a < T.height s
  · exact hst.2 a ha
  · have h1 := T.zero s a (not_lt.mp ha)
    have h2 := T.zero t a (hh ▸ not_lt.mp ha)
    exact h1.trans h2.symm

theorem nonzero {t : T.Node} {a : SuccOrdIdx κ} (ha : a < T.height t) : t.val a ≠ 0 := by
  rcases T.binary t a ha with h | h <;> simp [h]

/-- The negative immediate successor of `t`. -/
def left (t : T.Node) : T.Node := (T.split t (-1) (Or.inl rfl)).choose

/-- The positive immediate successor of `t`. -/
def right (t : T.Node) : T.Node := (T.split t 1 (Or.inr rfl)).choose

theorem prefix_left (t : T.Node) : T.Prefix t (T.left t) :=
  (T.split t (-1) (Or.inl rfl)).choose_spec.2.1

theorem prefix_right (t : T.Node) : T.Prefix t (T.right t) :=
  (T.split t 1 (Or.inr rfl)).choose_spec.2.1

theorem left_value (t : T.Node) : (T.left t).val (T.height t) = -1 :=
  (T.split t (-1) (Or.inl rfl)).choose_spec.2.2

theorem right_value (t : T.Node) : (T.right t).val (T.height t) = 1 :=
  (T.split t 1 (Or.inr rfl)).choose_spec.2.2

theorem height_left (t : T.Node) : T.height (T.left t) = Order.succ (T.height t) :=
  (T.split t (-1) (Or.inl rfl)).choose_spec.1

theorem height_right (t : T.Node) : T.height (T.right t) = Order.succ (T.height t) :=
  (T.split t 1 (Or.inr rfl)).choose_spec.1

/-- Every extension of `T.left t` is lexicographically below `t`. -/
theorem lt_of_prefix_left (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) {t u : T.Node}
    (hu : T.Prefix (T.left t) u) : u < t := by
  refine ⟨T.height t, fun a ha ↦ ?_, ?_⟩
  · exact ((T.prefix_trans (T.prefix_left t) hu).2 a ha).symm
  · have hh : T.height t < T.height (T.left t) := by
      rw [height_left]
      exact lt_succ_succOrdIdx hκ _
    rw [← hu.2 _ hh, T.left_value, T.zero t _ le_rfl]
    norm_num

/-- Every extension of `T.right t` is lexicographically above `t`. -/
theorem lt_of_prefix_right (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) {t u : T.Node}
    (hu : T.Prefix (T.right t) u) : t < u := by
  refine ⟨T.height t, fun a ha ↦ ?_, ?_⟩
  · exact (T.prefix_trans (T.prefix_right t) hu).2 a ha
  · have hh : T.height t < T.height (T.right t) := by
      rw [height_right]
      exact lt_succ_succOrdIdx hκ _
    rw [← hu.2 _ hh, T.right_value, T.zero t _ le_rfl]
    norm_num

theorem left_lt (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (t : T.Node) : T.left t < t :=
  T.lt_of_prefix_left hκ (T.prefix_refl _)

theorem lt_right (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (t : T.Node) : t < T.right t :=
  T.lt_of_prefix_right hκ (T.prefix_refl _)

theorem noMinOrder_node (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) : NoMinOrder T.Node :=
  ⟨fun t ↦ ⟨T.left t, T.left_lt hκ t⟩⟩

theorem noMaxOrder_node (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) : NoMaxOrder T.Node :=
  ⟨fun t ↦ ⟨T.right t, T.lt_right hκ t⟩⟩

theorem nontrivial_node (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) : Nontrivial T.Node :=
  ⟨⟨Classical.arbitrary T.Node, T.right (Classical.arbitrary T.Node), (T.lt_right hκ _).ne⟩⟩

/-- Every lexicographic open interval contains the prefix cone of some node. -/
theorem exists_prefix_cone_subset (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) {s t : T.Node} (hst : s < t) :
    ∃ r : T.Node, ∀ u, T.Prefix r u → s < u ∧ u < t := by
  obtain ⟨a, he, ha⟩ := hst
  by_cases has : a < T.height s
  · refine ⟨T.right s, fun u hu ↦ ⟨T.lt_of_prefix_right hκ hu, ?_⟩⟩
    have hsu := T.prefix_trans (T.prefix_right s) hu
    refine ⟨a, fun b hb ↦ (hsu.2 b (hb.trans has)).symm.trans (he b hb), ?_⟩
    rwa [← hsu.2 a has]
  · have haz : s.val a = 0 := T.zero s a (le_of_not_gt has)
    have hat : a < T.height t := by
      by_contra hn
      have htz := T.zero t a (le_of_not_gt hn)
      simp [haz, htz] at ha
    refine ⟨T.left t, fun u hu ↦ ⟨?_, T.lt_of_prefix_left hκ hu⟩⟩
    have htu := T.prefix_trans (T.prefix_left t) hu
    refine ⟨a, fun b hb ↦ (he b hb).trans (htu.2 b (hb.trans hat)), ?_⟩
    rwa [← htu.2 a hat]

theorem denselyOrdered_node (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) : DenselyOrdered T.Node :=
  ⟨fun _ _ h ↦ by
    obtain ⟨r, hr⟩ := T.exists_prefix_cone_subset hκ h
    exact ⟨r, hr r (T.prefix_refl r)⟩⟩

/-- Two incompatible nodes have strictly separated prefix cones in the lexicographic order. -/
theorem incompatible_cones_ordered {s t : T.Node} (hst : ¬T.Prefix s t) (hts : ¬T.Prefix t s) :
    (∀ u v, T.Prefix s u → T.Prefix t v → u < v) ∨
      (∀ u v, T.Prefix s u → T.Prefix t v → v < u) := by
  have hex : ∃ a, a < T.height s ∧ a < T.height t ∧ s.val a ≠ t.val a := by
    by_contra hno
    push Not at hno
    rcases le_total (T.height s) (T.height t) with hle | hle
    · exact hst ⟨hle, fun a ha ↦ hno a ha (ha.trans_le hle)⟩
    · exact hts ⟨hle, fun a ha ↦ (hno a (ha.trans_le hle) ha).symm⟩
  let a := WellFounded.min (wellFounded_lt (α := SuccOrdIdx κ))
    {a | a < T.height s ∧ a < T.height t ∧ s.val a ≠ t.val a} hex
  obtain ⟨has, hat, hne⟩ := WellFounded.min_mem (wellFounded_lt (α := SuccOrdIdx κ))
    {a | a < T.height s ∧ a < T.height t ∧ s.val a ≠ t.val a} hex
  have hmin : ∀ b < a, s.val b = t.val b := fun b hb ↦ by
    by_contra hne'
    exact WellFounded.not_lt_min (wellFounded_lt (α := SuccOrdIdx κ))
      {a | a < T.height s ∧ a < T.height t ∧ s.val a ≠ t.val a}
      ⟨hb.trans has, hb.trans hat, hne'⟩ hb
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · left
    intro u v hu hv
    refine ⟨a, fun b hb ↦ ?_, ?_⟩
    · rw [← hu.2 b (hb.trans has), ← hv.2 b (hb.trans hat)]
      exact hmin b hb
    · rwa [← hu.2 a has, ← hv.2 a hat]
  · right
    intro u v hu hv
    refine ⟨a, fun b hb ↦ ?_, ?_⟩
    · rw [← hv.2 b (hb.trans hat), ← hu.2 b (hb.trans has)]
      exact (hmin b hb).symm
    · rwa [← hv.2 a hat, ← hu.2 a has]

/-- Every level `a : SuccOrdIdx κ` is nonempty. -/
theorem exists_node_of_height (a : SuccOrdIdx κ) : ∃ t : T.Node, T.height t = a := by
  obtain ⟨x, hx⟩ := T.nonempty
  let t0 : T.Node := ⟨x, hx⟩
  rcases le_total (T.height t0) a with hle | hle
  · obtain ⟨s, hs, _⟩ := T.normal t0 a hle
    exact ⟨s, hs⟩
  · obtain ⟨s, hs, _⟩ := T.initial t0 a hle
    exact ⟨s, hs⟩

/-- A `κ⁺`-Souslin tree has no chain intersecting every level `a : SuccOrdIdx κ`. -/
theorem no_full_chain (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (f : SuccOrdIdx κ → T.Node)
    (hht : ∀ a, T.height (f a) = a)
    (hmono : ∀ a b, a ≤ b → T.Prefix (f a) (f b)) : False := by
  let off : SuccOrdIdx κ → T.Node := fun a ↦
    if (f (Order.succ a)).val a = -1 then T.right (f a) else T.left (f a)
  have hoff_ht : ∀ a, T.height (off a) = Order.succ a := fun a ↦ by
    dsimp only [off]
    split_ifs <;> simp [height_left, height_right, hht]
  have hoff_pre : ∀ a, T.Prefix (f a) (off a) := fun a ↦ by
    dsimp only [off]
    split_ifs
    · exact T.prefix_right (f a)
    · exact T.prefix_left (f a)
  have hoff_val : ∀ a, (off a).val a ≠ (f (Order.succ a)).val a := fun a ↦ by
    dsimp only [off]
    split_ifs with h
    · have hr : (T.right (f a)).val a = 1 := by
        simpa only [hht a] using T.right_value (f a)
      rw [hr, h]; norm_num
    · have hl : (T.left (f a)).val a = -1 := by
        simpa only [hht a] using T.left_value (f a)
      rw [hl]; exact fun heq ↦ h heq.symm
  have hoff_anti : ∀ a b, a ≠ b → ¬T.Prefix (off a) (off b) := by
    intro a b hab hpre
    have hle : Order.succ a ≤ Order.succ b := by
      simpa only [hoff_ht] using hpre.1
    have hab_le : a ≤ b := (succ_le_succ_succOrdIdx hκ).mp hle
    have hab_lt : a < b := lt_of_le_of_ne hab_le hab
    have hsucc_le : Order.succ a ≤ b := Order.succ_le_of_lt hab_lt
    have ha_lt : a < T.height (off a) := by
      rw [hoff_ht]; exact lt_succ_succOrdIdx hκ a
    have ha_lt_succ : a < T.height (f (Order.succ a)) := by
      rw [hht]; exact lt_succ_succOrdIdx hκ a
    have h1 : (off a).val a = (off b).val a := hpre.2 a ha_lt
    have h2 : (f (Order.succ a)).val a = (f b).val a :=
      (hmono (Order.succ a) b hsucc_le).2 a ha_lt_succ
    have h3 : (f b).val a = (off b).val a :=
      (hoff_pre b).2 a (by rw [hht]; exact hab_lt)
    exact hoff_val a (h1.trans (h3.symm.trans h2.symm))
  have hoff_inj : Injective off := fun a b h ↦ by
    by_contra hne
    exact hoff_anti a b hne (h ▸ T.prefix_refl _)
  have hcard : #(range off) ≤ κ := by
    refine T.antichains (range off) ?_
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
    exact hoff_anti a b fun hab ↦ hne (congrArg off hab)
  rw [Cardinal.mk_range_eq off hoff_inj, mk_succOrdIdx] at hcard
  exact not_lt.mpr hcard (Order.lt_succ κ)

end HigherBinarySouslinTree

/-! ### Part 2: Dedekind–MacNeille Completion of a Dense Linear Order without Endpoints -/

/-- The Dedekind–MacNeille completion of a linear order `L`: subsets `I ⊆ L` equal to
`lowerBounds (upperBounds I)`. -/
structure DedekindCut (L : Type*) [LinearOrder L] where
  /-- Underlying lower set in `L`. -/
  set : Set L
  /-- Galois closure: every element below all upper bounds of `set` belongs to `set`. -/
  closed : ∀ x, (∀ y, (∀ z ∈ set, z ≤ y) → x ≤ y) → x ∈ set

namespace DedekindCut

variable {L : Type*} [LinearOrder L]

@[ext]
theorem ext {I J : DedekindCut L} (h : I.set = J.set) : I = J := by
  cases I; cases J; simp only [mk.injEq]; exact h

theorem down_closed (I : DedekindCut L) {x y : L} (hxy : x ≤ y) (hy : y ∈ I.set) : x ∈ I.set :=
  I.closed x fun _ hu ↦ hxy.trans (hu y hy)

instance : PartialOrder (DedekindCut L) where
  le I J := I.set ⊆ J.set
  le_refl _ := Subset.rfl
  le_trans _ _ _ h1 h2 := h1.trans h2
  le_antisymm _ _ h1 h2 := ext (Subset.antisymm h1 h2)

theorem le_iff {I J : DedekindCut L} : I ≤ J ↔ I.set ⊆ J.set := Iff.rfl

theorem lt_iff {I J : DedekindCut L} : I < J ↔ I.set ⊂ J.set := Iff.rfl

instance : LinearOrder (DedekindCut L) where
  le I J := I.set ⊆ J.set
  le_refl _ := Subset.rfl
  le_trans _ _ _ h1 h2 := h1.trans h2
  le_antisymm _ _ h1 h2 := ext (Subset.antisymm h1 h2)
  le_total I J := by
    by_cases h : I.set ⊆ J.set
    · exact Or.inl h
    · right
      obtain ⟨x, hxI, hxJ⟩ := Set.not_subset.mp h
      intro z hzJ
      by_cases hxz : x ≤ z
      · exact (hxJ (J.down_closed hxz hzJ)).elim
      · exact I.down_closed (le_of_not_ge hxz) hxI
  toDecidableLE := Classical.decRel _

/-- Normal closure of an arbitrary subset of `L`. -/
def close (S : Set L) : DedekindCut L where
  set := {x | ∀ y, (∀ z ∈ S, z ≤ y) → x ≤ y}
  closed _ hx y hy := hx y fun _ hz ↦ hz y hy

theorem subset_close (S : Set L) : S ⊆ (close S).set :=
  fun z hz _ hy ↦ hy z hz

theorem close_le_iff {S : Set L} {J : DedekindCut L} : close S ≤ J ↔ S ⊆ J.set := by
  refine ⟨fun h ↦ (subset_close S).trans h, fun h x hx ↦ ?_⟩
  exact J.closed x fun y hy ↦ hx y fun z hz ↦ hy z (h hz)

/-- The canonical order embedding `L ↪o DedekindCut L` sending `x ↦ (-∞, x]`. -/
def embed (x : L) : DedekindCut L where
  set := Set.Iic x
  closed _ hw := hw x fun _ hz ↦ hz

theorem embed_le_iff {x y : L} : embed x ≤ embed y ↔ x ≤ y :=
  ⟨fun h ↦ h le_rfl, fun h _ hz ↦ hz.trans h⟩

theorem embed_lt_iff {x y : L} : embed x < embed y ↔ x < y := by
  rw [lt_iff_le_not_ge, embed_le_iff, embed_le_iff, lt_iff_le_not_ge]

theorem mem_iff_embed_le {x : L} {I : DedekindCut L} : x ∈ I.set ↔ embed x ≤ I :=
  ⟨fun hx _ hz ↦ I.down_closed hz hx, fun h ↦ h le_rfl⟩

theorem le_embed_iff {I : DedekindCut L} {y : L} : I ≤ embed y ↔ ∀ z ∈ I.set, z ≤ y := Iff.rfl

instance [NoMinOrder L] : CompleteLattice (DedekindCut L) where
  top := ⟨Set.univ, fun _ _ ↦ trivial⟩
  le_top _ _ _ := trivial
  bot := ⟨∅, fun x hx ↦ by
    obtain ⟨y, hy⟩ := exists_lt x
    exact (not_le_of_gt hy (hx y fun _ h ↦ h.elim)).elim⟩
  bot_le _ _ h := h.elim
  sSup S := close (⋃ I ∈ S, I.set)
  isLUB_sSup S := ⟨fun I hI ↦ by
    change I.set ⊆ (close (⋃ J ∈ S, J.set)).set
    exact (Set.subset_biUnion_of_mem hI).trans (subset_close _),
    fun J hJ ↦ close_le_iff.mpr (Set.iUnion₂_subset fun I hI ↦ hJ hI)⟩
  sInf S := ⟨⋂ I ∈ S, I.set, fun x hx ↦ Set.mem_iInter₂.mpr fun I hI ↦
    I.closed x fun y hy ↦ hx y fun z hz ↦ hy z (Set.mem_iInter₂.mp hz I hI)⟩
  isGLB_sInf S := ⟨fun I hI x hx ↦ Set.mem_iInter₂.mp hx I hI,
    fun J hJ x hx ↦ Set.mem_iInter₂.mpr fun I hI ↦ hJ hI hx⟩
  sup := max
  le_sup_left := le_max_left
  le_sup_right := le_max_right
  sup_le _ _ _ := max_le
  inf := min
  inf_le_left := min_le_left
  inf_le_right := min_le_right
  le_inf _ _ _ := le_min

instance [NoMinOrder L] : CompleteLinearOrder (DedekindCut L) :=
  { (inferInstance : CompleteLattice (DedekindCut L)),
    (inferInstance : LinearOrder (DedekindCut L)),
    LinearOrder.toBiheytingAlgebra (DedekindCut L) with }

theorem exists_embed_between [DenselyOrdered L] {I J : DedekindCut L} (hIJ : I < J) :
    ∃ x : L, I < embed x ∧ embed x < J := by
  obtain ⟨y, hyJ, hyI⟩ := Set.ssubset_iff_exists.mp hIJ |>.2
  have hex : ∃ u : L, (∀ z ∈ I.set, z ≤ u) ∧ u < y := by
    by_contra hno
    push Not at hno
    exact hyI (I.closed y fun u hu ↦ hno u hu)
  obtain ⟨u, huI, huy⟩ := hex
  obtain ⟨m, hum, hmy⟩ := exists_between huy
  refine ⟨m, ?_, ?_⟩
  · exact lt_of_le_of_lt (le_embed_iff.mpr huI) (embed_lt_iff.mpr hum)
  · exact lt_of_lt_of_le (embed_lt_iff.mpr hmy) (mem_iff_embed_le.mp hyJ)

instance [DenselyOrdered L] : DenselyOrdered (DedekindCut L) :=
  ⟨fun _ _ h ↦ let ⟨x, h1, h2⟩ := exists_embed_between h; ⟨embed x, h1, h2⟩⟩

instance [Nonempty L] [NoMinOrder L] : Nontrivial (DedekindCut L) := by
  obtain ⟨x⟩ := ‹Nonempty L›
  refine ⟨⟨⊥, embed x, fun h ↦ ?_⟩⟩
  have hx : x ∈ (⊥ : DedekindCut L).set := h ▸ (le_rfl : x ≤ x)
  exact hx

instance : TopologicalSpace (DedekindCut L) := Preorder.topology (DedekindCut L)

instance : OrderTopology (DedekindCut L) := ⟨rfl⟩

instance [NoMinOrder L] : CompactSpace (DedekindCut L) := by
  constructor
  have h : (Set.univ : Set (DedekindCut L)) = Set.Icc ⊥ ⊤ := by
    ext x; simp
  rw [h]
  exact isCompact_Icc

/-- Every nonempty open set in a nontrivial bounded densely ordered `OrderTopology` contains a
nonempty open interval `(a, b)`. -/
theorem exists_Ioo_subset_of_isOpen {X : Type*} [LinearOrder X] [BoundedOrder X] [Nontrivial X]
    [TopologicalSpace X] [OrderTopology X]
    {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ a b : X, a < b ∧ Set.Ioo a b ⊆ U := by
  obtain ⟨x, hxU⟩ := hne
  have hnhds : U ∈ 𝓝 x := hU.mem_nhds hxU
  by_cases hbot : x = ⊥
  · subst hbot
    obtain ⟨b, hb, hsub⟩ := nhds_bot_basis.mem_iff.mp hnhds
    exact ⟨⊥, b, hb, fun w hw ↦ hsub hw.2⟩
  · by_cases htop : x = ⊤
    · subst htop
      obtain ⟨a, ha, hsub⟩ := nhds_top_basis.mem_iff.mp hnhds
      exact ⟨a, ⊤, ha, fun w hw ↦ hsub hw.1⟩
    · have hl : ∃ l, l < x := ⟨⊥, bot_lt_iff_ne_bot.mpr hbot⟩
      have hu : ∃ u, x < u := ⟨⊤, lt_top_iff_ne_top.mpr htop⟩
      obtain ⟨⟨a, b⟩, ⟨hax, hxb⟩, hsub⟩ := (nhds_basis_Ioo' hl hu).mem_iff.mp hnhds
      exact ⟨a, b, hax.trans hxb, hsub⟩

/-- Every nonempty open set in `DedekindCut L` contains a nonempty open interval
`(embed s, embed t)` with `s < t`. -/
theorem exists_embed_Ioo_subset [Nonempty L] [DenselyOrdered L] [NoMinOrder L]
    {U : Set (DedekindCut L)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ s t : L, s < t ∧ Set.Ioo (embed s) (embed t) ⊆ U := by
  obtain ⟨a, b, hab, hsub⟩ := exists_Ioo_subset_of_isOpen hU hne
  obtain ⟨s, has, hsb⟩ := exists_embed_between hab
  obtain ⟨t, hst, htb⟩ := exists_embed_between hsb
  exact ⟨s, t, embed_lt_iff.mp hst, fun w hw ↦ hsub ⟨has.trans hw.1, hw.2.trans htb⟩⟩

end DedekindCut

/-! ### Part 3: Character Bound `χ(X) ≤ c(X)` for Bounded Densely Ordered LOTS -/

/-- In any densely ordered linear order with the order topology, every initial segment `Iio x` has
a cofinal subset of cardinality at most `cellularity X`. -/
private theorem exists_cofinal_Iio_le_cellularity {X : Type} [LinearOrder X] [TopologicalSpace X]
    [OrderTopology X] [DenselyOrdered X] (x : X) :
    ∃ A : Set X, A ⊆ Set.Iio x ∧ #A ≤ cellularity X ∧ ∀ y < x, ∃ a ∈ A, y ≤ a := by
  classical
  let κ := cellularity X
  have hκ : (ℵ₀ : Cardinal.{0}) ≤ κ := aleph0_le_cellularity X
  let step : ∀ α : SuccOrdIdx κ, (∀ β < α, Option {y : X // y < x}) → Option {y : X // y < x} :=
    fun α prev ↦
      if h : ∃ y : {y : X // y < x}, ∀ β (hβ : β < α), ∀ z, prev β hβ = some z → z.val < y.val then
        some h.choose
      else none
  let f : SuccOrdIdx κ → Option {y : X // y < x} :=
    WellFounded.fix (wellFounded_lt (α := SuccOrdIdx κ)) step
  have hf_eq : ∀ α, f α = step α (fun β _ ↦ f β) :=
    fun α ↦ WellFounded.fix_eq (wellFounded_lt (α := SuccOrdIdx κ)) step α
  have hnone : ∃ α : SuccOrdIdx κ, f α = none := by
    by_contra hall
    push Not at hall
    let g : SuccOrdIdx κ → {y : X // y < x} := fun α ↦ (Option.isSome_iff_exists.mp
      (Option.ne_none_iff_isSome.mp (hall α))).choose
    have hg_eq : ∀ α, f α = some (g α) := fun α ↦
      (Option.isSome_iff_exists.mp (Option.ne_none_iff_isSome.mp (hall α))).choose_spec
    have hg_mono : ∀ {β α : SuccOrdIdx κ}, β < α → (g β).val < (g α).val := by
      intro β α hβα
      have hstep := hf_eq α
      rw [hg_eq α] at hstep
      dsimp only [step] at hstep
      split_ifs at hstep with hex
      · have hch : hex.choose = g α := Option.some.inj hstep.symm
        rw [← hch]
        exact hex.choose_spec β hβα (g β) (hg_eq β)
    let fam : SuccOrdIdx κ → Set X := fun α ↦ Set.Ioo (g α).val (g (Order.succ α)).val
    have hfam_open : ∀ α, IsOpen (fam α) := fun _ ↦ isOpen_Ioo
    have hfam_ne : ∀ α, (fam α).Nonempty := fun α ↦
      let ⟨m, hm1, hm2⟩ := exists_between (hg_mono (lt_succ_succOrdIdx hκ α))
      ⟨m, hm1, hm2⟩
    have hfam_disj : Pairwise (Disjoint on fam) := by
      intro α β hne
      rw [Function.onFun, Set.disjoint_left]
      intro w hwα hwβ
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have h1 : (g (Order.succ α)).val ≤ (g β).val := by
          rcases (Order.succ_le_of_lt hlt).lt_or_eq with h | h
          · exact (hg_mono h).le
          · rw [h]
        exact not_lt_of_ge (hwα.2.le.trans h1) hwβ.1
      · have h1 : (g (Order.succ β)).val ≤ (g α).val := by
          rcases (Order.succ_le_of_lt hgt).lt_or_eq with h | h
          · exact (hg_mono h).le
          · rw [h]
        exact not_lt_of_ge (hwβ.2.le.trans h1) hwα.1
    have hfam_inj : Injective fam := fun α β h ↦ by
      by_contra hne
      obtain ⟨w, hw⟩ := hfam_ne α
      exact Set.disjoint_left.mp (hfam_disj hne) hw (h ▸ hw)
    have hle : #(range fam) ≤ cellularity X :=
      mk_le_cellularity (by rintro _ ⟨α, rfl⟩; exact ⟨hfam_open α, hfam_ne α⟩)
        (by
          rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne
          exact hfam_disj fun h ↦ hne (congrArg fam h))
    rw [Cardinal.mk_range_eq fam hfam_inj, mk_succOrdIdx] at hle
    exact not_lt.mpr hle (Order.lt_succ κ)
  obtain ⟨α₀, hα₀⟩ := hnone
  let A : Set X := {y | ∃ β < α₀, ∃ z : {z : X // z < x}, f β = some z ∧ z.val = y}
  refine ⟨A, ?_, ?_, ?_⟩
  · rintro y ⟨_, _, z, _, rfl⟩; exact z.property
  · have hsub : A ⊆ range (fun p : {β : SuccOrdIdx κ // β < α₀} ↦
        (f p.val).elim x Subtype.val) := by
      rintro y ⟨β, hβ, z, hfz, rfl⟩
      refine ⟨⟨β, hβ⟩, ?_⟩
      simp [hfz]
    calc
      #A ≤ #(range (fun p : {β : SuccOrdIdx κ // β < α₀} ↦ (f p.val).elim x Subtype.val)) :=
        Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #{β : SuccOrdIdx κ // β < α₀} := Cardinal.mk_range_le
      _ = (ordOf α₀).card := by
        let e : {β : SuccOrdIdx κ // β < α₀} ≃ (ordOf α₀).ToType :=
          { toFun := fun p ↦ (Ordinal.ToType.mk : Set.Iio (ordOf α₀) ≃o (ordOf α₀).ToType)
              ⟨ordOf p.val, ordOf_lt_iff.mpr p.property⟩
            invFun := fun a ↦
              let o := ((Ordinal.ToType.mk : Set.Iio (ordOf α₀) ≃o (ordOf α₀).ToType).symm a)
              ⟨ofOrd o.val (o.property.trans (ordOf_lt α₀)),
                ordOf_lt_iff.mp (by rw [ordOf_ofOrd]; exact o.property)⟩
            left_inv := fun p ↦ by ext; simp
            right_inv := fun a ↦ by
              apply (Ordinal.ToType.mk : Set.Iio (ordOf α₀) ≃o (ordOf α₀).ToType).symm.injective
              ext; simp }
        rw [Cardinal.mk_congr e, Cardinal.mk_toType]
      _ ≤ κ := card_ordOf_le α₀
  · intro y hy
    have hstep := hf_eq α₀
    rw [hα₀] at hstep
    dsimp only [step] at hstep
    split_ifs at hstep with hex
    · push Not at hex
      obtain ⟨β, hβ, z, hfz, hle⟩ := hex ⟨y, hy⟩
      exact ⟨z.val, ⟨β, hβ, z, hfz, rfl⟩, hle⟩

/-- In any bounded nontrivial densely ordered linear order with the order topology,
`character X ≤ cellularity X`. -/
theorem character_le_cellularity_of_denselyOrdered {X : Type} [LinearOrder X] [BoundedOrder X]
    [Nontrivial X] [TopologicalSpace X] [OrderTopology X] [DenselyOrdered X] :
    character X ≤ cellularity X := by
  have hκ_inf : (ℵ₀ : Cardinal.{0}) ≤ cellularity X := aleph0_le_cellularity X
  rw [character_le_iff hκ_inf]
  intro x
  obtain ⟨A, hAsub, hAcard, hAcof⟩ := exists_cofinal_Iio_le_cellularity x
  have hcell_od : cellularity Xᵒᵈ = cellularity X := by
    let e : Xᵒᵈ ≃ₜ X :=
      { toFun := OrderDual.ofDual
        invFun := OrderDual.toDual
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun := continuous_id
        continuous_invFun := continuous_id }
    exact cellularity_homeomorph e
  obtain ⟨B', hB'sub, hB'card, hB'cof⟩ :=
    exists_cofinal_Iio_le_cellularity (X := Xᵒᵈ) (OrderDual.toDual x)
  rw [hcell_od] at hB'card
  let B : Set X := OrderDual.ofDual '' B'
  have hBsub : B ⊆ Set.Ioi x := by
    rintro y ⟨z, hz, rfl⟩
    exact hB'sub hz
  have hBcard : #B ≤ cellularity X := (Cardinal.mk_image_le).trans hB'card
  have hBcoi : ∀ y > x, ∃ b ∈ B, b ≤ y := fun y hy ↦ by
    obtain ⟨z, hz, hzy⟩ := hB'cof (OrderDual.toDual y) hy
    exact ⟨OrderDual.ofDual z, ⟨z, hz, rfl⟩, hzy⟩
  let ℬ : Set (Set X) :=
    ((fun a ↦ Set.Ioi a) '' A) ∪
    (((fun b ↦ Set.Iio b) '' B) ∪ range (fun p : A × B ↦ Set.Ioo p.1.val p.2.val))
  have hℬcard : #ℬ ≤ cellularity X := by
    have h1 : #((fun a ↦ Set.Ioi a) '' A) ≤ cellularity X := (Cardinal.mk_image_le).trans hAcard
    have h2 : #((fun b ↦ Set.Iio b) '' B) ≤ cellularity X := (Cardinal.mk_image_le).trans hBcard
    have h3 : #(range (fun p : A × B ↦ Set.Ioo p.1.val p.2.val)) ≤ cellularity X := by
      calc
        #(range (fun p : A × B ↦ Set.Ioo p.1.val p.2.val)) ≤ #(A × B) := Cardinal.mk_range_le
        _ = #A * #B := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ cellularity X * cellularity X := mul_le_mul' hAcard hBcard
        _ = cellularity X := Cardinal.mul_eq_self hκ_inf
    have h23 : #(((fun b ↦ Set.Iio b) '' B) ∪
        range (fun p : A × B ↦ Set.Ioo p.1.val p.2.val) : Set (Set X)) ≤ cellularity X := by
      refine (Cardinal.mk_union_le _ _).trans ?_
      rw [← Cardinal.add_eq_self hκ_inf]
      exact add_le_add h2 h3
    refine (Cardinal.mk_union_le _ _).trans ?_
    rw [← Cardinal.add_eq_self hκ_inf]
    exact add_le_add h1 h23
  have hℬopen : ∀ V ∈ ℬ, IsOpen V ∧ x ∈ V := by
    intro V hV
    rcases hV with ⟨a, ha, rfl⟩ | (⟨b, hb, rfl⟩ | ⟨⟨⟨a, ha⟩, ⟨b, hb⟩⟩, rfl⟩)
    · exact ⟨isOpen_Ioi, hAsub ha⟩
    · exact ⟨isOpen_Iio, hBsub hb⟩
    · exact ⟨isOpen_Ioo, ⟨hAsub ha, hBsub hb⟩⟩
  have hℬbase : ∀ U, IsOpen U → x ∈ U → ∃ V ∈ ℬ, V ⊆ U := by
    intro U hUo hxU
    have hU : U ∈ 𝓝 x := hUo.mem_nhds hxU
    by_cases hbot : x = ⊥
    · subst hbot
      obtain ⟨z, hz, hsub⟩ := nhds_bot_basis.mem_iff.mp hU
      obtain ⟨b, hbB, hbz⟩ := hBcoi z hz
      exact ⟨Set.Iio b, Or.inr (Or.inl ⟨b, hbB, rfl⟩), fun w hw ↦ hsub (lt_of_lt_of_le hw hbz)⟩
    · by_cases htop : x = ⊤
      · subst htop
        obtain ⟨y, hy, hsub⟩ := nhds_top_basis.mem_iff.mp hU
        obtain ⟨a, haA, hya⟩ := hAcof y hy
        exact ⟨Set.Ioi a, Or.inl ⟨a, haA, rfl⟩, fun w hw ↦ hsub (lt_of_le_of_lt hya hw)⟩
      · have hl : ∃ l, l < x := ⟨⊥, bot_lt_iff_ne_bot.mpr hbot⟩
        have hu : ∃ u, x < u := ⟨⊤, lt_top_iff_ne_top.mpr htop⟩
        obtain ⟨⟨y, z⟩, ⟨hyx, hxz⟩, hsub⟩ := (nhds_basis_Ioo' hl hu).mem_iff.mp hU
        obtain ⟨a, haA, hya⟩ := hAcof y hyx
        obtain ⟨b, hbB, hbz⟩ := hBcoi z hxz
        exact ⟨Set.Ioo a b, Or.inr (Or.inr ⟨⟨⟨a, haA⟩, ⟨b, hbB⟩⟩, rfl⟩), fun w hw ↦
          hsub ⟨lt_of_le_of_lt hya hw.1, lt_of_lt_of_le hw.2 hbz⟩⟩
  exact ⟨ℬ, hℬopen, hℬbase, hℬcard⟩

/-! ### Part 4: Compact `κ⁺`-Souslin Continuum `HigherSuslinContinuum T` -/

/-- The compact Hausdorff `κ⁺`-Souslin continuum: the Dedekind–MacNeille completion of the
lexicographically ordered nodes of a normal binary `κ⁺`-Souslin tree `T`. -/
abbrev HigherSuslinContinuum {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ) : Type :=
  DedekindCut T.Node

namespace HigherSuslinContinuum

variable {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)

/-- The open cone interval of a tree node `t` inside `HigherSuslinContinuum T`: all points strictly
between two embedded extensions of `t`. -/
def coneSet (t : T.Node) : Set (HigherSuslinContinuum T) :=
  {x | ∃ u₁ u₂ : T.Node, T.Prefix t u₁ ∧ T.Prefix t u₂ ∧
    DedekindCut.embed u₁ < x ∧ x < DedekindCut.embed u₂}

theorem isOpen_coneSet (t : T.Node) : IsOpen (coneSet T t) := by
  have hEq : coneSet T t =
      ⋃ (u₁ : {u : T.Node // T.Prefix t u}) (u₂ : {u : T.Node // T.Prefix t u}),
        Set.Ioo (DedekindCut.embed u₁.val) (DedekindCut.embed u₂.val) := by
    ext x
    simp only [coneSet, Set.mem_ofPred_eq, Set.mem_iUnion, Set.mem_Ioo]
    constructor
    · rintro ⟨u₁, u₂, hu₁, hu₂, h1, h2⟩; exact ⟨⟨u₁, hu₁⟩, ⟨u₂, hu₂⟩, h1, h2⟩
    · rintro ⟨⟨u₁, hu₁⟩, ⟨u₂, hu₂⟩, h1, h2⟩; exact ⟨u₁, u₂, hu₁, hu₂, h1, h2⟩
  rw [hEq]
  exact isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_Ioo

theorem embed_mem_coneSet (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (t : T.Node) :
    DedekindCut.embed t ∈ coneSet T t :=
  ⟨T.left t, T.right t, T.prefix_left t, T.prefix_right t,
    DedekindCut.embed_lt_iff.mpr (T.left_lt hκ t), DedekindCut.embed_lt_iff.mpr (T.lt_right hκ t)⟩

theorem coneSet_nonempty (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (t : T.Node) : (coneSet T t).Nonempty :=
  ⟨DedekindCut.embed t, embed_mem_coneSet T hκ t⟩

theorem coneSet_mono {s t : T.Node} (hst : T.Prefix s t) : coneSet T t ⊆ coneSet T s := by
  rintro x ⟨u₁, u₂, hu₁, hu₂, h1, h2⟩
  exact ⟨u₁, u₂, T.prefix_trans hst hu₁, T.prefix_trans hst hu₂, h1, h2⟩

theorem coneSet_disjoint_of_incompatible {s t : T.Node} (hst : ¬T.Prefix s t)
    (hts : ¬T.Prefix t s) : Disjoint (coneSet T s) (coneSet T t) := by
  rw [Set.disjoint_left]
  rintro x ⟨u₁, u₂, hu₁, hu₂, h1, h2⟩ ⟨v₁, v₂, hv₁, hv₂, k1, k2⟩
  rcases T.incompatible_cones_ordered hst hts with hlt | hgt
  · have h : DedekindCut.embed u₂ < DedekindCut.embed v₁ :=
      DedekindCut.embed_lt_iff.mpr (hlt u₂ v₁ hu₂ hv₁)
    exact not_lt_of_gt (h2.trans h) k1
  · have h : DedekindCut.embed v₂ < DedekindCut.embed u₁ :=
      DedekindCut.embed_lt_iff.mpr (hgt u₁ v₂ hu₁ hv₂)
    exact not_lt_of_gt (k2.trans h) h1

/-- Every nonempty open set in `HigherSuslinContinuum T` contains the embedded prefix cone of some
node `r ∈ T`. -/
theorem exists_node_cone_subset (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    {U : Set (HigherSuslinContinuum T)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ r : T.Node, ∀ u, T.Prefix r u → DedekindCut.embed u ∈ U := by
  have : NoMinOrder T.Node := T.noMinOrder_node hκ
  have : NoMaxOrder T.Node := T.noMaxOrder_node hκ
  have : DenselyOrdered T.Node := T.denselyOrdered_node hκ
  obtain ⟨s, t, hst, hsub⟩ := DedekindCut.exists_embed_Ioo_subset hU hne
  obtain ⟨r, hr⟩ := T.exists_prefix_cone_subset hκ hst
  exact ⟨r, fun u hu ↦ hsub ⟨DedekindCut.embed_lt_iff.mpr (hr u hu).1,
    DedekindCut.embed_lt_iff.mpr (hr u hu).2⟩⟩

theorem cellularity_le (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    cellularity (HigherSuslinContinuum T) ≤ κ := by
  rw [cellularity_le_iff hκ]
  intro 𝒰 hopen hdisj
  choose r hr using fun u : 𝒰 ↦
    exists_node_cone_subset T hκ (hopen u u.property).1 (hopen u u.property).2
  have hanti : ∀ u v : 𝒰, u ≠ v → ¬T.Prefix (r u) (r v) := by
    intro u v huv hpre
    have hi : DedekindCut.embed (r v) ∈ u.val := hr u (r v) hpre
    have hj : DedekindCut.embed (r v) ∈ v.val := hr v (r v) (T.prefix_refl _)
    exact Set.disjoint_left.mp (hdisj u.property v.property (Subtype.coe_ne_coe.mpr huv)) hi hj
  have hinj : Injective r := fun u v h ↦ by
    by_contra hne
    exact hanti u v hne (h ▸ T.prefix_refl _)
  have hcard : #(range r) ≤ κ := by
    refine T.antichains (range r) ?_
    rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩ hne
    exact hanti u v fun huv ↦ hne (congrArg r huv)
  simpa [Cardinal.mk_range_eq r hinj] using hcard

theorem character_le (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    character (HigherSuslinContinuum T) ≤ κ := by
  have : NoMinOrder T.Node := T.noMinOrder_node hκ
  have : DenselyOrdered T.Node := T.denselyOrdered_node hκ
  exact character_le_cellularity_of_denselyOrdered.trans (cellularity_le T hκ)

theorem lindelofDegree_eq (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    lindelofDegree (HigherSuslinContinuum T) = ℵ₀ := by
  have : NoMinOrder T.Node := T.noMinOrder_node hκ
  exact lindelofDegree_eq_aleph0_iff.mpr inferInstance

/-- Every single point `x` in `HigherSuslinContinuum T` misses all node cones at some level
`a : SuccOrdIdx κ`. -/
theorem exists_level_disjoint (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (x : HigherSuslinContinuum T) :
    ∃ a : SuccOrdIdx κ, ∀ t : T.Node, T.height t = a → x ∉ coneSet T t := by
  by_contra hno
  push Not at hno
  choose f hfht hfx using hno
  have hmono : ∀ a b : SuccOrdIdx κ, a ≤ b → T.Prefix (f a) (f b) := by
    intro a b hab
    have hle_b : a ≤ T.height (f b) := by rw [hfht b]; exact hab
    obtain ⟨s, hsht, hspre⟩ := T.initial (f b) a hle_b
    have hxs : x ∈ coneSet T s := coneSet_mono T hspre (hfx b)
    have hsf : s = f a := by
      by_contra hne
      have h1 : ¬T.Prefix s (f a) := fun hp ↦
        hne (T.prefix_antisymm hp (by
          have hh : T.height s = T.height (f a) := hsht.trans (hfht a).symm
          exact ⟨hh.symm.le, fun c hc ↦ (hp.2 c (hh ▸ hc)).symm⟩))
      have h2 : ¬T.Prefix (f a) s := fun hp ↦
        hne (T.prefix_antisymm (by
          have hh : T.height s = T.height (f a) := hsht.trans (hfht a).symm
          exact ⟨hh.le, fun c hc ↦ (hp.2 c (hh.symm ▸ hc)).symm⟩) hp)
      exact Set.disjoint_left.mp (coneSet_disjoint_of_incompatible T h1 h2) hxs (hfx a)
    exact hsf ▸ hspre
  exact T.no_full_chain hκ f hfht hmono

/-- No subset of cardinality `≤ κ` is dense in `HigherSuslinContinuum T`, so `κ⁺ ≤ d`. -/
theorem succ_le_density (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Order.succ κ ≤ density (HigherSuslinContinuum T) := by
  by_contra hlt
  have hle : density (HigherSuslinContinuum T) ≤ κ := Order.lt_succ_iff.mp (not_le.mp hlt)
  obtain ⟨D, hDdense, hDcard⟩ := exists_dense_mk_le_density (HigherSuslinContinuum T)
  have hDle : #D ≤ κ := hDcard.trans hle
  choose lv hlv using fun x : D ↦ exists_level_disjoint T hκ x.val
  have hImgCard : #(range lv) ≤ κ := Cardinal.mk_range_le.trans hDle
  obtain ⟨a, ha⟩ := exists_strict_upper_bound_succOrdIdx hκ hImgCard
  obtain ⟨t, ht⟩ := T.exists_node_of_height a
  obtain ⟨x, hxt, hxD⟩ := hDdense.inter_open_nonempty (coneSet T t) (isOpen_coneSet T t)
    (coneSet_nonempty T hκ t)
  have hle_a : lv ⟨x, hxD⟩ ≤ T.height t := ht ▸ (ha (lv ⟨x, hxD⟩) ⟨⟨x, hxD⟩, rfl⟩).le
  obtain ⟨s, hsht, hspre⟩ := T.initial t (lv ⟨x, hxD⟩) hle_a
  exact hlv ⟨x, hxD⟩ s hsht (coneSet_mono T hspre hxt)

theorem infinite_of_aleph0_le (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Infinite (HigherSuslinContinuum T) := by
  have h1 : (ℵ₀ : Cardinal.{0}) ≤ card (HigherSuslinContinuum T) :=
    ((hκ.trans (Order.le_succ κ)).trans (succ_le_density T hκ)).trans (density_le_card _)
  by_contra hfin
  rw [not_infinite_iff_finite] at hfin
  have hlt : #(HigherSuslinContinuum T) < (ℵ₀ : Cardinal.{0}) := Cardinal.mk_lt_aleph0
  have hcard : card (HigherSuslinContinuum T) = ℵ₀ := by
    unfold card
    exact max_eq_left hlt.le
  have hsucc : Order.succ κ ≤ ℵ₀ :=
    ((succ_le_density T hκ).trans (density_le_card _)).trans hcard.le
  exact not_lt.mpr (hsucc.trans hκ) (Order.lt_succ κ)

/-- Under `GCH`, `card (HigherSuslinContinuum T) = Order.succ κ`. -/
theorem card_eq_of_gch (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hGCH : GCH.{0}) :
    card (HigherSuslinContinuum T) = Order.succ κ := by
  have : Infinite (HigherSuslinContinuum T) := infinite_of_aleph0_le T hκ
  refine le_antisymm ?_ ((succ_le_density T hκ).trans (density_le_card _))
  calc
    card (HigherSuslinContinuum T) ≤ (2 : Cardinal.{0}) ^
        (cellularity (HigherSuslinContinuum T) * character (HigherSuslinContinuum T)) :=
      card_le_two_pow_cellularity_mul_character _
    _ ≤ (2 : Cardinal.{0}) ^ (κ * κ) :=
      Cardinal.power_le_power_left two_ne_zero (mul_le_mul' (cellularity_le T hκ)
        (character_le T hκ))
    _ = (2 : Cardinal.{0}) ^ κ := by rw [Cardinal.mul_eq_self hκ]
    _ = Order.succ κ := hGCH κ hκ

/-- Under `GCH`, `density (HigherSuslinContinuum T) = Order.succ κ`. -/
theorem density_eq_of_gch (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hGCH : GCH.{0}) :
    density (HigherSuslinContinuum T) = Order.succ κ :=
  le_antisymm ((density_le_card _).trans (card_eq_of_gch T hκ hGCH).le) (succ_le_density T hκ)

/-- Under `GCH`, `weight (HigherSuslinContinuum T) = Order.succ κ`. -/
theorem weight_eq_of_gch (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hGCH : GCH.{0}) :
    weight (HigherSuslinContinuum T) = Order.succ κ := by
  refine le_antisymm ?_ ((succ_le_density T hκ).trans (density_le_weight _))
  calc
    weight (HigherSuslinContinuum T) ≤
        max (card (HigherSuslinContinuum T)) (character (HigherSuslinContinuum T)) :=
      weight_le_max_card_character _
    _ ≤ max (Order.succ κ) κ :=
      max_le_max (card_eq_of_gch T hκ hGCH).le (character_le T hκ)
    _ = Order.succ κ := max_eq_left (Order.le_succ κ)

end HigherSuslinContinuum

/-! ### Part 5: Pinned Space `HigherSuslinPinned T` and All Four Bucket B Profiles -/

/-- The pinned compact Hausdorff `κ⁺`-Souslin continuum `HigherSuslinContinuum T ⊕ FortCard κ`,
which pins `c = χ = κ` while keeping `L = ℵ₀` and `d = w = card = κ⁺` under `GCH`. -/
abbrev HigherSuslinPinned {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ) : Type :=
  HigherSuslinContinuum T ⊕ FortCard κ

theorem classicSixVec_higherSuslinPinned {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)
    (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hGCH : GCH.{0}) :
    classicSixVec (HigherSuslinPinned T) =
      ![κ, Order.succ κ, Order.succ κ, ℵ₀, κ, Order.succ κ] := by
  have : Infinite (HigherSuslinContinuum T) := HigherSuslinContinuum.infinite_of_aleph0_le T hκ
  have : Infinite κ.out := Cardinal.aleph0_le_mk_iff.mp (by rw [Cardinal.mk_out]; exact hκ)
  have : Infinite (FortCard κ) :=
    Infinite.of_injective (Option.some : κ.out → FortCard κ) (Option.some_injective κ.out)
  have hκ_succ : κ ≤ Order.succ κ := Order.le_succ κ
  ext i
  rw [classicSixVec_sum]
  fin_cases i
  · change max (cellularity (HigherSuslinContinuum T)) (cellularity (FortCard κ)) = κ
    rw [FortCard.cellularity_eq hκ, max_eq_right (HigherSuslinContinuum.cellularity_le T hκ)]
  · change max (density (HigherSuslinContinuum T)) (density (FortCard κ)) = Order.succ κ
    rw [HigherSuslinContinuum.density_eq_of_gch T hκ hGCH, FortCard.density_eq hκ,
      max_eq_left hκ_succ]
  · change max (weight (HigherSuslinContinuum T)) (weight (FortCard κ)) = Order.succ κ
    rw [HigherSuslinContinuum.weight_eq_of_gch T hκ hGCH, FortCard.weight_eq hκ,
      max_eq_left hκ_succ]
  · change max (lindelofDegree (HigherSuslinContinuum T)) (lindelofDegree (FortCard κ)) = ℵ₀
    rw [HigherSuslinContinuum.lindelofDegree_eq T hκ, FortCard.lindelofDegree_eq, max_self]
  · change max (character (HigherSuslinContinuum T)) (character (FortCard κ)) = κ
    rw [FortCard.character_eq hκ, max_eq_right (HigherSuslinContinuum.character_le T hκ)]
  · change max (card (HigherSuslinContinuum T)) (card (FortCard κ)) = Order.succ κ
    rw [HigherSuslinContinuum.card_eq_of_gch T hκ hGCH, FortCard.card_eq hκ, max_eq_left hκ_succ]

/-- **Bucket B, Profile 1**: `(ℵ₁, ℵ₂, ℵ₂, ℵ₀, ℵ₁, ℵ₂)` from `GCH` and an `ℵ₂`-Souslin tree. -/
theorem classicSixVec_bucketB_122012 (hGCH : GCH.{0})
    (T : HigherBinarySouslinTree (Cardinal.aleph.{0} 1)) :
    classicSixVec (HigherSuslinPinned T) =
      ![Cardinal.aleph.{0} 1, Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 2,
        ℵ₀, Cardinal.aleph.{0} 1, Cardinal.aleph.{0} 2] := by
  refine (classicSixVec_higherSuslinPinned T (Cardinal.aleph0_le_aleph 1) hGCH).trans ?_
  have h12 : Order.succ (Cardinal.aleph.{0} 1) = Cardinal.aleph.{0} 2 := by
    rw [Cardinal.succ_aleph]; congr 1; norm_num
  rw [h12]

/-- **Bucket B, Profile 2**: `(ℵ₂, ℵ₃, ℵ₃, ℵ₀, ℵ₂, ℵ₃)` from `GCH` and an `ℵ₃`-Souslin tree. -/
theorem classicSixVec_bucketB_233023 (hGCH : GCH.{0})
    (T : HigherBinarySouslinTree (Cardinal.aleph.{0} 2)) :
    classicSixVec (HigherSuslinPinned T) =
      ![Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 3, Cardinal.aleph.{0} 3,
        ℵ₀, Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 3] := by
  refine (classicSixVec_higherSuslinPinned T (Cardinal.aleph0_le_aleph 2) hGCH).trans ?_
  have h23 : Order.succ (Cardinal.aleph.{0} 2) = Cardinal.aleph.{0} 3 := by
    rw [Cardinal.succ_aleph]; norm_num
  rw [h23]

/-- **Bucket B, Profile 3**: `(ℵ₂, ℵ₃, ℵ₃, ℵ₁, ℵ₂, ℵ₃)` from `GCH` and an `ℵ₃`-Souslin tree
(`HigherSuslinPinned T₂ ⊕ NiemytzkiSub 𝔠 le_rfl`). -/
theorem classicSixVec_bucketB_233123 (hGCH : GCH.{0})
    (T : HigherBinarySouslinTree (Cardinal.aleph.{0} 2)) :
    classicSixVec (HigherSuslinPinned T ⊕ NiemytzkiSub 𝔠 le_rfl) =
      ![Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 3, Cardinal.aleph.{0} 3,
        Cardinal.aleph.{0} 1, Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 3] := by
  have : Infinite (HigherSuslinContinuum T) :=
    HigherSuslinContinuum.infinite_of_aleph0_le T (Cardinal.aleph0_le_aleph 2)
  have hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1 := by
    rw [← Cardinal.two_power_aleph0, hGCH ℵ₀ le_rfl, Cardinal.succ_aleph0]
  have h1 := classicSixVec_bucketB_233023 hGCH T
  have hle0c : (ℵ₀ : Cardinal.{0}) ≤ 𝔠 := Cardinal.aleph0_lt_continuum.le
  have hle01 : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 1 := Cardinal.aleph0_le_aleph 1
  have hle02 : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 2 := Cardinal.aleph0_le_aleph 2
  have hle03 : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 3 := Cardinal.aleph0_le_aleph 3
  have hle13 : Cardinal.aleph.{0} 1 ≤ Cardinal.aleph.{0} 3 :=
    Cardinal.aleph_le_aleph.mpr (by norm_num)
  ext i
  rw [classicSixVec_sum, congrFun h1 i]
  fin_cases i
  · change max (Cardinal.aleph.{0} 2) (cellularity (NiemytzkiSub 𝔠 le_rfl)) = Cardinal.aleph.{0} 2
    rw [NiemytzkiSub.cellularity_eq, max_eq_left hle02]
  · change max (Cardinal.aleph.{0} 3) (density (NiemytzkiSub 𝔠 le_rfl)) = Cardinal.aleph.{0} 3
    rw [NiemytzkiSub.density_eq, max_eq_left hle03]
  · change max (Cardinal.aleph.{0} 3) (weight (NiemytzkiSub 𝔠 le_rfl)) = Cardinal.aleph.{0} 3
    rw [NiemytzkiSub.weight_eq hle0c, hCH, max_eq_left hle13]
  · change max ℵ₀ (lindelofDegree (NiemytzkiSub 𝔠 le_rfl)) = Cardinal.aleph.{0} 1
    rw [NiemytzkiSub.lindelofDegree_eq hle0c, hCH, max_eq_right hle01]
  · change max (Cardinal.aleph.{0} 2) (character (NiemytzkiSub 𝔠 le_rfl)) = Cardinal.aleph.{0} 2
    rw [NiemytzkiSub.character_eq, max_eq_left hle02]
  · change max (Cardinal.aleph.{0} 3) (card (NiemytzkiSub 𝔠 le_rfl)) = Cardinal.aleph.{0} 3
    rw [NiemytzkiSub.card_eq hle0c, hCH, max_eq_left hle13]

/-- **Bucket B, Profile 4**: `(ℵ₃, ℵ₄, ℵ₄, ℵ₂, ℵ₃, ℵ₄)` from `GCH` and an `ℵ₄`-Souslin tree
(`HigherSuslinPinned T₃ ⊕ DiscreteCard ℵ₂`). -/
theorem classicSixVec_bucketB_344234 (hGCH : GCH.{0})
    (T : HigherBinarySouslinTree (Cardinal.aleph.{0} 3)) :
    classicSixVec (HigherSuslinPinned T ⊕ DiscreteCard (Cardinal.aleph.{0} 2)) =
      ![Cardinal.aleph.{0} 3, Cardinal.aleph.{0} 4, Cardinal.aleph.{0} 4,
        Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 3, Cardinal.aleph.{0} 4] := by
  have : Infinite (HigherSuslinContinuum T) :=
    HigherSuslinContinuum.infinite_of_aleph0_le T (Cardinal.aleph0_le_aleph 3)
  have hinf2 : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 2 := Cardinal.aleph0_le_aleph 2
  have : Infinite (DiscreteCard (Cardinal.aleph.{0} 2)) :=
    Cardinal.aleph0_le_mk_iff.mp (by
      change (ℵ₀ : Cardinal.{0}) ≤ #(Cardinal.aleph.{0} 2).out
      rw [Cardinal.mk_out]; exact hinf2)
  have h1 : classicSixVec (HigherSuslinPinned T) =
      ![Cardinal.aleph.{0} 3, Cardinal.aleph.{0} 4, Cardinal.aleph.{0} 4,
        ℵ₀, Cardinal.aleph.{0} 3, Cardinal.aleph.{0} 4] := by
    refine (classicSixVec_higherSuslinPinned T (Cardinal.aleph0_le_aleph 3) hGCH).trans ?_
    have h34 : Order.succ (Cardinal.aleph.{0} 3) = Cardinal.aleph.{0} 4 := by
      rw [Cardinal.succ_aleph]; norm_num
    rw [h34]
  have hle03 : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 3 := Cardinal.aleph0_le_aleph 3
  have hle23 : Cardinal.aleph.{0} 2 ≤ Cardinal.aleph.{0} 3 :=
    Cardinal.aleph_le_aleph.mpr (by
      change ((2 : ℕ) : Ordinal.{0}) ≤ (3 : ℕ)
      exact_mod_cast (by omega : 2 ≤ 3))
  have hle24 : Cardinal.aleph.{0} 2 ≤ Cardinal.aleph.{0} 4 :=
    Cardinal.aleph_le_aleph.mpr (by
      change ((2 : ℕ) : Ordinal.{0}) ≤ (4 : ℕ)
      exact_mod_cast (by omega : 2 ≤ 4))
  ext i
  rw [classicSixVec_sum, congrFun h1 i]
  fin_cases i
  · change max (Cardinal.aleph.{0} 3) (cellularity (DiscreteCard (Cardinal.aleph.{0} 2))) =
      Cardinal.aleph.{0} 3
    rw [DiscreteCard.cellularity_eq hinf2, max_eq_left hle23]
  · change max (Cardinal.aleph.{0} 4) (density (DiscreteCard (Cardinal.aleph.{0} 2))) =
      Cardinal.aleph.{0} 4
    rw [DiscreteCard.density_eq hinf2, max_eq_left hle24]
  · change max (Cardinal.aleph.{0} 4) (weight (DiscreteCard (Cardinal.aleph.{0} 2))) =
      Cardinal.aleph.{0} 4
    rw [DiscreteCard.weight_eq hinf2, max_eq_left hle24]
  · change max ℵ₀ (lindelofDegree (DiscreteCard (Cardinal.aleph.{0} 2))) = Cardinal.aleph.{0} 2
    rw [DiscreteCard.lindelofDegree_eq hinf2, max_eq_right hinf2]
  · change max (Cardinal.aleph.{0} 3) (character (DiscreteCard (Cardinal.aleph.{0} 2))) =
      Cardinal.aleph.{0} 3
    rw [DiscreteCard.character_eq, max_eq_left hle03]
  · change max (Cardinal.aleph.{0} 4) (card (DiscreteCard (Cardinal.aleph.{0} 2))) =
      Cardinal.aleph.{0} 4
    rw [DiscreteCard.card_eq hinf2, max_eq_left hle24]

end TopologyByExample.Cardinals

end

end _Consolidated_006

-- Source: TopologyByExample.Cardinals.SpacesBucketD
section _Consolidated_007

/-!
# Bucket D Topological Witnesses: First-Countable `ℵ₁`-cc Spaces of Size `ℵ₂`

This module defines the purely combinatorial first-countable clopen neighborhood-base inputs on
`OmegaTwo := (Cardinal.aleph.{0} 2).ord.ToType` realizing the **2 profiles of Bucket D** under
`CH` (and hence under `GCH`):

1. **`BucketD1Space W`** (`(1, 2, 2, 1, 0, 2)`): `c = L = ℵ₁ = 𝔠`, `χ = ℵ₀`, `d = w = |X| = ℵ₂`.
2. **`BucketD2Space W`** (`(1, 2, 2, 2, 0, 2)`): `c = ℵ₁ = 𝔠`, `χ = ℵ₀`, `d = w = L = |X| = ℵ₂`.

Notice that under `CH` (`𝔠 = ℵ₁`), any first-countable Hausdorff space `X` of cardinality `ℵ₂`
with `c(X) ≤ ℵ₁` automatically satisfies `c(X) = ℵ₁` (by Hajnal–Juhász, `|X| ≤ 2 ^ (c · χ)`),
`d(X) = w(X) = ℵ₂` (by Pospíšil, `|X| ≤ d ^ χ`, and `w ≤ max card χ`), and `L(X) ≥ ℵ₁` (by
Arhangel'skiĭ, `|X| ≤ 2 ^ (L · χ)`). Thus `L(X) ≤ ℵ₁` pins `(1, 2, 2, 1, 0, 2)` and a closed
discrete subset of size `ℵ₂` pins `(1, 2, 2, 2, 0, 2)`.

The consistency of `GCH ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness` with `ZFC` is proved by
countably closed `ℵ₂`-cc forcing over `L` in `TopologyByExample.Forcing.Examples.BucketDGCH`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal Filter
open scoped Cardinal Ordinal Topology

namespace TopologyByExample.Cardinals

/-- The ordinal index type of order type `ω₂ = (ℵ₂).ord`, of cardinality `ℵ₂`. -/
abbrev OmegaTwo : Type := OrdIdx (Cardinal.aleph.{0} 2)

theorem mk_omegaTwo : #OmegaTwo = Cardinal.aleph.{0} 2 :=
  mk_ordIdx (Cardinal.aleph.{0} 2)

/-- A purely combinatorial countable clopen neighborhood-base system on `OmegaTwo`. -/
structure FirstCountableOmegaTwoBase where
  /-- Decreasing basic clopen neighborhoods `nbhd α n` around each `α : OmegaTwo`. -/
  nbhd : OmegaTwo → ℕ → Set OmegaTwo
  /-- Each point lies in every one of its own basic neighborhoods. -/
  mem_self : ∀ α n, α ∈ nbhd α n
  /-- Basic neighborhoods at each point are decreasing. -/
  antitone : ∀ α n, nbhd α (n + 1) ⊆ nbhd α n
  /-- Each basic neighborhood is open. -/
  open_base : ∀ α n β, β ∈ nbhd α n → ∃ m, nbhd β m ⊆ nbhd α n
  /-- Each basic neighborhood is closed. -/
  closed_base : ∀ α n β, β ∉ nbhd α n → ∃ m, Disjoint (nbhd β m) (nbhd α n)
  /-- Distinct points are separated by basic neighborhoods. -/
  separates : ∀ α β, α ≠ β → ∃ n, β ∉ nbhd α n

namespace FirstCountableOmegaTwoBase

variable (W : FirstCountableOmegaTwoBase)

theorem antitone_le {α : OmegaTwo} {m n : ℕ} (hmn : m ≤ n) : W.nbhd α n ⊆ W.nbhd α m := by
  induction hmn with
  | refl => exact Subset.rfl
  | step _ ih => exact (W.antitone α _).trans ih

/-- The carrier type equipped with the topology generated by `W.nbhd`. -/
structure Space (W : FirstCountableOmegaTwoBase) : Type where
  /-- Underlying point in `OmegaTwo`. -/
  val : OmegaTwo

theorem Space.ext {x y : Space W} (h : x.val = y.val) : x = y := by
  cases x; cases y; simp only [Space.mk.injEq]; exact h

/-- The image of a basic neighborhood in `Space W`. -/
def basicOpen (α : OmegaTwo) (n : ℕ) : Set (Space W) :=
  {x | x.val ∈ W.nbhd α n}

instance instTopologicalSpace : TopologicalSpace (Space W) where
  IsOpen U := ∀ x ∈ U, ∃ n, W.basicOpen x.val n ⊆ U
  isOpen_univ x _ := ⟨0, fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨n, hn⟩ := hU x hx.1
    obtain ⟨m, hm⟩ := hV x hx.2
    refine ⟨max n m, fun y hy ↦ ⟨hn ?_, hm ?_⟩⟩
    · exact W.antitone_le (le_max_left n m) hy
    · exact W.antitone_le (le_max_right n m) hy
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    obtain ⟨U, hU𝒮, hxU⟩ := Set.mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := h𝒮 U hU𝒮 x hxU
    exact ⟨n, fun y hy ↦ Set.mem_sUnion.mpr ⟨U, hU𝒮, hn hy⟩⟩

theorem isOpen_basicOpen (α : OmegaTwo) (n : ℕ) : IsOpen (W.basicOpen α n) := by
  intro x hx
  obtain ⟨m, hm⟩ := W.open_base α n x.val hx
  exact ⟨m, fun y hy ↦ hm hy⟩

theorem mem_basicOpen_self (x : Space W) (n : ℕ) : x ∈ W.basicOpen x.val n :=
  W.mem_self x.val n

instance instT2Space : T2Space (Space W) where
  t2 x y hxy := by
    have hne : x.val ≠ y.val := fun h ↦ hxy (Space.ext W h)
    obtain ⟨n, hn⟩ := W.separates x.val y.val hne
    obtain ⟨m, hm⟩ := W.closed_base x.val n y.val hn
    refine ⟨W.basicOpen x.val n, W.basicOpen y.val m,
      W.isOpen_basicOpen x.val n, W.isOpen_basicOpen y.val m,
      W.mem_basicOpen_self x n, W.mem_basicOpen_self y m, ?_⟩
    rw [Set.disjoint_left]
    intro z hzx hzy
    exact Set.disjoint_left.mp hm hzy hzx

theorem card_eq : card (Space W) = Cardinal.aleph.{0} 2 := by
  have e : Space W ≃ OmegaTwo :=
    { toFun := Space.val
      invFun := Space.mk
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  have hmk : #(Space W) = Cardinal.aleph.{0} 2 := by
    rw [Cardinal.mk_congr e, mk_omegaTwo]
  unfold card
  rw [hmk, max_eq_right (Cardinal.aleph0_le_aleph 2)]

instance instInfinite : Infinite (Space W) := by
  have e : Space W ≃ OmegaTwo :=
    { toFun := Space.val
      invFun := Space.mk
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  exact Cardinal.aleph0_le_mk_iff.mp (by
    rw [Cardinal.mk_congr e, mk_omegaTwo]
    exact Cardinal.aleph0_le_aleph 2)

theorem character_eq : character (Space W) = ℵ₀ := by
  refine le_antisymm ?_ (aleph0_le_character _)
  rw [character_le_iff le_rfl]
  intro x
  refine ⟨range (W.basicOpen x.val), ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨W.isOpen_basicOpen x.val n, W.mem_basicOpen_self x n⟩
  · intro U hU hxU
    obtain ⟨n, hn⟩ := hU x hxU
    exact ⟨W.basicOpen x.val n, ⟨n, rfl⟩, hn⟩
  · exact Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])

/-- Under `CH` (`𝔠 = ℵ₁`), `Space W` has `d = w = |X| = ℵ₂` and `c ≥ ℵ₁`, `L ≥ ℵ₁`. -/
theorem density_eq_of_ch (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1) :
    density (Space W) = Cardinal.aleph.{0} 2 := by
  have hcard : card (Space W) = Cardinal.aleph.{0} 2 := W.card_eq
  refine le_antisymm ((density_le_card _).trans hcard.le) ?_
  by_contra hlt
  have hle : density (Space W) ≤ Cardinal.aleph.{0} 1 := by
    have hsucc : Order.succ (Cardinal.aleph.{0} 1) = Cardinal.aleph.{0} 2 := by
      rw [Cardinal.succ_aleph]; norm_num
    exact Order.lt_succ_iff.mp (hsucc.symm ▸ not_le.mp hlt)
  have hposp : card (Space W) ≤ density (Space W) ^ character (Space W) :=
    card_le_density_pow_character _
  rw [hcard, W.character_eq] at hposp
  have hpow : density (Space W) ^ (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 1 := by
    calc
      density (Space W) ^ (ℵ₀ : Cardinal.{0}) ≤ (Cardinal.aleph.{0} 1) ^ (ℵ₀ : Cardinal.{0}) :=
        Cardinal.power_le_power_right hle
      _ = (𝔠 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) := by rw [hCH]
      _ = ((2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0})) ^ (ℵ₀ : Cardinal.{0}) := by
        rw [Cardinal.two_power_aleph0]
      _ = (2 : Cardinal.{0}) ^ ((ℵ₀ : Cardinal.{0}) * (ℵ₀ : Cardinal.{0})) := by
        rw [← Cardinal.power_mul]
      _ = (2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) := by rw [Cardinal.mul_eq_self le_rfl]
      _ = Cardinal.aleph.{0} 1 := by rw [Cardinal.two_power_aleph0, hCH]
  have h2le1 : Cardinal.aleph.{0} 2 ≤ Cardinal.aleph.{0} 1 := hposp.trans hpow
  exact not_lt.mpr h2le1 (Cardinal.aleph_lt_aleph.mpr (by norm_num))

theorem weight_eq_of_ch (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1) :
    weight (Space W) = Cardinal.aleph.{0} 2 := by
  refine le_antisymm ?_ ((W.density_eq_of_ch hCH).symm.le.trans (density_le_weight _))
  calc
    weight (Space W) ≤ max (card (Space W)) (character (Space W)) :=
      weight_le_max_card_character _
    _ = max (Cardinal.aleph.{0} 2) ℵ₀ := by rw [W.card_eq, W.character_eq]
    _ = Cardinal.aleph.{0} 2 := max_eq_left (Cardinal.aleph0_le_aleph 2)

theorem aleph1_le_cellularity_of_ch (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1) :
    Cardinal.aleph.{0} 1 ≤ cellularity (Space W) := by
  by_contra hlt
  have hc0 : cellularity (Space W) = ℵ₀ := by
    have hle : cellularity (Space W) ≤ ℵ₀ :=
      Order.lt_succ_iff.mp (Cardinal.succ_aleph0.symm ▸ not_le.mp hlt)
    exact le_antisymm hle (aleph0_le_cellularity _)
  have hhj : card (Space W) ≤ (2 : Cardinal.{0}) ^ (cellularity (Space W) * character (Space W)) :=
    card_le_two_pow_cellularity_mul_character _
  rw [W.card_eq, hc0, W.character_eq, Cardinal.mul_eq_self le_rfl,
    Cardinal.two_power_aleph0, hCH] at hhj
  exact not_lt.mpr hhj (Cardinal.aleph_lt_aleph.mpr (by norm_num))

theorem aleph1_le_lindelofDegree_of_ch (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1) :
    Cardinal.aleph.{0} 1 ≤ lindelofDegree (Space W) := by
  by_contra hlt
  have hL0 : lindelofDegree (Space W) = ℵ₀ := by
    have hle : lindelofDegree (Space W) ≤ ℵ₀ :=
      Order.lt_succ_iff.mp (Cardinal.succ_aleph0.symm ▸ not_le.mp hlt)
    exact le_antisymm hle (aleph0_le_lindelofDegree _)
  have harh : card (Space W) ≤
      (2 : Cardinal.{0}) ^ (character (Space W) * lindelofDegree (Space W)) :=
    card_le_two_pow_character_mul_lindelofDegree _
  rw [W.card_eq, hL0, W.character_eq, Cardinal.mul_eq_self le_rfl,
    Cardinal.two_power_aleph0, hCH] at harh
  exact not_lt.mpr harh (Cardinal.aleph_lt_aleph.mpr (by norm_num))

theorem cellularity_le_aleph1_of_basic
    (hcc : ∀ A : Set (OmegaTwo × ℕ),
      (∀ p ∈ A, ∀ q ∈ A, p ≠ q → Disjoint (W.nbhd p.1 p.2) (W.nbhd q.1 q.2)) →
      #A ≤ Cardinal.aleph.{0} 1) :
    cellularity (Space W) ≤ Cardinal.aleph.{0} 1 := by
  rw [cellularity_le_iff (Cardinal.aleph0_le_aleph 1)]
  intro 𝒰 hopen hdisj
  have hpick : ∀ u : 𝒰, ∃ p : OmegaTwo × ℕ, W.basicOpen p.1 p.2 ⊆ u.val := fun u ↦ by
    obtain ⟨x, hx⟩ := (hopen u.val u.property).2
    obtain ⟨n, hn⟩ := (hopen u.val u.property).1 x hx
    exact ⟨(x.val, n), hn⟩
  choose f hf using hpick
  have hfdisj : ∀ u v : 𝒰, u ≠ v → Disjoint (W.nbhd (f u).1 (f u).2) (W.nbhd (f v).1 (f v).2) := by
    intro u v huv
    rw [Set.disjoint_left]
    intro γ hγu hγv
    exact Set.disjoint_left.mp (hdisj u.property v.property (Subtype.coe_ne_coe.mpr huv))
      (hf u hγu) (hf v hγv)
  have hfinj : Injective f := fun u v h ↦ by
    by_contra hne
    have hd := hfdisj u v hne
    rw [h] at hd
    exact Set.disjoint_left.mp hd (W.mem_self (f v).1 (f v).2) (W.mem_self (f v).1 (f v).2)
  have hcard : #(range f) ≤ Cardinal.aleph.{0} 1 := by
    refine hcc (range f) ?_
    rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩ hne
    exact hfdisj u v fun huv ↦ hne (congrArg f huv)
  simpa [Cardinal.mk_range_eq f hfinj] using hcard

end FirstCountableOmegaTwoBase

/-! ### Bucket D Profile 1: `(1, 2, 2, 1, 0, 2)` (`L = ℵ₁`) -/

/-- Pure combinatorial witness to Bucket D Profile 1 (`(1, 2, 2, 1, 0, 2)`): a countable clopen
neighborhood-base system on `ω₂` with cellularity `≤ ℵ₁` and Lindelöf degree `≤ ℵ₁`. -/
structure BucketD1Witness extends FirstCountableOmegaTwoBase where
  /-- Every pairwise disjoint family of basic neighborhoods has size at most `ℵ₁`. -/
  cellularity_aleph1 : ∀ A : Set (OmegaTwo × ℕ),
    (∀ p ∈ A, ∀ q ∈ A, p ≠ q → Disjoint (nbhd p.1 p.2) (nbhd q.1 q.2)) →
    #A ≤ Cardinal.aleph.{0} 1
  /-- Every basic open cover `{nbhd α (f α)}` admits a subcover of size at most `ℵ₁`. -/
  lindelof_aleph1 : ∀ f : OmegaTwo → ℕ,
    ∃ S : Set OmegaTwo, #S ≤ Cardinal.aleph.{0} 1 ∧ ∀ β : OmegaTwo, ∃ α ∈ S, β ∈ nbhd α (f α)

/-- Existence of a Bucket D1 witness. -/
def ExistsBucketD1Witness : Prop := Nonempty BucketD1Witness

/-- Topological space realizing Bucket D Profile 1 (`(1, 2, 2, 1, 0, 2)`) under `CH`. -/
abbrev BucketD1Space (W : BucketD1Witness) : Type :=
  FirstCountableOmegaTwoBase.Space W.toFirstCountableOmegaTwoBase

theorem BucketD1Space.lindelofDegree_le (W : BucketD1Witness) :
    lindelofDegree (BucketD1Space W) ≤ Cardinal.aleph.{0} 1 := by
  rw [lindelofDegree_le_iff (Cardinal.aleph0_le_aleph 1)]
  intro 𝒰 h𝒰open h𝒰cov
  have hpick : ∀ α : OmegaTwo, ∃ U ∈ 𝒰, ∃ n : ℕ,
      W.toFirstCountableOmegaTwoBase.basicOpen α n ⊆ U := fun α ↦ by
    have hmem : (⟨α⟩ : BucketD1Space W) ∈ ⋃₀ 𝒰 := by rw [h𝒰cov]; trivial
    obtain ⟨U, hU𝒰, hαU⟩ := Set.mem_sUnion.mp hmem
    obtain ⟨n, hn⟩ := h𝒰open U hU𝒰 ⟨α⟩ hαU
    exact ⟨U, hU𝒰, n, hn⟩
  choose U hU𝒰 n hn using hpick
  obtain ⟨S, hScard, hScov⟩ := W.lindelof_aleph1 n
  refine ⟨U '' S, ?_, (Cardinal.mk_image_le).trans hScard, ?_⟩
  · rintro _ ⟨α, _, rfl⟩; exact hU𝒰 α
  · ext x
    simp only [Set.mem_sUnion, Set.mem_univ, iff_true]
    obtain ⟨α, hαS, hβα⟩ := hScov x.val
    exact ⟨U α, ⟨α, hαS, rfl⟩, hn α hβα⟩

/-- **Bucket D, Profile 1**: under `CH` (`𝔠 = ℵ₁`), `BucketD1Space W` has exact Classic Six vector
`(ℵ₁, ℵ₂, ℵ₂, ℵ₁, ℵ₀, ℵ₂)`. -/
theorem classicSixVec_bucketD1 (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1)
    (W : BucketD1Witness) :
    classicSixVec (BucketD1Space W) =
      ![Cardinal.aleph.{0} 1, Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 2,
        Cardinal.aleph.{0} 1, ℵ₀, Cardinal.aleph.{0} 2] := by
  let B := W.toFirstCountableOmegaTwoBase
  ext i
  fin_cases i
  · exact le_antisymm (B.cellularity_le_aleph1_of_basic W.cellularity_aleph1)
      (B.aleph1_le_cellularity_of_ch hCH)
  · exact B.density_eq_of_ch hCH
  · exact B.weight_eq_of_ch hCH
  · exact le_antisymm (BucketD1Space.lindelofDegree_le W)
      (B.aleph1_le_lindelofDegree_of_ch hCH)
  · exact B.character_eq
  · exact B.card_eq

/-! ### Bucket D Profile 2: `(1, 2, 2, 2, 0, 2)` (`L = ℵ₂`) -/

/-- Pure combinatorial witness to Bucket D Profile 2 (`(1, 2, 2, 2, 0, 2)`): a countable clopen
neighborhood-base system on `ω₂` with cellularity `≤ ℵ₁` and a closed discrete subset `E` of
cardinality `ℵ₂`. -/
structure BucketD2Witness extends FirstCountableOmegaTwoBase where
  /-- Every pairwise disjoint family of basic neighborhoods has size at most `ℵ₁`. -/
  cellularity_aleph1 : ∀ A : Set (OmegaTwo × ℕ),
    (∀ p ∈ A, ∀ q ∈ A, p ≠ q → Disjoint (nbhd p.1 p.2) (nbhd q.1 q.2)) →
    #A ≤ Cardinal.aleph.{0} 1
  /-- There exists a closed discrete subset `E ⊆ ω₂` of cardinality `ℵ₂`. -/
  closedDiscrete_aleph2 : ∃ E : Set OmegaTwo, #E = Cardinal.aleph.{0} 2 ∧
    ∀ α : OmegaTwo, ∃ n : ℕ, ∀ β ∈ E, β ∈ nbhd α n → β = α

/-- Existence of a Bucket D2 witness. -/
def ExistsBucketD2Witness : Prop := Nonempty BucketD2Witness

/-- Topological space realizing Bucket D Profile 2 (`(1, 2, 2, 2, 0, 2)`) under `CH`. -/
abbrev BucketD2Space (W : BucketD2Witness) : Type :=
  FirstCountableOmegaTwoBase.Space W.toFirstCountableOmegaTwoBase

theorem BucketD2Space.lindelofDegree_eq (W : BucketD2Witness) :
    lindelofDegree (BucketD2Space W) = Cardinal.aleph.{0} 2 := by
  let B := W.toFirstCountableOmegaTwoBase
  refine le_antisymm ((lindelofDegree_le_card _).trans B.card_eq.le) ?_
  obtain ⟨E, hEcard, hEdisc⟩ := W.closedDiscrete_aleph2
  choose n hn using hEdisc
  let 𝒰 : Set (Set (BucketD2Space W)) := range fun α : OmegaTwo ↦ B.basicOpen α (n α)
  have h𝒰open : ∀ U ∈ 𝒰, IsOpen U := by
    rintro _ ⟨α, rfl⟩
    exact B.isOpen_basicOpen α (n α)
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by
    ext x
    simp only [Set.mem_sUnion, Set.mem_univ, iff_true]
    exact ⟨B.basicOpen x.val (n x.val), ⟨x.val, rfl⟩, B.mem_basicOpen_self x (n x.val)⟩
  have hle : lindelofDegree (BucketD2Space W) ≤ lindelofDegree (BucketD2Space W) := le_rfl
  obtain ⟨𝒱, h𝒱sub, h𝒱card, h𝒱cov⟩ :=
    (lindelofDegree_le_iff (aleph0_le_lindelofDegree _)).mp hle 𝒰 h𝒰open h𝒰cov
  have hpick : ∀ β : E, ∃ V ∈ 𝒱, (⟨β.val⟩ : BucketD2Space W) ∈ V := fun β ↦ by
    have hmem : (⟨β.val⟩ : BucketD2Space W) ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; trivial
    exact Set.mem_sUnion.mp hmem
  choose f hf𝒱 hfmem using hpick
  have hfinj : Injective f := by
    intro β₁ β₂ heq
    obtain ⟨α, hα⟩ := h𝒱sub (hf𝒱 β₁)
    have h1 : β₁.val ∈ B.nbhd α (n α) := by
      have hm := hfmem β₁; rw [← hα] at hm; exact hm
    have h2 : β₂.val ∈ B.nbhd α (n α) := by
      have hm := hfmem β₂; rw [← heq, ← hα] at hm; exact hm
    exact Subtype.ext ((hn α β₁.val β₁.property h1).trans (hn α β₂.val β₂.property h2).symm)
  calc
    Cardinal.aleph.{0} 2 = #E := hEcard.symm
    _ = #(range fun β : E ↦ (⟨f β, hf𝒱 β⟩ : 𝒱)) := by
      rw [Cardinal.mk_range_eq _ fun a b h ↦ hfinj (congrArg Subtype.val h)]
    _ ≤ #𝒱 := Cardinal.mk_set_le _
    _ ≤ lindelofDegree (BucketD2Space W) := h𝒱card

/-- **Bucket D, Profile 2**: under `CH` (`𝔠 = ℵ₁`), `BucketD2Space W` has exact Classic Six vector
`(ℵ₁, ℵ₂, ℵ₂, ℵ₂, ℵ₀, ℵ₂)`. -/
theorem classicSixVec_bucketD2 (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1)
    (W : BucketD2Witness) :
    classicSixVec (BucketD2Space W) =
      ![Cardinal.aleph.{0} 1, Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 2,
        Cardinal.aleph.{0} 2, ℵ₀, Cardinal.aleph.{0} 2] := by
  let B := W.toFirstCountableOmegaTwoBase
  ext i
  fin_cases i
  · exact le_antisymm (B.cellularity_le_aleph1_of_basic W.cellularity_aleph1)
      (B.aleph1_le_cellularity_of_ch hCH)
  · exact B.density_eq_of_ch hCH
  · exact B.weight_eq_of_ch hCH
  · exact BucketD2Space.lindelofDegree_eq W
  · exact B.character_eq
  · exact B.card_eq

end TopologyByExample.Cardinals

end

end _Consolidated_007

-- Source: TopologyByExample.Cardinals.GchConsistency
section _Consolidated_008

/-!
# Faithfulness and Relative Consistency Certificates for Buckets B and D under GCH

This module bridges the forcing models built in
`TopologyByExample.Forcing.Examples.HigherSouslinGCH` (for Bucket B) and
`TopologyByExample.Forcing.Examples.BucketDGCH` (for Bucket D) to the Lean-level topological
hypotheses in `TopologyByExample.Cardinals`:

* `gchIn_univ_iff`: `GCHIn (Set.univ : Set ZFSet.{0}) ↔ GCH.{0}`.
* `existsHigherSouslinTrees123In_univ_iff`:
  `ExistsHigherSouslinTrees123In (Set.univ : Set ZFSet.{0}) ↔ ExistsHigherSouslinTrees123`.
* `existsBucketD1WitnessIn_univ_iff`:
  `ExistsBucketD1WitnessIn (Set.univ : Set ZFSet.{0}) ↔ ExistsBucketD1Witness`.
* `existsBucketD2WitnessIn_univ_iff`:
  `ExistsBucketD2WitnessIn (Set.univ : Set ZFSet.{0}) ↔ ExistsBucketD2Witness`.
* `gchConsistentWithZFC : ConsistentWithZFC GCH.{0}`.
* `gchAndHigherSouslinTrees123ConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsHigherSouslinTrees123)`.
* `gchAndBucketDWitnessesConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness)`.

As with all `ConsistentWithZFC` certificates in this library, each bundle certifies that a closed
first-order sentence of set theory—which in the ambient universe `ZFSet.{0}` says exactly the
stated Lean proposition—holds in a countable transitive model of ZFC.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal
open TopologyByExample.Forcing

namespace TopologyByExample.Cardinals

/-! ### Part 1: Faithfulness of `GCH` -/

/-- `ω.toZFSet = ZFSet.omega` at universe `0`. -/
private theorem omega0_toZFSet_eq : (ω : Ordinal.{0}).toZFSet = ZFSet.omega.{0} := by
  rw [← alephNatIn_zero (M := (Set.univ : Set ZFSet.{0})), alephNatIn_univ, Nat.cast_zero,
    Ordinal.omega_zero]

/-- In `Set.univ`, every initial ordinal `κ.ord.toZFSet` is an internal cardinal. -/
private theorem isCardinalIn_univ_ord_toZFSet (κ : Cardinal.{0}) :
    IsCardinalIn (Set.univ : Set ZFSet.{0}) κ.ord.toZFSet := by
  refine ⟨ZFSet.isOrdinal_toZFSet _, fun α hα hInj => ?_⟩
  obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
  rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Ordinal.card_toZFSet,
    Cardinal.card_ord] at hInj
  exact not_lt.mpr hInj (Cardinal.lt_ord.mp ho)

/-- The Generalized Continuum Hypothesis computed in the ambient universe `ZFSet.{0}` is
`TopologyByExample.Cardinals.GCH.{0}`. -/
theorem gchIn_univ_iff :
    GCHIn (Set.univ : Set ZFSet.{0}) ↔ GCH.{0} := by
  constructor
  · intro hGCH κ hκ
    have hOrdSub : ZFSet.omega.{0} ⊆ κ.ord.toZFSet := by
      rw [← omega0_toZFSet_eq, Ordinal.toZFSet_subset_toZFSet_iff, ← Cardinal.ord_aleph0]
      exact Cardinal.ord_le_ord.mpr hκ
    have hInj := hGCH κ.ord.toZFSet (Set.mem_univ _) (isCardinalIn_univ_ord_toZFSet κ) hOrdSub
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, cardSuccIn_univ,
      Ordinal.card_toZFSet, Ordinal.card_toZFSet, Cardinal.card_ord, Cardinal.card_ord] at hInj
    exact le_antisymm hInj (Order.succ_le_of_lt (Cardinal.cantor κ))
  · intro hGCH κ _ _ hWκ
    have hInf : (ℵ₀ : Cardinal.{0}) ≤ ZFSet.card κ := by
      have hInj : HasInjectionIn (Set.univ : Set ZFSet.{0}) ZFSet.omega.{0} κ :=
        hasInjectionIn_of_subset (Set.mem_univ _) hWκ
      rwa [hasInjectionIn_univ_iff, card_omega] at hInj
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, cardSuccIn_univ,
      Ordinal.card_toZFSet, Cardinal.card_ord]
    exact (hGCH (ZFSet.card κ) hInf).le

/-- The closed sentence `gchSentence`, read in `ZFSet.{0}`, says `GCH.{0}`. -/
theorem satisfies_gchSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) gchSentence ↔ GCH.{0} :=
  satisfies_gchSentence_iff.trans gchIn_univ_iff

/-- `GCH.{0}` is expressed in `ZFSet.{0}` by `gchSentence`, which holds in a countable transitive
model of ZFC (the constructible model `L`). -/
def gchConsistentWithZFC : ConsistentWithZFC GCH.{0} where
  sentence := gchSentence
  isSentence := isSentence_gchSentence
  faithful := satisfies_gchSentence_univ_iff
  model :=
    let ⟨M, hGCH, _⟩ := exists_ctm_satisfies_gch_and_higherSouslinTrees123.{0}
    ⟨M, hGCH⟩

/-! ### Part 2: Faithfulness of Higher Souslin Trees (`ExistsHigherSouslinTrees123`) -/

/-- The height of a coded binary sequence on `o.ToType`: the first position where it vanishes. -/
private def higherHeightOf {o : Ordinal.{0}} [Nonempty o.ToType] (f : o.ToType → ℤ) : o.ToType :=
  open Classical in
  if h : {a | f a = 0}.Nonempty then
    (wellFounded_lt (α := o.ToType)).min {a | f a = 0} h
  else Classical.arbitrary o.ToType

private theorem higherHeightOf_binaryCode {o : Ordinal.{0}} [Nonempty o.ToType] {h : o.ToType}
    {t : ZFSet.{0}} (ht : ZFSet.IsFunc (toZFSetOrderIso o h : ZFSet.{0}) (zfNat 2) t) :
    higherHeightOf (binaryCode o t) = h := by
  classical
  have hne : {a : o.ToType | binaryCode o t a = 0}.Nonempty := ⟨h, binaryCode_of_le ht le_rfl⟩
  unfold higherHeightOf
  rw [dite_eq_left hne]
  have hmem : (wellFounded_lt (α := o.ToType)).min {a | binaryCode o t a = 0} hne ∈
      {a | binaryCode o t a = 0} :=
    (wellFounded_lt (α := o.ToType)).min_mem _ hne
  have hge : h ≤ (wellFounded_lt (α := o.ToType)).min {a | binaryCode o t a = 0} hne :=
    (binaryCode_eq_zero_iff ht).mp hmem
  have hle : (wellFounded_lt (α := o.ToType)).min {a | binaryCode o t a = 0} hne ≤ h :=
    not_lt.mp ((wellFounded_lt (α := o.ToType)).not_lt_min _ (binaryCode_of_le ht le_rfl))
  exact le_antisymm hle hge

/-- Cardinality of a `ZFSet` compared with a `Cardinal.{0}` via its `Set ZFSet.{0}` coercion. -/
private theorem zfset_card_le_iff {A : ZFSet.{0}} {κ : Cardinal.{0}} :
    ZFSet.card A ≤ κ ↔ #(A : Set ZFSet.{0}) ≤ Cardinal.lift.{1, 0} κ := by
  rw [← Cardinal.lift_le.{1, 0}, ← ZFSet.cardinalMk_coe_sort]
  rfl

private theorem cardSuccIn_univ_alephNatIn (k : ℕ) :
    cardSuccIn (Set.univ : Set ZFSet.{0}) (alephNatIn (Set.univ : Set ZFSet.{0}) k) =
      (Order.succ (Cardinal.aleph.{0} k)).ord.toZFSet := by
  rw [cardSuccIn_univ, card_alephNatIn_univ]

private theorem existsHigherBinarySouslinTree_of_in (k : ℕ)
    (hT : ExistsHigherBinarySouslinTreeIn (Set.univ : Set ZFSet.{0})
      (alephNatIn (Set.univ : Set ZFSet.{0}) k)) :
    ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} k) := by
  classical
  let κ : Cardinal.{0} := Cardinal.aleph.{0} k
  let o : Ordinal.{0} := (Order.succ κ).ord
  have : Nonempty o.ToType :=
    ⟨Ordinal.ToType.mk ⟨0, Cardinal.ord_pos.mpr
      (Cardinal.aleph0_pos.trans_le ((Cardinal.aleph0_le_aleph k).trans (Order.le_succ _)))⟩⟩
  have hNoMax : NoMaxOrder (SuccOrdIdx κ) := noMaxOrder_succOrdIdx (Cardinal.aleph0_le_aleph k)
  obtain ⟨T, -, hfun, hne, hinit, hsplit, hnorm, hanti⟩ := hT
  rw [cardSuccIn_univ_alephNatIn k] at hfun hnorm
  have hseq : ∀ t ∈ T, ∃ h : SuccOrdIdx κ,
      ZFSet.IsFunc (toZFSetOrderIso o h : ZFSet.{0}) (zfNat 2) t := by
    intro t ht
    obtain ⟨α, hα, hf⟩ := hfun t ht
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
    exact ⟨a, hf⟩
  let nodes : Set (Lex (SuccOrdIdx κ → ℤ)) :=
    (fun t => toLex (binaryCode o t)) '' (T : Set ZFSet.{0})
  let height : nodes → SuccOrdIdx κ := fun n => higherHeightOf (ofLex n.val)
  let mk : ∀ t, t ∈ T → nodes := fun t ht => ⟨toLex (binaryCode o t), t, ht, rfl⟩
  have hmk : ∀ n : nodes, ∃ t, ∃ ht : t ∈ T, n = mk t ht := by
    rintro ⟨_, t, ht, rfl⟩; exact ⟨t, ht, rfl⟩
  have height_mk : ∀ {t : ZFSet.{0}} {h : SuccOrdIdx κ} (ht : t ∈ T),
      ZFSet.IsFunc (toZFSetOrderIso o h : ZFSet.{0}) (zfNat 2) t →
        height (mk t ht) = h :=
    fun _ hf => higherHeightOf_binaryCode hf
  have prefix_mk : ∀ {t s : ZFSet.{0}} {h k' : SuccOrdIdx κ} (ht : t ∈ T) (hs : s ∈ T),
      ZFSet.IsFunc (toZFSetOrderIso o h : ZFSet.{0}) (zfNat 2) t →
      ZFSet.IsFunc (toZFSetOrderIso o k' : ZFSet.{0}) (zfNat 2) s →
        (HigherIsPrefix height (mk t ht) (mk s hs) ↔ t ⊆ s) := by
    intro t s h k' ht hs htf hsf
    rw [subset_iff_binaryCode htf hsf, HigherIsPrefix, height_mk ht htf, height_mk hs hsf]
    rfl
  refine ⟨⟨nodes, ?_, height, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · obtain ⟨t, ht⟩ : ∃ t, t ∈ T := by
      by_contra hc
      exact hne ((ZFSet.eq_empty T).2 fun y hy => hc ⟨y, hy⟩)
    exact ⟨_, t, ht, rfl⟩
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    exact binaryCode_eq_neg_one_or_one htf ha
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    exact binaryCode_of_le htf ha
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    rcases ha.lt_or_eq with ha | rfl
    · have hr := hinit t ht (toZFSetOrderIso o a)
        (by rw [dom_eq_of_isFunc htf]; exact toZFSetOrderIso_mem_iff.2 ha)
      have hrf := isFunc_sep_restrict htf ha.le
      exact ⟨mk _ hr, height_mk hr hrf, (prefix_mk hr ht hrf htf).2 ZFSet.sep_subset⟩
    · exact ⟨mk t ht, height_mk ht htf, le_rfl, fun _ _ => rfl⟩
  · intro n e he
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    let c : ZFSet.{0} := if e = 1 then zfNat 1 else zfNat 0
    have hc : c ∈ zfNat.{0} 2 := by
      by_cases he1 : e = 1
      · simp only [c, he1, ↓reduceIte]; exact mem_zfNat_two.2 (Or.inr rfl)
      · simp only [c, he1, ↓reduceIte]; exact mem_zfNat_two.2 (Or.inl rfl)
    have hs := hsplit t ht c hc
    rw [dom_eq_of_isFunc htf] at hs
    have hcov : h ⋖ Order.succ h := Order.covBy_succ h
    have hsf := isFunc_insert_pair htf hcov hc
    refine ⟨mk _ hs, ?_, ?_, ?_⟩
    · rw [height_mk hs hsf, height_mk ht htf]
    · exact (prefix_mk ht hs htf hsf).2 fun x hx => ZFSet.mem_insert_of_mem _ hx
    · rw [height_mk ht htf]
      change binaryCode o _ h = e
      rw [binaryCode_insert_pair_self htf hcov hc]
      rcases he with rfl | rfl
      · have h01 := zfNat_zero_ne_zfNat_one.{0}
        simp [c, h01]
      · simp [c]
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    obtain ⟨s, hs, hdom, hts⟩ := hnorm t ht _ (toZFSetOrderIso o a).property
      (by rw [dom_eq_of_isFunc htf]; exact toZFSetOrderIso_subset_iff.2 ha)
    obtain ⟨k', hsf⟩ := hseq s hs
    have hka : k' = a := toZFSetOrderIso_injective ((dom_eq_of_isFunc hsf).symm.trans hdom)
    subst hka
    exact ⟨mk s hs, height_mk hs hsf, (prefix_mk ht hs htf hsf).2 hts⟩
  · intro A hA
    let A' : ZFSet.{0} := ZFSet.sep (fun t => ∃ ht : t ∈ T, mk t ht ∈ A) T
    have hA' : HasInjectionIn (Set.univ : Set ZFSet.{0}) A'
        (alephNatIn (Set.univ : Set ZFSet.{0}) k) := by
      refine hanti A' (Set.mem_univ _) ZFSet.sep_subset fun s hs t ht hne hst => ?_
      obtain ⟨hsT, hsT', hsA⟩ := ZFSet.mem_sep.1 hs
      obtain ⟨htT, htT', htA⟩ := ZFSet.mem_sep.1 ht
      obtain ⟨h, hsf⟩ := hseq s hsT
      obtain ⟨k', htf⟩ := hseq t htT
      refine hA _ hsA _ htA (fun he => hne ?_) ((prefix_mk hsT' htT' hsf htf).2 hst)
      exact eq_of_binaryCode_eq hsf htf (toLex.injective (congrArg Subtype.val he))
    rw [hasInjectionIn_univ_iff, card_alephNatIn_univ, zfset_card_le_iff] at hA'
    have hsurj : Function.Surjective (fun t : (A' : Set ZFSet.{0}) =>
        (⟨mk t.val (ZFSet.mem_sep.1 t.property).1,
          (ZFSet.mem_sep.1 t.property).2.2⟩ : A)) := by
      intro ⟨n, hnA⟩
      obtain ⟨t, ht, rfl⟩ := hmk n
      exact ⟨⟨t, ZFSet.mem_sep.2 ⟨ht, ht, hnA⟩⟩, rfl⟩
    have hle : Cardinal.lift.{1, 0} #A ≤ #(A' : Set ZFSet.{0}) := by
      have := Cardinal.mk_le_of_surjective (f := fun t : (A' : Set ZFSet.{0}) =>
        ULift.up (⟨mk t.val (ZFSet.mem_sep.1 t.property).1,
          (ZFSet.mem_sep.1 t.property).2.2⟩ : A)) (fun ⟨x⟩ => by
        obtain ⟨t, ht⟩ := hsurj x; exact ⟨t, congrArg ULift.up ht⟩)
      simpa only [Cardinal.mk_uLift] using this
    exact Cardinal.lift_le.mp (hle.trans hA')

private theorem existsHigherBinarySouslinTreeIn_of_ext (k : ℕ)
    (hB : ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} k)) :
    ExistsHigherBinarySouslinTreeIn (Set.univ : Set ZFSet.{0})
      (alephNatIn (Set.univ : Set ZFSet.{0}) k) := by
  classical
  let κ : Cardinal.{0} := Cardinal.aleph.{0} k
  let o : Ordinal.{0} := (Order.succ κ).ord
  have : Nonempty o.ToType :=
    ⟨Ordinal.ToType.mk ⟨0, Cardinal.ord_pos.mpr
      (Cardinal.aleph0_pos.trans_le ((Cardinal.aleph0_le_aleph k).trans (Order.le_succ _)))⟩⟩
  have hNoMax : NoMaxOrder (SuccOrdIdx κ) := noMaxOrder_succOrdIdx (Cardinal.aleph0_le_aleph k)
  obtain ⟨B⟩ := hB
  let D : B.nodes → ZFSet.{0} := fun n => binaryDecode o (B.height n) (ofLex n.val)
  have hD : ∀ n, ZFSet.IsFunc (toZFSetOrderIso o (B.height n) : ZFSet.{0}) (zfNat 2) (D n) :=
    fun n => isFunc_binaryDecode _ _
  have hcode : ∀ n, binaryCode o (D n) = ofLex n.val :=
    fun n => binaryCode_binaryDecode (B.binary n) (B.zero n)
  have hsub : ∀ n m, D n ⊆ D m ↔ HigherIsPrefix B.height n m := by
    intro n m
    rw [subset_iff_binaryCode (hD n) (hD m), hcode, hcode]
    rfl
  have hinj : ∀ n m, D n = D m → n = m := by
    intro n m he
    have := congrArg (binaryCode o) he
    rw [hcode, hcode] at this
    exact Subtype.ext (ofLex.injective this)
  have hmemT : ∀ {t}, t ∈ ZFSet.range D ↔ ∃ n, D n = t := ZFSet.mem_range
  refine ⟨ZFSet.range D, Set.mem_univ _, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro t ht
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    exact ⟨_, by rw [cardSuccIn_univ_alephNatIn k]; exact (toZFSetOrderIso o (B.height n)).property,
      hD n⟩
  · obtain ⟨x, hx⟩ := B.nonempty
    intro he
    have hmem : D ⟨x, hx⟩ ∈ ZFSet.range D := hmemT.2 ⟨_, rfl⟩
    rw [he] at hmem
    exact ZFSet.notMem_empty _ hmem
  · intro t ht β hβ
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    rw [dom_eq_of_isFunc (hD n)] at hβ
    obtain ⟨a, ha, rfl⟩ := mem_toZFSetOrderIso_iff.1 hβ
    obtain ⟨s, hsa, hpre⟩ := B.initial n a ha.le
    have hr := isFunc_sep_restrict (hD n) ha.le
    have hDs : ZFSet.IsFunc (toZFSetOrderIso o a : ZFSet.{0}) (zfNat 2) (D s) := by
      rw [← hsa]; exact hD s
    have heq := eq_of_binaryCode_eq_of_lt hr hDs fun b hb => by
      rw [((subset_iff_binaryCode hr (hD n)).1 ZFSet.sep_subset).2 b hb, hcode, hcode]
      exact (hpre.2 b (hsa ▸ hb)).symm
    rw [heq]
    exact hmemT.2 ⟨s, rfl⟩
  · intro t ht b hb
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    let e : ℤ := if b = zfNat 1 then 1 else -1
    have he : e = -1 ∨ e = 1 := by
      by_cases hb1 : b = zfNat 1
      · exact Or.inr (by simp [e, hb1])
      · exact Or.inl (by simp [e, hb1])
    obtain ⟨s, hsh, hpre, hval⟩ := B.split n e he
    rw [dom_eq_of_isFunc (hD n)]
    have hcov : B.height n ⋖ Order.succ (B.height n) := Order.covBy_succ (B.height n)
    have hins := isFunc_insert_pair (hD n) hcov hb
    have hDs : ZFSet.IsFunc (toZFSetOrderIso o (Order.succ (B.height n)) : ZFSet.{0})
        (zfNat 2) (D s) := by
      rw [← hsh]; exact hD s
    have heq := eq_of_binaryCode_eq_of_lt hins hDs fun x hx => by
      rcases ((Order.lt_succ_iff (α := SuccOrdIdx κ)).1 hx).lt_or_eq with hx | rfl
      · rw [((subset_iff_binaryCode (hD n) hins).1
          fun y hy => ZFSet.mem_insert_of_mem _ hy).2 x hx |>.symm, hcode, hcode]
        exact hpre.2 x hx
      · rw [binaryCode_insert_pair_self (hD n) hcov hb, hcode]
        exact hval.symm
    rw [heq]
    exact hmemT.2 ⟨s, rfl⟩
  · intro t ht β hβ hle
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    rw [cardSuccIn_univ_alephNatIn k] at hβ
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hβ
    rw [dom_eq_of_isFunc (hD n)] at hle
    replace hle := toZFSetOrderIso_subset_iff.1 hle
    obtain ⟨s, hsa, hpre⟩ := B.normal n a hle
    exact ⟨D s, hmemT.2 ⟨s, rfl⟩, by rw [dom_eq_of_isFunc (hD s), hsa], (hsub n s).2 hpre⟩
  · intro A _ hAT hA
    rw [hasInjectionIn_univ_iff, card_alephNatIn_univ, zfset_card_le_iff]
    let Bset : Set B.nodes := {n | D n ∈ A}
    have hBcard : #Bset ≤ κ :=
      B.antichains Bset fun s hs t ht hne hpre =>
        hA (D s) hs (D t) ht (fun he => hne (hinj _ _ he)) ((hsub s t).2 hpre)
    have hsurj : Function.Surjective (fun x : ULift.{1} Bset =>
        (⟨D x.down.val, x.down.property⟩ : (A : Set ZFSet.{0}))) := by
      intro ⟨t, htA⟩
      obtain ⟨n, rfl⟩ := hmemT.1 (hAT htA)
      exact ⟨ULift.up ⟨n, htA⟩, rfl⟩
    have hle := Cardinal.mk_le_of_surjective hsurj
    rw [Cardinal.mk_uLift] at hle
    exact hle.trans (Cardinal.lift_le.mpr hBcard)

/-- For every `k : ℕ`, internal existence of a normal binary `(ℵ_k)^+`-Souslin tree in `ZFSet.{0}`
is equivalent to `ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} k)`. -/
theorem existsHigherBinarySouslinTreeIn_univ_iff (k : ℕ) :
    ExistsHigherBinarySouslinTreeIn (Set.univ : Set ZFSet.{0})
      (alephNatIn (Set.univ : Set ZFSet.{0}) k) ↔
      ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} k) :=
  ⟨existsHigherBinarySouslinTree_of_in k, existsHigherBinarySouslinTreeIn_of_ext k⟩

/-- Simultaneous existence of normal binary `κ⁺`-Souslin trees at `κ ∈ {ℵ₁, ℵ₂, ℵ₃}` in `ZFSet.{0}`
is equivalent to `ExistsHigherSouslinTrees123`. -/
theorem existsHigherSouslinTrees123In_univ_iff :
    ExistsHigherSouslinTrees123In (Set.univ : Set ZFSet.{0}) ↔ ExistsHigherSouslinTrees123 := by
  unfold ExistsHigherSouslinTrees123In ExistsHigherSouslinTrees123
  rw [← alephNatIn_one, ← alephNatIn_two, aleph3In]
  have h1 := existsHigherBinarySouslinTreeIn_univ_iff 1
  have h2 := existsHigherBinarySouslinTreeIn_univ_iff 2
  have h3 := existsHigherBinarySouslinTreeIn_univ_iff 3
  simp only [Nat.cast_one, Nat.cast_ofNat] at h1 h2 h3
  exact and_congr h1 (and_congr h2 h3)

/-- The closed sentence `existsHigherSouslinTrees123Sentence`, read in `ZFSet.{0}`, says
`ExistsHigherSouslinTrees123`. -/
theorem satisfies_existsHigherSouslinTrees123Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) existsHigherSouslinTrees123Sentence ↔
      ExistsHigherSouslinTrees123 :=
  satisfies_existsHigherSouslinTrees123Sentence_iff.trans existsHigherSouslinTrees123In_univ_iff

/-- **Bucket B Relative Consistency Certificate:** the conjunction
`gchSentence ∧ existsHigherSouslinTrees123Sentence`, which in `ZFSet.{0}` says
`GCH.{0} ∧ ExistsHigherSouslinTrees123`, holds in a countable transitive model of ZFC. -/
def gchAndHigherSouslinTrees123ConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsHigherSouslinTrees123) where
  sentence := gchSentence.and existsHigherSouslinTrees123Sentence
  isSentence := by
    change max gchSentence.freeBound existsHigherSouslinTrees123Sentence.freeBound = 0
    rw [show gchSentence.freeBound = 0 from isSentence_gchSentence,
      show existsHigherSouslinTrees123Sentence.freeBound = 0 from
        isSentence_existsHigherSouslinTrees123Sentence]
    rfl
  faithful := by
    simp only [Satisfies, Realize]
    exact and_congr satisfies_gchSentence_univ_iff
      satisfies_existsHigherSouslinTrees123Sentence_univ_iff
  model :=
    let ⟨M, hGCH, hT⟩ := exists_ctm_satisfies_gch_and_higherSouslinTrees123.{0}
    ⟨M, by simp only [Satisfies, Realize]; exact ⟨hGCH, hT⟩⟩

/-! ### Part 3: Faithfulness of Bucket D Witnesses -/

private theorem aleph2In_univ_eq_ord :
    aleph2In (Set.univ : Set ZFSet.{0}) = (Cardinal.aleph.{0} 2).ord.toZFSet := by
  rw [aleph2In_univ, Cardinal.ord_aleph]

/-- Bijection between `ℕ` and the elements of `ZFSet.omega.{0}`. -/
private def natEquivOmega : ℕ ≃ {x : ZFSet.{0} // x ∈ ZFSet.omega.{0}} where
  toFun n := ⟨zfNat.{0} n, zfNat_mem_omega n⟩
  invFun x := Classical.choose (mem_omega_iff.mp x.property)
  left_inv n := by
    have h := Classical.choose_spec (mem_omega_iff.mp (zfNat_mem_omega.{0} n))
    exact zfNat_injective h.symm
  right_inv x := Subtype.ext (Classical.choose_spec (mem_omega_iff.mp x.property)).symm

private theorem zfNat_succ_eq_zfSucc (n : ℕ) : zfNat.{0} (n + 1) = zfSucc (zfNat.{0} n) := rfl

/-- Decode an internal base `B` on `ω₂` into an external `FirstCountableOmegaTwoBase`. -/
private def decodeBucketDBase (B : ZFSet.{0})
    (hB : IsFirstCountableOmegaTwoBaseIn (Set.univ : Set ZFSet.{0}) B) :
    FirstCountableOmegaTwoBase where
  nbhd α n :=
    {β : OmegaTwo | (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord β : ZFSet.{0}) ∈
      apply B (ZFSet.pair (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord α) (zfNat.{0} n))}
  mem_self α n := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    exact hB.2.1 _ hα _ (zfNat_mem_omega n)
  antitone α n β hβ := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    exact hB.2.2.1 _ hα _ (zfNat_mem_omega n) (Set.mem_ofPred.mp hβ)
  open_base α n β hβ := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    obtain ⟨m, hmW, hmSub⟩ := hB.2.2.2.1 _ hα _ (zfNat_mem_omega n) _ (Set.mem_ofPred.mp hβ)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmW
    exact ⟨k, fun γ hγ => hmSub (Set.mem_ofPred.mp hγ)⟩
  closed_base α n β hβ := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    have hβ2 : (toZFSetOrderIso _ β : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ β).property
    obtain ⟨m, hmW, hmDisj⟩ := hB.2.2.2.2.1 _ hα _ (zfNat_mem_omega n) _ hβ2 hβ
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmW
    refine ⟨k, Set.disjoint_left.mpr fun γ hγ1 hγ2 => ?_⟩
    exact ZFSet.notMem_empty _
      (hmDisj ▸ ZFSet.mem_inter.mpr ⟨Set.mem_ofPred.mp hγ1, Set.mem_ofPred.mp hγ2⟩)
  separates α β hne := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    have hβ : (toZFSetOrderIso _ β : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ β).property
    have hne' : (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord α : ZFSet.{0}) ≠
        (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord β : ZFSet.{0}) :=
      fun h => hne (toZFSetOrderIso_injective h)
    obtain ⟨n, hnW, hn⟩ := hB.2.2.2.2.2 _ hα _ hβ hne'
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    exact ⟨k, hn⟩

/-- Encode an external `FirstCountableOmegaTwoBase` into a `ZFSet` function `B`. -/
private def encodeBucketDBase (W : FirstCountableOmegaTwoBase) : ZFSet.{0} :=
  let o₂ := (Cardinal.aleph.{0} 2).ord
  ZFSet.range fun p : OmegaTwo × ℕ =>
    ZFSet.pair (ZFSet.pair (toZFSetOrderIso o₂ p.1) (zfNat.{0} p.2))
      (setEquivSubset o₂ (W.nbhd p.1 p.2) : ZFSet.{0})

private theorem isFunc_encodeBucketDBase (W : FirstCountableOmegaTwoBase) :
    ZFSet.IsFunc (ZFSet.prod (Cardinal.aleph.{0} 2).ord.toZFSet ZFSet.omega.{0})
      (ZFSet.powerset (Cardinal.aleph.{0} 2).ord.toZFSet) (encodeBucketDBase W) := by
  let o₂ := (Cardinal.aleph.{0} 2).ord
  refine ⟨fun z hz => ?_, fun z hz => ?_⟩
  · obtain ⟨p, rfl⟩ := ZFSet.mem_range.mp hz
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨(toZFSetOrderIso o₂ p.1).property, zfNat_mem_omega p.2⟩,
        ZFSet.mem_powerset.mpr (setEquivSubset o₂ _).property⟩
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    refine ⟨(setEquivSubset o₂ (W.nbhd α n) : ZFSet.{0}),
      ZFSet.mem_range.mpr ⟨(α, n), rfl⟩, fun w hw => ?_⟩
    obtain ⟨⟨β, m⟩, hEq⟩ := ZFSet.mem_range.mp hw
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨hαβ, hnm⟩ := ZFSet.pair_inj.mp h1
    have hα : β = α := toZFSetOrderIso_injective hαβ
    have hn : m = n := zfNat_injective hnm
    subst hα; subst hn; exact h2.symm

private theorem apply_encodeBucketDBase (W : FirstCountableOmegaTwoBase)
    (α : OmegaTwo) (n : ℕ) :
    apply (encodeBucketDBase W)
      (ZFSet.pair (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord α) (zfNat.{0} n)) =
      (setEquivSubset (Cardinal.aleph.{0} 2).ord (W.nbhd α n) : ZFSet.{0}) :=
  apply_eq_of_mem (isFunction_of_isFunc (isFunc_encodeBucketDBase W))
    (ZFSet.mem_range.mpr ⟨(α, n), rfl⟩)

private theorem isFirstCountableOmegaTwoBaseIn_encode (W : FirstCountableOmegaTwoBase) :
    IsFirstCountableOmegaTwoBaseIn (Set.univ : Set ZFSet.{0}) (encodeBucketDBase W) := by
  rw [IsFirstCountableOmegaTwoBaseIn, aleph2In_univ_eq_ord, powersetIn_univ]
  refine ⟨isFunc_encodeBucketDBase W, ?_, ?_, ?_, ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
    exact W.mem_self α n
  · intro x hx y hy z hz
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    rw [← zfNat_succ_eq_zfSucc, apply_encodeBucketDBase, mem_setEquivSubset] at hz
    obtain ⟨γ, hγ, rfl⟩ := hz
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
    exact W.antitone α n hγ
  · intro x hx y hy z hz
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    rw [apply_encodeBucketDBase, mem_setEquivSubset] at hz
    obtain ⟨β, hβ, rfl⟩ := hz
    obtain ⟨m, hm⟩ := W.open_base α n β hβ
    refine ⟨zfNat.{0} m, zfNat_mem_omega m, fun w hw => ?_⟩
    rw [apply_encodeBucketDBase, mem_setEquivSubset] at hw
    obtain ⟨γ, hγ, rfl⟩ := hw
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
    exact hm hγ
  · intro x hx y hy z hz hNot
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    obtain ⟨β, rfl⟩ := exists_toZFSetOrderIso_eq hz
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff] at hNot
    obtain ⟨m, hm⟩ := W.closed_base α n β hNot
    refine ⟨zfNat.{0} m, zfNat_mem_omega m, ?_⟩
    ext w
    simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hw1 hw2
    rw [apply_encodeBucketDBase, mem_setEquivSubset] at hw1
    obtain ⟨γ, hγ1, rfl⟩ := hw1
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff] at hw2
    exact Set.disjoint_left.mp hm hγ1 hw2
  · intro x hx y hy hne
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨β, rfl⟩ := exists_toZFSetOrderIso_eq hy
    obtain ⟨n, hn⟩ := W.separates α β (fun h => hne (by rw [h]))
    refine ⟨zfNat.{0} n, zfNat_mem_omega n, ?_⟩
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
    exact hn

private theorem cellularity_decode (B : ZFSet.{0})
    (hB : IsFirstCountableOmegaTwoBaseIn (Set.univ : Set ZFSet.{0}) B)
    (hCell : HasBasicCellularityAleph1In (Set.univ : Set ZFSet.{0}) B) :
    ∀ A : Set (OmegaTwo × ℕ),
      (∀ p ∈ A, ∀ q ∈ A, p ≠ q →
        Disjoint ((decodeBucketDBase B hB).nbhd p.1 p.2)
          ((decodeBucketDBase B hB).nbhd q.1 q.2)) →
      #A ≤ Cardinal.aleph.{0} 1 := by
  classical
  let o₂ := (Cardinal.aleph.{0} 2).ord
  intro A hDisj
  let enc : OmegaTwo × ℕ → ZFSet.{0} := fun p =>
    ZFSet.pair (toZFSetOrderIso o₂ p.1) (zfNat.{0} p.2)
  have hencInj : Function.Injective enc := fun p q h => by
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
    exact Prod.ext (toZFSetOrderIso_injective h1) (zfNat_injective h2)
  let A' : ZFSet.{0} := ZFSet.range (fun p : A => enc p.val)
  have hA'Sub : A' ⊆ ZFSet.prod (aleph2In (Set.univ : Set ZFSet.{0})) ZFSet.omega.{0} := by
    intro z hz
    obtain ⟨p, rfl⟩ := ZFSet.mem_range.mp hz
    rw [aleph2In_univ_eq_ord]
    exact ZFSet.pair_mem_prod.mpr ⟨(toZFSetOrderIso o₂ p.val.1).property, zfNat_mem_omega _⟩
  have hA'Disj : ∀ p ∈ A', ∀ q ∈ A', p ≠ q → apply B p ∩ apply B q = ∅ := by
    intro p hp q hq hne
    obtain ⟨⟨p₀, hp₀⟩, rfl⟩ := ZFSet.mem_range.mp hp
    obtain ⟨⟨q₀, hq₀⟩, rfl⟩ := ZFSet.mem_range.mp hq
    have hne0 : p₀ ≠ q₀ := fun h => hne (congrArg enc h)
    ext z
    simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hz1 hz2
    have hsub1 : apply B (enc p₀) ⊆ o₂.toZFSet := by
      have hm := apply_mem_codomain hB.1 (hA'Sub hp)
      rw [powersetIn_univ, aleph2In_univ_eq_ord, ZFSet.mem_powerset] at hm
      exact hm
    obtain ⟨γ, rfl⟩ := exists_toZFSetOrderIso_eq (hsub1 hz1)
    exact Set.disjoint_left.mp (hDisj p₀ hp₀ q₀ hq₀ hne0) hz1 hz2
  have hInj := hCell A' (Set.mem_univ _) hA'Sub hA'Disj
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ, zfset_card_le_iff] at hInj
  have hle : Cardinal.lift.{1, 0} #A ≤ #(A' : Set ZFSet.{0}) := by
    have := Cardinal.mk_le_of_injective (f := fun p : ULift.{1} A =>
      (⟨enc p.down.val, ZFSet.mem_range.mpr ⟨p.down, rfl⟩⟩ : (A' : Set ZFSet.{0})))
      (fun a b h => by
        cases a; cases b
        exact congrArg ULift.up (Subtype.ext (hencInj (congrArg Subtype.val h))))
    simpa only [Cardinal.mk_uLift] using this
  exact Cardinal.lift_le.mp (hle.trans hInj)

private theorem cellularity_encode (W : FirstCountableOmegaTwoBase)
    (hCell : ∀ A : Set (OmegaTwo × ℕ),
      (∀ p ∈ A, ∀ q ∈ A, p ≠ q → Disjoint (W.nbhd p.1 p.2) (W.nbhd q.1 q.2)) →
      #A ≤ Cardinal.aleph.{0} 1) :
    HasBasicCellularityAleph1In (Set.univ : Set ZFSet.{0}) (encodeBucketDBase W) := by
  classical
  let o₂ := (Cardinal.aleph.{0} 2).ord
  intro A _ hASub hADisj
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ, zfset_card_le_iff]
  let enc : OmegaTwo × ℕ → ZFSet.{0} := fun p =>
    ZFSet.pair (toZFSetOrderIso o₂ p.1) (zfNat.{0} p.2)
  let A₀ : Set (OmegaTwo × ℕ) := {p | enc p ∈ A}
  have hA₀Card : #A₀ ≤ Cardinal.aleph.{0} 1 := by
    refine hCell A₀ fun p hp q hq hne => Set.disjoint_left.mpr fun γ hγp hγq => ?_
    have hne' : enc p ≠ enc q := fun h => by
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
      exact hne (Prod.ext (toZFSetOrderIso_injective h1) (zfNat_injective h2))
    have hD := hADisj (enc p) hp (enc q) hq hne'
    have h1 : (toZFSetOrderIso o₂ γ : ZFSet.{0}) ∈ apply (encodeBucketDBase W) (enc p) := by
      dsimp only [enc]; rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
      exact hγp
    have h2 : (toZFSetOrderIso o₂ γ : ZFSet.{0}) ∈ apply (encodeBucketDBase W) (enc q) := by
      dsimp only [enc]; rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
      exact hγq
    exact ZFSet.notMem_empty _ (hD ▸ ZFSet.mem_inter.mpr ⟨h1, h2⟩)
  have hsurj : Function.Surjective (fun p : ULift.{1} A₀ =>
      (⟨enc p.down.val, p.down.property⟩ : (A : Set ZFSet.{0}))) := by
    intro ⟨z, hzA⟩
    have hzP := hASub hzA
    rw [aleph2In_univ_eq_ord] at hzP
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hzP
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    exact ⟨ULift.up ⟨(α, n), hzA⟩, rfl⟩
  have hle := Cardinal.mk_le_of_surjective hsurj
  rw [Cardinal.mk_uLift] at hle
  exact hle.trans (Cardinal.lift_le.mpr hA₀Card)

/-- Internal existence of a Bucket D1 witness in `ZFSet.{0}` is equivalent to
`ExistsBucketD1Witness`. -/
theorem existsBucketD1WitnessIn_univ_iff :
    ExistsBucketD1WitnessIn (Set.univ : Set ZFSet.{0}) ↔ ExistsBucketD1Witness := by
  let o₂ := (Cardinal.aleph.{0} 2).ord
  constructor
  · rintro ⟨B, -, hBase, hCell, hLind⟩
    refine ⟨⟨decodeBucketDBase B hBase, cellularity_decode B hBase hCell, ?_⟩⟩
    intro f
    let fZF : ZFSet.{0} := funGraph o₂.toZFSet fun x =>
      zfNat.{0} (f ((toZFSetOrderIso o₂).symm x))
    have hfFuns : fZF ∈ TransitiveModel.funsIn (Set.univ : Set ZFSet.{0})
        (aleph2In (Set.univ : Set ZFSet.{0})) ZFSet.omega.{0} := by
      rw [TransitiveModel.mem_funsIn (Set.mem_univ _) (Set.mem_univ _), aleph2In_univ_eq_ord]
      exact ⟨Set.mem_univ _, isFunc_funGraph fun _ => zfNat_mem_omega _⟩
    obtain ⟨S, -, hSSub, hSInj, hSCov⟩ := hLind fZF hfFuns
    rw [aleph2In_univ_eq_ord] at hSSub
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hSInj
    let S₀ : Set OmegaTwo := (setEquivSubset o₂).symm ⟨S, hSSub⟩
    have hS₀Card : #S₀ ≤ Cardinal.aleph.{0} 1 := by
      have hcard := card_setEquivSubset o₂ S₀
      simp only [S₀, Equiv.apply_symm_apply] at hcard
      exact hcard ▸ hSInj
    refine ⟨S₀, hS₀Card, fun β => ?_⟩
    have hβ2 : (toZFSetOrderIso o₂ β : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso o₂ β).property
    obtain ⟨x, hxS, hxβ⟩ := hSCov _ hβ2
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq (hSSub hxS)
    have hfApp : apply fZF (toZFSetOrderIso o₂ α : ZFSet.{0}) = zfNat.{0} (f α) := by
      dsimp only [fZF]
      rw [apply_funGraph _ (toZFSetOrderIso o₂ α).property]
      simp only [Subtype.coe_eta, OrderIso.symm_apply_apply]
    rw [hfApp] at hxβ
    exact ⟨α, by simp only [S₀, mem_setEquivSubset_symm]; exact hxS, hxβ⟩
  · rintro ⟨W⟩
    refine ⟨encodeBucketDBase W.toFirstCountableOmegaTwoBase, Set.mem_univ _,
      isFirstCountableOmegaTwoBaseIn_encode _, cellularity_encode _ W.cellularity_aleph1, ?_⟩
    intro f hfFuns
    rw [TransitiveModel.mem_funsIn (Set.mem_univ _) (Set.mem_univ _), aleph2In_univ_eq_ord]
      at hfFuns
    let f₀ : OmegaTwo → ℕ := fun α =>
      natEquivOmega.symm ⟨apply f (toZFSetOrderIso o₂ α),
        apply_mem_codomain hfFuns.2 (toZFSetOrderIso o₂ α).property⟩
    obtain ⟨S₀, hS₀Card, hS₀Cov⟩ := W.lindelof_aleph1 f₀
    let S : ZFSet.{0} := (setEquivSubset o₂ S₀ : ZFSet.{0})
    refine ⟨S, Set.mem_univ _, ?_, ?_, ?_⟩
    · rw [aleph2In_univ_eq_ord]; exact (setEquivSubset o₂ S₀).property
    · rw [hasInjectionIn_univ_iff, card_aleph1In_univ, card_setEquivSubset]
      exact hS₀Card
    · intro y hy
      rw [aleph2In_univ_eq_ord] at hy
      obtain ⟨β, rfl⟩ := exists_toZFSetOrderIso_eq hy
      obtain ⟨α, hαS, hβα⟩ := hS₀Cov β
      have hfEq : zfNat.{0} (f₀ α) = apply f (toZFSetOrderIso o₂ α) := by
        have h := natEquivOmega.apply_symm_apply
          ⟨apply f (toZFSetOrderIso o₂ α),
            apply_mem_codomain hfFuns.2 (toZFSetOrderIso o₂ α).property⟩
        exact congrArg Subtype.val h
      refine ⟨toZFSetOrderIso o₂ α, toZFSetOrderIso_mem_setEquivSubset_iff.2 hαS, ?_⟩
      rw [← hfEq, apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
      exact hβα

/-- Internal existence of a Bucket D2 witness in `ZFSet.{0}` is equivalent to
`ExistsBucketD2Witness`. -/
theorem existsBucketD2WitnessIn_univ_iff :
    ExistsBucketD2WitnessIn (Set.univ : Set ZFSet.{0}) ↔ ExistsBucketD2Witness := by
  let o₂ := (Cardinal.aleph.{0} 2).ord
  constructor
  · rintro ⟨B, -, hBase, hCell, E, -, hESub, hEInj, hEDisc⟩
    refine ⟨⟨decodeBucketDBase B hBase, cellularity_decode B hBase hCell, ?_⟩⟩
    rw [aleph2In_univ_eq_ord] at hESub
    rw [hasInjectionIn_univ_iff, card_aleph2In_univ] at hEInj
    let E₀ : Set OmegaTwo := (setEquivSubset o₂).symm ⟨E, hESub⟩
    have hE₀Card : #E₀ = Cardinal.aleph.{0} 2 := by
      have hcard := card_setEquivSubset o₂ E₀
      simp only [E₀, Equiv.apply_symm_apply] at hcard
      refine le_antisymm ?_ (hcard ▸ hEInj)
      calc
        #E₀ ≤ #OmegaTwo := Cardinal.mk_set_le E₀
        _ = Cardinal.aleph.{0} 2 := mk_omegaTwo
    refine ⟨E₀, hE₀Card, fun α => ?_⟩
    have hα2 : (toZFSetOrderIso o₂ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso o₂ α).property
    obtain ⟨n, hnW, hn⟩ := hEDisc _ hα2
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    refine ⟨k, fun β hβE hβα => ?_⟩
    have hβE' : (toZFSetOrderIso o₂ β : ZFSet.{0}) ∈ E := by
      simpa only [E₀, mem_setEquivSubset_symm] using hβE
    exact toZFSetOrderIso_injective (hn _ hβE' hβα)
  · rintro ⟨W⟩
    refine ⟨encodeBucketDBase W.toFirstCountableOmegaTwoBase, Set.mem_univ _,
      isFirstCountableOmegaTwoBaseIn_encode _, cellularity_encode _ W.cellularity_aleph1, ?_⟩
    obtain ⟨E₀, hE₀Card, hE₀Disc⟩ := W.closedDiscrete_aleph2
    let E : ZFSet.{0} := (setEquivSubset o₂ E₀ : ZFSet.{0})
    refine ⟨E, Set.mem_univ _, ?_, ?_, ?_⟩
    · rw [aleph2In_univ_eq_ord]; exact (setEquivSubset o₂ E₀).property
    · rw [hasInjectionIn_univ_iff, card_aleph2In_univ, card_setEquivSubset, hE₀Card]
    · intro x hx
      rw [aleph2In_univ_eq_ord] at hx
      obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
      obtain ⟨n, hn⟩ := hE₀Disc α
      refine ⟨zfNat.{0} n, zfNat_mem_omega n, fun y hyE hyU => ?_⟩
      obtain ⟨β, hβE, rfl⟩ := mem_setEquivSubset.mp hyE
      rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff] at hyU
      rw [hn β hβE hyU]

/-- The closed sentence `existsBucketD1Sentence`, read in `ZFSet.{0}`, says
`ExistsBucketD1Witness`. -/
theorem satisfies_existsBucketD1Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) existsBucketD1Sentence ↔ ExistsBucketD1Witness :=
  (satisfies_existsBucketD1Sentence_iff (Set.univ : Set ZFSet.{0})).trans
    existsBucketD1WitnessIn_univ_iff

/-- The closed sentence `existsBucketD2Sentence`, read in `ZFSet.{0}`, says
`ExistsBucketD2Witness`. -/
theorem satisfies_existsBucketD2Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) existsBucketD2Sentence ↔ ExistsBucketD2Witness :=
  (satisfies_existsBucketD2Sentence_iff (Set.univ : Set ZFSet.{0})).trans
    existsBucketD2WitnessIn_univ_iff

/-- **Bucket D Relative Consistency Certificate:** the conjunction
`gchSentence ∧ (existsBucketD1Sentence ∧ existsBucketD2Sentence)`, which in `ZFSet.{0}` says
`GCH.{0} ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness`, holds in a countable transitive model
of ZFC. -/
def gchAndBucketDWitnessesConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness) where
  sentence := gchSentence.and (existsBucketD1Sentence.and existsBucketD2Sentence)
  isSentence := by
    change max gchSentence.freeBound
      (max existsBucketD1Sentence.freeBound existsBucketD2Sentence.freeBound) = 0
    rw [show gchSentence.freeBound = 0 from isSentence_gchSentence,
      show existsBucketD1Sentence.freeBound = 0 from isSentence_existsBucketD1Sentence,
      show existsBucketD2Sentence.freeBound = 0 from isSentence_existsBucketD2Sentence]
    rfl
  faithful := by
    simp only [Satisfies, Realize]
    exact and_congr satisfies_gchSentence_univ_iff
      (and_congr satisfies_existsBucketD1Sentence_univ_iff
        satisfies_existsBucketD2Sentence_univ_iff)
  model := exists_ctm_satisfies_gch_and_bucketD.{0}

/-! ### Axiom Verification -/

assert_standard_axioms gchConsistentWithZFC
assert_standard_axioms gchAndHigherSouslinTrees123ConsistentWithZFC
assert_standard_axioms gchAndBucketDWitnessesConsistentWithZFC

end TopologyByExample.Cardinals

end

end _Consolidated_008

-- Source: TopologyByExample.Cardinals.StandardBoundingStar
section _Consolidated_009

/-!
# The size of unbounded subfamilies

The cardinal 𝔟* of Eda, Kada and Yuasa measures how far one must thin an
arbitrary unbounded family in the eventual domination order to obtain a small
unbounded subfamily. It lies between the bounding and dominating numbers.

## References

* K. Eda, M. Kada and Y. Yuasa, *The tightness about sequential fans and
  combinatorial properties*, Definition 1.2 and Theorem 1.4(1),
  https://doi.org/10.2969/jmsj/04910181.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter

/-- The least cardinal λ such that each unbounded family of functions on the naturals
has an unbounded subfamily of cardinality at most λ. -/
def boundingStar : Cardinal.{0} :=
  sInf {κ | ∀ F : Set (ℕ → ℕ), IsUnbounded F → ∃ G ⊆ F, IsUnbounded G ∧ #G ≤ κ}

theorem boundingStar_le {κ : Cardinal.{0}} (h : ∀ F : Set (ℕ → ℕ), IsUnbounded F →
    ∃ G ⊆ F, IsUnbounded G ∧ #G ≤ κ) : boundingStar ≤ κ :=
  csInf_le' h

theorem exists_unbounded_subset {F : Set (ℕ → ℕ)} (h : IsUnbounded F) :
    ∃ G ⊆ F, IsUnbounded G ∧ #G ≤ boundingStar := by
  have he : boundingStar ∈ {κ | ∀ U : Set (ℕ → ℕ), IsUnbounded U →
      ∃ G ⊆ U, IsUnbounded G ∧ #G ≤ κ} :=
    csInf_mem ⟨_, fun U hu ↦ ⟨U, Subset.rfl, hu, mk_set_le U⟩⟩
  exact he F h

theorem boundingNumber_le_boundingStar : boundingNumber ≤ boundingStar := by
  obtain ⟨_, _, hu, hb⟩ := exists_unbounded_subset isUnbounded_univ
  exact hu.boundingNumber_le.trans hb

theorem aleph_one_le_boundingStar : ℵ₁ ≤ boundingStar :=
  aleph_one_le_boundingNumber.trans boundingNumber_le_boundingStar

theorem boundingStar_le_dominatingNumber : boundingStar ≤ dominatingNumber := by
  apply boundingStar_le
  intro F hf
  obtain ⟨D, hd, he⟩ := exists_dominating_cardinal_eq
  have hex (d : D) : ∃ f ∈ F, ¬ f ≤ᶠ[atTop] d.val := by
    by_contra! hn
    exact hf ⟨d.val, hn⟩
  choose f hf' hn using hex
  refine ⟨range f, range_subset_iff.mpr hf', ?_, mk_range_le.trans_eq he⟩
  rintro ⟨g, h⟩
  obtain ⟨d, hD, hg⟩ := hd g
  exact hn ⟨d, hD⟩ ((h _ (mem_range_self (⟨d, hD⟩ : D))).trans hg)

assert_standard_axioms aleph_one_le_boundingStar
assert_standard_axioms boundingStar_le_dominatingNumber

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_009

-- Source: TopologyByExample.Cardinals.StandardCofinality
section _Consolidated_010

/-!
# Cofinal families of countable sets

At a successor cardinal of uncountable cofinality each countable set
is bounded. We pass from small cofinal families on initial segments
to a cofinal family on the whole ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal

namespace TopologyByExample.Cardinals.Standard

open Order

variable {X Y : Type u} {κ : Cardinal.{u}}

/-- The countable subsets of X have a cofinal family of size at most κ. -/
def CountableCover (X : Type u) (κ : Cardinal.{u}) : Prop :=
  ∃ B : Set (Set X), #B ≤ κ ∧ (∀ b ∈ B, b.Countable) ∧
    ∀ s : Set X, s.Countable → ∃ b ∈ B, s ⊆ b

/-- Pull back a cofinal family along any injection. -/
theorem CountableCover.of_injective {f : X → Y} (hf : Function.Injective f)
    (h : CountableCover Y κ) : CountableCover X κ := by
  obtain ⟨B, hb, hc, hr⟩ := h
  refine ⟨Set.preimage f '' B, mk_image_le.trans hb, ?_, ?_⟩
  · rintro _ ⟨b, hB, rfl⟩
    exact (hc _ hB).preimage hf
  intro s hs
  obtain ⟨b, hB, hsub⟩ := hr _ (hs.image f)
  exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mp hsub⟩

/-- Ranges of sequences give a cofinal family without regularity assumptions. -/
theorem CountableCover.of_power [Nonempty X] (h : #X ^ ℵ₀ ≤ κ) :
    CountableCover X κ := by
  refine ⟨range (Set.range : (ℕ → X) → Set X), mk_range_le.trans ?_, ?_, ?_⟩
  · simpa only [mk_arrow, lift_uzero, mk_nat, lift_aleph0] using h
  · rintro _ ⟨f, rfl⟩
    exact countable_range f
  intro s hs
  let x := Classical.arbitrary X
  obtain ⟨f, hf⟩ := (hs.insert x).exists_eq_range (insert_nonempty _ _)
  exact ⟨_, mem_range_self f, hf ▸ subset_insert _ _⟩

/-- A countable set has a one-member cofinal family. -/
theorem CountableCover.small (hx : #X ≤ ℵ₀) : CountableCover X ℵ₀ := by
  let : Countable X := mk_le_aleph0_iff.mp hx
  exact ⟨{Set.univ}, le_aleph0_iff_set_countable.mpr (countable_singleton _),
    fun _ _ ↦ Set.to_countable _, fun s _ ↦ ⟨_, mem_singleton _, subset_univ s⟩⟩

/-- Every countable subset of an uncountable regular initial ordinal is bounded. -/
theorem bound_countable (hr : Cardinal.IsRegular κ) (hk : ℵ₀ < κ)
    {s : Set κ.ord.ToType} (hs : s.Countable) : ∃ i, s ⊆ Iio i := by
  have he : Order.cof κ.ord.ToType = κ := by rw [Ordinal.cof_toType, hr.cof_ord]
  have hn : ¬ IsCofinal s := fun h ↦ hk.not_ge
    (he.ge.trans ((Order.cof_le h).trans (le_aleph0_iff_set_countable.mpr hs)))
  obtain ⟨i, hi⟩ := not_isCofinal_iff.mp hn
  exact ⟨i, fun _ h ↦ hi _ h⟩

/-- A cofinal family on each initial segment suffices at a successor. -/
theorem CountableCover.succ (hk : ℵ₀ ≤ κ)
    (h : ∀ Y : Type u, #Y ≤ κ → CountableCover Y κ)
    (hx : #X ≤ Order.succ κ) : CountableCover X (Order.succ κ) := by
  let I := (Order.succ κ).ord.ToType
  have hi : #I = Order.succ κ := mk_ord_toType _
  obtain ⟨e⟩ : Nonempty (X ↪ I) := hx.trans_eq hi.symm
  apply CountableCover.of_injective e.injective
  have hlt (j : I) : #(Iio j) ≤ κ :=
    Order.lt_succ_iff.mp ((Cardinal.mk_Iio_lt j
      (by rw [hi]; exact (Ordinal.type_toType _).symm)).trans_eq hi)
  choose B hb hc hr using fun j ↦ h _ (hlt j)
  let F (j : I) := Set.image (Subtype.val : Iio j → I) '' B j
  have hκ := hk.trans_lt (lt_succ κ)
  refine ⟨⋃ j, F j, (mk_iUnion_le _).trans ?_, ?_, ?_⟩
  · exact (mul_le_mul' hi.le (ciSup_le' fun j ↦
      (mk_image_le.trans (hb j)).trans (le_succ κ))).trans_eq (mul_eq_self hκ.le)
  · intro b hB
    obtain ⟨j, a, ha, rfl⟩ := mem_iUnion.mp hB
    exact (hc j _ ha).image _
  intro s hs
  obtain ⟨j, hj⟩ := bound_countable (isRegular_succ hk) hκ hs
  obtain ⟨a, ha, hsub⟩ := hr j (Subtype.val ⁻¹' s)
    (hs.preimage Subtype.val_injective)
  refine ⟨_, mem_iUnion.mpr ⟨j, mem_image_of_mem _ ha⟩, fun x hx ↦ ?_⟩
  exact ⟨⟨x, hj hx⟩, hsub hx, rfl⟩

theorem CountableCover.alephOne (hx : #X ≤ ℵ₁) : CountableCover X ℵ₁ := by
  rw [← succ_aleph0] at hx ⊢
  exact CountableCover.succ le_rfl (fun _ h ↦ small h) hx

theorem CountableCover.alephTwo (hx : #X ≤ aleph 2) : CountableCover X (aleph 2) := by
  rw [← one_add_one_eq_two, ← succ_aleph] at hx ⊢
  exact CountableCover.succ aleph0_lt_aleph_one.le (fun _ h ↦ alephOne h) hx

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_010

-- Source: TopologyByExample.Cardinals.StandardCountArens
section _Consolidated_011

/-!
# The character of Arens space

The column limits ultimately lie in every neighbourhood of the top
point. For each sufficiently late column we therefore have a threshold
beyond which its points lie in the neighbourhood. Refinement at the
top corresponds to eventual domination of these threshold functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter ArensSpace

private def tails (i : ℕ) (f : ℕ → ℕ) : Set ArensSpace :=
  {x | match x with
    | .top => True
    | .lim m => i ≤ m
    | .pt m n => i ≤ m ∧ f m ≤ n}

private theorem tails_open (i : ℕ) (f : ℕ → ℕ) : IsOpen (tails i f) := by
  rw [ArensSpace.isOpen_iff, Nat.cofinite_eq_atTop]
  exact ⟨fun m h ↦ (eventually_ge_atTop (f m)).mono fun _ hn ↦ ⟨h, hn⟩,
    fun _ ↦ eventually_ge_atTop i⟩

private theorem tails_subset {U : Set ArensSpace} (ho : IsOpen U) (hx : .top ∈ U) :
    ∃ (i : ℕ) (f : ℕ → ℕ), tails i f ⊆ U := by
  rw [ArensSpace.isOpen_iff, Nat.cofinite_eq_atTop] at ho
  obtain ⟨i, hi⟩ := eventually_atTop.mp (ho.2 hx)
  choose! f hf using fun m hm ↦ eventually_atTop.mp (ho.1 m (hi m hm))
  refine ⟨i, f, fun x h ↦ ?_⟩
  cases x with
  | top => exact hx
  | lim m => exact hi m h
  | pt m n => exact hf m h.1 n h.2

private theorem tails_mono {i j : ℕ} {f g : ℕ → ℕ} (hs : tails i f ⊆ tails j g) :
    g ≤ᶠ[atTop] f := by
  filter_upwards [eventually_ge_atTop i] with m hm
  exact (hs (show pt m (f m) ∈ tails i f from ⟨hm, le_rfl⟩)).2

private theorem arens_lower : dominatingNumber ≤ character ArensSpace := by
  obtain ⟨B, ho, hr, hb⟩ :=
    (character_le_iff (aleph0_le_character ArensSpace)).mp le_rfl .top
  choose i f hf using fun b : B ↦ tails_subset (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨b, hB, hs⟩ := hr _ (tails_open 0 g) trivial
  exact ⟨_, mem_range_self ⟨b, hB⟩, tails_mono ((hf ⟨b, hB⟩).trans hs)⟩

private def spokeTail (m i : ℕ) :=
  insert (ArensSpace.lim m) (ArensSpace.pt m '' Ici i)

private theorem spokeTail_open (m i : ℕ) : IsOpen (spokeTail m i) := by
  rw [ArensSpace.isOpen_iff, Nat.cofinite_eq_atTop]
  refine ⟨?_, by simp [spokeTail]⟩
  intro n hn
  have h : n = m := by simpa [spokeTail] using hn
  subst n
  exact (eventually_ge_atTop i).mono fun k hk ↦ Or.inr ⟨k, hk, rfl⟩

theorem arens_character : character ArensSpace = dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  refine le_antisymm ((character_le_iff hk).mpr ?_) arens_lower
  intro x
  cases x with
  | pt m n =>
    exact ⟨{{pt m n}}, by simpa using isOpen_singleton_pt m n,
      fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩
  | lim m =>
    refine ⟨range (spokeTail m), ?_, ?_, mk_range_le.trans (mk_le_aleph0.trans hk)⟩
    · rintro _ ⟨i, rfl⟩
      exact ⟨spokeTail_open _ _, mem_insert _ _⟩
    intro U ho hx
    have h := (ArensSpace.isOpen_iff.mp ho).1 m hx
    rw [Nat.cofinite_eq_atTop] at h
    obtain ⟨i, hi⟩ := eventually_atTop.mp h
    exact ⟨_, mem_range_self i, insert_subset hx (image_subset_iff.mpr fun n hn ↦ hi n hn)⟩
  | top =>
    obtain ⟨F, hd, hm⟩ := exists_dominating_cardinal_eq
    let b (p : ℕ × F) := tails p.1 p.2.val
    refine ⟨range b, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact ⟨tails_open _ _, trivial⟩
    · intro U ho hx
      obtain ⟨i, f, hs⟩ := tails_subset ho hx
      obtain ⟨g, hg, h⟩ := hd f
      obtain ⟨j, hj⟩ := eventually_atTop.mp h
      refine ⟨_, mem_range_self (max i j, ⟨g, hg⟩), fun y hy ↦ hs ?_⟩
      cases y with
      | top => trivial
      | lim m => exact (le_max_left i j).trans hy
      | pt m n => exact ⟨(le_max_left i j).trans hy.1,
          (hj _ ((le_max_right i j).trans hy.1)).trans hy.2⟩
    rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq hk]

assert_standard_axioms arens_character

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_011

-- Source: TopologyByExample.Cardinals.StandardCountDensityZero
section _Consolidated_012

/-!
# The density-zero ideal dominates Baire space

Use the rate of convergence to zero on a cofinal family of density-zero
sets. An interval of relative length about one over the square of n
forces a lower bound on the corresponding threshold. Moving such intervals
to the right allows the threshold functions to dominate any given sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter CardinalCharacteristics

/-- The cofinality of the ideal of asymptotic density zero, ordered by inclusion. -/
def densityZeroCof : Cardinal.{0} := Order.cof {A : Set ℕ // IsDensityZero A}

theorem densityZeroCof_le_continuum : densityZeroCof ≤ 𝔠 := by
  refine (Order.cof_le_cardinalMk _).trans ((mk_subtype_le _).trans_eq ?_)
  simp [two_power_aleph0]

namespace Blocks

variable (m : ℕ → ℕ)

private def start (n : ℕ) : ℕ := (n + 1) ^ 2 * m n

private def blocks : Set ℕ := ⋃ n, Ico (start m n) (start m n + m n)

private theorem count_le (hm : Monotone m) {M n : ℕ}
    (h : ∀ i, start m i ≤ M → i ≤ n) :
    countBelow (blocks m) M ≤ (n + 1) * m n := by
  let e (p : ℕ × ℕ) := start m p.1 + p.2
  have hf := (finite_Iio (n + 1)).prod (finite_Iio (m n))
  have hs : blocks m ∩ Iio M ⊆ e '' (Iio (n + 1) ×ˢ Iio (m n)) := by
    rintro x ⟨hx, hM⟩
    obtain ⟨i, hi, hj⟩ := mem_iUnion.mp hx
    have hn := h i (hi.trans (le_of_lt hM))
    refine ⟨(i, x - start m i), ⟨Nat.lt_succ_of_le hn, ?_⟩, Nat.add_sub_of_le hi⟩
    exact lt_of_lt_of_le (by omega) (hm hn)
  apply (ncard_le_ncard hs (hf.image e)).trans
  exact (ncard_image_le hf).trans_eq (by rw [ncard_prod, ncard_Iio_nat, ncard_Iio_nat])

private theorem zero (hm : Monotone m) (hp : ∀ n, 0 < m n) :
    IsDensityZero (blocks m) := by
  apply tendsto_order.mpr
  constructor
  · intro b hb
    exact Eventually.of_forall fun _ ↦ hb.trans_le (by positivity)
  intro b hb
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hb
  filter_upwards [eventually_ge_atTop (start m N)] with M hM
  have hf : {n | start m n ≤ M}.Finite := by
    refine (finite_Iic M).subset fun n hn ↦ ?_
    have h : n ≤ (n + 1) ^ 2 := by nlinarith
    exact (h.trans (Nat.le_mul_of_pos_right _ (hp n))).trans hn
  obtain ⟨n, hn, h⟩ := hf.isCompact.exists_isGreatest ⟨N, hM⟩
  have hNn : N ≤ n := h hM
  have hcount := count_le m hm (M := M) (n := n) (fun i hi ↦ h hi)
  have hprod : countBelow (blocks m) M * (N + 1) ≤ M := by
    refine (Nat.mul_le_mul hcount (Nat.add_le_add_right hNn 1)).trans (le_trans ?_ hn)
    unfold start
    exact le_of_eq (by ring)
  have hpN := hp N
  have hpos : 0 < M := lt_of_lt_of_le (by unfold start; positivity) hM
  refine lt_of_le_of_lt ?_ hN
  rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  exact_mod_cast hprod

private theorem count_ge (n : ℕ) :
    m n ≤ countBelow (blocks m) (start m n + m n) := by
  have hs : Ico (start m n) (start m n + m n) ⊆ blocks m ∩ Iio (start m n + m n) :=
    fun _ h ↦ ⟨mem_iUnion.mpr ⟨n, h⟩, h.2⟩
  simpa [countBelow] using ncard_le_ncard hs ((finite_Iio _).inter_of_right _)

end Blocks

open Blocks

theorem dominating_le_densityZeroCof : dominatingNumber ≤ densityZeroCof := by
  rw [densityZeroCof, Order.le_cof_iff]
  intro F hF
  have h (A : F) (n : ℕ) := A.val.property.eventually_lt_const
    (show (0 : ℝ) < 1 / (((n : ℝ) + 1) ^ 2 + 1) by positivity)
  choose f hf using fun A n ↦ eventually_atTop.mp (h A n)
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) mk_range_le
  intro g
  let m (n : ℕ) := (Finset.range (n + 1)).sup g + 1
  have hm : Monotone m := fun _ _ h ↦ Nat.succ_le_succ
    (Finset.sup_mono (Finset.range_mono (Nat.succ_le_succ h)))
  have hp (n : ℕ) : 0 < m n := Nat.succ_pos _
  obtain ⟨A, ha, hsub⟩ := hF ⟨blocks m, Blocks.zero m hm hp⟩
  let a : F := ⟨A, ha⟩
  refine ⟨_, mem_range_self a, Eventually.of_forall fun n ↦ ?_⟩
  have hgn : g n ≤ m n :=
    (Finset.le_sup (f := g) (Finset.mem_range.mpr (Nat.lt_succ_self n))).trans
      (Nat.le_succ _)
  by_contra hn
  let M := start m n + m n
  have hl := (count_ge m n).trans (countBelow_mono hsub M)
  have hm' : m n ≤ M := Nat.le_add_left _ _
  have hM : 0 < M := (hp n).trans_le hm'
  have hh := hf a n M (le_trans (le_of_not_ge hn) (hgn.trans hm'))
  rw [div_lt_div_iff₀ (by positivity) (by positivity), one_mul] at hh
  have hh' : countBelow A.val M * ((n + 1) ^ 2 + 1) < M := by exact_mod_cast hh
  apply hh'.not_ge
  refine le_trans ?_ (Nat.mul_le_mul_right _ hl)
  unfold M start
  exact le_of_eq (by ring)

theorem aleph_one_le_densityZeroCof : ℵ₁ ≤ densityZeroCof :=
  aleph_one_le_iff.mpr (aleph0_lt_boundingNumber.trans_le
    (boundingNumber_le_dominatingNumber.trans dominating_le_densityZeroCof))

assert_standard_axioms dominating_le_densityZeroCof
assert_standard_axioms densityZeroCof_le_continuum

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_012

-- Source: TopologyByExample.Cardinals.StandardCountAppert
section _Consolidated_013

/-!
# Character of Appert space

Complementation reverses inclusion between exceptional neighbourhoods
and sets of density zero, up to adjoining or removing zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Appert

private def appertOpen (A : {s : Set ℕ // IsDensityZero s}) :=
  insert point (ofNat '' A.val)ᶜ

private theorem appertOpen_open (A) : IsOpen (appertOpen A) := by
  refine Appert.isOpen_iff.mpr fun _ ↦ A.property.mono ?_
  intro n hn
  by_contra hm
  exact hn (Or.inr fun h ↦ hm (ofNat_injective.mem_set_image.mp h))

theorem appert_character : character Appert = densityZeroCof := by
  have hk := aleph0_lt_aleph_one.le.trans aleph_one_le_densityZeroCof
  refine le_antisymm ((character_le_iff hk).mpr ?_) ?_
  · intro x
    by_cases he : x = point
    · subst x
      obtain ⟨F, hf, hc⟩ := Order.exists_cof_eq {A : Set ℕ // IsDensityZero A}
      refine ⟨appertOpen '' F, ?_, ?_, mk_image_le.trans_eq hc⟩
      · rintro _ ⟨A, -, rfl⟩
        exact ⟨appertOpen_open _, mem_insert _ _⟩
      intro U hu hx
      obtain ⟨A, ha, hs⟩ := hf ⟨(ofNat ⁻¹' U)ᶜ, Appert.isOpen_iff.mp hu hx⟩
      refine ⟨_, mem_image_of_mem _ ha, insert_subset hx ?_⟩
      intro y hy
      obtain ⟨n, rfl⟩ := exists_eq_ofNat y
      exact by_contra fun hn ↦ hy (mem_image_of_mem ofNat (hs hn))
    exact ⟨{{x}}, by simpa using Appert.isOpen_singleton_of_ne he,
      fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (aleph0_le_character Appert)).mp le_rfl point
  let f (b : B) : {A : Set ℕ // IsDensityZero A} :=
    ⟨(ofNat ⁻¹' b.val)ᶜ ∪ {0}, (Appert.isOpen_iff.mp
      (ho _ b.property).1 (ho _ b.property).2).union (.of_finite (finite_singleton 0))⟩
  refine le_trans (b := #(range f)) (Order.cof_le ?_) (mk_range_le.trans hb)
  intro A
  obtain ⟨V, hv, hs⟩ := hr _ (appertOpen_open A) (mem_insert _ _)
  refine ⟨_, mem_range_self ⟨V, hv⟩, ?_⟩
  intro n hn
  by_cases he : n = 0
  · exact Or.inr he
  exact Or.inl fun h ↦ (hs h).elim (ofNat_ne_point he)
    fun hm ↦ hm (mem_image_of_mem ofNat hn)

assert_standard_axioms appert_character

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_013

-- Source: TopologyByExample.Cardinals.StandardCountSparse
section _Consolidated_014

/-!
# The sparse gap grid

Independent tail thresholds above a point give a base of size at
most the dominating number. For the reverse inequality delete one
point in each row, placing it so far to the right that diagonal rays
eventually pass to its left. Reading out horizontal thresholds of
a π-base yields a dominating family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter Spaces Spaces.SparseGapGrid

/-- The pointwise order on sequences on any countable index set
has a cofinal family of size at most the dominating number. -/
theorem pointwise_cofinal (I : Type) [Countable I] :
    ∃ F : Set (I → ℕ), #F ≤ dominatingNumber ∧ ∀ g, ∃ f ∈ F, g ≤ f := by
  classical
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  obtain ⟨D, hd, hm⟩ := exists_dominating_cardinal_eq
  let b (p : ℕ × D) (i : I) := max p.1 (p.2.val (e i))
  refine ⟨range b, mk_range_le.trans ?_, ?_⟩
  · rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq hk]
  intro g
  let G := Function.extend e g (fun _ ↦ 0)
  obtain ⟨f, hf, hh⟩ := hd G
  obtain ⟨j, hj⟩ := eventually_atTop.mp hh
  let m := (Finset.range j).sup G
  refine ⟨_, mem_range_self (m, ⟨f, hf⟩), fun i ↦ ?_⟩
  have hg : G (e i) = g i := he.extend_apply _ _ _
  rw [← hg]
  rcases lt_or_ge (e i) j with h | h
  · exact le_max_of_le_left (Finset.le_sup (f := G) (Finset.mem_range.mpr h))
  exact le_max_of_le_right (hj _ h)

private def upperTail (x : X) (g : X → ℕ) : Set X :=
  insert x {z | ∃ y : X, x.val ≤ y.val ∧ y.val ≤ z.val ∧ ∃ n : ℕ, g y ≤ n ∧
    (z = shift y n 0 ∨ z = shift y 0 n ∨ z = shift y (t n) (t n))}

private theorem upperTail_open (x : X) (g : X → ℕ) : IsOpen (upperTail x g) := by
  intro z hz y hy
  have hxy : x.val ≤ y.val := by
    rcases hz with rfl | ⟨w, hxw, hwz, -⟩
    · exact hy
    exact hxw.trans (hwz.trans hy)
  filter_upwards [eventually_ge_atTop (g y), tails_upper y] with n hn h
  exact ⟨Or.inr ⟨y, hxy, h.1, n, hn, .inl rfl⟩, Or.inr ⟨y, hxy, h.2.1, n, hn, .inr (.inl rfl)⟩,
    Or.inr ⟨y, hxy, h.2.2, n, hn, .inr (.inr rfl)⟩⟩

theorem sparse_character : character X ≤ dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  rw [character_le_iff hk]
  intro x
  obtain ⟨F, hF, hcof⟩ := pointwise_cofinal X
  refine ⟨upperTail x '' F, ?_, ?_, mk_image_le.trans hF⟩
  · rintro _ ⟨g, -, rfl⟩
    exact ⟨upperTail_open _ _, mem_insert _ _⟩
  intro U hu hx
  choose! g hg using fun y hy ↦ eventually_atTop.mp (hu x hx y hy)
  obtain ⟨f, hf, hfg⟩ := hcof g
  refine ⟨_, mem_image_of_mem _ hf, ?_⟩
  rintro z (rfl | ⟨y, hy, -, n, hn, he⟩)
  · exact hx
  have h := hg y hy n ((hfg y).trans hn)
  rcases he with rfl | rfl | rfl
  · exact h.1
  · exact h.2.1
  exact h.2.2

private def avoidGraph (g : ℕ → ℕ) : Set X :=
  {p | p.val.i ≠ 2 * p.val.j + g p.val.j.toNat}

private theorem avoidGraph_open (g : ℕ → ℕ) : IsOpen (avoidGraph g) := by
  intro _ _ y _
  filter_upwards [eventually_ge_atTop (2 * y.val.j + g y.val.j.toNat - y.val.i + 1).toNat,
    eventually_ge_atTop (y.val.i - 2 * y.val.j + 1).toNat] with n hn hm
  have := t_large n
  simp only [avoidGraph, mem_ofPred_eq, shift, add_zero]
  omega

private theorem row_thresholds {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ f : ℕ → ℕ, ∀ᶠ j : ℕ in atTop, ∀ i : ℕ, f j ≤ i → (⟨⟨i, j⟩⟩ : X) ∈ U := by
  obtain ⟨x, hx⟩ := hn
  let y (j : ℕ) : X := ⟨⟨x.val.i, j⟩⟩
  choose! f hf using fun j hj ↦ eventually_atTop.mp (ho x hx (y j) hj)
  refine ⟨fun j ↦ (x.val.i + f j).toNat, ?_⟩
  filter_upwards [eventually_ge_atTop (x.val.j + 2).toNat] with j hj
  intro i hi
  have hxy : x.val ≤ (y j).val := ⟨le_rfl, Or.inr (by simp [y]; omega)⟩
  have he : (⟨⟨i, j⟩⟩ : X) = shift (y j) (i - x.val.i).toNat 0 := by
    simp [X.ext_iff, GapGrid.X.ext_iff, shift, y]
    omega
  rw [he]
  exact (hf j hxy _ (by omega)).1

theorem sparse_piWeight : dominatingNumber ≤ piWeight X := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := exists_piBase_mk_le_piWeight X
  choose f hf using fun b : B ↦ row_thresholds (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨V, hv, hs⟩ := hr _ (avoidGraph_open g)
    ⟨⟨⟨-1, 0⟩⟩, by simp [avoidGraph]⟩
  let b : B := ⟨V, hv⟩
  refine ⟨_, mem_range_self b, ?_⟩
  filter_upwards [hf b] with j hj
  by_contra hn
  have h := hs (hj (2 * j + g j) (by omega))
  simp [avoidGraph] at h

assert_standard_axioms sparse_character
assert_standard_axioms sparse_piWeight

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_014

-- Source: TopologyByExample.Cardinals.StandardDominatingOne
section _Consolidated_015

/-!
# Eventual domination at ω₁

Index any family of at most ℵ₁ functions by countable ordinals.
At each coordinate one can strictly exceed the values of the
functions indexed up to that coordinate. Hence no such family
dominates all functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter Order

/-- A family eventually dominates every map from ω₁ to itself. -/
def DominatesOne (F : Set (OmegaOne → OmegaOne)) : Prop :=
  ∀ g : OmegaOne → OmegaOne, ∃ f ∈ F, g ≤ᶠ[atTop] f

/-- The dominating number at ω₁, modulo bounded sets. -/
def dominatingOne : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ F, DominatesOne F ∧ #F = κ}

theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega (1 : Ordinal.{0})).ToType = ℵ₁
  rw [mk_toType, Ordinal.card_omega]

theorem DominatesOne.le {F : Set (OmegaOne → OmegaOne)} (h : DominatesOne F) :
    dominatingOne ≤ #F := csInf_le' ⟨F, h, rfl⟩

private theorem dominates_univ : DominatesOne Set.univ :=
  fun g ↦ ⟨g, mem_univ _, Eventually.of_forall fun _ ↦ le_rfl⟩

theorem exists_dominatingOne : ∃ F, DominatesOne F ∧ #F = dominatingOne := by
  change dominatingOne ∈ {κ : Cardinal.{0} | ∃ F, DominatesOne F ∧ #F = κ}
  exact csInf_mem ⟨_, Set.univ, dominates_univ, rfl⟩

theorem aleph_two_le_dominatingOne : aleph 2 ≤ dominatingOne := by
  rw [← one_add_one_eq_two, ← succ_aleph, Order.succ_le_iff]
  obtain ⟨F, hd, he⟩ := exists_dominatingOne
  by_contra! h
  obtain ⟨e⟩ : Nonempty (F ↪ OmegaOne) := (he.trans_le h).trans_eq mk_omegaOne.symm
  have hb (i : OmegaOne) : ∃ y, ∀ f : F, e f ≤ i → f.val i ≤ y := by
    have hc := ((OmegaOne.countable_Iic i).preimage e.injective).image fun f ↦ f.val i
    obtain ⟨y, hy⟩ := OmegaOne.bddAbove_of_countable hc
    exact ⟨y, fun f hf ↦ hy (mem_image_of_mem _ hf)⟩
  choose b hb using hb
  obtain ⟨f, hf, hle⟩ := hd (fun i ↦ succ (b i))
  obtain ⟨i, hi, hi'⟩ := (hle.and (eventually_ge_atTop (e ⟨f, hf⟩))).exists
  exact (lt_succ (b i)).not_ge (hi.trans (hb i ⟨f, hf⟩ hi'))

theorem dominatingOne_le_power_aleph_one : dominatingOne ≤ 2 ^ (ℵ₁ : Cardinal.{0}) := by
  refine dominates_univ.le.trans ?_
  rw [mk_univ, ← power_def, mk_omegaOne]
  calc
    (ℵ₁ : Cardinal.{0}) ^ ℵ₁ ≤ (2 ^ ℵ₁) ^ ℵ₁ := power_le_power_right (cantor _).le
    _ = 2 ^ ℵ₁ := by rw [← power_mul, mul_eq_self aleph0_lt_aleph_one.le]

theorem dominatingOne_le_power : dominatingOne ≤ 2 ^ (𝔠 : Cardinal.{0}) :=
  dominatingOne_le_power_aleph_one.trans (power_le_power_left two_ne_zero aleph_one_le_continuum)

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_015

-- Source: TopologyByExample.Cardinals.StandardCountCompactCode
section _Consolidated_016

/-!
# Coding compact sets in countable metric spaces

A code is a monotone family of compact sets indexed by sequences of
natural numbers. Countably many codes may be merged using finite
unions. Clipping each of a sequence of compact sets to a shrinking
ball about a centre and adjoining the centre gives a further code.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace CompactCodes

open Metric Filter

/-- A monotone family of compact subsets. -/
structure Code (X : Type) [MetricSpace X] where
  /-- Evaluation at a sequence of naturals. -/
  value : (ℕ → ℕ) → Set X
  monotone : Monotone value
  compact : ∀ f, IsCompact (value f)

variable {X I : Type} [MetricSpace X]

theorem exists_combine [Countable I] (C : I → Code X) :
    ∃ D : Code X, ∀ i f, ∃ g, (C i).value f ⊆ D.value g := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  let V (f : ℕ → ℕ) := ⋃ i ∈ e ⁻¹' Iic (f 0), (C i).value f
  refine ⟨⟨V, ?_, ?_⟩, ?_⟩
  · intro f g h
    exact iUnion₂_mono' fun i hi ↦ ⟨i, le_trans hi (h 0), (C i).monotone h⟩
  · intro f
    exact ((finite_Iic (f 0)).preimage he.injOn).isCompact_biUnion fun i _ ↦ (C i).compact f
  intro i f
  let g (n : ℕ) := max (f n) (e i)
  exact ⟨g, fun z h ↦ mem_iUnion₂.mpr
    ⟨i, le_max_right (f 0) (e i), (C i).monotone (show f ≤ g from fun n ↦ le_max_left _ _) h⟩⟩

/-- Merge countably many codes into one that covers all their values. -/
def combine [Countable I] (C : I → Code X) : Code X := (exists_combine C).choose

theorem subset_combine [Countable I] (C : I → Code X) (i : I) (f : ℕ → ℕ) :
    ∃ g, (C i).value f ⊆ (combine C).value g := (exists_combine C).choose_spec i f

/-- A sequence of positive radii shrinking to zero. -/
def radius (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

theorem radius_pos (n : ℕ) : 0 < radius n := by unfold radius; positivity

/-- Add the centre to the union of the clipped sets. -/
def assemble (x : X) (K : ℕ → Set X) :=
  insert x (⋃ n, K n ∩ closedBall x (radius n))

theorem assemble_mono (x : X) {K L : ℕ → Set X} (h : ∀ n, K n ⊆ L n) :
    assemble x K ⊆ assemble x L :=
  insert_subset_insert (iUnion_mono fun n ↦ inter_subset_inter_left _ (h n))

theorem compact_assemble (x : X) {K : ℕ → Set X} (h : ∀ n, IsCompact (K n)) :
    IsCompact (assemble x K) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_insert _ _))
  obtain ⟨ε, hp, he⟩ := Metric.isOpen_iff.mp (ho i) x hi
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hp)
  have hk := (finite_Iio N).isCompact_biUnion fun n _ ↦ (h n).inter_right
    (isClosed_closedBall (x := x) (ε := radius n))
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho (by
    intro y hy
    obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp hy
    exact hc (Or.inr (mem_iUnion.mpr ⟨n, hn⟩)))
  refine ⟨insert i s, ?_⟩
  rintro y (rfl | hy)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  rcases lt_or_ge n N with hl | hl
  · obtain ⟨j, hj, hU⟩ := mem_iUnion₂.mp (hs (mem_iUnion₂.mpr ⟨n, hl, hn⟩))
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hU⟩
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _,
    he (mem_ball.mpr ((mem_closedBall.mp hn.2).trans_lt (hN n hl)))⟩

/-- Use the rows of a two-dimensional array to choose compact sets independently. -/
def centres (C : Code X) (x : X) : Code X where
  value f := assemble x (fun n ↦ C.value (fun j ↦ f (Nat.pair n j)))
  monotone _ _ h := assemble_mono x fun _ ↦ C.monotone fun _ ↦ h _
  compact _ := compact_assemble x fun _ ↦ C.compact _

theorem subset_centres (C : Code X) (x : X) (f : ℕ → ℕ → ℕ) :
    ∃ g, assemble x (fun n ↦ C.value (f n)) ⊆ (centres C x).value g := by
  refine ⟨fun i ↦ f i.unpair.1 i.unpair.2, ?_⟩
  simp [centres]

end CompactCodes

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_016

-- Source: TopologyByExample.Cardinals.StandardCountCompactStages
section _Consolidated_017

/-!
# Compact sets obtained at countable stages

At each countable ordinal we merge all earlier codes, then allow one
further shrinking union about any point. Sets contained in some output
are closed under finite unions and shrinking unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace CompactCodes

variable {X : Type} [MetricSpace X] [Countable X]

/-- Include all centres and retain previously available outputs. -/
def extendCode (C : Code X) : Code X :=
  combine (fun o : Option X ↦ o.elim C (centres C))

private theorem subset_extend (C : Code X) (f : ℕ → ℕ) :
    ∃ g, C.value f ⊆ (extendCode C).value g :=
  subset_combine (fun o : Option X ↦ o.elim C (centres C)) none f

private theorem centres_extend (C : Code X) (x : X) (f : ℕ → ℕ) :
    ∃ g, (centres C x).value f ⊆ (extendCode C).value g :=
  subset_combine (fun o : Option X ↦ o.elim C (centres C)) (some x) f

/-- Combine an initial segment of codes at a countable stage. -/
def joinEarlier (a : OmegaOne) (D : Iio a → Code X) : Code X :=
  let _ : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  combine D

/-- Codes indexed by countable ordinals. -/
def stage : OmegaOne → Code X :=
  (wellFounded_lt (α := OmegaOne)).fix fun a rec ↦
    extendCode (joinEarlier a (fun i ↦ rec i.val i.property))

private def earlier (a : OmegaOne) : Code X := joinEarlier a (fun i ↦ stage i.val)

private theorem stage_eq (a : OmegaOne) :
    stage (X := X) a = extendCode (earlier a) := by
  unfold stage
  rw [WellFounded.fix_eq]
  rfl

private theorem subset_earlier {a b : OmegaOne} (h : a < b) (f : ℕ → ℕ) :
    ∃ g, (stage (X := X) a).value f ⊆ (earlier b).value g := by
  let _ : Countable (Iio b) := (OmegaOne.countable_Iio b).to_subtype
  exact subset_combine (fun i : Iio b ↦ stage (X := X) i.val) ⟨a, h⟩ f

/-- A set covered by an output at some countable ordinal. -/
def Good (K : Set X) := ∃ a f, K ⊆ (stage a).value f

theorem Good.mono {K L : Set X} (h : Good K) (hs : L ⊆ K) : Good L := by
  obtain ⟨a, f, hf⟩ := h
  exact ⟨a, f, hs.trans hf⟩

theorem Good.union {K L : Set X} (h : Good K) (h' : Good L) : Good (K ∪ L) := by
  obtain ⟨a, f, hf⟩ := h
  obtain ⟨b, g, hg⟩ := h'
  obtain ⟨c, hc⟩ := exists_gt (max a b)
  obtain ⟨u, hu⟩ := subset_earlier (X := X) ((le_max_left _ _).trans_lt hc) f
  obtain ⟨v, hv⟩ := subset_earlier (X := X) ((le_max_right _ _).trans_lt hc) g
  obtain ⟨w, hw⟩ := subset_extend (earlier (X := X) c) (u ⊔ v)
  refine ⟨c, w, ?_⟩
  rw [stage_eq]
  exact (union_subset (hf.trans (hu.trans ((earlier c).monotone le_sup_left)))
    (hg.trans (hv.trans ((earlier c).monotone le_sup_right)))).trans hw

theorem good_finite_union {I : Type} (s : Finset I) {K : I → Set X} (h : ∀ i, Good (K i)) :
    Good (⋃ i ∈ s, K i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty]
    exact ⟨⊥, fun _ ↦ 0, empty_subset _⟩
  | @insert i s _ ih =>
    rw [Finset.set_biUnion_insert]
    exact (h i).union ih

theorem good_assemble (x : X) {K : ℕ → Set X} (h : ∀ n, Good (K n)) :
    Good (assemble x K) := by
  choose a f hf using h
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  obtain ⟨c, hc⟩ := exists_gt b
  choose u hu using fun n ↦ subset_earlier (X := X)
    ((hb (mem_range_self n)).trans_lt hc) (f n)
  obtain ⟨v, hv⟩ := subset_centres (earlier c) x u
  obtain ⟨w, hw⟩ := centres_extend (earlier c) x v
  refine ⟨c, w, ?_⟩
  rw [stage_eq]
  exact (assemble_mono x fun n ↦ (hf n).trans (hu n)).trans (hv.trans hw)

end CompactCodes

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_017

-- Source: TopologyByExample.Cardinals.StandardCountCompactCofinal
section _Consolidated_018

/-!
# Compact cofinality of countable metric spaces

A compact set is covered by some code. Otherwise the set of points
where no relative neighbourhood is so covered has an isolated point,
by scatteredness. A small compact neighbourhood of that point splits
into shrinking pieces that are each covered, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Metric CardinalCharacteristics Filter

namespace CompactCodes

variable {X : Type} [MetricSpace X] [Countable X]

private theorem good_local {K T : Set X} (ht : IsCompact T) (hs : T ⊆ K)
    (h : ∀ x ∈ T, ∃ V ∈ 𝓝[K] x, Good V) : Good T := by
  choose V hv hg using h
  obtain ⟨s, hc⟩ := ht.elim_nhdsWithin_subcover' V
    (fun x hx ↦ nhdsWithin_mono x hs (hv x hx))
  exact (good_finite_union s (K := fun t : T ↦ V _ t.property)
    fun t ↦ hg _ t.property).mono hc

private theorem good_centre (x : X) {T : Set X} (hs : T ⊆ closedBall x (radius 0))
    (h : ∀ n, Good (T \ ball x (radius (n + 1)))) : Good T := by
  refine (good_assemble x h).mono ?_
  intro y hy
  by_contra hn
  have he : y ≠ x := fun h ↦ hn (Or.inl h)
  have hp (n : ℕ) : y ∈ closedBall x (radius n) := by
    induction n with
    | zero => exact hs hy
    | succ n ih =>
      have hb : y ∈ ball x (radius (n + 1)) := by
        by_contra hb
        exact hn (Or.inr (mem_iUnion.mpr ⟨n, ⟨hy, hb⟩, ih⟩))
      exact ball_subset_closedBall hb
  obtain ⟨n, hlt⟩ := exists_nat_one_div_lt (dist_pos.mpr he)
  exact hlt.not_ge (mem_closedBall.mp (hp n))

theorem good_compact {K : Set X} (hk : IsCompact K) : Good K := by
  let Bad := {x : K | ¬ ∃ V ∈ 𝓝[K] x.val, Good V}
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hsc : ScatteredSpace K := CompactHausdorff.compact_t2_countable_scattered
  apply good_local hk (Subset.refl K)
  intro z hz
  by_contra hn
  obtain ⟨x, hx, U, hu, hiso⟩ := scatteredSpace_iff_exists_isolated.mp hsc Bad ⟨⟨z, hz⟩, hn⟩
  obtain ⟨V, hv, ho, hxv⟩ := _root_.mem_nhds_iff.mp hu
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  have hnh : W ∩ closedBall x.val (radius 0) ∈ 𝓝 x.val :=
    inter_mem (hw.mem_nhds hxv) (closedBall_mem_nhds _ (radius_pos 0))
  obtain ⟨S, hs, hclosed, hsub⟩ := exists_mem_nhds_isClosed_subset hnh
  refine hx ⟨K ∩ S, inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds hs),
    good_centre x.val (fun _ hy ↦ (hsub hy.2).2) ?_⟩
  intro n
  refine good_local (T := (K ∩ S) \ ball x.val (radius (n + 1)))
    ((hk.inter_right hclosed).inter_right isOpen_ball.isClosed_compl)
    (sdiff_subset.trans inter_subset_left) ?_
  rintro y ⟨⟨hy, hys⟩, hm⟩
  by_contra hbad
  have he : (⟨y, hy⟩ : K) = x := hiso ⟨hv (hsub hys).1, hbad⟩
  have hyx : y = x.val := congrArg Subtype.val he
  exact hm (mem_ball.mpr (by simpa [hyx] using radius_pos (n + 1)))

end CompactCodes

open CompactCodes

/-- The cofinality of compact subsets of a countable metric space, by inclusion,
is at most the dominating number. -/
theorem cof_compacts_le_dominating (X : Type) [MetricSpace X] [Countable X] :
    Order.cof {K : Set X // IsCompact K} ≤ dominatingNumber := by
  obtain ⟨F, hf, hd⟩ := pointwise_cofinal ℕ
  let e (p : OmegaOne × F) : {K : Set X // IsCompact K} :=
    ⟨(stage p.1).value p.2.val, (stage p.1).compact _⟩
  refine le_trans (b := #(range e)) (Order.cof_le ?_) (mk_range_le.trans ?_)
  · intro K
    obtain ⟨a, g, hg⟩ := good_compact K.property
    obtain ⟨f, hm, h⟩ := hd g
    exact ⟨_, mem_range_self (a, ⟨f, hm⟩), hg.trans ((stage a).monotone h)⟩
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  have hs := aleph_one_le_iff.mpr (aleph0_lt_boundingNumber.trans_le
    boundingNumber_le_dominatingNumber)
  rw [mk_prod, lift_id, lift_id, mk_omegaOne]
  exact (mul_le_mul' hs hf).trans_eq (mul_eq_self hk)

assert_standard_axioms cof_compacts_le_dominating

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_018

-- Source: TopologyByExample.Cardinals.StandardDominatingReal
section _Consolidated_019

/-!
# Cofinality of pointwise orders over the reals

The pointwise orders on families of natural numbers and on families of finite
subsets of an infinite set of size at most continuum have the same cofinality
when indexed by the reals. We use the closed discrete family of distance codes
to handle the passage from numbers to finite subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- The cofinality of the pointwise order on natural-valued functions on the reals. -/
def dominatingReal : Cardinal.{0} :=
  sInf {κ | ∃ F : Set (ℝ → ℕ), IsCofinal F ∧ #F = κ}

theorem exists_dominatingReal : ∃ F : Set (ℝ → ℕ), IsCofinal F ∧ #F = dominatingReal :=
  show sInf {κ | ∃ F : Set (ℝ → ℕ), IsCofinal F ∧ #F = κ} ∈
    {κ | ∃ F : Set (ℝ → ℕ), IsCofinal F ∧ #F = κ} from
  csInf_mem ⟨_, univ, fun f ↦ ⟨f, mem_univ f, le_rfl⟩, rfl⟩

theorem dominatingReal_le {F : Set (ℝ → ℕ)} (h : IsCofinal F) : dominatingReal ≤ #F :=
  csInf_le' ⟨F, h, rfl⟩

theorem continuum_lt_dominatingReal : 𝔠 < dominatingReal := by
  obtain ⟨F, hf, he⟩ := exists_dominatingReal
  rw [← he, lt_iff_not_ge]
  intro h
  obtain ⟨e⟩ : #F ≤ #ℝ := h.trans_eq mk_real.symm
  let g (x : F) := x.val (e x) + 1
  obtain ⟨f, hF, hle⟩ := hf (Function.extend e g (fun _ ↦ 0))
  have hb := hle (e ⟨f, hF⟩)
  rw [e.injective.extend_apply] at hb
  exact Nat.not_succ_le_self _ hb

theorem dominatingReal_le_power : dominatingReal ≤ 2 ^ 𝔠 := by
  refine (dominatingReal_le (F := univ) (fun f ↦ ⟨f, mem_univ f, le_rfl⟩)).trans ?_
  rw [mk_univ, mk_arrow, lift_id, lift_id, mk_real, mk_nat]
  apply (power_le_power_right aleph0_le_continuum).trans_eq
  calc
    𝔠 ^ 𝔠 = (2 ^ ℵ₀ : Cardinal) ^ 𝔠 := by rw [two_power_aleph0]
    _ = 2 ^ 𝔠 := by rw [← power_mul, aleph0_mul_eq aleph0_le_continuum]

theorem dominatingReal_le_of_finset {A : Type} [Infinite A] {F : Set (ℝ → Finset A)}
    (h : IsCofinal F) : dominatingReal ≤ #F := by
  classical
  let e := Infinite.natEmbedding A
  let g (f : F) (t : ℝ) := ((f.val t).preimage e e.injective.injOn).sup id
  apply (dominatingReal_le (F := range g) ?_).trans mk_range_le
  intro k
  obtain ⟨f, hf, hle⟩ := h (fun t ↦ {e (k t)})
  refine ⟨_, mem_range_self (f := g) ⟨f, hf⟩, fun t ↦ ?_⟩
  exact Finset.le_sup (f := id) (Finset.mem_preimage.mpr
    (show e (k t) ∈ f t from hle t (Finset.mem_singleton_self _)))

open NaturalsContinuumPower

/-- A pointwise bound allows only finitely many members of the distance code. -/
theorem finite_distance_codes {A : Type} (e : A ↪ unitInterval) (g : unitInterval → ℕ) :
    {a | ∀ i, distanceCode (e a) i ≤ g i}.Finite := by
  have hc : IsCompact {x : unitInterval → ℕ | ∀ i, x i ≤ g i} :=
    isCompact_pi_infinite (s := fun i ↦ Iic (g i)) fun i ↦ (finite_Iic _).isCompact
  have hf := (hc.inter_right isClosed_range_distanceCode).finite
    (isDiscrete_range_distanceCode.mono inter_subset_right)
  exact (hf.preimage (distanceCode_injective.comp e.injective).injOn).subset
    (fun a ha ↦ ⟨ha, mem_range_self _⟩)

theorem exists_cofinal_finset {A : Type} (ha : #A ≤ 𝔠) :
    ∃ F : Set (ℝ → Finset A), IsCofinal F ∧ #F ≤ dominatingReal := by
  obtain ⟨e⟩ : #A ≤ #unitInterval := ha.trans_eq mk_unitInterval.symm
  obtain ⟨i⟩ : Nonempty ((ℝ × unitInterval) ≃ ℝ) := Cardinal.eq.mp (by
    rw [mk_prod, lift_id, lift_id, mk_real, mk_unitInterval, mul_eq_self aleph0_le_continuum])
  obtain ⟨F, hf, he⟩ := exists_dominatingReal
  let g (f : F) (t : ℝ) := (finite_distance_codes e (fun u ↦ f.val (i (t, u)))).toFinset
  refine ⟨range g, ?_, mk_range_le.trans_eq he⟩
  intro k
  obtain ⟨f, hF, hle⟩ := hf (fun r ↦ (k (i.symm r).1).sup
    (fun a ↦ distanceCode (e a) (i.symm r).2))
  refine ⟨_, mem_range_self (f := g) ⟨f, hF⟩, fun t a ha' ↦ ?_⟩
  apply (Set.Finite.mem_toFinset _).mpr
  intro u
  have hb := hle (i (t, u))
  simp only [i.symm_apply_apply] at hb
  exact (Finset.le_sup (f := fun a ↦ distanceCode (e a) u) ha').trans hb

assert_standard_axioms continuum_lt_dominatingReal
assert_standard_axioms dominatingReal_le_power
assert_standard_axioms exists_cofinal_finset

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_019

-- Source: TopologyByExample.Cardinals.StandardFanOrder
section _Consolidated_020

/-!
# An order of functions associated to the ordinal fan

On non-limit columns of colour false use thresholds locally bounded,
up to finitely many exceptions, by the fixed coherent family. The order
on the thresholds themselves is pointwise. Given countably many thresholds,
find one initial segment in which each repeats a value infinitely often.
The corresponding member of the coherent family escapes all of them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Order

namespace TopologyByExample.Cardinals.Standard

namespace OrdinalFanOrder

open OmegaOne VaughanSpace

/-- Ordinary columns with a tip of colour false. -/
abbrev Column := {a : OmegaOne // ¬ IsSuccLimit a ∧ tipColour a = false}

/-- Exceptions to domination by the coherent function on the given initial segment. -/
def exceptions (g : Column → ℕ) (μ : OmegaOne) : Set Column :=
  {j | j.val < μ ∧ coherentSeq μ j.val < g j}

/-- Pointwise order on the thresholds dominated modulo finite exceptions on each segment. -/
abbrev Poset := {g : Column → ℕ // ∀ μ, (exceptions g μ).Finite}

theorem smallChanges {a b : OmegaOne} (h : b < a) :
    {j : Column | j.val < b ∧ coherentSeq a j.val ≠ coherentSeq b j.val}.Finite :=
  (finite_coherentSeq_ne h).preimage Subtype.val_injective.injOn

/-- The coherent function on one initial segment, extended by zero. -/
def segment (μ : OmegaOne) : Poset := by
  refine ⟨fun j ↦ if j.val < μ then coherentSeq μ j.val else 0, fun b ↦ ?_⟩
  rcases lt_trichotomy μ b with h | rfl | h
  · refine (smallChanges h).subset fun j hj ↦ ?_
    simp only [exceptions, mem_ofPred_eq] at hj
    split at hj
    · exact ⟨by assumption, hj.2.ne⟩
    omega
  · refine (finite_empty).subset fun j hj ↦ ?_
    have h := hj.2
    simp [hj.1] at h
  · refine (smallChanges h).subset fun j hj ↦ ?_
    have he := hj.2
    simp only [hj.1.trans h] at he
    exact ⟨hj.1, he.ne'⟩

private theorem large_column : #ℕ < #Column := by
  rw [mk_nat]
  by_contra! h
  have : Countable Column := mk_le_aleph0_iff.mp h
  obtain ⟨a, ha⟩ := bddAbove_of_countable (countable_range (Subtype.val : Column → OmegaOne))
  obtain ⟨b, hab, hb, hc⟩ := exists_gt_tipColour a false
  exact hab.not_ge (ha (mem_range_self (⟨b, hb, hc⟩ : Column)))

/-- No countable family of thresholds is cofinal. -/
theorem uncountable_cof : ℵ₁ ≤ Order.cof Poset := by
  rw [Order.le_cof_iff]
  intro S hs
  rw [aleph_one_le_iff]
  by_contra! hc
  have : Countable S := mk_le_aleph0_iff.mp hc
  have hex (g : S) : ∃ n : ℕ, ∃ D : Set Column, D.Countable ∧ D.Infinite ∧
      ∀ j ∈ D, g.val.val j = n := by
    obtain ⟨n, hn⟩ := exists_infinite_fiber' g.val.val large_column
    obtain ⟨D, hD, hd, hi⟩ := Set.Infinite.exists_subset_countable_infinite
      (show (g.val.val ⁻¹' {n}).Infinite from fun h ↦ @not_finite _ hn h.to_subtype)
    exact ⟨n, D, hd, hi, fun _ h ↦ hD h⟩
  choose n D hd hi he using hex
  obtain ⟨a, ha⟩ := bddAbove_of_countable ((countable_iUnion hd).image Subtype.val)
  obtain ⟨g, hg, hle⟩ := hs (segment (succ a))
  let f : S := ⟨g, hg⟩
  refine hi f (((finite_coherentSeq_le (succ a) (n f)).preimage
    (Subtype.val_injective (p := fun a ↦ ¬ IsSuccLimit a ∧ tipColour a = false)).injOn).subset ?_)
  intro j hj
  have hj' : j.val < succ a := (ha (mem_image_of_mem _
    (mem_iUnion.mpr ⟨f, hj⟩))).trans_lt (lt_succ a)
  refine ⟨hj', ?_⟩
  have h := hle j
  rw [← he f j hj]
  simpa only [segment, hj', ite_true] using h

theorem cof_bound : Order.cof Poset ≤ 2 ^ (ℵ₁ : Cardinal.{0}) := by
  refine (Order.cof_le_cardinalMk _).trans ((mk_set_le
    {g : Column → ℕ | ∀ μ, (exceptions g μ).Finite}).trans ?_)
  rw [← power_def, mk_nat]
  calc
    (ℵ₀ : Cardinal.{0}) ^ #Column ≤ (2 ^ ℵ₁) ^ #Column :=
      power_le_power_right (aleph0_lt_aleph_one.le.trans (cantor _).le)
    _ ≤ (2 ^ ℵ₁) ^ (ℵ₁ : Cardinal.{0}) :=
      power_le_power_left (power_ne_zero _ two_ne_zero)
        ((mk_le_of_injective (Subtype.val_injective (p := fun a ↦
          ¬ IsSuccLimit a ∧ tipColour a = false))).trans_eq mk_omegaOne)
    _ = 2 ^ (ℵ₁ : Cardinal.{0}) := by rw [← power_mul, mul_eq_self aleph0_lt_aleph_one.le]

end OrdinalFanOrder

/-- The ordinal fan's threshold cofinality, including the bound from the original space. -/
def ordinalFanCof : Cardinal.{0} := max ℵ₁ (Order.cof OrdinalFanOrder.Poset)

theorem ordinalFanCof_eq : ordinalFanCof = Order.cof OrdinalFanOrder.Poset :=
  max_eq_right OrdinalFanOrder.uncountable_cof

theorem aleph_one_le_ordinalFanCof : ℵ₁ ≤ ordinalFanCof := le_max_left _ _

theorem ordinalFanCof_le_power_one : ordinalFanCof ≤ 2 ^ (ℵ₁ : Cardinal.{0}) :=
  ordinalFanCof_eq.trans_le OrdinalFanOrder.cof_bound

assert_standard_axioms ordinalFanCof_eq
assert_standard_axioms ordinalFanCof_le_power_one

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_020
