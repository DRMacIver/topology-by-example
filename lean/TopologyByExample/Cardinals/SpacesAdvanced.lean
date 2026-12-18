/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesCore
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.SorgenfreyLine

/-!
# Advanced parameterized families of infinite Hausdorff spaces

This module extends `SpacesCore` with the remaining parameterized infinite `T₂` families needed
to separate all independent cardinal-function coordinates across both the ZFC core and the
`ℵ_ω ≤ 𝔠` gap strata:

1. `FilterSpace κ`: discrete `IndepCarrier κ.out` plus one non-isolated point with the independent
   filter of character `2 ^ κ`; exact vector `(κ, κ, 2 ^ κ, κ, 2 ^ κ, κ)`.
2. `KatetovDiscrete κ`: the Katětov extension of discrete `κ.out`; exact `c = d = κ`,
   `L = w = |X| = 2 ^ (2 ^ κ)`, and `χ ≤ 2 ^ κ`.
3. `AlexandroffDup X`: the general Alexandroff duplicate of any `T₂` space `X`.
4. `PixleyRoy X`: the general Pixley–Roy hyperspace of any infinite `T₁` space `X`.
5. `SorgenfreySub κ` (`ℵ₀ ≤ κ ≤ 𝔠`): `(ℵ₀, ℵ₀, κ, ℵ₀, ℵ₀, κ)` (in `Type 0`).
6. `NiemytzkiSub κ` (`ℵ₀ ≤ κ ≤ 𝔠`): `(ℵ₀, ℵ₀, κ, κ, ℵ₀, κ)` (in `Type 0`).
7. `SeparableFilterSpace` (in `Type 0`): a separable `T₂` space of size `𝔠` with character and
   weight `2 ^ 𝔠` and Lindelöf degree `𝔠`, giving `(ℵ₀, ℵ₀, 2 ^ 𝔠, 𝔠, 2 ^ 𝔠, 𝔠)`.

It also records exact Classic Six vectors for the composite products and sums built from these
families and `SpacesCore`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal Filter Function

namespace TopologyByExample.Cardinals

universe u

/-! ### Family 7: Independent-filter space `FilterSpace κ` -/

/-- A subset of `IndepCarrier α` is in the independent cofinite filter if it contains a finite
intersection of members `indepSet s` minus a finite set. -/
def InIndepFilter {α : Type u} (A : Set (IndepCarrier α)) : Prop :=
  ∃ (P : Finset (Set α)) (E : Finset (IndepCarrier α)),
    (⋂ s ∈ P, indepSet s) \ (E : Set (IndepCarrier α)) ⊆ A

/-- The space `Option (IndepCarrier κ.out)` where points of `IndepCarrier κ.out` are isolated
and neighborhoods of `none` belong to the independent cofinite filter. Its exact Classic Six
vector is `(κ, κ, 2 ^ κ, κ, 2 ^ κ, κ)`. -/
def FilterSpace (κ : Cardinal.{u}) : Type u := Option (IndepCarrier κ.out)

namespace FilterSpace

instance (κ : Cardinal.{u}) : TopologicalSpace (FilterSpace κ) where
  IsOpen U := (none : FilterSpace κ) ∈ U →
    InIndepFilter ((Option.some : IndepCarrier κ.out → FilterSpace κ) ⁻¹' U)
  isOpen_univ := fun _ ↦ ⟨∅, ∅, fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV hmem := by
    obtain ⟨P₁, E₁, h₁⟩ := hU hmem.1
    obtain ⟨P₂, E₂, h₂⟩ := hV hmem.2
    classical
    refine ⟨P₁ ∪ P₂, E₁ ∪ E₂, fun p hp ↦ ?_⟩
    have hp₁ : p ∈ (⋂ s ∈ P₁, indepSet s) \ (E₁ : Set _) :=
      ⟨mem_iInter₂.mpr fun s hs ↦ mem_iInter₂.mp hp.1 s (Finset.mem_union_left P₂ hs),
        fun hE ↦ hp.2 (Finset.mem_union_left E₂ hE)⟩
    have hp₂ : p ∈ (⋂ s ∈ P₂, indepSet s) \ (E₂ : Set _) :=
      ⟨mem_iInter₂.mpr fun s hs ↦ mem_iInter₂.mp hp.1 s (Finset.mem_union_right P₁ hs),
        fun hE ↦ hp.2 (Finset.mem_union_right E₁ hE)⟩
    exact ⟨h₁ hp₁, h₂ hp₂⟩
  isOpen_sUnion S hS hmem := by
    rcases mem_sUnion.mp hmem with ⟨U, hUS, hnU⟩
    obtain ⟨P, E, hPE⟩ := hS U hUS hnU
    exact ⟨P, E, hPE.trans (preimage_mono (subset_sUnion_of_mem hUS))⟩

theorem isOpen_iff {κ : Cardinal.{u}} {U : Set (FilterSpace κ)} :
    IsOpen U ↔ ((none : FilterSpace κ) ∈ U →
      InIndepFilter ((Option.some : IndepCarrier κ.out → FilterSpace κ) ⁻¹' U)) := Iff.rfl

instance (κ : Cardinal.{u}) : T2Space (FilterSpace κ) where
  t2 := by
    rintro (a | a) (b | b) hne
    · exact absurd rfl hne
    · refine ⟨({some b} : Set (FilterSpace κ))ᶜ, {some b}, ?_, ?_,
        (fun h ↦ by cases mem_singleton_iff.mp h), rfl, disjoint_compl_left⟩
      · rw [isOpen_iff]; intro _
        refine ⟨∅, {b}, fun p hp hmem ↦ hp.2 ?_⟩
        exact Finset.mem_coe.mpr (Finset.mem_singleton.mpr
          (Option.some_injective _ (mem_singleton_iff.mp hmem)))
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h
    · refine ⟨{some a}, ({some a} : Set (FilterSpace κ))ᶜ, ?_, ?_,
        rfl, (fun h ↦ by cases mem_singleton_iff.mp h), disjoint_compl_right⟩
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h
      · rw [isOpen_iff]; intro _
        refine ⟨∅, {a}, fun p hp hmem ↦ hp.2 ?_⟩
        exact Finset.mem_coe.mpr (Finset.mem_singleton.mpr
          (Option.some_injective _ (mem_singleton_iff.mp hmem)))
    · refine ⟨{some a}, {some b}, ?_, ?_, rfl, rfl, Set.disjoint_singleton.mpr hne⟩
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h

theorem infinite {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) : Infinite (FilterSpace κ) := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  have : Infinite (IndepCarrier κ.out) := by
    rw [← Cardinal.aleph0_le_mk_iff, mk_indepCarrier, Cardinal.mk_out]; exact hκ
  exact Infinite.of_injective (Option.some : IndepCarrier κ.out → FilterSpace κ)
    (Option.some_injective _)

theorem card_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    card (FilterSpace κ) = κ := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  have : Infinite (FilterSpace κ) := infinite hκ
  rw [card_eq_mk]
  change #(Option (IndepCarrier κ.out)) = κ
  rw [Cardinal.mk_option, mk_indepCarrier, Cardinal.mk_out]
  exact (Cardinal.add_eq_max hκ).trans (max_eq_left (Cardinal.one_le_aleph0.trans hκ))

theorem cellularity_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    cellularity (FilterSpace κ) = κ := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  refine le_antisymm ((cellularity_le_card _).trans (card_eq hκ).le) ?_
  let φ : IndepCarrier κ.out → Set (FilterSpace κ) := fun p ↦ {some p}
  have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨p, rfl⟩
    exact ⟨isOpen_iff.mpr (fun h ↦ by cases mem_singleton_iff.mp h), ⟨some p, rfl⟩⟩
  have hdisj : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩ hne
    exact Set.disjoint_singleton.mpr (fun h ↦ hne (congrArg φ (Option.some_injective _ h)))
  have hinj : Injective φ := fun _ _ h ↦ Option.some_injective _ (singleton_injective h)
  calc
    κ = #(IndepCarrier κ.out) := by rw [mk_indepCarrier, Cardinal.mk_out]
    _ = #(range φ) := (Cardinal.mk_range_eq φ hinj).symm
    _ ≤ cellularity (FilterSpace κ) := mk_le_cellularity hopen hdisj

theorem density_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    density (FilterSpace κ) = κ :=
  le_antisymm ((density_le_card _).trans (card_eq hκ).le)
    ((cellularity_eq hκ).ge.trans (cellularity_le_density _))

theorem lindelofDegree_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    lindelofDegree (FilterSpace κ) = κ := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ).le) ?_
  let D : Set (FilterSpace κ) :=
    range fun x : κ.out ↦ (some (({x}, ∅), ULift.up 0) : FilterSpace κ)
  have hDdisj : ∀ x : κ.out, (({x}, ∅), ULift.up 0) ∉ indepSet (∅ : Set κ.out) := by
    intro x hx; simp only [indepSet, mem_empty_iff_false, Finset.filter_false, mem_ofPred_eq,
        Finset.notMem_empty] at hx
  have hDclosed : IsClosed D := by
    rw [← isOpen_compl_iff, isOpen_iff]
    intro _
    refine ⟨{∅}, ∅, fun p hp hmem ↦ ?_⟩
    rcases hmem with ⟨x, hx⟩
    have hpx : p = (({x}, ∅), ULift.up 0) := Option.some_injective _ hx.symm
    have hpin : p ∈ indepSet (∅ : Set κ.out) := mem_iInter₂.mp hp.1 ∅ (Finset.mem_singleton_self _)
    exact hDdisj x (hpx ▸ hpin)
  have hDdisc : DiscreteTopology D := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, x, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨{some (({x}, ∅), ULift.up 0)}, isOpen_iff.mpr (fun h ↦ by cases mem_singleton_iff.mp h),
      ?_⟩
    ext ⟨_, y, rfl⟩
    simp only [mem_preimage, mem_singleton_iff]
    exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  have hDinj : Injective (fun x : κ.out ↦ (some (({x}, ∅), ULift.up 0) : FilterSpace κ)) := by
    intro x y h
    have h1 := congrArg (fun p : IndepCarrier κ.out ↦ p.1.1) (Option.some_injective _ h)
    exact Finset.singleton_injective h1
  have hbdd : BddAbove {μ : Cardinal.{u} | ∃ E : Set (FilterSpace κ),
      IsClosed E ∧ DiscreteTopology E ∧ #E = μ} :=
    ⟨#(FilterSpace κ), by rintro _ ⟨E, -, -, rfl⟩; exact Cardinal.mk_set_le E⟩
  calc
    κ = #κ.out := (Cardinal.mk_out κ).symm
    _ = #D := (Cardinal.mk_range_eq _ hDinj).symm
    _ ≤ extent (FilterSpace κ) :=
      (le_csSup hbdd ⟨D, hDclosed, hDdisc, rfl⟩).trans (le_max_right _ _)
    _ ≤ lindelofDegree (FilterSpace κ) := extent_le_lindelofDegree _

theorem character_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    character (FilterSpace κ) = (2 : Cardinal.{u}) ^ κ := by
  refine le_antisymm ((character_le_weight _).trans ((weight_le_two_pow_card _).trans
    (Cardinal.power_le_power_left (by norm_num) (card_eq hκ).le))) ?_
  obtain ⟨B, hopen, hbase, hcard⟩ :=
    exists_nhds_basis_mk_eq_localCharacter (X := FilterSpace κ) (none : FilterSpace κ)
  choose P E hPE using fun b : B ↦
    (isOpen_iff.mp (hopen b.val b.property).1) (hopen b.val b.property).2
  have hcov : (Set.univ : Set (Set κ.out)) ⊆ ⋃ b : B, (P b : Set (Set κ.out)) := by
    intro s _
    let U : Set (FilterSpace κ) := insert none (Option.some '' indepSet s)
    have hUopen : IsOpen U := by
      rw [isOpen_iff]; intro _
      refine ⟨{s}, ∅, fun p hp ↦ ?_⟩
      exact Or.inr ⟨p, mem_iInter₂.mp hp.1 s (Finset.mem_singleton_self s), rfl⟩
    obtain ⟨b, hbB, hbU⟩ := hbase U hUopen (mem_insert _ _)
    refine mem_iUnion.mpr ⟨⟨b, hbB⟩, ?_⟩
    by_contra hsnot
    classical
    have hdisj : Disjoint (P ⟨b, hbB⟩) {s} := by
      rw [Finset.disjoint_singleton_right]; exact hsnot
    have hinf := indepSet_bool_comb_infinite (P ⟨b, hbB⟩) {s} hdisj
    have hdiff_ne : (((⋂ t ∈ P ⟨b, hbB⟩, indepSet t) ∩ (⋂ t ∈ ({s} : Finset (Set κ.out)),
        (indepSet t)ᶜ)) \ (E ⟨b, hbB⟩ : Set (IndepCarrier κ.out))).Nonempty :=
      (hinf.sdiff (E ⟨b, hbB⟩).finite_toSet).nonempty
    obtain ⟨p, ⟨hpP, hpN⟩, hpE⟩ := hdiff_ne
    have hpb : some p ∈ b := hPE ⟨b, hbB⟩ ⟨hpP, hpE⟩
    have hpU : some p ∈ U := hbU hpb
    rcases hpU with hnone | ⟨q, hqs, hqp⟩
    · cases hnone
    · have hps : p ∈ indepSet s := (Option.some_injective _ hqp) ▸ hqs
      exact mem_iInter₂.mp hpN s (Finset.mem_singleton_self s) hps
  have hfinP : ∀ b : B, #(P b : Set (Set κ.out)) ≤ (ℵ₀ : Cardinal.{u}) :=
    fun b ↦ (Cardinal.lt_aleph0_of_finite _).le
  have hle : (2 : Cardinal.{u}) ^ κ ≤ #B * (ℵ₀ : Cardinal.{u}) := by
    calc
      (2 : Cardinal.{u}) ^ κ = #(Set κ.out) := by rw [Cardinal.mk_set, Cardinal.mk_out]
      _ = #(Set.univ : Set (Set κ.out)) := Cardinal.mk_univ.symm
      _ ≤ #(⋃ b : B, (P b : Set (Set κ.out))) := Cardinal.mk_le_mk_of_subset hcov
      _ ≤ #B * (ℵ₀ : Cardinal.{u}) := by
        let g : (Σ b : B, (P b : Set (Set κ.out))) → (⋃ b : B, (P b : Set (Set κ.out))) :=
          fun q ↦ ⟨q.2.val, mem_iUnion.mpr ⟨q.1, q.2.property⟩⟩
        have hsurj : Surjective g := by
          rintro ⟨a, ha⟩
          rcases mem_iUnion.mp ha with ⟨b, hb⟩
          exact ⟨⟨b, ⟨a, hb⟩⟩, rfl⟩
        calc
          #(⋃ b : B, (P b : Set (Set κ.out))) ≤ _ := Cardinal.mk_le_of_surjective hsurj
          _ = Cardinal.sum (fun b : B ↦ #(P b : Set (Set κ.out))) := Cardinal.mk_sigma _
          _ ≤ Cardinal.sum (fun _ : B ↦ (ℵ₀ : Cardinal.{u})) := Cardinal.sum_le_sum _ _ hfinP
          _ = #B * (ℵ₀ : Cardinal.{u}) := by
            rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
  calc
    (2 : Cardinal.{u}) ^ κ ≤ #B * (ℵ₀ : Cardinal.{u}) := hle
    _ ≤ character (FilterSpace κ) * (ℵ₀ : Cardinal.{u}) :=
      mul_le_mul' (hcard.symm ▸ localCharacter_le_character (X := FilterSpace κ)
        (none : FilterSpace κ)) le_rfl
    _ = character (FilterSpace κ) :=
      (Cardinal.mul_eq_max (aleph0_le_character _) le_rfl).trans
        (max_eq_left (aleph0_le_character _))

theorem weight_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (FilterSpace κ) = (2 : Cardinal.{u}) ^ κ :=
  le_antisymm ((weight_le_two_pow_card _).trans
      (Cardinal.power_le_power_left (by norm_num) (card_eq hκ).le))
    ((character_eq hκ).ge.trans (character_le_weight _))

end FilterSpace

/-! ### Family 8: Katětov extension of discrete `κ` (`KatetovDiscrete κ`) -/

/-- The Katětov extension of the discrete space `κ.out`: points are ultrafilters on `κ.out`,
wrapped in a structure so the topology is distinct from the compact Stone–Čech topology. -/
structure KatetovDiscrete (κ : Cardinal.{u}) : Type u where
  /-- The underlying ultrafilter on `κ.out`. -/
  toUltrafilter : Ultrafilter κ.out

namespace KatetovDiscrete

/-- The principal ultrafilter point in `KatetovDiscrete κ`. -/
def ofPure {κ : Cardinal.{u}} (x : κ.out) : KatetovDiscrete κ := ⟨pure x⟩

theorem ofPure_injective {κ : Cardinal.{u}} : Injective (ofPure (κ := κ)) := fun _ _ h ↦
  Ultrafilter.pure_injective (congrArg toUltrafilter h)

theorem toUltrafilter_injective {κ : Cardinal.{u}} :
    Injective (toUltrafilter (κ := κ)) := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

instance (κ : Cardinal.{u}) : TopologicalSpace (KatetovDiscrete κ) where
  IsOpen U := ∀ u ∈ U, (∃ x : κ.out, u = ofPure x) ∨ (ofPure ⁻¹' U) ∈ u.toUltrafilter
  isOpen_univ := fun _ _ ↦ Or.inr Filter.univ_mem
  isOpen_inter U V hU hV u hu := by
    rcases hU u hu.1 with hx | hUu
    · exact Or.inl hx
    · rcases hV u hu.2 with hx | hVu
      · exact Or.inl hx
      · exact Or.inr (Filter.inter_mem hUu hVu)
  isOpen_sUnion S hS u hu := by
    rcases mem_sUnion.mp hu with ⟨U, hUS, huU⟩
    rcases hS U hUS u huU with hx | hUu
    · exact Or.inl hx
    · exact Or.inr (Filter.mem_of_superset hUu (preimage_mono (subset_sUnion_of_mem hUS)))

theorem isOpen_iff {κ : Cardinal.{u}} {U : Set (KatetovDiscrete κ)} :
    IsOpen U ↔ ∀ u ∈ U, (∃ x : κ.out, u = ofPure x) ∨ (ofPure ⁻¹' U) ∈ u.toUltrafilter := Iff.rfl

/-- Every set of the form `{u | A ∈ u.toUltrafilter}` is open in `KatetovDiscrete κ`. -/
theorem isOpen_basic {κ : Cardinal.{u}} (A : Set κ.out) :
    IsOpen ({u : KatetovDiscrete κ | A ∈ u.toUltrafilter}) := by
  rw [isOpen_iff]
  intro u hu
  right
  have heq : (ofPure (κ := κ)) ⁻¹' {v | A ∈ v.toUltrafilter} = A := by
    ext x; simp only [preimage_ofPred_eq, ofPure, Ultrafilter.mem_pure, ofPred_mem_eq]
  rw [heq]
  exact hu

instance (κ : Cardinal.{u}) : T2Space (KatetovDiscrete κ) where
  t2 u v hne := by
    have hne' : u.toUltrafilter ≠ v.toUltrafilter := fun h ↦ hne (toUltrafilter_injective h)
    have hex : ∃ A : Set κ.out, A ∈ u.toUltrafilter ∧ A ∉ v.toUltrafilter := by
      by_contra hall
      push Not at hall
      apply hne'
      exact Ultrafilter.ext fun A ↦ ⟨hall A, fun hAv ↦ by
        by_contra hAu
        have hAcu : Aᶜ ∈ u.toUltrafilter := (Ultrafilter.compl_mem_iff_notMem).mpr hAu
        exact (Ultrafilter.compl_mem_iff_notMem.mp (hall Aᶜ hAcu)) hAv⟩
    obtain ⟨A, hAu, hAv⟩ := hex
    refine ⟨{w | A ∈ w.toUltrafilter}, {w | Aᶜ ∈ w.toUltrafilter},
      isOpen_basic A, isOpen_basic Aᶜ, hAu, Ultrafilter.compl_mem_iff_notMem.mpr hAv, ?_⟩
    rw [Set.disjoint_left]
    intro w hwA hwAc
    exact (Ultrafilter.compl_mem_iff_notMem.mp hwAc) hwA

theorem infinite {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    Infinite (KatetovDiscrete κ) := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  exact Infinite.of_injective (ofPure (κ := κ)) ofPure_injective

theorem card_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    card (KatetovDiscrete κ) = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  have : Infinite (KatetovDiscrete κ) := infinite hκ
  rw [card_eq_mk]
  have e : KatetovDiscrete κ ≃ Ultrafilter κ.out :=
    ⟨toUltrafilter, KatetovDiscrete.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_out]

theorem dense_ofPure (κ : Cardinal.{u}) :
    Dense (range (ofPure (κ := κ))) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨u, huU⟩
  rcases isOpen_iff.mp hU u huU with ⟨x, rfl⟩ | hmem
  · exact ⟨ofPure x, huU, ⟨x, rfl⟩⟩
  · obtain ⟨x, hx⟩ := u.toUltrafilter.nonempty_of_mem hmem
    exact ⟨ofPure x, hx, ⟨x, rfl⟩⟩

theorem cellularity_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    cellularity (KatetovDiscrete κ) = κ := by
  have hκinf : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  let D : Set (KatetovDiscrete κ) := range (ofPure (κ := κ))
  have hDdisc : DiscreteTopology D := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, x, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨{ofPure x}, isOpen_iff.mpr (by rintro u hu; exact Or.inl ⟨x, mem_singleton_iff.mp hu⟩),
      ?_⟩
    ext ⟨_, y, rfl⟩
    simp only [mem_preimage, mem_singleton_iff]
    exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  have hDinf : Infinite D :=
    Infinite.of_injective (fun x : κ.out ↦ (⟨ofPure x, ⟨x, rfl⟩⟩ : D))
      fun _ _ h ↦ ofPure_injective (congrArg Subtype.val h)
  have hDmk : #D = κ := by
    rw [Cardinal.mk_range_eq _ ofPure_injective, Cardinal.mk_out]
  have hDcard : card D = κ := by rw [card_eq_mk, hDmk]
  rw [← cellularity_dense_subtype (dense_ofPure κ)]
  refine le_antisymm ((cellularity_le_card D).trans hDcard.le) ?_
  let φ : D → Set D := fun d ↦ {d}
  have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨d, rfl⟩; exact ⟨isOpen_discrete {d}, ⟨d, rfl⟩⟩
  have hdisj : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨d₁, rfl⟩ _ ⟨d₂, rfl⟩ hne
    exact Set.disjoint_singleton.mpr (fun h ↦ hne (congrArg φ h))
  calc
    κ = #D := hDmk.symm
    _ = #(range φ) := (Cardinal.mk_range_eq φ singleton_injective).symm
    _ ≤ cellularity D := mk_le_cellularity hopen hdisj

theorem density_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    density (KatetovDiscrete κ) = κ := by
  refine le_antisymm ?_ ((cellularity_eq hκ).ge.trans (cellularity_le_density _))
  rw [density_le_iff hκ]
  exact ⟨range (ofPure (κ := κ)), dense_ofPure κ,
    Cardinal.mk_range_le.trans (Cardinal.mk_out κ).le⟩

theorem character_le {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    character (KatetovDiscrete κ) ≤ (2 : Cardinal.{u}) ^ κ := by
  rw [character_le_iff (hκ.trans (Cardinal.cantor κ).le)]
  intro u
  by_cases hpure : ∃ x : κ.out, u = ofPure x
  · rcases hpure with ⟨x, rfl⟩
    refine ⟨{ {ofPure x} }, ?_, ?_, ?_⟩
    · rintro _ rfl
      exact ⟨isOpen_iff.mpr (by rintro v hv; exact Or.inl ⟨x, mem_singleton_iff.mp hv⟩), rfl⟩
    · intro U _ hxU; exact ⟨{ofPure x}, rfl, singleton_subset_iff.mpr hxU⟩
    · simp only [mk_fintype, Fintype.card_unique, Nat.cast_one]
      exact Cardinal.one_le_aleph0.trans (hκ.trans (Cardinal.cantor κ).le)
  · let B : Set (Set (KatetovDiscrete κ)) :=
      range fun A : {A : Set κ.out | A ∈ u.toUltrafilter} ↦
        insert u ((ofPure (κ := κ)) '' A.val)
    refine ⟨B, ?_, ?_, ?_⟩
    · rintro _ ⟨A, rfl⟩
      refine ⟨isOpen_iff.mpr fun v hv ↦ ?_, mem_insert _ _⟩
      rcases hv with rfl | ⟨x, _, rfl⟩
      · right
        exact Filter.mem_of_superset A.property (fun x hx ↦ Or.inr ⟨x, hx, rfl⟩)
      · exact Or.inl ⟨x, rfl⟩
    · intro U hU huU
      rcases isOpen_iff.mp hU u huU with hx | hmem
      · exact absurd hx hpure
      · refine ⟨insert u (ofPure '' (ofPure ⁻¹' U)), ⟨⟨ofPure ⁻¹' U, hmem⟩, rfl⟩, ?_⟩
        rintro v (rfl | ⟨x, hx, rfl⟩)
        · exact huU
        · exact hx
    · calc
        #B ≤ #{A : Set κ.out | A ∈ u.toUltrafilter} := Cardinal.mk_range_le
        _ ≤ #(Set κ.out) := Cardinal.mk_set_le _
        _ = 2 ^ κ := by rw [Cardinal.mk_set, Cardinal.mk_out]

theorem lindelofDegree_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    lindelofDegree (KatetovDiscrete κ) = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ).le) ?_
  let F : Set (KatetovDiscrete κ) := (range (ofPure (κ := κ)))ᶜ
  have hFclosed : IsClosed F := by
    rw [← isOpen_compl_iff, compl_compl, isOpen_iff]
    rintro u ⟨x, rfl⟩; exact Or.inl ⟨x, rfl⟩
  have hFdisc : DiscreteTopology F := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨u, huF⟩
    rw [isOpen_induced_iff]
    let U : Set (KatetovDiscrete κ) := insert u (range (ofPure (κ := κ)))
    have hUopen : IsOpen U := by
      rw [isOpen_iff]
      rintro v (rfl | ⟨x, rfl⟩)
      · right
        have heq : (ofPure (κ := κ)) ⁻¹' U = Set.univ := by
          ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inr ⟨x, rfl⟩⟩
        rw [heq]; exact Filter.univ_mem
      · exact Or.inl ⟨x, rfl⟩
    refine ⟨U, hUopen, ?_⟩
    ext ⟨v, hvF⟩
    simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, U, mem_insert_iff]
    exact ⟨fun h ↦ h.resolve_right hvF, Or.inl⟩
  have hFcard : #F = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
    have hsum : #(range (ofPure (κ := κ))) + #F = #(KatetovDiscrete κ) :=
      Cardinal.mk_sum_compl _
    have hDle : #(range (ofPure (κ := κ))) = κ := by
      rw [Cardinal.mk_range_eq _ ofPure_injective, Cardinal.mk_out]
    have htotal : #(KatetovDiscrete κ) = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
      have : Infinite (KatetovDiscrete κ) := infinite hκ
      rw [← card_eq_mk, card_eq hκ]
    rw [hDle, htotal] at hsum
    by_contra hne
    have hlt : #F < (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) :=
      lt_of_le_of_ne ((Cardinal.mk_set_le F).trans htotal.le) hne
    have hκlt : κ < (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) :=
      (Cardinal.cantor κ).trans (Cardinal.cantor _)
    have hadd : κ + #F < (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) :=
      Cardinal.add_lt_of_lt (hκ.trans hκlt.le) hκlt hlt
    exact hadd.ne hsum
  have hbdd : BddAbove {μ : Cardinal.{u} | ∃ E : Set (KatetovDiscrete κ),
      IsClosed E ∧ DiscreteTopology E ∧ #E = μ} :=
    ⟨#(KatetovDiscrete κ), by rintro _ ⟨E, -, -, rfl⟩; exact Cardinal.mk_set_le E⟩
  calc
    (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) = #F := hFcard.symm
    _ ≤ extent (KatetovDiscrete κ) :=
      (le_csSup hbdd ⟨F, hFclosed, hFdisc, rfl⟩).trans (le_max_right _ _)
    _ ≤ lindelofDegree (KatetovDiscrete κ) := extent_le_lindelofDegree _

theorem weight_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (KatetovDiscrete κ) = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
  refine le_antisymm ?_ ((lindelofDegree_eq hκ).ge.trans (lindelofDegree_le_weight _))
  refine (weight_le_max_card_character _).trans (max_le (card_eq hκ).le ?_)
  exact (character_le hκ).trans (Cardinal.cantor _).le

end KatetovDiscrete

/-! ### Family 9: General Alexandroff duplicate `AlexandroffDup X` -/

/-- The Alexandroff duplicate `AD(X)` of a space `X`: two copies of `X` (`inl x` and `inr x`),
where the right copy is isolated and a basic neighborhood of `inl x` is
`(inl '' V) ∪ (inr '' (V \ {x}))` for open `V ∋ x`. -/
structure AlexandroffDup (X : Type u) : Type u where
  /-- The underlying point in `X ⊕ X`. -/
  toSum : X ⊕ X

namespace AlexandroffDup

/-- The left (non-isolated) copy of `X` in `AlexandroffDup X`. -/
def inl {X : Type u} (x : X) : AlexandroffDup X := ⟨Sum.inl x⟩

/-- The right (isolated) copy of `X` in `AlexandroffDup X`. -/
def inr {X : Type u} (x : X) : AlexandroffDup X := ⟨Sum.inr x⟩

/-- The projection `AlexandroffDup X → X`. -/
def proj {X : Type u} (p : AlexandroffDup X) : X := Sum.elim id id p.toSum

theorem inl_injective {X : Type u} : Injective (inl (X := X)) :=
  fun _ _ h ↦ Sum.inl_injective (congrArg toSum h)

theorem inr_injective {X : Type u} : Injective (inr (X := X)) :=
  fun _ _ h ↦ Sum.inr_injective (congrArg toSum h)

theorem inl_ne_inr {X : Type u} (x y : X) : inl x ≠ inr y := by
  intro h; cases congrArg toSum h

theorem infinite {X : Type u} [Infinite X] : Infinite (AlexandroffDup X) :=
  Infinite.of_injective (inl (X := X)) inl_injective

variable {X : Type u} [TopologicalSpace X]

instance : TopologicalSpace (AlexandroffDup X) where
  IsOpen U := ∀ x : X, inl x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      (∀ y ∈ V, inl y ∈ U) ∧ (∀ y ∈ V, y ≠ x → inr y ∈ U)
  isOpen_univ := fun x _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter U₁ U₂ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hxV₁, hL₁, hR₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hxV₂, hL₂, hR₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hxV₁, hxV₂⟩,
      fun y hy ↦ ⟨hL₁ y hy.1, hL₂ y hy.2⟩,
      fun y hy hne ↦ ⟨hR₁ y hy.1 hne, hR₂ y hy.2 hne⟩⟩
  isOpen_sUnion S hS x hx := by
    rcases mem_sUnion.mp hx with ⟨U, hUS, hxU⟩
    obtain ⟨V, hV, hxV, hL, hR⟩ := hS U hUS x hxU
    exact ⟨V, hV, hxV, fun y hy ↦ mem_sUnion.mpr ⟨U, hUS, hL y hy⟩,
      fun y hy hne ↦ mem_sUnion.mpr ⟨U, hUS, hR y hy hne⟩⟩

theorem isOpen_iff {U : Set (AlexandroffDup X)} :
    IsOpen U ↔ ∀ x : X, inl x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
        (∀ y ∈ V, inl y ∈ U) ∧ (∀ y ∈ V, y ≠ x → inr y ∈ U) := Iff.rfl

/-- Basic neighborhood of `inl x` determined by an open `V ∋ x`. -/
def basicNbhd (x : X) (V : Set X) : Set (AlexandroffDup X) :=
  (inl '' V) ∪ (inr '' (V \ {x}))

theorem isOpen_basicNbhd [T1Space X] {x : X} {V : Set X} (hV : IsOpen V) :
    IsOpen (basicNbhd x V) := by
  rw [isOpen_iff]
  rintro y (⟨z, hzV, hzy⟩ | ⟨z, -, hzy⟩)
  · have hEq : z = y := inl_injective hzy
    subst hEq
    by_cases hzx : z = x
    · subst hzx
      exact ⟨V, hV, hzV, fun w hw ↦ Or.inl ⟨w, hw, rfl⟩,
        fun w hw hne ↦ Or.inr ⟨w, ⟨hw, hne⟩, rfl⟩⟩
    · refine ⟨V \ {x}, hV.sdiff isClosed_singleton, ⟨hzV, hzx⟩,
        fun w hw ↦ Or.inl ⟨w, hw.1, rfl⟩, fun w hw _ ↦ Or.inr ⟨w, hw, rfl⟩⟩
  · exact absurd hzy (inl_ne_inr _ _).symm

theorem isOpen_singleton_inr (x : X) : IsOpen ({inr x} : Set (AlexandroffDup X)) := by
  rw [isOpen_iff]
  intro y hy
  exact absurd (mem_singleton_iff.mp hy) (inl_ne_inr y x)

instance [T2Space X] : T2Space (AlexandroffDup X) where
  t2 := by
    rintro ⟨x | x⟩ ⟨y | y⟩ hne
    · have hxy : x ≠ y := fun h ↦ hne (by subst h; rfl)
      obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
      refine ⟨basicNbhd x U, basicNbhd y V, isOpen_basicNbhd hU, isOpen_basicNbhd hV,
        Or.inl ⟨x, hxU, rfl⟩, Or.inl ⟨y, hyV, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro ⟨z | z⟩ hz₁ hz₂
      · rcases hz₁ with ⟨w₁, hw₁, h₁⟩ | ⟨_, _, h₁⟩
        · rcases hz₂ with ⟨w₂, hw₂, h₂⟩ | ⟨_, _, h₂⟩
          · have h1 : w₁ = z := inl_injective h₁
            have h2 : w₂ = z := inl_injective h₂
            exact Set.disjoint_left.mp hUV (h1 ▸ hw₁) (h2 ▸ hw₂)
          · exact absurd h₂ (inl_ne_inr _ _).symm
        · exact absurd h₁ (inl_ne_inr _ _).symm
      · rcases hz₁ with ⟨_, _, h₁⟩ | ⟨w₁, hw₁, h₁⟩
        · exact absurd h₁ (inl_ne_inr _ _)
        · rcases hz₂ with ⟨_, _, h₂⟩ | ⟨w₂, hw₂, h₂⟩
          · exact absurd h₂ (inl_ne_inr _ _)
          · have h1 : w₁ = z := inr_injective h₁
            have h2 : w₂ = z := inr_injective h₂
            exact Set.disjoint_left.mp hUV (h1 ▸ hw₁.1) (h2 ▸ hw₂.1)
    · by_cases hxy : x = y
      · subst hxy
        refine ⟨basicNbhd x Set.univ, {inr x}, isOpen_basicNbhd isOpen_univ,
          isOpen_singleton_inr x, Or.inl ⟨x, trivial, rfl⟩, rfl, ?_⟩
        rw [Set.disjoint_singleton_right]
        rintro (⟨_, _, h⟩ | ⟨z, hz, h⟩)
        · exact absurd h (inl_ne_inr _ _)
        · exact hz.2 (inr_injective h)
      · refine ⟨basicNbhd x ({y}ᶜ), {inr y}, isOpen_basicNbhd isClosed_singleton.isOpen_compl,
          isOpen_singleton_inr y, Or.inl ⟨x, hxy, rfl⟩, rfl, ?_⟩
        rw [Set.disjoint_singleton_right]
        rintro (⟨_, _, h⟩ | ⟨z, hz, h⟩)
        · exact absurd h (inl_ne_inr _ _)
        · exact hz.1 (inr_injective h)
    · by_cases hxy : y = x
      · subst hxy
        refine ⟨{inr y}, basicNbhd y Set.univ, isOpen_singleton_inr y,
          isOpen_basicNbhd isOpen_univ, rfl, Or.inl ⟨y, trivial, rfl⟩, ?_⟩
        rw [Set.disjoint_singleton_left]
        rintro (⟨_, _, h⟩ | ⟨z, hz, h⟩)
        · exact absurd h (inl_ne_inr _ _)
        · exact hz.2 (inr_injective h)
      · refine ⟨{inr x}, basicNbhd y ({x}ᶜ), isOpen_singleton_inr x,
          isOpen_basicNbhd isClosed_singleton.isOpen_compl, rfl, Or.inl ⟨y, hxy, rfl⟩, ?_⟩
        rw [Set.disjoint_singleton_left]
        rintro (⟨_, _, h⟩ | ⟨z, hz, h⟩)
        · exact absurd h (inl_ne_inr _ _)
        · exact hz.1 (inr_injective h)
    · exact ⟨{inr x}, {inr y}, isOpen_singleton_inr x, isOpen_singleton_inr y,
        rfl, rfl, Set.disjoint_singleton.mpr hne⟩

omit [TopologicalSpace X] in
theorem card_eq [Infinite X] : card (AlexandroffDup X) = card X := by
  have : Infinite (AlexandroffDup X) := infinite
  rw [card_eq_mk, card_eq_mk]
  have e : AlexandroffDup X ≃ X ⊕ X := ⟨toSum, AlexandroffDup.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.lift_id,
    Cardinal.add_eq_max (Cardinal.aleph0_le_mk X), max_self]

theorem cellularity_eq [Infinite X] : cellularity (AlexandroffDup X) = card X := by
  refine le_antisymm ((cellularity_le_card _).trans card_eq.le) ?_
  let φ : X → Set (AlexandroffDup X) := fun x ↦ {inr x}
  have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨x, rfl⟩; exact ⟨isOpen_singleton_inr x, ⟨inr x, rfl⟩⟩
  have hdisj : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
    exact Set.disjoint_singleton.mpr (fun h ↦ hne (congrArg φ (inr_injective h)))
  have hinj : Injective φ := fun _ _ h ↦ inr_injective (singleton_injective h)
  rw [card_eq_mk]
  calc
    #X = #(range φ) := (Cardinal.mk_range_eq φ hinj).symm
    _ ≤ cellularity (AlexandroffDup X) := mk_le_cellularity hopen hdisj

theorem density_eq [Infinite X] : density (AlexandroffDup X) = card X :=
  le_antisymm ((density_le_card _).trans card_eq.le)
    (cellularity_eq.ge.trans (cellularity_le_density _))

theorem continuous_proj : Continuous (proj (X := X)) := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_iff]
  intro x hx
  exact ⟨V, hV, hx, fun y hy ↦ hy, fun y hy _ ↦ hy⟩

theorem lindelofDegree_eq : lindelofDegree (AlexandroffDup X) = lindelofDegree X := by
  refine le_antisymm ?_
    (lindelofDegree_le_of_continuous_surjective continuous_proj (fun x ↦ ⟨inl x, rfl⟩))
  rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree X)]
  intro 𝒰 h𝒰 hcov
  have hmem : ∀ x : X, ∃ u ∈ 𝒰, inl x ∈ u := fun x ↦
    mem_sUnion.mp (hcov.symm ▸ mem_univ (inl x))
  choose u₀ hu₀𝒰 hx₀ using hmem
  have hnbhd : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      (∀ y ∈ V, inl y ∈ u₀ x) ∧ (∀ y ∈ V, y ≠ x → inr y ∈ u₀ x) :=
    fun x ↦ isOpen_iff.mp (h𝒰 (u₀ x) (hu₀𝒰 x)) x (hx₀ x)
  choose V hV hxV hL hR using hnbhd
  have hVcov : ⋃₀ range V = Set.univ := by
    ext x; simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    exact ⟨V x, ⟨x, rfl⟩, hxV x⟩
  have hVopen : ∀ v ∈ range V, IsOpen v := by rintro _ ⟨x, rfl⟩; exact hV x
  obtain ⟨𝒲, h𝒲sub, h𝒲card, h𝒲cov⟩ := exists_subcover_mk_le_lindelofDegree hVopen hVcov
  choose pick hpick using fun w : 𝒲 ↦ h𝒲sub w.property
  let S : Set X := range pick
  have hScard : #S ≤ lindelofDegree X := Cardinal.mk_range_le.trans h𝒲card
  have hrmem : ∀ x : X, ∃ u ∈ 𝒰, inr x ∈ u := fun x ↦
    mem_sUnion.mp (hcov.symm ▸ mem_univ (inr x))
  choose u₁ hu₁𝒰 hx₁ using hrmem
  refine ⟨(u₀ '' S) ∪ (u₁ '' S), ?_, ?_, ?_⟩
  · refine union_subset ?_ ?_
    · rintro _ ⟨x, _, rfl⟩; exact hu₀𝒰 x
    · rintro _ ⟨x, _, rfl⟩; exact hu₁𝒰 x
  · calc
      #((u₀ '' S) ∪ (u₁ '' S) : Set (Set (AlexandroffDup X))) ≤ #(u₀ '' S) + #(u₁ '' S) :=
        Cardinal.mk_union_le _ _
      _ ≤ #S + #S := add_le_add Cardinal.mk_image_le Cardinal.mk_image_le
      _ ≤ lindelofDegree X + lindelofDegree X := add_le_add hScard hScard
      _ = lindelofDegree X :=
        (Cardinal.add_eq_max (aleph0_le_lindelofDegree X)).trans (max_self _)
  · ext ⟨y | y⟩
    · simp only [mem_sUnion, mem_univ, iff_true]
      obtain ⟨w, hw𝒲, hyw⟩ := mem_sUnion.mp (h𝒲cov.symm ▸ mem_univ y)
      have hVw : V (pick ⟨w, hw𝒲⟩) = w := hpick ⟨w, hw𝒲⟩
      exact ⟨u₀ (pick ⟨w, hw𝒲⟩), Or.inl ⟨pick ⟨w, hw𝒲⟩, ⟨⟨w, hw𝒲⟩, rfl⟩, rfl⟩,
        hL _ y (hVw.symm ▸ hyw)⟩
    · simp only [mem_sUnion, mem_univ, iff_true]
      by_cases hyS : y ∈ S
      · exact ⟨u₁ y, Or.inr ⟨y, hyS, rfl⟩, hx₁ y⟩
      · obtain ⟨w, hw𝒲, hyw⟩ := mem_sUnion.mp (h𝒲cov.symm ▸ mem_univ y)
        have hVw : V (pick ⟨w, hw𝒲⟩) = w := hpick ⟨w, hw𝒲⟩
        have hyx : y ≠ pick ⟨w, hw𝒲⟩ := fun h ↦ hyS (h ▸ ⟨⟨w, hw𝒲⟩, rfl⟩)
        exact ⟨u₀ (pick ⟨w, hw𝒲⟩), Or.inl ⟨pick ⟨w, hw𝒲⟩, ⟨⟨w, hw𝒲⟩, rfl⟩, rfl⟩,
          hR _ y (hVw.symm ▸ hyw) hyx⟩

theorem character_eq [T1Space X] : character (AlexandroffDup X) = character X := by
  refine le_antisymm ?_ ?_
  · rw [character_le_iff (aleph0_le_character X)]
    rintro ⟨x | x⟩
    · obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (X := X) x
      refine ⟨basicNbhd x '' B, ?_, ?_, ?_⟩
      · rintro _ ⟨V, hVB, rfl⟩
        exact ⟨isOpen_basicNbhd (hopen V hVB).1, Or.inl ⟨x, (hopen V hVB).2, rfl⟩⟩
      · intro U hU hxU
        obtain ⟨W, hW, hxW, hL, hR⟩ := isOpen_iff.mp hU x hxU
        obtain ⟨V, hVB, hVW⟩ := hbase W hW hxW
        refine ⟨basicNbhd x V, ⟨V, hVB, rfl⟩, ?_⟩
        rintro _ (⟨y, hyV, rfl⟩ | ⟨y, hyV, rfl⟩)
        · exact hL y (hVW hyV)
        · exact hR y (hVW hyV.1) hyV.2
      · exact Cardinal.mk_image_le.trans (hcard.symm ▸ localCharacter_le_character x)
    · refine ⟨{ {inr x} }, ?_, ?_, ?_⟩
      · rintro _ rfl; exact ⟨isOpen_singleton_inr x, rfl⟩
      · intro U _ hxU; exact ⟨{inr x}, rfl, singleton_subset_iff.mpr hxU⟩
      · simp only [mk_fintype, Fintype.card_unique, Nat.cast_one]
        exact Cardinal.one_le_aleph0.trans (aleph0_le_character X)
  · rw [character_le_iff (aleph0_le_character (AlexandroffDup X))]
    intro x
    obtain ⟨B, hopen, hbase, hcard⟩ :=
      exists_nhds_basis_mk_eq_localCharacter (X := AlexandroffDup X) (inl x)
    have hpre_open : ∀ U : Set (AlexandroffDup X), IsOpen U →
        IsOpen ((inl (X := X)) ⁻¹' U) := by
      intro U hU
      rw [isOpen_iff_forall_mem_open]
      intro y hy
      obtain ⟨V, hV, hyV, hL, -⟩ := isOpen_iff.mp hU y hy
      exact ⟨V, fun z hz ↦ hL z hz, hV, hyV⟩
    refine ⟨(fun U ↦ (inl (X := X)) ⁻¹' U) '' B, ?_, ?_, ?_⟩
    · rintro _ ⟨U, hUB, rfl⟩
      exact ⟨hpre_open U (hopen U hUB).1, (hopen U hUB).2⟩
    · intro V hV hxV
      have hWopen : IsOpen ((proj (X := X)) ⁻¹' V) := hV.preimage continuous_proj
      obtain ⟨U, hUB, hUW⟩ := hbase _ hWopen hxV
      exact ⟨inl ⁻¹' U, ⟨U, hUB, rfl⟩, fun y hy ↦ hUW hy⟩
    · exact Cardinal.mk_image_le.trans (hcard.symm ▸ localCharacter_le_character (inl x))

theorem weight_eq [T1Space X] [Infinite X] :
    weight (AlexandroffDup X) = max (card X) (weight X) := by
  refine le_antisymm ?_
    (max_le (cellularity_eq.ge.trans ((cellularity_le_density _).trans (density_le_weight _))) ?_)
  · obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight X
    let B₁ : Set (Set (AlexandroffDup X)) := range fun x : X ↦ {inr x}
    let B₂ : Set (Set (AlexandroffDup X)) := range fun p : X × B ↦ basicNbhd p.1 p.2.val
    rw [weight_le_iff ((aleph0_le_card X).trans (le_max_left _ _))]
    refine ⟨B₁ ∪ B₂, ?_, ?_⟩
    · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · rintro U (⟨x, rfl⟩ | ⟨⟨x, V⟩, rfl⟩)
        · exact isOpen_singleton_inr x
        · exact isOpen_basicNbhd (hB.isOpen V.property)
      · rintro ⟨x | x⟩ U hxU hU
        · obtain ⟨W, hW, hxW, hL, hR⟩ := isOpen_iff.mp hU x hxU
          obtain ⟨V, hVB, hxV, hVW⟩ := hB.exists_subset_of_mem_open hxW hW
          refine ⟨basicNbhd x V, Or.inr ⟨(x, ⟨V, hVB⟩), rfl⟩, Or.inl ⟨x, hxV, rfl⟩, ?_⟩
          rintro _ (⟨y, hyV, rfl⟩ | ⟨y, hyV, rfl⟩)
          · exact hL y (hVW hyV)
          · exact hR y (hVW hyV.1) hyV.2
        · exact ⟨{inr x}, Or.inl ⟨x, rfl⟩, rfl, singleton_subset_iff.mpr hxU⟩
    · have hB₁ : #B₁ ≤ card X := by rw [card_eq_mk]; exact Cardinal.mk_range_le
      have hB₂ : #B₂ ≤ max (card X) (weight X) := by
        calc
          #B₂ ≤ #(X × B) := Cardinal.mk_range_le
          _ = #X * #B := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
          _ ≤ card X * weight X := mul_le_mul' (card_eq_mk (X := X)).ge hBcard
          _ = max (card X) (weight X) :=
            Cardinal.mul_eq_max (aleph0_le_card X) (aleph0_le_weight X)
      calc
        #(B₁ ∪ B₂ : Set (Set (AlexandroffDup X))) ≤ #B₁ + #B₂ := Cardinal.mk_union_le _ _
        _ ≤ max (card X) (weight X) + max (card X) (weight X) :=
          add_le_add (hB₁.trans (le_max_left _ _)) hB₂
        _ = max (card X) (weight X) :=
          (Cardinal.add_eq_max ((aleph0_le_card X).trans (le_max_left _ _))).trans (max_self _)
  · obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight (AlexandroffDup X)
    have hpre_open : ∀ U : Set (AlexandroffDup X), IsOpen U →
        IsOpen ((inl (X := X)) ⁻¹' U) := by
      intro U hU
      rw [isOpen_iff_forall_mem_open]
      intro y hy
      obtain ⟨V, hV, hyV, hL, -⟩ := isOpen_iff.mp hU y hy
      exact ⟨V, fun z hz ↦ hL z hz, hV, hyV⟩
    rw [weight_le_iff (aleph0_le_weight (AlexandroffDup X))]
    refine ⟨(fun U ↦ (inl (X := X)) ⁻¹' U) '' B, ?_, Cardinal.mk_image_le.trans hBcard⟩
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hUB, rfl⟩; exact hpre_open U (hB.isOpen hUB)
    · intro x V hxV hV
      have hWopen : IsOpen ((proj (X := X)) ⁻¹' V) := hV.preimage continuous_proj
      obtain ⟨U, hUB, hxU, hUW⟩ :=
        hB.exists_subset_of_mem_open (show inl x ∈ proj ⁻¹' V from hxV) hWopen
      exact ⟨inl ⁻¹' U, ⟨U, hUB, rfl⟩, hxU, fun y hy ↦ hUW hy⟩

end AlexandroffDup

/-! ### Family 10: General Pixley–Roy hyperspace `PixleyRoy X` -/

/-- For any type `α`, `#(Finset α) ≤ max ℵ₀ #α`. -/
theorem mk_finset_le_max_aleph0 (α : Type u) : #(Finset α) ≤ max (ℵ₀ : Cardinal.{u}) #α := by
  classical
  have hsurj : Surjective (List.toFinset : List α → Finset α) := fun F ↦ ⟨F.toList, by simp⟩
  by_cases hinf : Infinite α
  · calc
      #(Finset α) ≤ #(List α) := Cardinal.mk_le_of_surjective hsurj
      _ = #α := Cardinal.mk_list_eq_mk α
      _ ≤ max ℵ₀ #α := le_max_right _ _
  · have hfin : Finite α := not_infinite_iff_finite.mp hinf
    let : Fintype α := Fintype.ofFinite α
    exact (Cardinal.lt_aleph0_of_finite _).le.trans (le_max_left _ _)

/-- The Pixley–Roy hyperspace of `X`: underlying points are finite subsets of `X`, with basic
open neighborhoods `[F, V] = {G | F ⊆ G ∧ (G : Set X) ⊆ V}` for open `V ⊇ F`. -/
structure PixleyRoy (X : Type u) : Type u where
  /-- The underlying finite subset of `X`. -/
  toFinset : Finset X

namespace PixleyRoy

/-- The singleton point `{x}` in `PixleyRoy X`. -/
def single {X : Type u} (x : X) : PixleyRoy X := ⟨{x}⟩

theorem single_injective {X : Type u} : Injective (single (X := X)) :=
  fun _ _ h ↦ Finset.singleton_injective (congrArg toFinset h)

theorem infinite {X : Type u} [Infinite X] : Infinite (PixleyRoy X) :=
  Infinite.of_injective (single (X := X)) single_injective

variable {X : Type u} [TopologicalSpace X]

/-- The basic Pixley–Roy interval `[F, V]`. -/
def interval (F : Finset X) (V : Set X) : Set (PixleyRoy X) :=
  {G : PixleyRoy X | F ⊆ G.toFinset ∧ (G.toFinset : Set X) ⊆ V}

instance : TopologicalSpace (PixleyRoy X) where
  IsOpen U := ∀ F ∈ U, ∃ V : Set X, IsOpen V ∧ (F.toFinset : Set X) ⊆ V ∧
    interval F.toFinset V ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨Set.univ, isOpen_univ, subset_univ _, subset_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ F hF := by
    obtain ⟨V₁, hV₁, hFV₁, hI₁⟩ := h₁ F hF.1
    obtain ⟨V₂, hV₂, hFV₂, hI₂⟩ := h₂ F hF.2
    refine ⟨V₁ ∩ V₂, hV₁.inter hV₂, subset_inter hFV₁ hFV₂, fun G hG ↦ ?_⟩
    exact ⟨hI₁ ⟨hG.1, hG.2.trans inter_subset_left⟩, hI₂ ⟨hG.1, hG.2.trans inter_subset_right⟩⟩
  isOpen_sUnion S hS F hF := by
    rcases mem_sUnion.mp hF with ⟨U, hUS, hFU⟩
    obtain ⟨V, hV, hFV, hIU⟩ := hS U hUS F hFU
    exact ⟨V, hV, hFV, hIU.trans (subset_sUnion_of_mem hUS)⟩

theorem isOpen_iff {U : Set (PixleyRoy X)} :
    IsOpen U ↔ ∀ F ∈ U, ∃ V : Set X, IsOpen V ∧ (F.toFinset : Set X) ⊆ V ∧
      interval F.toFinset V ⊆ U := Iff.rfl

theorem isOpen_interval (F : Finset X) {V : Set X} (hV : IsOpen V) :
    IsOpen (interval F V) := by
  rw [isOpen_iff]
  intro G hG
  exact ⟨V, hV, hG.2, fun H hH ↦ ⟨hG.1.trans hH.1, hH.2⟩⟩

instance [T1Space X] : T2Space (PixleyRoy X) where
  t2 F G hne := by
    have hdiff : (∃ x ∈ F.toFinset, x ∉ G.toFinset) ∨ (∃ x ∈ G.toFinset, x ∉ F.toFinset) := by
      by_contra hall
      push Not at hall
      apply hne
      cases F; cases G
      congr 1
      ext x
      exact ⟨hall.1 x, hall.2 x⟩
    rcases hdiff with ⟨x, hxF, hxG⟩ | ⟨x, hxG, hxF⟩
    · refine ⟨interval F.toFinset Set.univ, interval G.toFinset ({x}ᶜ),
        isOpen_interval _ isOpen_univ, isOpen_interval _ isClosed_singleton.isOpen_compl,
        ⟨Subset.rfl, subset_univ _⟩, ⟨Subset.rfl, fun y hy hyx ↦ hxG (hyx ▸ hy)⟩, ?_⟩
      rw [Set.disjoint_left]
      intro H hHF hHG
      exact hHG.2 (hHF.1 hxF) rfl
    · refine ⟨interval F.toFinset ({x}ᶜ), interval G.toFinset Set.univ,
        isOpen_interval _ isClosed_singleton.isOpen_compl, isOpen_interval _ isOpen_univ,
        ⟨Subset.rfl, fun y hy hyx ↦ hxF (hyx ▸ hy)⟩, ⟨Subset.rfl, subset_univ _⟩, ?_⟩
      rw [Set.disjoint_left]
      intro H hHF hHG
      exact hHF.2 (hHG.1 hxG) rfl

omit [TopologicalSpace X] in
theorem card_eq [Infinite X] : card (PixleyRoy X) = card X := by
  have : Infinite (PixleyRoy X) := infinite
  rw [card_eq_mk, card_eq_mk]
  have e : PixleyRoy X ≃ Finset X := ⟨toFinset, PixleyRoy.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e]
  exact le_antisymm
    ((mk_finset_le_max_aleph0 X).trans (max_le (Cardinal.aleph0_le_mk X) le_rfl))
    (Cardinal.mk_le_of_injective (f := (fun x : X ↦ ({x} : Finset X))) Finset.singleton_injective)

theorem character_le : character (PixleyRoy X) ≤ weight X := by
  classical
  obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight X
  rw [character_le_iff (aleph0_le_weight X)]
  intro F
  let idx : Set (Finset B) := {S : Finset B | (F.toFinset : Set X) ⊆ ⋃ b ∈ S, b.val}
  let φ : idx → Set (PixleyRoy X) := fun S ↦ interval F.toFinset (⋃ b ∈ S.val, b.val)
  refine ⟨range φ, ?_, ?_, ?_⟩
  · rintro _ ⟨S, rfl⟩
    exact ⟨isOpen_interval F.toFinset (isOpen_biUnion fun b _ ↦ hB.isOpen b.property),
      ⟨Subset.rfl, S.property⟩⟩
  · intro U hU hFU
    obtain ⟨V, hV, hFV, hIV⟩ := isOpen_iff.mp hU F hFU
    have hcov : ∀ x : F.toFinset, ∃ b : B, x.val ∈ b.val ∧ b.val ⊆ V := fun x ↦ by
      obtain ⟨b, hbB, hxb, hbV⟩ := hB.exists_subset_of_mem_open (hFV x.property) hV
      exact ⟨⟨b, hbB⟩, hxb, hbV⟩
    choose b hxb hbV using hcov
    let S : Finset B := F.toFinset.attach.image b
    have hFS : (F.toFinset : Set X) ⊆ ⋃ c ∈ S, c.val := by
      intro x hx
      exact mem_iUnion₂.mpr ⟨b ⟨x, hx⟩, Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩,
        hxb ⟨x, hx⟩⟩
    have hSV : (⋃ c ∈ S, c.val) ⊆ V := by
      refine iUnion₂_subset fun c hc ↦ ?_
      rcases Finset.mem_image.mp hc with ⟨x, _, rfl⟩
      exact hbV x
    refine ⟨φ ⟨S, hFS⟩, ⟨⟨S, hFS⟩, rfl⟩, ?_⟩
    exact fun G hG ↦ hIV ⟨hG.1, hG.2.trans hSV⟩
  · calc
      #(range φ) ≤ #idx := Cardinal.mk_range_le
      _ ≤ #(Finset B) := Cardinal.mk_set_le _
      _ ≤ max ℵ₀ #B := mk_finset_le_max_aleph0 B
      _ ≤ weight X := max_le (aleph0_le_weight X) hBcard

theorem cellularity_le : cellularity (PixleyRoy X) ≤ weight X := by
  classical
  obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight X
  rw [cellularity_le_iff (aleph0_le_weight X)]
  intro 𝒰 hopen hdisj
  have hwit : ∀ U : 𝒰, ∃ (F : Finset X) (S : Finset B),
      (F : Set X) ⊆ (⋃ b ∈ S, b.val) ∧ interval F (⋃ b ∈ S, b.val) ⊆ U.val := by
    intro U
    obtain ⟨F, hFU⟩ := (hopen U.val U.property).2
    obtain ⟨V, hV, hFV, hIV⟩ := isOpen_iff.mp (hopen U.val U.property).1 F hFU
    have hcov : ∀ x : F.toFinset, ∃ b : B, x.val ∈ b.val ∧ b.val ⊆ V := fun x ↦ by
      obtain ⟨b, hbB, hxb, hbV⟩ := hB.exists_subset_of_mem_open (hFV x.property) hV
      exact ⟨⟨b, hbB⟩, hxb, hbV⟩
    choose b hxb hbV using hcov
    let S : Finset B := F.toFinset.attach.image b
    have hFS : (F.toFinset : Set X) ⊆ ⋃ c ∈ S, c.val := by
      intro x hx
      exact mem_iUnion₂.mpr ⟨b ⟨x, hx⟩, Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩,
        hxb ⟨x, hx⟩⟩
    have hSV : (⋃ c ∈ S, c.val) ⊆ V := by
      refine iUnion₂_subset fun c hc ↦ ?_
      rcases Finset.mem_image.mp hc with ⟨x, _, rfl⟩
      exact hbV x
    exact ⟨F.toFinset, S, hFS, fun G hG ↦ hIV ⟨hG.1, hG.2.trans hSV⟩⟩
  choose F S hFS hIS using hwit
  have hinj : Injective S := by
    intro U₁ U₂ hEq
    by_contra hne
    have hdisj12 : Disjoint U₁.val U₂.val :=
      hdisj U₁.property U₂.property (fun h ↦ hne (Subtype.ext h))
    let H : PixleyRoy X := ⟨F U₁ ∪ F U₂⟩
    have hH1 : H ∈ interval (F U₁) (⋃ b ∈ S U₁, b.val) := by
      refine ⟨Finset.subset_union_left, ?_⟩
      change ((F U₁ ∪ F U₂ : Finset X) : Set X) ⊆ _
      rw [Finset.coe_union]
      exact union_subset (hFS U₁) (hEq ▸ hFS U₂)
    have hH2 : H ∈ interval (F U₂) (⋃ b ∈ S U₂, b.val) := by
      refine ⟨Finset.subset_union_right, ?_⟩
      change ((F U₁ ∪ F U₂ : Finset X) : Set X) ⊆ _
      rw [Finset.coe_union]
      exact union_subset (hEq ▸ hFS U₁) (hFS U₂)
    exact Set.disjoint_left.mp hdisj12 (hIS U₁ hH1) (hIS U₂ hH2)
  calc
    #𝒰 ≤ #(Finset B) := Cardinal.mk_le_of_injective hinj
    _ ≤ max ℵ₀ #B := mk_finset_le_max_aleph0 B
    _ ≤ weight X := max_le (aleph0_le_weight X) hBcard

theorem density_eq [Infinite X] : density (PixleyRoy X) = card X := by
  refine le_antisymm ((density_le_card _).trans card_eq.le) ?_
  obtain ⟨D, hDdense, hDcard⟩ := exists_dense_mk_le_density (PixleyRoy X)
  have hcov : (Set.univ : Set X) ⊆ ⋃ G : D, (G.val.toFinset : Set X) := by
    intro x _
    have hne : (D ∩ interval {x} Set.univ).Nonempty := by
      have h := dense_iff_inter_open.mp hDdense (interval {x} Set.univ)
        (isOpen_interval {x} isOpen_univ) ⟨single x, Subset.rfl, subset_univ _⟩
      simpa only [Set.inter_comm] using h
    obtain ⟨G, hGD, hGI⟩ := hne
    exact mem_iUnion.mpr ⟨⟨G, hGD⟩, hGI.1 (Finset.mem_singleton_self x)⟩
  have hfin : ∀ G : D, #(G.val.toFinset : Set X) ≤ (ℵ₀ : Cardinal.{u}) :=
    fun G ↦ (Cardinal.lt_aleph0_of_finite _).le
  have hle : #X ≤ #D * (ℵ₀ : Cardinal.{u}) := by
    calc
      #X = #(Set.univ : Set X) := Cardinal.mk_univ.symm
      _ ≤ #(⋃ G : D, (G.val.toFinset : Set X)) := Cardinal.mk_le_mk_of_subset hcov
      _ ≤ #D * (ℵ₀ : Cardinal.{u}) := by
        let g : (Σ G : D, (G.val.toFinset : Set X)) → (⋃ G : D, (G.val.toFinset : Set X)) :=
          fun q ↦ ⟨q.2.val, mem_iUnion.mpr ⟨q.1, q.2.property⟩⟩
        have hsurj : Surjective g := by
          rintro ⟨x, hx⟩
          rcases mem_iUnion.mp hx with ⟨G, hG⟩
          exact ⟨⟨G, ⟨x, hG⟩⟩, rfl⟩
        calc
          #(⋃ G : D, (G.val.toFinset : Set X)) ≤ _ := Cardinal.mk_le_of_surjective hsurj
          _ = Cardinal.sum (fun G : D ↦ #(G.val.toFinset : Set X)) := Cardinal.mk_sigma _
          _ ≤ Cardinal.sum (fun _ : D ↦ (ℵ₀ : Cardinal.{u})) := Cardinal.sum_le_sum _ _ hfin
          _ = #D * (ℵ₀ : Cardinal.{u}) := by
            rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
  rw [card_eq_mk]
  calc
    #X ≤ #D * (ℵ₀ : Cardinal.{u}) := hle
    _ ≤ density (PixleyRoy X) * (ℵ₀ : Cardinal.{u}) := mul_le_mul' hDcard le_rfl
    _ = density (PixleyRoy X) :=
      (Cardinal.mul_eq_max (aleph0_le_density _) le_rfl).trans (max_eq_left (aleph0_le_density _))

theorem lindelofDegree_eq [Infinite X] : lindelofDegree (PixleyRoy X) = card X := by
  refine le_antisymm ((lindelofDegree_le_card _).trans card_eq.le) ?_
  let E : Set (PixleyRoy X) := range (single (X := X))
  have hEclosed : IsClosed E := by
    rw [← isOpen_compl_iff, isOpen_iff]
    intro G hG
    by_cases hGempty : G.toFinset = ∅
    · refine ⟨∅, isOpen_empty, by simp [hGempty], fun H hH hHE ↦ ?_⟩
      rcases hHE with ⟨x, hx⟩
      have hxH : x ∈ (H.toFinset : Set X) := by
        rw [← hx]; exact Finset.mem_singleton_self x
      exact hH.2 hxH
    · refine ⟨Set.univ, isOpen_univ, subset_univ _, fun H hH hHE ↦ ?_⟩
      rcases hHE with ⟨x, hx⟩
      have hGsub : G.toFinset ⊆ {x} := by rw [← hx] at hH; exact hH.1
      rcases Finset.subset_singleton_iff.mp hGsub with h0 | h1
      · exact hGempty h0
      · exact hG ⟨x, by cases G; simp only [single]; exact congrArg PixleyRoy.mk h1.symm⟩
  have hEdisc : DiscreteTopology E := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, x, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨interval {x} Set.univ, isOpen_interval {x} isOpen_univ, ?_⟩
    ext ⟨_, y, rfl⟩
    simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, interval, mem_ofPred_eq, single,
      Finset.singleton_subset_iff, Finset.mem_singleton, subset_univ, and_true]
    constructor
    · rintro rfl; rfl
    · intro h; exact (Finset.singleton_injective (congrArg toFinset h)).symm
  have hbdd : BddAbove {μ : Cardinal.{u} | ∃ F : Set (PixleyRoy X),
      IsClosed F ∧ DiscreteTopology F ∧ #F = μ} :=
    ⟨#(PixleyRoy X), by rintro _ ⟨F, -, -, rfl⟩; exact Cardinal.mk_set_le F⟩
  rw [card_eq_mk]
  calc
    #X = #E := (Cardinal.mk_range_eq _ single_injective).symm
    _ ≤ extent (PixleyRoy X) := (le_csSup hbdd ⟨E, hEclosed, hEdisc, rfl⟩).trans (le_max_right _ _)
    _ ≤ lindelofDegree (PixleyRoy X) := extent_le_lindelofDegree _

theorem weight_eq_of_weight_le_card [Infinite X] (h : weight X ≤ card X) :
    weight (PixleyRoy X) = card X :=
  le_antisymm
    ((weight_le_max_card_character _).trans (max_le card_eq.le (character_le.trans h)))
    (density_eq.ge.trans (density_le_weight _))

end PixleyRoy

/-! ### Family 11: Subspaces of the Sorgenfrey line `SorgenfreySub κ` (in `Type 0`) -/

section SorgenfreyAndNiemytzki

open scoped SorgenfreyLine

/-- Chosen subset of `SorgenfreyLine` of cardinality `κ` for `κ ≤ 𝔠`. -/
noncomputable def sorgenfreySubset (κ : Cardinal.{0}) (hκ : κ ≤ Cardinal.continuum) :
    Set ℝₗ :=
  (Cardinal.le_mk_iff_exists_set.mp
    (show κ ≤ #ℝₗ by simpa only [SorgenfreyLine, mk_real] using hκ)).choose

theorem mk_sorgenfreySubset {κ : Cardinal.{0}} (hκ : κ ≤ Cardinal.continuum) :
    #(sorgenfreySubset κ hκ) = κ :=
  (Cardinal.le_mk_iff_exists_set.mp
    (show κ ≤ #ℝₗ by simpa only [SorgenfreyLine, mk_real] using hκ)).choose_spec

/-- Carrier of `SorgenfreySub κ`: `ℚ` together with a `κ`-sized subset of `ℝₗ`. -/
noncomputable def sorgenfreySubCarrier (κ : Cardinal.{0}) (hκ : κ ≤ Cardinal.continuum) :
    Set ℝₗ :=
  range ((↑) : ℚ → ℝₗ) ∪ sorgenfreySubset κ hκ

/-- A subspace of the Sorgenfrey line of cardinality `κ` (`ℵ₀ ≤ κ ≤ 𝔠`), with exact Classic Six
vector `(ℵ₀, ℵ₀, κ, ℵ₀, ℵ₀, κ)`. -/
abbrev SorgenfreySub (κ : Cardinal.{0}) (hκ : κ ≤ Cardinal.continuum) : Type :=
  sorgenfreySubCarrier κ hκ

namespace SorgenfreySub

theorem infinite {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    Infinite (SorgenfreySub κ hκ₂) := by
  refine Infinite.of_injective
    (fun q : ℚ ↦ (⟨(q : ℝₗ), Or.inl ⟨q, rfl⟩⟩ : SorgenfreySub κ hκ₂)) ?_
  intro a b h
  exact Rat.cast_injective (congrArg Subtype.val h)

theorem card_eq {κ : Cardinal.{0}} (hκ₁ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκ₂ : κ ≤ Cardinal.continuum) : card (SorgenfreySub κ hκ₂) = κ := by
  have : Infinite (SorgenfreySub κ hκ₂) := infinite hκ₂
  rw [card_eq_mk]
  refine le_antisymm ?_ ?_
  · calc
      #(sorgenfreySubCarrier κ hκ₂) ≤ #(range ((↑) : ℚ → ℝₗ)) + #(sorgenfreySubset κ hκ₂) :=
        Cardinal.mk_union_le _ _
      _ ≤ #ℚ + κ := add_le_add Cardinal.mk_range_le (mk_sorgenfreySubset hκ₂).le
      _ ≤ ℵ₀ + κ := add_le_add (Cardinal.mk_le_aleph0 (α := ℚ)) le_rfl
      _ = κ := (Cardinal.add_eq_max le_rfl).trans (max_eq_right hκ₁)
  · calc
      κ = #(sorgenfreySubset κ hκ₂) := (mk_sorgenfreySubset hκ₂).symm
      _ ≤ #(sorgenfreySubCarrier κ hκ₂) := Cardinal.mk_le_mk_of_subset subset_union_right

theorem density_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    density (SorgenfreySub κ hκ₂) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_density _)
  rw [density_le_iff le_rfl]
  let D : Set (SorgenfreySub κ hκ₂) :=
    range fun q : ℚ ↦ (⟨(q : ℝₗ), Or.inl ⟨q, rfl⟩⟩ : SorgenfreySub κ hκ₂)
  refine ⟨D, ?_, Cardinal.mk_range_le.trans (Cardinal.mk_le_aleph0 (α := ℚ))⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hxU⟩
  rcases isOpen_induced_iff.mp hU with ⟨V, hV, rfl⟩
  obtain ⟨y, hxy, hyV⟩ := SorgenfreyLine.isOpen_iff.mp hV x.val hxU
  obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hxy
  exact ⟨⟨(q : ℝₗ), Or.inl ⟨q, rfl⟩⟩, hyV ⟨hxq.le, hqy⟩, ⟨q, rfl⟩⟩

theorem cellularity_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    cellularity (SorgenfreySub κ hκ₂) = (ℵ₀ : Cardinal.{0}) :=
  le_antisymm ((cellularity_le_density _).trans (density_eq hκ₂).le) (aleph0_le_cellularity _)

theorem character_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    character (SorgenfreySub κ hκ₂) = (ℵ₀ : Cardinal.{0}) :=
  character_eq_aleph0_iff.mpr inferInstance

theorem lindelofDegree_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    lindelofDegree (SorgenfreySub κ hκ₂) = (ℵ₀ : Cardinal.{0}) := by
  have hL : IsLindelof (sorgenfreySubCarrier κ hκ₂) :=
    SorgenfreyLine.instHereditarilyLindelofSpace.isHereditarilyLindelof_univ _ (subset_univ _)
  have : LindelofSpace (SorgenfreySub κ hκ₂) := isLindelof_iff_lindelofSpace.mp hL
  exact lindelofDegree_eq_aleph0_iff.mpr this

theorem weight_eq {κ : Cardinal.{0}} (hκ₁ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκ₂ : κ ≤ Cardinal.continuum) : weight (SorgenfreySub κ hκ₂) = κ := by
  refine le_antisymm ?_ ?_
  · calc
      weight (SorgenfreySub κ hκ₂) ≤ max (card (SorgenfreySub κ hκ₂))
          (character (SorgenfreySub κ hκ₂)) := weight_le_max_card_character _
      _ = max κ ℵ₀ := by rw [card_eq hκ₁ hκ₂, character_eq hκ₂]
      _ = κ := max_eq_left hκ₁
  · obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight (SorgenfreySub κ hκ₂)
    have hchoose : ∀ x : SorgenfreySub κ hκ₂, ∃ b : B,
        x ∈ b.val ∧ b.val ⊆ Subtype.val ⁻¹' Ico x.val (x.val + 1) := by
      intro x
      have hopen : IsOpen (Subtype.val ⁻¹' Ico x.val (x.val + 1) : Set (SorgenfreySub κ hκ₂)) :=
        (SorgenfreyLine.isClopen_Ico x.val (x.val + 1)).isOpen.preimage continuous_subtypeVal
      have hxmem : x ∈ Subtype.val ⁻¹' Ico x.val (x.val + 1) :=
        ⟨le_rfl, lt_add_one x.val⟩
      obtain ⟨b, hbB, hxb, hbsub⟩ := hB.exists_subset_of_mem_open hxmem hopen
      exact ⟨⟨b, hbB⟩, hxb, hbsub⟩
    choose f hxf hfsub using hchoose
    have hinj : Injective f := by
      intro x y hEq
      have hx_in_y : x ∈ (f y).val := hEq ▸ hxf x
      have hy_in_x : y ∈ (f x).val := hEq.symm ▸ hxf y
      have hle1 : y.val ≤ x.val := (hfsub y hx_in_y).1
      have hle2 : x.val ≤ y.val := (hfsub x hy_in_x).1
      exact Subtype.ext (le_antisymm hle2 hle1)
    have : Infinite (SorgenfreySub κ hκ₂) := infinite hκ₂
    calc
      κ = #(SorgenfreySub κ hκ₂) := by rw [← card_eq_mk, card_eq hκ₁ hκ₂]
      _ ≤ #B := Cardinal.mk_le_of_injective hinj
      _ ≤ weight (SorgenfreySub κ hκ₂) := hBcard

end SorgenfreySub

/-! ### Family 12: Subspaces of the Niemytzki plane `NiemytzkiSub κ` (in `Type 0`) -/

/-- Chosen subset of `ℝ` of cardinality `κ` for `κ ≤ 𝔠`. -/
noncomputable def realSubset (κ : Cardinal.{0}) (hκ : κ ≤ Cardinal.continuum) : Set ℝ :=
  (Cardinal.le_mk_iff_exists_set.mp
    (show κ ≤ #ℝ by simpa only [mk_real] using hκ)).choose

theorem mk_realSubset {κ : Cardinal.{0}} (hκ : κ ≤ Cardinal.continuum) :
    #(realSubset κ hκ) = κ :=
  (Cardinal.le_mk_iff_exists_set.mp
    (show κ ≤ #ℝ by simpa only [mk_real] using hκ)).choose_spec

/-- The countable dense set of rational points in the open upper half-plane of `Niemytzki`. -/
noncomputable def niemytzkiRatUpper : Set Niemytzki :=
  range fun q : ℚ × {r : ℚ // (0 : ℚ) < r} ↦ Niemytzki.ofPlane ((q.1 : ℝ), (q.2.val : ℝ))

theorem dense_niemytzkiRatUpper : Dense niemytzkiRatUpper := by
  rw [dense_iff_inter_open]
  intro U hU ⟨p, hpU⟩
  by_cases hp : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt hp⟩
    obtain ⟨r, hr, hsub⟩ := (Niemytzki.hasBasis_nhds_axisPt x).mem_iff.mp (hU.mem_nhds hpU)
    have hDopen : IsOpen (Niemytzki.planeDisc x r) := Niemytzki.isOpen_planeDisc x r
    have hDmem : (x, r) ∈ Niemytzki.planeDisc x r := by
      simp only [Niemytzki.planeDisc, mem_ofPred_eq, sub_self, ne_eq, OfNat.ofNat_ne_zero,
        not_false_eq_true, zero_pow, zero_add]
      nlinarith
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hDopen (x, r) hDmem
    have hδ : 0 < min ε (r / 2) := lt_min hε (half_pos hr)
    obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (show x - ε / 2 < x + ε / 2 by linarith)
    obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (show r - min ε (r / 2) / 2 < r by linarith)
    have hbreal : (0 : ℝ) < (b : ℝ) := by linarith [min_le_right ε (r / 2)]
    have hbpos : (0 : ℚ) < b := by exact_mod_cast hbreal
    have hdist : dist ((a : ℝ), (b : ℝ)) (x, r) < ε := by
      rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      refine max_lt (abs_lt.mpr ⟨by linarith, by linarith⟩) ?_
      have h1 : r - (b : ℝ) < ε := by linarith [min_le_left ε (r / 2)]
      exact abs_lt.mpr ⟨by linarith, by linarith⟩
    have hqdisc : Niemytzki.ofPlane ((a : ℝ), (b : ℝ)) ∈ Niemytzki.disc x r := by
      rw [Niemytzki.ofPlane_mem_disc_iff (show (0 : ℝ) ≤ ((a : ℝ), (b : ℝ)).2 from hbreal.le)]
      exact hball hdist
    exact ⟨Niemytzki.ofPlane ((a : ℝ), (b : ℝ)), hsub (Or.inr hqdisc), ⟨(a, ⟨b, hbpos⟩), rfl⟩⟩
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm hp)
    have hmem : U ∈ Filter.comap Niemytzki.toPlane (𝓝 p.toPlane) := by
      rw [← Niemytzki.nhds_of_pos hpos]; exact hU.mem_nhds hpU
    obtain ⟨V, hV, hVU⟩ := Filter.mem_comap.mp hmem
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hV
    have hδ : 0 < min ε (p.toPlane.2 / 2) := lt_min hε (half_pos hpos)
    obtain ⟨a, ha1, ha2⟩ :=
      exists_rat_btwn (show p.toPlane.1 - ε / 2 < p.toPlane.1 + ε / 2 by linarith)
    obtain ⟨b, hb1, hb2⟩ :=
      exists_rat_btwn (show p.toPlane.2 - min ε (p.toPlane.2 / 2) / 2 < p.toPlane.2 by linarith)
    have hbreal : (0 : ℝ) < (b : ℝ) := by linarith [min_le_right ε (p.toPlane.2 / 2)]
    have hbpos : (0 : ℚ) < b := by exact_mod_cast hbreal
    have hdist : dist ((a : ℝ), (b : ℝ)) p.toPlane < ε := by
      rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      refine max_lt (abs_lt.mpr ⟨by linarith, by linarith⟩) ?_
      have h1 : p.toPlane.2 - (b : ℝ) < ε := by linarith [min_le_left ε (p.toPlane.2 / 2)]
      exact abs_lt.mpr ⟨by linarith, by linarith⟩
    refine ⟨Niemytzki.ofPlane ((a : ℝ), (b : ℝ)), ?_, ⟨(a, ⟨b, hbpos⟩), rfl⟩⟩
    apply hVU
    change (Niemytzki.ofPlane ((a : ℝ), (b : ℝ))).toPlane ∈ V
    rw [Niemytzki.toPlane_ofPlane (show (0 : ℝ) ≤ ((a : ℝ), (b : ℝ)).2 from hbreal.le)]
    exact hball hdist

/-- Carrier of `NiemytzkiSub κ`: rational upper-half-plane points plus `κ` points on the axis. -/
noncomputable def niemytzkiSubCarrier (κ : Cardinal.{0}) (hκ : κ ≤ Cardinal.continuum) :
    Set Niemytzki :=
  niemytzkiRatUpper ∪ (Niemytzki.axisPt '' realSubset κ hκ)

/-- A subspace of the Niemytzki plane of cardinality `κ` (`ℵ₀ ≤ κ ≤ 𝔠`), with exact Classic Six
vector `(ℵ₀, ℵ₀, κ, κ, ℵ₀, κ)`. -/
abbrev NiemytzkiSub (κ : Cardinal.{0}) (hκ : κ ≤ Cardinal.continuum) : Type :=
  niemytzkiSubCarrier κ hκ

namespace NiemytzkiSub

theorem infinite {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    Infinite (NiemytzkiSub κ hκ₂) := by
  refine Infinite.of_injective
    (fun n : ℕ ↦ (⟨Niemytzki.ofPlane ((n : ℝ), 1),
      Or.inl ⟨((n : ℚ), ⟨1, zero_lt_one⟩), by simp⟩⟩ : NiemytzkiSub κ hκ₂)) ?_
  intro a b h
  have h1 := congrArg (fun p : NiemytzkiSub κ hκ₂ ↦ p.val.toPlane.1) h
  have h2 : (Niemytzki.ofPlane ((a : ℝ), 1)).toPlane = ((a : ℝ), 1) :=
    Niemytzki.toPlane_ofPlane (show (0 : ℝ) ≤ ((a : ℝ), (1 : ℝ)).2 from zero_le_one)
  have h3 : (Niemytzki.ofPlane ((b : ℝ), 1)).toPlane = ((b : ℝ), 1) :=
    Niemytzki.toPlane_ofPlane (show (0 : ℝ) ≤ ((b : ℝ), (1 : ℝ)).2 from zero_le_one)
  simp only [h2, h3] at h1
  exact Nat.cast_injective h1

theorem mk_niemytzkiRatUpper_le : #niemytzkiRatUpper ≤ (ℵ₀ : Cardinal.{0}) := by
  have hQ : #ℚ ≤ (ℵ₀ : Cardinal.{0}) := Cardinal.mk_le_aleph0
  calc
    #niemytzkiRatUpper ≤ #(ℚ × {r : ℚ // (0 : ℚ) < r}) := Cardinal.mk_range_le
    _ = #ℚ * #{r : ℚ // (0 : ℚ) < r} := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    _ ≤ #ℚ * #ℚ := mul_le_mul' le_rfl (Cardinal.mk_subtype_le _)
    _ ≤ ℵ₀ * ℵ₀ := mul_le_mul' hQ hQ
    _ = ℵ₀ := Cardinal.mul_aleph0_eq le_rfl

theorem card_eq {κ : Cardinal.{0}} (hκ₁ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκ₂ : κ ≤ Cardinal.continuum) : card (NiemytzkiSub κ hκ₂) = κ := by
  have : Infinite (NiemytzkiSub κ hκ₂) := infinite hκ₂
  rw [card_eq_mk]
  have haxinj : Injective Niemytzki.axisPt := fun a b h ↦ by
    simpa only [Niemytzki.toPlane_axisPt] using congrArg (fun p ↦ p.toPlane.1) h
  refine le_antisymm ?_ ?_
  · calc
      #(niemytzkiSubCarrier κ hκ₂)
          ≤ #niemytzkiRatUpper + #(Niemytzki.axisPt '' realSubset κ hκ₂) :=
        Cardinal.mk_union_le _ _
      _ ≤ ℵ₀ + #(realSubset κ hκ₂) := add_le_add mk_niemytzkiRatUpper_le Cardinal.mk_image_le
      _ = ℵ₀ + κ := by rw [mk_realSubset hκ₂]
      _ = κ := (Cardinal.add_eq_max le_rfl).trans (max_eq_right hκ₁)
  · calc
      κ = #(realSubset κ hκ₂) := (mk_realSubset hκ₂).symm
      _ = #(Niemytzki.axisPt '' realSubset κ hκ₂) := (Cardinal.mk_image_eq haxinj).symm
      _ ≤ #(niemytzkiSubCarrier κ hκ₂) := Cardinal.mk_le_mk_of_subset subset_union_right

theorem density_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    density (NiemytzkiSub κ hκ₂) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_density _)
  rw [density_le_iff le_rfl]
  let D : Set (NiemytzkiSub κ hκ₂) := Subtype.val ⁻¹' niemytzkiRatUpper
  have hDcard : #D ≤ (ℵ₀ : Cardinal.{0}) := by
    have hinj : Injective (fun d : D ↦ (⟨d.val.val, d.property⟩ : niemytzkiRatUpper)) := by
      rintro ⟨⟨a, _⟩, _⟩ ⟨⟨b, _⟩, _⟩ h
      have hEq : a = b := congrArg Subtype.val h
      subst hEq; rfl
    exact (Cardinal.mk_le_of_injective hinj).trans mk_niemytzkiRatUpper_le
  refine ⟨D, ?_, hDcard⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hxU⟩
  rcases isOpen_induced_iff.mp hU with ⟨V, hV, rfl⟩
  obtain ⟨y, hyV, hyQ⟩ := dense_iff_inter_open.mp dense_niemytzkiRatUpper V hV ⟨x.val, hxU⟩
  exact ⟨⟨y, Or.inl hyQ⟩, hyV, hyQ⟩

theorem cellularity_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    cellularity (NiemytzkiSub κ hκ₂) = (ℵ₀ : Cardinal.{0}) :=
  le_antisymm ((cellularity_le_density _).trans (density_eq hκ₂).le) (aleph0_le_cellularity _)

theorem character_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    character (NiemytzkiSub κ hκ₂) = (ℵ₀ : Cardinal.{0}) :=
  character_eq_aleph0_iff.mpr inferInstance

theorem lindelofDegree_eq {κ : Cardinal.{0}} (hκ₁ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκ₂ : κ ≤ Cardinal.continuum) : lindelofDegree (NiemytzkiSub κ hκ₂) = κ := by
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ₁ hκ₂).le) ?_
  let E : Set (NiemytzkiSub κ hκ₂) := Subtype.val ⁻¹' Niemytzki.axis
  have hEclosed : IsClosed E := Niemytzki.isClosed_axis.preimage continuous_subtypeVal
  have hEdisc : DiscreteTopology E := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, hpax⟩
    obtain ⟨x, hx⟩ : ∃ x, p.val = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt hpax⟩
    rw [isOpen_induced_iff]
    refine ⟨Subtype.val ⁻¹' insert (Niemytzki.axisPt x) (Niemytzki.disc x 1),
      (Niemytzki.isOpen_insert_disc x one_pos).preimage continuous_subtypeVal, ?_⟩
    ext ⟨q, hqax⟩
    simp only [mem_preimage, mem_insert_iff, mem_singleton_iff, Subtype.mk.injEq]
    constructor
    · rintro (hqx | hqdisc)
      · exact Subtype.ext (hqx.trans hx.symm)
      · exact absurd hqdisc (Niemytzki.notMem_disc_of_mem_axis hqax)
    · rintro rfl; exact Or.inl hx
  have haxinj : Injective (fun x : realSubset κ hκ₂ ↦
      (⟨⟨Niemytzki.axisPt x.val, Or.inr ⟨x.val, x.property, rfl⟩⟩,
        by change (Niemytzki.axisPt x.val).toPlane.2 = 0; rw [Niemytzki.toPlane_axisPt]⟩ : E)) := by
    intro a b h
    have h1 := congrArg (fun e : E ↦ e.val.val.toPlane.1) h
    simpa only using Subtype.ext h1
  have hbdd : BddAbove {μ : Cardinal.{0} | ∃ F : Set (NiemytzkiSub κ hκ₂),
      IsClosed F ∧ DiscreteTopology F ∧ #F = μ} :=
    ⟨#(NiemytzkiSub κ hκ₂), by rintro _ ⟨F, -, -, rfl⟩; exact Cardinal.mk_set_le F⟩
  calc
    κ = #(realSubset κ hκ₂) := (mk_realSubset hκ₂).symm
    _ ≤ #E := Cardinal.mk_le_of_injective haxinj
    _ ≤ extent (NiemytzkiSub κ hκ₂) :=
      (le_csSup hbdd ⟨E, hEclosed, hEdisc, rfl⟩).trans (le_max_right _ _)
    _ ≤ lindelofDegree (NiemytzkiSub κ hκ₂) := extent_le_lindelofDegree _

theorem weight_eq {κ : Cardinal.{0}} (hκ₁ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκ₂ : κ ≤ Cardinal.continuum) : weight (NiemytzkiSub κ hκ₂) = κ := by
  refine le_antisymm ?_ ((lindelofDegree_eq hκ₁ hκ₂).ge.trans (lindelofDegree_le_weight _))
  calc
    weight (NiemytzkiSub κ hκ₂) ≤ max (card (NiemytzkiSub κ hκ₂))
        (character (NiemytzkiSub κ hκ₂)) := weight_le_max_card_character _
    _ = max κ ℵ₀ := by rw [card_eq hκ₁ hκ₂, character_eq hκ₂]
    _ = κ := max_eq_left hκ₁

end NiemytzkiSub

/-! ### Family 13: Non-regular separable high-character `T₂` space `SeparableFilterSpace` -/

/-- A fixed bijection `IndepCarrier ℝ ≃ ℝ`, used to transfer the independent cofinite filter
to the `x`-axis of the Niemytzki plane. -/
noncomputable def indepRealEquiv : IndepCarrier ℝ ≃ ℝ :=
  Classical.choice (Cardinal.eq.mp (by rw [mk_indepCarrier]))

/-- `SeparableFilterSpace` is `Option Niemytzki` wrapped in a structure, where `ofNiemytzki ⁻¹' U`
must be open in `Niemytzki` and, when `pt ∈ U`, the set of axis points in `U` (pulled back along
`indepRealEquiv`) must belong to the independent cofinite filter on `IndepCarrier ℝ`.
It is an infinite Hausdorff space with exact Classic Six vector `(ℵ₀, ℵ₀, 2 ^ 𝔠, 𝔠, 2 ^ 𝔠, 𝔠)`. -/
structure SeparableFilterSpace : Type where
  /-- The underlying point in `Option Niemytzki`. -/
  toOption : Option Niemytzki

namespace SeparableFilterSpace

/-- The extra non-regular limit point of `SeparableFilterSpace`. -/
def pt : SeparableFilterSpace := ⟨none⟩

/-- Embedding of `Niemytzki` into `SeparableFilterSpace`. -/
def ofN (p : Niemytzki) : SeparableFilterSpace := ⟨some p⟩

theorem ofN_injective : Injective ofN := fun _ _ h ↦
  Option.some_injective _ (congrArg toOption h)

theorem pt_ne_ofN (p : Niemytzki) : pt ≠ ofN p := by
  intro h; cases congrArg toOption h

/-- Helper embedding `IndepCarrier ℝ → SeparableFilterSpace` onto the `x`-axis. -/
noncomputable def axisMap (p : IndepCarrier ℝ) : SeparableFilterSpace :=
  ofN (Niemytzki.axisPt (indepRealEquiv p))

theorem axisMap_injective : Injective axisMap := fun _ _ h ↦ by
  have h1 := ofN_injective h
  have h2 := congrArg (fun q : Niemytzki ↦ q.toPlane.1) h1
  exact indepRealEquiv.injective (by simpa using h2)

theorem preimage_insert_pt_image_ofN (W : Set Niemytzki) :
    ofN ⁻¹' insert pt (ofN '' W) = W := by
  ext p
  simp only [mem_preimage, mem_insert_iff, mem_image]
  constructor
  · rintro (h | ⟨q, hq, hEq⟩)
    · exact absurd h.symm (pt_ne_ofN p)
    · exact (ofN_injective hEq) ▸ hq
  · intro hp; exact Or.inr ⟨p, hp, rfl⟩

instance : TopologicalSpace SeparableFilterSpace where
  IsOpen U :=
    IsOpen (ofN ⁻¹' U) ∧ (pt ∈ U → InIndepFilter (axisMap ⁻¹' U))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨∅, ∅, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun hmem ↦ ?_⟩
    obtain ⟨P₁, E₁, h₁⟩ := hU.2 hmem.1
    obtain ⟨P₂, E₂, h₂⟩ := hV.2 hmem.2
    classical
    refine ⟨P₁ ∪ P₂, E₁ ∪ E₂, fun p hp ↦ ?_⟩
    have hp₁ : p ∈ (⋂ s ∈ P₁, indepSet s) \ (E₁ : Set _) :=
      ⟨mem_iInter₂.mpr fun s hs ↦ mem_iInter₂.mp hp.1 s (Finset.mem_union_left P₂ hs),
        fun hE ↦ hp.2 (Finset.mem_union_left E₂ hE)⟩
    have hp₂ : p ∈ (⋂ s ∈ P₂, indepSet s) \ (E₂ : Set _) :=
      ⟨mem_iInter₂.mpr fun s hs ↦ mem_iInter₂.mp hp.1 s (Finset.mem_union_right P₁ hs),
        fun hE ↦ hp.2 (Finset.mem_union_right E₁ hE)⟩
    exact ⟨h₁ hp₁, h₂ hp₂⟩
  isOpen_sUnion S hS := by
    refine ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1, fun hmem ↦ ?_⟩
    rcases mem_sUnion.mp hmem with ⟨U, hUS, hnU⟩
    obtain ⟨P, E, hPE⟩ := (hS U hUS).2 hnU
    exact ⟨P, E, hPE.trans (preimage_mono (subset_sUnion_of_mem hUS))⟩

theorem isOpen_iff {U : Set SeparableFilterSpace} :
    IsOpen U ↔ IsOpen (ofN ⁻¹' U) ∧ (pt ∈ U → InIndepFilter (axisMap ⁻¹' U)) := Iff.rfl

theorem isOpen_ofN_image {V : Set Niemytzki} (hV : IsOpen V) :
    IsOpen (ofN '' V) := by
  rw [isOpen_iff]
  refine ⟨by rwa [preimage_image_eq _ ofN_injective], fun h ↦ ?_⟩
  rcases h with ⟨p, _, hp⟩
  exact absurd hp.symm (pt_ne_ofN p)

/-- Disjointness of `insert (axisPt x₀) (disc x₀ 1)` from `insert (axisPt x) (disc x r)` for
distinct `x ≠ x₀` and sufficiently small radius `r`. -/
theorem disjoint_insert_disc_of_ne {x₀ x : ℝ} (hne : x ≠ x₀) :
    Disjoint (insert (Niemytzki.axisPt x₀) (Niemytzki.disc x₀ 1))
      (insert (Niemytzki.axisPt x)
        (Niemytzki.disc x (min ((x - x₀) ^ 2 / 16) (|x - x₀| / 4)))) := by
  set r : ℝ := min ((x - x₀) ^ 2 / 16) (|x - x₀| / 4)
  have hsub_ne : x - x₀ ≠ 0 := sub_ne_zero.mpr hne
  have hdiff : 0 < |x - x₀| := abs_pos.mpr hsub_ne
  have hsq_pos : 0 < (x - x₀) ^ 2 := sq_pos_of_ne_zero hsub_ne
  have hrpos : 0 < r := lt_min (by positivity) (by positivity)
  rw [Set.disjoint_left]
  intro p hp₁ hp₂
  rcases hp₁ with rfl | hp₁
  · rcases hp₂ with hEq | hp₂
    · exact hne (by simpa using congrArg (fun q : Niemytzki ↦ q.toPlane.1) hEq.symm)
    · exact Niemytzki.notMem_disc_of_mem_axis (by simp [Niemytzki.axis]) hp₂
  · rcases hp₂ with rfl | hp₂
    · exact Niemytzki.notMem_disc_of_mem_axis (by simp [Niemytzki.axis]) hp₁
    · have h1 := Niemytzki.lt_of_mem_planeDisc hp₂ hrpos.le
      have hr1 : r ≤ (x - x₀) ^ 2 / 16 := min_le_left _ _
      have hr2 : r ≤ |x - x₀| / 4 := min_le_right _ _
      have hv_lt : p.toPlane.2 < (x - x₀) ^ 2 / 8 := by linarith [h1.1]
      have hu_close : |p.toPlane.1 - x| < |x - x₀| / 2 := by linarith [h1.2]
      have htri : |x - x₀| ≤ |p.toPlane.1 - x| + |p.toPlane.1 - x₀| := by
        calc
          |x - x₀| = |(x - p.toPlane.1) + (p.toPlane.1 - x₀)| := by ring_nf
          _ ≤ |x - p.toPlane.1| + |p.toPlane.1 - x₀| := abs_add_le _ _
          _ = |p.toPlane.1 - x| + |p.toPlane.1 - x₀| := by rw [abs_sub_comm]
      have hu_far : |x - x₀| / 2 ≤ |p.toPlane.1 - x₀| := by linarith
      have hsq : (x - x₀) ^ 2 / 4 ≤ (p.toPlane.1 - x₀) ^ 2 := by
        have hsq1 : (|x - x₀| / 2) ^ 2 ≤ |p.toPlane.1 - x₀| ^ 2 := by
          nlinarith [abs_nonneg (x - x₀), abs_nonneg (p.toPlane.1 - x₀)]
        rw [sq_abs] at hsq1
        have hsq2 : |x - x₀| ^ 2 = (x - x₀) ^ 2 := sq_abs _
        nlinarith
      simp only [Niemytzki.disc, mem_ofPred_eq, mul_one] at hp₁
      nlinarith [sq_nonneg p.toPlane.2]

/-- Separate `pt` from `ofN b` by disjoint open neighborhoods in `SeparableFilterSpace`. -/
private theorem sep_pt_ofN (b : Niemytzki) :
    ∃ U V : Set SeparableFilterSpace, IsOpen U ∧ IsOpen V ∧
      pt ∈ U ∧ ofN b ∈ V ∧ Disjoint U V := by
  by_cases hb : b.toPlane.2 = 0
  · obtain ⟨x₀, rfl⟩ : ∃ x₀, b = Niemytzki.axisPt x₀ := ⟨_, Niemytzki.eq_axisPt hb⟩
    let r : ℝ → ℝ := fun x ↦ min ((x - x₀) ^ 2 / 16) (|x - x₀| / 4)
    let W : Set Niemytzki :=
      ⋃ x ∈ ({x₀}ᶜ : Set ℝ), insert (Niemytzki.axisPt x) (Niemytzki.disc x (r x))
    have hWopen : IsOpen W := isOpen_biUnion fun x hx ↦ by
      have hsub_ne : x - x₀ ≠ 0 := sub_ne_zero.mpr hx
      have hdiff : 0 < |x - x₀| := abs_pos.mpr hsub_ne
      have hsq : 0 < (x - x₀) ^ 2 := sq_pos_of_ne_zero hsub_ne
      exact Niemytzki.isOpen_insert_disc x (lt_min (by positivity) (by positivity))
    let U : Set SeparableFilterSpace := insert pt (ofN '' W)
    let V : Set SeparableFilterSpace :=
      ofN '' insert (Niemytzki.axisPt x₀) (Niemytzki.disc x₀ 1)
    refine ⟨U, V, ?_, isOpen_ofN_image (Niemytzki.isOpen_insert_disc x₀ one_pos),
      mem_insert _ _, ⟨Niemytzki.axisPt x₀, mem_insert _ _, rfl⟩, ?_⟩
    · rw [isOpen_iff]
      refine ⟨by dsimp only [U]; rw [preimage_insert_pt_image_ofN]; exact hWopen, fun _ ↦ ?_⟩
      refine ⟨∅, {indepRealEquiv.symm x₀}, fun p hp ↦ ?_⟩
      have hpx : indepRealEquiv p ≠ x₀ := by
        intro hEq
        apply hp.2
        exact Finset.mem_coe.mpr (Finset.mem_singleton.mpr
          (indepRealEquiv.injective (by simpa only [Equiv.apply_symm_apply] using hEq)))
      exact Or.inr ⟨Niemytzki.axisPt (indepRealEquiv p),
        mem_iUnion₂.mpr ⟨indepRealEquiv p, hpx, mem_insert _ _⟩, rfl⟩
    · rw [Set.disjoint_left]
      rintro _ (rfl | ⟨p, hpW, rfl⟩) ⟨q, hqV, hEq⟩
      · exact absurd hEq.symm (pt_ne_ofN q)
      · have hpq : q = p := ofN_injective hEq
        subst hpq
        rcases mem_iUnion₂.mp hpW with ⟨x, hxne, hpx⟩
        exact Set.disjoint_left.mp (disjoint_insert_disc_of_ne hxne) hqV hpx
  · have hpos : 0 < b.toPlane.2 := lt_of_le_of_ne b.snd_nonneg (Ne.symm hb)
    let r : ℝ := b.toPlane.2 / 4
    have hrpos : 0 < r := by positivity
    let B : Set Niemytzki := Niemytzki.toPlane ⁻¹' {q : ℝ × ℝ | 2 * r < q.2}
    have hBopen : IsOpen B :=
      Niemytzki.isOpen_preimage_toPlane (isOpen_lt continuous_const continuous_snd)
        (fun q hq ↦ by simp only [mem_ofPred_eq] at hq; linarith)
    have hbB : b ∈ B := by simp only [B, mem_preimage, mem_ofPred_eq, r]; linarith
    let W : Set Niemytzki := ⋃ x : ℝ, insert (Niemytzki.axisPt x) (Niemytzki.disc x r)
    have hWopen : IsOpen W := isOpen_iUnion fun x ↦ Niemytzki.isOpen_insert_disc x hrpos
    let U : Set SeparableFilterSpace := insert pt (ofN '' W)
    let V : Set SeparableFilterSpace := ofN '' B
    refine ⟨U, V, ?_, isOpen_ofN_image hBopen, mem_insert _ _, ⟨b, hbB, rfl⟩, ?_⟩
    · rw [isOpen_iff]
      refine ⟨by dsimp only [U]; rw [preimage_insert_pt_image_ofN]; exact hWopen, fun _ ↦ ?_⟩
      refine ⟨∅, ∅, fun p _ ↦ ?_⟩
      exact Or.inr ⟨Niemytzki.axisPt (indepRealEquiv p),
        mem_iUnion.mpr ⟨indepRealEquiv p, mem_insert _ _⟩, rfl⟩
    · rw [Set.disjoint_left]
      rintro _ (rfl | ⟨p, hpW, rfl⟩) ⟨q, hqB, hEq⟩
      · exact absurd hEq.symm (pt_ne_ofN q)
      · have hpq : q = p := ofN_injective hEq
        subst hpq
        rcases mem_iUnion.mp hpW with ⟨x, hpx⟩
        simp only [B, mem_preimage, mem_ofPred_eq] at hqB
        rcases hpx with rfl | hpx
        · simp only [Niemytzki.toPlane_axisPt] at hqB; linarith
        · have hlt := (Niemytzki.lt_of_mem_planeDisc hpx hrpos.le).1
          linarith

instance : T2Space SeparableFilterSpace where
  t2 := by
    rintro ⟨a | a⟩ ⟨b | b⟩ hne
    · exact absurd rfl hne
    · exact sep_pt_ofN b
    · obtain ⟨U, V, hU, hV, hnU, haV, hUV⟩ := sep_pt_ofN a
      exact ⟨V, U, hV, hU, haV, hnU, hUV.symm⟩
    · have hab : a ≠ b := fun h ↦ hne (by subst h; rfl)
      obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := t2_separation hab
      exact ⟨ofN '' U, ofN '' V, isOpen_ofN_image hU, isOpen_ofN_image hV,
        ⟨a, haU, rfl⟩, ⟨b, hbV, rfl⟩, Set.disjoint_image_of_injective ofN_injective hUV⟩

theorem infinite : Infinite SeparableFilterSpace :=
  Infinite.of_injective (fun x : ℝ ↦ ofN (Niemytzki.axisPt x))
    fun _ _ h ↦ by
      simpa using congrArg (fun p : Niemytzki ↦ p.toPlane.1) (ofN_injective h)

theorem card_eq : card SeparableFilterSpace = Cardinal.continuum := by
  have : Infinite SeparableFilterSpace := infinite
  rw [card_eq_mk]
  have e : SeparableFilterSpace ≃ Option Niemytzki :=
    ⟨toOption, SeparableFilterSpace.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have hN : #Niemytzki = Cardinal.continuum := by
    refine le_antisymm ?_ ?_
    · calc
        #Niemytzki ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective Niemytzki.toPlane_injective
        _ = Cardinal.continuum * Cardinal.continuum := by
          rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real]
        _ = Cardinal.continuum := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    · have hinj : Injective Niemytzki.axisPt := fun a b h ↦ by
        simpa only [Niemytzki.toPlane_axisPt] using congrArg (fun p : Niemytzki ↦ p.toPlane.1) h
      calc
        Cardinal.continuum = #ℝ := Cardinal.mk_real.symm
        _ ≤ #Niemytzki := Cardinal.mk_le_of_injective hinj
  rw [Cardinal.mk_congr e, Cardinal.mk_option, hN]
  exact (Cardinal.add_eq_max Cardinal.aleph0_le_continuum).trans
    (max_eq_left (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum))

theorem density_eq : density SeparableFilterSpace = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_density _)
  rw [density_le_iff le_rfl]
  refine ⟨ofN '' niemytzkiRatUpper, ?_,
    Cardinal.mk_image_le.trans NiemytzkiSub.mk_niemytzkiRatUpper_le⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨⟨z⟩, hzU⟩
  have hpre_ne : (ofN ⁻¹' U).Nonempty := by
    rcases z with _ | p
    · obtain ⟨P, E, hPE⟩ := (isOpen_iff.mp hU).2 hzU
      classical
      have hinf := indepSet_bool_comb_infinite P ∅ (Finset.disjoint_empty_right P)
      obtain ⟨p, ⟨hpP, -⟩, hpE⟩ := (hinf.sdiff E.finite_toSet).nonempty
      exact ⟨Niemytzki.axisPt (indepRealEquiv p), hPE ⟨hpP, hpE⟩⟩
    · exact ⟨p, hzU⟩
  obtain ⟨q, hqU, hqQ⟩ :=
    dense_iff_inter_open.mp dense_niemytzkiRatUpper _ (isOpen_iff.mp hU).1 hpre_ne
  exact ⟨ofN q, hqU, ⟨q, hqQ, rfl⟩⟩

theorem cellularity_eq : cellularity SeparableFilterSpace = (ℵ₀ : Cardinal.{0}) :=
  le_antisymm ((cellularity_le_density _).trans density_eq.le) (aleph0_le_cellularity _)

/-- For any `S : Set (IndepCarrier ℝ)`, the set `axisᶜ ∪ axisPt '' (e '' S)` is open in
`Niemytzki`. -/
theorem isOpen_upperUnionAxis (S : Set (IndepCarrier ℝ)) :
    IsOpen (Niemytzki.axisᶜ ∪ (Niemytzki.axisPt '' (indepRealEquiv '' S))) := by
  rw [isOpen_iff_forall_mem_open]
  rintro p (hp | ⟨x, hx, rfl⟩)
  · exact ⟨Niemytzki.axisᶜ, subset_union_left, Niemytzki.isOpen_compl_axis, hp⟩
  · refine ⟨insert (Niemytzki.axisPt x) (Niemytzki.disc x 1), ?_,
      Niemytzki.isOpen_insert_disc x one_pos, mem_insert _ _⟩
    rintro q (rfl | hqdisc)
    · exact Or.inr ⟨x, hx, rfl⟩
    · exact Or.inl (fun hax ↦ Niemytzki.notMem_disc_of_mem_axis hax hqdisc)

theorem lindelofDegree_eq : lindelofDegree SeparableFilterSpace = Cardinal.continuum := by
  refine le_antisymm ((lindelofDegree_le_card _).trans card_eq.le) ?_
  let E : Set SeparableFilterSpace :=
    range fun x : ℝ ↦ axisMap (({x}, ∅), ULift.up 0)
  have hEdisj : ∀ x : ℝ, (({x}, ∅), ULift.up 0) ∉ indepSet (∅ : Set ℝ) := by
    intro x hx; simp only [indepSet, mem_empty_iff_false, Finset.filter_false, mem_ofPred_eq,
        Finset.notMem_empty] at hx
  have hEclosed : IsClosed E := by
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, fun _ ↦ ?_⟩
    · have hsub : ofN ⁻¹' Eᶜ =
          Niemytzki.axisᶜ ∪
            (Niemytzki.axisPt '' (indepRealEquiv ''
              {p : IndepCarrier ℝ | axisMap p ∉ E})) := by
        ext q
        simp only [mem_preimage, mem_compl_iff, mem_union, mem_image, mem_ofPred_eq]
        constructor
        · intro hqE
          by_cases hax : q ∈ Niemytzki.axis
          · right
            refine ⟨q.toPlane.1, ⟨indepRealEquiv.symm q.toPlane.1, ?_, by simp⟩,
              (Niemytzki.eq_axisPt hax).symm⟩
            simpa only [axisMap, Equiv.apply_symm_apply, ← Niemytzki.eq_axisPt hax] using hqE
          · exact Or.inl hax
        · rintro (hax | ⟨x, ⟨p, hpE, rfl⟩, rfl⟩)
          · rintro ⟨y, hy⟩
            have hyax : q ∈ Niemytzki.axis := by
              have h1 := ofN_injective hy.symm
              rw [h1]; simp only [Niemytzki.axis, mem_ofPred_eq, Niemytzki.toPlane_axisPt]
            exact hax hyax
          · exact hpE
      rw [hsub]
      exact isOpen_upperUnionAxis _
    · refine ⟨{∅}, ∅, fun p hp hmem ↦ ?_⟩
      rcases hmem with ⟨x, hx⟩
      have hpin : p ∈ indepSet (∅ : Set ℝ) := mem_iInter₂.mp hp.1 ∅ (Finset.mem_singleton_self _)
      have hpx : p = (({x}, ∅), ULift.up 0) := axisMap_injective hx.symm
      exact hEdisj x (hpx ▸ hpin)
  have hEdisc : DiscreteTopology E := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, x, rfl⟩
    rw [isOpen_induced_iff]
    let y : ℝ := indepRealEquiv (({x}, ∅), ULift.up 0)
    refine ⟨ofN '' insert (Niemytzki.axisPt y) (Niemytzki.disc y 1),
      isOpen_ofN_image (Niemytzki.isOpen_insert_disc y one_pos), ?_⟩
    ext ⟨_, z, rfl⟩
    simp only [mem_preimage, mem_image, mem_insert_iff, mem_singleton_iff, Subtype.mk.injEq,
      axisMap]
    constructor
    · rintro ⟨q, hq | hqdisc, hEq⟩
      · have h1 := ofN_injective hEq
        have h2 := congrArg (fun p : Niemytzki ↦ p.toPlane.1) (hq ▸ h1)
        simp only [Niemytzki.toPlane_axisPt, y] at h2
        have h3 := congrArg (fun p : IndepCarrier ℝ ↦ p.1.1) (indepRealEquiv.injective h2)
        have hzx : z = x := Finset.singleton_injective h3.symm
        subst hzx; rfl
      · have h1 := ofN_injective hEq
        exact absurd (h1 ▸ hqdisc) (Niemytzki.notMem_disc_of_mem_axis (by simp [Niemytzki.axis]))
    · intro hEq
      have h1 := ofN_injective hEq
      exact ⟨Niemytzki.axisPt y, Or.inl rfl, congrArg ofN h1.symm⟩
  have hEinj : Injective (fun x : ℝ ↦ axisMap (({x}, ∅), ULift.up 0)) := fun _ _ h ↦
    Finset.singleton_injective (congrArg (fun p : IndepCarrier ℝ ↦ p.1.1) (axisMap_injective h))
  have hbdd : BddAbove {μ : Cardinal.{0} | ∃ F : Set SeparableFilterSpace,
      IsClosed F ∧ DiscreteTopology F ∧ #F = μ} :=
    ⟨#SeparableFilterSpace, by rintro _ ⟨F, -, -, rfl⟩; exact Cardinal.mk_set_le F⟩
  calc
    Cardinal.continuum = #ℝ := Cardinal.mk_real.symm
    _ = #E := (Cardinal.mk_range_eq _ hEinj).symm
    _ ≤ extent SeparableFilterSpace :=
      (le_csSup hbdd ⟨E, hEclosed, hEdisc, rfl⟩).trans (le_max_right _ _)
    _ ≤ lindelofDegree SeparableFilterSpace := extent_le_lindelofDegree _

theorem character_eq :
    character SeparableFilterSpace = (2 : Cardinal.{0}) ^ Cardinal.continuum := by
  refine le_antisymm ((character_le_weight _).trans ((weight_le_two_pow_card _).trans
    (Cardinal.power_le_power_left (by norm_num) card_eq.le))) ?_
  obtain ⟨B, hopen, hbase, hcard⟩ :=
    exists_nhds_basis_mk_eq_localCharacter (X := SeparableFilterSpace) pt
  choose P E hPE using fun b : B ↦
    (isOpen_iff.mp (hopen b.val b.property).1).2 (hopen b.val b.property).2
  have hcov : (Set.univ : Set (Set ℝ)) ⊆ ⋃ b : B, (P b : Set (Set ℝ)) := by
    intro s _
    let W : Set Niemytzki :=
      Niemytzki.axisᶜ ∪ (Niemytzki.axisPt '' (indepRealEquiv '' indepSet s))
    let U : Set SeparableFilterSpace := insert pt (ofN '' W)
    have hUopen : IsOpen U := by
      rw [isOpen_iff]
      refine ⟨?_, fun _ ↦ ?_⟩
      · dsimp only [U]
        rw [preimage_insert_pt_image_ofN]
        exact isOpen_upperUnionAxis (indepSet s)
      · refine ⟨{s}, ∅, fun p hp ↦ ?_⟩
        refine Or.inr ⟨Niemytzki.axisPt (indepRealEquiv p),
          Or.inr ⟨indepRealEquiv p, ⟨p, mem_iInter₂.mp hp.1 s (Finset.mem_singleton_self s), rfl⟩,
            rfl⟩, rfl⟩
    obtain ⟨b, hbB, hbU⟩ := hbase U hUopen (mem_insert _ _)
    refine mem_iUnion.mpr ⟨⟨b, hbB⟩, ?_⟩
    by_contra hsnot
    classical
    have hdisj : Disjoint (P ⟨b, hbB⟩) {s} := by
      rw [Finset.disjoint_singleton_right]; exact hsnot
    have hinf := indepSet_bool_comb_infinite (P ⟨b, hbB⟩) {s} hdisj
    have hdiff_ne : (((⋂ t ∈ P ⟨b, hbB⟩, indepSet t) ∩ (⋂ t ∈ ({s} : Finset (Set ℝ)),
        (indepSet t)ᶜ)) \ (E ⟨b, hbB⟩ : Set (IndepCarrier ℝ))).Nonempty :=
      (hinf.sdiff (E ⟨b, hbB⟩).finite_toSet).nonempty
    obtain ⟨p, ⟨hpP, hpN⟩, hpE⟩ := hdiff_ne
    have hpb : axisMap p ∈ b := hPE ⟨b, hbB⟩ ⟨hpP, hpE⟩
    have hpU : axisMap p ∈ U := hbU hpb
    rcases hpU with hnone | ⟨q, hqW, hqp⟩
    · exact absurd hnone.symm (pt_ne_ofN _)
    · have h1 : q = Niemytzki.axisPt (indepRealEquiv p) := ofN_injective hqp
      subst h1
      rcases hqW with hnotax | ⟨x, ⟨r, hrs, rfl⟩, hxEq⟩
      · exact hnotax (by simp only [Niemytzki.axis, mem_ofPred_eq, Niemytzki.toPlane_axisPt])
      · have h2 := congrArg (fun v : Niemytzki ↦ v.toPlane.1) hxEq
        have hrp : r = p := indepRealEquiv.injective (by simpa using h2)
        exact mem_iInter₂.mp hpN s (Finset.mem_singleton_self s) (hrp ▸ hrs)
  have hfinP : ∀ b : B, #(P b : Set (Set ℝ)) ≤ (ℵ₀ : Cardinal.{0}) :=
    fun b ↦ (Cardinal.lt_aleph0_of_finite _).le
  have hle : (2 : Cardinal.{0}) ^ Cardinal.continuum ≤ #B * (ℵ₀ : Cardinal.{0}) := by
    calc
      (2 : Cardinal.{0}) ^ Cardinal.continuum = #(Set ℝ) := by
        rw [Cardinal.mk_set, Cardinal.mk_real]
      _ = #(Set.univ : Set (Set ℝ)) := Cardinal.mk_univ.symm
      _ ≤ #(⋃ b : B, (P b : Set (Set ℝ))) := Cardinal.mk_le_mk_of_subset hcov
      _ ≤ #B * (ℵ₀ : Cardinal.{0}) := by
        let g : (Σ b : B, (P b : Set (Set ℝ))) → (⋃ b : B, (P b : Set (Set ℝ))) :=
          fun q ↦ ⟨q.2.val, mem_iUnion.mpr ⟨q.1, q.2.property⟩⟩
        have hsurj : Surjective g := by
          rintro ⟨a, ha⟩
          rcases mem_iUnion.mp ha with ⟨b, hb⟩
          exact ⟨⟨b, ⟨a, hb⟩⟩, rfl⟩
        calc
          #(⋃ b : B, (P b : Set (Set ℝ))) ≤ _ := Cardinal.mk_le_of_surjective hsurj
          _ = Cardinal.sum (fun b : B ↦ #(P b : Set (Set ℝ))) := Cardinal.mk_sigma _
          _ ≤ Cardinal.sum (fun _ : B ↦ (ℵ₀ : Cardinal.{0})) := Cardinal.sum_le_sum _ _ hfinP
          _ = #B * (ℵ₀ : Cardinal.{0}) := by
            rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
  calc
    (2 : Cardinal.{0}) ^ Cardinal.continuum ≤ #B * (ℵ₀ : Cardinal.{0}) := hle
    _ ≤ character SeparableFilterSpace * (ℵ₀ : Cardinal.{0}) :=
      mul_le_mul' (hcard.symm ▸ localCharacter_le_character (X := SeparableFilterSpace) pt) le_rfl
    _ = character SeparableFilterSpace :=
      (Cardinal.mul_eq_max (aleph0_le_character _) le_rfl).trans
        (max_eq_left (aleph0_le_character _))

theorem weight_eq :
    weight SeparableFilterSpace = (2 : Cardinal.{0}) ^ Cardinal.continuum :=
  le_antisymm ((weight_le_two_pow_card _).trans
      (Cardinal.power_le_power_left (by norm_num) card_eq.le))
    (character_eq.ge.trans (character_le_weight _))

end SeparableFilterSpace

end SorgenfreyAndNiemytzki

/-! ### Exact Classic Six vectors for composite products and sums -/

section CompositeVectors

/-- `FortCard κ × CantorCube (2 ^ κ)` has the exact Classic Six vector of `βD(κ)`:
`![κ, κ, 2 ^ κ, ℵ₀, 2 ^ κ, 2 ^ (2 ^ κ)]`. -/
theorem classicSixVec_fort_prod_cantorTwoPow {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    classicSixVec (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) =
      ![κ, κ, (2 : Cardinal.{u}) ^ κ, (ℵ₀ : Cardinal.{u}),
        (2 : Cardinal.{u}) ^ κ, (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ)] := by
  have h2κ : (ℵ₀ : Cardinal.{u}) ≤ (2 : Cardinal.{u}) ^ κ := hκ.trans (Cardinal.cantor κ).le
  have : Infinite (FortCard κ) := FortCard.infinite hκ
  have : Infinite (CantorCube ((2 : Cardinal.{u}) ^ κ)) := CantorCube.infinite h2κ
  have hc : cellularity (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) = κ := by
    refine le_antisymm ?_ ?_
    · calc
        cellularity (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ))
            ≤ density (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) := cellularity_le_density _
        _ ≤ max (density (FortCard κ)) (density (CantorCube ((2 : Cardinal.{u}) ^ κ))) :=
          density_prod_le _ _
        _ ≤ κ := max_le (FortCard.density_eq hκ).le (CantorCube.density_le_of_le_two_pow hκ le_rfl)
    · let φ : κ.out → Set (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) :=
        fun x ↦ {(some x : FortCard κ)} ×ˢ Set.univ
      have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
        rintro _ ⟨x, rfl⟩
        exact ⟨(FortCard.isOpen_iff.mpr fun h ↦ by cases mem_singleton_iff.mp h).prod isOpen_univ,
          ⟨((some x : FortCard κ), fun _ ↦ false), rfl, trivial⟩⟩
      have hdisj : (range φ).PairwiseDisjoint id := by
        rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
        change Disjoint (φ x) (φ y)
        rw [Set.disjoint_left]
        rintro ⟨p, q⟩ hp hq
        exact hne (congrArg φ (Option.some_injective _ (hp.1.symm.trans hq.1)))
      have hinj : Injective φ := fun x y h ↦ by
        have hmem : ((some x : FortCard κ), fun _ ↦ false) ∈ φ y := h ▸ ⟨rfl, trivial⟩
        exact Option.some_injective _ hmem.1
      calc
        κ = #κ.out := (Cardinal.mk_out κ).symm
        _ = #(range φ) := (Cardinal.mk_range_eq φ hinj).symm
        _ ≤ cellularity (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) :=
          mk_le_cellularity hopen hdisj
  have hd : density (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) = κ := by
    refine le_antisymm ?_ (hc.ge.trans (cellularity_le_density _))
    exact (density_prod_le _ _).trans
      (max_le (FortCard.density_eq hκ).le (CantorCube.density_le_of_le_two_pow hκ le_rfl))
  have hw : weight (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) = (2 : Cardinal.{u}) ^ κ := by
    rw [weight_prod, FortCard.weight_eq hκ, CantorCube.weight_eq h2κ]
    exact max_eq_right (Cardinal.cantor κ).le
  have hL : lindelofDegree (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) =
      (ℵ₀ : Cardinal.{u}) :=
    lindelofDegree_compact _
  have hχ : character (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) =
      (2 : Cardinal.{u}) ^ κ := by
    rw [character_prod, FortCard.character_eq hκ, CantorCube.character_eq h2κ]
    exact max_eq_right (Cardinal.cantor κ).le
  have hcard : card (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) =
      (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
    rw [card_prod, FortCard.card_eq hκ, CantorCube.card_eq h2κ]
    exact max_eq_right ((Cardinal.cantor κ).le.trans (Cardinal.cantor _).le)
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- `KatetovDiscrete κ ⊕ FilterSpace κ` fixes the character of `KatetovDiscrete κ` to exactly
`2 ^ κ`, yielding `![κ, κ, 2 ^ (2 ^ κ), 2 ^ (2 ^ κ), 2 ^ κ, 2 ^ (2 ^ κ)]`. -/
theorem classicSixVec_katetov_sum_filter {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    classicSixVec (KatetovDiscrete κ ⊕ FilterSpace κ) =
      ![κ, κ, (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ),
        (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ),
        (2 : Cardinal.{u}) ^ κ, (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ)] := by
  have h2κ : κ ≤ (2 : Cardinal.{u}) ^ κ := (Cardinal.cantor κ).le
  have h22κ : (2 : Cardinal.{u}) ^ κ ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) :=
    (Cardinal.cantor _).le
  have : Infinite (KatetovDiscrete κ) := KatetovDiscrete.infinite hκ
  have : Infinite (FilterSpace κ) := FilterSpace.infinite hκ
  have hc : cellularity (KatetovDiscrete κ ⊕ FilterSpace κ) = κ := by
    rw [cellularity_sum, KatetovDiscrete.cellularity_eq hκ, FilterSpace.cellularity_eq hκ, max_self]
  have hd : density (KatetovDiscrete κ ⊕ FilterSpace κ) = κ := by
    rw [density_sum, KatetovDiscrete.density_eq hκ, FilterSpace.density_eq hκ, max_self]
  have hw : weight (KatetovDiscrete κ ⊕ FilterSpace κ) =
      (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
    rw [weight_sum, KatetovDiscrete.weight_eq hκ, FilterSpace.weight_eq hκ, max_eq_left h22κ]
  have hL : lindelofDegree (KatetovDiscrete κ ⊕ FilterSpace κ) =
      (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
    rw [lindelofDegree_sum, KatetovDiscrete.lindelofDegree_eq hκ, FilterSpace.lindelofDegree_eq hκ,
      max_eq_left (h2κ.trans h22κ)]
  have hχ : character (KatetovDiscrete κ ⊕ FilterSpace κ) = (2 : Cardinal.{u}) ^ κ := by
    rw [character_sum, FilterSpace.character_eq hκ]
    exact max_eq_right (KatetovDiscrete.character_le hκ)
  have hcard : card (KatetovDiscrete κ ⊕ FilterSpace κ) =
      (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
    rw [card_sum, KatetovDiscrete.card_eq hκ, FilterSpace.card_eq hκ,
      max_eq_left (h2κ.trans h22κ)]
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- For `ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ`, `DiscreteCard κ × CantorCube μ` has exact vector
`![κ, κ, μ, κ, μ, 2 ^ μ]`. -/
theorem classicSixVec_discrete_prod_cantor {κ μ : Cardinal.{u}}
    (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{u}) ^ κ) :
    classicSixVec (DiscreteCard κ × CantorCube μ) =
      ![κ, κ, μ, κ, μ, (2 : Cardinal.{u}) ^ μ] := by
  have hμ0 : (ℵ₀ : Cardinal.{u}) ≤ μ := hκ.trans hκμ
  have : Infinite (DiscreteCard κ) := DiscreteCard.infinite hκ
  have : Infinite (CantorCube μ) := CantorCube.infinite hμ0
  have hc : cellularity (DiscreteCard κ × CantorCube μ) = κ := by
    rw [cellularity_prod_discrete_left (DiscreteCard κ) (CantorCube μ),
      DiscreteCard.card_eq hκ, CantorCube.cellularity_eq μ]
    exact max_eq_left hκ
  have hd : density (DiscreteCard κ × CantorCube μ) = κ := by
    rw [density_prod_discrete_left (DiscreteCard κ) (CantorCube μ), DiscreteCard.card_eq hκ]
    exact max_eq_left (CantorCube.density_le_of_le_two_pow hκ hμ)
  have hw : weight (DiscreteCard κ × CantorCube μ) = μ := by
    rw [weight_prod, DiscreteCard.weight_eq hκ, CantorCube.weight_eq hμ0]
    exact max_eq_right hκμ
  have hL : lindelofDegree (DiscreteCard κ × CantorCube μ) = κ := by
    rw [lindelofDegree_prod_discrete_left (DiscreteCard κ) (CantorCube μ),
      DiscreteCard.card_eq hκ, CantorCube.lindelofDegree_eq μ]
    exact max_eq_left hκ
  have hχ : character (DiscreteCard κ × CantorCube μ) = μ := by
    rw [character_prod, DiscreteCard.character_eq κ, CantorCube.character_eq hμ0]
    exact max_eq_right hμ0
  have hcard : card (DiscreteCard κ × CantorCube μ) = (2 : Cardinal.{u}) ^ μ := by
    rw [card_prod, DiscreteCard.card_eq hκ, CantorCube.card_eq hμ0]
    exact max_eq_right (hκμ.trans (Cardinal.cantor μ).le)
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- `DiscreteCard μ × SigmaZero κ` for `ℵ₀ ≤ μ ≤ κ` has exact vector `![μ, κ, κ, μ, κ, κ]`. -/
theorem classicSixVec_sigmaZero_prod_discrete {κ μ : Cardinal.{u}}
    (hμ : (ℵ₀ : Cardinal.{u}) ≤ μ) (hμκ : μ ≤ κ) :
    classicSixVec (DiscreteCard μ × SigmaZero κ) = ![μ, κ, κ, μ, κ, κ] := by
  have hκ : (ℵ₀ : Cardinal.{u}) ≤ κ := hμ.trans hμκ
  have : Infinite (DiscreteCard μ) := DiscreteCard.infinite hμ
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have hc : cellularity (DiscreteCard μ × SigmaZero κ) = μ := by
    rw [cellularity_prod_discrete_left (DiscreteCard μ) (SigmaZero κ),
      DiscreteCard.card_eq hμ, SigmaZero.cellularity_eq κ, max_eq_left hμ]
  have hd : density (DiscreteCard μ × SigmaZero κ) = κ := by
    rw [density_prod_discrete_left (DiscreteCard μ) (SigmaZero κ),
      DiscreteCard.card_eq hμ, SigmaZero.density_eq hκ, max_eq_right hμκ]
  have hw : weight (DiscreteCard μ × SigmaZero κ) = κ := by
    rw [weight_prod, DiscreteCard.weight_eq hμ, SigmaZero.weight_eq hκ, max_eq_right hμκ]
  have hL : lindelofDegree (DiscreteCard μ × SigmaZero κ) = μ := by
    rw [lindelofDegree_prod_discrete_left (DiscreteCard μ) (SigmaZero κ),
      DiscreteCard.card_eq hμ, SigmaZero.lindelofDegree_eq κ, max_eq_left hμ]
  have hχ : character (DiscreteCard μ × SigmaZero κ) = κ := by
    rw [character_prod, DiscreteCard.character_eq μ, SigmaZero.character_eq hκ, max_eq_right hκ]
  have hcard : card (DiscreteCard μ × SigmaZero κ) = κ := by
    rw [card_prod, DiscreteCard.card_eq hμ, SigmaZero.card_eq hκ, max_eq_right hμκ]
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- The product of two Cantor cubes `CantorCube κ × CantorCube μ` is homeomorphic to
`CantorCube (κ + μ)`. -/
noncomputable def cantorCubeProdHomeomorph (κ μ : Cardinal.{u}) :
    (CantorCube κ × CantorCube μ) ≃ₜ CantorCube (κ + μ) := by
  have e : (κ.out ⊕ μ.out) ≃ (κ + μ).out :=
    Classical.choice (Cardinal.eq.mp (by
      rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.mk_out, Cardinal.mk_out, Cardinal.mk_out]))
  exact
    { toFun := fun p j ↦ Sum.elim p.1 p.2 (e.symm j)
      invFun := fun f ↦ (fun x ↦ f (e (Sum.inl x)), fun y ↦ f (e (Sum.inr y)))
      left_inv := fun ⟨_, _⟩ ↦
        Prod.ext (funext fun x ↦ by simp [Sum.elim]) (funext fun y ↦ by simp [Sum.elim])
      right_inv := fun f ↦ funext fun j ↦ by
        rcases h : e.symm j with x | y
        · have hj : j = e (Sum.inl x) := e.symm_apply_eq.mp h
          simp only [Sum.elim, hj, Equiv.symm_apply_apply]
        · have hj : j = e (Sum.inr y) := e.symm_apply_eq.mp h
          simp only [Sum.elim, hj, Equiv.symm_apply_apply]
      continuous_toFun := continuous_pi fun j ↦ by
        rcases h : e.symm j with x | y
        · exact (continuous_apply x).comp continuous_fst
        · exact (continuous_apply y).comp continuous_snd
      continuous_invFun := (continuous_pi fun x ↦ continuous_apply (e (Sum.inl x))).prodMk
        (continuous_pi fun y ↦ continuous_apply (e (Sum.inr y))) }

/-- `SigmaZero κ × CantorCube μ` for `ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ` has exact vector
`![ℵ₀, κ, μ, ℵ₀, μ, 2 ^ μ]`. -/
theorem classicSixVec_sigmaZero_prod_cantor {κ μ : Cardinal.{u}}
    (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{u}) ^ κ) :
    classicSixVec (SigmaZero κ × CantorCube μ) =
      ![(ℵ₀ : Cardinal.{u}), κ, μ, (ℵ₀ : Cardinal.{u}), μ, (2 : Cardinal.{u}) ^ μ] := by
  have hμ0 : (ℵ₀ : Cardinal.{u}) ≤ μ := hκ.trans hκμ
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite (CantorCube μ) := CantorCube.infinite hμ0
  have hc : cellularity (SigmaZero κ × CantorCube μ) = (ℵ₀ : Cardinal.{u}) := by
    let S : Set (CantorCube κ × CantorCube μ) :=
      {f : CantorCube κ | ({i : κ.out | f i = true}).Finite} ×ˢ Set.univ
    have hSdense : Dense S := (SigmaZero.dense κ).prod dense_univ
    let eS : (SigmaZero κ × CantorCube μ) ≃ₜ S :=
      { toFun := fun p ↦ ⟨(p.1.val, p.2), ⟨p.1.property, trivial⟩⟩
        invFun := fun q ↦ (⟨q.val.1, q.property.1⟩, q.val.2)
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun :=
          ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd).subtype_mk _
        continuous_invFun :=
          ((continuous_fst.comp continuous_subtypeVal).subtype_mk _).prodMk
            (continuous_snd.comp continuous_subtypeVal) }
    rw [cellularity_homeomorph eS, cellularity_dense_subtype hSdense,
      cellularity_homeomorph (cantorCubeProdHomeomorph κ μ),
      CantorCube.cellularity_eq (κ + μ)]
  have hd : density (SigmaZero κ × CantorCube μ) = κ := by
    refine le_antisymm ?_ ?_
    · exact (density_prod_le _ _).trans
        (max_le (SigmaZero.density_eq hκ).le (CantorCube.density_le_of_le_two_pow hκ hμ))
    · have hsurj : Surjective (Prod.fst : SigmaZero κ × CantorCube μ → SigmaZero κ) :=
        fun x ↦ ⟨(x, fun _ ↦ false), rfl⟩
      exact (SigmaZero.density_eq hκ).ge.trans
        (density_le_of_continuous_surjective continuous_fst hsurj)
  have hw : weight (SigmaZero κ × CantorCube μ) = μ := by
    rw [weight_prod, SigmaZero.weight_eq hκ, CantorCube.weight_eq hμ0, max_eq_right hκμ]
  have hL : lindelofDegree (SigmaZero κ × CantorCube μ) = (ℵ₀ : Cardinal.{u}) := by
    rw [lindelofDegree_prod_compact_right, SigmaZero.lindelofDegree_eq κ]
  have hχ : character (SigmaZero κ × CantorCube μ) = μ := by
    rw [character_prod, SigmaZero.character_eq hκ, CantorCube.character_eq hμ0, max_eq_right hκμ]
  have hcard : card (SigmaZero κ × CantorCube μ) = (2 : Cardinal.{u}) ^ μ := by
    rw [card_prod, SigmaZero.card_eq hκ, CantorCube.card_eq hμ0,
      max_eq_right (hκμ.trans (Cardinal.cantor μ).le)]
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- `DiscreteCard ν × (SigmaZero κ × CantorCube μ)` for `ℵ₀ ≤ ν ≤ κ ≤ μ ≤ 2 ^ κ` has exact
vector `![ν, κ, μ, ν, μ, 2 ^ μ]`. -/
theorem classicSixVec_discrete_prod_sigmaZero_prod_cantor {ν κ μ : Cardinal.{u}}
    (hν : (ℵ₀ : Cardinal.{u}) ≤ ν) (hνκ : ν ≤ κ) (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{u}) ^ κ) :
    classicSixVec (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) =
      ![ν, κ, μ, ν, μ, (2 : Cardinal.{u}) ^ μ] := by
  have hκ : (ℵ₀ : Cardinal.{u}) ≤ κ := hν.trans hνκ
  have hμ0 : (ℵ₀ : Cardinal.{u}) ≤ μ := hκ.trans hκμ
  have hSC := classicSixVec_sigmaZero_prod_cantor hκ hκμ hμ
  have hcSC : cellularity (SigmaZero κ × CantorCube μ) = (ℵ₀ : Cardinal.{u}) :=
    congrFun hSC 0
  have hdSC : density (SigmaZero κ × CantorCube μ) = κ := congrFun hSC 1
  have hwSC : weight (SigmaZero κ × CantorCube μ) = μ := congrFun hSC 2
  have hLSC : lindelofDegree (SigmaZero κ × CantorCube μ) = (ℵ₀ : Cardinal.{u}) :=
    congrFun hSC 3
  have hχSC : character (SigmaZero κ × CantorCube μ) = μ := congrFun hSC 4
  have hcardSC : card (SigmaZero κ × CantorCube μ) = (2 : Cardinal.{u}) ^ μ := congrFun hSC 5
  have : Infinite (DiscreteCard ν) := DiscreteCard.infinite hν
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite (CantorCube μ) := CantorCube.infinite hμ0
  have hc : cellularity (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) = ν := by
    rw [cellularity_prod_discrete_left (DiscreteCard ν) (SigmaZero κ × CantorCube μ),
      DiscreteCard.card_eq hν, hcSC, max_eq_left hν]
  have hd : density (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) = κ := by
    rw [density_prod_discrete_left (DiscreteCard ν) (SigmaZero κ × CantorCube μ),
      DiscreteCard.card_eq hν, hdSC, max_eq_right hνκ]
  have hw : weight (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) = μ := by
    rw [weight_prod, DiscreteCard.weight_eq hν, hwSC, max_eq_right (hνκ.trans hκμ)]
  have hL : lindelofDegree (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) = ν := by
    rw [lindelofDegree_prod_discrete_left (DiscreteCard ν) (SigmaZero κ × CantorCube μ),
      DiscreteCard.card_eq hν, hLSC, max_eq_left hν]
  have hχ : character (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) = μ := by
    rw [character_prod, DiscreteCard.character_eq ν, hχSC, max_eq_right hμ0]
  have hcard : card (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) = (2 : Cardinal.{u}) ^ μ := by
    rw [card_prod, DiscreteCard.card_eq hν, hcardSC,
      max_eq_right ((hνκ.trans hκμ).trans (Cardinal.cantor μ).le)]
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- `PixleyRoy (CantorCube κ) ⊕ FortCard κ` fixes `c` and `χ` to exactly `κ`, yielding
`![κ, 2 ^ κ, 2 ^ κ, 2 ^ κ, κ, 2 ^ κ]`. -/
theorem classicSixVec_pixleyRoy_cantor_sum_fort {κ : Cardinal.{u}}
    (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    classicSixVec (PixleyRoy (CantorCube κ) ⊕ FortCard κ) =
      ![κ, (2 : Cardinal.{u}) ^ κ, (2 : Cardinal.{u}) ^ κ, (2 : Cardinal.{u}) ^ κ,
        κ, (2 : Cardinal.{u}) ^ κ] := by
  have : Infinite (CantorCube κ) := CantorCube.infinite hκ
  have : Infinite (PixleyRoy (CantorCube κ)) := PixleyRoy.infinite
  have : Infinite (FortCard κ) := FortCard.infinite hκ
  have hκ2κ : κ ≤ (2 : Cardinal.{u}) ^ κ := (Cardinal.cantor κ).le
  have hwc : weight (CantorCube κ) ≤ card (CantorCube κ) := by
    rw [CantorCube.weight_eq hκ, CantorCube.card_eq hκ]; exact hκ2κ
  have hc : cellularity (PixleyRoy (CantorCube κ) ⊕ FortCard κ) = κ := by
    rw [cellularity_sum, FortCard.cellularity_eq hκ]
    exact max_eq_right (PixleyRoy.cellularity_le.trans (CantorCube.weight_eq hκ).le)
  have hd : density (PixleyRoy (CantorCube κ) ⊕ FortCard κ) = (2 : Cardinal.{u}) ^ κ := by
    rw [density_sum, PixleyRoy.density_eq, CantorCube.card_eq hκ, FortCard.density_eq hκ,
      max_eq_left hκ2κ]
  have hw : weight (PixleyRoy (CantorCube κ) ⊕ FortCard κ) = (2 : Cardinal.{u}) ^ κ := by
    rw [weight_sum, PixleyRoy.weight_eq_of_weight_le_card hwc, CantorCube.card_eq hκ,
      FortCard.weight_eq hκ, max_eq_left hκ2κ]
  have hL : lindelofDegree (PixleyRoy (CantorCube κ) ⊕ FortCard κ) = (2 : Cardinal.{u}) ^ κ := by
    rw [lindelofDegree_sum, PixleyRoy.lindelofDegree_eq, CantorCube.card_eq hκ,
      FortCard.lindelofDegree_eq κ, max_eq_left (hκ.trans hκ2κ)]
  have hχ : character (PixleyRoy (CantorCube κ) ⊕ FortCard κ) = κ := by
    rw [character_sum, FortCard.character_eq hκ]
    exact max_eq_right (PixleyRoy.character_le.trans (CantorCube.weight_eq hκ).le)
  have hcard : card (PixleyRoy (CantorCube κ) ⊕ FortCard κ) = (2 : Cardinal.{u}) ^ κ := by
    rw [card_sum, PixleyRoy.card_eq, CantorCube.card_eq hκ, FortCard.card_eq hκ, max_eq_left hκ2κ]
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- `AlexandroffDup (CantorCube κ)` has exact vector
`![2 ^ κ, 2 ^ κ, 2 ^ κ, ℵ₀, κ, 2 ^ κ]`. -/
theorem classicSixVec_alexandroffDup_cantor {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    classicSixVec (AlexandroffDup (CantorCube κ)) =
      ![(2 : Cardinal.{u}) ^ κ, (2 : Cardinal.{u}) ^ κ, (2 : Cardinal.{u}) ^ κ,
        (ℵ₀ : Cardinal.{u}), κ, (2 : Cardinal.{u}) ^ κ] := by
  have : Infinite (CantorCube κ) := CantorCube.infinite hκ
  ext i; fin_cases i <;>
    simp [classicSixVec, AlexandroffDup.cellularity_eq, AlexandroffDup.density_eq,
      AlexandroffDup.weight_eq, AlexandroffDup.lindelofDegree_eq, AlexandroffDup.character_eq,
      AlexandroffDup.card_eq, CantorCube.card_eq hκ, CantorCube.weight_eq hκ,
      CantorCube.lindelofDegree_eq κ, CantorCube.character_eq hκ,
      max_eq_left (Cardinal.cantor κ).le]

/-- `AlexandroffDup (SubspaceCantor κ hκ₂)` has exact vector `![κ, κ, κ, ℵ₀, ℵ₀, κ]` for
`ℵ₀ ≤ κ ≤ 𝔠`. -/
theorem classicSixVec_alexandroffDup_subspaceCantor {κ : Cardinal.{u}}
    (hκ₁ : (ℵ₀ : Cardinal.{u}) ≤ κ) (hκ₂ : κ ≤ (𝔠 : Cardinal.{u})) :
    classicSixVec (AlexandroffDup (SubspaceCantor κ hκ₂)) =
      ![κ, κ, κ, (ℵ₀ : Cardinal.{u}), (ℵ₀ : Cardinal.{u}), κ] := by
  have : Infinite (SubspaceCantor κ hκ₂) := SubspaceCantor.infinite hκ₁ hκ₂
  ext i; fin_cases i <;>
    simp [classicSixVec, AlexandroffDup.cellularity_eq, AlexandroffDup.density_eq,
      AlexandroffDup.weight_eq, AlexandroffDup.lindelofDegree_eq, AlexandroffDup.character_eq,
      AlexandroffDup.card_eq, SubspaceCantor.card_eq hκ₁ hκ₂, SubspaceCantor.weight_eq hκ₂,
      SubspaceCantor.lindelofDegree_eq hκ₂, SubspaceCantor.character_eq hκ₂,
      max_eq_left hκ₁]

/-- `PixleyRoy (SubspaceCantor κ hκ₂)` has exact vector `![ℵ₀, κ, κ, κ, ℵ₀, κ]` for
`ℵ₀ ≤ κ ≤ 𝔠`. -/
theorem classicSixVec_pixleyRoy_subspaceCantor {κ : Cardinal.{u}}
    (hκ₁ : (ℵ₀ : Cardinal.{u}) ≤ κ) (hκ₂ : κ ≤ (𝔠 : Cardinal.{u})) :
    classicSixVec (PixleyRoy (SubspaceCantor κ hκ₂)) =
      ![(ℵ₀ : Cardinal.{u}), κ, κ, κ, (ℵ₀ : Cardinal.{u}), κ] := by
  have : Infinite (SubspaceCantor κ hκ₂) := SubspaceCantor.infinite hκ₁ hκ₂
  have hwc : weight (SubspaceCantor κ hκ₂) ≤ card (SubspaceCantor κ hκ₂) := by
    rw [SubspaceCantor.weight_eq hκ₂, SubspaceCantor.card_eq hκ₁ hκ₂]; exact hκ₁
  have hc : cellularity (PixleyRoy (SubspaceCantor κ hκ₂)) = (ℵ₀ : Cardinal.{u}) :=
    le_antisymm (PixleyRoy.cellularity_le.trans (SubspaceCantor.weight_eq hκ₂).le)
      (aleph0_le_cellularity _)
  have hχ : character (PixleyRoy (SubspaceCantor κ hκ₂)) = (ℵ₀ : Cardinal.{u}) :=
    le_antisymm (PixleyRoy.character_le.trans (SubspaceCantor.weight_eq hκ₂).le)
      (aleph0_le_character _)
  ext i; fin_cases i <;>
    simp [classicSixVec, hc, hχ, PixleyRoy.density_eq, PixleyRoy.weight_eq_of_weight_le_card hwc,
      PixleyRoy.lindelofDegree_eq, PixleyRoy.card_eq, SubspaceCantor.card_eq hκ₁ hκ₂]

end CompositeVectors

end TopologyByExample.Cardinals
