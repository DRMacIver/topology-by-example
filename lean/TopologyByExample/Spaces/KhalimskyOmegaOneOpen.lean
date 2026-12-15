/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Theorems.ScatteredObstructions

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
