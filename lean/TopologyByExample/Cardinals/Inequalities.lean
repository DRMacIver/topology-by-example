/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic

/-!
# Fundamental ZFC inequalities among topological cardinal functions

This module proves the core ZFC inequality web (both linear order bounds and classical
exponential bounds) for topological cardinal functions, together with their corollaries at `ℵ₀`
and `𝔠 = 2 ^ ℵ₀` and under `CH` / `GCH`.

## Main results

* **Elementary ZFC Hasse web:**
  * `cellularity_le_density`, `density_le_piWeight`, `piWeight_le_weight`, `density_le_weight`.
  * `density_le_networkWeight`, `networkWeight_le_weight`, `networkWeight_le_card`.
  * `lindelofDegree_le_networkWeight`, `lindelofDegree_le_weight`, `lindelofDegree_le_card`.
  * `character_le_weight`, `piCharacter_le_character`, `piCharacter_le_piWeight`,
    `tightness_le_character`.
  * `pseudocharacter_le_character` (`T₁`), `pseudocharacter_le_card` (`T₁`),
    `pseudocharacter_le_hereditaryLindelof` (`T₂`).
  * `extent_le_lindelofDegree`, `extent_le_spread`, `cellularity_le_spread`,
    `density_le_hereditaryDensity`, `lindelofDegree_le_hereditaryLindelof`,
    `spread_le_hereditaryDensity`, `spread_le_hereditaryLindelof`,
    `hereditaryDensity_le_weight`, `hereditaryLindelof_le_weight`,
    `hereditaryDensity_le_card`, `hereditaryLindelof_le_card`.
* **The join law:**
  * `weight_le_max_card_character`: `w(X) ≤ max (card X) (character X)` for every space `X`.
* **Flagship exponential ZFC theorems:**
  * `card_le_two_pow_weight` (`T₀`): `|X| ≤ 2 ^ w(X)`.
  * `weight_le_two_pow_card`: `w(X) ≤ 2 ^ |X|`.
  * `weight_le_two_pow_density` (`T₃`): `w(X) ≤ 2 ^ d(X)`.
  * `card_le_density_pow_character` (Pospíšil, `T₂`): `|X| ≤ d(X) ^ χ(X)`.
  * `card_le_two_pow_two_pow_density` (Pospíšil, `T₂`): `|X| ≤ 2 ^ (2 ^ d(X))`.
  * `card_le_two_pow_character_mul_lindelofDegree` (Arhangel'skiĭ 1969, `T₂`):
    `|X| ≤ 2 ^ (χ(X) * L(X))`.
  * `card_le_two_pow_cellularity_mul_character` (Hajnal–Juhász 1967, `T₂`):
    `|X| ≤ 2 ^ (c(X) * χ(X))`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal Filter Function

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### Helper cardinal arithmetic lemmas -/

private theorem mk_iUnion_le_mul {ι : Type u} {α : Type u} (f : ι → Set α)
    {κ : Cardinal.{u}} (hκ : ∀ i, #(f i) ≤ κ) :
    #(⋃ i, f i) ≤ #ι * κ := by
  let g : (Σ i : ι, f i) → ⋃ i, f i :=
    fun p ↦ ⟨p.2.val, mem_iUnion.mpr ⟨p.1, p.2.property⟩⟩
  have hsurj : Surjective g := by
    rintro ⟨a, ha⟩
    rcases mem_iUnion.mp ha with ⟨i, hi⟩
    exact ⟨⟨i, ⟨a, hi⟩⟩, rfl⟩
  calc
    #(⋃ i, f i) ≤ #(Σ i : ι, f i) := Cardinal.mk_le_of_surjective hsurj
    _ = Cardinal.sum (fun i : ι ↦ #(f i)) := Cardinal.mk_sigma _
    _ ≤ Cardinal.sum (fun _ : ι ↦ κ) := Cardinal.sum_le_sum _ _ hκ
    _ = #ι * κ := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]

private theorem mul_le_max_of_aleph0_le {a b : Cardinal.{u}}
    (ha : (ℵ₀ : Cardinal.{u}) ≤ a) (hb : (ℵ₀ : Cardinal.{u}) ≤ b) :
    a * b = max a b :=
  Cardinal.mul_eq_max ha hb

private theorem two_pow_pow_le {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    ((2 : Cardinal.{u}) ^ κ) ^ κ = 2 ^ κ := by
  rw [← Cardinal.power_mul, Cardinal.mul_eq_self hκ]

private theorem exists_surjective_of_le_mk {α β : Type u} [Nonempty β] (h : #β ≤ #α) :
    ∃ g : α → β, Surjective g := by
  obtain ⟨f⟩ := Cardinal.lift_mk_le.{u, u}.mp (Cardinal.lift_le.mpr h)
  exact ⟨Function.invFun f, Function.invFun_surjective f.injective⟩

private theorem mk_setOf_le_card {α : Type u} {κ : Cardinal.{u}}
    (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) (hα : #α ≤ (2 : Cardinal.{u}) ^ κ) :
    #{S : Set α | #S ≤ κ} ≤ (2 : Cardinal.{u}) ^ κ := by
  let φ : (κ.out → Option α) → Set α := fun f ↦ {a : α | ∃ i : κ.out, f i = some a}
  have hsub : {S : Set α | #S ≤ κ} ⊆ range φ := by
    intro S hS
    by_cases hne : S.Nonempty
    · have hle : #S ≤ #κ.out := by rwa [Cardinal.mk_out]
      have : Nonempty S := hne.to_subtype
      obtain ⟨g, hg⟩ := exists_surjective_of_le_mk hle
      refine ⟨fun i ↦ some (g i).val, ?_⟩
      ext a
      simp only [φ, mem_ofPred_eq, Option.some.injEq]
      constructor
      · rintro ⟨i, rfl⟩; exact (g i).property
      · intro ha
        obtain ⟨i, hi⟩ := hg ⟨a, ha⟩
        exact ⟨i, congrArg Subtype.val hi⟩
    · rw [Set.not_nonempty_iff_eq_empty] at hne
      subst hne
      refine ⟨fun _ ↦ none, ?_⟩
      ext a
      simp only [reduceCtorEq, exists_false, ofPred_false, mem_empty_iff_false, φ]
  have hopt : #(Option α) ≤ (2 : Cardinal.{u}) ^ κ := by
    rw [Cardinal.mk_option]
    have h1 : (1 : Cardinal.{u}) ≤ (2 : Cardinal.{u}) ^ κ :=
      Cardinal.one_le_iff_ne_zero.mpr (Cardinal.power_ne_zero _ (by norm_num))
    calc
      #α + 1 ≤ 2 ^ κ + 2 ^ κ := add_le_add hα h1
      _ = 2 ^ κ := Cardinal.add_eq_self (hκ.trans (Cardinal.cantor κ).le)
  calc
    #{S : Set α | #S ≤ κ} ≤ #(range φ) := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ #(κ.out → Option α) := Cardinal.mk_range_le
    _ = #(Option α) ^ #κ.out := by rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
    _ = #(Option α) ^ κ := by rw [Cardinal.mk_out]
    _ ≤ (2 ^ κ) ^ κ := Cardinal.power_le_power_right hopt
    _ = 2 ^ κ := two_pow_pow_le hκ

/-! ### Elementary ZFC Hasse web -/

/-- `c(X) ≤ d(X)`. -/
theorem cellularity_le_density (X : Type u) [TopologicalSpace X] :
    cellularity X ≤ density X := by
  rw [cellularity_le_iff (aleph0_le_density X)]
  intro U hopen hdisj
  obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density X
  have hmeet : ∀ u : U, ∃ d : D, d.val ∈ u.val := by
    intro u
    obtain ⟨x, hxD, hxu⟩ := hD.inter_open_nonempty u.val (hopen u.val u.property).1
      (hopen u.val u.property).2
    exact ⟨⟨x, hxu⟩, hxD⟩
  choose f hf using hmeet
  have hinj : Injective f := by
    intro u₁ u₂ h
    by_contra hne
    have hne' : u₁.val ≠ u₂.val := fun h' ↦ hne (Subtype.ext h')
    have hd := hdisj u₁.property u₂.property hne'
    have h1 : (f u₁).val ∈ u₁.val := hf u₁
    have h2 : (f u₁).val ∈ u₂.val := h ▸ hf u₂
    exact Set.disjoint_left.mp hd h1 h2
  exact (Cardinal.mk_le_of_injective hinj).trans hDcard

/-- `d(X) ≤ πw(X)`. -/
theorem density_le_piWeight (X : Type u) [TopologicalSpace X] :
    density X ≤ piWeight X := by
  rw [density_le_iff (aleph0_le_piWeight X)]
  obtain ⟨B, ⟨hBopen, hBpi⟩, hBcard⟩ := exists_piBase_mk_le_piWeight X
  choose f hf using fun b : B ↦ (hBopen b.val b.property).2
  refine ⟨range f, ?_, (Cardinal.mk_range_le).trans hBcard⟩
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨b, hbB, hbU⟩ := hBpi U hU hne
  exact ⟨f ⟨b, hbB⟩, hbU (hf ⟨b, hbB⟩), ⟨⟨b, hbB⟩, rfl⟩⟩

/-- `πw(X) ≤ w(X)`. -/
theorem piWeight_le_weight (X : Type u) [TopologicalSpace X] :
    piWeight X ≤ weight X := by
  rw [piWeight_le_iff (aleph0_le_weight X)]
  obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight X
  refine ⟨{b ∈ B | b.Nonempty}, ⟨?_, ?_⟩,
    (Cardinal.mk_le_mk_of_subset (s := {b ∈ B | b.Nonempty}) (t := B) fun _ h ↦ h.1).trans hBcard⟩
  · rintro b ⟨hbB, hne⟩
    exact ⟨hB.isOpen hbB, hne⟩
  · intro U hU ⟨x, hxU⟩
    obtain ⟨b, hbB, hxb, hbU⟩ := hB.exists_subset_of_mem_open hxU hU
    exact ⟨b, ⟨hbB, ⟨x, hxb⟩⟩, hbU⟩

/-- `d(X) ≤ w(X)`. -/
theorem density_le_weight (X : Type u) [TopologicalSpace X] :
    density X ≤ weight X :=
  (density_le_piWeight X).trans (piWeight_le_weight X)

/-- `d(X) ≤ nw(X)`. -/
theorem density_le_networkWeight (X : Type u) [TopologicalSpace X] :
    density X ≤ networkWeight X := by
  rw [density_le_iff (aleph0_le_networkWeight X)]
  obtain ⟨N, hN, hNcard⟩ := exists_network_mk_le_networkWeight X
  let N' : Set (Set X) := {A ∈ N | A.Nonempty}
  choose f hf using fun a : N' ↦ a.property.2
  refine ⟨range f, ?_, (Cardinal.mk_range_le).trans
    ((Cardinal.mk_le_mk_of_subset (s := N') (t := N) fun _ h ↦ h.1).trans hNcard)⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hxU⟩
  obtain ⟨A, hAN, hxA, hAU⟩ := hN x U hU hxU
  have hmem : A ∈ N' := ⟨hAN, ⟨x, hxA⟩⟩
  exact ⟨f ⟨A, hmem⟩, hAU (hf ⟨A, hmem⟩), ⟨⟨A, hmem⟩, rfl⟩⟩

/-- `nw(X) ≤ w(X)`. -/
theorem networkWeight_le_weight (X : Type u) [TopologicalSpace X] :
    networkWeight X ≤ weight X := by
  rw [networkWeight_le_iff (aleph0_le_weight X)]
  obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight X
  exact ⟨B, fun x U hU hxU ↦ hB.exists_subset_of_mem_open hxU hU, hBcard⟩

/-- `nw(X) ≤ |X|`. -/
theorem networkWeight_le_card (X : Type u) [TopologicalSpace X] :
    networkWeight X ≤ card X := by
  rw [networkWeight_le_iff (aleph0_le_card X)]
  refine ⟨(fun x : X ↦ ({x} : Set X)) '' Set.univ, ?_, ?_⟩
  · intro x U _ hxU
    exact ⟨{x}, ⟨x, mem_univ x, rfl⟩, rfl, singleton_subset_iff.mpr hxU⟩
  · exact (Cardinal.mk_image_le).trans (by rw [Cardinal.mk_univ]; exact mk_le_card X)

/-- `d(X) ≤ |X|`. -/
theorem density_le_card (X : Type u) [TopologicalSpace X] :
    density X ≤ card X :=
  (density_le_networkWeight X).trans (networkWeight_le_card X)

/-- `c(X) ≤ |X|`. -/
theorem cellularity_le_card (X : Type u) [TopologicalSpace X] :
    cellularity X ≤ card X :=
  (cellularity_le_density X).trans (density_le_card X)

/-- `L(X) ≤ nw(X)`. -/
theorem lindelofDegree_le_networkWeight (X : Type u) [TopologicalSpace X] :
    lindelofDegree X ≤ networkWeight X := by
  rw [lindelofDegree_le_iff (aleph0_le_networkWeight X)]
  obtain ⟨N, hN, hNcard⟩ := exists_network_mk_le_networkWeight X
  intro U hopen hcov
  let N₀ : Set (Set X) := {A ∈ N | ∃ u ∈ U, A ⊆ u}
  choose g hgU hgSub using fun a : N₀ ↦ a.property.2
  refine ⟨range g, ?_, (Cardinal.mk_range_le).trans
    ((Cardinal.mk_le_mk_of_subset (s := N₀) (t := N) fun _ h ↦ h.1).trans hNcard), ?_⟩
  · rintro _ ⟨a, rfl⟩; exact hgU a
  · ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    have hx : x ∈ ⋃₀ U := by rw [hcov]; trivial
    rcases mem_sUnion.mp hx with ⟨u, huU, hxu⟩
    obtain ⟨A, hAN, hxA, hAu⟩ := hN x u (hopen u huU) hxu
    have hmem : A ∈ N₀ := ⟨hAN, ⟨u, huU, hAu⟩⟩
    exact ⟨g ⟨A, hmem⟩, ⟨⟨A, hmem⟩, rfl⟩, hgSub ⟨A, hmem⟩ hxA⟩

/-- `L(X) ≤ w(X)`. -/
theorem lindelofDegree_le_weight (X : Type u) [TopologicalSpace X] :
    lindelofDegree X ≤ weight X :=
  (lindelofDegree_le_networkWeight X).trans (networkWeight_le_weight X)

/-- `L(X) ≤ |X|`. -/
theorem lindelofDegree_le_card (X : Type u) [TopologicalSpace X] :
    lindelofDegree X ≤ card X :=
  (lindelofDegree_le_networkWeight X).trans (networkWeight_le_card X)

/-- `χ(X) ≤ w(X)`. -/
theorem character_le_weight (X : Type u) [TopologicalSpace X] :
    character X ≤ weight X := by
  rw [character_le_iff (aleph0_le_weight X)]
  obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight X
  intro x
  refine ⟨{b ∈ B | x ∈ b}, ?_, ?_,
    (Cardinal.mk_le_mk_of_subset (s := {b ∈ B | x ∈ b}) (t := B) fun _ h ↦ h.1).trans hBcard⟩
  · rintro b ⟨hbB, hxb⟩; exact ⟨hB.isOpen hbB, hxb⟩
  · intro U hU hxU
    obtain ⟨b, hbB, hxb, hbU⟩ := hB.exists_subset_of_mem_open hxU hU
    exact ⟨b, ⟨hbB, hxb⟩, hbU⟩

/-- `πχ(X) ≤ χ(X)`. -/
theorem piCharacter_le_character (X : Type u) [TopologicalSpace X] :
    piCharacter X ≤ character X := by
  refine max_le (aleph0_le_character X) (ciSup_le' fun x ↦ ?_)
  obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
  have hle : localPiCharacter X x ≤ #B :=
    csInf_le (OrderBot.bddBelow _)
      ⟨B, fun b hb ↦ ⟨(hopen b hb).1, ⟨x, (hopen b hb).2⟩⟩, hbase, rfl⟩
  exact hle.trans (hcard.symm ▸ localCharacter_le_character x)

/-- `πχ(X) ≤ πw(X)`. -/
theorem piCharacter_le_piWeight (X : Type u) [TopologicalSpace X] :
    piCharacter X ≤ piWeight X := by
  refine max_le (aleph0_le_piWeight X) (ciSup_le' fun x ↦ ?_)
  obtain ⟨B, ⟨hBopen, hBpi⟩, hBcard⟩ := exists_piBase_mk_le_piWeight X
  have hle : localPiCharacter X x ≤ #B :=
    csInf_le (OrderBot.bddBelow _)
      ⟨B, hBopen, fun U hU hxU ↦ hBpi U hU ⟨x, hxU⟩, rfl⟩
  exact hle.trans hBcard

/-- `t(X) ≤ χ(X)`. -/
theorem tightness_le_character (X : Type u) [TopologicalSpace X] :
    tightness X ≤ character X := by
  rw [tightness_le_iff (aleph0_le_character X)]
  intro A x hx
  obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
  have hmeet : ∀ b : B, ∃ a : X, a ∈ b.val ∩ A := by
    intro b
    exact mem_closure_iff.mp hx b.val (hopen b.val b.property).1 (hopen b.val b.property).2
  choose f hf using hmeet
  refine ⟨range f, ?_, ?_, ?_⟩
  · rintro _ ⟨b, rfl⟩; exact (hf b).2
  · exact (Cardinal.mk_range_le).trans (hcard.symm ▸ localCharacter_le_character x)
  · rw [mem_closure_iff]
    intro U hU hxU
    obtain ⟨b, hbB, hbU⟩ := hbase U hU hxU
    exact ⟨f ⟨b, hbB⟩, hbU (hf ⟨b, hbB⟩).1, ⟨⟨b, hbB⟩, rfl⟩⟩

/-- On a `T₁` space, `ψ(X) ≤ χ(X)`. -/
theorem pseudocharacter_le_character (X : Type u) [TopologicalSpace X] [T1Space X] :
    pseudocharacter X ≤ character X := by
  refine max_le (aleph0_le_character X) (ciSup_le' fun x ↦ ?_)
  obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
  have hinter : ⋂₀ B = {x} := by
    ext y
    simp only [mem_sInter, mem_singleton_iff]
    constructor
    · intro hy
      by_contra hne
      have hopenC : IsOpen ({y}ᶜ : Set X) := isClosed_singleton.isOpen_compl
      obtain ⟨b, hbB, hbsub⟩ := hbase {y}ᶜ hopenC (Ne.symm hne)
      exact hbsub (hy b hbB) rfl
    · rintro rfl b hb
      exact (hopen b hb).2
  have hle : localPseudocharacter X x ≤ #B :=
    csInf_le (OrderBot.bddBelow _) ⟨B, fun b hb ↦ (hopen b hb).1, hinter, rfl⟩
  exact hle.trans (hcard.symm ▸ localCharacter_le_character x)

/-- On a `T₁` space, `ψ(X) ≤ |X|`. -/
theorem pseudocharacter_le_card (X : Type u) [TopologicalSpace X] [T1Space X] :
    pseudocharacter X ≤ card X := by
  refine max_le (aleph0_le_card X) (ciSup_le' fun x ↦ ?_)
  let U : Set (Set X) := (fun y : X ↦ ({y}ᶜ : Set X)) '' ({x}ᶜ : Set X)
  have hopen : ∀ u ∈ U, IsOpen u := by
    rintro _ ⟨y, -, rfl⟩; exact isClosed_singleton.isOpen_compl
  have hinter : ⋂₀ U = {x} := by
    ext z
    simp only [mem_sInter, mem_singleton_iff, U, mem_image, mem_compl_iff]
    constructor
    · intro hz
      by_contra hne
      exact hz {z}ᶜ ⟨z, hne, rfl⟩ rfl
    · rintro rfl _ ⟨y, hyx, rfl⟩
      exact fun h ↦ hyx h.symm
  have hle : localPseudocharacter X x ≤ #U :=
    csInf_le (OrderBot.bddBelow _) ⟨U, hopen, hinter, rfl⟩
  calc
    localPseudocharacter X x ≤ #U := hle
    _ ≤ #({x}ᶜ : Set X) := Cardinal.mk_image_le
    _ ≤ #X := Cardinal.mk_set_le _
    _ ≤ card X := mk_le_card X

/-- `e(X) ≤ s(X)`. -/
theorem extent_le_spread (X : Type u) [TopologicalSpace X] :
    extent X ≤ spread X := by
  refine max_le (aleph0_le_spread X) (csSup_le ⟨0, ∅, isClosed_empty, inferInstance, by simp⟩ ?_)
  rintro κ ⟨D, -, hdisc, rfl⟩
  have hbdd : BddAbove {μ : Cardinal.{u} | ∃ E : Set X, DiscreteTopology E ∧ #E = μ} :=
    ⟨#X, by rintro _ ⟨E, -, rfl⟩; exact Cardinal.mk_set_le E⟩
  exact (le_csSup hbdd ⟨D, hdisc, rfl⟩).trans (le_max_right _ _)

/-- `e(X) ≤ L(X)`. -/
theorem extent_le_lindelofDegree (X : Type u) [TopologicalSpace X] :
    extent X ≤ lindelofDegree X := by
  refine max_le (aleph0_le_lindelofDegree X)
    (csSup_le ⟨0, ∅, isClosed_empty, inferInstance, by simp⟩ ?_)
  rintro κ ⟨D, hclosed, hdisc, rfl⟩
  have hiso : ∀ d : D, ∃ U : Set X, IsOpen U ∧ U ∩ D = {d.val} := by
    intro d
    have hopen : IsOpen ({d} : Set D) := isOpen_discrete {d}
    rcases isOpen_induced_iff.mp hopen with ⟨U, hUopen, hUeq⟩
    refine ⟨U, hUopen, ?_⟩
    ext x
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hxU, hxD⟩
      have : (⟨x, hxD⟩ : D) ∈ ({d} : Set D) := by
        rw [← hUeq]; exact hxU
      exact congrArg Subtype.val this
    · rintro rfl
      have : d ∈ Subtype.val ⁻¹' U := by rw [hUeq]; rfl
      exact ⟨this, d.property⟩
  choose f hfopen hfeq using hiso
  let 𝒰 : Set (Set X) := insert Dᶜ (range f)
  have h𝒰open : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨d, rfl⟩)
    · exact hclosed.isOpen_compl
    · exact hfopen d
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by
    ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hxD : x ∈ D
    · refine ⟨f ⟨x, hxD⟩, mem_insert_of_mem _ ⟨⟨x, hxD⟩, rfl⟩, ?_⟩
      have : x ∈ f ⟨x, hxD⟩ ∩ D := by rw [hfeq ⟨x, hxD⟩]; rfl
      exact this.1
    · exact ⟨Dᶜ, mem_insert _ _, hxD⟩
  obtain ⟨V, hVsub, hVcard, hVcov⟩ := exists_subcover_mk_le_lindelofDegree h𝒰open h𝒰cov
  have hDsub : ∀ d : D, f d ∈ V := by
    intro d
    have hd : d.val ∈ ⋃₀ V := by rw [hVcov]; trivial
    rcases mem_sUnion.mp hd with ⟨v, hvV, hdv⟩
    rcases hVsub hvV with rfl | ⟨d', rfl⟩
    · exact absurd d.property hdv
    · have : d.val ∈ f d' ∩ D := ⟨hdv, d.property⟩
      rw [hfeq d'] at this
      have heq : d = d' := Subtype.ext this
      rwa [heq]
  have hinj : Injective f := by
    intro d₁ d₂ h
    have h1 : d₁.val ∈ f d₁ ∩ D := by rw [hfeq d₁]; rfl
    rw [h, hfeq d₂] at h1
    exact Subtype.ext h1
  have hinj' : Injective (fun d : D ↦ (⟨f d, hDsub d⟩ : V)) :=
    fun _ _ h ↦ hinj (congrArg Subtype.val h)
  exact (Cardinal.mk_le_of_injective hinj').trans hVcard

/-- `c(X) ≤ s(X)`. -/
theorem cellularity_le_spread (X : Type u) [TopologicalSpace X] :
    cellularity X ≤ spread X := by
  rw [cellularity_le_iff (aleph0_le_spread X)]
  intro U hopen hdisj
  choose f hf using fun u : U ↦ (hopen u.val u.property).2
  have hinj : Injective f := by
    intro u₁ u₂ h
    by_contra hne
    have hd := hdisj u₁.property u₂.property (fun h' ↦ hne (Subtype.ext h'))
    exact Set.disjoint_left.mp hd (hf u₁) (h ▸ hf u₂)
  have hdisc : DiscreteTopology (range f) := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨x, u, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨u.val, (hopen u.val u.property).1, ?_⟩
    ext ⟨y, v, rfl⟩
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · intro hyu
      by_contra hne
      have hne' : v ≠ u := fun h ↦ hne (Subtype.ext (congrArg f h))
      have hd := hdisj v.property u.property (fun h' ↦ hne' (Subtype.ext h'))
      exact Set.disjoint_left.mp hd (hf v) hyu
    · intro h
      have hvu : v = u := hinj (congrArg Subtype.val h)
      exact hvu ▸ hf u
  have hbdd : BddAbove {μ : Cardinal.{u} | ∃ E : Set X, DiscreteTopology E ∧ #E = μ} :=
    ⟨#X, by rintro _ ⟨E, -, rfl⟩; exact Cardinal.mk_set_le E⟩
  calc
    #U = #(range f) := (Cardinal.mk_range_eq f hinj).symm
    _ ≤ spread X := (le_csSup hbdd ⟨range f, hdisc, rfl⟩).trans (le_max_right _ _)

/-- `d(X) ≤ hd(X)`. -/
theorem density_le_hereditaryDensity (X : Type u) [TopologicalSpace X] :
    density X ≤ hereditaryDensity X := by
  have hbdd : BddAbove (range fun Z : Set X ↦ density Z) :=
    ⟨max (ℵ₀ : Cardinal.{u}) #X, by
      rintro _ ⟨Z, rfl⟩
      exact (density_le_of_dense dense_univ).trans
        (max_le_max_left _ (Cardinal.mk_univ.symm ▸ Cardinal.mk_set_le Z))⟩
  have huniv : density (Set.univ : Set X) = density X :=
    density_homeomorph (Homeomorph.Set.univ X)
  rw [← huniv]
  exact (le_ciSup hbdd Set.univ).trans (le_max_right _ _)

/-- `L(X) ≤ hL(X)`. -/
theorem lindelofDegree_le_hereditaryLindelof (X : Type u) [TopologicalSpace X] :
    lindelofDegree X ≤ hereditaryLindelof X := by
  have hbdd : BddAbove (range fun Z : Set X ↦ lindelofDegree Z) :=
    ⟨max (ℵ₀ : Cardinal.{u}) #X, by
      rintro _ ⟨Z, rfl⟩
      exact (lindelofDegree_le_card Z).trans (max_le_max_left _ (Cardinal.mk_set_le Z))⟩
  have huniv : lindelofDegree (Set.univ : Set X) = lindelofDegree X :=
    lindelofDegree_homeomorph (Homeomorph.Set.univ X)
  rw [← huniv]
  exact (le_ciSup hbdd Set.univ).trans (le_max_right _ _)

/-- `s(X) ≤ hd(X)`. -/
theorem spread_le_hereditaryDensity (X : Type u) [TopologicalSpace X] :
    spread X ≤ hereditaryDensity X := by
  have hbdd : BddAbove (range fun Z : Set X ↦ density Z) :=
    ⟨max (ℵ₀ : Cardinal.{u}) #X, by
      rintro _ ⟨Z, rfl⟩
      exact (density_le_of_dense dense_univ).trans
        (max_le_max_left _ (Cardinal.mk_univ.symm ▸ Cardinal.mk_set_le Z))⟩
  refine max_le (aleph0_le_hereditaryDensity X)
    (csSup_le ⟨0, ∅, inferInstance, by simp⟩ ?_)
  rintro κ ⟨D, hdisc, rfl⟩
  have hDdens : #D ≤ density D := by
    obtain ⟨E, hEdense, hEcard⟩ := exists_dense_mk_le_density D
    have hEuniv : E = Set.univ := by
      ext x
      simp only [mem_univ, iff_true]
      obtain ⟨y, hyE, hyx⟩ := hEdense.inter_open_nonempty {x} (isOpen_discrete {x}) ⟨x, rfl⟩
      rwa [mem_singleton_iff.mp hyE] at hyx
    rw [hEuniv, Cardinal.mk_univ] at hEcard
    exact hEcard
  exact hDdens.trans ((le_ciSup hbdd D).trans (le_max_right _ _))

/-- `s(X) ≤ hL(X)`. -/
theorem spread_le_hereditaryLindelof (X : Type u) [TopologicalSpace X] :
    spread X ≤ hereditaryLindelof X := by
  have hbdd : BddAbove (range fun Z : Set X ↦ lindelofDegree Z) :=
    ⟨max (ℵ₀ : Cardinal.{u}) #X, by
      rintro _ ⟨Z, rfl⟩
      exact (lindelofDegree_le_card Z).trans (max_le_max_left _ (Cardinal.mk_set_le Z))⟩
  refine max_le (aleph0_le_hereditaryLindelof X)
    (csSup_le ⟨0, ∅, inferInstance, by simp⟩ ?_)
  rintro κ ⟨D, hdisc, rfl⟩
  have hDlind : #D ≤ lindelofDegree D := by
    let 𝒰 : Set (Set D) := (fun d : D ↦ ({d} : Set D)) '' Set.univ
    have hopen : ∀ u ∈ 𝒰, IsOpen u := by rintro _ ⟨d, -, rfl⟩; exact isOpen_discrete {d}
    have hcov : ⋃₀ 𝒰 = Set.univ := by
      ext d; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨{d}, ⟨d, mem_univ d, rfl⟩, rfl⟩⟩
    obtain ⟨V, hVsub, hVcard, hVcov⟩ := exists_subcover_mk_le_lindelofDegree hopen hcov
    have hmem : ∀ d : D, ({d} : Set D) ∈ V := by
      intro d
      have hd : d ∈ ⋃₀ V := by rw [hVcov]; trivial
      rcases mem_sUnion.mp hd with ⟨v, hvV, hdv⟩
      rcases hVsub hvV with ⟨d', -, rfl⟩
      rwa [mem_singleton_iff.mp hdv]
    have hinj : Injective (fun d : D ↦ (⟨{d}, hmem d⟩ : V)) :=
      fun _ _ h ↦ singleton_injective (congrArg Subtype.val h)
    exact (Cardinal.mk_le_of_injective hinj).trans hVcard
  exact hDlind.trans ((le_ciSup hbdd D).trans (le_max_right _ _))

/-- Weight is monotone on subspaces: `w(Y) ≤ w(X)` for every `Y : Set X`. -/
theorem weight_subtype_le (Y : Set X) : weight Y ≤ weight X := by
  rw [weight_le_iff (aleph0_le_weight X)]
  obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight X
  refine ⟨(fun U : Set X ↦ (Subtype.val : Y → X) ⁻¹' U) '' B, ?_,
    (Cardinal.mk_image_le).trans hBcard⟩
  exact hB.induced Subtype.val

/-- `hd(X) ≤ w(X)`. -/
theorem hereditaryDensity_le_weight (X : Type u) [TopologicalSpace X] :
    hereditaryDensity X ≤ weight X :=
  max_le (aleph0_le_weight X) (ciSup_le' fun Y ↦ (density_le_weight Y).trans (weight_subtype_le Y))

/-- `hL(X) ≤ w(X)`. -/
theorem hereditaryLindelof_le_weight (X : Type u) [TopologicalSpace X] :
    hereditaryLindelof X ≤ weight X :=
  max_le (aleph0_le_weight X)
    (ciSup_le' fun Y ↦ (lindelofDegree_le_weight Y).trans (weight_subtype_le Y))

/-- `hd(X) ≤ |X|`. -/
theorem hereditaryDensity_le_card (X : Type u) [TopologicalSpace X] :
    hereditaryDensity X ≤ card X :=
  max_le (aleph0_le_card X)
    (ciSup_le' fun Y ↦ (density_le_card Y).trans (max_le_max_left _ (Cardinal.mk_set_le Y)))

/-- `hL(X) ≤ |X|`. -/
theorem hereditaryLindelof_le_card (X : Type u) [TopologicalSpace X] :
    hereditaryLindelof X ≤ card X :=
  max_le (aleph0_le_card X)
    (ciSup_le' fun Y ↦ (lindelofDegree_le_card Y).trans (max_le_max_left _ (Cardinal.mk_set_le Y)))

/-- On a `T₂` space, `ψ(X) ≤ hL(X)`. -/
theorem pseudocharacter_le_hereditaryLindelof (X : Type u) [TopologicalSpace X] [T2Space X] :
    pseudocharacter X ≤ hereditaryLindelof X := by
  have hbdd : BddAbove (range fun Z : Set X ↦ lindelofDegree Z) :=
    ⟨max (ℵ₀ : Cardinal.{u}) #X, by
      rintro _ ⟨Z, rfl⟩
      exact (lindelofDegree_le_card Z).trans (max_le_max_left _ (Cardinal.mk_set_le Z))⟩
  refine max_le (aleph0_le_hereditaryLindelof X) (ciSup_le' fun x ↦ ?_)
  let Y : Set X := {x}ᶜ
  have hsep : ∀ y : Y, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y.val ∈ V ∧ Disjoint U V :=
    fun y ↦ t2_separation (Ne.symm y.property)
  choose U V hUopen hVopen hxU hyV hdisj using hsep
  let 𝒲 : Set (Set Y) := range fun y : Y ↦ (Subtype.val : Y → X) ⁻¹' V y
  have h𝒲open : ∀ w ∈ 𝒲, IsOpen w := by
    rintro _ ⟨y, rfl⟩; exact (hVopen y).preimage continuous_subtypeVal
  have h𝒲cov : ⋃₀ 𝒲 = Set.univ := by
    ext y
    simp only [mem_sUnion, mem_univ, iff_true]
    exact ⟨Subtype.val ⁻¹' V y, ⟨y, rfl⟩, hyV y⟩
  obtain ⟨S, hSsub, hScard, hScov⟩ := exists_subcover_mk_le_lindelofDegree h𝒲open h𝒲cov
  choose g hg using fun s : S ↦ hSsub s.property
  let 𝒰 : Set (Set X) := range fun s : S ↦ U (g s)
  have h𝒰open : ∀ u ∈ 𝒰, IsOpen u := by rintro _ ⟨s, rfl⟩; exact hUopen (g s)
  have h𝒰inter : ⋂₀ 𝒰 = {x} := by
    ext z
    simp only [mem_sInter, mem_singleton_iff, 𝒰, mem_range, forall_exists_index,
      forall_apply_eq_imp_iff]
    constructor
    · intro hz
      by_contra hne
      have hzY : (⟨z, hne⟩ : Y) ∈ ⋃₀ S := by rw [hScov]; trivial
      rcases mem_sUnion.mp hzY with ⟨s, hsS, hzs⟩
      have hzv : z ∈ V (g ⟨s, hsS⟩) := by
        have hgs : (Subtype.val : Y → X) ⁻¹' V (g ⟨s, hsS⟩) = s := hg ⟨s, hsS⟩
        have hmem : (⟨z, hne⟩ : Y) ∈ (Subtype.val : Y → X) ⁻¹' V (g ⟨s, hsS⟩) := hgs.symm ▸ hzs
        exact hmem
      exact Set.disjoint_left.mp (hdisj (g ⟨s, hsS⟩)) (hz ⟨s, hsS⟩) hzv
    · rintro rfl s
      exact hxU (g s)
  have hle : localPseudocharacter X x ≤ #𝒰 :=
    csInf_le (OrderBot.bddBelow _) ⟨𝒰, h𝒰open, h𝒰inter, rfl⟩
  calc
    localPseudocharacter X x ≤ #𝒰 := hle
    _ ≤ #S := Cardinal.mk_range_le
    _ ≤ lindelofDegree Y := hScard
    _ ≤ hereditaryLindelof X := (le_ciSup hbdd Y).trans (le_max_right _ _)

/-! ### The join law `w(X) ≤ max (card X) (character X)` -/

/-- For every topological space `X`, `w(X) ≤ max (card X) (character X)`.
Equivalently, if `card X < weight X`, then `character X = weight X`. -/
theorem weight_le_max_card_character (X : Type u) [TopologicalSpace X] :
    weight X ≤ max (card X) (character X) := by
  have hinf : (ℵ₀ : Cardinal.{u}) ≤ max (card X) (character X) :=
    (aleph0_le_card X).trans (le_max_left _ _)
  rw [weight_le_iff hinf]
  choose B hBopen hBbase hBcard using fun x : X ↦ exists_nhds_basis_mk_eq_localCharacter x
  refine ⟨⋃ x : X, B x, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · intro U hU
      rcases mem_iUnion.mp hU with ⟨x, hx⟩
      exact (hBopen x U hx).1
    · intro x U hxU hU
      obtain ⟨b, hbB, hbU⟩ := hBbase x U hU hxU
      exact ⟨b, mem_iUnion.mpr ⟨x, hbB⟩, (hBopen x b hbB).2, hbU⟩
  · calc
      #(⋃ x : X, B x) ≤ #X * character X :=
        mk_iUnion_le_mul B (fun x ↦ (hBcard x).symm ▸ localCharacter_le_character x)
      _ ≤ card X * character X := mul_le_mul' (mk_le_card X) le_rfl
      _ = max (card X) (character X) :=
        mul_le_max_of_aleph0_le (aleph0_le_card X) (aleph0_le_character X)

/-! ### Flagship exponential ZFC inequalities -/

/-- On a `T₀` space, `|X| ≤ 2 ^ w(X)`. -/
theorem card_le_two_pow_weight (X : Type u) [TopologicalSpace X] [T0Space X] :
    card X ≤ (2 : Cardinal.{u}) ^ weight X := by
  rw [card_le_iff ((aleph0_le_weight X).trans (Cardinal.cantor (weight X)).le)]
  obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight X
  let φ : X → Set B := fun x ↦ {b : B | x ∈ b.val}
  have hinj : Injective φ := by
    intro x y hxy
    apply Inseparable.eq
    rw [inseparable_iff_forall_isOpen]
    intro U hU
    constructor
    · intro hxU
      obtain ⟨b, hbB, hxb, hbU⟩ := hB.exists_subset_of_mem_open hxU hU
      have hmem : (⟨b, hbB⟩ : B) ∈ φ x := hxb
      rw [hxy] at hmem
      exact hbU hmem
    · intro hyU
      obtain ⟨b, hbB, hyb, hbU⟩ := hB.exists_subset_of_mem_open hyU hU
      have hmem : (⟨b, hbB⟩ : B) ∈ φ y := hyb
      rw [← hxy] at hmem
      exact hbU hmem
  calc
    #X ≤ #(Set B) := Cardinal.mk_le_of_injective hinj
    _ = 2 ^ #B := Cardinal.mk_set
    _ ≤ 2 ^ weight X := Cardinal.power_le_power_left (by norm_num) hBcard

/-- For every topological space, `w(X) ≤ 2 ^ |X|`. -/
theorem weight_le_two_pow_card (X : Type u) [TopologicalSpace X] :
    weight X ≤ (2 : Cardinal.{u}) ^ card X := by
  rw [weight_le_iff ((aleph0_le_card X).trans (Cardinal.cantor (card X)).le)]
  refine ⟨{U : Set X | IsOpen U}, isTopologicalBasis_opens, ?_⟩
  calc
    #{U : Set X | IsOpen U} ≤ #(Set X) := Cardinal.mk_set_le _
    _ = 2 ^ #X := Cardinal.mk_set
    _ ≤ 2 ^ card X := Cardinal.power_le_power_left (by norm_num) (mk_le_card X)

/-- On a regular (`T₃`) space, `w(X) ≤ 2 ^ d(X)`. -/
theorem weight_le_two_pow_density (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    weight X ≤ (2 : Cardinal.{u}) ^ density X := by
  rw [weight_le_iff ((aleph0_le_density X).trans (Cardinal.cantor (density X)).le)]
  obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density X
  let φ : Set D → Set X := fun A ↦ interior (closure (Subtype.val '' A))
  refine ⟨range φ, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨A, rfl⟩; exact isOpen_interior
    · intro x U hxU hU
      obtain ⟨V, hVopen, hxV, hVcl⟩ :=
        isCompact_singleton.exists_isOpen_closure_subset
          (by simpa [nhdsSet_singleton] using hU.mem_nhds hxU)
      replace hxV : x ∈ V := hxV rfl
      let A : Set D := (Subtype.val : D → X) ⁻¹' V
      have hcl : closure (Subtype.val '' A) = closure V := by
        have himg : Subtype.val '' A = V ∩ D := by
          ext y; simp only [Subtype.image_preimage_coe, mem_inter_iff, and_comm, A]
        rw [himg]
        refine subset_antisymm (closure_mono inter_subset_left) ?_
        rw [isClosed_closure.closure_subset_iff]
        intro y hyV
        rw [mem_closure_iff]
        intro W hW hyW
        obtain ⟨z, hzWV, hzD⟩ := hD.inter_open_nonempty (W ∩ V) (hW.inter hVopen) ⟨y, hyW, hyV⟩
        exact ⟨z, hzWV.1, hzWV.2, hzD⟩
      refine ⟨φ A, ⟨A, rfl⟩, ?_, ?_⟩
      · change x ∈ interior (closure (Subtype.val '' A))
        rw [hcl]
        exact interior_maximal subset_closure hVopen hxV
      · change interior (closure (Subtype.val '' A)) ⊆ U
        rw [hcl]
        exact interior_subset.trans hVcl
  · calc
      #(range φ) ≤ #(Set D) := Cardinal.mk_range_le
      _ = 2 ^ #D := Cardinal.mk_set
      _ ≤ 2 ^ density X := Cardinal.power_le_power_left (by norm_num) hDcard

/-- **Pospíšil's first inequality** (`T₂`): `|X| ≤ d(X) ^ χ(X)`. -/
theorem card_le_density_pow_character (X : Type u) [TopologicalSpace X] [T2Space X] :
    card X ≤ density X ^ character X := by
  have hinf : (ℵ₀ : Cardinal.{u}) ≤ density X ^ character X := by
    calc
      (ℵ₀ : Cardinal.{u}) ≤ density X := aleph0_le_density X
      _ = density X ^ (1 : Cardinal.{u}) := (Cardinal.power_one _).symm
      _ ≤ density X ^ character X :=
        Cardinal.power_le_power_left (ne_of_gt (Cardinal.aleph0_pos.trans_le (aleph0_le_density X)))
          (Cardinal.one_le_iff_ne_zero.mpr
            (ne_of_gt (Cardinal.aleph0_pos.trans_le (aleph0_le_character X))))
  rw [card_le_iff hinf]
  by_cases hempty : IsEmpty X
  · simp only [mk_eq_zero, zero_le]
  have : Nonempty X := not_isEmpty_iff.mp hempty
  obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density X
  have hDne : D.Nonempty := hD.nonempty
  set κ := character X
  have hκinf : (ℵ₀ : Cardinal.{u}) ≤ κ := aleph0_le_character X
  have hbase_idx : ∀ x : X, ∃ V : κ.out → Set X,
      (∀ i, IsOpen (V i) ∧ x ∈ V i) ∧ ∀ U, IsOpen U → x ∈ U → ∃ i, V i ⊆ U := by
    intro x
    obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
    have hBne : B.Nonempty := by
      obtain ⟨b, hbB, -⟩ := hbase Set.univ isOpen_univ (mem_univ x)
      exact ⟨b, hbB⟩
    have : Nonempty B := hBne.to_subtype
    have hle : #B ≤ #κ.out := by
      rw [Cardinal.mk_out, hcard]
      exact localCharacter_le_character x
    obtain ⟨g, hgsurj⟩ := exists_surjective_of_le_mk hle
    refine ⟨fun i ↦ (g i).val, fun i ↦ hopen (g i).val (g i).property, fun U hU hxU ↦ ?_⟩
    obtain ⟨b, hbB, hbU⟩ := hbase U hU hxU
    obtain ⟨i, hi⟩ := hgsurj ⟨b, hbB⟩
    refine ⟨i, ?_⟩
    have hgi : (g i).val = b := congrArg Subtype.val hi
    dsimp only
    rwa [hgi]
  choose V hVopen hVbase using hbase_idx
  have hmeet : ∀ (x : X) (F : Finset κ.out), ∃ d : D, d.val ∈ ⋂ i ∈ F, V x i := by
    intro x F
    have hopenF : IsOpen (⋂ i ∈ F, V x i) :=
      isOpen_biInter_finset fun i _ ↦ (hVopen x i).1
    have hxF : x ∈ ⋂ i ∈ F, V x i := by
      simp only [mem_iInter]
      exact fun i _ ↦ (hVopen x i).2
    obtain ⟨y, hyD, hyF⟩ := hD.inter_open_nonempty _ hopenF ⟨x, hxF⟩
    exact ⟨⟨y, hyF⟩, hyD⟩
  choose net hnet using hmeet
  have htend : ∀ x : X, Tendsto (fun F : Finset κ.out ↦ (net x F).val) atTop (𝓝 x) := by
    intro x
    rw [tendsto_nhds]
    intro U hU hxU
    obtain ⟨i, hiU⟩ := hVbase x U hU hxU
    refine Filter.mem_atTop_sets.mpr ⟨{i}, fun F hF ↦ hiU ?_⟩
    have hmem := hnet x F
    simp only [mem_iInter] at hmem
    exact hmem i (hF (Finset.mem_singleton_self i))
  have hinj : Injective net := by
    intro x y hxy
    have hx := htend x
    have hy := htend y
    have hfun : (fun F ↦ (net x F).val) = (fun F ↦ (net y F).val) :=
      funext fun F ↦ congrArg Subtype.val (congrFun hxy F)
    exact tendsto_nhds_unique hx (hfun ▸ hy)
  have hfinset : #(Finset κ.out) = κ := by
    have : Infinite κ.out := by
      rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκinf
    rw [Cardinal.mk_finset_of_infinite, Cardinal.mk_out]
  calc
    #X ≤ #(Finset κ.out → D) := Cardinal.mk_le_of_injective hinj
    _ = #D ^ #(Finset κ.out) := by rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
    _ = #D ^ κ := by rw [hfinset]
    _ ≤ density X ^ κ := Cardinal.power_le_power_right hDcard

/-- **Pospíšil's second inequality** (`T₂`): `|X| ≤ 2 ^ (2 ^ d(X))`. -/
theorem card_le_two_pow_two_pow_density (X : Type u) [TopologicalSpace X] [T2Space X] :
    card X ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ density X) := by
  have hinf : (ℵ₀ : Cardinal.{u}) ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ density X) :=
    (aleph0_le_density X).trans
      ((Cardinal.cantor (density X)).le.trans (Cardinal.cantor _).le)
  rw [card_le_iff hinf]
  obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density X
  let φ : X → Set (Set D) :=
    fun x ↦ {A : Set D | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (Subtype.val : D → X) ⁻¹' U = A}
  have hinj : Injective φ := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, V, hU, hV, hxU, hyV, hdisj⟩ := t2_separation hne
    have hmem : (Subtype.val : D → X) ⁻¹' U ∈ φ x := ⟨U, hU, hxU, rfl⟩
    rw [hxy] at hmem
    rcases hmem with ⟨W, hW, hyW, hWU⟩
    obtain ⟨z, hzD, hzWV⟩ := hD.inter_open_nonempty (W ∩ V) (hW.inter hV) ⟨y, hyW, hyV⟩
    have hzW : (⟨z, hzWV⟩ : D) ∈ (Subtype.val : D → X) ⁻¹' W := hzD.1
    rw [hWU] at hzW
    exact Set.disjoint_left.mp hdisj hzW hzD.2
  calc
    #X ≤ #(Set (Set D)) := Cardinal.mk_le_of_injective hinj
    _ = (2 : Cardinal.{u}) ^ #(Set D) := Cardinal.mk_set
    _ = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ #D) := by rw [Cardinal.mk_set]
    _ ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ density X) :=
      Cardinal.power_le_power_left (by norm_num)
        (Cardinal.power_le_power_left (by norm_num) hDcard)

/-! ### Closure cardinality and transfinite-recursion helpers -/

/-- In a `T₂` space, if `#A ≤ 2 ^ κ` and `χ(X) ≤ κ` (with `ℵ₀ ≤ κ`), then `#(closure A) ≤ 2 ^ κ`. -/
private theorem mk_closure_le_two_pow [T2Space X] {κ : Cardinal.{u}}
    (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) (hχ : character X ≤ κ) {A : Set X}
    (hA : #A ≤ (2 : Cardinal.{u}) ^ κ) :
    #(closure A) ≤ (2 : Cardinal.{u}) ^ κ := by
  let Y := closure A
  have hYdense : density Y ≤ (2 : Cardinal.{u}) ^ κ := by
    rw [density_le_iff (hκ.trans (Cardinal.cantor κ).le)]
    let D : Set Y := {y : Y | y.val ∈ A}
    have hDdense : Dense D := by
      rw [dense_iff_inter_open]
      intro U hU ⟨⟨y, hycl⟩, hyU⟩
      rcases isOpen_induced_iff.mp hU with ⟨V, hVopen, rfl⟩
      obtain ⟨a, haV, haA⟩ := mem_closure_iff.mp hycl V hVopen hyU
      exact ⟨⟨a, subset_closure haA⟩, haV, haA⟩
    have hDcard : #D ≤ #A := by
      refine Cardinal.mk_le_of_injective (f := fun d : D ↦ (⟨d.val.val, d.property⟩ : A)) ?_
      intro d₁ d₂ h
      exact Subtype.ext (Subtype.ext (congrArg (fun a : A ↦ a.val) h))
    exact ⟨D, hDdense, hDcard.trans hA⟩
  have hYchar : character Y ≤ κ := by
    rw [character_le_iff hκ]
    intro y
    obtain ⟨B, hopen, hbase, hcard⟩ := (character_le_iff hκ).mp hχ y.val
    refine ⟨(fun U : Set X ↦ (Subtype.val : Y → X) ⁻¹' U) '' B, ?_, ?_,
      (Cardinal.mk_image_le).trans hcard⟩
    · rintro _ ⟨b, hbB, rfl⟩
      exact ⟨(hopen b hbB).1.preimage continuous_subtypeVal, (hopen b hbB).2⟩
    · intro U hU hyU
      rcases isOpen_induced_iff.mp hU with ⟨V, hVopen, rfl⟩
      obtain ⟨b, hbB, hbV⟩ := hbase V hVopen hyU
      exact ⟨Subtype.val ⁻¹' b, ⟨b, hbB, rfl⟩, preimage_mono hbV⟩
  calc
    #(closure A) ≤ card Y := mk_le_card Y
    _ ≤ density Y ^ character Y := card_le_density_pow_character Y
    _ ≤ (2 ^ κ) ^ character Y := Cardinal.power_le_power_right hYdense
    _ ≤ (2 ^ κ) ^ κ :=
      Cardinal.power_le_power_left
        (Cardinal.power_ne_zero _ (by norm_num)) hYchar
    _ = 2 ^ κ := two_pow_pow_le hκ

/-- Every subset of cardinality at most `κ` in `(Order.succ κ).ord.ToType` is bounded above. -/
private theorem bddAbove_succ_ord {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ)
    {ι : Type u} (hι : #ι ≤ κ) (f : ι → (Order.succ κ).ord.ToType) :
    ∃ γ : (Order.succ κ).ord.ToType, ∀ i, f i ≤ γ := by
  let o : Ordinal.{u} := (Order.succ κ).ord
  have hreg : (Order.succ κ).IsRegular := Cardinal.isRegular_succ hκ
  let e : Set.Iio o ≃o o.ToType := Ordinal.ToType.mk
  have hsup : (⨆ i : ι, (e.symm (f i)).val) < o := by
    refine Ordinal.lift_iSup_lt_of_lt_cof ?_ (fun i ↦ (e.symm (f i)).property)
    rw [Cardinal.lift_id, Ordinal.lift_id, hreg.cof_ord]
    exact hι.trans_lt (Order.lt_succ κ)
  refine ⟨e ⟨⨆ i : ι, (e.symm (f i)).val, hsup⟩, fun i ↦ ?_⟩
  have hle : (e.symm (f i)).val ≤ ⨆ j : ι, (e.symm (f j)).val :=
    Ordinal.le_iSup (fun j : ι ↦ (e.symm (f j)).val) i
  have hle' : e.symm (f i) ≤ ⟨⨆ j : ι, (e.symm (f j)).val, hsup⟩ := hle
  simpa only [ge_iff_le, OrderIso.apply_symm_apply] using e.monotone hle'

/-- Every proper initial segment of `(Order.succ κ).ord.ToType` has cardinality at most `κ`. -/
private theorem mk_Iio_succ_ord {κ : Cardinal.{u}} (α : (Order.succ κ).ord.ToType) :
    #(Set.Iio α) ≤ κ := by
  let o : Ordinal.{u} := (Order.succ κ).ord
  let e : Set.Iio o ≃o o.ToType := Ordinal.ToType.mk
  let a : Ordinal.{u} := (e.symm α).val
  have hlt : a < o := (e.symm α).property
  have hcard_lt : a.card < Order.succ κ := Cardinal.lt_ord.mp hlt
  have hcard_le : a.card ≤ κ := Order.lt_succ_iff.mp hcard_lt
  have hmk : Cardinal.lift.{u + 1} #(Set.Iio α) = Cardinal.lift.{u + 1} a.card := by
    have h1 : Cardinal.lift.{u + 1} #(Set.Iio α) = #(Set.Iio a) := by
      rw [← Cardinal.mk_uLift]
      refine Cardinal.mk_congr
        { toFun := fun x ↦ ⟨(e.symm x.down.val).val, e.symm.strictMono x.down.property⟩
          invFun := fun y ↦ ULift.up ⟨e ⟨y.val, y.property.trans hlt⟩, by
            have : (⟨y.val, y.property.trans hlt⟩ : Set.Iio o) < e.symm α := y.property
            simpa using e.strictMono this⟩
          left_inv := fun x ↦ by
            apply ULift.ext; apply Subtype.ext; simp only [Subtype.coe_eta,
                OrderIso.apply_symm_apply]
          right_inv := fun y ↦ by
            apply Subtype.ext; simp }
    rw [h1, Ordinal.cardinalMk_Iio]
  exact (Cardinal.lift_inj.mp hmk).le.trans hcard_le

/-- `(Order.succ κ).ord.ToType` has no greatest element when `ℵ₀ ≤ κ`. -/
private theorem exists_gt_succ_ord {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (α : (Order.succ κ).ord.ToType) : ∃ β : (Order.succ κ).ord.ToType, α < β := by
  let o : Ordinal.{u} := (Order.succ κ).ord
  let e : Set.Iio o ≃o o.ToType := Ordinal.ToType.mk
  have hlt : (e.symm α).val < o := (e.symm α).property
  have hlim : Order.IsSuccLimit o :=
    Cardinal.isSuccLimit_ord (hκ.trans (Order.lt_succ κ).le)
  have hsucc : Order.succ (e.symm α).val < o := hlim.succ_lt hlt
  refine ⟨e ⟨Order.succ (e.symm α).val, hsucc⟩, ?_⟩
  have h1 : e.symm α < ⟨Order.succ (e.symm α).val, hsucc⟩ :=
    Subtype.mk_lt_mk.mpr (Order.lt_succ (e.symm α).val)
  simpa only [Order.succ_eq_add_one, gt_iff_lt, OrderIso.apply_symm_apply] using e.strictMono h1

/-- Indexing a local neighborhood base at every point of `X` by `κ.out` whenever `χ(X) ≤ κ`. -/
private theorem exists_indexed_nhds_basis {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (hχ : character X ≤ κ) :
    ∃ B : X → κ.out → Set X,
      (∀ x i, IsOpen (B x i) ∧ x ∈ B x i) ∧
      (∀ x U, IsOpen U → x ∈ U → ∃ i, B x i ⊆ U) := by
  have hbase : ∀ x : X, ∃ V : κ.out → Set X,
      (∀ i, IsOpen (V i) ∧ x ∈ V i) ∧ ∀ U, IsOpen U → x ∈ U → ∃ i, V i ⊆ U := by
    intro x
    obtain ⟨C, hopen, hbaseC, hcard⟩ := (character_le_iff hκ).mp hχ x
    have hCne : C.Nonempty := by
      obtain ⟨c, hcC, -⟩ := hbaseC Set.univ isOpen_univ (mem_univ x)
      exact ⟨c, hcC⟩
    have : Nonempty C := hCne.to_subtype
    have hle : #C ≤ #κ.out := by rwa [Cardinal.mk_out]
    obtain ⟨g, hgsurj⟩ := exists_surjective_of_le_mk hle
    refine ⟨fun i ↦ (g i).val, fun i ↦ hopen (g i).val (g i).property, fun U hU hxU ↦ ?_⟩
    obtain ⟨c, hcC, hcU⟩ := hbaseC U hU hxU
    obtain ⟨i, hi⟩ := hgsurj ⟨c, hcC⟩
    refine ⟨i, ?_⟩
    have hgi : (g i).val = c := congrArg Subtype.val hi
    dsimp only
    rwa [hgi]
  choose B hBopen hBbase using hbase
  exact ⟨B, hBopen, hBbase⟩

/-- **Arhangel'skiĭ's theorem** (1969): for every Hausdorff space `X`,
`|X| ≤ 2 ^ (χ(X) * L(X))`. -/
theorem card_le_two_pow_character_mul_lindelofDegree (X : Type u) [TopologicalSpace X]
    [T2Space X] :
    card X ≤ (2 : Cardinal.{u}) ^ (character X * lindelofDegree X) := by
  classical
  set κ : Cardinal.{u} := character X * lindelofDegree X
  have hχle : character X ≤ κ := by
    change character X ≤ character X * lindelofDegree X
    rw [mul_le_max_of_aleph0_le (aleph0_le_character X) (aleph0_le_lindelofDegree X)]
    exact le_max_left _ _
  have hLle : lindelofDegree X ≤ κ := by
    change lindelofDegree X ≤ character X * lindelofDegree X
    rw [mul_le_max_of_aleph0_le (aleph0_le_character X) (aleph0_le_lindelofDegree X)]
    exact le_max_right _ _
  have hκ : (ℵ₀ : Cardinal.{u}) ≤ κ := (aleph0_le_character X).trans hχle
  have h2κ : (ℵ₀ : Cardinal.{u}) ≤ (2 : Cardinal.{u}) ^ κ := hκ.trans (Cardinal.cantor κ).le
  rw [card_le_iff h2κ]
  obtain ⟨B, hBopen, hBbase⟩ := exists_indexed_nhds_basis (X := X) hκ hχle
  let Λ := (Order.succ κ).ord.ToType
  let pick : Set (X × κ.out) → Set X := fun u ↦
    if h : (⋃ p ∈ u, B p.1 p.2) ≠ Set.univ then {Classical.choose (nonempty_compl.mpr h)} else ∅
  let step : Set X → Set X := fun S ↦
    closure (S ∪ ⋃ u : {u : Set (X × κ.out) | u ⊆ S ×ˢ Set.univ ∧ #u ≤ κ}, pick u.val)
  let F : Λ → Set X :=
    WellFounded.fix (wellFounded_lt (α := Λ)) fun α rec ↦
      step (closure (⋃ β : Set.Iio α, rec β.val β.property))
  have hF_eq : ∀ α : Λ, F α = step (closure (⋃ β : Set.Iio α, F β.val)) := fun α ↦ by
    dsimp only [F]; rw [WellFounded.fix_eq]
  have hF_closed : ∀ α : Λ, IsClosed (F α) := fun α ↦ by
    rw [hF_eq α]; exact isClosed_closure
  have hF_mono : Monotone F := by
    intro β α hle
    rcases hle.lt_or_eq with hlt | rfl
    · rw [hF_eq α]
      exact (subset_iUnion (fun γ : Set.Iio α ↦ F γ.val) ⟨β, hlt⟩).trans
        (subset_closure.trans (subset_union_left.trans subset_closure))
    · exact Subset.rfl
  have hF_card : ∀ α : Λ, #(F α) ≤ (2 : Cardinal.{u}) ^ κ := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hF_eq α]
      have hU : #(⋃ β : Set.Iio α, F β.val) ≤ (2 : Cardinal.{u}) ^ κ := by
        calc
          #(⋃ β : Set.Iio α, F β.val) ≤ #(Set.Iio α) * (2 ^ κ) :=
            mk_iUnion_le_mul (fun β : Set.Iio α ↦ F β.val) (fun β ↦ ih β.val β.property)
          _ ≤ κ * (2 ^ κ) := mul_le_mul' (mk_Iio_succ_ord α) le_rfl
          _ ≤ (2 ^ κ) * (2 ^ κ) := mul_le_mul' (Cardinal.cantor κ).le le_rfl
          _ = 2 ^ κ := Cardinal.mul_eq_self h2κ
      set S : Set X := closure (⋃ β : Set.Iio α, F β.val)
      have hS : #S ≤ (2 : Cardinal.{u}) ^ κ := mk_closure_le_two_pow hκ hχle hU
      have hprod : #(↥S × κ.out) ≤ (2 : Cardinal.{u}) ^ κ := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_out]
        calc
          #S * κ ≤ (2 ^ κ) * (2 ^ κ) := mul_le_mul' hS (Cardinal.cantor κ).le
          _ = 2 ^ κ := Cardinal.mul_eq_self h2κ
      let idxT := {u : Set (X × κ.out) | u ⊆ S ×ˢ Set.univ ∧ #u ≤ κ}
      have hidx : #idxT ≤ (2 : Cardinal.{u}) ^ κ := by
        let ψ : idxT → {v : Set (↥S × κ.out) | #v ≤ κ} := fun u ↦
          ⟨{p : ↥S × κ.out | (p.1.val, p.2) ∈ u.val}, by
            refine (Cardinal.mk_le_of_injective
              (f := fun p : {p : ↥S × κ.out | (p.1.val, p.2) ∈ u.val} ↦
                (⟨(p.val.1.val, p.val.2), p.property⟩ : u.val)) ?_).trans u.property.2
            intro p₁ p₂ h
            apply Subtype.ext
            ext
            · exact congrArg (fun q ↦ q.val.1) h
            · exact congrArg (fun q ↦ q.val.2) h⟩
        have hψinj : Injective ψ := by
          intro u₁ u₂ h
          apply Subtype.ext
          ext ⟨x, i⟩
          have hmem : ∀ (u : idxT), (x, i) ∈ u.val ↔
              ∃ hx : x ∈ S, (⟨x, hx⟩, i) ∈ (ψ u).val := by
            intro u
            constructor
            · intro hxi
              exact ⟨(u.property.1 hxi).1, hxi⟩
            · rintro ⟨_, hxi⟩; exact hxi
          rw [hmem u₁, hmem u₂, h]
        exact (Cardinal.mk_le_of_injective hψinj).trans (mk_setOf_le_card hκ hprod)
      have hpick : ∀ u : idxT, #(pick u.val) ≤ (1 : Cardinal.{u}) := by
        intro u; dsimp only [pick]; split_ifs <;> simp
      have hW : #(⋃ u : idxT, pick u.val) ≤ (2 : Cardinal.{u}) ^ κ := by
        calc
          #(⋃ u : idxT, pick u.val) ≤ #idxT * 1 := mk_iUnion_le_mul _ hpick
          _ = #idxT := mul_one _
          _ ≤ 2 ^ κ := hidx
      have hunion : #((S ∪ ⋃ u : idxT, pick u.val) : Set X) ≤ (2 : Cardinal.{u}) ^ κ := by
        calc
          #((S ∪ ⋃ u : idxT, pick u.val) : Set X) ≤ #S + #(⋃ u : idxT, pick u.val) :=
            Cardinal.mk_union_le _ _
          _ ≤ 2 ^ κ + 2 ^ κ := add_le_add hS hW
          _ = 2 ^ κ := Cardinal.add_eq_self h2κ
      exact mk_closure_le_two_pow hκ hχle hunion
  let U : Set X := ⋃ α : Λ, F α
  have hU_closed : IsClosed U := by
    rw [← closure_subset_iff_isClosed]
    intro y hy
    have hmeet : ∀ i : κ.out, ∃ a : X, a ∈ B y i ∩ U :=
      fun i ↦ mem_closure_iff.mp hy (B y i) (hBopen y i).1 (hBopen y i).2
    choose a haB haU using hmeet
    choose α hα using fun i ↦ mem_iUnion.mp (haU i)
    obtain ⟨γ, hγ⟩ := bddAbove_succ_ord hκ (by rw [Cardinal.mk_out]) α
    have hycl : y ∈ closure (F γ) := by
      rw [mem_closure_iff]
      intro V hV hyV
      obtain ⟨i, hiV⟩ := hBbase y V hV hyV
      exact ⟨a i, hiV (haB i), hF_mono (hγ i) (hα i)⟩
    rw [(hF_closed γ).closure_eq] at hycl
    exact mem_iUnion.mpr ⟨γ, hycl⟩
  have hU_univ : U = Set.univ := by
    by_contra hne
    obtain ⟨z, hzU⟩ := nonempty_compl.mpr hne
    have hsep : ∀ x : U, ∃ i : κ.out, z ∉ B x.val i := by
      intro x
      have hxz : x.val ≠ z := fun h ↦ hzU (h ▸ x.property)
      obtain ⟨W, _, hWopen, _, hxW, hzW, hdisj⟩ := t2_separation hxz
      obtain ⟨i, hiW⟩ := hBbase x.val W hWopen hxW
      exact ⟨i, fun hzi ↦ Set.disjoint_left.mp hdisj (hiW hzi) hzW⟩
    choose idx hidx using hsep
    let 𝒲 : Set (Set X) := insert Uᶜ (range fun x : U ↦ B x.val (idx x))
    have h𝒲open : ∀ w ∈ 𝒲, IsOpen w := by
      rintro w (rfl | ⟨x, rfl⟩)
      · exact hU_closed.isOpen_compl
      · exact (hBopen x.val (idx x)).1
    have h𝒲cov : ⋃₀ 𝒲 = Set.univ := by
      ext y
      simp only [mem_sUnion, mem_univ, iff_true]
      by_cases hyU : y ∈ U
      · exact ⟨B y (idx ⟨y, hyU⟩), mem_insert_of_mem _ ⟨⟨y, hyU⟩, rfl⟩,
          (hBopen y (idx ⟨y, hyU⟩)).2⟩
      · exact ⟨Uᶜ, mem_insert _ _, hyU⟩
    obtain ⟨V, hVsub, hVcard, hVcov⟩ := (lindelofDegree_le_iff hκ).mp hLle 𝒲 h𝒲open h𝒲cov
    let V' : Set (Set X) := {v ∈ V | v ≠ Uᶜ}
    have hV'mem : ∀ v : V', ∃ x : U, B x.val (idx x) = v.val := by
      intro v
      rcases hVsub v.property.1 with h | ⟨x, hx⟩
      · exact absurd h v.property.2
      · exact ⟨x, hx⟩
    choose g hg using hV'mem
    let u : Set (X × κ.out) := range fun v : V' ↦ ((g v).val, idx (g v))
    have hucard : #u ≤ κ :=
      (Cardinal.mk_range_le).trans
        ((Cardinal.mk_le_mk_of_subset (s := V') (t := V) fun _ h ↦ h.1).trans hVcard)
    have hcovU : U ⊆ ⋃ p ∈ u, B p.1 p.2 := by
      intro y hyU
      have hy : y ∈ ⋃₀ V := by rw [hVcov]; trivial
      rcases mem_sUnion.mp hy with ⟨v, hvV, hyv⟩
      have hvne : v ≠ Uᶜ := fun h ↦ by rw [h] at hyv; exact hyv hyU
      let v' : V' := ⟨v, hvV, hvne⟩
      refine mem_biUnion (⟨v', rfl⟩ : ((g v').val, idx (g v')) ∈ u) ?_
      simpa only [hg v'] using hyv
    have hznot : z ∉ ⋃ p ∈ u, B p.1 p.2 := by
      intro hz
      rcases mem_iUnion₂.mp hz with ⟨p, ⟨v, rfl⟩, hzp⟩
      exact hidx (g v) hzp
    have hune : (⋃ p ∈ u, B p.1 p.2) ≠ Set.univ := fun h ↦ hznot (h.symm ▸ mem_univ z)
    choose α hα using fun v : V' ↦ mem_iUnion.mp (g v).property
    obtain ⟨γ, hγ⟩ := bddAbove_succ_ord hκ
      ((Cardinal.mk_le_mk_of_subset (s := V') (t := V) fun _ h ↦ h.1).trans hVcard) α
    obtain ⟨δ, hγδ⟩ := exists_gt_succ_ord hκ γ
    let Sδ : Set X := closure (⋃ β : Set.Iio δ, F β.val)
    have huS : u ⊆ Sδ ×ˢ Set.univ := by
      rintro p ⟨v, rfl⟩
      refine ⟨subset_closure (mem_iUnion.mpr ⟨⟨γ, hγδ⟩, hF_mono (hγ v) (hα v)⟩), trivial⟩
    have hpick_sub : pick u ⊆ F δ := by
      rw [hF_eq δ]
      refine subset_trans ?_ subset_closure
      refine subset_trans ?_ subset_union_right
      exact subset_iUnion (fun w : {w : Set (X × κ.out) | w ⊆ Sδ ×ˢ Set.univ ∧ #w ≤ κ} ↦
        pick w.val) ⟨u, huS, hucard⟩
    have hchosen_mem : Classical.choose (nonempty_compl.mpr hune) ∈ pick u := by
      dsimp only [pick]; rw [dite_eq_left hune]; rfl
    have hchosen_U : Classical.choose (nonempty_compl.mpr hune) ∈ U :=
      mem_iUnion.mpr ⟨δ, hpick_sub hchosen_mem⟩
    exact Classical.choose_spec (nonempty_compl.mpr hune) (hcovU hchosen_U)
  have hΛ : #Λ ≤ (2 : Cardinal.{u}) ^ κ := by
    change #((Order.succ κ).ord.ToType) ≤ 2 ^ κ
    rw [Cardinal.mk_toType, Cardinal.card_ord]
    exact Order.succ_le_of_lt (Cardinal.cantor κ)
  calc
    #X = #U := by rw [hU_univ, Cardinal.mk_univ]
    _ ≤ #Λ * (2 ^ κ) := mk_iUnion_le_mul F hF_card
    _ ≤ (2 ^ κ) * (2 ^ κ) := mul_le_mul' hΛ le_rfl
    _ = 2 ^ κ := Cardinal.mul_eq_self h2κ

/-- Helper for Hajnal–Juhász: existence of a maximal pairwise disjoint family of basic open sets
anchored in `U` and disjoint from a given open set `W`. -/
private theorem exists_maximal_disjoint_basic {κ : Cardinal.{u}}
    (B : X → κ.out → Set X) (hBopen : ∀ x i, IsOpen (B x i) ∧ x ∈ B x i)
    (U W : Set X) :
    ∃ 𝒜 : Set (X × κ.out),
      (∀ p ∈ 𝒜, p.1 ∈ U ∧ Disjoint (B p.1 p.2) W) ∧
      (𝒜.Pairwise fun p q ↦ Disjoint (B p.1 p.2) (B q.1 q.2)) ∧
      ∀ p : X × κ.out, p.1 ∈ U → Disjoint (B p.1 p.2) W →
        ∃ q ∈ 𝒜, (B p.1 p.2 ∩ B q.1 q.2).Nonempty := by
  let P : Set (Set (X × κ.out)) := {𝒜 |
    (∀ p ∈ 𝒜, p.1 ∈ U ∧ Disjoint (B p.1 p.2) W) ∧
    (𝒜.Pairwise fun p q ↦ Disjoint (B p.1 p.2) (B q.1 q.2))}
  have hzorn : ∃ m, Maximal (· ∈ P) m := by
    refine zorn_subset P fun c hcP hchain ↦ ?_
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro p ⟨a, hac, hpa⟩
      exact (hcP hac).1 p hpa
    · rintro p ⟨a, hac, hpa⟩ q ⟨b, hbc, hqb⟩ hpq
      rcases hchain.total hac hbc with hab | hba
      · exact (hcP hbc).2 (hab hpa) hqb hpq
      · exact (hcP hac).2 hpa (hba hqb) hpq
  obtain ⟨𝒜, h𝒜max⟩ := hzorn
  obtain ⟨h𝒜mem, h𝒜disj⟩ := h𝒜max.prop
  refine ⟨𝒜, h𝒜mem, h𝒜disj, fun p hpU hpdisj ↦ ?_⟩
  by_contra hnone
  push Not at hnone
  have hpnot : p ∉ 𝒜 := fun hp ↦ by
    have hne_p : (B p.1 p.2 ∩ B p.1 p.2).Nonempty :=
      ⟨p.1, (hBopen p.1 p.2).2, (hBopen p.1 p.2).2⟩
    exact absurd (hnone p hp) (Set.ne_empty_iff_nonempty.mpr hne_p)
  have hinsP : insert p 𝒜 ∈ P := by
    refine ⟨?_, ?_⟩
    · rintro q (rfl | hq)
      · exact ⟨hpU, hpdisj⟩
      · exact h𝒜mem q hq
    · rintro q (rfl | hq) r (rfl | hr) hqr
      · exact absurd rfl hqr
      · exact Set.disjoint_iff_inter_eq_empty.mpr (hnone r hr)
      · exact (Set.disjoint_iff_inter_eq_empty.mpr (hnone q hq)).symm
      · exact h𝒜disj hq hr hqr
  have heq := h𝒜max.eq_of_le hinsP (subset_insert p 𝒜)
  exact hpnot (heq ▸ mem_insert p 𝒜)

/-- **Hajnal–Juhász theorem** (1967): for every Hausdorff space `X`,
`|X| ≤ 2 ^ (c(X) * χ(X))`. -/
theorem card_le_two_pow_cellularity_mul_character (X : Type u) [TopologicalSpace X]
    [T2Space X] :
    card X ≤ (2 : Cardinal.{u}) ^ (cellularity X * character X) := by
  classical
  set κ : Cardinal.{u} := cellularity X * character X
  have hcle : cellularity X ≤ κ := by
    change cellularity X ≤ cellularity X * character X
    rw [mul_le_max_of_aleph0_le (aleph0_le_cellularity X) (aleph0_le_character X)]
    exact le_max_left _ _
  have hχle : character X ≤ κ := by
    change character X ≤ cellularity X * character X
    rw [mul_le_max_of_aleph0_le (aleph0_le_cellularity X) (aleph0_le_character X)]
    exact le_max_right _ _
  have hκ : (ℵ₀ : Cardinal.{u}) ≤ κ := (aleph0_le_character X).trans hχle
  have h2κ : (ℵ₀ : Cardinal.{u}) ≤ (2 : Cardinal.{u}) ^ κ := hκ.trans (Cardinal.cantor κ).le
  rw [card_le_iff h2κ]
  obtain ⟨B, hBopen, hBbase⟩ := exists_indexed_nhds_basis (X := X) hκ hχle
  let Λ := (Order.succ κ).ord.ToType
  -- A `κ`-indexed family of `≤ κ`-sized subsets of `S × κ.out`:
  let coverOf : (κ.out → Set (X × κ.out)) → Set X := fun u ↦
    ⋃ j : κ.out, closure (⋃ p ∈ u j, B p.1 p.2)
  let pick : (κ.out → Set (X × κ.out)) → Set X := fun u ↦
    if h : coverOf u ≠ Set.univ then {Classical.choose (nonempty_compl.mpr h)} else ∅
  let step : Set X → Set X := fun S ↦
    closure (S ∪ ⋃ u : (κ.out → {v : Set (X × κ.out) | v ⊆ S ×ˢ Set.univ ∧ #v ≤ κ}),
      pick (fun j ↦ (u j).val))
  let F : Λ → Set X :=
    WellFounded.fix (wellFounded_lt (α := Λ)) fun α rec ↦
      step (closure (⋃ β : Set.Iio α, rec β.val β.property))
  have hF_eq : ∀ α : Λ, F α = step (closure (⋃ β : Set.Iio α, F β.val)) := fun α ↦ by
    dsimp only [F]; rw [WellFounded.fix_eq]
  have hF_closed : ∀ α : Λ, IsClosed (F α) := fun α ↦ by
    rw [hF_eq α]; exact isClosed_closure
  have hF_mono : Monotone F := by
    intro β α hle
    rcases hle.lt_or_eq with hlt | rfl
    · rw [hF_eq α]
      exact (subset_iUnion (fun γ : Set.Iio α ↦ F γ.val) ⟨β, hlt⟩).trans
        (subset_closure.trans (subset_union_left.trans subset_closure))
    · exact Subset.rfl
  have hF_card : ∀ α : Λ, #(F α) ≤ (2 : Cardinal.{u}) ^ κ := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hF_eq α]
      have hU : #(⋃ β : Set.Iio α, F β.val) ≤ (2 : Cardinal.{u}) ^ κ := by
        calc
          #(⋃ β : Set.Iio α, F β.val) ≤ #(Set.Iio α) * (2 ^ κ) :=
            mk_iUnion_le_mul (fun β : Set.Iio α ↦ F β.val) (fun β ↦ ih β.val β.property)
          _ ≤ κ * (2 ^ κ) := mul_le_mul' (mk_Iio_succ_ord α) le_rfl
          _ ≤ (2 ^ κ) * (2 ^ κ) := mul_le_mul' (Cardinal.cantor κ).le le_rfl
          _ = 2 ^ κ := Cardinal.mul_eq_self h2κ
      set S : Set X := closure (⋃ β : Set.Iio α, F β.val)
      have hS : #S ≤ (2 : Cardinal.{u}) ^ κ := mk_closure_le_two_pow hκ hχle hU
      have hprod : #(↥S × κ.out) ≤ (2 : Cardinal.{u}) ^ κ := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_out]
        calc
          #S * κ ≤ (2 ^ κ) * (2 ^ κ) := mul_le_mul' hS (Cardinal.cantor κ).le
          _ = 2 ^ κ := Cardinal.mul_eq_self h2κ
      let subT := {v : Set (X × κ.out) | v ⊆ S ×ˢ Set.univ ∧ #v ≤ κ}
      have hsubT : #subT ≤ (2 : Cardinal.{u}) ^ κ := by
        let ψ : subT → {v : Set (↥S × κ.out) | #v ≤ κ} := fun u ↦
          ⟨{p : ↥S × κ.out | (p.1.val, p.2) ∈ u.val}, by
            refine (Cardinal.mk_le_of_injective
              (f := fun p : {p : ↥S × κ.out | (p.1.val, p.2) ∈ u.val} ↦
                (⟨(p.val.1.val, p.val.2), p.property⟩ : u.val)) ?_).trans u.property.2
            intro p₁ p₂ h
            apply Subtype.ext; ext
            · exact congrArg (fun q ↦ q.val.1) h
            · exact congrArg (fun q ↦ q.val.2) h⟩
        have hψinj : Injective ψ := by
          intro u₁ u₂ h
          apply Subtype.ext; ext ⟨x, i⟩
          have hmem : ∀ (u : subT), (x, i) ∈ u.val ↔
              ∃ hx : x ∈ S, (⟨x, hx⟩, i) ∈ (ψ u).val :=
            fun u ↦ ⟨fun hxi ↦ ⟨(u.property.1 hxi).1, hxi⟩, fun ⟨_, hxi⟩ ↦ hxi⟩
          rw [hmem u₁, hmem u₂, h]
        exact (Cardinal.mk_le_of_injective hψinj).trans (mk_setOf_le_card hκ hprod)
      have hidx : #(κ.out → subT) ≤ (2 : Cardinal.{u}) ^ κ := by
        rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_out]
        calc
          #subT ^ κ ≤ (2 ^ κ) ^ κ := Cardinal.power_le_power_right hsubT
          _ = 2 ^ κ := two_pow_pow_le hκ
      have hpick : ∀ u : (κ.out → subT), #(pick (fun j ↦ (u j).val)) ≤ (1 : Cardinal.{u}) := by
        intro u; dsimp only [pick]; split_ifs <;> simp
      have hW : #(⋃ u : (κ.out → subT), pick (fun j ↦ (u j).val)) ≤ (2 : Cardinal.{u}) ^ κ := by
        calc
          #(⋃ u : (κ.out → subT), pick (fun j ↦ (u j).val)) ≤ #(κ.out → subT) * 1 :=
            mk_iUnion_le_mul _ hpick
          _ = #(κ.out → subT) := mul_one _
          _ ≤ 2 ^ κ := hidx
      have hunion : #((S ∪ ⋃ u : (κ.out → subT), pick (fun j ↦ (u j).val)) : Set X) ≤
          (2 : Cardinal.{u}) ^ κ := by
        calc
          #((S ∪ ⋃ u : (κ.out → subT), pick (fun j ↦ (u j).val)) : Set X)
            ≤ #S + #(⋃ u : (κ.out → subT), pick (fun j ↦ (u j).val)) :=
            Cardinal.mk_union_le _ _
          _ ≤ 2 ^ κ + 2 ^ κ := add_le_add hS hW
          _ = 2 ^ κ := Cardinal.add_eq_self h2κ
      exact mk_closure_le_two_pow hκ hχle hunion
  let U : Set X := ⋃ α : Λ, F α
  have hU_univ : U = Set.univ := by
    by_contra hne
    obtain ⟨z, hzU⟩ := nonempty_compl.mpr hne
    choose 𝒜 h𝒜mem h𝒜disj h𝒜max using
      fun j : κ.out ↦ exists_maximal_disjoint_basic B hBopen U (B z j)
    have h𝒜card : ∀ j : κ.out, #(𝒜 j) ≤ κ := by
      intro j
      let img : Set (Set X) := (fun p : X × κ.out ↦ B p.1 p.2) '' (𝒜 j)
      have hinj : Set.InjOn (fun p : X × κ.out ↦ B p.1 p.2) (𝒜 j) := by
        intro p hp q hq heq
        by_contra hne'
        have hd : Disjoint (B p.1 p.2) (B q.1 q.2) := h𝒜disj j hp hq hne'
        have heq' : B p.1 p.2 = B q.1 q.2 := heq
        rw [heq'] at hd
        exact Set.disjoint_left.mp hd (hBopen q.1 q.2).2 (hBopen q.1 q.2).2
      have hopenImg : ∀ v ∈ img, IsOpen v ∧ v.Nonempty := by
        rintro _ ⟨p, -, rfl⟩
        exact ⟨(hBopen p.1 p.2).1, ⟨p.1, (hBopen p.1 p.2).2⟩⟩
      have hdisjImg : img.PairwiseDisjoint id := by
        rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hne'
        exact h𝒜disj j hp hq (fun h ↦ hne' (congrArg (fun r : X × κ.out ↦ B r.1 r.2) h))
      calc
        #(𝒜 j) = #img := (Cardinal.mk_image_eq_of_injOn _ _ hinj).symm
        _ ≤ cellularity X := mk_le_cellularity hopenImg hdisjImg
        _ ≤ κ := hcle
    -- All base points of `⋃ j, 𝒜 j` lie in a single stage `F γ`.
    let allPts := Σ j : κ.out, 𝒜 j
    have hallCard : #allPts ≤ κ := by
      calc
        #allPts = Cardinal.sum (fun j : κ.out ↦ #(𝒜 j)) := Cardinal.mk_sigma _
        _ ≤ Cardinal.sum (fun _ : κ.out ↦ κ) := Cardinal.sum_le_sum _ _ h𝒜card
        _ = #κ.out * κ := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
        _ = κ * κ := by rw [Cardinal.mk_out]
        _ = κ := Cardinal.mul_eq_self hκ
    choose α hα using fun p : allPts ↦ mem_iUnion.mp (h𝒜mem p.1 p.2.val p.2.property).1
    obtain ⟨γ, hγ⟩ := bddAbove_succ_ord hκ hallCard α
    obtain ⟨δ, hγδ⟩ := exists_gt_succ_ord hκ γ
    let Sδ : Set X := closure (⋃ β : Set.Iio δ, F β.val)
    have h𝒜S : ∀ j : κ.out, 𝒜 j ⊆ Sδ ×ˢ Set.univ := by
      intro j p hp
      refine ⟨subset_closure (mem_iUnion.mpr
        ⟨⟨γ, hγδ⟩, hF_mono (hγ ⟨j, ⟨p, hp⟩⟩) (hα ⟨j, ⟨p, hp⟩⟩)⟩), trivial⟩
    have hznot : z ∉ coverOf 𝒜 := by
      intro hz
      rcases mem_iUnion.mp hz with ⟨j, hzj⟩
      obtain ⟨w, hwB, hwU⟩ := mem_closure_iff.mp hzj (B z j) (hBopen z j).1 (hBopen z j).2
      rcases mem_iUnion₂.mp hwU with ⟨p, hp𝒜, hwp⟩
      exact Set.disjoint_left.mp (h𝒜mem j p hp𝒜).2 hwp hwB
    have hcovU : U ⊆ coverOf 𝒜 := by
      intro x hxU
      have hxz : x ≠ z := fun h ↦ hzU (h ▸ hxU)
      obtain ⟨V, W, hVopen, hWopen, hxV, hzW, hdisjVW⟩ := t2_separation hxz
      obtain ⟨j, hjW⟩ := hBbase z W hWopen hzW
      refine mem_iUnion.mpr ⟨j, ?_⟩
      rw [mem_closure_iff]
      intro O hO hxO
      obtain ⟨i, hiOV⟩ := hBbase x (O ∩ V) (hO.inter hVopen) ⟨hxO, hxV⟩
      have hdisj_ij : Disjoint (B x i) (B z j) :=
        hdisjVW.mono (hiOV.trans inter_subset_right) hjW
      obtain ⟨q, hq𝒜, ⟨w, hwx, hwq⟩⟩ := h𝒜max j (x, i) hxU hdisj_ij
      exact ⟨w, (hiOV hwx).1, mem_biUnion hq𝒜 hwq⟩
    have hne_cov : coverOf 𝒜 ≠ Set.univ := fun h ↦ hznot (h.symm ▸ mem_univ z)
    have hpick_sub : pick 𝒜 ⊆ F δ := by
      rw [hF_eq δ]
      refine subset_trans ?_ subset_closure
      refine subset_trans ?_ subset_union_right
      exact subset_iUnion
        (fun u : (κ.out → {v : Set (X × κ.out) | v ⊆ Sδ ×ˢ Set.univ ∧ #v ≤ κ}) ↦
          pick (fun j ↦ (u j).val))
        (fun j ↦ ⟨𝒜 j, h𝒜S j, h𝒜card j⟩)
    have hchosen_mem : Classical.choose (nonempty_compl.mpr hne_cov) ∈ pick 𝒜 := by
      dsimp only [pick]; rw [dite_eq_left hne_cov]; rfl
    have hchosen_U : Classical.choose (nonempty_compl.mpr hne_cov) ∈ U :=
      mem_iUnion.mpr ⟨δ, hpick_sub hchosen_mem⟩
    exact Classical.choose_spec (nonempty_compl.mpr hne_cov) (hcovU hchosen_U)
  have hΛ : #Λ ≤ (2 : Cardinal.{u}) ^ κ := by
    change #((Order.succ κ).ord.ToType) ≤ 2 ^ κ
    rw [Cardinal.mk_toType, Cardinal.card_ord]
    exact Order.succ_le_of_lt (Cardinal.cantor κ)
  calc
    #X = #U := by rw [hU_univ, Cardinal.mk_univ]
    _ ≤ #Λ * (2 ^ κ) := mk_iUnion_le_mul F hF_card
    _ ≤ (2 ^ κ) * (2 ^ κ) := mul_le_mul' hΛ le_rfl
    _ = 2 ^ κ := Cardinal.mul_eq_self h2κ

/-- **Hausdorff weight bound via density and Lindelöf degree**: for every `T₂` space `X`,
`w(X) ≤ 2 ^ (2 ^ (d(X) * L(X)))`. (Proof: build a network of size `≤ 2 ^ (d(X) * L(X))` from
`≤ L(X)`-intersections of complements of closures of subsets of a dense set of size `≤ d(X)`.) -/
theorem weight_le_two_pow_two_pow_density_mul_lindelofDegree (X : Type u) [TopologicalSpace X]
    [T2Space X] :
    weight X ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ (density X * lindelofDegree X)) := by
  classical
  set d := density X
  set L := lindelofDegree X
  have hdinf : (ℵ₀ : Cardinal.{u}) ≤ d := aleph0_le_density X
  have hLinf : (ℵ₀ : Cardinal.{u}) ≤ L := aleph0_le_lindelofDegree X
  have hdLinf : (ℵ₀ : Cardinal.{u}) ≤ d * L := by
    rw [mul_le_max_of_aleph0_le hdinf hLinf]; exact hdinf.trans (le_max_left _ _)
  have hbound_inf : (ℵ₀ : Cardinal.{u}) ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ (d * L)) :=
    hdLinf.trans ((Cardinal.cantor _).le.trans (Cardinal.cantor _).le)
  rw [weight_le_iff hbound_inf]
  obtain ⟨D, hDdense, hDcard⟩ := exists_dense_mk_le_density X
  -- Family `𝒩` of `L`-indexed intersections of `(closure (Subtype.val '' A))ᶜ` for `A : Set D`.
  let netFun : (L.out → Set D) → Set X := fun f ↦
    ⋂ i : L.out, (closure ((Subtype.val : D → X) '' f i))ᶜ
  -- Every open set `U` is uniquely determined by `{f : L.out → Set D | netFun f ⊆ U}`.
  let code : {U : Set X // IsOpen U} → Set (L.out → Set D) :=
    fun U ↦ {f | netFun f ⊆ U.val}
  have hcode_inj : Injective code := by
    intro U₁ U₂ hEq
    apply Subtype.ext
    have hnet : ∀ U : {U : Set X // IsOpen U}, ∀ x ∈ U.val,
        ∃ f : L.out → Set D, x ∈ netFun f ∧ netFun f ⊆ U.val := by
      intro U x hxU
      have hsep : ∀ y : (U.valᶜ : Set X), ∃ V W : Set X,
          IsOpen V ∧ IsOpen W ∧ y.val ∈ V ∧ x ∈ W ∧ Disjoint V W := by
        intro y
        have hne : y.val ≠ x := fun h ↦ y.property (h ▸ hxU)
        exact t2_separation hne
      choose V W hVopen hWopen hyV hxW hVWdisj using hsep
      let 𝒰 : Set (Set X) := insert U.val (range V)
      have h𝒰open : ∀ O ∈ 𝒰, IsOpen O := by
        rintro O (rfl | ⟨y, rfl⟩)
        · exact U.property
        · exact hVopen y
      have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by
        ext z; simp only [mem_sUnion, mem_univ, iff_true]
        by_cases hz : z ∈ U.val
        · exact ⟨U.val, mem_insert _ _, hz⟩
        · exact ⟨V ⟨z, hz⟩, Or.inr ⟨⟨z, hz⟩, rfl⟩, hyV ⟨z, hz⟩⟩
      obtain ⟨𝒱, h𝒱sub, h𝒱card, h𝒱cov⟩ := exists_subcover_mk_le_lindelofDegree h𝒰open h𝒰cov
      let 𝒱' : Set (Set X) := {O ∈ 𝒱 | O ∈ range V}
      have h𝒱'card : #(Option 𝒱') ≤ #L.out := by
        rw [Cardinal.mk_option, Cardinal.mk_out]
        have h1 : #𝒱' ≤ L :=
          (Cardinal.mk_le_mk_of_subset (s := 𝒱') (t := 𝒱) fun _ h ↦ h.1).trans h𝒱card
        exact (add_le_add h1 le_rfl).trans
          ((Cardinal.add_eq_max hLinf).trans (max_eq_left (one_le_aleph0.trans hLinf))).le
      obtain ⟨eV, heV⟩ := exists_surjective_of_le_mk h𝒱'card
      choose yO hyO using fun O : 𝒱' ↦ O.property.2
      let f : L.out → Set D := fun i ↦
        match eV i with
        | none => ∅
        | some O => (Subtype.val : D → X) ⁻¹' O.val
      refine ⟨f, ?_, ?_⟩
      · refine mem_iInter.mpr fun i ↦ ?_
        dsimp only [f]
        cases hi : eV i with
        | none => simp only [image_empty, finite_empty, Finite.isClosed, IsClosed.closure_eq,
            compl_empty, mem_univ]
        | some O =>
          intro hxcl
          obtain ⟨z, hzW, ⟨d, hdO, rfl⟩⟩ :=
            mem_closure_iff.mp hxcl (W (yO O)) (hWopen (yO O)) (hxW (yO O))
          have hzV : d.val ∈ V (yO O) := (hyO O).symm ▸ hdO
          exact Set.disjoint_left.mp (hVWdisj (yO O)) hzV hzW
      · intro z hzf
        by_contra hzU
        rcases mem_sUnion.mp (h𝒱cov.symm ▸ mem_univ z) with ⟨O, hO𝒱, hzO⟩
        have hOmem : O ∈ 𝒱' := by
          rcases h𝒱sub hO𝒱 with rfl | hrange
          · exact absurd hzO hzU
          · exact ⟨hO𝒱, hrange⟩
        obtain ⟨i, hi⟩ := heV (some ⟨O, hOmem⟩)
        have hzncl : z ∉ closure ((Subtype.val : D → X) '' f i) := mem_iInter.mp hzf i
        apply hzncl
        rw [mem_closure_iff]
        intro G hGopen hzG
        have hOopen : IsOpen O := h𝒰open O (h𝒱sub hO𝒱)
        obtain ⟨w, ⟨hwG, hwO⟩, hwD⟩ :=
          dense_iff_inter_open.mp hDdense (G ∩ O) (hGopen.inter hOopen) ⟨z, hzG, hzO⟩
        refine ⟨w, hwG, ⟨⟨w, hwD⟩, ?_, rfl⟩⟩
        simp only [f, hi]
        exact hwO
    ext x
    constructor
    · intro hx1
      obtain ⟨f, hxf, hf1⟩ := hnet U₁ x hx1
      have hf2 : f ∈ code U₂ := hEq ▸ hf1
      exact hf2 hxf
    · intro hx2
      obtain ⟨f, hxf, hf2⟩ := hnet U₂ x hx2
      have hf1 : f ∈ code U₁ := hEq.symm ▸ hf2
      exact hf1 hxf
  refine ⟨{U : Set X | IsOpen U}, isTopologicalBasis_opens, ?_⟩
  calc
    #{U : Set X | IsOpen U} ≤ #(Set (L.out → Set D)) := Cardinal.mk_le_of_injective hcode_inj
    _ = (2 : Cardinal.{u}) ^ #(L.out → Set D) := Cardinal.mk_set
    _ = (2 : Cardinal.{u}) ^ (#(Set D) ^ #L.out) := by
      rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
    _ = (2 : Cardinal.{u}) ^ (((2 : Cardinal.{u}) ^ #D) ^ L) := by
      rw [Cardinal.mk_set, Cardinal.mk_out]
    _ = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ (#D * L)) := by
      rw [← Cardinal.power_mul]
    _ ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ (d * L)) :=
      Cardinal.power_le_power_left (by norm_num)
        (Cardinal.power_le_power_left (by norm_num) (mul_le_mul' hDcard le_rfl))

/-- Zorn's lemma helper: every family `cand` of sets contains a maximal pairwise disjoint
subfamily `𝒜 ⊆ cand`. -/
private theorem exists_maximal_pairwiseDisjoint_subset {X : Type u} (cand : Set (Set X)) :
    ∃ 𝒜 ⊆ cand, 𝒜.PairwiseDisjoint id ∧
      ∀ U ∈ cand, (∀ U' ∈ 𝒜, Disjoint U U') → U ∈ 𝒜 := by
  let Chains : Set (Set (Set X)) := {𝒞 | 𝒞 ⊆ cand ∧ 𝒞.PairwiseDisjoint id}
  obtain ⟨𝒜, h𝒜max⟩ := zorn_subset Chains fun ch hch hchain ↦ by
    refine ⟨⋃₀ ch, ⟨?_, ?_⟩, fun c hc ↦ subset_sUnion_of_mem hc⟩
    · rintro U ⟨c, hc, hUc⟩
      exact (hch hc).1 hUc
    · rintro U₁ ⟨c₁, hc₁, hU₁⟩ U₂ ⟨c₂, hc₂, hU₂⟩ hne
      rcases hchain.total hc₁ hc₂ with h12 | h21
      · exact (hch hc₂).2 (h12 hU₁) hU₂ hne
      · exact (hch hc₁).2 hU₁ (h21 hU₂) hne
  refine ⟨𝒜, h𝒜max.prop.1, h𝒜max.prop.2, fun U hU hdisjU ↦ ?_⟩
  have hins : insert U 𝒜 ∈ Chains := by
    refine ⟨insert_subset hU h𝒜max.prop.1, ?_⟩
    intro U₁ h₁ U₂ h₂ hne
    rcases h₁ with rfl | h₁' <;> rcases h₂ with rfl | h₂'
    · exact absurd rfl hne
    · exact hdisjU U₂ h₂'
    · exact (hdisjU U₁ h₁').symm
    · exact h𝒜max.prop.2 h₁' h₂' hne
  exact h𝒜max.le_of_ge hins (subset_insert U 𝒜) (mem_insert U 𝒜)

/-- Surjection helper: any set `s` of cardinality `≤ lam` (with `ℵ₀ ≤ lam`) can be enumerated by
`lam.out → Option s`. -/
private theorem exists_option_surj_of_mk_le {α : Type u} {lam : Cardinal.{u}}
    (hlam : (ℵ₀ : Cardinal.{u}) ≤ lam) (hle : #α ≤ lam) :
    ∃ e : lam.out → Option α, ∀ a : α, ∃ i, e i = some a := by
  have hopt : #(Option α) ≤ #lam.out := by
    rw [Cardinal.mk_option, Cardinal.mk_out]
    exact (add_le_add hle le_rfl).trans
      ((Cardinal.add_eq_max hlam).trans (max_eq_left (one_le_aleph0.trans hlam))).le
  obtain ⟨e, he⟩ := exists_surjective_of_le_mk hopt
  exact ⟨e, fun a ↦ he (some a)⟩

/-- Cardinality bound for one transfinite step of the Hausdorff density bound
`d(X) ≤ χ(X) ^ (c(X) * L(X))`. -/
private theorem mk_density_step_le {X : Type u} {κ lam μ : Cardinal.{u}}
    (hlam : (ℵ₀ : Cardinal.{u}) ≤ lam) (hμinf : (ℵ₀ : Cardinal.{u}) ≤ μ)
    (hκ_le_μ : κ ≤ μ) (hμ_pow : μ ^ lam = μ)
    (pick : (lam.out → lam.out → Option (X × κ.out)) → Set X)
    (hpick : ∀ F, #(pick F) ≤ (1 : Cardinal.{u}))
    {S : Set X} (hS_card : #S ≤ μ) :
    #((S ∪ ⋃ F : (lam.out → lam.out → Option (S × κ.out)),
      pick (fun j i ↦ (F j i).map fun p ↦ (p.1.val, p.2))) : Set X) ≤ μ := by
  have hOpt : #(Option (S × κ.out)) ≤ μ := by
    rw [Cardinal.mk_option, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_out]
    calc
      #S * κ + 1 ≤ μ * μ + 1 := add_le_add (mul_le_mul' hS_card hκ_le_μ) le_rfl
      _ = μ := by
        rw [Cardinal.mul_eq_self hμinf, Cardinal.add_eq_max hμinf,
          max_eq_left (one_le_aleph0.trans hμinf)]
  have hidx_card : #(lam.out → lam.out → Option (S × κ.out)) ≤ μ := by
    calc
      #(lam.out → lam.out → Option (S × κ.out))
          = (#(Option (S × κ.out)) ^ #lam.out) ^ #lam.out := by
        rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id,
          Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
      _ = #(Option (S × κ.out)) ^ (lam * lam) := by
        rw [Cardinal.mk_out, ← Cardinal.power_mul]
      _ = #(Option (S × κ.out)) ^ lam := by rw [Cardinal.mul_eq_self hlam]
      _ ≤ μ ^ lam := Cardinal.power_le_power_right hOpt
      _ = μ := hμ_pow
  have hbig : #(⋃ F : (lam.out → lam.out → Option (S × κ.out)),
      pick (fun j i ↦ (F j i).map fun p ↦ (p.1.val, p.2))) ≤ μ := by
    calc
      _ ≤ #(lam.out → lam.out → Option (S × κ.out)) * (1 : Cardinal.{u}) :=
        mk_iUnion_le_mul _ (fun F ↦ hpick _)
      _ = #(lam.out → lam.out → Option (S × κ.out)) := mul_one _
      _ ≤ μ := hidx_card
  calc
    _ ≤ #S + #(⋃ F : (lam.out → lam.out → Option (S × κ.out)),
        pick (fun j i ↦ (F j i).map fun p ↦ (p.1.val, p.2))) := Cardinal.mk_union_le _ _
    _ ≤ μ + μ := add_le_add hS_card hbig
    _ = μ := by rw [Cardinal.add_eq_max hμinf, max_self]

/-- **Hausdorff density bound via character, cellularity, and Lindelöf degree**: for every `T₂`
space `X` (without regularity!), `d(X) ≤ χ(X) ^ (c(X) * L(X))`. -/
theorem density_le_character_pow_cellularity_mul_lindelofDegree (X : Type u) [TopologicalSpace X]
    [T2Space X] :
    density X ≤ character X ^ (cellularity X * lindelofDegree X) := by
  classical
  by_cases hneX : Nonempty X
  swap
  · rw [not_nonempty_iff] at hneX
    have hd : density X ≤ (ℵ₀ : Cardinal.{u}) :=
      (density_le_of_dense (D := ∅) (by
        rw [dense_iff_inter_open]; intro U _ ⟨x, _⟩; exact (IsEmpty.false x).elim)).trans
        (max_le le_rfl (by simp))
    have hχinf : (ℵ₀ : Cardinal.{u}) ≤ character X := aleph0_le_character X
    have hcL_pos : (1 : Cardinal.{u}) ≤ cellularity X * lindelofDegree X := by
      rw [mul_le_max_of_aleph0_le (aleph0_le_cellularity X) (aleph0_le_lindelofDegree X)]
      exact one_le_aleph0.trans ((aleph0_le_cellularity X).trans (le_max_left _ _))
    exact hd.trans (hχinf.trans (Cardinal.self_le_power (character X) hcL_pos))
  obtain ⟨x₀⟩ := hneX
  set κ : Cardinal.{u} := character X
  set lam : Cardinal.{u} := cellularity X * lindelofDegree X
  set μ : Cardinal.{u} := κ ^ lam
  have hκinf : (ℵ₀ : Cardinal.{u}) ≤ κ := aleph0_le_character X
  have hc_le : cellularity X ≤ lam := by
    change cellularity X ≤ cellularity X * lindelofDegree X
    rw [mul_le_max_of_aleph0_le (aleph0_le_cellularity X) (aleph0_le_lindelofDegree X)]
    exact le_max_left _ _
  have hL_le : lindelofDegree X ≤ lam := by
    change lindelofDegree X ≤ cellularity X * lindelofDegree X
    rw [mul_le_max_of_aleph0_le (aleph0_le_cellularity X) (aleph0_le_lindelofDegree X)]
    exact le_max_right _ _
  have hlam : (ℵ₀ : Cardinal.{u}) ≤ lam := (aleph0_le_cellularity X).trans hc_le
  have h2lam_le_μ : (2 : Cardinal.{u}) ^ lam ≤ μ :=
    Cardinal.power_le_power_right ((by norm_num : (2 : Cardinal.{u}) ≤ ℵ₀).trans hκinf)
  have hμinf : (ℵ₀ : Cardinal.{u}) ≤ μ :=
    (hlam.trans (Cardinal.cantor lam).le).trans h2lam_le_μ
  have hκ_le_μ : κ ≤ μ := Cardinal.self_le_power κ (one_le_aleph0.trans hlam)
  have hμ_pow : μ ^ lam = μ := by
    change (κ ^ lam) ^ lam = κ ^ lam
    rw [← Cardinal.power_mul, Cardinal.mul_eq_self hlam]
  have hsucc_le_μ : Order.succ lam ≤ μ :=
    (Order.succ_le_of_lt (Cardinal.cantor lam)).trans h2lam_le_μ
  rw [density_le_iff hμinf]
  obtain ⟨B, hBopen, hBbase⟩ := exists_indexed_nhds_basis (X := X) hκinf le_rfl
  let Λ := (Order.succ lam).ord.ToType
  let unionOf (f : lam.out → Option (X × κ.out)) : Set X :=
    ⋃ i : lam.out, match f i with | none => ∅ | some p => B p.1 p.2
  let pick (F : lam.out → lam.out → Option (X × κ.out)) : Set X :=
    if h : (⋃ j : lam.out, closure (unionOf (F j)))ᶜ.Nonempty then
      {Classical.choose h}
    else ∅
  have hpick_le : ∀ F, #(pick F) ≤ (1 : Cardinal.{u}) := fun F ↦ by
    dsimp only [pick]; split_ifs
    · rw [Cardinal.mk_singleton]
    · simp only [mk_eq_zero, zero_le]
  let step (S : Set X) : Set X :=
    S ∪ ⋃ F : (lam.out → lam.out → Option (S × κ.out)),
      pick (fun j i ↦ (F j i).map fun p ↦ (p.1.val, p.2))
  let A : Λ → Set X :=
    WellFounded.fix (wellFounded_lt (α := Λ)) fun α rec ↦
      step ({x₀} ∪ ⋃ β : Set.Iio α, rec β.val β.property)
  have hA_eq : ∀ α : Λ, A α = step ({x₀} ∪ ⋃ β : Set.Iio α, A β.val) := fun α ↦ by
    dsimp only [A]; rw [WellFounded.fix_eq]
  have hA_card : ∀ α : Λ, #(A α) ≤ μ := fun α ↦ by
    refine wellFounded_lt.induction (C := fun α ↦ #(A α) ≤ μ) α fun α ih ↦ ?_
    rw [hA_eq α]
    refine mk_density_step_le hlam hμinf hκ_le_μ hμ_pow pick hpick_le ?_
    have hU : #(⋃ β : Set.Iio α, A β.val) ≤ μ := by
      calc
        #(⋃ β : Set.Iio α, A β.val) ≤ #(Set.Iio α) * μ :=
          mk_iUnion_le_mul (fun β : Set.Iio α ↦ A β.val) (fun β ↦ ih β.val β.property)
        _ ≤ lam * μ := mul_le_mul' (mk_Iio_succ_ord α) le_rfl
        _ ≤ μ * μ := mul_le_mul' ((Order.le_succ lam).trans hsucc_le_μ) le_rfl
        _ = μ := Cardinal.mul_eq_self hμinf
    calc
      #(({x₀} : Set X) ∪ ⋃ β : Set.Iio α, A β.val : Set _)
          ≤ #({x₀} : Set X) + #(⋃ β : Set.Iio α, A β.val) := Cardinal.mk_union_le _ _
      _ ≤ 1 + μ := by rw [Cardinal.mk_singleton]; exact add_le_add le_rfl hU
      _ = μ := by
        rw [add_comm, Cardinal.add_eq_max hμinf, max_eq_left (one_le_aleph0.trans hμinf)]
  let A_all : Set X := ⋃ α : Λ, A α
  have hA_all_card : #A_all ≤ μ := by
    have hΛ : #Λ = Order.succ lam := by
      change #((Order.succ lam).ord.ToType) = Order.succ lam
      rw [Cardinal.mk_toType, Cardinal.card_ord]
    calc
      #A_all ≤ #Λ * μ := mk_iUnion_le_mul A hA_card
      _ ≤ μ * μ := mul_le_mul' (hΛ ▸ hsucc_le_μ) le_rfl
      _ = μ := Cardinal.mul_eq_self hμinf
  refine ⟨A_all, ?_, hA_all_card⟩
  rw [dense_iff_inter_open]
  intro V hVopen ⟨p, hpV⟩
  by_contra hdisjA
  have hAsubVc : A_all ⊆ Vᶜ := fun x hxA hxV ↦ hdisjA ⟨x, hxV, hxA⟩
  have hsep : ∀ y : (Vᶜ : Set X), ∃ G W : Set X,
      IsOpen G ∧ IsOpen W ∧ y.val ∈ G ∧ p ∈ W ∧ Disjoint G W := fun y ↦
    t2_separation (fun h ↦ y.property (h ▸ hpV))
  choose G W hGopen hWopen hyG hpW hGWdisj using hsep
  let 𝒰 : Set (Set X) := insert V (range G)
  have h𝒰open : ∀ O ∈ 𝒰, IsOpen O := by rintro O (rfl | ⟨y, rfl⟩); exacts [hVopen, hGopen y]
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by
    ext z; simp only [mem_sUnion, mem_univ, iff_true]
    exact if hz : z ∈ V then ⟨V, mem_insert _ _, hz⟩
      else ⟨G ⟨z, hz⟩, Or.inr ⟨⟨z, hz⟩, rfl⟩, hyG ⟨z, hz⟩⟩
  obtain ⟨𝒱, h𝒱sub, h𝒱card, h𝒱cov⟩ := exists_subcover_mk_le_lindelofDegree h𝒰open h𝒰cov
  let 𝒱' : Set (Set X) := {O ∈ 𝒱 | O ∈ range G}
  have h𝒱'card : #𝒱' ≤ lam :=
    (Cardinal.mk_le_mk_of_subset (s := 𝒱') (t := 𝒱) fun _ h ↦ h.1).trans (h𝒱card.trans hL_le)
  choose yO hyO using fun O : 𝒱' ↦ O.property.2
  let cand (O : 𝒱') : Set (Set X) :=
    {U | (∃ q : A_all × κ.out, B q.1.val q.2 = U) ∧ Disjoint U (W (yO O))}
  choose 𝒜 h𝒜sub h𝒜disj h𝒜max using fun O : 𝒱' ↦ exists_maximal_pairwiseDisjoint_subset (cand O)
  have h𝒜card : ∀ O : 𝒱', #(𝒜 O) ≤ lam := fun O ↦
    (mk_le_cellularity (fun U hU ↦ by
      rcases (h𝒜sub O hU).1 with ⟨⟨⟨x, _⟩, i⟩, rfl⟩
      exact ⟨(hBopen x i).1, ⟨x, (hBopen x i).2⟩⟩) (h𝒜disj O)).trans hc_le
  choose qO hqO using fun (O : 𝒱') (U : 𝒜 O) ↦ (h𝒜sub O U.property).1
  choose αO hαO using fun (O : 𝒱') (U : 𝒜 O) ↦ mem_iUnion.mp (qO O U).1.property
  have htot_card : #(Σ O : 𝒱', 𝒜 O) ≤ lam := by
    calc
      #(Σ O : 𝒱', 𝒜 O) = Cardinal.sum (fun O : 𝒱' ↦ #(𝒜 O)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : 𝒱' ↦ lam) := Cardinal.sum_le_sum _ _ h𝒜card
      _ = #𝒱' * lam := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ ≤ lam * lam := mul_le_mul' h𝒱'card le_rfl
      _ = lam := Cardinal.mul_eq_self hlam
  obtain ⟨γ₀, hγ₀⟩ := bddAbove_succ_ord hlam htot_card (fun p : Σ O : 𝒱', 𝒜 O ↦ αO p.1 p.2)
  obtain ⟨γ, hγgt⟩ := exists_gt_succ_ord hlam γ₀
  let Sγ : Set X := {x₀} ∪ ⋃ β : Set.Iio γ, A β.val
  have hmemSγ : ∀ (O : 𝒱') (U : 𝒜 O), (qO O U).1.val ∈ Sγ := fun O U ↦
    Or.inr (mem_iUnion.mpr ⟨⟨αO O U, (hγ₀ ⟨O, U⟩).trans_lt hγgt⟩, hαO O U⟩)
  obtain ⟨eV, heV⟩ := exists_option_surj_of_mk_le hlam h𝒱'card
  choose eA heA using fun O : 𝒱' ↦ exists_option_surj_of_mk_le hlam (h𝒜card O)
  let F : lam.out → lam.out → Option (Sγ × κ.out) := fun j i ↦
    (eV j).bind fun O ↦ (eA O i).map fun U ↦ (⟨(qO O U).1.val, hmemSγ O U⟩, (qO O U).2)
  let F' : lam.out → lam.out → Option (X × κ.out) :=
    fun j i ↦ (F j i).map fun q ↦ (q.1.val, q.2)
  have hunion_eq : ∀ (j : lam.out) (O : 𝒱'), eV j = some O → unionOf (F' j) = ⋃₀ 𝒜 O := by
    intro j O hj; ext z
    simp only [unionOf, F', F, hj, Option.bind_some, mem_iUnion, mem_sUnion]
    constructor
    · rintro ⟨i, hzi⟩
      cases hAi : eA O i with
      | none => simp only [hAi, Option.map_none, mem_empty_iff_false] at hzi
      | some U =>
        simp only [hAi, Option.map_some] at hzi
        exact ⟨U.val, U.property, (hqO O U) ▸ hzi⟩
    · rintro ⟨U, hU, hzU⟩
      obtain ⟨i, hi⟩ := heA O ⟨U, hU⟩
      refine ⟨i, ?_⟩
      simp only [hi, Option.map_some]
      exact (hqO O ⟨U, hU⟩).symm ▸ hzU
  have hunion_none : ∀ j : lam.out, eV j = none → unionOf (F' j) = ∅ := fun j hj ↦ by
    ext z; simp only [Option.map_bind, comp_apply, Option.map_map, hj, Option.bind_none,
        iUnion_empty, mem_empty_iff_false, unionOf, F', F]
  have hne_compl : (⋃ j : lam.out, closure (unionOf (F' j)))ᶜ.Nonempty := by
    refine ⟨p, ?_⟩
    simp only [mem_compl_iff, mem_iUnion, not_exists]
    intro j hpj
    cases hj : eV j with
    | none => rw [hunion_none j hj, closure_empty] at hpj; exact hpj
    | some O =>
      rw [hunion_eq j O hj] at hpj
      obtain ⟨z, hzW, hzU⟩ := mem_closure_iff.mp hpj (W (yO O)) (hWopen (yO O)) (hpW (yO O))
      rcases mem_sUnion.mp hzU with ⟨U, hU, hzU'⟩
      exact Set.disjoint_left.mp (h𝒜sub O hU).2 hzU' hzW
  let x : X := Classical.choose hne_compl
  have hx_not_cl : x ∈ (⋃ j : lam.out, closure (unionOf (F' j)))ᶜ := Classical.choose_spec hne_compl
  have hxA : x ∈ A_all := by
    refine mem_iUnion.mpr ⟨γ, ?_⟩
    rw [hA_eq γ]
    refine Or.inr (mem_iUnion.mpr ⟨F, ?_⟩)
    change x ∈ pick F'; dsimp only [pick]; rw [dite_eq_left hne_compl]; rfl
  rcases mem_sUnion.mp (h𝒱cov.symm ▸ mem_univ x) with ⟨O, hO𝒱, hxO⟩
  have hOmem : O ∈ 𝒱' := by
    rcases h𝒱sub hO𝒱 with rfl | hrange
    · exact absurd hxO (hAsubVc hxA)
    · exact ⟨hO𝒱, hrange⟩
  let O' : 𝒱' := ⟨O, hOmem⟩
  have hx_not_clW : x ∉ closure (W (yO O')) := by
    intro hxcl
    obtain ⟨z, hzG, hzW⟩ :=
      mem_closure_iff.mp hxcl (G (yO O')) (hGopen (yO O')) ((hyO O').symm ▸ hxO)
    exact Set.disjoint_left.mp (hGWdisj (yO O')) hzG hzW
  obtain ⟨j₀, hj₀⟩ := heV O'
  have hx_not_clA : x ∉ closure (⋃₀ 𝒜 O') := fun hxcl ↦
    hx_not_cl (mem_iUnion.mpr ⟨j₀, (hunion_eq j₀ O' hj₀).symm ▸ hxcl⟩)
  obtain ⟨i, hiSub⟩ := hBbase x ((closure (W (yO O')))ᶜ ∩ (closure (⋃₀ 𝒜 O'))ᶜ)
    (isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl)
    ⟨hx_not_clW, hx_not_clA⟩
  have hBin : B x i ∈ 𝒜 O' := h𝒜max O' (B x i)
    ⟨⟨(⟨x, hxA⟩, i), rfl⟩, Set.disjoint_left.mpr fun z hzB hzW ↦ (hiSub hzB).1 (subset_closure hzW)⟩
    fun U' hU' ↦ Set.disjoint_left.mpr fun z hzB hzU' ↦
      (hiSub hzB).2 (subset_closure (mem_sUnion.mpr ⟨U', hU', hzU'⟩))
  exact hx_not_clA (subset_closure (mem_sUnion.mpr ⟨B x i, hBin, (hBopen x i).2⟩))

/-! ### Corollaries at `ℵ₀` and `𝔠 = 2 ^ ℵ₀` for the Classic Six -/

/-- If `w(X) ≤ ℵ₀` on a `T₀` space, then `|X| ≤ 𝔠`. -/
theorem card_le_continuum_of_weight_le_aleph0 [T0Space X]
    (hw : weight X ≤ (ℵ₀ : Cardinal.{u})) : card X ≤ (𝔠 : Cardinal.{u}) := by
  calc
    card X ≤ 2 ^ weight X := card_le_two_pow_weight X
    _ ≤ 2 ^ (ℵ₀ : Cardinal.{u}) := Cardinal.power_le_power_left (by norm_num) hw
    _ = 𝔠 := Cardinal.two_power_aleph0

/-- If `|X| ≤ ℵ₀`, then `w(X) ≤ 𝔠`. -/
theorem weight_le_continuum_of_card_le_aleph0
    (hX : card X ≤ (ℵ₀ : Cardinal.{u})) : weight X ≤ (𝔠 : Cardinal.{u}) := by
  calc
    weight X ≤ 2 ^ card X := weight_le_two_pow_card X
    _ ≤ 2 ^ (ℵ₀ : Cardinal.{u}) := Cardinal.power_le_power_left (by norm_num) hX
    _ = 𝔠 := Cardinal.two_power_aleph0

/-- Pospíšil corollary (`T₂`): if `d(X) ≤ 𝔠` and `χ(X) ≤ ℵ₀`, then `|X| ≤ 𝔠`. -/
theorem card_le_continuum_of_density_le_continuum_of_character_le_aleph0 [T2Space X]
    (hd : density X ≤ (𝔠 : Cardinal.{u})) (hχ : character X ≤ (ℵ₀ : Cardinal.{u})) :
    card X ≤ (𝔠 : Cardinal.{u}) := by
  calc
    card X ≤ density X ^ character X := card_le_density_pow_character X
    _ ≤ 𝔠 ^ character X := Cardinal.power_le_power_right hd
    _ ≤ 𝔠 ^ (ℵ₀ : Cardinal.{u}) :=
      Cardinal.power_le_power_left (ne_of_gt Cardinal.continuum_pos) hχ
    _ = (2 ^ (ℵ₀ : Cardinal.{u})) ^ (ℵ₀ : Cardinal.{u}) := by rw [Cardinal.two_power_aleph0]
    _ = 2 ^ (ℵ₀ : Cardinal.{u}) := two_pow_pow_le le_rfl
    _ = 𝔠 := Cardinal.two_power_aleph0

/-- Hajnal–Juhász corollary (`T₂`): if `c(X) ≤ ℵ₀` and `χ(X) ≤ ℵ₀`, then `|X| ≤ 𝔠`. -/
theorem card_le_continuum_of_cellularity_le_aleph0_of_character_le_aleph0 [T2Space X]
    (hc : cellularity X ≤ (ℵ₀ : Cardinal.{u})) (hχ : character X ≤ (ℵ₀ : Cardinal.{u})) :
    card X ≤ (𝔠 : Cardinal.{u}) := by
  calc
    card X ≤ 2 ^ (cellularity X * character X) := card_le_two_pow_cellularity_mul_character X
    _ ≤ 2 ^ ((ℵ₀ : Cardinal.{u}) * ℵ₀) :=
      Cardinal.power_le_power_left (by norm_num) (mul_le_mul' hc hχ)
    _ = 2 ^ (ℵ₀ : Cardinal.{u}) := by rw [Cardinal.mul_eq_self le_rfl]
    _ = 𝔠 := Cardinal.two_power_aleph0

/-- Arhangel'skiĭ corollary (`T₂`): if `χ(X) ≤ ℵ₀` and `L(X) ≤ ℵ₀`, then `|X| ≤ 𝔠`. -/
theorem card_le_continuum_of_character_le_aleph0_of_lindelofDegree_le_aleph0 [T2Space X]
    (hχ : character X ≤ (ℵ₀ : Cardinal.{u})) (hL : lindelofDegree X ≤ (ℵ₀ : Cardinal.{u})) :
    card X ≤ (𝔠 : Cardinal.{u}) := by
  calc
    card X ≤ 2 ^ (character X * lindelofDegree X) :=
      card_le_two_pow_character_mul_lindelofDegree X
    _ ≤ 2 ^ ((ℵ₀ : Cardinal.{u}) * ℵ₀) :=
      Cardinal.power_le_power_left (by norm_num) (mul_le_mul' hχ hL)
    _ = 2 ^ (ℵ₀ : Cardinal.{u}) := by rw [Cardinal.mul_eq_self le_rfl]
    _ = 𝔠 := Cardinal.two_power_aleph0

/-- Hausdorff density corollary (`T₂`): if `c(X) ≤ ℵ₀`, `L(X) ≤ ℵ₀`, and `χ(X) ≤ 𝔠`, then
`d(X) ≤ 𝔠`. (Pure ZFC, no regularity needed.) -/
theorem density_le_continuum_of_ccc_lindelof_character_le_continuum [T2Space X]
    (hc : cellularity X ≤ (ℵ₀ : Cardinal.{u}))
    (hL : lindelofDegree X ≤ (ℵ₀ : Cardinal.{u})) (hχ : character X ≤ (𝔠 : Cardinal.{u})) :
    density X ≤ (𝔠 : Cardinal.{u}) := by
  calc
    density X ≤ character X ^ (cellularity X * lindelofDegree X) :=
      density_le_character_pow_cellularity_mul_lindelofDegree X
    _ ≤ 𝔠 ^ (cellularity X * lindelofDegree X) := Cardinal.power_le_power_right hχ
    _ ≤ 𝔠 ^ ((ℵ₀ : Cardinal.{u}) * ℵ₀) :=
      Cardinal.power_le_power_left (ne_of_gt Cardinal.continuum_pos) (mul_le_mul' hc hL)
    _ = (2 ^ (ℵ₀ : Cardinal.{u})) ^ (ℵ₀ : Cardinal.{u}) := by
      rw [Cardinal.mul_eq_self le_rfl, Cardinal.two_power_aleph0]
    _ = 2 ^ (ℵ₀ : Cardinal.{u}) := two_pow_pow_le le_rfl
    _ = 𝔠 := Cardinal.two_power_aleph0

/-! ### Generalized Continuum Hypothesis (`GCH`) and no-intermediate-cardinal lemmas -/

/-- The Generalized Continuum Hypothesis at universe `u`: `2 ^ κ = Order.succ κ` for every
infinite cardinal `κ`. -/
def GCH : Prop :=
  ∀ κ : Cardinal.{u}, (ℵ₀ : Cardinal.{u}) ≤ κ → (2 : Cardinal.{u}) ^ κ = Order.succ κ

/-- Under `GCH`, no cardinal lies strictly between `κ` and `2 ^ κ` (for `ℵ₀ ≤ κ`). -/
theorem not_strict_between_of_gch (hgch : GCH.{u}) {κ μ : Cardinal.{u}}
    (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) (h1 : κ < μ) (h2 : μ < (2 : Cardinal.{u}) ^ κ) : False := by
  rw [hgch κ hκ] at h2
  exact not_lt.mpr (Order.succ_le_of_lt h1) h2

/-- Under `CH` (`𝔠 = ℵ₁`), no cardinal lies strictly between `ℵ₀` and `𝔠`. -/
theorem not_strict_between_aleph0_continuum_of_ch
    (hch : (𝔠 : Cardinal.{u}) = Cardinal.aleph 1) {μ : Cardinal.{u}}
    (h1 : (ℵ₀ : Cardinal.{u}) < μ) (h2 : μ < (𝔠 : Cardinal.{u})) : False := by
  rw [hch, ← Cardinal.succ_aleph0] at h2
  exact not_lt.mpr (Order.succ_le_of_lt h1) h2

/-- `GCH` implies `CH` (`𝔠 = ℵ₁`). -/
theorem ch_of_gch (hgch : GCH.{u}) : (𝔠 : Cardinal.{u}) = Cardinal.aleph 1 := by
  rw [← Cardinal.two_power_aleph0, hgch ℵ₀ le_rfl, Cardinal.succ_aleph0]

end TopologyByExample.Cardinals
