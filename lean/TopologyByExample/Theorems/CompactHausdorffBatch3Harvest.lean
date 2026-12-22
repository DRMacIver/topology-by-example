/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.TodorcevicStrongSResults
import Mathlib.Tactic.TypeStar

/-!
# Compact Hausdorff study Batch 3 harvest

This file settles four targets for the Compact Hausdorff study:

1. **Todorčević's strong S-space and its one-point compactification under `𝔟 = ℵ₁`:**
   hereditary separability, cardinality `≤ 𝔠`, and weight `≤ 𝔠` for `TodorcevicStrongSSpace`,
   together with `FrechetUrysohnSpace`, `¬FirstCountableTopology`, `HereditarilySeparableSpace`,
   cardinality `≤ 𝔠`, and weight `≤ 𝔠` for `OnePoint TodorcevicStrongSSpace`.
2. **The Franklin–Rajagopalan space and its one-point compactification (in ZFC):**
   cardinality `≤ 𝔠`, weight `≤ 𝔠`, and `¬HereditarilySeparableSpace` for `FranklinRajagopalan`,
   together with `¬CountablyTightSpace` and `¬RadialSpace` (plus cardinality, weight, and
   non-hereditary separability) for `OnePoint FranklinRajagopalan`.
3. **Todorčević's ZFC Corson non-Eberlein compactum (`TodorcevicCorsonCompact.Space`):**
   `HereditarilyParacompactSpace` and `CompletelyNormalSpace`, completing its entire profile.
4. **The one-point compactification of the rational sequence topology:**
   `FrechetUrysohnSpace` (hence `SequentialSpace`, `CountablyTightSpace`, `RadialSpace`) and
   `¬HereditarilySeparableSpace` (plus cardinality and weight `≤ 𝔠`) for
   `OnePoint RationalSequence`, completing its profile.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal Function OnePoint
open scoped TopologyByExample

namespace TopologyByExample

/-! ### Helper lemmas -/

/-- Cardinality of `OnePoint X` is at most `𝔠` whenever `#X ≤ 𝔠`. -/
private theorem cardinal_onePoint_le_continuum {X : Type} (hX : #X ≤ 𝔠) :
    #(OnePoint X) ≤ 𝔠 := by
  have heq : #(OnePoint X) = #X + 1 := by
    change #(Option X) = #X + 1
    exact Cardinal.mk_option
  rw [heq]
  exact (add_le_add hX (one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)).trans
    (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le

/-- Hereditary separability passes to the one-point compactification. -/
private theorem hereditarilySeparableSpace_onePoint {X : Type*} [TopologicalSpace X]
    [hX : HereditarilySeparableSpace X] : HereditarilySeparableSpace (OnePoint X) := ⟨fun S ↦ by
  let T : Set X := ((↑) : X → OnePoint X) ⁻¹' S
  have : SeparableSpace T := hX.out T
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense T
  let E₀ : Set S := {s : S | ∃ d ∈ D, s.val = (d.val : OnePoint X)}
  have hE₀c : E₀.Countable := by
    refine (hDc.image fun d : T ↦ (⟨(d.val : OnePoint X), d.property⟩ : S)).mono ?_
    rintro s ⟨d, hd, hs⟩
    exact ⟨d, hd, Subtype.ext hs.symm⟩
  let E : Set S := E₀ ∪ {s : S | s.val = ∞}
  have hinf_sub : ({s : S | s.val = ∞} : Set S).Subsingleton := fun a ha b hb ↦
    Subtype.ext (ha.trans hb.symm)
  refine ⟨⟨E, hE₀c.union hinf_sub.countable, dense_iff_inter_open.2 fun U hUo ⟨s, hsU⟩ ↦ ?_⟩⟩
  cases hs : s.val with
  | infty => exact ⟨s, hsU, Or.inr hs⟩
  | coe x =>
    rw [isOpen_induced_iff] at hUo
    obtain ⟨V, hVo, rfl⟩ := hUo
    have hxV : x ∈ ((↑) : X → OnePoint X) ⁻¹' V := by
      change (x : OnePoint X) ∈ V
      rw [← hs]
      exact hsU
    have hxT : x ∈ T := by
      change (x : OnePoint X) ∈ S
      rw [← hs]
      exact s.property
    let W : Set T := Subtype.val ⁻¹' (((↑) : X → OnePoint X) ⁻¹' V)
    have hWo : IsOpen W :=
      (hVo.preimage OnePoint.continuous_coe).preimage continuous_subtypeVal
    obtain ⟨d, hdW, hdD⟩ := hDd.inter_open_nonempty W hWo ⟨⟨x, hxT⟩, hxV⟩
    exact ⟨⟨(d.val : OnePoint X), d.property⟩, hdW, Or.inl ⟨d, hdD, rfl⟩⟩⟩

/-- In a `OnePoint X` space, if `X` is first countable, then any set with `(y : OnePoint X)` in its
closure contains a sequence converging to `(y : OnePoint X)`. -/
private theorem exists_seq_tendsto_coe_of_firstCountable {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] {A : Set (OnePoint X)} {y : X}
    (hy : (y : OnePoint X) ∈ closure A) :
    ∃ u : ℕ → OnePoint X, (∀ n, u n ∈ A) ∧ Tendsto u atTop (𝓝 (y : OnePoint X)) := by
  have : (𝓝 (y : OnePoint X)).IsCountablyGenerated := by
    rw [OnePoint.nhds_coe_eq]
    infer_instance
  obtain ⟨B, hB⟩ := (𝓝 (y : OnePoint X)).exists_antitone_basis
  have hex : ∀ n : ℕ, ∃ a ∈ A, a ∈ B n := fun n ↦
    let ⟨a, haB, haA⟩ := mem_closure_iff_nhds.1 hy (B n) (hB.mem n); ⟨a, haA, haB⟩
  choose u huA huB using hex
  exact ⟨u, huA, hB.toHasBasis.tendsto_right_iff.2 fun n _ ↦
    eventually_atTop.2 ⟨n, fun m hm ↦ hB.antitone hm (huB m)⟩⟩

/-! ### Target 1: `TodorcevicStrongSSpace` and `OnePoint TodorcevicStrongSSpace` -/

/-- Under `𝔟 = ℵ₁`, Todorčević's strong S-space is hereditarily separable. -/
theorem todorcevicStrongS_hereditarilySeparable
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    HereditarilySeparableSpace TodorcevicStrongSSpace :=
  ⟨TodorcevicStrongSSpace.separableSpace_subtype hb⟩

/-- Todorčević's strong S-space has cardinality at most `𝔠`. -/
theorem todorcevicStrongS_cardinalityAtMostContinuum :
    #TodorcevicStrongSSpace ≤ 𝔠 := by
  rw [TodorcevicStrongSSpace.cardinality]
  exact TodorcevicStrongS.boundingNumber_bounds.1.trans TodorcevicStrongS.boundingNumber_bounds.2

/-- Under `𝔟 = ℵ₁`, Todorčević's strong S-space has weight at most `𝔠`. -/
theorem todorcevicStrongS_weightAtMostContinuum
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    WeightAtMostContinuum TodorcevicStrongSSpace := by
  let _ : SeparableSpace TodorcevicStrongSSpace := TodorcevicStrongSSpace.separableSpace hb
  let _ : T2Space TodorcevicStrongSSpace := TodorcevicStrongSSpace.t2Space hb
  let _ : LocallyCompactSpace TodorcevicStrongSSpace :=
    TodorcevicStrongSSpace.locallyCompactSpace hb
  let _ : RegularSpace TodorcevicStrongSSpace := inferInstance
  exact CompactHausdorff.separable_regular_weightAtMostContinuum

/-- The one-point compactification of Todorčević's strong S-space. -/
abbrev OnePointTodorcevicStrongS : Type := OnePoint TodorcevicStrongSSpace

/-- Under `𝔟 = ℵ₁`, `OnePoint TodorcevicStrongSSpace` is hereditarily separable. -/
theorem onePoint_todorcevicStrongS_hereditarilySeparable
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    HereditarilySeparableSpace (OnePoint TodorcevicStrongSSpace) := by
  let _ : HereditarilySeparableSpace TodorcevicStrongSSpace :=
    todorcevicStrongS_hereditarilySeparable hb
  exact hereditarilySeparableSpace_onePoint

/-- `OnePoint TodorcevicStrongSSpace` has cardinality at most `𝔠`. -/
theorem onePoint_todorcevicStrongS_cardinalityAtMostContinuum :
    #(OnePoint TodorcevicStrongSSpace) ≤ 𝔠 :=
  cardinal_onePoint_le_continuum todorcevicStrongS_cardinalityAtMostContinuum

/-- Under `𝔟 = ℵ₁`, `OnePoint TodorcevicStrongSSpace` has weight at most `𝔠`. -/
theorem onePoint_todorcevicStrongS_weightAtMostContinuum
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    WeightAtMostContinuum (OnePoint TodorcevicStrongSSpace) := by
  let _ : T2Space TodorcevicStrongSSpace := TodorcevicStrongSSpace.t2Space hb
  let _ : LocallyCompactSpace TodorcevicStrongSSpace :=
    TodorcevicStrongSSpace.locallyCompactSpace hb
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    onePoint_todorcevicStrongS_cardinalityAtMostContinuum

/-- Helper for `onePoint_todorcevicStrongS_frechetUrysohn`: if `B ⊆ X` is coordinatewise bounded
by `g : ℕ → ℕ`, then `closure B` is bounded in `OmegaOne` and hence countable. -/
private theorem todorcevicStrongS_closure_countable_of_coord_bounded
    (hb : CardinalCharacteristics.boundingNumber = aleph 1)
    {B : Set TodorcevicStrongSSpace} {g : ℕ → ℕ}
    (hg : ∀ k : ℕ, ∀ a ∈ B, TodorcevicStrongS.chosenScale a k ≤ g k) :
    (closure B).Countable := by
  let f := TodorcevicStrongS.chosenScale
  have hspec := TodorcevicStrongS.chosenScale_spec hb
  have hcl_bd : ∀ x ∈ closure B, ∀ k : ℕ, f x k ≤ g k := by
    intro x hx k
    have hcont : Continuous (fun y : TodorcevicStrongSSpace ↦ f y k) :=
      (continuous_apply k).comp (TodorcevicStrongS.Space.continuous_code f f)
    have hclosed : IsClosed {y : TodorcevicStrongSSpace | f y k ≤ g k} :=
      (isClosed_discrete {m : ℕ | m ≤ g k}).preimage hcont
    exact closure_minimal (fun a ha ↦ hg k a ha) hclosed hx
  have hexβ : ∃ β : OmegaOne, ¬ (f β ≤ᶠ[atTop] g) := by
    by_contra hall
    push Not at hall
    exact hspec.2.2 ⟨g, fun h hh ↦ let ⟨β, hβ⟩ := hh; hβ ▸ hall β⟩
  obtain ⟨β, hβ⟩ := hexβ
  have hfreq : ∃ᶠ n in atTop, g n < f β n :=
    (Filter.not_eventually.1 hβ).mono fun n hn ↦ lt_of_not_ge hn
  let clB : Set TodorcevicStrongSSpace := closure B
  have hsub : ∀ α : OmegaOne, α ∈ clB → α ∈ Iic β := by
    intro α hα
    by_contra hgt
    have hβα : β < α := lt_of_not_ge hgt
    have hinc : ∀ᶠ n in atTop, f β n < f α n := hspec.2.1 β α hβα
    obtain ⟨n, hgn, hβαn⟩ := (hfreq.and_eventually hinc).exists
    exact not_lt_of_ge (hcl_bd α hα n) (lt_trans hgn hβαn)
  exact (OmegaOne.countable_Iic β).mono hsub

/-- Under `𝔟 = ℵ₁`, `OnePoint TodorcevicStrongSSpace` is Fréchet–Urysohn. -/
theorem onePoint_todorcevicStrongS_frechetUrysohn
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    FrechetUrysohnSpace (OnePoint TodorcevicStrongSSpace) := by
  classical
  let X := TodorcevicStrongSSpace
  let f := TodorcevicStrongS.chosenScale
  let _ : T2Space X := TodorcevicStrongSSpace.t2Space hb
  let _ : LocallyCompactSpace X := TodorcevicStrongSSpace.locallyCompactSpace hb
  let _ : FirstCountableTopology X := TodorcevicStrongSSpace.firstCountableTopology
  refine ⟨fun A x hx ↦ ?_⟩
  cases x with
  | coe y => exact exists_seq_tendsto_coe_of_firstCountable hx
  | infty =>
    by_cases hinfA : (∞ : OnePoint X) ∈ A
    · exact ⟨fun _ ↦ ∞, fun _ ↦ hinfA, tendsto_const_nhds⟩
    let B : Set X := ((↑) : X → OnePoint X) ⁻¹' A
    have hB_not_compact : ∀ K : Set X, IsClosed K → IsCompact K → ∃ a ∈ B, a ∉ K := by
      intro K hKc hKk
      have hnhd : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint X)) ∈ 𝓝 ∞ :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKc, hKk⟩
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff_nhds.1 hx _ hnhd
      rcases hz1 with ⟨a, haK, rfl⟩ | rfl
      · exact ⟨a, hz2, haK⟩
      · exact False.elim (hinfA hz2)
    by_cases hunb : ∃ k : ℕ, ∀ m : ℕ, ∃ a ∈ B, m ≤ f a k
    · obtain ⟨k, hk⟩ := hunb
      choose a haB ham using hk
      refine ⟨fun n ↦ (a n : OnePoint X), haB,
        OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_⟩
      have hcont : Continuous (fun y : X ↦ f y k) :=
        (continuous_apply k).comp (TodorcevicStrongS.Space.continuous_code f f)
      have hfin : ((fun y : X ↦ f y k) '' K).Finite :=
        (hK.2.image hcont).finite_of_discrete
      obtain ⟨M, hM⟩ := hfin.bddAbove
      filter_upwards [eventually_ge_atTop (M + 1)] with n hn
      refine Or.inl ⟨a n, fun haK ↦ ?_, rfl⟩
      have hle : f (a n) k ≤ M := hM ⟨a n, haK, rfl⟩
      have hge : n ≤ f (a n) k := ham n
      omega
    · push Not at hunb
      choose g hg using hunb
      have hcl_cnt : (closure B).Countable :=
        todorcevicStrongS_closure_countable_of_coord_bounded hb
          (fun k a ha ↦ (hg k a ha).le)
      have hBne : B.Nonempty := by
        obtain ⟨a, haB, _⟩ := hB_not_compact ∅ isClosed_empty isCompact_empty
        exact ⟨a, haB⟩
      have hcl_ne : (closure B).Nonempty := hBne.mono subset_closure
      have : Countable (closure B) := hcl_cnt.to_subtype
      have : Nonempty (closure B) := hcl_ne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat (closure B)
      have hbasis := (TodorcevicStrongS.compact_clopen_basis hb).2
      let U : ℕ → Set X := fun k ↦ TodorcevicStrongS.Space.basic f f (e k).val 0
      have hUo : ∀ k, IsOpen (U k) := fun k ↦ (hbasis (e k).val 0).2.2.isOpen
      have hUk : ∀ k, IsCompact (U k) := fun k ↦ (hbasis (e k).val 0).2.1
      have hUmem : ∀ k, (e k).val ∈ U k := fun k ↦
        TodorcevicStrongS.self_mem_basicSet f f (e k).val 0
      let K : ℕ → Set X := fun n ↦ ⋃ k ≤ n, U k
      have hKk : ∀ n, IsCompact (K n) := fun n ↦
        (finite_le_nat n).isCompact_biUnion fun k _ ↦ hUk k
      have hpick : ∀ n : ℕ, ∃ a ∈ B, a ∉ K n := fun n ↦
        hB_not_compact (K n) (hKk n).isClosed (hKk n)
      choose a haB haK using hpick
      refine ⟨fun n ↦ (a n : OnePoint X), haB,
        OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun L hL ↦ ?_⟩
      have hLcl : IsCompact (L ∩ closure B) := hL.2.inter_right isClosed_closure
      have hcov : L ∩ closure B ⊆ ⋃ k : ℕ, U k := fun y hy ↦ by
        obtain ⟨k, hk⟩ := he ⟨y, hy.2⟩
        have hval : (e k).val = y := congrArg Subtype.val hk
        exact mem_iUnion.2 ⟨k, hval ▸ hUmem k⟩
      obtain ⟨F, hF⟩ := hLcl.elim_finite_subcover U hUo hcov
      let N : ℕ := F.sup id
      filter_upwards [eventually_ge_atTop N] with n hn
      refine Or.inl ⟨a n, fun haL ↦ haK n ?_, rfl⟩
      obtain ⟨k, hkF, hak⟩ := mem_iUnion₂.1 (hF ⟨haL, subset_closure (haB n)⟩)
      have hkN : k ≤ N := Finset.le_sup (f := id) hkF
      exact mem_iUnion₂.2 ⟨k, hkN.trans hn, hak⟩

/-- Under `𝔟 = ℵ₁`, `OnePoint TodorcevicStrongSSpace` is not first countable. -/
theorem onePoint_todorcevicStrongS_not_firstCountable
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ¬FirstCountableTopology (OnePoint TodorcevicStrongSSpace) := by
  intro hfc
  let _ : T2Space TodorcevicStrongSSpace := TodorcevicStrongSSpace.t2Space hb
  have : SigmaCompactSpace TodorcevicStrongSSpace :=
    sigmaCompactSpace_of_isCountablyGenerated_nhds_infty
  exact TodorcevicStrongSSpace.not_lindelofSpace inferInstance

/-! ### Target 2: `FranklinRajagopalan` and `OnePoint FranklinRajagopalan` (ZFC) -/

/-- The Franklin–Rajagopalan space has cardinality at most `𝔠`. -/
theorem franklinRajagopalan_cardinalityAtMostContinuum :
    #FranklinRajagopalan ≤ 𝔠 := by
  change #(ℕ ⊕ FranklinRajagopalan.Index) ≤ 𝔠
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_denumerable,
    mk_toType_towerLength]
  exact (add_le_add Cardinal.aleph0_lt_continuum.le towerNumber_le_continuum).trans
    (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le

/-- The Franklin–Rajagopalan space has weight at most `𝔠`. -/
theorem franklinRajagopalan_weightAtMostContinuum :
    WeightAtMostContinuum FranklinRajagopalan :=
  CompactHausdorff.separable_regular_weightAtMostContinuum

/-- The Franklin–Rajagopalan space is not hereditarily separable: its closed subspace of indices
has no countable dense subset. -/
theorem franklinRajagopalan_not_hereditarilySeparable :
    ¬HereditarilySeparableSpace FranklinRajagopalan := by
  intro hhs
  let S : Set FranklinRajagopalan := range FranklinRajagopalan.index
  have : SeparableSpace S := hhs.out S
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense S
  let I : Set FranklinRajagopalan.Index := FranklinRajagopalan.index ⁻¹' (Subtype.val '' D)
  have hIc : I.Countable := (hDc.image _).preimage FranklinRajagopalan.index_injective
  obtain ⟨α, hα⟩ := exists_forall_lt_of_countable_towerLength hIc
  let β : FranklinRajagopalan.Index := Order.succ α
  have hαβ : α < β := Order.lt_succ α
  let U : Set S := Subtype.val ⁻¹' FranklinRajagopalan.basic α β ∅
  have hUo : IsOpen U := (FranklinRajagopalan.isOpen_basic α β ∅).preimage continuous_subtypeVal
  have hβU : (⟨FranklinRajagopalan.index β, ⟨β, rfl⟩⟩ : S) ∈ U :=
    FranklinRajagopalan.index_mem_basic_self (WithBot.coe_lt_coe.2 hαβ) ∅
  obtain ⟨d, hdU, hdD⟩ := hDd.inter_open_nonempty U hUo ⟨⟨_, ⟨β, rfl⟩⟩, hβU⟩
  obtain ⟨j, hj⟩ := d.property
  have hjI : j ∈ I := ⟨d, hdD, hj.symm⟩
  have hlt : j < α := hα j hjI
  have hmem : FranklinRajagopalan.index j ∈ FranklinRajagopalan.basic α β ∅ := hj ▸ hdU
  have hgt : α < j := WithBot.coe_lt_coe.1 (FranklinRajagopalan.index_mem_basic.1 hmem).1
  exact lt_asymm hlt hgt

/-- The one-point compactification of the Franklin–Rajagopalan space. -/
abbrev CompactFranklinRajagopalan : Type := OnePoint FranklinRajagopalan

/-- `OnePoint FranklinRajagopalan` has cardinality at most `𝔠`. -/
theorem onePoint_franklinRajagopalan_cardinalityAtMostContinuum :
    #(OnePoint FranklinRajagopalan) ≤ 𝔠 :=
  cardinal_onePoint_le_continuum franklinRajagopalan_cardinalityAtMostContinuum

/-- `OnePoint FranklinRajagopalan` has weight at most `𝔠`. -/
theorem onePoint_franklinRajagopalan_weightAtMostContinuum :
    WeightAtMostContinuum (OnePoint FranklinRajagopalan) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    onePoint_franklinRajagopalan_cardinalityAtMostContinuum

/-- `OnePoint FranklinRajagopalan` is not hereditarily separable. -/
theorem onePoint_franklinRajagopalan_not_hereditarilySeparable :
    ¬HereditarilySeparableSpace (OnePoint FranklinRajagopalan) := by
  intro hhs
  apply franklinRajagopalan_not_hereditarilySeparable
  refine ⟨fun S ↦ ?_⟩
  let T : Set (OnePoint FranklinRajagopalan) := ((↑) : FranklinRajagopalan → _) '' S
  have : SeparableSpace T := hhs.out T
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense T
  let ι : S → T := fun s ↦ ⟨(s.val : OnePoint FranklinRajagopalan), ⟨s.val, s.property, rfl⟩⟩
  have hι_inj : Injective ι := fun a b h ↦
    Subtype.ext (OnePoint.coe_injective (congrArg Subtype.val h))
  refine ⟨⟨ι ⁻¹' D, hDc.preimage hι_inj, dense_iff_inter_open.2 fun U hUo ⟨s, hsU⟩ ↦ ?_⟩⟩
  rw [isOpen_induced_iff] at hUo
  obtain ⟨V, hVo, rfl⟩ := hUo
  let W : Set T := Subtype.val ⁻¹' (((↑) : FranklinRajagopalan → _) '' V)
  have hWo : IsOpen W :=
    (OnePoint.isOpenEmbedding_coe.isOpenMap V hVo).preimage continuous_subtypeVal
  have hsW : ι s ∈ W := ⟨s.val, hsU, rfl⟩
  obtain ⟨d, hdW, hdD⟩ := hDd.inter_open_nonempty W hWo ⟨ι s, hsW⟩
  obtain ⟨x, hxS, hxEq⟩ := d.property
  have hxV : x ∈ V := by
    obtain ⟨y, hyV, hyEq⟩ := hdW
    exact (OnePoint.coe_injective (hxEq.trans hyEq.symm)) ▸ hyV
  refine ⟨⟨x, hxS⟩, hxV, ?_⟩
  have hιd : ι ⟨x, hxS⟩ = d := Subtype.ext hxEq
  simpa only [mem_preimage, hιd] using hdD

/-- `OnePoint FranklinRajagopalan` does not have countable tightness: `∞` lies in the closure of
the indices, yet every countable set of indices has compact closure in `FranklinRajagopalan`. -/
theorem onePoint_franklinRajagopalan_not_countableTightness :
    ¬CountablyTightSpace (OnePoint FranklinRajagopalan) := by
  intro hct
  let coeIdx : FranklinRajagopalan.Index → OnePoint FranklinRajagopalan :=
    fun i ↦ (FranklinRajagopalan.index i : OnePoint FranklinRajagopalan)
  have hcoeIdx_inj : Injective coeIdx :=
    OnePoint.coe_injective.comp FranklinRajagopalan.index_injective
  let A : Set (OnePoint FranklinRajagopalan) := range coeIdx
  have hinfA : (∞ : OnePoint FranklinRajagopalan) ∈ closure A := by
    rw [mem_closure_iff_nhds_basis OnePoint.hasBasis_nhds_infty]
    intro K hK
    obtain ⟨α, hα⟩ := FranklinRajagopalan.exists_forall_le_of_isCompact hK.2
    let β := Order.succ α
    refine ⟨coeIdx β, ⟨β, rfl⟩, Or.inl ⟨FranklinRajagopalan.index β, fun hmem ↦ ?_, rfl⟩⟩
    exact (Order.lt_succ α).not_ge (hα β hmem)
  obtain ⟨C, hCA, hCc, hinfC⟩ := hct.out A ∞ hinfA
  let S : Set FranklinRajagopalan.Index := coeIdx ⁻¹' C
  have hSc : S.Countable := hCc.preimage hcoeIdx_inj
  let K : Set FranklinRajagopalan := closure (FranklinRajagopalan.index '' S)
  have hKk : IsCompact K := FranklinRajagopalan.isCompact_closure_image_index hSc
  have hnhd : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint FranklinRajagopalan)) ∈ 𝓝 ∞ :=
    OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨isClosed_closure, hKk⟩
  obtain ⟨z, hz1, hzC⟩ := mem_closure_iff_nhds.1 hinfC _ hnhd
  obtain ⟨i, rfl⟩ := hCA hzC
  rcases hz1 with ⟨x, hxK, hx⟩ | hinf
  · have hxi : x = FranklinRajagopalan.index i := OnePoint.coe_injective hx
    exact hxK (hxi ▸ subset_closure ⟨i, hzC, rfl⟩)
  · exact OnePoint.coe_ne_infty _ hinf

/-- Every countable nonempty linear order with no greatest element admits a cofinal strictly
increasing sequence `ℕ → I`. -/
private theorem exists_strictMono_cofinal_of_countable_noMax {I : Type*} [Nonempty I]
    [LinearOrder I] [Countable I] (hnoMax : ∀ i : I, ∃ j : I, i < j) :
    ∃ φ : ℕ → I, StrictMono φ ∧ ∀ i : I, ∃ n : ℕ, i ≤ φ n := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat I
  let φ : ℕ → I := Nat.rec (e 0) fun n prev ↦
    Classical.choose (hnoMax (max prev (e (n + 1))))
  have hstep : ∀ n : ℕ, max (φ n) (e (n + 1)) < φ (n + 1) := fun n ↦
    Classical.choose_spec (hnoMax (max (φ n) (e (n + 1))))
  refine ⟨φ, strictMono_nat_of_lt_succ fun n ↦ (le_max_left _ _).trans_lt (hstep n), fun i ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he i
  cases n with
  | zero => exact ⟨0, le_rfl⟩
  | succ k => exact ⟨k + 1, ((le_max_right _ _).trans_lt (hstep k)).le⟩

/-- `OnePoint FranklinRajagopalan` is not radial: `∞` lies in the closure of the countable set `ℕ`,
so a radial witness would yield a sequence in `FranklinRajagopalan` converging to `∞`, contradicting
sequential compactness of `FranklinRajagopalan`. -/
theorem onePoint_franklinRajagopalan_not_radial :
    ¬RadialSpace (OnePoint FranklinRajagopalan) := by
  intro hrad
  let A : Set (OnePoint FranklinRajagopalan) :=
    ((↑) : FranklinRajagopalan → _) '' range FranklinRajagopalan.nat
  have hinfA : (∞ : OnePoint FranklinRajagopalan) ∈ closure A := by
    rw [mem_closure_iff_nhds_basis OnePoint.hasBasis_nhds_infty]
    intro K hK
    have hKne : Kᶜ.Nonempty := by
      by_contra hempty
      rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hempty
      exact FranklinRajagopalan.not_compactSpace (isCompact_univ_iff.1 (hempty ▸ hK.2))
    obtain ⟨x, hxKc, n, rfl⟩ :=
      FranklinRajagopalan.dense_range_nat.inter_open_nonempty Kᶜ hK.1.isOpen_compl hKne
    exact ⟨(FranklinRajagopalan.nat n : OnePoint FranklinRajagopalan),
      ⟨_, ⟨n, rfl⟩, rfl⟩, Or.inl ⟨FranklinRajagopalan.nat n, hxKc, rfl⟩⟩
  obtain ⟨S, hSne, hSlin, _, hSA, htend⟩ := hrad.out A ∞ hinfA
  have hAc : A.Countable := (countable_range _).image _
  have : Countable S := (hAc.mono hSA).to_subtype
  have hnoMax : ∀ s : S, ∃ t : S, s < t := by
    intro s
    by_contra h
    push Not at h
    have hs_top : ∀ t : S, t ≤ s := h
    have hinf_eq : s.val = ∞ := by
      by_contra hne
      obtain ⟨U, V, hUo, hVo, hsU, hinfV, hUV⟩ := t2_separation hne
      obtain ⟨s₀, hs₀⟩ := mem_atTop_sets.1 ((tendsto_nhds.1 htend) V hVo hinfV)
      exact (disjoint_left.1 hUV) hsU (hs₀ s (hs_top s₀))
    obtain ⟨x, _, hx⟩ := hSA s.property
    exact OnePoint.coe_ne_infty x (hx.trans hinf_eq)
  obtain ⟨φ, hφ_mono, hφ_cof⟩ := exists_strictMono_cofinal_of_countable_noMax hnoMax
  have hφ_tend : Tendsto (fun n ↦ (φ n).val) atTop (𝓝 ∞) := by
    rw [tendsto_nhds]
    intro U hUo hinfU
    obtain ⟨s₀, hs₀⟩ := mem_atTop_sets.1 ((tendsto_nhds.1 htend) U hUo hinfU)
    obtain ⟨N, hN⟩ := hφ_cof s₀
    exact eventually_atTop.2 ⟨N, fun n hn ↦ hs₀ (φ n) (hN.trans (hφ_mono.monotone hn))⟩
  have hpre : ∀ n : ℕ, ∃ x : FranklinRajagopalan, (x : OnePoint FranklinRajagopalan) = (φ n).val :=
    fun n ↦ let ⟨x, _, hx⟩ := hSA (φ n).property; ⟨x, hx⟩
  choose u hu using hpre
  obtain ⟨y, -, ψ, hψ, hy⟩ :=
    (SeqCompactSpace.isSeqCompact_univ (X := FranklinRajagopalan)) (fun n ↦ mem_univ (u n))
  have h1 : Tendsto (fun k ↦ (u (ψ k) : OnePoint FranklinRajagopalan)) atTop (𝓝 (y : OnePoint _)) :=
    (OnePoint.continuous_coe.tendsto y).comp hy
  have h2 : Tendsto (fun k ↦ (u (ψ k) : OnePoint FranklinRajagopalan)) atTop (𝓝 ∞) := by
    have hcomp := hφ_tend.comp hψ.tendsto_atTop
    exact hcomp.congr fun k ↦ (hu (ψ k)).symm
  exact OnePoint.coe_ne_infty y (tendsto_nhds_unique h1 h2)

/-! ### Target 3: `TodorcevicCorsonCompact.Space` is hereditarily paracompact and T₅ -/

namespace TodorcevicCorsonCompactHereditary

open TodorcevicCorsonCompact

/-- Every space whose open subspaces are paracompact is hereditarily paracompact (Dieudonné). -/
private theorem hereditarilyParacompact_of_open_paracompact {X : Type*} [TopologicalSpace X]
    (hopen : ∀ W : Set X, IsOpen W → ParacompactSpace W) :
    HereditarilyParacompactSpace X := ⟨fun S ↦ by
  classical
  refine paracompactSpace_iff_sets.2 fun U hUo hU ↦ ?_
  have hexV : ∀ u : U, ∃ V : Set X, IsOpen V ∧ Subtype.val ⁻¹' V = u.val := fun u ↦
    isOpen_induced_iff.1 (hUo u.val u.property)
  choose V hVo hVpre using hexV
  let W : Set X := ⋃ u : U, V u
  have hWo : IsOpen W := isOpen_iUnion hVo
  have hSW : S ⊆ W := fun x hxS ↦ by
    have hxU : (⟨x, hxS⟩ : S) ∈ ⋃₀ U := hU.symm ▸ mem_univ _
    obtain ⟨u, huU, hxu⟩ := mem_sUnion.1 hxU
    refine mem_iUnion.2 ⟨⟨u, huU⟩, ?_⟩
    have hmem : (⟨x, hxS⟩ : S) ∈ Subtype.val ⁻¹' V ⟨u, huU⟩ := by rwa [hVpre ⟨u, huU⟩]
    exact hmem
  have : ParacompactSpace W := hopen W hWo
  let UW : Set (Set W) := range fun u : U ↦ Subtype.val ⁻¹' V u
  have hUWo : ∀ w ∈ UW, IsOpen w := by
    rintro _ ⟨u, rfl⟩
    exact (hVo u).preimage continuous_subtypeVal
  have hUWcov : ⋃₀ UW = Set.univ := by
    refine eq_univ_of_forall fun w ↦ ?_
    obtain ⟨u, hu⟩ := mem_iUnion.1 w.property
    exact mem_sUnion.2 ⟨Subtype.val ⁻¹' V u, ⟨u, rfl⟩, hu⟩
  obtain ⟨R, hRo, hRcov, hRlf, hRref⟩ := paracompactSpace_iff_sets.1 inferInstance UW hUWo hUWcov
  let incl : S → W := fun s ↦ ⟨s.val, hSW s.property⟩
  have hincl : Continuous incl := continuous_subtypeVal.subtype_mk _
  refine ⟨(fun r : Set W ↦ incl ⁻¹' r) '' R, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨r, hrR, rfl⟩
    exact (hRo r hrR).preimage hincl
  · refine eq_univ_of_forall fun s ↦ ?_
    have hsW : incl s ∈ ⋃₀ R := hRcov.symm ▸ mem_univ _
    obtain ⟨r, hrR, hsr⟩ := mem_sUnion.1 hsW
    exact mem_sUnion.2 ⟨incl ⁻¹' r, ⟨r, hrR, rfl⟩, hsr⟩
  · rw [locallyFinite_subtype_iff]
    intro s
    obtain ⟨N, hNnhds, hNfin⟩ := (locallyFinite_subtype_iff.1 hRlf) (incl s)
    refine ⟨incl ⁻¹' N, hincl.continuousAt hNnhds, ?_⟩
    refine (hNfin.image (fun r : Set W ↦ incl ⁻¹' r)).subset ?_
    rintro _ ⟨⟨r, hrR, rfl⟩, ⟨t, htr, htN⟩⟩
    exact ⟨r, ⟨hrR, ⟨incl t, htr, htN⟩⟩, rfl⟩
  · rintro _ ⟨r, hrR, rfl⟩
    obtain ⟨_, ⟨u, rfl⟩, hru⟩ := hRref r hrR
    refine ⟨u.val, u.property, fun s hs ↦ ?_⟩
    have hmem : (incl s).val ∈ V u := hru hs
    have : s ∈ Subtype.val ⁻¹' V u := hmem
    rwa [hVpre u] at this⟩

/-- Immediate extension of `m` below `s` whenever `m < s` in `T`. -/
private theorem exists_immExtend_le {m s : T} (hms : m < s) :
    ∃ r : T, m < r ∧ r ≤ s ∧ ∀ u : T, u ≤ r → u ≤ m ∨ u = r := by
  classical
  have hne : (s.val \ m.val).Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
    exact hms.ne (Subtype.ext (Subset.antisymm hms.le.1 hempty))
  have hneFst : (Prod.fst '' (s.val \ m.val)).Nonempty := hne.image Prod.fst
  have hwf : (Prod.fst '' (s.val \ m.val)).IsWF :=
    s.property.2.1.mono (image_mono sdiff_subset)
  let x₀ : ℝ := hwf.min hneFst
  obtain ⟨p₀, hp₀, hp₀x⟩ := hwf.min_mem hneFst
  have hx₀ : ∀ p ∈ m.val, p.1 < x₀ := fun p hp ↦ by
    change p.1 < hwf.min hneFst
    rw [← hp₀x]
    exact hms.le.2 p hp p₀ hp₀
  let r : T := extend m p₀.1 p₀.2 (fun p hp ↦ by rw [hp₀x]; exact hx₀ p hp)
  refine ⟨r, lt_of_le_of_ne (le_extend _ _ _ _) (ne_extend _ _ _ _), ?_, fun u hu ↦
    le_extend_iff.1 hu⟩
  refine ⟨insert_subset hp₀.1 hms.le.1, fun p hp q hq ↦ ?_⟩
  rcases mem_insert_iff.1 hp with rfl | hpm
  · have hqm : q ∈ s.val \ m.val := ⟨hq.1, fun h ↦ hq.2 (mem_insert_of_mem _ h)⟩
    have hle : x₀ ≤ q.1 := hwf.min_le hneFst ⟨q, hqm, rfl⟩
    have hne' : p₀.1 ≠ q.1 := fun heq ↦ by
      have hpq : p₀ = q := s.property.1 hp₀.1 hq.1 heq
      exact hq.2 (hpq ▸ mem_insert p₀ m.val)
    exact lt_of_le_of_ne (hp₀x.symm ▸ hle) hne'
  · exact hms.le.2 p hpm q ⟨hq.1, fun h ↦ hq.2 (mem_insert_of_mem _ h)⟩

/-- Any nonempty set of predecessors of `t` in `T` has a minimum element. -/
private theorem exists_min_le {t : T} {P : Set T} (hPt : ∀ u ∈ P, u ≤ t) (hPne : P.Nonempty) :
    ∃ m ∈ P, ∀ u ∈ P, m ≤ u := by
  classical
  by_cases hstrict : (P \ {t}).Nonempty
  · have hne : ∀ u : {u // u ∈ P \ {t}}, (Prod.fst '' (t.val \ u.val.val)).Nonempty := by
      intro u
      have hne' : (t.val \ u.val.val).Nonempty := by
        by_contra hempty
        rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
        exact u.property.2 (Subtype.ext (Subset.antisymm (hPt u.val u.property.1).1 hempty))
      exact hne'.image Prod.fst
    let φ : {u // u ∈ P \ {t}} → ℝ := fun u ↦
      (t.property.2.1.mono (image_mono sdiff_subset)).min (hne u)
    have hφ_mem : ∀ u, φ u ∈ Prod.fst '' (t.val \ u.val.val) := fun u ↦
      (t.property.2.1.mono (image_mono sdiff_subset)).min_mem (hne u)
    have hφ_le : ∀ u x, x ∈ Prod.fst '' (t.val \ u.val.val) → φ u ≤ x := fun u x hx ↦
      (t.property.2.1.mono (image_mono sdiff_subset)).min_le (hne u) hx
    have hφ_sub : range φ ⊆ Prod.fst '' t.val := by
      rintro _ ⟨u, rfl⟩
      exact image_mono sdiff_subset (hφ_mem u)
    have hwf : (range φ).IsWF := t.property.2.1.mono hφ_sub
    have hrne : (range φ).Nonempty := let ⟨u, hu⟩ := hstrict; ⟨φ ⟨u, hu⟩, ⟨⟨u, hu⟩, rfl⟩⟩
    obtain ⟨m, hmEq⟩ := hwf.min_mem hrne
    refine ⟨m.val, m.property.1, fun u huP ↦ ?_⟩
    rcases tree_comparable (hPt m.val m.property.1) (hPt u huP) with hmu | hum
    · exact hmu
    · by_cases hEq : u = m.val
      · exact hEq ▸ le_rfl
      · exfalso
        have hu_ne_t : u ≠ t := fun ht ↦ m.property.2 (le_antisymm (hPt m.val m.property.1)
          (ht ▸ hum))
        have hu_mem : u ∈ P \ {t} := ⟨huP, hu_ne_t⟩
        have hdiff : (m.val.val \ u.val).Nonempty := by
          by_contra hempty
          rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
          exact hEq (Subtype.ext (Subset.antisymm hum.1 hempty))
        obtain ⟨q, hqm, hqu⟩ := hdiff
        have hq1 : φ ⟨u, hu_mem⟩ ≤ q.1 :=
          hφ_le ⟨u, hu_mem⟩ q.1 ⟨q, ⟨(hPt m.val m.property.1).1 hqm, hqu⟩, rfl⟩
        obtain ⟨r, hr, hrEq⟩ := hφ_mem m
        have hq2 : q.1 < φ m := hrEq ▸ (hPt m.val m.property.1).2 q hqm r hr
        have hmin : φ m ≤ φ ⟨u, hu_mem⟩ := hmEq ▸ hwf.min_le hrne ⟨⟨u, hu_mem⟩, rfl⟩
        exact lt_irrefl (φ m) (lt_of_le_of_lt (hmin.trans hq1) hq2)
  · rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hstrict
    obtain ⟨x, hxP⟩ := hPne
    have hxt : x = t := hstrict hxP
    exact ⟨t, hxt ▸ hxP, fun u huP ↦ (hstrict huP : u = t) ▸ le_rfl⟩

/-- The upper cone `{D : Space | D.val t = true}` of a node `t : T`. -/
private def cone (t : T) : Set Space := {D : Space | D.val t = true}

private theorem isClopen_cone (t : T) : IsClopen (cone t) := by
  have heval : Continuous (fun D : Space ↦ D.val t) :=
    (continuous_apply t).comp continuous_subtypeVal
  exact ⟨(isClosed_discrete ({true} : Set Bool)).preimage heval,
    (isOpen_discrete ({true} : Set Bool)).preimage heval⟩

/-- Basic clopen slice `C(t, w) = {D : Space | D.val t = true ∧ D.val w = false}`. -/
private def slice (t w : T) : Set Space := {D : Space | D.val t = true ∧ D.val w = false}

private theorem isClopen_slice (t w : T) : IsClopen (slice t w) := by
  have heq : slice t w = cone t ∩ (cone w)ᶜ := by
    ext D
    simp only [slice, mem_ofPred_eq, cone, mem_inter_iff, mem_compl_iff, Bool.not_eq_true]
  rw [heq]
  exact (isClopen_cone t).inter (isClopen_cone w).compl

/-- Basic clopen wedge `W(k, F) = {D : Space | D.val k = true ∧ ∀ s ∈ F, D.val s = false}`. -/
private def wedge (k : T) (F : Finset T) : Set Space :=
  {D : Space | D.val k = true ∧ ∀ s ∈ F, D.val s = false}

private theorem isClopen_wedge (k : T) (F : Finset T) : IsClopen (wedge k F) := by
  have heq : wedge k F = cone k ∩ ⋂ s ∈ F, (cone s)ᶜ := by
    ext D
    simp only [wedge, mem_ofPred_eq, cone, mem_inter_iff, mem_iInter, mem_compl_iff,
        Bool.not_eq_true]
  rw [heq]
  exact (isClopen_cone k).inter
    (F.finite_toSet.isClopen_biInter fun s _ ↦ (isClopen_cone s).compl)

/-- Cylinder neighbourhood helper. -/
private theorem exists_finset_cyl_subset {U : Set Space} (hUo : IsOpen U) {x : Space}
    (hxU : x ∈ U) :
    ∃ S : Finset T, {D : Space | ∀ t ∈ S, D.val t = x.val t} ⊆ U := by
  rw [isOpen_induced_iff] at hUo
  obtain ⟨W, hWo, rfl⟩ := hUo
  obtain ⟨S, u, hu, hSu⟩ := isOpen_pi_iff.1 hWo x.val hxU
  refine ⟨S, fun y hy ↦ hSu fun t ht ↦ ?_⟩
  change y.val t ∈ u t
  rw [hy t ht]
  exact (hu t ht).2

/-- Every open neighbourhood of `principal k` contains `wedge k F` for a finite set `F` of
immediate extensions of `k`. -/
private theorem exists_wedge_subset_of_principal {U : Set Space} (hUo : IsOpen U) {k : T}
    (hkU : principal k ∈ U) :
    ∃ F : Finset T,
      (∀ s ∈ F, k < s ∧ ∀ u : T, u ≤ s → u ≤ k ∨ u = s) ∧
      wedge k F ⊆ U := by
  classical
  obtain ⟨S, hSU⟩ := exists_finset_cyl_subset hUo hkU
  let S_gt : Finset T := S.filter fun t ↦ k < t
  have himm : ∀ t : T, k < t → ∃ r : T, k < r ∧ r ≤ t ∧ ∀ u : T, u ≤ r → u ≤ k ∨ u = r :=
    fun _ hkt ↦ exists_immExtend_le hkt
  let imm : T → T := fun t ↦ if h : k < t then Classical.choose (himm t h) else t
  let F : Finset T := S_gt.image imm
  refine ⟨F, ?_, ?_⟩
  · intro s hsF
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.1 hsF
    have hkt : k < t := (Finset.mem_filter.1 ht).2
    have hspec := Classical.choose_spec (himm t hkt)
    simpa only [imm, dite_eq_left hkt] using ⟨hspec.1, hspec.2.2⟩
  · intro D hD
    refine hSU fun t htS ↦ ?_
    cases hpk : (principal k).val t
    · have hnotle : ¬(t ≤ k) := fun hle ↦
        Bool.false_ne_true (hpk.symm.trans ((principal_apply k t).2 hle))
      by_cases hkt : k < t
      · have htF : imm t ∈ F := Finset.mem_image.2 ⟨t, Finset.mem_filter.2 ⟨htS, hkt⟩, rfl⟩
        have hspec := Classical.choose_spec (himm t hkt)
        have hle : imm t ≤ t := by simpa only [imm, dite_eq_left hkt] using hspec.2.1
        have hfalse : D.val (imm t) = false := hD.2 (imm t) htF
        exact Bool.eq_false_iff.2 fun hDt ↦
          Bool.false_ne_true (hfalse.symm.trans (D.property.2 (imm t) t hDt hle))
      · exact Bool.eq_false_iff.2 fun hDt ↦ by
          rcases D.property.1 k t hD.1 hDt with hle | hle
          · exact hkt (lt_of_le_of_ne hle fun heq ↦ hnotle (heq ▸ le_rfl))
          · exact hnotle hle
    · exact D.property.2 t k hD.1 ((principal_apply k t).1 hpk)

/-- Every finite nonempty subset of a chain `x : Space` has a greatest element. -/
private theorem finset_max_in_chain {x : Space} :
    ∀ F : Finset T, (∀ t ∈ F, x.val t = true) → F.Nonempty →
      ∃ t₀ ∈ F, ∀ t ∈ F, t ≤ t₀ := by
  classical
  intro F
  induction F using Finset.induction with
  | empty => intro _ hne; exact False.elim (Finset.not_nonempty_empty hne)
  | insert a G ha ih =>
    intro hmem _
    by_cases hG : G.Nonempty
    · obtain ⟨t₁, ht₁G, ht₁max⟩ := ih (fun t ht ↦ hmem t (Finset.mem_insert_of_mem ht)) hG
      rcases x.property.1 a t₁ (hmem a (Finset.mem_insert_self _ _))
          (hmem t₁ (Finset.mem_insert_of_mem ht₁G)) with hle | hle
      · refine ⟨t₁, Finset.mem_insert_of_mem ht₁G, fun t ht ↦ ?_⟩
        rcases Finset.mem_insert.1 ht with rfl | htG
        · exact hle
        · exact ht₁max t htG
      · refine ⟨a, Finset.mem_insert_self _ _, fun t ht ↦ ?_⟩
        rcases Finset.mem_insert.1 ht with rfl | htG
        · exact le_rfl
        · exact (ht₁max t htG).trans hle
    · rw [Finset.not_nonempty_iff_eq_empty] at hG
      subst hG
      exact ⟨a, Finset.mem_insert_self _ _, fun t ht ↦ (Finset.mem_singleton.1 ht) ▸ le_rfl⟩

/-- Every nonempty limit chain `x : Space` inside an open set `U` either has some `cone t ⊆ U`
with `x.val t = true`, or equals `strictPrincipal w` with `slice t w ⊆ U` for some `t < w`. -/
private theorem limit_chain_canonical_nhd {U : Set Space} (hUo : IsOpen U) {x : Space}
    (hxU : x ∈ U) (hxne : ∃ t : T, x.val t = true)
    (hxnoMax : ∀ t : T, x.val t = true → ∃ t' : T, x.val t' = true ∧ t < t') :
    (∃ t : T, x.val t = true ∧ cone t ⊆ U) ∨
      ∃ w t : T, x = strictPrincipal w ∧ t < w ∧ slice t w ⊆ U := by
  classical
  obtain ⟨S, hSU⟩ := exists_finset_cyl_subset hUo hxU
  let S_pos : Finset T := S.filter fun t ↦ x.val t = true
  let S_neg : Finset T := S.filter fun t ↦ x.val t = false
  let S_notDom : Finset T := S_neg.filter fun s ↦ ∃ u : T, x.val u = true ∧ ¬(u ≤ s)
  let pickU : T → T := fun s ↦
    if h : ∃ u : T, x.val u = true ∧ ¬(u ≤ s) then Classical.choose h else Classical.choose hxne
  have hpickU_mem : ∀ s, x.val (pickU s) = true := fun s ↦ by
    dsimp only [pickU]
    split_ifs with h
    · exact (Classical.choose_spec h).1
    · exact Classical.choose_spec hxne
  let F_in : Finset T := insert (Classical.choose hxne) (S_pos ∪ S_notDom.image pickU)
  have hF_mem : ∀ t ∈ F_in, x.val t = true := by
    intro t ht
    rcases Finset.mem_insert.1 ht with rfl | ht'
    · exact Classical.choose_spec hxne
    · rcases Finset.mem_union.1 ht' with ht1 | ht2
      · exact (Finset.mem_filter.1 ht1).2
      · obtain ⟨s, _, rfl⟩ := Finset.mem_image.1 ht2
        exact hpickU_mem s
  obtain ⟨t₀, ht₀F, ht₀max⟩ := finset_max_in_chain F_in hF_mem ⟨_, Finset.mem_insert_self _ _⟩
  have ht₀x : x.val t₀ = true := hF_mem t₀ ht₀F
  by_cases hdom : ∃ s ∈ S_neg, ∀ u : T, x.val u = true → u ≤ s
  · obtain ⟨s₀, hs₀neg, hs₀dom⟩ := hdom
    let Wval : Set (ℝ × ℝ) := ⋃ u ∈ {u : T | x.val u = true}, u.val
    have hWsub : Wval ⊆ s₀.val := iUnion₂_subset fun u hu ↦ (hs₀dom u hu).1
    let w : T := ⟨Wval, s₀.property.1.mono hWsub, s₀.property.2.1.mono (image_mono hWsub),
      s₀.property.2.2.mono (image_mono hWsub)⟩
    have hu_lt_w : ∀ u : T, x.val u = true → u ≤ w ∧ u ≠ w := by
      intro u hu
      refine ⟨⟨subset_biUnion_of_mem hu, fun p hp q hq ↦ ?_⟩, ?_⟩
      · obtain ⟨v, hv, hqv⟩ := mem_iUnion₂.1 hq.1
        rcases x.property.1 u v hu hv with huv | hvu
        · exact huv.2 p hp q ⟨hqv, hq.2⟩
        · exact False.elim (hq.2 (hvu.1 hqv))
      · intro heq
        obtain ⟨v, hv, huv⟩ := hxnoMax u hu
        have hvsub : v.val ⊆ u.val := heq ▸ subset_biUnion_of_mem hv
        exact huv.ne (Subtype.ext (Subset.antisymm huv.le.1 hvsub))
    have hx_eq : x = strictPrincipal w := by
      apply Subtype.ext
      funext u
      cases hxu : x.val u <;> cases hsw : (strictPrincipal w).val u
      · rfl
      · exfalso
        obtain ⟨huw, hune⟩ := (strictPrincipal_apply w u).1 hsw
        have hdiff : (w.val \ u.val).Nonempty := by
          by_contra hempty
          rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
          exact hune (Subtype.ext (Subset.antisymm huw.1 hempty))
        obtain ⟨q, hqw, hqu⟩ := hdiff
        obtain ⟨v, hv, hqv⟩ := mem_iUnion₂.1 hqw
        rcases tree_comparable huw (hu_lt_w v hv).1 with huv | hvu
        · exact Bool.false_ne_true (hxu.symm.trans (x.property.2 u v hv huv))
        · exact hqu (hvu.1 hqv)
      · exact False.elim (Bool.false_ne_true
          (hsw.symm.trans ((strictPrincipal_apply w u).2 (hu_lt_w u hxu))))
      · rfl
    have hw_le_dom : ∀ s : T, (∀ u : T, x.val u = true → u ≤ s) → w ≤ s := by
      intro s hs
      refine ⟨iUnion₂_subset fun u hu ↦ (hs u hu).1, fun p hp q hq ↦ ?_⟩
      obtain ⟨u, hu, hpu⟩ := mem_iUnion₂.1 hp
      exact (hs u hu).2 p hpu q ⟨hq.1, fun hqu ↦ hq.2 (mem_iUnion₂.2 ⟨u, hu, hqu⟩)⟩
    refine Or.inr ⟨w, t₀, hx_eq, lt_of_le_of_ne (hu_lt_w t₀ ht₀x).1 (hu_lt_w t₀ ht₀x).2, ?_⟩
    intro D hD
    refine hSU fun s hsS ↦ ?_
    cases hxs : x.val s
    · by_cases hsd : ∀ u : T, x.val u = true → u ≤ s
      · exact Bool.eq_false_iff.2 fun hDs ↦
          Bool.false_ne_true (hD.2.symm.trans (D.property.2 w s hDs (hw_le_dom s hsd)))
      · push Not at hsd
        have hsnd : s ∈ S_notDom := Finset.mem_filter.2 ⟨Finset.mem_filter.2 ⟨hsS, hxs⟩, hsd⟩
        have hple : pickU s ≤ t₀ := ht₀max _ (Finset.mem_insert_of_mem (Finset.mem_union_right _
          (Finset.mem_image.2 ⟨s, hsnd, rfl⟩)))
        have hnotle : ¬(pickU s ≤ s) := by
          dsimp only [pickU]
          rw [dite_eq_left hsd]
          exact (Classical.choose_spec hsd).2
        exact Bool.eq_false_iff.2 fun hDs ↦ by
          have hDp : D.val (pickU s) = true := D.property.2 (pickU s) t₀ hD.1 hple
          rcases D.property.1 (pickU s) s hDp hDs with hle | hle
          · exact hnotle hle
          · exact Bool.false_ne_true (hxs.symm.trans (x.property.2 s (pickU s) (hpickU_mem s) hle))
    · have hsle : s ≤ t₀ := ht₀max s (Finset.mem_insert_of_mem (Finset.mem_union_left _
        (Finset.mem_filter.2 ⟨hsS, hxs⟩)))
      exact D.property.2 s t₀ hD.1 hsle
  · push Not at hdom
    refine Or.inl ⟨t₀, ht₀x, fun D hD ↦ hSU fun s hsS ↦ ?_⟩
    cases hxs : x.val s
    · have hsd : ∃ u : T, x.val u = true ∧ ¬(u ≤ s) :=
        hdom s (Finset.mem_filter.2 ⟨hsS, hxs⟩)
      have hsnd : s ∈ S_notDom := Finset.mem_filter.2 ⟨Finset.mem_filter.2 ⟨hsS, hxs⟩, hsd⟩
      have hple : pickU s ≤ t₀ := ht₀max _ (Finset.mem_insert_of_mem (Finset.mem_union_right _
        (Finset.mem_image.2 ⟨s, hsnd, rfl⟩)))
      have hnotle : ¬(pickU s ≤ s) := by
        dsimp only [pickU]
        rw [dite_eq_left hsd]
        exact (Classical.choose_spec hsd).2
      exact Bool.eq_false_iff.2 fun hDs ↦ by
        have hDp : D.val (pickU s) = true := D.property.2 (pickU s) t₀ hD hple
        rcases D.property.1 (pickU s) s hDp hDs with hle | hle
        · exact hnotle hle
        · exact Bool.false_ne_true (hxs.symm.trans (x.property.2 s (pickU s) (hpickU_mem s) hle))
    · have hsle : s ≤ t₀ := ht₀max s (Finset.mem_insert_of_mem (Finset.mem_union_left _
        (Finset.mem_filter.2 ⟨hsS, hxs⟩)))
      exact D.property.2 s t₀ hD hsle

/-- No-branching inside `R = {t | ¬(cone t ⊆ W)}` along a slice `slice t w ⊆ W`. -/
private theorem slice_no_branching {W : Set Space} {t w u : T} (hsub : slice t w ⊆ W)
    (huR : ¬(cone u ⊆ W)) (htu : t ≤ u) : u ≤ w ∨ w ≤ u := by
  by_contra hinc
  push Not at hinc
  rw [not_subset] at huR
  obtain ⟨E, hEu, hEW⟩ := huR
  have hEt : E.val t = true := E.property.2 t u hEu htu
  have hEw : E.val w = false := Bool.eq_false_iff.2 fun hEwt ↦ by
    rcases E.property.1 u w hEu hEwt with h | h
    · exact hinc.1 h
    · exact hinc.2 h
  exact hEW (hsub ⟨hEt, hEw⟩)

/-- If two slices `slice t₁ w₁` and `slice t₂ w₂` inside `W` intersect (with `w₁, w₂ ∈ R`),
then `w₁` and `w₂` are comparable, and if `w₁ < w₂` then `t₂ < w₁`. -/
private theorem slice_inter_props {W : Set Space} {t₁ w₁ t₂ w₂ : T}
    (h1 : slice t₁ w₁ ⊆ W) (h2 : slice t₂ w₂ ⊆ W)
    (ht1 : t₁ < w₁) (ht2 : t₂ < w₂) (hw1 : ¬(cone w₁ ⊆ W)) (hw2 : ¬(cone w₂ ⊆ W))
    (hinter : (slice t₁ w₁ ∩ slice t₂ w₂).Nonempty) :
    (w₁ ≤ w₂ ∨ w₂ ≤ w₁) ∧ (w₁ < w₂ → t₂ < w₁) ∧ (w₂ < w₁ → t₁ < w₂) := by
  obtain ⟨D, hD1, hD2⟩ := hinter
  have hcomp : w₁ ≤ w₂ ∨ w₂ ≤ w₁ := by
    rcases D.property.1 t₁ t₂ hD1.1 hD2.1 with hle | hle
    · exact (slice_no_branching h1 hw2 (hle.trans ht2.le)).symm
    · exact slice_no_branching h2 hw1 (hle.trans ht1.le)
  refine ⟨hcomp, fun hlt ↦ ?_, fun hlt ↦ ?_⟩
  · rcases tree_comparable ht2.le hlt.le with h | h
    · exact lt_of_le_of_ne h fun heq ↦
        Bool.false_ne_true (hD1.2.symm.trans (heq ▸ hD2.1))
    · exact False.elim (Bool.false_ne_true (hD1.2.symm.trans (D.property.2 w₁ t₂ hD2.1 h)))
  · rcases tree_comparable ht1.le hlt.le with h | h
    · exact lt_of_le_of_ne h fun heq ↦
        Bool.false_ne_true (hD2.2.symm.trans (heq ▸ hD1.1))
    · exact False.elim (Bool.false_ne_true (hD2.2.symm.trans (D.property.2 w₂ t₁ hD1.1 h)))

/-- Any two nodes in the same connected component of the slice-intersection graph on `L₁` are
comparable in `T`, proved by strong induction on path length. -/
private theorem slice_path_comparable {W : Set Space} {L₁ : Set T} {tOf : L₁ → T}
    (hsub : ∀ w : L₁, slice (tOf w) w.val ⊆ W)
    (hlt : ∀ w : L₁, tOf w < w.val)
    (hR : ∀ w : L₁, ¬(cone w.val ⊆ W)) :
    ∀ (n : ℕ) (f : Fin (n + 1) → L₁),
      (∀ i : Fin n, (slice (tOf (f i.castSucc)) (f i.castSucc).val ∩
        slice (tOf (f i.succ)) (f i.succ).val).Nonempty) →
      (f 0).val ≤ (f (Fin.last n)).val ∨ (f (Fin.last n)).val ≤ (f 0).val := by
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro f hf
    match n with
    | 0 => exact Or.inl le_rfl
    | 1 =>
      exact (slice_inter_props (hsub (f 0)) (hsub (f 1)) (hlt (f 0)) (hlt (f 1))
        (hR (f 0)) (hR (f 1)) (hf 0)).1
    | m + 2 =>
      by_contra hinc
      push Not at hinc
      have hsubpath : ∀ (a b : ℕ) (hab : a ≤ b) (hb : b ≤ m + 2) (hlen : b - a < m + 2),
          (f ⟨a, by omega⟩).val ≤ (f ⟨b, by omega⟩).val ∨
            (f ⟨b, by omega⟩).val ≤ (f ⟨a, by omega⟩).val := by
        intro a b hab hb hlen
        let g : Fin ((b - a) + 1) → L₁ := fun j ↦ f ⟨a + j.val, by omega⟩
        have hg := ih (b - a) hlen g fun j ↦ by
          have hj1 : g j.castSucc = f (⟨a + j.val, by omega⟩ : Fin (m + 2)).castSucc :=
            congrArg f (Fin.ext (by dsimp))
          have hj2 : g j.succ = f (⟨a + j.val, by omega⟩ : Fin (m + 2)).succ :=
            congrArg f (Fin.ext (by dsimp; omega))
          rw [hj1, hj2]
          exact hf ⟨a + j.val, by omega⟩
        have h0 : g 0 = f ⟨a, by omega⟩ := congrArg f (Fin.ext (Nat.add_zero a))
        have hlast : g (Fin.last (b - a)) = f ⟨b, by omega⟩ :=
          congrArg f (Fin.ext (by dsimp; omega))
        rwa [h0, hlast] at hg
      have hmid_lt : ∀ (i : ℕ) (hi1 : 0 < i) (hi2 : i < m + 2),
          (f ⟨i, by omega⟩).val < (f 0).val ∧
            (f ⟨i, by omega⟩).val < (f (Fin.last (m + 2))).val := by
        intro i hi1 hi2
        have hc0 := hsubpath 0 i (by omega) (by omega) (by omega)
        have hcn := hsubpath i (m + 2) (by omega) le_rfl (by omega)
        have hlt0 : (f ⟨i, by omega⟩).val < (f 0).val := by
          rcases hc0 with h0i | hi0
          · exfalso
            rcases hcn with hin | hni
            · exact hinc.1 (h0i.trans hin)
            · rcases tree_comparable h0i hni with h | h
              · exact hinc.1 h
              · exact hinc.2 h
          · exact lt_of_le_of_ne hi0 fun heq ↦ by
              rcases hcn with hin | hni
              · exact hinc.1 (heq ▸ hin)
              · exact hinc.2 (heq ▸ hni)
        have hltn : (f ⟨i, by omega⟩).val < (f (Fin.last (m + 2))).val := by
          rcases hcn with hin | hni
          · exact lt_of_le_of_ne hin fun heq ↦ hinc.2 (heq ▸ hlt0.le)
          · exact False.elim (hinc.2 (hni.trans hlt0.le))
        exact ⟨hlt0, hltn⟩
      have h1 := hmid_lt 1 (by omega) (by omega)
      have hm1 := hmid_lt (m + 1) (by omega) (by omega)
      have ht0_lt_1 : tOf (f 0) < (f ⟨1, by omega⟩).val :=
        (slice_inter_props (hsub (f 0)) (hsub (f ⟨1, by omega⟩))
          (hlt (f 0)) (hlt (f ⟨1, by omega⟩)) (hR (f 0)) (hR (f ⟨1, by omega⟩)) (hf 0)).2.2 h1.1
      have htn_lt_m1 : tOf (f (Fin.last (m + 2))) < (f ⟨m + 1, by omega⟩).val := by
        have hlast := hf ⟨m + 1, by omega⟩
        exact (slice_inter_props (hsub (f ⟨m + 1, by omega⟩)) (hsub (f (Fin.last (m + 2))))
          (hlt (f ⟨m + 1, by omega⟩)) (hlt (f (Fin.last (m + 2))))
          (hR (f ⟨m + 1, by omega⟩)) (hR (f (Fin.last (m + 2)))) hlast).2.1 hm1.2
      rcases tree_comparable h1.1.le hm1.1.le with h1m | hm1'
      · have hle : tOf (f 0) ≤ (f (Fin.last (m + 2))).val :=
          ht0_lt_1.le.trans (h1m.trans hm1.2.le)
        rcases slice_no_branching (hsub (f 0)) (hR (f (Fin.last (m + 2)))) hle with h | h
        · exact hinc.2 h
        · exact hinc.1 h
      · have hle : tOf (f (Fin.last (m + 2))) ≤ (f 0).val :=
          htn_lt_m1.le.trans (hm1'.trans h1.1.le)
        rcases slice_no_branching (hsub (f (Fin.last (m + 2)))) (hR (f 0)) hle with h | h
        · exact hinc.1 h
        · exact hinc.2 h

/-- Disjointification of a family of slices `slice (tL w) w.val` inside `W` (with `w ∈ R`):
connected components of the intersection graph are chains (hence countable), yielding a pairwise
disjoint clopen refinement covering `⋃ w, slice (tL w) w.val`. -/
private theorem disjointify_slices {W : Set Space} {L₁ : Set T} {tL : L₁ → T}
    (hL_W : ∀ w : L₁, slice (tL w) w.val ⊆ W)
    (htL_lt : ∀ w : L₁, tL w < w.val)
    (hR : ∀ w : L₁, ¬(cone w.val ⊆ W)) :
    ∃ (ι : Type) (piece : ι → Set Space) (owner : ι → L₁),
      (∀ i, IsClopen (piece i)) ∧
      (∀ i, piece i ⊆ slice (tL (owner i)) (owner i).val) ∧
      (Pairwise fun i j ↦ Disjoint (piece i) (piece j)) ∧
      (⋃ w : L₁, slice (tL w) w.val) ⊆ ⋃ i : ι, piece i := by
  classical
  let Edge : L₁ → L₁ → Prop := fun w₁ w₂ ↦
    (slice (tL w₁) w₁.val ∩ slice (tL w₂) w₂.val).Nonempty
  let Conn : L₁ → L₁ → Prop := fun w₁ w₂ ↦
    ∃ (n : ℕ) (f : Fin (n + 1) → L₁),
      f 0 = w₁ ∧ f (Fin.last n) = w₂ ∧ ∀ i : Fin n, Edge (f i.castSucc) (f i.succ)
  have hConn_refl : ∀ w : L₁, Conn w w := fun w ↦
    ⟨0, fun _ ↦ w, rfl, rfl, fun i ↦ i.elim0⟩
  have hConn_symm : ∀ {w₁ w₂ : L₁}, Conn w₁ w₂ → Conn w₂ w₁ := by
    rintro w₁ w₂ ⟨n, f, h0, hn, hf⟩
    refine ⟨n, fun i ↦ f i.rev, ?_, ?_, fun i ↦ ?_⟩
    · simpa only [Fin.rev_zero] using hn
    · simpa only [Fin.rev_last] using h0
    · have hi := hf ⟨n - 1 - i.val, by omega⟩
      have h1 : (⟨n - 1 - i.val, by omega⟩ : Fin n).castSucc = i.succ.rev := by
        apply Fin.ext; dsimp [Fin.rev]; omega
      have h2 : (⟨n - 1 - i.val, by omega⟩ : Fin n).succ = i.castSucc.rev := by
        apply Fin.ext; dsimp [Fin.rev]; omega
      rw [h1, h2] at hi
      obtain ⟨D, hD1, hD2⟩ := hi
      exact ⟨D, hD2, hD1⟩
  have hConn_trans : ∀ {w₁ w₂ w₃ : L₁}, Conn w₁ w₂ → Conn w₂ w₃ → Conn w₁ w₃ := by
    rintro w₁ w₂ w₃ ⟨n, f, hf0, hfn, hfe⟩ ⟨m, g, hg0, hgm, hge⟩
    let h : Fin ((n + m) + 1) → L₁ := fun i ↦
      if hi : i.val ≤ n then f ⟨i.val, by omega⟩ else g ⟨i.val - n, by omega⟩
    refine ⟨n + m, h, ?_, ?_, fun i ↦ ?_⟩
    · simp only [Fin.coe_ofNat_eq_mod, Nat.zero_mod, zero_le, ↓reduceDIte, Fin.zero_eta, hf0, h]
    · dsimp only [Fin.val_last, add_le_iff_nonpos_right, nonpos_iff_eq_zero, h]
      split_ifs with hi
      · have hm0 : m = 0 := by omega
        subst hm0
        have hlast : (⟨n + 0, by omega⟩ : Fin (n + 1)) = Fin.last n := Fin.ext (Nat.add_zero n)
        rw [hlast, hfn, ← hg0]
        exact hgm
      · convert hgm using 2; apply Fin.ext; dsimp; omega
    · dsimp only [h]
      by_cases h1 : i.val < n
      · have hle1 : i.val ≤ n := h1.le
        have hle2 : i.val + 1 ≤ n := h1
        simp only [Fin.val_castSucc, Fin.val_succ, hle1, hle2, ↓reduceDIte]
        exact hfe ⟨i.val, h1⟩
      · by_cases h2 : i.val = n
        · have hle1 : i.val ≤ n := h2.le
          have hle2 : ¬(i.val + 1 ≤ n) := by omega
          simp only [Fin.val_castSucc, Fin.val_succ, hle1, hle2, ↓reduceDIte]
          have hfn' : f ⟨i.val, by omega⟩ = g 0 := by
            have : (⟨i.val, by omega⟩ : Fin (n + 1)) = Fin.last n := Fin.ext h2
            rw [this, hfn, hg0]
          have hmpos : 0 < m := by omega
          have hg1 : (⟨i.val + 1 - n, by omega⟩ : Fin (m + 1)) = (⟨0, hmpos⟩ : Fin m).succ := by
            apply Fin.ext; dsimp; omega
          rw [hfn', hg1]
          exact hge ⟨0, hmpos⟩
        · have hle1 : ¬(i.val ≤ n) := by omega
          have hle2 : ¬(i.val + 1 ≤ n) := by omega
          simp only [Fin.val_castSucc, Fin.val_succ, hle1, hle2, ↓reduceDIte]
          have h1' : (⟨i.val - n, by omega⟩ : Fin (m + 1)) =
              (⟨i.val - n, by omega⟩ : Fin m).castSucc := rfl
          have h2' : (⟨i.val + 1 - n, by omega⟩ : Fin (m + 1)) =
              (⟨i.val - n, by omega⟩ : Fin m).succ := Fin.ext (by dsimp; omega)
          rw [h1', h2']
          exact hge ⟨i.val - n, by omega⟩
  let compSet : L₁ → Set L₁ := fun w₀ ↦ {w : L₁ | Conn w₀ w}
  have hcomp_cnt : ∀ w₀ : L₁, (compSet w₀).Countable := by
    intro w₀
    have hchain : ∀ s ∈ (Subtype.val '' compSet w₀ : Set T),
        ∀ t ∈ (Subtype.val '' compSet w₀ : Set T), s ≤ t ∨ t ≤ s := by
      rintro _ ⟨w₁, hw₁, rfl⟩ _ ⟨w₂, hw₂, rfl⟩
      obtain ⟨n, f, hf0, hfn, hfe⟩ := hConn_trans (hConn_symm hw₁) hw₂
      have := slice_path_comparable hL_W htL_lt hR n f hfe
      rwa [hf0, hfn] at this
    exact (chain_countable hchain).preimage Subtype.val_injective |>.mono
      (subset_preimage_image Subtype.val _)
  have hcomp_disj : ∀ w₁ w₂ : L₁, compSet w₁ ≠ compSet w₂ →
      Disjoint (⋃ w ∈ compSet w₁, slice (tL w) w.val) (⋃ w ∈ compSet w₂, slice (tL w) w.val) := by
    intro w₁ w₂ hne
    rw [disjoint_left]
    intro D hD1 hD2
    obtain ⟨a, ha, hDa⟩ := mem_iUnion₂.1 hD1
    obtain ⟨b, hb, hDb⟩ := mem_iUnion₂.1 hD2
    have hab : Conn a b := ⟨1, ![a, b], rfl, rfl, fun i ↦ by fin_cases i; exact ⟨D, hDa, hDb⟩⟩
    have h12 : Conn w₁ w₂ := hConn_trans ha (hConn_trans hab (hConn_symm hb))
    apply hne
    ext z
    exact ⟨fun hz ↦ hConn_trans (hConn_symm h12) hz, fun hz ↦ hConn_trans h12 hz⟩
  let CompRange := range compSet
  have hcomp_enum : ∀ Ω : CompRange, ∃ e : ℕ → L₁,
      (∀ n, e n ∈ Ω.val) ∧ ∀ w ∈ Ω.val, ∃ n, e n = w := by
    intro Ω
    obtain ⟨w₀, hw₀⟩ := Ω.property
    have hne : Ω.val.Nonempty := ⟨w₀, hw₀ ▸ hConn_refl w₀⟩
    have hc : Ω.val.Countable := hw₀ ▸ hcomp_cnt w₀
    have : Countable Ω.val := hc.to_subtype
    have : Nonempty Ω.val := hne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat Ω.val
    exact ⟨fun n ↦ (e n).val, fun n ↦ (e n).property, fun w hw ↦
      let ⟨n, hn⟩ := he ⟨w, hw⟩; ⟨n, congrArg Subtype.val hn⟩⟩
  choose eComp heComp_mem heComp_surj using hcomp_enum
  let piece : CompRange × ℕ → Set Space := fun p ↦
    slice (tL (eComp p.1 p.2)) (eComp p.1 p.2).val \
      ⋃ j < p.2, slice (tL (eComp p.1 j)) (eComp p.1 j).val
  refine ⟨CompRange × ℕ, piece, fun p ↦ eComp p.1 p.2, ?_, fun _ ↦ sdiff_subset, ?_, ?_⟩
  · intro p
    exact (isClopen_slice _ _).diff
      ((finite_lt_nat p.2).isClopen_biUnion fun j _ ↦ isClopen_slice _ _)
  · intro p₁ p₂ hne
    by_cases hΩ : p₁.1 = p₂.1
    · rcases p₁ with ⟨Ω₁, n₁⟩; rcases p₂ with ⟨Ω₂, n₂⟩
      dsimp only at hΩ; subst hΩ
      have hn : n₁ ≠ n₂ := fun h ↦ hne (Prod.ext rfl h)
      rw [disjoint_left]
      intro D h1 h2
      rcases lt_or_gt_of_ne hn with hlt | hgt
      · exact h2.2 (mem_iUnion₂.2 ⟨n₁, hlt, h1.1⟩)
      · exact h1.2 (mem_iUnion₂.2 ⟨n₂, hgt, h2.1⟩)
    · obtain ⟨w₁, hw₁⟩ := p₁.1.property
      obtain ⟨w₂, hw₂⟩ := p₂.1.property
      have hne' : compSet w₁ ≠ compSet w₂ := fun h ↦
        hΩ (Subtype.ext (hw₁.symm.trans (h.trans hw₂)))
      refine (hcomp_disj w₁ w₂ hne').mono ?_ ?_
      · exact sdiff_subset.trans
          (subset_biUnion_of_mem (u := fun w ↦ slice (tL w) w.val)
            (hw₁.symm ▸ heComp_mem p₁.1 p₁.2))
      · exact sdiff_subset.trans
          (subset_biUnion_of_mem (u := fun w ↦ slice (tL w) w.val)
            (hw₂.symm ▸ heComp_mem p₂.1 p₂.2))
  · intro D hD
    obtain ⟨w, hw⟩ := mem_iUnion.1 hD
    let Ω : CompRange := ⟨compSet w, ⟨w, rfl⟩⟩
    have hex : ∃ n : ℕ, D ∈ slice (tL (eComp Ω n)) (eComp Ω n).val := by
      obtain ⟨n, hn⟩ := heComp_surj Ω w (hConn_refl w)
      exact ⟨n, hn ▸ hw⟩
    let n₀ := Nat.find hex
    exact mem_iUnion.2 ⟨(Ω, n₀), Nat.find_spec hex, fun hmem ↦ by
      obtain ⟨j, hj, hDj⟩ := mem_iUnion₂.1 hmem
      exact Nat.find_min hex hj hDj⟩

/-- A canonical wedge `wedge k F` (containing all `R`-immediate extensions of `k ∈ R`) is either
contained in or disjoint from any slice `slice t w ⊆ W` (`t < w`, `w ∈ R`). -/
private theorem wedge_vs_slice_dichotomy {W : Set Space} {k w t : T} {F : Finset T}
    (hkR : ¬(cone k ⊆ W)) (hwR : ¬(cone w ⊆ W)) (htw : t < w) (hsliceW : slice t w ⊆ W)
    (hF_R : ∀ s : T, k < s → (∀ v : T, v ≤ s → v ≤ k ∨ v = s) → ¬(cone s ⊆ W) → s ∈ F) :
    wedge k F ⊆ slice t w ∨ Disjoint (wedge k F) (slice t w) := by
  have hR_down : ∀ {a b : T}, a ≤ b → ¬(cone b ⊆ W) → ¬(cone a ⊆ W) := fun hab hb ha ↦
    hb (fun D hDb ↦ ha (D.property.2 _ _ hDb hab))
  by_cases hinter : (wedge k F ∩ slice t w).Nonempty
  · left
    obtain ⟨D, hDk, hDw⟩ := hinter
    have hkw_comp : k ≤ w ∨ w ≤ k := by
      rcases D.property.1 k t hDk.1 hDw.1 with hle | hle
      · exact Or.inl (hle.trans htw.le)
      · exact slice_no_branching hsliceW hkR hle
    have hkw_lt : k < w := by
      rcases hkw_comp with hle | hle
      · exact lt_of_le_of_ne hle fun heq ↦
          Bool.false_ne_true (hDw.2.symm.trans (heq ▸ hDk.1))
      · exact False.elim (Bool.false_ne_true (hDw.2.symm.trans (D.property.2 w k hDk.1 hle)))
    obtain ⟨s, hks, hsw, himm⟩ := exists_immExtend_le hkw_lt
    have hsF : s ∈ F := hF_R s hks himm (hR_down hsw hwR)
    have htk : t ≤ k := by
      rcases D.property.1 t k hDw.1 hDk.1 with hle | hle
      · exact hle
      · rcases tree_comparable htw.le hsw with hts | hst
        · rcases himm t hts with htk' | heq
          · exact htk'
          · exact False.elim (Bool.false_ne_true ((hDk.2 s hsF).symm.trans (heq ▸ hDw.1)))
        · exact False.elim (Bool.false_ne_true ((hDk.2 s hsF).symm.trans
            (D.property.2 s t hDw.1 hst)))
    intro E hEk
    refine ⟨E.property.2 t k hEk.1 htk, Bool.eq_false_iff.2 fun hEw ↦ ?_⟩
    exact Bool.false_ne_true ((hEk.2 s hsF).symm.trans (E.property.2 s w hEw hsw))
  · right
    exact Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hinter)

/-- Canonical wedges at distinct nodes `k₁, k₂ ∈ R` (each forbidding all `R`-immediate extensions)
are pairwise disjoint. -/
private theorem wedge_pairwiseDisjoint {W : Set Space} {K₁ : Set T} {FK : K₁ → Finset T}
    (hKR : ∀ k : K₁, ¬(cone k.val ⊆ W))
    (hF_R : ∀ (k : K₁) (s : T), k.val < s → (∀ v : T, v ≤ s → v ≤ k.val ∨ v = s) →
      ¬(cone s ⊆ W) → s ∈ FK k) :
    Pairwise fun k₁ k₂ : K₁ ↦ Disjoint (wedge k₁.val (FK k₁)) (wedge k₂.val (FK k₂)) := by
  have hR_down : ∀ {a b : T}, a ≤ b → ¬(cone b ⊆ W) → ¬(cone a ⊆ W) := fun hab hb ha ↦
    hb (fun D hDb ↦ ha (D.property.2 _ _ hDb hab))
  intro k₁ k₂ hne
  rw [disjoint_left]
  intro D h1 h2
  rcases D.property.1 k₁.val k₂.val h1.1 h2.1 with hle | hle
  · have hlt : k₁.val < k₂.val := lt_of_le_of_ne hle fun h ↦ hne (Subtype.ext h)
    obtain ⟨s, hks, hsk2, himm⟩ := exists_immExtend_le hlt
    have hsF : s ∈ FK k₁ := hF_R k₁ s hks himm (hR_down hsk2 (hKR k₂))
    exact Bool.false_ne_true ((h1.2 s hsF).symm.trans (D.property.2 s k₂.val h2.1 hsk2))
  · have hlt : k₂.val < k₁.val := lt_of_le_of_ne hle fun h ↦ hne (Subtype.ext h.symm)
    obtain ⟨s, hks, hsk1, himm⟩ := exists_immExtend_le hlt
    have hsF : s ∈ FK k₂ := hF_R k₂ s hks himm (hR_down hsk1 (hKR k₁))
    exact Bool.false_ne_true ((h2.2 s hsF).symm.trans (D.property.2 s k₁.val h1.1 hsk1))

/-- Every `cone m` with `m ∈ M` (`cone m ⊆ W`) is either contained in `W_Z` or disjoint from it. -/
private theorem cone_vs_WZ_dichotomy {W : Set Space} {K₁ L₁ : Set T}
    {FK : K₁ → Finset T} {K₁' : Set K₁} {tL : L₁ → T}
    (hKR : ∀ k : K₁, ¬(cone k.val ⊆ W))
    (hFK_imm : ∀ (k : K₁), ∀ s ∈ FK k, k.val < s ∧ ∀ v : T, v ≤ s → v ≤ k.val ∨ v = s)
    (hLR : ∀ w : L₁, ¬(cone w.val ⊆ W))
    (htL_lt : ∀ w : L₁, tL w < w.val)
    {emptyChain : Space} [Decidable (emptyChain ∈ W)]
    (hempty : ∀ t : T, emptyChain.val t = false)
    {m : T} (hmM : cone m ⊆ W) :
    let W_Z : Set Space :=
      (if emptyChain ∈ W then {emptyChain} else ∅) ∪
        (⋃ k ∈ K₁', wedge k.val (FK k)) ∪ (⋃ w : L₁, slice (tL w) w.val)
    cone m ⊆ W_Z ∨ Disjoint (cone m) W_Z := by
  intro W_Z
  have hR_down : ∀ {a b : T}, a ≤ b → ¬(cone b ⊆ W) → ¬(cone a ⊆ W) := fun hab hb ha ↦
    hb (fun D hDb ↦ ha (D.property.2 _ _ hDb hab))
  by_cases hinter : (cone m ∩ W_Z).Nonempty
  · left
    obtain ⟨D, hDm, hDWZ⟩ := hinter
    rcases hDWZ with (hD0 | hDK) | hDL
    · exfalso
      have hEq : D = emptyChain := by
        split_ifs at hD0
        · exact hD0
        · exact False.elim hD0
      rw [hEq] at hDm
      exact Bool.false_ne_true ((hempty m).symm.trans hDm)
    · obtain ⟨k, hk', hDk⟩ := mem_iUnion₂.1 hDK
      have hkm : k.val < m := by
        rcases D.property.1 k.val m hDk.1 hDm with hle | hle
        · exact lt_of_le_of_ne hle fun heq ↦ hKR k (heq ▸ hmM)
        · exact False.elim (hKR k (fun E hEk ↦ hmM (E.property.2 m k.val hEk hle)))
      obtain ⟨s, hks, hsm, himm⟩ := exists_immExtend_le hkm
      have hsnot : s ∉ FK k := fun hsF ↦
        Bool.false_ne_true ((hDk.2 s hsF).symm.trans (D.property.2 s m hDm hsm))
      refine fun E hEm ↦ Or.inl (Or.inr (mem_iUnion₂.2 ⟨k, hk', ?_, ?_⟩))
      · exact E.property.2 k.val m hEm hkm.le
      · intro r hrF
        have hr_imm := hFK_imm k r hrF
        exact Bool.eq_false_iff.2 fun hEr ↦ by
          have hEs : E.val s = true := E.property.2 s m hEm hsm
          rcases E.property.1 r s hEr hEs with hrs | hsr
          · rcases himm r hrs with hrk | rfl
            · exact hr_imm.1.not_ge hrk
            · exact hsnot hrF
          · rcases hr_imm.2 s hsr with hsk | rfl
            · exact hks.not_ge hsk
            · exact hsnot hrF
    · obtain ⟨w, hDw⟩ := mem_iUnion.1 hDL
      have htm : tL w < m := by
        rcases D.property.1 (tL w) m hDw.1 hDm with hle | hle
        · exact lt_of_le_of_ne hle fun heq ↦ hR_down (htL_lt w).le (hLR w) (heq ▸ hmM)
        · exact False.elim (hR_down (htL_lt w).le (hLR w)
            (fun E hEt ↦ hmM (E.property.2 m (tL w) hEt hle)))
      have hmw_inc : ¬(m ≤ w.val) ∧ ¬(w.val ≤ m) :=
        ⟨fun hmw ↦ hR_down hmw (hLR w) hmM,
         fun hwm ↦ Bool.false_ne_true (hDw.2.symm.trans (D.property.2 w.val m hDm hwm))⟩
      refine fun E hEm ↦ Or.inr (mem_iUnion.2 ⟨w, E.property.2 (tL w) m hEm htm.le, ?_⟩)
      exact Bool.eq_false_iff.2 fun hEw ↦ by
        rcases E.property.1 m w.val hEm hEw with h | h
        · exact hmw_inc.1 h
        · exact hmw_inc.2 h
  · right
    exact Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hinter)

/-- Local finiteness of a four-block disjoint open refinement of `W`: one singleton block, two
pairwise-disjoint open blocks, and one block of finitely covered pairwise-disjoint open sets. -/
private theorem locallyFinite_four_blocks {W : Set Space} {ιK ιL ιM ιU : Type*}
    {p0 : Space} {P0 : Prop} [Decidable P0] (h0o : IsOpen ({p0} : Set Space))
    {VK : ιK → Set Space} {VL : ιL → Set Space} {VM : ιM → Set Space}
    {U : ιU → Set Space} {FM : ιM → Finset ιU}
    (hKo : ∀ k, IsOpen (VK k)) (hLo : ∀ i, IsOpen (VL i)) (hMo : ∀ m, IsOpen (VM m))
    (hKdisj : Pairwise fun a b ↦ Disjoint (VK a) (VK b))
    (hLdisj : Pairwise fun a b ↦ Disjoint (VL a) (VL b))
    (hMdisj : Pairwise fun a b ↦ Disjoint (VM a) (VM b))
    (h0K : ∀ k, Disjoint ({p0} : Set Space) (VK k))
    (h0L : ∀ i, Disjoint ({p0} : Set Space) (VL i))
    (h0M : ∀ m, Disjoint ({p0} : Set Space) (VM m))
    (hKL : ∀ k i, Disjoint (VK k) (VL i))
    (hMK : ∀ m k, Disjoint (VM m) (VK k))
    (hML : ∀ m i, Disjoint (VM m) (VL i))
    (hcov : ∀ x ∈ W, x ∈ (⋃₀ ((if P0 then { {p0} } else ∅) ∪ range VK ∪ range VL ∪
      ⋃ m : ιM, (fun u : ιU ↦ VM m ∩ U u) '' (FM m : Set ιU)))) :
    let 𝒱 : Set (Set Space) :=
      (if P0 then { {p0} } else ∅) ∪ range VK ∪ range VL ∪
        ⋃ m : ιM, (fun u : ιU ↦ VM m ∩ U u) '' (FM m : Set ιU)
    ∀ x ∈ W, ∃ N : Set Space, IsOpen N ∧ x ∈ N ∧ {v ∈ 𝒱 | (v ∩ N).Nonempty}.Finite := by
  intro 𝒱 x hxW
  obtain ⟨v₀, hv₀, hxv₀⟩ := mem_sUnion.1 (hcov x hxW)
  rcases hv₀ with ((hv0 | hvK) | hvL) | hvM
  · split_ifs at hv0 with h0
    · rw [mem_singleton_iff.1 hv0] at hxv₀
      refine ⟨{p0}, h0o, hxv₀, (finite_singleton {p0}).subset ?_⟩
      rintro v ⟨hv, ⟨D, hDv, hD0⟩⟩
      rcases hv with ((h1 | h2) | h3) | h4
      · simpa only [mem_singleton_iff, h0, ↓reduceIte] using h1
      · obtain ⟨k, rfl⟩ := h2; exact False.elim ((disjoint_left.1 (h0K k)) hD0 hDv)
      · obtain ⟨i, rfl⟩ := h3; exact False.elim ((disjoint_left.1 (h0L i)) hD0 hDv)
      · obtain ⟨m, hm⟩ := mem_iUnion.1 h4; obtain ⟨u, _, rfl⟩ := hm
        exact False.elim ((disjoint_left.1 (h0M m)) hD0 hDv.1)
    · exact False.elim hv0
  · obtain ⟨k, rfl⟩ := hvK
    refine ⟨VK k, hKo k, hxv₀, (finite_singleton (VK k)).subset ?_⟩
    rintro v ⟨hv, ⟨D, hDv, hDk⟩⟩
    rcases hv with ((h1 | h2) | h3) | h4
    · split_ifs at h1
      · rw [mem_singleton_iff.1 h1] at hDv
        exact False.elim ((disjoint_left.1 (h0K k)) hDv hDk)
      · exact False.elim h1
    · obtain ⟨k', rfl⟩ := h2
      by_cases hEq : k' = k
      · rw [hEq]; rfl
      · exact False.elim ((disjoint_left.1 (hKdisj hEq)) hDv hDk)
    · obtain ⟨i, rfl⟩ := h3; exact False.elim ((disjoint_left.1 (hKL k i)) hDk hDv)
    · obtain ⟨m, hm⟩ := mem_iUnion.1 h4; obtain ⟨u, _, rfl⟩ := hm
      exact False.elim ((disjoint_left.1 (hMK m k)) hDv.1 hDk)
  · obtain ⟨i, rfl⟩ := hvL
    refine ⟨VL i, hLo i, hxv₀, (finite_singleton (VL i)).subset ?_⟩
    rintro v ⟨hv, ⟨D, hDv, hDi⟩⟩
    rcases hv with ((h1 | h2) | h3) | h4
    · split_ifs at h1
      · rw [mem_singleton_iff.1 h1] at hDv
        exact False.elim ((disjoint_left.1 (h0L i)) hDv hDi)
      · exact False.elim h1
    · obtain ⟨k, rfl⟩ := h2; exact False.elim ((disjoint_left.1 (hKL k i)) hDv hDi)
    · obtain ⟨j, rfl⟩ := h3
      by_cases hEq : j = i
      · rw [hEq]; rfl
      · exact False.elim ((disjoint_left.1 (hLdisj hEq)) hDv hDi)
    · obtain ⟨m, hm⟩ := mem_iUnion.1 h4; obtain ⟨u, _, rfl⟩ := hm
      exact False.elim ((disjoint_left.1 (hML m i)) hDv.1 hDi)
  · obtain ⟨m, hm⟩ := mem_iUnion.1 hvM
    obtain ⟨u₀, _, rfl⟩ := hm
    refine ⟨VM m, hMo m, hxv₀.1, ((FM m).finite_toSet.image fun u ↦ VM m ∩ U u).subset ?_⟩
    rintro v ⟨hv, ⟨D, hDv, hDm⟩⟩
    rcases hv with ((h1 | h2) | h3) | h4
    · split_ifs at h1
      · rw [mem_singleton_iff.1 h1] at hDv
        exact False.elim ((disjoint_left.1 (h0M m)) hDv hDm)
      · exact False.elim h1
    · obtain ⟨k, rfl⟩ := h2; exact False.elim ((disjoint_left.1 (hMK m k)) hDm hDv)
    · obtain ⟨i, rfl⟩ := h3; exact False.elim ((disjoint_left.1 (hML m i)) hDm hDv)
    · obtain ⟨m', hm'⟩ := mem_iUnion.1 h4; obtain ⟨u, huF, rfl⟩ := hm'
      have hEq : m' = m := by
        by_contra hne
        exact (disjoint_left.1 (hMdisj hne)) hDv.1 hDm
      subst hEq
      exact ⟨u, huF, rfl⟩

/-- The empty chain in `TodorcevicCorsonCompact.Space`. -/
private def emptyChain : Space :=
  ⟨fun _ ↦ false, fun _ _ h ↦ False.elim (Bool.false_ne_true h),
    fun _ _ h ↦ False.elim (Bool.false_ne_true h)⟩

/-- `{emptyChain}` is clopen in `TodorcevicCorsonCompact.Space`. -/
private theorem isClopen_singleton_emptyChain : IsClopen ({emptyChain} : Set Space) := by
  have heq : ({emptyChain} : Set Space) = (cone emptyNode)ᶜ := by
    ext D
    simp only [mem_singleton_iff, mem_compl_iff, cone, mem_ofPred_eq]
    constructor
    · rintro rfl; simp only [emptyChain, Bool.false_eq_true, not_false_eq_true]
    · intro h; apply Subtype.ext; funext t
      exact Bool.eq_false_iff.2 fun hDt ↦ h (D.property.2 emptyNode t hDt (emptyNode_le t))
  rw [heq]
  exact (isClopen_cone emptyNode).compl

/-- Any immediate extension `s` of `k` with `¬(cone s ⊆ W)` must belong to `F` whenever
`wedge k F ⊆ W` and `F` consists of immediate extensions of `k`. -/
private theorem mem_finset_of_immExtend_not_cone {W : Set Space} {k s : T} {F : Finset T}
    (hFimm : ∀ r ∈ F, k < r ∧ ∀ v : T, v ≤ r → v ≤ k ∨ v = r)
    (hFW : wedge k F ⊆ W) (hks : k < s) (himm : ∀ v : T, v ≤ s → v ≤ k ∨ v = s)
    (hsR : ¬(cone s ⊆ W)) : s ∈ F := by
  by_contra hsnot
  apply hsR
  intro D hDs
  apply hFW
  refine ⟨D.property.2 k s hDs hks.le, fun r hrF ↦ Bool.eq_false_iff.2 fun hDr ↦ ?_⟩
  have hr_imm := hFimm r hrF
  rcases D.property.1 r s hDr hDs with hrs | hsr
  · rcases himm r hrs with hrk | rfl
    · exact hr_imm.1.not_ge hrk
    · exact hsnot hrF
  · rcases hr_imm.2 s hsr with hsk | rfl
    · exact hks.not_ge hsk
    · exact hsnot hrF

/-- Every open cover `𝒰` of an open subset `W ⊆ TodorcevicCorsonCompact.Space` admits a locally
finite (in `W`) open refinement covering `W`. -/
private theorem open_subspace_paracompact (W : Set Space) (hWo : IsOpen W) :
    ParacompactSpace W := by
  classical
  refine paracompactSpace_iff_sets.2 fun 𝒰W h𝒰Wo h𝒰Wcov ↦ ?_
  have hlift : ∀ u : 𝒰W, ∃ V : Set Space, IsOpen V ∧ V ⊆ W ∧ Subtype.val ⁻¹' V = u.val := by
    intro u
    obtain ⟨V₀, hV₀o, hpre⟩ := isOpen_induced_iff.1 (h𝒰Wo u.val u.property)
    refine ⟨V₀ ∩ W, hV₀o.inter hWo, inter_subset_right, ?_⟩
    ext w
    change (w.val ∈ V₀ ∧ w.val ∈ W) ↔ w ∈ u.val
    rw [← hpre]; simp only [w.property, and_true, mem_preimage]
  choose U hUo hUW hUpre using hlift
  have hUcov : ∀ x ∈ W, ∃ u : 𝒰W, x ∈ U u := fun x hxW ↦ by
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (h𝒰Wcov.symm ▸ mem_univ (⟨x, hxW⟩ : W))
    refine ⟨⟨u, hu⟩, ?_⟩
    have hmem : (⟨x, hxW⟩ : W) ∈ (⟨u, hu⟩ : 𝒰W).val := hxu
    rw [← hUpre ⟨u, hu⟩] at hmem
    exact hmem
  let M : Set T := {t : T | cone t ⊆ W}
  let R : Set T := Mᶜ
  let M_min : Set T := {m ∈ M | ∀ t : T, t < m → t ∉ M}
  have hM_min_ex : ∀ t ∈ M, ∃ m ∈ M_min, m ≤ t := by
    intro t htM
    obtain ⟨m, ⟨hmt, hmM⟩, hmMin⟩ := exists_min_le (P := {u : T | u ≤ t ∧ u ∈ M})
      (fun _ h ↦ h.1) ⟨t, le_rfl, htM⟩
    exact ⟨m, ⟨hmM, fun u hum huM ↦ hum.not_ge (hmMin u ⟨hum.le.trans hmt, huM⟩)⟩, hmt⟩
  have hM_min_disj : Pairwise fun m₁ m₂ : M_min ↦ Disjoint (cone m₁.val) (cone m₂.val) := by
    intro m₁ m₂ hne; rw [disjoint_left]; intro D hD1 hD2
    rcases D.property.1 m₁.val m₂.val hD1 hD2 with hle | hle
    · exact m₂.property.2 m₁.val (lt_of_le_of_ne hle fun h ↦ hne (Subtype.ext h)) m₁.property.1
    · exact m₁.property.2 m₂.val
        (lt_of_le_of_ne hle fun h ↦ hne (Subtype.ext h.symm)) m₂.property.1
  let K₁ : Set T := {k ∈ R | principal k ∈ W}
  have hK₁_wedge : ∀ k : K₁, ∃ (u : 𝒰W) (F : Finset T),
      (∀ s ∈ F, k.val < s ∧ ∀ v : T, v ≤ s → v ≤ k.val ∨ v = s) ∧ wedge k.val F ⊆ U u := by
    intro k
    obtain ⟨u, hku⟩ := hUcov (principal k.val) k.property.2
    obtain ⟨F, hFimm, hFsub⟩ := exists_wedge_subset_of_principal (hUo u) hku
    exact ⟨u, F, hFimm, hFsub⟩
  choose uK FK hFK_imm hFK_sub using hK₁_wedge
  have hFK_contains_R : ∀ (k : K₁) (s : T),
      k.val < s → (∀ v : T, v ≤ s → v ≤ k.val ∨ v = s) → ¬(cone s ⊆ W) → s ∈ FK k :=
    fun k _ hks himm hsR ↦
      mem_finset_of_immExtend_not_cone (hFK_imm k) ((hFK_sub k).trans (hUW (uK k))) hks himm hsR
  let L₁ : Set T := {w ∈ R | ∃ (t : T) (u : 𝒰W), t < w ∧ slice t w ⊆ U u}
  choose tL uL htL_lt hL_sub using fun w : L₁ ↦ w.property.2
  have hL_W : ∀ w : L₁, slice (tL w) w.val ⊆ W := fun w ↦ (hL_sub w).trans (hUW (uL w))
  obtain ⟨ιL, pieceL, ownerL, hpieceL_clopen, hpieceL_slice, hpieceL_disj, hpieceL_cov⟩ :=
    disjointify_slices hL_W htL_lt (fun w ↦ w.property.1)
  have hEmpty_clopen : IsClopen ({emptyChain} : Set Space) := isClopen_singleton_emptyChain
  let W_L : Set Space := ⋃ w : L₁, slice (tL w) w.val
  let K₁' : Set K₁ := {k : K₁ | Disjoint (wedge k.val (FK k)) W_L}
  let W_Z : Set Space :=
    (if emptyChain ∈ W then {emptyChain} else ∅) ∪ (⋃ k ∈ K₁', wedge k.val (FK k)) ∪ W_L
  have hM_vs_WZ : ∀ m : M_min, cone m.val ⊆ W_Z ∨ Disjoint (cone m.val) W_Z := fun m ↦
    cone_vs_WZ_dichotomy (K₁' := K₁') (fun k : K₁ ↦ k.property.1) hFK_imm
      (fun w : L₁ ↦ w.property.1) htL_lt (fun _ ↦ rfl) m.property.1
  let M_min' : Set M_min := {m : M_min | Disjoint (cone m.val) W_Z}
  have hM_fin : ∀ m : M_min', ∃ F : Finset 𝒰W, cone m.val.val ⊆ ⋃ u ∈ F, U u := fun m ↦
    ((isClopen_cone m.val.val).isClosed.isCompact).elim_finite_subcover U hUo fun D hD ↦
      let ⟨u, hu⟩ := hUcov D (m.val.property.1 hD); mem_iUnion.2 ⟨u, hu⟩
  choose FM hFM_cov using hM_fin
  let VK : K₁' → Set Space := fun k ↦ wedge k.val.val (FK k.val)
  let VM : M_min' → Set Space := fun m ↦ cone m.val.val
  let 𝒱 : Set (Set Space) :=
    (if emptyChain ∈ W then { {emptyChain} } else ∅) ∪ range VK ∪ range pieceL ∪
      ⋃ m : M_min', (fun u : 𝒰W ↦ VM m ∩ U u) '' (FM m : Set 𝒰W)
  have h𝒱cov : ∀ x ∈ W, x ∈ ⋃₀ 𝒱 := by
    intro x hxW
    refine mem_sUnion.2 ?_
    by_cases hxM : ∃ t : T, x.val t = true ∧ t ∈ M
    · obtain ⟨t, hxt, htM⟩ := hxM
      obtain ⟨m, hmMin, hmt⟩ := hM_min_ex t htM
      have hxm : x ∈ cone m := x.property.2 m t hxt hmt
      rcases hM_vs_WZ ⟨m, hmMin⟩ with hsub | hdisj
      · rcases hsub hxm with (hx0 | hxK) | hxL
        · exfalso; split_ifs at hx0
          · have hEq : x = emptyChain := mem_singleton_iff.1 hx0
            rw [hEq] at hxm; exact Bool.false_ne_true hxm
          · exact hx0
        · obtain ⟨k, hk', hxk⟩ := mem_iUnion₂.1 hxK
          exact ⟨VK ⟨k, hk'⟩, Or.inl (Or.inl (Or.inr ⟨⟨k, hk'⟩, rfl⟩)), hxk⟩
        · obtain ⟨i, hi⟩ := mem_iUnion.1 (hpieceL_cov hxL)
          exact ⟨pieceL i, Or.inl (Or.inr ⟨i, rfl⟩), hi⟩
      · obtain ⟨u, huF, hxu⟩ := mem_iUnion₂.1 (hFM_cov ⟨⟨m, hmMin⟩, hdisj⟩ hxm)
        exact ⟨VM ⟨⟨m, hmMin⟩, hdisj⟩ ∩ U u,
          Or.inr (mem_iUnion.2 ⟨⟨⟨m, hmMin⟩, hdisj⟩, ⟨u, huF, rfl⟩⟩), ⟨hxm, hxu⟩⟩
    · push Not at hxM
      by_cases hxne : ∃ t : T, x.val t = true
      · by_cases hxMax : ∃ k : T, x.val k = true ∧ ∀ t : T, x.val t = true → t ≤ k
        · obtain ⟨k, hxk, hkMax⟩ := hxMax
          have hxeq : x = principal k := by
            apply Subtype.ext; funext t
            cases hxt : x.val t <;> cases hpk : (principal k).val t
            · rfl
            · exact False.elim (Bool.false_ne_true
                (hxt.symm.trans (x.property.2 t k hxk ((principal_apply k t).1 hpk))))
            · exact False.elim (Bool.false_ne_true
                (hpk.symm.trans ((principal_apply k t).2 (hkMax t hxt))))
            · rfl
          let k₁ : K₁ := ⟨k, hxM k hxk, hxeq ▸ hxW⟩
          have hxin : x ∈ wedge k (FK k₁) := by
            rw [hxeq]
            exact ⟨(principal_apply k k).2 le_rfl, fun s hsF ↦ Bool.eq_false_iff.2 fun hle ↦
              (hFK_imm k₁ s hsF).1.not_ge ((principal_apply k s).1 hle)⟩
          by_cases hdisj : Disjoint (wedge k (FK k₁)) W_L
          · exact ⟨VK ⟨k₁, hdisj⟩, Or.inl (Or.inl (Or.inr ⟨⟨k₁, hdisj⟩, rfl⟩)), hxin⟩
          · rw [Set.not_disjoint_iff] at hdisj
            obtain ⟨D, hDk, hDL⟩ := hdisj
            obtain ⟨w, hDw⟩ := mem_iUnion.1 hDL
            rcases wedge_vs_slice_dichotomy k₁.property.1 w.property.1 (htL_lt w) (hL_W w)
                (hFK_contains_R k₁) with hsub | hdisj'
            · obtain ⟨i, hi⟩ := mem_iUnion.1 (hpieceL_cov (mem_iUnion.2 ⟨w, hsub hxin⟩))
              exact ⟨pieceL i, Or.inl (Or.inr ⟨i, rfl⟩), hi⟩
            · exact False.elim ((disjoint_left.1 hdisj') hDk hDw)
        · have hxnoMax : ∀ t : T, x.val t = true → ∃ t' : T, x.val t' = true ∧ t < t' := by
            intro t hxt
            have hnot : ¬(∀ u : T, x.val u = true → u ≤ t) := fun h ↦ hxMax ⟨t, hxt, h⟩
            push Not at hnot
            obtain ⟨t', ht', hnotle⟩ := hnot
            rcases x.property.1 t t' hxt ht' with hle | hle
            · exact ⟨t', ht', lt_of_le_of_ne hle fun heq ↦ hnotle (heq ▸ le_rfl)⟩
            · exact False.elim (hnotle hle)
          obtain ⟨u, hxu⟩ := hUcov x hxW
          rcases limit_chain_canonical_nhd (hUo u) hxu hxne hxnoMax with
            ⟨t, hxt, htU⟩ | ⟨w, t, rfl, htw, hswU⟩
          · exact False.elim (hxM t hxt (htU.trans (hUW u)))
          · have hwR : w ∈ R := fun hcw ↦ hxM t ((strictPrincipal_apply w t).2 ⟨htw.le, htw.ne⟩)
              fun D hDt ↦ by
                cases hDw : D.val w
                · exact (hswU.trans (hUW u)) ⟨hDt, hDw⟩
                · exact hcw hDw
            let w₁ : L₁ := ⟨w, hwR, t, u, htw, hswU⟩
            have hxin : strictPrincipal w ∈ W_L := mem_iUnion.2 ⟨w₁,
              (strictPrincipal_apply w (tL w₁)).2 ⟨(htL_lt w₁).le, (htL_lt w₁).ne⟩,
              Bool.eq_false_iff.2 fun h ↦ ((strictPrincipal_apply w w).1 h).2 rfl⟩
            obtain ⟨i, hi⟩ := mem_iUnion.1 (hpieceL_cov hxin)
            exact ⟨pieceL i, Or.inl (Or.inr ⟨i, rfl⟩), hi⟩
      · push Not at hxne
        have hxeq : x = emptyChain := by
          apply Subtype.ext; funext t; exact Bool.eq_false_iff.2 (hxne t)
        have h0W : emptyChain ∈ W := hxeq ▸ hxW
        exact ⟨{emptyChain}, Or.inl (Or.inl (Or.inl (by simp [h0W]))), hxeq⟩
  have h𝒱lf := locallyFinite_four_blocks hEmpty_clopen.isOpen (fun k ↦ (isClopen_wedge _ _).isOpen)
    (fun i ↦ (hpieceL_clopen i).isOpen) (fun m ↦ (isClopen_cone _).isOpen)
    (fun a b hab ↦ wedge_pairwiseDisjoint (fun k : K₁ ↦ k.property.1) hFK_contains_R
      (fun h ↦ hab (Subtype.ext h)))
    hpieceL_disj (fun a b hab ↦ hM_min_disj (fun h ↦ hab (Subtype.ext h)))
    (fun k ↦ disjoint_singleton_left.2 fun h ↦ Bool.false_ne_true h.1)
    (fun i ↦ disjoint_singleton_left.2 fun h ↦ Bool.false_ne_true (hpieceL_slice i h).1)
    (fun m ↦ disjoint_singleton_left.2 fun h ↦ Bool.false_ne_true h)
    (fun k i ↦ k.property.mono_right ((hpieceL_slice i).trans
      (subset_iUnion (fun w : L₁ ↦ slice (tL w) w.val) (ownerL i))))
    (fun m k ↦ m.property.mono_right
      (fun D hD ↦ Or.inl (Or.inr (mem_iUnion₂.2 ⟨k.val, k.property, hD⟩))))
    (fun m i ↦ m.property.mono_right ((hpieceL_slice i).trans
      ((subset_iUnion (fun w : L₁ ↦ slice (tL w) w.val) (ownerL i)).trans subset_union_right)))
    h𝒱cov
  refine ⟨(fun v : Set Space ↦ (Subtype.val : W → Space) ⁻¹' v) '' 𝒱, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    rcases hv with ((hv0 | ⟨k, rfl⟩) | ⟨i, rfl⟩) | hvM
    · split_ifs at hv0
      · rw [mem_singleton_iff.1 hv0]; exact hEmpty_clopen.isOpen.preimage continuous_subtypeVal
      · exact False.elim hv0
    · exact (isClopen_wedge _ _).isOpen.preimage continuous_subtypeVal
    · exact (hpieceL_clopen i).isOpen.preimage continuous_subtypeVal
    · obtain ⟨m, hm⟩ := mem_iUnion.1 hvM
      obtain ⟨u, _, rfl⟩ := hm
      exact ((isClopen_cone _).isOpen.inter (hUo u)).preimage continuous_subtypeVal
  · refine eq_univ_of_forall fun w ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (h𝒱cov w.val w.property)
    exact mem_sUnion.2 ⟨Subtype.val ⁻¹' v, ⟨v, hv, rfl⟩, hxv⟩
  · rw [locallyFinite_subtype_iff]
    intro w
    obtain ⟨N, hNo, hwN, hNfin⟩ := h𝒱lf w.val w.property
    refine ⟨Subtype.val ⁻¹' N, (hNo.preimage continuous_subtypeVal).mem_nhds hwN, ?_⟩
    refine (hNfin.image (fun v : Set Space ↦ (Subtype.val : W → Space) ⁻¹' v)).subset ?_
    rintro _ ⟨⟨v, hv, rfl⟩, ⟨z, hzv, hzN⟩⟩
    exact ⟨v, ⟨hv, ⟨z.val, hzv, hzN⟩⟩, rfl⟩
  · rintro _ ⟨v, hv, rfl⟩
    have hex : ∃ u : 𝒰W, v ⊆ U u := by
      rcases hv with ((hv0 | ⟨k, rfl⟩) | ⟨i, rfl⟩) | hvM
      · split_ifs at hv0 with h0
        · rw [mem_singleton_iff.1 hv0]
          obtain ⟨u, hu⟩ := hUcov emptyChain h0; exact ⟨u, singleton_subset_iff.2 hu⟩
        · exact False.elim hv0
      · exact ⟨uK k.val, hFK_sub k.val⟩
      · exact ⟨uL (ownerL i), (hpieceL_slice i).trans (hL_sub (ownerL i))⟩
      · obtain ⟨m, hm⟩ := mem_iUnion.1 hvM; obtain ⟨u, _, rfl⟩ := hm; exact ⟨u, inter_subset_right⟩
    obtain ⟨u, hvu⟩ := hex
    refine ⟨u.val, u.property, fun w hw ↦ ?_⟩
    have : w ∈ Subtype.val ⁻¹' U u := hvu hw
    rwa [hUpre u] at this

end TodorcevicCorsonCompactHereditary

/-- Todorčević's ZFC Corson non-Eberlein compactum is hereditarily paracompact. -/
theorem todorcevicCorsonCompact_hereditarilyParacompact :
    HereditarilyParacompactSpace TodorcevicCorsonCompact.Space :=
  TodorcevicCorsonCompactHereditary.hereditarilyParacompact_of_open_paracompact
    TodorcevicCorsonCompactHereditary.open_subspace_paracompact

/-- Todorčević's ZFC Corson non-Eberlein compactum is completely normal. -/
theorem todorcevicCorsonCompact_completelyNormal :
    CompletelyNormalSpace TodorcevicCorsonCompact.Space :=
  have : HereditarilyParacompactSpace TodorcevicCorsonCompact.Space :=
    todorcevicCorsonCompact_hereditarilyParacompact
  CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

/-! ### Target 4: `OnePoint RationalSequence` (`RationalSequenceCompactification`) -/

/-- Helper: a sequence `u : ℕ → RationalSequence` tending to `cocompact` converges to `∞` in
`OnePoint RationalSequence`. -/
private theorem rationalSequence_tendsto_infty_of_finite {u : ℕ → RationalSequence}
    (hu : ∀ y : RationalSequence, {k : ℕ | u k ∈ RationalSequence.basicNhd y 0}.Finite) :
    Tendsto (fun k ↦ (u k : OnePoint RationalSequence)) atTop (𝓝 ∞) := by
  have hc := RationalSequence.tendsto_cocompact_of_finite hu
  refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
  have hev : ∀ᶠ k in atTop, u k ∈ Kᶜ :=
    (hasBasis_cocompact.tendsto_right_iff.1 hc) K hK.2
  exact hev.mono fun k hk ↦ Or.inl ⟨u k, hk, rfl⟩

/-- Helper for `rationalSequenceCompactification_frechetUrysohn`: a bounded subset `Q` of
`RationalSequence` not covered by finitely many basic neighbourhoods contains a sequence leaving
every basic neighbourhood. -/
private theorem rationalSequence_exists_seq_of_bounded_not_fin_covered {Q : Set RationalSequence}
    (hQ : ∀ F : Finset RationalSequence, ¬(Q ⊆ ⋃ y ∈ F, RationalSequence.basicNhd y 0))
    {R : ℝ} (hbd : ∀ q ∈ Q, |RationalSequence.toReal q| ≤ R) :
    ∃ u : ℕ → RationalSequence, (∀ k, u k ∈ Q) ∧
      ∀ y : RationalSequence, {k : ℕ | u k ∈ RationalSequence.basicNhd y 0}.Finite := by
  classical
  let K : Set ℝ := closure (RationalSequence.toReal '' Q)
  have hKsub : K ⊆ Set.Icc (-R) R :=
    closure_minimal (by
      rintro _ ⟨q, hq, rfl⟩
      exact abs_le.1 (hbd q hq)) isClosed_Icc
  have hKk : IsCompact K := isCompact_Icc.of_isClosed_subset isClosed_closure hKsub
  have hexL : ∃ L ∈ K,
      L ∈ closure (RationalSequence.toReal ''
        (Q \ RationalSequence.basicNhd (RationalSequence.toReal.symm L) 0)) := by
    by_contra hno
    push Not at hno
    let W : ℝ → Set ℝ := fun L ↦
      (closure (RationalSequence.toReal ''
        (Q \ RationalSequence.basicNhd (RationalSequence.toReal.symm L) 0)))ᶜ
    have hWo : ∀ L : ℝ, IsOpen (W L) := fun L ↦ isClosed_closure.isOpen_compl
    obtain ⟨F, hF⟩ := hKk.elim_finite_subcover W hWo fun L hLK ↦ mem_iUnion.2 ⟨L, hno L hLK⟩
    refine hQ (F.image RationalSequence.toReal.symm) fun q hqQ ↦ ?_
    obtain ⟨L, hLF, hqWL⟩ := mem_iUnion₂.1 (hF (subset_closure ⟨q, hqQ, rfl⟩))
    refine mem_iUnion₂.2 ⟨RationalSequence.toReal.symm L, Finset.mem_image.2 ⟨L, hLF, rfl⟩, ?_⟩
    by_contra hnot
    exact hqWL (subset_closure ⟨q, ⟨hqQ, hnot⟩, rfl⟩)
  obtain ⟨L, -, hLcl⟩ := hexL
  let S : Set RationalSequence := Q \ RationalSequence.basicNhd (RationalSequence.toReal.symm L) 0
  have hLnot : L ∉ RationalSequence.toReal '' S := by
    rintro ⟨q, hqS, hqL⟩
    have hqeq : q = RationalSequence.toReal.symm L := by
      rw [← hqL]; exact (RationalSequence.toReal.symm_apply_apply q).symm
    exact hqS.2 (hqeq ▸ RationalSequence.mem_basicNhd_self _ 0)
  have hpick : ∀ r : ℝ, 0 < r →
      ∃ q ∈ S, 0 < |RationalSequence.toReal q - L| ∧ |RationalSequence.toReal q - L| < r := by
    intro r hr
    obtain ⟨z, hzB, q, hqS, rfl⟩ :=
      mem_closure_iff.1 hLcl (Metric.ball L r) Metric.isOpen_ball (Metric.mem_ball_self hr)
    have hne : RationalSequence.toReal q ≠ L := fun h ↦ hLnot ⟨q, hqS, h⟩
    exact ⟨q, hqS, abs_pos.2 (sub_ne_zero.2 hne), by simpa [Real.dist_eq] using hzB⟩
  let St := {q : RationalSequence // q ∈ S ∧ 0 < |RationalSequence.toReal q - L|}
  let st0 : St :=
    let h0 := hpick 1 zero_lt_one
    ⟨Classical.choose h0, (Classical.choose_spec h0).1, (Classical.choose_spec h0).2.1⟩
  let nextSt : ℕ → St → St := fun n st ↦
    let r : ℝ := min (1 / ((n : ℝ) + 2)) |RationalSequence.toReal st.val - L|
    have hr : 0 < r := lt_min (by positivity) st.property.2
    let h := hpick r hr
    ⟨Classical.choose h, (Classical.choose_spec h).1, (Classical.choose_spec h).2.1⟩
  let seqSt : ℕ → St := Nat.rec st0 nextSt
  let v : ℕ → RationalSequence := fun n ↦ (seqSt n).val
  have hvS : ∀ n, v n ∈ S := fun n ↦ (seqSt n).property.1
  have hv_lt : ∀ n, |RationalSequence.toReal (v (n + 1)) - L| <
      min (1 / ((n : ℝ) + 2)) |RationalSequence.toReal (v n) - L| := fun n ↦
    (Classical.choose_spec (hpick _ (lt_min (by positivity) (seqSt n).property.2))).2.2
  have hv_anti : StrictAnti fun n ↦ |RationalSequence.toReal (v n) - L| :=
    strictAnti_nat_of_succ_lt fun n ↦ (hv_lt n).trans_le (min_le_right _ _)
  have hv_inj : Injective v := fun a b hab ↦
    hv_anti.injective (congrArg (fun q ↦ |RationalSequence.toReal q - L|) hab)
  have hv_tend : Tendsto (fun n ↦ RationalSequence.toReal (v n)) atTop (𝓝 L) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N + 1, fun n hn ↦ ?_⟩
    cases n with
    | zero => omega
    | succ m =>
      rw [Real.dist_eq]
      have h1 : |RationalSequence.toReal (v (m + 1)) - L| < 1 / ((m : ℝ) + 2) :=
        (hv_lt m).trans_le (min_le_left _ _)
      have h2 : (1 : ℝ) / ((m : ℝ) + 2) ≤ 1 / ((N : ℝ) + 1) := by
        apply one_div_le_one_div_of_le (by positivity)
        have hNm : N ≤ m := by omega
        have hNmR : (N : ℝ) ≤ (m : ℝ) := Nat.cast_le.2 hNm
        linarith
      exact lt_trans (lt_of_lt_of_le h1 h2) hN
  refine ⟨v, fun k ↦ (hvS k).1, fun y ↦ ?_⟩
  by_cases hyL : y = RationalSequence.toReal.symm L
  · rw [hyL]
    have hempty :
        {k : ℕ | v k ∈ RationalSequence.basicNhd (RationalSequence.toReal.symm L) 0} = ∅ := by
      ext k
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
      exact (hvS k).2
    rw [hempty]
    exact finite_empty
  · have hne : RationalSequence.toReal y ≠ L := fun h ↦
      hyL (by rw [← h]; exact (RationalSequence.toReal.symm_apply_apply y).symm)
    let δ : ℝ := |RationalSequence.toReal y - L| / 2
    have hδ : 0 < δ := half_pos (abs_pos.2 (sub_ne_zero.2 hne))
    have hfar_fin : {k : ℕ | δ ≤ |RationalSequence.toReal (v k) - L|}.Finite := by
      obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hv_tend δ hδ
      refine (finite_lt_nat N).subset fun k hk ↦ ?_
      by_contra hge
      have hlt : |RationalSequence.toReal (v k) - L| < δ := by
        simpa only [Real.dist_eq] using hN k (le_of_not_gt hge)
      exact not_lt_of_ge hk hlt
    have hnear_fin :
        {z ∈ RationalSequence.basicNhd y 0 | |RationalSequence.toReal z - L| < δ}.Finite := by
      have hty := RationalSequence.tendsto_approx (RationalSequence.toReal y)
      obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hty δ hδ
      refine ((finite_lt_nat N).image (RationalSequence.seq y)).subset ?_
      rintro z ⟨hzEq | ⟨j, -, rfl⟩, hzlt⟩
      · exfalso
        rw [hzEq] at hzlt
        have : |RationalSequence.toReal y - L| = 2 * δ := by dsimp [δ]; ring
        linarith
      · refine ⟨j, ?_, rfl⟩
        by_contra hge
        have h1 : |RationalSequence.toReal (RationalSequence.seq y j) -
            RationalSequence.toReal y| < δ := by
          simpa only [RationalSequence.toReal_seq, Real.dist_eq] using hN j (le_of_not_gt hge)
        have htri : |RationalSequence.toReal y - L| ≤
            |RationalSequence.toReal y - RationalSequence.toReal (RationalSequence.seq y j)| +
              |RationalSequence.toReal (RationalSequence.seq y j) - L| := abs_sub_le _ _ _
        rw [abs_sub_comm (RationalSequence.toReal y)
          (RationalSequence.toReal (RationalSequence.seq y j))] at htri
        have : |RationalSequence.toReal y - L| = 2 * δ := by dsimp [δ]; ring
        linarith
    refine (hfar_fin.union (hnear_fin.preimage hv_inj.injOn)).subset fun k hk ↦ ?_
    by_cases hlt : |RationalSequence.toReal (v k) - L| < δ
    · exact Or.inr ⟨hk, hlt⟩
    · exact Or.inl (le_of_not_gt hlt)

/-- The one-point compactification of the rational sequence topology is Fréchet–Urysohn. -/
theorem rationalSequenceCompactification_frechetUrysohn :
    FrechetUrysohnSpace (OnePoint RationalSequence) := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  cases x with
  | coe y => exact exists_seq_tendsto_coe_of_firstCountable hx
  | infty =>
    by_cases hinfA : (∞ : OnePoint RationalSequence) ∈ A
    · exact ⟨fun _ ↦ ∞, fun _ ↦ hinfA, tendsto_const_nhds⟩
    let B : Set RationalSequence := ((↑) : RationalSequence → OnePoint RationalSequence) ⁻¹' A
    have hB_not_fin : ∀ F : Finset RationalSequence,
        ¬(B ⊆ ⋃ y ∈ F, RationalSequence.basicNhd y 0) := by
      intro F hsub
      let K : Set RationalSequence := ⋃ y ∈ F, RationalSequence.basicNhd y 0
      have hKk : IsCompact K :=
        F.isCompact_biUnion fun y _ ↦ RationalSequence.isCompact_basicNhd y 0
      have hnhd : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint RationalSequence)) ∈ 𝓝 ∞ :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKk.isClosed, hKk⟩
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff_nhds.1 hx _ hnhd
      rcases hz1 with ⟨a, haK, rfl⟩ | rfl
      · exact haK (hsub hz2)
      · exact hinfA hz2
    by_cases hirr : (B ∩ RationalSequence.irrationals).Infinite
    · let e := hirr.natEmbedding
      let u : ℕ → RationalSequence := fun k ↦ (e k).val
      have huB : ∀ k, u k ∈ B := fun k ↦ (e k).property.1
      have huIrr : ∀ k, u k ∈ RationalSequence.irrationals := fun k ↦ (e k).property.2
      have huInj : Injective u := Subtype.val_injective.comp e.injective
      refine ⟨fun k ↦ (u k : OnePoint RationalSequence), huB,
        rationalSequence_tendsto_infty_of_finite fun y ↦ ?_⟩
      refine ((finite_singleton y).preimage huInj.injOn).subset fun k hk ↦ ?_
      exact RationalSequence.basicNhd_inter_irrationals_subset y 0 ⟨hk, huIrr k⟩
    · rw [Set.not_infinite] at hirr
      let Q : Set RationalSequence := B \ RationalSequence.irrationals
      have hQ_not_fin : ∀ F : Finset RationalSequence,
          ¬(Q ⊆ ⋃ y ∈ F, RationalSequence.basicNhd y 0) := by
        intro F hsub
        refine hB_not_fin (F ∪ hirr.toFinset) fun b hbB ↦ ?_
        by_cases hbi : b ∈ RationalSequence.irrationals
        · exact mem_iUnion₂.2 ⟨b, Finset.mem_union_right _ (hirr.mem_toFinset.2 ⟨hbB, hbi⟩),
            RationalSequence.mem_basicNhd_self b 0⟩
        · obtain ⟨y, hyF, hby⟩ := mem_iUnion₂.1 (hsub ⟨hbB, hbi⟩)
          exact mem_iUnion₂.2 ⟨y, Finset.mem_union_left _ hyF, hby⟩
      by_cases hbd : ∃ R : ℝ, ∀ q ∈ Q, |RationalSequence.toReal q| ≤ R
      · obtain ⟨R, hR⟩ := hbd
        obtain ⟨u, huQ, hufin⟩ :=
          rationalSequence_exists_seq_of_bounded_not_fin_covered hQ_not_fin hR
        exact ⟨fun k ↦ (u k : OnePoint RationalSequence), fun k ↦ (huQ k).1,
          rationalSequence_tendsto_infty_of_finite hufin⟩
      · push Not at hbd
        choose u huQ huGt using fun n : ℕ ↦ hbd (n : ℝ)
        refine ⟨fun k ↦ (u k : OnePoint RationalSequence), fun k ↦ (huQ k).1,
          rationalSequence_tendsto_infty_of_finite fun y ↦ ?_⟩
        have hcomp : IsCompact ((fun z ↦ |RationalSequence.toReal z|) ''
            RationalSequence.basicNhd y 0) :=
          (RationalSequence.isCompact_basicNhd y 0).image
            (continuous_abs.comp RationalSequence.continuous_toReal)
        obtain ⟨M, hM⟩ := hcomp.bddAbove
        obtain ⟨N, hN⟩ := exists_nat_gt M
        refine (finite_lt_nat N).subset fun k hk ↦ ?_
        by_contra hge
        have hle : |RationalSequence.toReal (u k)| ≤ M := hM ⟨u k, hk, rfl⟩
        have hgt : (k : ℝ) < |RationalSequence.toReal (u k)| := huGt k
        have hNk : (N : ℝ) ≤ (k : ℝ) := Nat.cast_le.2 (le_of_not_gt hge)
        linarith

/-- The one-point compactification of the rational sequence topology is sequential. -/
theorem rationalSequenceCompactification_sequential :
    SequentialSpace (OnePoint RationalSequence) :=
  have : FrechetUrysohnSpace (OnePoint RationalSequence) :=
    rationalSequenceCompactification_frechetUrysohn
  inferInstance

/-- The one-point compactification of the rational sequence topology has countable tightness. -/
theorem rationalSequenceCompactification_countablyTight :
    CountablyTightSpace (OnePoint RationalSequence) :=
  have : SequentialSpace (OnePoint RationalSequence) :=
    rationalSequenceCompactification_sequential
  CompactHausdorff.sequential_countablyTight

/-- The one-point compactification of the rational sequence topology is radial. -/
theorem rationalSequenceCompactification_radial :
    RadialSpace (OnePoint RationalSequence) :=
  have : FrechetUrysohnSpace (OnePoint RationalSequence) :=
    rationalSequenceCompactification_frechetUrysohn
  CompactHausdorff.frechetUrysohn_radial

/-- The one-point compactification of the rational sequence topology is not hereditarily
separable: the irrationals form an uncountable discrete subspace. -/
theorem rationalSequenceCompactification_not_hereditarilySeparable :
    ¬HereditarilySeparableSpace (OnePoint RationalSequence) := by
  intro hhs
  let S : Set (OnePoint RationalSequence) :=
    ((↑) : RationalSequence → OnePoint RationalSequence) '' RationalSequence.irrationals
  have : SeparableSpace S := hhs.out S
  have hdisc : IsDiscrete S := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
    rintro _ ⟨x, hxI, rfl⟩
    refine ⟨((↑) : RationalSequence → _) '' RationalSequence.basicNhd x 0,
      OnePoint.isOpenEmbedding_coe.isOpenMap _ (RationalSequence.isOpen_basicNhd x 0),
      subset_antisymm ?_ (singleton_subset_iff.2 ⟨⟨x, RationalSequence.mem_basicNhd_self x 0, rfl⟩,
        ⟨x, hxI, rfl⟩⟩)⟩
    rintro _ ⟨⟨y, hyB, rfl⟩, ⟨z, hzI, hzy⟩⟩
    have hyz : y = z := OnePoint.coe_injective hzy.symm
    have hyx : y = x := mem_singleton_iff.1
      (RationalSequence.basicNhd_inter_irrationals_subset x 0 ⟨hyB, hyz ▸ hzI⟩)
    rw [hyx]
    rfl
  have : DiscreteTopology S := hdisc.to_subtype
  have hSc : Countable S := separableSpace_iff_countable.1 inferInstance
  have hSset : S.Countable := Set.countable_coe_iff.1 hSc
  exact RationalSequence.not_countable_irrationals
    ((hSset.preimage OnePoint.coe_injective).mono (subset_preimage_image _ _))

/-- `OnePoint RationalSequence` has cardinality at most `𝔠`. -/
theorem rationalSequenceCompactification_cardinalityAtMostContinuum :
    #(OnePoint RationalSequence) ≤ 𝔠 := by
  refine cardinal_onePoint_le_continuum ?_
  rw [(Cardinal.mk_congr RationalSequence.toReal).trans Cardinal.mk_real]

/-- `OnePoint RationalSequence` has weight at most `𝔠`. -/
theorem rationalSequenceCompactification_weightAtMostContinuum :
    WeightAtMostContinuum (OnePoint RationalSequence) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    rationalSequenceCompactification_cardinalityAtMostContinuum

end TopologyByExample
