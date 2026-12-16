/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Spaces.DomainTheory.Bundle03
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Spaces.DomainTheory.Bundle04`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.KhalimskyOmegaOneOpen
section _Consolidated_001

/-!
# The Khalimsky topology on `ω₁`

`TopologyByExample.KhalimskyOmegaOneOpen` is the open subspace `ω₁` of `ω₁ + 1` with the Khalimsky
topology (`TopologyByExample.KhalimskyOmegaOne`): the subtype of the points other than the top
point `ω₁`.

The identity map from `ω₁` with its order topology is a continuous bijection onto the space
(`KhalimskyOmegaOneOpen.continuous_ofOrd`), since every successor ordinal is isolated in the order
topology. This gives countable compactness and the compactness of the initial segments, which are
closed neighbourhoods; the neighbourhoods of a limit ordinal have a countable base indexed by the
smaller ordinals.

## Main results

* `KhalimskyOmegaOneOpen.countablyCompactSpace`, `KhalimskyOmegaOneOpen.firstCountableTopology`,
  `KhalimskyOmegaOneOpen.locallyRelativelyCompactSpace`
* `KhalimskyOmegaOneOpen.preconnectedSpace`, `KhalimskyOmegaOneOpen.locallyConnectedSpace`,
  `KhalimskyOmegaOneOpen.scatteredSpace`, `KhalimskyOmegaOneOpen.stronglyConnectedSpace`
* `KhalimskyOmegaOneOpen.not_lindelofSpace`, `KhalimskyOmegaOneOpen.not_r0Space`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample

/-- The Khalimsky topology on `ω₁`: the open subspace of `KhalimskyOmegaOne` of the points other
than the top point. -/
def KhalimskyOmegaOneOpen : Type :=
  {x : KhalimskyOmegaOne // x ≠ KhalimskyOmegaOne.top}

namespace KhalimskyOmegaOneOpen

open KhalimskyOmegaOne

instance instTopologicalSpace : TopologicalSpace KhalimskyOmegaOneOpen :=
  instTopologicalSpaceSubtype

/-- The inclusion into `KhalimskyOmegaOne`. -/
def toX : KhalimskyOmegaOneOpen → KhalimskyOmegaOne := Subtype.val

/-- The point of `KhalimskyOmegaOneOpen` given by a countable ordinal. -/
def ofOrd (α : OmegaOne) : KhalimskyOmegaOneOpen :=
  ⟨KhalimskyOmegaOne.ofOrd α, KhalimskyOmegaOne.ofOrd_ne_top α⟩

@[simp] theorem toX_ofOrd (α : OmegaOne) : toX (ofOrd α) = KhalimskyOmegaOne.ofOrd α := rfl

theorem ofOrd_injective : Function.Injective ofOrd := fun _ _ h ↦
  KhalimskyOmegaOne.ofOrd_injective (congrArg toX h)

theorem exists_eq_ofOrd (x : KhalimskyOmegaOneOpen) : ∃ α, x = ofOrd α := by
  rcases x with ⟨⟨v⟩, h⟩
  cases v with
  | top => exact (h rfl).elim
  | coe α => exact ⟨α, rfl⟩

instance : Nonempty KhalimskyOmegaOneOpen := ⟨ofOrd ⊥⟩

instance : Nontrivial KhalimskyOmegaOneOpen :=
  ⟨⟨ofOrd ⊥, ofOrd (Order.succ ⊥), fun h ↦
    (Order.lt_succ ⊥).ne (ofOrd_injective h)⟩⟩

theorem isInducing_toX : IsInducing toX := ⟨rfl⟩

theorem isOpenEmbedding_toX : IsOpenEmbedding toX :=
  (isClosed_singleton_top.isOpen_compl).isOpenEmbedding_subtypeVal

/-! ### Comparison with the order topology -/

private theorem isOpen_singleton_bot : IsOpen ({⊥} : Set OmegaOne) := by
  rw [← Set.Iic_bot, ← Order.Iio_succ]
  exact isOpen_Iio

private theorem isOpen_singleton_succ (β : OmegaOne) : IsOpen ({Order.succ β} : Set OmegaOne) := by
  have : ({Order.succ β} : Set OmegaOne) = Ioo β (Order.succ (Order.succ β)) := by
    ext γ
    simp only [mem_singleton_iff, mem_Ioo]
    constructor
    · rintro rfl
      exact ⟨Order.lt_succ _, Order.lt_succ _⟩
    · rintro ⟨h1, h2⟩
      exact le_antisymm (Order.le_of_lt_succ h2) (Order.succ_le_of_lt h1)
  rw [this]
  exact isOpen_Ioo

theorem continuous_ofOrd_X :
    Continuous (KhalimskyOmegaOne.ofOrd : OmegaOne → KhalimskyOmegaOne) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_mem_nhds.2 fun α hα ↦ ?_
  rcases ord_cases α with rfl | ⟨β, rfl⟩ | hlim
  · refine mem_of_superset (isOpen_singleton_bot.mem_nhds rfl) fun y hy ↦ ?_
    rw [mem_singleton_iff] at hy
    subst hy
    exact hα
  · refine mem_of_superset ((isOpen_singleton_succ β).mem_nhds rfl) fun y hy ↦ ?_
    rw [mem_singleton_iff] at hy
    subst hy
    exact hα
  · obtain ⟨β, hβα, hsub⟩ := (hU.2 α hα (not_isOdd_of_isSuccLimit hlim)).2.2 hlim
    have hnhds : Ioo β (Order.succ α) ∈ 𝓝 α := isOpen_Ioo.mem_nhds ⟨hβα, Order.lt_succ α⟩
    refine mem_of_superset hnhds fun γ ⟨h1, h2⟩ ↦ ?_
    rcases eq_or_lt_of_le (Order.le_of_lt_succ h2) with rfl | hlt
    · exact hα
    · exact hsub γ h1 hlt

/-- The identity from `ω₁` with the order topology to the Khalimsky topology is continuous. -/
theorem continuous_ofOrd : Continuous ofOrd :=
  continuous_induced_rng.2 continuous_ofOrd_X

theorem range_ofOrd : range ofOrd = univ :=
  eq_univ_of_forall fun x ↦ (exists_eq_ofOrd x).imp fun _ h ↦ h.symm

/-- The Khalimsky topology on `ω₁` is countably compact: it is a continuous image of `ω₁`. -/
theorem countablyCompactSpace : CountablyCompactSpace KhalimskyOmegaOneOpen := by
  rw [← isCountablyCompact_univ_iff]
  have := (isCountablyCompact_univ_iff.2 (inferInstance : CountablyCompactSpace OmegaOne)).image
    continuous_ofOrd
  rwa [image_univ, range_ofOrd] at this

/-! ### Locally relatively compact -/

/-- The preimage of the initial segment up to `α`. -/
def segOpen (α : OmegaOne) : Set KhalimskyOmegaOneOpen := toX ⁻¹' seg α

theorem segOpen_eq_image (α : OmegaOne) : segOpen α = ofOrd '' Iic α := by
  ext x
  obtain ⟨δ, rfl⟩ := exists_eq_ofOrd x
  constructor
  · rintro ⟨γ, hγ, h⟩
    exact ⟨δ, (KhalimskyOmegaOne.ofOrd_injective h ▸ hγ), rfl⟩
  · rintro ⟨γ, hγ, h⟩
    have := ofOrd_injective h
    subst this
    exact ⟨γ, hγ, rfl⟩

theorem isCompact_segOpen (α : OmegaOne) : IsCompact (segOpen α) := by
  rw [segOpen_eq_image]
  exact (OmegaOne.isCompact_Iic α).image continuous_ofOrd

theorem isOpen_segOpen {α : OmegaOne} (hα : isOdd α) : IsOpen (segOpen α) :=
  (isOpen_seg_of_isOdd hα).preimage continuous_subtypeVal

theorem isClosed_segOpen {α : OmegaOne} (hα : ¬isOdd α) : IsClosed (segOpen α) := by
  refine IsClosed.preimage continuous_subtypeVal ?_
  rw [← isOpen_compl_iff]
  have : (seg α)ᶜ = tail α := by
    ext x
    rcases x with ⟨v⟩
    cases v with
    | top => simp [seg, tail, KhalimskyOmegaOne.top, KhalimskyOmegaOne.ofOrd]
    | coe γ =>
      change KhalimskyOmegaOne.ofOrd γ ∈ (seg α)ᶜ ↔ KhalimskyOmegaOne.ofOrd γ ∈ tail α
      simp only [mem_compl_iff, seg, tail, mem_ofPred_eq]
      constructor
      · intro h
        refine Or.inr ⟨γ, lt_of_not_ge fun hle ↦ h ⟨γ, hle, rfl⟩, rfl⟩
      · rintro (h | ⟨δ, hδ, hEq⟩) ⟨ε, hε, hEq'⟩
        · exact KhalimskyOmegaOne.ofOrd_ne_top γ h
        · have := KhalimskyOmegaOne.ofOrd_injective (hEq.symm.trans hEq')
          subst this
          exact absurd (hδ.trans_le hε) (lt_irrefl _)
  rw [this]
  exact isOpen_tail_of_not_isOdd hα

/-- The Khalimsky topology on `ω₁` is locally relatively compact: each point lies in the open
set of an odd initial segment, contained in the compact closed even initial segment above it. -/
theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace KhalimskyOmegaOneOpen := by
  refine locallyRelativelyCompactSpace_iff_closed.2 fun x ↦ ?_
  obtain ⟨γ, rfl⟩ := exists_eq_ofOrd x
  let β := oddAbove γ
  have hβ : isOdd β := isOdd_oddAbove γ
  have heven : ¬isOdd (Order.succ β) := fun h ↦ (isOdd_succ_iff β).1 h hβ
  refine ⟨segOpen (Order.succ β), ?_, isClosed_segOpen heven, isCompact_segOpen _⟩
  refine mem_of_superset ((isOpen_segOpen hβ).mem_nhds ⟨γ, le_oddAbove γ, rfl⟩) ?_
  rintro y ⟨δ, hδ, h⟩
  exact ⟨δ, hδ.trans (Order.le_succ β), h⟩

/-! ### Connectedness and scatteredness -/

theorem isPreconnected_segOpen (γ : OmegaOne) : IsPreconnected (segOpen γ) := by
  rw [segOpen, ← isInducing_toX.isPreconnected_image, image_preimage_eq_of_subset]
  · exact isPreconnected_seg γ
  · rintro x ⟨δ, -, rfl⟩
    exact ⟨ofOrd δ, rfl⟩

/-- The Khalimsky topology on `ω₁` is connected. -/
theorem preconnectedSpace : PreconnectedSpace KhalimskyOmegaOneOpen := by
  refine ⟨isPreconnected_of_forall (ofOrd ⊥) fun y _ ↦ ?_⟩
  obtain ⟨γ, rfl⟩ := exists_eq_ofOrd y
  exact ⟨segOpen γ, subset_univ _, ⟨⊥, bot_le, rfl⟩, ⟨γ, le_rfl, rfl⟩,
    isPreconnected_segOpen γ⟩

/-- The Khalimsky topology on `ω₁` is locally connected, being an open subspace of a locally
connected space. -/
theorem locallyConnectedSpace : LocallyConnectedSpace KhalimskyOmegaOneOpen := by
  have := KhalimskyOmegaOne.locallyConnectedSpace
  exact (isClosed_singleton_top.isOpen_compl).locallyConnectedSpace

/-- The Khalimsky topology on `ω₁` is scattered. -/
theorem scatteredSpace : ScatteredSpace KhalimskyOmegaOneOpen := by
  have := KhalimskyOmegaOne.scatteredSpace
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  obtain ⟨x, ⟨y, hy, rfl⟩, U, hU, hUs⟩ :=
    scatteredSpace_iff_exists_isolated.1 ‹_› (toX '' s) (hs.image toX)
  refine ⟨y, hy, toX ⁻¹' U, (continuous_subtypeVal.tendsto y) hU, fun z ⟨hzU, hzs⟩ ↦ ?_⟩
  exact Subtype.ext (hUs ⟨hzU, mem_image_of_mem toX hzs⟩)

/-- The Khalimsky topology on `ω₁` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace KhalimskyOmegaOneOpen := by
  have := preconnectedSpace
  have := locallyConnectedSpace
  have := scatteredSpace
  exact stronglyConnectedSpace_of_preconnectedSpace_locallyConnectedSpace_scatteredSpace

/-! ### Separation and Lindelöf property -/

/-- The Khalimsky topology on `ω₁` is not R₀: the open point `1` specializes to `0`, but not
conversely. -/
theorem not_r0Space : ¬R0Space KhalimskyOmegaOneOpen := fun h ↦ by
  have h1 : ofOrd (Order.succ ⊥) ⤳ ofOrd ⊥ := by
    rw [← isInducing_toX.specializes_iff]
    exact specializes_succ_of_not_isOdd not_isOdd_bot
  have h2 : ofOrd ⊥ ⤳ ofOrd (Order.succ ⊥) := h1.symm
  rw [← isInducing_toX.specializes_iff] at h2
  have hodd : isOdd (Order.succ (⊥ : OmegaOne)) := (isOdd_succ_iff ⊥).2 not_isOdd_bot
  have := specializes_iff_forall_open.1 h2 _ (isOpen_singleton_of_isOdd hodd) rfl
  exact (Order.lt_succ (⊥ : OmegaOne)).ne (KhalimskyOmegaOne.ofOrd_injective this)

/-- The Khalimsky topology on `ω₁` is not Lindelöf: the odd initial segments form an open cover
with no countable subcover. -/
theorem not_lindelofSpace : ¬LindelofSpace KhalimskyOmegaOneOpen := fun h ↦ by
  let ι := {α : OmegaOne // isOdd α}
  have hcover : (univ : Set KhalimskyOmegaOneOpen) ⊆ ⋃ α : ι, segOpen α.val := by
    intro x _
    obtain ⟨γ, rfl⟩ := exists_eq_ofOrd x
    exact mem_iUnion.2 ⟨⟨oddAbove γ, isOdd_oddAbove γ⟩, γ, le_oddAbove γ, rfl⟩
  obtain ⟨T, hTc, hT⟩ := isLindelof_univ.elim_countable_subcover (fun α : ι ↦ segOpen α.val)
    (fun α ↦ isOpen_segOpen α.property) hcover
  obtain ⟨M, hM⟩ := OmegaOne.bddAbove_of_countable (hTc.image Subtype.val)
  have hmem : ofOrd (Order.succ M) ∈ ⋃ α ∈ T, segOpen α.val := hT (mem_univ _)
  obtain ⟨α, hαT, γ, hγ, hEq⟩ := by simpa only [mem_iUnion] using hmem
  have := ofOrd_injective (Subtype.ext hEq : ofOrd (Order.succ M) = ofOrd γ)
  exact (Order.lt_succ M).not_ge ((this ▸ hγ).trans (hM ⟨α, hαT, rfl⟩))

/-! ### First countability -/

private theorem nhds_eq_principal_of_min {x : KhalimskyOmegaOne} {M : Set KhalimskyOmegaOne}
    (hMo : IsOpen M) (hxM : x ∈ M) (hmin : ∀ U : Set KhalimskyOmegaOne, IsOpen U → x ∈ U → M ⊆ U) :
    𝓝 x = 𝓟 M :=
  le_antisymm (le_principal_iff.2 (hMo.mem_nhds hxM)) fun U hU ↦ by
    obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.1 hU
    exact mem_principal.2 ((hmin O hO hxO).trans hOU)

private theorem isOpen_triple {β : OmegaOne} (hβ : isOdd β) :
    IsOpen ({KhalimskyOmegaOne.ofOrd β, KhalimskyOmegaOne.ofOrd (Order.succ β),
      KhalimskyOmegaOne.ofOrd (Order.succ (Order.succ β))} : Set KhalimskyOmegaOne) := by
  have hs : ¬isOdd (Order.succ β) := fun h ↦ (isOdd_succ_iff β).1 h hβ
  refine ⟨fun h ↦ by
    rcases h with h | h | h <;> exact (KhalimskyOmegaOne.ofOrd_ne_top _ h.symm).elim,
    fun γ hγ hγeven ↦ ?_⟩
  rcases hγ with h | h | h
  · exact (hγeven ((KhalimskyOmegaOne.ofOrd_injective h) ▸ hβ)).elim
  · have hγeq : γ = Order.succ β := KhalimskyOmegaOne.ofOrd_injective h
    subst hγeq
    refine ⟨Or.inr (Or.inr rfl), fun δ hδ ↦ ?_, fun hlim ↦ ?_⟩
    · have hδeq : δ = β := Order.succ_injective hδ.symm
      subst hδeq
      exact Or.inl rfl
    · exact (hlim.succ_lt (Order.lt_succ β)).false.elim
  · have hγeq : γ = Order.succ (Order.succ β) := KhalimskyOmegaOne.ofOrd_injective h
    exact (hγeven (hγeq ▸ (isOdd_succ_iff (Order.succ β)).mpr hs)).elim

private theorem evenAbove_lt {α β : OmegaOne} (hlim : Order.IsSuccLimit α) (hβ : β < α) :
    evenAbove β < α := by
  classical
  dsimp only [evenAbove]
  split_ifs
  · exact hlim.succ_lt hβ
  · exact hβ

private theorem isOpen_ordIoc_succ {α β : OmegaOne} (hlim : Order.IsSuccLimit α) :
    IsOpen (ordIoc (evenAbove β) (Order.succ α)) := by
  have hV_eq : ordIoc (evenAbove β) (Order.succ α) = tail (evenAbove β) ∩ seg (Order.succ α) := by
    ext y
    simp only [ordIoc, tail, seg, mem_ofPred_eq, mem_inter_iff]
    constructor
    · rintro ⟨γ, h1, h2, rfl⟩
      exact ⟨Or.inr ⟨γ, h1, rfl⟩, ⟨γ, h2, rfl⟩⟩
    · rintro ⟨rfl | ⟨γ₁, h1, rfl⟩, ⟨γ₂, h2, hEq⟩⟩
      · exact (KhalimskyOmegaOne.ofOrd_ne_top γ₂ hEq.symm).elim
      · have heq : γ₁ = γ₂ := KhalimskyOmegaOne.ofOrd_injective hEq
        subst heq
        exact ⟨γ₁, h1, h2, rfl⟩
  rw [hV_eq]
  exact (isOpen_tail_of_not_isOdd (not_isOdd_evenAbove β)).inter
    (isOpen_seg_of_isOdd ((isOdd_succ_iff α).mpr (not_isOdd_of_isSuccLimit hlim)))

/-- Every point of `KhalimskyOmegaOne` given by a countable ordinal has a countably generated
neighbourhood filter. -/
private theorem isCountablyGenerated_nhds_ofOrd (α : OmegaOne) :
    (𝓝 (KhalimskyOmegaOne.ofOrd α)).IsCountablyGenerated := by
  by_cases hodd : isOdd α
  · rw [nhds_eq_principal_of_min (isOpen_singleton_of_isOdd hodd) rfl fun U _ h ↦
      singleton_subset_iff.2 h]
    exact isCountablyGenerated_principal _
  rcases ord_cases α with rfl | ⟨β, rfl⟩ | hlim
  · rw [nhds_eq_principal_of_min (isOpen_seg_of_isOdd ((isOdd_succ_iff ⊥).2 not_isOdd_bot))
      ⟨⊥, bot_le, rfl⟩ fun U hU h ↦ ?_]
    · exact isCountablyGenerated_principal _
    · rintro y ⟨γ, hγ, rfl⟩
      rcases Order.le_succ_iff_eq_or_le.1 hγ with rfl | hle
      · exact (hU.2 ⊥ h not_isOdd_bot).1
      · rw [le_bot_iff.1 hle]
        exact h
  · have hβ : isOdd β := not_not.1 fun hnot ↦ hodd ((isOdd_succ_iff β).2 hnot)
    rw [nhds_eq_principal_of_min (isOpen_triple hβ) (Or.inr (Or.inl rfl)) fun U hU h ↦ ?_]
    · exact isCountablyGenerated_principal _
    · rintro y (rfl | rfl | rfl)
      · exact (hU.2 _ h hodd).2.1 β rfl
      · exact h
      · exact (hU.2 _ h hodd).1
  · have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    refine (Filter.HasBasis.isCountablyGenerated
      (p := fun _ : Iio α ↦ True)
      (s := fun β : Iio α ↦ ordIoc (evenAbove β.val) (Order.succ α)) ?_)
    refine ⟨fun t ↦ ?_⟩
    simp only [true_and]
    constructor
    · intro ht
      obtain ⟨O, hOt, hO, hαO⟩ := mem_nhds_iff.1 ht
      obtain ⟨β, hβα, hsub⟩ := (hO.2 α hαO (not_isOdd_of_isSuccLimit hlim)).2.2 hlim
      have hsO : KhalimskyOmegaOne.ofOrd (Order.succ α) ∈ O :=
        (hO.2 α hαO (not_isOdd_of_isSuccLimit hlim)).1
      refine ⟨⟨β, hβα⟩, fun y ⟨γ, h1, h2, hy⟩ ↦ hOt ?_⟩
      subst hy
      rcases Order.le_succ_iff_eq_or_le.1 h2 with rfl | hγα
      · exact hsO
      · rcases eq_or_lt_of_le hγα with rfl | hlt
        · exact hαO
        · exact hsub γ ((le_evenAbove β).trans_lt h1) hlt
    · rintro ⟨⟨β, hβα⟩, hsub⟩
      exact mem_of_superset ((isOpen_ordIoc_succ hlim).mem_nhds
        ⟨α, evenAbove_lt hlim hβα, Order.le_succ α, rfl⟩) hsub

/-- The Khalimsky topology on `ω₁` is first countable. -/
theorem firstCountableTopology : FirstCountableTopology KhalimskyOmegaOneOpen := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨α, rfl⟩ := exists_eq_ofOrd x
  rw [isInducing_toX.nhds_eq_comap]
  have : (𝓝 (toX (ofOrd α))).IsCountablyGenerated := isCountablyGenerated_nhds_ofOrd α
  infer_instance

end KhalimskyOmegaOneOpen

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.KhalimskyOmegaOneOpenParacompact
section _Consolidated_002

/-!
# The Khalimsky topology on `ω₁` is not paracompact

`TopologyByExample.KhalimskyOmegaOneOpen` is countably compact and not Lindelöf; a
paracompact space is metacompact, and a metacompact countably compact space is compact, so
the space is not paracompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.KhalimskyOmegaOneOpen

/-- The Khalimsky topology on `ω₁` is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace KhalimskyOmegaOneOpen := by
  intro _
  have := KhalimskyOmegaOneOpen.countablyCompactSpace
  have := compactSpace_of_metacompactSpace_of_countablyCompactSpace (X := KhalimskyOmegaOneOpen)
  exact KhalimskyOmegaOneOpen.not_lindelofSpace inferInstance

end TopologyByExample.KhalimskyOmegaOneOpen

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.OmegaOneTopNoetherian
section _Consolidated_003

/-!
# The countable ordinals with an upper-set endpoint

The countable ordinals with an extra endpoint `⊤`, with the topology whose open sets are the
upper sets, a set containing `⊤` being open only when it also contains a countable ordinal.
The endpoint has uncountable cofinality, so countable intersections of open sets are open
(the space is a P-space), while the order on the space is recovered from the topology (it is
rigid) and every subspace is compact (it is Noetherian). Because every neighbourhood of `⊤`
contains a tail of the ordinals but no countable set of ordinals has `⊤` in its closure, the
space is not countably tight, hence neither sequential, Fréchet–Urysohn nor first countable.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- The countable ordinals `OmegaOne` with an endpoint `⊤` added, with the topology whose
open sets are the upper sets `U` such that `⊤ ∈ U` implies that `U` contains a countable
ordinal. It is a type synonym for `WithTop OmegaOne`. -/
def OmegaOneTopNoetherian : Type := WithTop OmegaOne

namespace OmegaOneTopNoetherian

noncomputable instance instLinearOrder : LinearOrder OmegaOneTopNoetherian :=
  inferInstanceAs (LinearOrder (WithTop OmegaOne))

instance instWellFoundedLT : WellFoundedLT OmegaOneTopNoetherian :=
  inferInstanceAs (WellFoundedLT (WithTop OmegaOne))

instance instOrderTop : OrderTop OmegaOneTopNoetherian :=
  inferInstanceAs (OrderTop (WithTop OmegaOne))

/-- The countable ordinal `a`, as a point of the space. -/
def coe (a : OmegaOne) : OmegaOneTopNoetherian := WithTop.some a

theorem coe_le_coe {a b : OmegaOne} : coe a ≤ coe b ↔ a ≤ b := WithTop.coe_le_coe

theorem coe_le_top (a : OmegaOne) : coe a ≤ ⊤ := le_top

theorem coe_injective : Function.Injective coe := WithTop.coe_injective

/-- Every point is either `⊤` or a countable ordinal. -/
theorem eq_top_or_exists_coe (x : OmegaOneTopNoetherian) : x = ⊤ ∨ ∃ a, x = coe a :=
  WithTop.recTopCoe (motive := fun x : WithTop OmegaOne ↦ x = ⊤ ∨ ∃ a, x = WithTop.some a)
    (Or.inl rfl) (fun a ↦ Or.inr ⟨a, rfl⟩) x

/-- The topology: the upper sets which contain a countable ordinal whenever they contain `⊤`. -/
instance instTopologicalSpace : TopologicalSpace OmegaOneTopNoetherian where
  IsOpen U := IsUpperSet U ∧ (⊤ ∈ U → ∃ a : OmegaOne, coe a ∈ U)
  isOpen_univ := ⟨isUpperSet_univ, fun _ ↦ ⟨⊥, trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hU.2 h.1
    obtain ⟨b, hb⟩ := hV.2 h.2
    exact ⟨max a b, hU.1 (coe_le_coe.mpr (le_max_left _ _)) ha,
      hV.1 (coe_le_coe.mpr (le_max_right _ _)) hb⟩
  isOpen_sUnion S hS := by
    refine ⟨isUpperSet_sUnion (fun U h ↦ (hS U h).1), fun h ↦ ?_⟩
    obtain ⟨U, hU, ht⟩ := mem_sUnion.mp h
    obtain ⟨a, ha⟩ := (hS U hU).2 ht
    exact ⟨a, mem_sUnion.mpr ⟨U, hU, ha⟩⟩

theorem isOpen_Ici_coe (a : OmegaOne) : IsOpen (Ici (coe a)) :=
  ⟨IsUpperSet.Ici _, fun _ ↦ ⟨a, self_mem_Ici⟩⟩

/-- The space is Noetherian. -/
instance instNoetherianSpace : NoetherianSpace OmegaOneTopNoetherian :=
  noetherianSpace_of_isOpen_isUpperSet fun _ ho ↦ ho.1

/-- The space is rigid. -/
instance instRigidSpace : RigidSpace OmegaOneTopNoetherian := by
  apply rigidSpace_of_le_iff_forall_isOpen
  intro x y
  refine ⟨fun h _ ho ↦ ho.1 h, fun h ↦ ?_⟩
  rcases eq_top_or_exists_coe x with rfl | ⟨a, rfl⟩
  · rcases eq_top_or_exists_coe y with rfl | ⟨b, rfl⟩
    · exact le_rfl
    · obtain ⟨a, ha⟩ := exists_gt b
      exact (ha.not_ge (coe_le_coe.mp (h _ (isOpen_Ici_coe a) (mem_Ici.mpr le_top)))).elim
  · exact h _ (isOpen_Ici_coe a) self_mem_Ici

/-- The space is a P-space: a countable family of countable ordinals is bounded. -/
instance instPSpace : PSpace OmegaOneTopNoetherian where
  isOpen_of_isGδ := by
    intro S h
    obtain ⟨U, ho, rfl⟩ := h.eq_iInter_nat
    refine ⟨isUpperSet_iInter (fun n ↦ (ho n).1), fun ht ↦ ?_⟩
    choose a ha using fun n ↦ (ho n).2 (mem_iInter.mp ht n)
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
    exact ⟨b, mem_iInter.mpr fun n ↦
      (ho n).1 (coe_le_coe.mpr (hb (mem_range_self n))) (ha n)⟩

/-- The space is hereditarily Lindelöf. -/
instance instHereditarilyLindelofSpace : HereditarilyLindelofSpace OmegaOneTopNoetherian :=
  SizeTwoGapResolutions.hereditarilyLindelofSpace_of_noetherian

/-- The space is locally compact: every subspace is compact. -/
instance instLocallyCompactSpace : LocallyCompactSpace OmegaOneTopNoetherian where
  local_compact_nhds _ N h :=
    ⟨N, h, subset_rfl, noetherianSpace_iff_isCompact.mp inferInstance N⟩

/-- The space is core-compact. -/
instance instCoreCompactSpace : CoreCompactSpace OmegaOneTopNoetherian :=
  coreCompactSpace_of_locallyCompactSpace

/-- The space is not countably tight: `⊤` lies in the closure of the countable ordinals, but not
in the closure of any countable set of them. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace OmegaOneTopNoetherian := by
  intro h
  let S := range coe
  have ht : ⊤ ∈ closure S := by
    apply mem_closure_iff.mpr
    intro U ho hu
    obtain ⟨a, ha⟩ := ho.2 hu
    exact ⟨_, ha, mem_range_self a⟩
  obtain ⟨C, hc, hcnt, ht⟩ := h.out S ⊤ ht
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    (hcnt.preimage (f := coe) coe_injective)
  obtain ⟨a, ha⟩ := exists_gt b
  obtain ⟨x, hx, hxc⟩ := mem_closure_iff.mp ht _ (isOpen_Ici_coe a) (mem_Ici.mpr le_top)
  obtain ⟨c, rfl⟩ := hc hxc
  exact ha.not_ge ((coe_le_coe.mp hx).trans (hb hxc))

/-- The space is not sequential. -/
theorem not_sequentialSpace : ¬SequentialSpace OmegaOneTopNoetherian :=
  fun _ ↦ not_countablyTightSpace CompactHausdorff.sequential_countablyTight

/-- The space is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace OmegaOneTopNoetherian :=
  fun _ ↦ not_sequentialSpace inferInstance

/-- The space is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology OmegaOneTopNoetherian :=
  fun _ ↦ not_sequentialSpace inferInstance

end OmegaOneTopNoetherian

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.NoetherianTests
section _Consolidated_004

/-!
# Compact Hausdorff tests on the upper-ray ordinal space

The singleton consisting of the endpoint is not open. But every map from
a compact Hausdorff space pulls it back to an open set, by a sequence of
successively stronger lower bounds near any preimage of the endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OmegaOneTopNoetherian

private theorem coe_ne_top (a : OmegaOne) : coe a ≠ ⊤ := WithTop.coe_ne_top

instance : Nontrivial OmegaOneTopNoetherian := ⟨coe ⊥, ⊤, coe_ne_top _⟩

/-- The open sets are upper sets in a linear order. -/
theorem hereditarilyConnected : HereditarilyConnectedSpace OmegaOneTopNoetherian := by
  apply hereditarilyConnectedSpace_iff_isChain_isOpen.mpr
  intro U hu V hv _
  exact (show IsOpen U from hu).1.total (show IsOpen V from hv).1

private theorem preimage_top {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    (f : K → OmegaOneTopNoetherian) (hf : Continuous f) : IsOpen (f ⁻¹' {⊤}) := by
  classical
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  change f x = ⊤ at hx
  by_contra hn
  choose L hl hc hs using fun a : OmegaOne ↦ exists_mem_nhds_isClosed_subset
    (((isOpen_Ici_coe a).preimage hf).mem_nhds
      (show coe a ≤ f x by rw [hx]; exact le_top))
  have aux (F : Finset OmegaOne) :
      ∃ z ∈ ⋂ i ∈ F, L i, ∃ a : OmegaOne, f z = coe a := by
    by_contra! h
    apply hn
    refine mem_of_superset ((biInter_finset_mem F).mpr fun i _ ↦ hl i) fun z hz ↦ ?_
    exact (eq_top_or_exists_coe (f z)).resolve_right fun ⟨a, he⟩ ↦ h z hz a he
  choose z hz a he using aux
  choose b hb using fun F ↦ exists_gt (a F)
  let B : ℕ → Finset OmegaOne := fun n ↦ Nat.rec ∅ (fun _ F ↦ insert (b F) F) n
  have hm : Monotone B := monotone_nat_of_le_succ fun n ↦ Finset.subset_insert _ _
  obtain ⟨y, hy⟩ := exists_clusterPt_of_compactSpace (map (z ∘ B) atTop)
  have hcl : MapClusterPt y atTop (z ∘ B) := hy
  have hall (n : ℕ) : coe (b (B n)) ≤ f y := by
    apply hs _
    apply (hc _).mem_of_mapClusterPt hcl
    filter_upwards [eventually_ge_atTop (n+1)] with i hi
    exact mem_iInter₂.mp (hz (B i)) _ (hm hi (Finset.mem_insert_self _ _))
  obtain ⟨u, hu, hlt⟩ : ∃ u : OmegaOne, coe u ≤ f y ∧ ∀ n, a (B n) < u := by
    rcases eq_top_or_exists_coe (f y) with hy | ⟨u, hu⟩
    · obtain ⟨r, hr⟩ := OmegaOne.bddAbove_of_countable (countable_range (a ∘ B))
      obtain ⟨u, hu⟩ := exists_gt r
      exact ⟨u, hy.symm ▸ le_top, fun n ↦ lt_of_le_of_lt (hr (mem_range_self n)) hu⟩
    refine ⟨u, hu.ge, fun n ↦ (hb _).trans_le (coe_le_coe.mp ?_)⟩
    exact (hall n).trans hu.le
  obtain ⟨n, hn⟩ := (mapClusterPt_iff_frequently.mp hcl _
    (((isOpen_Ici_coe u).preimage hf).mem_nhds hu)).exists
  exact (hlt n).not_ge (coe_le_coe.mp ((show coe u ≤ f (z (B n)) from hn).trans (he _).le))

/-- The endpoint singleton passes the tests for openness but is not open. -/
theorem not_k2 : ¬CompactlyGeneratedSpace OmegaOneTopNoetherian := by
  intro _
  have ho := CompactlyGeneratedSpace.isOpen' (s := ({⊤} : Set OmegaOneTopNoetherian))
    (fun _ _ _ _ f hf ↦ preimage_top f hf)
  obtain ⟨a, ha⟩ := ho.2 rfl
  exact coe_ne_top a ha

end TopologyByExample.OmegaOneTopNoetherian

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.OpenNatKhalimskyOmegaOne
section _Consolidated_005

/-!
# The open-natural extension of the Khalimsky topology on `ω₁ + 1`

Applying `OpenNatExtension` to `KhalimskyOmegaOne` yields a ZFC example of a T₀, non-T₁, normal,
non-completely-normal, ultraconnected (hence strongly connected and path connected), locally
connected, scattered space that is not arc connected, not locally path connected, not biconnected,
and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The open-natural extension of the Khalimsky topology on `ω₁ + 1`. -/
abbrev OpenNatKhalimskyOmegaOne : Type := OpenNatExtension KhalimskyOmegaOne

namespace OpenNatKhalimskyOmegaOne

/-- `OpenNatKhalimskyOmegaOne` is nonempty. -/
theorem nonempty : Nonempty OpenNatKhalimskyOmegaOne := inferInstance

/-- `OpenNatKhalimskyOmegaOne` is nontrivial. -/
theorem nontrivial : Nontrivial OpenNatKhalimskyOmegaOne := inferInstance

/-- `OpenNatKhalimskyOmegaOne` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace OpenNatKhalimskyOmegaOne := inferInstance

/-- `OpenNatKhalimskyOmegaOne` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace OpenNatKhalimskyOmegaOne := fun h ↦ by
  let _ : CompletelyNormalSpace KhalimskyOmegaOne :=
    OpenNatExtension.completelyNormalSpace_iff.1 h
  exact KhalimskyOmegaOne.not_normalSpace inferInstance

/-- `OpenNatKhalimskyOmegaOne` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace OpenNatKhalimskyOmegaOne := by
  let _ : LocallyConnectedSpace KhalimskyOmegaOne := KhalimskyOmegaOne.locallyConnectedSpace
  exact OpenNatExtension.locallyConnectedSpace_iff.2 inferInstance

/-- `OpenNatKhalimskyOmegaOne` is not locally path connected. -/
theorem not_locallyPathConnectedSpace :
    ¬LocallyPathConnectedSpace OpenNatKhalimskyOmegaOne := fun h ↦ by
  let _ : LocallyPathConnectedSpace KhalimskyOmegaOne :=
    OpenNatExtension.locallyPathConnectedSpace_iff.1 h
  let _ : PreconnectedSpace KhalimskyOmegaOne := KhalimskyOmegaOne.preconnectedSpace
  exact KhalimskyOmegaOne.not_pathPreconnectedSpace
    pathPreconnectedSpace_of_locallyPathConnectedSpace

/-- `OpenNatKhalimskyOmegaOne` is scattered. -/
theorem scatteredSpace : ScatteredSpace OpenNatKhalimskyOmegaOne := by
  let _ : ScatteredSpace KhalimskyOmegaOne := KhalimskyOmegaOne.scatteredSpace
  exact inferInstance

/-- `OpenNatKhalimskyOmegaOne` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace OpenNatKhalimskyOmegaOne :=
  OpenNatExtension.not_biconnectedSpace

/-- `OpenNatKhalimskyOmegaOne` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace OpenNatKhalimskyOmegaOne :=
  OpenNatExtension.not_countablyMetacompactSpace

end OpenNatKhalimskyOmegaOne

end TopologyByExample

end

end _Consolidated_005
