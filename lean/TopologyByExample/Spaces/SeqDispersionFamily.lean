/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BetaNWithOpenPointOverTwoUltrafilters
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.ErdosSplit
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.BooleanIncidenceFactor
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.LeafBundle013
public import TopologyByExample.Theorems.LeafBundle014
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.LeafBundle018
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin048
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Theorems.TinyBundle029
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SeqDiscreteTransfers
public import TopologyByExample.Theorems.CountableMapsPairs
public import TopologyByExample.Theorems.SwingleMillerMainClosures

/-!
# Sequentially discrete dispersion-point and countable-dispersion-set family

This module constructs all twelve remaining sequentially discrete dispersion-point profiles
(`C1_disp1_sd`) and the two separable non-biconnected sequentially discrete spaces with a
countable dispersion set (`DoubleMeagre`, `DoubleBaire`):

* Applying `NormDispersion.Space (X × B) (ν ∘ Prod.snd)` with `B` equal to `Erdos` or
  `ErdosSplit.CompleteErdos` to:
  1. `MeasureAlgebraStoneSpace.Space`: `MeasureMeagre` (Row `8028`), `MeasureBaire` (Row `8030`);
  2. `MeasureAlgebraTwoToC.Space`: `MeasureLargeMeagre` (Row `7816`),
     `MeasureLargeBaire` (Row `7818`);
  3. `OnePointLindelof OmegaOne`: `FortissimoOmegaOneMeagre` (Row `7964`),
     `FortissimoOmegaOneBaire` (Row `7968`);
  4. `OnePointLindelof (Set (Set ℝ))`: `FortissimoLargeMeagre` (Row `7760`),
     `FortissimoLargeBaire` (Row `7764`);
  5. `DiscreteSpace OmegaOne`: `DiscreteOmegaOneMeagre` (Row `7962`),
     `DiscreteOmegaOneBaire` (Row `7966`);
  6. `DiscreteSpace (Set (Set ℝ))`: `DiscreteLargeMeagre` (Row `7758`),
     `DiscreteLargeBaire` (Row `7762`).
* Gluing two copies of `DispersionMeagre` (or `DispersionBaire`) at a non-dispersion point yields
  `DoubleMeagre` (Row `3184`) and `DoubleBaire` (Row `3185`), whose wedges with the twelve spaces
  above resolve all fourteen remaining non-biconnected sequentially discrete countable-dispersion
  rows.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter MeasureTheory
open TopologyByExample.ErdosSplit
open scoped Cardinal ENNReal

namespace TopologyByExample.SeqDispersionFamily

/-! ### 1. One-point Lindelöfisation `OnePointLindelof κ` and discrete carrier `DiscreteSpace κ` -/

/-- One-point Lindelöfisation of a discrete set `κ`: points `some a` are isolated, and `none`
has cocountable open neighbourhoods. -/
@[ext]
structure OnePointLindelof (κ : Type) where
  /-- `none` is the Lindelöfisation point; `some a` is an isolated point. -/
  val : Option κ

namespace OnePointLindelof

variable {κ : Type}

/-- The non-isolated point. -/
def infty : OnePointLindelof κ := ⟨none⟩

/-- An isolated point. -/
def pt (a : κ) : OnePointLindelof κ := ⟨some a⟩

instance : Nonempty (OnePointLindelof κ) := ⟨infty⟩

instance : TopologicalSpace (OnePointLindelof κ) where
  IsOpen U := infty ∈ U → Uᶜ.Countable
  isOpen_univ _ := by simp only [compl_univ, countable_empty]
  isOpen_inter U₁ U₂ h₁ h₂ hm := by
    rw [compl_inter]
    exact (h₁ hm.1).union (h₂ hm.2)
  isOpen_sUnion 𝒮 h𝒮 hm := by
    obtain ⟨U, hU𝒮, hinfU⟩ := mem_sUnion.mp hm
    exact (h𝒮 U hU𝒮 hinfU).mono (compl_subset_compl.mpr (subset_sUnion_of_mem hU𝒮))

theorem isOpen_singleton_pt (a : κ) : IsOpen ({pt a} : Set (OnePointLindelof κ)) := by
  intro h
  have : (none : Option κ) = some a := congrArg OnePointLindelof.val h
  cases this

theorem isClopen_singleton_pt (a : κ) : IsClopen ({pt a} : Set (OnePointLindelof κ)) := by
  refine ⟨?_, isOpen_singleton_pt a⟩
  rw [← isOpen_compl_iff]
  intro _
  rw [compl_compl]
  exact countable_singleton _

instance : T2Space (OnePointLindelof κ) := by
  constructor
  rintro ⟨o₁⟩ ⟨o₂⟩ hne
  cases o₁ with
  | some a =>
    exact ⟨{pt a}, {pt a}ᶜ, isOpen_singleton_pt a, (isClopen_singleton_pt a).isClosed.isOpen_compl,
      rfl, fun h ↦ hne h.symm, disjoint_compl_right⟩
  | none =>
    cases o₂ with
    | none => exact (hne rfl).elim
    | some b =>
      exact ⟨{pt b}ᶜ, {pt b}, (isClopen_singleton_pt b).isClosed.isOpen_compl,
        isOpen_singleton_pt b, fun h ↦ hne h, rfl, disjoint_compl_left⟩

instance : RegularSpace (OnePointLindelof κ) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun p U hU ↦ ?_
  obtain ⟨W, hWU, hWo, hpW⟩ := mem_nhds_iff.mp hU
  cases p with
  | mk o =>
    cases o with
    | some a =>
      exact ⟨{pt a}, (isOpen_singleton_pt a).mem_nhds rfl, (isClopen_singleton_pt a).isClosed,
        singleton_subset_iff.mpr (hWU hpW)⟩
    | none =>
      have hWcl : IsClosed W := by
        rw [← isOpen_compl_iff]
        intro hmem
        exact (hmem hpW).elim
      exact ⟨W, hWo.mem_nhds hpW, hWcl, hWU⟩

instance : TotallyDisconnectedSpace (OnePointLindelof κ) := by
  constructor
  intro s _ hs
  by_contra hnt
  rw [Set.not_subsingleton_iff] at hnt
  obtain ⟨x, hx, y, hy, hxy⟩ := hnt
  cases x with
  | mk ox =>
    cases ox with
    | some a =>
      have hcl := isClopen_singleton_pt a
      have hsub := hs.subset_left_of_subset_union hcl.isOpen hcl.isClosed.isOpen_compl
        disjoint_compl_right (by simp) ⟨pt a, hx, rfl⟩
      exact hxy (mem_singleton_iff.mp (hsub hy)).symm
    | none =>
      cases y with
      | mk oy =>
        cases oy with
        | none => exact hxy rfl
        | some b =>
          have hcl := isClopen_singleton_pt b
          have hsub := hs.subset_left_of_subset_union hcl.isOpen hcl.isClosed.isOpen_compl
            disjoint_compl_right (by simp) ⟨pt b, hy, rfl⟩
          exact hxy (mem_singleton_iff.mp (hsub hx))

instance : SequentiallyDiscreteSpace (OnePointLindelof κ) := by
  refine ⟨fun u p hu ↦ ?_⟩
  cases p with
  | mk o =>
    cases o with
    | some a =>
      exact hu.eventually ((isOpen_singleton_pt a).mem_nhds rfl)
    | none =>
      let S : Set (OnePointLindelof κ) := {q | q ≠ infty ∧ q ∈ range u}
      have hScnt : S.Countable := (countable_range u).mono fun _ h ↦ h.2
      have hopen : IsOpen Sᶜ := fun _ ↦ by simpa only [compl_compl] using hScnt
      have hmem : infty ∈ Sᶜ := fun h ↦ h.1 rfl
      filter_upwards [hu.eventually (hopen.mem_nhds hmem)] with n hn
      by_contra hne
      exact hn ⟨hne, ⟨n, rfl⟩⟩

theorem lindelofSpace_prod {B : Type} [TopologicalSpace B] [LindelofSpace B] :
    LindelofSpace (OnePointLindelof κ × B) := by
  refine isLindelof_univ_iff.mp ?_
  rw [isLindelof_iff_countable_subcover]
  intro ι U hUo hUcov
  have hslice : IsLindelof ((fun b : B ↦ (infty (κ := κ), b)) '' (univ : Set B)) :=
    isLindelof_univ.image (continuous_const.prodMk continuous_id)
  have hscov : (fun b : B ↦ (infty (κ := κ), b)) '' (univ : Set B) ⊆ ⋃ i, U i :=
    (subset_univ _).trans hUcov
  obtain ⟨I₀, hI₀cnt, hI₀cov⟩ := hslice.elim_countable_subcover U hUo hscov
  have hrect : ∀ b : B, ∃ i ∈ I₀, ∃ V : Set (OnePointLindelof κ), ∃ W : Set B,
      IsOpen V ∧ IsOpen W ∧ infty ∈ V ∧ b ∈ W ∧ V ×ˢ W ⊆ U i := fun b ↦ by
    obtain ⟨i, hi, hmem⟩ := mem_iUnion₂.mp (hI₀cov ⟨b, trivial, rfl⟩)
    obtain ⟨V, W, hVo, hWo, hinfV, hbW, hsub⟩ := isOpen_prod_iff.mp (hUo i) infty b hmem
    exact ⟨i, hi, V, W, hVo, hWo, hinfV, hbW, hsub⟩
  choose idx hidx V W hVo hWo hinfV hbW hsub using hrect
  obtain ⟨J, hJcnt, hJcov⟩ := isLindelof_univ.elim_countable_subcover W hWo
    (fun b _ ↦ mem_iUnion.mpr ⟨b, hbW b⟩)
  let bad : Set (OnePointLindelof κ) := ⋃ b ∈ J, (V b)ᶜ
  have hbad_cnt : bad.Countable := hJcnt.biUnion fun b _ ↦ hVo b (hinfV b)
  have hbad_lind : IsLindelof (bad ×ˢ (univ : Set B)) := by
    rw [isLindelof_iff_countable_subcover]
    intro ι' V' hV'o hV'cov
    have hslice' : ∀ p : bad, ∃ t : Set ι', t.Countable ∧
        (fun b : B ↦ (p.val, b)) '' (univ : Set B) ⊆ ⋃ i ∈ t, V' i := fun p ↦
      (isLindelof_univ.image (continuous_const.prodMk continuous_id)).elim_countable_subcover
        V' hV'o fun _ ⟨b, _, hb⟩ ↦ hV'cov (hb ▸ ⟨p.property, trivial⟩)
    choose t htcnt htcov using hslice'
    have : Countable bad := hbad_cnt.to_subtype
    refine ⟨⋃ p : bad, t p, countable_iUnion htcnt, fun ⟨p, b⟩ ⟨hp, _⟩ ↦ ?_⟩
    obtain ⟨i, hit, hmem⟩ := mem_iUnion₂.mp (htcov ⟨p, hp⟩ ⟨b, trivial, rfl⟩)
    exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨⟨p, hp⟩, hit⟩, hmem⟩
  obtain ⟨I₁, hI₁cnt, hI₁cov⟩ := hbad_lind.elim_countable_subcover U hUo
    ((subset_univ _).trans hUcov)
  refine ⟨I₀ ∪ I₁, hI₀cnt.union hI₁cnt, fun ⟨p, b⟩ _ ↦ ?_⟩
  by_cases hp : p ∈ bad
  · obtain ⟨i, hi, hmem⟩ := mem_iUnion₂.mp (hI₁cov (show (p, b) ∈ bad ×ˢ univ from ⟨hp, trivial⟩))
    exact mem_iUnion₂.mpr ⟨i, Or.inr hi, hmem⟩
  · obtain ⟨b', hb'J, hbW'⟩ := mem_iUnion₂.mp (hJcov (mem_univ b))
    have hpV : p ∈ V b' := by
      by_contra hnot
      exact hp (mem_biUnion hb'J hnot)
    exact mem_iUnion₂.mpr ⟨idx b', Or.inl (hidx b'), hsub b' ⟨hpV, hbW'⟩⟩

theorem not_ccc [Uncountable κ] :
    ¬ ∀ S : Set (Set (OnePointLindelof κ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let T : Set (Set (OnePointLindelof κ)) := range fun a : κ ↦ ({pt a} : Set (OnePointLindelof κ))
  have hTcnt : T.Countable := hccc T
    (by rintro _ ⟨a, rfl⟩; exact ⟨isOpen_singleton_pt a, singleton_nonempty _⟩)
    (by
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
      exact disjoint_singleton.mpr fun hab ↦ hne (show ({pt a} : Set _) = {pt b} by rw [hab]))
  have hinj : Function.Injective (fun a : κ ↦ ({pt a} : Set (OnePointLindelof κ))) := by
    intro a b h
    have : pt a = pt b := singleton_injective h
    exact Option.some_injective _ (congrArg OnePointLindelof.val this)
  have hcnt : Countable κ :=
    have : Countable T := hTcnt.to_subtype
    Function.Injective.countable (f := fun a : κ ↦ (⟨{pt a}, ⟨a, rfl⟩⟩ : T))
      fun _ _ h ↦ hinj (congrArg Subtype.val h)
  exact not_countable hcnt

theorem card_eq (hκ : ℵ₀ ≤ #κ) : #(OnePointLindelof κ) = #κ := by
  have hopt : #(OnePointLindelof κ) = #(Option κ) :=
    Cardinal.mk_congr ⟨OnePointLindelof.val, OnePointLindelof.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [hopt, Cardinal.mk_option]
  exact Cardinal.add_eq_left hκ (Cardinal.one_le_aleph0.trans hκ)

end OnePointLindelof

/-- Wrapper for a type `κ` with the discrete topology. -/
structure DiscreteSpace (κ : Type) where
  /-- Underlying point. -/
  val : κ

namespace DiscreteSpace

variable {κ : Type}

instance : TopologicalSpace (DiscreteSpace κ) := ⊥

instance : DiscreteTopology (DiscreteSpace κ) := ⟨rfl⟩

instance [Nonempty κ] : Nonempty (DiscreteSpace κ) := ⟨⟨Classical.arbitrary κ⟩⟩

instance : T2Space (DiscreteSpace κ) := inferInstance

instance : RegularSpace (DiscreteSpace κ) := inferInstance

instance : TotallyDisconnectedSpace (DiscreteSpace κ) := inferInstance

instance : SequentiallyDiscreteSpace (DiscreteSpace κ) := ⟨fun _ p hu ↦
  hu.eventually ((isOpen_discrete {p}).mem_nhds rfl)⟩

theorem card_eq : #(DiscreteSpace κ) = #κ :=
  Cardinal.mk_congr ⟨DiscreteSpace.val, DiscreteSpace.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

theorem not_ccc [Uncountable κ] :
    ¬ ∀ S : Set (Set (DiscreteSpace κ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let T : Set (Set (DiscreteSpace κ)) := range fun a : κ ↦ ({⟨a⟩} : Set (DiscreteSpace κ))
  have hTcnt : T.Countable := hccc T
    (by rintro _ ⟨a, rfl⟩; exact ⟨isOpen_discrete _, singleton_nonempty _⟩)
    (by
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
      exact disjoint_singleton.mpr fun hab ↦
        hne (show ({⟨a⟩} : Set (DiscreteSpace κ)) = {⟨b⟩} by rw [hab]))
  have hinj : Function.Injective (fun a : κ ↦ ({⟨a⟩} : Set (DiscreteSpace κ))) := by
    intro a b h
    exact congrArg DiscreteSpace.val (singleton_injective h)
  have hcnt : Countable κ :=
    have : Countable T := hTcnt.to_subtype
    Function.Injective.countable (f := fun a : κ ↦ (⟨{⟨a⟩}, ⟨a, rfl⟩⟩ : T))
      fun _ _ h ↦ hinj (congrArg Subtype.val h)
  exact not_countable hcnt

end DiscreteSpace

/-! ### 2. Cardinality and sequential discreteness helpers for measure-algebra Stone spaces -/

/-- Cardinality upper bound `#MeasureAlgebraStoneSpace.Space ≤ 2^𝔠`. -/
theorem measureStone_card_le : #MeasureAlgebraStoneSpace.Space ≤ 2 ^ 𝔠 := by
  have hsub : #MeasureAlgebraStoneSpace.Space ≤ #(MeasureAlgebraStoneSpace.MeasureAlg → Bool) :=
    Cardinal.mk_le_of_injective Subtype.val_injective
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id] at hsub
  exact hsub.trans (Cardinal.power_le_power_left (by norm_num)
    MeasureAlgebraStoneSpace.MeasureAlg.card_le_continuum)

/-- `MeasureAlgebraStoneSpace.Space` is sequentially discrete. -/
theorem measureStone_seqDiscrete :
    SequentiallyDiscreteSpace MeasureAlgebraStoneSpace.Space :=
  have : T2Space MeasureAlgebraStoneSpace.Space := MeasureAlgebraStoneSpace.t2Space
  CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    MeasureAlgebraStoneSpace.not_hasNontrivialConvergentSequence

/-- `MeasureAlgebraTwoToC.Space` is sequentially discrete. -/
theorem measureTwoToC_seqDiscrete :
    SequentiallyDiscreteSpace MeasureAlgebraTwoToC.Space :=
  have : T2Space MeasureAlgebraTwoToC.Space := MeasureAlgebraTwoToC.t2Space
  CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    MeasureAlgebraTwoToC.not_hasNontrivialConvergentSequence

/-- `MeasureAlgebraTwoToC.Space` has cardinality strictly greater than `2^𝔠`. -/
theorem measureTwoToC_not_card_le_two_to_c :
    ¬ (#MeasureAlgebraTwoToC.Space ≤ 2 ^ 𝔠) := by
  classical
  have : CompactSpace MeasureAlgebraTwoToC.Space := MeasureAlgebraTwoToC.compactSpace
  let side : Bool → MeasureAlgebraTwoToC.Idx → Set MeasureAlgebraTwoToC.Ω :=
    fun b i ↦ if b then MeasureAlgebraTwoToC.cyl i else (MeasureAlgebraTwoToC.cyl i)ᶜ
  have hside_meas : ∀ b i, MeasurableSet (side b i) := fun b i ↦ by
    cases b
    · exact (MeasureAlgebraTwoToC.measurableSet_cyl i).compl
    · exact MeasureAlgebraTwoToC.measurableSet_cyl i
  let cl : (MeasureAlgebraTwoToC.Idx → Bool) → MeasureAlgebraTwoToC.Idx →
      Set MeasureAlgebraTwoToC.Space :=
    fun f i ↦ if f i then MeasureAlgebraTwoToC.coordClopen i
      else (MeasureAlgebraTwoToC.coordClopen i)ᶜ
  have hcl_closed : ∀ f i, IsClosed (cl f i) := fun f i ↦ by
    dsimp only [cl]
    split_ifs
    · exact (MeasureAlgebraTwoToC.isClopen_clopen _).isClosed
    · exact (MeasureAlgebraTwoToC.isClopen_clopen _).isOpen.isClosed_compl
  have hnonempty : ∀ f : MeasureAlgebraTwoToC.Idx → Bool, (⋂ i, cl f i).Nonempty := by
    intro f
    have hfin : ∀ s : Finset MeasureAlgebraTwoToC.Idx, (⋂ i ∈ s, cl f i).Nonempty := fun s ↦ by
      let E : Set MeasureAlgebraTwoToC.Ω := Set.pi (s : Set MeasureAlgebraTwoToC.Idx)
        fun i ↦ {f i}
      have hE_eq : E = ⋂ i ∈ s, side (f i) i := by
        ext ω
        simp only [E, Set.mem_pi, Finset.mem_coe, mem_singleton_iff, mem_iInter, side,
          MeasureAlgebraTwoToC.cyl]
        constructor
        · intro h i hi
          cases hfi : f i <;> simp [hfi, h i hi]
        · intro h i hi
          have := h i hi
          cases hfi : f i
          · simp only [hfi, Bool.false_eq_true, ↓reduceIte, mem_compl_iff, mem_ofPred_eq,
              Bool.not_eq_true] at this
            exact this
          · simp only [hfi, ↓reduceIte, mem_ofPred_eq] at this
            exact this
      have hE_meas : MeasurableSet E := by
        rw [hE_eq]
        exact Finset.measurableSet_biInter s fun i _ ↦ hside_meas (f i) i
      have hμE : MeasureAlgebraTwoToC.μ E = ∏ _i ∈ s, (1 / 2 : ℝ≥0∞) := by
        rw [MeasureAlgebraTwoToC.μ, Measure.infinitePi_pi (fun _ ↦ MeasureAlgebraTwoToC.coin)
          (fun i _ ↦ measurableSet_singleton (f i))]
        refine Finset.prod_congr rfl fun i _ ↦ ?_
        cases f i <;> simp [MeasureAlgebraTwoToC.coin]
      have hμE_ne : MeasureAlgebraTwoToC.μ E ≠ 0 := by
        rw [hμE]
        exact Finset.prod_ne_zero_iff.mpr fun _ _ ↦ by simp only [one_div, ne_eq,
            ENNReal.inv_eq_zero, ENNReal.ofNat_ne_top, not_false_eq_true]
      have ha_ne : MeasureAlgebraTwoToC.MeasureAlg.mk E hE_meas ≠
          MeasureAlgebraTwoToC.MeasureAlg.bot := by
        intro hbot
        have h0 := (MeasureAlgebraTwoToC.MeasureAlg.val_eq_zero_iff _).2 hbot
        rw [MeasureAlgebraTwoToC.MeasureAlg.val_mk] at h0
        have hne_top : MeasureAlgebraTwoToC.μ E ≠ ∞ := measure_ne_top _ _
        exact hμE_ne ((ENNReal.toReal_eq_zero_iff _).mp h0 |>.resolve_right hne_top)
      obtain ⟨φ, hφ⟩ := MeasureAlgebraTwoToC.exists_mem_clopen ha_ne
      refine ⟨φ, mem_iInter₂.mpr fun i hi ↦ ?_⟩
      have hsub : E ⊆ side (f i) i := by
        rw [hE_eq]
        exact iInter₂_subset i hi
      cases hfi : f i
      · simp only [cl, hfi, Bool.false_eq_true, ↓reduceIte, MeasureAlgebraTwoToC.coordClopen,
          ← MeasureAlgebraTwoToC.clopen_compl]
        apply MeasureAlgebraTwoToC.clopen_mono _ hφ
        have hce : MeasureAlgebraTwoToC.MeasureAlg.compl
            (MeasureAlgebraTwoToC.MeasureAlg.mk (MeasureAlgebraTwoToC.cyl i)
              (MeasureAlgebraTwoToC.measurableSet_cyl i)) =
            MeasureAlgebraTwoToC.MeasureAlg.mk (MeasureAlgebraTwoToC.cyl i)ᶜ
              (MeasureAlgebraTwoToC.measurableSet_cyl i).compl := rfl
        rw [hce, MeasureAlgebraTwoToC.MeasureAlg.le_iff_measure_diff_eq_zero E
          (MeasureAlgebraTwoToC.cyl i)ᶜ hE_meas (MeasureAlgebraTwoToC.measurableSet_cyl i).compl]
        have hsub' : E ⊆ (MeasureAlgebraTwoToC.cyl i)ᶜ := by simpa only [hfi, Bool.false_eq_true,
            ↓reduceIte, side] using hsub
        rw [sdiff_eq_empty.mpr hsub', measure_empty]
      · simp only [cl, hfi, ↓reduceIte, MeasureAlgebraTwoToC.coordClopen]
        apply MeasureAlgebraTwoToC.clopen_mono _ hφ
        rw [MeasureAlgebraTwoToC.MeasureAlg.le_iff_measure_diff_eq_zero E
          (MeasureAlgebraTwoToC.cyl i) hE_meas (MeasureAlgebraTwoToC.measurableSet_cyl i)]
        have hsub' : E ⊆ MeasureAlgebraTwoToC.cyl i := by simpa only [hfi, ↓reduceIte,
            side] using hsub
        rw [sdiff_eq_empty.mpr hsub', measure_empty]
    by_contra hempty
    rw [not_nonempty_iff_eq_empty] at hempty
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subfamily_closed (cl f) (hcl_closed f)
      (by rw [hempty]; exact Set.disjoint_empty _)
    obtain ⟨φ, hφ⟩ := hfin s
    exact Set.disjoint_left.mp hs trivial hφ
  choose φ hφ using hnonempty
  have hφ_inj : Function.Injective φ := by
    intro f g hfg
    funext i
    have hf := mem_iInter.mp (hφ f) i
    have hg := mem_iInter.mp (hφ g) i
    rw [hfg] at hf
    by_contra hne
    cases hfi : f i <;> cases hgi : g i
    · exact hne (hfi.trans hgi.symm)
    · simp only [cl, hfi, Bool.false_eq_true, ↓reduceIte] at hf
      simp only [cl, hgi, ↓reduceIte] at hg
      exact hf hg
    · simp only [cl, hfi, ↓reduceIte] at hf
      simp only [cl, hgi, Bool.false_eq_true, ↓reduceIte] at hg
      exact hg hf
    · exact hne (hfi.trans hgi.symm)
  intro hle
  have h1 : (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) ≤ #MeasureAlgebraTwoToC.Space := by
    calc (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠)
        = #(MeasureAlgebraTwoToC.Idx → Bool) := by
          rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id,
            MeasureAlgebraTwoToC.Idx, Cardinal.mk_set, Cardinal.mk_real]
      _ ≤ #MeasureAlgebraTwoToC.Space := Cardinal.mk_le_of_injective hφ_inj
  exact not_lt_of_ge (h1.trans hle) (Cardinal.cantor ((2 : Cardinal) ^ 𝔠))

private theorem omegaOne_card_le_two_to_c : #OmegaOne ≤ 2 ^ 𝔠 := by
  have h1 : #OmegaOne = Cardinal.aleph 1 := by
    change #((Ordinal.omega 1).ToType) = Cardinal.aleph 1
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  rw [h1]
  exact (Cardinal.aleph_one_le_continuum).trans (Cardinal.cantor 𝔠).le

private theorem setSetReal_not_card_le_two_to_c : ¬ (#(Set (Set ℝ)) ≤ 2 ^ 𝔠) := by
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]
  exact not_le_of_gt (Cardinal.cantor ((2 : Cardinal) ^ 𝔠))

private theorem omegaOne_card_ge_aleph0 : ℵ₀ ≤ #OmegaOne := by
  have h1 : #OmegaOne = Cardinal.aleph 1 := by
    change #((Ordinal.omega 1).ToType) = Cardinal.aleph 1
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  rw [h1]
  exact Cardinal.aleph0_le_aleph 1

private theorem setSetReal_card_ge_aleph0 : ℵ₀ ≤ #(Set (Set ℝ)) := by
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]
  exact Cardinal.aleph0_le_continuum.trans ((Cardinal.cantor 𝔠).le.trans (Cardinal.cantor _).le)

private instance : Uncountable (Set (Set ℝ)) := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]
  exact Cardinal.aleph0_lt_continuum.trans ((Cardinal.cantor 𝔠).trans (Cardinal.cantor _))

/-! ### 3. Generic product-dispersion space `ProdDispersion X B ν` -/

/-- Norm function on `X × B` pulled back from `B` via the second projection. -/
def sndNorm {X B : Type} [TopologicalSpace X] [TopologicalSpace B] (ν : C(B, ℝ)) :
    C(X × B, ℝ) := ν.comp ⟨Prod.snd, continuous_snd⟩

/-- Uniform norm-dispersion extension of `X × B` along `ν ∘ Prod.snd`. -/
abbrev ProdDispersion (X B : Type) [TopologicalSpace X] [TopologicalSpace B] (ν : C(B, ℝ)) : Type :=
  NormDispersion.Space (X × B) (sndNorm ν)

section GenericProd

variable {X B : Type} [TopologicalSpace X] [TopologicalSpace B] (ν : C(B, ℝ))

theorem no_small_clopen_prod
    (hB : ∀ C : Set B, IsClopen C → C.Nonempty →
      ∀ F : Set ℝ, NormDispersion.IsSmallClosed F → ¬ (∀ b ∈ C, ν b ∈ F)) :
    ∀ C : Set (X × B), IsClopen C → C.Nonempty →
      ∀ F : Set ℝ, NormDispersion.IsSmallClosed F → ¬ (∀ p ∈ C, (sndNorm (X := X) ν) p ∈ F) := by
  rintro C hC ⟨⟨x, b⟩, hxb⟩ F hF hsub
  let Cx : Set B := (fun b' : B ↦ (x, b')) ⁻¹' C
  have hCx : IsClopen Cx := hC.preimage (continuous_const.prodMk continuous_id)
  exact hB Cx hCx ⟨b, hxb⟩ F hF fun b' hb' ↦ hsub (x, b') hb'

theorem unbounded_prod [Nonempty X]
    (hunb : ∀ F : Set ℝ, NormDispersion.IsSmallClosed F → ∃ b : B, ν b ∉ F) :
    ∀ F : Set ℝ, NormDispersion.IsSmallClosed F → ∃ p : X × B, (sndNorm (X := X) ν) p ∉ F := by
  intro F hF
  obtain ⟨b, hb⟩ := hunb F hF
  exact ⟨(Classical.arbitrary X, b), hb⟩

theorem paracompactSpace_of_discrete [DiscreteTopology X] [RegularSpace B] [LindelofSpace B]
    (hν : ∀ b : B, 0 ≤ ν b) :
    ParacompactSpace (ProdDispersion X B ν) := by
  have : RegularSpace (ProdDispersion X B ν) :=
    NormDispersion.regularSpace _ _ fun p ↦ hν p.2
  let slice : X → Set (ProdDispersion X B ν) :=
    fun x ↦ NormDispersion.embed (X × B) (sndNorm ν) '' (({x} : Set X) ×ˢ (univ : Set B))
  have hSliceOpen : ∀ x : X, IsOpen (slice x) := fun x ↦
    (NormDispersion.isOpenEmbedding_embed _ _).isOpenMap _
      ((isOpen_discrete {x}).prod isOpen_univ)
  have hSlicePar : ∀ x : X, ParacompactSpace (slice x) := fun x ↦ by
    let e : B ≃ₜ slice x :=
      { toFun := fun b ↦ ⟨NormDispersion.embed _ _ (x, b), ⟨(x, b), ⟨rfl, trivial⟩, rfl⟩⟩
        invFun := fun p ↦ p.property.choose.2
        left_inv := fun b ↦ by
          have hspec := (⟨NormDispersion.embed _ _ (x, b),
            ⟨(x, b), ⟨rfl, trivial⟩, rfl⟩⟩ : slice x).property.choose_spec
          exact congrArg Prod.snd (NormDispersion.embed_injective _ _ hspec.2)
        right_inv := fun p ↦ by
          apply Subtype.ext
          have hspec := p.property.choose_spec
          have hpeq : (x, p.property.choose.2) = p.property.choose :=
            Prod.ext hspec.1.1.symm rfl
          change NormDispersion.embed (X × B) (sndNorm ν) (x, p.property.choose.2) = p.val
          rw [hpeq]
          exact hspec.2
        continuous_toFun :=
          ((NormDispersion.isOpenEmbedding_embed _ _).continuous.comp
            (continuous_const.prodMk continuous_id)).subtype_mk _
        continuous_invFun := by
          have hcont : Continuous (fun p : slice x ↦ p.property.choose) := by
            have hind := (NormDispersion.isOpenEmbedding_embed (X × B) (sndNorm ν)).isInducing
            rw [hind.continuous_iff]
            have hfun : NormDispersion.embed (X × B) (sndNorm ν) ∘
                (fun p : slice x ↦ p.property.choose) = Subtype.val := by
              funext p; exact p.property.choose_spec.2
            rw [hfun]
            exact continuous_subtypeVal
          exact continuous_snd.comp hcont }
    have : ParacompactSpace B := paracompactSpace_of_regularSpace_of_lindelofSpace
    exact ⟨fun α s hso hscov ↦ by
      obtain ⟨β, t, hto, htcov, htlf, htref⟩ :=
        ParacompactSpace.locallyFinite_refinement α (fun a ↦ e ⁻¹' s a)
          (fun a ↦ (hso a).preimage e.continuous)
          (by rw [← preimage_iUnion, hscov, preimage_univ])
      refine ⟨β, fun b ↦ e '' t b, fun b ↦ e.isOpenMap _ (hto b),
        by rw [← image_iUnion, htcov, image_univ, e.surjective.range_eq], ?_, fun b ↦ ?_⟩
      · intro p
        obtain ⟨O, hOnhds, hOfin⟩ := htlf (e.symm p)
        refine ⟨e.symm ⁻¹' O, e.symm.continuous.continuousAt.preimage_mem_nhds hOnhds,
          hOfin.subset fun b ⟨q, ⟨r, hr, hreq⟩, hqO⟩ ↦ ⟨r, hr, by
            change e.symm q ∈ O at hqO
            rw [← hreq, e.symm_apply_apply] at hqO
            exact hqO⟩⟩
      · obtain ⟨a, ha⟩ := htref b
        exact ⟨a, by rintro _ ⟨r, hr, rfl⟩; exact ha hr⟩⟩
  constructor
  intro ι U hUo hUcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov ▸ mem_univ (NormDispersion.infty _ _))
  obtain ⟨V₂, hV₂o, hV₂inf, hV₂cl⟩ : ∃ V₂, IsOpen V₂ ∧ NormDispersion.infty _ _ ∈ V₂ ∧
      closure V₂ ⊆ U i₀ := by
    obtain ⟨K, ⟨hKn, hKc⟩, hKsub⟩ :=
      (closed_nhds_basis (NormDispersion.infty (X × B) (sndNorm ν))).mem_iff.mp
        ((hUo i₀).mem_nhds hi₀)
    obtain ⟨V₂, hV₂K, hV₂o, hV₂inf⟩ := mem_nhds_iff.mp hKn
    exact ⟨V₂, hV₂o, hV₂inf, (closure_minimal hV₂K hKc).trans hKsub⟩
  let C : Set (ProdDispersion X B ν) := (closure V₂)ᶜ
  let K : Set (ProdDispersion X B ν) := (U i₀)ᶜ
  have hCo : IsOpen C := isClosed_closure.isOpen_compl
  have hKcl : IsClosed K := (hUo i₀).isClosed_compl
  have hKC : K ⊆ C := compl_subset_compl.mpr hV₂cl
  have hPiece : ∀ x : X, ∃ (κ : Type) (V : κ → Set (slice x)),
      (∀ j, IsOpen (V j)) ∧ (⋃ j, V j = univ) ∧ LocallyFinite V ∧
      (∀ j, (V j ⊆ (Subtype.val ⁻¹' K)ᶜ) ∨ ∃ i : ι, V j ⊆ Subtype.val ⁻¹' (U i ∩ C)) := by
    intro x
    have : ParacompactSpace (slice x) := hSlicePar x
    let U' : Option ι → Set (slice x)
      | none => (Subtype.val ⁻¹' K)ᶜ
      | some i => Subtype.val ⁻¹' (U i ∩ C)
    have hU'o : ∀ m, IsOpen (U' m) := fun m ↦ by
      cases m with
      | none => exact (hKcl.preimage continuous_subtypeVal).isOpen_compl
      | some i => exact ((hUo i).inter hCo).preimage continuous_subtypeVal
    have hU'cov : ⋃ m, U' m = univ := by
      ext p; simp only [mem_iUnion, mem_univ, iff_true]
      by_cases hpK : p.val ∈ K
      · obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov ▸ mem_univ p.val)
        exact ⟨some i, ⟨hi, hKC hpK⟩⟩
      · exact ⟨none, hpK⟩
    obtain ⟨κ, V, hVo, hVcov, hVlf, hVref⟩ :=
      ParacompactSpace.locallyFinite_refinement (Option ι) U' hU'o hU'cov
    refine ⟨κ, V, hVo, hVcov, hVlf, fun j ↦ ?_⟩
    obtain ⟨m, hm⟩ := hVref j
    cases m with
    | none => exact Or.inl hm
    | some i => exact Or.inr ⟨i, hm⟩
  choose κ V hVo hVcov hVlf hVref using hPiece
  let Idx := Option (Σ x : X, {j : κ x // ∃ i : ι, V x j ⊆ Subtype.val ⁻¹' (U i ∩ C)})
  let W : Idx → Set (ProdDispersion X B ν)
    | none => U i₀
    | some ⟨x, ⟨j, _⟩⟩ => Subtype.val '' (V x j)
  refine ⟨Idx, W, ?_, ?_, ?_, ?_⟩
  · rintro (rfl | ⟨x, ⟨j, _⟩⟩)
    · exact hUo i₀
    · exact (hSliceOpen x).isOpenEmbedding_subtypeVal.isOpenMap _ (hVo x j)
  · ext p; simp only [mem_iUnion, mem_univ, iff_true]
    by_cases hp : p ∈ U i₀
    · exact ⟨none, hp⟩
    · have hpne : p ≠ NormDispersion.infty _ _ := fun h ↦ hp (h ▸ hi₀)
      cases p with
      | mk o =>
        cases o with
        | none => exact (hpne rfl).elim
        | some xb =>
          have hmem : NormDispersion.embed (X × B) (sndNorm ν) xb ∈ slice xb.1 :=
            ⟨xb, ⟨rfl, trivial⟩, rfl⟩
          obtain ⟨j, hj⟩ := mem_iUnion.mp (hVcov xb.1 ▸ mem_univ (⟨_, hmem⟩ : slice xb.1))
          rcases hVref xb.1 j with hnone | hsome
          · exact (hnone hj hp).elim
          · exact ⟨some ⟨xb.1, ⟨j, hsome⟩⟩, ⟨⟨_, hmem⟩, hj, rfl⟩⟩
  · intro p
    cases p with
    | mk o =>
      cases o with
      | none =>
        refine ⟨V₂, hV₂o.mem_nhds hV₂inf, (finite_singleton (none : Idx)).subset ?_⟩
        rintro (rfl | ⟨x, ⟨j, ⟨i, hi⟩⟩⟩) ⟨q, hqW, hqV₂⟩
        · exact rfl
        · obtain ⟨r, hr, rfl⟩ := hqW
          exact ((hi hr).2 (subset_closure hqV₂)).elim
      | some xb =>
        have hmem : NormDispersion.embed (X × B) (sndNorm ν) xb ∈ slice xb.1 :=
          ⟨xb, ⟨rfl, trivial⟩, rfl⟩
        obtain ⟨O, hOnhds, hOfin⟩ := hVlf xb.1 ⟨_, hmem⟩
        obtain ⟨O', hO'sub, hO'o, hpO'⟩ := mem_nhds_iff.mp hOnhds
        refine ⟨Subtype.val '' O',
          ((hSliceOpen xb.1).isOpenEmbedding_subtypeVal.isOpenMap _ hO'o).mem_nhds
            ⟨⟨_, hmem⟩, hpO', rfl⟩, ?_⟩
        let Sgood : Set Idx := {k : Idx | (W k ∩ Subtype.val '' O').Nonempty}
        have hsub : Sgood ⊆ {none} ∪
            ((fun k : {j : κ xb.1 // ∃ i, V xb.1 j ⊆ Subtype.val ⁻¹' (U i ∩ C)} ↦
              some ⟨xb.1, k⟩) '' {k | k.val ∈ {j | (V xb.1 j ∩ O).Nonempty}}) := by
          rintro (rfl | ⟨x', ⟨j, hj⟩⟩) ⟨q, hqW, ⟨r₁, hr₁, rfl⟩⟩
          · exact Or.inl rfl
          · obtain ⟨r₂, hr₂, hr₂eq⟩ := hqW
            have hx'eq : x' = xb.1 := by
              obtain ⟨p₁, ⟨hx₁, _⟩, hp₁eq⟩ := r₁.property
              obtain ⟨p₂, ⟨hx₂, _⟩, hp₂eq⟩ := r₂.property
              have hpeq := NormDispersion.embed_injective _ _ (hp₂eq.trans (hr₂eq.trans hp₁eq.symm))
              exact hx₂.symm.trans ((congrArg Prod.fst hpeq).trans hx₁)
            subst hx'eq
            have hr12 : r₁ = r₂ := Subtype.ext hr₂eq.symm
            subst hr12
            exact Or.inr ⟨⟨j, hj⟩, ⟨r₁, hr₂, hO'sub hr₁⟩, rfl⟩
        have hfin_sub : {k : {j : κ xb.1 // ∃ i, V xb.1 j ⊆ Subtype.val ⁻¹' (U i ∩ C)} |
            k.val ∈ {j | (V xb.1 j ∩ O).Nonempty}}.Finite :=
          hOfin.preimage Subtype.val_injective.injOn
        exact ((finite_singleton none).union (hfin_sub.image _)).subset hsub
  · rintro (rfl | ⟨x, ⟨j, ⟨i, hi⟩⟩⟩)
    · exact ⟨i₀, Subset.rfl⟩
    · exact ⟨i, by rintro _ ⟨q, hq, rfl⟩; exact (hi hq).1⟩

theorem ccc_prod_of_separable [SeparableSpace B]
    (hX : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set (X × B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSdisj
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense B
  let sliceSet : B → Set (Set (X × B)) :=
    fun d ↦ {U ∈ S | ∃ x : X, (x, d) ∈ U}
  have hcov : S ⊆ ⋃ d ∈ D, sliceSet d := by
    intro U hUS
    obtain ⟨⟨x, b⟩, hxb⟩ := (hSo U hUS).2
    obtain ⟨V, W, hVo, hWo, hxV, hbW, hsub⟩ := isOpen_prod_iff.mp (hSo U hUS).1 x b hxb
    obtain ⟨d, hdW, hdD⟩ := hDdense.inter_open_nonempty W hWo ⟨b, hbW⟩
    exact mem_biUnion hdD ⟨hUS, x, hsub ⟨hxV, hdW⟩⟩
  refine (hDcnt.biUnion fun d _ ↦ ?_).mono hcov
  let proj : Set (X × B) → Set X := fun U ↦ (fun x : X ↦ (x, d)) ⁻¹' U
  have hTcnt : (proj '' sliceSet d).Countable := by
    refine hX (proj '' sliceSet d) ?_ ?_
    · rintro _ ⟨U, ⟨hUS, x, hxd⟩, rfl⟩
      exact ⟨(hSo U hUS).1.preimage (continuous_id.prodMk continuous_const), ⟨x, hxd⟩⟩
    · rintro _ ⟨U₁, ⟨hU₁, _⟩, rfl⟩ _ ⟨U₂, ⟨hU₂, _⟩, rfl⟩ hne
      have hU12 : U₁ ≠ U₂ := fun h ↦ hne (by rw [h])
      change Disjoint (proj U₁) (proj U₂)
      rw [Set.disjoint_left]
      intro x hx1 hx2
      exact Set.disjoint_left.mp (hSdisj hU₁ hU₂ hU12) hx1 hx2
  have : Countable (proj '' sliceSet d) := hTcnt.to_subtype
  refine Set.countable_coe_iff.mp (Function.Injective.countable
    (f := fun U : sliceSet d ↦ (⟨proj U.val, mem_image_of_mem _ U.property⟩ : proj '' sliceSet d))
    ?_)
  intro U₁ U₂ heq
  apply Subtype.ext
  by_contra hne
  obtain ⟨x, hx⟩ := U₁.property.2
  have heq' : proj U₁.val = proj U₂.val := congrArg Subtype.val heq
  have hx2 : x ∈ proj U₂.val := heq' ▸ hx
  exact Set.disjoint_left.mp (hSdisj U₁.property.1 U₂.property.1 hne) hx hx2

theorem ccc_prodDispersion [Nonempty X] [SeparableSpace B]
    (hX : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    (hunb : ∀ F : Set ℝ, NormDispersion.IsSmallClosed F → ∃ b : B, ν b ∉ F) :
    ∀ S : Set (Set (ProdDispersion X B ν)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSdisj
  have hd := NormDispersion.dense_range_embed (X × B) (sndNorm ν) (unbounded_prod ν hunb)
  let pre : Set (ProdDispersion X B ν) → Set (X × B) :=
    fun U ↦ NormDispersion.embed (X × B) (sndNorm ν) ⁻¹' U
  have hTcnt : (pre '' S).Countable := by
    refine ccc_prod_of_separable hX (pre '' S) ?_ ?_
    · rintro _ ⟨U, hUS, rfl⟩
      obtain ⟨p, hp⟩ := hd.exists_mem_open (hSo U hUS).1 (hSo U hUS).2
      exact ⟨(hSo U hUS).1.preimage (NormDispersion.isOpenEmbedding_embed _ _).continuous, ⟨p, hp⟩⟩
    · rintro _ ⟨U₁, hU₁, rfl⟩ _ ⟨U₂, hU₂, rfl⟩ hne
      have hU12 : U₁ ≠ U₂ := fun h ↦ hne (by rw [h])
      change Disjoint (pre U₁) (pre U₂)
      rw [Set.disjoint_left]
      intro p hp1 hp2
      exact Set.disjoint_left.mp (hSdisj hU₁ hU₂ hU12) hp1 hp2
  have : Countable (pre '' S) := hTcnt.to_subtype
  refine Set.countable_coe_iff.mp (Function.Injective.countable
    (f := fun U : S ↦ (⟨pre U.val, mem_image_of_mem _ U.property⟩ : pre '' S)) ?_)
  intro U₁ U₂ heq
  apply Subtype.ext
  by_contra hne
  obtain ⟨p, hp⟩ := hd.exists_mem_open (hSo U₁.val U₁.property).1 (hSo U₁.val U₁.property).2
  have heq' : pre U₁.val = pre U₂.val := congrArg Subtype.val heq
  have hp2 : p ∈ pre U₂.val := heq' ▸ hp
  exact Set.disjoint_left.mp (hSdisj U₁.property U₂.property hne) hp hp2

theorem not_ccc_prodDispersion [Nonempty B]
    (hX : ¬ ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ¬ ∀ S : Set (Set (ProdDispersion X B ν)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have hprod : ¬ ∀ S : Set (Set (X × B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
    not_countableChainCondition_of_surjective continuous_fst Prod.fst_surjective hX
  exact not_countableChainCondition_of_isOpenEmbedding
    (NormDispersion.isOpenEmbedding_embed (X × B) (sndNorm ν)) hprod

theorem not_separable_prodDispersion [Nonempty B] (hX : ¬ SeparableSpace X) :
    ¬ SeparableSpace (ProdDispersion X B ν) := by
  intro hsep
  have : SeparableSpace (X × B) :=
    (NormDispersion.isOpenEmbedding_embed (X × B) (sndNorm ν)).separableSpace
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense (X × B)
  refine hX ⟨⟨Prod.fst '' D, hDcnt.image _, dense_iff_inter_open.mpr fun U hUo ⟨x, hx⟩ ↦ ?_⟩⟩
  obtain ⟨⟨x', b'⟩, h1, h2⟩ := hDdense.inter_open_nonempty (Prod.fst ⁻¹' U)
    (hUo.preimage continuous_fst) ⟨(x, Classical.arbitrary B), hx⟩
  exact ⟨x', h1, mem_image_of_mem _ h2⟩

theorem not_lindelof_of_discrete [DiscreteTopology X] [Uncountable X]
    (b₀ : B) (hb₀ : ν b₀ = 0) :
    ¬ LindelofSpace (ProdDispersion X B ν) := by
  intro hL
  let U_inf : Set (ProdDispersion X B ν) :=
    {z | match z.val with | none => True | some p => (sndNorm (X := X) ν) p ∉ Icc (0 : ℝ) 1}
  have hUinf_open : IsOpen U_inf :=
    NormDispersion.isOpen_nhds_infty (X × B) (sndNorm ν) (NormDispersion.isSmallClosed_Icc 0 1)
  let cov : Option X → Set (ProdDispersion X B ν)
    | none => U_inf
    | some x => NormDispersion.embed (X × B) (sndNorm ν) '' (({x} : Set X) ×ˢ (univ : Set B))
  have hcov_open : ∀ i, IsOpen (cov i) := fun i ↦ by
    cases i with
    | none => exact hUinf_open
    | some x =>
      exact (NormDispersion.isOpenEmbedding_embed _ _).isOpenMap _
        ((isOpen_discrete {x}).prod isOpen_univ)
  have hcov_univ : (univ : Set (ProdDispersion X B ν)) ⊆ ⋃ i, cov i := by
    rintro ⟨o⟩ _
    cases o with
    | none => exact mem_iUnion.mpr ⟨none, trivial⟩
    | some xb => exact mem_iUnion.mpr ⟨some xb.1, ⟨xb, ⟨rfl, trivial⟩, rfl⟩⟩
  obtain ⟨I, hIcnt, hIcov⟩ := isLindelof_univ.elim_countable_subcover cov hcov_open hcov_univ
  have hall : ∀ x : X, some x ∈ I := fun x ↦ by
    obtain ⟨m, hmI, hmem⟩ := mem_iUnion₂.mp (hIcov (mem_univ (NormDispersion.embed _ _ (x, b₀))))
    cases m with
    | none =>
      exfalso
      apply hmem
      change ν b₀ ∈ Icc 0 1
      rw [hb₀]
      exact ⟨le_rfl, zero_le_one⟩
    | some x' =>
      obtain ⟨⟨x'', b''⟩, ⟨hx'', _⟩, heq⟩ := hmem
      have hpeq := NormDispersion.embed_injective _ _ heq
      have hxx : x' = x := hx''.symm.trans (congrArg Prod.fst hpeq)
      rwa [hxx] at hmI
  have hcnt : Countable X :=
    have : Countable I := hIcnt.to_subtype
    Function.Injective.countable (f := fun x : X ↦ (⟨some x, hall x⟩ : I))
      fun _ _ h ↦ Option.some_injective _ (congrArg Subtype.val h)
  exact not_countable hcnt

theorem isMeagre_univ_prod [Nonempty X]
    (hunb : ∀ F : Set ℝ, NormDispersion.IsSmallClosed F → ∃ b : B, ν b ∉ F)
    (hm : IsMeagre (Set.univ : Set B)) :
    IsMeagre (Set.univ : Set (ProdDispersion X B ν)) := by
  have hm_prod : IsMeagre (Set.univ : Set (X × B)) := by
    have : (Set.univ : Set (X × B)) = Prod.snd ⁻¹' (Set.univ : Set B) := rfl
    rw [this]
    exact hm.preimage_of_isOpenMap continuous_snd isOpenMap_snd
  exact NormDispersion.isMeagre_univ (X × B) (sndNorm ν) (unbounded_prod ν hunb) hm_prod

theorem secondCategory_of_isolated [Nonempty B] [BaireSpace B] {x₀ : X}
    (hx₀ : IsOpen ({x₀} : Set X)) :
    ¬ IsMeagre (Set.univ : Set (ProdDispersion X B ν)) := by
  intro hm
  let f : B → ProdDispersion X B ν := fun b ↦ NormDispersion.embed (X × B) (sndNorm ν) (x₀, b)
  have hf_open : IsOpenEmbedding f := by
    have he1 : IsOpenEmbedding (fun b : B ↦ (x₀, b)) := by
      refine ⟨IsEmbedding.of_comp (continuous_const.prodMk continuous_id) continuous_snd
        IsEmbedding.id, ?_⟩
      have hr : range (fun b : B ↦ (x₀, b)) = ({x₀} : Set X) ×ˢ (univ : Set B) := by
        ext ⟨x, b⟩; simp only [mem_range, Prod.mk.injEq, eq_comm, exists_and_left, ↓existsAndEq,
            and_true, mem_prod, mem_singleton_iff, mem_univ]
      rw [hr]
      exact hx₀.prod isOpen_univ
    exact (NormDispersion.isOpenEmbedding_embed (X × B) (sndNorm ν)).comp he1
  have hmb : IsMeagre (Set.univ : Set B) := by
    have : (Set.univ : Set B) = f ⁻¹' (Set.univ : Set (ProdDispersion X B ν)) := rfl
    rw [this]
    exact hm.preimage_of_isOpenMap hf_open.continuous hf_open.isOpenMap
  exact not_isMeagre_univ_of_baireSpace hmb

theorem containsBetaNat_prod [Nonempty X] (hB : ContainsBetaNat B) :
    ContainsBetaNat (ProdDispersion X B ν) := by
  obtain ⟨e, he⟩ := hB.out
  have h1 : IsEmbedding (fun b : B ↦ (Classical.arbitrary X, b)) :=
    IsEmbedding.of_comp (continuous_const.prodMk continuous_id) continuous_snd IsEmbedding.id
  exact NormDispersion.containsBetaNat (X × B) (sndNorm ν) ⟨⟨_, h1.comp he⟩⟩

theorem not_sigmaCompact_prod [Nonempty X] (hν : ∀ b : B, 0 ≤ ν b)
    (hB : ¬ SigmaCompactSpace B) :
    ¬ SigmaCompactSpace (ProdDispersion X B ν) := by
  refine NormDispersion.not_sigmaCompactSpace (X × B) (sndNorm ν) (fun p ↦ hν p.2) fun hsc ↦ hB ?_
  have : SigmaCompactSpace (X × B) := hsc
  exact sigmaCompactSpace_of_surjective (X := X × B) (Y := B) continuous_snd Prod.snd_surjective

theorem not_locallyConnected_prod [Nonempty X] [Nonempty B]
    [TotallyDisconnectedSpace X] [TotallyDisconnectedSpace B]
    (hB : ∀ b : B, ¬ IsOpen ({b} : Set B)) :
    ¬ LocallyConnectedSpace (ProdDispersion X B ν) := by
  refine NormDispersion.not_locallyConnectedSpace (X × B) (sndNorm ν) fun ⟨x, b⟩ ho ↦ hB b ?_
  have heq : ({b} : Set B) = (fun b' : B ↦ (x, b')) ⁻¹' ({(x, b)} : Set (X × B)) := by
    ext b'; simp only [mem_singleton_iff, mem_preimage, Prod.mk.injEq, true_and]
  rw [heq]
  exact ho.preimage (continuous_const.prodMk continuous_id)

theorem card_le_prod (hX : #X ≤ 2 ^ 𝔠) (hB : #B ≤ 2 ^ 𝔠) :
    #(ProdDispersion X B ν) ≤ 2 ^ 𝔠 := by
  refine NormDispersion.card_le (X × B) (sndNorm ν) ?_
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
  exact (mul_le_mul' hX hB).trans
    (Cardinal.mul_le_of_le (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)
      le_rfl le_rfl)

theorem not_card_le_prod [Nonempty B] (hX : ¬ (#X ≤ 2 ^ 𝔠)) :
    ¬ (#(ProdDispersion X B ν) ≤ 2 ^ 𝔠) := by
  intro hle
  apply hX
  have hinj : Function.Injective (fun x : X ↦
      NormDispersion.embed (X × B) (sndNorm ν) (x, Classical.arbitrary B)) := by
    intro x₁ x₂ h
    exact congrArg Prod.fst (NormDispersion.embed_injective _ _ h)
  exact (Cardinal.mk_le_of_injective hinj).trans hle

end GenericProd

/-! ### 4. Generic punctured-connectedness and `Double` non-biconnectedness -/

/-- Deleting any non-dispersion point `embed x₀` from `NormDispersion.Space B ν` leaves a
connected subspace whenever `B` is totally separated and has no small nonempty clopen sets. -/
theorem isPreconnected_compl_embed {B : Type} [TopologicalSpace B] [TotallySeparatedSpace B]
    (ν : C(B, ℝ))
    (hno : ∀ C : Set B, IsClopen C → C.Nonempty →
      ∀ F : Set ℝ, NormDispersion.IsSmallClosed F → ¬ (∀ b ∈ C, ν b ∈ F))
    (x₀ : B) :
    IsPreconnected ({NormDispersion.embed B ν x₀}ᶜ : Set (NormDispersion.Space B ν)) := by
  intro U V hUo hVo hsub hU hV
  by_contra hdisj
  rw [not_nonempty_iff_eq_empty] at hdisj
  have hinf_mem : NormDispersion.infty B ν ∈ ({NormDispersion.embed B ν x₀}ᶜ : Set _) :=
    fun h ↦ NormDispersion.embed_ne_infty B ν x₀ h.symm
  have hcase : ∀ (A D : Set (NormDispersion.Space B ν)), IsOpen A → IsOpen D →
      ({NormDispersion.embed B ν x₀}ᶜ : Set _) ⊆ A ∪ D →
      ({NormDispersion.embed B ν x₀}ᶜ ∩ (A ∩ D) = ∅) →
      NormDispersion.infty B ν ∈ A →
      (({NormDispersion.embed B ν x₀}ᶜ : Set _) ∩ D).Nonempty → False := by
    intro A D hAo hDo hAD hAD_disj hinfA ⟨q, hqne, hqD⟩
    cases q with
    | mk o =>
      cases o with
      | none =>
        have : NormDispersion.infty B ν ∈ ({NormDispersion.embed B ν x₀}ᶜ ∩ (A ∩ D)) :=
          ⟨hinf_mem, hinfA, hqD⟩
        rw [hAD_disj] at this
        exact this
      | some y =>
        have hyne : y ≠ x₀ := fun h ↦ hqne (by rw [h]; rfl)
        obtain ⟨H, H', hHo, hH'o, hyH, hx₀H', hHcov, hHH'⟩ :=
          TotallySeparatedSpace.isTotallySeparated_univ (x := y) trivial (y := x₀) trivial hyne
        have hHcl : IsClopen H := by
          refine ⟨?_, hHo⟩
          rw [← isOpen_compl_iff]
          have hceq : Hᶜ = H' := by
            ext z; constructor
            · intro hz
              rcases hHcov (mem_univ z) with hzH | hzH'
              · exact (hz hzH).elim
              · exact hzH'
            · intro hzH' hzH
              exact Set.disjoint_left.mp hHH' hzH hzH'
          rw [hceq]
          exact hH'o
        have hx₀H : x₀ ∉ H := fun h ↦ Set.disjoint_left.mp hHH' h hx₀H'
        let K : Set B := (NormDispersion.embed B ν ⁻¹' D) ∩ H
        have hK_open : IsOpen K :=
          (hDo.preimage (NormDispersion.isOpenEmbedding_embed B ν).continuous).inter hHcl.isOpen
        have hK_eq : K = (NormDispersion.embed B ν ⁻¹' A)ᶜ ∩ H := by
          ext z; constructor
          · rintro ⟨hzD, hzH⟩
            refine ⟨fun hzA ↦ ?_, hzH⟩
            have hzne : NormDispersion.embed B ν z ∈ ({NormDispersion.embed B ν x₀}ᶜ : Set _) :=
              fun h ↦ hx₀H (NormDispersion.embed_injective B ν h ▸ hzH)
            have : NormDispersion.embed B ν z ∈ ({NormDispersion.embed B ν x₀}ᶜ ∩ (A ∩ D)) :=
              ⟨hzne, hzA, hzD⟩
            rw [hAD_disj] at this
            exact this
          · rintro ⟨hzA, hzH⟩
            have hzne : NormDispersion.embed B ν z ∈ ({NormDispersion.embed B ν x₀}ᶜ : Set _) :=
              fun h ↦ hx₀H (NormDispersion.embed_injective B ν h ▸ hzH)
            rcases hAD hzne with h1 | h2
            · exact (hzA h1).elim
            · exact ⟨h2, hzH⟩
        have hK_closed : IsClosed K := by
          rw [hK_eq]
          have h1 := (hAo.preimage (NormDispersion.isOpenEmbedding_embed B ν).continuous)
          exact h1.isClosed_compl.inter hHcl.isClosed
        obtain ⟨F, hF, hFsub⟩ := hAo.2 hinfA
        refine hno K ⟨hK_closed, hK_open⟩ ⟨y, hqD, hyH⟩ F hF fun z hzK ↦ hFsub z ?_
        have hzk' := hK_eq ▸ hzK
        exact hzk'.1
  rcases hsub hinf_mem with hinfU | hinfV
  · exact hcase U V hUo hVo hsub hdisj hinfU hV
  · have hsub' : ({NormDispersion.embed B ν x₀}ᶜ : Set _) ⊆ V ∪ U := by
      rw [union_comm]; exact hsub
    have hdisj' : ({NormDispersion.embed B ν x₀}ᶜ : Set _) ∩ (V ∩ U) = ∅ := by
      rw [inter_comm V U]; exact hdisj
    exact hcase V U hVo hUo hsub' hdisj' hinfV hU

/-- Gluing two copies of `NormDispersion.Space B ν` at a non-dispersion point `embed x₀` produces
a non-biconnected space. -/
theorem not_biconnected_wedge_self {B : Type} [TopologicalSpace B]
    [TotallySeparatedSpace B] [Nontrivial B] (ν : C(B, ℝ))
    (hno : ∀ C : Set B, IsClopen C → C.Nonempty →
      ∀ F : Set ℝ, NormDispersion.IsSmallClosed F → ¬ (∀ b ∈ C, ν b ∈ F))
    (x₀ : B) :
    ¬ BiconnectedSpace (WedgeAt (NormDispersion.Space B ν) (NormDispersion.Space B ν)
      (NormDispersion.embed B ν x₀) (NormDispersion.embed B ν x₀)) := by
  let X := NormDispersion.Space B ν
  let p₀ : X := NormDispersion.embed B ν x₀
  intro hbiconn
  have : ConnectedSpace X := NormDispersion.connectedSpace B ν hno
  let s : Set (WedgeAt X X p₀ p₀) := WedgeAt.inl '' ({p₀}ᶜ : Set X)
  let t : Set (WedgeAt X X p₀ p₀) := WedgeAt.inr '' (univ : Set X)
  have hs_conn : IsPreconnected s :=
    (isPreconnected_compl_embed ν hno x₀).image _ WedgeAt.continuous_inl.continuousOn
  have ht_conn : IsPreconnected t :=
    isPreconnected_univ.image _ WedgeAt.continuous_inr.continuousOn
  have hdisj : Disjoint s t := by
    rw [Set.disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ ⟨y, _, hy⟩
    exact hx (WedgeAt.inl_eq_inr_iff.mp hy.symm).1
  have hcov : s ∪ t = univ := by
    ext q; simp only [mem_union, mem_univ, iff_true]
    cases q with
    | glue => exact Or.inr ⟨p₀, trivial, WedgeAt.inr_base⟩
    | left x => exact Or.inl ⟨x.val, x.property, WedgeAt.inl_of_ne x.property⟩
    | right y => exact Or.inr ⟨y.val, trivial, WedgeAt.inr_of_ne y.property⟩
  obtain ⟨x₁, hx₁⟩ := exists_ne x₀
  have hsn : ¬ s.Subsingleton := by
    intro hss
    have h1 : WedgeAt.inl (Y := X) (x₀ := p₀) (y₀ := p₀) (NormDispersion.infty B ν) ∈ s :=
      ⟨NormDispersion.infty B ν, fun h ↦ NormDispersion.embed_ne_infty B ν x₀ h.symm, rfl⟩
    have h2 : WedgeAt.inl (Y := X) (x₀ := p₀) (y₀ := p₀) (NormDispersion.embed B ν x₁) ∈ s :=
      ⟨NormDispersion.embed B ν x₁, fun h ↦ hx₁ (NormDispersion.embed_injective B ν h), rfl⟩
    have heq := WedgeAt.inl_injective (hss h1 h2)
    exact NormDispersion.embed_ne_infty B ν x₁ heq.symm
  have htn : ¬ t.Subsingleton := by
    intro hss
    have h1 : WedgeAt.inr (X := X) (x₀ := p₀) (y₀ := p₀) (NormDispersion.infty B ν) ∈ t :=
      ⟨NormDispersion.infty B ν, trivial, rfl⟩
    have h2 : WedgeAt.inr (X := X) (x₀ := p₀) (y₀ := p₀) p₀ ∈ t := ⟨p₀, trivial, rfl⟩
    have heq := WedgeAt.inr_injective (hss h1 h2)
    exact NormDispersion.embed_ne_infty B ν x₀ heq.symm
  rcases hbiconn.partition_subsingleton s t hs_conn ht_conn hdisj hcov with hs | ht
  · exact hsn hs
  · exact htn ht

private theorem erdos_nonneg (x : Erdos) : 0 ≤ erdosNorm x :=
  norm_nonneg (SplitIter.proj ratSeqBasis erdosCoordMap x)

private theorem completeErdos_nonneg (x : ErdosSplit.CompleteErdos) : 0 ≤ completeErdosNorm x :=
  norm_nonneg (SplitIter.proj dyadicSeqBasis completeCoordMap x).val

private theorem erdos_unbounded (F : Set ℝ) (hF : NormDispersion.IsSmallClosed F) :
    ∃ x : Erdos, erdosNorm x ∉ F := by
  by_contra hall; push Not at hall
  exact Erdos.no_small_clopen univ isClopen_univ ⟨Classical.arbitrary Erdos, trivial⟩ F hF
    fun x _ ↦ hall x

private theorem completeErdos_unbounded (F : Set ℝ) (hF : NormDispersion.IsSmallClosed F) :
    ∃ x : ErdosSplit.CompleteErdos, completeErdosNorm x ∉ F := by
  by_contra hall; push Not at hall
  exact ErdosSplit.CompleteErdos.no_small_clopen univ isClopen_univ
    ⟨Classical.arbitrary ErdosSplit.CompleteErdos, trivial⟩ F hF fun x _ ↦ hall x

private theorem erdos_exists_norm_zero : ∃ x : Erdos, erdosNorm x = 0 := by
  obtain ⟨x, hx⟩ := SplitIter.proj_surjective ratSeqBasis erdosCoordMap
    erdosCoordMap_finite_fibres
    (fun U hU hne ↦ by
      by_contra hcnt
      obtain ⟨x₀, hx₀⟩ := hne
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU x₀ hx₀
      have hlim : Tendsto (fun N ↦ ErdosSpace.initialSum (ErdosSpace.coordinate x₀) N) atTop
          (𝓝 x₀) := by
        rw [ErdosSpace.isometry_inclusion.isEmbedding.tendsto_nhds_iff]
        have h :=
          (lp.hasSum_single (p := 2) (by norm_num) (ErdosSpace.inclusion x₀)).tendsto_sum_nat
        simpa only [Function.comp_def, ErdosSpace.initialSum, ErdosSpace.inclusion_sum,
          ErdosSpace.inclusion_single, ErdosSpace.coordinate_cast] using h
      obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim (Metric.ball_mem_nhds x₀ (half_pos hε)))
      let p : ErdosSpace := ErdosSpace.initialSum (ErdosSpace.coordinate x₀) N
      have hp_dist : dist p x₀ < ε / 2 := Metric.mem_ball.mp (hN N le_rfl)
      have hp_supp : ∀ k ≥ N, ErdosSpace.inclusion p k = 0 := fun k hk ↦ by
        simp only [p, ErdosSpace.initialSum, ErdosSpace.inclusion_sum, ErdosSpace.inclusion_single,
          lp.coeFn_sum, Finset.sum_apply]
        refine Finset.sum_eq_zero fun i hi ↦ ?_
        have hlt : i < N := Finset.mem_range.mp hi
        simp only [ErdosSpace.coordinate_cast, lp.single_apply, ne_eq, show k ≠ i by omega,
            not_false_eq_true, Pi.single_eq_of_ne]
      obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < ε / 4 by linarith)
        (by norm_num : (1 / 2 : ℝ) < 1)
      let g : (ℕ → Bool) → CompleteErdosSpace → ErdosSpace := fun a _ ↦
        ⟨ErdosSpace.inclusion p + evenTail N M a, fun k ↦ by
          change ∃ q : ℚ, ErdosSpace.inclusion p k + evenTailFun N M a k = (q : ℝ)
          by_cases hk : k < N
          · have he : evenTailFun N M a k = 0 := by simp only [evenTailFun, not_le.mpr hk,
              false_and, ↓reduceIte]
            rw [he, add_zero]; exact p.property k
          · rw [hp_supp k (not_lt.mp hk), zero_add]
            simp only [evenTailFun]
            split_ifs
            · exact ⟨(1 / 2 : ℚ) ^ ((k - N) / 2 + M), by push_cast; rfl⟩
            · exact ⟨0, by simp only [Rat.cast_zero]⟩
            · exact ⟨0, by simp only [Rat.cast_zero]⟩⟩
      obtain ⟨a, ha⟩ := exists_avoiding_bool hcnt g fun {a₁ a₂} hne _ _ heq ↦ by
        obtain ⟨j, hj⟩ := Function.ne_iff.mp hne
        have hk := congrArg (fun z : ErdosSpace ↦ ErdosSpace.inclusion z (N + 2 * j)) heq
        change ErdosSpace.inclusion p (N + 2 * j) + evenTailFun N M a₁ (N + 2 * j) =
          ErdosSpace.inclusion p (N + 2 * j) + evenTailFun N M a₂ (N + 2 * j) at hk
        have h1 : N ≤ N + 2 * j ∧ (N + 2 * j - N) % 2 = 0 := ⟨by omega, by omega⟩
        have hdiv : (N + 2 * j - N) / 2 = j := by omega
        simp only [hp_supp (N + 2 * j) (by omega), zero_add, evenTailFun, ite_eq_left h1,
          hdiv] at hk
        cases h₁ : a₁ j <;> cases h₂ : a₂ j
        · exact hj (h₁.trans h₂.symm)
        · simp [h₁, h₂] at hk; linarith [show (0 : ℝ) < (2 : ℝ) ^ (j + M) by positivity]
        · simp only [h₁, ↓reduceIte, one_div, inv_pow, h₂, Bool.false_eq_true, inv_eq_zero,
            pow_eq_zero_iff', OfNat.ofNat_ne_zero, ne_eq, Nat.add_eq_zero_iff, not_and,
            false_and] at hk
        · exact hj (h₁.trans h₂.symm)
      apply ha 0
      apply hball
      rw [Metric.mem_ball]
      have hdist : dist (g a 0) p = ‖evenTail N M a‖ := by
        rw [dist_eq_norm]
        change ‖(ErdosSpace.inclusion p + evenTail N M a) - ErdosSpace.inclusion p‖ = _
        rw [add_sub_cancel_left]
      calc dist (g a 0) x₀ ≤ dist (g a 0) p + dist p x₀ := dist_triangle _ _ _
        _ = ‖evenTail N M a‖ + dist p x₀ := by rw [hdist]
        _ ≤ 2 * (1 / 2 : ℝ) ^ M + dist p x₀ := add_le_add (norm_evenTail_le N M a) le_rfl
        _ < ε / 2 + ε / 2 := add_lt_add (by linarith) hp_dist
        _ = ε := add_halves ε) 0
  exact ⟨x, by change ‖SplitIter.proj ratSeqBasis erdosCoordMap x‖ = 0; rw [hx, norm_zero]⟩

private theorem completeErdos_exists_norm_zero :
    ∃ x : ErdosSplit.CompleteErdos, completeErdosNorm x = 0 := by
  obtain ⟨x, hx⟩ := SplitIter.proj_surjective dyadicSeqBasis completeCoordMap
    completeCoordMap_finite_fibres completeErdos_open_uncountable 0
  refine ⟨x, ?_⟩
  change ‖(SplitIter.proj dyadicSeqBasis completeCoordMap x).val‖ = 0
  rw [hx]
  change ‖(0 : lp (fun _ : ℕ ↦ ℝ) 2)‖ = 0
  exact norm_zero

/-! ### 5. The twelve `C1_disp1_sd` spaces -/

/-! #### 5.1 `MeasureMeagre` (Row `8028`) and `MeasureBaire` (Row `8030`) -/

/-- Meagre, Lindelöf, ccc, non-separable, sequentially discrete dispersion-point space of
cardinality `2^𝔠` (Row `8028`). -/
abbrev MeasureMeagre : Type := ProdDispersion MeasureAlgebraStoneSpace.Space Erdos erdosNorm

namespace MeasureMeagre

private local instance : CompactSpace MeasureAlgebraStoneSpace.Space :=
  MeasureAlgebraStoneSpace.compactSpace
private local instance : T2Space MeasureAlgebraStoneSpace.Space :=
  MeasureAlgebraStoneSpace.t2Space
private local instance : Nonempty MeasureAlgebraStoneSpace.Space :=
  MeasureAlgebraStoneSpace.nonempty
private local instance : TotallyDisconnectedSpace MeasureAlgebraStoneSpace.Space :=
  have := MeasureAlgebraStoneSpace.zeroDimensionalSpace; inferInstance
private local instance : SequentiallyDiscreteSpace MeasureAlgebraStoneSpace.Space :=
  measureStone_seqDiscrete
private local instance : SequentiallyDiscreteSpace (MeasureAlgebraStoneSpace.Space × Erdos) :=
  prod_sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩

instance : Nonempty MeasureMeagre := ⟨NormDispersion.infty _ _⟩
instance : Nontrivial MeasureMeagre :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary _),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space MeasureMeagre := NormDispersion.t2Space _ _
instance : RegularSpace MeasureMeagre := NormDispersion.regularSpace _ _ fun p ↦ erdos_nonneg p.2
instance : LindelofSpace MeasureMeagre := NormDispersion.lindelofSpace _ _
instance : ParacompactSpace MeasureMeagre :=
  NormDispersion.paracompactSpace _ _ fun p ↦ erdos_nonneg p.2
instance : NormalSpace MeasureMeagre := NormDispersion.normalSpace _ _ fun p ↦ erdos_nonneg p.2
instance : SequentiallyDiscreteSpace MeasureMeagre :=
  NormDispersion.sequentiallyDiscreteSpace _ _ fun p ↦ erdos_nonneg p.2
instance : ConnectedSpace MeasureMeagre :=
  NormDispersion.connectedSpace _ _ (no_small_clopen_prod erdosNorm Erdos.no_small_clopen)
theorem hasDispersionPoint : HasDispersionPoint MeasureMeagre :=
  NormDispersion.hasDispersionPoint _ _ (no_small_clopen_prod erdosNorm Erdos.no_small_clopen)
theorem countableChainCondition :
    ∀ S : Set (Set MeasureMeagre), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  ccc_prodDispersion erdosNorm MeasureAlgebraStoneSpace.countableChainCondition erdos_unbounded
theorem not_separableSpace : ¬ SeparableSpace MeasureMeagre :=
  not_separable_prodDispersion erdosNorm MeasureAlgebraStoneSpace.not_separableSpace
theorem containsBetaNat : ContainsBetaNat MeasureMeagre :=
  containsBetaNat_prod erdosNorm Erdos.containsBetaNat
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace MeasureMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace MeasureMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum MeasureMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
theorem card_le : #MeasureMeagre ≤ 2 ^ 𝔠 :=
  card_le_prod erdosNorm measureStone_card_le Erdos.card_le
theorem isMeagre_univ : IsMeagre (Set.univ : Set MeasureMeagre) :=
  isMeagre_univ_prod erdosNorm erdos_unbounded Erdos.isMeagre_univ
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set MeasureMeagre) :=
  not_not_intro isMeagre_univ
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace MeasureMeagre :=
  not_sigmaCompact_prod erdosNorm erdos_nonneg Erdos.not_sigmaCompactSpace
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace MeasureMeagre :=
  not_locallyConnected_prod erdosNorm Erdos.not_hasIsolatedPoint

end MeasureMeagre

/-- Baire, Lindelöf, ccc, non-separable, sequentially discrete dispersion-point space of
cardinality `2^𝔠` (Row `8030`). -/
abbrev MeasureBaire : Type :=
  ProdDispersion MeasureAlgebraStoneSpace.Space ErdosSplit.CompleteErdos completeErdosNorm

namespace MeasureBaire

private local instance : CompactSpace MeasureAlgebraStoneSpace.Space :=
  MeasureAlgebraStoneSpace.compactSpace
private local instance : T2Space MeasureAlgebraStoneSpace.Space :=
  MeasureAlgebraStoneSpace.t2Space
private local instance : Nonempty MeasureAlgebraStoneSpace.Space :=
  MeasureAlgebraStoneSpace.nonempty
private local instance : TotallyDisconnectedSpace MeasureAlgebraStoneSpace.Space :=
  have := MeasureAlgebraStoneSpace.zeroDimensionalSpace; inferInstance
private local instance : SequentiallyDiscreteSpace MeasureAlgebraStoneSpace.Space :=
  measureStone_seqDiscrete
private local instance :
    SequentiallyDiscreteSpace (MeasureAlgebraStoneSpace.Space × ErdosSplit.CompleteErdos) :=
  prod_sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩
private local instance : BaireSpace (MeasureAlgebraStoneSpace.Space × ErdosSplit.CompleteErdos) :=
  baireSpace_prod_of_compactSpace_left

instance : Nonempty MeasureBaire := ⟨NormDispersion.infty _ _⟩
instance : Nontrivial MeasureBaire :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary _),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space MeasureBaire := NormDispersion.t2Space _ _
instance : RegularSpace MeasureBaire :=
  NormDispersion.regularSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : LindelofSpace MeasureBaire := NormDispersion.lindelofSpace _ _
instance : ParacompactSpace MeasureBaire :=
  NormDispersion.paracompactSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : NormalSpace MeasureBaire :=
  NormDispersion.normalSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : SequentiallyDiscreteSpace MeasureBaire :=
  NormDispersion.sequentiallyDiscreteSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : BaireSpace MeasureBaire :=
  NormDispersion.baireSpace _ _ (unbounded_prod completeErdosNorm completeErdos_unbounded)
instance : ConnectedSpace MeasureBaire :=
  NormDispersion.connectedSpace _ _
    (no_small_clopen_prod completeErdosNorm ErdosSplit.CompleteErdos.no_small_clopen)
theorem hasDispersionPoint : HasDispersionPoint MeasureBaire :=
  NormDispersion.hasDispersionPoint _ _
    (no_small_clopen_prod completeErdosNorm ErdosSplit.CompleteErdos.no_small_clopen)
theorem countableChainCondition :
    ∀ S : Set (Set MeasureBaire), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  ccc_prodDispersion completeErdosNorm MeasureAlgebraStoneSpace.countableChainCondition
    completeErdos_unbounded
theorem not_separableSpace : ¬ SeparableSpace MeasureBaire :=
  not_separable_prodDispersion completeErdosNorm MeasureAlgebraStoneSpace.not_separableSpace
theorem containsBetaNat : ContainsBetaNat MeasureBaire :=
  containsBetaNat_prod completeErdosNorm ErdosSplit.CompleteErdos.containsBetaNat
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace MeasureBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace MeasureBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum MeasureBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
theorem card_le : #MeasureBaire ≤ 2 ^ 𝔠 :=
  card_le_prod completeErdosNorm measureStone_card_le ErdosSplit.CompleteErdos.card_le
theorem secondCategory : ¬ IsMeagre (Set.univ : Set MeasureBaire) :=
  not_isMeagre_univ_of_baireSpace
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace MeasureBaire :=
  not_sigmaCompact_prod completeErdosNorm completeErdos_nonneg
    ErdosSplit.CompleteErdos.not_sigmaCompactSpace
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace MeasureBaire :=
  not_locallyConnected_prod completeErdosNorm ErdosSplit.CompleteErdos.not_hasIsolatedPoint

end MeasureBaire

/-! #### 5.2 `MeasureLargeMeagre` (Row `7816`) and `MeasureLargeBaire` (Row `7818`) -/

/-- Meagre, Lindelöf, ccc, non-separable, sequentially discrete dispersion-point space of
cardinality `> 2^𝔠` (Row `7816`). -/
abbrev MeasureLargeMeagre : Type := ProdDispersion MeasureAlgebraTwoToC.Space Erdos erdosNorm

namespace MeasureLargeMeagre

private local instance : CompactSpace MeasureAlgebraTwoToC.Space :=
  MeasureAlgebraTwoToC.compactSpace
private local instance : T2Space MeasureAlgebraTwoToC.Space :=
  MeasureAlgebraTwoToC.t2Space
private local instance : Nonempty MeasureAlgebraTwoToC.Space :=
  MeasureAlgebraTwoToC.nonempty
private local instance : TotallyDisconnectedSpace MeasureAlgebraTwoToC.Space :=
  have := MeasureAlgebraTwoToC.zeroDimensionalSpace; inferInstance
private local instance : SequentiallyDiscreteSpace MeasureAlgebraTwoToC.Space :=
  measureTwoToC_seqDiscrete
private local instance : SequentiallyDiscreteSpace (MeasureAlgebraTwoToC.Space × Erdos) :=
  prod_sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩

instance : Nonempty MeasureLargeMeagre := ⟨NormDispersion.infty _ _⟩
instance : Nontrivial MeasureLargeMeagre :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary _),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space MeasureLargeMeagre := NormDispersion.t2Space _ _
instance : RegularSpace MeasureLargeMeagre :=
  NormDispersion.regularSpace _ _ fun p ↦ erdos_nonneg p.2
instance : LindelofSpace MeasureLargeMeagre := NormDispersion.lindelofSpace _ _
instance : ParacompactSpace MeasureLargeMeagre :=
  NormDispersion.paracompactSpace _ _ fun p ↦ erdos_nonneg p.2
instance : NormalSpace MeasureLargeMeagre :=
  NormDispersion.normalSpace _ _ fun p ↦ erdos_nonneg p.2
instance : SequentiallyDiscreteSpace MeasureLargeMeagre :=
  NormDispersion.sequentiallyDiscreteSpace _ _ fun p ↦ erdos_nonneg p.2
instance : ConnectedSpace MeasureLargeMeagre :=
  NormDispersion.connectedSpace _ _ (no_small_clopen_prod erdosNorm Erdos.no_small_clopen)
theorem hasDispersionPoint : HasDispersionPoint MeasureLargeMeagre :=
  NormDispersion.hasDispersionPoint _ _ (no_small_clopen_prod erdosNorm Erdos.no_small_clopen)
theorem countableChainCondition :
    ∀ S : Set (Set MeasureLargeMeagre), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  ccc_prodDispersion erdosNorm MeasureAlgebraTwoToC.countableChainCondition erdos_unbounded
theorem not_separableSpace : ¬ SeparableSpace MeasureLargeMeagre :=
  not_separable_prodDispersion erdosNorm MeasureAlgebraTwoToC.not_separableSpace
theorem containsBetaNat : ContainsBetaNat MeasureLargeMeagre :=
  containsBetaNat_prod erdosNorm Erdos.containsBetaNat
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace MeasureLargeMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace MeasureLargeMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_card_le_two_to_c : ¬ (#MeasureLargeMeagre ≤ 2 ^ 𝔠) :=
  not_card_le_prod erdosNorm measureTwoToC_not_card_le_two_to_c
theorem isMeagre_univ : IsMeagre (Set.univ : Set MeasureLargeMeagre) :=
  isMeagre_univ_prod erdosNorm erdos_unbounded Erdos.isMeagre_univ
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set MeasureLargeMeagre) :=
  not_not_intro isMeagre_univ
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace MeasureLargeMeagre :=
  not_sigmaCompact_prod erdosNorm erdos_nonneg Erdos.not_sigmaCompactSpace
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace MeasureLargeMeagre :=
  not_locallyConnected_prod erdosNorm Erdos.not_hasIsolatedPoint

end MeasureLargeMeagre

/-- Baire, Lindelöf, ccc, non-separable, sequentially discrete dispersion-point space of
cardinality `> 2^𝔠` (Row `7818`). -/
abbrev MeasureLargeBaire : Type :=
  ProdDispersion MeasureAlgebraTwoToC.Space ErdosSplit.CompleteErdos completeErdosNorm

namespace MeasureLargeBaire

private local instance : CompactSpace MeasureAlgebraTwoToC.Space :=
  MeasureAlgebraTwoToC.compactSpace
private local instance : T2Space MeasureAlgebraTwoToC.Space :=
  MeasureAlgebraTwoToC.t2Space
private local instance : Nonempty MeasureAlgebraTwoToC.Space :=
  MeasureAlgebraTwoToC.nonempty
private local instance : TotallyDisconnectedSpace MeasureAlgebraTwoToC.Space :=
  have := MeasureAlgebraTwoToC.zeroDimensionalSpace; inferInstance
private local instance : SequentiallyDiscreteSpace MeasureAlgebraTwoToC.Space :=
  measureTwoToC_seqDiscrete
private local instance :
    SequentiallyDiscreteSpace (MeasureAlgebraTwoToC.Space × ErdosSplit.CompleteErdos) :=
  prod_sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩
private local instance : BaireSpace (MeasureAlgebraTwoToC.Space × ErdosSplit.CompleteErdos) :=
  baireSpace_prod_of_compactSpace_left

instance : Nonempty MeasureLargeBaire := ⟨NormDispersion.infty _ _⟩
instance : Nontrivial MeasureLargeBaire :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary _),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space MeasureLargeBaire := NormDispersion.t2Space _ _
instance : RegularSpace MeasureLargeBaire :=
  NormDispersion.regularSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : LindelofSpace MeasureLargeBaire := NormDispersion.lindelofSpace _ _
instance : ParacompactSpace MeasureLargeBaire :=
  NormDispersion.paracompactSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : NormalSpace MeasureLargeBaire :=
  NormDispersion.normalSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : SequentiallyDiscreteSpace MeasureLargeBaire :=
  NormDispersion.sequentiallyDiscreteSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : BaireSpace MeasureLargeBaire :=
  NormDispersion.baireSpace _ _ (unbounded_prod completeErdosNorm completeErdos_unbounded)
instance : ConnectedSpace MeasureLargeBaire :=
  NormDispersion.connectedSpace _ _
    (no_small_clopen_prod completeErdosNorm ErdosSplit.CompleteErdos.no_small_clopen)
theorem hasDispersionPoint : HasDispersionPoint MeasureLargeBaire :=
  NormDispersion.hasDispersionPoint _ _
    (no_small_clopen_prod completeErdosNorm ErdosSplit.CompleteErdos.no_small_clopen)
theorem countableChainCondition :
    ∀ S : Set (Set MeasureLargeBaire), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  ccc_prodDispersion completeErdosNorm MeasureAlgebraTwoToC.countableChainCondition
    completeErdos_unbounded
theorem not_separableSpace : ¬ SeparableSpace MeasureLargeBaire :=
  not_separable_prodDispersion completeErdosNorm MeasureAlgebraTwoToC.not_separableSpace
theorem containsBetaNat : ContainsBetaNat MeasureLargeBaire :=
  containsBetaNat_prod completeErdosNorm ErdosSplit.CompleteErdos.containsBetaNat
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace MeasureLargeBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace MeasureLargeBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_card_le_two_to_c : ¬ (#MeasureLargeBaire ≤ 2 ^ 𝔠) :=
  not_card_le_prod completeErdosNorm measureTwoToC_not_card_le_two_to_c
theorem secondCategory : ¬ IsMeagre (Set.univ : Set MeasureLargeBaire) :=
  not_isMeagre_univ_of_baireSpace
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace MeasureLargeBaire :=
  not_sigmaCompact_prod completeErdosNorm completeErdos_nonneg
    ErdosSplit.CompleteErdos.not_sigmaCompactSpace
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace MeasureLargeBaire :=
  not_locallyConnected_prod completeErdosNorm ErdosSplit.CompleteErdos.not_hasIsolatedPoint

end MeasureLargeBaire

/-! #### 5.3 `FortissimoOmegaOneMeagre` (Row `7964`) & `FortissimoOmegaOneBaire` (Row `7968`) -/

/-- Meagre, Lindelöf, non-ccc, sequentially discrete dispersion-point space of cardinality `2^𝔠`
(Row `7964`). -/
abbrev FortissimoOmegaOneMeagre : Type :=
  ProdDispersion (OnePointLindelof OmegaOne) Erdos erdosNorm

namespace FortissimoOmegaOneMeagre

private local instance : LindelofSpace (OnePointLindelof OmegaOne × Erdos) :=
  OnePointLindelof.lindelofSpace_prod
private local instance : SequentiallyDiscreteSpace (OnePointLindelof OmegaOne × Erdos) :=
  prod_sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩

instance : Nonempty FortissimoOmegaOneMeagre := ⟨NormDispersion.infty _ _⟩
instance : Nontrivial FortissimoOmegaOneMeagre :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary _),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space FortissimoOmegaOneMeagre := NormDispersion.t2Space _ _
instance : RegularSpace FortissimoOmegaOneMeagre :=
  NormDispersion.regularSpace _ _ fun p ↦ erdos_nonneg p.2
instance : LindelofSpace FortissimoOmegaOneMeagre := NormDispersion.lindelofSpace _ _
instance : ParacompactSpace FortissimoOmegaOneMeagre :=
  NormDispersion.paracompactSpace _ _ fun p ↦ erdos_nonneg p.2
instance : NormalSpace FortissimoOmegaOneMeagre :=
  NormDispersion.normalSpace _ _ fun p ↦ erdos_nonneg p.2
instance : SequentiallyDiscreteSpace FortissimoOmegaOneMeagre :=
  NormDispersion.sequentiallyDiscreteSpace _ _ fun p ↦ erdos_nonneg p.2
instance : ConnectedSpace FortissimoOmegaOneMeagre :=
  NormDispersion.connectedSpace _ _ (no_small_clopen_prod erdosNorm Erdos.no_small_clopen)
theorem hasDispersionPoint : HasDispersionPoint FortissimoOmegaOneMeagre :=
  NormDispersion.hasDispersionPoint _ _ (no_small_clopen_prod erdosNorm Erdos.no_small_clopen)
theorem not_ccc :
    ¬ ∀ S : Set (Set FortissimoOmegaOneMeagre), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_ccc_prodDispersion erdosNorm OnePointLindelof.not_ccc
theorem containsBetaNat : ContainsBetaNat FortissimoOmegaOneMeagre :=
  containsBetaNat_prod erdosNorm Erdos.containsBetaNat
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace FortissimoOmegaOneMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace FortissimoOmegaOneMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum FortissimoOmegaOneMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
theorem card_le : #FortissimoOmegaOneMeagre ≤ 2 ^ 𝔠 :=
  card_le_prod erdosNorm
    (by rw [OnePointLindelof.card_eq omegaOne_card_ge_aleph0]; exact omegaOne_card_le_two_to_c)
    Erdos.card_le
theorem isMeagre_univ : IsMeagre (Set.univ : Set FortissimoOmegaOneMeagre) :=
  isMeagre_univ_prod erdosNorm erdos_unbounded Erdos.isMeagre_univ
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set FortissimoOmegaOneMeagre) :=
  not_not_intro isMeagre_univ
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace FortissimoOmegaOneMeagre :=
  not_sigmaCompact_prod erdosNorm erdos_nonneg Erdos.not_sigmaCompactSpace
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace FortissimoOmegaOneMeagre :=
  not_locallyConnected_prod erdosNorm Erdos.not_hasIsolatedPoint

end FortissimoOmegaOneMeagre

/-- Second-category, Lindelöf, non-ccc, sequentially discrete dispersion-point space of
cardinality `2^𝔠` (Row `7968`). -/
abbrev FortissimoOmegaOneBaire : Type :=
  ProdDispersion (OnePointLindelof OmegaOne) ErdosSplit.CompleteErdos completeErdosNorm

namespace FortissimoOmegaOneBaire

private local instance : LindelofSpace (OnePointLindelof OmegaOne × ErdosSplit.CompleteErdos) :=
  OnePointLindelof.lindelofSpace_prod
private local instance :
    SequentiallyDiscreteSpace (OnePointLindelof OmegaOne × ErdosSplit.CompleteErdos) :=
  prod_sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩

instance : Nonempty FortissimoOmegaOneBaire := ⟨NormDispersion.infty _ _⟩
instance : Nontrivial FortissimoOmegaOneBaire :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary _),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space FortissimoOmegaOneBaire := NormDispersion.t2Space _ _
instance : RegularSpace FortissimoOmegaOneBaire :=
  NormDispersion.regularSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : LindelofSpace FortissimoOmegaOneBaire := NormDispersion.lindelofSpace _ _
instance : ParacompactSpace FortissimoOmegaOneBaire :=
  NormDispersion.paracompactSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : NormalSpace FortissimoOmegaOneBaire :=
  NormDispersion.normalSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : SequentiallyDiscreteSpace FortissimoOmegaOneBaire :=
  NormDispersion.sequentiallyDiscreteSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : ConnectedSpace FortissimoOmegaOneBaire :=
  NormDispersion.connectedSpace _ _
    (no_small_clopen_prod completeErdosNorm ErdosSplit.CompleteErdos.no_small_clopen)
theorem hasDispersionPoint : HasDispersionPoint FortissimoOmegaOneBaire :=
  NormDispersion.hasDispersionPoint _ _
    (no_small_clopen_prod completeErdosNorm ErdosSplit.CompleteErdos.no_small_clopen)
theorem not_ccc :
    ¬ ∀ S : Set (Set FortissimoOmegaOneBaire), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_ccc_prodDispersion completeErdosNorm OnePointLindelof.not_ccc
theorem containsBetaNat : ContainsBetaNat FortissimoOmegaOneBaire :=
  containsBetaNat_prod completeErdosNorm ErdosSplit.CompleteErdos.containsBetaNat
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace FortissimoOmegaOneBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace FortissimoOmegaOneBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum FortissimoOmegaOneBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
theorem card_le : #FortissimoOmegaOneBaire ≤ 2 ^ 𝔠 :=
  card_le_prod completeErdosNorm
    (by rw [OnePointLindelof.card_eq omegaOne_card_ge_aleph0]; exact omegaOne_card_le_two_to_c)
    ErdosSplit.CompleteErdos.card_le
theorem secondCategory : ¬ IsMeagre (Set.univ : Set FortissimoOmegaOneBaire) :=
  secondCategory_of_isolated completeErdosNorm
    (OnePointLindelof.isOpen_singleton_pt (⊥ : OmegaOne))
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace FortissimoOmegaOneBaire :=
  not_sigmaCompact_prod completeErdosNorm completeErdos_nonneg
    ErdosSplit.CompleteErdos.not_sigmaCompactSpace
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace FortissimoOmegaOneBaire :=
  not_locallyConnected_prod completeErdosNorm ErdosSplit.CompleteErdos.not_hasIsolatedPoint

end FortissimoOmegaOneBaire

/-! #### 5.4 `FortissimoLargeMeagre` (Row `7760`) & `FortissimoLargeBaire` (Row `7764`) -/

/-- Meagre, Lindelöf, non-ccc, sequentially discrete dispersion-point space of cardinality `> 2^𝔠`
(Row `7760`). -/
abbrev FortissimoLargeMeagre : Type :=
  ProdDispersion (OnePointLindelof (Set (Set ℝ))) Erdos erdosNorm

namespace FortissimoLargeMeagre

private local instance : LindelofSpace (OnePointLindelof (Set (Set ℝ)) × Erdos) :=
  OnePointLindelof.lindelofSpace_prod
private local instance :
    SequentiallyDiscreteSpace (OnePointLindelof (Set (Set ℝ)) × Erdos) :=
  prod_sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩

instance : Nonempty FortissimoLargeMeagre := ⟨NormDispersion.infty _ _⟩
instance : Nontrivial FortissimoLargeMeagre :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary _),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space FortissimoLargeMeagre := NormDispersion.t2Space _ _
instance : RegularSpace FortissimoLargeMeagre :=
  NormDispersion.regularSpace _ _ fun p ↦ erdos_nonneg p.2
instance : LindelofSpace FortissimoLargeMeagre := NormDispersion.lindelofSpace _ _
instance : ParacompactSpace FortissimoLargeMeagre :=
  NormDispersion.paracompactSpace _ _ fun p ↦ erdos_nonneg p.2
instance : NormalSpace FortissimoLargeMeagre :=
  NormDispersion.normalSpace _ _ fun p ↦ erdos_nonneg p.2
instance : SequentiallyDiscreteSpace FortissimoLargeMeagre :=
  NormDispersion.sequentiallyDiscreteSpace _ _ fun p ↦ erdos_nonneg p.2
instance : ConnectedSpace FortissimoLargeMeagre :=
  NormDispersion.connectedSpace _ _ (no_small_clopen_prod erdosNorm Erdos.no_small_clopen)
theorem hasDispersionPoint : HasDispersionPoint FortissimoLargeMeagre :=
  NormDispersion.hasDispersionPoint _ _ (no_small_clopen_prod erdosNorm Erdos.no_small_clopen)
theorem not_ccc :
    ¬ ∀ S : Set (Set FortissimoLargeMeagre), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_ccc_prodDispersion erdosNorm OnePointLindelof.not_ccc
theorem containsBetaNat : ContainsBetaNat FortissimoLargeMeagre :=
  containsBetaNat_prod erdosNorm Erdos.containsBetaNat
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace FortissimoLargeMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace FortissimoLargeMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_card_le_two_to_c : ¬ (#FortissimoLargeMeagre ≤ 2 ^ 𝔠) :=
  not_card_le_prod erdosNorm
    (by rw [OnePointLindelof.card_eq setSetReal_card_ge_aleph0]
        exact setSetReal_not_card_le_two_to_c)
theorem isMeagre_univ : IsMeagre (Set.univ : Set FortissimoLargeMeagre) :=
  isMeagre_univ_prod erdosNorm erdos_unbounded Erdos.isMeagre_univ
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set FortissimoLargeMeagre) :=
  not_not_intro isMeagre_univ
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace FortissimoLargeMeagre :=
  not_sigmaCompact_prod erdosNorm erdos_nonneg Erdos.not_sigmaCompactSpace
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace FortissimoLargeMeagre :=
  not_locallyConnected_prod erdosNorm Erdos.not_hasIsolatedPoint

end FortissimoLargeMeagre

/-- Second-category, Lindelöf, non-ccc, sequentially discrete dispersion-point space of
cardinality `> 2^𝔠` (Row `7764`). -/
abbrev FortissimoLargeBaire : Type :=
  ProdDispersion (OnePointLindelof (Set (Set ℝ))) ErdosSplit.CompleteErdos completeErdosNorm

namespace FortissimoLargeBaire

private local instance :
    LindelofSpace (OnePointLindelof (Set (Set ℝ)) × ErdosSplit.CompleteErdos) :=
  OnePointLindelof.lindelofSpace_prod
private local instance :
    SequentiallyDiscreteSpace (OnePointLindelof (Set (Set ℝ)) × ErdosSplit.CompleteErdos) :=
  prod_sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩

instance : Nonempty FortissimoLargeBaire := ⟨NormDispersion.infty _ _⟩
instance : Nontrivial FortissimoLargeBaire :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary _),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space FortissimoLargeBaire := NormDispersion.t2Space _ _
instance : RegularSpace FortissimoLargeBaire :=
  NormDispersion.regularSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : LindelofSpace FortissimoLargeBaire := NormDispersion.lindelofSpace _ _
instance : ParacompactSpace FortissimoLargeBaire :=
  NormDispersion.paracompactSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : NormalSpace FortissimoLargeBaire :=
  NormDispersion.normalSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : SequentiallyDiscreteSpace FortissimoLargeBaire :=
  NormDispersion.sequentiallyDiscreteSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : ConnectedSpace FortissimoLargeBaire :=
  NormDispersion.connectedSpace _ _
    (no_small_clopen_prod completeErdosNorm ErdosSplit.CompleteErdos.no_small_clopen)
theorem hasDispersionPoint : HasDispersionPoint FortissimoLargeBaire :=
  NormDispersion.hasDispersionPoint _ _
    (no_small_clopen_prod completeErdosNorm ErdosSplit.CompleteErdos.no_small_clopen)
theorem not_ccc :
    ¬ ∀ S : Set (Set FortissimoLargeBaire), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_ccc_prodDispersion completeErdosNorm OnePointLindelof.not_ccc
theorem containsBetaNat : ContainsBetaNat FortissimoLargeBaire :=
  containsBetaNat_prod completeErdosNorm ErdosSplit.CompleteErdos.containsBetaNat
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace FortissimoLargeBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace FortissimoLargeBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_card_le_two_to_c : ¬ (#FortissimoLargeBaire ≤ 2 ^ 𝔠) :=
  not_card_le_prod completeErdosNorm
    (by rw [OnePointLindelof.card_eq setSetReal_card_ge_aleph0]
        exact setSetReal_not_card_le_two_to_c)
theorem secondCategory : ¬ IsMeagre (Set.univ : Set FortissimoLargeBaire) :=
  secondCategory_of_isolated completeErdosNorm
    (OnePointLindelof.isOpen_singleton_pt (∅ : Set (Set ℝ)))
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace FortissimoLargeBaire :=
  not_sigmaCompact_prod completeErdosNorm completeErdos_nonneg
    ErdosSplit.CompleteErdos.not_sigmaCompactSpace
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace FortissimoLargeBaire :=
  not_locallyConnected_prod completeErdosNorm ErdosSplit.CompleteErdos.not_hasIsolatedPoint

end FortissimoLargeBaire

/-! #### 5.5 `DiscreteOmegaOneMeagre` (Row `7962`) & `DiscreteOmegaOneBaire` (Row `7966`) -/

/-- Meagre, non-Lindelöf, paracompact Hausdorff, sequentially discrete dispersion-point space of
cardinality `2^𝔠` (Row `7962`). -/
abbrev DiscreteOmegaOneMeagre : Type :=
  ProdDispersion (DiscreteSpace OmegaOne) Erdos erdosNorm

namespace DiscreteOmegaOneMeagre

private local instance : SequentiallyDiscreteSpace (DiscreteSpace OmegaOne × Erdos) :=
  prod_sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩
private local instance : Uncountable (DiscreteSpace OmegaOne) :=
  Function.Injective.uncountable (f := DiscreteSpace.mk) fun _ _ h ↦
    congrArg DiscreteSpace.val h

instance : Nonempty DiscreteOmegaOneMeagre := ⟨NormDispersion.infty _ _⟩
instance : Nontrivial DiscreteOmegaOneMeagre :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary _),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space DiscreteOmegaOneMeagre := NormDispersion.t2Space _ _
instance : RegularSpace DiscreteOmegaOneMeagre :=
  NormDispersion.regularSpace _ _ fun p ↦ erdos_nonneg p.2
instance : ParacompactSpace DiscreteOmegaOneMeagre :=
  paracompactSpace_of_discrete erdosNorm erdos_nonneg
instance : NormalSpace DiscreteOmegaOneMeagre := normalSpace_of_paracompactSpace_of_t2Space
instance : SequentiallyDiscreteSpace DiscreteOmegaOneMeagre :=
  NormDispersion.sequentiallyDiscreteSpace _ _ fun p ↦ erdos_nonneg p.2
instance : ConnectedSpace DiscreteOmegaOneMeagre :=
  NormDispersion.connectedSpace _ _ (no_small_clopen_prod erdosNorm Erdos.no_small_clopen)
theorem hasDispersionPoint : HasDispersionPoint DiscreteOmegaOneMeagre :=
  NormDispersion.hasDispersionPoint _ _ (no_small_clopen_prod erdosNorm Erdos.no_small_clopen)
theorem not_lindelofSpace : ¬ LindelofSpace DiscreteOmegaOneMeagre :=
  let ⟨b₀, hb₀⟩ := erdos_exists_norm_zero
  not_lindelof_of_discrete erdosNorm b₀ hb₀
theorem not_ccc :
    ¬ ∀ S : Set (Set DiscreteOmegaOneMeagre), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_ccc_prodDispersion erdosNorm DiscreteSpace.not_ccc
theorem containsBetaNat : ContainsBetaNat DiscreteOmegaOneMeagre :=
  containsBetaNat_prod erdosNorm Erdos.containsBetaNat
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace DiscreteOmegaOneMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace DiscreteOmegaOneMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum DiscreteOmegaOneMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
theorem card_le : #DiscreteOmegaOneMeagre ≤ 2 ^ 𝔠 :=
  card_le_prod erdosNorm (by rw [DiscreteSpace.card_eq]; exact omegaOne_card_le_two_to_c)
    Erdos.card_le
theorem isMeagre_univ : IsMeagre (Set.univ : Set DiscreteOmegaOneMeagre) :=
  isMeagre_univ_prod erdosNorm erdos_unbounded Erdos.isMeagre_univ
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set DiscreteOmegaOneMeagre) :=
  not_not_intro isMeagre_univ
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace DiscreteOmegaOneMeagre :=
  not_locallyConnected_prod erdosNorm Erdos.not_hasIsolatedPoint

end DiscreteOmegaOneMeagre

/-- Second-category, non-Lindelöf, paracompact Hausdorff, sequentially discrete dispersion-point
space of cardinality `2^𝔠` (Row `7966`). -/
abbrev DiscreteOmegaOneBaire : Type :=
  ProdDispersion (DiscreteSpace OmegaOne) ErdosSplit.CompleteErdos completeErdosNorm

namespace DiscreteOmegaOneBaire

private local instance :
    SequentiallyDiscreteSpace (DiscreteSpace OmegaOne × ErdosSplit.CompleteErdos) :=
  prod_sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩
private local instance : Uncountable (DiscreteSpace OmegaOne) :=
  Function.Injective.uncountable (f := DiscreteSpace.mk) fun _ _ h ↦
    congrArg DiscreteSpace.val h

instance : Nonempty DiscreteOmegaOneBaire := ⟨NormDispersion.infty _ _⟩
instance : Nontrivial DiscreteOmegaOneBaire :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary _),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space DiscreteOmegaOneBaire := NormDispersion.t2Space _ _
instance : RegularSpace DiscreteOmegaOneBaire :=
  NormDispersion.regularSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : ParacompactSpace DiscreteOmegaOneBaire :=
  paracompactSpace_of_discrete completeErdosNorm completeErdos_nonneg
instance : NormalSpace DiscreteOmegaOneBaire := normalSpace_of_paracompactSpace_of_t2Space
instance : SequentiallyDiscreteSpace DiscreteOmegaOneBaire :=
  NormDispersion.sequentiallyDiscreteSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : ConnectedSpace DiscreteOmegaOneBaire :=
  NormDispersion.connectedSpace _ _
    (no_small_clopen_prod completeErdosNorm ErdosSplit.CompleteErdos.no_small_clopen)
theorem hasDispersionPoint : HasDispersionPoint DiscreteOmegaOneBaire :=
  NormDispersion.hasDispersionPoint _ _
    (no_small_clopen_prod completeErdosNorm ErdosSplit.CompleteErdos.no_small_clopen)
theorem not_lindelofSpace : ¬ LindelofSpace DiscreteOmegaOneBaire :=
  let ⟨b₀, hb₀⟩ := completeErdos_exists_norm_zero
  not_lindelof_of_discrete completeErdosNorm b₀ hb₀
theorem not_ccc :
    ¬ ∀ S : Set (Set DiscreteOmegaOneBaire), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_ccc_prodDispersion completeErdosNorm DiscreteSpace.not_ccc
theorem containsBetaNat : ContainsBetaNat DiscreteOmegaOneBaire :=
  containsBetaNat_prod completeErdosNorm ErdosSplit.CompleteErdos.containsBetaNat
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace DiscreteOmegaOneBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace DiscreteOmegaOneBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum DiscreteOmegaOneBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
theorem card_le : #DiscreteOmegaOneBaire ≤ 2 ^ 𝔠 :=
  card_le_prod completeErdosNorm (by rw [DiscreteSpace.card_eq]; exact omegaOne_card_le_two_to_c)
    ErdosSplit.CompleteErdos.card_le
theorem secondCategory : ¬ IsMeagre (Set.univ : Set DiscreteOmegaOneBaire) :=
  secondCategory_of_isolated completeErdosNorm (isOpen_discrete ({⟨(⊥ : OmegaOne)⟩} : Set _))
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace DiscreteOmegaOneBaire :=
  not_locallyConnected_prod completeErdosNorm ErdosSplit.CompleteErdos.not_hasIsolatedPoint

end DiscreteOmegaOneBaire

/-! #### 5.6 `DiscreteLargeMeagre` (Row `7758`) & `DiscreteLargeBaire` (Row `7762`) -/

/-- Meagre, non-Lindelöf, paracompact Hausdorff, sequentially discrete dispersion-point space of
cardinality `> 2^𝔠` (Row `7758`). -/
abbrev DiscreteLargeMeagre : Type :=
  ProdDispersion (DiscreteSpace (Set (Set ℝ))) Erdos erdosNorm

namespace DiscreteLargeMeagre

private local instance : SequentiallyDiscreteSpace (DiscreteSpace (Set (Set ℝ)) × Erdos) :=
  prod_sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩
private local instance : Uncountable (DiscreteSpace (Set (Set ℝ))) :=
  Function.Injective.uncountable (f := DiscreteSpace.mk) fun _ _ h ↦
    congrArg DiscreteSpace.val h

instance : Nonempty DiscreteLargeMeagre := ⟨NormDispersion.infty _ _⟩
instance : Nontrivial DiscreteLargeMeagre :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary _),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space DiscreteLargeMeagre := NormDispersion.t2Space _ _
instance : RegularSpace DiscreteLargeMeagre :=
  NormDispersion.regularSpace _ _ fun p ↦ erdos_nonneg p.2
instance : ParacompactSpace DiscreteLargeMeagre :=
  paracompactSpace_of_discrete erdosNorm erdos_nonneg
instance : NormalSpace DiscreteLargeMeagre := normalSpace_of_paracompactSpace_of_t2Space
instance : SequentiallyDiscreteSpace DiscreteLargeMeagre :=
  NormDispersion.sequentiallyDiscreteSpace _ _ fun p ↦ erdos_nonneg p.2
instance : ConnectedSpace DiscreteLargeMeagre :=
  NormDispersion.connectedSpace _ _ (no_small_clopen_prod erdosNorm Erdos.no_small_clopen)
theorem hasDispersionPoint : HasDispersionPoint DiscreteLargeMeagre :=
  NormDispersion.hasDispersionPoint _ _ (no_small_clopen_prod erdosNorm Erdos.no_small_clopen)
theorem not_lindelofSpace : ¬ LindelofSpace DiscreteLargeMeagre :=
  let ⟨b₀, hb₀⟩ := erdos_exists_norm_zero
  not_lindelof_of_discrete erdosNorm b₀ hb₀
theorem not_ccc :
    ¬ ∀ S : Set (Set DiscreteLargeMeagre), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_ccc_prodDispersion erdosNorm DiscreteSpace.not_ccc
theorem containsBetaNat : ContainsBetaNat DiscreteLargeMeagre :=
  containsBetaNat_prod erdosNorm Erdos.containsBetaNat
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace DiscreteLargeMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace DiscreteLargeMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_card_le_two_to_c : ¬ (#DiscreteLargeMeagre ≤ 2 ^ 𝔠) :=
  not_card_le_prod erdosNorm
    (by rw [DiscreteSpace.card_eq]; exact setSetReal_not_card_le_two_to_c)
theorem isMeagre_univ : IsMeagre (Set.univ : Set DiscreteLargeMeagre) :=
  isMeagre_univ_prod erdosNorm erdos_unbounded Erdos.isMeagre_univ
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set DiscreteLargeMeagre) :=
  not_not_intro isMeagre_univ
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace DiscreteLargeMeagre :=
  not_locallyConnected_prod erdosNorm Erdos.not_hasIsolatedPoint

end DiscreteLargeMeagre

/-- Second-category, non-Lindelöf, paracompact Hausdorff, sequentially discrete dispersion-point
space of cardinality `> 2^𝔠` (Row `7762`). -/
abbrev DiscreteLargeBaire : Type :=
  ProdDispersion (DiscreteSpace (Set (Set ℝ))) ErdosSplit.CompleteErdos completeErdosNorm

namespace DiscreteLargeBaire

private local instance :
    SequentiallyDiscreteSpace (DiscreteSpace (Set (Set ℝ)) × ErdosSplit.CompleteErdos) :=
  prod_sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩
private local instance : Uncountable (DiscreteSpace (Set (Set ℝ))) :=
  Function.Injective.uncountable (f := DiscreteSpace.mk) fun _ _ h ↦
    congrArg DiscreteSpace.val h

instance : Nonempty DiscreteLargeBaire := ⟨NormDispersion.infty _ _⟩
instance : Nontrivial DiscreteLargeBaire :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary _),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space DiscreteLargeBaire := NormDispersion.t2Space _ _
instance : RegularSpace DiscreteLargeBaire :=
  NormDispersion.regularSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : ParacompactSpace DiscreteLargeBaire :=
  paracompactSpace_of_discrete completeErdosNorm completeErdos_nonneg
instance : NormalSpace DiscreteLargeBaire := normalSpace_of_paracompactSpace_of_t2Space
instance : SequentiallyDiscreteSpace DiscreteLargeBaire :=
  NormDispersion.sequentiallyDiscreteSpace _ _ fun p ↦ completeErdos_nonneg p.2
instance : ConnectedSpace DiscreteLargeBaire :=
  NormDispersion.connectedSpace _ _
    (no_small_clopen_prod completeErdosNorm ErdosSplit.CompleteErdos.no_small_clopen)
theorem hasDispersionPoint : HasDispersionPoint DiscreteLargeBaire :=
  NormDispersion.hasDispersionPoint _ _
    (no_small_clopen_prod completeErdosNorm ErdosSplit.CompleteErdos.no_small_clopen)
theorem not_lindelofSpace : ¬ LindelofSpace DiscreteLargeBaire :=
  let ⟨b₀, hb₀⟩ := completeErdos_exists_norm_zero
  not_lindelof_of_discrete completeErdosNorm b₀ hb₀
theorem not_ccc :
    ¬ ∀ S : Set (Set DiscreteLargeBaire), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_ccc_prodDispersion completeErdosNorm DiscreteSpace.not_ccc
theorem containsBetaNat : ContainsBetaNat DiscreteLargeBaire :=
  containsBetaNat_prod completeErdosNorm ErdosSplit.CompleteErdos.containsBetaNat
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace DiscreteLargeBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace DiscreteLargeBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_card_le_two_to_c : ¬ (#DiscreteLargeBaire ≤ 2 ^ 𝔠) :=
  not_card_le_prod completeErdosNorm
    (by rw [DiscreteSpace.card_eq]; exact setSetReal_not_card_le_two_to_c)
theorem secondCategory : ¬ IsMeagre (Set.univ : Set DiscreteLargeBaire) :=
  secondCategory_of_isolated completeErdosNorm
    (isOpen_discrete ({⟨(∅ : Set (Set ℝ))⟩} : Set _))
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace DiscreteLargeBaire :=
  not_locallyConnected_prod completeErdosNorm ErdosSplit.CompleteErdos.not_hasIsolatedPoint

end DiscreteLargeBaire

/-! ### 6. `DoubleMeagre` (Row `3184`) and `DoubleBaire` (Row `3185`) -/

private theorem wedge_hasCountableDispersionSet_self {B : Type} [TopologicalSpace B] [T2Space B]
    [TotallyDisconnectedSpace B] (ν : C(B, ℝ)) (x₀ : B) :
    HasCountableDispersionSet
      (WedgeAt (NormDispersion.Space B ν) (NormDispersion.Space B ν)
        (NormDispersion.embed B ν x₀) (NormDispersion.embed B ν x₀)) := by
  let X := NormDispersion.Space B ν
  have : T2Space X := NormDispersion.t2Space B ν
  let p₀ : X := NormDispersion.embed B ν x₀
  let D : Set (WedgeAt X X p₀ p₀) :=
    {WedgeAt.glue, WedgeAt.inl (NormDispersion.infty B ν), WedgeAt.inr (NormDispersion.infty B ν)}
  refine ⟨D, ((countable_singleton _).insert _).insert _, ?_⟩
  intro s hsD hsconn
  have hsub_lr : s ⊆ {q : WedgeAt X X p₀ p₀ | q ≠ WedgeAt.glue} := fun q hq hglue ↦
    hsD hq (by rw [hglue]; exact Or.inl rfl)
  let L : Set (WedgeAt X X p₀ p₀) := range fun p : {x : X // x ≠ p₀} ↦ WedgeAt.left p
  let R : Set (WedgeAt X X p₀ p₀) := range fun p : {x : X // x ≠ p₀} ↦ WedgeAt.right p
  have hLo : IsOpen L := by
    have : L = WedgeAt.inl '' ({p₀}ᶜ : Set X) := by
      ext q; cases q with
      | glue =>
        simp only [L, mem_range, mem_image, mem_compl_iff, mem_singleton_iff]
        exact ⟨fun ⟨_, h⟩ ↦ (by cases h),
          fun ⟨x, hx, h⟩ ↦ by rw [WedgeAt.inl_of_ne hx] at h; cases h⟩
      | left x =>
        simp only [L, mem_range, mem_image, mem_compl_iff, mem_singleton_iff]
        exact ⟨fun _ ↦ ⟨x.val, x.property, WedgeAt.inl_of_ne x.property⟩, fun _ ↦ ⟨x, rfl⟩⟩
      | right y =>
        simp only [L, mem_range, mem_image, mem_compl_iff, mem_singleton_iff]
        exact ⟨fun ⟨_, h⟩ ↦ (by cases h),
          fun ⟨x, hx, h⟩ ↦ by rw [WedgeAt.inl_of_ne hx] at h; cases h⟩
    rw [this]
    exact WedgeAt.isOpen_image_inl_of_notMem isOpen_compl_singleton (fun h ↦ h rfl)
  have hRo : IsOpen R := by
    have : R = WedgeAt.inr '' ({p₀}ᶜ : Set X) := by
      ext q; cases q with
      | glue =>
        simp only [R, mem_range, mem_image, mem_compl_iff, mem_singleton_iff]
        exact ⟨fun ⟨_, h⟩ ↦ (by cases h),
          fun ⟨y, hy, h⟩ ↦ by rw [WedgeAt.inr_of_ne hy] at h; cases h⟩
      | left x =>
        simp only [R, mem_range, mem_image, mem_compl_iff, mem_singleton_iff]
        exact ⟨fun ⟨_, h⟩ ↦ (by cases h),
          fun ⟨y, hy, h⟩ ↦ by rw [WedgeAt.inr_of_ne hy] at h; cases h⟩
      | right y =>
        simp only [R, mem_range, mem_image, mem_compl_iff, mem_singleton_iff]
        exact ⟨fun _ ↦ ⟨y.val, y.property, WedgeAt.inr_of_ne y.property⟩, fun _ ↦ ⟨y, rfl⟩⟩
    rw [this]
    exact WedgeAt.isOpen_image_inr_of_notMem isOpen_compl_singleton (fun h ↦ h rfl)
  have hLR_cov : s ⊆ L ∪ R := fun q hq ↦ by
    cases q with
    | glue => exact (hsub_lr hq rfl).elim
    | left x => exact Or.inl ⟨x, rfl⟩
    | right y => exact Or.inr ⟨y, rfl⟩
  have hLR_disj : L ∩ R = ∅ := by
    ext q; simp only [mem_inter_iff, mem_empty_iff_false, iff_false]
    rintro ⟨⟨_, h1⟩, ⟨_, h2⟩⟩
    rw [← h1] at h2; cases h2
  rcases hsconn.subset_or_subset hLo hRo (Set.disjoint_iff_inter_eq_empty.mpr hLR_disj) hLR_cov with
    hsL | hsR
  · have himg : WedgeAt.retractLeft '' s ⊆ range (NormDispersion.embed B ν) := by
      rintro _ ⟨q, hq, rfl⟩
      obtain ⟨⟨x, hx⟩, rfl⟩ := hsL hq
      cases x with
      | mk o =>
        cases o with
        | none =>
          exfalso
          apply hsD hq
          exact Or.inr (Or.inl (WedgeAt.inl_of_ne hx).symm)
        | some b => exact mem_range_self b
    have hpre : IsPreconnected (NormDispersion.embed B ν ⁻¹' (WedgeAt.retractLeft '' s)) := by
      rw [← (NormDispersion.isOpenEmbedding_embed B ν).isInducing.isPreconnected_image,
        image_preimage_eq_iff.mpr himg]
      exact hsconn.image _ WedgeAt.continuous_retractLeft.continuousOn
    have hss := TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre
    intro q₁ hq₁ q₂ hq₂
    obtain ⟨⟨x₁, hx₁⟩, rfl⟩ := hsL hq₁
    obtain ⟨⟨x₂, hx₂⟩, rfl⟩ := hsL hq₂
    obtain ⟨b₁, hb₁⟩ := himg ⟨_, hq₁, rfl⟩
    obtain ⟨b₂, hb₂⟩ := himg ⟨_, hq₂, rfl⟩
    have hb12 : b₁ = b₂ := hss
      (show NormDispersion.embed B ν b₁ ∈ WedgeAt.retractLeft '' s by
        rw [hb₁]; exact ⟨_, hq₁, rfl⟩)
      (show NormDispersion.embed B ν b₂ ∈ WedgeAt.retractLeft '' s by
        rw [hb₂]; exact ⟨_, hq₂, rfl⟩)
    have hx12 : x₁ = x₂ := hb₁.symm.trans ((congrArg (NormDispersion.embed B ν) hb12).trans hb₂)
    subst hx12; rfl
  · have himg : WedgeAt.retractRight '' s ⊆ range (NormDispersion.embed B ν) := by
      rintro _ ⟨q, hq, rfl⟩
      obtain ⟨⟨y, hy⟩, rfl⟩ := hsR hq
      cases y with
      | mk o =>
        cases o with
        | none =>
          exfalso
          apply hsD hq
          exact Or.inr (Or.inr (WedgeAt.inr_of_ne hy).symm)
        | some b => exact mem_range_self b
    have hpre : IsPreconnected (NormDispersion.embed B ν ⁻¹' (WedgeAt.retractRight '' s)) := by
      rw [← (NormDispersion.isOpenEmbedding_embed B ν).isInducing.isPreconnected_image,
        image_preimage_eq_iff.mpr himg]
      exact hsconn.image _ WedgeAt.continuous_retractRight.continuousOn
    have hss := TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre
    intro q₁ hq₁ q₂ hq₂
    obtain ⟨⟨y₁, hy₁⟩, rfl⟩ := hsR hq₁
    obtain ⟨⟨y₂, hy₂⟩, rfl⟩ := hsR hq₂
    obtain ⟨b₁, hb₁⟩ := himg ⟨_, hq₁, rfl⟩
    obtain ⟨b₂, hb₂⟩ := himg ⟨_, hq₂, rfl⟩
    have hb12 : b₁ = b₂ := hss
      (show NormDispersion.embed B ν b₁ ∈ WedgeAt.retractRight '' s by
        rw [hb₁]; exact ⟨_, hq₁, rfl⟩)
      (show NormDispersion.embed B ν b₂ ∈ WedgeAt.retractRight '' s by
        rw [hb₂]; exact ⟨_, hq₂, rfl⟩)
    have hy12 : y₁ = y₂ := hb₁.symm.trans ((congrArg (NormDispersion.embed B ν) hb12).trans hb₂)
    subst hy12; rfl

/-- Chosen basepoint in `Erdos`. -/
def baseErdos : Erdos := Classical.arbitrary Erdos

/-- Chosen basepoint in `ErdosSplit.CompleteErdos`. -/
def baseCompleteErdos : ErdosSplit.CompleteErdos := Classical.arbitrary ErdosSplit.CompleteErdos

/-- Meagre, Lindelöf, separable, paracompact Hausdorff, sequentially discrete, connected,
non-biconnected space with a countable dispersion set (Row `3184`). -/
abbrev DoubleMeagre : Type :=
  WedgeAt DispersionMeagre DispersionMeagre
    (NormDispersion.embed Erdos erdosNorm baseErdos)
    (NormDispersion.embed Erdos erdosNorm baseErdos)

namespace DoubleMeagre

private abbrev bp : DispersionMeagre := NormDispersion.embed Erdos erdosNorm baseErdos

instance : Nonempty DoubleMeagre := ⟨WedgeAt.glue⟩
instance : Nontrivial DoubleMeagre :=
  ⟨WedgeAt.glue, WedgeAt.inl (NormDispersion.infty _ _), fun h ↦ by
    have hne : NormDispersion.infty Erdos erdosNorm ≠ bp :=
      fun h' ↦ NormDispersion.embed_ne_infty Erdos erdosNorm baseErdos h'.symm
    rw [WedgeAt.inl_of_ne hne] at h; cases h⟩
instance : T2Space DoubleMeagre :=
  (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
instance : RegularSpace DoubleMeagre :=
  (WedgeAt.regularSpace_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, inferInstance⟩
instance : LindelofSpace DoubleMeagre :=
  WedgeAt.lindelofSpace_iff.mpr ⟨inferInstance, inferInstance⟩
instance : ParacompactSpace DoubleMeagre := paracompactSpace_of_regularSpace_of_lindelofSpace
instance : NormalSpace DoubleMeagre := normalSpace_of_paracompactSpace_of_t2Space
instance : SeparableSpace DoubleMeagre :=
  WedgeAt.separableSpace_iff.mpr ⟨inferInstance, inferInstance⟩
instance : ConnectedSpace DoubleMeagre :=
  have : PreconnectedSpace DoubleMeagre :=
    WedgeAt.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  ⟨inferInstance⟩
instance : SequentiallyDiscreteSpace DoubleMeagre :=
  (WedgeAt.sequentiallyDiscreteSpace_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, inferInstance⟩
theorem hasCountableDispersionSet : HasCountableDispersionSet DoubleMeagre :=
  wedge_hasCountableDispersionSet_self erdosNorm baseErdos
theorem not_biconnectedSpace : ¬ BiconnectedSpace DoubleMeagre :=
  not_biconnected_wedge_self erdosNorm Erdos.no_small_clopen baseErdos
theorem containsBetaNat : ContainsBetaNat DoubleMeagre := by
  obtain ⟨e, he⟩ := DispersionMeagre.containsBetaNat.out
  exact ⟨⟨WedgeAt.inl ∘ e,
    (WedgeAt.isClosedEmbedding_inl (x₀ := bp) isClosed_singleton).isEmbedding.comp he⟩⟩
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace DoubleMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace DoubleMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum DoubleMeagre :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
theorem card_le : #DoubleMeagre ≤ 2 ^ 𝔠 := by
  have h1 : #DoubleMeagre ≤ #(DispersionMeagre ⊕ DispersionMeagre) := by
    let f : DispersionMeagre ⊕ DispersionMeagre → DoubleMeagre :=
      Sum.elim WedgeAt.inl WedgeAt.inr
    have hsurj : Function.Surjective f := fun q ↦ by
      cases q with
      | glue => exact ⟨Sum.inl bp, WedgeAt.inl_base⟩
      | left x => exact ⟨Sum.inl x.val, WedgeAt.inl_of_ne x.property⟩
      | right y => exact ⟨Sum.inr y.val, WedgeAt.inr_of_ne y.property⟩
    exact Cardinal.mk_le_of_surjective hsurj
  refine h1.trans ?_
  rw [Cardinal.mk_sum, Cardinal.lift_id]
  exact (add_le_add DispersionMeagre.card_le DispersionMeagre.card_le).trans
    (Cardinal.add_le_of_le (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)
      le_rfl le_rfl)
theorem isMeagre_univ : IsMeagre (Set.univ : Set DoubleMeagre) := by
  rw [← WedgeAt.range_inl_union_range_inr (x₀ := bp) (y₀ := bp), ← image_univ, ← image_univ]
  have hl := WedgeAt.isClosedEmbedding_inl (X := DispersionMeagre) (Y := DispersionMeagre)
    (x₀ := bp) (y₀ := bp) isClosed_singleton
  have hr := WedgeAt.isClosedEmbedding_inr (X := DispersionMeagre) (Y := DispersionMeagre)
    (x₀ := bp) (y₀ := bp) isClosed_singleton
  exact (hl.isEmbedding.isInducing.isMeagre_image DispersionMeagre.isMeagre_univ).union
    (hr.isEmbedding.isInducing.isMeagre_image DispersionMeagre.isMeagre_univ)
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set DoubleMeagre) :=
  not_not_intro isMeagre_univ
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace DoubleMeagre := fun _ ↦
  DispersionMeagre.not_sigmaCompactSpace
    ((WedgeAt.isClosedEmbedding_inl (x₀ := bp) (y₀ := bp) isClosed_singleton).sigmaCompactSpace)
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace DoubleMeagre := fun hlc ↦
  DispersionMeagre.not_locallyConnectedSpace
    ((WedgeAt.locallyConnectedSpace_iff isClosed_singleton isClosed_singleton).mp hlc).1

end DoubleMeagre

/-- Second-category (Baire), Lindelöf, separable, paracompact Hausdorff, sequentially discrete,
connected, non-biconnected space with a countable dispersion set (Row `3185`). -/
abbrev DoubleBaire : Type :=
  WedgeAt DispersionBaire DispersionBaire
    (NormDispersion.embed ErdosSplit.CompleteErdos completeErdosNorm baseCompleteErdos)
    (NormDispersion.embed ErdosSplit.CompleteErdos completeErdosNorm baseCompleteErdos)

namespace DoubleBaire

private abbrev bp : DispersionBaire :=
  NormDispersion.embed ErdosSplit.CompleteErdos completeErdosNorm baseCompleteErdos

instance : Nonempty DoubleBaire := ⟨WedgeAt.glue⟩
instance : Nontrivial DoubleBaire :=
  ⟨WedgeAt.glue, WedgeAt.inl (NormDispersion.infty _ _), fun h ↦ by
    have hne : NormDispersion.infty ErdosSplit.CompleteErdos completeErdosNorm ≠ bp :=
      fun h' ↦ NormDispersion.embed_ne_infty ErdosSplit.CompleteErdos completeErdosNorm
        baseCompleteErdos h'.symm
    rw [WedgeAt.inl_of_ne hne] at h; cases h⟩
instance : T2Space DoubleBaire :=
  (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
instance : RegularSpace DoubleBaire :=
  (WedgeAt.regularSpace_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, inferInstance⟩
instance : LindelofSpace DoubleBaire :=
  WedgeAt.lindelofSpace_iff.mpr ⟨inferInstance, inferInstance⟩
instance : ParacompactSpace DoubleBaire := paracompactSpace_of_regularSpace_of_lindelofSpace
instance : NormalSpace DoubleBaire := normalSpace_of_paracompactSpace_of_t2Space
instance : SeparableSpace DoubleBaire :=
  WedgeAt.separableSpace_iff.mpr ⟨inferInstance, inferInstance⟩
instance : ConnectedSpace DoubleBaire :=
  have : PreconnectedSpace DoubleBaire :=
    WedgeAt.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  ⟨inferInstance⟩
instance : SequentiallyDiscreteSpace DoubleBaire :=
  (WedgeAt.sequentiallyDiscreteSpace_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, inferInstance⟩
theorem hasCountableDispersionSet : HasCountableDispersionSet DoubleBaire :=
  wedge_hasCountableDispersionSet_self completeErdosNorm baseCompleteErdos
theorem not_biconnectedSpace : ¬ BiconnectedSpace DoubleBaire :=
  not_biconnected_wedge_self completeErdosNorm
    ErdosSplit.CompleteErdos.no_small_clopen baseCompleteErdos
theorem containsBetaNat : ContainsBetaNat DoubleBaire := by
  obtain ⟨e, he⟩ := DispersionBaire.containsBetaNat.out
  exact ⟨⟨WedgeAt.inl ∘ e,
    (WedgeAt.isClosedEmbedding_inl (x₀ := bp) isClosed_singleton).isEmbedding.comp he⟩⟩
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace DoubleBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_completelyNormal
theorem not_countablyTightSpace : ¬ CountablyTightSpace DoubleBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_countablyTight
theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum DoubleBaire :=
  letI := containsBetaNat; CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
theorem card_le : #DoubleBaire ≤ 2 ^ 𝔠 := by
  have h1 : #DoubleBaire ≤ #(DispersionBaire ⊕ DispersionBaire) := by
    let f : DispersionBaire ⊕ DispersionBaire → DoubleBaire :=
      Sum.elim WedgeAt.inl WedgeAt.inr
    have hsurj : Function.Surjective f := fun q ↦ by
      cases q with
      | glue => exact ⟨Sum.inl bp, WedgeAt.inl_base⟩
      | left x => exact ⟨Sum.inl x.val, WedgeAt.inl_of_ne x.property⟩
      | right y => exact ⟨Sum.inr y.val, WedgeAt.inr_of_ne y.property⟩
    exact Cardinal.mk_le_of_surjective hsurj
  refine h1.trans ?_
  rw [Cardinal.mk_sum, Cardinal.lift_id]
  exact (add_le_add DispersionBaire.card_le DispersionBaire.card_le).trans
    (Cardinal.add_le_of_le (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)
      le_rfl le_rfl)
theorem secondCategory : ¬ IsMeagre (Set.univ : Set DoubleBaire) := by
  intro hm
  let f : ({bp}ᶜ : Set DispersionBaire) → DoubleBaire := WedgeAt.inl ∘ Subtype.val
  have hf_open : IsOpenEmbedding f := by
    have hsub : IsEmbedding (Subtype.val : ({bp}ᶜ : Set DispersionBaire) → DispersionBaire) :=
      IsEmbedding.subtypeVal
    have he := (WedgeAt.isClosedEmbedding_inl (X := DispersionBaire) (Y := DispersionBaire)
      (x₀ := bp) (y₀ := bp) isClosed_singleton).isEmbedding.comp hsub
    refine ⟨he, ?_⟩
    have hr : range f = WedgeAt.inl '' ({bp}ᶜ : Set DispersionBaire) := by
      ext q; simp only [mem_range, Function.comp_apply, Subtype.exists, mem_compl_iff,
          mem_singleton_iff, exists_prop, mem_image, f]
    rw [hr]
    exact WedgeAt.isOpen_image_inl_of_notMem isOpen_compl_singleton (fun h ↦ h rfl)
  have hm_sub : IsMeagre (Set.univ : Set ({bp}ᶜ : Set DispersionBaire)) := by
    have : (Set.univ : Set ({bp}ᶜ : Set DispersionBaire)) =
        f ⁻¹' (Set.univ : Set DoubleBaire) := rfl
    rw [this]
    exact hm.preimage_of_isOpenMap hf_open.continuous hf_open.isOpenMap
  have hm_compl : IsMeagre ({bp}ᶜ : Set DispersionBaire) := by
    have hsub : IsEmbedding (Subtype.val : ({bp}ᶜ : Set DispersionBaire) → DispersionBaire) :=
      IsEmbedding.subtypeVal
    have := hsub.isInducing.isMeagre_image hm_sub
    simpa only [image_univ, Subtype.range_coe_subtype, ofPred_mem_eq] using this
  have hnd_bp : IsNowhereDense ({bp} : Set DispersionBaire) := by
    change interior (closure ({bp} : Set DispersionBaire)) = ∅
    rw [isClosed_singleton.closure_eq]
    by_contra hne
    obtain ⟨z, hz⟩ := ne_empty_iff_nonempty.mp hne
    have hz_eq : z = bp := interior_subset hz
    subst hz_eq
    have hopen : IsOpen ({bp} : Set DispersionBaire) := by
      have hsub : interior ({bp} : Set DispersionBaire) = {bp} :=
        Subset.antisymm interior_subset (singleton_subset_iff.mpr hz)
      rw [← hsub]; exact isOpen_interior
    rcases isClopen_iff.mp ⟨isClosed_singleton, hopen⟩ with he | hu
    · exact (singleton_nonempty bp).ne_empty he
    · obtain ⟨y, hy⟩ := exists_ne bp
      exact hy (mem_singleton_iff.mp (hu ▸ mem_univ y))
  have hm_univ : IsMeagre (Set.univ : Set DispersionBaire) := by
    rw [← compl_union_self ({bp} : Set DispersionBaire)]
    exact hm_compl.union hnd_bp.isMeagre
  exact DispersionBaire.secondCategory hm_univ
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace DoubleBaire := fun _ ↦
  DispersionBaire.not_sigmaCompactSpace
    ((WedgeAt.isClosedEmbedding_inl (x₀ := bp) (y₀ := bp) isClosed_singleton).sigmaCompactSpace)
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace DoubleBaire := fun hlc ↦
  DispersionBaire.not_locallyConnectedSpace
    ((WedgeAt.locallyConnectedSpace_iff isClosed_singleton isClosed_singleton).mp hlc).1

end DoubleBaire

end TopologyByExample.SeqDispersionFamily
