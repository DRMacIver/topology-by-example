/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Analysis.InnerProductSpace.Continuous
public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Analysis.Normed.Field.Lemmas
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Normed.Group.Uniform
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Normed.MulAction
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Order.Interval.Set.IsoIoo
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.CantorBendixson
public import Mathlib.Topology.Closure
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Topology.DenseEmbedding
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Maps.Basic
import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.Bounded
public import Mathlib.Topology.MetricSpace.Cauchy
import Mathlib.Topology.MetricSpace.Gluing
public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Topology.MetricSpace.Lipschitz
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.Order.DenselyOrdered
public import Mathlib.Topology.Order.IsLocallyClosed
public import Mathlib.Topology.Order.MonotoneContinuity
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.WithTopology
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Theorems.MetricAndDimension.Bundle01`

Consolidated from 26 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BanachCategory
section _Consolidated_001

/-!
# The Banach category theorem and homogeneous second-category spaces

We prove the **Banach category theorem** (Banach 1930): in any topological space, an arbitrary
union of open meagre sets is meagre.

As an immediate consequence, every homogeneous topological space of the second category
(`¬ IsMeagre (Set.univ : Set X)`) is a Baire space (`BaireSpace X`): if `BaireSpace X` failed,
there would exist a nonempty open meagre subset `U`, and by homogeneity the union of all open
meagre subsets is all of `X`, contradicting `¬ IsMeagre Set.univ`.

## References

* S. Banach, *Théorème sur les ensembles de première catégorie*, Fund. Math. **16** (1930),
  395–398.
* J. C. Oxtoby, *Measure and Category*, Theorem 16.1.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

private theorem isNowhereDense_of_subset {X : Type*} [TopologicalSpace X] {A B : Set X}
    (hB : IsNowhereDense B) (hAB : A ⊆ B) : IsNowhereDense A :=
  subset_empty_iff.1 ((interior_mono (closure_mono hAB)).trans (subset_empty_iff.2 hB))

private theorem isMeagre_iff_exists_countable_nowhereDense {X : Type*} [TopologicalSpace X]
    {S : Set X} :
    IsMeagre S ↔ ∃ F : ℕ → Set X, (∀ n, IsNowhereDense (F n)) ∧ S ⊆ ⋃ n, F n := by
  constructor
  · intro hS
    obtain ⟨𝒯, h𝒯nwd, h𝒯cnt, hScov⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hS
    by_cases hne : 𝒯.Nonempty
    · obtain ⟨F, hFrange⟩ := h𝒯cnt.exists_eq_range hne
      refine ⟨F, fun n ↦ h𝒯nwd (F n) (hFrange ▸ mem_range_self n), ?_⟩
      simpa [hFrange, sUnion_range] using hScov
    · rw [not_nonempty_iff_eq_empty] at hne
      refine ⟨fun _ ↦ ∅, fun _ ↦ isNowhereDense_empty, ?_⟩
      simpa [hne] using hScov
  · rintro ⟨F, hF, hS⟩
    exact (isMeagre_iUnion fun n ↦ (hF n).isMeagre).mono hS

/-- **Banach category theorem:** in any topological space, the union of an arbitrary family of
open meagre sets is meagre. -/
theorem isMeagre_sUnion_open {X : Type*} [TopologicalSpace X] (𝒰 : Set (Set X))
    (hOpen : ∀ U ∈ 𝒰, IsOpen U) (hMeagre : ∀ U ∈ 𝒰, IsMeagre U) :
    IsMeagre (⋃₀ 𝒰) := by
  -- Consider pairwise disjoint families `ℱ` of nonempty open sets, each contained in some `U ∈ 𝒰`.
  let P : Set (Set X) → Prop := fun ℱ ↦
    (∀ V ∈ ℱ, IsOpen V ∧ V.Nonempty ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ℱ.PairwiseDisjoint id
  have hchain : ∀ c : Set (Set (Set X)), IsChain (· ⊆ ·) c → (∀ ℱ ∈ c, P ℱ) →
      ∃ ub, P ub ∧ ∀ ℱ ∈ c, ℱ ⊆ ub := by
    intro c hc hP
    refine ⟨⋃₀ c, ⟨fun V ⟨ℱ, hℱc, hVℱ⟩ ↦ (hP ℱ hℱc).1 V hVℱ, ?_⟩,
      fun ℱ hℱc ↦ subset_sUnion_of_mem hℱc⟩
    rintro V₁ ⟨ℱ₁, h1, hV1⟩ V₂ ⟨ℱ₂, h2, hV2⟩ hne
    rcases hc.total h1 h2 with h12 | h21
    · exact (hP ℱ₂ h2).2 (h12 hV1) hV2 hne
    · exact (hP ℱ₁ h1).2 hV1 (h21 hV2) hne
  obtain ⟨ℱ, -, hℱmax⟩ := zorn_subset_nonempty {ℱ | P ℱ}
    (fun c hc hchain_c _ ↦ hchain c hchain_c hc) ∅
    ⟨fun _ h ↦ h.elim, pairwiseDisjoint_empty⟩
  have hℱP : P ℱ := hℱmax.prop
  let G : Set X := ⋃₀ ℱ
  have hG_open : IsOpen G := isOpen_sUnion fun V hV ↦ (hℱP.1 V hV).1
  -- `⋃₀ 𝒰 \ G` is nowhere dense: its interior is empty by maximality of `ℱ`.
  have hrem_nwd : IsNowhereDense (⋃₀ 𝒰 \ G) := by
    rw [IsNowhereDense, eq_empty_iff_forall_notMem]
    intro x hx
    set W : Set X := interior (closure (⋃₀ 𝒰 \ G))
    have hW_open : IsOpen W := isOpen_interior
    have hxW : x ∈ W := hx
    -- `W` meets `⋃₀ 𝒰 \ G`, so `W` meets some `U ∈ 𝒰`.
    have hW_meet : (W ∩ (⋃₀ 𝒰 \ G)).Nonempty := by
      have : x ∈ closure (⋃₀ 𝒰 \ G) := interior_subset hxW
      exact (mem_closure_iff.1 this) W hW_open hxW
    obtain ⟨y, hyW, ⟨U, hU𝒰, hyU⟩, hyG⟩ := hW_meet
    -- Also `W` is disjoint from `G` (since `G` is open and disjoint from `⋃₀ 𝒰 \ G`).
    have hWG : Disjoint W G := by
      refine Set.disjoint_left.2 fun z hzW hzG ↦ ?_
      have hz_cl : z ∈ closure (⋃₀ 𝒰 \ G) := interior_subset hzW
      obtain ⟨w, hwG, _, hw_notG⟩ := (mem_closure_iff.1 hz_cl) G hG_open hzG
      exact hw_notG hwG
    -- Then `V := W ∩ U` is nonempty, open, contained in `U`, and disjoint from every member of `ℱ`.
    let V : Set X := W ∩ U
    have hV_notMem : V ∉ ℱ := fun hVℱ ↦
      Set.disjoint_left.1 hWG hyW (mem_sUnion.2 ⟨V, hVℱ, hyW, hyU⟩)
    have hP_ins : P (insert V ℱ) := by
      refine ⟨fun A hA ↦ ?_, ?_⟩
      · rcases mem_insert_iff.1 hA with rfl | hAℱ
        · exact ⟨hW_open.inter (hOpen U hU𝒰), ⟨y, hyW, hyU⟩, U, hU𝒰, inter_subset_right⟩
        · exact hℱP.1 A hAℱ
      · refine hℱP.2.insert fun A hAℱ _ ↦ ?_
        exact (hWG.mono_left inter_subset_left).mono_right (subset_sUnion_of_mem hAℱ)
    have hEq := hℱmax.eq_of_subset hP_ins (subset_insert V ℱ)
    exact hV_notMem (hEq ▸ mem_insert V ℱ)
  -- For each `V ∈ ℱ`, pick a countable nowhere-dense cover `F V n` of `V`.
  have hcovV : ∀ V : ℱ, ∃ F : ℕ → Set X, (∀ n, IsNowhereDense (F n)) ∧ (V : Set X) ⊆ ⋃ n, F n :=
    fun V ↦ by
      obtain ⟨U, hU𝒰, hVU⟩ := (hℱP.1 V.val V.property).2.2
      obtain ⟨F, hFn, hUcov⟩ := isMeagre_iff_exists_countable_nowhereDense.1 (hMeagre U hU𝒰)
      exact ⟨F, hFn, hVU.trans hUcov⟩
  choose F hFn hVcov using hcovV
  -- For each `n`, `E n := ⋃ V : ℱ, (V.val ∩ F V n)` is nowhere dense.
  let E : ℕ → Set X := fun n ↦ ⋃ V : ℱ, (V.val ∩ F V n)
  have hE_nwd : ∀ n, IsNowhereDense (E n) := by
    intro n
    rw [IsNowhereDense, eq_empty_iff_forall_notMem]
    intro x hx
    set O : Set X := interior (closure (E n))
    have hO_open : IsOpen O := isOpen_interior
    obtain ⟨y, hyO, hyE⟩ := (mem_closure_iff.1 (interior_subset hx)) O hO_open hx
    obtain ⟨V, hyV, _⟩ := mem_iUnion.1 hyE
    have hOV_open : IsOpen (O ∩ V.val) := hO_open.inter (hℱP.1 V.val V.property).1
    have hOV_ne : (O ∩ V.val).Nonempty := ⟨y, hyO, hyV⟩
    -- Since `F V n` is nowhere dense, `(O ∩ V.val) \ closure (F V n)` is nonempty and open.
    have hnot_sub : ¬ (O ∩ V.val ⊆ closure (F V n)) := fun hsub ↦ by
      have hsub' : O ∩ V.val ⊆ interior (closure (F V n)) := interior_maximal hsub hOV_open
      rw [hFn V n] at hsub'
      exact hsub' ⟨hyO, hyV⟩
    obtain ⟨z, ⟨hzO, hzV⟩, hz_notcl⟩ := Set.not_subset.1 hnot_sub
    let O' : Set X := (O ∩ V.val) \ closure (F V n)
    have hO'_open : IsOpen O' := hOV_open.sdiff isClosed_closure
    have hzO' : z ∈ O' := ⟨⟨hzO, hzV⟩, hz_notcl⟩
    -- Yet `z ∈ O ⊆ closure (E n)`, so `O'` must meet `E n` at some `w ∈ W.val ∩ F W n`.
    obtain ⟨w, ⟨⟨_, hwV⟩, hw_notF⟩, hwE⟩ :=
      (mem_closure_iff.1 (interior_subset hzO)) O' hO'_open hzO'
    obtain ⟨W, hwW, hwFW⟩ := mem_iUnion.1 hwE
    have hVW : V = W := by
      by_contra hne
      have hne' : V.val ≠ W.val := fun h ↦ hne (Subtype.ext h)
      exact Set.disjoint_left.1 (hℱP.2 V.property W.property hne') hwV hwW
    subst hVW
    exact hw_notF (subset_closure hwFW)
  -- Finally, `⋃₀ 𝒰 ⊆ (⋃₀ 𝒰 \ G) ∪ ⋃ n, E n`, which is a countable union of nowhere-dense sets.
  rw [isMeagre_iff_exists_countable_nowhereDense]
  refine ⟨fun k ↦ match k with | 0 => ⋃₀ 𝒰 \ G | n + 1 => E n, ?_, ?_⟩
  · rintro (_ | n)
    · exact hrem_nwd
    · exact hE_nwd n
  · intro x hx
    by_cases hxG : x ∈ G
    · obtain ⟨V, hVℱ, hxV⟩ := mem_sUnion.1 hxG
      obtain ⟨n, hxn⟩ := mem_iUnion.1 (hVcov ⟨V, hVℱ⟩ hxV)
      exact mem_iUnion.2 ⟨n + 1, mem_iUnion.2 ⟨⟨V, hVℱ⟩, hxV, hxn⟩⟩
    · exact mem_iUnion.2 ⟨0, hx, hxG⟩

/-- Every homogeneous topological space of the second category (`¬ IsMeagre Set.univ`) is a
Baire space. -/
theorem homogeneous_not_isMeagre_univ_baireSpace {X : Type*} [TopologicalSpace X]
    [hHom : HomogeneousSpace X] (hSec : ¬ IsMeagre (univ : Set X)) : BaireSpace X := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  by_contra hnot_dense
  rw [dense_iff_inter_open] at hnot_dense
  push Not at hnot_dense
  obtain ⟨U, hU_open, hU_ne, hU_disj⟩ := hnot_dense
  have hU_meagre : IsMeagre U := by
    rw [isMeagre_iff_exists_countable_nowhereDense]
    refine ⟨fun n ↦ (f n)ᶜ, fun n ↦ ?_, fun x hxU ↦ ?_⟩
    · rw [IsNowhereDense, (hfo n).isClosed_compl.closure_eq, interior_compl, (hfd n).closure_eq,
        compl_univ]
    · by_contra hnot
      simp only [mem_iUnion, mem_compl_iff, not_exists, not_not] at hnot
      have hmem : x ∈ U ∩ ⋂ n, f n := ⟨hxU, mem_iInter.2 hnot⟩
      rw [hU_disj] at hmem
      exact hmem
  -- By the Banach category theorem, the union `M` of all open meagre sets is meagre.
  let 𝒰 : Set (Set X) := {W : Set X | IsOpen W ∧ IsMeagre W}
  have hM_meagre : IsMeagre (⋃₀ 𝒰) :=
    isMeagre_sUnion_open 𝒰 (fun _ h ↦ h.1) (fun _ h ↦ h.2)
  -- By homogeneity, `⋃₀ 𝒰 = univ`.
  have hM_univ : ⋃₀ 𝒰 = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, hxU⟩ := hU_ne
    obtain ⟨h, hhx⟩ := hHom.out x y
    have hImg_open : IsOpen (h '' U) := h.isOpenMap U hU_open
    have hImg_meagre : IsMeagre (h '' U) := by
      rw [isMeagre_iff_exists_countable_nowhereDense] at hU_meagre ⊢
      obtain ⟨F, hFn, hUcov⟩ := hU_meagre
      refine ⟨fun n ↦ h '' F n, fun n ↦ ?_, ?_⟩
      · rw [IsNowhereDense, ← h.image_closure, ← h.image_interior, hFn n, image_empty]
      · rw [← image_iUnion]
        exact image_mono hUcov
    exact mem_sUnion.2 ⟨h '' U, ⟨hImg_open, hImg_meagre⟩, hhx ▸ mem_image_of_mem h hxU⟩
  rw [hM_univ] at hM_meagre
  exact hSec hM_meagre

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BoundedMetrics
section _Consolidated_002

/-!
# Two bounded metrics inducing the original topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.BoundedMetrics

/-- Compress a nonnegative distance into the half-open unit interval. -/
def fraction (r : ℝ) : ℝ := r / (1 + r)

/-- Fractional compression preserves strict comparisons of nonnegative numbers. -/
theorem fraction_lt_fraction {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    fraction a < fraction b ↔ a < b := by
  rw [fraction, fraction, div_lt_div_iff₀ (by positivity) (by positivity)]
  constructor <;> intro h <;> nlinarith

/-- Fractional compression is monotone on nonnegative numbers. -/
theorem fraction_le_fraction {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a ≤ b) :
    fraction a ≤ fraction b := by
  rw [fraction, fraction, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith

/-- Fractional compression never increases a nonnegative number. -/
theorem fraction_le {a : ℝ} (ha : 0 ≤ a) : fraction a ≤ a :=
  div_le_self ha (by linarith)

/-- A positive input has positive fractional compression. -/
theorem fraction_pos {a : ℝ} (ha : 0 < a) : 0 < fraction a := by
  exact div_pos ha (by linarith)

/-- Every compressed nonnegative number is strictly less than one. -/
theorem fraction_lt_one {a : ℝ} (ha : 0 ≤ a) : fraction a < 1 := by
  rw [fraction, div_lt_one (by positivity)]
  linarith

/-- Fractional compression is subadditive on nonnegative inputs. -/
theorem fraction_add_le {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    fraction (a + b) ≤ fraction a + fraction b := by
  unfold fraction
  rw [add_div]
  apply add_le_add
  · exact div_le_div_of_nonneg_left ha (by positivity) (by linarith)
  · exact div_le_div_of_nonneg_left hb (by positivity) (by linarith)

variable {X : Type*} [MetricSpace X]

/-- The fractionally compressed distance. -/
def fractionDist (x y : X) : ℝ := fraction (dist x y)

/-- The distance truncated at one. -/
def cappedDist (x y : X) : ℝ := min (dist x y) 1

/-- The compressed distance satisfies the triangle inequality. -/
theorem fractionDist_triangle (x y z : X) :
    fractionDist x z ≤ fractionDist x y + fractionDist y z :=
  (fraction_le_fraction dist_nonneg (add_nonneg dist_nonneg dist_nonneg)
    (dist_triangle x y z)).trans (fraction_add_le dist_nonneg dist_nonneg)

/-- The truncated distance satisfies the triangle inequality. -/
theorem cappedDist_triangle (x y z : X) :
    cappedDist x z ≤ cappedDist x y + cappedDist y z := by
  unfold cappedDist
  have htri := dist_triangle x y z
  have hxy : 0 ≤ dist x y := dist_nonneg
  have hyz : 0 ≤ dist y z := dist_nonneg
  by_cases hx : 1 ≤ dist x y
  · rw [min_eq_right hx]
    exact (min_le_right _ _).trans (le_add_of_nonneg_right (le_min hyz zero_le_one))
  by_cases hy : 1 ≤ dist y z
  · rw [min_eq_right hy]
    exact (min_le_right _ _).trans (le_add_of_nonneg_left (le_min hxy zero_le_one))
  rw [min_eq_left (le_of_not_ge hx), min_eq_left (le_of_not_ge hy)]
  exact (min_le_left _ _).trans htri

/-- The compressed balls give exactly the original open sets. -/
theorem fractionDist_open_iff (s : Set X) :
    IsOpen s ↔ ∀ x ∈ s, ∃ ε > 0, ∀ y, fractionDist x y < ε → y ∈ s := by
  rw [Metric.isOpen_iff]
  constructor
  · intro h x hx
    obtain ⟨ε, hε, hsub⟩ := h x hx
    refine ⟨fraction ε, fraction_pos hε, fun y hy ↦ hsub ?_⟩
    have hd := (fraction_lt_fraction dist_nonneg hε.le).mp hy
    simpa only [Metric.mem_ball, dist_comm] using hd
  · intro h x hx
    obtain ⟨ε, hε, hsub⟩ := h x hx
    refine ⟨ε, hε, fun y hy ↦ hsub y ?_⟩
    exact (fraction_le dist_nonneg).trans_lt (by simpa only [Metric.mem_ball, dist_comm] using hy)

/-- The truncated balls give exactly the original open sets. -/
theorem cappedDist_open_iff (s : Set X) :
    IsOpen s ↔ ∀ x ∈ s, ∃ ε > 0, ∀ y, cappedDist x y < ε → y ∈ s := by
  rw [Metric.isOpen_iff]
  constructor
  · intro h x hx
    obtain ⟨ε, hε, hsub⟩ := h x hx
    refine ⟨min ε 1, lt_min hε zero_lt_one, fun y hy ↦ hsub ?_⟩
    have hd : dist x y < ε := by
      by_contra hn
      have hle : min ε 1 ≤ min (dist x y) 1 := min_le_min (le_of_not_gt hn) le_rfl
      exact not_lt_of_ge hle hy
    simpa only [Metric.mem_ball, dist_comm] using hd
  · intro h x hx
    obtain ⟨ε, hε, hsub⟩ := h x hx
    refine ⟨ε, hε, fun y hy ↦ hsub y ?_⟩
    exact (min_le_left _ _).trans_lt (by simpa only [Metric.mem_ball, dist_comm] using hy)

/-- The actual metric with distance `d / (1 + d)`, compatible with the original topology. -/
@[instance_reducible]
def fractionMetric (X : Type*) [MetricSpace X] : MetricSpace X :=
  MetricSpace.ofDistTopology fractionDist (by intro x; simp [fractionDist, fraction])
    (by intro x y; simp [fractionDist, dist_comm]) fractionDist_triangle fractionDist_open_iff
    (by
      intro x y h
      apply eq_of_dist_eq_zero
      have hden : 1 + dist x y ≠ 0 := by positivity
      simpa [fractionDist, fraction, hden] using h)

/-- The actual metric with distance `min(d,1)`, compatible with the original topology. -/
@[instance_reducible]
def cappedMetric (X : Type*) [MetricSpace X] : MetricSpace X :=
  MetricSpace.ofDistTopology cappedDist (by intro x; simp [cappedDist])
    (by intro x y; simp [cappedDist, dist_comm]) cappedDist_triangle cappedDist_open_iff
    (by
      intro x y h
      apply eq_of_dist_eq_zero
      have hle : min (dist x y) 1 ≤ 0 := le_of_eq h
      rcases min_le_iff.mp hle with hd | hd
      · exact le_antisymm hd dist_nonneg
      · norm_num at hd)

/-- Fractional compression preserves the topological structure. -/
theorem fractionMetric_topology (X : Type*) [MetricSpace X] :
    (fractionMetric X).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace X) := rfl

/-- Truncation at one preserves the topological structure. -/
theorem cappedMetric_topology (X : Type*) [MetricSpace X] :
    (cappedMetric X).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace X) := rfl

/-- The identity identifies the compressed metric topology with the original topology. -/
def fractionHomeomorph (X : Type*) [MetricSpace X] :
    @Homeomorph X X (fractionMetric X).toUniformSpace.toTopologicalSpace inferInstance :=
  Homeomorph.refl X

/-- The identity identifies the truncated metric topology with the original topology. -/
def cappedHomeomorph (X : Type*) [MetricSpace X] :
    @Homeomorph X X (cappedMetric X).toUniformSpace.toTopologicalSpace inferInstance :=
  Homeomorph.refl X

/-- The first construction has exactly the advertised distance formula. -/
theorem fractionMetric_dist (x y : X) :
    (fractionMetric X).dist x y = dist x y / (1 + dist x y) := rfl

/-- The second construction has exactly the advertised distance formula. -/
theorem cappedMetric_dist (x y : X) :
    (cappedMetric X).dist x y = min (dist x y) 1 := rfl

/-- All distances in the fractionally compressed metric are less than one. -/
theorem fractionMetric_dist_lt_one (x y : X) : (fractionMetric X).dist x y < 1 :=
  fraction_lt_one dist_nonneg

/-- All distances in the truncated metric are at most one. -/
theorem cappedMetric_dist_le_one (x y : X) : (cappedMetric X).dist x y ≤ 1 :=
  min_le_right _ _

/-- The fractional homeomorphism is the identity on points. -/
theorem fractionHomeomorph_apply (x : X) : fractionHomeomorph X x = x := rfl

/-- The truncated homeomorphism is the identity on points. -/
theorem cappedHomeomorph_apply (x : X) : cappedHomeomorph X x = x := rfl

/-- The fractional metric has the stated formula, unit bound, and original topology. -/
theorem fractionMetric_spec (X : Type*) [MetricSpace X] :
    (∀ x y : X, (fractionMetric X).dist x y = dist x y / (1 + dist x y) ∧
      (fractionMetric X).dist x y < 1) ∧
    (fractionMetric X).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace X) :=
  ⟨fun x y ↦ ⟨fractionMetric_dist x y, fractionMetric_dist_lt_one x y⟩, rfl⟩

/-- The truncated metric has the stated formula, unit bound, and original topology. -/
theorem cappedMetric_spec (X : Type*) [MetricSpace X] :
    (∀ x y : X, (cappedMetric X).dist x y = min (dist x y) 1 ∧
      (cappedMetric X).dist x y ≤ 1) ∧
    (cappedMetric X).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace X) :=
  ⟨fun x y ↦ ⟨cappedMetric_dist x y, cappedMetric_dist_le_one x y⟩, rfl⟩

end TopologyByExample.BoundedMetrics

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.BoundedMetricExamples
section _Consolidated_003

/-!
# Total boundedness and balls for bounded metrics

The compressed real metric need not be totally bounded. For the capped metric,
the closure of a unit open ball need not be the corresponding closed ball.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Metric
namespace TopologyByExample.BoundedMetrics

/-- The bounded fractional metric on the real line is not totally bounded. -/
theorem real_fraction_not_totallyBounded :
    ¬ @TotallyBounded ℝ (fractionMetric ℝ).toUniformSpace univ := by
  intro h
  obtain ⟨t, ht, hcover⟩ :=
    (@Metric.totallyBounded_iff ℝ (fractionMetric ℝ).toPseudoMetricSpace univ).mp h
      (1 / 2) (by norm_num)
  obtain ⟨M, hM⟩ := ht.bddAbove
  obtain ⟨y, hy, hball⟩ := mem_iUnion₂.mp (hcover (mem_univ (M + 2)))
  change fraction (dist (M + 2) y) < 1 / 2 at hball
  have hsmall : dist (M + 2) y < 1 :=
    (fraction_lt_fraction dist_nonneg zero_le_one).mp (by
      norm_num [fraction] at hball ⊢
      exact hball)
  rw [Real.dist_eq] at hsmall
  have habs := (abs_lt.mp hsmall).2
  have hle := hM hy
  linarith

/-- The capped unit open ball about zero is the usual open interval. -/
theorem real_capped_unit_ball :
    @Metric.ball ℝ (cappedMetric ℝ).toPseudoMetricSpace 0 1 = Ioo (-1) 1 := by
  ext x
  change min (dist x 0) 1 < 1 ↔ -1 < x ∧ x < 1
  simp [min_lt_iff, abs_lt]

/-- Its closure, in the same topology, is the usual closed interval. -/
theorem real_closure_capped_unit_ball :
    closure (@Metric.ball ℝ (cappedMetric ℝ).toPseudoMetricSpace 0 1) = Icc (-1) 1 := by
  rw [real_capped_unit_ball, closure_Ioo (by norm_num : (-1 : ℝ) ≠ 1)]

/-- The corresponding capped closed ball contains every real number. -/
theorem real_capped_unit_closedBall :
    @Metric.closedBall ℝ (cappedMetric ℝ).toPseudoMetricSpace 0 1 = univ := by
  ext x
  change min (dist x 0) 1 ≤ 1 ↔ True
  exact iff_true_intro (min_le_right _ _)

/-- The open-ball closure is strictly smaller than the closed ball. -/
theorem real_capped_ball_closure_ne_closedBall :
    closure (@Metric.ball ℝ (cappedMetric ℝ).toPseudoMetricSpace 0 1) ≠
      @Metric.closedBall ℝ (cappedMetric ℝ).toPseudoMetricSpace 0 1 := by
  rw [real_closure_capped_unit_ball, real_capped_unit_closedBall]
  intro h
  have hx : (2 : ℝ) ∈ Icc (-1) 1 := h.symm ▸ mem_univ 2
  norm_num at hx

section Iteration
variable (X : Type*) [MetricSpace X]

/-- Repeated fractional compression, starting at the original metric. -/
@[instance_reducible]
def iteratedMetric : ℕ → MetricSpace X
  | 0 => inferInstance
  | n + 1 => @fractionMetric X (iteratedMetric n)

/-- Every iteration preserves the original topology. -/
theorem iteratedMetric_topology (n : ℕ) :
    (iteratedMetric X n).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace X) := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih

/-- Every positive iterate is bounded by one. -/
theorem iteratedMetric_dist_lt_one (n : ℕ) (x y : X) :
    (iteratedMetric X (n + 1)).dist x y < 1 :=
  @fractionMetric_dist_lt_one X (iteratedMetric X n) x y

/-- The exact distance after `n` fractional compressions. -/
theorem iteratedMetric_dist (n : ℕ) (x y : X) :
    (iteratedMetric X n).dist x y = dist x y / (1 + (n : ℝ) * dist x y) := by
  induction n with
  | zero => simp
  | succ n ih =>
    change fraction ((iteratedMetric X n).dist x y) = _
    rw [ih]
    unfold fraction
    push_cast
    have h : 0 < 1 + (n : ℝ) * dist x y := by positivity
    have h' : 0 < 1 + ((n : ℝ) + 1) * dist x y := by positivity
    field_simp
    ring

end Iteration
end TopologyByExample.BoundedMetrics

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ClosedSetMetricCollapse
section _Consolidated_004

/-!+# Metric identification of a closed set

The shortcut distance identifies a nonempty closed subset of a metric space
to one point. The resulting metric space is complete when the original space
is complete, and its puncture is homeomorphic to the original complement.
The identification is continuous; no quotient-topology assertion is made.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter TopologicalSpace

namespace TopologyByExample.ClosedSetMetricCollapse

universe u

variable {X : Type u} [MetricSpace X] (S : Set X)

/-- The shortcut distance before identifying the collapsed set. -/
def shortcut (x y : X) : ℝ := min (dist x y) (infDist x S + infDist y S)

/-- The shortcut formula satisfies the triangle inequality. -/
theorem shortcut_triangle (x y z : X) :
    shortcut S x z ≤ shortcut S x y + shortcut S y z := by
  have hxy := infDist_le_infDist_add_dist (x := x) (y := y) (s := S)
  have hzy := infDist_le_infDist_add_dist (x := z) (y := y) (s := S)
  have hy : 0 ≤ infDist y S := infDist_nonneg
  have htri := dist_triangle x y z
  have ha : shortcut S x z ≤ dist x z := min_le_left _ _
  have hb : shortcut S x z ≤ infDist x S + infDist z S := min_le_right _ _
  simp only [dist_comm z y] at hzy
  change shortcut S x z ≤ _
  simp only [shortcut, min_add, add_min]
  exact le_min
    (le_min (ha.trans htri) (hb.trans (by linarith)))
    (le_min (hb.trans (by linarith)) (hb.trans (by linarith)))

/-- The pseudometric whose zero-distance classes identify the closed set. -/
@[instance_reducible]
def premetric : PseudoMetricSpace X where
  dist := shortcut S
  dist_self x := by simp [shortcut, infDist_nonneg]
  dist_comm x y := by simp [shortcut, dist_comm, add_comm]
  dist_triangle := shortcut_triangle S

/-- The metric space obtained by identifying the zero-distance classes. -/
def Space : Type u := @SeparationQuotient X (premetric S).toUniformSpace.toTopologicalSpace

instance : MetricSpace (Space S) := @SeparationQuotient.instMetricSpace X (premetric S)

/-- The continuous identification map. -/
def mk (x : X) : Space S := Quotient.mk'' x

/-- The quotient metric has the explicit shortcut formula. -/
theorem dist_mk (x y : X) :
    dist (mk S x) (mk S y) = min (dist x y) (infDist x S + infDist y S) := rfl

/-- Every point has a representative in the original metric space. -/
theorem surjective_mk : Function.Surjective (mk S) := by
  intro z
  induction z using Quotient.inductionOn with
  | h x => exact ⟨x, rfl⟩

/-- Identification cannot increase distances. -/
theorem lipschitz_mk : LipschitzWith 1 (mk S) :=
  LipschitzWith.of_dist_le_mul fun x y ↦ by simp [dist_mk]

/-- The identification map is continuous for the shortcut metric. -/
theorem continuous_mk : Continuous (mk S) := (lipschitz_mk S).continuous

/-- The point representing the nonempty collapsed set. -/
def apex (hS : S.Nonempty) : Space S := mk S hS.choose

/-- Distance to the apex is distance to the collapsed set. -/
theorem dist_apex (hS : S.Nonempty) (x : X) :
    dist (mk S x) (apex S hS) = infDist x S := by
  rw [apex, dist_mk, infDist_zero_of_mem hS.choose_spec, add_zero,
    min_eq_right (infDist_le_dist_of_mem hS.choose_spec)]

/-- A representative maps to the apex exactly when it belongs to the closed set. -/
theorem mk_eq_apex_iff (hSc : IsClosed S) (hS : S.Nonempty) (x : X) :
    mk S x = apex S hS ↔ x ∈ S := by
  rw [← dist_eq_zero, dist_apex, hSc.mem_iff_infDist_zero hS]

/-- Away from the collapsed set the identification map is injective. -/
theorem mk_injective_on_compl (hSc : IsClosed S) (hS : S.Nonempty) :
    InjOn (mk S) Sᶜ := by
  intro x hx y hy hxy
  have h0 : min (dist x y) (infDist x S + infDist y S) = 0 := by
    rw [← dist_mk, hxy, dist_self]
  have hxpos := (hSc.notMem_iff_infDist_pos hS).mp hx
  have hypos := (hSc.notMem_iff_infDist_pos hS).mp hy
  have hd : dist x y = 0 := by
    by_contra hn
    have hdpos := lt_of_le_of_ne dist_nonneg (Ne.symm hn)
    have : 0 < min (dist x y) (infDist x S + infDist y S) :=
      lt_min hdpos (add_pos hxpos hypos)
    linarith
  exact dist_eq_zero.mp hd

/-- A sufficiently short shortcut distance away from the apex is an original distance. -/
theorem dist_lt_of_mk_dist_lt {x y : X} {ε : ℝ}
    (h : dist (mk S x) (mk S y) < min ε (infDist x S)) : dist x y < ε := by
  rw [dist_mk, min_lt_iff] at h
  rcases h with h | h
  · exact h.trans_le (min_le_left _ _)
  · have h' := h.trans_le (min_le_right _ _)
    have : 0 ≤ infDist y S := infDist_nonneg
    linarith

instance [SeparableSpace X] : SeparableSpace (Space S) :=
  (surjective_mk S).denseRange.separableSpace (continuous_mk S)

/-- Completeness is preserved by metric identification of a nonempty set. -/
theorem completeSpace [CompleteSpace X] (hS : S.Nonempty) : CompleteSpace (Space S) := by
  apply Metric.complete_of_cauchySeq_tendsto
  intro u hu
  let a := apex S hS
  have hrc : CauchySeq (fun n ↦ dist (u n) a) := by
    apply Metric.cauchySeq_iff.mpr
    intro ε hε
    obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu ε hε
    exact ⟨N, fun m hm n hn ↦ (dist_dist_dist_le_left _ _ _).trans_lt (hN m hm n hn)⟩
  obtain ⟨r, hr⟩ := cauchySeq_tendsto_of_complete hrc
  have hr0 : 0 ≤ r := le_of_tendsto_of_tendsto tendsto_const_nhds hr
    (Eventually.of_forall fun _ ↦ dist_nonneg)
  by_cases hz : r = 0
  · refine ⟨a, Metric.tendsto_nhds.mpr fun ε hε ↦ ?_⟩
    subst r
    exact hr.eventually (gt_mem_nhds hε)
  have hrpos : 0 < r := lt_of_le_of_ne hr0 (Ne.symm hz)
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hr.eventually (lt_mem_nhds (show r / 2 < r by linarith)))
  choose v hv using fun n ↦ surjective_mk S (u n)
  have hvc : CauchySeq v := by
    apply Metric.cauchySeq_iff.mpr
    intro ε hε
    obtain ⟨M, hM⟩ := Metric.cauchySeq_iff.mp hu (min ε (r / 2))
      (lt_min hε (half_pos hrpos))
    refine ⟨max N M, fun m hm n hn ↦ ?_⟩
    apply dist_lt_of_mk_dist_lt S
    have hmheight : r / 2 < infDist (v m) S := by
      simpa only [Function.comp_apply, ← hv m, a, dist_apex] using
        hN m (le_trans (le_max_left _ _) hm)
    have hmn := hM m (le_trans (le_max_right _ _) hm) n
      (le_trans (le_max_right _ _) hn)
    rw [hv m, hv n]
    exact hmn.trans_le (min_le_min le_rfl hmheight.le)
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hvc
  refine ⟨mk S x, ?_⟩
  have he : mk S ∘ v = u := funext hv
  rw [← he]
  exact ((continuous_mk S).tendsto x).comp hx

/-- The metric identification of a nonempty set in a complete separable space is Polish. -/
theorem polishSpace [CompleteSpace X] [SeparableSpace X] (hS : S.Nonempty) :
    PolishSpace (Space S) := by
  let : CompleteSpace (Space S) := completeSpace S hS
  infer_instance

/-- The identification restricted away from the apex is a homeomorphism. -/
def punctureHomeomorph (hSc : IsClosed S) (hS : S.Nonempty) :
    (Sᶜ : Set X) ≃ₜ {z : Space S // z ≠ apex S hS} := by
  let f : (Sᶜ : Set X) → {z : Space S // z ≠ apex S hS} := fun x ↦
    ⟨mk S x.val, fun h ↦ x.property ((mk_eq_apex_iff S hSc hS x.val).mp h)⟩
  have hf : Function.Bijective f := by
    refine ⟨fun x y h ↦ Subtype.ext (mk_injective_on_compl S hSc hS
      x.property y.property (congrArg Subtype.val h)), ?_⟩
    intro z
    obtain ⟨x, hx⟩ := surjective_mk S z.val
    have hxS : x ∈ Sᶜ := fun hxS ↦ z.property
      (hx.symm.trans ((mk_eq_apex_iff S hSc hS x).mpr hxS))
    exact ⟨⟨x, hxS⟩, Subtype.ext hx⟩
  let e := Equiv.ofBijective f hf
  refine ⟨e, ?_, ?_⟩
  · exact ((continuous_mk S).comp continuous_subtypeVal).subtype_mk _
  · apply Metric.continuous_iff.mpr
    intro b ε hε
    have hbpos : 0 < infDist (e.symm b).val S :=
      (hSc.notMem_iff_infDist_pos hS).mp (e.symm b).property
    refine ⟨min ε (infDist (e.symm b).val S), lt_min hε hbpos, fun a hab ↦ ?_⟩
    have ha : mk S (e.symm a).val = a.val := congrArg Subtype.val (e.apply_symm_apply a)
    have hb : mk S (e.symm b).val = b.val := congrArg Subtype.val (e.apply_symm_apply b)
    have hdist : dist (mk S (e.symm b).val) (mk S (e.symm a).val) <
        min ε (infDist (e.symm b).val S) := by
      simpa only [ha, hb, dist_comm b.val a.val, Subtype.dist_eq] using hab
    change dist (e.symm a).val (e.symm b).val < ε
    simpa only [dist_comm (e.symm b).val (e.symm a).val] using dist_lt_of_mk_dist_lt S hdist

/-- On the complement, the homeomorphism is the original identification map. -/
@[simp]
theorem punctureHomeomorph_apply (hSc : IsClosed S) (hS : S.Nonempty) (x : (Sᶜ : Set X)) :
    (punctureHomeomorph S hSc hS x).val = mk S x.val := rfl

/-- Collapsing a clopen transversal gives a preconnected metric space. -/
theorem preconnectedSpace_of_transversal (hSc : IsClosed S) (hS : S.Nonempty)
    (htrans : ∀ U : Set X, IsClopen U → U.Nonempty → (U ∩ S).Nonempty) :
    PreconnectedSpace (Space S) := by
  have hit (U : Set (Space S)) (hU : IsClopen U) (hne : U.Nonempty) : apex S hS ∈ U := by
    obtain ⟨z, hz⟩ := hne
    obtain ⟨x, hx⟩ := surjective_mk S z
    obtain ⟨y, hyU, hyS⟩ := htrans (mk S ⁻¹' U) (hU.preimage (continuous_mk S))
      ⟨x, by simpa only [mem_preimage, hx] using hz⟩
    change mk S y ∈ U at hyU
    rwa [(mk_eq_apex_iff S hSc hS y).mpr hyS] at hyU
  apply preconnectedSpace_iff_clopen.mpr
  intro U hU
  by_cases he : U = ∅
  · exact Or.inl he
  · right
    apply Set.eq_univ_of_forall
    intro x
    by_contra hx
    exact hit Uᶜ hU.compl ⟨x, hx⟩ (hit U hU (Set.ne_empty_iff_nonempty.mp he))

/-- A clopen transversal in a totally disconnected space becomes a dispersion point. -/
theorem hasDispersionPoint_of_transversal [TotallyDisconnectedSpace X]
    (hSc : IsClosed S) (hS : S.Nonempty)
    (htrans : ∀ U : Set X, IsClopen U → U.Nonempty → (U ∩ S).Nonempty) :
    HasDispersionPoint (Space S) := by
  let : PreconnectedSpace (Space S) := preconnectedSpace_of_transversal S hSc hS htrans
  refine ⟨⟨apex S hS, ?_⟩⟩
  let e := punctureHomeomorph S hSc hS
  have htd : IsTotallyDisconnected (univ : Set {z : Space S // z ≠ apex S hS}) :=
    isTotallyDisconnected_of_image e.symm.continuous.continuousOn e.symm.injective
      (isTotallyDisconnected_of_totallyDisconnectedSpace _)
  have hset : ({apex S hS}ᶜ : Set (Space S)) = {z | z ≠ apex S hS} := by ext; simp
  rw [hset]
  exact totallyDisconnectedSpace_subtype_iff.mp ⟨htd⟩

end TopologyByExample.ClosedSetMetricCollapse

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CompressedRealMetric
section _Consolidated_005

/-!
# The bounded incomplete metric on the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.CompressedRealMetric

/-- The real line identified with the bounded open interval by fractional compression. -/
def intervalHomeomorph : ℝ ≃ₜ Ioo (-1 : ℝ) 1 := (orderIsoIooNegOneOne ℝ).toHomeomorph

/-- The compression map into the real line. -/
def compress (x : ℝ) : ℝ := (intervalHomeomorph x).val

/-- The precise formula of the compression map. -/
theorem compress_eq (x : ℝ) : compress x = x / (1 + |x|) := by
  unfold compress intervalHomeomorph orderIsoIooNegOneOne
  rfl

/-- Compression is a topological embedding. -/
theorem isEmbedding_compress : IsEmbedding compress :=
  IsEmbedding.subtypeVal.comp intervalHomeomorph.isEmbedding

/-- Compression is injective. -/
theorem compress_injective : Function.Injective compress := isEmbedding_compress.injective

/-- The image of compression is exactly the open unit interval. -/
theorem range_compress : range compress = Ioo (-1 : ℝ) 1 := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    exact (intervalHomeomorph y).property
  · intro hx
    obtain ⟨y, hy⟩ := intervalHomeomorph.surjective ⟨x, hx⟩
    exact ⟨y, congrArg Subtype.val hy⟩

/-- Pull back the ordinary distance along compression, retaining the usual real topology. -/
@[instance_reducible]
def metric : MetricSpace ℝ :=
  (MetricSpace.induced compress compress_injective inferInstance).replaceTopology
    isEmbedding_compress.isInducing.eq_induced

/-- The metric has the exact distance formula from the bounded-real construction. -/
theorem metric_dist (x y : ℝ) :
    metric.dist x y = |x / (1 + |x|) - y / (1 + |y|)| := by
  change dist (compress x) (compress y) = _
  rw [Real.dist_eq, compress_eq, compress_eq]

/-- This new metric induces the usual topology on the real line. -/
theorem metric_topology : metric.toUniformSpace.toTopologicalSpace =
    (inferInstance : TopologicalSpace ℝ) := rfl

/-- The identity is a homeomorphism from the compressed metric to the usual real line. -/
def identityHomeomorph :
    @Homeomorph ℝ ℝ metric.toUniformSpace.toTopologicalSpace inferInstance := Homeomorph.refl ℝ

/-- Compression is an isometry for the new metric. -/
theorem isometry_compress :
    @Isometry ℝ ℝ metric.toPseudoMetricSpace.toPseudoEMetricSpace
      inferInstance compress := by
  apply (@isometry_iff_dist_eq ℝ ℝ metric.toPseudoMetricSpace inferInstance compress).mpr
  intro x y
  rfl

/-- The compressed real metric is incomplete. -/
theorem not_completeSpace : ¬ @CompleteSpace ℝ metric.toUniformSpace := by
  intro h
  have hc : IsClosed (range compress) :=
    (@Isometry.isClosedEmbedding ℝ ℝ (letI := metric; inferInstance) h
      inferInstance compress isometry_compress).isClosed_range
  rw [range_compress, isClosed_Ioo_iff] at hc
  norm_num at hc

/-- Exact formula, topology identification, and incompleteness of the compressed metric. -/
theorem metric_spec :
    (∀ x y : ℝ, metric.dist x y = |x / (1 + |x|) - y / (1 + |y|)|) ∧
    metric.toUniformSpace.toTopologicalSpace = (inferInstance : TopologicalSpace ℝ) ∧
    ¬ @CompleteSpace ℝ metric.toUniformSpace :=
  ⟨metric_dist, metric_topology, not_completeSpace⟩

end TopologyByExample.CompressedRealMetric

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CompressedMetricExamples
section _Consolidated_006

/-!
# Further exact illustrations for the compressed real metric

Compression is nonexpansive, and the natural-number enumeration is Cauchy
without a cluster point in the compressed metric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.CompressedRealMetric

/-- Fractional compression decreases distances between nonnegative numbers. -/
theorem nonnegative_fraction_dist {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    |x / (1 + x) - y / (1 + y)| ≤ |x - y| := by
  have hd : 0 < (1 + x) * (1 + y) := by positivity
  have he : x / (1 + x) - y / (1 + y) = (x - y) / ((1 + x) * (1 + y)) := by
    field_simp
    ring
  rw [he, abs_div, abs_of_pos hd]
  apply (div_le_iff₀ hd).mpr
  exact le_mul_of_one_le_right (abs_nonneg _) (by nlinarith)

/-- Compression decreases distances across zero. -/
theorem opposite_sign_compress_dist {x y : ℝ} (hx : 0 ≤ x) (hy : y ≤ 0) :
    |compress x - compress y| ≤ |x - y| := by
  have hxp : 0 ≤ x / (1 + x) := by positivity
  have hyp : y / (1 + -y) ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg hy (by linarith)
  have hxb : x / (1 + x) ≤ x := div_le_self hx (by linarith)
  have hyb : -y / (1 + -y) ≤ -y := div_le_self (by linarith) (by linarith)
  rw [compress_eq, compress_eq, abs_of_nonneg hx, abs_of_nonpos hy,
    abs_of_nonneg (by linarith : 0 ≤ x / (1 + x) - y / (1 + -y)),
    abs_of_nonneg (by linarith : 0 ≤ x - y)]
  rw [neg_div] at hyb
  linarith

/-- The new distance never exceeds ordinary real distance. -/
theorem metric_dist_le (x y : ℝ) : metric.dist x y ≤ dist x y := by
  change |compress x - compress y| ≤ |x - y|
  by_cases hx : 0 ≤ x
  · by_cases hy : 0 ≤ y
    · simpa only [compress_eq, abs_of_nonneg hx, abs_of_nonneg hy] using
        nonnegative_fraction_dist hx hy
    · exact opposite_sign_compress_dist hx (le_of_not_ge hy)
  · have hx' : x ≤ 0 := le_of_not_ge hx
    by_cases hy : 0 ≤ y
    · simpa only [abs_sub_comm] using opposite_sign_compress_dist hy hx'
    · have hy' : y ≤ 0 := le_of_not_ge hy
      simpa only [compress_eq, abs_of_nonpos hx', abs_of_nonpos hy', neg_div,
        neg_sub_neg, abs_sub_comm] using
        nonnegative_fraction_dist (neg_nonneg.mpr hx') (neg_nonneg.mpr hy')

/-- The distance formula on natural numbers. -/
theorem metric_dist_nat (n m : ℕ) :
    metric.dist (n : ℝ) m =
      |(n : ℝ) - m| / ((1 + (n : ℝ)) * (1 + (m : ℝ))) := by
  simp only [metric_dist, abs_of_nonneg (show (0 : ℝ) ≤ n by positivity),
    abs_of_nonneg (show (0 : ℝ) ≤ m by positivity)]
  have he : (n : ℝ) / (1 + n) - m / (1 + m) =
      ((n : ℝ) - m) / ((1 + n) * (1 + m)) := by
    field_simp
    ring
  rw [he, abs_div, abs_of_pos (by positivity : 0 < (1 + (n : ℝ)) * (1 + (m : ℝ)))]

/-- Compressed natural numbers tend to the missing endpoint one. -/
theorem tendsto_compress_nat : Tendsto (fun n : ℕ ↦ compress n) atTop (𝓝 1) := by
  have he (n : ℕ) : compress (n : ℝ) = 1 - 1 / ((n : ℝ) + 1) := by
    rw [compress_eq, abs_of_nonneg (Nat.cast_nonneg n)]
    field_simp
    ring
  simp_rw [he]
  simpa using tendsto_const_nhds.sub (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))

/-- The integer enumeration is Cauchy for the compressed metric. -/
theorem metric_cauchy_nat :
    @CauchySeq ℝ ℕ metric.toUniformSpace inferInstance (fun n ↦ (n : ℝ)) := by
  apply (@Metric.cauchySeq_iff ℝ ℕ metric.toPseudoMetricSpace
    inferInstance inferInstance (fun n ↦ (n : ℝ))).mpr
  exact Metric.cauchySeq_iff.mp tendsto_compress_nat.cauchySeq

/-- This Cauchy sequence has no limit in the real carrier. -/
theorem metric_nat_not_tendsto (x : ℝ) : ¬Tendsto (fun n : ℕ ↦ (n : ℝ)) atTop (𝓝 x) := by
  intro h
  have hx : compress x = 1 := tendsto_nhds_unique
    (isEmbedding_compress.continuous.tendsto x |>.comp h) tendsto_compress_nat
  exact (intervalHomeomorph x).property.2.ne hx

/-- It has no cluster point either. -/
theorem metric_nat_not_mapClusterPt (x : ℝ) :
    ¬MapClusterPt x atTop (fun n : ℕ ↦ (n : ℝ)) := by
  intro h
  apply metric_nat_not_tendsto x
  exact @le_nhds_of_cauchy_adhp ℝ metric.toUniformSpace _ x metric_cauchy_nat h

end TopologyByExample.CompressedRealMetric

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CountableFrontierPlane
section _Consolidated_007

/-!
# Clopen separation in a refinement of the plane

If the image of each closed set differs from its ordinary closure by at most countably
many points, no clopen set separates the inverse images of two parallel vertical lines.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CHScattered

/-- In a bijective planar refinement with countable closure differences, the vertical lines
at zero and one cannot be separated by a clopen set. -/
theorem no_clopen_between_lines {X : Type*} [TopologicalSpace X] (f : X → ℝ × ℝ)
    (hf : Function.Bijective f)
    (hclosed : ∀ F : Set X, IsClosed F → (closure (f '' F) \ f '' F).Countable) :
    ¬ ∃ C : Set X, IsClopen C ∧ {x | (f x).1 = 0} ⊆ C ∧ Disjoint C {x | (f x).1 = 1} := by
  rintro ⟨C, hC, h0, h1⟩
  let S := f '' C
  have hSc : (closure Sᶜ \ Sᶜ).Countable := by
    simpa only [S, image_compl_eq hf] using hclosed Cᶜ hC.compl.isClosed
  have hfront : (frontier S).Countable := by
    apply ((hclosed C hC.isClosed).union hSc).mono
    rw [frontier_eq_closure_inter_closure]
    intro x hx
    by_cases hs : x ∈ S
    · exact Or.inr ⟨hx.2, fun hn ↦ hn hs⟩
    · exact Or.inl ⟨hx.1, hs⟩
  obtain ⟨r, hr⟩ : ∃ r : ℝ, r ∉ Prod.snd '' frontier S := by
    by_contra! h
    exact Set.not_countable_univ ((hfront.image Prod.snd).mono (fun r _ ↦ h r))
  have hoff (c : ℝ) : (c, r) ∈ (frontier S)ᶜ :=
    fun h ↦ hr ⟨(c, r), h, rfl⟩
  obtain ⟨x, hx⟩ := hf.surjective (0, r)
  have hxs : (0, r) ∈ S := ⟨x, h0 (by change (f x).1 = 0; rw [hx]), hx⟩
  have hys : (1, r) ∉ S := by
    rintro ⟨z, hz, hz'⟩
    exact disjoint_left.mp h1 hz (show (f z).1 = 1 by rw [hz'])
  have hcover := (compl_frontier_eq_union_interior (s := S)).le
  have hd : Disjoint (interior S) (interior Sᶜ) :=
    disjoint_compl_right.mono interior_subset interior_subset
  have hc := hfront.isConnected_compl_of_one_lt_rank (by
    rw [rank_prod', CommSemiring.rank_self]
    exact_mod_cast (by decide : 1 < 1 + 1))
  have hxint := (hcover (hoff 0)).resolve_right (fun h ↦ interior_subset h hxs)
  have hsub := hc.isPreconnected.subset_left_of_subset_union
    isOpen_interior isOpen_interior hd hcover ⟨_, hoff 0, hxint⟩
  exact hys (interior_subset (hsub (hoff 1)))

end TopologyByExample.CHScattered

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CrookedWalkRealization
section _Consolidated_008

/-!
# Continuous realizations of finite crooked walks

The real-valued Lipschitz extension theorem realizes an integer walk without
developing a separate piecewise-linear interpolation API. Clamping the extension
to the walk's height interval preserves its Lipschitz constant and all vertices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set NNReal

namespace TopologyByExample.PseudoArcChains

/-- The distance between two values is bounded by the number of intervening steps. -/
theorem LatticeWalk.abs_sub_le (w : LatticeWalk) (i j : ℕ)
    (hi : i ≤ w.length) (hj : j ≤ w.length) :
    |w.value i - w.value j| ≤ |(i : ℤ) - j| := by
  have forward (a b : ℕ) (hab : a ≤ b) (hb : b ≤ w.length) :
      |w.value b - w.value a| ≤ (b : ℤ) - a := by
    induction b, hab using Nat.le_induction with
    | base => simp
    | succ b hab ih =>
      have hs := w.step b (by omega)
      have hprev := ih (by omega)
      calc
        |w.value (b + 1) - w.value a| ≤
            |w.value (b + 1) - w.value b| + |w.value b - w.value a| := _root_.abs_sub_le _ _ _
        _ ≤ (b + 1 : ℕ) - (a : ℤ) := by push_cast; omega
  rcases le_total i j with hij | hji
  · rw [abs_sub_comm (w.value i), abs_of_nonpos (show (i : ℤ) - j ≤ 0 by omega)]
    have h := forward i j hij hj
    omega
  · rw [abs_of_nonneg (show 0 ≤ (i : ℤ) - j by omega)]
    exact forward j i hji hi

/-- A finite lattice walk admits a real 1-Lipschitz extension through its vertices. -/
theorem LatticeWalk.exists_real_extension (w : LatticeWalk) :
    ∃ p : ℝ → ℝ, LipschitzWith 1 p ∧ ∀ i ≤ w.length, p i = w.value i := by
  let s : Set ℝ := {x | ∃ i ≤ w.length, x = i}
  let f : ℝ → ℝ := fun x ↦ (w.value ⌊x⌋₊ : ℝ)
  have hf : LipschitzOnWith 1 f s := by
    apply LipschitzOnWith.of_dist_le_mul
    rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩
    simp only [f, Nat.floor_natCast, NNReal.coe_one, one_mul, Real.dist_eq]
    exact_mod_cast w.abs_sub_le i j hi hj
  obtain ⟨p, hp, he⟩ := hf.extend_real
  refine ⟨p, hp, ?_⟩
  intro i hi
  simpa [f] using (he ⟨i, hi, rfl⟩).symm

/-- The extension may be kept inside the same height interval as the crooked walk. -/
theorem CrookedWalk.exists_bounded_real_extension {n : ℕ} (w : CrookedWalk n) :
    ∃ p : ℝ → ℝ, LipschitzWith 1 p ∧ (∀ x, p x ∈ Icc (0 : ℝ) n) ∧
      ∀ i ≤ w.length, p i = w.value i := by
  obtain ⟨g, hg, he⟩ := w.toLatticeWalk.exists_real_extension
  refine ⟨fun x ↦ max 0 (min n (g x)), (hg.const_min n).const_max 0, ?_, ?_⟩
  · intro x
    exact ⟨le_max_left _ _, max_le (by positivity) (min_le_left _ _)⟩
  · intro i hi
    dsimp only
    rw [he i hi]
    have h := w.bounds i hi
    have h₀ : 0 ≤ (w.value i : ℝ) := by exact_mod_cast h.1
    have h₁ : (w.value i : ℝ) ≤ n := by exact_mod_cast h.2
    rw [min_eq_right h₁, max_eq_right h₀]

/-- A selected bounded real realization of the finite crooked walk. -/
def CrookedWalk.realization {n : ℕ} (w : CrookedWalk n) : ℝ → ℝ :=
  w.exists_bounded_real_extension.choose

/-- The chosen real realization is 1-Lipschitz. -/
theorem CrookedWalk.lipschitz_realization {n : ℕ} (w : CrookedWalk n) :
    LipschitzWith 1 w.realization := w.exists_bounded_real_extension.choose_spec.1

/-- The chosen real realization stays in the walk's height interval. -/
theorem CrookedWalk.realization_mem {n : ℕ} (w : CrookedWalk n) (x : ℝ) :
    w.realization x ∈ Icc (0 : ℝ) n := w.exists_bounded_real_extension.choose_spec.2.1 x

/-- The chosen real realization passes through every vertex of the walk. -/
theorem CrookedWalk.realization_vertex {n : ℕ} (w : CrookedWalk n) (i : ℕ)
    (hi : i ≤ w.length) : w.realization i = w.value i :=
  w.exists_bounded_real_extension.choose_spec.2.2 i hi

/-- A positive-height walk has positive length. -/
theorem CrookedWalk.length_pos {n : ℕ} (w : CrookedWalk n) (hn : 0 < n) : 0 < w.length := by
  by_contra! h
  have he : w.length = 0 := by omega
  have hs := w.start
  have hf := w.finish
  rw [he, hs] at hf
  omega

/-- Rescale both coordinates so the traversal starts at zero and ends at one. -/
def CrookedWalk.normalized {n : ℕ} (w : CrookedWalk n) : ℝ → ℝ :=
  fun t ↦ w.realization (w.length * t) / n

/-- The normalized traversal is continuous. -/
theorem CrookedWalk.continuous_normalized {n : ℕ} (w : CrookedWalk n) :
    Continuous w.normalized :=
  (w.lipschitz_realization.continuous.comp (continuous_const.mul continuous_id)).div_const n

/-- Normalization preserves the left endpoint. -/
@[simp] theorem CrookedWalk.normalized_zero {n : ℕ} (w : CrookedWalk n) : w.normalized 0 = 0 := by
  have h₀ : w.realization 0 = 0 := by
    simpa [w.start] using w.realization_vertex 0 (Nat.zero_le _)
  simp [normalized, h₀]

/-- Normalization preserves the right endpoint when the height is positive. -/
@[simp] theorem CrookedWalk.normalized_one {n : ℕ} (w : CrookedWalk n) (hn : 0 < n) :
    w.normalized 1 = 1 := by
  simp [normalized, w.realization_vertex w.length le_rfl, w.finish, Nat.ne_zero_of_lt hn]

/-- Every value of the normalized traversal lies in the unit interval. -/
theorem CrookedWalk.normalized_mem {n : ℕ} (w : CrookedWalk n) (hn : 0 < n) (t : ℝ) :
    w.normalized t ∈ Icc (0 : ℝ) 1 := by
  have h := w.realization_mem (w.length * t)
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  exact ⟨div_nonneg h.1 hn'.le, (div_le_one hn').mpr h.2⟩

/-- Values at the normalized parameter vertices are the normalized integer heights. -/
theorem CrookedWalk.normalized_vertex {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    (i : ℕ) (hi : i ≤ w.length) : w.normalized (i / (w.length : ℝ)) = w.value i / (n : ℝ) := by
  have hL : (w.length : ℝ) ≠ 0 := by exact_mod_cast (w.length_pos hn).ne'
  simp [normalized, mul_div_cancel₀ _ hL, w.realization_vertex i hi]

/-- The normalized traversal has the expected global Lipschitz bound. -/
theorem CrookedWalk.lipschitz_normalized {n : ℕ} (w : CrookedWalk n) (hn : 0 < n) :
    LipschitzWith ⟨(w.length : ℝ) / n, by positivity⟩ w.normalized := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hg := w.lipschitz_realization.dist_le_mul (w.length * x) (w.length * y)
  simp only [NNReal.coe_one, one_mul, Real.dist_eq] at hg
  change |w.realization (w.length * x) / n - w.realization (w.length * y) / n| ≤
    (w.length : ℝ) / n * |x - y|
  rw [div_sub_div_same, abs_div, abs_of_pos hn']
  calc
    |w.realization (w.length * x) - w.realization (w.length * y)| / n ≤
        |(w.length : ℝ) * x - w.length * y| / n := div_le_div_of_nonneg_right hg hn'.le
    _ = (w.length : ℝ) / n * |x - y| := by
      rw [← mul_sub, abs_mul, abs_of_nonneg (Nat.cast_nonneg w.length)]
      ring

/-- Near a vertex, the horizontal error is bounded by the unnormalized parameter error. -/
theorem CrookedWalk.normalized_vertex_bound {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    (i : ℕ) (hi : i ≤ w.length) (t : ℝ) :
    |w.normalized t - (w.value i : ℝ) / n| ≤ |(w.length : ℝ) * t - i| / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h := w.lipschitz_realization.dist_le_mul (w.length * t) i
  rw [w.realization_vertex i hi] at h
  simp only [NNReal.coe_one, one_mul, Real.dist_eq] at h
  dsimp only [normalized]
  rw [div_sub_div_same, abs_div, abs_of_pos hn']
  exact div_le_div_of_nonneg_right h hn'.le

end TopologyByExample.PseudoArcChains

end
end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.FrechetProductMetric
section _Consolidated_009

/-!
# The weighted-sum Fréchet metric on a countable product

Coordinates start at zero, so the weight of coordinate `n` is `2^(-(n+1))`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.FrechetProductMetric

/-- The geometric weight of a zero-based coordinate. -/
def weight (n : ℕ) : ℝ := (1 / 2) ^ (n + 1)

/-- Every coordinate has strictly positive weight. -/
theorem weight_pos (n : ℕ) : 0 < weight n := by unfold weight; positivity

/-- The geometric weights are summable. -/
theorem summable_weight : Summable weight :=
  summable_geometric_two.comp_injective Nat.succ_injective

/-- Finitely many positive numbers have a common positive lower bound. -/
private theorem finite_positive_bound (F : Finset ℕ) (r : ℕ → ℝ)
    (hr : ∀ i ∈ F, 0 < r i) : ∃ ε > 0, ∀ i ∈ F, ε ≤ r i := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨1, zero_lt_one, by simp⟩
  | @insert i F hi ih =>
    obtain ⟨ε, hε, he⟩ := ih (fun j hj ↦ hr j (Finset.mem_insert_of_mem hj))
    refine ⟨min (r i) ε, lt_min (hr i (Finset.mem_insert_self _ _)) hε, ?_⟩
    intro j hj
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact min_le_left _ _
    · exact (min_le_right _ _).trans (he j hj)

variable {X : Type*} [MetricSpace X]

/-- The weighted sum of the coordinate distances. -/
def distance (x y : ℕ → X) : ℝ := ∑' n, weight n * dist (x n) (y n)

variable {B : ℝ} (hb : ∀ x y : X, dist x y ≤ B)
include hb

/-- Bounded coordinate distances give a summable series. -/
theorem summable_distance (x y : ℕ → X) : Summable (fun n ↦ weight n * dist (x n) (y n)) := by
  apply Summable.of_nonneg_of_le (fun n ↦ mul_nonneg (weight_pos n).le dist_nonneg)
    (fun n ↦ ?_) (summable_weight.mul_right B)
  simpa using mul_le_mul_of_nonneg_left (hb (x n) (y n)) (weight_pos n).le

/-- Each weighted coordinate distance is bounded by the whole distance. -/
theorem term_le_distance (x y : ℕ → X) (n : ℕ) :
    weight n * dist (x n) (y n) ≤ distance x y :=
  (summable_distance hb x y).le_tsum n (fun i _ ↦ mul_nonneg (weight_pos i).le dist_nonneg)

/-- The weighted sum satisfies the triangle inequality. -/
theorem distance_triangle (x y z : ℕ → X) : distance x z ≤ distance x y + distance y z := by
  calc
    distance x z ≤ ∑' n, (weight n * dist (x n) (y n) + weight n * dist (y n) (z n)) :=
      (summable_distance hb x z).tsum_le_tsum (fun n ↦ by
        rw [← mul_add]
        exact mul_le_mul_of_nonneg_left (dist_triangle _ _ _) (weight_pos n).le)
        ((summable_distance hb x y).add (summable_distance hb y z))
    _ = distance x y + distance y z :=
      (summable_distance hb x y).tsum_add (summable_distance hb y z)

/-- Weighted distance from a fixed point is continuous in the product topology. -/
theorem continuous_distance (x : ℕ → X) : Continuous (distance x) := by
  apply continuous_tsum (fun n ↦ ((continuous_const.dist (continuous_apply n)).const_mul _))
    (summable_weight.mul_right B)
  intro n y
  rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (weight_pos n).le dist_nonneg)]
  simpa using mul_le_mul_of_nonneg_left (hb (x n) (y n)) (weight_pos n).le

/-- The weighted balls give exactly the product topology. -/
theorem distance_open_iff (s : Set (ℕ → X)) :
    IsOpen s ↔ ∀ x ∈ s, ∃ ε > 0, ∀ y, distance x y < ε → y ∈ s := by
  classical
  constructor
  · intro hs x hx
    obtain ⟨F, U, hU, hsub⟩ := isOpen_pi_iff.mp hs x hx
    have hex (i : ℕ) : ∃ r > 0, i ∈ F → Metric.ball (x i) r ⊆ U i := by
      by_cases hi : i ∈ F
      · obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp (hU i hi).1 (x i) (hU i hi).2
        exact ⟨r, hr, fun _ ↦ hs⟩
      · exact ⟨1, zero_lt_one, fun h ↦ (hi h).elim⟩
    choose r hr hball using hex
    obtain ⟨ε, hε, he⟩ := finite_positive_bound F (fun i ↦ weight i * r i)
      (fun i _ ↦ mul_pos (weight_pos i) (hr i))
    refine ⟨ε, hε, fun y hy ↦ hsub ?_⟩
    intro i hi
    apply hball i hi
    have hmul : weight i * dist (x i) (y i) < weight i * r i :=
      (term_le_distance hb x y i).trans_lt (hy.trans_le (he i hi))
    have hd : dist (x i) (y i) < r i := (mul_lt_mul_iff_right₀ (weight_pos i)).mp hmul
    simpa only [Metric.mem_ball, dist_comm] using hd
  · intro h
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨ε, hε, hsub⟩ := h x hx
    have ho : IsOpen {y | distance x y < ε} :=
      isOpen_lt (continuous_distance hb x) continuous_const
    have hxball : x ∈ {y | distance x y < ε} := by simpa [distance] using hε
    exact Filter.mem_of_superset (ho.mem_nhds hxball) hsub

/-- The actual Fréchet metric, with the original product topology. -/
@[instance_reducible]
def metric (X : Type*) [MetricSpace X] {B : ℝ} (hb : ∀ x y : X, dist x y ≤ B) :
    MetricSpace (ℕ → X) :=
  MetricSpace.ofDistTopology distance (by intro x; simp [distance])
    (by intro x y; simp [distance, dist_comm]) (distance_triangle hb) (distance_open_iff hb)
    (by
      intro x y h
      funext n
      apply eq_of_dist_eq_zero
      have hi := term_le_distance hb x y n
      rw [h] at hi
      have hw := weight_pos n
      have hd : 0 ≤ dist (x n) (y n) := dist_nonneg
      nlinarith)

/-- The exact distance is the weighted sum specified in the construction. -/
theorem metric_dist (x y : ℕ → X) :
    (metric X hb).dist x y = ∑' n, (1 / 2 : ℝ) ^ (n + 1) * dist (x n) (y n) := rfl

/-- The weighted-sum metric induces exactly the countable product topology. -/
theorem metric_topology : (metric X hb).toUniformSpace.toTopologicalSpace =
    (inferInstance : TopologicalSpace (ℕ → X)) := rfl

/-- The identity identifies the weighted metric space with the countable topological product. -/
def identityHomeomorph :
    @Homeomorph (ℕ → X) (ℕ → X) (metric X hb).toUniformSpace.toTopologicalSpace inferInstance :=
  Homeomorph.refl _

/-- The metric has the stated weighted distance and exactly the product topology. -/
theorem metric_spec :
    (∀ x y : ℕ → X, (metric X hb).dist x y =
      ∑' n, (1 / 2 : ℝ) ^ (n + 1) * dist (x n) (y n)) ∧
    (metric X hb).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace (ℕ → X)) :=
  ⟨metric_dist hb, metric_topology hb⟩

end TopologyByExample.FrechetProductMetric

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.HilbertNormGraph
section _Consolidated_010

/-!
# Coordinates and the norm determine Hilbert-space convergence

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology
open scoped lp InnerProductSpace
namespace TopologyByExample.HilbertNormGraph

/-- Coordinate convergence and norm convergence imply convergence of the inner product
with the proposed limit. -/
theorem tendsto_inner_self_of_coordinates_norm {ι : Type*} {l : Filter ι}
    {f : ι → ℓ²(ℕ, ℝ)} {x : ℓ²(ℕ, ℝ)}
    (hc : ∀ n, Tendsto (fun i => f i n) l (𝓝 (x n)))
    (hn : Tendsto (fun i => ‖f i‖) l (𝓝 ‖x‖)) :
    Tendsto (fun i => inner ℝ (f i) x) l (𝓝 (inner ℝ x x)) := by
  let v (n : ℕ) : ℓ²(ℕ, ℝ) := ∑ k ∈ Finset.range n, lp.single 2 k (x k)
  have hv : Tendsto v atTop (𝓝 x) :=
    (lp.hasSum_single (p := 2) (by norm_num) x).tendsto_sum_nat
  have hf (n : ℕ) : Tendsto (fun i => inner ℝ (f i) (v n)) l
      (𝓝 (inner ℝ x (v n))) := by
    simp only [v, inner_sum, lp.inner_single_right, real_inner_comm]
    exact tendsto_finsetSum _ fun k _ => (hc k).mul_const (x k)
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  let M : ℝ := ‖x‖ + 1
  have hM : 0 < M := by dsimp [M]; positivity
  have hb : ∀ᶠ i in l, ‖f i‖ < M := hn.eventually_lt_const (by dsimp [M]; linarith)
  have hδ : 0 < ε / (4 * M) := by positivity
  obtain ⟨n, hn'⟩ := (Metric.tendsto_atTop.mp hv) (ε / (4 * M)) hδ
  have htail : M * ‖x - v n‖ < ε / 4 := by
    have ht := hn' n le_rfl
    rw [dist_eq_norm, norm_sub_rev] at ht
    apply (lt_div_iff₀ (by norm_num : (0 : ℝ) < 4)).mpr
    have := (lt_div_iff₀ (by positivity : 0 < 4 * M)).mp ht
    nlinarith
  have hm := (Metric.tendsto_nhds.mp (hf n)) (ε / 2) (by positivity)
  filter_upwards [hb, hm] with i hi hmid
  have hleft : dist (inner ℝ (f i) x) (inner ℝ (f i) (v n)) < ε / 4 := by
    rw [dist_eq_norm, ← inner_sub_right]
    exact (norm_inner_le_norm (f i) (x - v n)).trans_lt
      ((mul_le_mul_of_nonneg_right hi.le (norm_nonneg _)).trans_lt htail)
  have hright : dist (inner ℝ x (v n)) (inner ℝ x x) < ε / 4 := by
    rw [dist_comm, dist_eq_norm, ← inner_sub_right]
    exact (norm_inner_le_norm x (x - v n)).trans_lt
      ((mul_le_mul_of_nonneg_right (by dsimp [M]; linarith : ‖x‖ ≤ M)
        (norm_nonneg _)).trans_lt htail)
  have htri := dist_triangle (inner ℝ (f i) x) (inner ℝ (f i) (v n)) (inner ℝ x x)
  have htri' := dist_triangle (inner ℝ (f i) (v n)) (inner ℝ x (v n)) (inner ℝ x x)
  linarith

/-- Pointwise coordinates together with the norm determine strong Hilbert convergence. -/
theorem tendsto_of_coordinates_norm {ι : Type*} {l : Filter ι}
    {f : ι → ℓ²(ℕ, ℝ)} {x : ℓ²(ℕ, ℝ)}
    (hc : ∀ n, Tendsto (fun i => f i n) l (𝓝 (x n)))
    (hn : Tendsto (fun i => ‖f i‖) l (𝓝 ‖x‖)) : Tendsto f l (𝓝 x) := by
  have hi := tendsto_inner_self_of_coordinates_norm hc hn
  have hs : Tendsto (fun i => ‖f i - x‖ ^ 2) l (𝓝 0) := by
    convert ((hn.pow 2).sub (hi.const_mul 2)).add_const (‖x‖ ^ 2) using 1
    · funext i
      exact norm_sub_sq_real (f i) x
    · rw [real_inner_self_eq_norm_sq]
      congr 1
      ring
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  filter_upwards [hs.eventually_lt_const (sq_pos_of_pos hε)] with i hi
  rw [dist_eq_norm]
  nlinarith [norm_nonneg (f i - x)]

/-- The graph recording every coordinate and the norm. -/
def graph (x : ℓ²(ℕ, ℝ)) : (ℕ → ℝ) × ℝ := (fun n => x n, ‖x‖)

/-- The norm graph is continuous. -/
theorem continuous_graph : Continuous graph := by
  exact (continuous_pi fun n => (lp.evalCLM ℝ (fun _ : ℕ => ℝ) 2 n).continuous).prodMk
    continuous_norm

/-- The graph is a topological embedding, despite using the product topology on coordinates. -/
theorem isEmbedding_graph : Topology.IsEmbedding graph := by
  refine ⟨?_, ?_⟩
  · rw [isInducing_iff_nhds]
    intro x
    apply le_antisymm (continuous_graph.tendsto x).le_comap
    have ht : Tendsto graph (Filter.comap graph (𝓝 (graph x))) (𝓝 (graph x)) :=
      tendsto_comap
    have hn : Tendsto (fun z : ℓ²(ℕ, ℝ) => ‖z‖)
        (Filter.comap graph (𝓝 (graph x))) (𝓝 ‖x‖) := (continuous_snd.tendsto (graph x)).comp ht
    have hc (n : ℕ) : Tendsto (fun z : ℓ²(ℕ, ℝ) => z n)
        (Filter.comap graph (𝓝 (graph x))) (𝓝 (x n)) :=
      ((continuous_apply n).tendsto _).comp ((continuous_fst.tendsto (graph x)).comp ht)
    have hh := (tendsto_of_coordinates_norm hc hn).le_comap
    change Filter.comap graph (𝓝 (graph x)) ≤ Filter.comap id (𝓝 x) at hh
    simpa only [Filter.comap_id] using hh
  · intro x y he
    exact lp.ext (congrArg Prod.fst he)

end TopologyByExample.HilbertNormGraph

end
end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.IndependentLinkedFilters
section _Consolidated_011

/-!
# Filter extensions preserving an independent linked matrix

Finite patterns use finitely many columns. Deciding an arbitrary subset costs
only finitely many columns, leaving all other patterns compatible with the
extended filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.LinkedFilters

variable {ι α : Type*}

/-- A finite admissible pattern of rows and linking degrees in finitely many columns. -/
structure Pattern (ι : Type*) where
  /-- The columns used by the pattern. -/
  columns : Finset ι
  /-- The finite collection of rows used in each column. -/
  rows : ι → Finset ι
  /-- The linking degree used in each column. -/
  degree : ι → ℕ
  /-- The number of chosen rows does not exceed the linking degree. -/
  admissible : ∀ y ∈ columns, (rows y).card ≤ degree y

/-- The subset prescribed by a finite pattern. -/
def Pattern.realization (p : Pattern ι) (A : ι → ι → ℕ → Set α) : Set α :=
  {z | ∀ y ∈ p.columns, ∀ x ∈ p.rows y, z ∈ A x y (p.degree y)}

/-- An empty pattern imposes no condition. -/
def Pattern.empty : Pattern ι := ⟨∅, fun _ ↦ ∅, fun _ ↦ 0, by simp⟩

@[simp] theorem Pattern.realization_empty (A : ι → ι → ℕ → Set α) :
    (Pattern.empty : Pattern ι).realization A = univ := by ext; simp [realization, empty]

/-- Patterns supported on disjoint columns can be combined. -/
def Pattern.combine (p q : Pattern ι) : Pattern ι := by
  classical
  exact ⟨p.columns ∪ q.columns,
    fun y ↦ if y ∈ p.columns then p.rows y else q.rows y,
    fun y ↦ if y ∈ p.columns then p.degree y else q.degree y,
    fun y hy ↦ by
      by_cases hp : y ∈ p.columns
      · simpa [hp] using p.admissible y hp
      · simpa [hp] using q.admissible y
          ((Finset.mem_union.mp hy).resolve_left hp)⟩

/-- Combining disjoint patterns intersects their realizations. -/
theorem Pattern.realization_combine (p q : Pattern ι)
    (h : Disjoint p.columns q.columns) (A : ι → ι → ℕ → Set α) :
    (p.combine q).realization A = p.realization A ∩ q.realization A := by
  classical
  ext z
  constructor
  · intro hz
    constructor
    · intro y hy x hx
      simpa [combine, hy] using
        hz y (Finset.mem_union_left _ hy) x (by simpa [combine, hy] using hx)
    · intro y hy x hx
      have hp : y ∉ p.columns := fun hp ↦ Finset.disjoint_left.mp h hp hy
      simpa [combine, hp] using
        hz y (Finset.mem_union_right _ hy) x (by simpa [combine, hp] using hx)
  · rintro ⟨hp, hq⟩ y hy x hx
    by_cases hpy : y ∈ p.columns
    · simpa [combine, hpy] using hp y hpy x (by simpa [combine, hpy] using hx)
    · have hqy := (Finset.mem_union.mp hy).resolve_left hpy
      simpa [combine, hpy] using hq y hqy x (by simpa [combine, hpy] using hx)

/-- Every admissible pattern on the available columns remains compatible with the filter. -/
def Independent (A : ι → ι → ℕ → Set α) (F : Filter α) (K : Set ι) : Prop :=
  ∀ p : Pattern ι, (p.columns : Set ι) ⊆ K → NeBot (F ⊓ 𝓟 (p.realization A))

/-- Independence in particular guarantees a proper filter. -/
theorem Independent.neBot {A : ι → ι → ℕ → Set α} {F : Filter α} {K : Set ι}
    (h : Independent A F K) : NeBot F := by
  simpa using h Pattern.empty (by simp [Pattern.empty])

/-- Restricting the collection of available columns preserves independence. -/
theorem Independent.restrict {A : ι → ι → ℕ → Set α} {F : Filter α} {K L : Set ι}
    (h : Independent A F K) (hLK : L ⊆ K) : Independent A F L :=
  fun p hp ↦ h p (hp.trans hLK)

/-- Adding one finite pattern to the filter costs only the columns of that pattern. -/
theorem Independent.extend_pattern {A : ι → ι → ℕ → Set α} {F : Filter α}
    {K : Set ι} (h : Independent A F K) (p : Pattern ι)
    (hp : (p.columns : Set ι) ⊆ K) :
    Independent A (F ⊓ 𝓟 (p.realization A)) (K \ p.columns) := by
  classical
  intro q hq
  have hd : Disjoint p.columns q.columns := Finset.disjoint_left.mpr fun x hx hxq ↦
    (hq hxq).2 hx
  have hc : ((p.combine q).columns : Set ι) ⊆ K := by
    intro x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · exact hp hx
    · exact (hq hx).1
  have hn := h (p.combine q) hc
  rwa [Pattern.realization_combine p q hd, ← inf_principal, ← inf_assoc] at hn

/-- An arbitrary subset can be decided while sacrificing only finitely many columns. -/
theorem Independent.reject {A : ι → ι → ℕ → Set α} {F : Filter α} {K : Set ι}
    (h : Independent A F K) (s : Set α) (hs : ¬Independent A (F ⊓ 𝓟 s) K) :
    ∃ G : Filter α, ∃ D : Finset ι, G ≤ F ∧ (D : Set ι) ⊆ K ∧
      Independent A G (K \ D) ∧ sᶜ ∈ G := by
  classical
  unfold Independent at hs
  push Not at hs
  obtain ⟨p, hp, hbad⟩ := hs
  refine ⟨F ⊓ 𝓟 (p.realization A), p.columns, inf_le_left, hp,
    h.extend_pattern p hp, ?_⟩
  apply inf_principal_eq_bot.mp
  have he : (F ⊓ 𝓟 s) ⊓ 𝓟 (p.realization A) = ⊥ := by
    simpa only [neBot_iff, not_not] using hbad
  simpa only [inf_assoc, inf_comm, inf_left_comm] using he

/-- An arbitrary subset can be decided while sacrificing only finitely many columns. -/
theorem Independent.decide {A : ι → ι → ℕ → Set α} {F : Filter α} {K : Set ι}
    (h : Independent A F K) (s : Set α) :
    ∃ G : Filter α, ∃ D : Finset ι, G ≤ F ∧ (D : Set ι) ⊆ K ∧
      Independent A G (K \ D) ∧ (s ∈ G ∨ sᶜ ∈ G) := by
  by_cases hs : Independent A (F ⊓ 𝓟 s) K
  · refine ⟨F ⊓ 𝓟 s, ∅, inf_le_left, by simp, ?_, Or.inl ?_⟩
    · simpa using hs
    · exact mem_inf_of_right (mem_principal_self s)
  · obtain ⟨G, D, hGF, hDK, hG, hsG⟩ := h.reject s hs
    exact ⟨G, D, hGF, hDK, hG, Or.inr hsG⟩

/-- A directed limit preserves independence on every common collection of columns. -/
theorem Independent.iInf {τ : Type*} [Nonempty τ] {A : ι → ι → ℕ → Set α}
    {F : τ → Filter α} {K : Set ι} (h : ∀ t, Independent A (F t) K)
    (hd : Directed (· ≥ ·) F) : Independent A (⨅ t, F t) K := by
  intro p hp
  have hd' : Directed (· ≥ ·) (fun t ↦ F t ⊓ 𝓟 (p.realization A)) := by
    intro s t
    obtain ⟨u, hus, hut⟩ := hd s t
    exact ⟨u, inf_le_inf_right _ hus, inf_le_inf_right _ hut⟩
  have hn := iInf_neBot_of_directed' hd' (fun t ↦ h t p hp)
  apply hn.mono
  refine le_inf (le_iInf fun t ↦ (iInf_le _ t).trans inf_le_left) ?_
  exact (iInf_le _ (Classical.arbitrary τ)).trans inf_le_right

end TopologyByExample.LinkedFilters

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.IndependentLinkedMatrix
section _Consolidated_012

/-!
# A continuum by continuum independent linked matrix

Finite Boolean initial segments index a countable set of finite-function nodes.
The resulting matrix has finite excess intersections in each column and
realizes every admissible finite pattern above every sufficiently large level.
This is the combinatorial input to the OK-set construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set
namespace TopologyByExample.LinkedMatrix

/-- A continuum-sized index type. -/
abbrev Index := ℕ → Bool

/-- A finite Boolean initial segment. -/
def initialSegment (x : Index) (k : ℕ) : Fin k → Bool := fun i ↦ x i

/-- A finite-function node at level `k`. -/
abbrev Node := Σ k : ℕ, (Fin k → Bool) → Finset (Fin k → Bool)

instance : Countable Node := inferInstance

/-- There are nodes at every natural level. -/
instance : Infinite Node := Infinite.of_injective (fun k : ℕ ↦
  (⟨k, fun _ ↦ ∅⟩ : Node)) (fun _ _ h ↦ congrArg Sigma.fst h)

/-- Each bounded collection of levels contains only finitely many nodes. -/
theorem finite_below (K : ℕ) : {z : Node | z.1 < K}.Finite := by
  let f : (Σ k : Fin K, (Fin k.val → Bool) → Finset (Fin k.val → Bool)) → Node :=
    fun z ↦ ⟨z.1.val, z.2⟩
  apply (finite_range f).subset
  intro z hz
  exact ⟨⟨⟨z.1, hz⟩, z.2⟩, rfl⟩

/-- Sufficiently long initial segments distinguish every member of a finite collection. -/
theorem exists_initialSegment_injOn (E : Finset Index) :
    ∃ K : ℕ, ∀ k ≥ K, InjOn (fun x ↦ initialSegment x k) (E : Set Index) := by
  classical
  let K := (E ×ˢ E).sup (fun p ↦ PiNat.firstDiff p.1 p.2 + 1)
  refine ⟨K, fun k hk x hx y hy he ↦ ?_⟩
  by_contra hxy
  have hb : PiNat.firstDiff x y + 1 ≤ K :=
    Finset.le_sup (s := E ×ˢ E) (b := (x, y))
      (f := fun p : Index × Index ↦ PiNat.firstDiff p.1 p.2 + 1)
      (Finset.mem_product.mpr ⟨hx, hy⟩)
  have hi : PiNat.firstDiff x y < k := lt_of_lt_of_le (Nat.lt_succ_self _)
    (hb.trans hk)
  exact PiNat.apply_firstDiff_ne hxy (congrFun he ⟨_, hi⟩)

/-- The matrix entry with row `x`, column `y`, and linking degree `n`. -/
def entry (x y : Index) (n : ℕ) : Set Node :=
  {z | (z.2 (initialSegment y z.1)).card ≤ n ∧ initialSegment x z.1 ∈ z.2 (initialSegment y z.1)}

/-- Matrix entries increase with their linking degree. -/
theorem entry_mono (x y : Index) {n m : ℕ} (h : n ≤ m) : entry x y n ⊆ entry x y m :=
  fun _ hz ↦ ⟨hz.1.trans h, hz.2⟩

/-- The intersection of `n+1` distinct degree-`n` entries in one column is finite. -/
theorem finite_excess_intersection (y : Index) (n : ℕ) (E : Finset Index)
    (hE : E.card = n + 1) : (⋂ x ∈ E, entry x y n).Finite := by
  classical
  obtain ⟨K, hK⟩ := exists_initialSegment_injOn E
  apply (finite_below K).subset
  intro z hz
  by_contra hzK
  have hinj := hK z.1 (le_of_not_gt hzK)
  have hsub : E.image (fun x ↦ initialSegment x z.1) ⊆ z.2 (initialSegment y z.1) := by
    intro a ha
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp ha
    exact (mem_iInter₂.mp hz x hx).2
  have hcard : (E.image (fun x ↦ initialSegment x z.1)).card = E.card :=
    Finset.card_image_iff.mpr hinj
  have hne : E.Nonempty := Finset.card_pos.mp (hE ▸ Nat.succ_pos n)
  obtain ⟨x, hx⟩ := hne
  have hbound := (Finset.card_le_card hsub).trans (mem_iInter₂.mp hz x hx).1
  rw [hcard, hE] at hbound
  omega

/-- Every finite admissible pattern is realized at every sufficiently high level.
Rows within a column are supplied by a finite set of size at most its linking degree. -/
theorem realizes_finite_pattern (C : Finset Index) (R : Index → Finset Index)
    (n : Index → ℕ) (hRn : ∀ y ∈ C, (R y).card ≤ n y) :
    ∃ K : ℕ, ∀ k ≥ K, ∃ z : Node, z.1 = k ∧
      ∀ y ∈ C, ∀ x ∈ R y, z ∈ entry x y (n y) := by
  classical
  obtain ⟨K, hK⟩ := exists_initialSegment_injOn C
  refine ⟨K, fun k hk ↦ ?_⟩
  let g (v : Fin k → Bool) : Finset (Fin k → Bool) :=
    if h : ∃ y ∈ C, initialSegment y k = v
    then (R h.choose).image (fun x ↦ initialSegment x k) else ∅
  have hg (y : Index) (hy : y ∈ C) :
      g (initialSegment y k) = (R y).image (fun x ↦ initialSegment x k) := by
    have hex : ∃ a ∈ C, initialSegment a k = initialSegment y k := ⟨y, hy, rfl⟩
    have he : hex.choose = y := hK k hk hex.choose_spec.1 hy hex.choose_spec.2
    simp only [g, dite_eq_left hex, he]
  refine ⟨⟨k, g⟩, rfl, fun y hy x hx ↦ ?_⟩
  change (g (initialSegment y k)).card ≤ n y ∧ initialSegment x k ∈ g (initialSegment y k)
  rw [hg y hy]
  exact ⟨(Finset.card_image_le).trans (hRn y hy), Finset.mem_image.mpr ⟨x, hx, rfl⟩⟩

end TopologyByExample.LinkedMatrix

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.IndiscreteCardinality
section _Consolidated_013

/-!
# Cardinalities of indiscrete examples

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.IndiscreteCardinality

/-- Giving a countable set the indiscrete topology preserves its countability. -/
theorem countable (X : Type*) [Countable X] : Countable (WithTopology X ⊤) :=
  (WithTopology.equiv X ⊤).injective.countable

/-- The indiscrete real line has continuum cardinality. -/
theorem real_continuum : CardinalityContinuum (WithTopology ℝ ⊤) := by
  unfold CardinalityContinuum
  rw [Cardinal.mk_congr (WithTopology.equiv ℝ ⊤), Cardinal.mk_real]

/-- The indiscrete real line is uncountable. -/
theorem real_not_countable : ¬ Countable (WithTopology ℝ ⊤) := by
  intro h
  have : Countable ℝ := (WithTopology.equiv ℝ ⊤).symm.injective.countable
  exact not_countable this

/-- The indiscrete natural numbers form an infinite space. -/
theorem nat_not_finite : ¬ Finite (WithTopology ℕ ⊤) := by
  intro h
  have : Finite ℕ := Finite.of_injective _ (WithTopology.equiv ℕ ⊤).symm.injective
  exact not_finite ℕ

end TopologyByExample.IndiscreteCardinality

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.MetricBanachEmbedding
section _Consolidated_014

/-!
# A Banach-space embedding of an arbitrary metric space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology
namespace TopologyByExample.MetricBanachEmbedding
variable {X : Type*} [MetricSpace X]

/-- The distance from a point, normalized by subtracting the distance from a fixed base point. -/
def embed (o x : X) : BoundedContinuousFunction X ℝ :=
  BoundedContinuousFunction.ofNormedAddCommGroup
    (fun z ↦ dist x z - dist o z)
    ((continuous_const.dist continuous_id).sub (continuous_const.dist continuous_id))
    (dist x o) (fun z ↦ by simpa only [Real.norm_eq_abs] using abs_dist_sub_le x o z)

/-- Evaluating the embedding gives the normalized distance function. -/
@[simp] theorem embed_apply (o x z : X) : embed o x z = dist x z - dist o z := rfl

/-- The normalized distance embedding preserves distances exactly. -/
theorem isometry_embed (o : X) : Isometry (embed o) := by
  apply Isometry.of_dist_eq
  intro x y
  apply le_antisymm
  · apply (BoundedContinuousFunction.dist_le dist_nonneg).mpr
    intro z
    simpa only [Real.dist_eq, embed_apply, sub_sub_sub_cancel_right] using abs_dist_sub_le x y z
  · have h := BoundedContinuousFunction.dist_coe_le_dist (f := embed o x) (g := embed o y) y
    simpa [Real.dist_eq] using h

/-- A complete metric space has closed image under the embedding. -/
theorem isClosedEmbedding_embed [CompleteSpace X] (o : X) :
    IsClosedEmbedding (embed o) := (isometry_embed o).isClosedEmbedding

end TopologyByExample.MetricBanachEmbedding

end
end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.NormInfinityEmbedding
section _Consolidated_015

/-!
# A bounded embedding with a point at infinity

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.NormInfinity

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Height above the added point at infinity. -/
def height (x : E) : ℝ := (1 + ‖x‖)⁻¹

/-- The normalized graph embedding. -/
def embed (x : E) : E × ℝ := (height x ^ 2 • x, height x)

/-- Recover an original point from a graph point of nonzero height. -/
def recover (z : E × ℝ) : E := (z.2 ^ 2)⁻¹ • z.1

omit [NormedSpace ℝ E] in
/-- Heights are strictly positive. -/
theorem height_pos (x : E) : 0 < height x := by
  unfold height
  positivity

omit [NormedSpace ℝ E] in
/-- Heights do not exceed one. -/
theorem height_le_one (x : E) : height x ≤ 1 := by
  unfold height
  exact inv_le_one_of_one_le₀ (by linarith [norm_nonneg x])

omit [NormedSpace ℝ E] in
/-- The height varies continuously. -/
theorem continuous_height : Continuous (height : E → ℝ) := by
  apply Continuous.inv₀ (continuous_const.add continuous_norm)
  intro x
  change 1 + ‖x‖ ≠ 0
  positivity

/-- The graph embedding is continuous. -/
theorem continuous_embed : Continuous (embed : E → E × ℝ) :=
  ((continuous_height.pow 2).smul continuous_id).prodMk continuous_height

/-- The inverse formula recovers every embedded point. -/
theorem recover_embed (x : E) : recover (embed x) = x := by
  simp [recover, embed, smul_smul, ne_of_gt (height_pos x)]

/-- The graph embedding is injective. -/
theorem embed_injective : Function.Injective (embed : E → E × ℝ) :=
  Function.LeftInverse.injective recover_embed

/-- The added zero point is not in the image. -/
theorem embed_ne_zero (x : E) : embed x ≠ 0 := by
  intro h
  have hh := congrArg Prod.snd h
  exact (ne_of_gt (height_pos x)) hh

/-- The first-coordinate norm is determined by the height. -/
theorem norm_embed_fst (x : E) : ‖(embed x).1‖ = height x - height x ^ 2 := by
  rw [embed, norm_smul, Real.norm_of_nonneg (sq_nonneg _)]
  have hn : 1 + ‖x‖ ≠ 0 := by positivity
  unfold height
  field_simp
  ring

/-- Distance from the added point is exactly the height. -/
theorem norm_embed (x : E) : ‖embed x‖ = height x := by
  rw [Prod.norm_def, norm_embed_fst]
  change max (height x - height x ^ 2) ‖height x‖ = height x
  rw [Real.norm_of_nonneg (height_pos x).le]
  exact max_eq_right (by nlinarith [sq_nonneg (height x)])

/-- The inverse formula is continuous away from height zero. -/
theorem continuousAt_recover {z : E × ℝ} (hz : z.2 ≠ 0) : ContinuousAt recover z :=
  ((continuous_snd.pow 2).continuousAt.inv₀ (pow_ne_zero _ hz)).smul continuous_fst.continuousAt

/-- A nonzero-height point on the graph's norm surface is recovered by the inverse. -/
theorem embed_recover {z : E × ℝ} (hz : z.2 ≠ 0)
    (hs : ‖z.1‖ = z.2 - z.2 ^ 2) : embed (recover z) = z := by
  have ht : 0 < z.2 := by
    have hn := norm_nonneg z.1
    have hsq := sq_nonneg z.2
    rcases lt_trichotomy z.2 0 with h | h | h
    · nlinarith
    · exact (hz h).elim
    · exact h
  have hn : ‖recover z‖ = (z.2 ^ 2)⁻¹ * (z.2 - z.2 ^ 2) := by
    rw [recover, norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr (sq_nonneg _)), hs]
  have hh : height (recover z) = z.2 := by
    rw [height, hn]
    field_simp
    ring
  apply Prod.ext
  · change height (recover z) ^ 2 • ((z.2 ^ 2)⁻¹ • z.1) = z.1
    rw [hh, smul_smul, mul_inv_cancel₀ (pow_ne_zero _ hz), one_smul]
  · exact hh

/-- The embedded set together with its point at infinity. -/
def extension (s : Set E) : Set (E × ℝ) := insert 0 (embed '' s)

/-- Every point of the extension satisfies the same norm equation. -/
theorem norm_eq_of_mem_extension {s : Set E} {z : E × ℝ} (hz : z ∈ extension s) :
    ‖z.1‖ = z.2 - z.2 ^ 2 := by
  rcases hz with rfl | ⟨x, _, rfl⟩
  · simp
  · exact norm_embed_fst x

/-- Adjoining infinity to the normalized image of a closed set gives a closed set. -/
theorem isClosed_extension {s : Set E} (hs : IsClosed s) : IsClosed (extension s) := by
  apply IsSeqClosed.isClosed
  intro f z hf hz
  have hsurface : IsClosed {w : E × ℝ | ‖w.1‖ = w.2 - w.2 ^ 2} :=
    isClosed_eq (continuous_norm.comp continuous_fst) (continuous_snd.sub (continuous_snd.pow 2))
  have he : ‖z.1‖ = z.2 - z.2 ^ 2 :=
    hsurface.mem_of_tendsto hz (Eventually.of_forall fun n ↦ norm_eq_of_mem_extension (hf n))
  by_cases ht : z.2 = 0
  · have hu : z.1 = 0 := norm_eq_zero.mp (by simpa [ht] using he)
    have hz0 : z = 0 := Prod.ext hu ht
    exact Or.inl hz0
  · have hne : ∀ᶠ n in atTop, (f n).2 ≠ 0 :=
      ((continuous_snd.tendsto z).comp hz).eventually (isOpen_ne.mem_nhds ht)
    have hmem : ∀ᶠ n in atTop, recover (f n) ∈ s := by
      filter_upwards [hne] with n hn
      rcases hf n with hzero | ⟨x, hx, heq⟩
      · exact (hn (by simp [hzero])).elim
      · rw [← heq, recover_embed]
        exact hx
    have hr : recover z ∈ s := hs.mem_of_tendsto ((continuousAt_recover ht).tendsto.comp hz) hmem
    exact Or.inr ⟨recover z, hr, embed_recover ht he⟩

end TopologyByExample.NormInfinity

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.PlaneChains
section _Consolidated_016

/-!
# Finite open chains and their nested limits

This is preliminary infrastructure for the crooked-chain construction of a
pseudo-arc. It does not assert that a sequence of crooked refinements exists.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.PseudoArcChains

variable {X : Type*} [TopologicalSpace X]

/-- A nonempty finite chain of open sets. Links need not be connected. -/
structure OpenChain (X : Type*) [TopologicalSpace X] where
  /-- The number of links. -/
  length : ℕ
  /-- A chain has at least one link. -/
  length_pos : 0 < length
  /-- The ordered links. -/
  link : Fin length → Set X
  /-- Each link is open. -/
  isOpen_link : ∀ i, IsOpen (link i)
  /-- Exactly equal or adjacent links meet. -/
  inter_nonempty : ∀ i j, (link i ∩ link j).Nonempty ↔
    i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1

/-- The union of a chain's links. -/
def OpenChain.support (C : OpenChain X) : Set X := ⋃ i, C.link i

/-- The union of a chain is open, without any connectedness assumption. -/
theorem OpenChain.isOpen_support (C : OpenChain X) : IsOpen C.support :=
  isOpen_iUnion C.isOpen_link

/-- Closure refinement requires every fine link's closure to fit in a coarse link. -/
def OpenChain.ClosureRefines (D C : OpenChain X) : Prop :=
  ∀ j, ∃ i, closure (D.link j) ⊆ C.link i

/-- Finiteness upgrades linkwise closure refinement to refinement of the whole union. -/
theorem OpenChain.ClosureRefines.closure_support_subset {D C : OpenChain X}
    (h : D.ClosureRefines C) : closure D.support ⊆ C.support := by
  rw [OpenChain.support, closure_iUnion_of_finite]
  refine iUnion_subset fun j ↦ ?_
  obtain ⟨i, hi⟩ := h j
  exact hi.trans (subset_iUnion C.link i)

/-- The intersection of the unions of a sequence of chains. -/
def limitSet (C : ℕ → OpenChain X) : Set X := ⋂ n, (C n).support

/-- Closure refinement identifies the open-union intersection with a closed-set intersection. -/
theorem limitSet_eq_iInter_closure (C : ℕ → OpenChain X)
    (h : ∀ n, (C (n + 1)).ClosureRefines (C n)) :
    limitSet C = ⋂ n, closure (C n).support := by
  apply Subset.antisymm
  · exact iInter_mono fun _ ↦ subset_closure
  · intro x hx
    exact mem_iInter.mpr fun n ↦ (h n).closure_support_subset (mem_iInter.mp hx (n + 1))

/-- The limit of closure-refining finite chains is closed. -/
theorem isClosed_limitSet (C : ℕ → OpenChain X)
    (h : ∀ n, (C (n + 1)).ClosureRefines (C n)) : IsClosed (limitSet C) := by
  rw [limitSet_eq_iInter_closure C h]
  exact isClosed_iInter fun _ ↦ isClosed_closure

variable {Y : Type*} [MetricSpace Y]

/-- A strict mesh bound stated directly in terms of distances within each link. -/
def OpenChain.HasMesh (C : OpenChain Y) (ε : ℝ) : Prop :=
  ∀ i, ∀ x ∈ C.link i, ∀ y ∈ C.link i, dist x y < ε

/-- A finite chain with bounded mesh has bounded union. -/
theorem OpenChain.HasMesh.isBounded_support {C : OpenChain Y} {ε : ℝ}
    (h : C.HasMesh ε) : Bornology.IsBounded C.support := by
  apply Bornology.isBounded_iUnion.mpr
  intro i
  exact Metric.isBounded_iff.mpr ⟨ε, fun x hx y hy ↦ (h i x hx y hy).le⟩

/-- In a proper metric space, closure refinement and a bounded first mesh give compactness. -/
theorem isCompact_limitSet [ProperSpace Y] (C : ℕ → OpenChain Y) {ε : ℝ}
    (h : ∀ n, (C (n + 1)).ClosureRefines (C n)) (hmesh : (C 0).HasMesh ε) :
    IsCompact (limitSet C) := by
  exact Metric.isCompact_iff_isClosed_bounded.mpr
    ⟨isClosed_limitSet C h, hmesh.isBounded_support.subset (iInter_subset _ 0)⟩

/-- A point retained by every stage lies in the limit. -/
theorem mem_limitSet {C : ℕ → OpenChain X} {x : X}
    (h : ∀ n, x ∈ (C n).support) : x ∈ limitSet C :=
  mem_iInter.mpr h

/-- Each link of a chain is nonempty. -/
theorem OpenChain.nonempty_link (C : OpenChain X) (i : Fin C.length) :
    (C.link i).Nonempty := by
  simpa using (C.inter_nonempty i i).mpr ⟨by omega, by omega⟩

/-- Small links cannot cross two sets separated by more than the mesh. -/
theorem OpenChain.subset_or_subset_of_small_mesh (C : OpenChain Y) {U V : Set Y}
    {ε : ℝ} (hε : 0 < ε) (hmesh : C.HasMesh ε) (hcover : C.support ⊆ U ∪ V)
    (hsep : ∀ x ∈ U, ∀ y ∈ V, ε ≤ dist x y) : C.support ⊆ U ∨ C.support ⊆ V := by
  have hdisjoint : Disjoint U V := by
    refine disjoint_left.mpr fun x hxU hxV ↦ ?_
    have hle : ε ≤ 0 := by simpa only [dist_self] using hsep x hxU x hxV
    exact hε.not_ge hle
  have hsides (i : Fin C.length) : C.link i ⊆ U ∨ C.link i ⊆ V := by
    obtain ⟨x, hx⟩ := C.nonempty_link i
    rcases hcover (mem_iUnion.mpr ⟨i, hx⟩) with hxU | hxV
    · left
      intro y hy
      rcases hcover (mem_iUnion.mpr ⟨i, hy⟩) with hyU | hyV
      · exact hyU
      · exact ((hmesh i x hx y hy).not_ge (hsep x hxU y hyV)).elim
    · right
      intro y hy
      rcases hcover (mem_iUnion.mpr ⟨i, hy⟩) with hyU | hyV
      · exact ((hmesh i y hy x hx).not_ge (hsep y hyU x hxV)).elim
      · exact hyV
  have propagate (S T : Set Y) (hST : Disjoint S T)
      (hs : ∀ i, C.link i ⊆ S ∨ C.link i ⊆ T)
      (hzero : C.link ⟨0, C.length_pos⟩ ⊆ S) : C.support ⊆ S := by
    have hall (n : ℕ) (hn : n < C.length) : C.link ⟨n, hn⟩ ⊆ S := by
      induction n with
      | zero => exact hzero
      | succ n hi =>
        have hn' : n < C.length := by omega
        rcases hs ⟨n + 1, hn⟩ with hS | hT
        · exact hS
        · obtain ⟨x, hxi, hxj⟩ := (C.inter_nonempty ⟨n, hn'⟩ ⟨n + 1, hn⟩).mpr
            ⟨by simp; omega, by simp⟩
          exact (hST.notMem_of_mem_left (hi hn' hxi) (hT hxj)).elim
    exact iUnion_subset fun i ↦ hall i.val i.isLt
  rcases hsides ⟨0, C.length_pos⟩ with hU | hV
  · exact Or.inl (propagate U V hdisjoint hsides hU)
  · exact Or.inr (propagate V U hdisjoint.symm (fun i ↦ (hsides i).symm) hV)

/-- Shrinking closure-refining chains have preconnected limit, even with disconnected links. -/
theorem isPreconnected_limitSet [ProperSpace Y] (C : ℕ → OpenChain Y) {ε₀ : ℝ}
    (hrefine : ∀ n, (C (n + 1)).ClosureRefines (C n))
    (hbound : (C 0).HasMesh ε₀)
    (hfine : ∀ ε > 0, ∃ N, ∀ n, N ≤ n → (C n).HasMesh ε) :
    IsPreconnected (limitSet C) := by
  classical
  have hclosed := isClosed_limitSet C hrefine
  have hcompact := isCompact_limitSet C hrefine hbound
  have hmono : Antitone (fun n ↦ closure (C n).support) := by
    apply antitone_nat_of_succ_le
    intro n
    exact (hrefine n).closure_support_subset.trans subset_closure
  have hcompact' (n : ℕ) : IsCompact (closure (C n).support) :=
    hbound.isBounded_support.isCompact_closure.of_isClosed_subset isClosed_closure
      (hmono (Nat.zero_le n))
  apply (isPreconnected_iff_subset_of_fully_disjoint_closed hclosed).mpr
  intro A B hA hB hcover hAB
  let KA := limitSet C ∩ A
  let KB := limitSet C ∩ B
  have hdisjoint : Disjoint KA KB := hAB.mono inter_subset_right inter_subset_right
  obtain ⟨r, hr, hdis⟩ := hdisjoint.exists_thickenings
    (hcompact.inter_right hA) (hclosed.inter hB)
  let U := Metric.thickening (r / 3) KA
  let V := Metric.thickening (r / 3) KB
  have hthird : 0 < r / 3 := by positivity
  have hthird_le : r / 3 ≤ r := by linarith
  have hU : IsOpen U := Metric.isOpen_thickening
  have hV : IsOpen V := Metric.isOpen_thickening
  have hKA : KA ⊆ U := Metric.self_subset_thickening hthird _
  have hKB : KB ⊆ V := Metric.self_subset_thickening hthird _
  have hUV : Disjoint U V := hdis.mono
    (Metric.thickening_mono hthird_le KA) (Metric.thickening_mono hthird_le KB)
  have hsep : ∀ x ∈ U, ∀ y ∈ V, r / 3 ≤ dist x y := by
    intro x hx y hy
    by_contra! hxy
    obtain ⟨a, ha, hxa⟩ := Metric.mem_thickening_iff.mp hx
    have hya : dist y a < r := by
      have htri := dist_triangle y x a
      rw [dist_comm y x] at htri
      linarith
    exact hdis.notMem_of_mem_left (Metric.mem_thickening_iff.mpr ⟨a, ha, hya⟩)
      (Metric.thickening_mono hthird_le KB hy)
  have hKU : limitSet C ⊆ U ∪ V := by
    intro x hx
    rcases hcover hx with hxA | hxB
    · exact Or.inl (hKA ⟨hx, hxA⟩)
    · exact Or.inr (hKB ⟨hx, hxB⟩)
  obtain ⟨N, hN⟩ := exists_subset_nhds_of_isCompact' hmono.directed_ge hcompact'
    (fun _ ↦ isClosed_closure) ((hU.union hV).mem_nhdsSet.mpr
      (by rwa [← limitSet_eq_iInter_closure C hrefine]))
  obtain ⟨M, hM⟩ := hfine (r / 3) hthird
  let n := max N M
  have hCn : (C n).support ⊆ U ∪ V :=
    subset_closure.trans ((hmono (le_max_left N M)).trans hN)
  rcases (C n).subset_or_subset_of_small_mesh hthird
    (hM n (le_max_right N M)) hCn hsep with hside | hside
  · left
    intro x hx
    rcases hcover hx with hxA | hxB
    · exact hxA
    · exact (hUV.notMem_of_mem_left (hside (mem_iInter.mp hx n)) (hKB ⟨hx, hxB⟩)).elim
  · right
    intro x hx
    rcases hcover hx with hxA | hxB
    · exact (hUV.notMem_of_mem_left (hKA ⟨hx, hxA⟩) (hside (mem_iInter.mp hx n))).elim
    · exact hxB

/-- A retained point makes a shrinking closure-refining chain limit connected. -/
theorem isConnected_limitSet [ProperSpace Y] (C : ℕ → OpenChain Y) {ε₀ : ℝ}
    (hrefine : ∀ n, (C (n + 1)).ClosureRefines (C n))
    (hbound : (C 0).HasMesh ε₀)
    (hfine : ∀ ε > 0, ∃ N, ∀ n, N ≤ n → (C n).HasMesh ε)
    {p : Y} (hp : ∀ n, p ∈ (C n).support) : IsConnected (limitSet C) :=
  ⟨⟨p, mem_limitSet hp⟩, isPreconnected_limitSet C hrefine hbound hfine⟩

end TopologyByExample.PseudoArcChains

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.PlaneChainCharts
section _Consolidated_017

/-!
# Plane charts for finite-chain refinements

A continuous real function can be drawn as the horizontal coordinate of a
plane homeomorphism. The second coordinate records the original parameter,
so repeated horizontal traversals do not cause self-intersections. The chart
fixes both endpoints when the function does.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set NNReal

namespace TopologyByExample.PseudoArcChains

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Transport an open chain by a homeomorphism. -/
def OpenChain.map (C : OpenChain X) (h : X ≃ₜ Y) : OpenChain Y where
  length := C.length
  length_pos := C.length_pos
  link i := h '' C.link i
  isOpen_link i := h.isOpenMap _ (C.isOpen_link i)
  inter_nonempty i j := by
    rw [← image_inter h.injective, image_nonempty]
    exact C.inter_nonempty i j

/-- Transport commutes with the union of a chain. -/
theorem OpenChain.support_map (C : OpenChain X) (h : X ≃ₜ Y) :
    (C.map h).support = h '' C.support := by
  simp only [support, map, image_iUnion]

/-- Successive transports agree with transport by the composite homeomorphism. -/
theorem OpenChain.map_map {Z : Type*} [TopologicalSpace Z]
    (C : OpenChain X) (h : X ≃ₜ Y) (g : Y ≃ₜ Z) :
    (C.map h).map g = C.map (h.trans g) := by
  cases C
  simp only [map]
  congr 1
  funext i
  exact image_image g h _

/-- Homeomorphisms preserve closure refinement. -/
theorem OpenChain.ClosureRefines.map {D C : OpenChain X}
    (hDC : D.ClosureRefines C) (h : X ≃ₜ Y) : (D.map h).ClosureRefines (C.map h) := by
  intro j
  obtain ⟨i, hi⟩ := hDC j
  refine ⟨i, ?_⟩
  change closure (h '' D.link j) ⊆ h '' C.link i
  rw [← h.image_closure]
  exact image_mono hi

/-- Lipschitz charts transfer strict mesh bounds with a positive constant. -/
theorem OpenChain.HasMesh.map {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    {C : OpenChain X} {ε : ℝ} (hmesh : C.HasMesh ε) (h : X ≃ₜ Y)
    {K : ℝ≥0} (hK : 0 < K) (hlip : LipschitzWith K h) :
    (C.map h).HasMesh (K * ε) := by
  rintro i _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  exact (hlip.dist_le_mul x y).trans_lt
    (mul_lt_mul_of_pos_left (hmesh i x hx y hy) (by exact_mod_cast hK))

/-- A plane chart that realizes a prescribed horizontal traversal. -/
def traversalChart (p : ℝ → ℝ) (hp : Continuous p) (ε : ℝ) (hε : ε ≠ 0) :
    (ℝ × ℝ) ≃ₜ (ℝ × ℝ) where
  toFun z := (p z.1 + z.2, ε * (z.1 - p z.1 - z.2))
  invFun z := (z.1 + z.2 / ε, z.1 - p (z.1 + z.2 / ε))
  left_inv := by
    rintro ⟨t, s⟩
    have ht : p t + s + ε * (t - p t - s) / ε = t := by
      field_simp
      ring
    simp only [ht, Prod.mk.injEq]
    exact ⟨trivial, by ring⟩
  right_inv := by
    rintro ⟨x, y⟩
    apply Prod.ext
    · dsimp
      ring
    · dsimp
      field_simp
      ring
  continuous_toFun := ((hp.comp continuous_fst).add continuous_snd).prodMk
    (continuous_const.mul ((continuous_fst.sub (hp.comp continuous_fst)).sub continuous_snd))
  continuous_invFun := (continuous_fst.add (continuous_snd.div_const ε)).prodMk
    (continuous_fst.sub (hp.comp (continuous_fst.add (continuous_snd.div_const ε))))

/-- A traversal fixing zero gives a chart fixing the left endpoint. -/
@[simp] theorem traversalChart_zero (p : ℝ → ℝ) (hp : Continuous p)
    {ε : ℝ} (hε : ε ≠ 0) (hp₀ : p 0 = 0) :
    traversalChart p hp ε hε (0, 0) = (0, 0) := by
  simp [traversalChart, hp₀]

/-- A traversal fixing one gives a chart fixing the right endpoint. -/
@[simp] theorem traversalChart_one (p : ℝ → ℝ) (hp : Continuous p)
    {ε : ℝ} (hε : ε ≠ 0) (hp₁ : p 1 = 1) :
    traversalChart p hp ε hε (1, 0) = (1, 0) := by
  simp [traversalChart, hp₁]

/-- The central arc of the chart follows the given traversal horizontally. -/
theorem traversalChart_axis (p : ℝ → ℝ) (hp : Continuous p)
    {ε : ℝ} (hε : ε ≠ 0) (t : ℝ) :
    traversalChart p hp ε hε (t, 0) = (p t, ε * (t - p t)) := by
  simp [traversalChart]

/-- A Lipschitz horizontal traversal yields a Lipschitz plane chart. -/
theorem lipschitz_traversalChart (p : ℝ → ℝ) (hp : Continuous p)
    {K : ℝ≥0} (hK : LipschitzWith K p) {ε : ℝ} (hε : ε ≠ 0) :
    LipschitzWith (max (K + 1) (‖ε‖₊ * (1 + K + 1))) (traversalChart p hp ε hε) := by
  have hfirst : LipschitzWith K (fun z : ℝ × ℝ ↦ p z.1) := by
    simpa only [mul_one, Function.comp_def] using hK.comp LipschitzWith.prod_fst
  have hx := hfirst.add LipschitzWith.prod_snd
  have hy := (lipschitzWith_smul ε).comp
    ((LipschitzWith.prod_fst.sub hfirst).sub LipschitzWith.prod_snd)
  exact hx.prodMk hy

/-- A bounded traversal gives a thin tube around the unit interval. -/
theorem traversalChart_mem_tube (p : ℝ → ℝ) (hp : Continuous p)
    {ε η t s : ℝ} (hε : 0 < ε) (ht : t ∈ Icc (0 : ℝ) 1)
    (hpt : p t ∈ Icc (0 : ℝ) 1) (hs : |s| < η) :
    let z := traversalChart p hp ε hε.ne' (t, s)
    z.1 ∈ Ioo (-η) (1 + η) ∧ |z.2| < ε * (1 + η) := by
  dsimp [traversalChart]
  have hs' := abs_lt.mp hs
  constructor
  · constructor <;> linarith [ht.1, ht.2, hpt.1, hpt.2, hs'.1, hs'.2]
  · rw [abs_mul, abs_of_pos hε]
    apply mul_lt_mul_of_pos_left _ hε
    apply abs_lt.mpr
    constructor <;> linarith [ht.1, ht.2, hpt.1, hpt.2, hs'.1, hs'.2]

end TopologyByExample.PseudoArcChains

end
end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.MetricCrookedChains
section _Consolidated_018

/-!
# Metric crookedness and hereditary indecomposability

Metric crookedness asks for ordered return links uniformly close to the two
endpoint links. Arbitrarily small such covers force intersecting subcontinua
to be nested. This is a sufficient metric formulation; it is not a definition
of crookedness relative to a specified coarser chain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.PseudoArcChains

variable {X : Type*} [TopologicalSpace X]

/-- A connected subset meeting two links meets every link between them, including endpoints. -/
theorem OpenChain.inter_nonempty_of_between (C : OpenChain X) {A : Set X}
    (hA : IsPreconnected A) (hAC : A ⊆ C.support) {i j k : Fin C.length}
    (hik : i ≤ k) (hkj : k ≤ j) (hi : (A ∩ C.link i).Nonempty)
    (hj : (A ∩ C.link j).Nonempty) : (A ∩ C.link k).Nonempty := by
  classical
  by_cases hki : k = i
  · simpa only [hki] using hi
  by_cases hkj' : k = j
  · simpa only [hkj'] using hj
  have hik' : i < k := lt_of_le_of_ne hik (Ne.symm hki)
  have hkj'' : k < j := lt_of_le_of_ne hkj hkj'
  by_contra hn
  let L := ⋃ a : Fin C.length, ⋃ (_ : a < k), C.link a
  let R := ⋃ a : Fin C.length, ⋃ (_ : k < a), C.link a
  have hL : IsOpen L := isOpen_iUnion fun a ↦ isOpen_iUnion fun _ ↦ C.isOpen_link a
  have hR : IsOpen R := isOpen_iUnion fun a ↦ isOpen_iUnion fun _ ↦ C.isOpen_link a
  have hdis : Disjoint L R := by
    apply disjoint_left.mpr
    intro x hxL hxR
    obtain ⟨a, hak, hxa⟩ := mem_iUnion₂.mp hxL
    obtain ⟨b, hkb, hxb⟩ := mem_iUnion₂.mp hxR
    have hab := (C.inter_nonempty a b).mp ⟨x, hxa, hxb⟩
    have ha : a.val < k.val := hak
    have hb : k.val < b.val := hkb
    omega
  have hcover : A ⊆ L ∪ R := by
    intro x hx
    obtain ⟨a, hxa⟩ := mem_iUnion.mp (hAC hx)
    rcases lt_trichotomy a k with hak | rfl | hka
    · exact Or.inl (mem_iUnion₂.mpr ⟨a, hak, hxa⟩)
    · exact (hn ⟨x, hx, hxa⟩).elim
    · exact Or.inr (mem_iUnion₂.mpr ⟨a, hka, hxa⟩)
  obtain ⟨x, hxA, hxi⟩ := hi
  obtain ⟨y, hyA, hyj⟩ := hj
  obtain ⟨z, _, hzL, hzR⟩ := hA L R hL hR hcover
    ⟨x, hxA, mem_iUnion₂.mpr ⟨i, hik', hxi⟩⟩
    ⟨y, hyA, mem_iUnion₂.mpr ⟨j, hkj'', hyj⟩⟩
  exact hdis.notMem_of_mem_left hzL hzR

variable {Y : Type*} [MetricSpace Y]

/-- Every ordered passage has two return links close to its endpoint links in reversed order. -/
def OpenChain.MetricCrooked (C : OpenChain Y) (ε : ℝ) : Prop :=
  ∀ i j : Fin C.length, i ≤ j → ∃ k l : Fin C.length,
    i ≤ k ∧ k ≤ l ∧ l ≤ j ∧
      (∀ x ∈ C.link k, ∀ y ∈ C.link j, dist x y < ε) ∧
      (∀ x ∈ C.link l, ∀ y ∈ C.link i, dist x y < ε)

/-- Metric crookedness also bounds the mesh, by taking the two endpoint links equal. -/
theorem OpenChain.MetricCrooked.hasMesh {C : OpenChain Y} {ε : ℝ}
    (h : C.MetricCrooked ε) : C.HasMesh ε := by
  intro i
  obtain ⟨k, l, hik, hkl, hli, hk, _⟩ := h i i le_rfl
  have hki : k = i := le_antisymm (hkl.trans hli) hik
  simpa only [hki] using hk

/-- Increasing the error bound preserves metric crookedness. -/
theorem OpenChain.MetricCrooked.mono {C : OpenChain Y} {ε δ : ℝ}
    (h : C.MetricCrooked ε) (hεδ : ε ≤ δ) : C.MetricCrooked δ := by
  intro i j hij
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := h i j hij
  exact ⟨k, l, hik, hkl, hlj, fun x hx y hy ↦ (hk x hx y hy).trans_le hεδ,
    fun x hx y hy ↦ (hl x hx y hy).trans_le hεδ⟩

/-- A Lipschitz change of coordinates rescales the metric crookedness bound. -/
theorem OpenChain.MetricCrooked.map {Z : Type*} [MetricSpace Z] {C : OpenChain Y} {ε : ℝ}
    (h : C.MetricCrooked ε) (g : Y ≃ₜ Z) {K : NNReal} (hK : 0 < K)
    (hlip : LipschitzWith K g) : (C.map g).MetricCrooked (K * ε) := by
  intro i j hij
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := h i j hij
  refine ⟨k, l, hik, hkl, hlj, ?_, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact (hlip.dist_le_mul x y).trans_lt
      (mul_lt_mul_of_pos_left (hk x hx y hy) (by exact_mod_cast hK))
  · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact (hlip.dist_le_mul x y).trans_lt
      (mul_lt_mul_of_pos_left (hl x hx y hy) (by exact_mod_cast hK))

/-- Intersecting connected sets crossing a crooked chain approach one another's endpoint. -/
theorem OpenChain.MetricCrooked.near_endpoint {C : OpenChain Y} {ε : ℝ}
    (h : C.MetricCrooked ε) {A B : Set Y}
    (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hAC : A ⊆ C.support) (hBC : B ⊆ C.support) (hAB : (A ∩ B).Nonempty)
    {i j : Fin C.length} (hij : i ≤ j)
    {x y : Y} (hxA : x ∈ A) (hxi : x ∈ C.link i) (hyB : y ∈ B) (hyj : y ∈ C.link j) :
    (∃ a ∈ A, dist a y < ε) ∨ ∃ b ∈ B, dist b x < ε := by
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := h i j hij
  obtain ⟨z, hzA, hzB⟩ := hAB
  obtain ⟨r, hzr⟩ := mem_iUnion.mp (hAC hzA)
  by_cases hkr : k ≤ r
  · obtain ⟨a, haA, hak⟩ := C.inter_nonempty_of_between hA hAC hik hkr
      ⟨x, hxA, hxi⟩ ⟨z, hzA, hzr⟩
    exact Or.inl ⟨a, haA, hk a hak y hyj⟩
  · have hrl : r ≤ l := (le_of_not_ge hkr).trans hkl
    obtain ⟨b, hbB, hbl⟩ := C.inter_nonempty_of_between hB hBC hrl hlj
      ⟨z, hzB, hzr⟩ ⟨y, hyB, hyj⟩
    exact Or.inr ⟨b, hbB, hl b hbl x hxi⟩

/-- Arbitrarily crooked chain covers force any two intersecting subcontinua to be nested. -/
theorem nested_subcontinua_of_metricCrooked {K : Set Y} (C : ℕ → OpenChain Y)
    (hcover : ∀ n, K ⊆ (C n).support)
    (hcrooked : ∀ ε > 0, ∃ n, (C n).MetricCrooked ε)
    {A B : Set Y} (hAcompact : IsCompact A) (hA : IsPreconnected A)
    (hBcompact : IsCompact B) (hB : IsPreconnected B)
    (hAK : A ⊆ K) (hBK : B ⊆ K) (hAB : (A ∩ B).Nonempty) : A ⊆ B ∨ B ⊆ A := by
  classical
  by_contra! hn
  obtain ⟨x, hxA, hxB⟩ := Set.not_subset.mp hn.1
  obtain ⟨y, hyB, hyA⟩ := Set.not_subset.mp hn.2
  obtain ⟨r, hr, hrball⟩ := Metric.isOpen_iff.mp hBcompact.isClosed.isOpen_compl x hxB
  obtain ⟨s, hs, hsball⟩ := Metric.isOpen_iff.mp hAcompact.isClosed.isOpen_compl y hyA
  obtain ⟨n, hCn⟩ := hcrooked (min r s) (lt_min hr hs)
  have hAC : A ⊆ (C n).support := hAK.trans (hcover n)
  have hBC : B ⊆ (C n).support := hBK.trans (hcover n)
  obtain ⟨i, hxi⟩ := mem_iUnion.mp (hAC hxA)
  obtain ⟨j, hyj⟩ := mem_iUnion.mp (hBC hyB)
  have hnear : (∃ a ∈ A, dist a y < min r s) ∨ ∃ b ∈ B, dist b x < min r s := by
    rcases le_total i j with hij | hji
    · exact hCn.near_endpoint hA hB hAC hBC hAB hij hxA hxi hyB hyj
    · exact (hCn.near_endpoint hB hA hBC hAC (by simpa [inter_comm] using hAB)
        hji hyB hyj hxA hxi).symm
  rcases hnear with ⟨a, haA, ha⟩ | ⟨b, hbB, hb⟩
  · exact hsball (ha.trans_le (min_le_right r s)) haA
  · exact hrball (hb.trans_le (min_le_left r s)) hbB

/-- Every subcontinuum of an arbitrarily crooked chain-covered set is indecomposable. -/
theorem indecomposable_subcontinuum_of_metricCrooked {K : Set Y} (C : ℕ → OpenChain Y)
    (hcover : ∀ n, K ⊆ (C n).support)
    (hcrooked : ∀ ε > 0, ∃ n, (C n).MetricCrooked ε)
    {S A B : Set Y} (hS : IsPreconnected S) (hSK : S ⊆ K)
    (hAcompact : IsCompact A) (hA : IsPreconnected A)
    (hBcompact : IsCompact B) (hB : IsPreconnected B) (hunion : S = A ∪ B) :
    S = A ∨ S = B := by
  have hAS : A ⊆ S := hunion ▸ subset_union_left
  have hBS : B ⊆ S := hunion ▸ subset_union_right
  rcases (A ∩ B).eq_empty_or_nonempty with hempty | hnonempty
  · have hdis : Disjoint A B := disjoint_iff_inter_eq_empty.mpr hempty
    have hsplit := (isPreconnected_iff_subset_of_disjoint_closed.mp hS)
      A B hAcompact.isClosed hBcompact.isClosed (by rw [hunion])
      (by simp [hempty])
    exact hsplit.imp (fun h ↦ h.antisymm hAS) (fun h ↦ h.antisymm hBS)
  · rcases nested_subcontinua_of_metricCrooked C hcover hcrooked
      hAcompact hA hBcompact hB (hAS.trans hSK) (hBS.trans hSK) hnonempty with h | h
    · exact Or.inr (hunion.trans (union_eq_right.mpr h))
    · exact Or.inl (hunion.trans (union_eq_left.mpr h))

end TopologyByExample.PseudoArcChains

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.Realcompact
section _Consolidated_019

/-!
# Realcompact spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Evaluation at a point, with one coordinate for each continuous real function. -/
def realEvaluation (x : X) (f : C(X, ℝ)) : ℝ := f x

/-- The evaluation map into the product of real lines is continuous. -/
theorem continuous_realEvaluation : Continuous (realEvaluation (X := X)) :=
  continuous_pi fun f => f.continuous

/-- A space is realcompact when its evaluation map into a power of the reals
is a closed embedding. -/
class RealcompactSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The canonical evaluation map is a closed embedding. -/
  isClosedEmbedding_realEvaluation : IsClosedEmbedding (realEvaluation (X := X))

/-- A closed embedding into any power of the reals makes a space realcompact. -/
theorem RealcompactSpace.of_isClosedEmbedding {ι : Type*} {f : X → ι → ℝ}
    (hf : IsClosedEmbedding f) : RealcompactSpace X := by
  let g : (C(X, ℝ) → ℝ) → ι → ℝ := fun z i => z ⟨fun x => f x i,
    (continuous_apply i).comp hf.continuous⟩
  have hg : Continuous g := continuous_pi fun i => continuous_apply _
  have hgf : IsClosedEmbedding (g ∘ realEvaluation) := hf
  have hp := isProperMap_of_comp_of_t2 continuous_realEvaluation hg hgf.isProperMap
  exact ⟨.of_continuous_injective_isClosedMap continuous_realEvaluation
    (Function.Injective.of_comp hgf.injective) hp.isClosedMap⟩

/-- A space is realcompact exactly when it embeds as a closed subspace of a power of ℝ. -/
theorem realcompactSpace_iff_exists_closedEmbedding :
    RealcompactSpace X ↔ ∃ (ι : Type u) (f : X → ι → ℝ), IsClosedEmbedding f := by
  constructor
  · intro h
    exact ⟨C(X, ℝ), realEvaluation, h.isClosedEmbedding_realEvaluation⟩
  · rintro ⟨ι, f, hf⟩
    exact RealcompactSpace.of_isClosedEmbedding hf

/-- Realcompact spaces are completely regular and T₀. -/
instance RealcompactSpace.t35Space [RealcompactSpace X] : T35Space X :=
  RealcompactSpace.isClosedEmbedding_realEvaluation.isEmbedding.t35Space

/-- A closed subspace of a realcompact space is realcompact. -/
theorem RealcompactSpace.of_closedEmbedding [RealcompactSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f) : RealcompactSpace X :=
  RealcompactSpace.of_isClosedEmbedding
    (RealcompactSpace.isClosedEmbedding_realEvaluation.comp hf)

/-- Realcompactness is invariant under homeomorphisms. -/
theorem Homeomorph.realcompactSpace_iff (h : X ≃ₜ Y) :
    RealcompactSpace X ↔ RealcompactSpace Y := by
  constructor
  · intro hx
    let := hx
    exact RealcompactSpace.of_closedEmbedding h.symm.isClosedEmbedding
  · intro hy
    let := hy
    exact RealcompactSpace.of_closedEmbedding h.isClosedEmbedding

/-- A closed subset of a realcompact space is realcompact. -/
theorem IsClosed.realcompactSpace [RealcompactSpace X] {s : Set X} (hs : IsClosed s) :
    RealcompactSpace s :=
  RealcompactSpace.of_closedEmbedding hs.isClosedEmbedding_subtypeVal

/-- Every power of the real line is realcompact. -/
instance RealcompactSpace.realPower {ι : Type*} : RealcompactSpace (ι → ℝ) :=
  RealcompactSpace.of_isClosedEmbedding IsClosedEmbedding.id

/-- The real line is realcompact. -/
instance RealcompactSpace.real : RealcompactSpace ℝ := by
  let f : ℝ → Unit → ℝ := fun x _ => x
  have hf : Continuous f := continuous_pi fun _ => continuous_id
  have hg : Continuous (fun z : Unit → ℝ => z ()) := continuous_apply ()
  have hinv : Function.LeftInverse (fun z : Unit → ℝ => z ()) f := fun _ => rfl
  exact RealcompactSpace.of_isClosedEmbedding (hinv.isClosedEmbedding hg hf)

/-- Arbitrary products of realcompact spaces are realcompact. -/
instance RealcompactSpace.pi {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, RealcompactSpace (Z i)] : RealcompactSpace (∀ i, Z i) := by
  let e : (∀ i, C(Z i, ℝ) → ℝ) ≃ₜ ((Σ i, C(Z i, ℝ)) → ℝ) :=
    { toFun := fun z p => z p.1 p.2
      invFun := fun z i f => z ⟨i, f⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      continuous_toFun := continuous_pi fun p =>
        (continuous_apply p.2).comp (continuous_apply p.1)
      continuous_invFun := continuous_pi fun i => continuous_pi fun f =>
        continuous_apply (⟨i, f⟩ : Σ i, C(Z i, ℝ)) }
  exact RealcompactSpace.of_isClosedEmbedding (e.isClosedEmbedding.comp
    (IsClosedEmbedding.piMap fun i => RealcompactSpace.isClosedEmbedding_realEvaluation))

/-- A binary product of realcompact spaces is realcompact. -/
instance RealcompactSpace.prod [RealcompactSpace X] [RealcompactSpace Y] :
    RealcompactSpace (X × Y) := by
  have hx := RealcompactSpace.isClosedEmbedding_realEvaluation (X := X)
  have hy := RealcompactSpace.isClosedEmbedding_realEvaluation (X := Y)
  have hp := hx.isProperMap.prodMap hy.isProperMap
  have he := hx.isEmbedding.prodMap hy.isEmbedding
  have hc := IsClosedEmbedding.of_isEmbedding_isClosedMap he hp.isClosedMap
  exact RealcompactSpace.of_isClosedEmbedding
    (Homeomorph.sumArrowHomeomorphProdArrow.symm.isClosedEmbedding.comp hc)

/-- Compact Hausdorff spaces are realcompact. -/
instance RealcompactSpace.of_compactSpace [CompactSpace X] [T2Space X] : RealcompactSpace X := by
  refine ⟨continuous_realEvaluation.isClosedEmbedding ?_⟩
  intro x y hxy
  by_contra hn
  obtain ⟨f, hf, hne⟩ := separatesPoints_continuous_of_t35Space hn
  exact hne (congrFun hxy ⟨f, hf⟩)

/-- A pseudocompact realcompact space is compact. -/
theorem RealcompactSpace.compactSpace [RealcompactSpace X] [PseudocompactSpace X] :
    CompactSpace X := by
  classical
  choose a ha using fun f : C(X, ℝ) => PseudocompactSpace.bddBelow_range f
  choose b hb using fun f : C(X, ℝ) => PseudocompactSpace.bddAbove_range f
  let K : Set (C(X, ℝ) → ℝ) := Set.pi univ fun f => Icc (a f) (b f)
  have hK : IsCompact K := isCompact_univ_pi fun _ => isCompact_Icc
  have hpre : realEvaluation (X := X) ⁻¹' K = univ := by
    ext x
    simp only [K, mem_preimage, mem_pi, mem_univ, true_implies, mem_Icc, iff_true]
    intro f
    exact ⟨ha f (mem_range_self x), hb f (mem_range_self x)⟩
  apply isCompact_univ_iff.mp
  rw [← hpre]
  exact RealcompactSpace.isClosedEmbedding_realEvaluation.isCompact_preimage hK

/-- For a realcompact space, compactness is equivalent to pseudocompactness. -/
theorem RealcompactSpace.compactSpace_iff_pseudocompactSpace [RealcompactSpace X] :
    CompactSpace X ↔ PseudocompactSpace X := by
  constructor
  · intro h
    let := h
    infer_instance
  · intro h
    let := h
    exact RealcompactSpace.compactSpace

end TopologyByExample

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.HewittRealcompactification
section _Consolidated_020

/-!
# The Hewitt realcompactification by real evaluation

The closure of the real evaluation image is always realcompact. For Tychonoff
spaces the evaluation map embeds the original space densely in this closure.
A dense C-embedding into a realcompact space identifies that space with this
closure, with the original points preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Evaluation is an embedding for every Tychonoff space. -/
theorem isEmbedding_realEvaluation [T35Space X] : IsEmbedding (realEvaluation (X := X)) := by
  refine ⟨isInducing_iff_nhds.2 ?_, ?_⟩
  · intro x
    apply le_antisymm
    · rw [← map_le_iff_le_comap]
      exact continuous_realEvaluation.continuousAt
    · simp_rw [le_nhds_iff, ((nhds_basis_opens _).comap _).mem_iff, and_assoc]
      intro U hxU hU
      obtain ⟨f, hf, hfx, hfU⟩ :=
        CompletelyRegularSpace.completely_regular_isOpen x U hU hxU
      let g : C(X, ℝ) := ⟨fun y ↦ (f y : ℝ), continuous_subtypeVal.comp hf⟩
      refine ⟨{z | z g ≠ 1}, ?_, isOpen_ne_fun (continuous_apply g) continuous_const, ?_⟩
      · change (f x : ℝ) ≠ 1
        rw [hfx]
        norm_num
      · intro y hy
        by_contra hyU
        apply hy
        change (f y : ℝ) = 1
        rw [hfU hyU]
        rfl
  · intro x y hxy
    by_contra hn
    obtain ⟨f, hf, hne⟩ := separatesPoints_continuous_of_t35Space hn
    exact hne (congrFun hxy ⟨f, hf⟩)

/-- The closure of the image under evaluation at all continuous real functions. -/
def HewittRealcompactification (X : Type u) [TopologicalSpace X] : Type u :=
  ↥(closure (range (realEvaluation (X := X))))

namespace HewittRealcompactification

instance : TopologicalSpace (HewittRealcompactification X) := inferInstanceAs
  (TopologicalSpace ↥(closure (range (realEvaluation (X := X)))))

instance : RealcompactSpace (HewittRealcompactification X) :=
  IsClosed.realcompactSpace isClosed_closure

/-- The canonical map into the closure of real evaluation. -/
def unit (x : X) : HewittRealcompactification X :=
  ⟨realEvaluation x, subset_closure (mem_range_self x)⟩

/-- The canonical map is continuous. -/
theorem continuous_unit : Continuous (unit : X → HewittRealcompactification X) :=
  continuous_realEvaluation.subtype_mk _

/-- A Tychonoff space embeds into its Hewitt realcompactification. -/
theorem isEmbedding_unit [T35Space X] :
    IsEmbedding (unit : X → HewittRealcompactification X) :=
  IsEmbedding.of_comp continuous_unit continuous_subtypeVal isEmbedding_realEvaluation

/-- The canonical image is dense. -/
theorem denseRange_unit : DenseRange (unit : X → HewittRealcompactification X) := by
  have hd : DenseRange (inclusion subset_closure : range (realEvaluation (X := X)) →
      closure (range (realEvaluation (X := X)))) :=
    (denseRange_inclusion_iff subset_closure).2 subset_rfl
  exact hd.comp rangeFactorization_surjective.denseRange (continuous_inclusion subset_closure)

/-- Real coordinates extend every original continuous real-valued function. -/
def extend (f : C(X, ℝ)) : C(HewittRealcompactification X, ℝ) :=
  ⟨fun z ↦ z.val f, (continuous_apply f).comp continuous_subtypeVal⟩

/-- A coordinate extension takes the prescribed values on original points. -/
theorem extend_unit (f : C(X, ℝ)) (x : X) : extend f (unit x) = f x := rfl

section Identification

variable (i : X → Y) (hi : Continuous i) (hd : DenseRange i)
    (E : C(X, ℝ) → C(Y, ℝ)) (hE : ∀ f x, E f (i x) = f x)

/-- Evaluate all chosen extensions on the candidate realcompactification. -/
def comparison (y : Y) (f : C(X, ℝ)) : ℝ := E f y

/-- The comparison map is continuous coordinatewise. -/
theorem continuous_comparison : Continuous (comparison E) :=
  continuous_pi fun f ↦ (E f).continuous

include hE in
/-- The comparison agrees with original evaluation on the dense subspace. -/
theorem comparison_comp : comparison E ∘ i = realEvaluation := by
  funext x f
  exact hE f x

include hi hd hE in
/-- A realcompact candidate with continuous real extensions embeds as a closed
subspace of the original evaluation power. -/
theorem isClosedEmbedding_comparison [RealcompactSpace Y] :
    IsClosedEmbedding (comparison E) := by
  let restrict (f : C(Y, ℝ)) : C(X, ℝ) := f.comp ⟨i, hi⟩
  have hext (f : C(Y, ℝ)) : E (restrict f) = f := by
    apply ContinuousMap.coe_injective
    exact hd.equalizer (E (restrict f)).continuous f.continuous
      (funext fun x ↦ hE (restrict f) x)
  let g : (C(X, ℝ) → ℝ) → C(Y, ℝ) → ℝ := fun z f ↦ z (restrict f)
  have hg : Continuous g := continuous_pi fun f ↦ continuous_apply (restrict f)
  have he : g ∘ comparison E = realEvaluation (X := Y) := by
    funext y f
    exact congrArg (fun k : C(Y, ℝ) ↦ k y) (hext f)
  have hgf : IsClosedEmbedding (g ∘ comparison E) :=
    he ▸ RealcompactSpace.isClosedEmbedding_realEvaluation
  have hp := isProperMap_of_comp_of_t2 (continuous_comparison E) hg hgf.isProperMap
  exact .of_continuous_injective_isClosedMap (continuous_comparison E)
    (Function.Injective.of_comp hgf.injective) hp.isClosedMap

include hi hd hE in
/-- The comparison image is exactly the closure of original evaluation. -/
theorem range_comparison [RealcompactSpace Y] :
    range (comparison E) = closure (range (realEvaluation (X := X))) := by
  apply Subset.antisymm
  · have h := (continuous_comparison E).range_subset_closure_image_dense hd
    simpa only [← range_comp, comparison_comp i E hE] using h
  · apply closure_minimal
    · rw [← comparison_comp i E hE]
      exact range_comp_subset_range _ _
    · exact (isClosedEmbedding_comparison i hi hd E hE).isClosed_range

/-- A dense C-embedding into a realcompact space identifies the candidate with
the Hewitt realcompactification. -/
def homeomorph [RealcompactSpace Y] : Y ≃ₜ HewittRealcompactification X :=
  (isClosedEmbedding_comparison i hi hd E hE).isEmbedding.toHomeomorph.trans
    (Homeomorph.setCongr (range_comparison i hi hd E hE))

/-- The identification fixes every original point. -/
theorem homeomorph_apply_inclusion [RealcompactSpace Y] (x : X) :
    homeomorph i hi hd E hE (i x) = unit x := by
  apply Subtype.ext
  exact congrFun (comparison_comp i E hE) x

end Identification
end HewittRealcompactification
end TopologyByExample

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.ScatteredMetricGDelta
section _Consolidated_021

/-!
# Scattered subspaces of metric spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology Metric TopologicalSpace
namespace TopologyByExample

/-- A metric subspace with neighbourhoods strictly decreasing a well-founded relation
is a countable intersection of open sets in its ambient space. -/
theorem isGδ_of_wellFounded_neighbourhoods {Y : Type*} [MetricSpace Y] {A : Set Y}
    {r : A → A → Prop} (hwell : WellFounded r) (ε : A → ℝ) (hε : ∀ x, 0 < ε x)
    (hlocal : ∀ x y : A, y ≠ x → dist (y : Y) x < ε x → r y x) : IsGδ A := by
  let U : ℕ → Set Y := fun n ↦ ⋃ x : A, ball (x : Y) (min (ε x) (1 / (n + 1 : ℝ)))
  have hEq : A = ⋂ n, U n := by
    apply Subset.antisymm
    · intro z hz
      apply mem_iInter.mpr
      intro n
      apply mem_iUnion.mpr
      refine ⟨⟨z, hz⟩, ?_⟩
      exact mem_ball_self (lt_min (hε _) (by positivity))
    · intro z hz
      by_contra hzA
      let B : Set A := {x | dist z (x : Y) < ε x}
      have hB : B.Nonempty := by
        obtain ⟨x, hx⟩ := mem_iUnion.mp (mem_iInter.mp hz 0)
        refine ⟨x, ?_⟩
        change dist z (x : Y) < ε x
        exact lt_of_lt_of_le (show dist z (x : Y) < min (ε x) _ from hx)
          (min_le_left _ _)
      obtain ⟨x, hx, hmin⟩ := hwell.has_min B hB
      have hxz : z ≠ (x : Y) := fun h ↦ hzA (h ▸ x.property)
      have hd : 0 < dist z (x : Y) := dist_pos.mpr hxz
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt
        (lt_min (sub_pos.mpr hx) hd)
      obtain ⟨y, hy⟩ := mem_iUnion.mp (mem_iInter.mp hz n)
      have hyB : y ∈ B := by
        change dist z (y : Y) < ε y
        exact lt_of_lt_of_le (show dist z (y : Y) < min (ε y) _ from hy)
          (min_le_left _ _)
      have hyz : dist z (y : Y) < 1 / (n + 1 : ℝ) :=
        lt_of_lt_of_le hy (min_le_right _ _)
      have hyx : y ≠ x := by
        intro he
        have hsmall := lt_of_lt_of_le hn (min_le_right _ _)
        rw [he] at hyz
        linarith
      have hnear : dist (y : Y) x < ε x := by
        have hsmall := lt_of_lt_of_le hn (min_le_left _ _)
        have htri := dist_triangle (y : Y) z (x : Y)
        rw [dist_comm (y : Y) z] at htri
        linarith
      exact hmin y hyB (hlocal x y hyx hnear)
  rw [hEq]
  exact IsGδ.iInter_of_isOpen (fun _ ↦ isOpen_iUnion (fun _ ↦ isOpen_ball))

/-- A point absent from a transfinite derivative disappears at a successor stage. -/
theorem exists_derivative_exit {X : Type*} [TopologicalSpace X] (x : X) :
    ∀ a : Ordinal, x ∉ iteratedDerivedSet (univ : Set X) a →
      ∃ b : Ordinal, x ∈ iteratedDerivedSet (univ : Set X) b ∧
        x ∉ iteratedDerivedSet (univ : Set X) (b + 1) := by
  intro a
  induction a using Ordinal.limitRecOn with
  | zero => simp only [iteratedDerivedSet_zero, mem_univ, not_true_eq_false, false_implies]
  | add_one a ih =>
    intro hx
    by_cases ha : x ∈ iteratedDerivedSet (univ : Set X) a
    · exact ⟨a, ha, hx⟩
    · exact ih ha
  | limit a ha ih =>
    intro hx
    rw [iteratedDerivedSet_limit ha] at hx
    simp only [mem_iInter, not_forall] at hx
    obtain ⟨b, hb, hxb⟩ := hx
    exact ih b hb hxb

/-- Every point of a scattered space is isolated at some derivative stage. -/
theorem exists_isolated_derivative_stage {X : Type*} [TopologicalSpace X]
    [ScatteredSpace X] (x : X) :
    ∃ a : Ordinal, x ∈ iteratedDerivedSet (univ : Set X) a ∧
      ¬AccPt x (Filter.principal (iteratedDerivedSet (univ : Set X) a)) := by
  obtain ⟨a, ha⟩ := iteratedDerivedSet_mem_fixedPoints (univ : Set X)
  have hp : Preperfect (iteratedDerivedSet (univ : Set X) a) :=
    preperfect_iff_eq_relDerivedSet.mpr (Function.mem_fixedPoints_iff.mp ha).symm
  have hempty := ScatteredSpace.eq_empty_of_preperfect _ hp
  obtain ⟨b, hb, hb'⟩ := exists_derivative_exit x a (by rw [hempty]; exact notMem_empty x)
  refine ⟨b, hb, ?_⟩
  intro hacc
  apply hb'
  rw [iteratedDerivedSet_succ]
  exact ⟨hacc, hb⟩

/-- A scattered metric space has neighbourhoods decreasing a well-founded relation. -/
theorem exists_wellFounded_metric_neighbourhoods {X : Type*} [MetricSpace X]
    [ScatteredSpace X] :
    ∃ r : X → X → Prop, WellFounded r ∧ ∃ ε : X → ℝ,
      (∀ x, 0 < ε x) ∧ ∀ x y, y ≠ x → dist y x < ε x → r y x := by
  classical
  choose rank hmem hisol using (exists_isolated_derivative_stage (X := X))
  have hn (x : X) : ∃ ε > 0, ∀ y, y ≠ x → dist y x < ε → rank y < rank x := by
    have hi := hisol x
    rw [accPt_iff_nhds] at hi
    push Not at hi
    obtain ⟨U, hU, hUx⟩ := hi
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    refine ⟨ε, hε, fun y hy hd ↦ ?_⟩
    by_contra hlt
    have hym := iteratedDerivedSet_antitone (univ : Set X) (le_of_not_gt hlt) (hmem y)
    exact hy (hUx y ⟨hball hd, hym⟩)
  choose ε hε hlocal using hn
  exact ⟨fun y x ↦ rank y < rank x, InvImage.wf rank wellFounded_lt, ε, hε, hlocal⟩

/-- Every scattered subspace of a metric space is a countable intersection of open sets. -/
theorem isGδ_of_scatteredSpace {Y : Type*} [MetricSpace Y] (A : Set Y)
    [ScatteredSpace A] : IsGδ A := by
  obtain ⟨r, hr, ε, hε, hlocal⟩ := exists_wellFounded_metric_neighbourhoods (X := A)
  exact isGδ_of_wellFounded_neighbourhoods hr ε hε hlocal

/-- A scattered metrizable space admits a compatible complete metric. -/
theorem isCompletelyMetrizableSpace_of_scatteredSpace {X : Type*} [TopologicalSpace X]
    [MetrizableSpace X] [ScatteredSpace X] : IsCompletelyMetrizableSpace X := by
  let := metrizableSpaceMetric X
  have he : IsEmbedding ((↑) : X → UniformSpace.Completion X) :=
    UniformSpace.Completion.isUniformEmbedding_coe X |>.isEmbedding
  have : ScatteredSpace (range ((↑) : X → UniformSpace.Completion X)) :=
    (Homeomorph.scatteredSpace_iff he.toHomeomorph).mp inferInstance
  have := (isGδ_of_scatteredSpace
    (range ((↑) : X → UniformSpace.Completion X))).isCompletelyMetrizableSpace
  exact (Homeomorph.isCompletelyMetrizableSpace_iff he.toHomeomorph).mpr this

end TopologyByExample

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.SeparatedRealSubsets
section _Consolidated_022

/-!
# Disjoint real subsets and interval identifications

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.SeparatedRealSubsets

/-- A union of two disjoint relatively open sets is their topological sum. -/
def unionHomeomorph {X : Type*} [TopologicalSpace X] (s t : Set X)
    (hd : Disjoint s t) (hs : IsOpen (Subtype.val ⁻¹' s : Set ↥(s ∪ t)))
    (ht : IsOpen (Subtype.val ⁻¹' t : Set ↥(s ∪ t))) :
    (s ∪ t : Set X) ≃ₜ s ⊕ t := by
  classical
  exact ((Equiv.Set.union hd).symm.toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal.subtype_mk _,
      continuous_subtypeVal.subtype_mk _⟩)
    (isOpenMap_sum.mpr ⟨(Topology.IsOpenEmbedding.inclusion subset_union_left hs).isOpenMap,
      (Topology.IsOpenEmbedding.inclusion subset_union_right ht).isOpenMap⟩)).symm

/-- An omitted cut point separates the two parts of a real subspace. -/
def cutHomeomorph (s t : Set ℝ) (c : ℝ) (hs : s ⊆ Iio c) (ht : t ⊆ Ioi c) :
    (s ∪ t : Set ℝ) ≃ₜ s ⊕ t := by
  have hd : Disjoint s t := Set.disjoint_left.mpr (fun x hx hy ↦
    (lt_asymm (hs hx) (ht hy)))
  apply unionHomeomorph s t hd
  · have he : (Subtype.val ⁻¹' s : Set ↥(s ∪ t)) = Subtype.val ⁻¹' Iio c := by
      ext x
      exact ⟨fun h ↦ hs h, fun h ↦ x.property.resolve_right (fun hx ↦ lt_asymm h (ht hx))⟩
    rw [he]
    exact isOpen_Iio.preimage continuous_subtypeVal
  · have he : (Subtype.val ⁻¹' t : Set ↥(s ∪ t)) = Subtype.val ⁻¹' Ioi c := by
      ext x
      exact ⟨fun h ↦ ht h, fun h ↦ x.property.resolve_left (fun hx ↦ lt_asymm h (hs hx))⟩
    rw [he]
    exact isOpen_Ioi.preimage continuous_subtypeVal

/-- Affine rescaling identifies any nonempty bounded open interval with `(-1,1)`. -/
def intervalRescale (a b : ℝ) (h : a < b) : Ioo a b ≃ₜ Ioo (-1 : ℝ) 1 where
  toFun x := ⟨(2 * x.val - a - b) / (b - a), by
    constructor
    · rw [lt_div_iff₀ (sub_pos.mpr h)]
      linarith [x.property.1]
    · rw [div_lt_iff₀ (sub_pos.mpr h)]
      linarith [x.property.2]⟩
  invFun y := ⟨((b - a) * y.val + a + b) / 2, by
    constructor <;> nlinarith [y.property.1, y.property.2]⟩
  left_inv x := by
    apply Subtype.ext
    change ((b - a) * ((2 * x.val - a - b) / (b - a)) + a + b) / 2 = x.val
    field_simp
    ring
  right_inv y := by
    apply Subtype.ext
    change (2 * (((b - a) * y.val + a + b) / 2) - a - b) / (b - a) = y.val
    field_simp
    ring
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Every nonempty bounded open real interval is homeomorphic to the real line. -/
def intervalReal (a b : ℝ) (h : a < b) : Ioo a b ≃ₜ ℝ :=
  (intervalRescale a b h).trans (orderIsoIooNegOneOne ℝ).toHomeomorph.symm

end TopologyByExample.SeparatedRealSubsets

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.UniformCone
section _Consolidated_023

/-!
# The uniform-height cone

The positive part is the product with `(0,1]`. Neighbourhoods of the added apex
contain a strip of uniformly small positive height. This specifies the topology
directly for an arbitrary base space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- The strictly positive part of the unit interval. -/
abbrev ConeHeight := ↥(Ioc (0 : ℝ) 1)

/-- A product of positive-height spines with one extra apex. -/
def UniformCone (X : Type*) : Type _ := Option (X × ConeHeight)

namespace UniformCone

variable {X : Type*}

/-- The common endpoint of the cone's spines. -/
def apex : UniformCone X := none

instance : Nonempty (UniformCone X) := ⟨apex⟩

/-- An ordinary point of positive height. -/
def of (p : X × ConeHeight) : UniformCone X := some p

/-- The height is zero at the apex. -/
def height : UniformCone X → ℝ
  | none => 0
  | some p => p.2.val

@[simp] theorem height_apex : height (apex : UniformCone X) = 0 := rfl

@[simp] theorem height_of (p : X × ConeHeight) : height (of p) = p.2.val := rfl

/-- The positive-part parametrization is injective. -/
theorem of_injective : Function.Injective (of : X × ConeHeight → UniformCone X) :=
  Option.some_injective _

/-- An ordinary point differs from the apex. -/
theorem of_ne_apex (p : X × ConeHeight) : of p ≠ apex := Option.some_ne_none p

variable [TopologicalSpace X]

instance : TopologicalSpace (UniformCone X) where
  IsOpen s := IsOpen ((of : X × ConeHeight → UniformCone X) ⁻¹' s) ∧
    (apex ∈ s → ∃ ε : ℝ, 0 < ε ∧ ∀ p : X × ConeHeight, p.2.val < ε → of p ∈ s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨1, by norm_num, fun _ _ ↦ trivial⟩⟩
  isOpen_inter := by
    rintro s t ⟨hs, hsa⟩ ⟨ht, hta⟩
    refine ⟨hs.inter ht, ?_⟩
    intro ha
    obtain ⟨ε, hε, hsε⟩ := hsa ha.1
    obtain ⟨δ, hδ, htδ⟩ := hta ha.2
    exact ⟨min ε δ, lt_min hε hδ, fun p hp ↦
      ⟨hsε p (hp.trans_le (min_le_left _ _)), htδ p (hp.trans_le (min_le_right _ _))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion (fun s hs ↦ (hS s hs).1)
    · rintro ⟨s, hs, ha⟩
      obtain ⟨ε, hε, hstrip⟩ := (hS s hs).2 ha
      exact ⟨ε, hε, fun p hp ↦ mem_sUnion_of_mem (hstrip p hp) hs⟩

/-- Open sets have an open trace and contain a uniform strip whenever they contain the apex. -/
theorem isOpen_iff (s : Set (UniformCone X)) :
    IsOpen s ↔ IsOpen ((of : X × ConeHeight → UniformCone X) ⁻¹' s) ∧
      (apex ∈ s → ∃ ε : ℝ, 0 < ε ∧ ∀ p : X × ConeHeight, p.2.val < ε → of p ∈ s) := Iff.rfl

/-- The inclusion of the positive part is continuous. -/
theorem continuous_of : Continuous (of : X × ConeHeight → UniformCone X) :=
  continuous_def.mpr fun s hs ↦ (isOpen_iff s).mp hs |>.1

/-- An open set of the positive part is open in the cone. -/
theorem isOpen_image_of {U : Set (X × ConeHeight)} (hU : IsOpen U) : IsOpen (of '' U) := by
  apply (isOpen_iff _).mpr
  refine ⟨?_, ?_⟩
  · simpa only [of_injective.preimage_image] using hU
  · rintro ⟨p, _, hp⟩
    exact False.elim (of_ne_apex p hp)

/-- The positive part is an open subspace with its original product topology. -/
theorem isOpenEmbedding_of : IsOpenEmbedding (of : X × ConeHeight → UniformCone X) :=
  .of_continuous_injective_isOpenMap continuous_of of_injective (fun _ ↦ isOpen_image_of)

/-- The cone's real height function is continuous, including at the apex. -/
theorem continuous_height : Continuous (height : UniformCone X → ℝ) := by
  rw [continuous_def]
  intro U hU
  apply (isOpen_iff _).mpr
  refine ⟨?_, ?_⟩
  · exact hU.preimage (continuous_subtypeVal.comp continuous_snd)
  · intro hzero
    change (0 : ℝ) ∈ U at hzero
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU 0 hzero
    refine ⟨ε, hε, fun p hp ↦ hball ?_⟩
    simpa only [Metric.mem_ball, height_of, Real.dist_eq, sub_zero,
      abs_of_pos p.2.property.1] using hp

/-- Uniform strips are open neighbourhoods of the apex. -/
theorem strip_mem_nhds {ε : ℝ} (hε : 0 < ε) :
    {z : UniformCone X | height z < ε} ∈ 𝓝 apex :=
  (isOpen_lt continuous_height continuous_const).mem_nhds hε

/-- Every apex neighbourhood contains a uniform strip. -/
theorem exists_strip_subset {U : Set (UniformCone X)} (hU : U ∈ 𝓝 apex) :
    ∃ ε : ℝ, 0 < ε ∧ {z : UniformCone X | height z < ε} ⊆ U := by
  obtain ⟨V, hVU, hVo, ha⟩ := mem_nhds_iff.mp hU
  obtain ⟨ε, hε, hstrip⟩ := ((isOpen_iff V).mp hVo).2 ha
  refine ⟨ε, hε, fun z hz ↦ hVU ?_⟩
  cases z with
  | none => exact ha
  | some p => exact hstrip p hz

/-- The base space is placed at height one. -/
def base (x : X) : UniformCone X := of (x, ⟨1, by norm_num, le_rfl⟩)

/-- The height-one copy is continuous. -/
theorem continuous_base : Continuous (base : X → UniformCone X) :=
  continuous_of.comp (continuous_id.prodMk continuous_const)

/-- The height-one copy preserves the base topology. -/
theorem isEmbedding_base : IsEmbedding (base : X → UniformCone X) :=
  isOpenEmbedding_of.isEmbedding.comp (isEmbedding_prodMkLeft _)

omit [TopologicalSpace X] in
/-- The height-one copy is exactly the top height fiber. -/
theorem range_base : range (base : X → UniformCone X) = height ⁻¹' {1} := by
  ext z
  constructor
  · rintro ⟨x, rfl⟩
    rfl
  · intro hz
    cases z with
    | none =>
      have he : (0 : ℝ) = 1 := hz
      norm_num at he
    | some p =>
      refine ⟨p.1, ?_⟩
      have he : p.2.val = 1 := hz
      have hp : p.2 = (⟨1, by norm_num, le_rfl⟩ : ConeHeight) := Subtype.ext he
      cases p with
      | mk x t =>
        dsimp only at hp
        subst t
        rfl

/-- The base is a closed subspace of the cone. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base : X → UniformCone X) :=
  ⟨isEmbedding_base, by rw [range_base]; exact isClosed_singleton.preimage continuous_height⟩

/-- Different positive and zero heights have disjoint open neighbourhoods. -/
theorem separate_apex (p : X × ConeHeight) :
    ∃ U V : Set (UniformCone X), IsOpen U ∧ IsOpen V ∧ apex ∈ U ∧ of p ∈ V ∧
      Disjoint U V := by
  let a := p.2.val / 2
  have ha : 0 < a := half_pos p.2.property.1
  refine ⟨{z | height z < a}, {z | a < height z},
    isOpen_lt continuous_height continuous_const,
    isOpen_lt continuous_const continuous_height, ha, half_lt_self p.2.property.1, ?_⟩
  exact disjoint_left.mpr fun z hx hy ↦
    lt_asymm (show height z < a from hx) (show a < height z from hy)

instance [T2Space X] : T2Space (UniformCone X) where
  t2 x y hxy := by
    cases x with
    | none =>
      cases y with
      | none => exact False.elim (hxy rfl)
      | some q => exact separate_apex q
    | some p =>
      cases y with
      | none =>
        obtain ⟨U, V, hU, hV, ha, hp, hd⟩ := separate_apex p
        exact ⟨V, U, hV, hU, hp, ha, hd.symm⟩
      | some q =>
        obtain ⟨U, V, hU, hV, hp, hq, hd⟩ :=
          t2_separation (show p ≠ q from fun he ↦ hxy (congrArg of he))
        refine ⟨of '' U, of '' V, isOpen_image_of hU, isOpen_image_of hV,
          mem_image_of_mem of hp, mem_image_of_mem of hq, ?_⟩
        exact hd.image of_injective.injOn (subset_univ _) (subset_univ _)

/-- A closed subset of the positive part stays closed if its heights are bounded away from zero. -/
theorem isClosed_image_of {K : Set (X × ConeHeight)} (hK : IsClosed K)
    {δ : ℝ} (hδ : 0 < δ) (hbound : ∀ p ∈ K, δ ≤ p.2.val) : IsClosed (of '' K) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨?_, fun _ ↦ ⟨δ, hδ, ?_⟩⟩
  · simpa only [preimage_compl, of_injective.preimage_image] using hK.isOpen_compl
  · intro p hp
    rintro ⟨q, hq, hqp⟩
    exact hp.not_ge (of_injective hqp ▸ hbound q hq)

instance [RegularSpace X] : RegularSpace (UniformCone X) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro z U hU
  cases z with
  | none =>
    obtain ⟨ε, hε, hεU⟩ := exists_strip_subset hU
    refine ⟨{x | height x ≤ ε / 2}, ?_, isClosed_le continuous_height continuous_const, ?_⟩
    · exact mem_of_superset (strip_mem_nhds (X := X) (half_pos hε)) (fun x hx ↦
        (show height x ≤ ε / 2 from le_of_lt hx))
    · exact fun x hx ↦ hεU (lt_of_le_of_lt hx (half_lt_self hε))
  | some p =>
    have hpre : of ⁻¹' U ∈ 𝓝 p := (continuous_of.tendsto p).eventually hU
    obtain ⟨K, hKn, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset hpre
    let δ := p.2.val / 2
    have hδ : 0 < δ := half_pos p.2.property.1
    have hc : Continuous (fun q : X × ConeHeight ↦ q.2.val) :=
      continuous_subtypeVal.comp continuous_snd
    let H := K ∩ {q : X × ConeHeight | δ ≤ q.2.val}
    have hHn : H ∈ 𝓝 p := inter_mem hKn
      (mem_of_superset ((isOpen_lt continuous_const hc).mem_nhds
        (half_lt_self p.2.property.1)) (fun _ hx ↦ hx.le))
    have hHc : IsClosed H := hKc.inter (isClosed_le continuous_const hc)
    refine ⟨of '' H, ?_, isClosed_image_of hHc hδ (fun _ h ↦ h.2), ?_⟩
    · change of '' H ∈ 𝓝 (of p)
      rw [← isOpenEmbedding_of.map_nhds_eq p]
      exact Filter.image_mem_map hHn
    · rintro _ ⟨q, hq, rfl⟩
      exact hKU hq.1

end UniformCone
end TopologyByExample

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.UniformConeCategory
section _Consolidated_024

/-!
# Category and real functions on the uniform cone

Height is a nonconstant real function when the base is inhabited. An isolated
base point supplies an open interval spine, so the cone is not meagre in itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- Height distinguishes the apex from every height-one point. -/
theorem not_stronglyConnectedSpace [Nonempty X] : ¬StronglyConnectedSpace (UniformCone X) := by
  intro h
  let := h
  have he := StronglyConnectedSpace.apply_eq_apply
    (⟨height, continuous_height⟩ : C(UniformCone X, ℝ)) apex
    (base (Classical.arbitrary X))
  norm_num [height, apex, base, of] at he

/-- A spine over an isolated point is an open embedded copy of the positive interval. -/
theorem isOpenEmbedding_spine {x : X} (hx : IsOpen ({x} : Set X)) :
    IsOpenEmbedding (fun t : ConeHeight ↦ of (x, t)) := by
  have he : IsOpenEmbedding (Prod.mk x : ConeHeight → X × ConeHeight) := by
    refine ⟨isEmbedding_prodMkRight x, ?_⟩
    have hr : range (Prod.mk x : ConeHeight → X × ConeHeight) = {x} ×ˢ univ := by
      ext p
      constructor
      · rintro ⟨t, rfl⟩
        exact ⟨rfl, mem_univ _⟩
      · rintro ⟨hp, _⟩
        exact ⟨p.2, Prod.ext (mem_singleton_iff.mp hp).symm rfl⟩
    rw [hr]
    exact hx.prod isOpen_univ
  exact isOpenEmbedding_of.comp he

/-- An isolated base point ensures that the uniform cone is of second category. -/
theorem not_isMeagre_univ [HasIsolatedPoint X] :
    ¬IsMeagre (univ : Set (UniformCone X)) := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  let : LocallyCompactSpace ConeHeight := isLocallyClosed_Ioc.locallyCompactSpace
  let : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  have he := isOpenEmbedding_spine hx
  intro hm
  exact not_isMeagre_univ_of_baireSpace (X := ConeHeight)
    (hm.preimage_of_isOpenMap he.continuous he.isOpenMap)

end TopologyByExample.UniformCone

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.UniformConeTightnessReflection
section _Consolidated_025

/-!
# Countable tightness of cones over the cocountable reals

* Countable tightness passes from a space to any subspace.
* The uniform-height cone over a space is countably tight only if the base space is, since the
  base sits in the cone as a subspace.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SatV3

/-- Countable tightness passes to any subspace (along an embedding). -/
theorem countablyTightSpace_of_isEmbedding {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f : A → B} (hf : IsEmbedding f) [hB : CountablyTightSpace B] : CountablyTightSpace A :=
  ⟨fun S a ha ↦ by
    have ha' : f a ∈ closure (f '' S) := by
      rw [hf.isInducing.closure_eq_preimage_closure_image] at ha
      exact ha
    obtain ⟨C, hCsub, hCc, haC⟩ := hB.out (f '' S) (f a) ha'
    refine ⟨f ⁻¹' C, fun x hx ↦ ?_, hCc.preimage hf.injective, ?_⟩
    · obtain ⟨y, hyS, hyx⟩ := hCsub hx
      exact hf.injective hyx ▸ hyS
    · rw [hf.isInducing.closure_eq_preimage_closure_image]
      have hEq : f '' (f ⁻¹' C) = C := by
        ext b
        constructor
        · rintro ⟨x, hx, rfl⟩; exact hx
        · intro hb
          obtain ⟨x, _, rfl⟩ := hCsub hb
          exact ⟨x, hb, rfl⟩
      change f a ∈ closure (f '' (f ⁻¹' C))
      rwa [hEq]⟩

/-- A uniform-height cone is countably tight only if its base is. -/
theorem countablyTightSpace_of_uniformCone {X : Type*} [TopologicalSpace X]
    [CountablyTightSpace (UniformCone X)] : CountablyTightSpace X :=
  countablyTightSpace_of_isEmbedding UniformCone.isEmbedding_base

end TopologyByExample.SatV3

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.VidnyanszkyCoanalyticInduction
section _Consolidated_026

/-!
# Vidnyánszky's coanalytic induction principle

This file states the instance of Zoltán Vidnyánszky's transfinite induction theorem producing
coanalytic sets (Theorem 1.3 of *Transfinite inductions producing coanalytic sets*,
arXiv:1209.4267), which holds in Gödel's constructible universe `V = L`.

For an uncountable Polish space `P` and `M = ℕ → Bool` (Cantor space), we represent finite or
countably infinite sequences in `M` by elements of `ℕ → Bool × M` (where `(false, _)` denotes
an unused slot and `(true, v)` denotes an entry `v ∈ M`; this space is automatically Polish
under the product topology). Given a coanalytic relation `R ⊆ (ℕ → Bool × M) × P × M` whose
every section `{a : M | (A, p, a) ∈ R}` is cofinal in the Turing degrees — here stated with the
stronger (hence strictly weaker as an axiom) linear-slice coding condition
`∃ k m, 0 < k ∧ ∀ n, a (k * n + m) = r n`, which manifestly implies `r ≤_T a` — the principle
produces a coanalytic set `S ⊆ M` (`AnalyticSet Sᶜ`) together with a linearly ordered index
type `ι` (in `V = L`, the countable ordinals `ω₁`), a surjection `p : ι → P`, and a map
`a : ι → M` with `Set.range a = S` such that at every stage `α : ι` there is an enumeration
`A : ℕ → Bool × M` of the earlier outputs `{a β | β < α}` with `(A, p α, a α) ∈ R`.

This file was written by Antigravity (Google DeepMind's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set MeasureTheory

namespace TopologyByExample

/-- Vidnyánszky's coanalytic induction principle (Theorem 1.3 of Vidnyánszky 2014,
arXiv:1209.4267), which follows from Gödel's axiom of constructibility `V = L`. -/
def VidnyanszkyCoanalyticInduction : Prop :=
  ∀ (P : Type) [TopologicalSpace P] [PolishSpace P], ¬Countable P →
    ∀ (R : Set ((ℕ → Bool × (ℕ → Bool)) × P × (ℕ → Bool))),
      AnalyticSet Rᶜ →
      (∀ (A : ℕ → Bool × (ℕ → Bool)) (p : P) (r : ℕ → Bool),
        ∃ a : ℕ → Bool, (A, p, a) ∈ R ∧
          ∃ k m : ℕ, 0 < k ∧ ∀ n : ℕ, a (k * n + m) = r n) →
      ∃ (S : Set (ℕ → Bool)) (ι : Type) (_ : LinearOrder ι)
        (p : ι → P) (a : ι → (ℕ → Bool)),
        AnalyticSet Sᶜ ∧
        Function.Surjective p ∧
        Set.range a = S ∧
        ∀ α : ι, ∃ A : ℕ → Bool × (ℕ → Bool),
          (∀ β : ι, β < α → ∃ n : ℕ, A n = (true, a β)) ∧
          (∀ (n : ℕ) (v : ℕ → Bool), A n = (true, v) → ∃ β : ι, β < α ∧ a β = v) ∧
          (A, p α, a α) ∈ R

end TopologyByExample

end

end _Consolidated_026
