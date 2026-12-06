/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.DiamondScatteredConstruction
public import TopologyByExample.Theorems.OnePointCompactification
public import TopologyByExample.Theorems.OnePointCompletelyNormal
public import TopologyByExample.Theorems.ScatteredMetricRefinement
public import TopologyByExample.Theorems.Separation

/-!
# Ostaszewski's space and its one-point compactification under diamond

Under Jensen's diamond principle (`OrdinalCombinatorics.Diamond`), we construct Ostaszewski's
locally compact, Hausdorff, zero-dimensional, first-countable, scattered, perfectly normal,
hereditarily separable, countably compact (hence sequentially compact), non-compact space
`OstaszewskiSpace h` on `OrdinalCombinatorics.OmegaOne`, together with its one-point
compactification `OstaszewskiCompact h := OnePoint (OstaszewskiSpace h)`.

The topology is obtained by instantiating the ordinal-layer scattered refinement
`CHScattered.SpaceOf` over the trivial one-point metric space `Unit` using the diamond guessing
sequence from `Conj3ScatteredNormalZD.Diamond.exists_diamondData`, and transporting it along a
bijection `OmegaOne ≃ Conj3ScatteredNormalZD.Point`.

All 28 properties of the Compact Hausdorff spaces study are settled for `OstaszewskiCompact h`:
it is an uncountable, compact, Hausdorff, scattered, zero-dimensional, completely normal,
hereditarily separable, countably tight, sequentially compact space of cardinality and weight at
most `𝔠` (with a nontrivial convergent sequence) that is neither sequential, radial,
Fréchet–Urysohn, first countable, perfectly normal, hereditarily paracompact, linearly orderable,
dyadic, Eberlein compact, Corson compact, connected, extremally disconnected, an F-space, nor
containing `βℕ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace Function OnePoint
open scoped Cardinal

namespace TopologyByExample.Ostaszewski

open OrdinalCombinatorics Conj3ScatteredNormalZD

/-- Bottom element on `OrdinalCombinatorics.OmegaOne` from its well-founded linear order. -/
local instance : OrderBot OrdinalCombinatorics.OmegaOne :=
  WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne
/-- Successor order on `OrdinalCombinatorics.OmegaOne` from its well-founded linear order. -/
local instance : SuccOrder OrdinalCombinatorics.OmegaOne :=
  SuccOrder.ofLinearWellFoundedLT OrdinalCombinatorics.OmegaOne

/-! ### Stage data over the one-point metric target -/

/-- The trivial stage data over `Unit` built from a diamond guessing sequence on `Point`. -/
def unitStageData (D : DiamondData) : CHScattered.StageData Unit where
  proj := fun _ ↦ ()
  guess := D.guess

/-- The raw Ostaszewski space on `Point` associated to `DiamondData`. -/
abbrev RawSpace (D : DiamondData) : Type := CHScattered.SpaceOf (unitStageData D)

/-- View a subset of `Point` as a subset of `RawSpace D`. -/
abbrev rawSet (D : DiamondData) (A : Set Point) : Set (RawSpace D) := A

/-- `RawSpace D` is first countable via its basic clopen neighbourhoods. -/
instance instFirstCountableTopologyRawSpace (D : DiamondData) :
    FirstCountableTopology (RawSpace D) where
  nhds_generated_countable p :=
    (CHScattered.nhds_hasBasis_nhdSet (unitStageData D) p).isCountablyGenerated

/-- `RawSpace D` is weakly locally compact since every basic neighbourhood is compact open. -/
instance instWeaklyLocallyCompactSpaceRawSpace (D : DiamondData) :
    WeaklyLocallyCompactSpace (RawSpace D) where
  exists_compact_mem_nhds p :=
    ⟨CHScattered.nhdSet (unitStageData D) p 0,
      CHScattered.isCompact_nhdSet (unitStageData D) p 0,
      (CHScattered.isOpen_nhdSet (unitStageData D) p 0).mem_nhds
        (CHScattered.mem_N (unitStageData D) p 0)⟩

/-! ### Closure helpers on `RawSpace D` -/

private theorem mem_closure_iff_nhdSet (D : DiamondData) {S : Set (RawSpace D)} {p : RawSpace D} :
    p ∈ closure S ↔ ∀ k : ℕ, (CHScattered.nhdSet (unitStageData D) p k ∩ S).Nonempty := by
  rw [mem_closure_iff_nhds_basis (CHScattered.nhds_hasBasis_nhdSet (unitStageData D) p)]
  simp only [true_imp_iff]
  exact forall_congr' fun k ↦
    ⟨fun ⟨y, hyS, hyN⟩ ↦ ⟨y, hyN, hyS⟩, fun ⟨y, hyN, hyS⟩ ↦ ⟨y, hyS, hyN⟩⟩

private theorem closureBelow_eq_closure_inter_below (D : DiamondData)
    (α : OrdinalCombinatorics.OmegaOne) (A : Set Point) :
    rawSet D (closureBelow (CHScattered.N (unitStageData D)) α A) =
      closure (rawSet D A) ∩ CHScattered.belowOf (unitStageData D) α := by
  ext w
  change (w ∈ below α ∧ ∀ k : ℕ, (CHScattered.N (unitStageData D) w k ∩ A).Nonempty) ↔
    w ∈ closure (rawSet D A) ∧ w ∈ CHScattered.belowOf (unitStageData D) α
  rw [mem_closure_iff_nhdSet]
  exact and_comm

private theorem mem_closure_of_hits_closureBelow (D : DiamondData)
    {α : OrdinalCombinatorics.OmegaOne} {A : Set Point}
    {p : Point}
    (h : ∀ k : ℕ, (CHScattered.N (unitStageData D) p k ∩
      closureBelow (CHScattered.N (unitStageData D)) α A).Nonempty) :
    (p : RawSpace D) ∈ closure (rawSet D A) := by
  let p' : RawSpace D := p
  change p' ∈ closure (rawSet D A)
  rw [mem_closure_iff_nhdSet]
  intro k
  obtain ⟨q, hqN, hqcl⟩ := h k
  obtain ⟨m, hm⟩ := CHScattered.open_like_N (unitStageData D) p k hqN
  obtain ⟨a, haN, haA⟩ := hqcl.2 m
  exact ⟨a, hm haN, haA⟩

/-! ### Countable closed sets are compact -/

/-- Every countable closed subset of `RawSpace D` is compact. -/
theorem isCompact_of_isClosed_of_countable (D : DiamondData) {E : Set (RawSpace D)}
    (hEcl : IsClosed E) (hEc : E.Countable) : IsCompact E := by
  by_contra hnc
  obtain ⟨β, hβ⟩ := exists_bound_below_of_countable (S := E) hEc
  obtain ⟨γ, hγg, hγgt⟩ := D.stationary E (isClub_Ioi β)
  change β < γ at hγgt
  have hγne : γ ≠ ⊥ := ne_of_gt (bot_le.trans_lt hγgt)
  have hE_sub_γ : (E : Set Point) ⊆ below γ := fun p hp ↦ (hβ hp).trans hγgt
  have hguess_eq : D.guess γ = E := hγg.trans (inter_eq_left.2 hE_sub_γ)
  have hcl_eq : closureBelow (CHScattered.N (unitStageData D)) γ ((unitStageData D).guess γ) = E :=
    by
    have h1 := closureBelow_eq_closure_inter_below D γ ((unitStageData D).guess γ)
    have h2 : rawSet D ((unitStageData D).guess γ) = E := hguess_eq
    rw [h2, hEcl.closure_eq] at h1
    exact h1.trans (inter_eq_left.2 hE_sub_γ)
  have hncNear : CHScattered.NonCompactNear (unitStageData D) (CHScattered.N (unitStageData D)) γ
      (closureBelow (CHScattered.N (unitStageData D)) γ ((unitStageData D).guess γ)) () := by
    rw [hcl_eq]
    intro s k _
    have hUcomp : IsCompact (⋃ w ∈ s, CHScattered.nhdSet (unitStageData D) w 0) :=
      (Finset.finite_toSet s).isCompact_biUnion fun w _ ↦
        CHScattered.isCompact_nhdSet (unitStageData D) w 0
    have hnotSub : ¬ E ⊆ ⋃ w ∈ s, CHScattered.nhdSet (unitStageData D) w 0 := fun hsub ↦
      hnc (hUcomp.of_isClosed_subset hEcl hsub)
    obtain ⟨a, haE, haNot⟩ := not_subset.1 hnotSub
    refine ⟨a, haE, haNot, ?_⟩
    simp only [unitStageData, dist_self]
    positivity
  let p : Point := ⟨γ, γ, 0, le_rfl⟩
  have hp_hits : ∀ k : ℕ, (CHScattered.N (unitStageData D) p k ∩
      closureBelow (CHScattered.N (unitStageData D)) γ ((unitStageData D).guess γ)).Nonempty :=
    fun k ↦ CHScattered.hits_closureBelow (unitStageData D) hγne le_rfl rfl hncNear k
  have hp_cl : (p : RawSpace D) ∈ closure E := by
    have h := mem_closure_of_hits_closureBelow D hp_hits
    have h2 : rawSet D ((unitStageData D).guess γ) = E := hguess_eq
    rwa [h2] at h
  rw [hEcl.closure_eq] at hp_cl
  exact lt_asymm hγgt (hβ hp_cl)

/-! ### Uncountable subsets have cocountable closures -/

private theorem persist_nonCompactNear (D : DiamondData) {γ : OrdinalCombinatorics.OmegaOne}
    (hγne : γ ≠ ⊥)
    (hbase : CHScattered.NonCompactNear (unitStageData D) (CHScattered.N (unitStageData D)) γ
      (closureBelow (CHScattered.N (unitStageData D)) γ ((unitStageData D).guess γ)) ()) :
    ∀ α : OrdinalCombinatorics.OmegaOne, γ ≤ α →
      CHScattered.NonCompactNear (unitStageData D) (CHScattered.N (unitStageData D)) α
        (closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ)) () ∧
      ∀ p : Point, p.level = α → (p : RawSpace D) ∈ closure (rawSet D ((unitStageData D).guess γ))
    := by
  intro α
  refine wellFounded_lt.induction (C := fun α ↦ γ ≤ α →
    CHScattered.NonCompactNear (unitStageData D) (CHScattered.N (unitStageData D)) α
      (closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ)) () ∧
    ∀ p : Point, p.level = α →
      (p : RawSpace D) ∈ closure (rawSet D ((unitStageData D).guess γ))) α fun α ih hγα ↦ ?_
  have hαne : α ≠ ⊥ := ne_of_gt (lt_of_lt_of_le (bot_lt_iff_ne_bot.2 hγne) hγα)
  have hnc_all : CHScattered.NonCompactNear (unitStageData D) (CHScattered.N (unitStageData D)) α
      (closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ)) () := by
    intro s k hs
    rcases eq_or_lt_of_le hγα with rfl | hγlt
    · exact hbase s k hs
    · by_cases hlim : IsSuccLimit α
      · obtain ⟨δ, hδγ, hδα, hδs⟩ : ∃ δ, γ ≤ δ ∧ δ < α ∧ ∀ w ∈ s, w.level < δ := by
          rcases s.eq_empty_or_nonempty with rfl | hsne
          · exact ⟨γ, le_rfl, hγlt, by simp⟩
          · let m := max γ (Order.succ (s.sup' hsne Point.level))
            have hmα : m < α :=
              max_lt hγlt (hlim.succ_lt ((Finset.sup'_lt_iff hsne).2 fun w hw ↦ hs w hw))
            exact ⟨m, le_max_left _ _, hmα, fun w hw ↦
              (Order.lt_succ_of_le (Finset.le_sup' Point.level hw)).trans_le (le_max_right _ _)⟩
        let a : Point := ⟨δ, δ, 0, le_rfl⟩
        have ha_cl : (a : RawSpace D) ∈ closure (rawSet D ((unitStageData D).guess γ)) :=
          (ih δ hδα hδγ).2 a rfl
        have ha_mem : a ∈
            closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ) := by
          have heq := closureBelow_eq_closure_inter_below D α ((unitStageData D).guess γ)
          change (a : RawSpace D) ∈
            rawSet D (closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ))
          rw [heq]
          exact ⟨ha_cl, hδα⟩
        have ha_not : a ∉ ⋃ w ∈ s, CHScattered.N (unitStageData D) w 0 := by
          intro hmem
          obtain ⟨w, hws, haw⟩ := mem_iUnion₂.1 hmem
          have hle : a.level ≤ w.level := by
            rcases CHScattered.sub_below_N (unitStageData D) w 0 haw with hlt | rfl
            · exact le_of_lt hlt
            · exact le_rfl
          exact not_lt.2 hle (hδs w hws)
        refine ⟨a, ha_mem, ha_not, ?_⟩
        simp only [unitStageData, dist_self]
        positivity
      · have hnotmin : ¬ IsMin α := fun hmin ↦ hαne (le_antisymm (hmin bot_le) bot_le)
        have hex : ∃ β, CovBy β α := by
          by_contra hall
          push Not at hall
          exact hlim ⟨hnotmin, fun β hβα ↦ hall β hβα⟩
        obtain ⟨β, hβα⟩ := hex
        have hβlt : β < α := hβα.lt
        have hγβ : γ ≤ β := by
          by_contra h
          exact hβα.2 (not_le.1 h) hγlt
        let n : ℕ := s.sup Point.copy + 1
        let a : Point := ⟨β, β, n, le_rfl⟩
        have ha_cl : (a : RawSpace D) ∈ closure (rawSet D ((unitStageData D).guess γ)) :=
          (ih β hβlt hγβ).2 a rfl
        have ha_mem : a ∈
            closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ) := by
          have heq := closureBelow_eq_closure_inter_below D α ((unitStageData D).guess γ)
          change (a : RawSpace D) ∈
            rawSet D (closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ))
          rw [heq]
          exact ⟨ha_cl, hβlt⟩
        have ha_not : a ∉ ⋃ w ∈ s, CHScattered.N (unitStageData D) w 0 := by
          intro hmem
          obtain ⟨w, hws, haw⟩ := mem_iUnion₂.1 hmem
          have hwβ : w.level ≤ β := hβα.le_of_lt (hs w hws)
          rcases CHScattered.sub_below_N (unitStageData D) w 0 haw with hlt | rfl
          · exact not_lt.2 hwβ hlt
          · have hle : a.copy ≤ s.sup Point.copy := Finset.le_sup (f := Point.copy) hws
            dsimp only [a, n] at hle
            omega
        refine ⟨a, ha_mem, ha_not, ?_⟩
        simp only [unitStageData, dist_self]
        positivity
  refine ⟨hnc_all, fun p hp ↦ ?_⟩
  exact mem_closure_of_hits_closureBelow D fun k ↦
    CHScattered.hits_closureBelow (unitStageData D) hαne hγα hp hnc_all k

/-- Every uncountable subset `A` of `RawSpace D` has an initial segment `A ∩ belowOf γ` whose
closure contains the entire tail `(belowOf γ)ᶜ`. -/
theorem exists_countable_dense_tail (D : DiamondData) {A : Set (RawSpace D)} (hA : ¬ A.Countable) :
    ∃ γ : OrdinalCombinatorics.OmegaOne, (CHScattered.belowOf (unitStageData D) γ)ᶜ ⊆
      closure (A ∩ CHScattered.belowOf (unitStageData D) γ) := by
  classical
  have hunb : ∀ δ : OrdinalCombinatorics.OmegaOne, ∃ a ∈ A, δ ≤ Point.level a := by
    intro δ
    by_contra h
    push Not at h
    exact hA ((countable_below δ).mono fun a ha ↦ h a ha)
  choose pick hpickA hpickLe using hunb
  let f : OrdinalCombinatorics.OmegaOne → OrdinalCombinatorics.OmegaOne :=
    fun δ ↦ Order.succ (Point.level (pick δ))
  have hcf : Order.cof OrdinalCombinatorics.OmegaOne ≠ ℵ₀ := cof_omegaOne_ne_aleph0
  let C1 : Set OrdinalCombinatorics.OmegaOne := {α | ∀ δ < α, f δ < α}
  have hC1 : IsClub C1 := IsClub.diag hcf fun δ ↦ isClub_Ioi (f δ)
  let C : Set OrdinalCombinatorics.OmegaOne := C1 ∩ {α | IsSuccLimit α}
  have hC : IsClub C := hC1.inter hcf isClub_limitStages
  obtain ⟨γ, hγg, hγC1, hγlim⟩ := D.stationary A hC
  have hγne : γ ≠ ⊥ := ne_of_gt hγlim.bot_lt
  have hbase : CHScattered.NonCompactNear (unitStageData D) (CHScattered.N (unitStageData D)) γ
      (closureBelow (CHScattered.N (unitStageData D)) γ ((unitStageData D).guess γ)) () := by
    intro s k hs
    obtain ⟨δ, hδγ, hδs⟩ : ∃ δ < γ, ∀ w ∈ s, w.level < δ := by
      rcases s.eq_empty_or_nonempty with rfl | hsne
      · exact ⟨⊥, hγlim.bot_lt, by simp⟩
      · let m := s.sup' hsne Point.level
        have hmγ : m < γ := (Finset.sup'_lt_iff hsne).2 fun w hw ↦ hs w hw
        exact ⟨Order.succ m, hγlim.succ_lt hmγ, fun w hw ↦
          Order.lt_succ_of_le (Finset.le_sup' Point.level hw)⟩
    let a : Point := pick δ
    have ha_lt_γ : a.level < γ := (Order.lt_succ a.level).trans (hγC1 δ hδγ)
    have ha_mem : a ∈
        closureBelow (CHScattered.N (unitStageData D)) γ ((unitStageData D).guess γ) := by
      refine ⟨ha_lt_γ, fun m ↦ ⟨a, CHScattered.mem_N (unitStageData D) a m, ?_⟩⟩
      change a ∈ D.guess γ
      rw [hγg]
      exact ⟨hpickA δ, ha_lt_γ⟩
    have ha_not : a ∉ ⋃ w ∈ s, CHScattered.N (unitStageData D) w 0 := by
      intro hmem
      obtain ⟨w, hws, haw⟩ := mem_iUnion₂.1 hmem
      have hle : a.level ≤ w.level := by
        rcases CHScattered.sub_below_N (unitStageData D) w 0 haw with hlt | rfl
        · exact le_of_lt hlt
        · exact le_rfl
      exact not_lt.2 (hpickLe δ) (lt_of_le_of_lt hle (hδs w hws))
    refine ⟨a, ha_mem, ha_not, ?_⟩
    simp only [unitStageData, dist_self]
    positivity
  have hpersist := persist_nonCompactNear D hγne hbase
  refine ⟨γ, fun p hp ↦ ?_⟩
  have hγp : γ ≤ Point.level p := not_lt.1 hp
  have hmem := (hpersist (Point.level p) hγp).2 p rfl
  have heq : rawSet D ((unitStageData D).guess γ) = A ∩ CHScattered.belowOf (unitStageData D) γ :=
    hγg
  rwa [heq] at hmem

/-- Every closed subset of `RawSpace D` is either countable or contains a cocountable tail
`(belowOf γ)ᶜ`. -/
theorem countable_or_tail_subset_of_isClosed (D : DiamondData) {F : Set (RawSpace D)}
    (hF : IsClosed F) :
    F.Countable ∨
      ∃ γ : OrdinalCombinatorics.OmegaOne, (CHScattered.belowOf (unitStageData D) γ)ᶜ ⊆ F := by
  by_cases hFc : F.Countable
  · exact Or.inl hFc
  · obtain ⟨γ, hγ⟩ := exists_countable_dense_tail D hFc
    refine Or.inr ⟨γ, hγ.trans ?_⟩
    exact (closure_mono inter_subset_left).trans (hF.closure_eq.subset)

/-! ### Hereditary separability, normality, perfect normality, and sequential compactness -/

/-- `RawSpace D` is hereditarily separable. -/
instance instHereditarilySeparableSpaceRawSpace (D : DiamondData) :
    HereditarilySeparableSpace (RawSpace D) := ⟨fun A ↦ by
  by_cases hAc : A.Countable
  · have : Countable A := hAc.to_subtype
    infer_instance
  · obtain ⟨γ, hγ⟩ := exists_countable_dense_tail D hAc
    let C : Set A := Subtype.val ⁻¹' (A ∩ CHScattered.belowOf (unitStageData D) γ)
    have hCc : C.Countable :=
      ((countable_below γ).mono inter_subset_right).preimage Subtype.val_injective
    refine ⟨⟨C, hCc, dense_iff_inter_open.2 fun U hUo ⟨a, haU⟩ ↦ ?_⟩⟩
    rw [isOpen_induced_iff] at hUo
    rcases hUo with ⟨V, hVo, rfl⟩
    change a.val ∈ V at haU
    by_cases haγ : a.val ∈ CHScattered.belowOf (unitStageData D) γ
    · exact ⟨a, haU, a.property, haγ⟩
    · have haCl : a.val ∈ closure (A ∩ CHScattered.belowOf (unitStageData D) γ) := hγ haγ
      obtain ⟨y, hyV, hyA, hyγ⟩ := mem_closure_iff.1 haCl V hVo haU
      exact ⟨⟨y, hyA⟩, hyV, hyA, hyγ⟩⟩

private theorem separatedNhds_of_countable_isClosed (D : DiamondData) {K L : Set (RawSpace D)}
    (hKc : IsClosed K) (hKcnt : K.Countable) (hLc : IsClosed L) (hKL : Disjoint K L) :
    SeparatedNhds K L := by
  have hKcomp : IsCompact K := isCompact_of_isClosed_of_countable D hKc hKcnt
  have hsep : ∀ x : K, ∃ k : ℕ, Disjoint (CHScattered.nhdSet (unitStageData D) x.val k) L := by
    intro x
    have hxL : x.val ∉ L := disjoint_left.1 hKL x.property
    obtain ⟨k, _, hk⟩ := (CHScattered.nhds_hasBasis_nhdSet (unitStageData D) x.val).mem_iff.1
      (hLc.isOpen_compl.mem_nhds hxL)
    exact ⟨k, disjoint_left.2 fun z hz hzL ↦ hk hz hzL⟩
  choose k hk using hsep
  obtain ⟨s, hs⟩ := hKcomp.elim_finite_subcover
    (fun x : K ↦ CHScattered.nhdSet (unitStageData D) x.val (k x))
    (fun x ↦ CHScattered.isOpen_nhdSet (unitStageData D) x.val (k x))
    (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, CHScattered.mem_N (unitStageData D) x (k ⟨x, hx⟩)⟩)
  let W : Set (RawSpace D) := ⋃ x ∈ s, CHScattered.nhdSet (unitStageData D) x.val (k x)
  have hWclop : IsClopen W :=
    s.finite_toSet.isClopen_biUnion fun x _ ↦
      CHScattered.isClopen_nhdSet (unitStageData D) x.val (k x)
  have hWL : Disjoint W L := disjoint_iUnion₂_left.2 fun x _ ↦ hk x
  exact ⟨W, Wᶜ, hWclop.isOpen, hWclop.isClosed.isOpen_compl, hs, hWL.subset_compl_left,
    disjoint_compl_right⟩

/-- `RawSpace D` is normal. -/
instance instNormalSpaceRawSpace (D : DiamondData) : NormalSpace (RawSpace D) where
  normal F₁ F₂ hF₁ hF₂ hdisj := by
    rcases countable_or_tail_subset_of_isClosed D hF₁ with h1 | ⟨γ₁, hγ₁⟩
    · exact separatedNhds_of_countable_isClosed D hF₁ h1 hF₂ hdisj
    · rcases countable_or_tail_subset_of_isClosed D hF₂ with h2 | ⟨γ₂, hγ₂⟩
      · exact (separatedNhds_of_countable_isClosed D hF₂ h2 hF₁ hdisj.symm).symm
      · exfalso
        let p : RawSpace D := (⟨max γ₁ γ₂, max γ₁ γ₂, 0, le_rfl⟩ : Point)
        have hp1 : p ∈ F₁ := hγ₁ (not_lt.2 (le_max_left γ₁ γ₂))
        have hp2 : p ∈ F₂ := hγ₂ (not_lt.2 (le_max_right γ₁ γ₂))
        exact disjoint_left.1 hdisj hp1 hp2

/-- `RawSpace D` is perfectly normal (hence completely normal). -/
instance instPerfectlyNormalSpaceRawSpace (D : DiamondData) :
    PerfectlyNormalSpace (RawSpace D) where
  closed_gdelta F hF := by
    rcases countable_or_tail_subset_of_isClosed D hF with hFc | ⟨γ, hγ⟩
    · obtain ⟨γ, hγ⟩ := exists_bound_below_of_countable (S := F) hFc
      have hFeq : F = CHScattered.belowOf (unitStageData D) γ ∩
          ⋂ x ∈ CHScattered.belowOf (unitStageData D) γ \ F, ({x} : Set (RawSpace D))ᶜ := by
        ext p
        simp only [mem_inter_iff, mem_iInter, mem_compl_iff, mem_singleton_iff]
        constructor
        · intro hpF
          exact ⟨hγ hpF, fun x ⟨_, hxF⟩ hpx ↦ hxF (hpx ▸ hpF)⟩
        · rintro ⟨hpγ, h2⟩
          by_contra hpF
          exact h2 p ⟨hpγ, hpF⟩ rfl
      rw [hFeq]
      exact (CHScattered.isOpen_belowOf (unitStageData D) γ).isGδ.inter
        (IsGδ.biInter_of_isOpen ((countable_below γ).mono sdiff_subset) fun _ _ ↦
          isClosed_singleton.isOpen_compl)
    · have hFc_cnt : Fᶜ.Countable := (countable_below γ).mono fun p hp ↦
        not_not.1 fun hnot ↦ hp (hγ hnot)
      have hFeq : F = ⋂ x ∈ Fᶜ, ({x} : Set (RawSpace D))ᶜ := by
        ext p
        simp only [mem_iInter, mem_compl_iff, mem_singleton_iff]
        exact ⟨fun hpF x hxF hpx ↦ hxF (hpx ▸ hpF), fun h ↦ not_not.1 fun hpF ↦ h p hpF rfl⟩
      rw [hFeq]
      exact IsGδ.biInter_of_isOpen hFc_cnt fun _ _ ↦ isClosed_singleton.isOpen_compl

/-- `RawSpace D` is sequentially compact. -/
instance instSeqCompactSpaceRawSpace (D : DiamondData) : SeqCompactSpace (RawSpace D) := by
  rw [seqCompactSpace_iff]
  intro u _
  by_cases hcl : ∃ x : RawSpace D, MapClusterPt x atTop u
  · obtain ⟨x, hx⟩ := hcl
    have hstep : ∀ (N k : ℕ), ∃ n ≥ N, u n ∈ CHScattered.nhdSet (unitStageData D) x k := by
      intro N k
      have hfreq : ∃ᶠ n in atTop, u n ∈ CHScattered.nhdSet (unitStageData D) x k :=
        mapClusterPt_iff_frequently.1 hx _
          ((CHScattered.isOpen_nhdSet (unitStageData D) x k).mem_nhds
            (CHScattered.mem_N (unitStageData D) x k))
      exact Filter.frequently_atTop.1 hfreq N
    let φ : ℕ → ℕ := Nat.rec (Classical.choose (hstep 0 0)) fun k prev ↦
      Classical.choose (hstep (prev + 1) (k + 1))
    have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦
      Nat.lt_of_succ_le (Classical.choose_spec (hstep (φ k + 1) (k + 1))).1
    have hφ_mem : ∀ k : ℕ, u (φ k) ∈ CHScattered.nhdSet (unitStageData D) x k := by
      intro k
      cases k with
      | zero => exact (Classical.choose_spec (hstep 0 0)).2
      | succ k => exact (Classical.choose_spec (hstep (φ k + 1) (k + 1))).2
    refine ⟨x, mem_univ x, φ, hφ_mono, ?_⟩
    rw [(CHScattered.nhds_hasBasis_nhdSet (unitStageData D) x).tendsto_right_iff]
    intro k _
    refine eventually_atTop.2 ⟨k, fun n hn ↦ ?_⟩
    exact CHScattered.anti_N (unitStageData D) x hn (hφ_mem n)
  · exfalso
    push Not at hcl
    have hrange_closed : IsClosed (range u) := by
      rw [← closure_subset_iff_isClosed]
      intro x hx
      by_contra hxnot
      apply hcl x
      rw [mapClusterPt_iff_frequently]
      intro U hU
      rw [Filter.frequently_atTop]
      intro N
      let F : Set (RawSpace D) := u '' {n : ℕ | n < N}
      have hFc : IsClosed F := ((finite_lt_nat N).image u).isClosed
      have hxF : x ∉ F := fun ⟨n, _, hne⟩ ↦ hxnot ⟨n, hne⟩
      have hV : U \ F ∈ 𝓝 x := inter_mem hU (hFc.isOpen_compl.mem_nhds hxF)
      obtain ⟨y, hyV, n, rfl⟩ := mem_closure_iff_nhds.1 hx (U \ F) hV
      refine ⟨n, ?_, hyV.1⟩
      by_contra hlt
      exact hyV.2 ⟨n, not_le.1 hlt, rfl⟩
    have hcomp : IsCompact (range u) :=
      isCompact_of_isClosed_of_countable D hrange_closed (countable_range u)
    obtain ⟨x, -, hx⟩ := hcomp.exists_clusterPt (f := Filter.map u atTop)
      (le_principal_iff.2 (Filter.mem_map.2 (Eventually.of_forall fun n ↦ mem_range_self n)))
    exact hcl x hx

/-- `RawSpace D` is not compact. -/
theorem not_compactSpace_rawSpace (D : DiamondData) : ¬ CompactSpace (RawSpace D) := by
  intro _
  have hcov : (univ : Set (RawSpace D)) ⊆
      ⋃ α : OrdinalCombinatorics.OmegaOne, CHScattered.belowOf (unitStageData D) α :=
    fun p _ ↦ mem_iUnion.2 ⟨Order.succ (Point.level p), Order.lt_succ (Point.level p)⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun α : OrdinalCombinatorics.OmegaOne ↦ CHScattered.belowOf (unitStageData D) α)
    (fun α ↦ CHScattered.isOpen_belowOf (unitStageData D) α) hcov
  have hcnt : (univ : Set (RawSpace D)).Countable :=
    (s.countable_toSet.biUnion fun α _ ↦ countable_below α).mono hs
  have hle : #Point ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hcnt)
  rw [cardinal_point] at hle
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle

/-! ### Ostaszewski's space on `OmegaOne` and its one-point compactification -/

/-- Fixed bijection identifying `OrdinalCombinatorics.OmegaOne` with `Point`. -/
def omegaOneEquivPoint : OrdinalCombinatorics.OmegaOne ≃ Point :=
  Classical.choice <| Cardinal.eq.1 <| by
    have hmkO : #OrdinalCombinatorics.OmegaOne = ℵ₁ := by
      simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
    exact hmkO.trans cardinal_point.symm

/-- Fixed `DiamondData` extracted from `Diamond`. -/
def chosenDiamondData (h : Diamond) : DiamondData :=
  Classical.choice (Diamond.exists_diamondData h)

/-- Ostaszewski's space on `OrdinalCombinatorics.OmegaOne : Type 0` constructed from `Diamond`. -/
def OstaszewskiSpace (_h : Diamond) : Type := OrdinalCombinatorics.OmegaOne

/-- The topology on `OstaszewskiSpace h`, transported from `RawSpace (chosenDiamondData h)`. -/
instance instTopologicalSpaceOstaszewskiSpace (h : Diamond) :
    TopologicalSpace (OstaszewskiSpace h) :=
  TopologicalSpace.induced omegaOneEquivPoint
    (CHScattered.instTopologicalSpaceSpaceOf (unitStageData (chosenDiamondData h)))

/-- The defining homeomorphism between `OstaszewskiSpace h` and `RawSpace (chosenDiamondData h)`. -/
def ostaszewskiHomeomorph (h : Diamond) :
    OstaszewskiSpace h ≃ₜ RawSpace (chosenDiamondData h) :=
  (show OstaszewskiSpace h ≃ RawSpace (chosenDiamondData h) from omegaOneEquivPoint)
    |>.toHomeomorphOfIsInducing ⟨rfl⟩

/-- The one-point compactification of Ostaszewski's space (`Type 0`). -/
abbrev OstaszewskiCompact (h : Diamond) : Type := OnePoint (OstaszewskiSpace h)

/-! ### Properties of `OstaszewskiSpace h` -/

/-- `OstaszewskiSpace h` is Hausdorff. -/
instance instT2SpaceOstaszewskiSpace (h : Diamond) : T2Space (OstaszewskiSpace h) :=
  (ostaszewskiHomeomorph h).isEmbedding.t2Space

/-- `OstaszewskiSpace h` is weakly locally compact. -/
instance instWeaklyLocallyCompactSpaceOstaszewskiSpace (h : Diamond) :
    WeaklyLocallyCompactSpace (OstaszewskiSpace h) :=
  have : LocallyCompactSpace (OstaszewskiSpace h) :=
    (ostaszewskiHomeomorph h).isOpenEmbedding.locallyCompactSpace
  inferInstance

/-- `OstaszewskiSpace h` is first countable. -/
instance instFirstCountableTopologyOstaszewskiSpace (h : Diamond) :
    FirstCountableTopology (OstaszewskiSpace h) :=
  (ostaszewskiHomeomorph h).isEmbedding.firstCountableTopology

/-- `OstaszewskiSpace h` is zero-dimensional. -/
instance instZeroDimensionalSpaceOstaszewskiSpace (h : Diamond) :
    ZeroDimensionalSpace (OstaszewskiSpace h) :=
  zeroDimensionalSpace_of_isInducing (ostaszewskiHomeomorph h).isInducing

/-- `OstaszewskiSpace h` is scattered. -/
instance instScatteredSpaceOstaszewskiSpace (h : Diamond) :
    ScatteredSpace (OstaszewskiSpace h) :=
  ScatteredSpace.of_injective (ostaszewskiHomeomorph h).injective
    (ostaszewskiHomeomorph h).continuous

/-- `OstaszewskiSpace h` is normal. -/
instance instNormalSpaceOstaszewskiSpace (h : Diamond) :
    NormalSpace (OstaszewskiSpace h) :=
  (Homeomorph.normalSpace_iff (ostaszewskiHomeomorph h)).2 inferInstance

/-- `OstaszewskiSpace h` is perfectly normal. -/
instance instPerfectlyNormalSpaceOstaszewskiSpace (h : Diamond) :
    PerfectlyNormalSpace (OstaszewskiSpace h) :=
  (Homeomorph.perfectlyNormalSpace_iff (ostaszewskiHomeomorph h)).2 inferInstance

/-- `OstaszewskiSpace h` is completely normal. -/
instance instCompletelyNormalSpaceOstaszewskiSpace (h : Diamond) :
    CompletelyNormalSpace (OstaszewskiSpace h) :=
  inferInstance

/-- `OstaszewskiSpace h` is hereditarily separable. -/
instance instHereditarilySeparableSpaceOstaszewskiSpace (h : Diamond) :
    HereditarilySeparableSpace (OstaszewskiSpace h) :=
  (Homeomorph.hereditarilySeparableSpace_iff (ostaszewskiHomeomorph h)).2 inferInstance

/-- `OstaszewskiSpace h` is sequentially compact. -/
instance instSeqCompactSpaceOstaszewskiSpace (h : Diamond) :
    SeqCompactSpace (OstaszewskiSpace h) :=
  (Homeomorph.seqCompactSpace_iff (ostaszewskiHomeomorph h)).2 inferInstance

/-- `OstaszewskiSpace h` is countably compact. -/
instance instCountablyCompactSpaceOstaszewskiSpace (h : Diamond) :
    CountablyCompactSpace (OstaszewskiSpace h) :=
  inferInstance

/-- `OstaszewskiSpace h` is not compact. -/
theorem not_compactSpace_ostaszewskiSpace (h : Diamond) : ¬ CompactSpace (OstaszewskiSpace h) :=
  fun _ ↦ not_compactSpace_rawSpace (chosenDiamondData h)
    ((Homeomorph.compactSpace_iff (ostaszewskiHomeomorph h)).1 inferInstance)

/-- `OstaszewskiSpace h` has cardinality `ℵ₁`. -/
theorem cardinal_ostaszewskiSpace (h : Diamond) : #(OstaszewskiSpace h) = ℵ₁ := by
  simpa only [OstaszewskiSpace, Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0

/-! ### All 28 Compact Hausdorff study properties of `OstaszewskiCompact h` -/

/-- `OstaszewskiCompact h` is compact (ambient). -/
theorem compactSpace_ostaszewskiCompact (h : Diamond) : CompactSpace (OstaszewskiCompact h) :=
  inferInstance

/-- `OstaszewskiCompact h` is Hausdorff (ambient). -/
theorem t2Space_ostaszewskiCompact (h : Diamond) : T2Space (OstaszewskiCompact h) :=
  t2Space_onePoint

/-- `OstaszewskiCompact h` is uncountable (property 2: `countable` = false). -/
theorem not_countable_ostaszewskiCompact (h : Diamond) : ¬ Countable (OstaszewskiCompact h) := by
  rw [countable_onePoint_iff]
  intro _
  have hle : #(OstaszewskiSpace h) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [cardinal_ostaszewskiSpace h] at hle
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle

/-- `OstaszewskiCompact h` is infinite (property 1: `finite` = false). -/
theorem not_finite_ostaszewskiCompact (h : Diamond) : ¬ Finite (OstaszewskiCompact h) :=
  fun _ ↦ not_countable_ostaszewskiCompact h inferInstance

/-- `OstaszewskiCompact h` has cardinality at most `𝔠` (property 3). -/
theorem cardinalityAtMostContinuum_ostaszewskiCompact (h : Diamond) :
    #(OstaszewskiCompact h) ≤ 𝔠 := by
  have hmk : #(OstaszewskiCompact h) = ℵ₁ := by
    change #(Option (OstaszewskiSpace h)) = ℵ₁
    rw [Cardinal.mk_option, cardinal_ostaszewskiSpace h,
      Cardinal.add_one_eq (Cardinal.aleph0_le_aleph 1)]
  rw [hmk]
  exact Cardinal.aleph_one_le_continuum

/-- `OstaszewskiCompact h` has weight at most `𝔠` (property 4). -/
theorem weightAtMostContinuum_ostaszewskiCompact (h : Diamond) :
    WeightAtMostContinuum (OstaszewskiCompact h) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum_ostaszewskiCompact h)

/-- `OstaszewskiCompact h` is scattered (property 20). -/
theorem scatteredSpace_ostaszewskiCompact (h : Diamond) :
    ScatteredSpace (OstaszewskiCompact h) :=
  inferInstance

/-- `OstaszewskiCompact h` is zero-dimensional (property 21). -/
theorem zeroDimensionalSpace_ostaszewskiCompact (h : Diamond) :
    ZeroDimensionalSpace (OstaszewskiCompact h) :=
  inferInstance

/-- `OstaszewskiCompact h` is completely normal (property 18). -/
theorem completelyNormalSpace_ostaszewskiCompact (h : Diamond) :
    CompletelyNormalSpace (OstaszewskiCompact h) :=
  completelyNormalSpace_onePoint

/-- `OstaszewskiCompact h` is hereditarily separable (property 19). -/
instance instHereditarilySeparableSpaceOstaszewskiCompact (h : Diamond) :
    HereditarilySeparableSpace (OstaszewskiCompact h) := ⟨fun T ↦ by
  let S : Set (OstaszewskiSpace h) := ((↑) : OstaszewskiSpace h → OstaszewskiCompact h) ⁻¹' T
  have : SeparableSpace S := HereditarilySeparableSpace.out S
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense S
  let imgD : Set (OstaszewskiCompact h) :=
    insert (∞ : OstaszewskiCompact h)
      (((↑) : OstaszewskiSpace h → OstaszewskiCompact h) '' (Subtype.val '' D))
  let D' : Set T := Subtype.val ⁻¹' imgD
  have hD'c : D'.Countable :=
    (((hDc.image Subtype.val).image _).insert _).preimage Subtype.val_injective
  refine ⟨⟨D', hD'c, dense_iff_inter_open.2 fun U hUo ⟨⟨z, hzT⟩, hzU⟩ ↦ ?_⟩⟩
  rw [isOpen_induced_iff] at hUo
  rcases hUo with ⟨V, hVo, rfl⟩
  change z ∈ V at hzU
  induction z using OnePoint.rec with
  | infty =>
    exact ⟨⟨∞, hzT⟩, hzU, mem_insert _ _⟩
  | coe x =>
    have hxS : x ∈ S := hzT
    have hxV : x ∈ ((↑) : OstaszewskiSpace h → OstaszewskiCompact h) ⁻¹' V := hzU
    have hUo' : IsOpen (Subtype.val ⁻¹' (((↑) : OstaszewskiSpace h → OstaszewskiCompact h) ⁻¹' V) :
        Set S) :=
      (hVo.preimage OnePoint.continuous_coe).preimage continuous_subtypeVal
    obtain ⟨d, hdV, hdD⟩ := hDd.inter_open_nonempty _ hUo' ⟨⟨x, hxS⟩, hxV⟩
    refine ⟨⟨(d.val : OstaszewskiCompact h), d.property⟩, hdV, ?_⟩
    exact Or.inr ⟨d.val, ⟨d, hdD, rfl⟩, rfl⟩⟩

/-- `OstaszewskiCompact h` is hereditarily separable (property 19, theorem form). -/
theorem hereditarilySeparableSpace_ostaszewskiCompact (h : Diamond) :
    HereditarilySeparableSpace (OstaszewskiCompact h) :=
  inferInstance

/-- `OstaszewskiCompact h` is separable (property 6). -/
theorem separableSpace_ostaszewskiCompact (h : Diamond) :
    SeparableSpace (OstaszewskiCompact h) :=
  CompactHausdorff.hereditarilySeparable_separable

/-- `OstaszewskiCompact h` satisfies the countable chain condition (property 7). -/
theorem ccc_ostaszewskiCompact (h : Diamond) :
    ∀ S : Set (Set (OstaszewskiCompact h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := separableSpace_ostaszewskiCompact h
  countableChainCondition_of_separableSpace

/-- `OstaszewskiCompact h` has countable tightness (property 11). -/
theorem countablyTightSpace_ostaszewskiCompact (h : Diamond) :
    CountablyTightSpace (OstaszewskiCompact h) :=
  CompactHausdorff.hereditarilySeparable_countablyTight

/-- `OstaszewskiCompact h` is sequentially compact (property 13). -/
theorem seqCompactSpace_ostaszewskiCompact (h : Diamond) :
    SeqCompactSpace (OstaszewskiCompact h) :=
  inferInstance

/-- `OstaszewskiCompact h` has a nontrivial convergent sequence (property 14). -/
theorem hasNontrivialConvergentSequence_ostaszewskiCompact (h : Diamond) :
    HasNontrivialConvergentSequence (OstaszewskiCompact h) :=
  CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence
    (not_finite_ostaszewskiCompact h)

/-- `OstaszewskiCompact h` is not sequential (property 10): `OstaszewskiSpace h` is sequentially
closed inside it (being sequentially compact) yet not closed (being non-compact). -/
theorem not_sequentialSpace_ostaszewskiCompact (h : Diamond) :
    ¬ SequentialSpace (OstaszewskiCompact h) := by
  intro _
  let S : Set (OstaszewskiCompact h) := range ((↑) : OstaszewskiSpace h → OstaszewskiCompact h)
  have hSseq : IsSeqClosed S := by
    intro u z hu huz
    choose v hv using hu
    obtain ⟨x, -, φ, hφ, hx⟩ :=
      SeqCompactSpace.isSeqCompact_univ (x := v) (fun _ ↦ mem_univ _)
    have h1 : Tendsto (u ∘ φ) atTop (𝓝 (x : OstaszewskiCompact h)) := by
      have hc := (OnePoint.continuous_coe.tendsto x).comp hx
      exact hc.congr fun n ↦ hv (φ n)
    have h2 : Tendsto (u ∘ φ) atTop (𝓝 z) := huz.comp hφ.tendsto_atTop
    have hzx : z = (x : OstaszewskiCompact h) := tendsto_nhds_unique h2 h1
    exact ⟨x, hzx.symm⟩
  have hSclosed : IsClosed S := hSseq.isClosed
  have hinf_open : IsOpen ({(∞ : OstaszewskiCompact h)} : Set (OstaszewskiCompact h)) := by
    have hEq : ({(∞ : OstaszewskiCompact h)} : Set (OstaszewskiCompact h)) = Sᶜ := by
      ext z
      induction z using OnePoint.rec with
      | infty =>
        simp only [mem_singleton_iff, mem_compl_iff, S, mem_range, true_iff]
        rintro ⟨x, hx⟩
        exact OnePoint.coe_ne_infty x hx
      | coe x =>
        simp only [mem_singleton_iff, mem_compl_iff, S, mem_range, OnePoint.coe_ne_infty,
          false_iff, not_not]
        exact ⟨x, rfl⟩
    rw [hEq]
    exact hSclosed.isOpen_compl
  have hcomp : IsCompact (univ : Set (OstaszewskiSpace h)) := by
    have h1 := (OnePoint.isOpen_iff_of_mem (mem_singleton (∞ : OstaszewskiCompact h))).1 hinf_open
    have hpre : (((↑) : OstaszewskiSpace h → OstaszewskiCompact h) ⁻¹' {∞})ᶜ = univ := by
      ext x
      simp
    simpa only [hpre] using h1.2
  exact not_compactSpace_ostaszewskiSpace h (isCompact_univ_iff.1 hcomp)

/-- `OstaszewskiCompact h` is not Fréchet–Urysohn (property 9). -/
theorem not_frechetUrysohnSpace_ostaszewskiCompact (h : Diamond) :
    ¬ FrechetUrysohnSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_sequentialSpace_ostaszewskiCompact h inferInstance

/-- `OstaszewskiCompact h` is not first countable (property 8). -/
theorem not_firstCountableTopology_ostaszewskiCompact (h : Diamond) :
    ¬ FirstCountableTopology (OstaszewskiCompact h) :=
  fun _ ↦ not_countable_ostaszewskiCompact h
    CompactHausdorff.compact_t2_scattered_firstCountable_countable

/-- `OstaszewskiCompact h` is not metrizable (property 5). -/
theorem not_metrizableSpace_ostaszewskiCompact (h : Diamond) :
    ¬ MetrizableSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_firstCountableTopology_ostaszewskiCompact h inferInstance

/-- `OstaszewskiCompact h` is not radial (property 12). -/
theorem not_radialSpace_ostaszewskiCompact (h : Diamond) :
    ¬ RadialSpace (OstaszewskiCompact h) := by
  intro _
  have := countablyTightSpace_ostaszewskiCompact h
  exact not_frechetUrysohnSpace_ostaszewskiCompact h
    CompactHausdorff.radial_countablyTight_frechetUrysohn

/-- `OstaszewskiCompact h` does not contain a copy of `βℕ` (property 15). -/
theorem not_containsBetaNat_ostaszewskiCompact (h : Diamond) :
    ¬ ContainsBetaNat (OstaszewskiCompact h) :=
  fun _ ↦ CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
    (cardinalityAtMostContinuum_ostaszewskiCompact h)

/-- `OstaszewskiCompact h` is not perfectly normal (property 16). -/
theorem not_perfectlyNormalSpace_ostaszewskiCompact (h : Diamond) :
    ¬ PerfectlyNormalSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_firstCountableTopology_ostaszewskiCompact h
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- `OstaszewskiCompact h` is not hereditarily paracompact (property 17). -/
theorem not_hereditarilyParacompactSpace_ostaszewskiCompact (h : Diamond) :
    ¬ HereditarilyParacompactSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_perfectlyNormalSpace_ostaszewskiCompact h
    (CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal
      (ccc_ostaszewskiCompact h))

/-- `OstaszewskiCompact h` is not an F-space (property 23). -/
theorem not_fSpace_ostaszewskiCompact (h : Diamond) :
    ¬ FSpace (OstaszewskiCompact h) :=
  fun _ ↦ CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence
    (hasNontrivialConvergentSequence_ostaszewskiCompact h)

/-- `OstaszewskiCompact h` is not extremally disconnected (property 22). -/
theorem not_extremallyDisconnected_ostaszewskiCompact (h : Diamond) :
    ¬ ExtremallyDisconnected (OstaszewskiCompact h) :=
  fun _ ↦ not_fSpace_ostaszewskiCompact h CompactHausdorff.extremallyDisconnected_fSpace

/-- `OstaszewskiCompact h` is not linearly orderable (property 24). -/
theorem not_linearlyOrderable_ostaszewskiCompact (h : Diamond) :
    ¬ ∃ o : LinearOrder (OstaszewskiCompact h),
      @OrderTopology (OstaszewskiCompact h) _ o.toPreorder :=
  fun ho ↦ not_radialSpace_ostaszewskiCompact h (CompactHausdorff.linearlyOrderable_radial ho)

/-- `OstaszewskiCompact h` is not dyadic (property 25). -/
theorem not_dyadicSpace_ostaszewskiCompact (h : Diamond) :
    ¬ DyadicSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_countable_ostaszewskiCompact h CompactHausdorff.dyadic_scattered_countable

/-- `OstaszewskiCompact h` is not Corson compact (property 27). -/
theorem not_corsonCompactSpace_ostaszewskiCompact (h : Diamond) :
    ¬ CorsonCompactSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_frechetUrysohnSpace_ostaszewskiCompact h
    CompactHausdorff.corsonCompact_frechetUrysohn

/-- `OstaszewskiCompact h` is not Eberlein compact (property 26). -/
theorem not_eberleinCompactSpace_ostaszewskiCompact (h : Diamond) :
    ¬ EberleinCompactSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_corsonCompactSpace_ostaszewskiCompact h
    CompactHausdorff.eberleinCompact_corsonCompact

/-- `OstaszewskiCompact h` is not connected (property 28). -/
theorem not_preconnectedSpace_ostaszewskiCompact (h : Diamond) :
    ¬ PreconnectedSpace (OstaszewskiCompact h) := by
  intro _
  let D := chosenDiamondData h
  let p : RawSpace D := (⟨⊥, ⊥, 0, le_rfl⟩ : Point)
  let K : Set (OstaszewskiSpace h) :=
    (ostaszewskiHomeomorph h) ⁻¹' CHScattered.nhdSet (unitStageData D) p 0
  have hKc : IsCompact K :=
    (ostaszewskiHomeomorph h).isClosedEmbedding.isCompact_preimage
      (CHScattered.isCompact_nhdSet (unitStageData D) p 0)
  have hKclop : IsClopen K :=
    (CHScattered.isClopen_nhdSet (unitStageData D) p 0).preimage
      (ostaszewskiHomeomorph h).continuous
  have hKempty : K = ∅ := preconnectedSpace_onePoint_iff.1 inferInstance K hKclop hKc
  have hmem : (ostaszewskiHomeomorph h).symm p ∈ K := by
    change (ostaszewskiHomeomorph h) ((ostaszewskiHomeomorph h).symm p) ∈
      CHScattered.nhdSet (unitStageData D) p 0
    rw [(ostaszewskiHomeomorph h).apply_symm_apply]
    exact CHScattered.mem_N (unitStageData D) p 0
  rw [hKempty] at hmem
  exact hmem

/-- `OstaszewskiCompact h` is nontrivial (distinct points `∞` and a base point). -/
instance instNontrivialOstaszewskiCompact (h : Diamond) :
    Nontrivial (OstaszewskiCompact h) :=
  ⟨⟨(∞ : OstaszewskiCompact h),
    ((ostaszewskiHomeomorph h).symm ⟨⊥, ⊥, 0, le_rfl⟩ : OstaszewskiSpace h),
    OnePoint.infty_ne_coe _⟩⟩

end TopologyByExample.Ostaszewski
