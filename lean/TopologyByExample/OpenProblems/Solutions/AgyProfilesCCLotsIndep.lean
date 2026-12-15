/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.ZMod.Basic
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight

/-!
# Three ZFC constructions: `GapLots`, `IndepBaire`, and `DenseGroupTwoPowC`

1. **`GapLots := WithTop (ℕ ×ₗ Lex (OmegaOne ⊕ OmegaOneᵒᵈ))`**: a linearly ordered topological
   space (`OrderTopology`) that is sequentially compact (hence `CountablyCompactSpace`) yet not
   locally compact at `⊤`, since every neighborhood of `⊤` contains a clopen copy of
   `Lex (OmegaOne ⊕ OmegaOneᵒᵈ)`, which has an `(ω₁, ω₁*)`-gap and is therefore not compact.
   Solves `TBE-OP-7312` (30 pts).

2. **`IndepBaire`**: Baire space `ℕ → ℕ` refined along pairwise disjoint closed Cantor blocks
   `K_n = {f | (∀ k < n, f k = 0) ∧ (∀ k ≥ n, f k ∈ {1, 2})}` using `IndependentFamilySpace ℝ`.
   It is `SubmetrizableSpace`, `SeparableSpace` (hence CCC), has weight `> 𝔠` at `0`, and is not
   `CountableDenseHomogeneousSpace` (comparing `D \ {0}` against `D`).
   Solves `TBE-OP-10034`, `TBE-OP-10249`, `TBE-OP-10432`.

3. **`DenseGroupTwoPowC`**: an explicit dense additive subgroup `H ⊆ (Set ℝ → ZMod 2)` of
   cardinality `𝔠` via finite-support trace indicators, giving a homogeneous topological group of
   size `𝔠` and weight `2^𝔠 > 𝔠`.
   Solves `TBE-OP-10417`, `TBE-OP-10945`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesCCLotsIndep

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Part 1: `GapLots` (`TBE-OP-7312`, 30 pts) -/

/-- The `(ω₁, ω₁*)`-gap linear order `Lex (OmegaOne ⊕ OmegaOneᵒᵈ)`. -/
abbrev GapBlock : Type := Lex (OmegaOne ⊕ OmegaOneᵒᵈ)

/-- The linearly ordered space `WithTop (ℕ ×ₗ GapBlock)`. -/
abbrev GapLots : Type := WithTop (ℕ ×ₗ GapBlock)

namespace GapLots

/-- Order topology on `GapLots`. -/
noncomputable instance instTopologicalSpace : TopologicalSpace GapLots :=
  Preorder.topology GapLots

instance instOrderTopology : OrderTopology GapLots := ⟨rfl⟩

/-- Minimum element of `GapBlock`. -/
noncomputable def blockMin : GapBlock := toLex (Sum.inl (⊥ : OmegaOne))

/-- Maximum element of `GapBlock`. -/
noncomputable def blockMax : GapBlock := toLex (Sum.inr (OrderDual.toDual (⊥ : OmegaOne)))

private theorem toLex_inl_le_inl {α β : OmegaOne} (h : α ≤ β) :
    (toLex (Sum.inl α) : GapBlock) ≤ toLex (Sum.inl β) := by
  rcases eq_or_lt_of_le h with rfl | hlt
  · exact le_rfl
  · exact le_of_lt (Sum.Lex.inl hlt)

private theorem toLex_inl_lt_inl {α β : OmegaOne} (h : α < β) :
    (toLex (Sum.inl α) : GapBlock) < toLex (Sum.inl β) :=
  Sum.Lex.inl h

private theorem toLex_inr_le_inr {α β : OmegaOne} (h : β ≤ α) :
    (toLex (Sum.inr (OrderDual.toDual α)) : GapBlock) ≤
      toLex (Sum.inr (OrderDual.toDual β)) := by
  rcases eq_or_lt_of_le h with rfl | hlt
  · exact le_rfl
  · exact le_of_lt (Sum.Lex.inr hlt)

private theorem toLex_inr_lt_inr {α β : OmegaOne} (h : β < α) :
    (toLex (Sum.inr (OrderDual.toDual α)) : GapBlock) <
      toLex (Sum.inr (OrderDual.toDual β)) :=
  Sum.Lex.inr h

private theorem toLex_inl_lt_inr (α : OmegaOne) (β : OmegaOneᵒᵈ) :
    (toLex (Sum.inl α) : GapBlock) < toLex (Sum.inr β) :=
  Sum.Lex.sep α β

theorem blockMin_le (g : GapBlock) : blockMin ≤ g := by
  cases hg : ofLex g with
  | inl α =>
    have hge : g = toLex (Sum.inl α) := ofLex.injective hg
    rw [hge]
    exact toLex_inl_le_inl bot_le
  | inr β =>
    have hge : g = toLex (Sum.inr β) := ofLex.injective hg
    rw [hge]
    exact le_of_lt (toLex_inl_lt_inr _ _)

theorem le_blockMax (g : GapBlock) : g ≤ blockMax := by
  cases hg : ofLex g with
  | inl α =>
    have hge : g = toLex (Sum.inl α) := ofLex.injective hg
    rw [hge]
    exact le_of_lt (toLex_inl_lt_inr _ _)
  | inr β =>
    have hge : g = toLex (Sum.inr β) := ofLex.injective hg
    rw [hge]
    exact toLex_inr_le_inr bot_le

/-- Every sequence in the well-ordered type `OmegaOne` has a monotone subsequence. -/
private theorem exists_monotone_subseq_omegaOne (a : ℕ → OmegaOne) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Monotone (a ∘ φ) := by
  have hmin : ∀ n : ℕ, ∃ k ≥ n, ∀ m ≥ n, a k ≤ a m := fun n ↦ by
    let S : Set OmegaOne := {x | ∃ m ≥ n, a m = x}
    have hSne : S.Nonempty := ⟨a n, n, le_rfl, rfl⟩
    let x₀ : OmegaOne := WellFounded.min (wellFounded_lt (α := OmegaOne)) S hSne
    have hx₀ : x₀ ∈ S := WellFounded.min_mem _ S hSne
    obtain ⟨k, hkn, hka⟩ := hx₀
    refine ⟨k, hkn, fun m hm ↦ ?_⟩
    rw [hka]
    exact le_of_not_gt (WellFounded.not_lt_min _ S ⟨m, hm, rfl⟩)
  let φ : ℕ → ℕ := Nat.rec (Classical.choose (hmin 0))
    (fun _ prev ↦ Classical.choose (hmin (prev + 1)))
  have hφ_ge : ∀ i : ℕ, (φ i) + 1 ≤ φ (i + 1) := fun i ↦
    (Classical.choose_spec (hmin (φ i + 1))).1
  have hφ_strict : StrictMono φ := strictMono_nat_of_lt_succ fun i ↦ by
    have := hφ_ge i
    omega
  have hφ_mono : Monotone (a ∘ φ) := monotone_nat_of_le_succ fun i ↦ by
    cases i with
    | zero =>
      exact (Classical.choose_spec (hmin 0)).2 (φ 1) (Nat.zero_le _)
    | succ i =>
      exact (Classical.choose_spec (hmin (φ i + 1))).2 (φ (i + 2))
        (le_trans (hφ_ge i) (Nat.le_of_succ_le (hφ_ge (i + 1))))
  exact ⟨φ, hφ_strict, hφ_mono⟩

/-- Every sequence in `GapBlock` has a convergent subsequence in `GapLots` inside block `n`. -/
private theorem seqCompact_block (n : ℕ) (g : ℕ → GapBlock) :
    ∃ (y : GapLots) (φ : ℕ → ℕ), StrictMono φ ∧
      Tendsto (fun k ↦ (↑(toLex (n, g (φ k))) : GapLots)) atTop (𝓝 y) := by
  by_cases hinl : {k : ℕ | ∃ α : OmegaOne, ofLex (g k) = Sum.inl α}.Infinite
  · have hex : ∀ m : ℕ, ∃ k > m, ∃ α : OmegaOne, ofLex (g k) = Sum.inl α := fun m ↦ by
      by_contra hno
      push Not at hno
      have hsub : {k : ℕ | ∃ α : OmegaOne, ofLex (g k) = Sum.inl α} ⊆ Set.Iic m := fun k hk ↦ by
        obtain ⟨α, hα⟩ := hk
        by_contra hgt
        exact hno k (not_le.mp hgt) α hα
      exact hinl ((Set.finite_Iic m).subset hsub)
    let ψ : ℕ → ℕ := Nat.rec (Classical.choose (hex 0))
      (fun _ prev ↦ Classical.choose (hex prev))
    have hψ_strict : StrictMono ψ := strictMono_nat_of_lt_succ fun i ↦
      (Classical.choose_spec (hex (ψ i))).1
    have hψ_inl : ∀ i : ℕ, ∃ α : OmegaOne, ofLex (g (ψ i)) = Sum.inl α := fun i ↦ by
      cases i with
      | zero => exact (Classical.choose_spec (hex 0)).2
      | succ i => exact (Classical.choose_spec (hex (ψ i))).2
    choose a ha using hψ_inl
    obtain ⟨ρ, hρ_strict, hρ_mono⟩ := exists_monotone_subseq_omegaOne a
    obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable (Set.countable_range (a ∘ ρ))
    let x : OmegaOne := ⨆ k : ℕ, a (ρ k)
    have hx_ge : ∀ k : ℕ, a (ρ k) ≤ x := fun k ↦ le_ciSup ⟨u, hu⟩ k
    let y : GapLots := ↑(toLex (n, (toLex (Sum.inl x) : GapBlock)))
    refine ⟨y, fun k ↦ ψ (ρ k), hψ_strict.comp hρ_strict, ?_⟩
    have hseq_eq : ∀ k : ℕ, (↑(toLex (n, g (ψ (ρ k)))) : GapLots) =
        ↑(toLex (n, (toLex (Sum.inl (a (ρ k))) : GapBlock))) := fun k ↦ by
      have hg : g (ψ (ρ k)) = toLex (Sum.inl (a (ρ k))) :=
        ofLex.injective (ha (ρ k))
      rw [hg]
    rw [tendsto_order]
    refine ⟨fun z hz ↦ ?_, fun z hz ↦ ?_⟩
    · cases z with
      | top => exact False.elim (not_lt_of_ge le_top hz)
      | coe p =>
        rcases hp : ofLex p with ⟨m, b⟩
        have hp_eq : p = toLex (m, b) := ofLex.injective hp
        subst hp_eq
        have hlt : toLex (m, b) < toLex (n, (toLex (Sum.inl x) : GapBlock)) :=
          WithTop.coe_lt_coe.mp hz
        rcases Prod.Lex.lt_iff.mp hlt with hmn | ⟨rfl, hbx⟩
        · refine eventually_atTop.mpr ⟨0, fun k _ ↦ ?_⟩
          exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inl hmn))
        · cases hb : ofLex b with
          | inl β =>
            have hb_eq : b = toLex (Sum.inl β) := ofLex.injective hb
            subst hb_eq
            have hβx : β < x := by
              cases hbx with
              | inl h => exact h
            have hexk : ∃ k : ℕ, β < a (ρ k) := by
              by_contra hno
              push Not at hno
              exact not_lt_of_ge (ciSup_le hno) hβx
            obtain ⟨k₀, hk₀⟩ := hexk
            refine eventually_atTop.mpr ⟨k₀, fun k hk ↦ ?_⟩
            rw [hseq_eq k]
            exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl,
              toLex_inl_lt_inl (lt_of_lt_of_le hk₀ (hρ_mono hk))⟩))
          | inr β =>
            have hb_eq : b = toLex (Sum.inr β) := ofLex.injective hb
            subst hb_eq
            exact False.elim (not_lt_of_ge (le_of_lt (toLex_inl_lt_inr x β)) hbx)
    · refine eventually_atTop.mpr ⟨0, fun k _ ↦ lt_of_le_of_lt ?_ hz⟩
      rw [hseq_eq k]
      exact WithTop.coe_le_coe.mpr (Prod.Lex.le_iff.mpr (Or.inr ⟨rfl,
        toLex_inl_le_inl (hx_ge k)⟩))
  · have hinr : {k : ℕ | ∃ β : OmegaOne, ofLex (g k) = Sum.inr (OrderDual.toDual β)}.Infinite := by
      have hcov : (Set.univ : Set ℕ) =
          {k : ℕ | ∃ α : OmegaOne, ofLex (g k) = Sum.inl α} ∪
          {k : ℕ | ∃ β : OmegaOne, ofLex (g k) = Sum.inr (OrderDual.toDual β)} := by
        ext k
        simp only [mem_univ, mem_union, mem_ofPred_eq, true_iff]
        cases hk : ofLex (g k) with
        | inl α => exact Or.inl ⟨α, rfl⟩
        | inr β => exact Or.inr ⟨OrderDual.ofDual β, rfl⟩
      by_contra hfin
      exact Set.infinite_univ (hcov ▸ (Set.not_infinite.mp hinl).union (Set.not_infinite.mp hfin))
    have hex : ∀ m : ℕ, ∃ k > m, ∃ β : OmegaOne,
        ofLex (g k) = Sum.inr (OrderDual.toDual β) := fun m ↦ by
      by_contra hno
      push Not at hno
      have hsub : {k : ℕ | ∃ β : OmegaOne, ofLex (g k) = Sum.inr (OrderDual.toDual β)} ⊆
          Set.Iic m := fun k hk ↦ by
        obtain ⟨β, hβ⟩ := hk
        by_contra hgt
        exact hno k (not_le.mp hgt) β hβ
      exact hinr ((Set.finite_Iic m).subset hsub)
    let ψ : ℕ → ℕ := Nat.rec (Classical.choose (hex 0))
      (fun _ prev ↦ Classical.choose (hex prev))
    have hψ_strict : StrictMono ψ := strictMono_nat_of_lt_succ fun i ↦
      (Classical.choose_spec (hex (ψ i))).1
    have hψ_inr : ∀ i : ℕ, ∃ β : OmegaOne,
        ofLex (g (ψ i)) = Sum.inr (OrderDual.toDual β) := fun i ↦ by
      cases i with
      | zero => exact (Classical.choose_spec (hex 0)).2
      | succ i => exact (Classical.choose_spec (hex (ψ i))).2
    choose b hb using hψ_inr
    obtain ⟨ρ, hρ_strict, hρ_mono⟩ := exists_monotone_subseq_omegaOne b
    obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable (Set.countable_range (b ∘ ρ))
    let x : OmegaOne := ⨆ k : ℕ, b (ρ k)
    have hx_ge : ∀ k : ℕ, b (ρ k) ≤ x := fun k ↦ le_ciSup ⟨u, hu⟩ k
    let y : GapLots := ↑(toLex (n, (toLex (Sum.inr (OrderDual.toDual x)) : GapBlock)))
    refine ⟨y, fun k ↦ ψ (ρ k), hψ_strict.comp hρ_strict, ?_⟩
    have hseq_eq : ∀ k : ℕ, (↑(toLex (n, g (ψ (ρ k)))) : GapLots) =
        ↑(toLex (n, (toLex (Sum.inr (OrderDual.toDual (b (ρ k)))) : GapBlock))) := fun k ↦ by
      have hg : g (ψ (ρ k)) = toLex (Sum.inr (OrderDual.toDual (b (ρ k)))) :=
        ofLex.injective (hb (ρ k))
      rw [hg]
    rw [tendsto_order]
    refine ⟨fun z hz ↦ ?_, fun z hz ↦ ?_⟩
    · refine eventually_atTop.mpr ⟨0, fun k _ ↦ lt_of_lt_of_le hz ?_⟩
      rw [hseq_eq k]
      exact WithTop.coe_le_coe.mpr (Prod.Lex.le_iff.mpr (Or.inr ⟨rfl,
        toLex_inr_le_inr (hx_ge k)⟩))
    · cases z with
      | top =>
        refine eventually_atTop.mpr ⟨0, fun k _ ↦ WithTop.coe_lt_top _⟩
      | coe p =>
        rcases hp : ofLex p with ⟨m, c⟩
        have hp_eq : p = toLex (m, c) := ofLex.injective hp
        subst hp_eq
        have hlt : toLex (n, (toLex (Sum.inr (OrderDual.toDual x)) : GapBlock)) < toLex (m, c) :=
          WithTop.coe_lt_coe.mp hz
        rcases Prod.Lex.lt_iff.mp hlt with hnm | ⟨rfl, hxc⟩
        · refine eventually_atTop.mpr ⟨0, fun k _ ↦ ?_⟩
          exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inl hnm))
        · cases hc : ofLex c with
          | inl α =>
            have hc_eq : c = toLex (Sum.inl α) := ofLex.injective hc
            subst hc_eq
            exact False.elim (not_lt_of_ge (le_of_lt (toLex_inl_lt_inr α _)) hxc)
          | inr γ =>
            have hc_eq : c = toLex (Sum.inr γ) := ofLex.injective hc
            subst hc_eq
            have hγx : OrderDual.ofDual γ < x := by
              cases hxc with
              | inr h => exact h
            have hexk : ∃ k : ℕ, OrderDual.ofDual γ < b (ρ k) := by
              by_contra hno
              push Not at hno
              exact not_lt_of_ge (ciSup_le hno) hγx
            obtain ⟨k₀, hk₀⟩ := hexk
            refine eventually_atTop.mpr ⟨k₀, fun k hk ↦ ?_⟩
            rw [hseq_eq k]
            exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl,
              toLex_inr_lt_inr (lt_of_lt_of_le hk₀ (hρ_mono hk))⟩))

instance instSeqCompactSpace : SeqCompactSpace GapLots := by
  refine ⟨fun s _ ↦ ?_⟩
  by_cases htop : {k : ℕ | s k = ⊤}.Infinite
  · have hex : ∀ m : ℕ, ∃ k > m, s k = ⊤ := fun m ↦ by
      by_contra hno
      push Not at hno
      exact htop ((Set.finite_Iic m).subset fun k hk ↦ by
        by_contra hgt
        exact hno k (not_le.mp hgt) hk)
    let φ : ℕ → ℕ := Nat.rec (Classical.choose (hex 0))
      (fun _ prev ↦ Classical.choose (hex prev))
    have hφ_strict : StrictMono φ := strictMono_nat_of_lt_succ fun i ↦
      (Classical.choose_spec (hex (φ i))).1
    have hφ_eq : ∀ i : ℕ, s (φ i) = ⊤ := fun i ↦ by
      cases i with
      | zero => exact (Classical.choose_spec (hex 0)).2
      | succ i => exact (Classical.choose_spec (hex (φ i))).2
    exact ⟨⊤, mem_univ _, φ, hφ_strict, by simp [Function.comp_def, hφ_eq]⟩
  · obtain ⟨N, hN⟩ := (Set.not_infinite.mp htop).bddAbove
    have hne_top : ∀ k : ℕ, s (k + (N + 1)) ≠ ⊤ := fun k hk ↦ by
      have := hN hk
      omega
    let nOf : ℕ → ℕ := fun k ↦
      match s (k + (N + 1)) with
      | ⊤ => 0
      | (p : ℕ ×ₗ GapBlock) => (ofLex p).1
    let gOf : ℕ → GapBlock := fun k ↦
      match s (k + (N + 1)) with
      | ⊤ => blockMin
      | (p : ℕ ×ₗ GapBlock) => (ofLex p).2
    have hval : ∀ k : ℕ, s (k + (N + 1)) = ↑(toLex (nOf k, gOf k)) := fun k ↦ by
      cases hs : s (k + (N + 1)) with
      | none => exact False.elim (hne_top k hs)
      | some p => simp only [nOf, gOf, hs]; rfl
    by_cases hrep : ∃ n : ℕ, {k : ℕ | nOf k = n}.Infinite
    · obtain ⟨n, hninf⟩ := hrep
      have hex : ∀ m : ℕ, ∃ k > m, nOf k = n := fun m ↦ by
        by_contra hno
        push Not at hno
        exact hninf ((Set.finite_Iic m).subset fun k hk ↦ by
          by_contra hgt
          exact hno k (not_le.mp hgt) hk)
      let ψ : ℕ → ℕ := Nat.rec (Classical.choose (hex 0))
        (fun _ prev ↦ Classical.choose (hex prev))
      have hψ_strict : StrictMono ψ := strictMono_nat_of_lt_succ fun i ↦
        (Classical.choose_spec (hex (ψ i))).1
      have hψ_n : ∀ i : ℕ, nOf (ψ i) = n := fun i ↦ by
        cases i with
        | zero => exact (Classical.choose_spec (hex 0)).2
        | succ i => exact (Classical.choose_spec (hex (ψ i))).2
      obtain ⟨y, ρ, hρ_strict, hlim⟩ := seqCompact_block n (fun i ↦ gOf (ψ i))
      refine ⟨y, mem_univ _, fun i ↦ ψ (ρ i) + (N + 1),
        (strictMono_id.add_const (N + 1)).comp (hψ_strict.comp hρ_strict), ?_⟩
      refine hlim.congr fun i ↦ ?_
      change (↑(toLex (n, gOf (ψ (ρ i)))) : GapLots) = s (ψ (ρ i) + (N + 1))
      rw [hval (ψ (ρ i)), hψ_n (ρ i)]
    · push Not at hrep
      have hex : ∀ m : ℕ, ∃ k > m, m < nOf k := fun m ↦ by
        have hfin : (Set.Iic m ∪ ⋃ n ∈ Finset.range (m + 1), {k : ℕ | nOf k = n}).Finite :=
          (Set.finite_Iic m).union ((Finset.range (m + 1)).finite_toSet.biUnion fun n _ ↦ hrep n)
        obtain ⟨k, hk⟩ := (Set.infinite_univ.sdiff hfin).nonempty
        refine ⟨k, ?_, ?_⟩
        · by_contra hle
          exact hk.2 (Or.inl (not_lt.mp hle))
        · by_contra hle
          have hmem : nOf k ∈ Finset.range (m + 1) :=
            Finset.mem_range.mpr (Nat.lt_succ_of_le (not_lt.mp hle))
          exact hk.2 (Or.inr (mem_iUnion₂.mpr ⟨nOf k, hmem, rfl⟩))
      let ψ : ℕ → ℕ := Nat.rec (Classical.choose (hex 0))
        (fun _ prev ↦ Classical.choose (hex (max prev (nOf prev))))
      have hψ_strict : StrictMono ψ := strictMono_nat_of_lt_succ fun i ↦
        lt_of_le_of_lt (le_max_left _ _) (Classical.choose_spec (hex _)).1
      have hψ_n_lt : ∀ i : ℕ, nOf (ψ i) < nOf (ψ (i + 1)) := fun i ↦
        lt_of_le_of_lt (le_max_right _ _) (Classical.choose_spec (hex _)).2
      have hψ_n_strict : StrictMono (nOf ∘ ψ) := strictMono_nat_of_lt_succ hψ_n_lt
      refine ⟨⊤, mem_univ _, fun i ↦ ψ i + (N + 1),
        (strictMono_id.add_const (N + 1)).comp hψ_strict, ?_⟩
      rw [tendsto_order]
      refine ⟨fun z hz ↦ ?_, fun z hz ↦ False.elim (not_lt_of_ge le_top hz)⟩
      cases z with
      | none => exact False.elim (lt_irrefl _ hz)
      | some p =>
        rcases hp : ofLex p with ⟨m, g⟩
        have hp_eq : p = toLex (m, g) := ofLex.injective hp
        subst hp_eq
        refine eventually_atTop.mpr ⟨m + 1, fun i hi ↦ ?_⟩
        change ↑(toLex (m, g)) < s (ψ i + (N + 1))
        rw [hval (ψ i)]
        have hm_lt : m < nOf (ψ i) :=
          lt_of_lt_of_le (Nat.lt_succ_self m) (le_trans hi (hψ_n_strict.id_le i))
        exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inl hm_lt))

theorem countablyCompactSpace : CountablyCompactSpace GapLots := inferInstance

/-- `GapLots` is not locally compact: every neighborhood of `⊤` contains a clopen copy of
`GapBlock`, which has an `(ω₁, ω₁*)`-gap and is therefore noncompact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace GapLots := by
  intro hlc
  obtain ⟨K, hKc, hKnhds⟩ := exists_compact_mem_nhds (⊤ : GapLots)
  have _ : Nontrivial GapLots := ⟨⟨↑(toLex (0, blockMin)), ⊤, ne_of_lt (WithTop.coe_lt_top _)⟩⟩
  obtain ⟨z, hztop, hzsub⟩ := nhds_top_basis.mem_iff.mp hKnhds
  cases z with
  | none => exact lt_irrefl _ hztop
  | some p =>
    rcases hp : ofLex p with ⟨n, g⟩
    have hp_eq : p = toLex (n, g) := ofLex.injective hp
    subst hp_eq
    let B : Set GapLots :=
      Set.Icc (↑(toLex (n + 1, blockMin))) (↑(toLex (n + 1, blockMax)))
    have hBsub : B ⊆ K := fun x hx ↦ hzsub <| by
      refine lt_of_lt_of_le ?_ hx.1
      exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inl (Nat.lt_succ_self n)))
    have hBc : IsCompact B := hKc.of_isClosed_subset isClosed_Icc hBsub
    let U : OmegaOne ⊕ OmegaOne → Set GapLots := fun s ↦
      match s with
      | Sum.inl α => Set.Iio (↑(toLex (n + 1, (toLex (Sum.inl α) : GapBlock))))
      | Sum.inr β => Set.Ioi (↑(toLex (n + 1, (toLex (Sum.inr (OrderDual.toDual β)) : GapBlock))))
    have hUo : ∀ s, IsOpen (U s) := fun s ↦ by
      cases s with
      | inl α => exact isOpen_Iio
      | inr β => exact isOpen_Ioi
    have hcov : B ⊆ ⋃ s, U s := by
      intro x hx
      cases x with
      | none => exact False.elim (not_lt_of_ge hx.2 (WithTop.coe_lt_top _))
      | some q =>
        rcases hq : ofLex q with ⟨m, c⟩
        have hq_eq : q = toLex (m, c) := ofLex.injective hq
        subst hq_eq
        have hm1 : n + 1 ≤ m := by
          rcases Prod.Lex.le_iff.mp (WithTop.coe_le_coe.mp hx.1) with hlt | ⟨heq, _⟩
          · exact le_of_lt hlt
          · exact le_of_eq heq
        have hm2 : m ≤ n + 1 := by
          rcases Prod.Lex.le_iff.mp (WithTop.coe_le_coe.mp hx.2) with hlt | ⟨heq, _⟩
          · exact le_of_lt hlt
          · exact le_of_eq heq
        have hm : m = n + 1 := le_antisymm hm2 hm1
        subst hm
        cases hc : ofLex c with
        | inl α =>
          have hc_eq : c = toLex (Sum.inl α) := ofLex.injective hc
          subst hc_eq
          refine mem_iUnion.mpr ⟨Sum.inl (Order.succ α), ?_⟩
          exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl,
            toLex_inl_lt_inl (Order.lt_succ α)⟩))
        | inr β =>
          have hc_eq : c = toLex (Sum.inr β) := ofLex.injective hc
          subst hc_eq
          refine mem_iUnion.mpr ⟨Sum.inr (Order.succ (OrderDual.ofDual β)), ?_⟩
          exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl,
            toLex_inr_lt_inr (Order.lt_succ (OrderDual.ofDual β))⟩))
    obtain ⟨t, ht⟩ := hBc.elim_finite_subcover U hUo hcov
    let S : Set OmegaOne := {γ : OmegaOne | Sum.inl γ ∈ t ∨ Sum.inr γ ∈ t}
    have hSc : S.Countable := by
      have h1 : {γ : OmegaOne | Sum.inl γ ∈ t}.Countable :=
        (t.finite_toSet.preimage (Sum.inl_injective.injOn)).countable
      have h2 : {γ : OmegaOne | Sum.inr γ ∈ t}.Countable :=
        (t.finite_toSet.preimage (Sum.inr_injective.injOn)).countable
      exact h1.union h2
    obtain ⟨γ₀, hγ₀⟩ := OmegaOne.bddAbove_of_countable hSc
    let γ₁ : OmegaOne := Order.succ γ₀
    let pt : GapLots := ↑(toLex (n + 1, (toLex (Sum.inl γ₁) : GapBlock)))
    have hptB : pt ∈ B := ⟨WithTop.coe_le_coe.mpr (Prod.Lex.le_iff.mpr (Or.inr ⟨rfl,
      blockMin_le _⟩)), WithTop.coe_le_coe.mpr (Prod.Lex.le_iff.mpr (Or.inr ⟨rfl,
      le_blockMax _⟩))⟩
    obtain ⟨s, hst, hpts⟩ := mem_iUnion₂.mp (ht hptB)
    cases s with
    | inl α =>
      have hlt : γ₁ < α := by
        rcases Prod.Lex.lt_iff.mp (WithTop.coe_lt_coe.mp hpts) with h | ⟨_, h2⟩
        · exact False.elim (lt_irrefl _ h)
        · cases h2 with
          | inl h => exact h
      have hle : α ≤ γ₀ := hγ₀ (Or.inl hst)
      exact not_lt_of_ge hle (lt_trans (Order.lt_succ γ₀) hlt)
    | inr β =>
      rcases Prod.Lex.lt_iff.mp (WithTop.coe_lt_coe.mp hpts) with h | ⟨_, h2⟩
      · exact False.elim (lt_irrefl _ h)
      · exact not_lt_of_ge (le_of_lt (toLex_inl_lt_inr γ₁ (OrderDual.toDual β))) h2

end GapLots

/-! ### Part 2: `IndepBaire` (`TBE-OP-10034`, `10249`, `10432`) -/

/-- Carrier of `IndepBaire`, equal to Baire space `ℕ → ℕ`. -/
structure IndepBaire where
  /-- Underlying sequence in `ℕ → ℕ`. -/
  val : ℕ → ℕ

namespace IndepBaire

/-- The countable dense set `D` of eventually-zero sequences. -/
def denseSet : Set IndepBaire := {x | ∀ᶠ k in atTop, x.val k = 0}

/-- The base point `0 : ℕ → ℕ`. -/
def zeroPt : IndepBaire := ⟨fun _ ↦ 0⟩

/-- The `n`-th Cantor block `K_n = {f | (∀ k < n, f k = 0) ∧ (∀ k ≥ n, f k ∈ {1, 2})}`. -/
def block (n : ℕ) : Set IndepBaire :=
  {x | (∀ k < n, x.val k = 0) ∧ (∀ k ≥ n, x.val k = 1 ∨ x.val k = 2)}

theorem block_disjoint {m n : ℕ} (h : m ≠ n) : Disjoint (block m) (block n) := by
  rw [Set.disjoint_left]
  intro x hxm hxn
  rcases lt_or_gt_of_ne h with hlt | hgt
  · rcases hxm.2 m le_rfl with h1 | h2
    · have := hxn.1 m hlt; omega
    · have := hxn.1 m hlt; omega
  · rcases hxn.2 n le_rfl with h1 | h2
    · have := hxm.1 n hgt; omega
    · have := hxm.1 n hgt; omega

theorem denseSet_disjoint_block (n : ℕ) : Disjoint denseSet (block n) := by
  rw [Set.disjoint_left]
  intro x hxd hxb
  obtain ⟨N, hN⟩ := eventually_atTop.mp hxd
  have h0 : x.val (max N n) = 0 := hN (max N n) (le_max_left N n)
  rcases hxb.2 (max N n) (le_max_right N n) with h1 | h2 <;> omega

/-- Explicit bijection `block n ≃ (ℕ → Bool)`. -/
def blockEquiv (n : ℕ) : block n ≃ (ℕ → Bool) where
  toFun x k := decide (x.val.val (k + n) = 1)
  invFun b :=
    ⟨⟨fun k ↦ if k < n then 0 else if b (k - n) then 1 else 2⟩,
      ⟨fun k hk ↦ by simp [hk], fun k hk ↦ by
        have hnot : ¬ k < n := not_lt.mpr hk
        simp only [hnot, ↓reduceIte]
        cases b (k - n) <;> simp⟩⟩
  left_inv x := by
    cases x with
    | mk xv hx =>
      cases xv with
      | mk f =>
        apply Subtype.ext
        change IndepBaire.mk _ = IndepBaire.mk f
        congr 1
        funext k
        by_cases hk : k < n
        · have h0 : f k = 0 := hx.1 k hk
          simp [hk, h0]
        · have hge : n ≤ k := not_lt.mp hk
          have hsub : k - n + n = k := Nat.sub_add_cancel hge
          simp only [hk, ↓reduceIte, hsub]
          rcases hx.2 k hge with h1 | h2
          · change f k = 1 at h1
            simp [h1]
          · change f k = 2 at h2
            simp [h2]
  right_inv b := by
    funext k
    have hnot : ¬ k + n < n := by omega
    simp only [hnot, ↓reduceIte, Nat.add_sub_cancel]
    cases b k <;> simp

theorem mk_block (n : ℕ) : #(block n) = 𝔠 := by
  rw [Cardinal.mk_congr (blockEquiv n), Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat,
    Cardinal.lift_id, Cardinal.lift_id, Cardinal.two_power_aleph0]

/-- Chosen bijection `IndependentFamilySpace ℝ ≃ block n` for each `n : ℕ`. -/
noncomputable def blockChart (n : ℕ) : IndependentFamilySpace ℝ ≃ block n :=
  Classical.choice (Cardinal.eq.mp ((IndependentFamilySpace.mk_eq ℝ).trans
    (Cardinal.mk_real.trans (mk_block n).symm)))

/-- Standard Baire metric topology on `IndepBaire`. -/
@[instance_reducible]
def baireTop : TopologicalSpace IndepBaire :=
  TopologicalSpace.induced IndepBaire.val inferInstance

theorem metrizable_baireTop : @MetrizableSpace IndepBaire baireTop := by
  let _ : TopologicalSpace IndepBaire := baireTop
  have hind : IsEmbedding IndepBaire.val :=
    ⟨⟨rfl⟩, fun x y h ↦ by cases x; cases y; cases h; rfl⟩
  exact hind.metrizableSpace

/-- The independent-family open set `refSet S` associated to `S : Set ℝ`. -/
noncomputable def refSet (S : Set ℝ) : Set IndepBaire :=
  (⋃ n : ℕ, block n)ᶜ ∪ ⋃ n : ℕ, (Subtype.val ∘ blockChart n) '' IndependentFamilySpace.basicSet S

/-- The refined topology on `IndepBaire`: Baire open sets plus `{refSet S | S : Set ℝ}`. -/
noncomputable instance instTopologicalSpace : TopologicalSpace IndepBaire :=
  TopologicalSpace.generateFrom ({V | @IsOpen IndepBaire baireTop V} ∪ range refSet)

theorem le_baireTop : instTopologicalSpace ≤ baireTop := by
  intro U hUo
  exact isOpen_generateFrom_of_mem (Or.inl hUo)

theorem submetrizableSpace : SubmetrizableSpace IndepBaire :=
  ⟨baireTop, le_baireTop, metrizable_baireTop⟩

theorem isOpen_refSet (S : Set ℝ) : IsOpen (refSet S) :=
  isOpen_generateFrom_of_mem (Or.inr (mem_range_self S))

theorem denseSet_subset_refSet (S : Set ℝ) : denseSet ⊆ refSet S := fun x hx ↦
  Or.inl fun hmem ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
    exact Set.disjoint_left.mp (denseSet_disjoint_block n) hx hn

theorem dense_denseSet_diff_zero : Dense (denseSet \ {zeroPt}) := by
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hxU⟩ := hUne
  have hbasic : ∀ {W : Set IndepBaire}, IsOpen W → x ∈ W →
      ∃ (V : Set IndepBaire) (𝒮 : Finset (Set ℝ)),
        @IsOpen IndepBaire baireTop V ∧ x ∈ V ∧
        (V ∩ ⋂ S ∈ 𝒮, refSet S) ⊆ W := by
    classical
    intro W hWo hxW
    change GenerateOpen _ W at hWo
    induction hWo with
    | basic W hW =>
      rcases hW with hV | ⟨S, rfl⟩
      · exact ⟨W, ∅, hV, hxW, fun y hy ↦ hy.1⟩
      · exact ⟨univ, {S}, @isOpen_univ _ baireTop, mem_univ x, fun y hy ↦ by
          simpa using hy.2⟩
    | univ => exact ⟨univ, ∅, @isOpen_univ _ baireTop, mem_univ x, fun _ _ ↦ mem_univ _⟩
    | inter A B _ _ ihA ihB =>
      obtain ⟨V₁, 𝒮₁, hV₁, hx₁, hsub₁⟩ := ihA hxW.1
      obtain ⟨V₂, 𝒮₂, hV₂, hx₂, hsub₂⟩ := ihB hxW.2
      refine ⟨V₁ ∩ V₂, 𝒮₁ ∪ 𝒮₂, @IsOpen.inter _ baireTop _ _ hV₁ hV₂, ⟨hx₁, hx₂⟩,
        fun y hy ↦ ⟨hsub₁ ⟨hy.1.1, mem_iInter₂.mpr fun S hS ↦
          mem_iInter₂.mp hy.2 S (Finset.mem_union_left _ hS)⟩,
        hsub₂ ⟨hy.1.2, mem_iInter₂.mpr fun S hS ↦
          mem_iInter₂.mp hy.2 S (Finset.mem_union_right _ hS)⟩⟩⟩
    | sUnion K _ ih =>
      obtain ⟨A, hAK, hxA⟩ := hxW
      obtain ⟨V, 𝒮, hV, hxV, hsub⟩ := ih A hAK hxA
      exact ⟨V, 𝒮, hV, hxV, hsub.trans (subset_sUnion_of_mem hAK)⟩
  obtain ⟨V, 𝒮, hVo, hxV, hsub⟩ := hbasic hUo hxU
  obtain ⟨W, hWo, rfl⟩ := hVo
  have hmem_nhds : W ∈ 𝓝 x.val := hWo.mem_nhds hxV
  rw [nhds_pi, Filter.mem_pi] at hmem_nhds
  obtain ⟨I, hIfin, t, ht_mem, ht_sub⟩ := hmem_nhds
  obtain ⟨N, hN⟩ := hIfin.bddAbove
  let y : IndepBaire := ⟨fun k ↦ if k ≤ N then x.val k else if k = N + 1 then 1 else 0⟩
  have hyV : y.val ∈ W := ht_sub fun i hi ↦ by
    have hiN : i ≤ N := hN hi
    have heq : y.val i = x.val i := by simp [y, hiN]
    rw [heq]
    exact mem_of_mem_nhds (ht_mem i)
  have hy_dense : y ∈ denseSet := eventually_atTop.mpr ⟨N + 2, fun k hk ↦ by
    have h1 : ¬ k ≤ N := by omega
    have h2 : k ≠ N + 1 := by omega
    simp [y, h1, h2]⟩
  have hy_ne : y ≠ zeroPt := fun heq ↦ by
    have h1 := congrArg (fun z : IndepBaire ↦ z.val (N + 1)) heq
    have hnot : ¬ N + 1 ≤ N := by omega
    simp [y, zeroPt, hnot] at h1
  refine ⟨y, hsub ⟨hyV, mem_iInter₂.mpr fun S _ ↦ denseSet_subset_refSet S hy_dense⟩,
    hy_dense, hy_ne⟩

theorem countable_denseSet : denseSet.Countable := by
  let f : denseSet → Σ N : ℕ, Fin N → ℕ := fun x ↦
    let N := Classical.choose (eventually_atTop.mp x.property)
    ⟨N, fun i ↦ x.val.val i.val⟩
  have hfinj : Function.Injective f := fun x y hxy ↦ by
    cases x with
    | mk xv hx =>
      cases y with
      | mk yv hy =>
        cases xv with
        | mk fx =>
          cases yv with
          | mk fy =>
            have hspecx := Classical.choose_spec (eventually_atTop.mp hx)
            have hspecy := Classical.choose_spec (eventually_atTop.mp hy)
            dsimp only [f] at hxy
            generalize Classical.choose (eventually_atTop.mp hx) = Nx at hxy hspecx
            generalize Classical.choose (eventually_atTop.mp hy) = Ny at hxy hspecy
            obtain ⟨rfl, hfun⟩ := Sigma.mk.inj_iff.mp hxy
            have hfun' : (fun i : Fin Nx ↦ fx i.val) = (fun i : Fin Nx ↦ fy i.val) := eq_of_heq hfun
            apply Subtype.ext
            change IndepBaire.mk fx = IndepBaire.mk fy
            congr 1
            funext k
            by_cases hk : k < Nx
            · exact congrFun hfun' ⟨k, hk⟩
            · have hge : Nx ≤ k := not_lt.mp hk
              exact (hspecx k hge).trans (hspecy k hge).symm
  exact Set.countable_coe_iff.mp (Function.Injective.countable hfinj)

theorem separableSpace : SeparableSpace IndepBaire :=
  ⟨⟨denseSet \ {zeroPt}, countable_denseSet.mono sdiff_subset, dense_denseSet_diff_zero⟩⟩

theorem ccc : ∀ S : Set (Set IndepBaire),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSdisj
  have hpick : ∀ s : S, ∃ d : (denseSet \ {zeroPt} : Set IndepBaire), d.val ∈ s.val := fun s ↦ by
    obtain ⟨x, hxs, hxd⟩ := dense_denseSet_diff_zero.inter_open_nonempty s.val
      (hSo s.val s.property).1 (hSo s.val s.property).2
    exact ⟨⟨x, hxd⟩, hxs⟩
  choose g hg using hpick
  have hginj : Function.Injective g := fun s₁ s₂ heq ↦ by
    apply Subtype.ext
    by_contra hne
    exact Set.disjoint_left.mp (hSdisj s₁.property s₂.property hne) (hg s₁) (heq ▸ hg s₂)
  have _ : Countable (denseSet \ {zeroPt} : Set IndepBaire) :=
    Set.countable_coe_iff.mpr (countable_denseSet.mono sdiff_subset)
  exact Set.countable_coe_iff.mp hginj.countable

/-- Any open neighborhood of `zeroPt` contains `block N ∩ ⋂ S ∈ 𝒮, refSet S` for some `N, 𝒮`. -/
private theorem exists_block_finset_of_isOpen {U : Set IndepBaire} (hUo : IsOpen U)
    (h0 : zeroPt ∈ U) :
    ∃ (N : ℕ) (𝒮 : Finset (Set ℝ)),
      ∀ p : IndependentFamilySpace ℝ,
        (∀ S ∈ 𝒮, p ∈ IndependentFamilySpace.basicSet S) →
        (blockChart N p).val ∈ U := by
  classical
  have hbasic : ∀ {W : Set IndepBaire}, IsOpen W → zeroPt ∈ W →
      ∃ (V : Set IndepBaire) (𝒮 : Finset (Set ℝ)),
        @IsOpen IndepBaire baireTop V ∧ zeroPt ∈ V ∧
        (V ∩ ⋂ S ∈ 𝒮, refSet S) ⊆ W := by
    intro W hWo h0W
    change GenerateOpen _ W at hWo
    induction hWo with
    | basic W hW =>
      rcases hW with hV | ⟨S, rfl⟩
      · exact ⟨W, ∅, hV, h0W, fun y hy ↦ hy.1⟩
      · exact ⟨univ, {S}, @isOpen_univ _ baireTop, mem_univ _, fun y hy ↦ by
          simpa using hy.2⟩
    | univ => exact ⟨univ, ∅, @isOpen_univ _ baireTop, mem_univ _, fun _ _ ↦ mem_univ _⟩
    | inter A B _ _ ihA ihB =>
      obtain ⟨V₁, 𝒮₁, hV₁, h0₁, hsub₁⟩ := ihA h0W.1
      obtain ⟨V₂, 𝒮₂, hV₂, h0₂, hsub₂⟩ := ihB h0W.2
      refine ⟨V₁ ∩ V₂, 𝒮₁ ∪ 𝒮₂, @IsOpen.inter _ baireTop _ _ hV₁ hV₂, ⟨h0₁, h0₂⟩,
        fun y hy ↦ ⟨hsub₁ ⟨hy.1.1, mem_iInter₂.mpr fun S hS ↦
          mem_iInter₂.mp hy.2 S (Finset.mem_union_left _ hS)⟩,
        hsub₂ ⟨hy.1.2, mem_iInter₂.mpr fun S hS ↦
          mem_iInter₂.mp hy.2 S (Finset.mem_union_right _ hS)⟩⟩⟩
    | sUnion K _ ih =>
      obtain ⟨A, hAK, h0A⟩ := h0W
      obtain ⟨V, 𝒮, hV, h0V, hsub⟩ := ih A hAK h0A
      exact ⟨V, 𝒮, hV, h0V, hsub.trans (subset_sUnion_of_mem hAK)⟩
  obtain ⟨V, 𝒮, hVo, h0V, hsub⟩ := hbasic hUo h0
  obtain ⟨W, hWo, rfl⟩ := hVo
  have hmem_nhds : W ∈ 𝓝 zeroPt.val := hWo.mem_nhds h0V
  rw [nhds_pi, Filter.mem_pi] at hmem_nhds
  obtain ⟨I, hIfin, t, ht_mem, ht_sub⟩ := hmem_nhds
  obtain ⟨M, hM⟩ := hIfin.bddAbove
  refine ⟨M + 1, 𝒮, fun p hp ↦ ?_⟩
  apply hsub
  refine ⟨?_, mem_iInter₂.mpr fun S hS ↦ Or.inr (mem_iUnion.mpr ⟨M + 1, p, hp S hS, rfl⟩)⟩
  apply ht_sub
  intro i hi
  have hiM : i < M + 1 := Nat.lt_succ_of_le (hM hi)
  have h0i : (blockChart (M + 1) p).val.val i = 0 := (blockChart (M + 1) p).property.1 i hiM
  rw [h0i]
  exact mem_of_mem_nhds (ht_mem i)

theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum IndepBaire := by
  rintro ⟨B, hB, hBc⟩
  have h1 (b : Set IndepBaire) : ∃ (N : ℕ) (𝒮 : Finset (Set ℝ)),
      b ∈ B → zeroPt ∈ b → ∀ p : IndependentFamilySpace ℝ,
        (∀ S ∈ 𝒮, p ∈ IndependentFamilySpace.basicSet S) → (blockChart N p).val ∈ b := by
    by_cases hb : b ∈ B ∧ zeroPt ∈ b
    · obtain ⟨N, 𝒮, h𝒮⟩ := exists_block_finset_of_isOpen (hB.isOpen hb.1) hb.2
      exact ⟨N, 𝒮, fun _ _ ↦ h𝒮⟩
    · exact ⟨0, ∅, fun hbB h0 ↦ (hb ⟨hbB, h0⟩).elim⟩
  choose N 𝒮 h𝒮 using h1
  have hcover : (univ : Set (Set ℝ)) ⊆ ⋃ b : B, (𝒮 b : Set (Set ℝ)) := by
    intro T _
    have h0T : zeroPt ∈ refSet T :=
      denseSet_subset_refSet T (eventually_atTop.mpr ⟨0, fun _ _ ↦ rfl⟩)
    obtain ⟨b, hbB, h0b, hbT⟩ := hB.exists_subset_of_mem_open h0T (isOpen_refSet T)
    refine mem_iUnion.2 ⟨⟨b, hbB⟩, ?_⟩
    by_contra hT
    obtain ⟨p, hp, hpT⟩ := IndependentFamilySpace.exists_mem_basicSet_notMem (𝒮 b) (T := T)
      (by simpa using hT)
    have hmem : (blockChart (N b) p).val ∈ refSet T := hbT (h𝒮 b hbB h0b p hp)
    rcases hmem with hnotb | hmem_b
    · exact hnotb (mem_iUnion.mpr ⟨N b, (blockChart (N b) p).property⟩)
    · obtain ⟨m, q, hqT, heq⟩ := mem_iUnion.mp hmem_b
      change (blockChart m q).val = (blockChart (N b) p).val at heq
      have hmn : m = N b := by
        by_contra hne
        exact Set.disjoint_left.mp (block_disjoint hne) (blockChart m q).property
          (heq ▸ (blockChart (N b) p).property)
      subst hmn
      have hqp : q = p := (blockChart (N b)).injective (Subtype.ext heq)
      exact hpT (hqp ▸ hqT)
  have hle : #(Set ℝ) ≤ 𝔠 :=
    calc
      #(Set ℝ) = #(univ : Set (Set ℝ)) := Cardinal.mk_univ.symm
      _ ≤ #(⋃ b : B, (𝒮 b : Set (Set ℝ))) := Cardinal.mk_le_mk_of_subset hcover
      _ ≤ #B * ⨆ b : B, #(𝒮 b : Set (Set ℝ)) := Cardinal.mk_iUnion_le _
      _ ≤ 𝔠 * ℵ₀ := mul_le_mul' hBc
          (ciSup_le' fun b ↦ (Finset.finite_toSet (𝒮 b)).lt_aleph0.le)
      _ = 𝔠 := Cardinal.continuum_mul_aleph0
  have hgt : 𝔠 < #(Set ℝ) := by
    rw [Cardinal.mk_set, Cardinal.mk_real]
    exact Cardinal.cantor 𝔠
  exact not_lt_of_ge hle hgt

/-- `zeroPt` does not have a countable neighborhood basis. -/
private theorem not_isCountablyGenerated_nhds_zero : ¬ (𝓝 zeroPt).IsCountablyGenerated := by
  intro hcg
  obtain ⟨U, hUbase⟩ := Filter.exists_antitone_basis (𝓝 zeroPt)
  have h1 (k : ℕ) : ∃ (N : ℕ) (𝒮 : Finset (Set ℝ)),
      ∀ p : IndependentFamilySpace ℝ,
        (∀ S ∈ 𝒮, p ∈ IndependentFamilySpace.basicSet S) → (blockChart N p).val ∈ U k := by
    obtain ⟨V, hVsub, hVo, h0V⟩ := mem_nhds_iff.mp (hUbase.mem k)
    obtain ⟨N, 𝒮, h𝒮⟩ := exists_block_finset_of_isOpen hVo h0V
    exact ⟨N, 𝒮, fun p hp ↦ hVsub (h𝒮 p hp)⟩
  choose N 𝒮 h𝒮 using h1
  have hcover : (univ : Set (Set ℝ)) ⊆ ⋃ k : ℕ, (𝒮 k : Set (Set ℝ)) := by
    intro T _
    have h0T : zeroPt ∈ refSet T :=
      denseSet_subset_refSet T (eventually_atTop.mpr ⟨0, fun _ _ ↦ rfl⟩)
    obtain ⟨k, _, hkT⟩ := hUbase.toHasBasis.mem_iff.mp ((isOpen_refSet T).mem_nhds h0T)
    refine mem_iUnion.mpr ⟨k, ?_⟩
    by_contra hT
    obtain ⟨p, hp, hpT⟩ := IndependentFamilySpace.exists_mem_basicSet_notMem (𝒮 k) (T := T)
      (by simpa using hT)
    have hmem : (blockChart (N k) p).val ∈ refSet T := hkT (h𝒮 k p hp)
    rcases hmem with hnotb | hmem_b
    · exact hnotb (mem_iUnion.mpr ⟨N k, (blockChart (N k) p).property⟩)
    · obtain ⟨m, q, hqT, heq⟩ := mem_iUnion.mp hmem_b
      change (blockChart m q).val = (blockChart (N k) p).val at heq
      have hmn : m = N k := by
        by_contra hne
        exact Set.disjoint_left.mp (block_disjoint hne) (blockChart m q).property
          (heq ▸ (blockChart (N k) p).property)
      subst hmn
      have hqp : q = p := (blockChart (N k)).injective (Subtype.ext heq)
      exact hpT (hqp ▸ hqT)
  have hcountable : (univ : Set (Set ℝ)).Countable :=
    (Set.countable_iUnion fun k ↦ (𝒮 k).countable_toSet).mono hcover
  have hle : #(Set ℝ) ≤ ℵ₀ := by
    rw [← Cardinal.mk_univ (α := Set ℝ)]
    exact Cardinal.le_aleph0_iff_set_countable.mpr hcountable
  have hgt : ℵ₀ < #(Set ℝ) :=
    lt_trans Cardinal.aleph0_lt_continuum
      (by rw [Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor 𝔠)
  exact not_lt_of_ge hle hgt

/-- Every point of `denseSet \ {zeroPt}` has a Baire open neighborhood disjoint from `⋃ n, block n`,
so its neighborhood filter is countably generated. -/
private theorem isCountablyGenerated_nhds_of_mem_denseSet {d : IndepBaire}
    (hd : d ∈ denseSet \ {zeroPt}) : (𝓝 d).IsCountablyGenerated := by
  have hne : d ≠ zeroPt := hd.2
  have hexk : ∃ k₀ : ℕ, d.val k₀ ≠ 0 := by
    by_contra hall
    push Not at hall
    apply hne
    cases d with
    | mk f => congr 1; funext k; exact hall k
  obtain ⟨k₀, hk₀⟩ := hexk
  obtain ⟨N, hN⟩ := eventually_atTop.mp hd.1
  let M : ℕ := max N (k₀ + 1)
  have hdM : d.val M = 0 := hN M (le_max_left N (k₀ + 1))
  let W : Set IndepBaire := {x | x.val k₀ = d.val k₀ ∧ x.val M = 0}
  have hW_baire : @IsOpen IndepBaire baireTop W := by
    refine ⟨{f : ℕ → ℕ | f k₀ = d.val k₀ ∧ f M = 0}, ?_, rfl⟩
    have h1 : IsOpen ((fun f : ℕ → ℕ ↦ f k₀) ⁻¹' ({d.val k₀} : Set ℕ)) :=
      (isOpen_discrete _).preimage (continuous_apply k₀)
    have h2 : IsOpen ((fun f : ℕ → ℕ ↦ f M) ⁻¹' ({0} : Set ℕ)) :=
      (isOpen_discrete _).preimage (continuous_apply M)
    exact h1.inter h2
  have hW_open : IsOpen W := le_baireTop W hW_baire
  have hdW : d ∈ W := ⟨rfl, hdM⟩
  have hW_disj : ∀ n : ℕ, Disjoint W (block n) := fun n ↦ by
    rw [Set.disjoint_left]
    intro x hxW hxb
    by_cases hkn : k₀ < n
    · exact hk₀ (hxW.1.symm.trans (hxb.1 k₀ hkn))
    · have hMn : n ≤ M := le_trans (not_lt.mp hkn) (le_trans (Nat.le_succ k₀) (le_max_right N _))
      have h0M : x.val M = 0 := hxW.2
      rcases hxb.2 M hMn with h1 | h2 <;> omega
  have hW_sub_ref : ∀ S : Set ℝ, W ⊆ refSet S := fun S x hxW ↦
    Or.inl fun hmem ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
      exact Set.disjoint_left.mp (hW_disj n) hxW hn
  have hbasis : (𝓝 d).HasBasis (fun _ : ℕ ↦ True)
      (fun n : ℕ ↦ W ∩ {x : IndepBaire | ∀ k < n, x.val k = d.val k}) := by
    refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
    · obtain ⟨A, hAU, hAo, hdA⟩ := mem_nhds_iff.mp hU
      have hbasic : ∀ {Z : Set IndepBaire}, IsOpen Z → d ∈ Z →
          ∃ V : Set IndepBaire, @IsOpen IndepBaire baireTop V ∧ d ∈ V ∧ W ∩ V ⊆ Z := by
        intro Z hZo hdZ
        change GenerateOpen _ Z at hZo
        induction hZo with
        | basic Z hZ =>
          rcases hZ with hV | ⟨S, rfl⟩
          · exact ⟨Z, hV, hdZ, fun _ hy ↦ hy.2⟩
          · exact ⟨univ, @isOpen_univ _ baireTop, mem_univ d, fun _ hy ↦ hW_sub_ref S hy.1⟩
        | univ => exact ⟨univ, @isOpen_univ _ baireTop, mem_univ d, fun _ _ ↦ mem_univ _⟩
        | inter A B _ _ ihA ihB =>
          obtain ⟨V₁, hV₁, hd₁, hsub₁⟩ := ihA hdZ.1
          obtain ⟨V₂, hV₂, hd₂, hsub₂⟩ := ihB hdZ.2
          exact ⟨V₁ ∩ V₂, @IsOpen.inter _ baireTop _ _ hV₁ hV₂, ⟨hd₁, hd₂⟩,
            fun y hy ↦ ⟨hsub₁ ⟨hy.1, hy.2.1⟩, hsub₂ ⟨hy.1, hy.2.2⟩⟩⟩
        | sUnion K _ ih =>
          obtain ⟨B, hBK, hdB⟩ := hdZ
          obtain ⟨V, hV, hdV, hsub⟩ := ih B hBK hdB
          exact ⟨V, hV, hdV, hsub.trans (subset_sUnion_of_mem hBK)⟩
      obtain ⟨V, hVo, hdV, hWV⟩ := hbasic hAo hdA
      obtain ⟨B, hBo, rfl⟩ := hVo
      have hmem := hBo.mem_nhds hdV
      rw [nhds_pi, Filter.mem_pi] at hmem
      obtain ⟨I, hIfin, t, ht_mem, ht_sub⟩ := hmem
      obtain ⟨n, hn⟩ := hIfin.bddAbove
      refine ⟨n + 1, trivial, fun x hx ↦ hAU (hWV ⟨hx.1, ht_sub fun i hi ↦ ?_⟩)⟩
      have hi' : i < n + 1 := Nat.lt_succ_of_le (hn hi)
      rw [hx.2 i hi']
      exact mem_of_mem_nhds (ht_mem i)
    · refine Filter.mem_of_superset ?_ hn
      have hcyl : @IsOpen IndepBaire baireTop {x : IndepBaire | ∀ k < n, x.val k = d.val k} := by
        refine ⟨{f : ℕ → ℕ | ∀ k < n, f k = d.val k}, ?_, rfl⟩
        have heq : {f : ℕ → ℕ | ∀ k < n, f k = d.val k} =
            ⋂ k ∈ Finset.range n, (fun f : ℕ → ℕ ↦ f k) ⁻¹' {d.val k} := by
          ext f
          simp
        rw [heq]
        exact isOpen_biInter_finset fun k _ ↦
          (isOpen_discrete ({d.val k} : Set ℕ)).preimage (continuous_apply k)
      exact (hW_open.inter (le_baireTop _ hcyl)).mem_nhds ⟨hdW, fun _ _ ↦ rfl⟩
  exact hbasis.isCountablyGenerated

theorem not_cdh : ¬ CountableDenseHomogeneousSpace IndepBaire := by
  intro hcdh
  obtain ⟨h, hh⟩ := hcdh.out denseSet (denseSet \ {zeroPt})
    countable_denseSet (dense_denseSet_diff_zero.mono sdiff_subset)
    (countable_denseSet.mono sdiff_subset) dense_denseSet_diff_zero
  have h0mem : zeroPt ∈ denseSet := eventually_atTop.mpr ⟨0, fun _ _ ↦ rfl⟩
  have hh0 : h zeroPt ∈ denseSet \ {zeroPt} := hh ▸ mem_image_of_mem h h0mem
  have _ : (𝓝 (h zeroPt)).IsCountablyGenerated := isCountablyGenerated_nhds_of_mem_denseSet hh0
  have hmap : Filter.map h.symm (𝓝 (h zeroPt)) = 𝓝 zeroPt := by simp
  have hcg0 : (𝓝 zeroPt).IsCountablyGenerated := hmap ▸ inferInstance
  exact not_isCountablyGenerated_nhds_zero hcg0

end IndepBaire

/-! ### Part 3: `DenseGroupTwoPowC` (`TBE-OP-10417`, `10945`) -/

/-- Indicator function `S ↦ 1` iff `F.filter (· ∈ S) ∈ g` in `Set ℝ → ZMod 2`. -/
noncomputable def traceIndicator (p : IndependentFamilySpace ℝ) : Set ℝ → ZMod 2 := by
  classical
  exact fun S ↦ if p.support.filter (· ∈ S) ∈ p.traces then 1 else 0

/-- The dense additive subgroup `range traceIndicator ⊆ (Set ℝ → ZMod 2)` of cardinality `𝔠`. -/
noncomputable def denseAddSubgroup : AddSubgroup (Set ℝ → ZMod 2) where
  carrier := range traceIndicator
  zero_mem' := ⟨⟨∅, ∅⟩, by
    classical
    funext S
    simp [traceIndicator]⟩
  add_mem' := by
    classical
    rintro _ _ ⟨p₁, rfl⟩ ⟨p₂, rfl⟩
    let F : Finset ℝ := p₁.support ∪ p₂.support
    let g : Finset (Finset ℝ) := F.powerset.filter fun A ↦
      (A.filter (· ∈ p₁.support) ∈ p₁.traces) ≠ (A.filter (· ∈ p₂.support) ∈ p₂.traces)
    refine ⟨⟨F, g⟩, funext fun S ↦ ?_⟩
    simp only [traceIndicator, Pi.add_apply]
    have hpow : F.filter (· ∈ S) ∈ F.powerset := Finset.mem_powerset.mpr (Finset.filter_subset _ _)
    have hf1 : (F.filter (· ∈ S)).filter (· ∈ p₁.support) = p₁.support.filter (· ∈ S) := by
      ext x
      simp only [Finset.mem_filter, F, Finset.mem_union]
      tauto
    have hf2 : (F.filter (· ∈ S)).filter (· ∈ p₂.support) = p₂.support.filter (· ∈ S) := by
      ext x
      simp only [Finset.mem_filter, F, Finset.mem_union]
      tauto
    have hiff : F.filter (· ∈ S) ∈ g ↔
        ((p₁.support.filter (· ∈ S) ∈ p₁.traces) ≠ (p₂.support.filter (· ∈ S) ∈ p₂.traces)) := by
      simp [g, hpow, hf1, hf2]
    have h11 : (1 : ZMod 2) + 1 = 0 := by decide
    by_cases h1 : p₁.support.filter (· ∈ S) ∈ p₁.traces <;>
      by_cases h2 : p₂.support.filter (· ∈ S) ∈ p₂.traces <;>
      simp [hiff, h1, h2, h11]
  neg_mem' := by
    rintro _ ⟨p, rfl⟩
    refine ⟨p, funext fun S ↦ ?_⟩
    have hneg : ∀ a : ZMod 2, -a = a := by decide
    exact (hneg (traceIndicator p S)).symm

/-- The topological group `DenseGroupTwoPowC := denseAddSubgroup`. -/
abbrev DenseGroupTwoPowC : Type := denseAddSubgroup

namespace DenseGroupTwoPowC

/-- Discrete topology on `ZMod 2`. -/
local instance instTopologicalSpaceZMod2 : TopologicalSpace (ZMod 2) := ⊥

/-- Discrete topology instance for `ZMod 2`. -/
local instance instDiscreteTopologyZMod2 : DiscreteTopology (ZMod 2) := ⟨rfl⟩

/-- Subspace topology on `DenseGroupTwoPowC ⊆ (Set ℝ → ZMod 2)`. -/
noncomputable instance instTopologicalSpace : TopologicalSpace DenseGroupTwoPowC :=
  inferInstanceAs (TopologicalSpace {f : Set ℝ → ZMod 2 // f ∈ denseAddSubgroup})

theorem admitsGroup : AdmitsTopologicalGroupStructure DenseGroupTwoPowC := by
  have _ : IsTopologicalAddGroup (ZMod 2) := ⟨⟩
  have _ : IsTopologicalAddGroup (Set ℝ → ZMod 2) := inferInstance
  have _ : IsTopologicalAddGroup DenseGroupTwoPowC := inferInstance
  let instGrp : Group DenseGroupTwoPowC :=
    { mul := (· + ·)
      mul_assoc := add_assoc
      one := 0
      one_mul := zero_add
      mul_one := add_zero
      inv := (- ·)
      inv_mul_cancel := neg_add_cancel }
  have htg : @IsTopologicalGroup DenseGroupTwoPowC _ instGrp :=
    @IsTopologicalGroup.mk DenseGroupTwoPowC _ instGrp ⟨continuous_add⟩ ⟨continuous_neg⟩
  exact ⟨⟨instGrp, htg⟩⟩

theorem homogeneousSpace : HomogeneousSpace DenseGroupTwoPowC := by
  have _ : IsTopologicalAddGroup (ZMod 2) := ⟨⟩
  have _ : IsTopologicalAddGroup (Set ℝ → ZMod 2) := inferInstance
  have _ : IsTopologicalAddGroup DenseGroupTwoPowC := inferInstance
  refine ⟨fun x y ↦ ?_⟩
  exact ⟨Homeomorph.addRight (y - x), by simp⟩

theorem mk_eq_continuum : #DenseGroupTwoPowC = 𝔠 := by
  apply le_antisymm
  · have hle : #DenseGroupTwoPowC ≤ #(IndependentFamilySpace ℝ) :=
      Cardinal.mk_range_le (f := traceIndicator)
    exact hle.trans (by rw [IndependentFamilySpace.mk_eq ℝ, Cardinal.mk_real])
  · let emb : ℝ → DenseGroupTwoPowC := fun r ↦
      ⟨traceIndicator ⟨{r}, {{r}}⟩, ⟨⟨{r}, {{r}}⟩, rfl⟩⟩
    have hinj : Function.Injective emb := fun r₁ r₂ heq ↦ by
      classical
      have hval := congrArg (fun f : DenseGroupTwoPowC ↦ f.val {r₁}) heq
      by_contra hne
      have h1 : traceIndicator ⟨{r₁}, {{r₁}}⟩ {r₁} = 1 := by
        simp [traceIndicator]
      have h2 : traceIndicator ⟨{r₂}, {{r₂}}⟩ {r₁} = 0 := by
        simp [traceIndicator, Ne.symm hne]
      change traceIndicator ⟨{r₁}, {{r₁}}⟩ {r₁} = traceIndicator ⟨{r₂}, {{r₂}}⟩ {r₁} at hval
      rw [h1, h2] at hval
      exact absurd hval (by decide)
    exact Cardinal.mk_real ▸ Cardinal.mk_le_of_injective hinj

/-- Density of `denseAddSubgroup`: for any finite set `𝒮 : Finset (Set ℝ)` and `T ∉ 𝒮`,
there exists `h ∈ DenseGroupTwoPowC` vanishing on `𝒮` with `h T = 1`. -/
private theorem exists_mem_vanish_and_one (𝒮 : Finset (Set ℝ)) {T : Set ℝ} (hT : T ∉ 𝒮) :
    ∃ h : DenseGroupTwoPowC, (∀ S ∈ 𝒮, h.val S = 0) ∧ h.val T = 1 := by
  classical
  have hsep (S : Set ℝ) (hS : S ∈ 𝒮) : ∃ x : ℝ, ¬ (x ∈ T ↔ x ∈ S) := by
    by_contra hall
    push Not at hall
    exact hT ((Set.ext hall : T = S) ▸ hS)
  choose x hx using hsep
  let F : Finset ℝ := 𝒮.attach.image fun S ↦ x S.val S.property
  let A_T : Finset ℝ := F.filter (· ∈ T)
  let p : IndependentFamilySpace ℝ := ⟨F, {A_T}⟩
  refine ⟨⟨traceIndicator p, ⟨p, rfl⟩⟩, fun S hS ↦ ?_, ?_⟩
  · have hneq : F.filter (· ∈ S) ≠ A_T := by
      intro heq
      have hmemF : x S hS ∈ F := Finset.mem_image.mpr ⟨⟨S, hS⟩, Finset.mem_attach _ _, rfl⟩
      have hiff : x S hS ∈ F.filter (· ∈ S) ↔ x S hS ∈ A_T := by rw [heq]
      simp only [A_T, Finset.mem_filter, hmemF, true_and] at hiff
      exact hx S hS hiff.symm
    simp [traceIndicator, p, hneq]
  · simp [traceIndicator, p, A_T]

theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum DenseGroupTwoPowC := by
  classical
  rintro ⟨B, hB, hBc⟩
  have h1 (b : Set DenseGroupTwoPowC) : ∃ 𝒮 : Finset (Set ℝ),
      b ∈ B → (0 : DenseGroupTwoPowC) ∈ b →
        ∀ h : DenseGroupTwoPowC, (∀ S ∈ 𝒮, h.val S = 0) → h ∈ b := by
    by_cases hb : b ∈ B ∧ (0 : DenseGroupTwoPowC) ∈ b
    · obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp (hB.isOpen hb.1)
      have h0V : (0 : Set ℝ → ZMod 2) ∈ V := by
        rw [← hVeq] at hb
        exact hb.2
      have hmem := hVo.mem_nhds h0V
      rw [nhds_pi, Filter.mem_pi] at hmem
      obtain ⟨I, hIfin, t, ht_mem, ht_sub⟩ := hmem
      refine ⟨hIfin.toFinset, fun _ _ h hh ↦ ?_⟩
      rw [← hVeq]
      apply ht_sub
      intro S hSI
      have h0S : h.val S = 0 := hh S (hIfin.mem_toFinset.mpr hSI)
      rw [h0S]
      exact mem_of_mem_nhds (ht_mem S)
    · exact ⟨∅, fun hbB h0 ↦ (hb ⟨hbB, h0⟩).elim⟩
  choose 𝒮 h𝒮 using h1
  have hcover : (univ : Set (Set ℝ)) ⊆ ⋃ b : B, (𝒮 b : Set (Set ℝ)) := by
    intro T _
    let U_T : Set DenseGroupTwoPowC := {h | h.val T = 0}
    have hUT_open : IsOpen U_T := by
      change IsOpen (((fun p : Set ℝ → ZMod 2 ↦ p T) ∘ Subtype.val) ⁻¹' ({0} : Set (ZMod 2)))
      exact (isOpen_discrete ({0} : Set (ZMod 2))).preimage
        ((continuous_apply T).comp continuous_subtypeVal)
    have h0UT : (0 : DenseGroupTwoPowC) ∈ U_T := rfl
    obtain ⟨b, hbB, h0b, hbUT⟩ := hB.exists_subset_of_mem_open h0UT hUT_open
    refine mem_iUnion.mpr ⟨⟨b, hbB⟩, ?_⟩
    by_contra hT
    obtain ⟨h, hhS, hhT⟩ := exists_mem_vanish_and_one (𝒮 b) (T := T) (by simpa using hT)
    have h0 : h.val T = 0 := hbUT (h𝒮 b hbB h0b h hhS)
    rw [h0] at hhT
    exact absurd hhT (by decide)
  have hle : #(Set ℝ) ≤ 𝔠 :=
    calc
      #(Set ℝ) = #(univ : Set (Set ℝ)) := Cardinal.mk_univ.symm
      _ ≤ #(⋃ b : B, (𝒮 b : Set (Set ℝ))) := Cardinal.mk_le_mk_of_subset hcover
      _ ≤ #B * ⨆ b : B, #(𝒮 b : Set (Set ℝ)) := Cardinal.mk_iUnion_le _
      _ ≤ 𝔠 * ℵ₀ := mul_le_mul' hBc
          (ciSup_le' fun b ↦ (Finset.finite_toSet (𝒮 b)).lt_aleph0.le)
      _ = 𝔠 := Cardinal.continuum_mul_aleph0
  have hgt : 𝔠 < #(Set ℝ) := by
    rw [Cardinal.mk_set, Cardinal.mk_real]
    exact Cardinal.cantor 𝔠
  exact not_lt_of_ge hle hgt

end DenseGroupTwoPowC

/-! ### Part 4: Resolution of all 6 `Curated100` open problems -/

/-- `TBE-OP-7312`: `GapLots` is a countably compact LOTS that is not locally compact. -/
theorem op7312 : Curated100Frontier7312 :=
  ⟨GapLots, inferInstance, GapLots.countablyCompactSpace, ⟨inferInstance, inferInstance⟩,
    GapLots.not_locallyCompactSpace⟩

/-- `TBE-OP-10034`: `IndepBaire` is separable, submetrizable, and has weight `> 𝔠`. -/
theorem op10034 : Curated100Frontier10034 :=
  ⟨IndepBaire, inferInstance, IndepBaire.separableSpace, IndepBaire.submetrizableSpace,
    IndepBaire.not_weightAtMostContinuum⟩

/-- `TBE-OP-10249`: `IndepBaire` is submetrizable, not CDH, and has weight `> 𝔠`. -/
theorem op10249 : Curated100Frontier10249 :=
  ⟨IndepBaire, inferInstance, IndepBaire.submetrizableSpace, IndepBaire.not_cdh,
    IndepBaire.not_weightAtMostContinuum⟩

/-- `TBE-OP-10417`: `DenseGroupTwoPowC` is a topological group of size `𝔠` and weight `> 𝔠`. -/
theorem op10417 : Curated100Frontier10417 :=
  ⟨DenseGroupTwoPowC, inferInstance, DenseGroupTwoPowC.admitsGroup,
    DenseGroupTwoPowC.mk_eq_continuum, DenseGroupTwoPowC.not_weightAtMostContinuum⟩

/-- `TBE-OP-10432`: `IndepBaire` is CCC, submetrizable, and has weight `> 𝔠`. -/
theorem op10432 : Curated100Frontier10432 :=
  ⟨IndepBaire, inferInstance, IndepBaire.ccc, IndepBaire.submetrizableSpace,
    IndepBaire.not_weightAtMostContinuum⟩

/-- `TBE-OP-10945`: `DenseGroupTwoPowC` is homogeneous of size `𝔠` and weight `> 𝔠`. -/
theorem op10945 : Curated100Frontier10945 :=
  ⟨DenseGroupTwoPowC, inferInstance, DenseGroupTwoPowC.mk_eq_continuum,
    DenseGroupTwoPowC.homogeneousSpace, DenseGroupTwoPowC.not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesCCLotsIndep
