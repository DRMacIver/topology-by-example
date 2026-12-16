/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Order.DenselyOrdered
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.Polish.Bundle16
public import TopologyByExample.Spaces.General.Bundle22
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.General.Bundle14
public import TopologyByExample.Spaces.DomainTheory.Bundle02
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle08
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle01
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle04
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle05
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle03
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle04
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Polish.Bundle07
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.UltrafilterHalfCorkscrew

/-!
# `TopologyByExample.Theorems.OrderAndOrdinal.Bundle07`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BridgeTreeLiphamProfiles
section _Consolidated_001

/-!
# Lipham-space profile theorems for ultrafilter bridge trees

Establishes the remaining Lipham-space coordinates generically for `BiconnectedBridgeTree B`:

* `hasCountableDispersionSet`: the countable set `range apex` is a dispersion set whenever `B` is
  totally disconnected.
* `not_lindelofSpace`: an uncountable closed discrete subset of depth-2 children obstructs
  Lindelöfness.
* `not_separableSpace`: uncountably many pairwise disjoint nonempty open subtrees obstruct
  separability.
* `not_baireSpace`: the countable union of closed nowhere-dense depth levels `{x | depth x ≤ d}`
  covers the space.
* `not_homogeneousSpace_of_isolated`: whenever `B` has an isolated point `b`, `base b` is not the
  limit of any injective sequence, whereas depth-1 children admit injective convergent sequences.

Instantiates these across six ZFC separation/paracompactness strata: `Corkscrew` ($T_3$),
`DeletedPlank` ($T_{3\frac12}$), `OrdinalSeed` ($T_4 \land \neg\mathrm{Para}$),
`Plank` ($T_4 \land \mathrm{Para}$), `BingH` ($T_6 \land \neg\mathrm{Para}$), and
`Point` ($T_6 \land \mathrm{Para}$).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.BiconnectedBridge
open TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample.BiconnectedBridgeTree

/-! ### Auxiliary facts on `BiconnectedBridge.Ord` -/

/-- A fixed ordinary bridge point: the foot `p` on row `0`. -/
def ordZero : BiconnectedBridge.Ord :=
  ⟨slice 0 p,
    fun h ↦ UltrafilterNat.ofNat_ne_infty 0
      (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.2) h),
    fun _ h ↦ p_ne_q (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h)⟩

/-- `BiconnectedBridge.Ord` is uncountable (it contains all irrational heights over a non-endpoint
of the Cantor set on row `0`). -/
theorem not_countable_ord : ¬ Countable BiconnectedBridge.Ord := by
  intro hcnt
  obtain ⟨c, hcC, hcE, _⟩ := KnasterKuratowski.exists_not_mem_endpoints zero_mem_cantorSet one_pos
  -- Every irrational t ∈ (0, 1/2) yields a distinct point of `BiconnectedBridge.Ord` on row 0.
  let S : Set ℝ := {t : ℝ | t ∈ Set.Ioo (0 : ℝ) (1 / 2) ∧ t ∉ Set.range ((↑) : ℚ → ℝ)}
  let g : S → BiconnectedBridge.Ord := fun ⟨t, ht01, htir⟩ ↦
    let z : Z := ⟨(c, t), hcC, ⟨ht01.1.le, ht01.2⟩, iff_of_false hcE htir⟩
    ⟨slice 0 z,
      fun h ↦ UltrafilterNat.ofNat_ne_infty 0
        (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.2) h),
      fun _ h ↦ by
        have hzq : z = q := congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h
        have htq : t = 1 / 4 := congrArg (fun w : Z ↦ w.val.2) hzq
        exact htir ⟨(1 / 4 : ℚ), by push_cast; exact htq.symm⟩⟩
  have hg_inj : Function.Injective g := by
    rintro ⟨t₁, _⟩ ⟨t₂, _⟩ h
    apply Subtype.ext
    have h1 := congrArg (fun r : BiconnectedBridge.Ord ↦ r.val.val.1.val.2) h
    exact h1
  have hS_cnt : S.Countable := hg_inj.countable.to_set
  have hIoo_sub : Set.Ioo (0 : ℝ) (1 / 2) ⊆ S ∪ Set.range ((↑) : ℚ → ℝ) := fun t ht ↦ by
    by_cases hq : t ∈ Set.range ((↑) : ℚ → ℝ)
    · exact Or.inr hq
    · exact Or.inl ⟨ht, hq⟩
  have hIoo_cnt : (Set.Ioo (0 : ℝ) (1 / 2)).Countable :=
    (hS_cnt.union (Set.countable_range _)).mono hIoo_sub
  have hcard : Cardinal.mk (Set.Ioo (0 : ℝ) (1 / 2)) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.mpr hIoo_cnt.to_subtype
  rw [Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1 / 2)] at hcard
  exact not_le_of_gt Cardinal.aleph0_lt_continuum hcard

/-! ### Generic properties of `BiconnectedBridgeTree B` -/

section Generic

variable {B : Type} [TopologicalSpace B]

/-- Over a totally disconnected seed, `BiconnectedBridgeTree B` has a countable dispersion set
(namely the countable set of global apexes `range apex`). -/
theorem hasCountableDispersionSet [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (BiconnectedBridgeTree B) := by
  refine ⟨Set.range apex, Set.countable_range apex, ?_⟩
  have h := isTotallyDisconnected_compl_apex (B := B) (D := Set.univ) Filter.univ_mem
  simpa only [Set.image_univ] using h

/-- `BiconnectedBridgeTree B` is not Lindelöf: `{child (child (apex 0) r) ordZero | r : Ord}` is
an uncountable closed discrete subset. -/
theorem not_lindelofSpace : ¬ LindelofSpace (BiconnectedBridgeTree B) := by
  intro hlind
  let f : BiconnectedBridge.Ord → BiconnectedBridgeTree B :=
    fun r ↦ child (child (apex 0) r) ordZero
  have hf_inj : Function.Injective f := by
    intro r₁ r₂ h
    cases h
    rfl
  have hclosed_sub : ∀ s : Set BiconnectedBridge.Ord, IsClosed (f '' s) := by
    intro s
    rw [isClosed_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' (f '' s) = ∅ := by
        ext b
        simp [f]
      rw [this]
      exact isClosed_empty
    · have hfin : (copy w ⁻¹' (f '' s)).Finite := by
        refine ((Set.finite_singleton BiconnectedBridge.neg).union
          (Set.finite_singleton ordZero.val)).subset ?_
        intro x hx
        rw [mem_copy_preimage] at hx
        rcases hx with ⟨rfl, _⟩ | ⟨n, _, ⟨r, _, hr⟩⟩ | ⟨p, rfl, ⟨r, _, hr⟩⟩
        · exact Or.inl rfl
        · cases hr
        · cases hr
          exact Or.inr rfl
      exact hfin.isClosed
  -- Cover the space by the open complements of `f '' {r}ᶜ` (each containing at most one `f r`),
  -- plus `(range f)ᶜ`.
  have hrange_closed : IsClosed (Set.range f) := by
    simpa only [Set.image_univ] using hclosed_sub Set.univ
  have hcov : Set.univ ⊆ (Set.range f)ᶜ ∪ ⋃ r : BiconnectedBridge.Ord, (f '' {r}ᶜ)ᶜ := by
    intro x _
    by_cases hx : x ∈ Set.range f
    · obtain ⟨r, rfl⟩ := hx
      right
      refine Set.mem_iUnion.mpr ⟨r, ?_⟩
      rintro ⟨r', hr', heq⟩
      exact hr' (hf_inj heq)
    · exact Or.inl hx
  let U : Option BiconnectedBridge.Ord → Set (BiconnectedBridgeTree B)
    | none => (Set.range f)ᶜ
    | some r => (f '' {r}ᶜ)ᶜ
  have hU_open : ∀ i, IsOpen (U i)
    | none => hrange_closed.isOpen_compl
    | some r => (hclosed_sub {r}ᶜ).isOpen_compl
  have hU_cov : Set.univ ⊆ ⋃ i, U i := by
    intro x hx
    rcases hcov hx with h0 | h1
    · exact Set.mem_iUnion.mpr ⟨none, h0⟩
    · obtain ⟨r, hr⟩ := Set.mem_iUnion.mp h1
      exact Set.mem_iUnion.mpr ⟨some r, hr⟩
  obtain ⟨t, ht_cnt, ht_cov⟩ :=
    isLindelof_iff_countable_subcover.mp (isLindelof_univ (X := BiconnectedBridgeTree B))
      U hU_open hU_cov
  -- Every `r : Ord` must have `some r ∈ t` since `f r` belongs to no other `U i`.
  have hsub_t :
      Set.range (Option.some : BiconnectedBridge.Ord → Option BiconnectedBridge.Ord) ⊆ t := by
    rintro _ ⟨r, rfl⟩
    obtain ⟨i, hit, hfr⟩ := Set.mem_iUnion₂.mp (ht_cov (Set.mem_univ (f r)))
    cases i with
    | none => exact (hfr ⟨r, rfl⟩).elim
    | some r' =>
      have hrr' : r = r' := by
        by_contra hne
        exact hfr ⟨r, hne, rfl⟩
      rwa [← hrr'] at hit
  have hcnt_univ : (Set.univ : Set BiconnectedBridge.Ord).Countable := by
    have hpre := (ht_cnt.mono hsub_t).preimage (Option.some_injective BiconnectedBridge.Ord)
    simpa only [Set.preimage_range] using hpre
  exact not_countable_ord (Set.countable_univ_iff.mp hcnt_univ)

/-- Predicate saying `x` is a descendant of `child (apex 0) r` whose first step below
`child (apex 0) r` lies in `row 0 \ {topPt 0}`. -/
private def inOpenBranch (r : BiconnectedBridge.Ord) : BiconnectedBridgeTree B → Prop
  | .apex _ => False
  | .base _ => False
  | .child w p =>
      (w = child (apex 0) r ∧ p.val ∈ row 0) ∨ inOpenBranch r w

private theorem isOpen_inOpenBranch (r : BiconnectedBridge.Ord) :
    IsOpen {x : BiconnectedBridgeTree B | inOpenBranch r x} := by
  rw [isOpen_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : base ⁻¹' {x : BiconnectedBridgeTree B | inOpenBranch r x} = ∅ := by
      ext b; simp [inOpenBranch]
    rw [this]
    exact isOpen_empty
  · by_cases hw_in : inOpenBranch r w
    · have heq : copy w ⁻¹' {x : BiconnectedBridgeTree B | inOpenBranch r x} =
          (Set.range topPt)ᶜ := by
        ext y
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · simp [copy_neg, hw_in, topPt_ne_neg]
        · simp [copy_topPt, inOpenBranch]
        · simp only [mem_preimage, mem_ofPred_eq, copy_ord, mem_compl_iff, mem_range]
          exact iff_of_true (Or.inr hw_in) fun ⟨n, hn⟩ ↦ p.property.2 n hn.symm
      rw [heq]
      have hcl : IsClosed (Set.range topPt) := by
        simpa only [Set.image_univ] using isClosed_topPts Set.univ
      exact hcl.isOpen_compl
    · by_cases hw_eq : w = child (apex 0) r
      · subst hw_eq
        have heq : copy (child (apex 0) r) ⁻¹'
            {x : BiconnectedBridgeTree B | inOpenBranch r x} = row 0 \ {topPt 0} := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp [copy_neg, hw_in]
          · simp only [mem_preimage, mem_ofPred_eq, copy_topPt, inOpenBranch, Set.mem_sdiff,
              topPt_mem_row, mem_singleton_iff, false_iff, not_and, not_not]
            rintro rfl
            rfl
          · simp only [mem_preimage, mem_ofPred_eq, copy_ord, Set.mem_sdiff, mem_singleton_iff]
            change (child (apex 0) r = child (apex 0) r ∧ p.val ∈ row 0) ∨
                inOpenBranch r (child (apex 0) r) ↔ p.val ∈ row 0 ∧ p.val ≠ topPt 0
            simp only [true_and, hw_in, or_false]
            exact ⟨fun h ↦ ⟨h, p.property.2 0⟩, fun h ↦ h.1⟩
        rw [heq]
        exact (isClopen_row 0).isOpen.sdiff isClosed_singleton
      · have heq : copy w ⁻¹' {x : BiconnectedBridgeTree B | inOpenBranch r x} = ∅ := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp [copy_neg, hw_in]
          · simp [copy_topPt, inOpenBranch]
          · simp [copy_ord, inOpenBranch, hw_eq, hw_in]
        rw [heq]
        exact isOpen_empty

omit [TopologicalSpace B] in
private theorem inOpenBranch_disjoint {r₁ r₂ : BiconnectedBridge.Ord} (hne : r₁ ≠ r₂) :
    Disjoint {x : BiconnectedBridgeTree B | inOpenBranch r₁ x}
      {x : BiconnectedBridgeTree B | inOpenBranch r₂ x} := by
  rw [Set.disjoint_left]
  intro x h1 h2
  induction x with
  | apex _ => exact h1
  | base _ => exact h1
  | child w p ih =>
    rcases h1 with ⟨rfl, _⟩ | h1'
    · rcases h2 with ⟨heq, _⟩ | h2'
      · cases heq; exact hne rfl
      · exact h2'.elim (by rintro ⟨h, _⟩; cases h) (by simp [inOpenBranch])
    · rcases h2 with ⟨rfl, _⟩ | h2'
      · exact h1'.elim (by rintro ⟨h, _⟩; cases h) (by simp [inOpenBranch])
      · exact ih h1' h2'

/-- `BiconnectedBridgeTree B` is not separable: it contains uncountably many pairwise disjoint
nonempty open subtrees. -/
theorem not_separableSpace : ¬ SeparableSpace (BiconnectedBridgeTree B) := by
  intro hsep
  obtain ⟨D, hD_cnt, hD_dense⟩ := exists_countable_dense (BiconnectedBridgeTree B)
  have hpick : ∀ r : BiconnectedBridge.Ord,
      ∃ d ∈ D, inOpenBranch r d := fun r ↦
    dense_iff_inter_open.mp hD_dense {x | inOpenBranch r x} (isOpen_inOpenBranch r)
      ⟨child (child (apex 0) r) ordZero, Or.inl ⟨rfl, rfl⟩⟩ |>.elim fun d ⟨hd1, hd2⟩ ↦
        ⟨d, hd2, hd1⟩
  let g : BiconnectedBridge.Ord → D := fun r ↦ ⟨(hpick r).choose, (hpick r).choose_spec.1⟩
  have hg_inj : Function.Injective g := by
    intro r₁ r₂ h
    by_contra hne
    have h1 : inOpenBranch r₁ (g r₁).val := (hpick r₁).choose_spec.2
    have h2 : inOpenBranch r₂ (g r₁).val := by
      have hval : (g r₁).val = (g r₂).val := congrArg Subtype.val h
      rw [hval]
      exact (hpick r₂).choose_spec.2
    exact Set.disjoint_left.mp (inOpenBranch_disjoint (B := B) hne) h1 h2
  have : Countable D := hD_cnt.to_subtype
  exact not_countable_ord hg_inj.countable

/-- `BiconnectedBridgeTree B` is not Baire: it is covered by the countable family of closed
nowhere-dense depth levels `{x | depth x ≤ d}`. -/
theorem not_baireSpace : ¬ BaireSpace (BiconnectedBridgeTree B) := by
  intro hbaire
  let F (d : ℕ) : Set (BiconnectedBridgeTree B) := {x | depth x ≤ d}
  have hF_closed : ∀ d, IsClosed (F d) := by
    intro d
    rw [isClosed_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' F d = Set.univ := by ext b; simp [F, depth]
      rw [this]
      exact isClosed_univ
    · by_cases hw : depth w < d
      · have : copy w ⁻¹' F d = Set.univ := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp [F, copy_neg, hw.le]
          · simp [F, copy_topPt, depth]
          · simp [F, copy_ord, depth]; omega
        rw [this]
        exact isClosed_univ
      · apply isClosed_of_subset_ports
        intro y hy
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · exact mem_insert _ _
        · exact mem_insert_of_mem _ (mem_range_self n)
        · simp only [mem_preimage, mem_ofPred_eq, F, copy_ord, depth] at hy
          omega
  have hF_empty_int : ∀ d, interior (F d) = ∅ := by
    intro d
    by_contra hne
    obtain ⟨w₀, hw₀⟩ := Set.ne_empty_iff_nonempty.mp hne
    -- Starting from any point in an open set U = interior (F d), we can step to a child in U!
    have hstep : ∀ w ∈ interior (F d), ∃ p : BiconnectedBridge.Ord, child w p ∈ interior (F d) := by
      intro w hw
      have hopen_pre : IsOpen (copy w ⁻¹' interior (F d)) :=
        isOpen_interior.preimage (continuous_copy w)
      have hneg_pre : neg ∈ copy w ⁻¹' interior (F d) := by
        simpa [copy_neg] using hw
      have htrace := UltrafilterNat.isOpen_iff.mp (hopen_pre.preimage continuous_spine) hneg_pre
      obtain ⟨n, hn⟩ := freeU.nonempty_of_mem htrace
      let p₀ : BiconnectedBridge.Ord :=
        ⟨slice n p,
          fun h ↦ UltrafilterNat.ofNat_ne_infty n
            (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.2) h),
          fun _ h ↦ p_ne_q (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h)⟩
      refine ⟨p₀, ?_⟩
      rw [← copy_ord w p₀]
      exact hn
    have hclimb : ∀ k : ℕ, ∃ w ∈ interior (F d), depth w₀ + k ≤ depth w := by
      intro k
      induction k with
      | zero => exact ⟨w₀, hw₀, by omega⟩
      | succ k ih =>
        obtain ⟨w, hw, hdw⟩ := ih
        obtain ⟨p, hp⟩ := hstep w hw
        exact ⟨child w p, hp, by simp [depth]; omega⟩
    obtain ⟨w, hw, hdw⟩ := hclimb (d + 1)
    have hle : depth w ≤ d := interior_subset hw
    omega
  have hdense : ∀ d, Dense (F d)ᶜ := fun d ↦ by
    rw [dense_iff_inter_open]
    intro U hU hUne
    by_contra hdisj
    have hsub : U ⊆ F d := fun x hx ↦ by
      by_contra hnot
      exact hdisj ⟨x, hx, hnot⟩
    have hsub_int : U ⊆ interior (F d) := interior_maximal hsub hU
    rw [hF_empty_int d] at hsub_int
    obtain ⟨x, hx⟩ := hUne
    exact hsub_int hx
  have hcov : (⋂ d, (F d)ᶜ) = ∅ := by
    ext x
    simp only [mem_iInter, mem_compl_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_forall,
      not_not, F]
    exact ⟨depth x, le_rfl⟩
  have hdense_inter : Dense (⋂ d, (F d)ᶜ) :=
    BaireSpace.baire_property (fun d ↦ (F d)ᶜ) (fun d ↦ (hF_closed d).isOpen_compl) hdense
  rw [hcov] at hdense_inter
  exact dense_iff_inter_open.mp hdense_inter Set.univ isOpen_univ ⟨apex 0, trivial⟩ |>.elim
    fun _ h ↦ h.2

/-- Descendant tube below `base b` whose depth-1 step lies in `lower D`. -/
private def openTube (b : B) (D : Set ℕ) : BiconnectedBridgeTree B → Prop
  | .apex _ => False
  | .base b' => b' = b
  | .child w p =>
      (w = base b ∧ p.val ∈ BiconnectedBridge.lower D) ∨ (w ≠ base b ∧ openTube b D w)

private theorem isOpen_openTube {b : B} (hb : IsOpen ({b} : Set B)) {D : Set ℕ} (hD : D ∈ freeU) :
    IsOpen {x : BiconnectedBridgeTree B | openTube b D x} := by
  rw [isOpen_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : base ⁻¹' {x : BiconnectedBridgeTree B | openTube b D x} = {b} := by
      ext b'; simp [openTube]
    rw [this]
    exact hb
  · by_cases hwb : w = base b
    · subst hwb
      have heq : copy (base b) ⁻¹' {x : BiconnectedBridgeTree B | openTube b D x} =
          BiconnectedBridge.lower D := by
        ext y
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · simp [copy_neg, openTube]
        · simp [copy_topPt, openTube]
        · simp [copy_ord, openTube]
      rw [heq]
      exact isOpen_lower hD
    · by_cases hw : openTube b D w
      · have heq : copy w ⁻¹' {x : BiconnectedBridgeTree B | openTube b D x} =
            (Set.range topPt)ᶜ := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp [copy_neg, hw, topPt_ne_neg]
          · simp [copy_topPt, openTube]
          · simp only [mem_preimage, mem_ofPred_eq, copy_ord, openTube, hwb, false_and, false_or,
              hw, mem_compl_iff, mem_range]
            exact iff_of_true ⟨hwb, trivial⟩ fun ⟨n, hn⟩ ↦ p.property.2 n hn.symm
        rw [heq]
        have hcl : IsClosed (Set.range topPt) := by
          simpa only [Set.image_univ] using isClosed_topPts Set.univ
        exact hcl.isOpen_compl
      · have heq : copy w ⁻¹' {x : BiconnectedBridgeTree B | openTube b D x} = ∅ := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp [copy_neg, hw]
          · simp [copy_topPt, openTube]
          · simp [copy_ord, openTube, hwb, hw]
        rw [heq]
        exact isOpen_empty

open Classical in
/-- Depth-1 row index of a node in `openTube b univ \ {base b}`. -/
private def tubeRow (b : B) : BiconnectedBridgeTree B → Option ℕ
  | .apex _ => none
  | .base _ => none
  | .child w p =>
      if w = base b then
        match p.val.val.2 with
        | .infty => none
        | .ofNat n => some n
      else tubeRow b w

omit [TopologicalSpace B] in
private theorem mem_openTube_iff_tubeRow {b : B} {D : Set ℕ} {x : BiconnectedBridgeTree B}
    (hx : x ≠ base b) :
    openTube b D x ↔ ∃ n ∈ D, tubeRow b x = some n := by
  induction x with
  | apex _ => simp [openTube, tubeRow]
  | base b' =>
    have hne : b' ≠ b := fun h ↦ hx (congrArg base h)
    simp [openTube, tubeRow, hne]
  | child w p ih =>
    by_cases hwb : w = base b
    · subst hwb
      simp only [openTube, ne_eq, not_true_eq_false, false_and, or_false, true_and, tubeRow,
        ↓reduceIte]
      rcases eq_neg_or_slice p.val with hneg | ⟨n, z, hslice⟩
      · exact (p.property.1 hneg).elim
      · have h2 : p.val.val.2 = UltrafilterNat.ofNat n := by rw [hslice]; rfl
        rw [h2]
        constructor
        · intro hlow
          have hkeep := hlow.1
          rw [hslice] at hkeep
          exact ⟨n, hkeep, rfl⟩
        · rintro ⟨m, hmD, hmn⟩
          cases hmn
          refine ⟨?_, fun ⟨i, _, hi⟩ ↦ p.property.2 i hi.symm⟩
          rw [hslice]
          exact hmD
    · simp only [openTube, hwb, ne_eq, false_and, false_or, not_false_eq_true, true_and, tubeRow,
        ↓reduceIte]
      exact ih hwb

/-- If `b : B` is isolated, then `base b` is not the limit of any sequence avoiding `base b`. -/
private theorem not_tendsto_base_of_isolated {b : B} (hb : IsOpen ({b} : Set B))
    (seq : ℕ → BiconnectedBridgeTree B) (hne : ∀ k, seq k ≠ base b) :
    ¬ Tendsto seq atTop (𝓝 (base b)) := by
  intro htend
  have hU_all : IsOpen {x : BiconnectedBridgeTree B | openTube b Set.univ x} :=
    isOpen_openTube hb Filter.univ_mem
  have hbase_mem : base b ∈ {x : BiconnectedBridgeTree B | openTube b Set.univ x} := rfl
  have hev_all : ∀ᶠ k in atTop, openTube b Set.univ (seq k) :=
    htend (hU_all.mem_nhds hbase_mem)
  obtain ⟨N₀, hN₀⟩ := Filter.eventually_atTop.mp hev_all
  -- Define row indices `r k` for `k ≥ N₀`.
  have hrow : ∀ k ≥ N₀, ∃ n : ℕ, tubeRow b (seq k) = some n := fun k hk ↦ by
    obtain ⟨n, _, hn⟩ := (mem_openTube_iff_tubeRow (hne k)).mp (hN₀ k hk)
    exact ⟨n, hn⟩
  let r (k : ℕ) : ℕ := if hk : k ≥ N₀ then (hrow k hk).choose else 0
  have hr_eq : ∀ k ≥ N₀, tubeRow b (seq k) = some (r k) := fun k hk ↦ by
    simp only [r, dite_eq_left hk]
    exact (hrow k hk).choose_spec
  by_cases hfin : (r '' Set.Ici N₀).Finite
  · -- Only finitely many rows occur; omit them all using a cofinite set in `freeU`.
    let D : Set ℕ := (r '' Set.Ici N₀)ᶜ
    have hD : D ∈ freeU := mem_freeU_of_cofinite (by simpa [D] using hfin)
    have hev_D := htend ((isOpen_openTube hb hD).mem_nhds rfl)
    obtain ⟨N₁, hN₁⟩ := Filter.eventually_atTop.mp hev_D
    let k := max N₀ N₁
    have hk0 : k ≥ N₀ := le_max_left _ _
    have hk1 : k ≥ N₁ := le_max_right _ _
    obtain ⟨n, hnD, htn⟩ := (mem_openTube_iff_tubeRow (hne k)).mp (hN₁ k hk1)
    rw [hr_eq k hk0] at htn
    cases htn
    exact hnD ⟨k, hk0, rfl⟩
  · -- Infinitely many rows occur; pick a strictly increasing subsequence and split even/odd.
    have hinf : ∀ M : ℕ, ∃ k ≥ N₀, M < r k := by
      intro M
      by_contra! hle
      apply hfin
      exact (Set.finite_Iic M).subset (by rintro _ ⟨k, hk, rfl⟩; exact hle k hk)
    let idx : ℕ → ℕ := Nat.rec (hinf 0).choose fun _ prev ↦ (hinf (r prev)).choose
    have hidx_ge : ∀ j, idx j ≥ N₀ := by
      intro j; cases j with
      | zero => exact (hinf 0).choose_spec.1
      | succ j => exact (hinf (r (idx j))).choose_spec.1
    have hidx_strict : ∀ j, r (idx j) < r (idx (j + 1)) := fun j ↦
      (hinf (r (idx j))).choose_spec.2
    have hr_inj : Function.Injective (fun j ↦ r (idx j)) :=
      (strictMono_nat_of_lt_succ hidx_strict).injective
    let evens : Set ℕ := {m | ∃ j, r (idx (2 * j)) = m}
    let odds : Set ℕ := {m | ∃ j, r (idx (2 * j + 1)) = m}
    have hdisj : Disjoint evens odds := by
      rw [Set.disjoint_left]
      rintro m ⟨j₁, rfl⟩ ⟨j₂, h2⟩
      have := hr_inj (a₁ := 2 * j₂ + 1) (a₂ := 2 * j₁) h2
      omega
    have hpick : ∃ A : Set ℕ, A ∉ freeU ∧ (∀ N, ∃ k ≥ N, k ≥ N₀ ∧ r k ∈ A) := by
      -- At least one of `evens` or `odds` is not in `freeU` since they are disjoint.
      have hidx_inj : Function.Injective idx := fun a b hab ↦ hr_inj (congrArg r hab)
      by_cases hev : evens ∈ freeU
      · refine ⟨odds, fun hodd ↦ ?_, fun N ↦ ?_⟩
        · obtain ⟨m, hm1, hm2⟩ := freeU.nonempty_of_mem (freeU.inter_mem hev hodd)
          exact Set.disjoint_left.mp hdisj hm1 hm2
        · have hinf_odd : (Set.range (fun j ↦ idx (2 * j + 1))).Infinite :=
            Set.infinite_range_of_injective (fun a b hab ↦ by
              have h := hidx_inj (a₁ := 2 * a + 1) (a₂ := 2 * b + 1) hab; omega)
          obtain ⟨k, ⟨j, rfl⟩, hkN⟩ :=
            (hinf_odd.sdiff (Set.finite_Iio N)).nonempty
          exact ⟨idx (2 * j + 1), Nat.le_of_not_lt hkN, hidx_ge (2 * j + 1), ⟨j, rfl⟩⟩
      · refine ⟨evens, hev, fun N ↦ ?_⟩
        have hinf_ev : (Set.range (fun j ↦ idx (2 * j))).Infinite :=
          Set.infinite_range_of_injective (fun a b hab ↦ by
            have h := hidx_inj (a₁ := 2 * a) (a₂ := 2 * b) hab; omega)
        obtain ⟨k, ⟨j, rfl⟩, hkN⟩ :=
          (hinf_ev.sdiff (Set.finite_Iio N)).nonempty
        exact ⟨idx (2 * j), Nat.le_of_not_lt hkN, hidx_ge (2 * j), ⟨j, rfl⟩⟩
    obtain ⟨A, hA_not, hA_freq⟩ := hpick
    have hAc : Aᶜ ∈ freeU := freeU.compl_mem_iff_notMem.mpr hA_not
    have hev_Ac := htend ((isOpen_openTube hb hAc).mem_nhds rfl)
    obtain ⟨N₁, hN₁⟩ := Filter.eventually_atTop.mp hev_Ac
    obtain ⟨k, hkN₁, hkN₀, hrkA⟩ := hA_freq N₁
    obtain ⟨n, hnAc, htn⟩ := (mem_openTube_iff_tubeRow (hne k)).mp (hN₁ k hkN₁)
    rw [hr_eq k hkN₀] at htn
    cases htn
    exact hnAc hrkA

/-- Whenever `B` has an isolated point `b`, `BiconnectedBridgeTree B` is not homogeneous:
`base b` is not the limit of any sequence avoiding `base b`, whereas `child (apex 0) ordZero`
is the limit of an injective sequence inside row `0` of `copy (apex 0)`. -/
theorem not_homogeneousSpace_of_isolated (b : B) (hb : IsOpen ({b} : Set B)) :
    ¬ HomogeneousSpace (BiconnectedBridgeTree B) := by
  intro hhom
  obtain ⟨h, hmap⟩ := hhom.out (child (apex 0) ordZero) (base b)
  -- Build a sequence in `Z` converging to `p = (someEndpoint, 0)` with heights `1 / (k + 5)`.
  let zSeq (k : ℕ) : Z :=
    ⟨(KnasterKuratowski.someEndpoint, 1 / ((k : ℝ) + 5)),
      KnasterKuratowski.someEndpoint_mem.1,
      ⟨by positivity, by
        have hkpos : (0 : ℝ) < (k : ℝ) + 5 := by positivity
        rw [div_lt_div_iff₀ hkpos two_pos]
        linarith⟩,
      iff_of_true KnasterKuratowski.someEndpoint_mem
        ⟨1 / ((k : ℚ) + 5), by push_cast; rfl⟩⟩
  have hz_tend : Tendsto zSeq atTop (𝓝 p) := by
    rw [tendsto_subtype_rng]
    change Tendsto (fun k : ℕ ↦ (KnasterKuratowski.someEndpoint, 1 / ((k : ℝ) + 5)))
      atTop (𝓝 (KnasterKuratowski.someEndpoint, (0 : ℝ)))
    refine tendsto_const_nhds.prodMk_nhds ?_
    have h1 : Tendsto (fun k : ℕ ↦ (k : ℝ) + 5) atTop atTop :=
      tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
    exact tendsto_const_nhds.div_atTop h1
  let sSeq (k : ℕ) : BiconnectedBridge.Space := slice 0 (zSeq k)
  have hs_tend : Tendsto sSeq atTop (𝓝 ordZero.val) :=
    (continuous_slice 0).continuousAt.tendsto.comp hz_tend
  let xSeq (k : ℕ) : BiconnectedBridgeTree B := copy (apex 0) (sSeq k)
  have hx_tend : Tendsto xSeq atTop (𝓝 (child (apex 0) ordZero)) := by
    have := (continuous_copy (B := B) (apex 0)).continuousAt.tendsto.comp hs_tend
    simpa only [xSeq, Function.comp_def, copy_ord] using this
  have hx_ne : ∀ k, xSeq k ≠ child (apex 0) ordZero := by
    intro k heq
    have hz_ne_q : zSeq k ≠ q := by
      intro hzq
      have h2 := congrArg (fun z : Z ↦ z.val.2) hzq
      change (1 : ℝ) / ((k : ℝ) + 5) = 1 / 4 at h2
      have hkpos : (0 : ℝ) < (k : ℝ) + 5 := by positivity
      have : (4 : ℝ) = (k : ℝ) + 5 := by
        field_simp at h2
        linarith
      linarith
    let ordk : BiconnectedBridge.Ord :=
      ⟨sSeq k,
        fun h ↦ UltrafilterNat.ofNat_ne_infty 0
          (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.2) h),
        fun _ h ↦ hz_ne_q (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h)⟩
    have hck : xSeq k = child (apex 0) ordk := copy_ord (apex 0) ordk
    rw [hck] at heq
    have hord : ordk = ordZero := (BiconnectedBridgeTree.child.inj heq).2
    have h2 := congrArg (fun r : BiconnectedBridge.Ord ↦ r.val.val.1.val.2) hord
    change (1 : ℝ) / ((k : ℝ) + 5) = 0 at h2
    have hpos : (0 : ℝ) < (1 : ℝ) / ((k : ℝ) + 5) := by positivity
    linarith
  have hfx_tend : Tendsto (fun k ↦ h (xSeq k)) atTop (𝓝 (base b)) := by
    rw [← hmap]
    exact h.continuous.continuousAt.tendsto.comp hx_tend
  have hfx_ne : ∀ k, h (xSeq k) ≠ base b := fun k heq ↦
    hx_ne k (h.injective (heq.trans hmap.symm))
  exact not_tendsto_base_of_isolated hb (fun k ↦ h (xSeq k)) hfx_ne hfx_tend

/-- Whenever `B` is nonempty and scattered, it has an isolated point, so `BiconnectedBridgeTree B`
is not homogeneous. -/
theorem not_homogeneousSpace_of_scattered [Nonempty B] [ScatteredSpace B] :
    ¬ HomogeneousSpace (BiconnectedBridgeTree B) := by
  obtain ⟨b, -, U, hU, hUsub⟩ :=
    scatteredSpace_iff_exists_isolated.mp (inferInstance : ScatteredSpace B)
      Set.univ Set.univ_nonempty
  have hb : IsOpen ({b} : Set B) := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    rw [mem_singleton_iff] at hx
    subst hx
    exact mem_of_superset hU (by simpa only [inter_univ] using hUsub)
  exact not_homogeneousSpace_of_isolated b hb

end Generic

end TopologyByExample.BiconnectedBridgeTree

namespace TopologyByExample.BridgeProfiles

open TopologyByExample.BiconnectedBridgeTree

/-! ### Instantiations for the six ZFC Lipham-space strata -/

private theorem isOpen_singleton_zero_omegaOne : IsOpen ({(⊥ : OmegaOne)} : Set OmegaOne) := by
  have heq : ({(⊥ : OmegaOne)} : Set OmegaOne) = Set.Iio (Order.succ (⊥ : OmegaOne)) := by
    ext x
    simp only [Set.mem_singleton_iff, Set.mem_Iio, Order.lt_succ_iff, le_bot_iff]
  rw [heq]
  exact isOpen_Iio

private theorem isOpen_singleton_plankZero :
    IsOpen ({(((⊥ : OmegaOne) : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ))} :
      Set (OnePoint OmegaOne × OnePoint ℕ)) := by
  have h1 : IsOpen ({((⊥ : OmegaOne) : OnePoint OmegaOne)} : Set (OnePoint OmegaOne)) := by
    simpa only [Set.image_singleton] using
      (OnePoint.isOpenEmbedding_coe (X := OmegaOne)).isOpenMap
        ({(⊥ : OmegaOne)} : Set OmegaOne) isOpen_singleton_zero_omegaOne
  have h2 : IsOpen ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    simpa only [Set.image_singleton] using
      (OnePoint.isOpenEmbedding_coe (X := ℕ)).isOpenMap ({(0 : ℕ)} : Set ℕ) (isOpen_discrete _)
  rw [← Set.singleton_prod_singleton]
  exact h1.prod h2

private instance : TotallyDisconnectedSpace (OnePoint OmegaOne × OnePoint ℕ) := by
  let : TotallySeparatedSpace (OnePoint OmegaOne) :=
    (Homeomorph.totallySeparatedSpace_iff (onePointHomeomorphWithTop OmegaOne)).2
      totallySeparatedSpace_of_wellFoundedLT
  let : TotallySeparatedSpace (OnePoint ℕ) :=
    (Homeomorph.totallySeparatedSpace_iff (onePointHomeomorphWithTop ℕ)).2
      totallySeparatedSpace_of_wellFoundedLT
  infer_instance

namespace Corkscrew

/-- The bridge tree over the Tychonoff corkscrew is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Corkscrew :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over the Tychonoff corkscrew is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace Corkscrew :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over the Tychonoff corkscrew is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace Corkscrew :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over the Tychonoff corkscrew has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Corkscrew := by
  let : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  exact BiconnectedBridgeTree.hasCountableDispersionSet

/-- The bridge tree over the Tychonoff corkscrew is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace Corkscrew := by
  let : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  exact BiconnectedBridgeTree.not_homogeneousSpace_of_scattered

end Corkscrew

namespace DeletedPlank

/-- The bridge tree over the deleted Tychonoff plank is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology DeletedPlank :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over the deleted Tychonoff plank is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace DeletedPlank :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over the deleted Tychonoff plank is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace DeletedPlank :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over the deleted Tychonoff plank has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet DeletedPlank :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The bridge tree over the deleted Tychonoff plank is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace DeletedPlank := by
  let b : DeletedTychonoffPlank :=
    ⟨(((⊥ : OmegaOne) : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ)),
      fun h ↦ OnePoint.coe_ne_infty (⊥ : OmegaOne) (congrArg Prod.fst h)⟩
  have hb : IsOpen ({b} : Set DeletedTychonoffPlank) := by
    have heq : ({b} : Set DeletedTychonoffPlank) =
        Subtype.val ⁻¹' {(((⊥ : OmegaOne) : OnePoint OmegaOne),
          ((0 : ℕ) : OnePoint ℕ))} := by
      ext x
      simp [b, Subtype.ext_iff, Set.mem_preimage]
    rw [heq]
    exact isOpen_singleton_plankZero.preimage continuous_subtypeVal
  exact BiconnectedBridgeTree.not_homogeneousSpace_of_isolated b hb

end DeletedPlank

namespace OrdinalSeed

/-- The bridge tree over `ω₁` is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology OrdinalSeed :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over `ω₁` is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace OrdinalSeed :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over `ω₁` is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace OrdinalSeed :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over `ω₁` has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet OrdinalSeed :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The bridge tree over `ω₁` is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace OrdinalSeed :=
  BiconnectedBridgeTree.not_homogeneousSpace_of_isolated ⊥ isOpen_singleton_zero_omegaOne

end OrdinalSeed

namespace Plank

/-- The bridge tree over the compact Tychonoff plank is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Plank :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over the compact Tychonoff plank is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace Plank :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over the compact Tychonoff plank is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace Plank :=
  BiconnectedBridgeTree.not_lindelofSpace

/-- The bridge tree over the compact Tychonoff plank is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace Plank :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over the compact Tychonoff plank has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Plank :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The bridge tree over the compact Tychonoff plank is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace Plank :=
  BiconnectedBridgeTree.not_homogeneousSpace_of_isolated
    (((⊥ : OmegaOne) : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ)) isOpen_singleton_plankZero

end Plank

namespace BingH

/-- The bridge tree over Bing's Example H is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology BingH :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over Bing's Example H is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace BingH :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over Bing's Example H is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace BingH :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over Bing's Example H has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet BingH :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The bridge tree over Bing's Example H is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace BingH :=
  BiconnectedBridgeTree.not_homogeneousSpace_of_isolated
    (BingExampleH.liftBinary ∅ 0)
    (BingExampleH.isOpen_singleton_of_not_principal (BingExampleH.liftBinary_not_principal ∅ 0))

end BingH

namespace Point

/-- The bridge tree over a point is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Point :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over a point is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace Point :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over a point is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace Point :=
  BiconnectedBridgeTree.not_lindelofSpace

/-- The bridge tree over a point is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace Point :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over a point has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Point :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The bridge tree over a point is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace Point :=
  BiconnectedBridgeTree.not_homogeneousSpace_of_isolated () (isOpen_discrete _)

end Point

end TopologyByExample.BridgeProfiles

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.OrderMore
section _Consolidated_002

/-!
# Isolated points and countable intersections of open sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open Order
open scoped Ordinal

/-- Only the false proposition is nonisolated. -/
theorem sierpinski_almost : AlmostDiscreteSpace Prop := by
  refine ⟨False, ?_, ?_⟩
  · intro h
    have he := FortissimoSierpinski.isOpen_prop_iff.mp h rfl
    exact absurd (show True = False from he) (by simp)
  · intro x hx
    rw [show x = True by simp_all]
    exact isOpen_singleton_true

/-- Adjoining an isolated point leaves just one nonisolated point. -/
theorem point_sierpinski_almost : AlmostDiscreteSpace (Unit ⊕ Prop) := by
  obtain ⟨p, hp, h⟩ := sierpinski_almost.exists_not_isOpen_singleton
  refine ⟨.inr p, ?_, ?_⟩
  · intro ho
    apply hp
    have he : Sum.inr ⁻¹' ({Sum.inr p} : Set (Unit ⊕ Prop)) = {p} := by ext; simp
    rw [← he]
    exact (isOpen_sum_iff.mp ho).2
  · rintro (x|x) hx
    · simpa using isOpenMap_inl ({x} : Set Unit) (isOpen_discrete _)
    · simpa using isOpenMap_inr {x} (h x fun he ↦ hx (congrArg Sum.inr he))

/-- The excluded point is the only nonisolated point of the either–or space. -/
theorem EitherOr.almost :
    AlmostDiscreteSpace (OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  refine ⟨.inl OpenExtension.point, ?_, ?_⟩
  · intro ho
    have h := isOpen_sum_iff'.mp ho rfl (WithTopology.toTopology ⊥ (0 : ℝ))
    exact Option.some_ne_none _ (Sum.inl.inj h)
  · intro x hx
    exact isOpen_sum_iff'.mpr fun h ↦ (hx (Eq.symm h)).elim

/-- Only the distinguished point of Arens–Fort is nonisolated. -/
theorem ArensFort.almost : AlmostDiscreteSpace ArensFort := by
  refine ⟨basePoint, fun h ↦ ?_, fun _ hn ↦ isOpen_singleton_of_ne hn⟩
  have hc := columnFilter_le_nhds (h.mem_nhds (mem_singleton _))
  obtain ⟨m,hm⟩ :=
    (mem_columnFilter.mp (inter_mem hc (compl_singleton_mem_columnFilter basePoint))).exists
  obtain ⟨n,hn,hn'⟩ := hm.exists
  exact hn' hn

namespace OrdinalSpace

private theorem almost {α : Ordinal.{0}} (h : ω < α) (h' : α ≤ ω * 2) :
    AlmostDiscreteSpace (Iio α) := by
  refine ⟨⟨ω,h⟩, ?_, ?_⟩
  · intro ho
    have hh := isOpen_Iio.isOpenEmbedding_subtypeVal.isOpenMap _ ho
    rw [image_singleton] at hh
    exact SuccOrder.isOpen_singleton_iff.mp hh Ordinal.isSuccLimit_omega0
  intro x hx
  have hn : ¬IsSuccLimit x.val := by
    intro hl
    have hw := Ordinal.omega0_le_of_isSuccLimit hl
    have hlt : ω < x.val := lt_of_le_of_ne hw (fun he ↦ hx (Subtype.ext he.symm))
    have hh := Ordinal.omega0_le_of_isSuccLimit (Ordinal.isSuccLimit_sub hl.isSuccPrelimit hlt)
    have hge : ω + ω ≤ x.val := by
      simpa [Ordinal.add_sub_cancel_of_le hw] using add_le_add_right hh ω
    rw [Ordinal.mul_two] at h'
    exact (x.property.trans_le h').not_ge hge
  have ho := SuccOrder.isOpen_singleton_iff.mpr hn
  convert ho.preimage (continuous_subtypeVal (p := fun y ↦ y ∈ Iio α)) using 1
  ext
  simp [Subtype.ext_iff]

/-- Below ω+1 the first infinite ordinal is the only nonisolated point. -/
theorem almost_succ : AlmostDiscreteSpace (Iio (ω + 1 : Ordinal.{0})) :=
  almost omega0_lt_omega0_add_one (by
    rw [Ordinal.mul_two]
    exact add_le_add_right Ordinal.one_lt_omega0.le _)

/-- Below ω·2 the first infinite ordinal is still the only nonisolated point. -/
theorem almost_limit : AlmostDiscreteSpace (Iio (ω * 2 : Ordinal.{0})) :=
  almost omega0_lt_omega0_mul_two le_rfl

end OrdinalSpace

/-- Countably many cocountable neighbourhoods of the new point have
cocountable intersection. -/
theorem Fortissimo.p_space {Y : Type*} : PSpace (Fortissimo Y) := by
  constructor
  intro s hs
  obtain ⟨U,hu,rfl⟩ := hs.eq_iInter_nat
  intro hp
  rw [preimage_iInter, compl_iInter]
  exact countable_iUnion fun n ↦ hu n (mem_iInter.mp hp n)

/-- The extra required point persists under countable intersection. -/
theorem FortissimoSierpinski.p_space : PSpace FortissimoSierpinski := by
  constructor
  intro s hs
  obtain ⟨U,hu,rfl⟩ := hs.eq_iInter_nat
  intro hp
  have h n := hu n (mem_iInter.mp hp n)
  refine ⟨mem_iInter.mpr fun n ↦ (h n).1, (countable_iUnion fun n ↦ (h n).2).mono ?_⟩
  intro a ha
  exact mem_iUnion.mpr (not_forall.mp fun hh ↦ ha (mem_iInter.mpr hh))

/-- The doubled cocountable topology is a P-space. -/
theorem CocountableReal.double_p_space :
    PSpace (CocountableTopology ℝ × WithTopology Bool ⊤) := by
  have : PSpace (CocountableTopology ℝ) := by
    constructor
    intro s hs
    obtain ⟨U,hu,rfl⟩ := hs.eq_iInter_nat
    apply CocountableTopology.isOpen_iff.mpr
    rintro ⟨x,hx⟩
    rw [compl_iInter]
    exact countable_iUnion fun n ↦ CocountableTopology.isOpen_iff.mp (hu n) ⟨x,mem_iInter.mp hx n⟩
  have : PSpace (WithTopology Bool ⊤) := by
    constructor
    intro s hs
    obtain ⟨U,hu,rfl⟩ := hs.eq_iInter_nat
    apply (IndiscreteTopology.isOpen_iff _).mpr
    refine or_iff_not_imp_left.mpr fun hn ↦ ?_
    obtain ⟨x,hx⟩ := ne_empty_iff_nonempty.mp hn
    exact eq_univ_of_forall fun y ↦ mem_iInter.mpr fun n ↦ by
      have he := ((IndiscreteTopology.isOpen_iff _).mp (hu n)).resolve_left
        (show (U n).Nonempty from ⟨x,mem_iInter.mp hx n⟩).ne_empty
      rw [he]
      trivial
  infer_instance

/-- An infinite list of independent coordinate conditions cannot be imposed
by a single neighbourhood of a principal point. -/
theorem BingExampleG.not_p_space : ¬ PSpace Space := by
  classical
  intro h
  let q (n : ℕ) : Coord := {0,(n : ℝ)}
  have hq : Function.Injective q := by
    intro m n he
    rcases pair_eq_pair_iff.mp he with he|he
    · exact_mod_cast he.2
    · exact_mod_cast he.2.trans he.1
  let U (n) := cyl (point 0) {q n}
  have ho (n) : IsOpen (U n) := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    exact (nhds_basis x).mem_iff.mpr ⟨{q n},trivial,fun _ hy ↦
      cyl_trans hx (basic_subset_cyl _ _ hy)⟩
  obtain ⟨f,-,hf⟩ := (nhds_point 0).mem_iff.mp
    ((PSpace.isOpen_iInter U ho).mem_nhds (mem_iInter.mpr fun _ ↦ mem_cyl_self _ _))
  obtain ⟨r,hr,hn⟩ := ((infinite_range_of_injective hq).sdiff f.finite_toSet).nonempty
  obtain ⟨n,rfl⟩ := hr
  let x : Space := ⟨(point 0).support \ {q n}⟩
  have hx : x ∈ cyl (point 0) f := by
    intro p hp
    exact ⟨fun hh ↦ hh.1,fun hh ↦ ⟨hh,fun he ↦ hn ((show p = q n from he) ▸ hp)⟩⟩
  have hh := mem_iInter.mp (hf hx) n (q n) (Finset.mem_singleton_self _)
  exact (hh.mpr (show 0 ∈ q n from Or.inl rfl)).2 rfl

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.OrderMoreCozero
section _Consolidated_003

/-!
# Obstructions to basic disconnectedness from isolated points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open _root_.OnePoint

/-- A convergent sequence of distinct isolated points in a T₁ space
prevents basic disconnectedness. -/
theorem not_basic_of_isolated {X : Type*} [TopologicalSpace X] [T1Space X]
    {f : ℕ → X} {x : X} (hf : Function.Injective f) (ho : ∀ n, IsOpen {f n})
    (ht : Tendsto f atTop (𝓝 x)) : ¬ BasicallyDisconnectedSpace X := by
  classical
  intro h
  let A := range (fun n ↦ f (2*n))
  have ha : IsCozero A := by
    have hh (n) : IsCozero {f n} := by
      have hc : IsClopen {f n} := ⟨isClosed_singleton,ho n⟩
      refine ⟨({f n} : Set X).indicator (fun _ ↦ 1), hc.continuous_indicator continuous_const, ?_⟩
      ext y
      by_cases hy : y = f n <;> simp [hy]
    have he : A = ⋃₀ range (fun n ↦ ({f (2*n)} : Set X)) := by ext; simp [A]
    rw [he]
    exact isCozero_sUnion (countable_range _) (by rintro _ ⟨n,rfl⟩; exact hh _)
  have ht' : Tendsto (fun n : ℕ ↦ 2*n) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ by simp only [id_eq]; omega) tendsto_id
  have hx : x ∈ closure A := isClosed_closure.mem_of_tendsto (ht.comp ht')
    (Eventually.of_forall fun n ↦ subset_closure (mem_range_self n))
  obtain ⟨n, hn⟩ := eventually_atTop.mp (ht.eventually ((h.out A ha).mem_nhds hx))
  obtain ⟨z,he,m,hm⟩ := mem_closure_iff.mp (hn (2*n+1) (by omega)) _ (ho (2*n+1)) rfl
  have heq : 2*m = 2*n+1 := hf (hm.trans he)
  omega

private theorem not_basic_of_omega {X : Type*} [TopologicalSpace X] [T1Space X]
    {e : OmegaOne → X} (he : IsOpenEmbedding e) : ¬ BasicallyDisconnectedSpace X := by
  let g := Infinite.natEmbedding OmegaOne
  let f := Order.succ ∘ g
  obtain ⟨a,φ,hφ,ht⟩ := SeqCompactSpace.tendsto_subseq f
  have hi : Function.Injective f := Order.succ_strictMono.injective.comp g.injective
  refine not_basic_of_isolated (he.injective.comp (hi.comp hφ.injective)) ?_
    ((he.continuous.tendsto a).comp ht)
  intro n
  simpa only [image_singleton,Function.comp_apply,f] using he.isOpenMap _
    (OmegaOnePlusOneDoubledEndpoint.isOpen_singleton_succ (g (φ n)))

/-- A countable convergent sequence of isolated successor ordinals survives
the doubling of the endpoint. -/
theorem OmegaOnePlusOneDoubledEndpoint.not_basic :
    ¬ BasicallyDisconnectedSpace OmegaOnePlusOneDoubledEndpoint := by
  have := t1Space
  exact not_basic_of_omega isOpenEmbedding_embed

/-- A copy of the ordinal space is open in a plank of the corkscrew. -/
theorem TychonoffCorkscrew.not_basic : ¬ BasicallyDisconnectedSpace Space :=
  not_basic_of_omega openEmbedding_ordinals

/-- The finite ordinals converge to any point above all of them. -/
theorem CofiniteLeftRayOmegaOne.not_basic :
    ¬ BasicallyDisconnectedSpace CofiniteLeftRayOmegaOne := by
  obtain ⟨b,hb⟩ := exists_forall_nat_lt
  refine not_basic_of_isolated (x := b) nat_strictMono.injective isOpen_singleton_nat ?_
  intro U hu
  obtain ⟨F,hF,-,h⟩ := mem_nhds_iff.mp hu
  obtain ⟨n,hn⟩ := (hF.preimage nat_strictMono.injective.injOn).bddAbove
  change ∀ᶠ i in atTop, nat i ∈ U
  filter_upwards [eventually_gt_atTop n] with i hi
  exact h ⟨(hb i).le,fun h' ↦ hi.not_ge (hn h')⟩

/-- At infinity every sequence of distinct isolated points converges. -/
theorem OpcArensFort.not_basic : ¬ BasicallyDisconnectedSpace (OnePoint ArensFort) := by
  let f (n : ℕ) := ArensFort.equivProd.symm (1,n)
  have hi : Function.Injective f := fun _ _ he ↦
    congrArg Prod.snd (ArensFort.equivProd.symm.injective he)
  refine not_basic_of_isolated (x := ∞) (OnePoint.coe_injective.comp hi) ?_ ?_
  · intro n
    have hn : f n ≠ ArensFort.basePoint := fun he ↦ one_ne_zero
      (congrArg Prod.fst (ArensFort.equivProd.symm.injective he))
    simpa only [image_singleton,Function.comp_apply] using isOpenEmbedding_coe.isOpenMap _
      (ArensFort.isOpen_singleton_of_ne hn)
  · refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    have hf := ArensFort.finite_of_isCompact ((isOpen_iff_of_mem hu).mp ho).2
    obtain ⟨n,hn⟩ := (hf.preimage hi.injOn).bddAbove
    filter_upwards [eventually_gt_atTop n] with i hi'
    exact not_not.mp fun h ↦ hi'.not_ge (hn h)

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.OrderedCountableClosed
section _Consolidated_004

/-!
# Ordered spaces in which every countable subset is closed

In the order topology, a countable intersection of neighbourhoods of a point
still contains a neighbourhood. Indeed, shrink to closed intervals and avoid
their countably many endpoints other than the given point. If some interval
has the given point as an endpoint, its corresponding closed ray is already
a neighbourhood.

Thus the space is a regular P-space and has a clopen basis. If there are no
isolated points, no singleton can be a countable intersection of open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableClosed

variable {X : Type} [LinearOrder X] [τ : TopologicalSpace X] [OrderTopology X]

/-- The closures of two disjoint open rays meet at any interior point of a dense order. -/
theorem notExtremallyDisconnected [Nontrivial X] [DenselyOrdered X] :
    ¬ExtremallyDisconnected X := by
  intro _
  obtain ⟨a, b, hab⟩ := exists_pair_lt X
  obtain ⟨x, ha, hb⟩ := exists_between hab
  have hd : Disjoint (Iio x) (Ioi x) :=
    Set.disjoint_left.mpr fun _ h₁ h₂ ↦ (not_lt_of_ge (le_of_lt h₁)) h₂
  have h := ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd isOpen_Iio isOpen_Ioi
  rw [closure_Iio' ⟨a, ha⟩, closure_Ioi' ⟨b, hb⟩] at h
  exact Set.disjoint_left.mp h self_mem_Iic self_mem_Ici

variable (hc : ∀ s : Set X, s.Countable → IsClosed s)

include hc

private theorem rays {x : X} (a : ℕ → X) (h : ∀ n, Ici (a n) ∈ 𝓝 x) :
    (⋂ n, Ici (a n)) ∈ 𝓝 x := by
  by_cases hx : x ∈ range a
  · obtain ⟨m, hm⟩ := hx
    refine mem_of_superset (h m) (subset_iInter fun n ↦ Ici_subset_Ici.mpr ?_)
    rw [hm]
    exact mem_of_mem_nhds (h n)
  obtain ⟨u, v, huv, hn, hs⟩ := exists_Icc_mem_subset_of_mem_nhds
    ((hc _ (countable_range a)).isOpen_compl.mem_nhds hx)
  refine mem_of_superset hn (subset_iInter fun n y hy ↦ le_trans ?_ hy.1)
  have ha : a n ≤ x := mem_of_mem_nhds (h n)
  exact le_of_not_ge fun hu ↦ hs ⟨hu, ha.trans huv.2⟩ (mem_range_self n)

/-- Closure of countable sets in the order topology implies the P-space property. -/
theorem pSpace : PSpace X where
  isOpen_of_isGδ S hS := by
    obtain ⟨U, ho, rfl⟩ := hS.eq_iInter_nat
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    choose a b _ hn hs using fun n ↦
      exists_Icc_mem_subset_of_mem_nhds ((ho n).mem_nhds (mem_iInter.mp hx n))
    have ha := rays hc (x := x) a fun n ↦ mem_of_superset (hn n) Icc_subset_Ici_self
    have hb := rays (X := Xᵒᵈ) hc (x := x) b fun n ↦
      mem_of_superset (hn n) Icc_subset_Iic_self
    exact mem_of_superset (inter_mem ha hb) fun y hy ↦ mem_iInter.mpr fun n ↦
      hs n ⟨mem_iInter.mp hy.1 n, mem_iInter.mp hy.2 n⟩

theorem totallyDisconnected : TotallyDisconnectedSpace X := by
  have := pSpace hc
  have : ZeroDimensionalSpace X := PSpace.zeroDimensionalSpace
  infer_instance

theorem notPreconnected [Nontrivial X] : ¬PreconnectedSpace X := by
  intro _
  have := totallyDisconnected hc
  obtain ⟨x, y, h⟩ := exists_pair_ne X
  exact h (isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y))

theorem notConnected [Nontrivial X] : ¬ConnectedSpace X :=
  fun _ ↦ notPreconnected hc inferInstance

variable [Nonempty X] (hd : ∀ x : X, ¬IsOpen ({x} : Set X))

include hd

theorem notPerfectlyNormal : ¬PerfectlyNormalSpace X := by
  intro _
  have := pSpace hc
  obtain ⟨x⟩ := ‹Nonempty X›
  exact hd x (isOpen_of_isGδ isClosed_singleton.isGδ)

theorem notSubmetrizable : ¬SubmetrizableSpace X := by
  intro h
  have hp := pSpace hc
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨t, hle, hm⟩ := h.exists_metrizable_le
  have hg : @IsGδ X t {x} := by
    let := t
    exact IsGδ.singleton x
  obtain ⟨U, ho, he⟩ := hg.eq_iInter_nat
  apply hd x
  rw [he]
  apply @PSpace.isOpen_iInter X τ hp
  exact fun n ↦ hle _ (ho n)

theorem notLocallyConnected : ¬LocallyConnectedSpace X := by
  intro _
  have := totallyDisconnected hc
  obtain ⟨x⟩ := ‹Nonempty X›
  apply hd x
  rw [← connectedComponent_eq_singleton]
  exact isOpen_connectedComponent

theorem notLocallyInjectivelyPathConnected : ¬LocallyInjectivelyPathConnectedSpace X :=
  fun _ ↦ notLocallyConnected hc hd inferInstance

theorem notCW : ¬CWComplexSpace X :=
  fun _ ↦ notLocallyConnected hc hd CWComplexes.cw_locallyConnected

end TopologyByExample.CountableClosed

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.OrdinalClosure
section _Consolidated_005

/-!
# Endpoints of complete orders

The least element obstructs a two-sided real chart. Adjoining a greatest
element to an ordinal space yields another ordinal space and preserves
the cardinality of the power set of the reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- Use the complete order on the double arrow also for the order topology. -/
theorem DoubleArrow.completeOrderWitness :
    ∃ o : CompleteLinearOrder DoubleArrow,
      @OrderTopology DoubleArrow _ o.toLinearOrder.toPartialOrder.toPreorder :=
  ⟨inferInstance, DoubleArrow.instOrderTopology⟩

/-- Use the complete lexicographic order also for the order topology. -/
theorem LexicographicSquare.completeOrderWitness :
    ∃ o : CompleteLinearOrder LexicographicSquare,
      @OrderTopology LexicographicSquare _ o.toLinearOrder.toPartialOrder.toPreorder :=
  ⟨ProdLex.instCompleteLinearOrder, LexicographicSquare.instOrderTopology⟩

variable {X : Type*} [TopologicalSpace X]

/-- An endpoint of a complete linear order cannot have a chart in the real line. -/
theorem completeLinearOrder_not_line
    (h : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    ¬LocalModels.Charts X ℝ := by
  obtain ⟨o, ho⟩ := h
  intro he
  obtain ⟨e, hx⟩ := he.out (⊥ : X)
  obtain ⟨a, b, hm, ht, hs⟩ := exists_Icc_mem_subset_of_mem_nhds
    (e.open_target.mem_nhds (e.map_source hx))
  have hab : a ≤ b := hm.1.trans hm.2
  obtain ⟨ha, hb⟩ := Icc_mem_nhds_iff.mp ht
  have hmin : ∀ t, e.symm (e ⊥) ≤ e.symm t := fun t ↦ by rw [e.left_inv hx]; exact bot_le
  rcases (e.continuousOn_symm.mono hs).strictMonoOn_of_injOn_Icc' hab (e.symm.injOn.mono hs)
    with h | h
  · exact (h (left_mem_Icc.mpr hab) hm ha).not_ge (hmin a)
  · exact (h hm (right_mem_Icc.mpr hab) hb).not_ge (hmin b)

/-- One-point compactification preserves the order topology of a well-order. -/
theorem OrdinalTopologySpace.onePoint (h : OrdinalTopologySpace X) :
    OrdinalTopologySpace (OnePoint X) := by
  obtain ⟨o, hw, ht⟩ := h.out
  obtain ⟨e, _, _⟩ := exists_onePoint_homeomorph_withTop_of_wellFoundedLT (W := X)
  exact (Homeomorph.ordinalTopology_iff e).mpr ⟨inferInstance, inferInstance, inferInstance⟩

omit [TopologicalSpace X] in
/-- Adjoining one point preserves the cardinality of the power set of the reals. -/
theorem onePoint_power_continuum (h : #X = 2 ^ 𝔠) : #(OnePoint X) = 2 ^ 𝔠 := by
  change #(Option X) = _
  rw [mk_option, h, add_eq_left (aleph0_le_continuum.trans (Cardinal.cantor _).le)
    (one_le_aleph0.trans (aleph0_le_continuum.trans (Cardinal.cantor _).le))]

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.TreeIncidenceRealisation
section _Consolidated_006

/-!
# Compact uniquely homogeneous spaces with discontinuous composition

Take finitely supported tuples on a binary tree. Each coordinate has its
own incidence labels, so every homeomorphism acts by translation. A proper
closed set is closed in the ambient product and supported on finitely many
paths. This ensures compactness and makes translations along any path
converge to the identity in the compact-open topology.

Choose a nonidentity translation at each node. The inverse products on pairs
of siblings form a compact set K missing the identity element. Every pair of
neighbourhoods of the identity homeomorphism contains a pair of sibling
translations. Their composition sends a point of K to the identity element.
This contradicts continuity of composition, even on taking a product with
a second space.

The uncountable versions take a product with a compact Boolean incidence factor,
which splits every homeomorphism. For a nonseparable factor there is no
countable dense set and countable dense homogeneity holds vacuously.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

open HomeoGroups Axes

/-- The space of finitely supported tuples on the binary tree, labelled by the pairwise
nonhomeomorphic models built from `M`. -/
abbrev FanSpace (M : Model) := GroupOf (FanLabels.models M)

/-- The homeomorphism group of a tree incidence space does not have continuous operations in the
compact-open topology, even after taking a product with any nonempty T₁ space. -/
theorem not_compactOpenHomeoGroup_tree (M : ℕ → Model) :
    ¬ CompactOpenHomeoGroup (GroupOf M) ∧
    ∀ (Y : Type) [TopologicalSpace Y] [T1Space Y] [Nonempty Y],
      ¬ CompactOpenHomeoGroup (Y × GroupOf M) := by
  choose a ha using fun i ↦ exists_ne (1 : (M i).G)
  let f := fun i ↦ translate M (put i (a i))
  have hb (i j : ℕ) (h : (i, j) ∈ Spaces.Incidence.Tree.Bad) :
      ((f i).trans (f j)).symm 1 ∈ bad M a := by
    refine ⟨(i, j), h, ?_⟩
    change _ = (put (M := M) i (a i))⁻¹ * ((put j (a j))⁻¹ * 1)
    rw [mul_one]
  have hk := bad_compact M a ha
  have hn := one_not_bad M a ha
  exact ⟨notCog_of_siblings 1 _ hk hn f (path_continuous M a) hb,
    fun Y _ _ _ ↦ notCog_of_siblings_prod 1 _ hk hn f (path_continuous M a) hb Y⟩

/-- Every homeomorphism of a fan space is a left translation. -/
theorem fanSpace_shift (M : Model) (f : FanSpace M ≃ₜ FanSpace M) :
    ∃ g, ∀ x, f x = g * x :=
  shift _ (FanLabels.distinct M) f

/-- A fan space is uniquely homogeneous. -/
instance fanSpace_uniquelyHomogeneous (M : Model) : UniquelyHomogeneousSpace (FanSpace M) :=
  sharp_of_translations (translate _) (fun _ _ ↦ rfl) (fanSpace_shift M)

/-- There is a compact, uniquely homogeneous, non-Hausdorff T₁ space sharing with the fan space
of `M` commutativity and torsion of the homeomorphism group and bihomogeneity, whose
homeomorphism group fails to have continuous operations in the compact-open topology, is
countable exactly when `small`, and which is countable dense homogeneous exactly when `cdh`. -/
def CompactTreeProfile (M : Model) (small cdh : Prop) : Prop :=
  ∃ (Z : Type) (_ : TopologicalSpace Z), UniquelyHomogeneousSpace Z ∧
    CompactSpace Z ∧ ¬ T2Space Z ∧ T1Space Z ∧
    (CountableHomeomorphismGroup Z ↔ small) ∧
    (AbelianHomeomorphismGroup Z ↔ AbelianHomeomorphismGroup (FanSpace M)) ∧
    (TorsionHomeomorphismGroup Z ↔ TorsionHomeomorphismGroup (FanSpace M)) ∧
    (BihomogeneousSpace Z ↔ BihomogeneousSpace (FanSpace M)) ∧
    ¬ CompactOpenHomeoGroup Z ∧ (CountableDenseHomogeneousSpace Z ↔ cdh)

/-- The fan space itself realises the profile with a countable homeomorphism group. -/
theorem compactTreeProfile_countable (M : Model) : CompactTreeProfile M True False := by
  have ht := notT2 (FanLabels.models M)
  exact ⟨FanSpace M, inferInstance, inferInstance, inferInstance, ht, inferInstance,
    iff_true_intro (countable_of_translations (fanSpace_shift M)), Iff.rfl, Iff.rfl, Iff.rfl,
    (not_compactOpenHomeoGroup_tree _).1, iff_false_intro (not_cdh_of_separable_of_not_t2 ht)⟩

/-- A split product of an uncountable compact factor with the fan space realises the profile
with an uncountable homeomorphism group, with countable dense homogeneity equivalent to
nonseparability of the factor. -/
theorem compactTreeProfile_of_splits (M : Model) {X : Type} [TopologicalSpace X] [Uncountable X]
    [CompactSpace X] [T1Space X] [UniquelyHomogeneousSpace X] [AbelianHomeomorphismGroup X]
    [TorsionHomeomorphismGroup X] [BihomogeneousSpace X] (h : SplitsProduct X (FanSpace M)) :
    CompactTreeProfile M False (¬ SeparableSpace X) := by
  have := h.sharp
  have ht : ¬ T2Space (X × FanSpace M) := not_t2Space_prod_of_right (notT2 (FanLabels.models M))
  refine ⟨X × FanSpace M, inferInstance, h.sharp, inferInstance, ht, inferInstance,
    iff_false_intro not_countableHomeomorphismGroup_prod, h.abelian_iff, h.torsion_iff,
    h.bihomogeneous_iff, (not_compactOpenHomeoGroup_tree _).2 X, ?_,
    cdh_prod_of_not_separable_left⟩
  intro hd hs
  exact not_cdh_of_separable_of_not_t2 ht hd

/-- A product with the separable compact Boolean factor realises the profile with an
uncountable homeomorphism group and without countable dense homogeneity. -/
theorem compactTreeProfile_separable (M : Model) : CompactTreeProfile M False False := by
  have he : (¬ SeparableSpace BooleanFactor.X) = False :=
    propext (iff_false_intro (fun h ↦ h inferInstance))
  have h := compactTreeProfile_of_splits M (BooleanFactor.split (FanSpace M))
  rwa [he] at h

/-- A product with the nonseparable chain factor realises the profile with an uncountable
homeomorphism group and with countable dense homogeneity. -/
theorem compactTreeProfile_nonseparable (M : Model) : CompactTreeProfile M False True := by
  have he : (¬ SeparableSpace OmegaFactor.X) = True :=
    propext (iff_true_intro (AxisChain.notSeparable Axes.Omega.chain))
  exact he ▸ compactTreeProfile_of_splits M (OmegaFactor.split (FanSpace M))

/-- The homeomorphism group of the mixed fan space is not abelian. -/
theorem fanSpace_mixed_not_abelian : ¬ AbelianHomeomorphismGroup (FanSpace mixed) :=
  noncomm_of_translations (translate (FanLabels.models mixed)) (fun _ _ ↦ rfl)
    (FanLabels.noncomm mixed mixed_noncomm)

/-- The homeomorphism group of the mixed fan space is not torsion. -/
theorem fanSpace_mixed_not_torsion : ¬ TorsionHomeomorphismGroup (FanSpace mixed) :=
  aperiodic_of_translations (translate (FanLabels.models mixed)) (fun _ _ ↦ rfl)
    (FanLabels.aperiodic mixed mixed_order)

/-- The homeomorphism group of the periodic fan space is not abelian. -/
theorem fanSpace_periodic_not_abelian : ¬ AbelianHomeomorphismGroup (FanSpace periodic) :=
  noncomm_of_translations (translate (FanLabels.models periodic)) (fun _ _ ↦ rfl)
    (FanLabels.noncomm periodic periodic_noncomm)

/-- The homeomorphism group of the periodic fan space is torsion. -/
theorem fanSpace_periodic_torsion : TorsionHomeomorphismGroup (FanSpace periodic) :=
  torsion_of_translations (fanSpace_shift periodic)
    (FanLabels.torsion periodic periodic_order)

/-- The homeomorphism group of the cyclic fan space is abelian. -/
theorem fanSpace_cyclic_abelian : AbelianHomeomorphismGroup (FanSpace cyclic) :=
  comm_of_translations (fanSpace_shift cyclic)
    (FanLabels.comm cyclic cyclic_comm)

/-- The homeomorphism group of the cyclic fan space is not torsion. -/
theorem fanSpace_cyclic_not_torsion : ¬ TorsionHomeomorphismGroup (FanSpace cyclic) :=
  aperiodic_of_translations (translate (FanLabels.models cyclic)) (fun _ _ ↦ rfl)
    (FanLabels.aperiodic cyclic cyclic_order)

/-- The homeomorphism group of the ternary fan space is abelian. -/
theorem fanSpace_ternary_abelian : AbelianHomeomorphismGroup (FanSpace ternary) :=
  comm_of_translations (fanSpace_shift ternary)
    (FanLabels.comm ternary ternary_comm)

/-- The homeomorphism group of the ternary fan space is torsion. -/
theorem fanSpace_ternary_torsion : TorsionHomeomorphismGroup (FanSpace ternary) :=
  torsion_of_translations (fanSpace_shift ternary)
    (FanLabels.torsion ternary ternary_torsion)

/-- The ternary fan space is not bihomogeneous. -/
theorem fanSpace_ternary_not_bihomogeneous : ¬ BihomogeneousSpace (FanSpace ternary) :=
  nonbool_of_translations (fanSpace_shift ternary) (FanLabels.nonbool ternary ternary_nonbool)

/-- The homeomorphism group of the Boolean fan space is abelian. -/
theorem fanSpace_boolean_abelian : AbelianHomeomorphismGroup (FanSpace boolean) :=
  comm_of_translations (fanSpace_shift boolean)
    (FanLabels.comm boolean (mul_comm (G := V 2)))

/-- The homeomorphism group of the Boolean fan space is torsion. -/
theorem fanSpace_boolean_torsion : TorsionHomeomorphismGroup (FanSpace boolean) :=
  torsion_of_translations (fanSpace_shift boolean)
    (FanLabels.torsion boolean boolean_torsion)

/-- The Boolean fan space is bihomogeneous. -/
theorem fanSpace_boolean_bihomogeneous : BihomogeneousSpace (FanSpace boolean) :=
  bi_of_translations (translate (FanLabels.models boolean)) (fun _ _ ↦ rfl)
    (FanLabels.boolean boolean boolean_inv)

end TopologyByExample.Spaces.Incidence.BoundedAxes

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.UltrafilterCorkscrewTree
section _Consolidated_007

/-!
# The ultrafilter corkscrew tree

Given a topological space `B` and the fixed free ultrafilter `freeU` on `ℕ` from
`TopologyByExample.Theorems.UltrafilterHalfCorkscrew`, we construct an `ω`-tree of copies
of the ultrafilter half-corkscrew `HalfCorkscrew` rooted at `B` and a countable set of apexes
`{.apex n | n : ℕ}`.

For every node `w` of the tree, `copy w : HalfCorkscrew → UltrafilterCorkscrewTree B` identifies
`.neg` with `w`, maps the free upper boundary `topPt n` to `.apex n` for all `n : ℕ`, and sends
ordinary points `p : HalfCorkscrew.Ord` to fresh children `.child w p`. The space carries the final
topology induced by `base : B → UltrafilterCorkscrewTree B` and all `copy w`.

## Main properties

* **Closed embedding of `B`:** `base` is a closed embedding, so failure of Urysohn, regularity, or
  countable metacompactness passes from `B` to `UltrafilterCorkscrewTree B`.
* **Separation transfers:** `T1Space`, `T2Space`, `T25Space`, and `RegularSpace` pass from `B` to
  `UltrafilterCorkscrewTree B`.
* **Strong connectedness:** unconditionally, every continuous real-valued function satisfies
  `f w = lim_{freeU} (f ∘ apex)`, hence is constant.
* **No dispersion point:** unconditionally, removing any point `p` leaves the complement of its
  finite ancestor chain strongly connected and infinite, hence nondegenerate and connected.
* **Biconnectedness:** whenever `B` is totally disconnected, removing `apex '' B₀` for any
  `B₀ ∈ freeU` leaves a totally disconnected subspace; hence every nondegenerate connected subset
  meets `apex` in a set belonging to `freeU`, so no two disjoint nondegenerate connected subsets
  exist.
* **Countable metacompactness:** whenever `B` is `T₁` and countably metacompact,
  `UltrafilterCorkscrewTree B` is covered by countably many closed countably metacompact subspaces
  (`range base`, one-point compact wedges at `.apex n`, and disjoint sums of compact/countably
  compact slices), hence is countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OnePoint
open TopologyByExample.UltrafilterCorkscrew
open TopologyByExample.UltrafilterCorkscrew.HalfCorkscrew

namespace TopologyByExample

/-- The ultrafilter corkscrew tree over a base space `B`: a countable set of apexes `.apex n`,
a stage-`0` copy of `B`, and recursively fresh ordinary half-corkscrew children `.child w p`
attached to every existing node `w`. -/
inductive UltrafilterCorkscrewTree (B : Type) : Type where
  /-- The `n`-th global apex point shared by the upper boundaries of all half-corkscrew copies. -/
  | apex (n : ℕ)
  /-- A stage-`0` base point. -/
  | base (b : B)
  /-- An ordinary point of the half-corkscrew copy attached at `parent`. -/
  | child (parent : UltrafilterCorkscrewTree B) (p : HalfCorkscrew.Ord)

namespace UltrafilterCorkscrewTree

section Basic

variable {B : Type}

/-- Tree depth of a node: `0` on apexes and base points, `w.depth + 1` on children of `w`. -/
def depth : UltrafilterCorkscrewTree B → ℕ
  | .apex _ => 0
  | .base _ => 0
  | .child w _ => w.depth + 1

/-- `apex` is injective. -/
theorem apex_injective : Function.Injective (apex (B := B)) := fun _ _ h ↦ by cases h; rfl

/-- `base` is injective. -/
theorem base_injective : Function.Injective (base (B := B)) := fun _ _ h ↦ by cases h; rfl

/-- The half-corkscrew map attached at `w`, sending `.neg` to `w`, `topPt n` to `.apex n`, and
each ordinary point `p` to `.child w p`. -/
def copy (w : UltrafilterCorkscrewTree B) (x : HalfCorkscrew) : UltrafilterCorkscrewTree B := by
  classical
  exact if hneg : x = .neg then w
    else if htop : ∃ n, x = topPt n then .apex htop.choose
    else .child w ⟨x, hneg, fun n hn ↦ htop ⟨n, hn⟩⟩

@[simp]
theorem copy_neg (w : UltrafilterCorkscrewTree B) : copy w .neg = w := by
  unfold copy
  exact dite_eq_left rfl

@[simp]
theorem copy_topPt (w : UltrafilterCorkscrewTree B) (n : ℕ) :
    copy w (topPt n) = .apex n := by
  classical
  unfold copy
  rw [dite_eq_right (topPt_ne_neg n)]
  have hex : ∃ m, topPt n = topPt m := ⟨n, rfl⟩
  rw [dite_eq_left hex]
  exact congrArg apex (topPt_injective hex.choose_spec).symm

@[simp]
theorem copy_ord (w : UltrafilterCorkscrewTree B) (p : HalfCorkscrew.Ord) :
    copy w p.val = .child w p := by
  classical
  unfold copy
  rw [dite_eq_right p.property.1]
  have hnot : ¬∃ n, p.val = topPt n := fun ⟨n, hn⟩ ↦ p.property.2 n hn
  rw [dite_eq_right hnot]

/-- Case analysis on a point of `HalfCorkscrew`: `.neg`, `topPt n`, or an ordinary point `p.val`. -/
theorem halfCorkscrew_cases (x : HalfCorkscrew) :
    x = .neg ∨ (∃ n, x = topPt n) ∨ ∃ p : HalfCorkscrew.Ord, x = p.val := by
  by_cases hneg : x = .neg
  · exact Or.inl hneg
  · by_cases htop : ∃ n, x = topPt n
    · exact Or.inr (Or.inl htop)
    · exact Or.inr (Or.inr ⟨⟨x, hneg, fun n hn ↦ htop ⟨n, hn⟩⟩, rfl⟩)

/-- Characterization of `x ∈ copy w ⁻¹' s`. -/
theorem mem_copy_preimage {w : UltrafilterCorkscrewTree B} {s : Set (UltrafilterCorkscrewTree B)}
    {x : HalfCorkscrew} :
    x ∈ copy w ⁻¹' s ↔
      (x = .neg ∧ w ∈ s) ∨
      (∃ n, x = topPt n ∧ .apex n ∈ s) ∨
      (∃ p : HalfCorkscrew.Ord, x = p.val ∧ .child w p ∈ s) := by
  rcases halfCorkscrew_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · constructor
    · intro h
      rw [mem_preimage, copy_neg] at h
      exact Or.inl ⟨rfl, h⟩
    · rintro (⟨_, hmem⟩ | ⟨n, hn, _⟩ | ⟨p, hp, _⟩)
      · rwa [mem_preimage, copy_neg]
      · exact (topPt_ne_neg n hn.symm).elim
      · exact (p.property.1 hp.symm).elim
  · constructor
    · intro h
      rw [mem_preimage, copy_topPt] at h
      exact Or.inr (Or.inl ⟨n, rfl, h⟩)
    · rintro (⟨h, _⟩ | ⟨m, hm, hmem⟩ | ⟨p, hp, _⟩)
      · exact (topPt_ne_neg n h).elim
      · rw [mem_preimage, copy_topPt, topPt_injective hm]; exact hmem
      · exact (p.property.2 n hp.symm).elim
  · constructor
    · intro h
      rw [mem_preimage, copy_ord] at h
      exact Or.inr (Or.inr ⟨p, rfl, h⟩)
    · rintro (⟨h, _⟩ | ⟨n, hn, _⟩ | ⟨q, hq, hmem⟩)
      · exact (p.property.1 h).elim
      · exact (p.property.2 n hn).elim
      · have : p = q := Subtype.ext hq
        subst this
        rwa [mem_preimage, copy_ord]

instance : Nonempty (UltrafilterCorkscrewTree B) := ⟨.apex 0⟩

instance : Nontrivial (UltrafilterCorkscrewTree B) :=
  ⟨⟨.apex 0, .apex 1, fun h ↦ by cases h⟩⟩

/-- `UltrafilterCorkscrewTree B` is unconditionally nontrivial (not a subsingleton). -/
theorem not_subsingleton : ¬Subsingleton (UltrafilterCorkscrewTree B) :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-! ### Final topology -/

variable [TopologicalSpace B]

/-- The final topology induced by `base` and all half-corkscrew attachments `copy w`. -/
instance : TopologicalSpace (UltrafilterCorkscrewTree B) where
  IsOpen s := IsOpen (base ⁻¹' s) ∧ ∀ w : UltrafilterCorkscrewTree B, IsOpen (copy w ⁻¹' s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ h₁ h₂ := ⟨h₁.1.inter h₂.1, fun w ↦ (h₁.2 w).inter (h₂.2 w)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun w ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).2 w

/-- Openness criterion in `UltrafilterCorkscrewTree B`. -/
theorem isOpen_iff {s : Set (UltrafilterCorkscrewTree B)} :
    IsOpen s ↔ IsOpen (base ⁻¹' s) ∧ ∀ w, IsOpen (copy w ⁻¹' s) := Iff.rfl

/-- Closedness criterion in `UltrafilterCorkscrewTree B`. -/
theorem isClosed_iff {s : Set (UltrafilterCorkscrewTree B)} :
    IsClosed s ↔ IsClosed (base ⁻¹' s) ∧ ∀ w, IsClosed (copy w ⁻¹' s) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  simp only [preimage_compl, isOpen_compl_iff]

/-- `base` is continuous. -/
theorem continuous_base : Continuous (base (B := B)) :=
  continuous_def.mpr fun _ h ↦ h.1

/-- Every `copy w` is continuous. -/
theorem continuous_copy (w : UltrafilterCorkscrewTree B) : Continuous (copy w) :=
  continuous_def.mpr fun _ h ↦ h.2 w

/-- `base : B → UltrafilterCorkscrewTree B` is a closed embedding. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base (B := B)) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_base base_injective ?_
  intro F hF
  rw [isClosed_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · rwa [preimage_image_eq _ base_injective]
  · by_cases hw : w ∈ base '' F
    · have heq : copy w ⁻¹' (base '' F) = {HalfCorkscrew.neg} := by
        ext x
        rw [mem_copy_preimage, mem_singleton_iff]
        constructor
        · rintro (⟨rfl, _⟩ | ⟨n, _, ⟨b, _, hb⟩⟩ | ⟨p, _, ⟨b, _, hb⟩⟩)
          · rfl
          · cases hb
          · cases hb
        · rintro rfl
          exact Or.inl ⟨rfl, hw⟩
      rw [heq]
      exact isClosed_singleton
    · have heq : copy w ⁻¹' (base '' F) = ∅ := by
        ext x
        rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
        rintro (⟨_, hmem⟩ | ⟨n, _, ⟨b, _, hb⟩⟩ | ⟨p, _, ⟨b, _, hb⟩⟩)
        · exact hw hmem
        · cases hb
        · cases hb
      rw [heq]
      exact isClosed_empty

omit [TopologicalSpace B] in
/-- Preimage of `{x}` under `copy w` is always closed in `HalfCorkscrew` (finite). -/
theorem isClosed_copy_preimage_singleton (w x : UltrafilterCorkscrewTree B) :
    IsClosed (copy w ⁻¹' {x}) := by
  cases x with
  | apex n =>
    have hfin : (copy w ⁻¹' {apex n}).Finite := by
      refine ((Set.finite_singleton HalfCorkscrew.neg).union
        (Set.finite_singleton (topPt n))).subset ?_
      intro y hy
      rw [mem_copy_preimage] at hy
      rcases hy with ⟨rfl, _⟩ | ⟨m, rfl, hm⟩ | ⟨_, _, hp⟩
      · exact Or.inl rfl
      · exact Or.inr (congrArg topPt (apex_injective hm))
      · cases hp
    exact hfin.isClosed
  | base b =>
    have hfin : (copy w ⁻¹' {base b}).Finite := by
      refine (Set.finite_singleton HalfCorkscrew.neg).subset ?_
      intro y hy
      rw [mem_copy_preimage] at hy
      rcases hy with ⟨rfl, _⟩ | ⟨_, _, hm⟩ | ⟨_, _, hp⟩
      · rfl
      · cases hm
      · cases hp
    exact hfin.isClosed
  | child w₀ p₀ =>
    have hfin : (copy w ⁻¹' {child w₀ p₀}).Finite := by
      refine ((Set.finite_singleton HalfCorkscrew.neg).union
        (Set.finite_singleton p₀.val)).subset ?_
      intro y hy
      rw [mem_copy_preimage] at hy
      rcases hy with ⟨rfl, _⟩ | ⟨_, _, hm⟩ | ⟨p, rfl, hp⟩
      · exact Or.inl rfl
      · cases hm
      · cases hp; exact Or.inr rfl
    exact hfin.isClosed

omit [TopologicalSpace B] in
/-- Preimage of `apex '' B₀` under `copy w` is closed in `HalfCorkscrew`. -/
theorem isClosed_copy_preimage_apex_image (w : UltrafilterCorkscrewTree B) (B₀ : Set ℕ) :
    IsClosed (copy w ⁻¹' (apex '' B₀)) := by
  by_cases hw : w ∈ apex '' B₀
  · have heq : copy w ⁻¹' (apex '' B₀) = {HalfCorkscrew.neg} ∪ topPts B₀ := by
      ext y
      rw [mem_copy_preimage, mem_union, mem_singleton_iff]
      constructor
      · rintro (⟨rfl, _⟩ | ⟨n, rfl, ⟨m, hmB, hmn⟩⟩ | ⟨p, _, ⟨m, _, hm⟩⟩)
        · exact Or.inl rfl
        · exact Or.inr ⟨m, hmB, congrArg topPt (apex_injective hmn)⟩
        · cases hm
      · rintro (rfl | ⟨n, hnB, rfl⟩)
        · exact Or.inl ⟨rfl, hw⟩
        · exact Or.inr (Or.inl ⟨n, rfl, ⟨n, hnB, rfl⟩⟩)
    rw [heq]
    exact isClosed_singleton.union (isClosed_topPts B₀)
  · have heq : copy w ⁻¹' (apex '' B₀) = topPts B₀ := by
      ext y
      rw [mem_copy_preimage]
      constructor
      · rintro (⟨_, hmem⟩ | ⟨n, rfl, ⟨m, hmB, hmn⟩⟩ | ⟨p, _, ⟨m, _, hm⟩⟩)
        · exact (hw hmem).elim
        · exact ⟨m, hmB, congrArg topPt (apex_injective hmn)⟩
        · cases hm
      · rintro ⟨n, hnB, rfl⟩
        exact Or.inr (Or.inl ⟨n, rfl, ⟨n, hnB, rfl⟩⟩)
    rw [heq]
    exact isClosed_topPts B₀

/-- `UltrafilterCorkscrewTree B` is `T₁` whenever `B` is `T₁`. -/
theorem t1Space [T1Space B] : T1Space (UltrafilterCorkscrewTree B) := by
  refine ⟨fun x ↦ ?_⟩
  rw [isClosed_iff]
  refine ⟨?_, fun w ↦ isClosed_copy_preimage_singleton w x⟩
  cases x with
  | base b =>
    have : base ⁻¹' {base b} = {b} := by ext c; simp [base_injective.eq_iff]
    rw [this]; exact isClosed_singleton
  | apex n =>
    have : (base (B := B)) ⁻¹' {apex n} = ∅ := by ext c; simp
    rw [this]; exact isClosed_empty
  | child w₀ p₀ =>
    have : (base (B := B)) ⁻¹' {child w₀ p₀} = ∅ := by ext c; simp
    rw [this]; exact isClosed_empty

/-- Failure of `T25Space` transfers from `B`. -/
theorem not_t25Space_of_not (h : ¬T25Space B) : ¬T25Space (UltrafilterCorkscrewTree B) :=
  fun _ ↦ h (S1ClusterCTree.t25Space_of_injective_continuous base_injective continuous_base)

/-- Failure of `RegularSpace` transfers from `B`. -/
theorem not_regularSpace_of_not (h : ¬RegularSpace B) :
    ¬RegularSpace (UltrafilterCorkscrewTree B) :=
  fun _ ↦ h isClosedEmbedding_base.isInducing.regularSpace

/-- Failure of `CountablyMetacompactSpace` transfers from `B`. -/
theorem not_countablyMetacompactSpace_of_not (h : ¬CountablyMetacompactSpace B) :
    ¬CountablyMetacompactSpace (UltrafilterCorkscrewTree B) :=
  fun _ ↦ h isClosedEmbedding_base.countablyMetacompactSpace

/-! ### Strong connectedness and absence of dispersion points -/

/-- `UltrafilterCorkscrewTree B` is unconditionally strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace (UltrafilterCorkscrewTree B) := by
  refine ⟨fun f x y ↦ ?_⟩
  have hlim (w : UltrafilterCorkscrewTree B) :
      Tendsto (fun n : ℕ ↦ f (.apex n)) (freeU : Filter ℕ) (𝓝 (f w)) := by
    let g : {z : HalfCorkscrew // ∀ n, z = topPt n → n ∈ (univ : Set ℕ)} → ℝ :=
      fun z ↦ f (copy w z.val)
    have hg : Continuous g := f.continuous.comp ((continuous_copy w).comp continuous_subtypeVal)
    have ht := tendsto_topPt_of_continuous Filter.univ_mem hg
    simpa [g] using ht
  exact tendsto_nhds_unique (hlim x) (hlim y)

/-- The finite ancestor chain of a node `p` in `UltrafilterCorkscrewTree B`. -/
def ancestors : UltrafilterCorkscrewTree B → Set (UltrafilterCorkscrewTree B)
  | .apex n => {.apex n}
  | .base b => {.base b}
  | .child w q => insert (.child w q) (ancestors w)

omit [TopologicalSpace B] in
/-- Every node belongs to its own ancestor chain. -/
theorem self_mem_ancestors (p : UltrafilterCorkscrewTree B) : p ∈ ancestors p := by
  cases p <;> simp [ancestors]

omit [TopologicalSpace B] in
/-- The ancestor chain of any node is finite. -/
theorem finite_ancestors (p : UltrafilterCorkscrewTree B) : (ancestors p).Finite := by
  induction p with
  | apex n => exact Set.finite_singleton _
  | base b => exact Set.finite_singleton _
  | child w q ih => exact ih.insert _

omit [TopologicalSpace B] in
/-- The ancestor chain is upward-closed: if `.child w q ∈ ancestors p`, then `w ∈ ancestors p`. -/
theorem parent_mem_ancestors_of_child {p w : UltrafilterCorkscrewTree B}
    {q : HalfCorkscrew.Ord} (h : .child w q ∈ ancestors p) : w ∈ ancestors p := by
  induction p with
  | apex n => cases h
  | base b => cases h
  | child u r ih =>
    rcases h with heq | hmem
    · cases heq
      exact Or.inr (self_mem_ancestors w)
    · exact Or.inr (ih hmem)

/-- `UltrafilterCorkscrewTree B` unconditionally has no dispersion point: for every `p`, the
complement of `ancestors p` is a nondegenerate strongly connected (hence connected) subset of
`{p}ᶜ`. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint (UltrafilterCorkscrewTree B) := by
  intro hdp
  obtain ⟨p, hp⟩ := hdp.exists_point
  set S : Set (UltrafilterCorkscrewTree B) := (ancestors p)ᶜ
  have hSsub : S ⊆ ({p}ᶜ : Set (UltrafilterCorkscrewTree B)) :=
    fun x hx hx' ↦ hx (hx' ▸ self_mem_ancestors p)
  set D : Set ℕ := {n : ℕ | .apex n ∈ S}
  have hDfin : Dᶜ.Finite := by
    have : Dᶜ = apex ⁻¹' ancestors p := by ext n; simp [D, S]
    rw [this]
    exact (finite_ancestors p).preimage apex_injective.injOn
  have hD : D ∈ freeU := mem_freeU_of_cofinite hDfin
  have hSC : StronglyConnectedSpace S := by
    classical
    refine ⟨fun f x y ↦ ?_⟩
    have hlim (w : S) :
        Tendsto (fun n : ℕ ↦ if hn : n ∈ D then f ⟨.apex n, hn⟩ else 0)
          (freeU : Filter ℕ) (𝓝 (f w)) := by
      let φ : {z : HalfCorkscrew // ∀ n, z = topPt n → n ∈ D} → S :=
        fun z ↦ ⟨copy w.val z.val, by
          rcases halfCorkscrew_cases z.val with hz | ⟨n, hz⟩ | ⟨q, hz⟩
          · rw [hz, copy_neg]; exact w.property
          · rw [hz, copy_topPt]; exact z.property n hz
          · rw [hz, copy_ord]
            intro hmem
            exact w.property (parent_mem_ancestors_of_child hmem)⟩
      have hφ : Continuous φ :=
        ((continuous_copy w.val).comp continuous_subtypeVal).subtype_mk _
      have ht := tendsto_topPt_of_continuous hD (f.continuous.comp hφ)
      refine (ht.congr fun n ↦ ?_).trans (by
        have : φ ⟨.neg, fun n h ↦ (topPt_ne_neg n h.symm).elim⟩ = w :=
          Subtype.ext (copy_neg w.val)
        rw [Function.comp_apply, this])
      by_cases hn : n ∈ D
      · simp only [Function.comp_apply, dite_eq_left hn]
        exact congrArg f (Subtype.ext (copy_topPt w.val n))
      · simp only [dite_eq_right hn]
    exact tendsto_nhds_unique (hlim x) (hlim y)
  have hSconn : IsPreconnected S := isPreconnected_iff_preconnectedSpace.mpr inferInstance
  have hDinf : D.Infinite := Set.infinite_of_finite_compl hDfin
  obtain ⟨n₁, hn₁⟩ := hDinf.nonempty
  obtain ⟨n₂, hn₂, hne⟩ := (hDinf.sdiff (Set.finite_singleton n₁)).nonempty
  have hsub : S.Subsingleton := hp S hSsub hSconn
  exact hne (apex_injective (hsub hn₂ hn₁))

/-! ### Inductive descendant hull helper -/

/-- The `k`-step descendant hull starting from `S₀`, expanding at each node `w` along
`step w ⊆ HalfCorkscrew`. -/
def hullStep (S₀ : Set (UltrafilterCorkscrewTree B))
    (step : UltrafilterCorkscrewTree B → Set HalfCorkscrew) :
    ℕ → Set (UltrafilterCorkscrewTree B)
  | 0 => S₀
  | k + 1 => hullStep S₀ step k ∪
      {x | ∃ w ∈ hullStep S₀ step k, ∃ p : HalfCorkscrew.Ord,
        p.val ∈ step w ∧ x = .child w p}

/-- The full `ω`-step descendant hull starting from `S₀`. -/
def descHull (S₀ : Set (UltrafilterCorkscrewTree B))
    (step : UltrafilterCorkscrewTree B → Set HalfCorkscrew) :
    Set (UltrafilterCorkscrewTree B) :=
  ⋃ k, hullStep S₀ step k

omit [TopologicalSpace B] in
/-- `S₀` is contained in `descHull S₀ step`. -/
theorem subset_descHull (S₀ : Set (UltrafilterCorkscrewTree B))
    (step : UltrafilterCorkscrewTree B → Set HalfCorkscrew) :
    S₀ ⊆ descHull S₀ step :=
  subset_iUnion (hullStep S₀ step) 0

omit [TopologicalSpace B] in
/-- Children of a node in `descHull S₀ step` along `step w` remain in `descHull S₀ step`. -/
theorem child_mem_descHull {S₀ : Set (UltrafilterCorkscrewTree B)}
    {step : UltrafilterCorkscrewTree B → Set HalfCorkscrew}
    {w : UltrafilterCorkscrewTree B} {p : HalfCorkscrew.Ord}
    (hw : w ∈ descHull S₀ step) (hp : p.val ∈ step w) :
    .child w p ∈ descHull S₀ step := by
  obtain ⟨k, hk⟩ := mem_iUnion.mp hw
  exact mem_iUnion.mpr ⟨k + 1, Or.inr ⟨w, hk, p, hp, rfl⟩⟩

omit [TopologicalSpace B] in
/-- Case decomposition for membership in `descHull S₀ step`. -/
theorem mem_descHull_cases {S₀ : Set (UltrafilterCorkscrewTree B)}
    {step : UltrafilterCorkscrewTree B → Set HalfCorkscrew}
    {x : UltrafilterCorkscrewTree B} (hx : x ∈ descHull S₀ step) :
    x ∈ S₀ ∨ ∃ w ∈ descHull S₀ step, ∃ p : HalfCorkscrew.Ord,
      p.val ∈ step w ∧ x = .child w p := by
  obtain ⟨k, hk⟩ := mem_iUnion.mp hx
  induction k with
  | zero => exact Or.inl hk
  | succ k ih =>
    rcases hk with hk | ⟨w, hw, p, hp, rfl⟩
    · exact ih hk
    · exact Or.inr ⟨w, mem_iUnion.mpr ⟨k, hw⟩, p, hp, rfl⟩

omit [TopologicalSpace B] in
/-- `descHull S₀ step` never adds apexes outside `S₀`. -/
theorem apex_mem_descHull_iff {S₀ : Set (UltrafilterCorkscrewTree B)}
    {step : UltrafilterCorkscrewTree B → Set HalfCorkscrew} {n : ℕ} :
    .apex n ∈ descHull S₀ step ↔ .apex n ∈ S₀ := by
  constructor
  · intro h
    rcases mem_descHull_cases h with h0 | ⟨_, _, _, _, hEq⟩
    · exact h0
    · cases hEq
  · exact fun h ↦ subset_descHull S₀ step h

omit [TopologicalSpace B] in
/-- `descHull S₀ step` never adds base points outside `S₀`. -/
theorem base_mem_descHull_iff {S₀ : Set (UltrafilterCorkscrewTree B)}
    {step : UltrafilterCorkscrewTree B → Set HalfCorkscrew} {b : B} :
    .base b ∈ descHull S₀ step ↔ .base b ∈ S₀ := by
  constructor
  · intro h
    rcases mem_descHull_cases h with h0 | ⟨_, _, _, _, hEq⟩
    · exact h0
    · cases hEq
  · exact fun h ↦ subset_descHull S₀ step h

omit [TopologicalSpace B] in
/-- For a child node `.child w p`, membership in `descHull S₀ step` holds iff it is already in `S₀`
or `w ∈ descHull S₀ step ∧ p.val ∈ step w`. -/
theorem child_mem_descHull_iff {S₀ : Set (UltrafilterCorkscrewTree B)}
    {step : UltrafilterCorkscrewTree B → Set HalfCorkscrew}
    {w : UltrafilterCorkscrewTree B} {p : HalfCorkscrew.Ord} :
    .child w p ∈ descHull S₀ step ↔
      .child w p ∈ S₀ ∨ (w ∈ descHull S₀ step ∧ p.val ∈ step w) := by
  constructor
  · intro h
    rcases mem_descHull_cases h with h0 | ⟨w', hw', p', hp', hEq⟩
    · exact Or.inl h0
    · cases hEq
      exact Or.inr ⟨hw', hp'⟩
  · rintro (h0 | ⟨hw, hp⟩)
    · exact subset_descHull S₀ step h0
    · exact child_mem_descHull hw hp

omit [TopologicalSpace B] in
/-- If every element of `S₀` has depth `≥ d`, then every element of `descHull S₀ step` has
depth `≥ d`. -/
theorem depth_ge_of_mem_descHull {S₀ : Set (UltrafilterCorkscrewTree B)}
    {step : UltrafilterCorkscrewTree B → Set HalfCorkscrew} {d : ℕ}
    (hS₀ : ∀ x ∈ S₀, d ≤ x.depth) {x : UltrafilterCorkscrewTree B}
    (hx : x ∈ descHull S₀ step) : d ≤ x.depth := by
  obtain ⟨k, hk⟩ := mem_iUnion.mp hx
  clear hx
  induction k generalizing x with
  | zero => exact hS₀ x hk
  | succ k ih =>
    rcases hk with hk | ⟨w, hw, p, _, rfl⟩
    · exact ih hk
    · exact (ih hw).trans (Nat.le_succ _)

/-! ### Biconnectedness (when `B` is totally disconnected) -/

/-- Separating a child node from any node of no greater depth inside `(apex '' B₀)ᶜ`. -/
private theorem exists_open_sep_child_compl_apex {B₀ : Set ℕ} (hB₀ : B₀ ∈ freeU)
    (w₀ : UltrafilterCorkscrewTree B) (p₀ : HalfCorkscrew.Ord)
    {v : UltrafilterCorkscrewTree B} (huv : .child w₀ p₀ ≠ v)
    (hdepth : v.depth ≤ w₀.depth + 1)
    (hvB₀ : v ∈ (apex '' B₀ : Set (UltrafilterCorkscrewTree B))ᶜ) :
    ∃ U V : Set (UltrafilterCorkscrewTree B),
      IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ (apex '' B₀)ᶜ ⊆ U ∪ V ∧
      .child w₀ p₀ ∈ U ∧ v ∈ V := by
  have hopen_target : IsOpen (({HalfCorkscrew.neg} ∪ topPts univ)ᶜ ∩
      (copy w₀ ⁻¹' {v})ᶜ) :=
    (isClosed_singleton.union (isClosed_topPts univ)).isOpen_compl.inter
      (isClosed_copy_preimage_singleton w₀ v).isOpen_compl
  have hp₀_mem : p₀.val ∈ ({HalfCorkscrew.neg} ∪ topPts univ)ᶜ ∩ (copy w₀ ⁻¹' {v})ᶜ := by
    refine ⟨?_, ?_⟩
    · rintro (h | ⟨n, _, hn⟩)
      · exact p₀.property.1 h
      · exact p₀.property.2 n hn.symm
    · intro hv
      rw [mem_preimage, copy_ord, mem_singleton_iff] at hv
      exact huv hv
  obtain ⟨O₀, hO₀, hp₀O₀, hO₀sub, _⟩ :=
    exists_isClopen_subset_of_ne_neg p₀.property.1 hopen_target hp₀_mem
  let S₀ : Set (UltrafilterCorkscrewTree B) :=
    {z | ∃ p : HalfCorkscrew.Ord, p.val ∈ O₀ ∧ z = .child w₀ p}
  let U : Set (UltrafilterCorkscrewTree B) := descHull S₀ (fun _ ↦ openLower B₀)
  let V : Set (UltrafilterCorkscrewTree B) := (apex '' B₀)ᶜ \ U
  have hUdepth : ∀ z ∈ U, w₀.depth + 1 ≤ z.depth :=
    fun z hz ↦ depth_ge_of_mem_descHull (by rintro _ ⟨_, _, rfl⟩; exact le_rfl) hz
  have hw₀U : w₀ ∉ U := fun h ↦ by have := hUdepth w₀ h; omega
  have hU_no_apex (n : ℕ) : .apex n ∉ U := fun h ↦ by
    have := hUdepth (.apex n) h; simp [depth] at this
  have hU_no_base (b : B) : .base b ∉ U := fun h ↦ by
    have := hUdepth (.base b) h; simp [depth] at this
  have hvU : v ∉ U := by
    intro hv
    rcases mem_descHull_cases hv with ⟨p, hpO₀, rfl⟩ | ⟨w, hw, p, _, rfl⟩
    · exact (hO₀sub hpO₀).2 (by rw [mem_preimage, copy_ord]; rfl)
    · have := hUdepth w hw
      simp only [depth] at hdepth
      omega
  have huU : .child w₀ p₀ ∈ U := subset_descHull S₀ _ ⟨p₀, hp₀O₀, rfl⟩
  have hvV : v ∈ V := ⟨hvB₀, hvU⟩
  have hUo : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' U = ∅ := by ext b; simp [hU_no_base]
      rw [this]; exact isOpen_empty
    · by_cases hw : w = w₀
      · subst hw
        have heq : copy w ⁻¹' U = O₀ := by
          ext z; rw [mem_copy_preimage]
          constructor
          · rintro (⟨_, hmem⟩ | ⟨n, _, hmem⟩ | ⟨p, rfl, hmem⟩)
            · exact (hw₀U hmem).elim
            · exact (hU_no_apex n hmem).elim
            · rw [child_mem_descHull_iff] at hmem
              rcases hmem with ⟨q, hqO₀, hq⟩ | ⟨hmem', _⟩
              · cases hq; exact hqO₀
              · exact (hw₀U hmem').elim
          · intro hz
            have hz_not_neg : z ≠ .neg := fun h ↦ (hO₀sub hz).1 (Or.inl h)
            have hz_not_top (n : ℕ) : z ≠ topPt n :=
              fun h ↦ (hO₀sub hz).1 (Or.inr ⟨n, trivial, h.symm⟩)
            exact Or.inr (Or.inr ⟨⟨z, hz_not_neg, hz_not_top⟩, rfl,
              subset_descHull S₀ _ ⟨⟨z, hz_not_neg, hz_not_top⟩, hz, rfl⟩⟩)
        rw [heq]; exact hO₀.2
      · by_cases hwU : w ∈ U
        · have heq : copy w ⁻¹' U = openLower B₀ := by
            ext z; rw [mem_copy_preimage]
            constructor
            · rintro (⟨rfl, _⟩ | ⟨n, _, hmem⟩ | ⟨p, rfl, hmem⟩)
              · exact neg_mem_openLower B₀
              · exact (hU_no_apex n hmem).elim
              · rw [child_mem_descHull_iff] at hmem
                rcases hmem with ⟨_, _, hEq⟩ | ⟨_, hpL⟩
                · cases hEq; exact (hw rfl).elim
                · exact hpL
            · intro hz
              rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
              · exact Or.inl ⟨rfl, hwU⟩
              · exact (topPt_notMem_openLower B₀ n hz).elim
              · exact Or.inr (Or.inr ⟨p, rfl, child_mem_descHull hwU hz⟩)
          rw [heq]; exact isOpen_openLower hB₀
        · have heq : copy w ⁻¹' U = ∅ := by
            ext z; rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
            rintro (⟨_, hmem⟩ | ⟨n, _, hmem⟩ | ⟨p, _, hmem⟩)
            · exact hwU hmem
            · exact hU_no_apex n hmem
            · rw [child_mem_descHull_iff] at hmem
              rcases hmem with ⟨_, _, hEq⟩ | ⟨hmem', _⟩
              · cases hEq; exact hw rfl
              · exact hwU hmem'
          rw [heq]; exact isOpen_empty
  have hVo : IsOpen V := by
    rw [isOpen_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' V = univ := by
        ext b
        simp only [mem_preimage, V, Set.mem_sdiff, mem_compl_iff, mem_image, mem_univ, iff_true]
        refine ⟨?_, hU_no_base b⟩
        rintro ⟨_, _, hEq⟩; cases hEq
      rw [this]; exact isOpen_univ
    · by_cases hw : w = w₀
      · subst hw
        have heq : copy w ⁻¹' V = (copy w ⁻¹' (apex '' B₀))ᶜ ∩ O₀ᶜ := by
          ext z
          simp only [V, preimage_sdiff, preimage_compl, Set.mem_sdiff, mem_compl_iff, mem_inter_iff]
          have hpreU : z ∈ copy w ⁻¹' U ↔ z ∈ O₀ := by
            rw [mem_copy_preimage]
            constructor
            · rintro (⟨_, hmem⟩ | ⟨n, _, hmem⟩ | ⟨p, rfl, hmem⟩)
              · exact (hw₀U hmem).elim
              · exact (hU_no_apex n hmem).elim
              · rw [child_mem_descHull_iff] at hmem
                rcases hmem with ⟨q, hqO₀, hq⟩ | ⟨hmem', _⟩
                · cases hq; exact hqO₀
                · exact (hw₀U hmem').elim
            · intro hz
              have hz_not_neg : z ≠ .neg := fun h ↦ (hO₀sub hz).1 (Or.inl h)
              have hz_not_top (n : ℕ) : z ≠ topPt n :=
                fun h ↦ (hO₀sub hz).1 (Or.inr ⟨n, trivial, h.symm⟩)
              exact Or.inr (Or.inr ⟨⟨z, hz_not_neg, hz_not_top⟩, rfl,
                subset_descHull S₀ _ ⟨⟨z, hz_not_neg, hz_not_top⟩, hz, rfl⟩⟩)
          rw [hpreU]
        rw [heq]
        exact (isClosed_copy_preimage_apex_image w B₀).isOpen_compl.inter hO₀.1.isOpen_compl
      · by_cases hwU : w ∈ U
        · have heq : copy w ⁻¹' V = openUpper B₀ := by
            ext z; rw [mem_copy_preimage]
            constructor
            · rintro (⟨_, hmem⟩ | ⟨n, rfl, hmem⟩ | ⟨p, rfl, hmem⟩)
              · exact (hmem.2 hwU).elim
              · have hnB₀ : n ∉ B₀ := fun h ↦ hmem.1 ⟨n, h, rfl⟩
                exact ⟨UltrafilterPlank.mkNat ∞ n, hnB₀, rfl⟩
              · have hpnotL : p.val ∉ openLower B₀ := fun h ↦ hmem.2 (child_mem_descHull hwU h)
                have hmem_union : p.val ∈ openLower B₀ ∪ openUpper B₀ := by
                  rw [openLower_union_openUpper]
                  rintro ⟨n, _, hn⟩; exact p.property.2 n hn.symm
                exact hmem_union.resolve_left hpnotL
            · intro hz
              rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
              · exact (disjoint_left.mp (disjoint_openLower_openUpper B₀)
                  (neg_mem_openLower B₀) hz).elim
              · refine Or.inr (Or.inl ⟨n, rfl, ?_, hU_no_apex n⟩)
                rintro ⟨m, hmB₀, hmn⟩
                have hmem_compl : topPt n ∈ (topPts B₀)ᶜ :=
                  openLower_union_openUpper B₀ ▸ Or.inr hz
                exact hmem_compl ⟨m, hmB₀, congrArg topPt (apex_injective hmn)⟩
              · refine Or.inr (Or.inr ⟨p, rfl, (fun ⟨_, _, hEq⟩ ↦ by cases hEq), ?_⟩)
                intro hmem
                rw [child_mem_descHull_iff] at hmem
                rcases hmem with ⟨_, _, hEq⟩ | ⟨_, hpL⟩
                · cases hEq; exact hw rfl
                · exact disjoint_left.mp (disjoint_openLower_openUpper B₀) hpL hz
          rw [heq]; exact isOpen_openUpper hB₀
        · have heq : copy w ⁻¹' V = (copy w ⁻¹' (apex '' B₀))ᶜ := by
            ext z
            simp only [V, preimage_sdiff, preimage_compl, Set.mem_sdiff, mem_compl_iff,
              and_iff_left_iff_imp]
            intro _ hmem
            rw [mem_copy_preimage] at hmem
            rcases hmem with ⟨_, h⟩ | ⟨n, _, h⟩ | ⟨p, _, h⟩
            · exact hwU h
            · exact hU_no_apex n h
            · rw [child_mem_descHull_iff] at h
              rcases h with ⟨_, _, hEq⟩ | ⟨h', _⟩
              · cases hEq; exact hw rfl
              · exact hwU h'
          rw [heq]; exact (isClosed_copy_preimage_apex_image w B₀).isOpen_compl
  refine ⟨U, V, hUo, hVo, disjoint_sdiff_self_right, fun z hz ↦ ?_, huU, hvV⟩
  by_cases h : z ∈ U
  · exact Or.inl h
  · exact Or.inr ⟨hz, h⟩

/-- Separating an apex `.apex m` (`m ∉ B₀`) from any depth-`0` node inside `(apex '' B₀)ᶜ`. -/
private theorem exists_open_sep_apex_compl_apex {B₀ : Set ℕ} (hB₀ : B₀ ∈ freeU)
    {m : ℕ} (hmB₀ : m ∉ B₀) {v : UltrafilterCorkscrewTree B} (huv : .apex m ≠ v)
    (hdepth : v.depth ≤ 0) (hvB₀ : v ∈ (apex '' B₀ : Set (UltrafilterCorkscrewTree B))ᶜ) :
    ∃ U V : Set (UltrafilterCorkscrewTree B),
      IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ (apex '' B₀)ᶜ ⊆ U ∪ V ∧
      .apex m ∈ U ∧ v ∈ V := by
  let S₀ : Set (UltrafilterCorkscrewTree B) :=
    {.apex m} ∪ {z | ∃ w : UltrafilterCorkscrewTree B, ∃ p : HalfCorkscrew.Ord,
      p.val ∈ slice m Option.none ∧ z = .child w p}
  let U : Set (UltrafilterCorkscrewTree B) := descHull S₀ (fun _ ↦ openLower B₀)
  let V : Set (UltrafilterCorkscrewTree B) := (apex '' B₀)ᶜ \ U
  have hU_apex (n : ℕ) : .apex n ∈ U ↔ n = m := by
    rw [apex_mem_descHull_iff]
    simp only [S₀, mem_union, mem_singleton_iff, mem_ofPred_eq]
    constructor
    · rintro (h | ⟨_, _, _, h⟩)
      · exact apex_injective h
      · cases h
    · rintro rfl; exact Or.inl rfl
  have hU_no_base (b : B) : .base b ∉ U := by
    rw [base_mem_descHull_iff]
    rintro (h | ⟨_, _, _, h⟩) <;> cases h
  have hvU : v ∉ U := by
    cases v with
    | apex n => intro h; exact huv (congrArg apex ((hU_apex n).mp h).symm)
    | base b => exact hU_no_base b
    | child w p => simp only [depth] at hdepth; omega
  have huU : .apex m ∈ U := (hU_apex m).mpr rfl
  have hvV : v ∈ V := ⟨hvB₀, hvU⟩
  have hUo : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' U = ∅ := by ext b; simp [hU_no_base]
      rw [this]; exact isOpen_empty
    · by_cases hwU : w ∈ U
      · have heq : copy w ⁻¹' U = slice m Option.none ∪ openLower B₀ := by
          ext z; rw [mem_copy_preimage, mem_union]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨n, rfl, hnU⟩ | ⟨p, rfl, hpU⟩)
            · exact Or.inr (neg_mem_openLower B₀)
            · rw [(hU_apex n).mp hnU]; exact Or.inl (topPt_mem_slice m Option.none)
            · rw [child_mem_descHull_iff] at hpU
              rcases hpU with (h | ⟨_, _, hp'S, hEq⟩) | ⟨_, hpL⟩
              · cases h
              · cases hEq; exact Or.inl hp'S
              · exact Or.inr hpL
          · rintro (hz | hz)
            · rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
              · exact (neg_notMem_slice m Option.none hz).elim
              · rw [(topPt_mem_slice_iff m n Option.none).mp hz]
                exact Or.inr (Or.inl ⟨m, rfl, huU⟩)
              · exact Or.inr (Or.inr ⟨p, rfl, subset_descHull S₀ _ (Or.inr ⟨w, p, hz, rfl⟩)⟩)
            · rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
              · exact Or.inl ⟨rfl, hwU⟩
              · exact (topPt_notMem_openLower B₀ n hz).elim
              · exact Or.inr (Or.inr ⟨p, rfl, child_mem_descHull hwU hz⟩)
        rw [heq]; exact (isClopen_slice m Option.none).2.union (isOpen_openLower hB₀)
      · have heq : copy w ⁻¹' U = slice m Option.none := by
          ext z; rw [mem_copy_preimage]
          constructor
          · rintro (⟨_, h⟩ | ⟨n, rfl, hnU⟩ | ⟨p, rfl, hpU⟩)
            · exact (hwU h).elim
            · rw [(hU_apex n).mp hnU]; exact topPt_mem_slice m Option.none
            · rw [child_mem_descHull_iff] at hpU
              rcases hpU with (h | ⟨_, _, hp'S, hEq⟩) | ⟨h', _⟩
              · cases h
              · cases hEq; exact hp'S
              · exact (hwU h').elim
          · intro hz
            rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
            · exact (neg_notMem_slice m Option.none hz).elim
            · rw [(topPt_mem_slice_iff m n Option.none).mp hz]
              exact Or.inr (Or.inl ⟨m, rfl, huU⟩)
            · exact Or.inr (Or.inr ⟨p, rfl, subset_descHull S₀ _ (Or.inr ⟨w, p, hz, rfl⟩)⟩)
        rw [heq]; exact (isClopen_slice m Option.none).2
  have hVo : IsOpen V := by
    rw [isOpen_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' V = univ := by
        ext b
        simp only [mem_preimage, V, Set.mem_sdiff, mem_compl_iff, mem_image, mem_univ, iff_true]
        refine ⟨?_, hU_no_base b⟩
        rintro ⟨_, _, hEq⟩; cases hEq
      rw [this]; exact isOpen_univ
    · by_cases hwU : w ∈ U
      · have heq : copy w ⁻¹' V = openUpper B₀ \ slice m Option.none := by
          ext z; rw [mem_copy_preimage, Set.mem_sdiff]
          constructor
          · rintro (⟨_, hmem⟩ | ⟨n, rfl, hmem⟩ | ⟨p, rfl, hmem⟩)
            · exact (hmem.2 hwU).elim
            · have hnB₀ : n ∉ B₀ := fun h ↦ hmem.1 ⟨n, h, rfl⟩
              have hnm : n ≠ m := fun h ↦ hmem.2 ((hU_apex n).mpr h)
              exact ⟨⟨UltrafilterPlank.mkNat ∞ n, hnB₀, rfl⟩,
                fun hs ↦ hnm ((topPt_mem_slice_iff m n Option.none).mp hs)⟩
            · have hpnotL : p.val ∉ openLower B₀ := fun h ↦ hmem.2 (child_mem_descHull hwU h)
              have hpnotS : p.val ∉ slice m Option.none :=
                fun h ↦ hmem.2 (subset_descHull S₀ _ (Or.inr ⟨w, p, h, rfl⟩))
              have hmem_union : p.val ∈ openLower B₀ ∪ openUpper B₀ := by
                rw [openLower_union_openUpper]
                rintro ⟨n, _, hn⟩; exact p.property.2 n hn.symm
              exact ⟨hmem_union.resolve_left hpnotL, hpnotS⟩
          · rintro ⟨hzU, hzS⟩
            rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
            · exact (disjoint_left.mp (disjoint_openLower_openUpper B₀)
                (neg_mem_openLower B₀) hzU).elim
            · refine Or.inr (Or.inl ⟨n, rfl, ?_, fun h ↦ hzS ((hU_apex n).mp h ▸
                topPt_mem_slice m Option.none)⟩)
              rintro ⟨k, hkB₀, hkn⟩
              have hmem_compl : topPt n ∈ (topPts B₀)ᶜ :=
                openLower_union_openUpper B₀ ▸ Or.inr hzU
              exact hmem_compl ⟨k, hkB₀, congrArg topPt (apex_injective hkn)⟩
            · refine Or.inr (Or.inr ⟨p, rfl, (fun ⟨_, _, hEq⟩ ↦ by cases hEq), ?_⟩)
              intro hmem
              rw [child_mem_descHull_iff] at hmem
              rcases hmem with (h | ⟨_, _, hpS, hEq⟩) | ⟨_, hpL⟩
              · cases h
              · cases hEq; exact hzS hpS
              · exact disjoint_left.mp (disjoint_openLower_openUpper B₀) hpL hzU
        rw [heq]; exact (isOpen_openUpper hB₀).sdiff (isClopen_slice m Option.none).1
      · have heq : copy w ⁻¹' V = (copy w ⁻¹' (apex '' B₀))ᶜ \ slice m Option.none := by
          ext z
          simp only [V, preimage_sdiff, preimage_compl, Set.mem_sdiff, mem_compl_iff]
          have hpreU : z ∈ copy w ⁻¹' U ↔ z ∈ slice m Option.none := by
            rw [mem_copy_preimage]
            constructor
            · rintro (⟨_, h⟩ | ⟨n, rfl, hnU⟩ | ⟨p, rfl, hpU⟩)
              · exact (hwU h).elim
              · rw [(hU_apex n).mp hnU]; exact topPt_mem_slice m Option.none
              · rw [child_mem_descHull_iff] at hpU
                rcases hpU with (h | ⟨_, _, hpS, hEq⟩) | ⟨h', _⟩
                · cases h
                · cases hEq; exact hpS
                · exact (hwU h').elim
            · intro hz
              rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
              · exact (neg_notMem_slice m Option.none hz).elim
              · rw [(topPt_mem_slice_iff m n Option.none).mp hz]
                exact Or.inr (Or.inl ⟨m, rfl, huU⟩)
              · exact Or.inr (Or.inr ⟨p, rfl, subset_descHull S₀ _ (Or.inr ⟨w, p, hz, rfl⟩)⟩)
          rw [hpreU]
        rw [heq]
        exact (isClosed_copy_preimage_apex_image w B₀).isOpen_compl.sdiff
          (isClopen_slice m Option.none).1
  refine ⟨U, V, hUo, hVo, disjoint_sdiff_self_right, fun z hz ↦ ?_, huU, hvV⟩
  by_cases h : z ∈ U
  · exact Or.inl h
  · exact Or.inr ⟨hz, h⟩

/-- Deleting `apex '' B₀` (for any `B₀ ∈ freeU`) leaves a totally disconnected subspace whenever
`B` is totally disconnected. -/
theorem isTotallyDisconnected_compl_apex [TotallyDisconnectedSpace B]
    {B₀ : Set ℕ} (hB₀ : B₀ ∈ freeU) :
    IsTotallyDisconnected (apex '' B₀ : Set (UltrafilterCorkscrewTree B))ᶜ := by
  intro C hCsub hCconn x hx y hy
  by_contra hne
  have hsep_of_nonbase {u v : UltrafilterCorkscrewTree B} (huv : u ≠ v)
      (huC : u ∈ C) (hvC : v ∈ C)
      (hdepth : v.depth ≤ u.depth) (hnonbase : ∀ b : B, u ≠ .base b) : False := by
    have hcontra_open {U V : Set (UltrafilterCorkscrewTree B)} (hUo : IsOpen U) (hVo : IsOpen V)
        (hdisj : Disjoint U V) (hcov : (apex '' B₀)ᶜ ⊆ U ∪ V) (huU : u ∈ U) (hvV : v ∈ V) :
        False := by
      obtain ⟨z, _, hzU, hzV⟩ := hCconn U V hUo hVo (hCsub.trans hcov) ⟨u, huC, huU⟩ ⟨v, hvC, hvV⟩
      exact disjoint_left.mp hdisj hzU hzV
    cases u with
    | base b => exact (hnonbase b rfl).elim
    | child w₀ p₀ =>
      obtain ⟨U, V, hUo, hVo, hdisj, hcov, huU, hvV⟩ :=
        exists_open_sep_child_compl_apex hB₀ w₀ p₀ huv hdepth (hCsub hvC)
      exact hcontra_open hUo hVo hdisj hcov huU hvV
    | apex m =>
      have hmB₀ : m ∉ B₀ := fun hm ↦ hCsub huC ⟨m, hm, rfl⟩
      obtain ⟨U, V, hUo, hVo, hdisj, hcov, huU, hvV⟩ :=
        exists_open_sep_apex_compl_apex hB₀ hmB₀ huv hdepth (hCsub hvC)
      exact hcontra_open hUo hVo hdisj hcov huU hvV
  have hC_base : C ⊆ range (base (B := B)) := by
    intro z hzC
    by_contra hznot
    have hnonb : ∀ b : B, z ≠ .base b := fun b hb ↦ hznot ⟨b, hb.symm⟩
    have ⟨w, hwC, hzw⟩ : ∃ w ∈ C, z ≠ w := by
      by_cases hzx : z = x
      · exact ⟨y, hy, hzx ▸ hne⟩
      · exact ⟨x, hx, hzx⟩
    by_cases hle : w.depth ≤ z.depth
    · exact hsep_of_nonbase hzw hzC hwC hle hnonb
    · have hwnonb : ∀ b : B, w ≠ .base b := by
        rintro b rfl; simp [depth] at hle
      exact hsep_of_nonbase hzw.symm hwC hzC (Nat.le_of_not_ge hle) hwnonb
  obtain ⟨bx, rfl⟩ := hC_base hx
  obtain ⟨by_, rfl⟩ := hC_base hy
  have hpre : IsPreconnected (base ⁻¹' C) := by
    rw [← isClosedEmbedding_base.isInducing.isPreconnected_image,
      image_preimage_eq_of_subset hC_base]
    exact hCconn
  have hbxby : bx = by_ :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre hx hy
  exact hne (congrArg base hbxby)

/-- `UltrafilterCorkscrewTree B` is biconnected whenever `B` is totally disconnected. -/
theorem biconnectedSpace [TotallyDisconnectedSpace B] :
    BiconnectedSpace (UltrafilterCorkscrewTree B) := by
  let : PreconnectedSpace (UltrafilterCorkscrewTree B) :=
    stronglyConnectedSpace.preconnectedSpace
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot
  push Not at hnot
  rcases hnot with ⟨hSn, hTn⟩
  have hmemU {P : Set (UltrafilterCorkscrewTree B)} (hP : IsPreconnected P)
      (hPn : ¬P.Subsingleton) : {n : ℕ | .apex n ∈ P} ∈ freeU := by
    by_contra hnotmem
    have hcompl : {n : ℕ | .apex n ∉ P} ∈ freeU := by
      have := (Ultrafilter.mem_or_compl_mem freeU {n : ℕ | .apex n ∈ P}).resolve_left hnotmem
      exact this
    have hPsub : P ⊆ (apex '' {n : ℕ | .apex n ∉ P} : Set (UltrafilterCorkscrewTree B))ᶜ := by
      rintro z hz ⟨n, hn, rfl⟩
      exact hn hz
    exact hPn (isTotallyDisconnected_compl_apex hcompl P hPsub hP)
  have hSU : {n : ℕ | .apex n ∈ S} ∈ freeU := hmemU hS hSn.not_subsingleton
  have hTU : {n : ℕ | .apex n ∈ T} ∈ freeU := hmemU hT hTn.not_subsingleton
  obtain ⟨n, hnS, hnT⟩ := freeU.nonempty_of_mem (freeU.inter_mem hSU hTU)
  exact disjoint_left.mp hdisj hnS hnT

/-! ### Separation transfers (`T2Space`, `T25Space`, `RegularSpace`) -/

/-- Choosing a safe tail level `N w ≥ 2` for every node `w ∉ F` avoiding a closed set `F`. -/
private theorem exists_safe_tail_fn {F : Set (UltrafilterCorkscrewTree B)} (hFc : IsClosed F) :
    ∃ N : UltrafilterCorkscrewTree B → ℕ,
      (∀ w, 2 ≤ N w) ∧ (∀ w, w ∉ F → tail (N w) ⊆ copy w ⁻¹' Fᶜ) := by
  have hN_ex (w : UltrafilterCorkscrewTree B) (hw : w ∉ F) :
      ∃ N : ℕ, 2 ≤ N ∧ tail N ⊆ copy w ⁻¹' Fᶜ := by
    have hopen : IsOpen (copy w ⁻¹' Fᶜ) := (hFc.isOpen_compl).preimage (continuous_copy w)
    have hneg : HalfCorkscrew.neg ∈ copy w ⁻¹' Fᶜ := by
      rw [mem_preimage, copy_neg]; exact hw
    exact exists_tail_subset_of_isOpen hopen hneg
  classical
  refine ⟨fun w ↦ if hw : w ∉ F then (hN_ex w hw).choose else 2, fun w ↦ ?_, fun w hw ↦ ?_⟩
  · by_cases hw : w ∉ F
    · dsimp only; rw [dite_eq_left hw]; exact (hN_ex w hw).choose_spec.1
    · dsimp only; rw [dite_eq_right hw]
  · dsimp only; rw [dite_eq_left hw]; exact (hN_ex w hw).choose_spec.2

/-- Separating a child node `.child w₀ p₀ ∉ F` from a closed set `F`. -/
private theorem exists_open_closed_sep_child {F : Set (UltrafilterCorkscrewTree B)}
    (hFc : IsClosed F)
    (w₀ : UltrafilterCorkscrewTree B) (p₀ : HalfCorkscrew.Ord) (hxF : .child w₀ p₀ ∉ F) :
    ∃ U K : Set (UltrafilterCorkscrewTree B),
      IsOpen U ∧ IsClosed K ∧ .child w₀ p₀ ∈ U ∧ U ⊆ K ∧ Disjoint K F ∧
      Disjoint K (range base) := by
  obtain ⟨N, hN_ge, hN_sub⟩ := exists_safe_tail_fn hFc
  have hopen_target : IsOpen (copy w₀ ⁻¹' Fᶜ ∩ ({HalfCorkscrew.neg} ∪ topPts univ)ᶜ) :=
    ((hFc.isOpen_compl).preimage (continuous_copy w₀)).inter
      (isClosed_singleton.union (isClosed_topPts univ)).isOpen_compl
  have hp₀_mem : p₀.val ∈ copy w₀ ⁻¹' Fᶜ ∩ ({HalfCorkscrew.neg} ∪ topPts univ)ᶜ := by
    refine ⟨by rw [mem_preimage, copy_ord]; exact hxF, ?_⟩
    rintro (h | ⟨n, _, hn⟩)
    · exact p₀.property.1 h
    · exact p₀.property.2 n hn.symm
  obtain ⟨O₀, hO₀, hp₀O₀, hO₀sub, _⟩ :=
    exists_isClopen_subset_of_ne_neg p₀.property.1 hopen_target hp₀_mem
  let S₀ : Set (UltrafilterCorkscrewTree B) :=
    {z | ∃ p : HalfCorkscrew.Ord, p.val ∈ O₀ ∧ z = .child w₀ p}
  let U : Set (UltrafilterCorkscrewTree B) := descHull S₀ (fun w ↦ openTail (N w + 2))
  let K : Set (UltrafilterCorkscrewTree B) :=
    U ∪ {z | ∃ w ∈ U, ∃ p : HalfCorkscrew.Ord, p.val ∈ tail (N w + 2) ∧ z = .child w p}
  have hUdepth : ∀ z ∈ U, w₀.depth + 1 ≤ z.depth :=
    fun z hz ↦ depth_ge_of_mem_descHull (by rintro _ ⟨_, _, rfl⟩; exact le_rfl) hz
  have hKdepth : ∀ z ∈ K, w₀.depth + 1 ≤ z.depth := by
    rintro z (hz | ⟨w, hw, p, _, rfl⟩)
    · exact hUdepth z hz
    · exact (hUdepth w hw).trans (Nat.le_succ _)
  have hw₀U : w₀ ∉ U := fun h ↦ by have := hUdepth w₀ h; omega
  have hw₀K : w₀ ∉ K := fun h ↦ by have := hKdepth w₀ h; omega
  have hK_no_apex (n : ℕ) : .apex n ∉ K := fun h ↦ by
    have := hKdepth (.apex n) h; simp [depth] at this
  have hK_no_base (b : B) : .base b ∉ K := fun h ↦ by
    have := hKdepth (.base b) h; simp [depth] at this
  have hU_sub_Fc : U ⊆ Fᶜ := by
    intro z hz
    obtain ⟨k, hk⟩ := mem_iUnion.mp hz
    clear hz
    induction k generalizing z with
    | zero =>
      rcases hk with ⟨p, hpO₀, rfl⟩
      have := (hO₀sub hpO₀).1
      rwa [mem_preimage, copy_ord] at this
    | succ k ih =>
      rcases hk with hk | ⟨w, hw, p, hp, rfl⟩
      · exact ih hk
      · have hwF : w ∉ F := ih hw
        have hsub : openTail (N w + 2) ⊆ tail (N w) :=
          (openTail_subset_tail _).trans
            ((tail_add_two_subset_openTail (N w)).trans (openTail_subset_tail (N w)))
        have := hN_sub w hwF (hsub hp)
        rwa [mem_preimage, copy_ord] at this
  have hK_sub_Fc : K ⊆ Fᶜ := by
    rintro z (hz | ⟨w, hw, p, hp, rfl⟩)
    · exact hU_sub_Fc hz
    · have hwF : w ∉ F := hU_sub_Fc hw
      have hsub : tail (N w + 2) ⊆ tail (N w) :=
        (tail_add_two_subset_openTail (N w)).trans (openTail_subset_tail (N w))
      have := hN_sub w hwF (hsub hp)
      rwa [mem_preimage, copy_ord] at this
  have hUo : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' U = ∅ := by
        ext b; simp only [mem_preimage, mem_empty_iff_false, iff_false]
        exact fun h ↦ hK_no_base b (Or.inl h)
      rw [this]; exact isOpen_empty
    · by_cases hw : w = w₀
      · subst hw
        have heq : copy w ⁻¹' U = O₀ := by
          ext z; rw [mem_copy_preimage]
          constructor
          · rintro (⟨_, h⟩ | ⟨n, _, h⟩ | ⟨p, rfl, h⟩)
            · exact (hw₀U h).elim
            · exact (hK_no_apex n (Or.inl h)).elim
            · rw [child_mem_descHull_iff] at h
              rcases h with ⟨q, hqO₀, hq⟩ | ⟨h', _⟩
              · cases hq; exact hqO₀
              · exact (hw₀U h').elim
          · intro hz
            have h1 : z ≠ .neg := fun h ↦ (hO₀sub hz).2 (Or.inl h)
            have h2 (n : ℕ) : z ≠ topPt n := fun h ↦ (hO₀sub hz).2 (Or.inr ⟨n, trivial, h.symm⟩)
            exact Or.inr (Or.inr ⟨⟨z, h1, h2⟩, rfl,
              subset_descHull S₀ _ ⟨⟨z, h1, h2⟩, hz, rfl⟩⟩)
        rw [heq]; exact hO₀.2
      · by_cases hwU : w ∈ U
        · have heq : copy w ⁻¹' U = openTail (N w + 2) := by
            ext z; rw [mem_copy_preimage]
            constructor
            · rintro (⟨rfl, _⟩ | ⟨n, _, h⟩ | ⟨p, rfl, h⟩)
              · exact neg_mem_openTail _
              · exact (hK_no_apex n (Or.inl h)).elim
              · rw [child_mem_descHull_iff] at h
                rcases h with ⟨_, _, hEq⟩ | ⟨_, hp⟩
                · cases hEq; exact (hw rfl).elim
                · exact hp
            · intro hz
              rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
              · exact Or.inl ⟨rfl, hwU⟩
              · exact (topPt_notMem_tail (by have := hN_ge w; omega) n
                  (openTail_subset_tail _ hz)).elim
              · exact Or.inr (Or.inr ⟨p, rfl, child_mem_descHull hwU hz⟩)
          rw [heq]; exact isOpen_openTail _
        · have heq : copy w ⁻¹' U = ∅ := by
            ext z; rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
            rintro (⟨_, h⟩ | ⟨n, _, h⟩ | ⟨p, _, h⟩)
            · exact hwU h
            · exact hK_no_apex n (Or.inl h)
            · rw [child_mem_descHull_iff] at h
              rcases h with ⟨_, _, hEq⟩ | ⟨h', _⟩
              · cases hEq; exact hw rfl
              · exact hwU h'
          rw [heq]; exact isOpen_empty
  have hKc : IsClosed K := by
    rw [isClosed_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' K = ∅ := by ext b; simp [hK_no_base]
      rw [this]; exact isClosed_empty
    · by_cases hw : w = w₀
      · subst hw
        have heq : copy w ⁻¹' K = O₀ := by
          ext z; rw [mem_copy_preimage]
          constructor
          · rintro (⟨_, h⟩ | ⟨n, _, h⟩ | ⟨p, rfl, h⟩)
            · exact (hw₀K h).elim
            · exact (hK_no_apex n h).elim
            · rcases h with hU | ⟨w', hw', p', _, hEq⟩
              · rw [child_mem_descHull_iff] at hU
                rcases hU with ⟨q, hqO₀, hq⟩ | ⟨h', _⟩
                · cases hq; exact hqO₀
                · exact (hw₀U h').elim
              · cases hEq; exact (hw₀U hw').elim
          · intro hz
            have h1 : z ≠ .neg := fun h ↦ (hO₀sub hz).2 (Or.inl h)
            have h2 (n : ℕ) : z ≠ topPt n := fun h ↦ (hO₀sub hz).2 (Or.inr ⟨n, trivial, h.symm⟩)
            exact Or.inr (Or.inr ⟨⟨z, h1, h2⟩, rfl,
              Or.inl (subset_descHull S₀ _ ⟨⟨z, h1, h2⟩, hz, rfl⟩)⟩)
        rw [heq]; exact hO₀.1
      · by_cases hwU : w ∈ U
        · have heq : copy w ⁻¹' K = tail (N w + 2) := by
            ext z; rw [mem_copy_preimage]
            constructor
            · rintro (⟨rfl, _⟩ | ⟨n, _, h⟩ | ⟨p, rfl, h⟩)
              · exact Or.inl rfl
              · exact (hK_no_apex n h).elim
              · rcases h with hU | ⟨w', _, p', hp', hEq⟩
                · rw [child_mem_descHull_iff] at hU
                  rcases hU with ⟨_, _, hEq⟩ | ⟨_, hp⟩
                  · cases hEq; exact (hw rfl).elim
                  · exact openTail_subset_tail _ hp
                · cases hEq; exact hp'
            · intro hz
              rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
              · exact Or.inl ⟨rfl, Or.inl hwU⟩
              · exact (topPt_notMem_tail (by have := hN_ge w; omega) n hz).elim
              · exact Or.inr (Or.inr ⟨p, rfl, Or.inr ⟨w, hwU, p, hz, rfl⟩⟩)
          rw [heq]; exact isClosed_tail _
        · by_cases hwK : w ∈ K
          · have heq : copy w ⁻¹' K = {HalfCorkscrew.neg} := by
              ext z; rw [mem_copy_preimage, mem_singleton_iff]
              constructor
              · rintro (⟨rfl, _⟩ | ⟨n, _, h⟩ | ⟨p, _, h⟩)
                · rfl
                · exact (hK_no_apex n h).elim
                · rcases h with hU | ⟨w', hw', _, _, hEq⟩
                  · rw [child_mem_descHull_iff] at hU
                    rcases hU with ⟨_, _, hEq⟩ | ⟨h', _⟩
                    · cases hEq; exact (hw rfl).elim
                    · exact (hwU h').elim
                  · cases hEq; exact (hwU hw').elim
              · rintro rfl; exact Or.inl ⟨rfl, hwK⟩
            rw [heq]; exact isClosed_singleton
          · have heq : copy w ⁻¹' K = ∅ := by
              ext z; rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
              rintro (⟨_, h⟩ | ⟨n, _, h⟩ | ⟨p, _, h⟩)
              · exact hwK h
              · exact hK_no_apex n h
              · rcases h with hU | ⟨w', hw', _, _, hEq⟩
                · rw [child_mem_descHull_iff] at hU
                  rcases hU with ⟨_, _, hEq⟩ | ⟨h', _⟩
                  · cases hEq; exact hw rfl
                  · exact hwU h'
                · cases hEq; exact hwU hw'
            rw [heq]; exact isClosed_empty
  refine ⟨U, K, hUo, hKc, subset_descHull S₀ _ ⟨p₀, hp₀O₀, rfl⟩, subset_union_left,
    disjoint_right.mpr (fun z hzF hzK ↦ hK_sub_Fc hzK hzF), ?_⟩
  refine disjoint_right.mpr ?_
  rintro _ ⟨b, rfl⟩ h
  exact hK_no_base b h

/-- Separating an apex `.apex m ∉ F` from a closed set `F`. -/
private theorem exists_open_closed_sep_apex {F : Set (UltrafilterCorkscrewTree B)}
    (hFc : IsClosed F)
    (m : ℕ) (hxF : .apex m ∉ F) :
    ∃ U K : Set (UltrafilterCorkscrewTree B),
      IsOpen U ∧ IsClosed K ∧ .apex m ∈ U ∧ U ⊆ K ∧ Disjoint K F ∧
      Disjoint K (range base) := by
  obtain ⟨N, hN_ge, hN_sub⟩ := exists_safe_tail_fn hFc
  have hb_ex (w : UltrafilterCorkscrewTree B) :
      ∃ b : OmegaOne, slice m (Option.some b) ⊆ copy w ⁻¹' Fᶜ := by
    have hopen : IsOpen (copy w ⁻¹' Fᶜ) := (hFc.isOpen_compl).preimage (continuous_copy w)
    have htop : topPt m ∈ copy w ⁻¹' Fᶜ := by
      rw [mem_preimage, copy_topPt]; exact hxF
    exact exists_slice_subset_of_isOpen hopen htop
  let b (w : UltrafilterCorkscrewTree B) : OmegaOne := (hb_ex w).choose
  have hb_sub (w : UltrafilterCorkscrewTree B) :
      slice m (Option.some (b w)) ⊆ copy w ⁻¹' Fᶜ := (hb_ex w).choose_spec
  let S₀ : Set (UltrafilterCorkscrewTree B) :=
    {.apex m} ∪ {z | ∃ w : UltrafilterCorkscrewTree B, ∃ p : HalfCorkscrew.Ord,
      p.val ∈ slice m (Option.some (b w)) ∧ z = .child w p}
  let U : Set (UltrafilterCorkscrewTree B) := descHull S₀ (fun w ↦ openTail (N w + 2))
  let K : Set (UltrafilterCorkscrewTree B) :=
    U ∪ {z | ∃ w ∈ U, ∃ p : HalfCorkscrew.Ord, p.val ∈ tail (N w + 2) ∧ z = .child w p}
  have hU_apex (n : ℕ) : .apex n ∈ U ↔ n = m := by
    rw [apex_mem_descHull_iff]
    simp only [S₀, mem_union, mem_singleton_iff, mem_ofPred_eq]
    constructor
    · rintro (h | ⟨_, _, _, h⟩)
      · exact apex_injective h
      · cases h
    · rintro rfl; exact Or.inl rfl
  have hK_apex (n : ℕ) : .apex n ∈ K ↔ n = m := by
    constructor
    · rintro (h | ⟨_, _, _, _, h⟩)
      · exact (hU_apex n).mp h
      · cases h
    · rintro rfl; exact Or.inl ((hU_apex n).mpr rfl)
  have hK_no_base (c : B) : .base c ∉ K := by
    rintro (h | ⟨_, _, _, _, h⟩)
    · rw [base_mem_descHull_iff] at h
      rcases h with h | ⟨_, _, _, h⟩ <;> cases h
    · cases h
  have hU_sub_Fc : U ⊆ Fᶜ := by
    intro z hz
    obtain ⟨k, hk⟩ := mem_iUnion.mp hz
    clear hz
    induction k generalizing z with
    | zero =>
      rcases hk with rfl | ⟨w, p, hpS, rfl⟩
      · exact hxF
      · have := hb_sub w hpS
        rwa [mem_preimage, copy_ord] at this
    | succ k ih =>
      rcases hk with hk | ⟨w, hw, p, hp, rfl⟩
      · exact ih hk
      · have hwF : w ∉ F := ih hw
        have hsub : openTail (N w + 2) ⊆ tail (N w) :=
          (openTail_subset_tail _).trans
            ((tail_add_two_subset_openTail (N w)).trans (openTail_subset_tail (N w)))
        have := hN_sub w hwF (hsub hp)
        rwa [mem_preimage, copy_ord] at this
  have hK_sub_Fc : K ⊆ Fᶜ := by
    rintro z (hz | ⟨w, hw, p, hp, rfl⟩)
    · exact hU_sub_Fc hz
    · have hwF : w ∉ F := hU_sub_Fc hw
      have hsub : tail (N w + 2) ⊆ tail (N w) :=
        (tail_add_two_subset_openTail (N w)).trans (openTail_subset_tail (N w))
      have := hN_sub w hwF (hsub hp)
      rwa [mem_preimage, copy_ord] at this
  have hUo : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' U = ∅ := by
        ext c; simp only [mem_preimage, mem_empty_iff_false, iff_false]
        exact fun h ↦ hK_no_base c (Or.inl h)
      rw [this]; exact isOpen_empty
    · by_cases hwU : w ∈ U
      · have heq : copy w ⁻¹' U = slice m (Option.some (b w)) ∪ openTail (N w + 2) := by
          ext z; rw [mem_copy_preimage, mem_union]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨n, rfl, hnU⟩ | ⟨p, rfl, hpU⟩)
            · exact Or.inr (neg_mem_openTail _)
            · rw [(hU_apex n).mp hnU]; exact Or.inl (topPt_mem_slice m _)
            · rw [child_mem_descHull_iff] at hpU
              rcases hpU with (h | ⟨_, _, hpS, hEq⟩) | ⟨_, hpT⟩
              · cases h
              · cases hEq; exact Or.inl hpS
              · exact Or.inr hpT
          · rintro (hz | hz)
            · rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
              · exact (neg_notMem_slice m _ hz).elim
              · rw [(topPt_mem_slice_iff m n _).mp hz]
                exact Or.inr (Or.inl ⟨m, rfl, (hU_apex m).mpr rfl⟩)
              · exact Or.inr (Or.inr ⟨p, rfl, subset_descHull S₀ _ (Or.inr ⟨w, p, hz, rfl⟩)⟩)
            · rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
              · exact Or.inl ⟨rfl, hwU⟩
              · exact (topPt_notMem_tail (by have := hN_ge w; omega) n
                  (openTail_subset_tail _ hz)).elim
              · exact Or.inr (Or.inr ⟨p, rfl, child_mem_descHull hwU hz⟩)
        rw [heq]; exact (isClopen_slice m _).2.union (isOpen_openTail _)
      · have heq : copy w ⁻¹' U = slice m (Option.some (b w)) := by
          ext z; rw [mem_copy_preimage]
          constructor
          · rintro (⟨_, h⟩ | ⟨n, rfl, hnU⟩ | ⟨p, rfl, hpU⟩)
            · exact (hwU h).elim
            · rw [(hU_apex n).mp hnU]; exact topPt_mem_slice m _
            · rw [child_mem_descHull_iff] at hpU
              rcases hpU with (h | ⟨_, _, hpS, hEq⟩) | ⟨h', _⟩
              · cases h
              · cases hEq; exact hpS
              · exact (hwU h').elim
          · intro hz
            rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
            · exact (neg_notMem_slice m _ hz).elim
            · rw [(topPt_mem_slice_iff m n _).mp hz]
              exact Or.inr (Or.inl ⟨m, rfl, (hU_apex m).mpr rfl⟩)
            · exact Or.inr (Or.inr ⟨p, rfl, subset_descHull S₀ _ (Or.inr ⟨w, p, hz, rfl⟩)⟩)
        rw [heq]; exact (isClopen_slice m _).2
  have hKc : IsClosed K := by
    rw [isClosed_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' K = ∅ := by ext c; simp [hK_no_base]
      rw [this]; exact isClosed_empty
    · by_cases hwU : w ∈ U
      · have heq : copy w ⁻¹' K = slice m (Option.some (b w)) ∪ tail (N w + 2) := by
          ext z; rw [mem_copy_preimage, mem_union]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨n, rfl, hnK⟩ | ⟨p, rfl, hpK⟩)
            · exact Or.inr (Or.inl rfl)
            · rw [(hK_apex n).mp hnK]; exact Or.inl (topPt_mem_slice m _)
            · rcases hpK with hU | ⟨_, _, _, hpT, hEq⟩
              · rw [child_mem_descHull_iff] at hU
                rcases hU with (h | ⟨_, _, hpS, hEq⟩) | ⟨_, hpT⟩
                · cases h
                · cases hEq; exact Or.inl hpS
                · exact Or.inr (openTail_subset_tail _ hpT)
              · cases hEq; exact Or.inr hpT
          · rintro (hz | hz)
            · rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
              · exact (neg_notMem_slice m _ hz).elim
              · rw [(topPt_mem_slice_iff m n _).mp hz]
                exact Or.inr (Or.inl ⟨m, rfl, (hK_apex m).mpr rfl⟩)
              · exact Or.inr (Or.inr ⟨p, rfl,
                  Or.inl (subset_descHull S₀ _ (Or.inr ⟨w, p, hz, rfl⟩))⟩)
            · rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
              · exact Or.inl ⟨rfl, Or.inl hwU⟩
              · exact (topPt_notMem_tail (by have := hN_ge w; omega) n hz).elim
              · exact Or.inr (Or.inr ⟨p, rfl, Or.inr ⟨w, hwU, p, hz, rfl⟩⟩)
        rw [heq]; exact (isClopen_slice m _).1.union (isClosed_tail _)
      · by_cases hwK : w ∈ K
        · have heq : copy w ⁻¹' K = slice m (Option.some (b w)) ∪ {HalfCorkscrew.neg} := by
            ext z; rw [mem_copy_preimage]; simp only [mem_union, mem_singleton_iff]
            constructor
            · rintro (⟨rfl, _⟩ | ⟨n, rfl, hnK⟩ | ⟨p, rfl, hpK⟩)
              · exact Or.inr rfl
              · rw [(hK_apex n).mp hnK]; exact Or.inl (topPt_mem_slice m _)
              · rcases hpK with hU | ⟨w', hw', _, _, hEq⟩
                · rw [child_mem_descHull_iff] at hU
                  rcases hU with (h | ⟨_, _, hpS, hEq⟩) | ⟨h', _⟩
                  · cases h
                  · cases hEq; exact Or.inl hpS
                  · exact (hwU h').elim
                · cases hEq; exact (hwU hw').elim
            · rintro (hz | rfl)
              · rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
                · exact (neg_notMem_slice m _ hz).elim
                · rw [(topPt_mem_slice_iff m n _).mp hz]
                  exact Or.inr (Or.inl ⟨m, rfl, (hK_apex m).mpr rfl⟩)
                · exact Or.inr (Or.inr ⟨p, rfl,
                    Or.inl (subset_descHull S₀ _ (Or.inr ⟨w, p, hz, rfl⟩))⟩)
              · exact Or.inl ⟨rfl, hwK⟩
          rw [heq]; exact (isClopen_slice m _).1.union isClosed_singleton
        · have heq : copy w ⁻¹' K = slice m (Option.some (b w)) := by
            ext z; rw [mem_copy_preimage]
            constructor
            · rintro (⟨_, h⟩ | ⟨n, rfl, hnK⟩ | ⟨p, rfl, hpK⟩)
              · exact (hwK h).elim
              · rw [(hK_apex n).mp hnK]; exact topPt_mem_slice m _
              · rcases hpK with hU | ⟨w', hw', _, _, hEq⟩
                · rw [child_mem_descHull_iff] at hU
                  rcases hU with (h | ⟨_, _, hpS, hEq⟩) | ⟨h', _⟩
                  · cases h
                  · cases hEq; exact hpS
                  · exact (hwU h').elim
                · cases hEq; exact (hwU hw').elim
            · intro hz
              rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
              · exact (neg_notMem_slice m _ hz).elim
              · rw [(topPt_mem_slice_iff m n _).mp hz]
                exact Or.inr (Or.inl ⟨m, rfl, (hK_apex m).mpr rfl⟩)
              · exact Or.inr (Or.inr ⟨p, rfl,
                  Or.inl (subset_descHull S₀ _ (Or.inr ⟨w, p, hz, rfl⟩))⟩)
          rw [heq]; exact (isClopen_slice m _).1
  refine ⟨U, K, hUo, hKc, (hU_apex m).mpr rfl, subset_union_left,
    disjoint_right.mpr (fun z hzF hzK ↦ hK_sub_Fc hzK hzF), ?_⟩
  refine disjoint_right.mpr ?_
  rintro _ ⟨c, rfl⟩ h
  exact hK_no_base c h

/-- For any closed set `F` and any non-base point `x ∉ F`, there exist an open `U` and a closed `K`
with `x ∈ U ⊆ K`, `Disjoint K F`, and `Disjoint K (range base)` (with no separation hypothesis on
`B`). -/
theorem exists_open_closed_sep_of_not_base {F : Set (UltrafilterCorkscrewTree B)} (hFc : IsClosed F)
    {x : UltrafilterCorkscrewTree B} (hxF : x ∉ F) (hx_not_base : ∀ b : B, x ≠ .base b) :
    ∃ U K : Set (UltrafilterCorkscrewTree B),
      IsOpen U ∧ IsClosed K ∧ x ∈ U ∧ U ⊆ K ∧ Disjoint K F ∧ Disjoint K (range base) := by
  cases x with
  | base b => exact (hx_not_base b rfl).elim
  | child w₀ p₀ => exact exists_open_closed_sep_child hFc w₀ p₀ hxF
  | apex m => exact exists_open_closed_sep_apex hFc m hxF

/-- Growing an open set `U_B` and closed set `K_B` (`U_B ⊆ K_B`) from `B` into an open `U` and
closed `K` in `UltrafilterCorkscrewTree B` avoiding a closed set `F` (when `K_B ⊆ base ⁻¹' Fᶜ`). -/
theorem exists_open_closed_from_base {F : Set (UltrafilterCorkscrewTree B)} (hFc : IsClosed F)
    {U_B K_B : Set B} (hUBo : IsOpen U_B) (hKBc : IsClosed K_B) (hsub : U_B ⊆ K_B)
    (hdisj : Disjoint K_B (base ⁻¹' F)) :
    ∃ U K : Set (UltrafilterCorkscrewTree B),
      IsOpen U ∧ IsClosed K ∧ base '' U_B ⊆ U ∧ U ⊆ K ∧ Disjoint K F ∧
      base ⁻¹' U = U_B ∧ base ⁻¹' K = K_B := by
  have hN_ex (w : UltrafilterCorkscrewTree B) (hw : w ∉ F) :
      ∃ N : ℕ, 2 ≤ N ∧ tail N ⊆ copy w ⁻¹' Fᶜ := by
    have hopen : IsOpen (copy w ⁻¹' Fᶜ) := (hFc.isOpen_compl).preimage (continuous_copy w)
    have hneg : HalfCorkscrew.neg ∈ copy w ⁻¹' Fᶜ := by
      rw [mem_preimage, copy_neg]; exact hw
    exact exists_tail_subset_of_isOpen hopen hneg
  classical
  let N (w : UltrafilterCorkscrewTree B) : ℕ :=
    if hw : w ∉ F then (hN_ex w hw).choose else 2
  have hN_ge (w : UltrafilterCorkscrewTree B) : 2 ≤ N w := by
    by_cases hw : w ∉ F
    · simp only [N, dite_eq_left hw]; exact (hN_ex w hw).choose_spec.1
    · simp only [N, dite_eq_right hw]; exact le_rfl
  have hN_sub {w : UltrafilterCorkscrewTree B} (hw : w ∉ F) : tail (N w) ⊆ copy w ⁻¹' Fᶜ := by
    simp only [N, dite_eq_left hw]; exact (hN_ex w hw).choose_spec.2
  let U : Set (UltrafilterCorkscrewTree B) := descHull (base '' U_B) (fun w ↦ openTail (N w + 2))
  let K : Set (UltrafilterCorkscrewTree B) :=
    base '' K_B ∪ U ∪
      {z | ∃ w ∈ U, ∃ p : HalfCorkscrew.Ord, p.val ∈ tail (N w + 2) ∧ z = .child w p}
  have hU_no_apex (n : ℕ) : .apex n ∉ U := by
    rw [apex_mem_descHull_iff]; rintro ⟨_, _, h⟩; cases h
  have hK_no_apex (n : ℕ) : .apex n ∉ K := by
    rintro ((⟨_, _, h⟩ | h) | ⟨_, _, _, _, h⟩)
    · cases h
    · exact hU_no_apex n h
    · cases h
  have hpreU_base : base ⁻¹' U = U_B := by
    ext b; rw [mem_preimage, base_mem_descHull_iff, mem_image]
    exact ⟨fun ⟨c, hc, hcb⟩ ↦ base_injective hcb ▸ hc, fun hb ↦ ⟨b, hb, rfl⟩⟩
  have hpreK_base : base ⁻¹' K = K_B := by
    ext b
    simp only [mem_preimage, K, mem_union, mem_image, mem_ofPred_eq]
    constructor
    · rintro ((⟨c, hc, hcb⟩ | hU) | ⟨_, _, _, _, h⟩)
      · exact base_injective hcb ▸ hc
      · rw [base_mem_descHull_iff] at hU
        rcases hU with ⟨c, hc, hcb⟩
        exact hsub (base_injective hcb ▸ hc)
      · cases h
    · intro hb; exact Or.inl (Or.inl ⟨b, hb, rfl⟩)
  have hU_sub_Fc : U ⊆ Fᶜ := by
    intro z hz
    obtain ⟨k, hk⟩ := mem_iUnion.mp hz
    clear hz
    induction k generalizing z with
    | zero =>
      rcases hk with ⟨b, hb, rfl⟩
      exact disjoint_left.mp hdisj (hsub hb)
    | succ k ih =>
      rcases hk with hk | ⟨w, hw, p, hp, rfl⟩
      · exact ih hk
      · have hwF : w ∉ F := ih hw
        have hsub' : openTail (N w + 2) ⊆ tail (N w) :=
          (openTail_subset_tail _).trans
            ((tail_add_two_subset_openTail (N w)).trans (openTail_subset_tail (N w)))
        have := hN_sub hwF (hsub' hp)
        rwa [mem_preimage, copy_ord] at this
  have hK_sub_Fc : K ⊆ Fᶜ := by
    rintro z ((⟨b, hb, rfl⟩ | hz) | ⟨w, hw, p, hp, rfl⟩)
    · exact disjoint_left.mp hdisj hb
    · exact hU_sub_Fc hz
    · have hwF : w ∉ F := hU_sub_Fc hw
      have hsub' : tail (N w + 2) ⊆ tail (N w) :=
        (tail_add_two_subset_openTail (N w)).trans (openTail_subset_tail (N w))
      have := hN_sub hwF (hsub' hp)
      rwa [mem_preimage, copy_ord] at this
  have hUo : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨hpreU_base ▸ hUBo, fun w ↦ ?_⟩
    by_cases hwU : w ∈ U
    · have heq : copy w ⁻¹' U = openTail (N w + 2) := by
        ext z; rw [mem_copy_preimage]
        constructor
        · rintro (⟨rfl, _⟩ | ⟨n, _, h⟩ | ⟨p, rfl, h⟩)
          · exact neg_mem_openTail _
          · exact (hU_no_apex n h).elim
          · rw [child_mem_descHull_iff] at h
            rcases h with ⟨_, _, hEq⟩ | ⟨_, hp⟩
            · cases hEq
            · exact hp
        · intro hz
          rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · exact Or.inl ⟨rfl, hwU⟩
          · exact (topPt_notMem_tail (by have := hN_ge w; omega) n
              (openTail_subset_tail _ hz)).elim
          · exact Or.inr (Or.inr ⟨p, rfl, child_mem_descHull hwU hz⟩)
      rw [heq]; exact isOpen_openTail _
    · have heq : copy w ⁻¹' U = ∅ := by
        ext z; rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
        rintro (⟨_, h⟩ | ⟨n, _, h⟩ | ⟨p, _, h⟩)
        · exact hwU h
        · exact hU_no_apex n h
        · rw [child_mem_descHull_iff] at h
          rcases h with ⟨_, _, hEq⟩ | ⟨h', _⟩
          · cases hEq
          · exact hwU h'
      rw [heq]; exact isOpen_empty
  have hKc : IsClosed K := by
    rw [isClosed_iff]
    refine ⟨hpreK_base ▸ hKBc, fun w ↦ ?_⟩
    by_cases hwU : w ∈ U
    · have heq : copy w ⁻¹' K = tail (N w + 2) := by
        ext z; rw [mem_copy_preimage]
        constructor
        · rintro (⟨rfl, _⟩ | ⟨n, _, h⟩ | ⟨p, rfl, h⟩)
          · exact Or.inl rfl
          · exact (hK_no_apex n h).elim
          · rcases h with (⟨_, _, hEq⟩ | hU) | ⟨_, _, _, hpT, hEq⟩
            · cases hEq
            · rw [child_mem_descHull_iff] at hU
              rcases hU with ⟨_, _, hEq⟩ | ⟨_, hp⟩
              · cases hEq
              · exact openTail_subset_tail _ hp
            · cases hEq; exact hpT
        · intro hz
          rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · exact Or.inl ⟨rfl, Or.inl (Or.inr hwU)⟩
          · exact (topPt_notMem_tail (by have := hN_ge w; omega) n hz).elim
          · exact Or.inr (Or.inr ⟨p, rfl, Or.inr ⟨w, hwU, p, hz, rfl⟩⟩)
      rw [heq]; exact isClosed_tail _
    · by_cases hwK : w ∈ K
      · have heq : copy w ⁻¹' K = {HalfCorkscrew.neg} := by
          ext z; rw [mem_copy_preimage, mem_singleton_iff]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨n, _, h⟩ | ⟨p, _, h⟩)
            · rfl
            · exact (hK_no_apex n h).elim
            · rcases h with (⟨_, _, hEq⟩ | hU) | ⟨w', hw', _, _, hEq⟩
              · cases hEq
              · rw [child_mem_descHull_iff] at hU
                rcases hU with ⟨_, _, hEq⟩ | ⟨h', _⟩
                · cases hEq
                · exact (hwU h').elim
              · cases hEq; exact (hwU hw').elim
          · rintro rfl; exact Or.inl ⟨rfl, hwK⟩
        rw [heq]; exact isClosed_singleton
      · have heq : copy w ⁻¹' K = ∅ := by
          ext z; rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
          rintro (⟨_, h⟩ | ⟨n, _, h⟩ | ⟨p, _, h⟩)
          · exact hwK h
          · exact hK_no_apex n h
          · rcases h with (⟨_, _, hEq⟩ | hU) | ⟨w', hw', _, _, hEq⟩
            · cases hEq
            · rw [child_mem_descHull_iff] at hU
              rcases hU with ⟨_, _, hEq⟩ | ⟨h', _⟩
              · cases hEq
              · exact hwU h'
            · cases hEq; exact hwU hw'
        rw [heq]; exact isClosed_empty
  exact ⟨U, K, hUo, hKc, subset_descHull _ _, subset_union_right.trans subset_union_left,
    disjoint_right.mpr (fun z hzF hzK ↦ hK_sub_Fc hzK hzF), hpreU_base, hpreK_base⟩

/-- `UltrafilterCorkscrewTree B` is regular whenever `B` is regular. -/
theorem regularSpace [RegularSpace B] : RegularSpace (UltrafilterCorkscrewTree B) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x W hW
  obtain ⟨O, hOW, hOo, hxO⟩ := mem_nhds_iff.mp hW
  by_cases hbase : ∃ b : B, x = .base b
  · obtain ⟨b, rfl⟩ := hbase
    have hbO : base ⁻¹' O ∈ 𝓝 b := (hOo.preimage continuous_base).mem_nhds hxO
    obtain ⟨K_B, hKB_nhds, hKBc, hKBO⟩ := exists_mem_nhds_isClosed_subset hbO
    obtain ⟨U_B, hUB_sub, hUBo, hbUB⟩ := mem_nhds_iff.mp hKB_nhds
    have hdisj : Disjoint K_B (base ⁻¹' Oᶜ) :=
      disjoint_left.mpr fun c hc hnot ↦ hnot (hKBO hc)
    obtain ⟨U, K, hUo, hKc, hbaseU, hUK, hKdisj, _, _⟩ :=
      exists_open_closed_from_base hOo.isClosed_compl hUBo hKBc hUB_sub hdisj
    refine ⟨K, Filter.mem_of_superset (hUo.mem_nhds (hbaseU ⟨b, hbUB, rfl⟩)) hUK, hKc, ?_⟩
    exact fun z hzK ↦ hOW (by_contra fun hzO ↦ disjoint_left.mp hKdisj hzK hzO)
  · have hx_not_base : ∀ b : B, x ≠ .base b := fun b hb ↦ hbase ⟨b, hb⟩
    obtain ⟨U, K, hUo, hKc, hxU, hUK, hKdisj, _⟩ :=
      exists_open_closed_sep_of_not_base hOo.isClosed_compl (not_not.mpr hxO) hx_not_base
    refine ⟨K, Filter.mem_of_superset (hUo.mem_nhds hxU) hUK, hKc, ?_⟩
    exact fun z hzK ↦ hOW (by_contra fun hzO ↦ disjoint_left.mp hKdisj hzK hzO)

/-- `UltrafilterCorkscrewTree B` is Hausdorff whenever `B` is Hausdorff. -/
theorem t2Space [T2Space B] : T2Space (UltrafilterCorkscrewTree B) := by
  let : T1Space (UltrafilterCorkscrewTree B) := t1Space
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hx : ∃ b₁ : B, x = .base b₁
  · by_cases hy : ∃ b₂ : B, y = .base b₂
    · obtain ⟨b₁, rfl⟩ := hx
      obtain ⟨b₂, rfl⟩ := hy
      have hne : b₁ ≠ b₂ := fun h ↦ hxy (congrArg base h)
      obtain ⟨U_B, V_B, hUBo, hVBo, hb₁, hb₂, hdisjB⟩ := t2_separation hne
      let U := descHull (base '' U_B) (fun _ ↦ openTail 2)
      let V := descHull (base '' V_B) (fun _ ↦ openTail 2)
      have hopen_hull {W_B : Set B} (hWo : IsOpen W_B) :
          IsOpen (descHull (base '' W_B) (fun _ ↦ openTail 2)) := by
        rw [isOpen_iff]
        refine ⟨?_, fun w ↦ ?_⟩
        · have : base ⁻¹' descHull (base '' W_B) (fun _ ↦ openTail 2) = W_B := by
            ext c; rw [mem_preimage, base_mem_descHull_iff, mem_image]
            exact ⟨fun ⟨a, ha, hac⟩ ↦ base_injective hac ▸ ha, fun hc ↦ ⟨c, hc, rfl⟩⟩
          rwa [this]
        · by_cases hw : w ∈ descHull (base '' W_B) (fun _ ↦ openTail 2)
          · have heq : copy w ⁻¹' descHull (base '' W_B) (fun _ ↦ openTail 2) = openTail 2 := by
              ext z; rw [mem_copy_preimage]
              constructor
              · rintro (⟨rfl, _⟩ | ⟨n, _, h⟩ | ⟨p, rfl, h⟩)
                · exact neg_mem_openTail 2
                · rw [apex_mem_descHull_iff] at h; rcases h with ⟨_, _, h⟩; cases h
                · rw [child_mem_descHull_iff] at h
                  rcases h with ⟨_, _, hEq⟩ | ⟨_, hp⟩
                  · cases hEq
                  · exact hp
              · intro hz
                rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
                · exact Or.inl ⟨rfl, hw⟩
                · exact (topPt_notMem_tail le_rfl n (openTail_subset_tail 2 hz)).elim
                · exact Or.inr (Or.inr ⟨p, rfl, child_mem_descHull hw hz⟩)
            rw [heq]; exact isOpen_openTail 2
          · have heq : copy w ⁻¹' descHull (base '' W_B) (fun _ ↦ openTail 2) = ∅ := by
              ext z; rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
              rintro (⟨_, h⟩ | ⟨n, _, h⟩ | ⟨p, _, h⟩)
              · exact hw h
              · rw [apex_mem_descHull_iff] at h; rcases h with ⟨_, _, h⟩; cases h
              · rw [child_mem_descHull_iff] at h
                rcases h with ⟨_, _, hEq⟩ | ⟨h', _⟩
                · cases hEq
                · exact hw h'
            rw [heq]; exact isOpen_empty
      have hdisj : Disjoint U V := by
        refine disjoint_left.mpr fun z hzU hzV ↦ ?_
        induction z with
        | apex n =>
          rw [apex_mem_descHull_iff] at hzU; rcases hzU with ⟨_, _, h⟩; cases h
        | base c =>
          rw [base_mem_descHull_iff] at hzU hzV
          rcases hzU with ⟨a, ha, hac⟩
          rcases hzV with ⟨b, hb, hbc⟩
          exact disjoint_left.mp hdisjB (base_injective hac ▸ ha) (base_injective hbc ▸ hb)
        | child w p ih =>
          rw [child_mem_descHull_iff] at hzU hzV
          rcases hzU with ⟨_, _, hEq⟩ | ⟨hwU, _⟩
          · cases hEq
          · rcases hzV with ⟨_, _, hEq⟩ | ⟨hwV, _⟩
            · cases hEq
            · exact ih hwU hwV
      exact ⟨U, V, hopen_hull hUBo, hopen_hull hVBo,
        subset_descHull _ _ ⟨b₁, hb₁, rfl⟩, subset_descHull _ _ ⟨b₂, hb₂, rfl⟩, hdisj⟩
    · have hy_not_base : ∀ b : B, y ≠ .base b := fun b hb ↦ hy ⟨b, hb⟩
      obtain ⟨V, K, hVo, hKc, hyV, hVK, hKdisj, _⟩ :=
        exists_open_closed_sep_of_not_base isClosed_singleton
          (mem_singleton_iff.not.mpr hxy.symm) hy_not_base
      exact ⟨Kᶜ, V, hKc.isOpen_compl, hVo, fun hxK ↦ disjoint_left.mp hKdisj hxK rfl, hyV,
        disjoint_compl_left.mono_right hVK⟩
  · have hx_not_base : ∀ b : B, x ≠ .base b := fun b hb ↦ hx ⟨b, hb⟩
    obtain ⟨U, K, hUo, hKc, hxU, hUK, hKdisj, _⟩ :=
      exists_open_closed_sep_of_not_base isClosed_singleton
        (mem_singleton_iff.not.mpr hxy) hx_not_base
    exact ⟨U, Kᶜ, hUo, hKc.isOpen_compl, hxU, fun hyK ↦ disjoint_left.mp hKdisj hyK rfl,
      disjoint_compl_right.mono_left hUK⟩

/-- Separating two distinct base points by open sets with disjoint closures in
`UltrafilterCorkscrewTree B` when `B` is Urysohn. -/
private theorem t25_sep_base [T25Space B] {b₁ b₂ : B} (hne : b₁ ≠ b₂) :
    Disjoint ((𝓝 (base b₁)).lift' closure) ((𝓝 (base b₂)).lift' closure) := by
  obtain ⟨U₀, hU₀, V₀, hV₀, hdisjCl⟩ := exists_nhds_disjoint_closure hne
  obtain ⟨U_B, hUBsub, hUBo, hb₁⟩ := mem_nhds_iff.mp hU₀
  obtain ⟨V_B, hVBsub, hVBo, hb₂⟩ := mem_nhds_iff.mp hV₀
  have hdisjK : Disjoint (closure U_B) (closure V_B) :=
    hdisjCl.mono (closure_mono hUBsub) (closure_mono hVBsub)
  let mkU (W_B : Set B) : Set (UltrafilterCorkscrewTree B) :=
    descHull (base '' W_B) (fun _ ↦ openTail 2)
  let mkK (W_B : Set B) : Set (UltrafilterCorkscrewTree B) :=
    base '' closure W_B ∪ mkU W_B ∪
      {z | ∃ w ∈ mkU W_B, ∃ p : HalfCorkscrew.Ord, p.val ∈ tail 2 ∧ z = .child w p}
  have hopen_mkU {W_B : Set B} (hWo : IsOpen W_B) : IsOpen (mkU W_B) := by
    rw [isOpen_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' mkU W_B = W_B := by
        ext c; rw [mem_preimage, base_mem_descHull_iff, mem_image]
        exact ⟨fun ⟨a, ha, hac⟩ ↦ base_injective hac ▸ ha, fun hc ↦ ⟨c, hc, rfl⟩⟩
      rwa [this]
    · by_cases hw : w ∈ mkU W_B
      · have heq : copy w ⁻¹' mkU W_B = openTail 2 := by
          ext z; rw [mem_copy_preimage]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨n, _, h⟩ | ⟨p, rfl, h⟩)
            · exact neg_mem_openTail 2
            · rw [apex_mem_descHull_iff] at h; rcases h with ⟨_, _, h⟩; cases h
            · rw [child_mem_descHull_iff] at h
              rcases h with ⟨_, _, hEq⟩ | ⟨_, hp⟩
              · cases hEq
              · exact hp
          · intro hz
            rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
            · exact Or.inl ⟨rfl, hw⟩
            · exact (topPt_notMem_tail le_rfl n (openTail_subset_tail 2 hz)).elim
            · exact Or.inr (Or.inr ⟨p, rfl, child_mem_descHull hw hz⟩)
        rw [heq]; exact isOpen_openTail 2
      · have heq : copy w ⁻¹' mkU W_B = ∅ := by
          ext z; rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
          rintro (⟨_, h⟩ | ⟨n, _, h⟩ | ⟨p, _, h⟩)
          · exact hw h
          · rw [apex_mem_descHull_iff] at h; rcases h with ⟨_, _, h⟩; cases h
          · rw [child_mem_descHull_iff] at h
            rcases h with ⟨_, _, hEq⟩ | ⟨h', _⟩
            · cases hEq
            · exact hw h'
        rw [heq]; exact isOpen_empty
  have hclosed_mkK (W_B : Set B) : IsClosed (mkK W_B) := by
    rw [isClosed_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' mkK W_B = closure W_B := by
        ext c
        simp only [mem_preimage, mkK, mem_union, mem_image, mem_ofPred_eq]
        constructor
        · rintro ((⟨a, ha, hac⟩ | hU) | ⟨_, _, _, _, h⟩)
          · exact base_injective hac ▸ ha
          · rw [base_mem_descHull_iff] at hU
            rcases hU with ⟨a, ha, hac⟩
            exact subset_closure (base_injective hac ▸ ha)
          · cases h
        · intro hc; exact Or.inl (Or.inl ⟨c, hc, rfl⟩)
      rw [this]; exact isClosed_closure
    · by_cases hwU : w ∈ mkU W_B
      · have heq : copy w ⁻¹' mkK W_B = tail 2 := by
          ext z; rw [mem_copy_preimage]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨n, _, h⟩ | ⟨p, rfl, h⟩)
            · exact Or.inl rfl
            · rcases h with (⟨_, _, h⟩ | h) | ⟨_, _, _, _, h⟩
              · cases h
              · rw [apex_mem_descHull_iff] at h; rcases h with ⟨_, _, h⟩; cases h
              · cases h
            · rcases h with (⟨_, _, hEq⟩ | hU) | ⟨_, _, _, hpT, hEq⟩
              · cases hEq
              · rw [child_mem_descHull_iff] at hU
                rcases hU with ⟨_, _, hEq⟩ | ⟨_, hp⟩
                · cases hEq
                · exact openTail_subset_tail 2 hp
              · cases hEq; exact hpT
          · intro hz
            rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
            · exact Or.inl ⟨rfl, Or.inl (Or.inr hwU)⟩
            · exact (topPt_notMem_tail le_rfl n hz).elim
            · exact Or.inr (Or.inr ⟨p, rfl, Or.inr ⟨w, hwU, p, hz, rfl⟩⟩)
        rw [heq]; exact isClosed_tail 2
      · by_cases hwK : w ∈ mkK W_B
        · have heq : copy w ⁻¹' mkK W_B = {HalfCorkscrew.neg} := by
            ext z; rw [mem_copy_preimage, mem_singleton_iff]
            constructor
            · rintro (⟨rfl, _⟩ | ⟨n, _, h⟩ | ⟨p, _, h⟩)
              · rfl
              · rcases h with (⟨_, _, h⟩ | h) | ⟨_, _, _, _, h⟩
                · cases h
                · rw [apex_mem_descHull_iff] at h; rcases h with ⟨_, _, h⟩; cases h
                · cases h
              · rcases h with (⟨_, _, hEq⟩ | hU) | ⟨w', hw', _, _, hEq⟩
                · cases hEq
                · rw [child_mem_descHull_iff] at hU
                  rcases hU with ⟨_, _, hEq⟩ | ⟨h', _⟩
                  · cases hEq
                  · exact (hwU h').elim
                · cases hEq; exact (hwU hw').elim
            · rintro rfl; exact Or.inl ⟨rfl, hwK⟩
          rw [heq]; exact isClosed_singleton
        · have heq : copy w ⁻¹' mkK W_B = ∅ := by
            ext z; rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
            rintro (⟨_, h⟩ | ⟨n, _, h⟩ | ⟨p, _, h⟩)
            · exact hwK h
            · rcases h with (⟨_, _, h⟩ | h) | ⟨_, _, _, _, h⟩
              · cases h
              · rw [apex_mem_descHull_iff] at h; rcases h with ⟨_, _, h⟩; cases h
              · cases h
            · rcases h with (⟨_, _, hEq⟩ | hU) | ⟨w', hw', _, _, hEq⟩
              · cases hEq
              · rw [child_mem_descHull_iff] at hU
                rcases hU with ⟨_, _, hEq⟩ | ⟨h', _⟩
                · cases hEq
                · exact hwU h'
              · cases hEq; exact hwU hw'
          rw [heq]; exact isClosed_empty
  have hdisjU : Disjoint (mkU U_B) (mkU V_B) := by
    refine disjoint_left.mpr fun z hzU hzV ↦ ?_
    induction z with
    | apex n =>
      rw [apex_mem_descHull_iff] at hzU; rcases hzU with ⟨_, _, h⟩; cases h
    | base c =>
      rw [base_mem_descHull_iff] at hzU hzV
      rcases hzU with ⟨a, ha, hac⟩
      rcases hzV with ⟨b, hb, hbc⟩
      exact disjoint_left.mp hdisjK
        (subset_closure (base_injective hac ▸ ha))
        (subset_closure (base_injective hbc ▸ hb))
    | child w p ih =>
      rw [child_mem_descHull_iff] at hzU hzV
      rcases hzU with ⟨_, _, hEq⟩ | ⟨hwU, _⟩
      · cases hEq
      · rcases hzV with ⟨_, _, hEq⟩ | ⟨hwV, _⟩
        · cases hEq
        · exact ih hwU hwV
  have hdisjK_tree : Disjoint (mkK U_B) (mkK V_B) := by
    refine disjoint_left.mpr fun z hzK hzL ↦ ?_
    cases z with
    | apex n =>
      rcases hzK with (⟨_, _, h⟩ | h) | ⟨_, _, _, _, h⟩
      · cases h
      · rw [apex_mem_descHull_iff] at h; rcases h with ⟨_, _, h⟩; cases h
      · cases h
    | base c =>
      have h1 : c ∈ closure U_B := by
        rcases hzK with (⟨a, ha, hac⟩ | hU) | ⟨_, _, _, _, h⟩
        · exact base_injective hac ▸ ha
        · rw [base_mem_descHull_iff] at hU
          rcases hU with ⟨a, ha, hac⟩
          exact subset_closure (base_injective hac ▸ ha)
        · cases h
      have h2 : c ∈ closure V_B := by
        rcases hzL with (⟨a, ha, hac⟩ | hV) | ⟨_, _, _, _, h⟩
        · exact base_injective hac ▸ ha
        · rw [base_mem_descHull_iff] at hV
          rcases hV with ⟨a, ha, hac⟩
          exact subset_closure (base_injective hac ▸ ha)
        · cases h
      exact disjoint_left.mp hdisjK h1 h2
    | child w p =>
      have hwU : w ∈ mkU U_B := by
        rcases hzK with (⟨_, _, h⟩ | hU) | ⟨w', hw', _, _, hEq⟩
        · cases h
        · rw [child_mem_descHull_iff] at hU
          rcases hU with ⟨_, _, h⟩ | ⟨hw, _⟩
          · cases h
          · exact hw
        · cases hEq; exact hw'
      have hwV : w ∈ mkU V_B := by
        rcases hzL with (⟨_, _, h⟩ | hV) | ⟨w', hw', _, _, hEq⟩
        · cases h
        · rw [child_mem_descHull_iff] at hV
          rcases hV with ⟨_, _, h⟩ | ⟨hw, _⟩
          · cases h
          · exact hw
        · cases hEq; exact hw'
      exact disjoint_left.mp hdisjU hwU hwV
  refine Filter.disjoint_iff.mpr
    ⟨closure (mkU U_B),
      Filter.mem_lift' ((hopen_mkU hUBo).mem_nhds (subset_descHull _ _ ⟨b₁, hb₁, rfl⟩)),
      closure (mkU V_B),
      Filter.mem_lift' ((hopen_mkU hVBo).mem_nhds (subset_descHull _ _ ⟨b₂, hb₂, rfl⟩)), ?_⟩
  exact hdisjK_tree.mono
    (closure_minimal (subset_union_right.trans subset_union_left) (hclosed_mkK U_B))
    (closure_minimal (subset_union_right.trans subset_union_left) (hclosed_mkK V_B))

/-- `UltrafilterCorkscrewTree B` is Urysohn (`T25Space`) whenever `B` is Urysohn. -/
theorem t25Space [T25Space B] : T25Space (UltrafilterCorkscrewTree B) := by
  let : T1Space (UltrafilterCorkscrewTree B) := t1Space
  refine ⟨fun x y hxy ↦ ?_⟩
  have hsep_not_base {u v : UltrafilterCorkscrewTree B} (huv : u ≠ v)
      (hu_not_base : ∀ b : B, u ≠ .base b) :
      Disjoint ((𝓝 u).lift' closure) ((𝓝 v).lift' closure) := by
    obtain ⟨U₁, K₁, hU₁o, hK₁c, huU₁, hU₁K₁, hK₁disj, _⟩ :=
      exists_open_closed_sep_of_not_base isClosed_singleton
        (mem_singleton_iff.not.mpr huv) hu_not_base
    obtain ⟨U₂, K₂, hU₂o, hK₂c, huU₂, hU₂K₂, hK₂disj, _⟩ :=
      exists_open_closed_sep_of_not_base hU₁o.isClosed_compl (not_not.mpr huU₁) hu_not_base
    refine Filter.disjoint_iff.mpr ⟨closure U₂, Filter.mem_lift' (hU₂o.mem_nhds huU₂),
      closure K₁ᶜ, Filter.mem_lift' (hK₁c.isOpen_compl.mem_nhds
        (fun hvK ↦ disjoint_left.mp hK₁disj hvK rfl)), ?_⟩
    have hclU₂ : closure U₂ ⊆ U₁ :=
      (closure_minimal hU₂K₂ hK₂c).trans fun z hzK₂ ↦ by_contra fun hzU₁ ↦
        disjoint_left.mp hK₂disj hzK₂ hzU₁
    have hclV : closure K₁ᶜ ⊆ U₁ᶜ :=
      closure_minimal (compl_subset_compl.mpr hU₁K₁) hU₁o.isClosed_compl
    exact disjoint_compl_right.mono hclU₂ hclV
  by_cases hx : ∃ b₁ : B, x = .base b₁
  · by_cases hy : ∃ b₂ : B, y = .base b₂
    · obtain ⟨b₁, rfl⟩ := hx
      obtain ⟨b₂, rfl⟩ := hy
      exact t25_sep_base (fun h ↦ hxy (congrArg base h))
    · exact (hsep_not_base hxy.symm fun b hb ↦ hy ⟨b, hb⟩).symm
  · exact hsep_not_base hxy fun b hb ↦ hx ⟨b, hb⟩

/-! ### Countable metacompactness (when `B` is `T₁` and countably metacompact) -/

/-- Open descendant cone strictly below `w₀`, containing all children `.child w₀ p` and growing
downwards via `openTail 2`. -/
def openDesc (w₀ : UltrafilterCorkscrewTree B) : Set (UltrafilterCorkscrewTree B) :=
  descHull {z | ∃ p : HalfCorkscrew.Ord, z = .child w₀ p} (fun _ ↦ openTail 2)

omit [TopologicalSpace B] in
/-- Every element of `openDesc w₀` has depth `≥ w₀.depth + 1`. -/
theorem depth_ge_of_mem_openDesc {w₀ z : UltrafilterCorkscrewTree B} (hz : z ∈ openDesc w₀) :
    w₀.depth + 1 ≤ z.depth :=
  depth_ge_of_mem_descHull (by rintro _ ⟨_, rfl⟩; exact le_rfl) hz

/-- `openDesc w₀` is open in `UltrafilterCorkscrewTree B`. -/
theorem isOpen_openDesc (w₀ : UltrafilterCorkscrewTree B) : IsOpen (openDesc w₀) := by
  have hw₀ : w₀ ∉ openDesc w₀ := fun h ↦ by have := depth_ge_of_mem_openDesc h; omega
  have hno_apex (n : ℕ) : .apex n ∉ openDesc w₀ := fun h ↦ by
    have := depth_ge_of_mem_openDesc h; simp [depth] at this
  have hno_base (b : B) : .base b ∉ openDesc w₀ := fun h ↦ by
    have := depth_ge_of_mem_openDesc h; simp [depth] at this
  rw [isOpen_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : base ⁻¹' openDesc w₀ = ∅ := by ext b; simp [hno_base]
    rw [this]; exact isOpen_empty
  · by_cases hww₀ : w = w₀
    · subst hww₀
      have heq : copy w ⁻¹' openDesc w = ({HalfCorkscrew.neg} ∪ topPts univ)ᶜ := by
        ext z; rw [mem_copy_preimage]
        constructor
        · rintro (⟨_, h⟩ | ⟨n, _, h⟩ | ⟨p, rfl, _⟩)
          · exact (hw₀ h).elim
          · exact (hno_apex n h).elim
          · rintro (h | ⟨n, _, hn⟩)
            · exact p.property.1 h
            · exact p.property.2 n hn.symm
        · intro hz
          rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · exact (hz (Or.inl rfl)).elim
          · exact (hz (Or.inr ⟨n, trivial, rfl⟩)).elim
          · exact Or.inr (Or.inr ⟨p, rfl, subset_descHull _ _ ⟨p, rfl⟩⟩)
      rw [heq]; exact (isClosed_singleton.union (isClosed_topPts univ)).isOpen_compl
    · by_cases hw : w ∈ openDesc w₀
      · have heq : copy w ⁻¹' openDesc w₀ = openTail 2 := by
          ext z; rw [mem_copy_preimage]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨n, _, h⟩ | ⟨p, rfl, h⟩)
            · exact neg_mem_openTail 2
            · exact (hno_apex n h).elim
            · rw [openDesc, child_mem_descHull_iff] at h
              rcases h with ⟨_, hEq⟩ | ⟨_, hp⟩
              · cases hEq; exact (hww₀ rfl).elim
              · exact hp
          · intro hz
            rcases halfCorkscrew_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
            · exact Or.inl ⟨rfl, hw⟩
            · exact (topPt_notMem_tail le_rfl n (openTail_subset_tail 2 hz)).elim
            · exact Or.inr (Or.inr ⟨p, rfl, child_mem_descHull hw hz⟩)
        rw [heq]; exact isOpen_openTail 2
      · have heq : copy w ⁻¹' openDesc w₀ = ∅ := by
          ext z; rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
          rintro (⟨_, h⟩ | ⟨n, _, h⟩ | ⟨p, _, h⟩)
          · exact hw h
          · exact hno_apex n h
          · rw [openDesc, child_mem_descHull_iff] at h
            rcases h with ⟨_, hEq⟩ | ⟨h', _⟩
            · cases hEq; exact hww₀ rfl
            · exact hw h'
        rw [heq]; exact isOpen_empty

omit [TopologicalSpace B] in
/-- At depth `d + 1`, `openDesc w₀` (for `w₀.depth = d`) hits precisely the children of `w₀`. -/
theorem child_mem_openDesc_iff_of_depth {w₀ w : UltrafilterCorkscrewTree B}
    (hdepth : w.depth = w₀.depth) (p : HalfCorkscrew.Ord) :
    .child w p ∈ openDesc w₀ ↔ w = w₀ := by
  constructor
  · intro h
    rw [openDesc, child_mem_descHull_iff] at h
    rcases h with ⟨_, hEq⟩ | ⟨hw, _⟩
    · cases hEq; rfl
    · have := depth_ge_of_mem_openDesc hw; omega
  · rintro rfl
    exact subset_descHull _ _ ⟨p, rfl⟩

/-- A space covered by pairwise disjoint open countably metacompact subspaces is countably
metacompact. -/
private theorem countablyMetacompactSpace_of_open_disjoint_cover
    {Y : Type*} [TopologicalSpace Y] {ι : Type*} (S : ι → Set Y)
    (hSo : ∀ i, IsOpen (S i)) (hdisj : Pairwise fun i j ↦ Disjoint (S i) (S j))
    (hcov : ⋃ i, S i = univ) (hcm : ∀ i, CountablyMetacompactSpace (S i)) :
    CountablyMetacompactSpace Y := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  have hpiece (i : ι) :
      ∃ V : Set (Set (S i)), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
        (∀ x : S i, {v ∈ V | x ∈ v}.Finite) ∧
        (∀ v ∈ V, ∃ u ∈ U, v ⊆ ((↑) : S i → Y) ⁻¹' u) := by
    let _ := hcm i
    let Ui : Set (Set (S i)) := (fun u : Set Y ↦ ((↑) : S i → Y) ⁻¹' u) '' U
    have hUic : Ui.Countable := hUc.image _
    have hUio : ∀ v ∈ Ui, IsOpen v := by
      rintro _ ⟨u, huU, rfl⟩; exact (hUo u huU).preimage continuous_subtypeVal
    have hUicov : ⋃₀ Ui = univ := by
      ext x
      simp only [mem_sUnion, Ui, mem_image, mem_univ, iff_true]
      obtain ⟨u, huU, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ x.val)
      exact ⟨((↑) : S i → Y) ⁻¹' u, ⟨u, huU, rfl⟩, hxu⟩
    obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ :=
      CountablyMetacompactSpace.pointFinite_refinement Ui hUic hUio hUicov
    refine ⟨V, hVo, hVcov, fun x ↦ ?_, fun v hv ↦ ?_⟩
    · exact ((hVpf x).image Subtype.val).subset fun v ⟨hvV, hxv⟩ ↦ ⟨⟨v, hvV⟩, hxv, rfl⟩
    · obtain ⟨_, ⟨u, huU, rfl⟩, hsub⟩ := hVref v hv
      exact ⟨u, huU, hsub⟩
  choose V hVo hVcov hVpf hVref using hpiece
  let W : Set (Set Y) := ⋃ i, (fun v : Set (S i) ↦ ((↑) : S i → Y) '' v) '' V i
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨_, ⟨i, rfl⟩, v, hv, rfl⟩
    exact (hSo i).isOpenEmbedding_subtypeVal.isOpenMap v (hVo i v hv)
  · ext y
    simp only [mem_sUnion, mem_univ, iff_true]
    obtain ⟨i, hyi⟩ := mem_iUnion.mp (hcov ▸ mem_univ y)
    obtain ⟨v, hvV, hyv⟩ := mem_sUnion.mp (hVcov i ▸ mem_univ (⟨y, hyi⟩ : S i))
    exact ⟨((↑) : S i → Y) '' v, mem_iUnion.mpr ⟨i, ⟨v, hvV, rfl⟩⟩, ⟨⟨y, hyi⟩, hyv, rfl⟩⟩
  · intro y
    obtain ⟨i, hyi⟩ := mem_iUnion.mp (hcov ▸ mem_univ y)
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    refine ((hVpf i ⟨y, hyi⟩).image (fun v : Set (S i) ↦ ((↑) : S i → Y) '' v)).subset ?_
    rintro _ ⟨⟨w, hwW⟩, hyw, rfl⟩
    obtain ⟨j, v, hvV, rfl⟩ := mem_iUnion.mp hwW
    obtain ⟨⟨y', hy'j⟩, hy'v, rfl⟩ := hyw
    have hij : j = i := by
      by_contra hne
      exact disjoint_left.mp (hdisj hne) hy'j hyi
    subst hij
    exact ⟨v, ⟨hvV, hy'v⟩, rfl⟩
  · rintro _ ⟨_, ⟨i, rfl⟩, v, hv, rfl⟩
    obtain ⟨u, huU, hsub⟩ := hVref i v hv
    exact ⟨u, huU, image_subset_iff.mpr hsub⟩

/-- Closed wedge at `.apex n` of depth-`d` copies of `slice n none`. -/
def closedWedge (d n : ℕ) : Set (UltrafilterCorkscrewTree B) :=
  {.apex n} ∪ {z | ∃ w : UltrafilterCorkscrewTree B, w.depth = d ∧
    ∃ p : HalfCorkscrew.Ord, p.val ∈ slice n Option.none ∧ z = .child w p}

/-- `closedWedge d n` is closed in `UltrafilterCorkscrewTree B`. -/
theorem isClosed_closedWedge (d n : ℕ) : IsClosed (closedWedge (B := B) d n) := by
  rw [isClosed_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : (base (B := B)) ⁻¹' closedWedge d n = ∅ := by
      ext b
      simp only [mem_preimage, closedWedge, mem_union, mem_singleton_iff, mem_ofPred_eq,
        mem_empty_iff_false, iff_false, not_or]
      exact ⟨(fun h ↦ by cases h), fun ⟨_, _, _, _, h⟩ ↦ by cases h⟩
    rw [this]; exact isClosed_empty
  · by_cases hwd : w.depth = d
    · by_cases hw : w ∈ closedWedge d n
      · have heq : copy w ⁻¹' closedWedge d n = {HalfCorkscrew.neg} ∪ slice n Option.none := by
          ext z; rw [mem_copy_preimage, mem_union, mem_singleton_iff]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨m, rfl, hm⟩ | ⟨p, rfl, hp⟩)
            · exact Or.inl rfl
            · rcases hm with hm | ⟨_, _, _, _, h⟩
              · rw [apex_injective hm]; exact Or.inr (topPt_mem_slice n Option.none)
              · cases h
            · rcases hp with h | ⟨_, _, p', hp', hEq⟩
              · cases h
              · cases hEq; exact Or.inr hp'
          · rintro (rfl | hz)
            · exact Or.inl ⟨rfl, hw⟩
            · rcases halfCorkscrew_cases z with rfl | ⟨m, rfl⟩ | ⟨p, rfl⟩
              · exact (neg_notMem_slice n Option.none hz).elim
              · rw [(topPt_mem_slice_iff n m Option.none).mp hz]
                exact Or.inr (Or.inl ⟨n, rfl, Or.inl rfl⟩)
              · exact Or.inr (Or.inr ⟨p, rfl, Or.inr ⟨w, hwd, p, hz, rfl⟩⟩)
        rw [heq]; exact isClosed_singleton.union (isClopen_slice n Option.none).1
      · have heq : copy w ⁻¹' closedWedge d n = slice n Option.none := by
          ext z; rw [mem_copy_preimage]
          constructor
          · rintro (⟨_, h⟩ | ⟨m, rfl, hm⟩ | ⟨p, rfl, hp⟩)
            · exact (hw h).elim
            · rcases hm with hm | ⟨_, _, _, _, h⟩
              · rw [apex_injective hm]; exact topPt_mem_slice n Option.none
              · cases h
            · rcases hp with h | ⟨_, _, p', hp', hEq⟩
              · cases h
              · cases hEq; exact hp'
          · intro hz
            rcases halfCorkscrew_cases z with rfl | ⟨m, rfl⟩ | ⟨p, rfl⟩
            · exact (neg_notMem_slice n Option.none hz).elim
            · rw [(topPt_mem_slice_iff n m Option.none).mp hz]
              exact Or.inr (Or.inl ⟨n, rfl, Or.inl rfl⟩)
            · exact Or.inr (Or.inr ⟨p, rfl, Or.inr ⟨w, hwd, p, hz, rfl⟩⟩)
        rw [heq]; exact (isClopen_slice n Option.none).1
    · by_cases hw : w ∈ closedWedge d n
      · have heq : copy w ⁻¹' closedWedge d n = {HalfCorkscrew.neg, topPt n} := by
          ext z; rw [mem_copy_preimage]; simp only [mem_insert_iff, mem_singleton_iff]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨m, rfl, hm⟩ | ⟨p, rfl, hp⟩)
            · exact Or.inl rfl
            · rcases hm with hm | ⟨_, _, _, _, h⟩
              · exact Or.inr (congrArg topPt (apex_injective hm))
              · cases h
            · rcases hp with h | ⟨w', hw', _, _, hEq⟩
              · cases h
              · cases hEq; exact (hwd hw').elim
          · rintro (rfl | rfl)
            · exact Or.inl ⟨rfl, hw⟩
            · exact Or.inr (Or.inl ⟨n, rfl, Or.inl rfl⟩)
        rw [heq]; exact isClosed_singleton.union isClosed_singleton
      · have heq : copy w ⁻¹' closedWedge d n = {topPt n} := by
          ext z; rw [mem_copy_preimage, mem_singleton_iff]
          constructor
          · rintro (⟨_, h⟩ | ⟨m, rfl, hm⟩ | ⟨p, rfl, hp⟩)
            · exact (hw h).elim
            · rcases hm with hm | ⟨_, _, _, _, h⟩
              · exact congrArg topPt (apex_injective hm)
              · cases h
            · rcases hp with h | ⟨w', hw', _, _, hEq⟩
              · cases h
              · cases hEq; exact (hwd hw').elim
          · rintro rfl; exact Or.inr (Or.inl ⟨n, rfl, Or.inl rfl⟩)
        rw [heq]; exact isClosed_singleton

/-- `closedWedge d n` is countably metacompact (a one-point wedge of compact copies of
`OnePoint OmegaOne`). -/
theorem countablyMetacompactSpace_closedWedge (d n : ℕ) :
    CountablyMetacompactSpace (closedWedge (B := B) d n) := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hUne
  · exact ⟨∅, by simp, hU, fun _ ↦ Set.toFinite _, by simp⟩
  obtain ⟨u, rfl⟩ := hUc.exists_eq_range hUne
  have hu (i : ℕ) : IsOpen (u i) := hUo (u i) (mem_range_self i)
  let pt : closedWedge (B := B) d n := ⟨.apex n, Or.inl rfl⟩
  obtain ⟨i₀, hi₀⟩ : ∃ i, pt ∈ u i := by
    simpa only [sUnion_range, mem_iUnion] using (hU ▸ mem_univ pt : pt ∈ ⋃₀ range u)
  -- For each `w` with `w.depth = d`, the branch without `.apex n` is open in `closedWedge d n`.
  let branch (w : {w : UltrafilterCorkscrewTree B // w.depth = d}) :
      Set (closedWedge (B := B) d n) :=
    ((↑) : closedWedge (B := B) d n → UltrafilterCorkscrewTree B) ⁻¹' openDesc w.val
  have hbranch_open (w : {w : UltrafilterCorkscrewTree B // w.depth = d}) :
      IsOpen (branch w) := (isOpen_openDesc w.val).preimage continuous_subtypeVal
  have hbranch_mem (w : {w : UltrafilterCorkscrewTree B // w.depth = d})
      (z : closedWedge (B := B) d n) :
      z ∈ branch w ↔ ∃ p : HalfCorkscrew.Ord, p.val ∈ slice n Option.none ∧
        z.val = .child w.val p := by
    constructor
    · intro hz
      rcases z.property with h | ⟨w', hw', p, hp, hEq⟩
      · have hmem : (UltrafilterCorkscrewTree.apex n : UltrafilterCorkscrewTree B) ∈
            openDesc w.val := by
          change z.val ∈ openDesc w.val at hz
          rw [h] at hz
          exact hz
        have hdep := depth_ge_of_mem_openDesc hmem
        simp [depth] at hdep
      · have hww' : w' = w.val := (child_mem_openDesc_iff_of_depth (hw'.trans w.property.symm) p).mp
          (by simpa [branch, hEq] using hz)
        subst hww'
        exact ⟨p, hp, hEq⟩
    · rintro ⟨p, _, hEq⟩
      change z.val ∈ openDesc w.val
      rw [hEq]
      exact subset_descHull _ _ ⟨p, rfl⟩
  -- For each `w`, `branch w \ u i₀` is compact (closed subset of the compact image of
  -- `OnePoint OmegaOne`), hence covered by finitely many `u i` (`i ≤ N w`).
  have hfin_branch (w : {w : UltrafilterCorkscrewTree B // w.depth = d}) :
      ∃ N : ℕ, branch w \ u i₀ ⊆ ⋃ i ≤ N, u i := by
    let φ : OnePoint OmegaOne → closedWedge (B := B) d n := fun x ↦
      ⟨copy w.val (chart 0 (UltrafilterPlank.mkNat x n)), by
        cases hx : x using OnePoint.rec with
        | infty =>
          left; exact copy_topPt w.val n
        | coe a =>
          right
          have h1 : chart 0 (UltrafilterPlank.mkNat (a : OnePoint OmegaOne) n) ≠ .neg :=
            fun h ↦ by cases h
          have h2 (m : ℕ) :
              chart 0 (UltrafilterPlank.mkNat (a : OnePoint OmegaOne) n) ≠ topPt m := by
            intro h
            have := chart_injective 0 h
            exact OnePoint.coe_ne_infty a (congrArg (fun p : UltrafilterPlank ↦ p.val.1) this)
          let p : HalfCorkscrew.Ord := ⟨chart 0 (UltrafilterPlank.mkNat (a : OnePoint OmegaOne) n),
            h1, h2⟩
          refine ⟨w.val, w.property, p, ⟨UltrafilterPlank.mkNat (a : OnePoint OmegaOne) n,
            ⟨rfl, trivial⟩, rfl⟩, copy_ord w.val p⟩⟩
    have hφ : Continuous φ :=
      ((continuous_copy w.val).comp
        ((continuous_chart 0).comp (UltrafilterPlank.continuous_mkNat n))).subtype_mk _
    have hcomp : IsCompact (range φ \ u i₀) :=
      (isCompact_range hφ).diff (hu i₀)
    have hsub_range : branch w ⊆ range φ := by
      intro z hz
      obtain ⟨p, ⟨q, ⟨hq2, _⟩, hq⟩, hEq⟩ := (hbranch_mem w z).mp hz
      refine ⟨q.val.1, Subtype.ext ?_⟩
      change copy w.val (chart 0 (UltrafilterPlank.mkNat q.val.1 n)) = z.val
      have hqeq : UltrafilterPlank.mkNat q.val.1 n = q := Subtype.ext (Prod.ext rfl hq2.symm)
      rw [hqeq, hq, copy_ord, hEq]
    have hcov : range φ \ u i₀ ⊆ ⋃ i, u i := fun z _ ↦ by
      simpa only [sUnion_range] using (hU ▸ mem_univ z : z ∈ ⋃₀ range u)
    obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover u hu hcov
    refine ⟨t.sup id, fun z hz ↦ ?_⟩
    obtain ⟨i, hit, hzi⟩ := mem_iUnion₂.mp (ht ⟨hsub_range hz.1, hz.2⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.le_sup (f := id) hit, hzi⟩
  choose N hN using hfin_branch
  let v (i : ℕ) : Set (closedWedge (B := B) d n) :=
    if i = i₀ then u i₀ else u i ∩ ⋃ (w : {w : UltrafilterCorkscrewTree B // w.depth = d})
      (_ : i ≤ N w), branch w
  refine ⟨range v, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    by_cases hi : i = i₀
    · simp only [v, ite_eq_left hi]; exact hu i₀
    · simp only [v, ite_eq_right hi]
      exact (hu i).inter (isOpen_iUnion fun w ↦ isOpen_iUnion fun _ ↦ hbranch_open w)
  · ext z
    simp only [sUnion_range, mem_iUnion, mem_univ, iff_true]
    by_cases hz₀ : z ∈ u i₀
    · exact ⟨i₀, by simp [v, hz₀]⟩
    · rcases z.property with h | ⟨w, hwd, p, hp, hEq⟩
      · have : z = pt := Subtype.ext h
        exact (hz₀ (this ▸ hi₀)).elim
      · let w' : {w : UltrafilterCorkscrewTree B // w.depth = d} := ⟨w, hwd⟩
        have hzbr : z ∈ branch w' := (hbranch_mem w' z).mpr ⟨p, hp, hEq⟩
        obtain ⟨i, hiN, hzi⟩ := mem_iUnion₂.mp (hN w' ⟨hzbr, hz₀⟩)
        refine ⟨i, ?_⟩
        by_cases hi : i = i₀
        · subst hi; exact (hz₀ hzi).elim
        · simp only [v, ite_eq_right hi]
          exact ⟨hzi, mem_iUnion₂.mpr ⟨w', hiN, hzbr⟩⟩
  · intro z
    rcases z.property with h | ⟨w, hwd, p, hp, hEq⟩
    · apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
      apply (Set.finite_singleton (v i₀)).subset
      rintro _ ⟨⟨_, ⟨i, rfl⟩⟩, hzi, rfl⟩
      by_cases hi : i = i₀
      · subst hi; rfl
      · simp only [v, ite_eq_right hi] at hzi
        obtain ⟨w', _, hbr⟩ := mem_iUnion₂.mp hzi.2
        have hmem : (UltrafilterCorkscrewTree.apex n : UltrafilterCorkscrewTree B) ∈
            openDesc w'.val := by
          change z.val ∈ openDesc w'.val at hbr
          rw [h] at hbr
          exact hbr
        have hdep := depth_ge_of_mem_openDesc hmem
        simp [depth] at hdep
    · let w' : {w : UltrafilterCorkscrewTree B // w.depth = d} := ⟨w, hwd⟩
      apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
      apply (((Set.finite_Iic (N w')).union (Set.finite_singleton i₀)).image v).subset
      rintro _ ⟨⟨_, ⟨i, rfl⟩⟩, hzi, rfl⟩
      by_cases hi : i = i₀
      · exact ⟨i, Or.inr hi, rfl⟩
      · simp only [v, ite_eq_right hi] at hzi
        obtain ⟨w'', hiN, hbr⟩ := mem_iUnion₂.mp hzi.2
        have hweq : w'' = w' := by
          obtain ⟨q, _, hEq'⟩ := (hbranch_mem w'' z).mp hbr
          have h1 : UltrafilterCorkscrewTree.child w p = UltrafilterCorkscrewTree.child w''.val q :=
            hEq.symm.trans hEq'
          cases h1
          exact Subtype.ext rfl
        subst hweq
        exact ⟨i, Or.inl hiN, rfl⟩
  · rintro _ ⟨i, rfl⟩
    by_cases hi : i = i₀
    · exact ⟨u i₀, mem_range_self i₀, by simp [v, hi]⟩
    · exact ⟨u i, mem_range_self i, by simp [v, hi]⟩

/-- Closed column band at depth `d`, level `k + 1`, column `n`. -/
def closedColBand (d k n : ℕ) : Set (UltrafilterCorkscrewTree B) :=
  {z | ∃ w : UltrafilterCorkscrewTree B, w.depth = d ∧
    ∃ p : HalfCorkscrew.Ord, p.val ∈ colImage (k + 1) n ∧ z = .child w p}

/-- `closedColBand d k n` is closed in `UltrafilterCorkscrewTree B`. -/
theorem isClosed_closedColBand (d k n : ℕ) : IsClosed (closedColBand (B := B) d k n) := by
  rw [isClosed_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : (base (B := B)) ⁻¹' closedColBand d k n = ∅ := by
      ext b; simp only [mem_preimage, closedColBand, mem_ofPred_eq, mem_empty_iff_false, iff_false]
      rintro ⟨_, _, _, _, h⟩; cases h
    rw [this]; exact isClosed_empty
  · by_cases hwd : w.depth = d
    · have hw_not : w ∉ closedColBand d k n := by
        rintro ⟨w', hw', _, _, rfl⟩; simp [depth] at hwd; omega
      have heq : copy w ⁻¹' closedColBand d k n = colImage (k + 1) n := by
        ext z; rw [mem_copy_preimage]
        constructor
        · rintro (⟨_, h⟩ | ⟨_, _, ⟨_, _, _, _, h⟩⟩ | ⟨p, rfl, ⟨_, _, p', hp', hEq⟩⟩)
          · exact (hw_not h).elim
          · cases h
          · cases hEq; exact hp'
        · intro hz
          have hav := colImage_avoids (Nat.succ_pos k) n hz
          exact Or.inr (Or.inr ⟨⟨z, hav⟩, rfl, ⟨w, hwd, ⟨z, hav⟩, hz, rfl⟩⟩)
      rw [heq]; exact isClosed_colImage (Nat.succ_pos k) n
    · by_cases hw : w ∈ closedColBand d k n
      · have heq : copy w ⁻¹' closedColBand d k n = {HalfCorkscrew.neg} := by
          ext z; rw [mem_copy_preimage, mem_singleton_iff]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨_, _, ⟨_, _, _, _, h⟩⟩ | ⟨_, _, ⟨w', hw', _, _, hEq⟩⟩)
            · rfl
            · cases h
            · cases hEq; exact (hwd hw').elim
          · rintro rfl; exact Or.inl ⟨rfl, hw⟩
        rw [heq]; exact isClosed_singleton
      · have heq : copy w ⁻¹' closedColBand d k n = ∅ := by
          ext z; rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
          rintro (⟨_, h⟩ | ⟨_, _, ⟨_, _, _, _, h⟩⟩ | ⟨_, _, ⟨w', hw', _, _, hEq⟩⟩)
          · exact hw h
          · cases h
          · cases hEq; exact hwd hw'
        rw [heq]; exact isClosed_empty

/-- `closedColBand d k n` is countably metacompact (disjoint open union of compact copies of
`OnePoint OmegaOne`). -/
theorem countablyMetacompactSpace_closedColBand (d k n : ℕ) :
    CountablyMetacompactSpace (closedColBand (B := B) d k n) := by
  let S (w : {w : UltrafilterCorkscrewTree B // w.depth = d}) :
      Set (closedColBand (B := B) d k n) :=
    ((↑) : closedColBand (B := B) d k n → UltrafilterCorkscrewTree B) ⁻¹' openDesc w.val
  refine countablyMetacompactSpace_of_open_disjoint_cover S
    (fun w ↦ (isOpen_openDesc w.val).preimage continuous_subtypeVal) ?_ ?_ ?_
  · intro w₁ w₂ hne
    refine disjoint_left.mpr fun z hz₁ hz₂ ↦ ?_
    rcases z.property with ⟨w, hwd, p, _, hEq⟩
    have h1 := (child_mem_openDesc_iff_of_depth (hwd.trans w₁.property.symm) p).mp
      (by simpa [S, hEq] using hz₁)
    have h2 := (child_mem_openDesc_iff_of_depth (hwd.trans w₂.property.symm) p).mp
      (by simpa [S, hEq] using hz₂)
    exact hne (Subtype.ext (h1.symm.trans h2))
  · ext z
    simp only [mem_iUnion, mem_univ, iff_true]
    rcases z.property with ⟨w, hwd, p, _, hEq⟩
    exact ⟨⟨w, hwd⟩, by change z.val ∈ openDesc w; rw [hEq]; exact subset_descHull _ _ ⟨p, rfl⟩⟩
  · intro w
    -- `S w` is the continuous image of the compact space `OnePoint OmegaOne`.
    let φ : OnePoint OmegaOne → S w := fun x ↦
      ⟨⟨copy w.val (chart (k + 1) (UltrafilterPlank.mkNat x n)), by
        have hav := colImage_avoids (Nat.succ_pos k) n (mem_range_self x)
        let p : HalfCorkscrew.Ord := ⟨chart (k + 1) (UltrafilterPlank.mkNat x n), hav⟩
        exact ⟨w.val, w.property, p, mem_range_self x, copy_ord w.val p⟩⟩, by
        have hav := colImage_avoids (Nat.succ_pos k) n (mem_range_self x)
        let p : HalfCorkscrew.Ord := ⟨chart (k + 1) (UltrafilterPlank.mkNat x n), hav⟩
        change copy w.val p.val ∈ openDesc w.val
        rw [copy_ord]; exact subset_descHull _ _ ⟨p, rfl⟩⟩
    have hφ : Continuous φ :=
      (((continuous_copy w.val).comp ((continuous_chart (k + 1)).comp
        (UltrafilterPlank.continuous_mkNat n))).subtype_mk _).subtype_mk _
    have hsurj : Function.Surjective φ := by
      rintro ⟨⟨z, ⟨w', hw', p, ⟨x, hx⟩, rfl⟩⟩, hzS⟩
      have hww' : w' = w.val :=
        (child_mem_openDesc_iff_of_depth (hw'.trans w.property.symm) p).mp hzS
      subst hww'
      refine ⟨x, Subtype.ext (Subtype.ext ?_)⟩
      change copy w.val (chart (k + 1) (UltrafilterPlank.mkNat x n)) = .child w.val p
      dsimp only at hx
      rw [hx, copy_ord]
    let : CompactSpace (S w) := by
      rw [← isCompact_univ_iff, ← hsurj.range_eq]
      exact isCompact_range hφ
    exact inferInstance

/-- Closed top-edge band at depth `d`, level `k + 1`. -/
def closedTopBand (d k : ℕ) : Set (UltrafilterCorkscrewTree B) :=
  {z | ∃ w : UltrafilterCorkscrewTree B, w.depth = d ∧
    ∃ p : HalfCorkscrew.Ord, p.val ∈ topEdgeImage (k + 1) ∧ z = .child w p}

/-- `closedTopBand d k` is closed in `UltrafilterCorkscrewTree B`. -/
theorem isClosed_closedTopBand (d k : ℕ) : IsClosed (closedTopBand (B := B) d k) := by
  rw [isClosed_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : (base (B := B)) ⁻¹' closedTopBand d k = ∅ := by
      ext b; simp only [mem_preimage, closedTopBand, mem_ofPred_eq, mem_empty_iff_false, iff_false]
      rintro ⟨_, _, _, _, h⟩; cases h
    rw [this]; exact isClosed_empty
  · by_cases hwd : w.depth = d
    · have hw_not : w ∉ closedTopBand d k := by
        rintro ⟨w', hw', _, _, rfl⟩; simp [depth] at hwd; omega
      have heq : copy w ⁻¹' closedTopBand d k = topEdgeImage (k + 1) := by
        ext z; rw [mem_copy_preimage]
        constructor
        · rintro (⟨_, h⟩ | ⟨_, _, ⟨_, _, _, _, h⟩⟩ | ⟨p, rfl, ⟨_, _, p', hp', hEq⟩⟩)
          · exact (hw_not h).elim
          · cases h
          · cases hEq; exact hp'
        · intro hz
          have hav := topEdgeImage_avoids (k + 1) hz
          exact Or.inr (Or.inr ⟨⟨z, hav⟩, rfl, ⟨w, hwd, ⟨z, hav⟩, hz, rfl⟩⟩)
      rw [heq]; exact isClosed_topEdgeImage (k + 1)
    · by_cases hw : w ∈ closedTopBand d k
      · have heq : copy w ⁻¹' closedTopBand d k = {HalfCorkscrew.neg} := by
          ext z; rw [mem_copy_preimage, mem_singleton_iff]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨_, _, ⟨_, _, _, _, h⟩⟩ | ⟨_, _, ⟨w', hw', _, _, hEq⟩⟩)
            · rfl
            · cases h
            · cases hEq; exact (hwd hw').elim
          · rintro rfl; exact Or.inl ⟨rfl, hw⟩
        rw [heq]; exact isClosed_singleton
      · have heq : copy w ⁻¹' closedTopBand d k = ∅ := by
          ext z; rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
          rintro (⟨_, h⟩ | ⟨_, _, ⟨_, _, _, _, h⟩⟩ | ⟨_, _, ⟨w', hw', _, _, hEq⟩⟩)
          · exact hw h
          · cases h
          · cases hEq; exact hwd hw'
        rw [heq]; exact isClosed_empty

/-- `closedTopBand d k` is countably metacompact (disjoint open union of countably compact copies
of `OmegaOne`). -/
theorem countablyMetacompactSpace_closedTopBand (d k : ℕ) :
    CountablyMetacompactSpace (closedTopBand (B := B) d k) := by
  let S (w : {w : UltrafilterCorkscrewTree B // w.depth = d}) :
      Set (closedTopBand (B := B) d k) :=
    ((↑) : closedTopBand (B := B) d k → UltrafilterCorkscrewTree B) ⁻¹' openDesc w.val
  refine countablyMetacompactSpace_of_open_disjoint_cover S
    (fun w ↦ (isOpen_openDesc w.val).preimage continuous_subtypeVal) ?_ ?_ ?_
  · intro w₁ w₂ hne
    refine disjoint_left.mpr fun z hz₁ hz₂ ↦ ?_
    rcases z.property with ⟨w, hwd, p, _, hEq⟩
    have h1 := (child_mem_openDesc_iff_of_depth (hwd.trans w₁.property.symm) p).mp
      (by simpa [S, hEq] using hz₁)
    have h2 := (child_mem_openDesc_iff_of_depth (hwd.trans w₂.property.symm) p).mp
      (by simpa [S, hEq] using hz₂)
    exact hne (Subtype.ext (h1.symm.trans h2))
  · ext z
    simp only [mem_iUnion, mem_univ, iff_true]
    rcases z.property with ⟨w, hwd, p, _, hEq⟩
    exact ⟨⟨w, hwd⟩, by change z.val ∈ openDesc w; rw [hEq]; exact subset_descHull _ _ ⟨p, rfl⟩⟩
  · intro w
    let φ : OmegaOne → S w := fun a ↦
      ⟨⟨copy w.val (chart (k + 1) (UltrafilterPlank.mkCoe a UltrafilterNat.infty)), by
        have hav := topEdgeImage_avoids (k + 1) (mem_range_self a)
        let p : HalfCorkscrew.Ord :=
          ⟨chart (k + 1) (UltrafilterPlank.mkCoe a UltrafilterNat.infty), hav⟩
        exact ⟨w.val, w.property, p, mem_range_self a, copy_ord w.val p⟩⟩, by
        have hav := topEdgeImage_avoids (k + 1) (mem_range_self a)
        let p : HalfCorkscrew.Ord :=
          ⟨chart (k + 1) (UltrafilterPlank.mkCoe a UltrafilterNat.infty), hav⟩
        change copy w.val p.val ∈ openDesc w.val
        rw [copy_ord]; exact subset_descHull _ _ ⟨p, rfl⟩⟩
    have hφ : Continuous φ :=
      (((continuous_copy w.val).comp
        ((continuous_chart (k + 1)).comp
          (UltrafilterPlank.continuous_mkCoe_left UltrafilterNat.infty))).subtype_mk _).subtype_mk _
    have hsurj : Function.Surjective φ := by
      rintro ⟨⟨z, ⟨w', hw', p, ⟨a, ha⟩, rfl⟩⟩, hzS⟩
      have hww' : w' = w.val :=
        (child_mem_openDesc_iff_of_depth (hw'.trans w.property.symm) p).mp hzS
      subst hww'
      refine ⟨a, Subtype.ext (Subtype.ext ?_)⟩
      change copy w.val (chart (k + 1) (UltrafilterPlank.mkCoe a UltrafilterNat.infty)) =
        .child w.val p
      dsimp only at ha
      rw [ha, copy_ord]
    let : CountablyCompactSpace (S w) := by
      rw [← isCountablyCompact_univ_iff, ← hsurj.range_eq]
      simpa only [image_univ] using CountablyCompactSpace.isCountablyCompact_univ.image hφ
    exact inferInstance

/-- `UltrafilterCorkscrewTree B` is countably metacompact whenever `B` is countably metacompact. -/
theorem countablyMetacompactSpace [CountablyMetacompactSpace B] :
    CountablyMetacompactSpace (UltrafilterCorkscrewTree B) := by
  let pieces : Set (Set (UltrafilterCorkscrewTree B)) :=
    {range base} ∪ range (fun p : ℕ × ℕ ↦ closedWedge p.1 p.2) ∪
      range (fun p : ℕ × ℕ × ℕ ↦ closedColBand p.1 p.2.1 p.2.2) ∪
      range (fun p : ℕ × ℕ ↦ closedTopBand p.1 p.2)
  have hcount : pieces.Countable :=
    (((Set.countable_singleton _).union (countable_range _)).union
      (countable_range _)).union (countable_range _)
  have hne : pieces.Nonempty := ⟨range base, Or.inl (Or.inl (Or.inl rfl))⟩
  obtain ⟨C, hC⟩ := hcount.exists_eq_range hne
  have hCmem (i : ℕ) : C i ∈ pieces := hC ▸ mem_range_self i
  refine countablyMetacompactSpace_of_countable_closed_cover C ?_ ?_ ?_
  · intro i
    rcases hCmem i with ((h | ⟨⟨d, n⟩, h⟩) | ⟨⟨d, k, n⟩, h⟩) | ⟨⟨d, k⟩, h⟩
    · rw [mem_singleton_iff] at h; rw [h]; exact isClosedEmbedding_base.isClosed_range
    · exact h ▸ isClosed_closedWedge d n
    · exact h ▸ isClosed_closedColBand d k n
    · exact h ▸ isClosed_closedTopBand d k
  · ext z
    simp only [mem_iUnion, mem_univ, iff_true]
    have hz : z ∈ ⋃₀ pieces := by
      cases z with
      | base b =>
        exact mem_sUnion_of_mem (t := range base) ⟨b, rfl⟩ (Or.inl (Or.inl (Or.inl rfl)))
      | apex n =>
        exact mem_sUnion_of_mem (t := closedWedge 0 n) (Or.inl rfl)
          (Or.inl (Or.inl (Or.inr ⟨(0, n), rfl⟩)))
      | child w p =>
        rcases ord_mem_cover p with ⟨n, hn⟩ | ⟨k, hk, n, hkn⟩ | ⟨k, hk, hk'⟩
        · exact mem_sUnion_of_mem (t := closedWedge w.depth n) (Or.inr ⟨w, rfl, p, hn, rfl⟩)
            (Or.inl (Or.inl (Or.inr ⟨(w.depth, n), rfl⟩)))
        · obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
          exact mem_sUnion_of_mem (t := closedColBand w.depth k' n) ⟨w, rfl, p, hkn, rfl⟩
            (Or.inl (Or.inr ⟨(w.depth, k', n), rfl⟩))
        · obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
          exact mem_sUnion_of_mem (t := closedTopBand w.depth k') ⟨w, rfl, p, hk', rfl⟩
            (Or.inr ⟨(w.depth, k'), rfl⟩)
    rw [hC, sUnion_range] at hz
    exact mem_iUnion.mp hz
  · intro i
    rcases hCmem i with ((h | ⟨⟨d, n⟩, h⟩) | ⟨⟨d, k, n⟩, h⟩) | ⟨⟨d, k⟩, h⟩
    · rw [mem_singleton_iff] at h; rw [h]
      exact (Homeomorph.countablyMetacompactSpace_iff
        isClosedEmbedding_base.isEmbedding.toHomeomorph).mp inferInstance
    · exact h ▸ countablyMetacompactSpace_closedWedge d n
    · exact h ▸ countablyMetacompactSpace_closedColBand d k n
    · exact h ▸ countablyMetacompactSpace_closedTopBand d k

end Basic

end UltrafilterCorkscrewTree

end TopologyByExample

end

end _Consolidated_007
