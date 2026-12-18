/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.StudyCertificates.SmallTightProfiles
import all TopologyByExample.StudyCertificates.SmallTightProfiles
import all TopologyByExample.StudyCertificates.CompactExtraProfiles
import all TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
import TopologyByExample.Spaces.ConcentricCircles
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import TopologyByExample.Theorems.TinyBundle019
import TopologyByExample.Theorems.Consolidated.Sweep29
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer006
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer011
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer013
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer014
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer015
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer029
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer034
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer035
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer038
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer040
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer060
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer061
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer062
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer064
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer065
import TopologyByExample.Spaces.DoubleArrow
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers

/-!
# Small zero-dimensional Efimov spaces

A finite-to-one pullback varies hereditary separability without introducing sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Function Filter Cardinal
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.SmallEfimov

open CompactHausdorff Slices.CompactHausdorff CompactExtraProfiles

-- These premises belong to the calling study. A global instance would assert them unconditionally.
set_option linter.concreteInstances false
variable [StudyInputs]

private abbrev Base := (unitInterval × unitInterval) × (ℕ → Bool)

private def q (d : D) : Base := ((DoubleArrow.proj d.1.1, DoubleArrow.proj d.1.2), d.2)

omit [StudyInputs] in
private theorem cq : Continuous q :=
  ((DoubleArrow.continuous_proj.comp continuous_fst.fst).prodMk
    (DoubleArrow.continuous_proj.comp continuous_fst.snd)).prodMk continuous_snd

omit [StudyInputs] in
private theorem fq (b : Base) : (q ⁻¹' {b}).Finite := by
  refine (((DoubleArrow.finite_proj_preimage_singleton b.1.1).prod
    (DoubleArrow.finite_proj_preimage_singleton b.1.2)).prod (finite_singleton b.2)).subset ?_
  intro d hd
  rw [show b = q d from (mem_singleton_iff.mp hd).symm]
  exact ⟨⟨rfl, rfl⟩, rfl⟩

omit [StudyInputs] in
private theorem nh : ¬ CompletelyNormalSpace D := not_completelyNormalSpace_prod
  FrontierRemainder.square_not_perfect Sweep29E1.tendsto_indicator_singleton
    Sweep29E1.indicator_singleton_ne

private theorem dprops : CardinalityAtMostContinuum D ∧ CountablyTightSpace D := by
  let r := Witnesses.studyRow D
  have hi : Witnesses.studyRow D = r := rfl
  have laws := compatible D
  have h := product_unique r laws ((coord hi 5).mp (inferInstance : SeparableSpace D))
    ((coord hi 7).mp (inferInstance : FirstCountableTopology D))
    (Bool.eq_false_iff.mpr (mt (coord hi 17).mpr nh))
    (Bool.eq_false_iff.mpr (mt (coord hi 18).mpr not_hs))
    ((coord hi 20).mp (inferInstance : ZeroDimensionalSpace D))
  replace hi := hi.trans h
  exact ⟨(coord hi 2).mpr rfl, (coord hi 10).mpr rfl⟩

omit [StudyInputs] in
private theorem hs_image {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    [h : HereditarilySeparableSpace A] {f : A → B} (hf : Continuous f) (hs : Surjective f) :
    HereditarilySeparableSpace B := by
  constructor
  intro S
  have := h.out (f ⁻¹' S)
  let g : (f ⁻¹' S) → S := fun x ↦ ⟨f x, x.property⟩
  have hg : Surjective g := by
    rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hs y
    exact ⟨⟨x, hy⟩, rfl⟩
  exact hg.denseRange.separableSpace ((hf.comp continuous_subtypeVal).subtype_mk _)

omit [StudyInputs] in
private theorem no_seq {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T1Space X]
    {f : Y → X} (hc : Continuous f) (hf : ∀ x, (f ⁻¹' {x}).Finite)
    (hn : ¬ HasNontrivialConvergentSequence X) : ¬ HasNontrivialConvergentSequence Y := by
  have : SequentiallyDiscreteSpace X :=
    not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hn
  rintro ⟨s, y, hi, ht⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (f ∘ s) (f y) ((hc.tendsto y).comp ht))
  exact infinite_range_of_injective (hi.comp (add_right_injective N)) <|
    (hf (f y)).subset (by rintro _ ⟨n, rfl⟩; exact hN _ (Nat.le_add_right _ _))

private theorem build {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X] [CountablyTightSpace X] (hc : CardinalityAtMostContinuum X)
    (hn : ¬ HasNontrivialConvergentSequence X) {f : X → Base} (hf : Continuous f)
    (hs : Surjective f) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ T2Space Y ∧
      CardinalityAtMostContinuum Y ∧ CountablyTightSpace Y ∧ ZeroDimensionalSpace Y ∧
      ¬ HasNontrivialConvergentSequence Y ∧ SeparableSpace Y ∧ ¬ HereditarilySeparableSpace Y ∧
      ¬ CompletelyNormalSpace Y := by
  obtain ⟨d, hd⟩ := exists_dense_seq D
  choose x hx using fun n ↦ hs (q (d n))
  let s := range (fun n ↦ (x n, d n))
  let Y := ↥(closure s)
  let g : Y → D := fun p ↦ p.val.2
  have hg : Continuous g := continuous_subtypeVal.snd
  have : CompactSpace Y := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have hgs : Surjective g := by
    apply range_eq_univ.mp
    apply eq_univ_of_univ_subset
    rw [← hd.closure_eq]
    apply closure_minimal _ (isCompact_range hg |>.isClosed)
    rintro _ ⟨n, rfl⟩
    exact ⟨⟨(x n, d n), subset_closure (mem_range_self n)⟩, rfl⟩
  have he : closure s ⊆ {p : X × D | f p.1 = q p.2} := by
    apply closure_minimal _ (isClosed_eq (hf.comp continuous_fst) (cq.comp continuous_snd))
    rintro _ ⟨n, rfl⟩
    exact hx n
  have : CountablyTightSpace D := dprops.2
  have : CountablyTightSpace (X × D) := product_countablyTight_of_compact_t2
  have hs' : s.Countable := countable_range _
  have : Countable s := hs'.to_subtype
  refine ⟨Y, _, inferInstance, inferInstance,
    (mk_subtype_le _).trans (cardinalityAtMostContinuum_prod hc dprops.1),
    countablyTightSpace_of_emb IsEmbedding.subtypeVal, inferInstance,
    no_seq (show Continuous (fun z : Y ↦ z.val.1) from continuous_subtypeVal.fst) ?_ hn,
    ((denseRange_inclusion_iff subset_closure).mpr subset_rfl).separableSpace
      (continuous_inclusion subset_closure), fun _ ↦ not_hs (hs_image hg hgs),
    fun _ ↦ nh (completelyNormal_of_continuous_surjective_compact_t2 hg hgs)⟩
  intro a
  apply (((finite_singleton a).prod (fq (f a))).preimage Subtype.val_injective.injOn).subset
  intro y hy
  have h : y.val.1 = a := hy
  exact ⟨h, (show f y.val.1 = q y.val.2 from he y.property).symm.trans (congrArg f h)⟩

open Witnesses

/-- Compact study coordinates, least significant first. -/
abbrev profile := SmallTightProfiles.bits

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
-- Propagate the distinguishing properties and check the encoding of the free flags.
omit [StudyInputs] in
private theorem word (r : Fin 28 → Bool) (hr : Compatible r)
    (h2 : r 2 = true) (h10 : r 10 = true) (h13 : r 13 = false) (h17 : r 17 = false)
      (h18 : r 18 = false) (h20 : r 20 = true) :
    r = profile (if r 5 then 1049708 else if r 6 then 1049676 else 1049612) := by
  obtain ⟨a, laws⟩ := hr
  have admissible : r 5 = true → r 6 = true := by grind only
  have facts : r 0 = false ∧ r 1 = false ∧ r 2 = true ∧ r 3 = true ∧ r 4 = false ∧ r 7 = false ∧
      r 8 = false ∧ r 9 = false ∧ r 10 = true ∧ r 11 = false ∧ r 12 = false ∧
      r 13 = false ∧ r 14 = false ∧ r 15 = false ∧ r 16 = false ∧ r 17 = false ∧
      r 18 = false ∧ r 19 = false ∧ r 20 = true ∧ r 21 = false ∧ r 22 = false ∧
      r 23 = false ∧ r 24 = false ∧ r 25 = false ∧ r 26 = false ∧ r 27 = false := by
    grind only
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17,
      h18, h19, h20, h21, h22, h23, h24, h25⟩ := facts
  apply Slices.CompactHausdorff.ext
  simp only [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17,
      h18, h19, h20, h21, h22, h23, h24, h25]
  generalize r 5 = b5, r 6 = b6 at admissible ⊢
  revert admissible
  revert b5 b6
  decide +kernel

private theorem realise {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X] [CountablyTightSpace X] (hc : CardinalityAtMostContinuum X)
    (hn : ¬ HasNontrivialConvergentSequence X) (hh : ¬ HereditarilySeparableSpace X)
    (ht : ¬ CompletelyNormalSpace X) {s c : Bool} (hs : SeparableSpace X ↔ s = true)
    (hcc : studyProperty X 6 ↔ c = true) :
    profile (if s then 1049708 else if c then 1049676 else 1049612) ∈ realisedRows := by
  let r := Witnesses.studyRow X
  have hi : Witnesses.studyRow X = r := rfl
  have laws := compatible X
  have h := word r laws ((coord hi 2).mp hc)
    ((coord hi 10).mp (inferInstance : CountablyTightSpace X))
    (Bool.eq_false_iff.mpr (mt (coord hi 13).mpr hn))
    (Bool.eq_false_iff.mpr (mt (coord hi 17).mpr ht))
    (Bool.eq_false_iff.mpr (mt (coord hi 18).mpr hh))
    ((coord hi 20).mp (inferInstance : ZeroDimensionalSpace X))
  rw [Bool.eq_iff_iff.mpr ((coord hi 5).symm.trans hs),
    Bool.eq_iff_iff.mpr ((coord hi 6).symm.trans hcc)] at h
  refine ⟨X, _, ⟨inferInstance, inferInstance⟩, hi.trans ?_⟩
  exact h

/-- The separable non-hereditarily separable and non-ccc profiles from one Cantor image. -/
theorem two {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X] [CountablyTightSpace X] (hc : CardinalityAtMostContinuum X)
    (hn : ¬ HasNontrivialConvergentSequence X) {f : X → ℕ → Bool} (hf : Continuous f)
    (hs : Surjective f) :
    profile 1049708 ∈ realisedRows ∧ profile 1049612 ∈ realisedRows := by
  let := metrizableSpaceMetric Base
  obtain ⟨u, hu, hsu⟩ := exists_nat_bool_continuous_surjective_of_compact Base
  obtain ⟨Y, t, _, _, hy, _, _, hn', hsep, hh, ht⟩ :=
    build hc hn (hu.comp hf) (hsu.comp hs)
  refine ⟨realise (s := true) (c := true) hy hn' hh ht (iff_of_true hsep rfl)
    (iff_of_true countableChainCondition_of_separableSpace rfl), ?_⟩
  have hnc : ¬ Countable Y := fun _ ↦ hh countable_hereditarilySeparable
  have hcc : ¬ studyProperty (AlexandroffDuplicate Y) 6 :=
    AlexandroffDuplicate.not_countableChainCondition hnc
  have : CountablyTightSpace (AlexandroffDuplicate Y) :=
    EfimovDiversity.countablyTightSpace_alexandroffDuplicate
  have := EfimovDiversity.zeroDimensionalSpace_alexandroffDuplicate (Y := Y)
  exact realise (X := AlexandroffDuplicate Y) (s := false) (c := false)
    (cardinalityAtMostContinuum_prod (B := Bool) hy (mk_le_aleph0.trans aleph0_le_continuum))
    (EfimovDiversity.not_hasNontrivialConvergentSequence_alexandroffDuplicate hn')
    (fun _ ↦ hh (hereditarilySeparableSpace_of_emb EfimovDiversity.isEmbedding_inner))
    (fun _ ↦ ht (completelyNormalSpace_of_emb EfimovDiversity.isEmbedding_inner))
    (iff_of_false (fun _ ↦ hcc countableChainCondition_of_separableSpace) (by decide))
    (iff_of_false hcc (by decide))


omit [StudyInputs] in
/-- Countable binary splitting in a perfect kernel. Use the compact relation of
branches and their lifts so that no choice of a continuous section is needed. -/
private theorem extract {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hn : ¬ ScatteredSpace X) :
    ∃ K : Set ((ℕ → Bool) × X), IsClosed K ∧ InjOn Prod.snd K ∧
      ∀ c : ℕ → Bool, ∃ x, (c, x) ∈ K := by
  have h : ∃ S : Set X, Preperfect S ∧ S.Nonempty := by
    by_contra! h
    exact hn ⟨fun s hs ↦ h s hs⟩
  obtain ⟨S, hp, hs⟩ := h
  let P := {s : Set X // Perfect s ∧ s.Nonempty}
  have split (p : P) : ∃ a : Bool → P, (∀ b, (a b).val ⊆ p.val) ∧
      Disjoint (a false).val (a true).val := by
    obtain ⟨A, B, ⟨ha, ha', ha''⟩, ⟨hb, hb', hb''⟩, hd⟩ :=
      p.property.1.splitting p.property.2
    refine ⟨fun b ↦ if b then ⟨B, hb, hb'⟩ else ⟨A, ha, ha'⟩, ?_, hd⟩
    rintro (_ | _)
    · exact ha''
    · exact hb''
  choose child hsub hd using split
  let T (c : ℕ → Bool) (n : ℕ) : P := Nat.rec
    ⟨closure S, hp.perfect_closure, hs.mono subset_closure⟩ (fun i p ↦ child p (c i)) n
  have loc (c : ℕ → Bool) (n : ℕ) : ∀ᶠ b in 𝓝 c, T b n = T c n := by
    induction n with
    | zero => exact Eventually.of_forall fun _ ↦ rfl
    | succ i ih =>
      filter_upwards [ih, ((continuous_apply i).tendsto c)
        (isOpen_discrete {c i} |>.mem_nhds (mem_singleton _))] with b hb hbi
      change child (T b i) (b i) = child (T c i) (c i)
      rw [hb, show b i = c i from hbi]
  let A (n : ℕ) := {p : (ℕ → Bool) × X | p.2 ∈ (T p.1 n).val}
  refine ⟨⋂ n, A n, isClosed_iInter fun n ↦ ?_, ?_, ?_⟩
  · apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    rintro ⟨c, x⟩ hx
    filter_upwards [(continuous_fst.tendsto (c, x)) (loc c n),
      (continuous_snd.tendsto (c, x)) ((T c n).property.1.isClosed.isOpen_compl.mem_nhds
        (show x ∈ (T c n).valᶜ from hx))] with p hp' hx'
    change p.2 ∉ (T p.1 n).val
    rw [show T p.1 n = T c n from hp']
    exact hx'
  · rintro ⟨c, x⟩ hc ⟨b, y⟩ hb (rfl : x = y)
    have he (n : ℕ) : T c n = T b n ∧ c n = b n := by
      induction n using Nat.strong_induction_on with
      | ind n ih =>
        have ht : T c n = T b n := by
          cases n with
          | zero => rfl
          | succ i =>
            change child (T c i) (c i) = child (T b i) (b i)
            rw [(ih i (Nat.lt_succ_self i)).1, (ih i (Nat.lt_succ_self i)).2]
        have h1 : x ∈ (child (T c n) (c n)).val := mem_iInter.mp hc (n+1)
        have h2 : x ∈ (child (T b n) (b n)).val := mem_iInter.mp hb (n+1)
        rw [ht] at h1
        refine ⟨ht, ?_⟩
        cases hc' : c n <;> cases hb' : b n <;> try rfl
        · rw [hc'] at h1
          rw [hb'] at h2
          exact (disjoint_left.mp (hd _) h1 h2).elim
        · rw [hc'] at h1
          rw [hb'] at h2
          exact (disjoint_left.mp (hd _) h2 h1).elim
    exact Prod.ext (funext fun n ↦ (he n).2) rfl
  · intro c
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun i ↦ (T c i).val) (fun i ↦ hsub (T c i) (c i))
      (fun i ↦ (T c i).property.2) (T c 0).property.1.isClosed.isCompact
      (fun i ↦ (T c i).property.1.isClosed)
    exact ⟨x, mem_iInter.mpr fun n ↦ mem_iInter.mp hx n⟩

/-- Two further profiles in the same model as the small tight witnesses. -/
theorem branch {hs : Bool} (h : SmallTightProfiles.BranchModel hs) :
    profile 1049708 ∈ realisedRows ∧ profile 1049612 ∈ realisedRows := by
  obtain ⟨hp, X, t, _, _, hi, ⟨e⟩, _, _, _, hn, _⟩ := h
  have hc : CardinalityAtMostContinuum X := by
    apply (Cardinal.mk_le_of_injective e.injective).trans
    simpa [mk_arrow, OmegaOne] using hp.le
  have hns : ¬ ScatteredSpace X := by
    intro _
    have := compact_t2_scattered_seqCompact (X := X)
    exact hn (seqCompact_infinite_hasNontrivialConvergentSequence (not_finite_iff_infinite.mpr hi))
  obtain ⟨K, hk, hi', hsur⟩ := extract hns
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
  let g : K → X := fun z ↦ z.val.2
  have hg : Injective g := fun a b hab ↦ Subtype.ext (hi' a.property b.property hab)
  have ht := (show Continuous g from continuous_subtypeVal.snd).isClosedEmbedding hg
  have := countablyTightSpace_of_emb ht.isEmbedding
  refine two (X := K) ((mk_le_of_injective hg).trans hc)
    (no_seq (f := g) continuous_subtypeVal.snd
      (fun x ↦ (finite_singleton x).preimage hg.injOn) hn)
    (f := fun p ↦ p.val.1) continuous_subtypeVal.fst ?_
  intro c
  obtain ⟨x, hx⟩ := hsur c
  exact ⟨⟨(c, x), hx⟩, rfl⟩


end TopologyByExample.OpenProblems.Solutions.SmallEfimov
