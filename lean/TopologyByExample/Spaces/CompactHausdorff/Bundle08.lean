/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Nth
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Spaces.General.Bundle21
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.Polish.Bundle12
public import TopologyByExample.Theorems.CompactHausdorff.Bundle02
public import TopologyByExample.Theorems.CompactHausdorff.Bundle05
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle06
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness

/-!
# `TopologyByExample.Spaces.CompactHausdorff.Bundle08`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CompactHausdorffBatch8ChSequentialS
section _Consolidated_001

/-!
# CH compact Hausdorff sequential, scattered, hereditarily separable, non-Fréchet–Urysohn space

Under the Continuum Hypothesis (`Cardinal.continuum.{0} = Cardinal.aleph 1`), we construct a
compact Hausdorff space `TopologyByExample.ChSequentialScatteredS.Space hCH : Type` as the
one-point compactification of a locally compact, locally countable, zero-dimensional, Hausdorff
space `LocalSpace hCH` on `ℕ ⊕ OmegaOne` whose closed subspace `range Sum.inr` is homeomorphic to
`TodorcevicStrongSSpace`.

## Construction overview

Using `CH`, we fix a bijection `enumSets hCH : OmegaOne ≃ Set ℕ`. By well-founded recursion on
`α : OmegaOne`, we define decreasing basic neighbourhoods `V α m ⊆ ℕ ⊕ Iic α` (`m : ℕ`) around
`Sum.inr α` whose trace on `range Sum.inr` is the compact clopen basis `W α m` of
`TodorcevicStrongSSpace`:

* On each countable initial open subspace `YStage α = ℕ ⊕ Iio α`, we maintain that the topology is
  locally compact, zero-dimensional, Hausdorff, and that no compact subset covers `Sum.inl '' univ`.
* At stage `α`, we take a monotone compact clopen exhaustion `K_0 ⊆ K_1 ⊆ ...` of `YStage α` and
  extract an infinite subset `F ⊆ ℕ` whose image is closed discrete in `YStage α`.
* The compact clopen slices `C_k = Sum.inr '' (W α k \ W α (k + 1))` are expanded inductively to
  pairwise disjoint compact clopen subsets `C̃_k ⊆ YStage α` missing `Sum.inl '' F`, meeting
  `range Sum.inr` exactly in `C_k`, and missing `K_m` whenever `m ≤ k` and `K_m ∩ C_k = ∅`.
* If `A = enumSets hCH α` is infinite, `Sum.inl '' A` is closed in `YStage α`, and `Sum.inl '' A`
  meets only finitely many `C̃_k`, we attach an injective sequence `a : ℕ → ℕ` in `A` disjoint from
  `⋃_k C̃_k` while keeping `F \ range a` infinite, setting
  `V α m = {Sum.inr α} ∪ ⋃_{k ≥ m} (C̃_k ∪ {Sum.inl (a k)})`; otherwise
  `V α m = {Sum.inr α} ∪ ⋃_{k ≥ m} C̃_k`.

## Main properties

In `OnePoint (LocalSpace hCH)`:
* No compact subset of `LocalSpace hCH` covers `Sum.inl '' univ`, so
  `∞ ∈ closure (Sum.inl '' univ)`, while no infinite subset of `ℕ` is closed discrete in
  `LocalSpace hCH`, preventing any sequence in `Sum.inl '' univ` from converging to `∞`. Hence the
  space is not Fréchet–Urysohn.
* Every closed subset of `LocalSpace hCH` whose trace on `TodorcevicStrongSSpace` is compact is
  itself compact; combined with `OnePoint TodorcevicStrongSSpace` being Fréchet–Urysohn, this
  yields sequentiality.
* Decomposition into `{∞}`, `Sum.inl '' univ`, and `TodorcevicStrongSSpace` yields hereditary
  separability, separability, ccc, scatteredness, and zero-dimensionality.
* Failure of Fréchet–Urysohn together with sequentiality and countable tightness rules out
  radiality, complete normality (`T₅*`), first countability, and Corson compactness.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Order
open scoped TopologyByExample OnePoint

namespace TopologyByExample.ChSequentialScatteredS

/-! ### Section 1: Basic helpers, `CH` enumeration, and `TodorcevicStrongSSpace` slices -/

/-- Underlying carrier of the locally compact space before one-point compactification. -/
private abbrev Y : Type := ℕ ⊕ OmegaOne

/-- The `m`-th basic compact clopen neighbourhood of `α` in `TodorcevicStrongSSpace`. -/
private abbrev W (α : OmegaOne) (m : ℕ) : Set OmegaOne :=
  TodorcevicStrongS.basicSet TodorcevicStrongS.chosenScale TodorcevicStrongS.chosenScale α m

/-- The open initial segment `Iio α`, viewed as a subset of `TodorcevicStrongSSpace`. -/
private def IioX (α : OmegaOne) : Set TodorcevicStrongSSpace :=
  (Iio α : Set OmegaOne)

private theorem hb_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    CardinalCharacteristics.boundingNumber = Cardinal.aleph 1 :=
  TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch hCH

private theorem chosenScale_inj (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Injective TodorcevicStrongS.chosenScale :=
  TodorcevicStrongS.injective_of_eventually_increasing _
    (TodorcevicStrongS.chosenScale_spec (hb_of_ch hCH)).2.1

/-- Under `CH`, `OmegaOne` is in bijection with `Set ℕ`. -/
private def enumSets (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : OmegaOne ≃ Set ℕ := by
  have hcard : #OmegaOne = #(Set ℕ) := by
    change #TodorcevicStrongSSpace = #(Set ℕ)
    rw [TodorcevicStrongSSpace.cardinality, ← hCH, Cardinal.mk_set, Cardinal.mk_denumerable,
      Cardinal.two_power_aleph0]
  exact Classical.choice (Cardinal.eq.1 hcard)

private theorem enumSets_surj (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Surjective (enumSets hCH) :=
  (enumSets hCH).surjective

/-- Every infinite subset of `ℕ` splits into two disjoint infinite subsets. -/
private theorem exists_infinite_split_nat {S : Set ℕ} (hS : S.Infinite) :
    ∃ T : Set ℕ, T ⊆ S ∧ T.Infinite ∧ (S \ T).Infinite := by
  let e := Nat.nth (· ∈ S)
  have he_inj : Injective e := (Nat.nth_strictMono hS).injective
  have he_mem : ∀ k, e k ∈ S := Nat.nth_mem_of_infinite hS
  let T : Set ℕ := range fun k ↦ e (2 * k)
  have h2_inj : Injective (fun k : ℕ ↦ 2 * k) := fun a b h ↦ by dsimp only at h; omega
  have h21_inj : Injective (fun k : ℕ ↦ 2 * k + 1) := fun a b h ↦ by dsimp only at h; omega
  refine ⟨T, ?_, infinite_range_of_injective (he_inj.comp h2_inj), ?_⟩
  · rintro _ ⟨k, rfl⟩; exact he_mem (2 * k)
  · refine (infinite_range_of_injective (he_inj.comp h21_inj)).mono ?_
    rintro _ ⟨k, rfl⟩
    refine ⟨he_mem (2 * k + 1), ?_⟩
    rintro ⟨j, hj⟩
    have : 2 * j = 2 * k + 1 := he_inj hj
    omega

private theorem W_self (α : OmegaOne) (m : ℕ) : α ∈ W α m :=
  TodorcevicStrongS.self_mem_basicSet _ _ α m

private theorem W_antitone (α : OmegaOne) : Antitone (W α) :=
  TodorcevicStrongS.basicSet_antitone _ _ α

private theorem W_subset_Iic (α : OmegaOne) (m : ℕ) : W α m ⊆ Iic α :=
  inter_subset_left.trans (TodorcevicStrongS.recursiveSet_subset_Iic _ _ α)

private theorem iInter_W (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) :
    (⋂ m : ℕ, W α m) = {α} := by
  ext γ
  simp only [mem_iInter, mem_singleton_iff]
  constructor
  · intro h
    apply chosenScale_inj hCH
    funext k
    exact (h (k + 1)).2 k (Nat.lt_succ_self k)
  · intro hγ m
    rw [hγ]
    exact W_self α m

private theorem W_slice_subset_Iio (α : OmegaOne) (k : ℕ) : W α k \ W α (k + 1) ⊆ Iio α := by
  intro γ ⟨h1, h2⟩
  have hle : γ ≤ α := mem_Iic.1 (W_subset_Iic α k h1)
  have hne : γ ≠ α := fun heq ↦ h2 (heq.symm ▸ W_self α (k + 1))
  exact lt_of_le_of_ne hle hne

private theorem W_eq_insert_iUnion_slices (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (m : ℕ) :
    W α m = insert α (⋃ k ≥ m, (W α k \ W α (k + 1))) := by
  classical
  ext γ
  constructor
  · intro hγ
    by_cases hγα : γ = α
    · exact Or.inl hγα
    · right
      have hnotAll : ∃ j : ℕ, γ ∉ W α j := by
        by_contra hall
        push Not at hall
        have hmem : γ ∈ ⋂ j : ℕ, W α j := mem_iInter.2 hall
        rw [iInter_W hCH α, mem_singleton_iff] at hmem
        exact hγα hmem
      let j₀ := Nat.find hnotAll
      have hj₀ : γ ∉ W α j₀ := Nat.find_spec hnotAll
      have hm_lt : m < j₀ := by
        by_contra hle
        exact hj₀ (W_antitone α (le_of_not_gt hle) hγ)
      have hprev : γ ∈ W α (j₀ - 1) :=
        not_not.1 (Nat.find_min hnotAll (Nat.sub_lt (Nat.zero_lt_of_lt hm_lt) Nat.one_pos))
      have hj₀_eq : j₀ - 1 + 1 = j₀ :=
        Nat.sub_add_cancel (Nat.succ_le_of_lt (Nat.zero_lt_of_lt hm_lt))
      exact mem_iUnion₂.2 ⟨j₀ - 1, Nat.le_sub_one_of_lt hm_lt, hprev, hj₀_eq.symm ▸ hj₀⟩
  · intro h
    rcases h with hγα | hmem
    · rw [hγα]; exact W_self α m
    · rcases mem_iUnion₂.1 hmem with ⟨k, hkm, h1, _⟩
      exact W_antitone α hkm h1

private theorem W_slice_pairwiseDisjoint (α : OmegaOne) :
    Pairwise fun j k : ℕ ↦ Disjoint (W α j \ W α (j + 1)) (W α k \ W α (k + 1)) := by
  intro j k hjk
  rw [disjoint_left]
  intro γ hj hk
  rcases lt_or_gt_of_ne hjk with hlt | hgt
  · exact hj.2 (W_antitone α (Nat.succ_le_of_lt hlt) hk.1)
  · exact hk.2 (W_antitone α (Nat.succ_le_of_lt hgt) hj.1)

/-! ### Section 2: Stage carriers, stage topologies, and open embeddings -/

/-- The countable initial carrier `ℕ ⊕ Iio α` inside `Y`. -/
private def YStage (α : OmegaOne) : Set Y :=
  {y | match y with | Sum.inl _ => True | Sum.inr β => β < α}

private instance instCountableYStage (α : OmegaOne) : Countable (YStage α) := by
  let e : YStage α → ℕ ⊕ Iio α := fun y ↦
    match y with
    | ⟨Sum.inl n, _⟩ => Sum.inl n
    | ⟨Sum.inr β, hβ⟩ => Sum.inr ⟨β, hβ⟩
  have he : Injective e := by
    rintro ⟨y₁, hy₁⟩ ⟨y₂, hy₂⟩ hEq
    cases y₁ with
    | inl n₁ =>
      cases y₂ with
      | inl n₂ =>
        have : n₁ = n₂ := Sum.inl.inj hEq
        subst this; rfl
      | inr β₂ => exact False.elim (Sum.inl_ne_inr hEq)
    | inr β₁ =>
      cases y₂ with
      | inl n₂ => exact False.elim (Sum.inr_ne_inl hEq)
      | inr β₂ =>
        have : β₁ = β₂ := congrArg Subtype.val (Sum.inr.inj hEq)
        subst this; rfl
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  exact he.countable

/-- Generating basis of the stage-`α` topology on `YStage α`. -/
private def stageBasis (α : OmegaOne) (prev : ∀ β < α, ℕ → Set Y) : Set (Set (YStage α)) :=
  (range fun n : ℕ ↦ ({⟨Sum.inl n, trivial⟩} : Set (YStage α))) ∪
    {S : Set (YStage α) | ∃ (β : OmegaOne) (hβ : β < α) (m : ℕ),
      S = Subtype.val ⁻¹' prev β hβ m}

/-- Stage-`α` topology on `YStage α`. -/
@[instance_reducible]
private def stageTop (α : OmegaOne) (prev : ∀ β < α, ℕ → Set Y) : TopologicalSpace (YStage α) :=
  TopologicalSpace.generateFrom (stageBasis α prev)

/-- Natural inclusion `YStage β → YStage α` for `β ≤ α`. -/
private def stageIncl {β α : OmegaOne} (hβα : β ≤ α) (y : YStage β) : YStage α :=
  ⟨y.val, by
    rcases y with ⟨y, hy⟩
    cases y with
    | inl n => trivial
    | inr γ => exact lt_of_lt_of_le hy hβα⟩

private theorem stageIncl_injective {β α : OmegaOne} (hβα : β ≤ α) :
    Injective (stageIncl hβα) := fun _ _ h ↦
  Subtype.ext (congrArg (Subtype.val : YStage α → Y) h)

/-- Basic algebraic/set-theoretic invariants (`I1`–`I3`) for a stage family `prev`. -/
private def StageBase (α : OmegaOne) (prev : ∀ β < α, ℕ → Set Y) : Prop :=
  (∀ β (hβ : β < α) m,
    Sum.inr β ∈ prev β hβ m ∧
    (∀ γ, Sum.inr γ ∈ prev β hβ m → γ ≤ β)) ∧
  (∀ β (hβ : β < α), Antitone (prev β hβ)) ∧
  (∀ β (hβ : β < α) m, Sum.inr ⁻¹' prev β hβ m = W β m) ∧
  (∀ β (hβ : β < α) m γ, Sum.inr γ ∈ prev β hβ m →
    ∃ k, ∀ (hγ : γ < α), prev γ hγ k ⊆ prev β hβ m)

private theorem StageBase.prev_subset_YStage {α : OmegaOne} {prev : ∀ β < α, ℕ → Set Y}
    (hb : StageBase α prev) {β : OmegaOne} (hβ : β < α) (m : ℕ) :
    prev β hβ m ⊆ YStage α := by
  intro y hy
  cases y with
  | inl n => trivial
  | inr γ => exact lt_of_le_of_lt ((hb.1 β hβ m).2 γ hy) hβ

private theorem StageBase.prev_subset_YStage_of_lt {α : OmegaOne} {prev : ∀ β < α, ℕ → Set Y}
    (hb : StageBase α prev) {β δ : OmegaOne} (hβ : β < α) (hβδ : β < δ) (m : ℕ) :
    prev β hβ m ⊆ YStage δ := by
  intro y hy
  cases y with
  | inl n => trivial
  | inr γ => exact lt_of_le_of_lt ((hb.1 β hβ m).2 γ hy) hβδ

private theorem StageBase.isTopologicalBasis {α : OmegaOne} {prev : ∀ β < α, ℕ → Set Y}
    (hb : StageBase α prev) :
    @IsTopologicalBasis (YStage α) (stageTop α prev) (stageBasis α prev) := by
  let : TopologicalSpace (YStage α) := stageTop α prev
  refine ⟨?_, ?_, rfl⟩
  · rintro B₁ hB₁ B₂ hB₂ ⟨y, hy⟩ ⟨hy₁, hy₂⟩
    cases y with
    | inl n =>
      exact ⟨{⟨Sum.inl n, trivial⟩}, Or.inl ⟨n, rfl⟩, rfl, fun z hz ↦ by
        have : z = ⟨Sum.inl n, hy⟩ := Subtype.ext (congrArg Subtype.val hz)
        rw [this]; exact ⟨hy₁, hy₂⟩⟩
    | inr γ =>
      have hγ : γ < α := hy
      have h1 : ∃ k₁, prev γ hγ k₁ ⊆ Subtype.val '' B₁ := by
        rcases hB₁ with ⟨n, rfl⟩ | ⟨β₁, hβ₁, m₁, rfl⟩
        · exact False.elim (Sum.inr_ne_inl (congrArg Subtype.val hy₁))
        · obtain ⟨k₁, hk₁⟩ := hb.2.2.2 β₁ hβ₁ m₁ γ hy₁
          exact ⟨k₁, fun z hz ↦ ⟨⟨z, hb.prev_subset_YStage hγ k₁ hz⟩, hk₁ hγ hz, rfl⟩⟩
      have h2 : ∃ k₂, prev γ hγ k₂ ⊆ Subtype.val '' B₂ := by
        rcases hB₂ with ⟨n, rfl⟩ | ⟨β₂, hβ₂, m₂, rfl⟩
        · exact False.elim (Sum.inr_ne_inl (congrArg Subtype.val hy₂))
        · obtain ⟨k₂, hk₂⟩ := hb.2.2.2 β₂ hβ₂ m₂ γ hy₂
          exact ⟨k₂, fun z hz ↦ ⟨⟨z, hb.prev_subset_YStage hγ k₂ hz⟩, hk₂ hγ hz, rfl⟩⟩
      rcases h1 with ⟨k₁, hk₁⟩
      rcases h2 with ⟨k₂, hk₂⟩
      refine ⟨Subtype.val ⁻¹' prev γ hγ (max k₁ k₂), Or.inr ⟨γ, hγ, max k₁ k₂, rfl⟩,
        (hb.1 γ hγ _).1, fun z hz ↦ ⟨?_, ?_⟩⟩
      · rcases hk₁ (hb.2.1 γ hγ (le_max_left k₁ k₂) hz) with ⟨w, hw, hwz⟩
        have : w = z := Subtype.ext hwz
        exact this ▸ hw
      · rcases hk₂ (hb.2.1 γ hγ (le_max_right k₁ k₂) hz) with ⟨w, hw, hwz⟩
        have : w = z := Subtype.ext hwz
        exact this ▸ hw
  · rw [sUnion_eq_univ_iff]
    rintro ⟨y, hy⟩
    cases y with
    | inl n => exact ⟨{⟨Sum.inl n, trivial⟩}, Or.inl ⟨n, rfl⟩, rfl⟩
    | inr β =>
      exact ⟨Subtype.val ⁻¹' prev β hy 0, Or.inr ⟨β, hy, 0, rfl⟩, (hb.1 β hy 0).1⟩

private theorem StageBase.isOpen_singleton_inl {α : OmegaOne} {prev : ∀ β < α, ℕ → Set Y}
    (hb : StageBase α prev) (n : ℕ) :
    @IsOpen (YStage α) (stageTop α prev) {⟨Sum.inl n, trivial⟩} := by
  let : TopologicalSpace (YStage α) := stageTop α prev
  exact hb.isTopologicalBasis.isOpen (Or.inl ⟨n, rfl⟩)

private theorem StageBase.isOpen_prev {α : OmegaOne} {prev : ∀ β < α, ℕ → Set Y}
    (hb : StageBase α prev) (β : OmegaOne) (hβ : β < α) (m : ℕ) :
    @IsOpen (YStage α) (stageTop α prev) (Subtype.val ⁻¹' prev β hβ m) := by
  let : TopologicalSpace (YStage α) := stageTop α prev
  exact hb.isTopologicalBasis.isOpen (Or.inr ⟨β, hβ, m, rfl⟩)

private theorem StageBase.hasBasis_nhds_inr {α : OmegaOne} {prev : ∀ β < α, ℕ → Set Y}
    (hb : StageBase α prev) (β : OmegaOne) (hβ : β < α) :
    (@nhds (YStage α) (stageTop α prev) ⟨Sum.inr β, hβ⟩).HasBasis (fun _ : ℕ ↦ True)
      (fun m ↦ Subtype.val ⁻¹' prev β hβ m) := by
  let : TopologicalSpace (YStage α) := stageTop α prev
  refine ⟨fun U ↦ ?_⟩
  rw [hb.isTopologicalBasis.mem_nhds_iff]
  constructor
  · rintro ⟨B, hB, hmem, hBU⟩
    rcases hB with ⟨n, rfl⟩ | ⟨γ, hγ, m, rfl⟩
    · exact False.elim (Sum.inr_ne_inl (congrArg Subtype.val hmem))
    · obtain ⟨k, hk⟩ := hb.2.2.2 γ hγ m β hmem
      exact ⟨k, trivial, fun z hz ↦ hBU (hk hβ hz)⟩
  · rintro ⟨m, _, hmU⟩
    exact ⟨Subtype.val ⁻¹' prev β hβ m, Or.inr ⟨β, hβ, m, rfl⟩, (hb.1 β hβ m).1, hmU⟩

private theorem StageBase.restrict {β α : OmegaOne} (hβα : β ≤ α)
    {prev : ∀ γ < α, ℕ → Set Y} (hb : StageBase α prev) :
    StageBase β (fun γ hγ ↦ prev γ (lt_of_lt_of_le hγ hβα)) :=
  ⟨fun γ hγ m ↦ hb.1 γ (lt_of_lt_of_le hγ hβα) m,
   fun γ hγ ↦ hb.2.1 γ (lt_of_lt_of_le hγ hβα),
   fun γ hγ m ↦ hb.2.2.1 γ (lt_of_lt_of_le hγ hβα) m,
   fun γ hγ m δ hδ ↦ by
     obtain ⟨k, hk⟩ := hb.2.2.2 γ (lt_of_lt_of_le hγ hβα) m δ hδ
     exact ⟨k, fun hδβ ↦ hk (lt_of_lt_of_le hδβ hβα)⟩⟩

private theorem StageBase.isOpenEmbedding_stageIncl {β α : OmegaOne} (hβα : β ≤ α)
    {prev : ∀ γ < α, ℕ → Set Y} (hb : StageBase α prev) :
    @IsOpenEmbedding (YStage β) (YStage α)
      (stageTop β (fun γ hγ ↦ prev γ (lt_of_lt_of_le hγ hβα))) (stageTop α prev)
      (stageIncl hβα) := by
  let tβ : TopologicalSpace (YStage β) := stageTop β (fun γ hγ ↦ prev γ (lt_of_lt_of_le hγ hβα))
  let tα : TopologicalSpace (YStage α) := stageTop α prev
  have hbβ : StageBase β (fun γ hγ ↦ prev γ (lt_of_lt_of_le hγ hβα)) := hb.restrict hβα
  have hcont : @Continuous (YStage β) (YStage α) tβ tα (stageIncl hβα) := by
    rw [hb.isTopologicalBasis.continuous_iff]
    rintro B (⟨n, rfl⟩ | ⟨γ, hγ, m, rfl⟩)
    · convert hbβ.isOpen_singleton_inl n using 1
      ext y
      simp only [mem_preimage, mem_singleton_iff, stageIncl, Subtype.ext_iff]
    · rw [isOpen_iff_forall_mem_open]
      rintro ⟨y, hy⟩ hyB
      cases y with
      | inl n =>
        refine ⟨{⟨Sum.inl n, trivial⟩}, ?_, hbβ.isOpen_singleton_inl n, rfl⟩
        rintro z rfl
        exact hyB
      | inr δ =>
        have hδβ : δ < β := hy
        obtain ⟨k, hk⟩ := hb.2.2.2 γ hγ m δ hyB
        refine ⟨Subtype.val ⁻¹' prev δ (lt_of_lt_of_le hδβ hβα) k, ?_,
          hbβ.isOpen_prev δ hδβ k, (hb.1 δ (lt_of_lt_of_le hδβ hβα) k).1⟩
        intro z hz
        exact hk (lt_of_lt_of_le hδβ hβα) hz
  have hopen : @IsOpenMap (YStage β) (YStage α) tβ tα (stageIncl hβα) := by
    refine hbβ.isTopologicalBasis.isOpenMap_iff.2 ?_
    rintro B (⟨n, rfl⟩ | ⟨γ, hγβ, m, rfl⟩)
    · convert hb.isOpen_singleton_inl n using 1
      ext z
      simp only [mem_image, mem_singleton_iff, stageIncl]
      constructor
      · rintro ⟨_, rfl, rfl⟩; rfl
      · rintro rfl; exact ⟨⟨Sum.inl n, trivial⟩, rfl, rfl⟩
    · have hγα : γ < α := lt_of_lt_of_le hγβ hβα
      convert hb.isOpen_prev γ hγα m using 1
      ext z
      simp only [mem_image, mem_preimage, stageIncl]
      constructor
      · rintro ⟨y, hy, rfl⟩; exact hy
      · intro hz
        exact ⟨⟨z.val, hb.prev_subset_YStage_of_lt hγα hγβ m hz⟩, hz, Subtype.ext rfl⟩
  exact IsOpenEmbedding.of_continuous_injective_isOpenMap hcont (stageIncl_injective hβα) hopen

/-- Embedding of the open initial segment `IioX α ⊆ TodorcevicStrongSSpace` into `YStage α`. -/
private def stageInr (α : OmegaOne) (γ : IioX α) : YStage α :=
  ⟨Sum.inr γ.val, γ.property⟩

private theorem stageInr_injective (α : OmegaOne) : Injective (stageInr α) :=
  fun _ _ h ↦ Subtype.ext (Sum.inr.inj (congrArg (Subtype.val : YStage α → Y) h))

private theorem StageBase.isClosedEmbedding_stageInr {α : OmegaOne}
    {prev : ∀ β < α, ℕ → Set Y} (hb : StageBase α prev) :
    @IsClosedEmbedding (IioX α) (YStage α)
      inferInstance (stageTop α prev) (stageInr α) := by
  let : TopologicalSpace (YStage α) := stageTop α prev
  have hrange : range (stageInr α) = (⋃ n : ℕ, ({⟨Sum.inl n, trivial⟩} : Set (YStage α)))ᶜ := by
    ext ⟨y, hy⟩
    cases y with
    | inl n =>
      constructor
      · rintro ⟨x, hx⟩; exact False.elim (Sum.inr_ne_inl (congrArg Subtype.val hx))
      · intro hcompl; exact False.elim (hcompl (mem_iUnion.2 ⟨n, rfl⟩))
    | inr γ =>
      constructor
      · rintro _ hmem
        rcases mem_iUnion.1 hmem with ⟨n, hn⟩
        exact Sum.inr_ne_inl (congrArg Subtype.val hn)
      · intro _; exact ⟨⟨γ, hy⟩, rfl⟩
  have hclosed : IsClosed (range (stageInr α)) := by
    rw [hrange]
    exact (isOpen_iUnion fun n ↦ hb.isOpen_singleton_inl n).isClosed_compl
  have hind : IsInducing (stageInr α) := by
    refine ⟨?_⟩
    have hbasis_ind : @IsTopologicalBasis (IioX α)
        (TopologicalSpace.induced (stageInr α) (stageTop α prev))
        ((preimage (stageInr α)) '' stageBasis α prev) :=
      hb.isTopologicalBasis.induced (stageInr α)
    have hbasis_sub : IsTopologicalBasis
        {S : Set (IioX α) | ∃ (β : OmegaOne) (_ : β < α) (m : ℕ),
          S = Subtype.val ⁻¹' (W β m : Set TodorcevicStrongSSpace)} := by
      refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · rintro _ ⟨β, _, m, rfl⟩
        exact (TodorcevicStrongS.Space.isOpen_basic _ _ β m).preimage continuous_subtypeVal
      · rintro ⟨γ, hγα⟩ U hγU hUo
        rw [isOpen_induced_iff] at hUo
        rcases hUo with ⟨V, hVo, rfl⟩
        obtain ⟨m, _, hm⟩ :=
          (TodorcevicStrongS.Space.hasBasis_nhds _ _ γ).mem_iff.1 (hVo.mem_nhds hγU)
        exact ⟨Subtype.val ⁻¹' (W γ m : Set TodorcevicStrongSSpace),
          ⟨γ, hγα, m, rfl⟩, W_self γ m, fun z hz ↦ hm hz⟩
    rw [hbasis_sub.eq_generateFrom,
      @IsTopologicalBasis.eq_generateFrom (IioX α)
        (TopologicalSpace.induced (stageInr α) (stageTop α prev)) _ hbasis_ind]
    apply le_antisymm
    · refine le_generateFrom fun S hS ↦ ?_
      rcases hS with ⟨B, hB, rfl⟩
      rcases hB with ⟨n, rfl⟩ | ⟨β, hβ, m, rfl⟩
      · have hemp : stageInr α ⁻¹' ({⟨Sum.inl n, trivial⟩} : Set (YStage α)) =
            ⋃₀ (∅ : Set (Set _)) := by
          ext x
          simp only [mem_preimage, mem_singleton_iff, sUnion_empty, mem_empty_iff_false, iff_false]
          intro h
          exact Sum.inr_ne_inl (congrArg Subtype.val h)
        rw [hemp]
        exact TopologicalSpace.GenerateOpen.sUnion ∅ fun _ h ↦ h.elim
      · have hEq : stageInr α ⁻¹' (Subtype.val ⁻¹' prev β hβ m) =
            Subtype.val ⁻¹' (W β m : Set TodorcevicStrongSSpace) := by
          ext x
          change Sum.inr x.val ∈ prev β hβ m ↔ x.val ∈ W β m
          rw [← hb.2.2.1 β hβ m]
          rfl
        rw [hEq]
        exact TopologicalSpace.isOpen_generateFrom_of_mem ⟨β, hβ, m, rfl⟩
    · refine le_generateFrom fun S hS ↦ ?_
      rcases hS with ⟨β, hβ, m, rfl⟩
      have hEq : Subtype.val ⁻¹' (W β m : Set TodorcevicStrongSSpace) =
          stageInr α ⁻¹' (Subtype.val ⁻¹' prev β hβ m) := by
        ext x
        change x.val ∈ W β m ↔ Sum.inr x.val ∈ prev β hβ m
        rw [← hb.2.2.1 β hβ m]
        rfl
      rw [hEq]
      exact TopologicalSpace.isOpen_generateFrom_of_mem
        ⟨Subtype.val ⁻¹' prev β hβ m, Or.inr ⟨β, hβ, m, rfl⟩, rfl⟩
  exact ⟨⟨hind, stageInr_injective α⟩, hclosed⟩

/-- Full topological invariant (`I1`–`I5`) at stage `α` needed to execute the step at `α`. -/
private def StageGood (α : OmegaOne) (prev : ∀ β < α, ℕ → Set Y) : Prop :=
  StageBase α prev ∧
  @T2Space (YStage α) (stageTop α prev) ∧
  (∀ β (hβ : β < α) m,
    @IsCompact (YStage α) (stageTop α prev) (Subtype.val ⁻¹' prev β hβ m)) ∧
  (∀ K : Set (YStage α), @IsCompact (YStage α) (stageTop α prev) K →
    ({n : ℕ | (⟨Sum.inl n, trivial⟩ : YStage α) ∉ K}).Infinite)

/-- Every compact clopen basis element is compact and clopen in `stageTop`. -/
private theorem StageGood.isCompact_and_isClopen_basis {α : OmegaOne}
    {prev : ∀ β < α, ℕ → Set Y} (hg : StageGood α prev) {B : Set (YStage α)}
    (hB : B ∈ stageBasis α prev) :
    @IsCompact (YStage α) (stageTop α prev) B ∧ @IsClopen (YStage α) (stageTop α prev) B := by
  let : TopologicalSpace (YStage α) := stageTop α prev
  let : T2Space (YStage α) := hg.2.1
  rcases hB with ⟨n, rfl⟩ | ⟨β, hβ, m, rfl⟩
  · exact ⟨isCompact_singleton, isClosed_singleton, hg.1.isOpen_singleton_inl n⟩
  · have hK := hg.2.2.1 β hβ m
    exact ⟨hK, hK.isClosed, hg.1.isOpen_prev β hβ m⟩

/-- Every stage satisfying `StageGood` admits a monotone exhaustion by compact clopen sets. -/
private theorem StageGood.exists_exhaustion {α : OmegaOne} {prev : ∀ β < α, ℕ → Set Y}
    (hg : StageGood α prev) :
    ∃ K : ℕ → Set (YStage α),
      (∀ m, @IsCompact (YStage α) (stageTop α prev) (K m)) ∧
      (∀ m, @IsClopen (YStage α) (stageTop α prev) (K m)) ∧
      Monotone K ∧ (⋃ m, K m) = Set.univ := by
  let : TopologicalSpace (YStage α) := stageTop α prev
  have hBcnt : (stageBasis α prev).Countable := by
    have h1 : (range fun n : ℕ ↦ ({⟨Sum.inl n, trivial⟩} : Set (YStage α))).Countable :=
      countable_range _
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    have h2 : {S : Set (YStage α) | ∃ (β : OmegaOne) (hβ : β < α) (m : ℕ),
        S = Subtype.val ⁻¹' prev β hβ m}.Countable := by
      let f : Iio α × ℕ → Set (YStage α) := fun p ↦ Subtype.val ⁻¹' prev p.1.val p.1.property p.2
      refine (countable_range f).mono ?_
      rintro S ⟨β, hβ, m, rfl⟩
      exact ⟨(⟨β, hβ⟩, m), rfl⟩
    exact h1.union h2
  have hBne : (stageBasis α prev).Nonempty := ⟨{⟨Sum.inl 0, trivial⟩}, Or.inl ⟨0, rfl⟩⟩
  have : Countable (stageBasis α prev) := hBcnt.to_subtype
  have : Nonempty (stageBasis α prev) := hBne.to_subtype
  obtain ⟨B, hBsurj⟩ := exists_surjective_nat (stageBasis α prev)
  refine ⟨fun m ↦ ⋃ i ≤ m, (B i).val,
    fun m ↦ (finite_le_nat m).isCompact_biUnion fun i _ ↦
      (hg.isCompact_and_isClopen_basis (B i).property).1,
    fun m ↦ ⟨(finite_le_nat m).isClosed_biUnion fun i _ ↦
        (hg.isCompact_and_isClopen_basis (B i).property).2.isClosed,
      isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
        (hg.isCompact_and_isClopen_basis (B i).property).2.isOpen⟩,
    fun m₁ m₂ hle y hy ↦ by
      rcases mem_iUnion₂.1 hy with ⟨i, hi, hyi⟩
      exact mem_iUnion₂.2 ⟨i, le_trans hi hle, hyi⟩,
    ?_⟩
  ext y
  simp only [mem_iUnion, mem_univ, iff_true]
  have hcov := hg.1.isTopologicalBasis.sUnion_eq
  have hy : y ∈ ⋃₀ stageBasis α prev := hcov.symm ▸ mem_univ y
  rcases mem_sUnion.1 hy with ⟨S, hSB, hyS⟩
  obtain ⟨i, hi⟩ := hBsurj ⟨S, hSB⟩
  exact ⟨i, i, le_rfl, (congrArg Subtype.val hi).symm ▸ hyS⟩

/-- Helper: a closed set of isolated `Sum.inl` points meets every compact set in a finite set. -/
private theorem StageGood.finite_inter_of_isCompact_of_isClosed_inl {α : OmegaOne}
    {prev : ∀ β < α, ℕ → Set Y} (hg : StageGood α prev) {L E : Set (YStage α)}
    (hLk : @IsCompact (YStage α) (stageTop α prev) L)
    (hEc : @IsClosed (YStage α) (stageTop α prev) E)
    (hEinl : ∀ y ∈ E, ∃ n : ℕ, y.val = Sum.inl n) :
    (L ∩ E).Finite := by
  let : TopologicalSpace (YStage α) := stageTop α prev
  have hK : IsCompact (L ∩ E) := hLk.inter_right hEc
  have hopen : ∀ y : (L ∩ E : Set (YStage α)), IsOpen ({y.val} : Set (YStage α)) := by
    intro y
    obtain ⟨n, hn⟩ := hEinl y.val y.property.2
    have hEq : y.val = ⟨Sum.inl n, trivial⟩ := Subtype.ext hn
    rw [hEq]
    exact hg.1.isOpen_singleton_inl n
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover (fun y : (L ∩ E : Set (YStage α)) ↦ {y.val})
    hopen (fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, rfl⟩)
  refine (F.finite_toSet.image Subtype.val).subset ?_
  intro y hy
  rcases mem_iUnion₂.1 (hF hy) with ⟨z, hzF, hyz⟩
  rw [mem_singleton_iff.1 hyz]
  exact ⟨z, hzF, rfl⟩

/-- Helper: separating a compact set from a disjoint closed set by a compact clopen set. -/
private theorem StageGood.exists_compact_clopen_between {α : OmegaOne}
    {prev : ∀ β < α, ℕ → Set Y} (hg : StageGood α prev) {C D : Set (YStage α)}
    (hCk : @IsCompact (YStage α) (stageTop α prev) C)
    (hDc : @IsClosed (YStage α) (stageTop α prev) D)
    (hdisj : Disjoint C D) :
    ∃ U : Set (YStage α),
      @IsCompact (YStage α) (stageTop α prev) U ∧
      @IsClopen (YStage α) (stageTop α prev) U ∧
      C ⊆ U ∧ Disjoint U D := by
  let : TopologicalSpace (YStage α) := stageTop α prev
  have hpick : ∀ x : C, ∃ B ∈ stageBasis α prev, x.val ∈ B ∧ B ⊆ Dᶜ := fun x ↦
    hg.1.isTopologicalBasis.exists_subset_of_mem_open (disjoint_left.1 hdisj x.property)
      hDc.isOpen_compl
  choose B hBmem hxB hBD using hpick
  obtain ⟨F, hF⟩ := hCk.elim_finite_subcover B (fun x ↦ hg.1.isTopologicalBasis.isOpen (hBmem x))
    (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hxB ⟨x, hx⟩⟩)
  refine ⟨⋃ x ∈ F, B x,
    F.finite_toSet.isCompact_biUnion fun x _ ↦ (hg.isCompact_and_isClopen_basis (hBmem x)).1,
    ⟨F.finite_toSet.isClosed_biUnion fun x _ ↦
        (hg.isCompact_and_isClopen_basis (hBmem x)).2.isClosed,
      isOpen_biUnion fun x _ ↦ (hg.isCompact_and_isClopen_basis (hBmem x)).2.isOpen⟩,
    hF, ?_⟩
  rw [disjoint_left]
  intro y hyU hyD
  rcases mem_iUnion₂.1 hyU with ⟨x, _, hyB⟩
  exact hBD x hyB hyD

/-! ### Section 3: The universal successor step `vStep` and its specification -/

/-- Auxiliary data produced at stage `α` from `StageGood α prev`. -/
private structure StepData (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (prev : ∀ β < α, ℕ → Set Y) where
  Vα : ℕ → Set Y
  self_mem : ∀ m, Sum.inr α ∈ Vα m
  subset_le : ∀ m γ, Sum.inr γ ∈ Vα m → γ ≤ α
  antitone : Antitone Vα
  trace : ∀ m, Sum.inr ⁻¹' Vα m = W α m
  refine_inr : ∀ m γ (hγ : γ < α), Sum.inr γ ∈ Vα m → ∃ k, prev γ hγ k ⊆ Vα m
  disj_compact : ∀ L : Set (YStage α), @IsCompact (YStage α) (stageTop α prev) L →
    ∃ M, Disjoint (Subtype.val '' L) (Vα M)
  tail_compact : ∀ m N, m ≤ N →
    @IsCompact (YStage α) (stageTop α prev) (Subtype.val ⁻¹' (Vα m \ Vα N))
  escape_set : ∃ F' : Set ℕ, F'.Infinite ∧
    Disjoint (Sum.inl '' F') (Vα 0) ∧
    ∀ L : Set (YStage α), @IsCompact (YStage α) (stageTop α prev) L →
      (L ∩ Subtype.val ⁻¹' (Sum.inl '' F')).Finite
  kills_A : (enumSets hCH α).Infinite →
    @IsClosed (YStage α) (stageTop α prev) (Subtype.val ⁻¹' (Sum.inl '' enumSets hCH α)) →
    ∀ m, (Vα m ∩ Sum.inl '' enumSets hCH α).Nonempty

/-- Extract an infinite set `F ⊆ ℕ` whose image is closed and meets every compact set finitely. -/
private theorem StageGood.exists_closed_escape_nat {α : OmegaOne} {prev : ∀ β < α, ℕ → Set Y}
    (hg : StageGood α prev) (K : ℕ → Set (YStage α))
    (hKk : ∀ m, @IsCompact (YStage α) (stageTop α prev) (K m))
    (hKclopen : ∀ m, @IsClopen (YStage α) (stageTop α prev) (K m))
    (hKmono : Monotone K) (hKcov : (⋃ m, K m) = Set.univ) :
    ∃ F : Set ℕ, F.Infinite ∧
      @IsClosed (YStage α) (stageTop α prev) (Subtype.val ⁻¹' (Sum.inl '' F)) ∧
      ∀ L : Set (YStage α), @IsCompact (YStage α) (stageTop α prev) L →
        (L ∩ Subtype.val ⁻¹' (Sum.inl '' F)).Finite := by
  classical
  let : TopologicalSpace (YStage α) := stageTop α prev
  let : T2Space (YStage α) := hg.2.1
  have hpick_f : ∀ (m prev_n : ℕ),
      ∃ n > prev_n, (⟨Sum.inl n, trivial⟩ : YStage α) ∉ K m := fun m prev_n ↦ by
    obtain ⟨n, hn1, hn2⟩ := ((hg.2.2.2 (K m) (hKk m)).sdiff (finite_le_nat prev_n)).nonempty
    exact ⟨n, lt_of_not_ge hn2, hn1⟩
  let f : ℕ → ℕ := Nat.rec (Classical.choose (hpick_f 0 0)) fun m prev_n ↦
    Classical.choose (hpick_f (m + 1) prev_n)
  have hf_mono : StrictMono f :=
    strictMono_nat_of_lt_succ fun m ↦ (Classical.choose_spec (hpick_f (m + 1) (f m))).1
  have hf_notK : ∀ m, (⟨Sum.inl (f m), trivial⟩ : YStage α) ∉ K m := by
    intro m
    cases m with
    | zero => exact (Classical.choose_spec (hpick_f 0 0)).2
    | succ m => exact (Classical.choose_spec (hpick_f (m + 1) (f m))).2
  let F : Set ℕ := range f
  have hFinf : F.Infinite := infinite_range_of_injective hf_mono.injective
  have hF_fin_K : ∀ m, (K m ∩ Subtype.val ⁻¹' (Sum.inl '' F)).Finite := by
    intro m
    refine ((finite_lt_nat m).image fun i ↦ (⟨Sum.inl (f i), trivial⟩ : YStage α)).subset ?_
    rintro y ⟨hyK, ⟨_, ⟨i, rfl⟩, hyEq⟩⟩
    have hy' : y = ⟨Sum.inl (f i), trivial⟩ := Subtype.ext hyEq.symm
    refine ⟨i, ?_, hy'.symm⟩
    by_contra hge
    exact hf_notK i (hKmono (le_of_not_gt hge) (hy' ▸ hyK))
  have hF_fin_compact : ∀ L : Set (YStage α), IsCompact L →
      (L ∩ Subtype.val ⁻¹' (Sum.inl '' F)).Finite := by
    intro L hLk
    obtain ⟨G, hG⟩ := hLk.elim_finite_subcover K (fun m ↦ (hKclopen m).isOpen)
      (by rw [hKcov]; exact subset_univ _)
    let M := G.sup id
    have hLM : L ⊆ K M := fun y hy ↦ by
      rcases mem_iUnion₂.1 (hG hy) with ⟨m, hmG, hym⟩
      exact hKmono (Finset.le_sup (f := id) hmG) hym
    exact (hF_fin_K M).subset (inter_subset_inter_left _ hLM)
  have hF_closed : IsClosed (Subtype.val ⁻¹' (Sum.inl '' F) : Set (YStage α)) := by
    rw [← closure_subset_iff_isClosed]
    intro y hycl
    have hycov : y ∈ ⋃ m, K m := hKcov.symm ▸ mem_univ y
    rcases mem_iUnion.1 hycov with ⟨m, hym⟩
    have hycl' : y ∈ closure (K m ∩ Subtype.val ⁻¹' (Sum.inl '' F)) := by
      rw [mem_closure_iff] at hycl ⊢
      intro U hUo hyU
      obtain ⟨z, ⟨hzU, hzKm⟩, hzF⟩ :=
        hycl (U ∩ K m) (hUo.inter (hKclopen m).isOpen) ⟨hyU, hym⟩
      exact ⟨z, hzU, hzKm, hzF⟩
    rw [(hF_fin_K m).isClosed.closure_eq] at hycl'
    exact hycl'.2
  exact ⟨F, hFinf, hF_closed, hF_fin_compact⟩

/-- The expanded clopen slices `Ctilde k` together with the escape set `F`. -/
private structure ExpansionData (α : OmegaOne) (prev : ∀ β < α, ℕ → Set Y) where
  F : Set ℕ
  F_inf : F.Infinite
  F_fin_compact : ∀ L : Set (YStage α), @IsCompact (YStage α) (stageTop α prev) L →
    (L ∩ Subtype.val ⁻¹' (Sum.inl '' F)).Finite
  Ctilde : ℕ → Set (YStage α)
  Ct_compact : ∀ k, @IsCompact (YStage α) (stageTop α prev) (Ctilde k)
  Ct_clopen : ∀ k, @IsClopen (YStage α) (stageTop α prev) (Ctilde k)
  Ct_sup : ∀ k, stageInr α '' (Subtype.val ⁻¹' (W α k \ W α (k + 1) : Set TodorcevicStrongSSpace)) ⊆
    Ctilde k
  Ct_trace : ∀ k, Disjoint (Ctilde k)
    (range (stageInr α) \
      stageInr α '' (Subtype.val ⁻¹' (W α k \ W α (k + 1) : Set TodorcevicStrongSSpace)))
  Ct_disj_F : ∀ k, Disjoint (Ctilde k) (Subtype.val ⁻¹' (Sum.inl '' F))
  Ct_pw : Pairwise fun j k ↦ Disjoint (Ctilde j) (Ctilde k)
  Ct_miss_compact : ∀ L : Set (YStage α), @IsCompact (YStage α) (stageTop α prev) L →
    ∃ M, ∀ k ≥ M, Disjoint L (Ctilde k)

/-- Build `ExpansionData` at stage `α` from `StageGood α prev`. -/
private theorem exists_expansionData (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (prev : ∀ β < α, ℕ → Set Y) (hg : StageGood α prev) :
    Nonempty (ExpansionData α prev) := by
  classical
  let : TopologicalSpace (YStage α) := stageTop α prev
  let : T2Space (YStage α) := hg.2.1
  have hb := hb_of_ch hCH
  let : T2Space TodorcevicStrongSSpace := TodorcevicStrongSSpace.t2Space hb
  obtain ⟨K, hKk, hKclopen, hKmono, hKcov⟩ := hg.exists_exhaustion
  obtain ⟨F, hFinf, hF_closed, hF_fin_compact⟩ :=
    hg.exists_closed_escape_nat K hKk hKclopen hKmono hKcov
  have hce : IsClosedEmbedding (stageInr α) := hg.1.isClosedEmbedding_stageInr
  let C : ℕ → Set (YStage α) :=
    fun k ↦ stageInr α '' (Subtype.val ⁻¹' ((W α k \ W α (k + 1) : Set TodorcevicStrongSSpace)))
  have hbasisW := (TodorcevicStrongS.compact_clopen_basis hb).2
  have hCk : ∀ k, IsCompact (C k) := by
    intro k
    have hsub : (W α k \ W α (k + 1) : Set TodorcevicStrongSSpace) ⊆ IioX α :=
      W_slice_subset_Iio α k
    have hWk : IsCompact (W α k \ W α (k + 1) : Set TodorcevicStrongSSpace) :=
      (hbasisW α k).2.1.diff (hbasisW α (k + 1)).2.2.isOpen
    have hpre_k : IsCompact (Subtype.val ⁻¹' (W α k \ W α (k + 1) : Set TodorcevicStrongSSpace) :
        Set (IioX α)) := by
      rw [IsInducing.subtypeVal.isCompact_iff]
      have hEq : (Subtype.val : IioX α → TodorcevicStrongSSpace) ''
          (Subtype.val ⁻¹' (W α k \ W α (k + 1) : Set TodorcevicStrongSSpace)) =
          (W α k \ W α (k + 1) : Set TodorcevicStrongSSpace) :=
        image_preimage_eq_iff.2 (by rwa [Subtype.range_coe])
      rwa [hEq]
    exact hpre_k.image hce.continuous
  have hC_compl_closed : ∀ k, IsClosed (range (stageInr α) \ C k) := by
    intro k
    have hEq : range (stageInr α) \ C k =
        stageInr α '' (Subtype.val ⁻¹' (W α k \ W α (k + 1) : Set TodorcevicStrongSSpace))ᶜ := by
      ext y
      constructor
      · rintro ⟨⟨x, rfl⟩, hyC⟩
        exact ⟨x, fun hx ↦ hyC ⟨x, hx, rfl⟩, rfl⟩
      · rintro ⟨x, hx, rfl⟩
        exact ⟨⟨x, rfl⟩, fun ⟨x', hx', hEq'⟩ ↦ hx (stageInr_injective α hEq' ▸ hx')⟩
    rw [hEq]
    apply hce.isClosedMap
    have hWo : IsOpen (W α k \ W α (k + 1) : Set TodorcevicStrongSSpace) :=
      (hbasisW α k).2.2.isOpen.sdiff (hbasisW α (k + 1)).2.2.isClosed
    exact (hWo.preimage continuous_subtypeVal).isClosed_compl
  have hC_disj : Pairwise fun j k ↦ Disjoint (C j) (C k) := by
    intro j k hjk
    rw [disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ ⟨x', hx', hEq⟩
    have hxEq : x' = x := stageInr_injective α hEq
    subst hxEq
    exact disjoint_left.1 (W_slice_pairwiseDisjoint α hjk) hx hx'
  have hK_misses_C : ∀ m, ∃ k₀, ∀ k ≥ k₀, Disjoint (K m) (C k) := by
    intro m
    have hpre_k : IsCompact (stageInr α ⁻¹' K m) :=
      hce.isProperMap.isCompact_preimage (hKk m)
    let Lx : Set TodorcevicStrongSSpace := Subtype.val '' (stageInr α ⁻¹' K m)
    have hLx_k : IsCompact Lx := hpre_k.image continuous_subtypeVal
    have hαnot : (α : TodorcevicStrongSSpace) ∉ Lx := by
      rintro ⟨x, _, hEq⟩
      have hlt : @LT.lt OmegaOne inferInstance x.val α := x.property
      exact hlt.ne hEq
    obtain ⟨k₀, _, hk₀⟩ := (TodorcevicStrongS.Space.hasBasis_nhds _ _ α).mem_iff.1
      (hLx_k.isClosed.isOpen_compl.mem_nhds hαnot)
    refine ⟨k₀, fun k hk ↦ disjoint_left.2 ?_⟩
    rintro y hyK ⟨x, hx, rfl⟩
    exact hk₀ (W_antitone α hk hx.1) ⟨x, hyK, rfl⟩
  let Valid : ℕ → Type := fun n ↦
    {L : Fin n → Set (YStage α) //
      (∀ i : Fin n, IsCompact (L i) ∧ IsClopen (L i) ∧
        C i.val ⊆ L i ∧ Disjoint (L i) (range (stageInr α) \ C i.val) ∧
        Disjoint (L i) (Subtype.val ⁻¹' (Sum.inl '' F)) ∧
        ∀ m ≤ i.val, Disjoint (K m) (C i.val) → Disjoint (L i) (K m)) ∧
      ∀ i j : Fin n, i ≠ j → Disjoint (L i) (L j)}
  let extendValid : ∀ n, Valid n → Valid (n + 1) := fun n prevL ↦
    let S_K : Finset ℕ := (Finset.range (n + 1)).filter fun m ↦ Disjoint (K m) (C n)
    let D : Set (YStage α) :=
      (Subtype.val ⁻¹' (Sum.inl '' F)) ∪
      (⋃ i : Fin n, prevL.val i) ∪
      (⋃ m ∈ S_K, K m) ∪
      (range (stageInr α) \ C n)
    have hDc : IsClosed D :=
      ((hF_closed.union (isClosed_iUnion_of_finite fun i ↦ (prevL.property.1 i).2.1.isClosed)).union
        (S_K.finite_toSet.isClosed_biUnion fun m _ ↦ (hKclopen m).isClosed)).union
        (hC_compl_closed n)
    have hCD : Disjoint (C n) D := by
      rw [disjoint_left]
      rintro y hyC (((hyF | hyPrev) | hyK) | hyCompl)
      · rcases hyC with ⟨x, _, rfl⟩
        rcases hyF with ⟨_, _, hEq⟩
        exact Sum.inl_ne_inr hEq
      · rcases mem_iUnion.1 hyPrev with ⟨i, hyi⟩
        rcases hyC with ⟨x, hx, rfl⟩
        have hxi : stageInr α x ∈ C i.val := by
          by_contra hnot
          exact disjoint_left.1 (prevL.property.1 i).2.2.2.1 hyi ⟨⟨x, rfl⟩, hnot⟩
        exact disjoint_left.1 (hC_disj (ne_of_gt i.isLt)) ⟨x, hx, rfl⟩ hxi
      · rcases mem_iUnion₂.1 hyK with ⟨m, hmS, hym⟩
        have hdisj_m : Disjoint (K m) (C n) := (Finset.mem_filter.1 hmS).2
        exact disjoint_left.1 hdisj_m hym hyC
      · exact hyCompl.2 hyC
    let hU := hg.exists_compact_clopen_between (hCk n) hDc hCD
    let U := Classical.choose hU
    have hUspec := Classical.choose_spec hU
    ⟨Fin.snoc prevL.val U,
      ⟨fun i ↦ Fin.lastCases (by
        simp only [Fin.snoc_last, Fin.val_last]
        refine ⟨hUspec.1, hUspec.2.1, hUspec.2.2.1,
          hUspec.2.2.2.mono_right subset_union_right,
          hUspec.2.2.2.mono_right ((subset_union_left.trans subset_union_left).trans
            subset_union_left),
          fun m hm hdm ↦ hUspec.2.2.2.mono_right ?_⟩
        refine subset_trans ?_ (subset_union_right.trans subset_union_left)
        exact subset_biUnion_of_mem
          (Finset.mem_filter.2 ⟨Finset.mem_range.2 (Nat.lt_succ_of_le hm), hdm⟩))
        (fun j ↦ by
          simpa [Fin.snoc_castSucc] using prevL.property.1 j) i,
       fun i j ↦ by
         refine Fin.lastCases ?_ (fun i' ↦ ?_) i
         · refine Fin.lastCases (fun h ↦ False.elim (h rfl)) (fun j' _ ↦ ?_) j
           simp only [Fin.snoc_last, Fin.snoc_castSucc]
           exact hUspec.2.2.2.mono_right
             ((subset_iUnion prevL.val j').trans
               (subset_union_right.trans (subset_union_left.trans subset_union_left)))
         · refine Fin.lastCases (fun _ ↦ ?_) (fun j' hij' ↦ ?_) j
           · simp only [Fin.snoc_last, Fin.snoc_castSucc]
             exact (hUspec.2.2.2.mono_right
               ((subset_iUnion prevL.val i').trans
                 (subset_union_right.trans (subset_union_left.trans subset_union_left)))).symm
           · have hne : i' ≠ j' := fun h ↦ hij' (congrArg Fin.castSucc h)
             simpa [Fin.snoc_castSucc] using prevL.property.2 i' j' hne⟩⟩
  let buildC : ∀ n, Valid n := Nat.rec
    ⟨Fin.elim0, fun i ↦ i.elim0, fun i _ _ ↦ i.elim0⟩ extendValid
  let Ctilde : ℕ → Set (YStage α) := fun k ↦ (buildC (k + 1)).val (Fin.last k)
  have hCtilde_eq : ∀ {m k : ℕ} (hkm : k < m), (buildC m).val ⟨k, hkm⟩ = Ctilde k := by
    intro m
    induction m with
    | zero => intro _ h; exact False.elim (Nat.not_lt_zero _ h)
    | succ r ih =>
      intro k hkr
      by_cases hlt : k < r
      · have hcast : (⟨k, hkr⟩ : Fin (r + 1)) = Fin.castSucc ⟨k, hlt⟩ := rfl
        rw [hcast]
        change (extendValid r (buildC r)).val (Fin.castSucc ⟨k, hlt⟩) = Ctilde k
        dsimp only [extendValid]
        rw [Fin.snoc_castSucc]
        exact ih hlt
      · have heq : k = r := by omega
        subst heq
        rfl
  refine ⟨⟨F, hFinf, hF_fin_compact, Ctilde,
    fun k ↦ ((buildC (k + 1)).property.1 (Fin.last k)).1,
    fun k ↦ ((buildC (k + 1)).property.1 (Fin.last k)).2.1,
    fun k ↦ ((buildC (k + 1)).property.1 (Fin.last k)).2.2.1,
    fun k ↦ ((buildC (k + 1)).property.1 (Fin.last k)).2.2.2.1,
    fun k ↦ ((buildC (k + 1)).property.1 (Fin.last k)).2.2.2.2.1, ?_, ?_⟩⟩
  · intro j k hjk
    let N := max j k + 1
    rw [← hCtilde_eq (m := N) (k := j) (by omega), ← hCtilde_eq (m := N) (k := k) (by omega)]
    exact (buildC N).property.2 ⟨j, by omega⟩ ⟨k, by omega⟩ (fun h ↦ hjk (congrArg Fin.val h))
  · intro L hLk
    obtain ⟨G, hG⟩ := hLk.elim_finite_subcover K (fun m ↦ (hKclopen m).isOpen)
      (by rw [hKcov]; exact subset_univ _)
    let m := G.sup id
    have hLm : L ⊆ K m := fun y hy ↦ by
      rcases mem_iUnion₂.1 (hG hy) with ⟨r, hrG, hyr⟩
      exact hKmono (Finset.le_sup (f := id) hrG) hyr
    obtain ⟨k₀, hk₀⟩ := hK_misses_C m
    refine ⟨max m k₀, fun k hk ↦ ?_⟩
    exact (((buildC (k + 1)).property.1 (Fin.last k)).2.2.2.2.2 m
      (le_trans (le_max_left m k₀) hk)
      (hk₀ k (le_trans (le_max_right m k₀) hk))).symm.mono_left hLm

/-- Active branch of `exists_stepData`: attach an injective sequence in `enumSets hCH α`. -/
private theorem exists_stepData_active (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {α : OmegaOne} {prev : ∀ β < α, ℕ → Set Y} (hg : StageGood α prev)
    (ed : ExpansionData α prev)
    (hcond : (enumSets hCH α).Infinite ∧
      @IsClosed (YStage α) (stageTop α prev) (Subtype.val ⁻¹' (Sum.inl '' enumSets hCH α)) ∧
      {k : ℕ | (ed.Ctilde k ∩ Subtype.val ⁻¹' (Sum.inl '' enumSets hCH α)).Nonempty}.Finite) :
    Nonempty (StepData hCH α prev) := by
  classical
  let : TopologicalSpace (YStage α) := stageTop α prev
  let A : Set ℕ := enumSets hCH α
  let A_Y : Set (YStage α) := Subtype.val ⁻¹' (Sum.inl '' A)
  have hbad_fin :
      {n : ℕ | n ∈ A ∧ (⟨Sum.inl n, trivial⟩ : YStage α) ∈ ⋃ k, ed.Ctilde k}.Finite := by
    let S_hit : Set ℕ := {k : ℕ | (ed.Ctilde k ∩ A_Y).Nonempty}
    have hU_fin : (⋃ k ∈ S_hit, (ed.Ctilde k ∩ A_Y)).Finite :=
      hcond.2.2.biUnion fun k _ ↦
        hg.finite_inter_of_isCompact_of_isClosed_inl (ed.Ct_compact k) hcond.2.1
          (fun y ⟨n, _, hEq⟩ ↦ ⟨n, hEq.symm⟩)
    have hinj : Injective (fun n : ℕ ↦ (⟨Sum.inl n, trivial⟩ : YStage α)) :=
      fun _ _ h ↦ Sum.inl.inj (congrArg Subtype.val h)
    refine (hU_fin.preimage hinj.injOn).subset ?_
    rintro n ⟨hnA, hmem⟩
    rcases mem_iUnion.1 hmem with ⟨k, hk⟩
    have hnAY : (⟨Sum.inl n, trivial⟩ : YStage α) ∈ A_Y := ⟨n, hnA, rfl⟩
    exact mem_iUnion₂.2 ⟨k, ⟨⟨Sum.inl n, trivial⟩, hk, hnAY⟩, hk, hnAY⟩
  let A' : Set ℕ := A \ {n : ℕ | n ∈ A ∧ (⟨Sum.inl n, trivial⟩ : YStage α) ∈ ⋃ k, ed.Ctilde k}
  have hA'_inf : A'.Infinite := hcond.1.sdiff hbad_fin
  have hS_ex : ∃ S ⊆ A', S.Infinite ∧ (ed.F \ S).Infinite := by
    by_cases hdiff : (A' \ ed.F).Infinite
    · exact ⟨A' \ ed.F, sdiff_subset, hdiff,
        ed.F_inf.mono (show ed.F ⊆ ed.F \ (A' \ ed.F) from fun n hn ↦ ⟨hn, fun h ↦ h.2 hn⟩)⟩
    · have hinter : (A' ∩ ed.F).Infinite := by
        have hsub : A' ⊆ (A' \ ed.F) ∪ (A' ∩ ed.F) := fun n hn ↦ by
          by_cases hnF : n ∈ ed.F
          · exact Or.inr ⟨hn, hnF⟩
          · exact Or.inl ⟨hn, hnF⟩
        by_contra hnot
        exact hA'_inf (((Set.not_infinite.1 hdiff).union (Set.not_infinite.1 hnot)).subset hsub)
      obtain ⟨S, hSsub, hSinf, hSrem⟩ := exists_infinite_split_nat hinter
      exact ⟨S, hSsub.trans inter_subset_left, hSinf,
        hSrem.mono (show (A' ∩ ed.F) \ S ⊆ ed.F \ S from fun n hn ↦ ⟨hn.1.2, hn.2⟩)⟩
  obtain ⟨S, hSA', hSinf, hFrem⟩ := hS_ex
  let a : ℕ → ℕ := Nat.nth (· ∈ S)
  have ha_inj : Injective a := (Nat.nth_strictMono hSinf).injective
  have ha_mem_A' : ∀ k, a k ∈ A' := fun k ↦ hSA' (Nat.nth_mem_of_infinite hSinf k)
  have ha_mem_A : ∀ k, a k ∈ A := fun k ↦ (ha_mem_A' k).1
  have ha_not_Ct : ∀ k j, (⟨Sum.inl (a k), trivial⟩ : YStage α) ∉ ed.Ctilde j := fun k j hmem ↦
    (ha_mem_A' k).2 ⟨ha_mem_A k, mem_iUnion.2 ⟨j, hmem⟩⟩
  have hF_rem_a : (ed.F \ range a).Infinite :=
    hFrem.mono (show ed.F \ S ⊆ ed.F \ range a from fun n hn ↦
      ⟨hn.1, fun ⟨k, hk⟩ ↦ hn.2 (hk ▸ Nat.nth_mem_of_infinite hSinf k)⟩)
  let Vα : ℕ → Set Y := fun m ↦
    insert (Sum.inr α) (⋃ k ≥ m, (Subtype.val '' ed.Ctilde k ∪ {Sum.inl (a k)}))
  refine ⟨⟨Vα, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro m; exact Or.inl rfl
  · intro m γ hγ
    rcases hγ with hEq | hmem
    · exact (Sum.inr.inj hEq).le
    · rcases mem_iUnion₂.1 hmem with ⟨k, _, ⟨y, _, hyEq⟩ | hEq⟩
      · exact (by simpa [YStage, hyEq] using y.property : γ < α).le
      · exact False.elim (Sum.inr_ne_inl hEq)
  · intro m₁ m₂ hle y hy
    rcases hy with rfl | hmem
    · exact Or.inl rfl
    · rcases mem_iUnion₂.1 hmem with ⟨k, hk, hyk⟩
      exact Or.inr (mem_iUnion₂.2 ⟨k, le_trans hle hk, hyk⟩)
  · intro m
    rw [W_eq_insert_iUnion_slices hCH α m]
    ext γ
    constructor
    · intro hγ
      rcases hγ with hEq | hmem
      · exact Or.inl (Sum.inr.inj hEq)
      · rcases mem_iUnion₂.1 hmem with ⟨k, hkm, ⟨y, hyCt, hyEq⟩ | hEq⟩
        · right
          have hγα : γ < α := by simpa [YStage, hyEq] using y.property
          have hy_inr : y = stageInr α ⟨γ, hγα⟩ := Subtype.ext hyEq
          have hyC : y ∈ stageInr α ''
              (Subtype.val ⁻¹' (W α k \ W α (k + 1) : Set TodorcevicStrongSSpace)) := by
            by_contra hnot
            exact disjoint_left.1 (ed.Ct_trace k) hyCt ⟨⟨⟨γ, hγα⟩, hy_inr.symm⟩, hnot⟩
          rcases hyC with ⟨x, hxW, hxEq⟩
          have hxγ : x.val = γ := Sum.inr.inj (congrArg Subtype.val (hxEq.trans hy_inr))
          exact mem_iUnion₂.2 ⟨k, hkm, hxγ ▸ hxW⟩
        · exact False.elim (Sum.inr_ne_inl hEq)
    · intro h
      rcases h with hγα | hmem
      · rw [hγα]; exact Or.inl rfl
      · rcases mem_iUnion₂.1 hmem with ⟨k, hkm, hγW⟩
        have hγα : γ < α := W_slice_subset_Iio α k hγW
        right
        refine mem_iUnion₂.2 ⟨k, hkm, Or.inl ⟨stageInr α ⟨γ, hγα⟩, ?_, rfl⟩⟩
        exact ed.Ct_sup k ⟨⟨γ, hγα⟩, hγW, rfl⟩
  · intro m γ hγα hγV
    rcases hγV with hEq | hmem
    · exact False.elim (hγα.ne (Sum.inr.inj hEq))
    · rcases mem_iUnion₂.1 hmem with ⟨k, hkm, ⟨y, hyCt, hyEq⟩ | hEq⟩
      · have hy_eq : y = ⟨Sum.inr γ, hγα⟩ := Subtype.ext hyEq
        obtain ⟨j, _, hj⟩ := (hg.1.hasBasis_nhds_inr γ hγα).mem_iff.1
          ((ed.Ct_clopen k).isOpen.mem_nhds (hy_eq ▸ hyCt))
        refine ⟨j, fun z hz ↦ Or.inr (mem_iUnion₂.2 ⟨k, hkm, Or.inl ?_⟩)⟩
        have hzY : z ∈ YStage α := hg.1.prev_subset_YStage hγα j hz
        exact ⟨⟨z, hzY⟩, hj hz, rfl⟩
      · exact False.elim (Sum.inr_ne_inl hEq)
  · intro L hLk
    obtain ⟨M₁, hM₁⟩ := ed.Ct_miss_compact L hLk
    have hLA_fin : (L ∩ A_Y).Finite :=
      hg.finite_inter_of_isCompact_of_isClosed_inl hLk hcond.2.1
        (fun y ⟨n, _, hEq⟩ ↦ ⟨n, hEq.symm⟩)
    have hidx_fin : {k : ℕ | (⟨Sum.inl (a k), trivial⟩ : YStage α) ∈ L}.Finite := by
      have hinj : Injective (fun k : ℕ ↦ (⟨Sum.inl (a k), trivial⟩ : YStage α)) :=
        fun _ _ h ↦ ha_inj (Sum.inl.inj (congrArg Subtype.val h))
      refine (hLA_fin.preimage hinj.injOn).subset ?_
      intro k hk
      exact ⟨hk, ⟨a k, ha_mem_A k, rfl⟩⟩
    obtain ⟨M₂, hM₂⟩ := hidx_fin.bddAbove
    refine ⟨max M₁ (M₂ + 1), disjoint_left.2 ?_⟩
    rintro _ ⟨y, hyL, rfl⟩ hyV
    rcases hyV with hEq | hmem
    · exact (by simpa [YStage, hEq] using y.property : α < α).false
    · rcases mem_iUnion₂.1 hmem with ⟨k, hk, ⟨z, hzCt, hzEq⟩ | hEq⟩
      · have hzy : z = y := Subtype.ext hzEq
        exact disjoint_left.1 (hM₁ k (le_trans (le_max_left _ _) hk)) hyL (hzy ▸ hzCt)
      · have hy_eq : y = ⟨Sum.inl (a k), trivial⟩ := Subtype.ext hEq
        have hkL : (⟨Sum.inl (a k), trivial⟩ : YStage α) ∈ L := hy_eq ▸ hyL
        have hk_le : k ≤ M₂ := hM₂ hkL
        have : M₂ + 1 ≤ k := le_trans (le_max_right _ _) hk
        omega
  · intro m N hmN
    have hsub : (Subtype.val ⁻¹' (Vα m \ Vα N) : Set (YStage α)) =
        ⋃ k ∈ Ico m N, (ed.Ctilde k ∪ {⟨Sum.inl (a k), trivial⟩}) := by
      ext y
      constructor
      · rintro ⟨hy1, hy2⟩
        rcases hy1 with hEq | hmem
        · exact False.elim (hy2 (Or.inl hEq))
        · rcases mem_iUnion₂.1 hmem with ⟨k, hkm, ⟨z, hzCt, hzEq⟩ | hEq⟩
          · have hzy : z = y := Subtype.ext hzEq
            have hkN : k < N := by
              by_contra hge
              exact hy2 (Or.inr (mem_iUnion₂.2 ⟨k, le_of_not_gt hge, Or.inl ⟨z, hzCt, hzEq⟩⟩))
            exact mem_iUnion₂.2 ⟨k, ⟨hkm, hkN⟩, Or.inl (hzy ▸ hzCt)⟩
          · have hkN : k < N := by
              by_contra hge
              exact hy2 (Or.inr (mem_iUnion₂.2 ⟨k, le_of_not_gt hge, Or.inr hEq⟩))
            exact mem_iUnion₂.2 ⟨k, ⟨hkm, hkN⟩, Or.inr (Subtype.ext hEq)⟩
      · intro hy
        rcases mem_iUnion₂.1 hy with ⟨k, ⟨hkm, hkN⟩, hyCt | hyEq⟩
        · refine ⟨Or.inr (mem_iUnion₂.2 ⟨k, hkm, Or.inl ⟨y, hyCt, rfl⟩⟩), ?_⟩
          rintro (hEq | hmem)
          · exact (by simpa [YStage, hEq] using y.property : α < α).false
          · rcases mem_iUnion₂.1 hmem with ⟨j, hjN, ⟨z, hzCt, hzEq⟩ | hEq⟩
            · have hzy : z = y := Subtype.ext hzEq
              have hkj : k ≠ j := by omega
              exact disjoint_left.1 (ed.Ct_pw hkj) hyCt (hzy ▸ hzCt)
            · have hy_eq : y = ⟨Sum.inl (a j), trivial⟩ := Subtype.ext hEq
              exact ha_not_Ct j k (hy_eq ▸ hyCt)
        · refine ⟨Or.inr (mem_iUnion₂.2 ⟨k, hkm, Or.inr (congrArg Subtype.val hyEq)⟩), ?_⟩
          rintro (hEq | hmem)
          · exact Sum.inl_ne_inr ((congrArg Subtype.val hyEq).symm.trans hEq)
          · rcases mem_iUnion₂.1 hmem with ⟨j, hjN, ⟨z, hzCt, hzEq⟩ | hEq⟩
            · have hz_eq : z = ⟨Sum.inl (a k), trivial⟩ :=
                Subtype.ext (hzEq.trans (congrArg Subtype.val hyEq))
              exact ha_not_Ct k j (hz_eq ▸ hzCt)
            · have hkj : k = j :=
                ha_inj (Sum.inl.inj ((congrArg Subtype.val hyEq).symm.trans hEq))
              omega
    rw [hsub]
    exact (finite_Ico m N).isCompact_biUnion fun k _ ↦ (ed.Ct_compact k).union isCompact_singleton
  · refine ⟨ed.F \ range a, hF_rem_a, disjoint_left.2 ?_, fun L hLk ↦
      (ed.F_fin_compact L hLk).subset (inter_subset_inter_right _ fun y ⟨n, hn, hEq⟩ ↦
        ⟨n, hn.1, hEq⟩)⟩
    rintro _ ⟨n, ⟨hnF, hna⟩, rfl⟩ hmem
    rcases hmem with hEq | hmem
    · exact Sum.inl_ne_inr hEq
    · rcases mem_iUnion₂.1 hmem with ⟨k, _, ⟨z, hzCt, hzEq⟩ | hEq⟩
      · exact disjoint_left.1 (ed.Ct_disj_F k) hzCt ⟨n, hnF, hzEq.symm⟩
      · exact hna ⟨k, Sum.inl.inj hEq.symm⟩
  · intro _ _ m
    exact ⟨Sum.inl (a m), Or.inr (mem_iUnion₂.2 ⟨m, le_rfl, Or.inr rfl⟩),
      ⟨a m, ha_mem_A m, rfl⟩⟩

/-- Passive branch of `exists_stepData`: no extra sequence attached when `¬Cond`. -/
private theorem exists_stepData_passive (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {α : OmegaOne} {prev : ∀ β < α, ℕ → Set Y} (hg : StageGood α prev)
    (ed : ExpansionData α prev)
    (hcond : ¬ ((enumSets hCH α).Infinite ∧
      @IsClosed (YStage α) (stageTop α prev) (Subtype.val ⁻¹' (Sum.inl '' enumSets hCH α)) ∧
      {k : ℕ | (ed.Ctilde k ∩ Subtype.val ⁻¹' (Sum.inl '' enumSets hCH α)).Nonempty}.Finite)) :
    Nonempty (StepData hCH α prev) := by
  classical
  let : TopologicalSpace (YStage α) := stageTop α prev
  let A_Y : Set (YStage α) := Subtype.val ⁻¹' (Sum.inl '' enumSets hCH α)
  let Vα : ℕ → Set Y := fun m ↦
    insert (Sum.inr α) (⋃ k ≥ m, Subtype.val '' ed.Ctilde k)
  refine ⟨⟨Vα, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro m; exact Or.inl rfl
  · intro m γ hγ
    rcases hγ with hEq | hmem
    · exact (Sum.inr.inj hEq).le
    · rcases mem_iUnion₂.1 hmem with ⟨k, _, y, _, hyEq⟩
      exact (by simpa [YStage, hyEq] using y.property : γ < α).le
  · intro m₁ m₂ hle y hy
    rcases hy with rfl | hmem
    · exact Or.inl rfl
    · rcases mem_iUnion₂.1 hmem with ⟨k, hk, hyk⟩
      exact Or.inr (mem_iUnion₂.2 ⟨k, le_trans hle hk, hyk⟩)
  · intro m
    rw [W_eq_insert_iUnion_slices hCH α m]
    ext γ
    constructor
    · intro hγ
      rcases hγ with hEq | hmem
      · exact Or.inl (Sum.inr.inj hEq)
      · rcases mem_iUnion₂.1 hmem with ⟨k, hkm, y, hyCt, hyEq⟩
        right
        have hγα : γ < α := by simpa [YStage, hyEq] using y.property
        have hy_inr : y = stageInr α ⟨γ, hγα⟩ := Subtype.ext hyEq
        have hyC : y ∈ stageInr α ''
            (Subtype.val ⁻¹' (W α k \ W α (k + 1) : Set TodorcevicStrongSSpace)) := by
          by_contra hnot
          exact disjoint_left.1 (ed.Ct_trace k) hyCt ⟨⟨⟨γ, hγα⟩, hy_inr.symm⟩, hnot⟩
        rcases hyC with ⟨x, hxW, hxEq⟩
        have hxγ : x.val = γ := Sum.inr.inj (congrArg Subtype.val (hxEq.trans hy_inr))
        exact mem_iUnion₂.2 ⟨k, hkm, hxγ ▸ hxW⟩
    · intro h
      rcases h with hγα | hmem
      · rw [hγα]; exact Or.inl rfl
      · rcases mem_iUnion₂.1 hmem with ⟨k, hkm, hγW⟩
        have hγα : γ < α := W_slice_subset_Iio α k hγW
        right
        refine mem_iUnion₂.2 ⟨k, hkm, stageInr α ⟨γ, hγα⟩, ?_, rfl⟩
        exact ed.Ct_sup k ⟨⟨γ, hγα⟩, hγW, rfl⟩
  · intro m γ hγα hγV
    rcases hγV with hEq | hmem
    · exact False.elim (hγα.ne (Sum.inr.inj hEq))
    · rcases mem_iUnion₂.1 hmem with ⟨k, hkm, y, hyCt, hyEq⟩
      have hy_eq : y = ⟨Sum.inr γ, hγα⟩ := Subtype.ext hyEq
      obtain ⟨j, _, hj⟩ := (hg.1.hasBasis_nhds_inr γ hγα).mem_iff.1
        ((ed.Ct_clopen k).isOpen.mem_nhds (hy_eq ▸ hyCt))
      refine ⟨j, fun z hz ↦ Or.inr (mem_iUnion₂.2 ⟨k, hkm, ?_⟩)⟩
      have hzY : z ∈ YStage α := hg.1.prev_subset_YStage hγα j hz
      exact ⟨⟨z, hzY⟩, hj hz, rfl⟩
  · intro L hLk
    obtain ⟨M, hM⟩ := ed.Ct_miss_compact L hLk
    refine ⟨M, disjoint_left.2 ?_⟩
    rintro _ ⟨y, hyL, rfl⟩ hyV
    rcases hyV with hEq | hmem
    · exact (by simpa [YStage, hEq] using y.property : α < α).false
    · rcases mem_iUnion₂.1 hmem with ⟨k, hk, z, hzCt, hzEq⟩
      have hzy : z = y := Subtype.ext hzEq
      exact disjoint_left.1 (hM k hk) hyL (hzy ▸ hzCt)
  · intro m N hmN
    have hsub : (Subtype.val ⁻¹' (Vα m \ Vα N) : Set (YStage α)) =
        ⋃ k ∈ Ico m N, ed.Ctilde k := by
      ext y
      constructor
      · rintro ⟨hy1, hy2⟩
        rcases hy1 with hEq | hmem
        · exact False.elim (hy2 (Or.inl hEq))
        · rcases mem_iUnion₂.1 hmem with ⟨k, hkm, z, hzCt, hzEq⟩
          have hzy : z = y := Subtype.ext hzEq
          have hkN : k < N := by
            by_contra hge
            exact hy2 (Or.inr (mem_iUnion₂.2 ⟨k, le_of_not_gt hge, z, hzCt, hzEq⟩))
          exact mem_iUnion₂.2 ⟨k, ⟨hkm, hkN⟩, hzy ▸ hzCt⟩
      · intro hy
        rcases mem_iUnion₂.1 hy with ⟨k, ⟨hkm, hkN⟩, hyCt⟩
        refine ⟨Or.inr (mem_iUnion₂.2 ⟨k, hkm, y, hyCt, rfl⟩), ?_⟩
        rintro (hEq | hmem)
        · exact (by simpa [YStage, hEq] using y.property : α < α).false
        · rcases mem_iUnion₂.1 hmem with ⟨j, hjN, z, hzCt, hzEq⟩
          have hzy : z = y := Subtype.ext hzEq
          have hkj : k ≠ j := by omega
          exact disjoint_left.1 (ed.Ct_pw hkj) hyCt (hzy ▸ hzCt)
    rw [hsub]
    exact (finite_Ico m N).isCompact_biUnion fun k _ ↦ ed.Ct_compact k
  · refine ⟨ed.F, ed.F_inf, disjoint_left.2 ?_, ed.F_fin_compact⟩
    rintro _ ⟨n, hnF, rfl⟩ hmem
    rcases hmem with hEq | hmem
    · exact Sum.inl_ne_inr hEq
    · rcases mem_iUnion₂.1 hmem with ⟨k, _, z, hzCt, hzEq⟩
      exact disjoint_left.1 (ed.Ct_disj_F k) hzCt ⟨n, hnF, hzEq.symm⟩
  · intro hAinf hAclosed m
    have hhit_inf : {k : ℕ | (ed.Ctilde k ∩ A_Y).Nonempty}.Infinite := by
      by_contra hfin
      exact hcond ⟨hAinf, hAclosed, Set.not_infinite.1 hfin⟩
    obtain ⟨k, hk, hkm⟩ := (hhit_inf.sdiff (finite_lt_nat m)).nonempty
    rcases hk with ⟨y, hyCt, hyA⟩
    exact ⟨y.val, Or.inr (mem_iUnion₂.2 ⟨k, le_of_not_gt hkm, y, hyCt, rfl⟩), hyA⟩

/-- Construct `StepData` at stage `α` whenever `StageGood α prev` holds. -/
private theorem exists_stepData (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (prev : ∀ β < α, ℕ → Set Y) (hg : StageGood α prev) :
    Nonempty (StepData hCH α prev) := by
  obtain ⟨ed⟩ := exists_expansionData hCH α prev hg
  by_cases hcond : (enumSets hCH α).Infinite ∧
      @IsClosed (YStage α) (stageTop α prev) (Subtype.val ⁻¹' (Sum.inl '' enumSets hCH α)) ∧
      {k : ℕ | (ed.Ctilde k ∩ Subtype.val ⁻¹' (Sum.inl '' enumSets hCH α)).Nonempty}.Finite
  · exact exists_stepData_active hCH hg ed hcond
  · exact exists_stepData_passive hCH hg ed hcond

/-- The chosen step function for the well-founded recursion on `OmegaOne`. -/
private def vStep (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (prev : ∀ β < α, ℕ → Set Y) : ℕ → Set Y :=
  open Classical in
  if hg : StageGood α prev then
    (Classical.choice (exists_stepData hCH α prev hg)).Vα
  else fun _ ↦ ∅

/-! ### Section 4: Transfinite recursion `V` and verification of all stage invariants -/

/-- The recursively constructed basic neighbourhood family on `Y = ℕ ⊕ OmegaOne`. -/
private def V (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : OmegaOne → ℕ → Set Y :=
  wellFounded_lt.fix (vStep hCH)

private theorem V_eq (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) :
    V hCH α = vStep hCH α (fun β _ ↦ V hCH β) :=
  wellFounded_lt.fix_eq (vStep hCH) α

/-- Stage-`α` restriction of `V hCH`. -/
private abbrev Vprev (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) :
    ∀ β < α, ℕ → Set Y :=
  fun β _ ↦ V hCH β

/-- Full induction invariant at stage `α`, including the killing property `(I6)`. -/
private def StageProp (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) : Prop :=
  StageGood α (Vprev hCH α) ∧
  ∀ β (_ : β < α), (enumSets hCH β).Infinite →
    @IsClosed (YStage β) (stageTop β (Vprev hCH β))
      (Subtype.val ⁻¹' (Sum.inl '' enumSets hCH β)) →
    ∀ m, (V hCH β m ∩ Sum.inl '' enumSets hCH β).Nonempty

/-- Successor step of the transfinite induction: `StageProp γ → StageProp (Order.succ γ)`. -/
private theorem stageProp_succ (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {γ : OmegaOne} (hγ : StageProp hCH γ) :
    StageProp hCH (Order.succ γ) := by
  classical
  have hg : StageGood γ (Vprev hCH γ) := hγ.1
  let sd : StepData hCH γ (Vprev hCH γ) :=
    Classical.choice (exists_stepData hCH γ (Vprev hCH γ) hg)
  have hVγ : V hCH γ = sd.Vα := by
    rw [V_eq hCH γ, vStep, dite_eq_left_of_eq_true (eq_true hg)]
  have hbase_succ : StageBase (Order.succ γ) (Vprev hCH (Order.succ γ)) := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro β hβ m
      rcases lt_or_eq_of_le (Order.le_of_lt_succ hβ) with hlt | hEq
      · exact hg.1.1 β hlt m
      · rw [Vprev, hEq, hVγ]; exact ⟨sd.self_mem m, sd.subset_le m⟩
    · intro β hβ
      rcases lt_or_eq_of_le (Order.le_of_lt_succ hβ) with hlt | hEq
      · exact hg.1.2.1 β hlt
      · rw [Vprev, hEq, hVγ]; exact sd.antitone
    · intro β hβ m
      rcases lt_or_eq_of_le (Order.le_of_lt_succ hβ) with hlt | hEq
      · exact hg.1.2.2.1 β hlt m
      · rw [Vprev, hEq, hVγ]; exact sd.trace m
    · intro β hβ m δ hδ
      rcases lt_or_eq_of_le (Order.le_of_lt_succ hβ) with hlt | hEq
      · obtain ⟨k, hk⟩ := hg.1.2.2.2 β hlt m δ hδ
        have hδγ : δ < γ := lt_of_le_of_lt ((hg.1.1 β hlt m).2 δ hδ) hlt
        exact ⟨k, fun _ ↦ hk hδγ⟩
      · rw [Vprev, hEq, hVγ] at hδ ⊢
        rcases lt_or_eq_of_le (sd.subset_le m δ hδ) with hδlt | hδEq
        · obtain ⟨k, hk⟩ := sd.refine_inr m δ hδlt hδ
          exact ⟨k, fun _ ↦ hk⟩
        · exact ⟨m, fun _ ↦ by rw [Vprev, hδEq, hVγ]⟩
  have hγ_le : γ ≤ Order.succ γ := (Order.lt_succ γ).le
  have hoe : @IsOpenEmbedding (YStage γ) (YStage (Order.succ γ))
      (stageTop γ (Vprev hCH γ)) (stageTop (Order.succ γ) (Vprev hCH (Order.succ γ)))
      (stageIncl hγ_le) :=
    hbase_succ.isOpenEmbedding_stageIncl hγ_le
  let tγ : TopologicalSpace (YStage γ) := stageTop γ (Vprev hCH γ)
  let tS : TopologicalSpace (YStage (Order.succ γ)) :=
    stageTop (Order.succ γ) (Vprev hCH (Order.succ γ))
  let : T2Space (YStage γ) := hg.2.1
  -- `T2Space (YStage (Order.succ γ))`
  have ht2 : @T2Space (YStage (Order.succ γ)) tS := by
    refine ⟨fun x y hxy ↦ ?_⟩
    have hx_cases :
        (∃ x' : YStage γ, stageIncl hγ_le x' = x) ∨ x = ⟨Sum.inr γ, Order.lt_succ γ⟩ := by
      rcases x with ⟨x, hx⟩
      cases x with
      | inl n => exact Or.inl ⟨⟨Sum.inl n, trivial⟩, rfl⟩
      | inr δ =>
        have hδ : δ ≤ γ := Order.le_of_lt_succ hx
        rcases lt_or_eq_of_le hδ with hlt | hEq
        · exact Or.inl ⟨⟨Sum.inr δ, hlt⟩, rfl⟩
        · exact Or.inr (Subtype.ext (congrArg Sum.inr hEq))
    have hy_cases :
        (∃ y' : YStage γ, stageIncl hγ_le y' = y) ∨ y = ⟨Sum.inr γ, Order.lt_succ γ⟩ := by
      rcases y with ⟨y, hy⟩
      cases y with
      | inl n => exact Or.inl ⟨⟨Sum.inl n, trivial⟩, rfl⟩
      | inr δ =>
        have hδ : δ ≤ γ := Order.le_of_lt_succ hy
        rcases lt_or_eq_of_le hδ with hlt | hEq
        · exact Or.inl ⟨⟨Sum.inr δ, hlt⟩, rfl⟩
        · exact Or.inr (Subtype.ext (congrArg Sum.inr hEq))
    rcases hx_cases with ⟨x', rfl⟩ | rfl
    · rcases hy_cases with ⟨y', rfl⟩ | rfl
      · have hne' : x' ≠ y' := fun h ↦ hxy (congrArg (stageIncl hγ_le) h)
        obtain ⟨U, V', hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hne'
        exact ⟨stageIncl hγ_le '' U, stageIncl hγ_le '' V',
          hoe.isOpenMap U hUo, hoe.isOpenMap V' hVo, ⟨x', hxU, rfl⟩, ⟨y', hyV, rfl⟩,
          hUV.image (stageIncl_injective hγ_le).injOn (subset_univ _) (subset_univ _)⟩
      · have hxB : ∃ L ∈ stageBasis γ (Vprev hCH γ), x' ∈ L := by
          have : x' ∈ ⋃₀ stageBasis γ (Vprev hCH γ) :=
            hg.1.isTopologicalBasis.sUnion_eq.symm ▸ mem_univ x'
          exact mem_sUnion.1 this
        obtain ⟨L, hLB, hxL⟩ := hxB
        have hLkc := hg.isCompact_and_isClopen_basis hLB
        obtain ⟨M, hM⟩ := sd.disj_compact L hLkc.1
        refine ⟨stageIncl hγ_le '' L, Subtype.val ⁻¹' V hCH γ M,
          hoe.isOpenMap L hLkc.2.isOpen, hbase_succ.isOpen_prev γ (Order.lt_succ γ) M,
          ⟨x', hxL, rfl⟩, (hbase_succ.1 γ (Order.lt_succ γ) M).1, ?_⟩
        rw [disjoint_left]
        rintro _ ⟨z, hzL, rfl⟩ hzV
        rw [hVγ] at hzV
        exact disjoint_left.1 hM ⟨z, hzL, rfl⟩ hzV
    · rcases hy_cases with ⟨y', rfl⟩ | rfl
      · have hyB : ∃ L ∈ stageBasis γ (Vprev hCH γ), y' ∈ L := by
          have : y' ∈ ⋃₀ stageBasis γ (Vprev hCH γ) :=
            hg.1.isTopologicalBasis.sUnion_eq.symm ▸ mem_univ y'
          exact mem_sUnion.1 this
        obtain ⟨L, hLB, hyL⟩ := hyB
        have hLkc := hg.isCompact_and_isClopen_basis hLB
        obtain ⟨M, hM⟩ := sd.disj_compact L hLkc.1
        refine ⟨Subtype.val ⁻¹' V hCH γ M, stageIncl hγ_le '' L,
          hbase_succ.isOpen_prev γ (Order.lt_succ γ) M, hoe.isOpenMap L hLkc.2.isOpen,
          (hbase_succ.1 γ (Order.lt_succ γ) M).1, ⟨y', hyL, rfl⟩, ?_⟩
        rw [disjoint_left]
        rintro _ hzV ⟨z, hzL, rfl⟩
        rw [hVγ] at hzV
        exact disjoint_left.1 hM ⟨z, hzL, rfl⟩ hzV
      · exact False.elim (hxy rfl)
  -- Compactness of `Subtype.val ⁻¹' V β m` in `YStage (Order.succ γ)`.
  have hcomp : ∀ β (hβ : β < Order.succ γ) m,
      @IsCompact (YStage (Order.succ γ)) tS (Subtype.val ⁻¹' V hCH β m) := by
    intro β hβ m
    rcases lt_or_eq_of_le (Order.le_of_lt_succ hβ) with hlt | hEq
    · have hEqImg : (Subtype.val ⁻¹' V hCH β m : Set (YStage (Order.succ γ))) =
          stageIncl hγ_le '' (Subtype.val ⁻¹' V hCH β m : Set (YStage γ)) := by
        ext z
        constructor
        · intro hz
          exact ⟨⟨z.val, hg.1.prev_subset_YStage hlt m hz⟩, hz, Subtype.ext rfl⟩
        · rintro ⟨y, hy, rfl⟩; exact hy
      rw [hEqImg]
      exact (hg.2.2.1 β hlt m).image hoe.continuous
    · rw [hEq]
      apply isCompact_of_finite_subcover
      intro ι U hUo hcov
      have hself : (⟨Sum.inr γ, Order.lt_succ γ⟩ : YStage (Order.succ γ)) ∈
          Subtype.val ⁻¹' V hCH γ m := (hbase_succ.1 γ (Order.lt_succ γ) m).1
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hself)
      obtain ⟨N₀, _, hN₀⟩ := (hbase_succ.hasBasis_nhds_inr γ (Order.lt_succ γ)).mem_iff.1
        ((hUo i₀).mem_nhds hi₀)
      let N := max m N₀
      have hNsub : (Subtype.val ⁻¹' V hCH γ N : Set (YStage (Order.succ γ))) ⊆ U i₀ :=
        fun z hz ↦ hN₀ (hbase_succ.2.1 γ (Order.lt_succ γ) (le_max_right m N₀) hz)
      have hrem_k : @IsCompact (YStage (Order.succ γ)) tS
          (stageIncl hγ_le '' (Subtype.val ⁻¹' (sd.Vα m \ sd.Vα N))) :=
        (sd.tail_compact m N (le_max_left m N₀)).image hoe.continuous
      have hrem_cov : stageIncl hγ_le '' (Subtype.val ⁻¹' (sd.Vα m \ sd.Vα N)) ⊆ ⋃ i, U i := by
        rintro _ ⟨y, hy, rfl⟩
        exact hcov (show y.val ∈ V hCH γ m by rw [hVγ]; exact hy.1)
      obtain ⟨G, hG⟩ := hrem_k.elim_finite_subcover U hUo hrem_cov
      refine ⟨insert i₀ G, fun z hz ↦ ?_⟩
      by_cases hzN : z.val ∈ V hCH γ N
      · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ G, hNsub hzN⟩
      · have hzγ : z.val ∈ YStage γ := by
          rcases z with ⟨zval, hzprop⟩
          cases zval with
          | inl n => trivial
          | inr δ =>
            have hδle : δ ≤ γ := (hbase_succ.1 γ (Order.lt_succ γ) m).2 δ hz
            rcases lt_or_eq_of_le hδle with hlt | hδEq
            · exact hlt
            · exact False.elim (hzN (show Sum.inr δ ∈ V hCH γ N by
                rw [hδEq]; exact (hbase_succ.1 γ (Order.lt_succ γ) N).1))
        have hz_in : z ∈ stageIncl hγ_le '' (Subtype.val ⁻¹' (sd.Vα m \ sd.Vα N)) :=
          ⟨⟨z.val, hzγ⟩, ⟨hVγ ▸ hz, fun h ↦ hzN (hVγ.symm ▸ h)⟩, Subtype.ext rfl⟩
        rcases mem_iUnion₂.1 (hG hz_in) with ⟨i, hiG, hzi⟩
        exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hiG, hzi⟩
  -- `(I5)` at `Order.succ γ`.
  have hI5 : ∀ K : Set (YStage (Order.succ γ)), @IsCompact (YStage (Order.succ γ)) tS K →
      ({n : ℕ | (⟨Sum.inl n, trivial⟩ : YStage (Order.succ γ)) ∉ K}).Infinite := by
    intro K hKk
    obtain ⟨F', hF'inf, hF'disj, hF'fin⟩ := sd.escape_set
    let K' : Set (YStage (Order.succ γ)) := K \ (Subtype.val ⁻¹' V hCH γ 0)
    have hK'k : @IsCompact (YStage (Order.succ γ)) tS K' :=
      hKk.diff (hbase_succ.isOpen_prev γ (Order.lt_succ γ) 0)
    have hK'sub : K' ⊆ range (stageIncl hγ_le) := by
      rintro ⟨zval, hzprop⟩ ⟨_, hzV⟩
      cases zval with
      | inl n => exact ⟨⟨Sum.inl n, trivial⟩, rfl⟩
      | inr δ =>
        have hδle : δ ≤ γ := Order.le_of_lt_succ hzprop
        rcases lt_or_eq_of_le hδle with hlt | hδEq
        · exact ⟨⟨Sum.inr δ, hlt⟩, rfl⟩
        · exact False.elim (hzV (show Sum.inr δ ∈ V hCH γ 0 by
            rw [hδEq]; exact (hbase_succ.1 γ (Order.lt_succ γ) 0).1))
    have hpre_k : @IsCompact (YStage γ) tγ (stageIncl hγ_le ⁻¹' K') := by
      rw [hoe.isInducing.isCompact_iff, image_preimage_eq_iff.2 hK'sub]
      exact hK'k
    have hfin_pre : (stageIncl hγ_le ⁻¹' K' ∩ Subtype.val ⁻¹' (Sum.inl '' F')).Finite :=
      hF'fin _ hpre_k
    have hfin_nat :
        {n : ℕ | n ∈ F' ∧ (⟨Sum.inl n, trivial⟩ : YStage (Order.succ γ)) ∈ K}.Finite := by
      have hinj : Injective (fun n : ℕ ↦ (⟨Sum.inl n, trivial⟩ : YStage γ)) :=
        fun _ _ h ↦ Sum.inl.inj (congrArg Subtype.val h)
      refine (hfin_pre.preimage hinj.injOn).subset ?_
      rintro n ⟨hnF', hnK⟩
      refine ⟨⟨hnK, ?_⟩, ⟨n, hnF', rfl⟩⟩
      intro hmem
      rw [hVγ] at hmem
      exact disjoint_left.1 hF'disj ⟨n, hnF', rfl⟩ hmem
    refine (hF'inf.sdiff hfin_nat).mono ?_
    rintro n ⟨hnF', hnot⟩ hK
    exact hnot ⟨hnF', hK⟩
  -- `(I6)` at `Order.succ γ`.
  refine ⟨⟨hbase_succ, ht2, hcomp, hI5⟩, fun β hβ hAinf hAclosed m ↦ ?_⟩
  rcases lt_or_eq_of_le (Order.le_of_lt_succ hβ) with hlt | hEq
  · exact hγ.2 β hlt hAinf hAclosed m
  · subst hEq
    rw [hVγ]; exact sd.kills_A hAinf hAclosed m

/-- Limit step (including `α = ⊥`) of the transfinite induction. -/
private theorem stageProp_limit (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {α : OmegaOne} (hlim : ∀ β < α, Order.succ β < α)
    (ih : ∀ β < α, StageProp hCH β) :
    StageProp hCH α := by
  have hbase : StageBase α (Vprev hCH α) := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro β hβ m
      exact (ih (Order.succ β) (hlim β hβ)).1.1.1 β (Order.lt_succ β) m
    · intro β hβ
      exact (ih (Order.succ β) (hlim β hβ)).1.1.2.1 β (Order.lt_succ β)
    · intro β hβ m
      exact (ih (Order.succ β) (hlim β hβ)).1.1.2.2.1 β (Order.lt_succ β) m
    · intro β hβ m γ hγ
      obtain ⟨k, hk⟩ := (ih (Order.succ β) (hlim β hβ)).1.1.2.2.2 β (Order.lt_succ β) m γ hγ
      have hγle : γ ≤ β :=
        ((ih (Order.succ β) (hlim β hβ)).1.1.1 β (Order.lt_succ β) m).2 γ hγ
      exact ⟨k, fun _ ↦ hk (Order.lt_succ_of_le hγle)⟩
  let tα : TopologicalSpace (YStage α) := stageTop α (Vprev hCH α)
  -- `T2Space (YStage α)`
  have ht2 : @T2Space (YStage α) tα := by
    by_cases hbot : α = ⊥
    · refine ⟨fun x y hxy ↦ ?_⟩
      rcases x with ⟨xval, hxprop⟩
      rcases y with ⟨yval, hyprop⟩
      cases xval with
      | inr δ =>
        have : δ < ⊥ := hbot ▸ hxprop
        exact False.elim (not_lt_bot this)
      | inl nx =>
        cases yval with
        | inr δ =>
          have : δ < ⊥ := hbot ▸ hyprop
          exact False.elim (not_lt_bot this)
        | inl ny =>
          have hne : nx ≠ ny := fun h ↦ hxy (Subtype.ext (congrArg Sum.inl h))
          refine ⟨{⟨Sum.inl nx, trivial⟩}, {⟨Sum.inl ny, trivial⟩},
            hbase.isOpen_singleton_inl nx, hbase.isOpen_singleton_inl ny,
            rfl, rfl, disjoint_singleton.2 ?_⟩
          intro hEq
          exact hne (Sum.inl.inj (congrArg (Subtype.val : YStage α → Y) hEq))
    · have hbot_lt : ⊥ < α := bot_lt_iff_ne_bot.2 hbot
      refine ⟨fun x y hxy ↦ ?_⟩
      let coord : YStage α → OmegaOne := fun z ↦
        match z with
        | ⟨Sum.inl _, _⟩ => ⊥
        | ⟨Sum.inr δ, _⟩ => Order.succ δ
      have hcoord_lt : ∀ z : YStage α, coord z < α := fun z ↦ by
        rcases z with ⟨zval, hzprop⟩
        cases zval with
        | inl _ => exact hbot_lt
        | inr δ => exact hlim δ hzprop
      let γ := max (coord x) (coord y)
      have hγα : γ < α := max_lt (hcoord_lt x) (hcoord_lt y)
      have hmem : ∀ z : YStage α, coord z ≤ γ → z.val ∈ YStage γ := fun z hz ↦ by
        rcases z with ⟨zval, hzprop⟩
        cases zval with
        | inl _ => trivial
        | inr δ => exact lt_of_lt_of_le (Order.lt_succ δ) hz
      let x' : YStage γ := ⟨x.val, hmem x (le_max_left _ _)⟩
      let y' : YStage γ := ⟨y.val, hmem y (le_max_right _ _)⟩
      have hne' : x' ≠ y' := fun h ↦ hxy (Subtype.ext (congrArg (Subtype.val : YStage γ → Y) h))
      let : TopologicalSpace (YStage γ) := stageTop γ (Vprev hCH γ)
      let : T2Space (YStage γ) := (ih γ hγα).1.2.1
      have hoe := hbase.isOpenEmbedding_stageIncl hγα.le
      obtain ⟨U, V', hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hne'
      exact ⟨stageIncl hγα.le '' U, stageIncl hγα.le '' V',
        hoe.isOpenMap U hUo, hoe.isOpenMap V' hVo,
        ⟨x', hxU, Subtype.ext rfl⟩, ⟨y', hyV, Subtype.ext rfl⟩,
        hUV.image (stageIncl_injective hγα.le).injOn (subset_univ _) (subset_univ _)⟩
  -- Compactness of `Subtype.val ⁻¹' V β m` in `YStage α`
  have hcomp : ∀ β (hβ : β < α) m,
      @IsCompact (YStage α) tα (Subtype.val ⁻¹' V hCH β m) := by
    intro β hβ m
    have hsucc : Order.succ β < α := hlim β hβ
    have hoe := hbase.isOpenEmbedding_stageIncl hsucc.le
    let : TopologicalSpace (YStage (Order.succ β)) :=
      stageTop (Order.succ β) (Vprev hCH (Order.succ β))
    have hEq : (Subtype.val ⁻¹' V hCH β m : Set (YStage α)) =
        stageIncl hsucc.le '' (Subtype.val ⁻¹' V hCH β m : Set (YStage (Order.succ β))) := by
      ext z
      constructor
      · intro hz
        exact ⟨⟨z.val, (ih (Order.succ β) hsucc).1.1.prev_subset_YStage (Order.lt_succ β) m hz⟩,
          hz, Subtype.ext rfl⟩
      · rintro ⟨y, hy, rfl⟩; exact hy
    rw [hEq]
    exact ((ih (Order.succ β) hsucc).1.2.2.1 β (Order.lt_succ β) m).image hoe.continuous
  -- `(I5)` at `α`
  have hI5 : ∀ K : Set (YStage α), @IsCompact (YStage α) tα K →
      ({n : ℕ | (⟨Sum.inl n, trivial⟩ : YStage α) ∉ K}).Infinite := by
    intro K hKk
    by_cases hbot : α = ⊥
    · have hKfin : K.Finite := by
        have hopen : ∀ y : K, @IsOpen (YStage α) tα {y.val} := fun ⟨⟨yval, hyprop⟩, _⟩ ↦ by
          cases yval with
          | inl n => exact hbase.isOpen_singleton_inl n
          | inr δ =>
            have : δ < ⊥ := hbot ▸ hyprop
            exact False.elim (not_lt_bot this)
        obtain ⟨F, hF⟩ := hKk.elim_finite_subcover (fun y : K ↦ {y.val}) hopen
          (fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, rfl⟩)
        refine (F.finite_toSet.image Subtype.val).subset ?_
        intro y hy
        rcases mem_iUnion₂.1 (hF hy) with ⟨z, hzF, hyz⟩
        exact ⟨z, hzF, (mem_singleton_iff.1 hyz).symm⟩
      have hinj : Injective (fun n : ℕ ↦ (⟨Sum.inl n, trivial⟩ : YStage α)) :=
        fun _ _ h ↦ Sum.inl.inj (congrArg (Subtype.val : YStage α → Y) h)
      exact (infinite_univ.sdiff (hKfin.preimage hinj.injOn)).mono
        (show Set.univ \ ((fun n : ℕ ↦ (⟨Sum.inl n, trivial⟩ : YStage α)) ⁻¹' K) ⊆
          {n : ℕ | (⟨Sum.inl n, trivial⟩ : YStage α) ∉ K} from fun _ hn ↦ hn.2)
    · have hbot_lt : ⊥ < α := bot_lt_iff_ne_bot.2 hbot
      have hopen : ∀ β : Iio α, @IsOpen (YStage α) tα (range (stageIncl (le_of_lt β.property))) :=
        fun β ↦ @IsOpenEmbedding.isOpen_range (YStage β.val) (YStage α)
          (stageTop β.val (Vprev hCH β.val)) tα _ (hbase.isOpenEmbedding_stageIncl β.property.le)
      have hcov : K ⊆ ⋃ β : Iio α, range (stageIncl (le_of_lt β.property)) := by
        rintro ⟨zval, hzprop⟩ _
        cases zval with
        | inl n =>
          exact mem_iUnion.2 ⟨⟨⊥, hbot_lt⟩, ⟨Sum.inl n, trivial⟩, rfl⟩
        | inr δ =>
          exact mem_iUnion.2 ⟨⟨Order.succ δ, hlim δ hzprop⟩, ⟨Sum.inr δ, Order.lt_succ δ⟩, rfl⟩
      obtain ⟨F, hF⟩ := hKk.elim_finite_subcover
        (fun β : Iio α ↦ range (stageIncl (le_of_lt β.property))) hopen hcov
      let γ : OmegaOne := if hne : F.Nonempty then (F.max' hne).val else ⊥
      have hγα : γ < α := by
        dsimp only [γ]
        split_ifs with hne
        · exact (F.max' hne).property
        · exact hbot_lt
      have hKsub : K ⊆ range (stageIncl hγα.le) := fun z hz ↦ by
        rcases mem_iUnion₂.1 (hF hz) with ⟨β, hβF, y, rfl⟩
        have hβγ : β.val ≤ γ := by
          dsimp only [γ]
          rw [dite_eq_left_of_eq_true (eq_true ⟨β, hβF⟩)]
          exact Finset.le_max' F β hβF
        exact ⟨stageIncl hβγ y, Subtype.ext rfl⟩
      let : TopologicalSpace (YStage γ) := stageTop γ (Vprev hCH γ)
      have hoe := hbase.isOpenEmbedding_stageIncl hγα.le
      have hpre_k : @IsCompact (YStage γ) (stageTop γ (Vprev hCH γ)) (stageIncl hγα.le ⁻¹' K) := by
        rw [hoe.isInducing.isCompact_iff, image_preimage_eq_iff.2 hKsub]
        exact hKk
      exact (ih γ hγα).1.2.2.2 _ hpre_k
  -- `(I6)` at `α`
  refine ⟨⟨hbase, ht2, hcomp, hI5⟩, fun β hβ hAinf hAclosed m ↦ ?_⟩
  exact (ih (Order.succ β) (hlim β hβ)).2 β (Order.lt_succ β) hAinf hAclosed m

/-- Every stage `α : OmegaOne` satisfies `StageProp hCH α`. -/
private theorem stageProp_all (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) :
    StageProp hCH α := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    by_cases hsucc : ∃ γ : OmegaOne, α = Order.succ γ
    · rcases hsucc with ⟨γ, rfl⟩
      exact stageProp_succ hCH (ih γ (Order.lt_succ γ))
    · refine stageProp_limit hCH ?_ ih
      intro β hβ
      rcases lt_or_eq_of_le (Order.succ_le_of_lt hβ) with hlt | hEq
      · exact hlt
      · exact False.elim (hsucc ⟨β, hEq.symm⟩)

/-! ### Section 5: The global locally compact space `LocalSpace hCH` -/

/-- The locally compact, locally countable, zero-dimensional Hausdorff space on `ℕ ⊕ OmegaOne`
built under `CH`. -/
private def LocalSpace (_hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Type := Y

namespace LocalSpace

/-- Embed `n : ℕ` as an isolated point of `LocalSpace hCH`. -/
private def nat {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} (n : ℕ) : LocalSpace hCH :=
  Sum.inl n

/-- Embed `α : OmegaOne` into the closed `TodorcevicStrongSSpace` copy inside `LocalSpace hCH`. -/
private def ord {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} (α : OmegaOne) : LocalSpace hCH :=
  Sum.inr α

/-- Basic neighbourhood `V hCH α m` viewed as a subset of `LocalSpace hCH`. -/
private def basicSet (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) (m : ℕ) :
    Set (LocalSpace hCH) :=
  V hCH α m

/-- Global basis of `LocalSpace hCH`. -/
private def globalBasis (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Set (Set (LocalSpace hCH)) :=
  (range fun n : ℕ ↦ ({nat (hCH := hCH) n} : Set (LocalSpace hCH))) ∪
    {S : Set (LocalSpace hCH) | ∃ (α : OmegaOne) (m : ℕ), S = basicSet hCH α m}

/-- Topological space instance on `LocalSpace hCH`. -/
private instance instTopologicalSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    TopologicalSpace (LocalSpace hCH) :=
  TopologicalSpace.generateFrom (globalBasis hCH)

private theorem nat_injective (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Injective (nat (hCH := hCH)) :=
  Sum.inl_injective

private theorem ord_injective (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Injective (ord (hCH := hCH)) :=
  Sum.inr_injective

private theorem nat_ne_ord {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
    (n : ℕ) (α : OmegaOne) : nat (hCH := hCH) n ≠ ord (hCH := hCH) α :=
  Sum.inl_ne_inr

private theorem ord_ne_nat {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
    (α : OmegaOne) (n : ℕ) : ord (hCH := hCH) α ≠ nat (hCH := hCH) n :=
  Sum.inr_ne_inl

private theorem self_mem_basicSet (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (m : ℕ) : ord (hCH := hCH) α ∈ basicSet hCH α m :=
  ((stageProp_all hCH (Order.succ α)).1.1.1 α (Order.lt_succ α) m).1

private theorem subset_le_basicSet (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (m : ℕ) (γ : OmegaOne) (h : ord (hCH := hCH) γ ∈ basicSet hCH α m) : γ ≤ α :=
  ((stageProp_all hCH (Order.succ α)).1.1.1 α (Order.lt_succ α) m).2 γ h

private theorem antitone_basicSet (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) : Antitone (basicSet hCH α) :=
  (stageProp_all hCH (Order.succ α)).1.1.2.1 α (Order.lt_succ α)

private theorem trace_basicSet (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (m : ℕ) : (ord (hCH := hCH)) ⁻¹' basicSet hCH α m = W α m :=
  (stageProp_all hCH (Order.succ α)).1.1.2.2.1 α (Order.lt_succ α) m

private theorem refine_inr_basicSet (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (m : ℕ) (γ : OmegaOne) (h : ord (hCH := hCH) γ ∈ basicSet hCH α m) :
    ∃ k, basicSet hCH γ k ⊆ basicSet hCH α m := by
  obtain ⟨k, hk⟩ := (stageProp_all hCH (Order.succ α)).1.1.2.2.2 α (Order.lt_succ α) m γ h
  exact ⟨k, hk (Order.lt_succ_of_le (subset_le_basicSet hCH α m γ h))⟩

private theorem isTopologicalBasis_globalBasis (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    IsTopologicalBasis (globalBasis hCH) := by
  refine ⟨?_, ?_, rfl⟩
  · rintro B₁ hB₁ B₂ hB₂ y ⟨hy₁, hy₂⟩
    cases y with
    | inl n =>
      exact ⟨{nat n}, Or.inl ⟨n, rfl⟩, rfl, fun z hz ↦ by
        rw [mem_singleton_iff.1 hz]; exact ⟨hy₁, hy₂⟩⟩
    | inr γ =>
      have h1 : ∃ k₁, basicSet hCH γ k₁ ⊆ B₁ := by
        rcases hB₁ with ⟨n, rfl⟩ | ⟨α₁, m₁, rfl⟩
        · exact False.elim (ord_ne_nat γ n hy₁)
        · exact refine_inr_basicSet hCH α₁ m₁ γ hy₁
      have h2 : ∃ k₂, basicSet hCH γ k₂ ⊆ B₂ := by
        rcases hB₂ with ⟨n, rfl⟩ | ⟨α₂, m₂, rfl⟩
        · exact False.elim (ord_ne_nat γ n hy₂)
        · exact refine_inr_basicSet hCH α₂ m₂ γ hy₂
      rcases h1 with ⟨k₁, hk₁⟩
      rcases h2 with ⟨k₂, hk₂⟩
      refine ⟨basicSet hCH γ (max k₁ k₂), Or.inr ⟨γ, max k₁ k₂, rfl⟩,
        self_mem_basicSet hCH γ _, fun z hz ↦
          ⟨hk₁ (antitone_basicSet hCH γ (le_max_left k₁ k₂) hz),
           hk₂ (antitone_basicSet hCH γ (le_max_right k₁ k₂) hz)⟩⟩
  · rw [sUnion_eq_univ_iff]
    intro y
    cases y with
    | inl n => exact ⟨{nat n}, Or.inl ⟨n, rfl⟩, rfl⟩
    | inr α => exact ⟨basicSet hCH α 0, Or.inr ⟨α, 0, rfl⟩, self_mem_basicSet hCH α 0⟩

private theorem isOpen_singleton_nat (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (n : ℕ) :
    IsOpen ({nat (hCH := hCH) n} : Set (LocalSpace hCH)) :=
  (isTopologicalBasis_globalBasis hCH).isOpen (Or.inl ⟨n, rfl⟩)

private theorem isOpen_basicSet (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (m : ℕ) : IsOpen (basicSet hCH α m) :=
  (isTopologicalBasis_globalBasis hCH).isOpen (Or.inr ⟨α, m, rfl⟩)

private theorem hasBasis_nhds_ord (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) :
    (𝓝 (ord (hCH := hCH) α)).HasBasis (fun _ : ℕ ↦ True) (basicSet hCH α) := by
  refine ⟨fun U ↦ ?_⟩
  rw [(isTopologicalBasis_globalBasis hCH).mem_nhds_iff]
  constructor
  · rintro ⟨B, hB, hmem, hBU⟩
    rcases hB with ⟨n, rfl⟩ | ⟨β, m, rfl⟩
    · exact False.elim (ord_ne_nat α n hmem)
    · obtain ⟨k, hk⟩ := refine_inr_basicSet hCH β m α hmem
      exact ⟨k, trivial, hk.trans hBU⟩
  · rintro ⟨m, _, hmU⟩
    exact ⟨basicSet hCH α m, Or.inr ⟨α, m, rfl⟩, self_mem_basicSet hCH α m, hmU⟩

/-- Embedding of `YStage α` into `LocalSpace hCH`. -/
private def stageToLocal (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne)
    (y : YStage α) : LocalSpace hCH :=
  y.val

private theorem stageToLocal_injective (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) : Injective (stageToLocal hCH α) :=
  Subtype.val_injective

private theorem isOpenEmbedding_stageToLocal (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) :
    @IsOpenEmbedding (YStage α) (LocalSpace hCH)
      (stageTop α (Vprev hCH α)) inferInstance (stageToLocal hCH α) := by
  let tα : TopologicalSpace (YStage α) := stageTop α (Vprev hCH α)
  have hbα := (stageProp_all hCH α).1.1
  have hcont : @Continuous (YStage α) (LocalSpace hCH) tα inferInstance (stageToLocal hCH α) := by
    rw [(isTopologicalBasis_globalBasis hCH).continuous_iff]
    rintro B (⟨n, rfl⟩ | ⟨β, m, rfl⟩)
    · convert hbα.isOpen_singleton_inl n using 1
      ext y
      simp only [mem_preimage, mem_singleton_iff, stageToLocal, nat, Subtype.ext_iff]
      rfl
    · rw [isOpen_iff_forall_mem_open]
      rintro ⟨y, hy⟩ hyB
      cases y with
      | inl n =>
        refine ⟨{⟨Sum.inl n, trivial⟩}, ?_, hbα.isOpen_singleton_inl n, rfl⟩
        rintro z rfl; exact hyB
      | inr δ =>
        have hδα : δ < α := hy
        obtain ⟨k, hk⟩ := refine_inr_basicSet hCH β m δ hyB
        refine ⟨Subtype.val ⁻¹' V hCH δ k, fun z hz ↦ hk hz,
          hbα.isOpen_prev δ hδα k, self_mem_basicSet hCH δ k⟩
  have hopen : @IsOpenMap (YStage α) (LocalSpace hCH) tα inferInstance (stageToLocal hCH α) := by
    refine hbα.isTopologicalBasis.isOpenMap_iff.2 ?_
    rintro B (⟨n, rfl⟩ | ⟨β, hβα, m, rfl⟩)
    · convert isOpen_singleton_nat hCH n using 1
      ext z
      simp only [mem_image, mem_singleton_iff, stageToLocal, nat]
      constructor
      · rintro ⟨_, rfl, rfl⟩; rfl
      · rintro rfl; exact ⟨⟨Sum.inl n, trivial⟩, rfl, rfl⟩
    · convert isOpen_basicSet hCH β m using 1
      ext z
      simp only [mem_image, mem_preimage, stageToLocal, basicSet]
      constructor
      · rintro ⟨y, hy, rfl⟩; exact hy
      · intro hz
        exact ⟨⟨z, hbα.prev_subset_YStage hβα m hz⟩, hz, rfl⟩
  exact IsOpenEmbedding.of_continuous_injective_isOpenMap hcont
    (stageToLocal_injective hCH α) hopen

private theorem isCompact_basicSet (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (m : ℕ) : IsCompact (basicSet hCH α m) := by
  let : TopologicalSpace (YStage (Order.succ α)) :=
    stageTop (Order.succ α) (Vprev hCH (Order.succ α))
  have hoe := isOpenEmbedding_stageToLocal hCH (Order.succ α)
  have hEq : basicSet hCH α m =
      stageToLocal hCH (Order.succ α) ''
        (Subtype.val ⁻¹' V hCH α m : Set (YStage (Order.succ α))) := by
    ext z
    simp only [mem_image, mem_preimage, stageToLocal, basicSet]
    constructor
    · intro hz
      exact ⟨⟨z, (stageProp_all hCH (Order.succ α)).1.1.prev_subset_YStage (Order.lt_succ α) m hz⟩,
        hz, rfl⟩
    · rintro ⟨y, hy, rfl⟩; exact hy
  rw [hEq]
  exact ((stageProp_all hCH (Order.succ α)).1.2.2.1 α (Order.lt_succ α) m).image hoe.continuous

/-- `LocalSpace hCH` is Hausdorff. -/
private instance instT2Space (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    T2Space (LocalSpace hCH) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  let coord : LocalSpace hCH → OmegaOne := fun z ↦
    match z with | Sum.inl _ => ⊥ | Sum.inr β => Order.succ β
  let α := max (coord x) (coord y)
  have hmem : ∀ z : LocalSpace hCH, coord z ≤ α → (z : Y) ∈ YStage α := fun z hz ↦ by
    cases z with
    | inl _ => trivial
    | inr β => exact lt_of_lt_of_le (Order.lt_succ β) hz
  let x' : YStage α := ⟨x, hmem x (le_max_left _ _)⟩
  let y' : YStage α := ⟨y, hmem y (le_max_right _ _)⟩
  have hne' : x' ≠ y' := fun h ↦ hxy (congrArg (Subtype.val : YStage α → Y) h)
  let : TopologicalSpace (YStage α) := stageTop α (Vprev hCH α)
  let : T2Space (YStage α) := (stageProp_all hCH α).1.2.1
  have hoe := isOpenEmbedding_stageToLocal hCH α
  obtain ⟨U, V', hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hne'
  exact ⟨stageToLocal hCH α '' U, stageToLocal hCH α '' V',
    hoe.isOpenMap U hUo, hoe.isOpenMap V' hVo,
    ⟨x', hxU, rfl⟩, ⟨y', hyV, rfl⟩,
    hUV.image (stageToLocal_injective hCH α).injOn (subset_univ _) (subset_univ _)⟩

/-- `LocalSpace hCH` is locally compact. -/
private instance instLocallyCompactSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    LocallyCompactSpace (LocalSpace hCH) := by
  refine LocallyCompactSpace.of_hasBasis (p := fun _ : LocalSpace hCH ↦ fun _ : ℕ ↦ True)
    (s := fun y m ↦ match y with | Sum.inl n => {nat n} | Sum.inr α => basicSet hCH α m) ?_ ?_
  · intro y
    cases y with
    | inl n =>
      refine ⟨fun U ↦ ?_⟩
      constructor
      · intro hU
        exact ⟨0, trivial, singleton_subset_iff.2 (mem_of_mem_nhds hU)⟩
      · rintro ⟨_, _, hsub⟩
        exact Filter.mem_of_superset ((isOpen_singleton_nat hCH n).mem_nhds rfl) hsub
    | inr α => exact hasBasis_nhds_ord hCH α
  · intro y m _
    cases y with
    | inl n => exact isCompact_singleton
    | inr α => exact isCompact_basicSet hCH α m

/-- `LocalSpace hCH` is first countable. -/
private instance instFirstCountableTopology (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FirstCountableTopology (LocalSpace hCH) := by
  refine ⟨fun y ↦ ?_⟩
  cases y with
  | inl n =>
    have hEq : 𝓝 (nat (hCH := hCH) n) = pure (nat (hCH := hCH) n) :=
      (isOpen_singleton_iff_nhds_eq_pure (nat (hCH := hCH) n)).1 (isOpen_singleton_nat hCH n)
    change (𝓝 (nat (hCH := hCH) n)).IsCountablyGenerated
    rw [hEq]; infer_instance
  | inr α => exact (hasBasis_nhds_ord hCH α).isCountablyGenerated

/-- Closed embedding of `TodorcevicStrongSSpace` into `LocalSpace hCH`. -/
private def ordEmb (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : TodorcevicStrongSSpace) : LocalSpace hCH :=
  ord (hCH := hCH) x

private theorem ordEmb_injective (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Injective (ordEmb hCH) :=
  Sum.inr_injective

private theorem isClosedEmbedding_ordEmb (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    IsClosedEmbedding (ordEmb hCH) := by
  have hrange : range (ordEmb hCH) =
      (⋃ n : ℕ, ({nat (hCH := hCH) n} : Set (LocalSpace hCH)))ᶜ := by
    ext y
    cases y with
    | inl n =>
      constructor
      · rintro ⟨α, hα⟩; exact False.elim (ord_ne_nat α n hα)
      · intro hcompl; exact False.elim (hcompl (mem_iUnion.2 ⟨n, rfl⟩))
    | inr α =>
      constructor
      · rintro _ hmem
        rcases mem_iUnion.1 hmem with ⟨n, hn⟩
        exact ord_ne_nat α n hn
      · intro _; exact ⟨α, rfl⟩
  have hclosed : IsClosed (range (ordEmb hCH)) := by
    rw [hrange]
    exact (isOpen_iUnion fun n ↦ isOpen_singleton_nat hCH n).isClosed_compl
  have hind : IsInducing (ordEmb hCH) := by
    refine ⟨?_⟩
    have hbasis_ind : @IsTopologicalBasis TodorcevicStrongSSpace
        (TopologicalSpace.induced (ordEmb hCH) inferInstance)
        ((preimage (ordEmb hCH)) '' globalBasis hCH) :=
      (isTopologicalBasis_globalBasis hCH).induced (ordEmb hCH)
    have hbasis_X := TodorcevicStrongS.Space.isTopologicalBasis_basic
      TodorcevicStrongS.chosenScale TodorcevicStrongS.chosenScale
    rw [hbasis_X.eq_generateFrom,
      @IsTopologicalBasis.eq_generateFrom TodorcevicStrongSSpace
        (TopologicalSpace.induced (ordEmb hCH) inferInstance) _ hbasis_ind]
    apply le_antisymm
    · refine le_generateFrom fun S hS ↦ ?_
      rcases hS with ⟨B, hB, rfl⟩
      rcases hB with ⟨n, rfl⟩ | ⟨α, m, rfl⟩
      · have hemp : ordEmb hCH ⁻¹' {nat (hCH := hCH) n} = ⋃₀ (∅ : Set (Set _)) := by
          ext x
          simp only [mem_preimage, mem_singleton_iff, sUnion_empty, mem_empty_iff_false, iff_false]
          exact ord_ne_nat x n
        rw [hemp]
        exact TopologicalSpace.GenerateOpen.sUnion ∅ fun _ h ↦ h.elim
      · have hEq : ordEmb hCH ⁻¹' basicSet hCH α m =
            (W α m : Set TodorcevicStrongSSpace) :=
          trace_basicSet hCH α m
        rw [hEq]
        exact TopologicalSpace.isOpen_generateFrom_of_mem ⟨α, m, rfl⟩
    · refine le_generateFrom fun S hS ↦ ?_
      rcases hS with ⟨α, m, rfl⟩
      have hEq : (W α m : Set TodorcevicStrongSSpace) = ordEmb hCH ⁻¹' basicSet hCH α m :=
        (trace_basicSet hCH α m).symm
      change TopologicalSpace.GenerateOpen _ (W α m : Set TodorcevicStrongSSpace)
      rw [hEq]
      exact TopologicalSpace.isOpen_generateFrom_of_mem
        ⟨basicSet hCH α m, Or.inr ⟨α, m, rfl⟩, rfl⟩
  exact ⟨⟨hind, ordEmb_injective hCH⟩, hclosed⟩

/-- `LocalSpace hCH` is scattered. -/
private theorem scatteredSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ScatteredSpace (LocalSpace hCH) := by
  rw [scatteredSpace_iff_exists_isolated]
  intro S hSne
  by_cases hinl : ∃ n : ℕ, nat (hCH := hCH) n ∈ S
  · rcases hinl with ⟨n, hnS⟩
    exact ⟨nat n, hnS, {nat n}, (isOpen_singleton_nat hCH n).mem_nhds rfl, fun _ h ↦ h.1⟩
  · push Not at hinl
    let T : Set OmegaOne := (ord (hCH := hCH)) ⁻¹' S
    have hTne : T.Nonempty := by
      obtain ⟨y, hyS⟩ := hSne
      cases y with
      | inl n => exact False.elim (hinl n hyS)
      | inr α => exact ⟨α, hyS⟩
    obtain ⟨α, hαT, hαmin⟩ :=
      (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).has_min T hTne
    refine ⟨ord α, hαT, basicSet hCH α 0,
      (isOpen_basicSet hCH α 0).mem_nhds (self_mem_basicSet hCH α 0), fun y ⟨hyV, hyS⟩ ↦ ?_⟩
    cases y with
    | inl n => exact False.elim (hinl n hyS)
    | inr γ =>
      have hγα : γ ≤ α := subset_le_basicSet hCH α 0 γ hyV
      have hnotlt : ¬ γ < α := hαmin γ hyS
      exact congrArg (ord (hCH := hCH)) (le_antisymm hγα (le_of_not_gt hnotlt))

/-- Key fact 1: no compact subset of `LocalSpace hCH` covers `range nat`. -/
private theorem infinite_nat_notMem_of_isCompact (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {K : Set (LocalSpace hCH)} (hKk : IsCompact K) :
    ({n : ℕ | nat (hCH := hCH) n ∉ K}).Infinite := by
  let U : OmegaOne → Set (LocalSpace hCH) := fun α ↦ range (stageToLocal hCH α)
  have hopen : ∀ α : OmegaOne, IsOpen (U α) := fun α ↦
    @IsOpenEmbedding.isOpen_range (YStage α) (LocalSpace hCH)
      (stageTop α (Vprev hCH α)) inferInstance _ (isOpenEmbedding_stageToLocal hCH α)
  have hcov : K ⊆ ⋃ α : OmegaOne, U α := fun y _ ↦ by
    cases y with
    | inl n => exact mem_iUnion.2 ⟨⊥, ⟨Sum.inl n, trivial⟩, rfl⟩
    | inr β => exact mem_iUnion.2 ⟨Order.succ β, ⟨Sum.inr β, Order.lt_succ β⟩, rfl⟩
  obtain ⟨F, hF⟩ := hKk.elim_finite_subcover U hopen hcov
  let α : OmegaOne := if hne : F.Nonempty then F.max' hne else ⊥
  have hKsub : K ⊆ range (stageToLocal hCH α) := fun y hy ↦ by
    rcases mem_iUnion₂.1 (hF hy) with ⟨β, hβF, z, rfl⟩
    have hβα : β ≤ α := by
      dsimp only [α]
      rw [dite_eq_left_of_eq_true (eq_true ⟨β, hβF⟩)]
      exact Finset.le_max' F β hβF
    exact ⟨stageIncl hβα z, rfl⟩
  let : TopologicalSpace (YStage α) := stageTop α (Vprev hCH α)
  have hoe := isOpenEmbedding_stageToLocal hCH α
  have hpre_k : @IsCompact (YStage α) (stageTop α (Vprev hCH α))
      (stageToLocal hCH α ⁻¹' K) := by
    rw [hoe.isInducing.isCompact_iff, image_preimage_eq_iff.2 hKsub]
    exact hKk
  exact (stageProp_all hCH α).1.2.2.2 _ hpre_k

/-- Key fact 2: no infinite subset of `ℕ` has closed image under `nat` in `LocalSpace hCH`. -/
private theorem not_isClosed_nat_of_infinite (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {A : Set ℕ} (hAinf : A.Infinite) :
    ¬ IsClosed (nat (hCH := hCH) '' A) := by
  intro hclosed
  obtain ⟨α, hα⟩ := enumSets_surj hCH A
  let : TopologicalSpace (YStage α) := stageTop α (Vprev hCH α)
  have hoe := isOpenEmbedding_stageToLocal hCH α
  have hclosed_stage : @IsClosed (YStage α) (stageTop α (Vprev hCH α))
      (Subtype.val ⁻¹' (Sum.inl '' enumSets hCH α)) := by
    rw [hα]
    exact hclosed.preimage hoe.continuous
  have hhit : ∀ m, (basicSet hCH α m ∩ nat (hCH := hCH) '' A).Nonempty := by
    intro m
    have := (stageProp_all hCH (Order.succ α)).2 α (Order.lt_succ α) (hα.symm ▸ hAinf)
      hclosed_stage m
    rwa [hα] at this
  have hinr_cl : ord (hCH := hCH) α ∈ closure (nat (hCH := hCH) '' A) := by
    rw [mem_closure_iff_nhds_basis (hasBasis_nhds_ord hCH α)]
    intro m _
    obtain ⟨z, hz1, hz2⟩ := hhit m
    exact ⟨z, hz2, hz1⟩
  rw [hclosed.closure_eq] at hinr_cl
  rcases hinr_cl with ⟨n, _, hEq⟩
  exact nat_ne_ord n α hEq

/-- Key fact 3: a closed subset of `LocalSpace hCH` whose trace on `TodorcevicStrongSSpace` is
compact is itself compact. -/
private theorem isCompact_of_isClosed_of_isCompact_trace
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {T : Set (LocalSpace hCH)} (hTc : IsClosed T)
    (hTk : IsCompact (ordEmb hCH ⁻¹' T)) :
    IsCompact T := by
  have hce := isClosedEmbedding_ordEmb hCH
  have hT_inr_k : IsCompact (T ∩ range (ordEmb hCH)) := by
    have hEq : T ∩ range (ordEmb hCH) = ordEmb hCH '' (ordEmb hCH ⁻¹' T) := by
      ext y
      constructor
      · rintro ⟨hyT, x, rfl⟩; exact ⟨x, hyT, rfl⟩
      · rintro ⟨x, hx, rfl⟩; exact ⟨hx, x, rfl⟩
    rw [hEq]
    exact hTk.image hce.continuous
  have hcov : T ∩ range (ordEmb hCH) ⊆ ⋃ α : OmegaOne, basicSet hCH α 0 := by
    rintro _ ⟨_, α, rfl⟩
    exact mem_iUnion.2 ⟨α, self_mem_basicSet hCH α 0⟩
  obtain ⟨F, hF⟩ := hT_inr_k.elim_finite_subcover (fun α : OmegaOne ↦ basicSet hCH α 0)
    (fun α ↦ isOpen_basicSet hCH α 0) hcov
  let U : Set (LocalSpace hCH) := ⋃ α ∈ F, basicSet hCH α 0
  have hUo : IsOpen U := isOpen_biUnion fun α _ ↦ isOpen_basicSet hCH α 0
  have hUk : IsCompact U := F.finite_toSet.isCompact_biUnion fun α _ ↦ isCompact_basicSet hCH α 0
  have hdiff_c : IsClosed (T \ U) := hTc.sdiff hUo
  let A : Set ℕ := (nat (hCH := hCH)) ⁻¹' (T \ U)
  have hdiff_eq : T \ U = nat (hCH := hCH) '' A := by
    ext y
    constructor
    · intro hy
      cases y with
      | inl n => exact ⟨n, hy, rfl⟩
      | inr α => exact False.elim (hy.2 (hF ⟨hy.1, α, rfl⟩))
    · rintro ⟨n, hn, rfl⟩; exact hn
  have hAfin : A.Finite := by
    by_contra hinf
    exact not_isClosed_nat_of_infinite hCH hinf (hdiff_eq ▸ hdiff_c)
  have hdiff_k : IsCompact (T \ U) := by
    rw [hdiff_eq]
    exact (hAfin.image (nat (hCH := hCH))).isCompact
  have hTU_k : IsCompact (T ∩ U) := hUk.inter_left hTc
  have hsplit : T = (T ∩ U) ∪ (T \ U) := (inter_union_sdiff T U).symm
  rw [hsplit]
  exact hTU_k.union hdiff_k

end LocalSpace

/-! ### Section 6: One-point compactification `ChSequentialScatteredS.Space hCH` -/

/-- Under `CH`, the one-point compactification of `LocalSpace hCH`, yielding a compact Hausdorff,
zero-dimensional, scattered, hereditarily separable, sequential, non-Fréchet–Urysohn space. -/
def Space (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Type :=
  OnePoint (LocalSpace hCH)

/-- The one-point compactification topology on `Space hCH`. -/
@[instance_reducible]
def spaceTopology (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    TopologicalSpace (Space hCH) :=
  inferInstanceAs (TopologicalSpace (OnePoint (LocalSpace hCH)))

/-- Topological space instance on `ChSequentialScatteredS.Space hCH`. -/
instance instTopologicalSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    TopologicalSpace (Space hCH) :=
  spaceTopology hCH

/-- `Space hCH` is compact. -/
theorem compactSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (Space hCH) :=
  inferInstanceAs (CompactSpace (OnePoint (LocalSpace hCH)))

/-- `Space hCH` is compact (instance). -/
instance instCompactSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    CompactSpace (Space hCH) :=
  compactSpace hCH

/-- `Space hCH` is Hausdorff. -/
theorem t2Space (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (Space hCH) :=
  inferInstanceAs (T2Space (OnePoint (LocalSpace hCH)))

/-- `Space hCH` is Hausdorff (instance). -/
instance instT2Space (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (Space hCH) :=
  t2Space hCH

/-- `Space hCH` is nonempty. -/
theorem nonempty (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (Space hCH) :=
  ⟨(∞ : OnePoint (LocalSpace hCH))⟩

/-- `Space hCH` is nontrivial. -/
theorem nontrivial (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (Space hCH) :=
  ⟨⟨(∞ : OnePoint (LocalSpace hCH)),
    ((LocalSpace.nat (hCH := hCH) 0 : LocalSpace hCH) : OnePoint (LocalSpace hCH)),
    OnePoint.infty_ne_coe _⟩⟩

/-- `Space hCH` is uncountable. -/
theorem not_countable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ Countable (Space hCH) := by
  intro hcnt
  have : Countable (OnePoint (LocalSpace hCH)) := hcnt
  have hinj : Injective (fun α : TodorcevicStrongSSpace ↦
      ((LocalSpace.ordEmb hCH α : LocalSpace hCH) : OnePoint (LocalSpace hCH))) :=
    OnePoint.coe_injective.comp (LocalSpace.ordEmb_injective hCH)
  exact TodorcevicStrongSSpace.not_countable hinj.countable

/-- `Space hCH` is infinite. -/
theorem not_finite (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬ Finite (Space hCH) :=
  fun _ ↦ not_countable hCH inferInstance

/-- `Space hCH` has cardinality at most `𝔠`. -/
theorem cardinalityAtMostContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(Space hCH) ≤ 𝔠 := by
  unfold Space LocalSpace
  change #(Option (ℕ ⊕ OmegaOne)) ≤ 𝔠
  rw [Cardinal.mk_option, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_denumerable]
  have hΩ : #OmegaOne = Cardinal.aleph 1 := TodorcevicStrongSSpace.cardinality
  rw [hΩ, hCH]
  have h1 : (ℵ₀ : Cardinal.{0}) + Cardinal.aleph 1 = Cardinal.aleph 1 :=
    Cardinal.add_eq_right (Cardinal.aleph0_le_aleph 1) Cardinal.aleph0_lt_aleph_one.le
  rw [h1]
  have h2 : Cardinal.aleph 1 + (1 : Cardinal.{0}) = Cardinal.aleph 1 :=
    Cardinal.add_eq_left (Cardinal.aleph0_le_aleph 1)
      ((Cardinal.one_lt_aleph0.le).trans (Cardinal.aleph0_le_aleph 1))
  rw [h2]

/-- `Space hCH` has weight at most `𝔠`. -/
theorem weightAtMostContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    WeightAtMostContinuum (Space hCH) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight (cardinalityAtMostContinuum hCH)

/-- `Space hCH` is hereditarily separable: every subspace decomposes into `{∞}`, a subset of
`ℕ`, and a subspace of `TodorcevicStrongSSpace`. -/
theorem hereditarilySeparableSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    HereditarilySeparableSpace (Space hCH) := by
  change HereditarilySeparableSpace (OnePoint (LocalSpace hCH))
  refine ⟨fun S ↦ ?_⟩
  classical
  have hb := hb_of_ch hCH
  let L := LocalSpace hCH
  let emb : TodorcevicStrongSSpace → OnePoint L := fun x ↦ (LocalSpace.ordEmb hCH x : OnePoint L)
  have hemb : IsEmbedding emb :=
    OnePoint.isOpenEmbedding_coe.isEmbedding.comp
      (LocalSpace.isClosedEmbedding_ordEmb hCH).isEmbedding
  let Sx : Set TodorcevicStrongSSpace := emb ⁻¹' S
  have : SeparableSpace Sx := TodorcevicStrongSSpace.separableSpace_subtype hb Sx
  obtain ⟨Dx, hDxcnt, hDxdense⟩ := exists_countable_dense Sx
  let D₁ : Set S := {p : S | p.val = (∞ : OnePoint L) ∨
    ∃ n : ℕ, p.val = ((LocalSpace.nat (hCH := hCH) n : L) : OnePoint L)}
  have hD₁cnt : D₁.Countable := by
    have hsub : D₁ ⊆ Subtype.val ⁻¹' ({(∞ : OnePoint L)} ∪
        range fun n : ℕ ↦ ((LocalSpace.nat (hCH := hCH) n : L) : OnePoint L)) := by
      rintro p (h | ⟨n, h⟩)
      · exact Or.inl h
      · exact Or.inr ⟨n, h.symm⟩
    exact (((countable_singleton _).union (countable_range _)).preimage
      Subtype.val_injective).mono hsub
  let g : Sx → S := fun x ↦ ⟨emb x.val, x.property⟩
  have hg_cont : Continuous g :=
    Continuous.subtype_mk (hemb.continuous.comp continuous_subtypeVal) _
  let D₂ : Set S := g '' Dx
  have hD₂cnt : D₂.Countable := hDxcnt.image g
  refine ⟨⟨D₁ ∪ D₂, hD₁cnt.union hD₂cnt, fun p ↦ ?_⟩⟩
  cases h : p.val with
  | infty =>
    exact subset_closure (Or.inl (Or.inl h))
  | coe y =>
    cases y with
    | inl n =>
      exact subset_closure (Or.inl (Or.inr ⟨n, h⟩))
    | inr α =>
      have hα : α ∈ Sx := by
        change emb α ∈ S
        simpa [emb, LocalSpace.ordEmb, LocalSpace.ord, h] using p.property
      have hcl : (⟨α, hα⟩ : Sx) ∈ closure Dx := hDxdense _
      have himg : g ⟨α, hα⟩ ∈ closure D₂ :=
        image_closure_subset_closure_image hg_cont (mem_image_of_mem g hcl)
      have hgp : g ⟨α, hα⟩ = p :=
        Subtype.ext (by simpa [g, emb, LocalSpace.ordEmb, LocalSpace.ord] using h.symm)
      rw [hgp] at himg
      exact closure_mono subset_union_right himg

/-- `Space hCH` is separable. -/
theorem separableSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    SeparableSpace (Space hCH) :=
  have := hereditarilySeparableSpace hCH
  CompactHausdorff.hereditarilySeparable_separable

/-- `Space hCH` satisfies the countable chain condition. -/
theorem ccc (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∀ S : Set (Set (Space hCH)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := separableSpace hCH
  countableChainCondition_of_separableSpace

/-- `Space hCH` is scattered. -/
theorem scatteredSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ScatteredSpace (Space hCH) := by
  change ScatteredSpace (OnePoint (LocalSpace hCH))
  rw [scatteredSpace_iff_exists_isolated]
  intro S hSne
  let L := LocalSpace hCH
  by_cases hsub : (S ∩ range ((↑) : L → OnePoint L)).Nonempty
  · let T : Set L := ((↑) : L → OnePoint L) ⁻¹' S
    have hTne : T.Nonempty := by rcases hsub with ⟨_, hS, x, rfl⟩; exact ⟨x, hS⟩
    obtain ⟨x₀, hx₀T, U, hU, hUsub⟩ :=
      scatteredSpace_iff_exists_isolated.1 (LocalSpace.scatteredSpace hCH) T hTne
    obtain ⟨W₀, hWU, hWo, hx₀W⟩ := mem_nhds_iff.1 hU
    have hWpre : ((↑) : L → OnePoint L) ⁻¹' (((↑) : L → OnePoint L) '' W₀) = W₀ :=
      preimage_image_eq W₀ OnePoint.coe_injective
    refine ⟨(x₀ : OnePoint L), hx₀T, ((↑) : L → OnePoint L) '' W₀,
      ((OnePoint.isOpen_iff_of_notMem
          (by rintro ⟨_, _, h⟩; exact OnePoint.coe_ne_infty _ h)).2
          (by rw [hWpre]; exact hWo)).mem_nhds
          ⟨x₀, hx₀W, rfl⟩, ?_⟩
    rintro _ ⟨⟨x, hxW, rfl⟩, hxS⟩
    exact congrArg ((↑) : L → OnePoint L) (hUsub ⟨hWU hxW, hxS⟩)
  · have hSinf : S = {(∞ : OnePoint L)} := by
      ext z
      constructor
      · intro hz
        cases z with
        | infty => rfl
        | coe x => exact False.elim (hsub ⟨(x : OnePoint L), hz, x, rfl⟩)
      · rintro rfl
        obtain ⟨z, hz⟩ := hSne
        cases z with
        | infty => exact hz
        | coe x => exact False.elim (hsub ⟨(x : OnePoint L), hz, x, rfl⟩)
    subst hSinf
    exact ⟨(∞ : OnePoint L), rfl, Set.univ, univ_mem, by rw [univ_inter]⟩

/-- `Space hCH` is zero-dimensional. -/
theorem zeroDimensionalSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ZeroDimensionalSpace (Space hCH) := by
  have := scatteredSpace hCH
  have : TotallyDisconnectedSpace (Space hCH) := ScatteredSpace.totallyDisconnectedSpace
  have : TotallySeparatedSpace (Space hCH) := inferInstance
  exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

/-- `Space hCH` is sequentially compact. -/
theorem seqCompactSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    SeqCompactSpace (Space hCH) :=
  have := scatteredSpace hCH
  CompactHausdorff.compact_t2_scattered_seqCompact

/-- `Space hCH` has a nontrivial convergent sequence. -/
theorem hasNontrivialConvergentSequence (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    HasNontrivialConvergentSequence (Space hCH) :=
  have := seqCompactSpace hCH
  CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence (not_finite hCH)

/-- `Space hCH` is sequential. -/
theorem sequentialSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    SequentialSpace (Space hCH) := by
  change SequentialSpace (OnePoint (LocalSpace hCH))
  classical
  have hb := hb_of_ch hCH
  let L := LocalSpace hCH
  let X := TodorcevicStrongSSpace
  let : T2Space X := TodorcevicStrongSSpace.t2Space hb
  let : LocallyCompactSpace X := TodorcevicStrongSSpace.locallyCompactSpace hb
  have hfuX : FrechetUrysohnSpace (OnePoint X) := onePoint_todorcevicStrongS_frechetUrysohn hb
  have hce := LocalSpace.isClosedEmbedding_ordEmb hCH
  refine ⟨fun S hSseq ↦ ?_⟩
  let T : Set L := ((↑) : L → OnePoint L) ⁻¹' S
  -- First, `T` is closed in the first-countable space `L`.
  have hTc : IsClosed T := by
    rw [← closure_subset_iff_isClosed]
    intro y hy
    obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 y)
    have hpick : ∀ n : ℕ, ∃ z ∈ T, z ∈ U n := fun n ↦ by
      obtain ⟨z, hzU, hzT⟩ := mem_closure_iff_nhds.1 hy (U n) (hU.mem n)
      exact ⟨z, hzT, hzU⟩
    choose z hzT hzU using hpick
    have hztend : Tendsto z atTop (𝓝 y) :=
      hU.tendsto_right_iff.2 fun n _ ↦
        eventually_ge_atTop n |>.mono fun m hm ↦ hU.antitone hm (hzU m)
    exact hSseq hzT ((OnePoint.continuous_coe.tendsto y).comp hztend)
  -- Now prove `Sᶜ` is open in `OnePoint L`.
  rw [← isOpen_compl_iff]
  by_cases hinf : (∞ : OnePoint L) ∈ S
  · rw [OnePoint.isOpen_iff_of_notMem (not_not.2 hinf)]
    exact hTc.isOpen_compl
  · rw [OnePoint.isOpen_iff_of_mem hinf]
    have hpre_eq : (((↑) : L → OnePoint L) ⁻¹' Sᶜ)ᶜ = T := by
      ext y; simp [T]
    rw [hpre_eq]
    refine ⟨hTc, ?_⟩
    refine LocalSpace.isCompact_of_isClosed_of_isCompact_trace hCH hTc ?_
    by_contra hnotk
    let Tx : Set X := LocalSpace.ordEmb hCH ⁻¹' T
    have hTxc : IsClosed Tx := hTc.preimage hce.continuous
    let Ax : Set (OnePoint X) := ((↑) : X → OnePoint X) '' Tx
    have hinf_cl : (∞ : OnePoint X) ∈ closure Ax := by
      rw [mem_closure_iff_nhds_basis OnePoint.hasBasis_nhds_infty]
      intro K hK
      have hnot_sub : ¬ Tx ⊆ K := fun hsub ↦ hnotk (hK.2.of_isClosed_subset hTxc hsub)
      obtain ⟨x, hxTx, hxK⟩ := not_subset.1 hnot_sub
      exact ⟨(x : OnePoint X), ⟨x, hxTx, rfl⟩, Or.inl ⟨x, hxK, rfl⟩⟩
    obtain ⟨v, hvAx, hvtend⟩ := hfuX.closure_subset_seqClosure Ax hinf_cl
    have hpick_x : ∀ n : ℕ, ∃ x ∈ Tx, (x : OnePoint X) = v n := fun n ↦ hvAx n
    choose x hxTx hxv using hpick_x
    have hftend : Tendsto (fun n ↦ ((LocalSpace.ordEmb hCH (x n) : L) : OnePoint L))
        atTop (𝓝 (∞ : OnePoint L)) := by
      rw [OnePoint.hasBasis_nhds_infty.tendsto_right_iff]
      intro K hK
      let Kx : Set X := LocalSpace.ordEmb hCH ⁻¹' K
      have hKxc : IsClosed Kx := hK.1.preimage hce.continuous
      have hKxk : IsCompact Kx := hce.isProperMap.isCompact_preimage hK.2
      have hev := hvtend.eventually (OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKxc, hKxk⟩)
      filter_upwards [hev] with n hn
      rw [← hxv n] at hn
      rcases hn with ⟨z, hzKx, hzEq⟩ | hEq
      · have hzx : z = x n := OnePoint.coe_injective hzEq
        exact Or.inl ⟨LocalSpace.ordEmb hCH (x n), fun hmem ↦ hzKx (hzx.symm ▸ hmem), rfl⟩
      · exact False.elim (OnePoint.coe_ne_infty _ hEq)
    exact hinf (hSseq hxTx hftend)

/-- `Space hCH` has countable tightness. -/
theorem countablyTightSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    CountablyTightSpace (Space hCH) :=
  have := sequentialSpace hCH
  CompactHausdorff.sequential_countablyTight

/-- `Space hCH` is not Fréchet–Urysohn: `∞` lies in the closure of `range nat`, yet no sequence
in `range nat` converges to `∞`. -/
theorem not_frechetUrysohnSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ FrechetUrysohnSpace (Space hCH) := by
  change ¬ FrechetUrysohnSpace (OnePoint (LocalSpace hCH))
  intro hfu
  let L := LocalSpace hCH
  let Nset : Set (OnePoint L) :=
    range fun n : ℕ ↦ ((LocalSpace.nat (hCH := hCH) n : L) : OnePoint L)
  have hinf_cl : (∞ : OnePoint L) ∈ closure Nset := by
    rw [mem_closure_iff_nhds_basis OnePoint.hasBasis_nhds_infty]
    intro K hK
    obtain ⟨n, hnK⟩ := (LocalSpace.infinite_nat_notMem_of_isCompact hCH hK.2).nonempty
    exact ⟨((LocalSpace.nat (hCH := hCH) n : L) : OnePoint L), ⟨n, rfl⟩,
      Or.inl ⟨LocalSpace.nat n, hnK, rfl⟩⟩
  obtain ⟨u, huN, hutend⟩ := hfu.closure_subset_seqClosure Nset hinf_cl
  choose seq hseq using huN
  let A : Set ℕ := range seq
  have hAinf : A.Infinite := by
    intro hAfin
    let K : Set L := LocalSpace.nat (hCH := hCH) '' A
    have hKc : IsClosed K := (hAfin.image (LocalSpace.nat (hCH := hCH))).isClosed
    have hKk : IsCompact K := (hAfin.image (LocalSpace.nat (hCH := hCH))).isCompact
    obtain ⟨M, hM⟩ := eventually_atTop.1
      (hutend.eventually (OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKc, hKk⟩))
    have h1 := hM M le_rfl
    rw [← hseq M] at h1
    rcases h1 with ⟨y, hyK, hyEq⟩ | hEq
    · have hy : y = LocalSpace.nat (seq M) := OnePoint.coe_injective hyEq
      exact hyK (hy ▸ ⟨seq M, ⟨M, rfl⟩, rfl⟩)
    · exact OnePoint.coe_ne_infty _ hEq
  have hAclosed : IsClosed (LocalSpace.nat (hCH := hCH) '' A) := by
    rw [← closure_subset_iff_isClosed]
    intro y hycl
    obtain ⟨K, hKk, hKnhd⟩ := exists_compact_mem_nhds y
    obtain ⟨M, hM⟩ := eventually_atTop.1
      (hutend.eventually (OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKk.isClosed, hKk⟩))
    have hfin_inter : (LocalSpace.nat (hCH := hCH) '' A ∩ K).Finite := by
      refine ((finite_lt_nat M).image (fun k ↦ LocalSpace.nat (hCH := hCH) (seq k))).subset ?_
      rintro _ ⟨⟨_, ⟨k, rfl⟩, rfl⟩, hkK⟩
      refine ⟨k, ?_, rfl⟩
      by_contra hge
      have h1 := hM k (le_of_not_gt hge)
      rw [← hseq k] at h1
      rcases h1 with ⟨z, hzK, hzEq⟩ | hEq
      · exact hzK ((OnePoint.coe_injective hzEq).symm ▸ hkK)
      · exact OnePoint.coe_ne_infty _ hEq
    have hycl' : y ∈ closure (LocalSpace.nat (hCH := hCH) '' A ∩ K) := by
      rw [mem_closure_iff_nhds] at hycl ⊢
      intro U hU
      obtain ⟨z, ⟨hzU, hzK⟩, hzA⟩ := hycl (U ∩ K) (inter_mem hU hKnhd)
      exact ⟨z, hzU, hzA, hzK⟩
    rw [hfin_inter.isClosed.closure_eq] at hycl'
    exact hycl'.1
  exact LocalSpace.not_isClosed_nat_of_infinite hCH hAinf hAclosed

/-- `Space hCH` is not radial (a countably tight radial space would be Fréchet–Urysohn). -/
theorem not_radialSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ RadialSpace (Space hCH) := fun _ ↦
  have := countablyTightSpace hCH
  not_frechetUrysohnSpace hCH CompactHausdorff.radial_countablyTight_frechetUrysohn

/-- `Space hCH` is not completely normal (a compact Hausdorff completely normal sequential space
would be Fréchet–Urysohn). -/
theorem not_completelyNormalSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CompletelyNormalSpace (Space hCH) := fun _ ↦
  have := sequentialSpace hCH
  not_frechetUrysohnSpace hCH
    CompactHausdorff.compact_t2_completelyNormal_sequential_frechetUrysohn

/-- `Space hCH` is not first countable. -/
theorem not_firstCountableTopology (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ FirstCountableTopology (Space hCH) := fun _ ↦
  not_frechetUrysohnSpace hCH inferInstance

/-- `Space hCH` is not Corson compact (every Corson compact space is Fréchet–Urysohn). -/
theorem not_corsonCompactSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CorsonCompactSpace (Space hCH) := fun _ ↦
  not_frechetUrysohnSpace hCH CompactHausdorff.corsonCompact_frechetUrysohn

end TopologyByExample.ChSequentialScatteredS

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.DispersionTailOnePointNat
section _Consolidated_002

/-!
# The dispersion tail over the one-point compactification of ℕ

Applying `TopologyByExample.DispersionTail` to `OnePoint ℕ` produces a compact (hence countably
metacompact), `T₀`, non-`T₁`, non-normal, strongly connected, scattered space with a closed
dispersion point that is neither locally connected nor path connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The dispersion tail over the one-point compactification of `ℕ`. -/
abbrev DispersionTailOnePointNat : Type := DispersionTail (OnePoint ℕ)

namespace DispersionTailOnePointNat

private theorem isClopen_some (n : ℕ) :
    IsClopen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  refine ⟨isClosed_singleton, ?_⟩
  simpa only [image_singleton] using
    OnePoint.isOpenEmbedding_coe.isOpenMap ({n} : Set ℕ) (isOpen_discrete _)

private theorem totallySeparatedSpace_onePointNat : TotallySeparatedSpace (OnePoint ℕ) := by
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  cases x with
  | infty =>
    cases y with
    | infty => exact (hxy rfl).elim
    | coe n =>
      have hcl := isClopen_some n
      exact ⟨{(n : OnePoint ℕ)}ᶜ, {(n : OnePoint ℕ)}, hcl.isClosed.isOpen_compl, hcl.isOpen,
        by simp, rfl, by simp, disjoint_compl_left⟩
  | coe n =>
    have hcl := isClopen_some n
    exact ⟨{(n : OnePoint ℕ)}, {(n : OnePoint ℕ)}ᶜ, hcl.isOpen, hcl.isClosed.isOpen_compl,
      rfl, by simpa using hxy.symm, by simp, disjoint_compl_right⟩

private theorem scatteredSpace_onePointNat : ScatteredSpace (OnePoint ℕ) := by
  refine ⟨fun s hs ↦ ?_⟩
  have hno_coe (n : ℕ) : (n : OnePoint ℕ) ∉ s := by
    intro hmem
    obtain ⟨y, ⟨hyU, _⟩, hyne⟩ :=
      (accPt_iff_nhds.mp (hs _ hmem)) {(n : OnePoint ℕ)}
        ((isClopen_some n).isOpen.mem_nhds rfl)
    exact hyne hyU
  ext x
  simp only [mem_empty_iff_false, iff_false]
  intro hx
  cases x with
  | coe n => exact hno_coe n hx
  | infty =>
    obtain ⟨y, ⟨_, hys⟩, hyne⟩ :=
      (accPt_iff_nhds.mp (hs _ hx)) univ Filter.univ_mem
    cases y with
    | infty => exact hyne rfl
    | coe n => exact hno_coe n hys

/-- `DispersionTailOnePointNat` is nonempty. -/
theorem nonempty : Nonempty DispersionTailOnePointNat := inferInstance

/-- `DispersionTailOnePointNat` is nontrivial. -/
theorem nontrivial : Nontrivial DispersionTailOnePointNat := inferInstance

/-- `DispersionTailOnePointNat` is `T₀`. -/
theorem t0Space : T0Space DispersionTailOnePointNat := inferInstance

/-- `DispersionTailOnePointNat` is not `T₁`. -/
theorem not_t1Space : ¬T1Space DispersionTailOnePointNat := DispersionTail.not_t1Space

/-- `DispersionTailOnePointNat` is not normal. -/
theorem not_normalSpace : ¬NormalSpace DispersionTailOnePointNat :=
  DispersionTail.not_normalSpace

/-- `DispersionTailOnePointNat` has a closed point. -/
theorem hasClosedPoint : HasClosedPoint DispersionTailOnePointNat := inferInstance

/-- `DispersionTailOnePointNat` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace DispersionTailOnePointNat :=
  inferInstance

/-- `DispersionTailOnePointNat` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint DispersionTailOnePointNat := by
  let _ := totallySeparatedSpace_onePointNat
  infer_instance

/-- `DispersionTailOnePointNat` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DispersionTailOnePointNat := by
  let _ := totallySeparatedSpace_onePointNat
  exact DispersionTail.not_locallyConnectedSpace

/-- `DispersionTailOnePointNat` is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace DispersionTailOnePointNat := by
  let _ := totallySeparatedSpace_onePointNat
  exact DispersionTail.not_pathPreconnectedSpace

/-- `DispersionTailOnePointNat` is scattered. -/
theorem scatteredSpace : ScatteredSpace DispersionTailOnePointNat :=
  DispersionTail.scatteredSpace_iff.mpr scatteredSpace_onePointNat

/-- `DispersionTailOnePointNat` is compact. -/
theorem compactSpace : CompactSpace DispersionTailOnePointNat := inferInstance

/-- `DispersionTailOnePointNat` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace DispersionTailOnePointNat :=
  DispersionTail.countablyMetacompactSpace

end DispersionTailOnePointNat

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.OmegaOnePointMillerSet
section _Consolidated_003

/-!
# An `ω₁`-multiplied-point Baire Miller biconnected set under CH

Under the continuum hypothesis, we take the Baire-Miller planar biconnected set `M = baireMillerSet`
and replace a single non-seed point `p₀ = basePt` with an uncountable family `ω₁` of twins:
`MultiPoint X p₀ = (X \ {p₀}) ⊔ ω₁`, where `X \ {p₀}` is open with its subspace topology and basic
open neighbourhoods of a twin `α : ω₁` are `{α} ∪ (V \ {p₀})` for open neighbourhoods `V` of `p₀`
in `X`.

Under CH, the resulting space `OmegaOnePointMillerSet` is a nondegenerate, $T_1$, non-Hausdorff,
**first-countable**, separable, non-second-countable, non-Lindelöf, **non-paracompact**, **Baire**,
biconnected, dispersion-free (Lipham) space with a countable dispersion set that is neither
$\sigma$-compact, nor locally connected, nor homogeneous, nor countable dense homogeneous.
This closes both `first-countable ∧ ¬paracompact` and `¬paracompact ∧ baire` under CH.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.MultiPoint

/-- Replace a single point `p₀` of `X` by an `OmegaOne`-indexed family of twins. -/
inductive Space (X : Type) (p₀ : X) : Type
  | of (x : {x : X // x ≠ p₀})
  | twin (α : OmegaOne)

variable {X : Type} [TopologicalSpace X] {p₀ : X}

omit [TopologicalSpace X] in
theorem of_injective : Function.Injective (Space.of (X := X) (p₀ := p₀)) :=
  fun _ _ h ↦ by cases h; rfl

omit [TopologicalSpace X] in
theorem twin_injective : Function.Injective (Space.twin (X := X) (p₀ := p₀)) :=
  fun _ _ h ↦ by cases h; rfl

/-- Projection collapsing all twins `twin α` back to `p₀`. -/
def proj : Space X p₀ → X
  | .of x => x.val
  | .twin _ => p₀

/-- Topology on `Space X p₀`: `U` is open iff `of ⁻¹' U` is open in `X \ {p₀}` and every
`twin α ∈ U` has an open neighbourhood `V ∋ p₀` in `X` with `V \ {p₀} ⊆ proj '' (U ∩ range of)`. -/
instance instTopologicalSpace : TopologicalSpace (Space X p₀) where
  IsOpen U :=
    IsOpen (Space.of ⁻¹' U) ∧
      ∀ α : OmegaOne, Space.twin α ∈ U →
        ∃ V : Set X, IsOpen V ∧ p₀ ∈ V ∧
          ∀ x : {x : X // x ≠ p₀}, x.val ∈ V → Space.of x ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨h₁.1.inter h₂.1, fun α ⟨hα1, hα2⟩ ↦ ?_⟩
    obtain ⟨V₁, hV₁o, hpV₁, hV₁s⟩ := h₁.2 α hα1
    obtain ⟨V₂, hV₂o, hpV₂, hV₂s⟩ := h₂.2 α hα2
    exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hpV₁, hpV₂⟩, fun x hx ↦ ⟨hV₁s x hx.1, hV₂s x hx.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (hS U hU).1,
      fun α ⟨U, hUS, hαU⟩ ↦ ?_⟩
    obtain ⟨V, hVo, hpV, hVs⟩ := (hS U hUS).2 α hαU
    exact ⟨V, hVo, hpV, fun x hx ↦ ⟨U, hUS, hVs x hx⟩⟩

theorem continuous_of : Continuous (Space.of (X := X) (p₀ := p₀)) :=
  continuous_def.mpr fun _ hU ↦ hU.1

theorem isOpen_of_image {W : Set {x : X // x ≠ p₀}} (hW : IsOpen W) :
    IsOpen ((Space.of (X := X) (p₀ := p₀)) '' W) := by
  refine ⟨by rw [preimage_image_eq W of_injective]; exact hW,
    fun _ ⟨_, _, h⟩ ↦ by cases h⟩

theorem isOpen_twin_nbhd {α : OmegaOne} {V : Set X} (hVo : IsOpen V) (hpV : p₀ ∈ V) :
    IsOpen (insert (Space.twin α)
      (Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' V))) := by
  refine ⟨?_, fun β hβ ↦ ?_⟩
  · have hpre : Space.of ⁻¹' (insert (Space.twin α)
        (Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' V))) =
        (Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' V := by
      ext x
      simp only [mem_preimage, mem_insert_iff, reduceCtorEq, mem_image, Space.of.injEq,
        exists_eq_right, false_or]
    rw [hpre]
    exact hVo.preimage continuous_subtypeVal
  · rcases hβ with hEq | ⟨_, _, h⟩
    · exact ⟨V, hVo, hpV, fun x hx ↦ Or.inr ⟨x, hx, rfl⟩⟩
    · cases h

theorem continuous_proj : Continuous (proj (X := X) (p₀ := p₀)) := by
  rw [continuous_def]
  intro V hVo
  refine ⟨hVo.preimage continuous_subtypeVal, fun α hα ↦ ⟨V, hVo, hα, fun _ hx ↦ hx⟩⟩

theorem t1Space [T1Space X] : T1Space (Space X p₀) := by
  refine ⟨fun y ↦ isOpen_compl_iff.mp ?_⟩
  cases y with
  | twin α =>
    have hpre : Space.of ⁻¹' ({Space.twin α}ᶜ : Set (Space X p₀)) = Set.univ := by ext x; simp
    refine ⟨hpre ▸ isOpen_univ, fun β _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ h ↦ by cases h⟩⟩
  | of x₀ =>
    have hpre : Space.of ⁻¹' ({Space.of x₀}ᶜ : Set (Space X p₀)) = {x₀}ᶜ := by
      ext x; simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, Space.of.injEq]
    refine ⟨hpre ▸ isClosed_singleton.isOpen_compl, fun β _ ↦
      ⟨{x₀.val}ᶜ, isClosed_singleton.isOpen_compl, Ne.symm x₀.property,
        fun x hx hEq ↦ hx (congrArg Subtype.val (of_injective hEq))⟩⟩

theorem not_t2Space (hni : ¬IsOpen ({p₀} : Set X)) : ¬T2Space (Space X p₀) := by
  intro _
  have hne : (⊥ : OmegaOne) ≠ Order.succ ⊥ := ne_of_lt (Order.lt_succ (⊥ : OmegaOne))
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hdisj⟩ :=
    t2_separation (show (Space.twin ⊥ : Space X p₀) ≠ Space.twin (Order.succ ⊥) from
      fun h ↦ hne (twin_injective h))
  obtain ⟨W₁, hW₁o, hpW₁, hW₁s⟩ := hUo.2 ⊥ h0U
  obtain ⟨W₂, hW₂o, hpW₂, hW₂s⟩ := hVo.2 (Order.succ ⊥) h1V
  have hne' : ((W₁ ∩ W₂) \ {p₀}).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr ⟨hpW₁, hpW₂⟩)) ▸ hW₁o.inter hW₂o)
  obtain ⟨x, ⟨hx1, hx2⟩, hxne⟩ := hne'
  exact disjoint_left.mp hdisj (hW₁s ⟨x, hxne⟩ hx1) (hW₂s ⟨x, hxne⟩ hx2)

theorem firstCountableTopology [FirstCountableTopology X] :
    FirstCountableTopology (Space X p₀) := by
  refine ⟨fun y ↦ ?_⟩
  cases y with
  | of x =>
    let _ : FirstCountableTopology {x : X // x ≠ p₀} :=
      IsInducing.firstCountableTopology (f := (Subtype.val : {x : X // x ≠ p₀} → X)) ⟨rfl⟩
    obtain ⟨B, hB⟩ := Filter.exists_antitone_basis (𝓝 x)
    refine Filter.isCountablyGenerated_iff_exists_antitone_basis.mpr
      ⟨fun n ↦ Space.of '' B n, ⟨⟨fun U ↦ ?_⟩, fun i j hij ↦ image_mono (hB.antitone hij)⟩⟩
    constructor
    · intro hU
      obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.mp hU
      obtain ⟨n, hn⟩ := hB.mem_iff.mp (hWo.1.mem_nhds hxW)
      exact ⟨n, trivial, (image_mono hn).trans (by rintro _ ⟨z, hzW, rfl⟩; exact hWU hzW)⟩
    · rintro ⟨n, -, hn⟩
      obtain ⟨W, hWB, hWo, hxW⟩ := mem_nhds_iff.mp (hB.mem n)
      exact mem_nhds_iff.mpr ⟨Space.of '' W, (image_mono hWB).trans hn,
        isOpen_of_image hWo, ⟨x, hxW, rfl⟩⟩
  | twin α =>
    obtain ⟨B, hB⟩ := Filter.exists_antitone_basis (𝓝 p₀)
    let C : ℕ → Set (Space X p₀) := fun n ↦
      insert (Space.twin α) (Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' B n))
    refine Filter.isCountablyGenerated_iff_exists_antitone_basis.mpr ⟨C, ⟨⟨fun U ↦ ?_⟩, ?_⟩⟩
    · constructor
      · intro hU
        obtain ⟨W, hWU, hWo, hαW⟩ := mem_nhds_iff.mp hU
        obtain ⟨V, hVo, hpV, hVs⟩ := hWo.2 α hαW
        obtain ⟨n, hn⟩ := hB.mem_iff.mp (hVo.mem_nhds hpV)
        refine ⟨n, trivial, ?_⟩
        rintro _ (rfl | ⟨x, hxB, rfl⟩)
        · exact hWU hαW
        · exact hWU (hVs x (hn hxB))
      · rintro ⟨n, -, hn⟩
        obtain ⟨V, hVB, hVo, hpV⟩ := mem_nhds_iff.mp (hB.mem n)
        refine mem_nhds_iff.mpr ⟨insert (Space.twin α)
          (Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' V)), ?_,
          isOpen_twin_nbhd hVo hpV, Or.inl rfl⟩
        rintro _ (rfl | ⟨x, hxV, rfl⟩)
        · exact hn (Or.inl rfl)
        · exact hn (Or.inr ⟨x, hVB hxV, rfl⟩)
    · intro i j hij
      exact Set.insert_subset_insert (image_mono (preimage_mono (hB.antitone hij)))

theorem separableSpace [T1Space X] [SeparableSpace X] (hni : ¬IsOpen ({p₀} : Set X)) :
    SeparableSpace (Space X p₀) := by
  obtain ⟨D, hDc, hDd⟩ := SeparableSpace.exists_countable_dense (α := X)
  let D' : Set (Space X p₀) :=
    Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' D)
  refine ⟨⟨D', (hDc.preimage Subtype.val_injective).image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨y, hyU⟩
  cases y with
  | of x =>
    obtain ⟨V, hVo, hVU⟩ := isOpen_induced_iff.mp hUo.1
    have hxV : x.val ∈ V := (Set.ext_iff.mp hVU x).mpr hyU
    have hV'o : IsOpen (V \ {p₀}) := hVo.sdiff isClosed_singleton
    obtain ⟨d, hdD, hdV, hdne⟩ := hDd.exists_mem_open hV'o ⟨x.val, hxV, x.property⟩
    exact ⟨Space.of ⟨d, hdne⟩, (Set.ext_iff.mp hVU ⟨d, hdne⟩).mp hdV, ⟨⟨d, hdne⟩, hdD, rfl⟩⟩
  | twin α =>
    obtain ⟨V, hVo, hpV, hVs⟩ := hUo.2 α hyU
    have hV'ne : (V \ {p₀}).Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
      exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr hpV)) ▸ hVo)
    obtain ⟨d, hdD, hdV, hdne⟩ := hDd.exists_mem_open (hVo.sdiff isClosed_singleton) hV'ne
    exact ⟨Space.of ⟨d, hdne⟩, hVs ⟨d, hdne⟩ hdV, ⟨⟨d, hdne⟩, hdD, rfl⟩⟩

private theorem not_countable_omegaOne : ¬Countable OmegaOne := by
  intro hcnt
  have hlt : ℵ₀ < #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne]; exact aleph0_lt_aleph_one
  exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hcnt)

theorem not_lindelofSpace : ¬LindelofSpace (Space X p₀) := by
  intro hl
  let U : OmegaOne → Set (Space X p₀) := fun α ↦ insert (Space.twin α) (range Space.of)
  have hUo : ∀ α, IsOpen (U α) := fun α ↦ by
    simpa [U, ← image_univ] using isOpen_twin_nbhd (X := X) (p₀ := p₀) (α := α) isOpen_univ trivial
  have hcov : Set.univ ⊆ ⋃ α : OmegaOne, U α := fun y _ ↦ by
    cases y with
    | of x => exact mem_iUnion.mpr ⟨⊥, Or.inr ⟨x, rfl⟩⟩
    | twin α => exact mem_iUnion.mpr ⟨α, Or.inl rfl⟩
  obtain ⟨t, htcnt, htcov⟩ := hl.isLindelof_univ.elim_countable_subcover U hUo hcov
  have huniv : t = Set.univ := by
    ext α; simp only [mem_univ, iff_true]
    have hmem := htcov (mem_univ (Space.twin α))
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨β, hβt, hαβ⟩ := hmem
    rcases hαβ with hEq | ⟨_, h⟩
    · exact (twin_injective hEq) ▸ hβt
    · cases h
  exact not_countable_omegaOne (Set.countable_univ_iff.mp (huniv ▸ htcnt))

theorem not_paracompactSpace (hni : ¬IsOpen ({p₀} : Set X)) :
    ¬ParacompactSpace (Space X p₀) := by
  intro hp
  let U : OmegaOne → Set (Space X p₀) := fun α ↦ insert (Space.twin α) (range Space.of)
  have hUo : ∀ α, IsOpen (U α) := fun α ↦ by
    simpa [U, ← image_univ] using isOpen_twin_nbhd (X := X) (p₀ := p₀) (α := α) isOpen_univ trivial
  have hcov : ⋃ α : OmegaOne, U α = Set.univ := by
    ext y; simp only [mem_iUnion, mem_univ, iff_true]
    cases y with
    | of x => exact ⟨⊥, Or.inr ⟨x, rfl⟩⟩
    | twin α => exact ⟨α, Or.inl rfl⟩
  obtain ⟨ι, v, hvo, hvcov, hvlf, hvref⟩ := hp.locallyFinite_refinement OmegaOne U hUo hcov
  have hchoose : ∀ α : OmegaOne, ∃ i : ι, Space.twin α ∈ v i ∧ v i ⊆ U α := by
    intro α
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hvcov ▸ mem_univ (Space.twin α))
    obtain ⟨β, hβ⟩ := hvref i
    rcases hβ hi with hEq | ⟨_, h⟩
    · exact ⟨i, hi, (twin_injective hEq) ▸ hβ⟩
    · cases h
  choose g hgmem hgsub using hchoose
  have hginj : Function.Injective g := fun α β h ↦ by
    rcases hgsub β (h ▸ hgmem α) with hEq | ⟨_, h'⟩
    · exact twin_injective hEq
    · cases h'
  -- Every `v (g α)` meets every open neighborhood `W` of `twin ⊥`!
  obtain ⟨W, hWnhds, hWfin⟩ := hvlf (Space.twin ⊥)
  obtain ⟨W₀, hW₀W, hW₀o, h0W₀⟩ := mem_nhds_iff.mp hWnhds
  obtain ⟨V₀, hV₀o, hpV₀, hV₀s⟩ := hW₀o.2 ⊥ h0W₀
  have hmeet : ∀ α : OmegaOne, (v (g α) ∩ W).Nonempty := fun α ↦ by
    obtain ⟨Vα, hVαo, hpVα, hVαs⟩ := (hvo (g α)).2 α (hgmem α)
    have hne' : ((Vα ∩ V₀) \ {p₀}).Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
      exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr ⟨hpVα, hpV₀⟩)) ▸ hVαo.inter hV₀o)
    obtain ⟨x, ⟨hxα, hx0⟩, hxne⟩ := hne'
    exact ⟨Space.of ⟨x, hxne⟩, hVαs ⟨x, hxne⟩ hxα, hW₀W (hV₀s ⟨x, hxne⟩ hx0)⟩
  have hfin : (Set.univ : Set OmegaOne).Finite := by
    have hsub : range g ⊆ {i : ι | (v i ∩ W).Nonempty} := by rintro _ ⟨α, rfl⟩; exact hmeet α
    rw [← preimage_range g]
    exact (hWfin.subset hsub).preimage hginj.injOn
  exact not_countable_omegaOne (Set.countable_univ_iff.mp hfin.countable)

theorem baireSpace [T1Space X] [BaireSpace X] (hni : ¬IsOpen ({p₀} : Set X)) :
    BaireSpace (Space X p₀) := by
  let S : Set (Space X p₀) := range Space.of
  have hS_open : IsOpen S := by
    dsimp [S]; rw [← image_univ]; exact isOpen_of_image isOpen_univ
  have hS_dense : Dense S := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨y, hyU⟩
    cases y with
    | of x => exact ⟨Space.of x, hyU, ⟨x, rfl⟩⟩
    | twin α =>
      obtain ⟨V, hVo, hpV, hVs⟩ := hUo.2 α hyU
      have hne' : (V \ {p₀}).Nonempty := by
        by_contra hemp
        rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
        exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr hpV)) ▸ hVo)
      obtain ⟨x, hxV, hxne⟩ := hne'
      exact ⟨Space.of ⟨x, hxne⟩, hVs ⟨x, hxne⟩ hxV, ⟨⟨x, hxne⟩, rfl⟩⟩
  have hX'_open : IsOpen ({p₀}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  have hX'_baire : BaireSpace {x : X // x ≠ p₀} := hX'_open.baireSpace
  let e : {x : X // x ≠ p₀} ≃ₜ S :=
    { toFun := fun x ↦ ⟨Space.of x, ⟨x, rfl⟩⟩
      invFun := fun y ↦ y.property.choose
      left_inv := fun x ↦
        of_injective (show Space.of _ = Space.of x from (⟨x, rfl⟩ : Space.of x ∈ S).choose_spec)
      right_inv := fun y ↦ Subtype.ext y.property.choose_spec
      continuous_toFun := continuous_of.subtype_mk _
      continuous_invFun := by
        rw [continuous_def]
        intro W hWo
        have heq : (fun y : S ↦ y.property.choose) ⁻¹' W =
            (Subtype.val : S → Space X p₀) ⁻¹' (Space.of '' W) := by
          ext ⟨y, hy⟩
          simp only [mem_preimage, mem_image]
          constructor
          · intro h; exact ⟨hy.choose, h, hy.choose_spec⟩
          · rintro ⟨x, hxW, hxy⟩; rwa [of_injective (hy.choose_spec.trans hxy.symm)]
        rw [heq]
        exact (isOpen_of_image hWo).preimage continuous_subtypeVal }
  have hS_baire : BaireSpace S := BaireMiller.DoubledPoint.baireSpace_of_homeomorph e
  refine ⟨fun U hUo hUd ↦ ?_⟩
  have h1 : ∀ n, IsOpen ((Subtype.val : S → Space X p₀) ⁻¹' U n) :=
    fun n ↦ (hUo n).preimage continuous_subtypeVal
  have h2 : ∀ n, Dense ((Subtype.val : S → Space X p₀) ⁻¹' U n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro V hVo ⟨s, hsV⟩
    obtain ⟨W, hWo, hWV⟩ := isOpen_induced_iff.mp hVo
    obtain ⟨z, hzWS, hzU⟩ :=
      dense_iff_inter_open.mp (hUd n) (W ∩ S) (hWo.inter hS_open)
        ⟨s.val, (Set.ext_iff.mp hWV s).mpr hsV, s.property⟩
    exact ⟨⟨z, hzWS.2⟩, (Set.ext_iff.mp hWV ⟨z, hzWS.2⟩).mp hzWS.1, hzU⟩
  have hdi : Dense (⋂ n, (Subtype.val : S → Space X p₀) ⁻¹' U n) :=
    hS_baire.baire_property _ h1 h2
  rw [dense_iff_inter_open]
  intro V hVo hVne
  obtain ⟨z, hzV, hzS⟩ := dense_iff_inter_open.mp hS_dense V hVo hVne
  obtain ⟨s, hsV, hsI⟩ := dense_iff_inter_open.mp hdi
    ((Subtype.val : S → Space X p₀) ⁻¹' V) (hVo.preimage continuous_subtypeVal) ⟨⟨z, hzS⟩, hzV⟩
  exact ⟨s.val, hsV, mem_iInter.mpr fun n ↦ mem_iInter.mp hsI n⟩

theorem not_homogeneousSpace [T2Space X] (hni : ¬IsOpen ({p₀} : Set X))
    (hx₀ : ∃ x : X, x ≠ p₀) : ¬HomogeneousSpace (Space X p₀) := by
  intro hhom
  obtain ⟨x, hxne⟩ := hx₀
  obtain ⟨h, hh⟩ := hhom.out (Space.of ⟨x, hxne⟩) (Space.twin ⊥)
  have hne : (⊥ : OmegaOne) ≠ Order.succ ⊥ := ne_of_lt (Order.lt_succ (⊥ : OmegaOne))
  have hsep : ∀ y : Space X p₀, Space.of ⟨x, hxne⟩ ≠ y →
      ∃ U V : Set (Space X p₀), IsOpen U ∧ IsOpen V ∧
        Space.of ⟨x, hxne⟩ ∈ U ∧ y ∈ V ∧ Disjoint U V := by
    intro y hyne
    cases y with
    | of z =>
      have hxz : x ≠ z.val := fun heq ↦ hyne (congrArg Space.of (Subtype.ext heq))
      obtain ⟨A, B, hAo, hBo, hxA, hzB, hAB⟩ := t2_separation hxz
      exact ⟨Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' A),
        Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' B),
        isOpen_of_image (hAo.preimage continuous_subtypeVal),
        isOpen_of_image (hBo.preimage continuous_subtypeVal),
        ⟨⟨x, hxne⟩, hxA, rfl⟩, ⟨z, hzB, rfl⟩,
        by
          rw [disjoint_left]
          rintro _ ⟨u, huA, rfl⟩ ⟨v, hvB, huv⟩
          exact disjoint_left.mp hAB huA (congrArg Subtype.val (of_injective huv) ▸ hvB)⟩
    | twin α =>
      obtain ⟨A, B, hAo, hBo, hxA, hpB, hAB⟩ := t2_separation hxne
      exact ⟨Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' A),
        insert (Space.twin α) (Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' B)),
        isOpen_of_image (hAo.preimage continuous_subtypeVal),
        isOpen_twin_nbhd hBo hpB,
        ⟨⟨x, hxne⟩, hxA, rfl⟩, Or.inl rfl,
        by
          rw [disjoint_left]
          rintro _ ⟨u, huA, rfl⟩ (hEq | ⟨v, hvB, huv⟩)
          · cases hEq
          · exact disjoint_left.mp hAB huA (congrArg Subtype.val (of_injective huv) ▸ hvB)⟩
  have h1ne : Space.of ⟨x, hxne⟩ ≠ h.symm (Space.twin (Order.succ ⊥)) := fun heq ↦ by
    have : Space.twin ⊥ = (Space.twin (Order.succ ⊥) : Space X p₀) := by
      rw [← hh, heq, h.apply_symm_apply]
    exact hne (twin_injective this)
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := hsep _ h1ne
  obtain ⟨W₁, hW₁o, hpW₁, hW₁s⟩ := (h.isOpenMap _ hUo).2 ⊥ ⟨_, hxU, hh⟩
  obtain ⟨W₂, hW₂o, hpW₂, hW₂s⟩ :=
    (h.isOpenMap _ hVo).2 (Order.succ ⊥) ⟨_, hyV, h.apply_symm_apply _⟩
  have hne' : ((W₁ ∩ W₂) \ {p₀}).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr ⟨hpW₁, hpW₂⟩)) ▸ hW₁o.inter hW₂o)
  obtain ⟨z, ⟨hz1, hz2⟩, hzne⟩ := hne'
  obtain ⟨u, huU, huz⟩ := hW₁s ⟨z, hzne⟩ hz1
  obtain ⟨v, hvV, hvz⟩ := hW₂s ⟨z, hzne⟩ hz2
  exact disjoint_left.mp hdisj huU (h.injective (huz.trans hvz.symm) ▸ hvV)

theorem not_countableDenseHomogeneousSpace [T2Space X] [SeparableSpace X]
    (hni : ¬IsOpen ({p₀} : Set X)) : ¬CountableDenseHomogeneousSpace (Space X p₀) := by
  intro hcdh
  obtain ⟨D, hDc, hDd⟩ := SeparableSpace.exists_countable_dense (α := X)
  let D₁ : Set (Space X p₀) := Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' D)
  have hD₁c : D₁.Countable := (hDc.preimage Subtype.val_injective).image _
  have hD₁d : Dense D₁ := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨y, hyU⟩
    cases y with
    | of x =>
      obtain ⟨V, hVo, hVU⟩ := isOpen_induced_iff.mp hUo.1
      have hxV : x.val ∈ V := (Set.ext_iff.mp hVU x).mpr hyU
      obtain ⟨d, hdD, hdV, hdne⟩ :=
        hDd.exists_mem_open (hVo.sdiff isClosed_singleton) ⟨x.val, hxV, x.property⟩
      exact ⟨Space.of ⟨d, hdne⟩, (Set.ext_iff.mp hVU ⟨d, hdne⟩).mp hdV, ⟨⟨d, hdne⟩, hdD, rfl⟩⟩
    | twin α =>
      obtain ⟨V, hVo, hpV, hVs⟩ := hUo.2 α hyU
      have hV'ne : (V \ {p₀}).Nonempty := by
        by_contra hemp
        rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
        exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr hpV)) ▸ hVo)
      obtain ⟨d, hdD, hdV, hdne⟩ := hDd.exists_mem_open (hVo.sdiff isClosed_singleton) hV'ne
      exact ⟨Space.of ⟨d, hdne⟩, hVs ⟨d, hdne⟩ hdV, ⟨⟨d, hdne⟩, hdD, rfl⟩⟩
  let D₂ : Set (Space X p₀) := insert (Space.twin ⊥) D₁
  obtain ⟨h, hh⟩ := hcdh.out D₁ D₂ hD₁c hD₁d (hD₁c.insert _) (hD₁d.mono (subset_insert _ _))
  -- `h.symm (twin ⊥) ∈ D₁`, so it has the form `Space.of x`, contradicting `not_homogeneousSpace`!
  have hmem : h.symm (Space.twin ⊥) ∈ D₁ := by
    have : Space.twin ⊥ ∈ h '' D₁ := hh ▸ mem_insert _ _
    obtain ⟨z, hzD₁, hzeq⟩ := this
    rwa [← hzeq, h.symm_apply_apply]
  obtain ⟨x, -, hx_eq⟩ := hmem
  -- `h (Space.of x) = twin ⊥` is impossible by the same T₂ separation argument.
  have hhh : h (Space.of x) = Space.twin ⊥ := by rw [hx_eq, h.apply_symm_apply]
  have hne : (⊥ : OmegaOne) ≠ Order.succ ⊥ := ne_of_lt (Order.lt_succ (⊥ : OmegaOne))
  have h1ne : Space.of x ≠ h.symm (Space.twin (Order.succ ⊥)) := fun heq ↦ by
    have : Space.twin ⊥ = (Space.twin (Order.succ ⊥) : Space X p₀) := by
      rw [← hhh, heq, h.apply_symm_apply]
    exact hne (twin_injective this)
  have hsep : ∀ y : Space X p₀, Space.of x ≠ y →
      ∃ U V : Set (Space X p₀), IsOpen U ∧ IsOpen V ∧
        Space.of x ∈ U ∧ y ∈ V ∧ Disjoint U V := by
    intro y hyne
    cases y with
    | of z =>
      have hxz : x.val ≠ z.val := fun heq ↦ hyne (congrArg Space.of (Subtype.ext heq))
      obtain ⟨A, B, hAo, hBo, hxA, hzB, hAB⟩ := t2_separation hxz
      exact ⟨Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' A),
        Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' B),
        isOpen_of_image (hAo.preimage continuous_subtypeVal),
        isOpen_of_image (hBo.preimage continuous_subtypeVal),
        ⟨x, hxA, rfl⟩, ⟨z, hzB, rfl⟩,
        by
          rw [disjoint_left]
          rintro _ ⟨u, huA, rfl⟩ ⟨v, hvB, huv⟩
          exact disjoint_left.mp hAB huA (congrArg Subtype.val (of_injective huv) ▸ hvB)⟩
    | twin α =>
      obtain ⟨A, B, hAo, hBo, hxA, hpB, hAB⟩ := t2_separation x.property
      exact ⟨Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' A),
        insert (Space.twin α) (Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' B)),
        isOpen_of_image (hAo.preimage continuous_subtypeVal),
        isOpen_twin_nbhd hBo hpB,
        ⟨x, hxA, rfl⟩, Or.inl rfl,
        by
          rw [disjoint_left]
          rintro _ ⟨u, huA, rfl⟩ (hEq | ⟨v, hvB, huv⟩)
          · cases hEq
          · exact disjoint_left.mp hAB huA (congrArg Subtype.val (of_injective huv) ▸ hvB)⟩
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := hsep _ h1ne
  obtain ⟨W₁, hW₁o, hpW₁, hW₁s⟩ := (h.isOpenMap _ hUo).2 ⊥ ⟨_, hxU, hhh⟩
  obtain ⟨W₂, hW₂o, hpW₂, hW₂s⟩ :=
    (h.isOpenMap _ hVo).2 (Order.succ ⊥) ⟨_, hyV, h.apply_symm_apply _⟩
  have hne' : ((W₁ ∩ W₂) \ {p₀}).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr ⟨hpW₁, hpW₂⟩)) ▸ hW₁o.inter hW₂o)
  obtain ⟨z, ⟨hz1, hz2⟩, hzne⟩ := hne'
  obtain ⟨u, huU, huz⟩ := hW₁s ⟨z, hzne⟩ hz1
  obtain ⟨v, hvV, hvz⟩ := hW₂s ⟨z, hzne⟩ hz2
  exact disjoint_left.mp hdisj huU (h.injective (huz.trans hvz.symm) ▸ hvV)

end TopologyByExample.MultiPoint

namespace TopologyByExample

open MillerPlane MillerCH BaireMiller MultiPoint

/-- Under CH, the `ω₁`-multiplied-point Baire Miller biconnected set (defaulting to `PUnit` when
CH fails). -/
def OmegaOnePointMillerSet : Type := by
  classical
  exact if h : continuum.{0} = aleph 1 then
    MultiPoint.Space (baireMillerSet h) (basePt h) else PUnit

namespace OmegaOnePointMillerSet

theorem eq_ch (hCH : continuum.{0} = aleph 1) :
    OmegaOnePointMillerSet = MultiPoint.Space (baireMillerSet hCH) (basePt hCH) := by
  unfold OmegaOnePointMillerSet
  exact dite_eq_left hCH

theorem eq_not_ch (hCH : ¬continuum.{0} = aleph 1) :
    OmegaOnePointMillerSet = PUnit := by
  unfold OmegaOnePointMillerSet
  exact dite_eq_right hCH

open Classical in
instance instTopologicalSpace : TopologicalSpace OmegaOnePointMillerSet :=
  if h : continuum.{0} = aleph 1 then
    TopologicalSpace.induced (Equiv.cast (eq_ch h)) inferInstance
  else
    TopologicalSpace.induced (Equiv.cast (eq_not_ch h)) inferInstance

/-- Under CH, `OmegaOnePointMillerSet` is homeomorphic to
`MultiPoint.Space (baireMillerSet hCH) (basePt hCH)`. -/
def homeomorphCH (hCH : continuum.{0} = aleph 1) :
    OmegaOnePointMillerSet ≃ₜ MultiPoint.Space (baireMillerSet hCH) (basePt hCH) :=
  { toEquiv := Equiv.cast (eq_ch hCH)
    continuous_toFun := by
      rw [instTopologicalSpace, dite_eq_left hCH]
      exact continuous_induced_dom
    continuous_invFun := by
      rw [instTopologicalSpace, dite_eq_left hCH, continuous_induced_rng]
      change Continuous (fun x : MultiPoint.Space (baireMillerSet hCH) (basePt hCH) ↦
        (Equiv.cast (eq_ch hCH)) ((Equiv.cast (eq_ch hCH)).symm x))
      simp only [Equiv.apply_symm_apply]
      exact continuous_id }

private theorem not_isOpen_singleton_basePt (hCH : continuum.{0} = aleph 1) :
    ¬IsOpen ({basePt hCH} : Set (baireMillerSet hCH)) := by
  intro ho
  have hcl : IsClosed ({basePt hCH} : Set (baireMillerSet hCH)) := isClosed_singleton
  have : PreconnectedSpace (baireMillerSet hCH) :=
    (widelyConnectedSpace_baireMillerSet hCH).toPreconnectedSpace
  have huniv : ({basePt hCH} : Set (baireMillerSet hCH)) = Set.univ :=
    (isClopen_iff.mp ⟨hcl, ho⟩).resolve_left (singleton_nonempty _).ne_empty
  obtain ⟨x, y, hxy⟩ := (nontrivial_baireMillerSet hCH).exists_pair_ne
  have hx : x ∈ ({basePt hCH} : Set (baireMillerSet hCH)) := huniv ▸ trivial
  have hy : y ∈ ({basePt hCH} : Set (baireMillerSet hCH)) := huniv ▸ trivial
  exact hxy (hx.trans hy.symm)

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial OmegaOnePointMillerSet :=
  (homeomorphCH hCH).toEquiv.nontrivial_congr.mpr
    ⟨⟨.twin ⊥, .twin (Order.succ ⊥),
      fun h ↦ (ne_of_lt (Order.lt_succ (⊥ : OmegaOne))) (twin_injective h)⟩⟩

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty OmegaOnePointMillerSet := by
  have := nontrivial hCH; infer_instance

theorem t1Space (hCH : continuum.{0} = aleph 1) : T1Space OmegaOnePointMillerSet :=
  let : T1Space (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) := MultiPoint.t1Space
  (homeomorphCH hCH).isEmbedding.t1Space

theorem not_t2Space (hCH : continuum.{0} = aleph 1) : ¬T2Space OmegaOnePointMillerSet := fun _ ↦
  MultiPoint.not_t2Space (not_isOpen_singleton_basePt hCH)
    (homeomorphCH hCH).symm.isEmbedding.t2Space

theorem firstCountableTopology (hCH : continuum.{0} = aleph 1) :
    FirstCountableTopology OmegaOnePointMillerSet :=
  let : FirstCountableTopology (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) :=
    MultiPoint.firstCountableTopology
  (homeomorphCH hCH).isInducing.firstCountableTopology

theorem separableSpace (hCH : continuum.{0} = aleph 1) :
    SeparableSpace OmegaOnePointMillerSet :=
  let : SeparableSpace (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) :=
    MultiPoint.separableSpace (not_isOpen_singleton_basePt hCH)
  (homeomorphCH hCH).symm.surjective.denseRange.separableSpace (homeomorphCH hCH).symm.continuous

theorem not_lindelofSpace (hCH : continuum.{0} = aleph 1) :
    ¬LindelofSpace OmegaOnePointMillerSet := fun hl ↦
  MultiPoint.not_lindelofSpace (X := baireMillerSet hCH) (p₀ := basePt hCH)
    ⟨by simpa using hl.isLindelof_univ.image (homeomorphCH hCH).continuous⟩

theorem not_paracompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬ParacompactSpace OmegaOnePointMillerSet := fun hp ↦ by
  refine MultiPoint.not_paracompactSpace (not_isOpen_singleton_basePt hCH) ⟨fun ι U hUo hcov ↦ ?_⟩
  let e := homeomorphCH hCH
  obtain ⟨κ, v, hvo, hvcov, hvlf, hvref⟩ := hp.locallyFinite_refinement ι
    (fun i ↦ e ⁻¹' U i) (fun i ↦ (hUo i).preimage e.continuous)
    (by rw [← preimage_iUnion, hcov, preimage_univ])
  refine ⟨κ, fun k ↦ e '' v k, fun k ↦ e.isOpenMap _ (hvo k), ?_, ?_, fun k ↦ ?_⟩
  · rw [← image_iUnion, hvcov, image_univ, e.surjective.range_eq]
  · intro y
    obtain ⟨W, hWnhds, hWfin⟩ := hvlf (e.symm y)
    refine ⟨e '' W, by simpa using e.isOpenMap.image_mem_nhds hWnhds, hWfin.subset ?_⟩
    rintro k ⟨z, ⟨x, hxv, rfl⟩, ⟨w, hwW, hxw⟩⟩
    exact ⟨x, hxv, e.injective hxw ▸ hwW⟩
  · obtain ⟨i, hi⟩ := hvref k
    exact ⟨i, by rintro _ ⟨x, hxv, rfl⟩; exact hi hxv⟩

theorem baireSpace (hCH : continuum.{0} = aleph 1) : BaireSpace OmegaOnePointMillerSet :=
  let : BaireSpace (baireMillerSet hCH) := baireSpace_baireMillerSet hCH
  let : BaireSpace (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) :=
    MultiPoint.baireSpace (not_isOpen_singleton_basePt hCH)
  BaireMiller.DoubledPoint.baireSpace_of_homeomorph (homeomorphCH hCH).symm

theorem not_homogeneousSpace (hCH : continuum.{0} = aleph 1) :
    ¬HomogeneousSpace OmegaOnePointMillerSet := fun hhom ↦ by
  obtain ⟨x, y, hxy⟩ := (nontrivial_baireMillerSet hCH).exists_pair_ne
  have hex : ∃ z : baireMillerSet hCH, z ≠ basePt hCH := by
    by_cases hx : x = basePt hCH
    · exact ⟨y, fun hy ↦ hxy (hx.trans hy.symm)⟩
    · exact ⟨x, hx⟩
  refine MultiPoint.not_homogeneousSpace (not_isOpen_singleton_basePt hCH) hex ⟨fun a b ↦ ?_⟩
  obtain ⟨h, hh⟩ := hhom.out ((homeomorphCH hCH).symm a) ((homeomorphCH hCH).symm b)
  exact ⟨((homeomorphCH hCH).symm.trans h).trans (homeomorphCH hCH), by simp [hh]⟩

theorem not_countableDenseHomogeneousSpace (hCH : continuum.{0} = aleph 1) :
    ¬CountableDenseHomogeneousSpace OmegaOnePointMillerSet := fun hcdh ↦ by
  refine MultiPoint.not_countableDenseHomogeneousSpace (not_isOpen_singleton_basePt hCH)
    ⟨fun D₁ D₂ hD₁c hD₁d hD₂c hD₂d ↦ ?_⟩
  let e := homeomorphCH hCH
  obtain ⟨h, hh⟩ := hcdh.out (e.symm '' D₁) (e.symm '' D₂)
    (hD₁c.image _) (e.symm.surjective.denseRange.dense_image e.symm.continuous hD₁d)
    (hD₂c.image _) (e.symm.surjective.denseRange.dense_image e.symm.continuous hD₂d)
  refine ⟨(e.symm.trans h).trans e, ?_⟩
  have hcomp : ((e.symm.trans h).trans e : _ → _) '' D₁ = e '' (h '' (e.symm '' D₁)) := by
    ext z; simp [Homeomorph.trans_apply]
  rw [hcomp, hh]
  ext y; simp

private theorem preconnected_core (hCH : continuum.{0} = aleph 1) :
    PreconnectedSpace (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) := by
  let X := baireMillerSet hCH
  let p₀ := basePt hCH
  let Y := MultiPoint.Space X p₀
  have hni : ¬IsOpen ({p₀} : Set X) := not_isOpen_singleton_basePt hCH
  have : PreconnectedSpace X := (widelyConnectedSpace_baireMillerSet hCH).toPreconnectedSpace
  have hXconn : ConnectedSpace X := ⟨(nontrivial_baireMillerSet hCH).to_nonempty⟩
  -- Connectedness of `Y`: if `U, V` partition `Y` into nonempty open sets, neither can be
  -- contained in `range twin` (every open nbhd of `twin α` meets `range of`), so `U ∩ range of`
  -- and `V ∩ range of` are nonempty open sets partitioning `range of` — and `X \ {p₀}` is
  -- connected because `p₀` is not a cut point of `X` (`baireMillerSet` has `p₀ ∉ seed`, and
  -- removing `{p₀}` leaves `X \ {p₀}` connected by `BaireMiller`!).
  -- Even simpler: if `U, V` partition `Y` into clopen sets, `U` and `V` cannot BOTH contain
  -- twins? Actually one of `U, V` contains `twin ⊥`, say `twin ⊥ ∈ U`. Let `U' = insert p₀ (proj 
  -- and `V' = proj '' (V ∩ range of)` — wait: if `V` ALSO contains some `twin β`, then `p₀` is
  -- in the closure of BOTH `U ∩ range of` and `V ∩ range of`, so `U' ∪ V' = X`, `U'` is open
  -- around `p₀`? Wait: `V` has `V₀ ∋ p₀` with `V₀ \ {p₀} ⊆ V`, contradicting `U₀ ∋ p₀` with
  -- `U₀ \ {p₀} ⊆ U` since `(U₀ ∩ V₀) \ {p₀} ≠ ∅`!!
  -- OH!! ALL TWINS MUST BELONG TO THE SAME CLOPEN PIECE!!
  have hYconn : PreconnectedSpace Y := by
    refine ⟨fun U V hUo hVo hcov ⟨a, _, haU⟩ ⟨b, _, hbV⟩ ↦ ?_⟩
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    have hdisj : Disjoint U V := by
      rw [Set.disjoint_iff_inter_eq_empty]; simpa [univ_inter] using hemp
    have hnot_both_twin : ¬((∃ α, .twin α ∈ U) ∧ (∃ β, .twin β ∈ V)) := by
      rintro ⟨⟨α, hαU⟩, ⟨β, hβV⟩⟩
      obtain ⟨W₁, hW₁o, hpW₁, hW₁s⟩ := hUo.2 α hαU
      obtain ⟨W₂, hW₂o, hpW₂, hW₂s⟩ := hVo.2 β hβV
      have hne' : ((W₁ ∩ W₂) \ {p₀}).Nonempty := by
        by_contra hE
        rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hE
        exact hni ((Subset.antisymm hE (singleton_subset_iff.mpr ⟨hpW₁, hpW₂⟩)) ▸ hW₁o.inter hW₂o)
      obtain ⟨x, ⟨hx1, hx2⟩, hxne⟩ := hne'
      exact disjoint_left.mp hdisj (hW₁s ⟨x, hxne⟩ hx1) (hW₂s ⟨x, hxne⟩ hx2)
    -- WLOG `twin ⊥ ∈ U` (if `twin ⊥ ∈ V`, swap `U` and `V`).
    have hcases : (∀ α, .twin α ∈ U) ∨ (∀ α, .twin α ∈ V) := by
      rcases hcov (mem_univ (Space.twin ⊥)) with h0U | h0V
      · left; intro α
        exact (hcov (mem_univ (Space.twin α))).resolve_right fun hαV ↦
          hnot_both_twin ⟨⟨⊥, h0U⟩, ⟨α, hαV⟩⟩
      · right; intro α
        exact (hcov (mem_univ (Space.twin α))).resolve_left fun hαU ↦
          hnot_both_twin ⟨⟨α, hαU⟩, ⟨⊥, h0V⟩⟩
    have hopen_of_all_twins : ∀ {A B : Set Y}, IsOpen A → IsOpen B → Set.univ ⊆ A ∪ B →
        Disjoint A B → (∀ α, .twin α ∈ A) → B.Nonempty → False := by
      intro A B hAo hBo hAB hdisjAB hAtwin ⟨y, hyB⟩
      have hBof : ∃ x : {x : X // x ≠ p₀}, Space.of x ∈ B := by
        cases y with
        | of x => exact ⟨x, hyB⟩
        | twin α => exact (disjoint_left.mp hdisjAB (hAtwin α) hyB).elim
      obtain ⟨xB, hxB⟩ := hBof
      let A' : Set X := insert p₀ (Subtype.val '' (Space.of ⁻¹' A))
      let B' : Set X := Subtype.val '' (Space.of ⁻¹' B)
      have hA'o : IsOpen A' := by
        rw [isOpen_iff_forall_mem_open]
        rintro z (rfl | ⟨u, huA, rfl⟩)
        · obtain ⟨W, hWo, hpW, hWs⟩ := hAo.2 ⊥ (hAtwin ⊥)
          refine ⟨W, fun w hwW ↦ ?_, hWo, hpW⟩
          by_cases hwp : w = p₀
          · exact Or.inl hwp
          · exact Or.inr ⟨⟨w, hwp⟩, hWs ⟨w, hwp⟩ hwW, rfl⟩
        · obtain ⟨W, hWo, hWA⟩ := isOpen_induced_iff.mp hAo.1
          have huW : u.val ∈ W := (Set.ext_iff.mp hWA u).mpr huA
          refine ⟨W \ {p₀}, fun w ⟨hwW, hwp⟩ ↦ Or.inr ⟨⟨w, hwp⟩,
            (Set.ext_iff.mp hWA ⟨w, hwp⟩).mp hwW, rfl⟩,
            hWo.sdiff isClosed_singleton, ⟨huW, u.property⟩⟩
      have hB'o : IsOpen B' := by
        obtain ⟨W, hWo, hWB⟩ := isOpen_induced_iff.mp hBo.1
        have heq : B' = W \ {p₀} := by
          ext w; simp only [B', mem_image, mem_preimage, Set.mem_sdiff, mem_singleton_iff]
          constructor
          · rintro ⟨u, huB, rfl⟩; exact ⟨(Set.ext_iff.mp hWB u).mpr huB, u.property⟩
          · rintro ⟨hwW, hwp⟩; exact ⟨⟨w, hwp⟩, (Set.ext_iff.mp hWB ⟨w, hwp⟩).mp hwW, rfl⟩
        rw [heq]; exact hWo.sdiff isClosed_singleton
      have hcovX : Set.univ ⊆ A' ∪ B' := fun w _ ↦ by
        by_cases hwp : w = p₀
        · exact Or.inl (Or.inl hwp)
        · rcases hAB (mem_univ (Space.of ⟨w, hwp⟩)) with hA | hB
          · exact Or.inl (Or.inr ⟨⟨w, hwp⟩, hA, rfl⟩)
          · exact Or.inr ⟨⟨w, hwp⟩, hB, rfl⟩
      obtain ⟨w, -, hwA', hwB'⟩ := hXconn.isPreconnected_univ A' B' hA'o hB'o hcovX
        ⟨p₀, trivial, Or.inl rfl⟩ ⟨xB.val, trivial, ⟨xB, hxB, rfl⟩⟩
      rcases hwB' with ⟨u, huB, rfl⟩
      rcases hwA' with hEq | ⟨v, hvA, hvu⟩
      · exact u.property hEq
      · exact disjoint_left.mp hdisjAB (Subtype.ext hvu ▸ hvA) huB
    rcases hcases with hU | hV
    · exact hopen_of_all_twins hUo hVo hcov hdisj hU ⟨b, hbV⟩
    · exact hopen_of_all_twins hVo hUo (by simpa [union_comm] using hcov) hdisj.symm hV ⟨a, haU⟩
  exact hYconn

private theorem connected_and_biconnected_core (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) ∧
      ¬HasDispersionPoint (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) ∧
      HasCountableDispersionSet (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) := by
  let X := baireMillerSet hCH
  let p₀ := basePt hCH
  let Y := MultiPoint.Space X p₀
  have hni : ¬IsOpen ({p₀} : Set X) := not_isOpen_singleton_basePt hCH
  have : PreconnectedSpace X := (widelyConnectedSpace_baireMillerSet hCH).toPreconnectedSpace
  have hXconn : ConnectedSpace X := ⟨(nontrivial_baireMillerSet hCH).to_nonempty⟩
  have hXbic : BiconnectedSpace X := biconnected_baireMillerSet hCH
  have hXwide : WidelyConnectedSpace X := widelyConnectedSpace_baireMillerSet hCH
  -- Connectedness of `Y` (and of `Y \ {q}` for any `q`):
  -- Any clopen set `U` in `Y` meeting `range of` is clopen in `X \ {p₀}`; since `X \ {p₀}` is
  -- connected (`X` has no dispersion point? Even better, `X` is widely connected so every
  -- nonempty open set of `X` meets `X \ {p₀}` and any clopen partition of `Y` induces a clopen
  -- partition of `X \ {p₀}` — wait: if `p₀` is NOT a cut point of `X`, `X \ {p₀}` is connected!).
  -- Better: `proj` is continuous, and for any `C ⊆ Y` preconnected with `C.Nontrivial`,
  -- `(proj '' C).Nontrivial` because `range twin` is discrete!
  have hproj_nontriv : ∀ {C : Set Y}, IsPreconnected C → C.Nontrivial →
      (MultiPoint.proj '' C : Set X).Nontrivial := by
    intro C hC hCn
    by_contra hnot
    have hsub : (MultiPoint.proj '' C : Set X).Subsingleton := Set.not_nontrivial_iff.mp hnot
    obtain ⟨a, haC, b, hbC, hab⟩ := hCn
    -- `proj a = proj b`, so both must be `twin` (since `proj` is injective on `range of` and
    -- `of x` has `proj (of x) = x.val ≠ p₀ = proj (twin α)`).
    have htwin : ∀ y ∈ C, ∃ α : OmegaOne, y = .twin α := fun y hyC ↦ by
      cases y with
      | twin α => exact ⟨α, rfl⟩
      | of x =>
        exfalso
        -- Then `a` or `b` differs from `of x`, yet `proj` is equal to `x.val ≠ p₀`, impossible!
        have hax : MultiPoint.proj a = x.val :=
          hsub (mem_image_of_mem _ haC) (mem_image_of_mem _ hyC)
        have hbx : MultiPoint.proj b = x.val :=
          hsub (mem_image_of_mem _ hbC) (mem_image_of_mem _ hyC)
        cases a with
        | twin _ => exact x.property hax.symm
        | of a' =>
          cases b with
          | twin _ => exact x.property hbx.symm
          | of b' =>
            exact hab (congrArg Space.of (Subtype.ext (hax.trans hbx.symm)))
    obtain ⟨α, rfl⟩ := htwin a haC
    let U : Set Y := insert (.twin α) (range Space.of)
    let V : Set Y := {.twin α}ᶜ
    have hUo : IsOpen U := by
      simpa [U, ← image_univ] using
        isOpen_twin_nbhd (X := X) (p₀ := p₀) (α := α) isOpen_univ trivial
    have hVo : IsOpen V := (MultiPoint.t1Space (X := X) (p₀ := p₀)).t1 (.twin α) |>.isOpen_compl
    have hcov : C ⊆ U ∪ V := fun z _ ↦ by
      by_cases hz : z = .twin α
      · exact Or.inl (hz ▸ mem_insert _ _)
      · exact Or.inr hz
    obtain ⟨z, hzC, hzU, hzne⟩ :=
      hC U V hUo hVo hcov ⟨.twin α, haC, mem_insert _ _⟩ ⟨b, hbC, hab.symm⟩
    rcases hzU with rfl | ⟨x, rfl⟩
    · exact hzne rfl
    · obtain ⟨_, h⟩ := htwin (.of x) hzC; cases h
  have hYconn : PreconnectedSpace Y := preconnected_core hCH
  -- Biconnectedness of `Y`:
  have hYbic : BiconnectedSpace Y := by
    refine ⟨fun S T hS hT hdisj huniv ↦ ?_⟩
    by_contra hnot; push Not at hnot
    -- Both `proj '' S` and `proj '' T` are nontrivial preconnected subsets of `X`, so both are
    -- dense in `X` (since `X` is widely connected!) — in fact `X` is biconnected, wait:
    -- `proj '' S` and `proj '' T` could intersect ONLY at `p₀` if `S` and `T` split `range twin`!
    -- CHECK THAT: if `S` and `T` are disjoint, `S ∩ T = ∅`, and `proj '' S ∩ proj '' T ⊆ {p₀}`!
    -- Wait: `S` and `T` partition `Y`, so `proj '' S` and `proj '' T` cover `X` and meet ONLY
    -- at `p₀` (if at all)!
    -- Removing `p₀` from `proj '' S` or `proj '' T`? Even better: `proj '' S` and `proj '' T`
    -- are BOTH dense in `X` and connected, and in `baireMillerSet hCH`, `p₀ ∉ seed`!
    -- Wait: in `baireMillerSet`, every separating curve `J_a` meets `X` ONLY inside `seed` (which
    -- avoids `p₀`!!)! So `proj '' S` and `proj '' T` BOTH meet every `J_a` in `seed ⊆ X \ {p₀}`,
    -- which means `Q = proj '' S \ {p₀}` would give `HasPropertyB` on `baireMillerSet`!!
    -- YES!! `S ∩ range of` and `T ∩ range of` are DISJOINT and cover `X \ {p₀}` (hence cover `see
    -- and both `proj '' S` and `proj '' T` are nontrivial connected (hence dense, hence meet EVERY
    -- separating curve `J_a` in `seed`!!)!
    apply not_hasPropertyB_baireMillerSet hCH
    refine ⟨MultiPoint.proj '' S, fun B hB ↦ ?_⟩
    obtain ⟨a, rfl⟩ := hB
    have hsep : MillerTheory.SeparatingSet
        ((Subtype.val : X → carrier) ⁻¹'
          ((Subtype.val : carrier → ℝ × ℝ) ⁻¹'
            (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a).curve.curve)) :=
      (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a).curve.separating_carrier.preimage_subtype
        (dense_baireMillerSet hCH)
    have hSconn : IsPreconnected (MultiPoint.proj '' S) :=
      hS.image _ continuous_proj.continuousOn
    have hTconn : IsPreconnected (MultiPoint.proj '' T) :=
      hT.image _ continuous_proj.continuousOn
    have hSdense : Dense (MultiPoint.proj '' S) :=
      hXwide.dense_of_preconnected _ hSconn (hproj_nontriv hS hnot.1).not_subsingleton
    have hTdense : Dense (MultiPoint.proj '' T) :=
      hXwide.dense_of_preconnected _ hTconn (hproj_nontriv hT hnot.2).not_subsingleton
    obtain ⟨x₁, hx₁J, hx₁S⟩ := hsep.inter_nonempty hSconn hSdense
    obtain ⟨x₂, hx₂J, hx₂T⟩ := hsep.inter_nonempty hTconn hTdense
    refine ⟨⟨x₁, hx₁J, hx₁S⟩, ⟨x₂, hx₂J, fun hx₂S ↦ ?_⟩⟩
    have hx₂seed : x₂.val ∈ seed :=
      (eTr hCH a).property.1 (BaireMiller.mem_trace_of_mem_curve_baire hCH a x₂.property hx₂J)
    have hx₂ne : x₂ ≠ p₀ := fun heq ↦ basePt_notMem_seed hCH (congrArg Subtype.val heq ▸ hx₂seed)
    obtain ⟨y₁, hy₁S, hy₁eq⟩ := hx₂S
    obtain ⟨y₂, hy₂T, hy₂eq⟩ := hx₂T
    cases y₁ with
    | twin _ => exact hx₂ne hy₁eq.symm
    | of u₁ =>
      cases y₂ with
      | twin _ => exact hx₂ne hy₂eq.symm
      | of u₂ =>
        have : u₁ = u₂ := Subtype.ext (hy₁eq.trans hy₂eq.symm)
        exact disjoint_left.mp hdisj hy₁S (this ▸ hy₂T)
  -- No dispersion point: for any `q : Y`, `proj ⁻¹' (X \ {proj q})`? Better: if `q` is a dispersion
  -- point of `Y`, then `proj '' (Y \ {q})` is `X` (if `q = twin α`) or `X \ {x}` (if `q = of x`).
  -- Since `X` has NO dispersion point (wait: `DoubledBaireMillerSet` proves `¬HasDispersionPoint`
  -- on `baireMillerSet`? Actually we can prove `¬HasDispersionPoint Y` directly:
  -- if `q = twin α`, `Y \ {twin α}` still contains `twin β` (`β ≠ α`) and ALL of `range of`, so
  -- `Y \ {twin α}` is STILL connected (same proof as `hYconn`!)!
  -- If `q = of x`, `X \ {x}` is connected? Wait: `baireMillerSet` has no dispersion point, so
  -- `X \ {x}` has a nontrivial connected subset `C`! If `p₀ ∉ C`, `of '' C` is nontrivial connected
  -- in `Y \ {of x}`; if `p₀ ∈ C`, `insert (twin ⊥) (of '' (C \ {p₀}))` is homeomorphic to `C`
  -- (hence nontrivial connected in `Y \ {of x}`)!!
  have hYnodisp : ¬HasDispersionPoint Y := by
    rintro ⟨q, hq⟩
    -- Notice `S_0 := insert (twin β) (range of)` for a fixed `β` is homeomorphic to `X`!
    -- Specifically, pick `β : OmegaOne` such that `twin β ≠ q`.
    have hexβ : ∃ β : OmegaOne, Space.twin β ≠ q := by
      cases q with
      | of _ => exact ⟨⊥, fun h ↦ by cases h⟩
      | twin α => exact ⟨Order.succ α, fun h ↦ (ne_of_lt (Order.lt_succ α)).symm (twin_injective h)⟩
    obtain ⟨β, hβne⟩ := hexβ
    let emb : X → Y := fun x ↦ if hx : x = p₀ then .twin β else .of ⟨x, hx⟩
    have hemb_cont : Continuous emb := by
      rw [continuous_def]
      intro U hUo
      rw [isOpen_iff_forall_mem_open]
      intro x hxU
      by_cases hxp : x = p₀
      · subst hxp
        have hβU : Space.twin β ∈ U := by simpa [emb] using hxU
        obtain ⟨V, hVo, hpV, hVs⟩ := hUo.2 β hβU
        refine ⟨V, fun z hzV ↦ ?_, hVo, hpV⟩
        by_cases hzp : z = p₀
        · simpa [emb, hzp] using hβU
        · simpa [emb, hzp] using hVs ⟨z, hzp⟩ hzV
      · have hxU' : Space.of ⟨x, hxp⟩ ∈ U := by simpa [emb, hxp] using hxU
        obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp hUo.1
        have hxW : x ∈ W := (Set.ext_iff.mp hWU ⟨x, hxp⟩).mpr hxU'
        refine ⟨W \ {p₀}, fun z ⟨hzW, hzp⟩ ↦ ?_, hWo.sdiff isClosed_singleton, ⟨hxW, hxp⟩⟩
        have hzp' : z ≠ p₀ := hzp
        simp only [mem_preimage, emb, hzp', ↓reduceDIte]
        exact (Set.ext_iff.mp hWU ⟨z, hzp'⟩).mp hzW
    have hemb_inj : Function.Injective emb := fun a b hab ↦ by
      by_cases ha : a = p₀ <;> by_cases hb : b = p₀
      · exact ha.trans hb.symm
      · simp [emb, ha, hb] at hab
      · simp [emb, ha, hb] at hab
      · simp only [emb, ha, hb, ↓reduceDIte] at hab
        exact congrArg Subtype.val (of_injective hab)
    have hXnodisp : ¬HasDispersionPoint X := by
      let _ : WidelyConnectedSpace X := hXwide
      let _ : Nontrivial X := nontrivial_baireMillerSet hCH
      exact (MillerTheory.biconnected_no_dispersion _
        (by
          rintro _ ⟨a, rfl⟩
          exact (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a)
            |>.curve.separating_carrier.preimage_subtype (dense_baireMillerSet hCH))
        (not_hasPropertyB_baireMillerSet hCH)).2
    have hnotdisp_pt : ¬IsTotallyDisconnected ({MultiPoint.proj q}ᶜ : Set X) :=
      fun htd ↦ hXnodisp ⟨MultiPoint.proj q, htd⟩
    -- Unfold `IsTotallyDisconnected`: there is a nontrivial preconnected `C ⊆ {proj q}ᶜ`.
    have hexC : ∃ C : Set X, C ⊆ {MultiPoint.proj q}ᶜ ∧ IsPreconnected C ∧ C.Nontrivial := by
      by_contra hall; push Not at hall
      exact hnotdisp_pt fun C hCsub hCpc ↦ hall C hCsub hCpc
    obtain ⟨C, hCsub, hCpc, hCn⟩ := hexC
    have hsubY : emb '' C ⊆ {q}ᶜ := by
      rintro _ ⟨x, hxC, rfl⟩ hEq
      by_cases hxp : x = p₀
      · simp only [emb, hxp, ↓reduceDIte] at hEq
        exact hβne hEq
      · simp only [emb, hxp, ↓reduceDIte] at hEq
        exact hCsub hxC (show x = MultiPoint.proj q by rw [← hEq]; rfl)
    have hss := hq (emb '' C) hsubY (hCpc.image emb hemb_cont.continuousOn)
    obtain ⟨a, haC, b, hbC, hab⟩ := hCn
    exact hab (hemb_inj (hss (mem_image_of_mem emb haC) (mem_image_of_mem emb hbC)))
  -- Countable dispersion set: `D = of '' (seed \ {p₀})` (wait: `p₀ ∉ seed`, so `of '' seed` is
  -- countable and `Y \ D` is totally disconnected because any nontrivial connected `C ⊆ Y \ D`
  -- projects to a nontrivial connected `proj '' C ⊆ X`, which is dense, hence meets curve `⊥`
  -- inside `seed`, contradicting `C ⊆ Y \ D`!).
  have hYcds : HasCountableDispersionSet Y := by
    let D : Set Y := Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹'
      ((Subtype.val : X → carrier) ⁻¹' seed))
    refine ⟨D, ((seed_countable.preimage Subtype.val_injective).preimage
      Subtype.val_injective).image _,
      fun C hCsub hCpc ↦ ?_⟩
    by_contra hnot
    have hC'n := hproj_nontriv hCpc (Set.not_subsingleton_iff.mp hnot)
    have hC'pc : IsPreconnected (MultiPoint.proj '' C) := hCpc.image _ continuous_proj.continuousOn
    have hC'dense : Dense (MultiPoint.proj '' C) :=
      hXwide.dense_of_preconnected _ hC'pc hC'n.not_subsingleton
    have hsep : MillerTheory.SeparatingSet
        ((Subtype.val : X → carrier) ⁻¹'
          ((Subtype.val : carrier → ℝ × ℝ) ⁻¹'
            (baireStages (eSep hCH) (eTr hCH) (eBa hCH) ⊥).curve.curve)) :=
      (baireStages (eSep hCH) (eTr hCH) (eBa hCH) ⊥).curve.separating_carrier.preimage_subtype
        (dense_baireMillerSet hCH)
    obtain ⟨x, hxS, ⟨y, hyC, hyeq⟩⟩ := hsep.inter_nonempty hC'pc hC'dense
    have hxSeed : x.val ∈ seed :=
      (eTr hCH ⊥).property.1 (BaireMiller.mem_trace_of_mem_curve_baire hCH ⊥ x.property hxS)
    cases y with
    | twin _ => exact basePt_notMem_seed hCH (congrArg Subtype.val hyeq ▸ hxSeed)
    | of u =>
      have huSeed : u.val.val ∈ seed := congrArg Subtype.val hyeq ▸ hxSeed
      exact hCsub hyC ⟨u, huSeed, rfl⟩
  exact ⟨hYbic, hYnodisp, hYcds⟩

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace OmegaOnePointMillerSet :=
  (Homeomorph.biconnectedSpace_iff (homeomorphCH hCH)).mpr (connected_and_biconnected_core hCH).1

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint OmegaOnePointMillerSet :=
  fun h ↦ (connected_and_biconnected_core hCH).2.1
    ((Homeomorph.hasDispersionPoint_iff (homeomorphCH hCH)).mp h)

theorem hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet OmegaOnePointMillerSet :=
  (Homeomorph.hasCountableDispersionSet_iff (homeomorphCH hCH)).mpr
    (connected_and_biconnected_core hCH).2.2

theorem not_locallyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    ¬LocallyConnectedSpace OmegaOnePointMillerSet := by
  intro hlc
  have : FirstCountableTopology OmegaOnePointMillerSet := firstCountableTopology hCH
  have : T1Space OmegaOnePointMillerSet := t1Space hCH
  have : BiconnectedSpace OmegaOnePointMillerSet := biconnectedSpace hCH
  exact (not_subsingleton_iff_nontrivial.mpr (nontrivial hCH))
    subsingleton_of_firstCountable_locallyConnected_t1_biconnected

end OmegaOnePointMillerSet

end TopologyByExample

end

end _Consolidated_003
