/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ConsolidatedPart02
public import TopologyByExample.Cardinals.ConsolidatedPart05
public import TopologyByExample.Cardinals.ConsolidatedPart06
public import TopologyByExample.Crosswalk.AssertDecl

/-!
# Kernel-checked ZFC, CH, GCH, and conditional witnesses for the Classic Six classification

For subsequent improvements and the simultaneous classification, see `CoreCoverage`
and `RankSums`. This module builds disjoint-sum witness evaluators over our parameterized
infinite Hausdorff families (`SpacesCore`, `SpacesAdvanced`, `SpacesFrontier`, `SpacesGchCore`,
`SpacesGchSuccessors`, and `SpacesGchFrontier`), verifying:

* **277 distinct ZFC witnesses** (`realisedRows_ncard_ge_zfc`), comprising `235` Beth-chain,
  `15` singular-`ω` Baire-chain, `14` singular strong-limit apex-chain, `10` successor-chain, and
  `3` singular-successor recipes, all lying inside the `304`-element GCH core (`91.1%` coverage in
  pure ZFC; `zfcWitnessRanks_summary`).
* **2 additional CH witnesses** (`chExtraRanks_realised`), bringing ZFC + CH coverage to **279 /
  304 (`91.8%`)** (`realisedRows_ncard_ge_of_ch`).
* **7 additional GCH witnesses** (`gchExtraRanks_realised`), bringing ZFC + GCH coverage to
  **286 / 304 (`94.1%`)** (`realisedRows_ncard_ge_of_gch`).
* **4 Bucket B witnesses under `GCH ∧ ExistsHigherSouslinTrees123`** (`bucketBRanks_realised`),
  raising verified coverage to **290 / 304 (`95.4%`)**
  (`realisedRows_ncard_ge_of_gch_higherSouslin`), with the hypothesis certified consistent with ZFC
  (`gchAndHigherSouslinTrees123ConsistentWithZFC`).
* **2 Bucket D witnesses under `CH ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness`**
  (`bucketDRanks_realised`), raising ZFC + GCH coverage to **288 / 304 (`94.7%`)**
  (`realisedRows_ncard_ge_of_gch_bucketD`), with
  `GCH ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness` certified consistent with ZFC
  (`gchAndBucketDWitnessesConsistentWithZFC`).
* **Combined Buckets B + D bound**: **292 / 304 (`96.1%`)**
  (`realisedRows_ncard_ge_of_gch_bucketsBD`), leaving 12 GCH-core frontier profiles
  (Buckets A and C).
* **677 distinct conditional gap-profile witnesses** under `ℵ₆ < 𝔠`
  (`condWitnessRanks_realised`), comprising `672` Beth-chain gap recipes and `5` singular-`ω` gap
  recipes, boosting total realised profiles to at least `954`
  (`realisedRows_ncard_ge_of_alephOmega_le_continuum`).
* **677 pairs of implications under opposing hypotheses** (`strict_independence_677_profiles`):
  every one of the `677` gap profiles is realised by an explicit infinite Hausdorff space under
  `ℵ₆ < 𝔠` (which holds in the Cohen model `L[Add(ω, ℵ_ω)]`) and refuted for all infinite
  Hausdorff spaces under `CH` (`𝔠 = ℵ₁`).

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal

namespace TopologyByExample.Cardinals

/-! ### Strict cardinal chains: Beth, singular `ℶ_ω`, and `ℵ₆ < 𝔠` chains -/

/-- The ZFC Beth chain starting at `ℵ₀`: `bethChain 0 = ℵ₀`, `bethChain (k + 1) = 2 ^ bethChain k`.
In particular `bethChain 1 = 𝔠`. -/
noncomputable def bethChain : Nat → Cardinal.{0}
  | 0 => (ℵ₀ : Cardinal.{0})
  | k + 1 => (2 : Cardinal.{0}) ^ bethChain k

theorem bethChain_zero : bethChain 0 = (ℵ₀ : Cardinal.{0}) := rfl

theorem bethChain_one : bethChain 1 = (𝔠 : Cardinal.{0}) := Cardinal.two_power_aleph0

theorem bethChain_succ (k : Nat) : bethChain (k + 1) = (2 : Cardinal.{0}) ^ bethChain k := rfl

theorem bethChain_strictMono : StrictMono bethChain :=
  strictMono_nat_of_lt_succ fun k ↦ Cardinal.cantor (bethChain k)

theorem aleph0_le_bethChain (k : Nat) : (ℵ₀ : Cardinal.{0}) ≤ bethChain k :=
  bethChain_strictMono.monotone (Nat.zero_le k)

/-- The ZFC singular-cofinality chain:
`0 ↦ ℵ₀`, `1 ↦ 𝔠`, `2 ↦ 2 ^ 𝔠`, `3 ↦ ℶ_ω`, `4 ↦ ℶ_ω ^ ℵ₀` (extended by `2 ^ _` above). -/
noncomputable def singChain : Nat → Cardinal.{0}
  | 0 => (ℵ₀ : Cardinal.{0})
  | 1 => (𝔠 : Cardinal.{0})
  | 2 => (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})
  | 3 => bethOmega
  | 4 => bethOmega ^ (ℵ₀ : Cardinal.{0})
  | n + 5 => (2 : Cardinal.{0}) ^ singChain (n + 4)

theorem singChain_strictMono : StrictMono singChain := by
  refine strictMono_nat_of_lt_succ fun k ↦ ?_
  match k with
  | 0 => exact Cardinal.aleph0_lt_continuum
  | 1 => exact Cardinal.cantor (𝔠 : Cardinal.{0})
  | 2 =>
    have h2 : bethSeq 2 = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
      simp [bethSeq, Cardinal.two_power_aleph0]
    change (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) < bethOmega
    rw [← h2]
    exact bethSeq_lt_bethOmega 2
  | 3 => exact bethOmega_lt_pow_aleph0
  | n + 4 => exact Cardinal.cantor (singChain (n + 4))

theorem aleph0_le_singChain (k : Nat) : (ℵ₀ : Cardinal.{0}) ≤ singChain k :=
  singChain_strictMono.monotone (Nat.zero_le k)

/-- The ZFC singular strong-limit apex chain:
`0 ↦ ℵ₀`, `1 ↦ 𝔠`, `2 ↦ 2 ^ 𝔠`, `3 ↦ ℶ_ω`, `4 ↦ 2 ^ ℶ_ω`, `5 ↦ 2 ^ (2 ^ ℶ_ω)`,
`6 ↦ ℶ_{ω·2}`, `7 ↦ 2 ^ ℶ_{ω·2}`, `8 ↦ 2 ^ (2 ^ ℶ_{ω·2})` (extended by `2 ^ _` above). -/
noncomputable def singApexChain : Nat → Cardinal.{0}
  | 0 => (ℵ₀ : Cardinal.{0})
  | 1 => (𝔠 : Cardinal.{0})
  | 2 => (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})
  | 3 => bethOmega
  | 4 => (2 : Cardinal.{0}) ^ bethOmega
  | 5 => (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ bethOmega)
  | 6 => bethOmega2
  | 7 => (2 : Cardinal.{0}) ^ bethOmega2
  | 8 => (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ bethOmega2)
  | n + 9 => (2 : Cardinal.{0}) ^ singApexChain (n + 8)

theorem singApexChain_strictMono : StrictMono singApexChain := by
  refine strictMono_nat_of_lt_succ fun k ↦ ?_
  match k with
  | 0 => exact Cardinal.aleph0_lt_continuum
  | 1 => exact Cardinal.cantor (𝔠 : Cardinal.{0})
  | 2 =>
    have h2 : bethSeq 2 = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
      simp [bethSeq, Cardinal.two_power_aleph0]
    change (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) < bethOmega
    rw [← h2]
    exact bethSeq_lt_bethOmega 2
  | 3 => exact Cardinal.cantor bethOmega
  | 4 => exact Cardinal.cantor _
  | 5 => exact two_pow_two_pow_bethOmega_lt_bethOmega2
  | 6 => exact Cardinal.cantor bethOmega2
  | 7 => exact Cardinal.cantor _
  | n + 8 => exact Cardinal.cantor (singApexChain (n + 8))

theorem aleph0_le_singApexChain (k : Nat) : (ℵ₀ : Cardinal.{0}) ≤ singApexChain k :=
  singApexChain_strictMono.monotone (Nat.zero_le k)

/-- The ZFC successor chain above `𝔠`: `0 ↦ ℵ₀`, `1 ↦ 𝔠`,
`k + 2 ↦ Order.succ (succChain (k + 1))`. -/
noncomputable def succChain : Nat → Cardinal.{0}
  | 0 => (ℵ₀ : Cardinal.{0})
  | 1 => (𝔠 : Cardinal.{0})
  | k + 2 => Order.succ (succChain (k + 1))

theorem succChain_strictMono : StrictMono succChain := by
  refine strictMono_nat_of_lt_succ fun k ↦ ?_
  match k with
  | 0 => exact Cardinal.aleph0_lt_continuum
  | k + 1 => exact Order.lt_succ (succChain (k + 1))

theorem aleph0_le_succChain (k : Nat) : (ℵ₀ : Cardinal.{0}) ≤ succChain k :=
  succChain_strictMono.monotone (Nat.zero_le k)

/-- The ZFC singular-successor chain:
`0 ↦ ℵ₀`, `1 ↦ 𝔠`, `2 ↦ 2 ^ 𝔠`, `3 ↦ ℶ_ω`, `4 ↦ Order.succ ℶ_ω` (extended by `Order.succ` above). -/
noncomputable def singSuccChain : Nat → Cardinal.{0}
  | 0 => (ℵ₀ : Cardinal.{0})
  | 1 => (𝔠 : Cardinal.{0})
  | 2 => (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})
  | 3 => bethOmega
  | k + 4 => Order.succ (singSuccChain (k + 3))

theorem singSuccChain_strictMono : StrictMono singSuccChain := by
  refine strictMono_nat_of_lt_succ fun k ↦ ?_
  match k with
  | 0 => exact Cardinal.aleph0_lt_continuum
  | 1 => exact Cardinal.cantor (𝔠 : Cardinal.{0})
  | 2 =>
    have h2 : bethSeq 2 = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
      simp [bethSeq, Cardinal.two_power_aleph0]
    change (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) < bethOmega
    rw [← h2]
    exact bethSeq_lt_bethOmega 2
  | k + 3 => exact Order.lt_succ (singSuccChain (k + 3))

theorem aleph0_le_singSuccChain (k : Nat) : (ℵ₀ : Cardinal.{0}) ≤ singSuccChain k :=
  singSuccChain_strictMono.monotone (Nat.zero_le k)

/-- The 12-level strict cardinal chain available under `ℵ₆ < 𝔠`:
`0 ↦ ℵ₀`, `1..6 ↦ ℵ₁..ℵ₆`, and `n + 7 ↦ bethChain (n + 1)` (`7 ↦ 𝔠`, `8 ↦ 2 ^ 𝔠`, ...). -/
noncomputable def condChain : Nat → Cardinal.{0}
  | 0 => (ℵ₀ : Cardinal.{0})
  | 1 => Cardinal.aleph.{0} 1
  | 2 => Cardinal.aleph.{0} 2
  | 3 => Cardinal.aleph.{0} 3
  | 4 => Cardinal.aleph.{0} 4
  | 5 => Cardinal.aleph.{0} 5
  | 6 => Cardinal.aleph.{0} 6
  | n + 7 => bethChain (n + 1)

theorem condChain_zero : condChain 0 = (ℵ₀ : Cardinal.{0}) := rfl

theorem condChain_seven : condChain 7 = (𝔠 : Cardinal.{0}) := bethChain_one

/-- Index of `bethChain b` inside `condChain`: `0 ↦ 0` and `b + 1 ↦ b + 7`. -/
def condBethIdx : Nat → Nat
  | 0 => 0
  | b + 1 => b + 7

theorem condChain_condBethIdx (b : Nat) : condChain (condBethIdx b) = bethChain b := by
  cases b <;> rfl

theorem condChain_strictMono (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0})) :
    StrictMono condChain := by
  refine strictMono_nat_of_lt_succ fun k ↦ ?_
  match k with
  | 0 =>
    change (ℵ₀ : Cardinal.{0}) < Cardinal.aleph.{0} 1
    rw [← Cardinal.aleph_zero]
    exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast Nat.zero_lt_one)
  | 1 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast (by omega : (1 : Nat) < 2))
  | 2 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast (by omega : (2 : Nat) < 3))
  | 3 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast (by omega : (3 : Nat) < 4))
  | 4 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast (by omega : (4 : Nat) < 5))
  | 5 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast (by omega : (5 : Nat) < 6))
  | 6 =>
    change Cardinal.aleph.{0} 6 < bethChain 1
    rw [bethChain_one]
    exact h
  | n + 7 =>
    exact Cardinal.cantor (bethChain (n + 1))

theorem aleph0_le_condChain (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    (k : Nat) : (ℵ₀ : Cardinal.{0}) ≤ condChain k :=
  (condChain_strictMono h).monotone (Nat.zero_le k)

theorem condChain_le_continuum (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    {k : Nat} (hk : k ≤ 7) : condChain k ≤ (𝔠 : Cardinal.{0}) := by
  simpa [condChain_seven] using (condChain_strictMono h).monotone hk

/-- The 5-level conditional singular-`ω` chain under `ℵ₆ < 𝔠`:
`0 ↦ ℵ₀`, `1 ↦ ℵ₁`, `2 ↦ 𝔠`, `3 ↦ ℶ_ω`, `4 ↦ ℶ_ω ^ ℵ₀`. -/
noncomputable def condSingChain : Nat → Cardinal.{0}
  | 0 => (ℵ₀ : Cardinal.{0})
  | 1 => Cardinal.aleph.{0} 1
  | 2 => (𝔠 : Cardinal.{0})
  | 3 => bethOmega
  | 4 => bethOmega ^ (ℵ₀ : Cardinal.{0})
  | n + 5 => (2 : Cardinal.{0}) ^ condSingChain (n + 4)

theorem condSingChain_strictMono (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0})) :
    StrictMono condSingChain := by
  refine strictMono_nat_of_lt_succ fun k ↦ ?_
  match k with
  | 0 =>
    change (ℵ₀ : Cardinal.{0}) < Cardinal.aleph.{0} 1
    rw [← Cardinal.aleph_zero]
    exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast Nat.zero_lt_one)
  | 1 =>
    exact lt_trans (Cardinal.aleph_lt_aleph.mpr (by norm_num)) h
  | 2 =>
    have h1 : bethSeq 1 = (𝔠 : Cardinal.{0}) := Cardinal.two_power_aleph0
    change (𝔠 : Cardinal.{0}) < bethOmega
    rw [← h1]
    exact bethSeq_lt_bethOmega 1
  | 3 => exact bethOmega_lt_pow_aleph0
  | n + 4 => exact Cardinal.cantor (condSingChain (n + 4))

/-! ### Computable dense rank of a `Nat`-valued 8-tuple -/

/-- Fast kernel-friendly deduplication of a small list of `Nat`s using primitive `Nat.beq`. -/
def natDedup : List Nat → List Nat
  | [] => []
  | a :: t =>
    let rest := natDedup t
    if rest.any (Nat.beq a) then rest else a :: rest

private theorem mem_natDedup (x : Nat) : ∀ l : List Nat, x ∈ natDedup l ↔ x ∈ l
  | [] => Iff.rfl
  | a :: t => by
    simp only [natDedup]
    split
    · rename_i h
      rw [mem_natDedup x t, List.mem_cons]
      have ha : a ∈ natDedup t := by
        obtain ⟨y, hy, hxy⟩ := List.any_eq_true.mp h
        exact (Nat.beq_eq.mp hxy) ▸ hy
      exact ⟨Or.inr, fun hx ↦ hx.elim (fun hxa ↦ hxa ▸ (mem_natDedup a t).mp ha) id⟩
    · simp only [List.mem_cons, mem_natDedup x t]

private theorem nodup_natDedup : ∀ l : List Nat, (natDedup l).Nodup
  | [] => List.nodup_nil
  | a :: t => by
    simp only [natDedup]
    split
    · exact nodup_natDedup t
    · rename_i h
      refine List.nodup_cons.mpr ⟨fun ha ↦ h ?_, nodup_natDedup t⟩
      exact List.any_eq_true.mpr ⟨a, ha, Nat.beq_refl a⟩

/-- Fast count of elements strictly less than `x` using primitive `Nat.blt`. -/
def countNatLt (x : Nat) : List Nat → Nat
  | [] => 0
  | a :: t => if Nat.blt a x then countNatLt x t + 1 else countNatLt x t

private theorem countNatLt_eq_filter_length (x : Nat) : ∀ l : List Nat,
    countNatLt x l = (l.filter (· < x)).length
  | [] => rfl
  | a :: t => by
    simp only [countNatLt, List.filter_cons]
    by_cases h : a < x
    · simp [h, Nat.blt_eq.mpr h, countNatLt_eq_filter_length x t]
    · have hf : Nat.blt a x = false :=
        Bool.eq_false_iff.mpr fun hb ↦ h (Nat.blt_eq.mp hb)
      simp [h, hf, countNatLt_eq_filter_length x t]

/-- Computable dense rank of a single coordinate inside a `Nat`-valued 8-tuple. -/
def denseRankNatCoord (f : Fin 8 → Nat) (i : Fin 8) : Nat :=
  let vals : List Nat := [f 0, f 1, f 2, f 3, f 4, f 5, f 6, f 7]
  countNatLt (f i) (natDedup vals)

/-- Computable `Rank8` of a `Nat`-valued 8-tuple, evaluating `f` and deduplicating once. -/
def denseRankNat8 (f : Fin 8 → Nat) : Rank8 :=
  let v0 := f 0
  let v1 := f 1
  let v2 := f 2
  let v3 := f 3
  let v4 := f 4
  let v5 := f 5
  let v6 := f 6
  let v7 := f 7
  let u := natDedup [v0, v1, v2, v3, v4, v5, v6, v7]
  ⟨countNatLt v0 u, countNatLt v1 u, countNatLt v2 u, countNatLt v3 u,
   countNatLt v4 u, countNatLt v5 u, countNatLt v6 u, countNatLt v7 u⟩

/-- Composing a `Nat`-valued 8-tuple with any strictly monotone chain `g : Nat → Cardinal`
computes `denseRank8` purely from `Nat` comparisons. -/
theorem denseRank8_comp_strictMono {g : Nat → Cardinal.{0}} (hg : StrictMono g)
    (f : Fin 8 → Nat) :
    denseRank8 (fun i ↦ g (f i)) = denseRankNat8 f := by
  have hcoord : ∀ i : Fin 8, denseRankCoord (fun j ↦ g (f j)) i = denseRankNatCoord f i := by
    intro i
    unfold denseRankCoord denseRankNatCoord
    rw [countNatLt_eq_filter_length]
    let vals : List Nat := [f 0, f 1, f 2, f 3, f 4, f 5, f 6, f 7]
    let filt : List Nat := (natDedup vals).filter (· < f i)
    have hnodup : filt.Nodup := (nodup_natDedup vals).filter _
    have hset : {x ∈ range (fun j : Fin 8 ↦ g (f j)) | x < g (f i)} =
        ((filt.map g).toFinset : Set Cardinal.{0}) := by
      ext x
      simp only [mem_ofPred_eq, mem_range, Finset.mem_coe, List.mem_toFinset, List.mem_map,
        filt, List.mem_filter, mem_natDedup, decide_eq_true_eq]
      constructor
      · rintro ⟨⟨j, rfl⟩, hlt⟩
        refine ⟨f j, ⟨?_, hg.lt_iff_lt.mp hlt⟩, rfl⟩
        fin_cases j <;> simp [vals]
      · rintro ⟨n, ⟨hn, hlt⟩, rfl⟩
        have hmem : ∃ j : Fin 8, f j = n := by
          simp only [vals, List.mem_cons, List.not_mem_nil, or_false] at hn
          rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact ⟨0, rfl⟩
          · exact ⟨1, rfl⟩
          · exact ⟨2, rfl⟩
          · exact ⟨3, rfl⟩
          · exact ⟨4, rfl⟩
          · exact ⟨5, rfl⟩
          · exact ⟨6, rfl⟩
          · exact ⟨7, rfl⟩
        obtain ⟨j, rfl⟩ := hmem
        exact ⟨⟨j, rfl⟩, hg hlt⟩
    rw [hset, Set.ncard_coe_finset,
      List.toFinset_card_of_nodup (hnodup.map hg.injective), List.length_map]
  simp only [denseRank8, denseRankNat8, denseRankNatCoord] at hcoord ⊢
  simp only [hcoord]

/-! ### Linear-time `Nodup` certification via strictly sorted `Rank8.key` -/

/-- Base-8 integer encoding of a `Rank8` (injective on valid ranks whose entries lie in `0..7`). -/
def Rank8.key (r : Rank8) : Nat :=
  (((((((r.a0 * 8 + r.cont) * 8 + r.c) * 8 + r.d) * 8 + r.w) * 8 + r.L) * 8 + r.chi) * 8 + r.card)

/-- Linear-time strict-ascending check on a list of natural numbers. -/
def isStrictlySorted : List Nat → Bool
  | [] => true
  | [_] => true
  | a :: b :: l => Nat.blt a b && isStrictlySorted (b :: l)

theorem lt_of_mem_of_isStrictlySorted : ∀ {a : Nat} {l : List Nat},
    isStrictlySorted (a :: l) = true → ∀ x ∈ l, a < x
  | _, [], _, _, hx => by cases hx
  | a, b :: t, h, x, hx => by
    simp only [isStrictlySorted, Bool.and_eq_true, Nat.blt_eq] at h
    rcases List.mem_cons.mp hx with rfl | hxt
    · exact h.1
    · exact h.1.trans (lt_of_mem_of_isStrictlySorted h.2 x hxt)

theorem nodup_of_isStrictlySorted : ∀ {l : List Nat},
    isStrictlySorted l = true → l.Nodup
  | [], _ => List.nodup_nil
  | [_], _ => List.nodup_singleton _
  | a :: b :: t, h => by
    have htail : isStrictlySorted (b :: t) = true := by
      simp only [isStrictlySorted, Bool.and_eq_true] at h; exact h.2
    refine List.nodup_cons.mpr ⟨fun hmem ↦ ?_, nodup_of_isStrictlySorted htail⟩
    exact Nat.lt_irrefl a (lt_of_mem_of_isStrictlySorted h a hmem)

theorem nodup_of_isStrictlySorted_map {α : Type} (key : α → Nat) (l : List α)
    (h : isStrictlySorted (l.map key) = true) : l.Nodup :=
  List.Nodup.of_map key (nodup_of_isStrictlySorted h)

/-! ### Part 1: ZFC witness evaluators (277 GCH-core profiles) -/

/-- Atomic infinite Hausdorff spaces instantiated on the ZFC Beth chain `bethChain`. -/
inductive ZfcAtom : Type
  | disc (k : Nat)
  | fort (k : Nat)
  | sig0 (k : Nat)
  | cant0
  | cant1
  | cdcube1
  | sorg1
  | niem1
  | adSub1
  | prSub1
  | sepFilter
  | filter (k : Nat)
  | adCant (k : Nat)
  | prCantFort (k : Nat)
  | fortCantNext (k : Nat)
  | sig0CantNext (k : Nat)
  | katFilter (k : Nat)
  | starFanHalf (k : Nat)
  | starFanNext (k : Nat)
  | katDenseSig (k : Nat)
  | sepFilterSig (k : Nat)
  | punctEq (k : Nat)
  | punctNext (k : Nat)
  | apexSig0 (k : Nat)
  | apexFort (k : Nat)
  | apexKatDenseSig (k : Nat)
  | katDenseSubEq (k : Nat)
  | katDenseSubNext (k : Nat)
  | apexDenseOnePtKat (k : Nat)
  | bernBetaN
  deriving DecidableEq, Repr

namespace ZfcAtom

/-- The concrete carrier `Type` of each ZFC atomic space. -/
noncomputable def space : ZfcAtom → Type
  | disc k => DiscreteCard (bethChain k)
  | fort k => FortCard (bethChain k)
  | sig0 k => SigmaZero (bethChain k)
  | cant0 => CantorCube (ℵ₀ : Cardinal.{0})
  | cant1 => CantorCube (𝔠 : Cardinal.{0})
  | cdcube1 => CountableDenseCube (𝔠 : Cardinal.{0}) le_rfl
  | sorg1 => SorgenfreySub (𝔠 : Cardinal.{0}) le_rfl
  | niem1 => NiemytzkiSub (𝔠 : Cardinal.{0}) le_rfl
  | adSub1 => AlexandroffDup (SubspaceCantor (𝔠 : Cardinal.{0}) le_rfl)
  | prSub1 => PixleyRoy (SubspaceCantor (𝔠 : Cardinal.{0}) le_rfl)
  | sepFilter => SeparableFilterSpace
  | filter k => FilterSpace (bethChain k)
  | adCant k => AlexandroffDup (CantorCube (bethChain k))
  | prCantFort k => PixleyRoy (CantorCube (bethChain k)) ⊕ FortCard (bethChain k)
  | fortCantNext k => FortCard (bethChain k) × CantorCube (2 ^ bethChain k)
  | sig0CantNext k => SigmaZero (bethChain k) × CantorCube (2 ^ bethChain k)
  | katFilter k => KatetovDiscrete (bethChain k) ⊕ FilterSpace (bethChain k)
  | starFanHalf k => StarFan (SigmaZero (bethChain k) × CantorCube (bethChain k))
  | starFanNext k => StarFan (SigmaZero (bethChain k) × CantorCube (2 ^ bethChain k))
  | katDenseSig k => KatetovDenseSig (bethChain k)
  | sepFilterSig k => SepFilterSig (bethChain k)
  | punctEq k => PunctureSeq (bethChain k) (bethChain k)
  | punctNext k => PunctureSeq (bethChain k) (2 ^ bethChain k)
  | apexSig0 k =>
      IndepTailApex (SigmaZero (bethChain k)) (sigmaZeroDiscreteWitness (aleph0_le_bethChain k))
  | apexFort k =>
      IndepTailApex (FortCard (bethChain k)) (fortCardDiscreteWitness (aleph0_le_bethChain k))
  | apexKatDenseSig k =>
      IndepTailApex (KatetovDenseSig (bethChain k))
        (katetovDenseSigDiscreteWitness (aleph0_le_bethChain k))
  | katDenseSubEq k => KatetovDenseSub (bethChain k) (bethChain k)
  | katDenseSubNext k => KatetovDenseSub (bethChain k) (2 ^ bethChain k)
  | apexDenseOnePtKat k =>
      IndepTailApex (DenseOnePoint (bethChain k) ⊕ KatetovDenseSub (bethChain k) (bethChain k))
        (denseOnePointSumKatetovWitness (aleph0_le_bethChain k))
  | bernBetaN =>
      IndepTailApex BernsteinBetaN BernsteinBetaN.discreteWitness ⊕
        NiemytzkiSub (𝔠 : Cardinal.{0}) le_rfl

noncomputable instance instTop (a : ZfcAtom) : TopologicalSpace a.space := by
  cases a <;> dsimp only [space] <;> infer_instance

theorem instInf (a : ZfcAtom) : Infinite a.space := by
  cases a with
  | disc k => exact DiscreteCard.infinite (aleph0_le_bethChain k)
  | fort k => exact FortCard.infinite (aleph0_le_bethChain k)
  | sig0 k => exact SigmaZero.infinite (aleph0_le_bethChain k)
  | cant0 => exact CantorCube.infinite le_rfl
  | cant1 => exact CantorCube.infinite Cardinal.aleph0_le_continuum
  | cdcube1 => exact CountableDenseCube.infinite Cardinal.aleph0_le_continuum le_rfl
  | sorg1 => exact SorgenfreySub.infinite le_rfl
  | niem1 => exact NiemytzkiSub.infinite le_rfl
  | adSub1 =>
    have : Infinite (SubspaceCantor (𝔠 : Cardinal.{0}) le_rfl) :=
      SubspaceCantor.infinite Cardinal.aleph0_le_continuum le_rfl
    exact AlexandroffDup.infinite
  | prSub1 =>
    have : Infinite (SubspaceCantor (𝔠 : Cardinal.{0}) le_rfl) :=
      SubspaceCantor.infinite Cardinal.aleph0_le_continuum le_rfl
    exact PixleyRoy.infinite
  | sepFilter => exact SeparableFilterSpace.infinite
  | filter k => exact FilterSpace.infinite (aleph0_le_bethChain k)
  | adCant k =>
    have : Infinite (CantorCube (bethChain k)) := CantorCube.infinite (aleph0_le_bethChain k)
    exact AlexandroffDup.infinite
  | prCantFort k =>
    have : Infinite (CantorCube (bethChain k)) := CantorCube.infinite (aleph0_le_bethChain k)
    have : Infinite (PixleyRoy (CantorCube (bethChain k))) := PixleyRoy.infinite
    exact inferInstanceAs (Infinite (PixleyRoy (CantorCube (bethChain k)) ⊕ FortCard (bethChain k)))
  | fortCantNext k =>
    have : Infinite (FortCard (bethChain k)) := FortCard.infinite (aleph0_le_bethChain k)
    have : Infinite (CantorCube (2 ^ bethChain k)) :=
      CantorCube.infinite ((aleph0_le_bethChain k).trans (Cardinal.cantor _).le)
    exact inferInstanceAs (Infinite (FortCard (bethChain k) × CantorCube (2 ^ bethChain k)))
  | sig0CantNext k =>
    have : Infinite (SigmaZero (bethChain k)) := SigmaZero.infinite (aleph0_le_bethChain k)
    have : Infinite (CantorCube (2 ^ bethChain k)) :=
      CantorCube.infinite ((aleph0_le_bethChain k).trans (Cardinal.cantor _).le)
    exact inferInstanceAs (Infinite (SigmaZero (bethChain k) × CantorCube (2 ^ bethChain k)))
  | katFilter k =>
    have : Infinite (KatetovDiscrete (bethChain k)) :=
      KatetovDiscrete.infinite (aleph0_le_bethChain k)
    exact inferInstanceAs (Infinite (KatetovDiscrete (bethChain k) ⊕ FilterSpace (bethChain k)))
  | starFanHalf k =>
    have : Infinite (SigmaZero (bethChain k)) := SigmaZero.infinite (aleph0_le_bethChain k)
    have : Infinite (CantorCube (bethChain k)) := CantorCube.infinite (aleph0_le_bethChain k)
    exact StarFan.infinite
  | starFanNext k =>
    have : Infinite (SigmaZero (bethChain k)) := SigmaZero.infinite (aleph0_le_bethChain k)
    have : Infinite (CantorCube (2 ^ bethChain k)) :=
      CantorCube.infinite ((aleph0_le_bethChain k).trans (Cardinal.cantor _).le)
    exact StarFan.infinite
  | katDenseSig k => exact KatetovDenseSig.infinite (aleph0_le_bethChain k)
  | sepFilterSig k => exact SepFilterSig.infinite (aleph0_le_bethChain k)
  | punctEq k => exact PunctureSeq.infinite (aleph0_le_bethChain k)
  | punctNext k => exact PunctureSeq.infinite (aleph0_le_bethChain k)
  | apexSig0 _ => exact IndepTailApex.infinite
  | apexFort _ => exact IndepTailApex.infinite
  | apexKatDenseSig _ => exact IndepTailApex.infinite
  | katDenseSubEq k =>
      exact KatetovDenseSub.infinite (aleph0_le_bethChain k) le_rfl (Cardinal.cantor _).le
  | katDenseSubNext k =>
      exact KatetovDenseSub.infinite (aleph0_le_bethChain k) (Cardinal.cantor _).le le_rfl
  | apexDenseOnePtKat _ => exact IndepTailApex.infinite
  | bernBetaN =>
      have : Infinite (NiemytzkiSub (𝔠 : Cardinal.{0}) le_rfl) := NiemytzkiSub.infinite le_rfl
      exact inferInstanceAs
        (Infinite (IndepTailApex BernsteinBetaN BernsteinBetaN.discreteWitness ⊕
          NiemytzkiSub (𝔠 : Cardinal.{0}) le_rfl))

theorem instT2 (a : ZfcAtom) : T2Space a.space := by
  cases a with
  | sepFilterSig k => exact SepFilterSig.t2Space (aleph0_le_bethChain k)
  | _ => dsimp only [space]; infer_instance

/-- The exact Beth-level 6-vector `(c, d, w, L, χ, card)` of each ZFC atom. -/
def vec : ZfcAtom → Fin 6 → Nat
  | disc k => ![k, k, k, k, 0, k]
  | fort k => ![k, k, k, 0, k, k]
  | sig0 k => ![0, k, k, 0, k, k]
  | cant0 => ![0, 0, 0, 0, 0, 1]
  | cant1 => ![0, 0, 1, 0, 1, 2]
  | cdcube1 => ![0, 0, 1, 0, 1, 0]
  | sorg1 => ![0, 0, 1, 0, 0, 1]
  | niem1 => ![0, 0, 1, 1, 0, 1]
  | adSub1 => ![1, 1, 1, 0, 0, 1]
  | prSub1 => ![0, 1, 1, 1, 0, 1]
  | sepFilter => ![0, 0, 2, 1, 2, 1]
  | filter k => ![k, k, k + 1, k, k + 1, k]
  | adCant k => ![k + 1, k + 1, k + 1, 0, k, k + 1]
  | prCantFort k => ![k, k + 1, k + 1, k + 1, k, k + 1]
  | fortCantNext k => ![k, k, k + 1, 0, k + 1, k + 2]
  | sig0CantNext k => ![0, k, k + 1, 0, k + 1, k + 2]
  | katFilter k => ![k, k, k + 2, k + 2, k + 1, k + 2]
  | starFanHalf k => ![0, k, k + 1, 0, k + 1, k + 1]
  | starFanNext k => ![0, k, k + 2, 0, k + 2, k + 2]
  | katDenseSig k => ![0, k, k + 2, k + 2, k + 1, k + 2]
  | sepFilterSig k => ![0, k, k + 2, k + 1, k + 2, k + 1]
  | punctEq k => ![0, k, k + 1, 0, k, k + 1]
  | punctNext k => ![0, k, k + 2, 0, k + 1, k + 2]
  | apexSig0 k => ![0, k, k + 1, 0, k + 1, k]
  | apexFort k => ![k, k, k + 1, 0, k + 1, k]
  | apexKatDenseSig k => ![0, k, k + 3, k + 2, k + 3, k + 2]
  | katDenseSubEq k => ![0, k, k, k, k, k]
  | katDenseSubNext k => ![0, k, k + 1, k + 1, k, k + 1]
  | apexDenseOnePtKat k => ![0, k, k + 2, k, k + 2, k + 1]
  | bernBetaN => ![0, 0, 3, 1, 3, 2]

/-- Soundness: every ZFC atom's `classicSixVec` equals `bethChain ∘ vec`. -/
theorem sound (a : ZfcAtom) : classicSixVec a.space = fun i ↦ bethChain (a.vec i) := by
  cases a with
  | disc k =>
    have hk := aleph0_le_bethChain k
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, bethChain_zero,
        DiscreteCard.cellularity_eq hk, DiscreteCard.density_eq hk, DiscreteCard.weight_eq hk,
        DiscreteCard.lindelofDegree_eq hk, DiscreteCard.character_eq, DiscreteCard.card_eq hk]
  | fort k =>
    have hk := aleph0_le_bethChain k
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, bethChain_zero,
        FortCard.cellularity_eq hk, FortCard.density_eq hk, FortCard.weight_eq hk,
        FortCard.lindelofDegree_eq, FortCard.character_eq hk, FortCard.card_eq hk]
  | sig0 k =>
    have hk := aleph0_le_bethChain k
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, bethChain_zero,
        SigmaZero.cellularity_eq, SigmaZero.density_eq hk, SigmaZero.weight_eq hk,
        SigmaZero.lindelofDegree_eq, SigmaZero.character_eq hk, SigmaZero.card_eq hk]
  | cant0 =>
    have hd : density (CantorCube (ℵ₀ : Cardinal.{0})) = (ℵ₀ : Cardinal.{0}) :=
      le_antisymm ((density_le_weight _).trans (CantorCube.weight_eq le_rfl).le)
        (aleph0_le_density _)
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, bethChain_zero, bethChain_one, Cardinal.two_power_aleph0,
        CantorCube.cellularity_eq, hd, CantorCube.weight_eq le_rfl,
        CantorCube.lindelofDegree_eq, CantorCube.character_eq le_rfl, CantorCube.card_eq le_rfl]
  | cant1 =>
    have hc : (ℵ₀ : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_le_continuum
    have hb2 : bethChain 2 = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
      rw [bethChain_succ, bethChain_one]
    have hd : density (CantorCube (𝔠 : Cardinal.{0})) = (ℵ₀ : Cardinal.{0}) :=
      le_antisymm
        (CantorCube.density_le_of_le_two_pow le_rfl Cardinal.two_power_aleph0.ge)
        (aleph0_le_density _)
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, bethChain_zero, bethChain_one, hb2,
        CantorCube.cellularity_eq, hd, CantorCube.weight_eq hc,
        CantorCube.lindelofDegree_eq, CantorCube.character_eq hc, CantorCube.card_eq hc]
  | cdcube1 =>
    have hc : (ℵ₀ : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_le_continuum
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, bethChain_zero, bethChain_one,
        CountableDenseCube.cellularity_eq le_rfl, CountableDenseCube.density_eq le_rfl,
        CountableDenseCube.weight_eq hc le_rfl, CountableDenseCube.lindelofDegree_eq le_rfl,
        CountableDenseCube.character_eq hc le_rfl, CountableDenseCube.card_eq le_rfl]
  | sorg1 =>
    have hc : (ℵ₀ : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_le_continuum
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, bethChain_zero, bethChain_one,
        SorgenfreySub.cellularity_eq le_rfl, SorgenfreySub.density_eq le_rfl,
        SorgenfreySub.weight_eq hc le_rfl, SorgenfreySub.lindelofDegree_eq le_rfl,
        SorgenfreySub.character_eq le_rfl, SorgenfreySub.card_eq hc le_rfl]
  | niem1 =>
    have hc : (ℵ₀ : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_le_continuum
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, bethChain_zero, bethChain_one,
        NiemytzkiSub.cellularity_eq le_rfl, NiemytzkiSub.density_eq le_rfl,
        NiemytzkiSub.weight_eq hc le_rfl, NiemytzkiSub.lindelofDegree_eq hc le_rfl,
        NiemytzkiSub.character_eq le_rfl, NiemytzkiSub.card_eq hc le_rfl]
  | adSub1 =>
    have h := classicSixVec_alexandroffDup_subspaceCantor Cardinal.aleph0_le_continuum le_rfl
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_one] using hi
  | prSub1 =>
    have h := classicSixVec_pixleyRoy_subspaceCantor Cardinal.aleph0_le_continuum le_rfl
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_one] using hi
  | sepFilter =>
    have hb2 : bethChain 2 = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
      rw [bethChain_succ, bethChain_one]
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, bethChain_zero, bethChain_one, hb2,
        SeparableFilterSpace.cellularity_eq, SeparableFilterSpace.density_eq,
        SeparableFilterSpace.weight_eq, SeparableFilterSpace.lindelofDegree_eq,
        SeparableFilterSpace.character_eq, SeparableFilterSpace.card_eq]
  | filter k =>
    have hk := aleph0_le_bethChain k
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, bethChain_succ,
        FilterSpace.cellularity_eq hk, FilterSpace.density_eq hk, FilterSpace.weight_eq hk,
        FilterSpace.lindelofDegree_eq hk, FilterSpace.character_eq hk, FilterSpace.card_eq hk]
  | adCant k =>
    have h := classicSixVec_alexandroffDup_cantor (aleph0_le_bethChain k)
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | prCantFort k =>
    have h := classicSixVec_pixleyRoy_cantor_sum_fort (aleph0_le_bethChain k)
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_succ] using hi
  | fortCantNext k =>
    have h := classicSixVec_fort_prod_cantorTwoPow (aleph0_le_bethChain k)
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | sig0CantNext k =>
    have hk := aleph0_le_bethChain k
    have h := classicSixVec_sigmaZero_prod_cantor hk (Cardinal.cantor (bethChain k)).le le_rfl
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | katFilter k =>
    have h := classicSixVec_katetov_sum_filter (aleph0_le_bethChain k)
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_succ] using hi
  | starFanHalf k =>
    have hk := aleph0_le_bethChain k
    have h := classicSixVec_starFan_sigmaZero_prod_cantor hk le_rfl (Cardinal.cantor _).le
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | starFanNext k =>
    have hk := aleph0_le_bethChain k
    have h := classicSixVec_starFan_sigmaZero_prod_cantor hk (Cardinal.cantor _).le le_rfl
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | katDenseSig k =>
    have h := classicSixVec_katetovDenseSig (aleph0_le_bethChain k)
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | sepFilterSig k =>
    have h := classicSixVec_sepFilterSig (aleph0_le_bethChain k)
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | punctEq k =>
    have h := classicSixVec_punctureSeq (aleph0_le_bethChain k) le_rfl (Cardinal.cantor _).le
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | punctNext k =>
    have h := classicSixVec_punctureSeq (aleph0_le_bethChain k) (Cardinal.cantor _).le le_rfl
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | apexSig0 k =>
    have h := classicSixVec_indepTailApex_sigmaZero (aleph0_le_bethChain k)
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | apexFort k =>
    have h := classicSixVec_indepTailApex_fortCard (aleph0_le_bethChain k)
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | apexKatDenseSig k =>
    have h := classicSixVec_indepTailApex_katetovDenseSig (aleph0_le_bethChain k)
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | katDenseSubEq k =>
    have h := classicSixVec_katetovDenseSub (aleph0_le_bethChain k) le_rfl (Cardinal.cantor _).le
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | katDenseSubNext k =>
    have h := classicSixVec_katetovDenseSub (aleph0_le_bethChain k) (Cardinal.cantor _).le le_rfl
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | apexDenseOnePtKat k =>
    have h := classicSixVec_indepTailApex_denseOnePoint_sum_katetov (aleph0_le_bethChain k)
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | bernBetaN =>
    have hb2 : bethChain 2 = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
      rw [bethChain_succ, bethChain_one]
    have hb3 : bethChain 3 = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})) := by
      rw [bethChain_succ, hb2]
    have h := classicSixVec_bernsteinBetaN_apex_sum_niemytzki
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_one, hb2, hb3] using hi

end ZfcAtom

/-- Disjoint sum of a non-empty list of `ZfcAtom` spaces. -/
noncomputable def evalZfcSpace : ZfcAtom → List ZfcAtom → Type
  | a, [] => a.space
  | a, b :: l => a.space ⊕ evalZfcSpace b l

noncomputable instance instTopEvalZfc (a : ZfcAtom) (l : List ZfcAtom) :
    TopologicalSpace (evalZfcSpace a l) := by
  induction l generalizing a with
  | nil => exact ZfcAtom.instTop a
  | cons b t ih =>
    letI := ZfcAtom.instTop a
    letI := ih b
    exact inferInstanceAs (TopologicalSpace (a.space ⊕ evalZfcSpace b t))

theorem instInfEvalZfc (a : ZfcAtom) (l : List ZfcAtom) : Infinite (evalZfcSpace a l) := by
  cases l with
  | nil => exact ZfcAtom.instInf a
  | cons b t =>
    have : Infinite a.space := ZfcAtom.instInf a
    exact inferInstanceAs (Infinite (a.space ⊕ evalZfcSpace b t))

theorem instT2EvalZfc (a : ZfcAtom) (l : List ZfcAtom) : T2Space (evalZfcSpace a l) := by
  induction l generalizing a with
  | nil => exact ZfcAtom.instT2 a
  | cons b t ih =>
    have : T2Space a.space := ZfcAtom.instT2 a
    have : T2Space (evalZfcSpace b t) := ih b
    exact inferInstanceAs (T2Space (a.space ⊕ evalZfcSpace b t))

/-- Coordinatewise maximum level vector of a non-empty `ZfcAtom` recipe. -/
def zfcRecipeVec : ZfcAtom → List ZfcAtom → Fin 6 → Nat
  | a, [] => a.vec
  | a, b :: l => fun i ↦ max (a.vec i) (zfcRecipeVec b l i)

theorem evalZfcSpace_sound (a : ZfcAtom) (l : List ZfcAtom) :
    classicSixVec (evalZfcSpace a l) = fun i ↦ bethChain (zfcRecipeVec a l i) := by
  induction l generalizing a with
  | nil => exact ZfcAtom.sound a
  | cons b t ih =>
    have : Infinite a.space := ZfcAtom.instInf a
    have : Infinite (evalZfcSpace b t) := instInfEvalZfc b t
    ext i
    change classicSixVec (a.space ⊕ evalZfcSpace b t) i = _
    rw [classicSixVec_sum, congrFun (ZfcAtom.sound a) i, congrFun (ih b) i]
    exact (bethChain_strictMono.monotone.map_max).symm

/-- Predicted dense `Rank8` of a `ZfcAtom` recipe. -/
def zfcRecipeRank (p : ZfcAtom × List ZfcAtom) : Rank8 :=
  let v := zfcRecipeVec p.1 p.2
  denseRankNat8 ![0, 1, v 0, v 1, v 2, v 3, v 4, v 5]

theorem denseRank8_evalZfcSpace (p : ZfcAtom × List ZfcAtom) :
    denseRank8 (classicEightVec (evalZfcSpace p.1 p.2)) = zfcRecipeRank p := by
  have hvec := evalZfcSpace_sound p.1 p.2
  have h8 : classicEightVec (evalZfcSpace p.1 p.2) =
      fun i ↦ bethChain ((![0, 1, zfcRecipeVec p.1 p.2 0, zfcRecipeVec p.1 p.2 1,
        zfcRecipeVec p.1 p.2 2, zfcRecipeVec p.1 p.2 3, zfcRecipeVec p.1 p.2 4,
        zfcRecipeVec p.1 p.2 5] : Fin 8 → Nat) i) := by
    ext i
    fin_cases i
    · exact bethChain_zero.symm
    · exact bethChain_one.symm
    · exact congrFun hvec 0
    · exact congrFun hvec 1
    · exact congrFun hvec 2
    · exact congrFun hvec 3
    · exact congrFun hvec 4
    · exact congrFun hvec 5
  rw [h8, denseRank8_comp_strictMono bethChain_strictMono]
  rfl

/-- Atomic infinite Hausdorff spaces instantiated on the singular-cofinality chain `singChain`. -/
inductive SingAtom : Type
  | baire
  | sorgBaire
  | treeBaire
  | adBaire
  | prBaire
  | fort (k : Nat)
  deriving DecidableEq, Repr

namespace SingAtom

/-- The concrete carrier `Type` of each singular-`ω` ZFC atom. -/
noncomputable def space : SingAtom → Type
  | baire => BaireSpace bethOmega
  | sorgBaire => SorgenfreyBaire bethOmega
  | treeBaire => TreeSpace bethOmega
  | adBaire => AlexandroffDup (BaireSpace bethOmega)
  | prBaire => PixleyRoy (BaireSpace bethOmega) ⊕ DiscreteCard bethOmega
  | fort k => FortCard (singChain k)

noncomputable instance instTop (a : SingAtom) : TopologicalSpace a.space := by
  cases a <;> dsimp only [space] <;> infer_instance

theorem instInf (a : SingAtom) : Infinite a.space := by
  cases a with
  | baire => exact BaireSpace.infinite aleph0_le_bethOmega
  | sorgBaire => exact SorgenfreyBaire.infinite aleph0_le_bethOmega
  | treeBaire => exact TreeSpace.infinite aleph0_le_bethOmega
  | adBaire =>
    have : Infinite (BaireSpace bethOmega) := BaireSpace.infinite aleph0_le_bethOmega
    exact AlexandroffDup.infinite
  | prBaire =>
    have : Infinite (BaireSpace bethOmega) := BaireSpace.infinite aleph0_le_bethOmega
    have : Infinite (PixleyRoy (BaireSpace bethOmega)) := PixleyRoy.infinite
    exact inferInstanceAs (Infinite (PixleyRoy (BaireSpace bethOmega) ⊕ DiscreteCard bethOmega))
  | fort k => exact FortCard.infinite (aleph0_le_singChain k)

theorem instT2 (a : SingAtom) : T2Space a.space := by
  cases a <;> dsimp only [space] <;> infer_instance

/-- The exact `singChain`-level 6-vector `(c, d, w, L, χ, card)` of each singular-`ω` atom. -/
def vec : SingAtom → Fin 6 → Nat
  | baire => ![3, 3, 3, 3, 0, 4]
  | sorgBaire => ![3, 3, 4, 3, 0, 4]
  | treeBaire => ![3, 3, 4, 4, 0, 4]
  | adBaire => ![4, 4, 4, 3, 0, 4]
  | prBaire => ![3, 4, 4, 4, 0, 4]
  | fort k => ![k, k, k, 0, k, k]

/-- Soundness: every `SingAtom`'s `classicSixVec` equals `singChain ∘ vec`. -/
theorem sound (a : SingAtom) : classicSixVec a.space = fun i ↦ singChain (a.vec i) := by
  cases a with
  | baire =>
    have h := classicSixVec_baireSpace aleph0_le_bethOmega
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, singChain] using hi
  | sorgBaire =>
    have h := classicSixVec_sorgenfreyBaire aleph0_le_bethOmega
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, singChain] using hi
  | treeBaire =>
    have h := classicSixVec_treeSpace aleph0_le_bethOmega
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, singChain] using hi
  | adBaire =>
    have h := classicSixVec_alexandroffDup_baireSpace aleph0_le_bethOmega
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, singChain] using hi
  | prBaire =>
    have h := classicSixVec_pixleyRoy_baireSpace_sum_discrete aleph0_le_bethOmega
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, singChain] using hi
  | fort k =>
    have hk := aleph0_le_singChain k
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, singChain,
        FortCard.cellularity_eq hk, FortCard.density_eq hk, FortCard.weight_eq hk,
        FortCard.lindelofDegree_eq, FortCard.character_eq hk, FortCard.card_eq hk]

end SingAtom

/-- Disjoint sum of a non-empty list of `SingAtom` spaces. -/
noncomputable def evalSingSpace : SingAtom → List SingAtom → Type
  | a, [] => a.space
  | a, b :: l => a.space ⊕ evalSingSpace b l

noncomputable instance instTopEvalSing (a : SingAtom) (l : List SingAtom) :
    TopologicalSpace (evalSingSpace a l) := by
  induction l generalizing a with
  | nil => exact SingAtom.instTop a
  | cons b t ih =>
    letI := SingAtom.instTop a
    letI := ih b
    exact inferInstanceAs (TopologicalSpace (a.space ⊕ evalSingSpace b t))

theorem instInfEvalSing (a : SingAtom) (l : List SingAtom) : Infinite (evalSingSpace a l) := by
  cases l with
  | nil => exact SingAtom.instInf a
  | cons b t =>
    have : Infinite a.space := SingAtom.instInf a
    exact inferInstanceAs (Infinite (a.space ⊕ evalSingSpace b t))

theorem instT2EvalSing (a : SingAtom) (l : List SingAtom) : T2Space (evalSingSpace a l) := by
  induction l generalizing a with
  | nil => exact SingAtom.instT2 a
  | cons b t ih =>
    have : T2Space a.space := SingAtom.instT2 a
    have : T2Space (evalSingSpace b t) := ih b
    exact inferInstanceAs (T2Space (a.space ⊕ evalSingSpace b t))

/-- Coordinatewise maximum level vector of a non-empty `SingAtom` recipe. -/
def singRecipeVec : SingAtom → List SingAtom → Fin 6 → Nat
  | a, [] => a.vec
  | a, b :: l => fun i ↦ max (a.vec i) (singRecipeVec b l i)

theorem evalSingSpace_sound (a : SingAtom) (l : List SingAtom) :
    classicSixVec (evalSingSpace a l) = fun i ↦ singChain (singRecipeVec a l i) := by
  induction l generalizing a with
  | nil => exact SingAtom.sound a
  | cons b t ih =>
    have : Infinite a.space := SingAtom.instInf a
    have : Infinite (evalSingSpace b t) := instInfEvalSing b t
    ext i
    change classicSixVec (a.space ⊕ evalSingSpace b t) i = _
    rw [classicSixVec_sum, congrFun (SingAtom.sound a) i, congrFun (ih b) i]
    exact (singChain_strictMono.monotone.map_max).symm

/-- Predicted dense `Rank8` of a `SingAtom` recipe. -/
def singRecipeRank (p : SingAtom × List SingAtom) : Rank8 :=
  let v := singRecipeVec p.1 p.2
  denseRankNat8 ![0, 1, v 0, v 1, v 2, v 3, v 4, v 5]

theorem denseRank8_evalSingSpace (p : SingAtom × List SingAtom) :
    denseRank8 (classicEightVec (evalSingSpace p.1 p.2)) = singRecipeRank p := by
  have hvec := evalSingSpace_sound p.1 p.2
  have h8 : classicEightVec (evalSingSpace p.1 p.2) =
      fun i ↦ singChain ((![0, 1, singRecipeVec p.1 p.2 0, singRecipeVec p.1 p.2 1,
        singRecipeVec p.1 p.2 2, singRecipeVec p.1 p.2 3, singRecipeVec p.1 p.2 4,
        singRecipeVec p.1 p.2 5] : Fin 8 → Nat) i) := by
    ext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun hvec 0
    · exact congrFun hvec 1
    · exact congrFun hvec 2
    · exact congrFun hvec 3
    · exact congrFun hvec 4
    · exact congrFun hvec 5
  rw [h8, denseRank8_comp_strictMono singChain_strictMono]
  rfl

/-- Atomic spaces on `singApexChain` (`0 ↦ ℵ₀`, `1 ↦ 𝔠`, `2 ↦ 2 ^ 𝔠`, `3 ↦ ℶ_ω`,
`4 ↦ 2 ^ ℶ_ω`, `5 ↦ 2 ^ (2 ^ ℶ_ω)`, `6 ↦ ℶ_{ω·2}`, `7 ↦ 2 ^ ℶ_{ω·2}`, `8 ↦ 2 ^ (2 ^ ℶ_{ω·2})`). -/
inductive SingApexAtom : Type
  | singApex1
  | singApex2
  | niem1
  | katDenseSub1
  | katDenseSub3
  | disc (k : Nat)
  | fort (k : Nat)
  deriving DecidableEq, Repr

namespace SingApexAtom

theorem bethSeq_zero_ge : (ℵ₀ : Cardinal.{0}) ≤ bethSeq 0 := le_rfl

theorem bethSeq_step (n : ℕ) : (2 : Cardinal.{0}) ^ bethSeq n ≤ bethSeq (n + 1) := le_rfl

theorem bethOmega2_start_ge :
    (ℵ₀ : Cardinal.{0}) ≤
      bethSeqFrom ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ bethOmega)) 0 :=
  aleph0_le_bethOmega.trans ((Cardinal.cantor _).le.trans (Cardinal.cantor _).le)

/-- Concrete carrier `Type` of each singular strong-limit apex atom. -/
noncomputable def space : SingApexAtom → Type
  | singApex1 =>
      IndepTailApex (SingDenseOnePoint bethSeq_zero_ge bethSeq_step)
        (SingDenseOnePoint.discreteWitness (h0 := bethSeq_zero_ge) (hstep := bethSeq_step))
  | singApex2 =>
      IndepTailApex
        (SingDenseOnePoint bethOmega2_start_ge
          (bethSeqFrom_step ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ bethOmega))))
        (SingDenseOnePoint.discreteWitness (h0 := bethOmega2_start_ge)
          (hstep := bethSeqFrom_step ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ bethOmega))))
  | niem1 => NiemytzkiSub (𝔠 : Cardinal.{0}) le_rfl
  | katDenseSub1 => KatetovDenseSub (𝔠 : Cardinal.{0}) ((2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}))
  | katDenseSub3 => KatetovDenseSub bethOmega ((2 : Cardinal.{0}) ^ bethOmega)
  | disc k => DiscreteCard (singApexChain k)
  | fort k => FortCard (singApexChain k)

noncomputable instance instTop (a : SingApexAtom) : TopologicalSpace a.space := by
  cases a <;> dsimp only [space] <;> infer_instance

theorem instInf (a : SingApexAtom) : Infinite a.space := by
  cases a with
  | singApex1 => exact IndepTailApex.infinite
  | singApex2 => exact IndepTailApex.infinite
  | niem1 => exact NiemytzkiSub.infinite le_rfl
  | katDenseSub1 =>
      exact KatetovDenseSub.infinite Cardinal.aleph0_le_continuum (Cardinal.cantor _).le le_rfl
  | katDenseSub3 =>
      exact KatetovDenseSub.infinite aleph0_le_bethOmega (Cardinal.cantor _).le le_rfl
  | disc k => exact DiscreteCard.infinite (aleph0_le_singApexChain k)
  | fort k => exact FortCard.infinite (aleph0_le_singApexChain k)

theorem instT2 (a : SingApexAtom) : T2Space a.space := by
  cases a <;> dsimp only [space] <;> infer_instance

/-- Exact `singApexChain`-level 6-vector of each `SingApexAtom`. -/
def vec : SingApexAtom → Fin 6 → Nat
  | singApex1 => ![0, 3, 5, 0, 5, 4]
  | singApex2 => ![0, 6, 8, 0, 8, 7]
  | niem1 => ![0, 0, 1, 1, 0, 1]
  | katDenseSub1 => ![0, 1, 2, 2, 1, 2]
  | katDenseSub3 => ![0, 3, 4, 4, 3, 4]
  | disc k => ![k, k, k, k, 0, k]
  | fort k => ![k, k, k, 0, k, k]

theorem sound (a : SingApexAtom) :
    classicSixVec a.space = fun i ↦ singApexChain (a.vec i) := by
  cases a with
  | singApex1 =>
    have h := classicSixVec_indepTailApex_singDenseOnePoint bethSeq_zero_ge bethSeq_step
    have hsum : Cardinal.sum bethSeq = bethOmega := rfl
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, singApexChain, hsum] using hi
  | singApex2 =>
    have h := classicSixVec_indepTailApex_singDenseOnePoint bethOmega2_start_ge
      (bethSeqFrom_step ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ bethOmega)))
    have hsum : Cardinal.sum
        (bethSeqFrom ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ bethOmega))) = bethOmega2 := rfl
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, singApexChain, hsum] using hi
  | niem1 =>
    have hc : (ℵ₀ : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_le_continuum
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, singApexChain,
        NiemytzkiSub.cellularity_eq le_rfl, NiemytzkiSub.density_eq le_rfl,
        NiemytzkiSub.weight_eq hc le_rfl, NiemytzkiSub.lindelofDegree_eq hc le_rfl,
        NiemytzkiSub.character_eq le_rfl, NiemytzkiSub.card_eq hc le_rfl]
  | katDenseSub1 =>
    have h := classicSixVec_katetovDenseSub
      Cardinal.aleph0_le_continuum (Cardinal.cantor _).le le_rfl
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, singApexChain] using hi
  | katDenseSub3 =>
    have h := classicSixVec_katetovDenseSub aleph0_le_bethOmega (Cardinal.cantor _).le le_rfl
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, singApexChain] using hi
  | disc k =>
    have hk := aleph0_le_singApexChain k
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, singApexChain,
        DiscreteCard.cellularity_eq hk, DiscreteCard.density_eq hk, DiscreteCard.weight_eq hk,
        DiscreteCard.lindelofDegree_eq hk, DiscreteCard.character_eq, DiscreteCard.card_eq hk]
  | fort k =>
    have hk := aleph0_le_singApexChain k
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, singApexChain,
        FortCard.cellularity_eq hk, FortCard.density_eq hk, FortCard.weight_eq hk,
        FortCard.lindelofDegree_eq, FortCard.character_eq hk, FortCard.card_eq hk]

end SingApexAtom

/-- Disjoint sum of a non-empty list of `SingApexAtom` spaces. -/
noncomputable def evalSingApexSpace : SingApexAtom → List SingApexAtom → Type
  | a, [] => a.space
  | a, b :: l => a.space ⊕ evalSingApexSpace b l

noncomputable instance instTopEvalSingApex (a : SingApexAtom) (l : List SingApexAtom) :
    TopologicalSpace (evalSingApexSpace a l) := by
  induction l generalizing a with
  | nil => exact SingApexAtom.instTop a
  | cons b t ih =>
    letI := SingApexAtom.instTop a
    letI := ih b
    exact inferInstanceAs (TopologicalSpace (a.space ⊕ evalSingApexSpace b t))

theorem instInfEvalSingApex (a : SingApexAtom) (l : List SingApexAtom) :
    Infinite (evalSingApexSpace a l) := by
  cases l with
  | nil => exact SingApexAtom.instInf a
  | cons b t =>
    have : Infinite a.space := SingApexAtom.instInf a
    exact inferInstanceAs (Infinite (a.space ⊕ evalSingApexSpace b t))

theorem instT2EvalSingApex (a : SingApexAtom) (l : List SingApexAtom) :
    T2Space (evalSingApexSpace a l) := by
  induction l generalizing a with
  | nil => exact SingApexAtom.instT2 a
  | cons b t ih =>
    have : T2Space a.space := SingApexAtom.instT2 a
    have : T2Space (evalSingApexSpace b t) := ih b
    exact inferInstanceAs (T2Space (a.space ⊕ evalSingApexSpace b t))

/-- Coordinatewise maximum level vector of a non-empty `SingApexAtom` recipe. -/
def singApexRecipeVec : SingApexAtom → List SingApexAtom → Fin 6 → Nat
  | a, [] => a.vec
  | a, b :: l => fun i ↦ max (a.vec i) (singApexRecipeVec b l i)

theorem evalSingApexSpace_sound (a : SingApexAtom) (l : List SingApexAtom) :
    classicSixVec (evalSingApexSpace a l) =
      fun i ↦ singApexChain (singApexRecipeVec a l i) := by
  induction l generalizing a with
  | nil => exact SingApexAtom.sound a
  | cons b t ih =>
    have : Infinite a.space := SingApexAtom.instInf a
    have : Infinite (evalSingApexSpace b t) := instInfEvalSingApex b t
    ext i
    change classicSixVec (a.space ⊕ evalSingApexSpace b t) i = _
    rw [classicSixVec_sum, congrFun (SingApexAtom.sound a) i, congrFun (ih b) i]
    exact (singApexChain_strictMono.monotone.map_max).symm

/-- Predicted dense `Rank8` of a `SingApexAtom` recipe. -/
def singApexRecipeRank (p : SingApexAtom × List SingApexAtom) : Rank8 :=
  let v := singApexRecipeVec p.1 p.2
  denseRankNat8 ![0, 1, v 0, v 1, v 2, v 3, v 4, v 5]

theorem denseRank8_evalSingApexSpace (p : SingApexAtom × List SingApexAtom) :
    denseRank8 (classicEightVec (evalSingApexSpace p.1 p.2)) = singApexRecipeRank p := by
  have hvec := evalSingApexSpace_sound p.1 p.2
  have h8 : classicEightVec (evalSingApexSpace p.1 p.2) =
      fun i ↦ singApexChain ((![0, 1, singApexRecipeVec p.1 p.2 0, singApexRecipeVec p.1 p.2 1,
        singApexRecipeVec p.1 p.2 2, singApexRecipeVec p.1 p.2 3, singApexRecipeVec p.1 p.2 4,
        singApexRecipeVec p.1 p.2 5] : Fin 8 → Nat) i) := by
    ext i; fin_cases i
    · rfl
    · rfl
    · exact congrFun hvec 0
    · exact congrFun hvec 1
    · exact congrFun hvec 2
    · exact congrFun hvec 3
    · exact congrFun hvec 4
    · exact congrFun hvec 5
  rw [h8, denseRank8_comp_strictMono singApexChain_strictMono]
  rfl

/-- Atomic spaces on `succChain` (`0 ↦ ℵ₀`, `1 ↦ 𝔠`, `k + 2 ↦ Order.succ (succChain (k + 1))`). -/
inductive SuccAtom : Type
  | disc (k : Nat)
  | fsc (k : Nat)
  | katSucc (k : Nat)
  deriving DecidableEq, Repr

namespace SuccAtom

/-- Concrete carrier `Type` of each successor-chain atom. -/
noncomputable def space : SuccAtom → Type
  | disc k => DiscreteCard (succChain k)
  | fsc k => FinalSegCantor (succChain (k + 1)) (aleph0_le_succChain (k + 1))
  | katSucc k => KatetovDenseSub (succChain (k + 1)) (succChain (k + 2))

noncomputable instance instTop (a : SuccAtom) : TopologicalSpace a.space := by
  cases a <;> dsimp only [space] <;> infer_instance

theorem instInf (a : SuccAtom) : Infinite a.space := by
  cases a with
  | disc k => exact DiscreteCard.infinite (aleph0_le_succChain k)
  | fsc k => exact FinalSegTop.infinite (aleph0_le_succChain (k + 1))
  | katSucc k =>
      exact KatetovDenseSub.infinite (aleph0_le_succChain (k + 1)) (Order.le_succ _)
        (Order.succ_le_of_lt (Cardinal.cantor _))

theorem instT2 (a : SuccAtom) : T2Space a.space := by
  cases a with
  | fsc k => exact FinalSegCantor.t2Space (aleph0_le_succChain (k + 1))
  | _ => dsimp only [space]; infer_instance

/-- Exact `succChain`-level 6-vector of each `SuccAtom`. -/
def vec : SuccAtom → Fin 6 → Nat
  | disc k => ![k, k, k, k, 0, k]
  | fsc k => ![0, k + 2, k + 2, k + 1, k + 1, k + 2]
  | katSucc k => ![0, k + 1, k + 2, k + 2, k + 1, k + 2]

theorem sound (a : SuccAtom) : classicSixVec a.space = fun i ↦ succChain (a.vec i) := by
  cases a with
  | disc k =>
    have hk := aleph0_le_succChain k
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, succChain,
        DiscreteCard.cellularity_eq hk, DiscreteCard.density_eq hk, DiscreteCard.weight_eq hk,
        DiscreteCard.lindelofDegree_eq hk, DiscreteCard.character_eq, DiscreteCard.card_eq hk]
  | fsc k =>
    have h := classicSixVec_finalSegCantor (aleph0_le_succChain (k + 1))
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, succChain] using hi
  | katSucc k =>
    have h := classicSixVec_katetovDenseSub (aleph0_le_succChain (k + 1)) (Order.le_succ _)
      (Order.succ_le_of_lt (Cardinal.cantor _))
    ext i; have hi := congrFun h i
    fin_cases i <;> exact hi

end SuccAtom

/-- Disjoint sum of a non-empty list of `SuccAtom` spaces. -/
noncomputable def evalSuccSpace : SuccAtom → List SuccAtom → Type
  | a, [] => a.space
  | a, b :: l => a.space ⊕ evalSuccSpace b l

noncomputable instance instTopEvalSucc (a : SuccAtom) (l : List SuccAtom) :
    TopologicalSpace (evalSuccSpace a l) := by
  induction l generalizing a with
  | nil => exact SuccAtom.instTop a
  | cons b t ih =>
    letI := SuccAtom.instTop a
    letI := ih b
    exact inferInstanceAs (TopologicalSpace (a.space ⊕ evalSuccSpace b t))

theorem instInfEvalSucc (a : SuccAtom) (l : List SuccAtom) : Infinite (evalSuccSpace a l) := by
  cases l with
  | nil => exact SuccAtom.instInf a
  | cons b t =>
    have : Infinite a.space := SuccAtom.instInf a
    exact inferInstanceAs (Infinite (a.space ⊕ evalSuccSpace b t))

theorem instT2EvalSucc (a : SuccAtom) (l : List SuccAtom) : T2Space (evalSuccSpace a l) := by
  induction l generalizing a with
  | nil => exact SuccAtom.instT2 a
  | cons b t ih =>
    have : T2Space a.space := SuccAtom.instT2 a
    have : T2Space (evalSuccSpace b t) := ih b
    exact inferInstanceAs (T2Space (a.space ⊕ evalSuccSpace b t))

/-- Coordinatewise maximum level vector of a non-empty `SuccAtom` recipe. -/
def succRecipeVec : SuccAtom → List SuccAtom → Fin 6 → Nat
  | a, [] => a.vec
  | a, b :: l => fun i ↦ max (a.vec i) (succRecipeVec b l i)

theorem evalSuccSpace_sound (a : SuccAtom) (l : List SuccAtom) :
    classicSixVec (evalSuccSpace a l) = fun i ↦ succChain (succRecipeVec a l i) := by
  induction l generalizing a with
  | nil => exact SuccAtom.sound a
  | cons b t ih =>
    have : Infinite a.space := SuccAtom.instInf a
    have : Infinite (evalSuccSpace b t) := instInfEvalSucc b t
    ext i
    change classicSixVec (a.space ⊕ evalSuccSpace b t) i = _
    rw [classicSixVec_sum, congrFun (SuccAtom.sound a) i, congrFun (ih b) i]
    exact (succChain_strictMono.monotone.map_max).symm

/-- Predicted dense `Rank8` of a `SuccAtom` recipe. -/
def succRecipeRank (p : SuccAtom × List SuccAtom) : Rank8 :=
  let v := succRecipeVec p.1 p.2
  denseRankNat8 ![0, 1, v 0, v 1, v 2, v 3, v 4, v 5]

theorem denseRank8_evalSuccSpace (p : SuccAtom × List SuccAtom) :
    denseRank8 (classicEightVec (evalSuccSpace p.1 p.2)) = succRecipeRank p := by
  have hvec := evalSuccSpace_sound p.1 p.2
  have h8 : classicEightVec (evalSuccSpace p.1 p.2) =
      fun i ↦ succChain ((![0, 1, succRecipeVec p.1 p.2 0, succRecipeVec p.1 p.2 1,
        succRecipeVec p.1 p.2 2, succRecipeVec p.1 p.2 3, succRecipeVec p.1 p.2 4,
        succRecipeVec p.1 p.2 5] : Fin 8 → Nat) i) := by
    ext i; fin_cases i
    · rfl
    · rfl
    · exact congrFun hvec 0
    · exact congrFun hvec 1
    · exact congrFun hvec 2
    · exact congrFun hvec 3
    · exact congrFun hvec 4
    · exact congrFun hvec 5
  rw [h8, denseRank8_comp_strictMono succChain_strictMono]
  rfl

/-- Atomic spaces on `singSuccChain` (`0 ↦ ℵ₀`, `1 ↦ 𝔠`, `2 ↦ 2 ^ 𝔠`, `3 ↦ ℶ_ω`,
`4 ↦ Order.succ ℶ_ω`). -/
inductive SingSuccAtom : Type
  | fsb
  | fort (k : Nat)
  deriving DecidableEq, Repr

namespace SingSuccAtom

/-- Concrete carrier `Type` of each singular-successor atom. -/
noncomputable def space : SingSuccAtom → Type
  | fsb =>
      FinalSegBaire bethOmega aleph0_le_bethOmega (Order.succ_le_of_lt bethOmega_lt_pow_aleph0)
  | fort k => FortCard (singSuccChain k)

noncomputable instance instTop (a : SingSuccAtom) : TopologicalSpace a.space := by
  cases a <;> dsimp only [space] <;> infer_instance

theorem instInf (a : SingSuccAtom) : Infinite a.space := by
  cases a with
  | fsb => exact FinalSegTop.infinite aleph0_le_bethOmega
  | fort k => exact FortCard.infinite (aleph0_le_singSuccChain k)

theorem instT2 (a : SingSuccAtom) : T2Space a.space := by
  cases a with
  | fsb =>
      exact FinalSegBaire.t2Space aleph0_le_bethOmega (Order.succ_le_of_lt bethOmega_lt_pow_aleph0)
  | fort _ => dsimp only [space]; infer_instance

/-- Exact `singSuccChain`-level 6-vector of each `SingSuccAtom`. -/
def vec : SingSuccAtom → Fin 6 → Nat
  | fsb => ![3, 4, 4, 3, 0, 4]
  | fort k => ![k, k, k, 0, k, k]

theorem sound (a : SingSuccAtom) :
    classicSixVec a.space = fun i ↦ singSuccChain (a.vec i) := by
  cases a with
  | fsb =>
    have h := classicSixVec_finalSegBaire aleph0_le_bethOmega
      (Order.succ_le_of_lt bethOmega_lt_pow_aleph0)
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, singSuccChain] using hi
  | fort k =>
    have hk := aleph0_le_singSuccChain k
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, singSuccChain,
        FortCard.cellularity_eq hk, FortCard.density_eq hk, FortCard.weight_eq hk,
        FortCard.lindelofDegree_eq, FortCard.character_eq hk, FortCard.card_eq hk]

end SingSuccAtom

/-- Disjoint sum of a non-empty list of `SingSuccAtom` spaces. -/
noncomputable def evalSingSuccSpace : SingSuccAtom → List SingSuccAtom → Type
  | a, [] => a.space
  | a, b :: l => a.space ⊕ evalSingSuccSpace b l

noncomputable instance instTopEvalSingSucc (a : SingSuccAtom) (l : List SingSuccAtom) :
    TopologicalSpace (evalSingSuccSpace a l) := by
  induction l generalizing a with
  | nil => exact SingSuccAtom.instTop a
  | cons b t ih =>
    letI := SingSuccAtom.instTop a
    letI := ih b
    exact inferInstanceAs (TopologicalSpace (a.space ⊕ evalSingSuccSpace b t))

theorem instInfEvalSingSucc (a : SingSuccAtom) (l : List SingSuccAtom) :
    Infinite (evalSingSuccSpace a l) := by
  cases l with
  | nil => exact SingSuccAtom.instInf a
  | cons b t =>
    have : Infinite a.space := SingSuccAtom.instInf a
    exact inferInstanceAs (Infinite (a.space ⊕ evalSingSuccSpace b t))

theorem instT2EvalSingSucc (a : SingSuccAtom) (l : List SingSuccAtom) :
    T2Space (evalSingSuccSpace a l) := by
  induction l generalizing a with
  | nil => exact SingSuccAtom.instT2 a
  | cons b t ih =>
    have : T2Space a.space := SingSuccAtom.instT2 a
    have : T2Space (evalSingSuccSpace b t) := ih b
    exact inferInstanceAs (T2Space (a.space ⊕ evalSingSuccSpace b t))

/-- Coordinatewise maximum level vector of a non-empty `SingSuccAtom` recipe. -/
def singSuccRecipeVec : SingSuccAtom → List SingSuccAtom → Fin 6 → Nat
  | a, [] => a.vec
  | a, b :: l => fun i ↦ max (a.vec i) (singSuccRecipeVec b l i)

theorem evalSingSuccSpace_sound (a : SingSuccAtom) (l : List SingSuccAtom) :
    classicSixVec (evalSingSuccSpace a l) =
      fun i ↦ singSuccChain (singSuccRecipeVec a l i) := by
  induction l generalizing a with
  | nil => exact SingSuccAtom.sound a
  | cons b t ih =>
    have : Infinite a.space := SingSuccAtom.instInf a
    have : Infinite (evalSingSuccSpace b t) := instInfEvalSingSucc b t
    ext i
    change classicSixVec (a.space ⊕ evalSingSuccSpace b t) i = _
    rw [classicSixVec_sum, congrFun (SingSuccAtom.sound a) i, congrFun (ih b) i]
    exact (singSuccChain_strictMono.monotone.map_max).symm

/-- Predicted dense `Rank8` of a `SingSuccAtom` recipe. -/
def singSuccRecipeRank (p : SingSuccAtom × List SingSuccAtom) : Rank8 :=
  let v := singSuccRecipeVec p.1 p.2
  denseRankNat8 ![0, 1, v 0, v 1, v 2, v 3, v 4, v 5]

theorem denseRank8_evalSingSuccSpace (p : SingSuccAtom × List SingSuccAtom) :
    denseRank8 (classicEightVec (evalSingSuccSpace p.1 p.2)) = singSuccRecipeRank p := by
  have hvec := evalSingSuccSpace_sound p.1 p.2
  have h8 : classicEightVec (evalSingSuccSpace p.1 p.2) =
      fun i ↦ singSuccChain ((![0, 1, singSuccRecipeVec p.1 p.2 0, singSuccRecipeVec p.1 p.2 1,
        singSuccRecipeVec p.1 p.2 2, singSuccRecipeVec p.1 p.2 3, singSuccRecipeVec p.1 p.2 4,
        singSuccRecipeVec p.1 p.2 5] : Fin 8 → Nat) i) := by
    ext i; fin_cases i
    · rfl
    · rfl
    · exact congrFun hvec 0
    · exact congrFun hvec 1
    · exact congrFun hvec 2
    · exact congrFun hvec 3
    · exact congrFun hvec 4
    · exact congrFun hvec 5
  rw [h8, denseRank8_comp_strictMono singSuccChain_strictMono]
  rfl

/-- Unified tagged ZFC witness recipe across all five pure-ZFC chains. -/
inductive ZfcRecipe : Type
  | beth (a : ZfcAtom) (l : List ZfcAtom)
  | sing (a : SingAtom) (l : List SingAtom)
  | singApex (a : SingApexAtom) (l : List SingApexAtom)
  | succ (a : SuccAtom) (l : List SuccAtom)
  | singSucc (a : SingSuccAtom) (l : List SingSuccAtom)
  deriving DecidableEq, Repr

/-- Predicted dense `Rank8` of a unified ZFC recipe. -/
def zfcAnyRank : ZfcRecipe → Rank8
  | .beth a l => zfcRecipeRank (a, l)
  | .sing a l => singRecipeRank (a, l)
  | .singApex a l => singApexRecipeRank (a, l)
  | .succ a l => succRecipeRank (a, l)
  | .singSucc a l => singSuccRecipeRank (a, l)

/-- Part 1 of the `277` sorted ZFC GCH-core witness recipes. -/
def zfcRecipesPart1 : List ZfcRecipe := [
  .beth (.disc 0) [],
  .beth (.cant0) [],
  .beth (.punctEq 0) [],
  .beth (.filter 0) [],
  .beth (.starFanHalf 0) [],
  .beth (.fortCantNext 0) [],
  .beth (.katDenseSubNext 0) [],
  .beth (.filter 0) [.katDenseSubNext 0],
  .beth (.fortCantNext 0) [.katDenseSubNext 0],
  .beth (.punctNext 0) [],
  .beth (.apexDenseOnePtKat 0) [],
  .beth (.starFanNext 0) [],
  .beth (.punctNext 0) [.katDenseSubNext 0],
  .beth (.sepFilterSig 0) [],
  .beth (.fortCantNext 0) [.sepFilterSig 0],
  .beth (.katFilter 0) [],
  .beth (.katFilter 0) [.starFanNext 0],
  .beth (.bernBetaN) [],
  .beth (.apexKatDenseSig 0) [],
  .beth (.sig0 1) [],
  .beth (.fortCantNext 0) [.sig0 1],
  .beth (.prCantFort 0) [],
  .beth (.katDenseSubEq 1) [],
  .beth (.prCantFort 0) [.fortCantNext 0],
  .beth (.punctEq 1) [],
  .beth (.apexSig0 1) [],
  .beth (.starFanHalf 1) [],
  .beth (.sig0CantNext 1) [],
  .beth (.prCantFort 0) [.punctNext 0],
  .beth (.prCantFort 0) [.sepFilterSig 0],
  .beth (.prCantFort 0) [.starFanNext 0],
  .beth (.prCantFort 0) [.sig0CantNext 1],
  .beth (.katDenseSubNext 1) [],
  .beth (.katFilter 0) [.starFanHalf 1],
  .beth (.katFilter 0) [.sig0CantNext 1],
  .beth (.punctNext 1) [],
  .beth (.prCantFort 0) [.punctNext 1],
  .beth (.apexDenseOnePtKat 1) [],
  .beth (.katFilter 0) [.punctNext 1],
  .beth (.sepFilterSig 1) [],
  .beth (.katFilter 0) [.starFanNext 1],
  .beth (.katDenseSig 1) [],
  .beth (.sig0 2) [],
  .beth (.sig0CantNext 1) [.sig0 2],
  .succ (.fsc 0) [],
  .beth (.prCantFort 0) [.sig0 2],
  .beth (.prCantFort 0) [.sig0CantNext 1, .sig0 2],
  .succ (.fsc 0) [.katSucc 0],
  .beth (.katDenseSubEq 2) [],
  .beth (.sig0CantNext 1) [.katDenseSubEq 2],
  .beth (.punctEq 2) [],
  .beth (.apexSig0 2) [],
  .beth (.starFanHalf 2) [],
  .beth (.sig0CantNext 2) [],
  .beth (.prCantFort 0) [.punctEq 2],
  .beth (.prCantFort 0) [.apexSig0 2],
  .beth (.prCantFort 0) [.starFanHalf 2],
  .beth (.prCantFort 0) [.sig0CantNext 2],
  .beth (.katFilter 0) [.punctEq 2],
  .beth (.katFilter 0) [.apexSig0 2],
  .beth (.katFilter 0) [.starFanHalf 2],
  .beth (.katFilter 0) [.sig0CantNext 2],
  .beth (.katDenseSubNext 2) [],
  .beth (.apexKatDenseSig 0) [.katDenseSubNext 2],
  .beth (.katDenseSig 1) [.sig0CantNext 2],
  .beth (.punctNext 2) [],
  .singApex (.singApex1) [],
  .beth (.prCantFort 0) [.punctNext 2],
  .singApex (.singApex1) [.niem1],
  .beth (.katFilter 0) [.punctNext 2],
  .beth (.apexDenseOnePtKat 2) [],
  .beth (.katDenseSig 1) [.punctNext 2],
  .beth (.sepFilterSig 2) [],
  .beth (.katDenseSig 1) [.starFanNext 2],
  .beth (.katDenseSig 2) [],
  .succ (.fsc 1) [],
  .beth (.katFilter 0) [.sig0 3],
  .beth (.katFilter 0) [.sig0CantNext 2, .sig0 3],
  .succ (.fsc 1) [.katSucc 1],
  .beth (.katFilter 0) [.punctEq 3],
  .beth (.katFilter 0) [.apexSig0 3],
  .beth (.katFilter 0) [.starFanHalf 3],
  .beth (.katFilter 0) [.sig0CantNext 3],
  .beth (.katFilter 0) [.punctNext 3],
  .singApex (.singApex1) [.katDenseSub1],
  .beth (.adCant 0) [],
  .beth (.fort 1) [],
  .beth (.adCant 0) [.fortCantNext 0],
  .beth (.disc 1) [],
  .beth (.filter 0) [.disc 1],
  .beth (.fortCantNext 0) [.disc 1],
  .beth (.adCant 0) [.punctNext 0],
  .beth (.apexFort 1) []
]

/-- Part 2 of the `277` sorted ZFC GCH-core witness recipes. -/
def zfcRecipesPart2 : List ZfcRecipe := [
  .beth (.adCant 0) [.starFanNext 0],
  .beth (.fortCantNext 1) [],
  .beth (.punctNext 0) [.disc 1],
  .beth (.filter 1) [],
  .beth (.fortCantNext 0) [.filter 1],
  .beth (.prCantFort 0) [.fortCantNext 1],
  .beth (.adCant 0) [.katFilter 0],
  .beth (.katFilter 0) [.filter 1],
  .beth (.katFilter 0) [.fortCantNext 1],
  .beth (.adCant 0) [.punctNext 1],
  .beth (.disc 1) [.punctNext 1],
  .beth (.adCant 0) [.apexDenseOnePtKat 1],
  .beth (.adCant 0) [.katFilter 0, .punctNext 1],
  .beth (.adCant 0) [.apexKatDenseSig 0],
  .beth (.apexKatDenseSig 0) [.fortCantNext 1],
  .beth (.katFilter 1) [],
  .beth (.adCant 0) [.sig0 2],
  .beth (.fortCantNext 1) [.sig0 2],
  .succ (.disc 1) [.fsc 0],
  .beth (.disc 1) [.sig0 2],
  .beth (.prCantFort 0) [.fortCantNext 1, .sig0 2],
  .beth (.prCantFort 1) [],
  .beth (.adCant 0) [.katDenseSubEq 2],
  .beth (.prCantFort 1) [.fortCantNext 1],
  .beth (.adCant 0) [.punctEq 2],
  .beth (.adCant 0) [.apexSig0 2],
  .beth (.adCant 0) [.starFanHalf 2],
  .beth (.adCant 0) [.sig0CantNext 2],
  .beth (.disc 1) [.punctEq 2],
  .beth (.disc 1) [.apexSig0 2],
  .beth (.disc 1) [.starFanHalf 2],
  .beth (.disc 1) [.sig0CantNext 2],
  .beth (.prCantFort 1) [.punctNext 1],
  .beth (.apexKatDenseSig 0) [.prCantFort 1],
  .beth (.prCantFort 1) [.starFanNext 1],
  .beth (.prCantFort 1) [.sig0CantNext 2],
  .beth (.adCant 0) [.katDenseSubNext 2],
  .beth (.katFilter 1) [.starFanHalf 2],
  .beth (.katFilter 1) [.sig0CantNext 2],
  .beth (.adCant 0) [.punctNext 2],
  .singApex (.singApex1) [.fort 1],
  .beth (.disc 1) [.punctNext 2],
  .singApex (.singApex1) [.disc 1],
  .beth (.prCantFort 1) [.punctNext 2],
  .beth (.adCant 0) [.apexDenseOnePtKat 2],
  .beth (.katFilter 1) [.punctNext 2],
  .beth (.adCant 0) [.sepFilterSig 2],
  .beth (.katFilter 1) [.starFanNext 2],
  .beth (.adCant 0) [.katDenseSig 2],
  .succ (.disc 1) [.fsc 1],
  .beth (.prCantFort 1) [.sig0 3],
  .beth (.prCantFort 1) [.sig0CantNext 2, .sig0 3],
  .succ (.disc 1) [.fsc 1, .katSucc 1],
  .beth (.prCantFort 1) [.punctEq 3],
  .beth (.prCantFort 1) [.apexSig0 3],
  .beth (.prCantFort 1) [.starFanHalf 3],
  .beth (.prCantFort 1) [.sig0CantNext 3],
  .beth (.prCantFort 1) [.punctNext 3],
  .singApex (.singApex1) [.katDenseSub1, .disc 1],
  .beth (.adCant 1) [],
  .beth (.fort 2) [],
  .beth (.adCant 1) [.fortCantNext 1],
  .beth (.prCantFort 0) [.adCant 1],
  .beth (.prCantFort 0) [.fort 2],
  .beth (.prCantFort 0) [.adCant 1, .fortCantNext 1],
  .beth (.disc 2) [],
  .sing (.baire) [],
  .beth (.filter 0) [.disc 2],
  .sing (.baire) [.fort 1],
  .beth (.katFilter 0) [.fort 2],
  .beth (.fortCantNext 1) [.disc 2],
  .beth (.adCant 1) [.punctNext 1],
  .beth (.apexFort 2) [],
  .beth (.adCant 1) [.starFanNext 1],
  .beth (.fortCantNext 2) [],
  .beth (.prCantFort 0) [.adCant 1, .punctNext 1],
  .beth (.prCantFort 0) [.apexFort 2],
  .beth (.prCantFort 0) [.adCant 1, .starFanNext 1],
  .beth (.prCantFort 0) [.fortCantNext 2],
  .sing (.sorgBaire) [],
  .sing (.sorgBaire) [.fort 1],
  .beth (.punctNext 1) [.disc 2],
  .beth (.filter 2) [],
  .beth (.fortCantNext 1) [.filter 2],
  .beth (.katFilter 0) [.fortCantNext 2],
  .sing (.treeBaire) [],
  .sing (.treeBaire) [.fort 1],
  .beth (.adCant 1) [.katFilter 1],
  .beth (.katFilter 1) [.filter 2],
  .beth (.katFilter 1) [.fortCantNext 2],
  .beth (.adCant 1) [.punctNext 2],
  .singApex (.singApex1) [.fort 3]
]

/-- Part 3 of the `277` sorted ZFC GCH-core witness recipes. -/
def zfcRecipesPart3 : List ZfcRecipe := [
  .beth (.prCantFort 0) [.adCant 1, .punctNext 2],
  .singApex (.singApex1) [.niem1, .fort 3],
  .beth (.disc 2) [.punctNext 2],
  .beth (.adCant 1) [.apexDenseOnePtKat 2],
  .beth (.adCant 1) [.katFilter 1, .punctNext 2],
  .beth (.adCant 1) [.apexKatDenseSig 1],
  .beth (.apexKatDenseSig 1) [.fortCantNext 2],
  .beth (.katFilter 2) [],
  .beth (.adCant 1) [.sig0 3],
  .beth (.fortCantNext 2) [.sig0 3],
  .beth (.prCantFort 0) [.adCant 1, .sig0 3],
  .beth (.prCantFort 0) [.fortCantNext 2, .sig0 3],
  .singSucc (.fsb) [],
  .singSucc (.fsb) [.fort 1],
  .succ (.disc 2) [.fsc 1],
  .beth (.disc 2) [.sig0 3],
  .beth (.katFilter 0) [.fortCantNext 2, .sig0 3],
  .sing (.prBaire) [],
  .sing (.prBaire) [.fort 1],
  .beth (.prCantFort 2) [],
  .beth (.apexKatDenseSig 0) [.prCantFort 2],
  .beth (.prCantFort 2) [.fortCantNext 2],
  .beth (.adCant 1) [.punctEq 3],
  .beth (.adCant 1) [.apexSig0 3],
  .beth (.adCant 1) [.starFanHalf 3],
  .beth (.adCant 1) [.sig0CantNext 3],
  .beth (.prCantFort 0) [.adCant 1, .punctEq 3],
  .beth (.prCantFort 0) [.adCant 1, .apexSig0 3],
  .beth (.prCantFort 0) [.adCant 1, .starFanHalf 3],
  .beth (.prCantFort 0) [.adCant 1, .sig0CantNext 3],
  .beth (.disc 2) [.punctEq 3],
  .beth (.disc 2) [.apexSig0 3],
  .beth (.disc 2) [.starFanHalf 3],
  .beth (.disc 2) [.sig0CantNext 3],
  .beth (.prCantFort 2) [.punctNext 2],
  .beth (.apexKatDenseSig 1) [.prCantFort 2],
  .beth (.prCantFort 2) [.starFanNext 2],
  .beth (.prCantFort 2) [.sig0CantNext 3],
  .beth (.adCant 1) [.katDenseSubNext 3],
  .beth (.katFilter 2) [.starFanHalf 3],
  .beth (.katFilter 2) [.sig0CantNext 3],
  .beth (.adCant 1) [.punctNext 3],
  .singApex (.singApex1) [.fort 2],
  .beth (.prCantFort 0) [.adCant 1, .punctNext 3],
  .singApex (.singApex1) [.niem1, .fort 2],
  .beth (.disc 2) [.punctNext 3],
  .singApex (.singApex1) [.disc 2],
  .beth (.prCantFort 2) [.punctNext 3],
  .beth (.adCant 1) [.apexDenseOnePtKat 3],
  .beth (.katFilter 2) [.punctNext 3],
  .beth (.adCant 1) [.sepFilterSig 3],
  .beth (.katFilter 2) [.starFanNext 3],
  .beth (.adCant 1) [.katDenseSig 3],
  .succ (.disc 2) [.fsc 2],
  .beth (.prCantFort 2) [.sig0 4],
  .beth (.prCantFort 2) [.sig0CantNext 3, .sig0 4],
  .succ (.disc 2) [.fsc 2, .katSucc 2],
  .beth (.prCantFort 2) [.punctEq 4],
  .beth (.prCantFort 2) [.apexSig0 4],
  .beth (.prCantFort 2) [.starFanHalf 4],
  .beth (.prCantFort 2) [.sig0CantNext 4],
  .beth (.prCantFort 2) [.punctNext 4],
  .singApex (.singApex2) [.katDenseSub3, .disc 2],
  .beth (.adCant 2) [],
  .beth (.prCantFort 0) [.adCant 2],
  .sing (.adBaire) [],
  .sing (.adBaire) [.fort 1],
  .beth (.katFilter 0) [.adCant 2],
  .beth (.katFilter 0) [.fort 3],
  .beth (.katFilter 0) [.adCant 2, .fortCantNext 2],
  .beth (.starFanNext 0) [.disc 3],
  .sing (.baire) [.fort 2],
  .beth (.katFilter 0) [.adCant 2, .punctNext 2],
  .beth (.katFilter 0) [.apexFort 3],
  .beth (.katFilter 0) [.adCant 2, .starFanNext 2],
  .beth (.katFilter 0) [.fortCantNext 3],
  .sing (.sorgBaire) [.fort 2],
  .sing (.treeBaire) [.fort 2],
  .beth (.katFilter 0) [.adCant 2, .punctNext 3],
  .singApex (.singApex1) [.katDenseSub1, .fort 3],
  .beth (.katFilter 0) [.adCant 2, .sig0 4],
  .beth (.katFilter 0) [.fortCantNext 3, .sig0 4],
  .singSucc (.fsb) [.fort 2],
  .sing (.prBaire) [.fort 2],
  .beth (.katFilter 0) [.adCant 2, .punctEq 4],
  .beth (.katFilter 0) [.adCant 2, .apexSig0 4],
  .beth (.katFilter 0) [.adCant 2, .starFanHalf 4],
  .beth (.katFilter 0) [.adCant 2, .sig0CantNext 4],
  .beth (.katFilter 0) [.adCant 2, .punctNext 4],
  .singApex (.singApex2) [.katDenseSub1, .fort 3],
  .beth (.katFilter 0) [.adCant 3],
  .sing (.adBaire) [.fort 2]
]

/-- All `277` sorted ZFC witness recipes (`235` Beth + `15` sing + `14` singApex + `10` succ +
`3` singSucc). -/
def zfcRecipes : List ZfcRecipe :=
  zfcRecipesPart1 ++ zfcRecipesPart2 ++ zfcRecipesPart3

/-- The `277` GCH-core profiles realised in pure ZFC. -/
def zfcWitnessRanks : List Rank8 := zfcRecipes.map zfcAnyRank

/-- Kernel-checked summary of the `277` ZFC witnesses: exact count, strictly sorted keys
(implying `Nodup` in linear time), and GCH-core membership. -/
theorem zfcWitnessRanks_summary :
    zfcWitnessRanks.length = 277 ∧
    isStrictlySorted (zfcWitnessRanks.map Rank8.key) = true ∧
    zfcWitnessRanks.all Rank8.isGchRule = true := by
  decide +kernel

theorem zfcWitnessRanks_length : zfcWitnessRanks.length = 277 := zfcWitnessRanks_summary.1

theorem zfcWitnessRanks_nodup : zfcWitnessRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key zfcWitnessRanks zfcWitnessRanks_summary.2.1

/-- Every profile in `zfcWitnessRanks` is realised by an infinite Hausdorff space in ZFC. -/
theorem zfcWitnessRanks_realised {r : Rank8} (hr : r ∈ zfcWitnessRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases List.mem_map.mp hr with ⟨item, _, rfl⟩
  cases item with
  | beth a l =>
    exact ⟨evalZfcSpace a l, instTopEvalZfc a l, instInfEvalZfc a l,
      instT2EvalZfc a l, denseRank8_evalZfcSpace (a, l)⟩
  | sing a l =>
    exact ⟨evalSingSpace a l, instTopEvalSing a l, instInfEvalSing a l,
      instT2EvalSing a l, denseRank8_evalSingSpace (a, l)⟩
  | singApex a l =>
    exact ⟨evalSingApexSpace a l, instTopEvalSingApex a l, instInfEvalSingApex a l,
      instT2EvalSingApex a l, denseRank8_evalSingApexSpace (a, l)⟩
  | succ a l =>
    exact ⟨evalSuccSpace a l, instTopEvalSucc a l, instInfEvalSucc a l,
      instT2EvalSucc a l, denseRank8_evalSuccSpace (a, l)⟩
  | singSucc a l =>
    exact ⟨evalSingSuccSpace a l, instTopEvalSingSucc a l, instInfEvalSingSucc a l,
      instT2EvalSingSucc a l, denseRank8_evalSingSuccSpace (a, l)⟩

/-- Helper turning any `Nodup` list of realised `Rank8` profiles into a lower bound on
`realisedRows.ncard`. -/
theorem length_le_realisedRows_ncard (ranks : List Rank8) (hnodup : ranks.Nodup)
    (hreal : ∀ r ∈ ranks, ∃ (X : Type) (_ : TopologicalSpace X),
      Infinite X ∧ T2Space X ∧ denseRank8 (classicEightVec X) = r) :
    ranks.length ≤ realisedRows.ncard := by
  have hnodup_row : (ranks.map Rank8.row).Nodup := by
    refine List.Nodup.map_on (fun r₁ hr₁ r₂ hr₂ hrow ↦ ?_) hnodup
    obtain ⟨X₁, _, _, _, h1⟩ := hreal r₁ hr₁
    obtain ⟨X₂, _, _, _, h2⟩ := hreal r₂ hr₂
    exact Rank8.row_injective_of_valid
      (h1 ▸ denseRank8_isDense _) (h1 ▸ denseRank8_isZfcCore X₁)
      (h2 ▸ denseRank8_isDense _) (h2 ▸ denseRank8_isZfcCore X₂) hrow
  have hsub : ((ranks.map Rank8.row).toFinset : Set (Fin 40 → Bool)) ⊆ realisedRows := by
    intro row hrow
    rw [Finset.mem_coe, List.mem_toFinset] at hrow
    rcases List.mem_map.mp hrow with ⟨r, hr, rfl⟩
    obtain ⟨X, tX, hinf, ht2, hrank⟩ := hreal r hr
    exact ⟨X, tX, hinf, ht2, by rw [classicSixRow_eq_rank_row, hrank]⟩
  have hfin : realisedRows.Finite :=
    (Finset.finite_toSet _).subset
      (realisedRows_subset_list zfcCandidates fun X ↦ denseRank8_mem_zfcCandidates X)
  calc
    ranks.length = (ranks.map Rank8.row).length := (List.length_map _).symm
    _ = (ranks.map Rank8.row).toFinset.card :=
      (List.toFinset_card_of_nodup hnodup_row).symm
    _ = ((ranks.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      (Set.ncard_coe_finset _).symm
    _ ≤ realisedRows.ncard := Set.ncard_le_ncard hsub hfin

/-- **ZFC cardinality lower bound**: at least `277` distinct 40-bit Classic Six binary profiles
are realised by infinite Hausdorff spaces in pure ZFC (all inside the `304`-element GCH core,
`91.1%` coverage). -/
theorem realisedRows_ncard_ge_zfc : 277 ≤ realisedRows.ncard := by
  rw [← zfcWitnessRanks_length]
  exact length_le_realisedRows_ncard zfcWitnessRanks zfcWitnessRanks_nodup
    (fun _ hr ↦ zfcWitnessRanks_realised hr)

/-! ### Part 1B: CH additions (+2 profiles → 279 / 304) -/

/-- The `2` additional GCH-core profiles realised under `CH` (`𝔠 = ℵ₁`):
`(0, 1, 1, 0, 0, 1)` via `FinalSegCantor ℵ₀` and `(1, 1, 3, 0, 3, 2)` via
`IndepTailApex (SplitLexCube ℵ₁ × SplitLexCube ℵ₁)`. -/
def chExtraRanks : List Rank8 :=
  [⟨0, 1, 0, 1, 1, 0, 0, 1⟩, ⟨0, 1, 1, 1, 3, 0, 3, 2⟩]

/-- Every profile in `chExtraRanks` is realised under `CH` (`𝔠 = ℵ₁`). -/
theorem chExtraRanks_realised (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph 1)
    {r : Rank8} (hr : r ∈ chExtraRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hsucc : Order.succ (ℵ₀ : Cardinal.{0}) = (𝔠 : Cardinal.{0}) :=
    Cardinal.succ_aleph0.trans hCH.symm
  simp only [chExtraRanks, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl
  · refine ⟨FinalSegCantor (ℵ₀ : Cardinal.{0}) le_rfl, inferInstance,
      FinalSegTop.infinite le_rfl, FinalSegCantor.t2Space le_rfl, ?_⟩
    have hvec := classicSixVec_finalSegCantor (le_rfl : (ℵ₀ : Cardinal.{0}) ≤ ℵ₀)
    have h8 : classicEightVec (FinalSegCantor (ℵ₀ : Cardinal.{0}) le_rfl) =
        fun i ↦ bethChain ((![0, 1, 0, 1, 1, 0, 0, 1] : Fin 8 → Nat) i) := by
      ext i; fin_cases i
      · exact bethChain_zero.symm
      · exact bethChain_one.symm
      · exact (congrFun hvec 0).trans bethChain_zero.symm
      · exact (congrFun hvec 1).trans (hsucc.trans bethChain_one.symm)
      · exact (congrFun hvec 2).trans (hsucc.trans bethChain_one.symm)
      · exact (congrFun hvec 3).trans bethChain_zero.symm
      · exact (congrFun hvec 4).trans bethChain_zero.symm
      · exact (congrFun hvec 5).trans (hsucc.trans bethChain_one.symm)
    rw [h8, denseRank8_comp_strictMono bethChain_strictMono]; decide
  · let Y := SplitLexCube (Order.succ (ℵ₀ : Cardinal.{0})) ×
        SplitLexCube (Order.succ (ℵ₀ : Cardinal.{0}))
    let X := IndepTailApex Y (SplitLexCube.sqDiscreteWitness (Order.le_succ (ℵ₀ : Cardinal.{0})))
    refine ⟨X, inferInstance, IndepTailApex.infinite, inferInstance, ?_⟩
    have hvec := classicSixVec_indepTailApex_splitLexCube_sq
      (Order.le_succ (ℵ₀ : Cardinal.{0})) (small_exp_aleph1_of_ch hsucc.symm)
    have hb2 : bethChain 2 = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
      rw [bethChain_succ, bethChain_one]
    have hb3 : bethChain 3 = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})) := by
      rw [bethChain_succ, hb2]
    have h8 : classicEightVec X =
        fun i ↦ bethChain ((![0, 1, 1, 1, 3, 0, 3, 2] : Fin 8 → Nat) i) := by
      ext i; fin_cases i
      · exact bethChain_zero.symm
      · exact bethChain_one.symm
      · exact (congrFun hvec 0).trans (hsucc.trans bethChain_one.symm)
      · exact (congrFun hvec 1).trans (hsucc.trans bethChain_one.symm)
      · exact (congrFun hvec 2).trans (by
          change (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ Order.succ ℵ₀) = bethChain 3
          rw [hsucc, hb3])
      · exact (congrFun hvec 3).trans bethChain_zero.symm
      · exact (congrFun hvec 4).trans (by
          change (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ Order.succ ℵ₀) = bethChain 3
          rw [hsucc, hb3])
      · exact (congrFun hvec 5).trans (by
          change (2 : Cardinal.{0}) ^ Order.succ ℵ₀ = bethChain 2
          rw [hsucc, hb2])
    rw [h8, denseRank8_comp_strictMono bethChain_strictMono]; decide

/-- Kernel-checked disjointness and GCH-core membership of `chExtraRanks` vs `zfcWitnessRanks`. -/
theorem chExtraRanks_disjoint_zfc :
    (zfcWitnessRanks.all fun r ↦ !chExtraRanks.contains r) = true ∧
    (chExtraRanks.all Rank8.isGchRule) = true ∧
    isStrictlySorted (chExtraRanks.map Rank8.key) = true := by
  decide +kernel

/-- **CH cardinality lower bound**: under `CH` (`𝔠 = ℵ₁`), at least `279` distinct 40-bit
Classic Six binary profiles are realised by infinite Hausdorff spaces (`91.8%` of the
`304`-element GCH core). -/
theorem realisedRows_ncard_ge_of_ch (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph 1) :
    279 ≤ realisedRows.ncard := by
  let ranks : List Rank8 := zfcWitnessRanks ++ chExtraRanks
  have hnodup_extra : chExtraRanks.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key chExtraRanks chExtraRanks_disjoint_zfc.2.2
  have hdisj : ∀ a ∈ zfcWitnessRanks, ∀ b ∈ chExtraRanks, a ≠ b := by
    intro a ha b hb hEq
    subst hEq
    have h := List.all_eq_true.mp chExtraRanks_disjoint_zfc.1 a ha
    simp only [Bool.not_eq_true', List.contains_eq_mem, decide_eq_false_iff_not] at h
    exact h hb
  have hnodup : ranks.Nodup :=
    List.nodup_append.mpr ⟨zfcWitnessRanks_nodup, hnodup_extra, hdisj⟩
  have hlen : ranks.length = 279 := by
    rw [List.length_append, zfcWitnessRanks_length]; rfl
  rw [← hlen]
  refine length_le_realisedRows_ncard ranks hnodup fun r hr ↦ ?_
  rcases List.mem_append.mp hr with hz | hc
  · exact zfcWitnessRanks_realised hz
  · exact chExtraRanks_realised hCH hc

/-! ### Part 1C: GCH additions (+7 profiles → 286 / 304) -/

/-- Atomic GCH-specific infinite Hausdorff spaces on `bethChain`. -/
inductive GchAtom : Type
  | bernSig (k : Nat)
  | fcMaxL
  | fort (k : Nat)
  deriving DecidableEq, Repr

namespace GchAtom

/-- Concrete carrier `Type` of each GCH atomic space. -/
noncomputable def space (hGCH : GCH.{0}) : GchAtom → Type
  | bernSig k =>
      IndepTailApex (BernsteinSigCant (aleph0_le_bethChain k))
        (BernsteinSigCant.discreteWitness (hκ := aleph0_le_bethChain k)) ⊕
        KatetovDenseSub (bethChain k) ((2 : Cardinal.{0}) ^ bethChain k)
  | fcMaxL => FirstCountableCMaxL hGCH
  | fort k => FortCard (bethChain k)

noncomputable instance instTop (hGCH : GCH.{0}) (a : GchAtom) :
    TopologicalSpace (a.space hGCH) := by
  cases a <;> dsimp only [space] <;> infer_instance

theorem instInf (hGCH : GCH.{0}) (a : GchAtom) : Infinite (a.space hGCH) := by
  cases a with
  | bernSig k =>
      have : Infinite (KatetovDenseSub (bethChain k) ((2 : Cardinal.{0}) ^ bethChain k)) :=
        KatetovDenseSub.infinite (aleph0_le_bethChain k) (Cardinal.cantor _).le le_rfl
      exact inferInstanceAs (Infinite (_ ⊕ _))
  | fcMaxL => exact FirstCountableCMaxL.infinite
  | fort k => exact FortCard.infinite (aleph0_le_bethChain k)

theorem instT2 (hGCH : GCH.{0}) (a : GchAtom) : T2Space (a.space hGCH) := by
  cases a <;> dsimp only [space] <;> infer_instance

/-- Exact `bethChain`-level 6-vector of each `GchAtom`. -/
def vec : GchAtom → Fin 6 → Nat
  | bernSig k => ![0, k, k + 3, k + 1, k + 3, k + 2]
  | fcMaxL => ![2, 2, 2, 1, 0, 2]
  | fort k => ![k, k, k, 0, k, k]

theorem sound (hGCH : GCH.{0}) (a : GchAtom) :
    classicSixVec (a.space hGCH) = fun i ↦ bethChain (a.vec i) := by
  cases a with
  | bernSig k =>
    have h := classicSixVec_bernsteinSigCant_apex_sum_katetov (aleph0_le_bethChain k)
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_succ] using hi
  | fcMaxL =>
    have hb2 : bethChain 2 = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
      rw [bethChain_succ, bethChain_one]
    have h := classicSixVec_firstCountableCMaxL hGCH
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, bethChain_zero, bethChain_one, hb2] using hi
  | fort k =>
    have hk := aleph0_le_bethChain k
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, bethChain_zero,
        FortCard.cellularity_eq hk, FortCard.density_eq hk, FortCard.weight_eq hk,
        FortCard.lindelofDegree_eq, FortCard.character_eq hk, FortCard.card_eq hk]

end GchAtom

/-- Disjoint sum of a non-empty list of `GchAtom` spaces under `GCH`. -/
noncomputable def evalGchSpace (hGCH : GCH.{0}) : GchAtom → List GchAtom → Type
  | a, [] => a.space hGCH
  | a, b :: l => a.space hGCH ⊕ evalGchSpace hGCH b l

noncomputable instance instTopEvalGch (hGCH : GCH.{0}) (a : GchAtom) (l : List GchAtom) :
    TopologicalSpace (evalGchSpace hGCH a l) := by
  induction l generalizing a with
  | nil => exact GchAtom.instTop hGCH a
  | cons b t ih =>
    letI := GchAtom.instTop hGCH a
    letI := ih b
    exact inferInstanceAs (TopologicalSpace (a.space hGCH ⊕ evalGchSpace hGCH b t))

theorem instInfEvalGch (hGCH : GCH.{0}) (a : GchAtom) (l : List GchAtom) :
    Infinite (evalGchSpace hGCH a l) := by
  cases l with
  | nil => exact GchAtom.instInf hGCH a
  | cons b t =>
    have : Infinite (a.space hGCH) := GchAtom.instInf hGCH a
    exact inferInstanceAs (Infinite (a.space hGCH ⊕ evalGchSpace hGCH b t))

theorem instT2EvalGch (hGCH : GCH.{0}) (a : GchAtom) (l : List GchAtom) :
    T2Space (evalGchSpace hGCH a l) := by
  induction l generalizing a with
  | nil => exact GchAtom.instT2 hGCH a
  | cons b t ih =>
    have : T2Space (a.space hGCH) := GchAtom.instT2 hGCH a
    have : T2Space (evalGchSpace hGCH b t) := ih b
    exact inferInstanceAs (T2Space (a.space hGCH ⊕ evalGchSpace hGCH b t))

/-- Coordinatewise maximum level vector of a non-empty `GchAtom` recipe. -/
def gchRecipeVec : GchAtom → List GchAtom → Fin 6 → Nat
  | a, [] => a.vec
  | a, b :: l => fun i ↦ max (a.vec i) (gchRecipeVec b l i)

theorem evalGchSpace_sound (hGCH : GCH.{0}) (a : GchAtom) (l : List GchAtom) :
    classicSixVec (evalGchSpace hGCH a l) = fun i ↦ bethChain (gchRecipeVec a l i) := by
  induction l generalizing a with
  | nil => exact GchAtom.sound hGCH a
  | cons b t ih =>
    have : Infinite (a.space hGCH) := GchAtom.instInf hGCH a
    have : Infinite (evalGchSpace hGCH b t) := instInfEvalGch hGCH b t
    ext i
    change classicSixVec (a.space hGCH ⊕ evalGchSpace hGCH b t) i = _
    rw [classicSixVec_sum, congrFun (GchAtom.sound hGCH a) i, congrFun (ih b) i]
    exact (bethChain_strictMono.monotone.map_max).symm

/-- Predicted dense `Rank8` of a `GchAtom` recipe. -/
def gchRecipeRank (p : GchAtom × List GchAtom) : Rank8 :=
  let v := gchRecipeVec p.1 p.2
  denseRankNat8 ![0, 1, v 0, v 1, v 2, v 3, v 4, v 5]

theorem denseRank8_evalGchSpace (hGCH : GCH.{0}) (p : GchAtom × List GchAtom) :
    denseRank8 (classicEightVec (evalGchSpace hGCH p.1 p.2)) = gchRecipeRank p := by
  have hvec := evalGchSpace_sound hGCH p.1 p.2
  have h8 : classicEightVec (evalGchSpace hGCH p.1 p.2) =
      fun i ↦ bethChain ((![0, 1, gchRecipeVec p.1 p.2 0, gchRecipeVec p.1 p.2 1,
        gchRecipeVec p.1 p.2 2, gchRecipeVec p.1 p.2 3, gchRecipeVec p.1 p.2 4,
        gchRecipeVec p.1 p.2 5] : Fin 8 → Nat) i) := by
    ext i; fin_cases i
    · exact bethChain_zero.symm
    · exact bethChain_one.symm
    · exact congrFun hvec 0
    · exact congrFun hvec 1
    · exact congrFun hvec 2
    · exact congrFun hvec 3
    · exact congrFun hvec 4
    · exact congrFun hvec 5
  rw [h8, denseRank8_comp_strictMono bethChain_strictMono]
  rfl

/-- The `7` additional GCH witness recipes. -/
def gchExtraRecipes : List (GchAtom × List GchAtom) := [
  (.bernSig 1, []),
  (.bernSig 2, []),
  (.bernSig 1, [.fort 1]),
  (.bernSig 2, [.fort 1]),
  (.fcMaxL, []),
  (.fcMaxL, [.bernSig 2]),
  (.fcMaxL, [.bernSig 3])
]

/-- The `7` additional GCH-core profiles realised under `GCH`. -/
def gchExtraRanks : List Rank8 := gchExtraRecipes.map gchRecipeRank

/-- Literal list of the `7` GCH `Rank8` profiles (for fast kernel disjointness checks). -/
def gchExtraRanksLit : List Rank8 := [
  ⟨0, 1, 0, 1, 4, 2, 4, 3⟩,
  ⟨0, 1, 0, 2, 5, 3, 5, 4⟩,
  ⟨0, 1, 1, 1, 4, 2, 4, 3⟩,
  ⟨0, 1, 1, 2, 5, 3, 5, 4⟩,
  ⟨0, 1, 2, 2, 2, 1, 0, 2⟩,
  ⟨0, 1, 2, 2, 5, 3, 5, 4⟩,
  ⟨0, 1, 2, 3, 6, 4, 6, 5⟩
]

theorem gchExtraRanks_eq_lit : gchExtraRanks = gchExtraRanksLit := by
  decide +kernel

/-- Kernel-checked summary of `gchExtraRanks`: exact count (`7`), strictly sorted keys,
GCH-core membership, and disjointness from `zfcWitnessRanks` and `chExtraRanks`. -/
theorem gchExtraRanks_summary :
    gchExtraRanksLit.length = 7 ∧
    isStrictlySorted (gchExtraRanksLit.map Rank8.key) = true ∧
    (gchExtraRanksLit.all fun r ↦ !chExtraRanks.contains r && r.isGchRule) = true ∧
    (zfcWitnessRanks.all fun r ↦ !gchExtraRanksLit.contains r) = true := by
  decide +kernel

/-- Every profile in `gchExtraRanks` is realised under `GCH`. -/
theorem gchExtraRanks_realised (hGCH : GCH.{0}) {r : Rank8} (hr : r ∈ gchExtraRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases List.mem_map.mp hr with ⟨p, _, rfl⟩
  exact ⟨evalGchSpace hGCH p.1 p.2, instTopEvalGch hGCH p.1 p.2, instInfEvalGch hGCH p.1 p.2,
    instT2EvalGch hGCH p.1 p.2, denseRank8_evalGchSpace hGCH p⟩

/-- **GCH cardinality lower bound**: under `GCH`, at least `286` distinct 40-bit Classic Six
binary profiles are realised by infinite Hausdorff spaces (`94.1%` of the `304`-element GCH core,
leaving only the `18` set-theoretic frontier profiles). -/
theorem realisedRows_ncard_ge_of_gch (hGCH : GCH.{0}) : 286 ≤ realisedRows.ncard := by
  have hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph 1 :=
    Cardinal.two_power_aleph0.symm.trans ((hGCH ℵ₀ le_rfl).trans Cardinal.succ_aleph0)
  let ranks : List Rank8 := (zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit
  have hnodup_ch : chExtraRanks.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key chExtraRanks chExtraRanks_disjoint_zfc.2.2
  have hnodup_gch : gchExtraRanksLit.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key gchExtraRanksLit gchExtraRanks_summary.2.1
  have hdisj1 : ∀ a ∈ zfcWitnessRanks, ∀ b ∈ chExtraRanks, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    have h := List.all_eq_true.mp chExtraRanks_disjoint_zfc.1 a ha
    simp only [Bool.not_eq_true', List.contains_eq_mem, decide_eq_false_iff_not] at h
    exact h hb
  have hnodup12 : (zfcWitnessRanks ++ chExtraRanks).Nodup :=
    List.nodup_append.mpr ⟨zfcWitnessRanks_nodup, hnodup_ch, hdisj1⟩
  have hdisj2 : ∀ a ∈ zfcWitnessRanks ++ chExtraRanks, ∀ b ∈ gchExtraRanksLit, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    rcases List.mem_append.mp ha with hz | hc
    · have h := List.all_eq_true.mp gchExtraRanks_summary.2.2.2 a hz
      simp only [Bool.not_eq_true', List.contains_eq_mem, decide_eq_false_iff_not] at h
      exact h hb
    · have h := List.all_eq_true.mp gchExtraRanks_summary.2.2.1 a hb
      simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
        decide_eq_false_iff_not] at h
      exact h.1 hc
  have hnodup : ranks.Nodup := List.nodup_append.mpr ⟨hnodup12, hnodup_gch, hdisj2⟩
  have hlen : ranks.length = 286 := by
    rw [List.length_append, List.length_append, zfcWitnessRanks_length, gchExtraRanks_summary.1]
    rfl
  rw [← hlen]
  refine length_le_realisedRows_ncard ranks hnodup fun r hr ↦ ?_
  rcases List.mem_append.mp hr with h12 | hg
  · rcases List.mem_append.mp h12 with hz | hc
    · exact zfcWitnessRanks_realised hz
    · exact chExtraRanks_realised hCH hc
  · exact gchExtraRanks_realised hGCH (gchExtraRanks_eq_lit.symm ▸ hg)

/-! ### Part 1B: Bucket B (Higher Souslin Trees) and Bucket D (First-Countable `ℵ₁`-cc `ℵ₂`) -/

/-- The strictly increasing aleph chain `n ↦ ℵ_n`. -/
private noncomputable def alephNatChain (n : Nat) : Cardinal.{0} := Cardinal.aleph.{0} n

private theorem alephNatChain_strictMono : StrictMono alephNatChain := by
  intro a b hab
  exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast hab)

private theorem denseRank8_of_alephNat_vec {X : Type} [TopologicalSpace X]
    (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1)
    {v : Fin 6 → Nat}
    (hv : classicSixVec X = fun i ↦ alephNatChain (v i)) :
    denseRank8 (classicEightVec X) =
      denseRankNat8 ![0, 1, v 0, v 1, v 2, v 3, v 4, v 5] := by
  have h8 : classicEightVec X =
      fun i ↦ alephNatChain ((![0, 1, v 0, v 1, v 2, v 3, v 4, v 5] : Fin 8 → Nat) i) := by
    ext i; fin_cases i
    · exact Cardinal.aleph_zero.symm
    · exact hCH.trans (by simp [alephNatChain])
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [h8, denseRank8_comp_strictMono alephNatChain_strictMono]

/-- The `4` Bucket B GCH-core profiles (`L < c = χ < d = w = |X|`), realised under
`GCH ∧ ExistsHigherSouslinTrees123`. -/
def bucketBRanksLit : List Rank8 := [
  ⟨0, 1, 1, 2, 2, 0, 1, 2⟩,
  ⟨0, 1, 2, 3, 3, 0, 2, 3⟩,
  ⟨0, 1, 2, 3, 3, 1, 2, 3⟩,
  ⟨0, 1, 3, 4, 4, 2, 3, 4⟩
]

/-- The `2` Bucket D GCH-core profiles (`χ = ℵ₀, c = ℵ₁ = 𝔠, d = w = |X| = ℵ₂, L ∈ {ℵ₁, ℵ₂}`),
realised under `CH ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness`. -/
def bucketDRanksLit : List Rank8 := [
  ⟨0, 1, 1, 2, 2, 1, 0, 2⟩,
  ⟨0, 1, 1, 2, 2, 2, 0, 2⟩
]

/-- Kernel-checked summary of `bucketBRanksLit` and `bucketDRanksLit`: exact counts (`4` and `2`),
strictly sorted keys, GCH-core membership, and mutual disjointness from all `286` earlier GCH
witnesses. -/
theorem bucketsBD_ranks_summary :
    bucketBRanksLit.length = 4 ∧
    bucketDRanksLit.length = 2 ∧
    isStrictlySorted (bucketBRanksLit.map Rank8.key) = true ∧
    isStrictlySorted (bucketDRanksLit.map Rank8.key) = true ∧
    (bucketBRanksLit.all fun r ↦
      !chExtraRanks.contains r && !gchExtraRanksLit.contains r &&
      !bucketDRanksLit.contains r && r.isGchRule) = true ∧
    (bucketDRanksLit.all fun r ↦
      !chExtraRanks.contains r && !gchExtraRanksLit.contains r && r.isGchRule) = true ∧
    (zfcWitnessRanks.all fun r ↦
      !bucketBRanksLit.contains r && !bucketDRanksLit.contains r) = true := by
  decide +kernel

/-- Every one of the `4` Bucket B profiles is realised by an explicit infinite Hausdorff space
under `GCH ∧ ExistsHigherSouslinTrees123`. -/
theorem bucketBRanks_realised (hGCH : GCH.{0}) (hT : ExistsHigherSouslinTrees123)
    {r : Rank8} (hr : r ∈ bucketBRanksLit) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1 := ch_of_gch hGCH
  obtain ⟨⟨T₁⟩, ⟨T₂⟩, ⟨T₃⟩⟩ := hT
  simp only [bucketBRanksLit, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl
  · have : Infinite (HigherSuslinContinuum T₁) :=
      HigherSuslinContinuum.infinite_of_aleph0_le T₁ (Cardinal.aleph0_le_aleph 1)
    refine ⟨HigherSuslinPinned T₁, inferInstance, inferInstance, inferInstance, ?_⟩
    have hv : classicSixVec (HigherSuslinPinned T₁) =
        fun i ↦ alephNatChain (![1, 2, 2, 0, 1, 2] i) := by
      rw [classicSixVec_bucketB_122012 hGCH T₁]
      ext i; fin_cases i <;> simp [alephNatChain]
    rw [denseRank8_of_alephNat_vec hCH hv]; decide
  · have : Infinite (HigherSuslinContinuum T₂) :=
      HigherSuslinContinuum.infinite_of_aleph0_le T₂ (Cardinal.aleph0_le_aleph 2)
    refine ⟨HigherSuslinPinned T₂, inferInstance, inferInstance, inferInstance, ?_⟩
    have hv : classicSixVec (HigherSuslinPinned T₂) =
        fun i ↦ alephNatChain (![2, 3, 3, 0, 2, 3] i) := by
      rw [classicSixVec_bucketB_233023 hGCH T₂]
      ext i; fin_cases i <;> simp [alephNatChain]
    rw [denseRank8_of_alephNat_vec hCH hv]; decide
  · have : Infinite (HigherSuslinContinuum T₂) :=
      HigherSuslinContinuum.infinite_of_aleph0_le T₂ (Cardinal.aleph0_le_aleph 2)
    refine ⟨HigherSuslinPinned T₂ ⊕ NiemytzkiSub 𝔠 le_rfl,
      inferInstance, inferInstance, inferInstance, ?_⟩
    have hv : classicSixVec (HigherSuslinPinned T₂ ⊕ NiemytzkiSub 𝔠 le_rfl) =
        fun i ↦ alephNatChain (![2, 3, 3, 1, 2, 3] i) := by
      rw [classicSixVec_bucketB_233123 hGCH T₂]
      ext i; fin_cases i <;> simp [alephNatChain]
    rw [denseRank8_of_alephNat_vec hCH hv]; decide
  · have : Infinite (HigherSuslinContinuum T₃) :=
      HigherSuslinContinuum.infinite_of_aleph0_le T₃ (Cardinal.aleph0_le_aleph 3)
    refine ⟨HigherSuslinPinned T₃ ⊕ DiscreteCard (Cardinal.aleph.{0} 2),
      inferInstance, inferInstance, inferInstance, ?_⟩
    have hv : classicSixVec (HigherSuslinPinned T₃ ⊕ DiscreteCard (Cardinal.aleph.{0} 2)) =
        fun i ↦ alephNatChain (![3, 4, 4, 2, 3, 4] i) := by
      rw [classicSixVec_bucketB_344234 hGCH T₃]
      ext i; fin_cases i <;> simp [alephNatChain]
    rw [denseRank8_of_alephNat_vec hCH hv]; decide

/-- Every one of the `2` Bucket D profiles is realised by an explicit infinite Hausdorff space
under `CH ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness`. -/
theorem bucketDRanks_realised (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1)
    (hD1 : ExistsBucketD1Witness) (hD2 : ExistsBucketD2Witness)
    {r : Rank8} (hr : r ∈ bucketDRanksLit) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨W₁⟩ := hD1
  obtain ⟨W₂⟩ := hD2
  simp only [bucketDRanksLit, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl
  · refine ⟨BucketD1Space W₁, inferInstance, inferInstance, inferInstance, ?_⟩
    have hv : classicSixVec (BucketD1Space W₁) = fun i ↦ alephNatChain (![1, 2, 2, 1, 0, 2] i) := by
      rw [classicSixVec_bucketD1 hCH W₁]
      ext i; fin_cases i <;> simp [alephNatChain]
    rw [denseRank8_of_alephNat_vec hCH hv]; decide
  · refine ⟨BucketD2Space W₂, inferInstance, inferInstance, inferInstance, ?_⟩
    have hv : classicSixVec (BucketD2Space W₂) = fun i ↦ alephNatChain (![1, 2, 2, 2, 0, 2] i) := by
      rw [classicSixVec_bucketD2 hCH W₂]
      ext i; fin_cases i <;> simp [alephNatChain]
    rw [denseRank8_of_alephNat_vec hCH hv]; decide

/-- Helper: the `286` base GCH witness profiles are duplicate-free and realised under `GCH`. -/
private theorem gchBaseRanks_nodup_and_realised (hGCH : GCH.{0}) :
    let ranks : List Rank8 := (zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit
    ranks.length = 286 ∧ ranks.Nodup ∧
      ∀ r ∈ ranks, ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
        denseRank8 (classicEightVec X) = r := by
  have hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph 1 := ch_of_gch hGCH
  have hnodup_ch : chExtraRanks.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key chExtraRanks chExtraRanks_disjoint_zfc.2.2
  have hnodup_gch : gchExtraRanksLit.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key gchExtraRanksLit gchExtraRanks_summary.2.1
  have hdisj1 : ∀ a ∈ zfcWitnessRanks, ∀ b ∈ chExtraRanks, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    have h := List.all_eq_true.mp chExtraRanks_disjoint_zfc.1 a ha
    simp only [Bool.not_eq_true', List.contains_eq_mem, decide_eq_false_iff_not] at h
    exact h hb
  have hnodup12 : (zfcWitnessRanks ++ chExtraRanks).Nodup :=
    List.nodup_append.mpr ⟨zfcWitnessRanks_nodup, hnodup_ch, hdisj1⟩
  have hdisj2 : ∀ a ∈ zfcWitnessRanks ++ chExtraRanks, ∀ b ∈ gchExtraRanksLit, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    rcases List.mem_append.mp ha with hz | hc
    · have h := List.all_eq_true.mp gchExtraRanks_summary.2.2.2 a hz
      simp only [Bool.not_eq_true', List.contains_eq_mem, decide_eq_false_iff_not] at h
      exact h hb
    · have h := List.all_eq_true.mp gchExtraRanks_summary.2.2.1 a hb
      simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
        decide_eq_false_iff_not] at h
      exact h.1 hc
  refine ⟨?_, List.nodup_append.mpr ⟨hnodup12, hnodup_gch, hdisj2⟩, fun r hr ↦ ?_⟩
  · rw [List.length_append, List.length_append, zfcWitnessRanks_length, gchExtraRanks_summary.1]
    rfl
  · rcases List.mem_append.mp hr with h12 | hg
    · rcases List.mem_append.mp h12 with hz | hc
      · exact zfcWitnessRanks_realised hz
      · exact chExtraRanks_realised hCH hc
    · exact gchExtraRanks_realised hGCH (gchExtraRanks_eq_lit.symm ▸ hg)

/-- **Bucket B GCH cardinality lower bound**: under `GCH ∧ ExistsHigherSouslinTrees123` (certified
consistent with ZFC by `gchAndHigherSouslinTrees123ConsistentWithZFC`), at least `290` distinct
Classic Six profiles (`95.4%` of the `304`-element GCH core) are realised. -/
theorem realisedRows_ncard_ge_of_gch_higherSouslin (hGCH : GCH.{0})
    (hT : ExistsHigherSouslinTrees123) : 290 ≤ realisedRows.ncard := by
  obtain ⟨hlen0, hnodup0, hreal0⟩ := gchBaseRanks_nodup_and_realised hGCH
  have hnodupB : bucketBRanksLit.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key bucketBRanksLit bucketsBD_ranks_summary.2.2.1
  have hdisjB : ∀ a ∈ (zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit,
      ∀ b ∈ bucketBRanksLit, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    rcases List.mem_append.mp ha with h12 | hg
    · rcases List.mem_append.mp h12 with hz | hc
      · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.2 a hz
        simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
          decide_eq_false_iff_not] at h
        exact h.1 hb
      · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.1 a hb
        simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
          decide_eq_false_iff_not] at h
        exact h.1.1.1 hc
    · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.1 a hb
      simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
        decide_eq_false_iff_not] at h
      exact h.1.1.2 hg
  let ranks := ((zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit) ++ bucketBRanksLit
  have hnodup : ranks.Nodup := List.nodup_append.mpr ⟨hnodup0, hnodupB, hdisjB⟩
  have hlen : ranks.length = 290 := by
    rw [List.length_append, hlen0, bucketsBD_ranks_summary.1]
  rw [← hlen]
  refine length_le_realisedRows_ncard ranks hnodup fun r hr ↦ ?_
  rcases List.mem_append.mp hr with h0 | hB
  · exact hreal0 r h0
  · exact bucketBRanks_realised hGCH hT hB

/-- **Bucket D GCH cardinality lower bound**: under
`GCH ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness` (certified consistent with ZFC by
`gchAndBucketDWitnessesConsistentWithZFC`), at least `288` distinct Classic Six profiles (`94.7%`
of the `304`-element GCH core) are realised. -/
theorem realisedRows_ncard_ge_of_gch_bucketD (hGCH : GCH.{0})
    (hD1 : ExistsBucketD1Witness) (hD2 : ExistsBucketD2Witness) : 288 ≤ realisedRows.ncard := by
  have hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1 := ch_of_gch hGCH
  obtain ⟨hlen0, hnodup0, hreal0⟩ := gchBaseRanks_nodup_and_realised hGCH
  have hnodupD : bucketDRanksLit.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key bucketDRanksLit bucketsBD_ranks_summary.2.2.2.1
  have hdisjD : ∀ a ∈ (zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit,
      ∀ b ∈ bucketDRanksLit, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    rcases List.mem_append.mp ha with h12 | hg
    · rcases List.mem_append.mp h12 with hz | hc
      · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.2 a hz
        simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
          decide_eq_false_iff_not] at h
        exact h.2 hb
      · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.1 a hb
        simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
          decide_eq_false_iff_not] at h
        exact h.1.1 hc
    · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.1 a hb
      simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
        decide_eq_false_iff_not] at h
      exact h.1.2 hg
  let ranks := ((zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit) ++ bucketDRanksLit
  have hnodup : ranks.Nodup := List.nodup_append.mpr ⟨hnodup0, hnodupD, hdisjD⟩
  have hlen : ranks.length = 288 := by
    rw [List.length_append, hlen0, bucketsBD_ranks_summary.2.1]
  rw [← hlen]
  refine length_le_realisedRows_ncard ranks hnodup fun r hr ↦ ?_
  rcases List.mem_append.mp hr with h0 | hD
  · exact hreal0 r h0
  · exact bucketDRanks_realised hCH hD1 hD2 hD

/-- **Combined Buckets B + D GCH cardinality lower bound**: under `GCH` together with
`ExistsHigherSouslinTrees123`, `ExistsBucketD1Witness`, and `ExistsBucketD2Witness`, at least
`292` distinct Classic Six profiles (`96.1%` of the `304`-element GCH core) are realised, leaving
`12` GCH-core frontier profiles (Buckets A and C). -/
theorem realisedRows_ncard_ge_of_gch_bucketsBD (hGCH : GCH.{0})
    (hT : ExistsHigherSouslinTrees123)
    (hD1 : ExistsBucketD1Witness) (hD2 : ExistsBucketD2Witness) : 292 ≤ realisedRows.ncard := by
  have hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1 := ch_of_gch hGCH
  obtain ⟨hlen0, hnodup0, hreal0⟩ := gchBaseRanks_nodup_and_realised hGCH
  have hnodupB : bucketBRanksLit.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key bucketBRanksLit bucketsBD_ranks_summary.2.2.1
  have hnodupD : bucketDRanksLit.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key bucketDRanksLit bucketsBD_ranks_summary.2.2.2.1
  have hdisjBD : ∀ a ∈ bucketBRanksLit, ∀ b ∈ bucketDRanksLit, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.1 a ha
    simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
      decide_eq_false_iff_not] at h
    exact h.1.2 hb
  have hnodupBD : (bucketBRanksLit ++ bucketDRanksLit).Nodup :=
    List.nodup_append.mpr ⟨hnodupB, hnodupD, hdisjBD⟩
  have hdisj0 : ∀ a ∈ (zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit,
      ∀ b ∈ bucketBRanksLit ++ bucketDRanksLit, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    rcases List.mem_append.mp hb with hB | hD
    · rcases List.mem_append.mp ha with h12 | hg
      · rcases List.mem_append.mp h12 with hz | hc
        · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.2 a hz
          simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
            decide_eq_false_iff_not] at h
          exact h.1 hB
        · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.1 a hB
          simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
            decide_eq_false_iff_not] at h
          exact h.1.1.1 hc
      · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.1 a hB
        simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
          decide_eq_false_iff_not] at h
        exact h.1.1.2 hg
    · rcases List.mem_append.mp ha with h12 | hg
      · rcases List.mem_append.mp h12 with hz | hc
        · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.2 a hz
          simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
            decide_eq_false_iff_not] at h
          exact h.2 hD
        · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.1 a hD
          simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
            decide_eq_false_iff_not] at h
          exact h.1.1 hc
      · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.1 a hD
        simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
          decide_eq_false_iff_not] at h
        exact h.1.2 hg
  let ranks :=
    ((zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit) ++ (bucketBRanksLit ++ bucketDRanksLit)
  have hnodup : ranks.Nodup := List.nodup_append.mpr ⟨hnodup0, hnodupBD, hdisj0⟩
  have hlen : ranks.length = 292 := by
    rw [List.length_append, hlen0, List.length_append,
      bucketsBD_ranks_summary.1, bucketsBD_ranks_summary.2.1]
  rw [← hlen]
  refine length_le_realisedRows_ncard ranks hnodup fun r hr ↦ ?_
  rcases List.mem_append.mp hr with h0 | hBD
  · exact hreal0 r h0
  · rcases List.mem_append.mp hBD with hB | hD
    · exact bucketBRanks_realised hGCH hT hB
    · exact bucketDRanks_realised hCH hD1 hD2 hD

/-! ### Part 2: Conditional (`ℵ₆ < 𝔠`) witness evaluators (677 gap profiles) -/

/-- Atomic infinite Hausdorff spaces instantiated on the 12-level chain `condChain`
available under `ℵ₆ < 𝔠`. -/
inductive CondAtom : Type
  | disc (i : Nat)
  | fort (i : Nat)
  | sig0 (i : Nat)
  | sub (i : Fin 8)
  | cdcube (i : Fin 8)
  | sorg (i : Fin 8)
  | niem (i : Fin 8)
  | adSub (i : Fin 8)
  | prSub (i : Fin 8)
  | sepFilter
  | adCant (b : Nat)
  | fortCantNext (b : Nat)
  | sig0CantNext (b : Nat)
  | katFilter (b : Nat)
  | starFanNext (b : Nat)
  | katDenseSig (b : Nat)
  | sepFilterSig (b : Nat)
  deriving DecidableEq, Repr

namespace CondAtom

/-- Concrete carrier `Type` of each conditional atomic space under `ℵ₆ < 𝔠`. -/
noncomputable def space (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0})) :
    CondAtom → Type
  | disc i => DiscreteCard (condChain i)
  | fort i => FortCard (condChain i)
  | sig0 i => SigmaZero (condChain i)
  | sub i => SubspaceCantor (condChain i.val) (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | cdcube i =>
      CountableDenseCube (condChain i.val) (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | sorg i => SorgenfreySub (condChain i.val) (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | niem i => NiemytzkiSub (condChain i.val) (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | adSub i =>
      AlexandroffDup
        (SubspaceCantor (condChain i.val) (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt)))
  | prSub i =>
      PixleyRoy
        (SubspaceCantor (condChain i.val) (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt)))
  | sepFilter => SeparableFilterSpace
  | adCant b => AlexandroffDup (CantorCube (bethChain b))
  | fortCantNext b => FortCard (bethChain b) × CantorCube (2 ^ bethChain b)
  | sig0CantNext b => SigmaZero (bethChain b) × CantorCube (2 ^ bethChain b)
  | katFilter b => KatetovDiscrete (bethChain b) ⊕ FilterSpace (bethChain b)
  | starFanNext b => StarFan (SigmaZero (bethChain b) × CantorCube (2 ^ bethChain b))
  | katDenseSig b => KatetovDenseSig (bethChain b)
  | sepFilterSig b => SepFilterSig (bethChain b)

noncomputable instance instTop (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    (a : CondAtom) : TopologicalSpace (a.space h) := by
  cases a <;> dsimp only [space] <;> infer_instance

theorem instInf (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    (a : CondAtom) : Infinite (a.space h) := by
  cases a with
  | disc i => exact DiscreteCard.infinite (aleph0_le_condChain h i)
  | fort i => exact FortCard.infinite (aleph0_le_condChain h i)
  | sig0 i => exact SigmaZero.infinite (aleph0_le_condChain h i)
  | sub i =>
    exact SubspaceCantor.infinite (aleph0_le_condChain h i.val)
      (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | cdcube i =>
    exact CountableDenseCube.infinite (aleph0_le_condChain h i.val)
      (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | sorg i =>
    exact SorgenfreySub.infinite (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | niem i =>
    exact NiemytzkiSub.infinite (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | adSub i =>
    have : Infinite (SubspaceCantor (condChain i.val)
        (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))) :=
      SubspaceCantor.infinite (aleph0_le_condChain h i.val)
        (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
    exact AlexandroffDup.infinite
  | prSub i =>
    have : Infinite (SubspaceCantor (condChain i.val)
        (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))) :=
      SubspaceCantor.infinite (aleph0_le_condChain h i.val)
        (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
    exact PixleyRoy.infinite
  | sepFilter => exact SeparableFilterSpace.infinite
  | adCant b =>
    have : Infinite (CantorCube (bethChain b)) := CantorCube.infinite (aleph0_le_bethChain b)
    exact AlexandroffDup.infinite
  | fortCantNext b =>
    have : Infinite (FortCard (bethChain b)) := FortCard.infinite (aleph0_le_bethChain b)
    have : Infinite (CantorCube (2 ^ bethChain b)) :=
      CantorCube.infinite ((aleph0_le_bethChain b).trans (Cardinal.cantor _).le)
    exact inferInstanceAs (Infinite (FortCard (bethChain b) × CantorCube (2 ^ bethChain b)))
  | sig0CantNext b =>
    have : Infinite (SigmaZero (bethChain b)) := SigmaZero.infinite (aleph0_le_bethChain b)
    have : Infinite (CantorCube (2 ^ bethChain b)) :=
      CantorCube.infinite ((aleph0_le_bethChain b).trans (Cardinal.cantor _).le)
    exact inferInstanceAs (Infinite (SigmaZero (bethChain b) × CantorCube (2 ^ bethChain b)))
  | katFilter b =>
    have : Infinite (KatetovDiscrete (bethChain b)) :=
      KatetovDiscrete.infinite (aleph0_le_bethChain b)
    exact inferInstanceAs (Infinite (KatetovDiscrete (bethChain b) ⊕ FilterSpace (bethChain b)))
  | starFanNext b =>
    have : Infinite (SigmaZero (bethChain b)) := SigmaZero.infinite (aleph0_le_bethChain b)
    have : Infinite (CantorCube (2 ^ bethChain b)) :=
      CantorCube.infinite ((aleph0_le_bethChain b).trans (Cardinal.cantor _).le)
    exact StarFan.infinite
  | katDenseSig b => exact KatetovDenseSig.infinite (aleph0_le_bethChain b)
  | sepFilterSig b => exact SepFilterSig.infinite (aleph0_le_bethChain b)

theorem instT2 (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    (a : CondAtom) : T2Space (a.space h) := by
  cases a with
  | sepFilterSig b => exact SepFilterSig.t2Space (aleph0_le_bethChain b)
  | _ => dsimp only [space]; infer_instance

/-- The exact `condChain`-level 6-vector `(c, d, w, L, χ, card)` of each conditional atom. -/
def vec : CondAtom → Fin 6 → Nat
  | disc i => ![i, i, i, i, 0, i]
  | fort i => ![i, i, i, 0, i, i]
  | sig0 i => ![0, i, i, 0, i, i]
  | sub i => ![0, 0, 0, 0, 0, i.val]
  | cdcube i => ![0, 0, i.val, 0, i.val, 0]
  | sorg i => ![0, 0, i.val, 0, 0, i.val]
  | niem i => ![0, 0, i.val, i.val, 0, i.val]
  | adSub i => ![i.val, i.val, i.val, 0, 0, i.val]
  | prSub i => ![0, i.val, i.val, i.val, 0, i.val]
  | sepFilter => ![0, 0, 8, 7, 8, 7]
  | adCant b =>
      let k := condBethIdx b
      let k1 := condBethIdx (b + 1)
      ![k1, k1, k1, 0, k, k1]
  | fortCantNext b =>
      let k := condBethIdx b
      let k1 := condBethIdx (b + 1)
      let k2 := condBethIdx (b + 2)
      ![k, k, k1, 0, k1, k2]
  | sig0CantNext b =>
      let k := condBethIdx b
      let k1 := condBethIdx (b + 1)
      let k2 := condBethIdx (b + 2)
      ![0, k, k1, 0, k1, k2]
  | katFilter b =>
      let k := condBethIdx b
      let k1 := condBethIdx (b + 1)
      let k2 := condBethIdx (b + 2)
      ![k, k, k2, k2, k1, k2]
  | starFanNext b =>
      let k := condBethIdx b
      let k2 := condBethIdx (b + 2)
      ![0, k, k2, 0, k2, k2]
  | katDenseSig b =>
      let k := condBethIdx b
      let k1 := condBethIdx (b + 1)
      let k2 := condBethIdx (b + 2)
      ![0, k, k2, k2, k1, k2]
  | sepFilterSig b =>
      let k := condBethIdx b
      let k1 := condBethIdx (b + 1)
      let k2 := condBethIdx (b + 2)
      ![0, k, k2, k1, k2, k1]

/-- Soundness: every `CondAtom`'s `classicSixVec` equals `condChain ∘ vec`. -/
theorem sound (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0})) (a : CondAtom) :
    classicSixVec (a.space h) = fun j ↦ condChain (a.vec j) := by
  cases a with
  | disc i =>
    have hi := aleph0_le_condChain h i
    ext j; fin_cases j <;>
      simp [space, vec, classicSixVec, condChain_zero,
        DiscreteCard.cellularity_eq hi, DiscreteCard.density_eq hi, DiscreteCard.weight_eq hi,
        DiscreteCard.lindelofDegree_eq hi, DiscreteCard.character_eq, DiscreteCard.card_eq hi]
  | fort i =>
    have hi := aleph0_le_condChain h i
    ext j; fin_cases j <;>
      simp [space, vec, classicSixVec, condChain_zero,
        FortCard.cellularity_eq hi, FortCard.density_eq hi, FortCard.weight_eq hi,
        FortCard.lindelofDegree_eq, FortCard.character_eq hi, FortCard.card_eq hi]
  | sig0 i =>
    have hi := aleph0_le_condChain h i
    ext j; fin_cases j <;>
      simp [space, vec, classicSixVec, condChain_zero,
        SigmaZero.cellularity_eq, SigmaZero.density_eq hi, SigmaZero.weight_eq hi,
        SigmaZero.lindelofDegree_eq, SigmaZero.character_eq hi, SigmaZero.card_eq hi]
  | sub i =>
    have hi1 := aleph0_le_condChain h i.val
    have hi2 := condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt)
    ext j; fin_cases j <;>
      simp [space, vec, classicSixVec, condChain_zero,
        SubspaceCantor.cellularity_eq hi2, SubspaceCantor.density_eq hi2,
        SubspaceCantor.weight_eq hi2, SubspaceCantor.lindelofDegree_eq hi2,
        SubspaceCantor.character_eq hi2, SubspaceCantor.card_eq hi1 hi2]
  | cdcube i =>
    have hi1 := aleph0_le_condChain h i.val
    have hi2 := condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt)
    ext j; fin_cases j <;>
      simp [space, vec, classicSixVec, condChain_zero,
        CountableDenseCube.cellularity_eq hi2, CountableDenseCube.density_eq hi2,
        CountableDenseCube.weight_eq hi1 hi2, CountableDenseCube.lindelofDegree_eq hi2,
        CountableDenseCube.character_eq hi1 hi2, CountableDenseCube.card_eq hi2]
  | sorg i =>
    have hi1 := aleph0_le_condChain h i.val
    have hi2 := condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt)
    ext j; fin_cases j <;>
      simp [space, vec, classicSixVec, condChain_zero,
        SorgenfreySub.cellularity_eq hi2, SorgenfreySub.density_eq hi2,
        SorgenfreySub.weight_eq hi1 hi2, SorgenfreySub.lindelofDegree_eq hi2,
        SorgenfreySub.character_eq hi2, SorgenfreySub.card_eq hi1 hi2]
  | niem i =>
    have hi1 := aleph0_le_condChain h i.val
    have hi2 := condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt)
    ext j; fin_cases j <;>
      simp [space, vec, classicSixVec, condChain_zero,
        NiemytzkiSub.cellularity_eq hi2, NiemytzkiSub.density_eq hi2,
        NiemytzkiSub.weight_eq hi1 hi2, NiemytzkiSub.lindelofDegree_eq hi1 hi2,
        NiemytzkiSub.character_eq hi2, NiemytzkiSub.card_eq hi1 hi2]
  | adSub i =>
    have hi1 := aleph0_le_condChain h i.val
    have hi2 := condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt)
    have hv := classicSixVec_alexandroffDup_subspaceCantor hi1 hi2
    ext j; have hj := congrFun hv j
    fin_cases j <;> simpa [space, vec, condChain_zero] using hj
  | prSub i =>
    have hi1 := aleph0_le_condChain h i.val
    have hi2 := condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt)
    have hv := classicSixVec_pixleyRoy_subspaceCantor hi1 hi2
    ext j; have hj := congrFun hv j
    fin_cases j <;> simpa [space, vec, condChain_zero] using hj
  | sepFilter =>
    have h7 : condChain 7 = (𝔠 : Cardinal.{0}) := condChain_seven
    have h8 : condChain 8 = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
      change bethChain 2 = _; rw [bethChain_succ, bethChain_one]
    ext j; fin_cases j <;>
      simp [space, vec, classicSixVec, condChain_zero, h7, h8,
        SeparableFilterSpace.cellularity_eq, SeparableFilterSpace.density_eq,
        SeparableFilterSpace.weight_eq, SeparableFilterSpace.lindelofDegree_eq,
        SeparableFilterSpace.character_eq, SeparableFilterSpace.card_eq]
  | adCant b =>
    have hv := classicSixVec_alexandroffDup_cantor (aleph0_le_bethChain b)
    ext j; have hj := congrFun hv j
    fin_cases j <;>
      simpa [space, vec, condChain_zero, condChain_condBethIdx, bethChain_succ] using hj
  | fortCantNext b =>
    have hv := classicSixVec_fort_prod_cantorTwoPow (aleph0_le_bethChain b)
    ext j; have hj := congrFun hv j
    fin_cases j <;>
      simpa [space, vec, condChain_zero, condChain_condBethIdx, bethChain_succ] using hj
  | sig0CantNext b =>
    have hb := aleph0_le_bethChain b
    have hv := classicSixVec_sigmaZero_prod_cantor hb (Cardinal.cantor (bethChain b)).le le_rfl
    ext j; have hj := congrFun hv j
    fin_cases j <;>
      simpa [space, vec, condChain_zero, condChain_condBethIdx, bethChain_succ] using hj
  | katFilter b =>
    have hv := classicSixVec_katetov_sum_filter (aleph0_le_bethChain b)
    ext j; have hj := congrFun hv j
    fin_cases j <;>
      simpa [space, vec, condChain_condBethIdx, bethChain_succ] using hj
  | starFanNext b =>
    have hb := aleph0_le_bethChain b
    have hv := classicSixVec_starFan_sigmaZero_prod_cantor hb (Cardinal.cantor _).le le_rfl
    ext j; have hj := congrFun hv j
    fin_cases j <;>
      simpa [space, vec, condChain_zero, condChain_condBethIdx, bethChain_succ] using hj
  | katDenseSig b =>
    have hv := classicSixVec_katetovDenseSig (aleph0_le_bethChain b)
    ext j; have hj := congrFun hv j
    fin_cases j <;>
      simpa [space, vec, condChain_zero, condChain_condBethIdx, bethChain_succ] using hj
  | sepFilterSig b =>
    have hv := classicSixVec_sepFilterSig (aleph0_le_bethChain b)
    ext j; have hj := congrFun hv j
    fin_cases j <;>
      simpa [space, vec, condChain_zero, condChain_condBethIdx, bethChain_succ] using hj

end CondAtom

/-- Disjoint sum of a non-empty list of `CondAtom` spaces under `ℵ₆ < 𝔠`. -/
noncomputable def evalCondSpace (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0})) :
    CondAtom → List CondAtom → Type
  | a, [] => a.space h
  | a, b :: l => a.space h ⊕ evalCondSpace h b l

noncomputable instance instTopEvalCond
    (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    (a : CondAtom) (l : List CondAtom) : TopologicalSpace (evalCondSpace h a l) := by
  induction l generalizing a with
  | nil => exact CondAtom.instTop h a
  | cons b t ih =>
    letI := CondAtom.instTop h a
    letI := ih b
    exact inferInstanceAs (TopologicalSpace (a.space h ⊕ evalCondSpace h b t))

theorem instInfEvalCond (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    (a : CondAtom) (l : List CondAtom) : Infinite (evalCondSpace h a l) := by
  cases l with
  | nil => exact CondAtom.instInf h a
  | cons b t =>
    have : Infinite (a.space h) := CondAtom.instInf h a
    exact inferInstanceAs (Infinite (a.space h ⊕ evalCondSpace h b t))

theorem instT2EvalCond (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    (a : CondAtom) (l : List CondAtom) : T2Space (evalCondSpace h a l) := by
  induction l generalizing a with
  | nil => exact CondAtom.instT2 h a
  | cons b t ih =>
    have : T2Space (a.space h) := CondAtom.instT2 h a
    have : T2Space (evalCondSpace h b t) := ih b
    exact inferInstanceAs (T2Space (a.space h ⊕ evalCondSpace h b t))

/-- Coordinatewise maximum level vector of a non-empty `CondAtom` recipe. -/
def condRecipeVec : CondAtom → List CondAtom → Fin 6 → Nat
  | a, [] => a.vec
  | a, b :: l => fun j ↦ max (a.vec j) (condRecipeVec b l j)

theorem evalCondSpace_sound (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    (a : CondAtom) (l : List CondAtom) :
    classicSixVec (evalCondSpace h a l) = fun j ↦ condChain (condRecipeVec a l j) := by
  induction l generalizing a with
  | nil => exact CondAtom.sound h a
  | cons b t ih =>
    have : Infinite (a.space h) := CondAtom.instInf h a
    have : Infinite (evalCondSpace h b t) := instInfEvalCond h b t
    ext j
    change classicSixVec (a.space h ⊕ evalCondSpace h b t) j = _
    rw [classicSixVec_sum, congrFun (CondAtom.sound h a) j, congrFun (ih b) j]
    exact ((condChain_strictMono h).monotone.map_max).symm

/-- Predicted dense `Rank8` of a `CondAtom` recipe. -/
def condRecipeRank (p : CondAtom × List CondAtom) : Rank8 :=
  let v := condRecipeVec p.1 p.2
  denseRankNat8 ![0, 7, v 0, v 1, v 2, v 3, v 4, v 5]

theorem denseRank8_evalCondSpace (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    (p : CondAtom × List CondAtom) :
    denseRank8 (classicEightVec (evalCondSpace h p.1 p.2)) = condRecipeRank p := by
  have hvec := evalCondSpace_sound h p.1 p.2
  have h8 : classicEightVec (evalCondSpace h p.1 p.2) =
      fun j ↦ condChain ((![0, 7, condRecipeVec p.1 p.2 0, condRecipeVec p.1 p.2 1,
        condRecipeVec p.1 p.2 2, condRecipeVec p.1 p.2 3, condRecipeVec p.1 p.2 4,
        condRecipeVec p.1 p.2 5] : Fin 8 → Nat) j) := by
    ext j
    fin_cases j
    · exact condChain_zero.symm
    · exact condChain_seven.symm
    · exact congrFun hvec 0
    · exact congrFun hvec 1
    · exact congrFun hvec 2
    · exact congrFun hvec 3
    · exact congrFun hvec 4
    · exact congrFun hvec 5
  rw [h8, denseRank8_comp_strictMono (condChain_strictMono h)]
  rfl

/-- Atomic spaces on `condSingChain` (`0 ↦ ℵ₀`, `1 ↦ ℵ₁`, `2 ↦ 𝔠`, `3 ↦ ℶ_ω`, `4 ↦ ℶ_ω ^ ℵ₀`). -/
inductive CondSingAtom : Type
  | baire
  | sorgBaire
  | treeBaire
  | adBaire
  | prBaire
  | fortAleph1
  deriving DecidableEq, Repr

namespace CondSingAtom

/-- Concrete carrier `Type` of each conditional singular-`ω` atom. -/
noncomputable def space : CondSingAtom → Type
  | baire => BaireSpace bethOmega
  | sorgBaire => SorgenfreyBaire bethOmega
  | treeBaire => TreeSpace bethOmega
  | adBaire => AlexandroffDup (BaireSpace bethOmega)
  | prBaire => PixleyRoy (BaireSpace bethOmega) ⊕ DiscreteCard bethOmega
  | fortAleph1 => FortCard (Cardinal.aleph.{0} 1)

noncomputable instance instTop (a : CondSingAtom) : TopologicalSpace a.space := by
  cases a <;> dsimp only [space] <;> infer_instance

theorem instInf (a : CondSingAtom) : Infinite a.space := by
  cases a with
  | baire => exact BaireSpace.infinite aleph0_le_bethOmega
  | sorgBaire => exact SorgenfreyBaire.infinite aleph0_le_bethOmega
  | treeBaire => exact TreeSpace.infinite aleph0_le_bethOmega
  | adBaire =>
    have : Infinite (BaireSpace bethOmega) := BaireSpace.infinite aleph0_le_bethOmega
    exact AlexandroffDup.infinite
  | prBaire =>
    have : Infinite (BaireSpace bethOmega) := BaireSpace.infinite aleph0_le_bethOmega
    have : Infinite (PixleyRoy (BaireSpace bethOmega)) := PixleyRoy.infinite
    exact inferInstanceAs (Infinite (PixleyRoy (BaireSpace bethOmega) ⊕ DiscreteCard bethOmega))
  | fortAleph1 =>
    have ha1 : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 1 := by
      rw [← Cardinal.aleph_zero]
      exact Cardinal.aleph_le_aleph.mpr (by exact_mod_cast Nat.zero_le 1)
    exact FortCard.infinite ha1

theorem instT2 (a : CondSingAtom) : T2Space a.space := by
  cases a <;> dsimp only [space] <;> infer_instance

/-- The exact `condSingChain`-level 6-vector of each conditional singular-`ω` atom. -/
def vec : CondSingAtom → Fin 6 → Nat
  | baire => ![3, 3, 3, 3, 0, 4]
  | sorgBaire => ![3, 3, 4, 3, 0, 4]
  | treeBaire => ![3, 3, 4, 4, 0, 4]
  | adBaire => ![4, 4, 4, 3, 0, 4]
  | prBaire => ![3, 4, 4, 4, 0, 4]
  | fortAleph1 => ![1, 1, 1, 0, 1, 1]

theorem sound (a : CondSingAtom) : classicSixVec a.space = fun i ↦ condSingChain (a.vec i) := by
  cases a with
  | baire =>
    have h := classicSixVec_baireSpace aleph0_le_bethOmega
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, condSingChain] using hi
  | sorgBaire =>
    have h := classicSixVec_sorgenfreyBaire aleph0_le_bethOmega
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, condSingChain] using hi
  | treeBaire =>
    have h := classicSixVec_treeSpace aleph0_le_bethOmega
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, condSingChain] using hi
  | adBaire =>
    have h := classicSixVec_alexandroffDup_baireSpace aleph0_le_bethOmega
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, condSingChain] using hi
  | prBaire =>
    have h := classicSixVec_pixleyRoy_baireSpace_sum_discrete aleph0_le_bethOmega
    ext i; have hi := congrFun h i
    fin_cases i <;> simpa [space, vec, condSingChain] using hi
  | fortAleph1 =>
    have ha1 : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 1 := by
      rw [← Cardinal.aleph_zero]
      exact Cardinal.aleph_le_aleph.mpr (by exact_mod_cast Nat.zero_le 1)
    ext i; fin_cases i <;>
      simp [space, vec, classicSixVec, condSingChain,
        FortCard.cellularity_eq ha1, FortCard.density_eq ha1, FortCard.weight_eq ha1,
        FortCard.lindelofDegree_eq, FortCard.character_eq ha1, FortCard.card_eq ha1]

end CondSingAtom

/-- Disjoint sum of a non-empty list of `CondSingAtom` spaces. -/
noncomputable def evalCondSingSpace : CondSingAtom → List CondSingAtom → Type
  | a, [] => a.space
  | a, b :: l => a.space ⊕ evalCondSingSpace b l

noncomputable instance instTopEvalCondSing (a : CondSingAtom) (l : List CondSingAtom) :
    TopologicalSpace (evalCondSingSpace a l) := by
  induction l generalizing a with
  | nil => exact CondSingAtom.instTop a
  | cons b t ih =>
    letI := CondSingAtom.instTop a
    letI := ih b
    exact inferInstanceAs (TopologicalSpace (a.space ⊕ evalCondSingSpace b t))

theorem instInfEvalCondSing (a : CondSingAtom) (l : List CondSingAtom) :
    Infinite (evalCondSingSpace a l) := by
  cases l with
  | nil => exact CondSingAtom.instInf a
  | cons b t =>
    have : Infinite a.space := CondSingAtom.instInf a
    exact inferInstanceAs (Infinite (a.space ⊕ evalCondSingSpace b t))

theorem instT2EvalCondSing (a : CondSingAtom) (l : List CondSingAtom) :
    T2Space (evalCondSingSpace a l) := by
  induction l generalizing a with
  | nil => exact CondSingAtom.instT2 a
  | cons b t ih =>
    have : T2Space a.space := CondSingAtom.instT2 a
    have : T2Space (evalCondSingSpace b t) := ih b
    exact inferInstanceAs (T2Space (a.space ⊕ evalCondSingSpace b t))

/-- Coordinatewise maximum level vector of a non-empty `CondSingAtom` recipe. -/
def condSingRecipeVec : CondSingAtom → List CondSingAtom → Fin 6 → Nat
  | a, [] => a.vec
  | a, b :: l => fun i ↦ max (a.vec i) (condSingRecipeVec b l i)

theorem evalCondSingSpace_sound (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    (a : CondSingAtom) (l : List CondSingAtom) :
    classicSixVec (evalCondSingSpace a l) = fun i ↦ condSingChain (condSingRecipeVec a l i) := by
  induction l generalizing a with
  | nil => exact CondSingAtom.sound a
  | cons b t ih =>
    have : Infinite a.space := CondSingAtom.instInf a
    have : Infinite (evalCondSingSpace b t) := instInfEvalCondSing b t
    ext i
    change classicSixVec (a.space ⊕ evalCondSingSpace b t) i = _
    rw [classicSixVec_sum, congrFun (CondSingAtom.sound a) i, congrFun (ih b) i]
    exact ((condSingChain_strictMono h).monotone.map_max).symm

/-- Predicted dense `Rank8` of a `CondSingAtom` recipe. -/
def condSingRecipeRank (p : CondSingAtom × List CondSingAtom) : Rank8 :=
  let v := condSingRecipeVec p.1 p.2
  denseRankNat8 ![0, 2, v 0, v 1, v 2, v 3, v 4, v 5]

theorem denseRank8_evalCondSingSpace
    (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    (p : CondSingAtom × List CondSingAtom) :
    denseRank8 (classicEightVec (evalCondSingSpace p.1 p.2)) = condSingRecipeRank p := by
  have hvec := evalCondSingSpace_sound h p.1 p.2
  have h8 : classicEightVec (evalCondSingSpace p.1 p.2) =
      fun j ↦ condSingChain ((![0, 2, condSingRecipeVec p.1 p.2 0, condSingRecipeVec p.1 p.2 1,
        condSingRecipeVec p.1 p.2 2, condSingRecipeVec p.1 p.2 3, condSingRecipeVec p.1 p.2 4,
        condSingRecipeVec p.1 p.2 5] : Fin 8 → Nat) j) := by
    ext j
    fin_cases j
    · rfl
    · rfl
    · exact congrFun hvec 0
    · exact congrFun hvec 1
    · exact congrFun hvec 2
    · exact congrFun hvec 3
    · exact congrFun hvec 4
    · exact congrFun hvec 5
  rw [h8, denseRank8_comp_strictMono (condSingChain_strictMono h)]
  rfl

/-- Predicted dense `Rank8` of a unified conditional recipe (`CondAtom` or `CondSingAtom`). -/
def condAnyRank : (CondAtom × List CondAtom ⊕ CondSingAtom × List CondSingAtom) → Rank8
  | .inl p => condRecipeRank p
  | .inr p => condSingRecipeRank p

/-- Part 1 of the `677` sorted conditional gap-profile witness recipes. -/
def condRecipesPart1 :
    List (CondAtom × List CondAtom ⊕ CondSingAtom × List CondSingAtom) := [
  .inl (.disc 0, [.sub 1]),
  .inl (.disc 0, [.sorg 1, .sub 1]),
  .inl (.disc 0, [.sorg 1, .sub 7]),
  .inl (.disc 0, [.cdcube 1]),
  .inl (.disc 0, [.cdcube 1, .sub 1]),
  .inl (.disc 0, [.cdcube 1, .sub 7]),
  .inl (.disc 0, [.sorg 1, .niem 1, .sub 1]),
  .inl (.disc 0, [.sorg 1, .niem 1, .sub 7]),
  .inl (.disc 0, [.cdcube 1, .niem 1, .sub 1]),
  .inl (.disc 0, [.cdcube 1, .niem 1, .sub 7]),
  .inl (.disc 0, [.sorg 7, .cdcube 1, .sub 7]),
  .inl (.disc 0, [.cdcube 7, .sub 1]),
  .inl (.disc 0, [.sorg 7, .niem 1, .sub 7]),
  .inl (.disc 0, [.sorg 7, .niem 1, .cdcube 1, .sub 7]),
  .inl (.disc 0, [.cdcube 7, .niem 1, .sub 1]),
  .inl (.disc 0, [.cdcube 7, .niem 1, .sub 7]),
  .inl (.disc 0, [.cdcube 7, .niem 1, .fortCantNext 0]),
  .inl (.disc 0, [.sorg 7, .niem 7, .cdcube 1, .sub 7]),
  .inl (.disc 0, [.starFanNext 0, .niem 1, .fortCantNext 0]),
  .inl (.disc 0, [.sig0 1]),
  .inl (.disc 0, [.sig0 1, .sub 7]),
  .inl (.disc 0, [.prSub 1, .sorg 1, .niem 1, .sub 1]),
  .inl (.disc 0, [.prSub 1, .sorg 1, .niem 1, .sub 7]),
  .inl (.disc 0, [.sig0 1, .niem 1]),
  .inl (.disc 0, [.sig0 1, .niem 1, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 7, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 7, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 7, .fortCantNext 0]),
  .inl (.disc 0, [.prSub 1, .sorg 7, .niem 1, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 7, .niem 1, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 7, .niem 1]),
  .inl (.disc 0, [.sig0 1, .cdcube 7, .niem 1, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 7, .niem 1, .fortCantNext 0]),
  .inl (.disc 0, [.prSub 1, .sorg 7, .niem 7, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 7, .niem 7, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 7, .niem 7, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 7, .niem 7, .fortCantNext 0]),
  .inl (.disc 0, [.sig0 1, .starFanNext 0, .fortCantNext 0]),
  .inl (.disc 0, [.sig0 1, .starFanNext 0, .niem 1, .fortCantNext 0]),
  .inl (.sepFilter, [.sig0 1]),
  .inl (.sepFilter, [.sig0 1, .fortCantNext 0]),
  .inl (.disc 0, [.sig0 1, .katFilter 0, .cdcube 7, .fortCantNext 0]),
  .inl (.sepFilter, [.sig0 1, .katFilter 0, .fortCantNext 0]),
  .inl (.disc 0, [.sig0 7, .niem 1]),
  .inl (.disc 0, [.sig0 7, .niem 1, .fortCantNext 0]),
  .inl (.disc 0, [.prSub 7, .sorg 7, .niem 7, .sig0 1, .sub 7]),
  .inl (.disc 0, [.sig0 7, .starFanNext 0, .niem 1, .fortCantNext 0]),
  .inl (.disc 0, [.sig0 7, .sig0CantNext 1, .niem 1]),
  .inl (.disc 0, [.sig0 8, .niem 1]),
  .inl (.disc 0, [.sig0 8, .niem 1, .sig0CantNext 1]),
  .inl (.disc 0, [.sig0 8, .starFanNext 1, .niem 1, .sig0CantNext 1]),
  .inl (.disc 0, [.sig0 8, .sig0CantNext 2, .niem 1]),
  .inl (.adSub 1, [.sorg 1, .disc 0, .sub 1]),
  .inl (.adSub 1, [.sorg 1, .disc 0, .sub 7]),
  .inl (.fort 1, [.disc 0]),
  .inl (.fort 1, [.disc 0, .sub 7]),
  .inl (.disc 1, [.disc 0]),
  .inl (.disc 1, [.disc 0, .sub 7]),
  .inl (.disc 1, [.fort 1]),
  .inl (.disc 1, [.fort 1, .sub 7]),
  .inl (.adSub 1, [.sorg 7, .disc 0, .sub 7]),
  .inl (.fort 1, [.sorg 7, .disc 0, .sub 7]),
  .inl (.fort 1, [.cdcube 7, .disc 0]),
  .inl (.fort 1, [.cdcube 7, .disc 0, .sub 7]),
  .inl (.fort 1, [.cdcube 7, .disc 0, .fortCantNext 0]),
  .inl (.disc 1, [.sorg 7, .disc 0, .sub 7]),
  .inl (.disc 1, [.sorg 7, .fort 1, .sub 7]),
  .inl (.disc 1, [.cdcube 7]),
  .inl (.disc 1, [.cdcube 7, .sub 7]),
  .inl (.disc 1, [.cdcube 7, .fortCantNext 0]),
  .inl (.disc 1, [.sorg 7, .niem 7, .disc 0, .sub 7]),
  .inl (.disc 1, [.sorg 7, .niem 7, .fort 1, .sub 7]),
  .inl (.disc 1, [.cdcube 7, .niem 7, .sub 7]),
  .inl (.disc 1, [.cdcube 7, .niem 7, .fortCantNext 0]),
  .inl (.fort 1, [.starFanNext 0, .disc 0, .fortCantNext 0]),
  .inl (.disc 1, [.starFanNext 0, .fortCantNext 0]),
  .inl (.disc 1, [.sepFilter]),
  .inl (.disc 1, [.sepFilter, .fortCantNext 0]),
  .inl (.disc 1, [.katFilter 0, .cdcube 7, .fortCantNext 0]),
  .inl (.disc 1, [.sepFilter, .katFilter 0, .fortCantNext 0]),
  .inl (.fort 1, [.sig0 7, .disc 0]),
  .inl (.fort 1, [.sig0 7, .disc 0, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 7]),
  .inl (.disc 1, [.sig0 7, .fortCantNext 0]),
  .inl (.disc 1, [.prSub 7, .sorg 7, .niem 7, .disc 0, .sub 7]),
  .inl (.disc 1, [.prSub 7, .sorg 7, .niem 7, .fort 1, .sub 7]),
  .inl (.disc 1, [.sig0 7, .niem 7]),
  .inl (.disc 1, [.sig0 7, .niem 7, .fortCantNext 0]),
  .inl (.fort 1, [.sig0 7, .starFanNext 0, .disc 0, .fortCantNext 0]),
  .inl (.fort 1, [.sig0 7, .sig0CantNext 1, .disc 0]),
  .inl (.disc 1, [.sig0 7, .starFanNext 0, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 7, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 7, .sepFilter]),
  .inl (.disc 1, [.sig0 7, .sepFilter, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 7, .sepFilter, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 7, .katFilter 0, .fortCantNext 0])
]

/-- Part 2 of the `677` sorted conditional gap-profile witness recipes. -/
def condRecipesPart2 :
    List (CondAtom × List CondAtom ⊕ CondSingAtom × List CondSingAtom) := [
  .inl (.disc 1, [.sig0 7, .sepFilter, .katFilter 0, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 7, .sepFilter, .katFilter 0, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 7, .sepFilterSig 1, .katFilter 0, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 7, .starFanNext 1, .katFilter 0, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 7, .katDenseSig 1, .sepFilter, .sig0CantNext 1]),
  .inl (.fort 1, [.sig0 8, .disc 0]),
  .inl (.fort 1, [.sig0 8, .disc 0, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 8]),
  .inl (.disc 1, [.sig0 8, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 8, .sepFilter]),
  .inl (.disc 1, [.sig0 8, .sepFilter, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 8, .sepFilter, .katFilter 0]),
  .inl (.disc 1, [.sig0 8, .sepFilter, .katFilter 0, .sig0CantNext 1]),
  .inl (.fort 1, [.sig0 8, .starFanNext 1, .disc 0, .sig0CantNext 1]),
  .inl (.fort 1, [.sig0 8, .sig0CantNext 2, .disc 0]),
  .inl (.disc 1, [.sig0 8, .starFanNext 1, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 8, .sig0CantNext 2]),
  .inl (.disc 1, [.sig0 8, .starFanNext 1, .sepFilter, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 8, .sig0CantNext 2, .sepFilter]),
  .inl (.disc 1, [.sig0 8, .sepFilterSig 1, .katFilter 0]),
  .inl (.disc 1, [.sig0 8, .starFanNext 1, .katFilter 0, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 8, .sig0CantNext 2, .katFilter 0]),
  .inl (.disc 1, [.sig0 8, .katDenseSig 1, .sepFilter, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 8, .starFanNext 1, .katDenseSig 1, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 8, .sig0CantNext 2, .katDenseSig 1]),
  .inl (.disc 1, [.sig0 8, .sepFilterSig 2, .katDenseSig 1, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 8, .starFanNext 2, .katDenseSig 1, .sig0CantNext 2]),
  .inl (.disc 1, [.sig0 8, .katDenseSig 2, .sig0CantNext 2]),
  .inl (.disc 1, [.sig0 9, .katFilter 0]),
  .inl (.disc 1, [.sig0 9, .katFilter 0, .sig0CantNext 2]),
  .inl (.disc 1, [.sig0 9, .starFanNext 2, .katFilter 0, .sig0CantNext 2]),
  .inl (.disc 1, [.sig0 9, .sig0CantNext 3, .katFilter 0]),
  .inl (.adSub 7, [.sorg 7, .disc 0, .fort 1, .sub 7]),
  .inl (.adSub 7, [.sorg 7, .disc 1, .disc 0, .sub 7]),
  .inl (.adSub 7, [.sorg 7, .disc 1, .fort 1, .sub 7]),
  .inl (.fort 7, [.disc 1]),
  .inl (.fort 7, [.disc 1, .fortCantNext 0]),
  .inl (.disc 7, [.fort 1]),
  .inl (.fort 7, [.starFanNext 0, .disc 1, .fortCantNext 0]),
  .inl (.fort 7, [.fortCantNext 1, .disc 1]),
  .inl (.fort 7, [.sig0 8, .disc 1]),
  .inl (.fort 7, [.sig0 8, .disc 1, .fortCantNext 1]),
  .inl (.fort 7, [.sig0 8, .starFanNext 1, .disc 1, .fortCantNext 1]),
  .inl (.fort 7, [.sig0 8, .sig0CantNext 2, .disc 1]),
  .inl (.adCant 1, [.disc 1, .fort 7, .fortCantNext 0]),
  .inl (.fort 8, [.disc 1]),
  .inl (.fort 8, [.disc 1, .fortCantNext 1]),
  .inl (.disc 8, [.fort 1]),
  .inr (.baire, [.fortAleph1]),
  .inl (.fort 8, [.starFanNext 1, .disc 1, .fortCantNext 1]),
  .inl (.fort 8, [.fortCantNext 2, .disc 1]),
  .inr (.sorgBaire, [.fortAleph1]),
  .inr (.treeBaire, [.fortAleph1]),
  .inl (.fort 8, [.sig0 9, .disc 1]),
  .inl (.fort 8, [.sig0 9, .disc 1, .fortCantNext 2]),
  .inr (.prBaire, [.fortAleph1]),
  .inl (.fort 8, [.sig0 9, .starFanNext 2, .disc 1, .fortCantNext 2]),
  .inl (.fort 8, [.sig0 9, .sig0CantNext 3, .disc 1]),
  .inl (.adCant 2, [.disc 1, .fort 8, .fortCantNext 1]),
  .inr (.adBaire, [.fortAleph1]),
  .inl (.disc 0, [.sorg 1, .sub 2]),
  .inl (.disc 0, [.cdcube 1, .sub 2]),
  .inl (.disc 0, [.sorg 1, .niem 1, .sub 2]),
  .inl (.disc 0, [.cdcube 1, .niem 1, .sub 2]),
  .inl (.disc 0, [.sorg 2, .cdcube 1, .sub 2]),
  .inl (.disc 0, [.sorg 2, .cdcube 1, .sub 7]),
  .inl (.disc 0, [.cdcube 2, .sub 1]),
  .inl (.disc 0, [.sorg 2, .niem 1, .sub 2]),
  .inl (.disc 0, [.sorg 2, .niem 1, .sub 7]),
  .inl (.disc 0, [.sorg 2, .niem 1, .cdcube 1, .sub 2]),
  .inl (.disc 0, [.sorg 2, .niem 1, .cdcube 1, .sub 7]),
  .inl (.disc 0, [.cdcube 2, .niem 1, .sub 1]),
  .inl (.disc 0, [.cdcube 2, .niem 1, .sub 2]),
  .inl (.disc 0, [.cdcube 2, .niem 1, .sub 7]),
  .inl (.disc 0, [.sorg 2, .niem 2, .cdcube 1, .sub 2]),
  .inl (.disc 0, [.sorg 2, .niem 2, .cdcube 1, .sub 7]),
  .inl (.disc 0, [.sorg 7, .niem 1, .cdcube 2, .sub 7]),
  .inl (.disc 0, [.cdcube 7, .niem 1, .sub 2]),
  .inl (.disc 0, [.sorg 7, .niem 2, .cdcube 1, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sub 2]),
  .inl (.disc 0, [.prSub 1, .sorg 1, .niem 1, .sub 2]),
  .inl (.disc 0, [.sig0 1, .niem 1, .sub 2]),
  .inl (.disc 0, [.sig0 1, .sorg 2, .sub 2]),
  .inl (.disc 0, [.sig0 1, .sorg 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 2]),
  .inl (.disc 0, [.sig0 1, .cdcube 2, .sub 2]),
  .inl (.disc 0, [.sig0 1, .cdcube 2, .sub 7]),
  .inl (.disc 0, [.prSub 1, .sorg 2, .niem 1, .sub 2]),
  .inl (.disc 0, [.prSub 1, .sorg 2, .niem 1, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 2, .niem 1, .sub 2]),
  .inl (.disc 0, [.sig0 1, .sorg 2, .niem 1, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 2, .niem 1]),
  .inl (.disc 0, [.sig0 1, .cdcube 2, .niem 1, .sub 2]),
  .inl (.disc 0, [.sig0 1, .cdcube 2, .niem 1, .sub 7]),
  .inl (.disc 0, [.prSub 1, .sorg 2, .niem 2, .sub 2]),
  .inl (.disc 0, [.prSub 1, .sorg 2, .niem 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 2, .niem 2, .sub 2])
]

/-- Part 3 of the `677` sorted conditional gap-profile witness recipes. -/
def condRecipesPart3 :
    List (CondAtom × List CondAtom ⊕ CondSingAtom × List CondSingAtom) := [
  .inl (.disc 0, [.sig0 1, .sorg 2, .niem 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 2, .niem 2, .sub 2]),
  .inl (.disc 0, [.sig0 1, .cdcube 2, .niem 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 7, .cdcube 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 7, .sub 2]),
  .inl (.disc 0, [.sig0 1, .sorg 7, .niem 1, .cdcube 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 7, .niem 1, .sub 2]),
  .inl (.disc 0, [.prSub 1, .sorg 7, .niem 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 7, .niem 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 7, .niem 2, .cdcube 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 7, .niem 2, .sub 2]),
  .inl (.disc 0, [.sig0 1, .cdcube 7, .niem 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 7, .niem 2, .fortCantNext 0]),
  .inl (.disc 0, [.sig0 1, .sorg 7, .niem 7, .cdcube 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .starFanNext 0, .niem 2, .fortCantNext 0]),
  .inl (.disc 0, [.sig0 2, .niem 1]),
  .inl (.disc 0, [.sig0 2, .niem 1, .sub 7]),
  .inl (.disc 0, [.prSub 2, .sorg 2, .niem 2, .sig0 1, .sub 2]),
  .inl (.disc 0, [.prSub 2, .sorg 2, .niem 2, .sig0 1, .sub 7]),
  .inl (.disc 0, [.sig0 2, .sorg 7, .niem 1, .sub 7]),
  .inl (.disc 0, [.sig0 2, .cdcube 7, .niem 1]),
  .inl (.disc 0, [.sig0 2, .cdcube 7, .niem 1, .sub 7]),
  .inl (.disc 0, [.sig0 2, .cdcube 7, .niem 1, .fortCantNext 0]),
  .inl (.disc 0, [.prSub 2, .sorg 7, .niem 2, .sig0 1, .sub 7]),
  .inl (.disc 0, [.prSub 2, .sorg 7, .niem 7, .sig0 1, .sub 7]),
  .inl (.disc 0, [.sig0 2, .starFanNext 0, .niem 1, .fortCantNext 0]),
  .inl (.adSub 1, [.sorg 1, .disc 0, .sub 2]),
  .inl (.fort 1, [.disc 0, .sub 2]),
  .inl (.disc 1, [.disc 0, .sub 2]),
  .inl (.disc 1, [.fort 1, .sub 2]),
  .inl (.adSub 1, [.sorg 2, .disc 0, .sub 2]),
  .inl (.adSub 1, [.sorg 2, .disc 0, .sub 7]),
  .inl (.fort 1, [.sorg 2, .disc 0, .sub 2]),
  .inl (.fort 1, [.sorg 2, .disc 0, .sub 7]),
  .inl (.fort 1, [.cdcube 2, .disc 0]),
  .inl (.fort 1, [.cdcube 2, .disc 0, .sub 2]),
  .inl (.fort 1, [.cdcube 2, .disc 0, .sub 7]),
  .inl (.disc 1, [.sorg 2, .disc 0, .sub 2]),
  .inl (.disc 1, [.sorg 2, .disc 0, .sub 7]),
  .inl (.disc 1, [.sorg 2, .fort 1, .sub 2]),
  .inl (.disc 1, [.sorg 2, .fort 1, .sub 7]),
  .inl (.disc 1, [.cdcube 2]),
  .inl (.disc 1, [.cdcube 2, .sub 2]),
  .inl (.disc 1, [.cdcube 2, .sub 7]),
  .inl (.disc 1, [.sorg 2, .niem 2, .disc 0, .sub 2]),
  .inl (.disc 1, [.sorg 2, .niem 2, .disc 0, .sub 7]),
  .inl (.disc 1, [.sorg 2, .niem 2, .fort 1, .sub 2]),
  .inl (.disc 1, [.sorg 2, .niem 2, .fort 1, .sub 7]),
  .inl (.disc 1, [.cdcube 2, .niem 2, .sub 2]),
  .inl (.disc 1, [.cdcube 2, .niem 2, .sub 7]),
  .inl (.fort 1, [.sorg 7, .disc 0, .cdcube 2, .sub 7]),
  .inl (.fort 1, [.cdcube 7, .disc 0, .sub 2]),
  .inl (.disc 1, [.sorg 7, .cdcube 2, .sub 7]),
  .inl (.disc 1, [.cdcube 7, .sub 2]),
  .inl (.disc 1, [.sorg 7, .niem 2, .disc 0, .sub 7]),
  .inl (.disc 1, [.sorg 7, .niem 2, .fort 1, .sub 7]),
  .inl (.disc 1, [.sorg 7, .niem 2, .cdcube 2, .sub 7]),
  .inl (.disc 1, [.cdcube 7, .niem 2, .sub 2]),
  .inl (.disc 1, [.cdcube 7, .niem 2, .sub 7]),
  .inl (.disc 1, [.cdcube 7, .niem 2, .fortCantNext 0]),
  .inl (.disc 1, [.sorg 7, .niem 7, .cdcube 2, .sub 7]),
  .inl (.disc 1, [.starFanNext 0, .niem 2, .fortCantNext 0]),
  .inl (.fort 1, [.sig0 2, .disc 0]),
  .inl (.fort 1, [.sig0 2, .disc 0, .sub 7]),
  .inl (.disc 1, [.sig0 2]),
  .inl (.disc 1, [.sig0 2, .sub 7]),
  .inl (.disc 1, [.prSub 2, .sorg 2, .niem 2, .disc 0, .sub 2]),
  .inl (.disc 1, [.prSub 2, .sorg 2, .niem 2, .disc 0, .sub 7]),
  .inl (.disc 1, [.prSub 2, .sorg 2, .niem 2, .fort 1, .sub 2]),
  .inl (.disc 1, [.prSub 2, .sorg 2, .niem 2, .fort 1, .sub 7]),
  .inl (.disc 1, [.sig0 2, .niem 2]),
  .inl (.disc 1, [.sig0 2, .niem 2, .sub 7]),
  .inl (.fort 1, [.sig0 2, .sorg 7, .disc 0, .sub 7]),
  .inl (.fort 1, [.sig0 2, .cdcube 7, .disc 0]),
  .inl (.fort 1, [.sig0 2, .cdcube 7, .disc 0, .sub 7]),
  .inl (.fort 1, [.sig0 2, .cdcube 7, .disc 0, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 2, .sorg 7, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 7, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 7, .fortCantNext 0]),
  .inl (.disc 1, [.prSub 2, .sorg 7, .niem 2, .disc 0, .sub 7]),
  .inl (.disc 1, [.prSub 2, .sorg 7, .niem 2, .fort 1, .sub 7]),
  .inl (.disc 1, [.sig0 2, .sorg 7, .niem 2, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 7, .niem 2]),
  .inl (.disc 1, [.sig0 2, .cdcube 7, .niem 2, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 7, .niem 2, .fortCantNext 0]),
  .inl (.disc 1, [.prSub 2, .sorg 7, .niem 7, .disc 0, .sub 7]),
  .inl (.disc 1, [.prSub 2, .sorg 7, .niem 7, .fort 1, .sub 7]),
  .inl (.disc 1, [.sig0 2, .sorg 7, .niem 7, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 7, .niem 7, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 7, .niem 7, .fortCantNext 0]),
  .inl (.fort 1, [.sig0 2, .starFanNext 0, .disc 0, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 2, .starFanNext 0, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 2, .starFanNext 0, .niem 2, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 2, .sepFilter]),
  .inl (.disc 1, [.sig0 2, .sepFilter, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 2, .katFilter 0, .cdcube 7, .fortCantNext 0])
]

/-- Part 4 of the `677` sorted conditional gap-profile witness recipes. -/
def condRecipesPart4 :
    List (CondAtom × List CondAtom ⊕ CondSingAtom × List CondSingAtom) := [
  .inl (.disc 1, [.sig0 2, .sepFilter, .katFilter 0, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 7, .niem 2]),
  .inl (.disc 1, [.sig0 7, .niem 2, .fortCantNext 0]),
  .inl (.disc 1, [.prSub 7, .sorg 7, .niem 7, .sig0 2, .sub 7]),
  .inl (.disc 1, [.sig0 7, .starFanNext 0, .niem 2, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 7, .sig0CantNext 1, .niem 2]),
  .inl (.disc 1, [.sig0 8, .niem 2]),
  .inl (.disc 1, [.sig0 8, .niem 2, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 8, .starFanNext 1, .niem 2, .sig0CantNext 1]),
  .inl (.disc 1, [.sig0 8, .sig0CantNext 2, .niem 2]),
  .inl (.adSub 2, [.sorg 2, .disc 0, .fort 1, .sub 2]),
  .inl (.adSub 2, [.sorg 2, .disc 0, .fort 1, .sub 7]),
  .inl (.adSub 2, [.sorg 2, .disc 1, .disc 0, .sub 2]),
  .inl (.adSub 2, [.sorg 2, .disc 1, .disc 0, .sub 7]),
  .inl (.adSub 2, [.sorg 2, .disc 1, .fort 1, .sub 2]),
  .inl (.adSub 2, [.sorg 2, .disc 1, .fort 1, .sub 7]),
  .inl (.fort 2, [.disc 1]),
  .inl (.fort 2, [.disc 1, .sub 7]),
  .inl (.disc 2, [.fort 1]),
  .inl (.disc 2, [.fort 1, .sub 7]),
  .inl (.adSub 2, [.sorg 7, .disc 0, .fort 1, .sub 7]),
  .inl (.adSub 2, [.sorg 7, .disc 1, .disc 0, .sub 7]),
  .inl (.adSub 2, [.sorg 7, .disc 1, .fort 1, .sub 7]),
  .inl (.fort 2, [.sorg 7, .disc 1, .sub 7]),
  .inl (.fort 2, [.cdcube 7, .disc 1]),
  .inl (.fort 2, [.cdcube 7, .disc 1, .sub 7]),
  .inl (.fort 2, [.cdcube 7, .disc 1, .fortCantNext 0]),
  .inl (.disc 2, [.sorg 7, .fort 1, .sub 7]),
  .inl (.disc 2, [.sorg 7, .niem 7, .fort 1, .sub 7]),
  .inl (.fort 2, [.starFanNext 0, .disc 1, .fortCantNext 0]),
  .inl (.fort 2, [.sig0 7, .disc 1]),
  .inl (.fort 2, [.sig0 7, .disc 1, .fortCantNext 0]),
  .inl (.disc 2, [.prSub 7, .sorg 7, .niem 7, .fort 1, .sub 7]),
  .inl (.fort 2, [.sig0 7, .starFanNext 0, .disc 1, .fortCantNext 0]),
  .inl (.fort 2, [.sig0 7, .sig0CantNext 1, .disc 1]),
  .inl (.fort 2, [.sig0 8, .disc 1]),
  .inl (.fort 2, [.sig0 8, .disc 1, .sig0CantNext 1]),
  .inl (.fort 2, [.sig0 8, .starFanNext 1, .disc 1, .sig0CantNext 1]),
  .inl (.fort 2, [.sig0 8, .sig0CantNext 2, .disc 1]),
  .inl (.adSub 7, [.sorg 7, .disc 1, .fort 2, .sub 7]),
  .inl (.adSub 7, [.sorg 7, .disc 2, .fort 1, .sub 7]),
  .inl (.disc 0, [.sorg 2, .cdcube 1, .sub 3]),
  .inl (.disc 0, [.sorg 2, .niem 1, .sub 3]),
  .inl (.disc 0, [.sorg 2, .niem 1, .cdcube 1, .sub 3]),
  .inl (.disc 0, [.cdcube 2, .niem 1, .sub 3]),
  .inl (.disc 0, [.sorg 2, .niem 2, .cdcube 1, .sub 3]),
  .inl (.disc 0, [.sorg 3, .niem 1, .cdcube 2, .sub 3]),
  .inl (.disc 0, [.sorg 3, .niem 1, .cdcube 2, .sub 7]),
  .inl (.disc 0, [.cdcube 3, .niem 1, .sub 2]),
  .inl (.disc 0, [.sorg 3, .niem 2, .cdcube 1, .sub 3]),
  .inl (.disc 0, [.sorg 3, .niem 2, .cdcube 1, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 2, .sub 3]),
  .inl (.disc 0, [.sig0 1, .cdcube 2, .sub 3]),
  .inl (.disc 0, [.prSub 1, .sorg 2, .niem 1, .sub 3]),
  .inl (.disc 0, [.sig0 1, .sorg 2, .niem 1, .sub 3]),
  .inl (.disc 0, [.sig0 1, .cdcube 2, .niem 1, .sub 3]),
  .inl (.disc 0, [.prSub 1, .sorg 2, .niem 2, .sub 3]),
  .inl (.disc 0, [.sig0 1, .sorg 2, .niem 2, .sub 3]),
  .inl (.disc 0, [.sig0 1, .cdcube 2, .niem 2, .sub 3]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .cdcube 2, .sub 3]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .cdcube 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 3, .sub 2]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .niem 1, .cdcube 2, .sub 3]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .niem 1, .cdcube 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 3, .niem 1, .sub 2]),
  .inl (.disc 0, [.prSub 1, .sorg 3, .niem 2, .sub 3]),
  .inl (.disc 0, [.prSub 1, .sorg 3, .niem 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .niem 2, .sub 3]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .niem 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .niem 2, .cdcube 2, .sub 3]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .niem 2, .cdcube 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 3, .niem 2, .sub 2]),
  .inl (.disc 0, [.sig0 1, .cdcube 3, .niem 2, .sub 3]),
  .inl (.disc 0, [.sig0 1, .cdcube 3, .niem 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .niem 3, .cdcube 2, .sub 3]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .niem 3, .cdcube 2, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 7, .niem 2, .cdcube 3, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 7, .niem 2, .sub 3]),
  .inl (.disc 0, [.sig0 1, .sorg 7, .niem 3, .cdcube 2, .sub 7]),
  .inl (.disc 0, [.sig0 2, .niem 1, .sub 3]),
  .inl (.disc 0, [.prSub 2, .sorg 2, .niem 2, .sig0 1, .sub 3]),
  .inl (.disc 0, [.sig0 2, .sorg 3, .niem 1, .sub 3]),
  .inl (.disc 0, [.sig0 2, .sorg 3, .niem 1, .sub 7]),
  .inl (.disc 0, [.sig0 2, .cdcube 3, .niem 1]),
  .inl (.disc 0, [.sig0 2, .cdcube 3, .niem 1, .sub 3]),
  .inl (.disc 0, [.sig0 2, .cdcube 3, .niem 1, .sub 7]),
  .inl (.disc 0, [.prSub 2, .sorg 3, .niem 2, .sig0 1, .sub 3]),
  .inl (.disc 0, [.prSub 2, .sorg 3, .niem 2, .sig0 1, .sub 7]),
  .inl (.disc 0, [.prSub 2, .sorg 3, .niem 3, .sig0 1, .sub 3]),
  .inl (.disc 0, [.prSub 2, .sorg 3, .niem 3, .sig0 1, .sub 7]),
  .inl (.disc 0, [.sig0 2, .sorg 7, .niem 1, .cdcube 3, .sub 7]),
  .inl (.disc 0, [.sig0 2, .cdcube 7, .niem 1, .sub 3]),
  .inl (.disc 0, [.prSub 2, .sorg 7, .niem 3, .sig0 1, .sub 7]),
  .inl (.adSub 1, [.sorg 2, .disc 0, .sub 3]),
  .inl (.fort 1, [.sorg 2, .disc 0, .sub 3]),
  .inl (.fort 1, [.cdcube 2, .disc 0, .sub 3]),
  .inl (.disc 1, [.sorg 2, .disc 0, .sub 3])
]

/-- Part 5 of the `677` sorted conditional gap-profile witness recipes. -/
def condRecipesPart5 :
    List (CondAtom × List CondAtom ⊕ CondSingAtom × List CondSingAtom) := [
  .inl (.disc 1, [.sorg 2, .fort 1, .sub 3]),
  .inl (.disc 1, [.cdcube 2, .sub 3]),
  .inl (.disc 1, [.sorg 2, .niem 2, .disc 0, .sub 3]),
  .inl (.disc 1, [.sorg 2, .niem 2, .fort 1, .sub 3]),
  .inl (.disc 1, [.cdcube 2, .niem 2, .sub 3]),
  .inl (.fort 1, [.sorg 3, .disc 0, .cdcube 2, .sub 3]),
  .inl (.fort 1, [.sorg 3, .disc 0, .cdcube 2, .sub 7]),
  .inl (.fort 1, [.cdcube 3, .disc 0, .sub 2]),
  .inl (.disc 1, [.sorg 3, .cdcube 2, .sub 3]),
  .inl (.disc 1, [.sorg 3, .cdcube 2, .sub 7]),
  .inl (.disc 1, [.cdcube 3, .sub 2]),
  .inl (.disc 1, [.sorg 3, .niem 2, .disc 0, .sub 3]),
  .inl (.disc 1, [.sorg 3, .niem 2, .disc 0, .sub 7]),
  .inl (.disc 1, [.sorg 3, .niem 2, .fort 1, .sub 3]),
  .inl (.disc 1, [.sorg 3, .niem 2, .fort 1, .sub 7]),
  .inl (.disc 1, [.sorg 3, .niem 2, .cdcube 2, .sub 3]),
  .inl (.disc 1, [.sorg 3, .niem 2, .cdcube 2, .sub 7]),
  .inl (.disc 1, [.cdcube 3, .niem 2, .sub 2]),
  .inl (.disc 1, [.cdcube 3, .niem 2, .sub 3]),
  .inl (.disc 1, [.cdcube 3, .niem 2, .sub 7]),
  .inl (.disc 1, [.sorg 3, .niem 3, .cdcube 2, .sub 3]),
  .inl (.disc 1, [.sorg 3, .niem 3, .cdcube 2, .sub 7]),
  .inl (.disc 1, [.sorg 7, .niem 2, .cdcube 3, .sub 7]),
  .inl (.disc 1, [.cdcube 7, .niem 2, .sub 3]),
  .inl (.disc 1, [.sorg 7, .niem 3, .cdcube 2, .sub 7]),
  .inl (.fort 1, [.sig0 2, .disc 0, .sub 3]),
  .inl (.disc 1, [.sig0 2, .sub 3]),
  .inl (.disc 1, [.prSub 2, .sorg 2, .niem 2, .disc 0, .sub 3]),
  .inl (.disc 1, [.prSub 2, .sorg 2, .niem 2, .fort 1, .sub 3]),
  .inl (.disc 1, [.sig0 2, .niem 2, .sub 3]),
  .inl (.fort 1, [.sig0 2, .sorg 3, .disc 0, .sub 3]),
  .inl (.fort 1, [.sig0 2, .sorg 3, .disc 0, .sub 7]),
  .inl (.fort 1, [.sig0 2, .cdcube 3, .disc 0]),
  .inl (.fort 1, [.sig0 2, .cdcube 3, .disc 0, .sub 3]),
  .inl (.fort 1, [.sig0 2, .cdcube 3, .disc 0, .sub 7]),
  .inl (.disc 1, [.sig0 2, .sorg 3, .sub 3]),
  .inl (.disc 1, [.sig0 2, .sorg 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 3]),
  .inl (.disc 1, [.sig0 2, .cdcube 3, .sub 3]),
  .inl (.disc 1, [.sig0 2, .cdcube 3, .sub 7]),
  .inl (.disc 1, [.prSub 2, .sorg 3, .niem 2, .disc 0, .sub 3]),
  .inl (.disc 1, [.prSub 2, .sorg 3, .niem 2, .disc 0, .sub 7]),
  .inl (.disc 1, [.prSub 2, .sorg 3, .niem 2, .fort 1, .sub 3]),
  .inl (.disc 1, [.prSub 2, .sorg 3, .niem 2, .fort 1, .sub 7]),
  .inl (.disc 1, [.sig0 2, .sorg 3, .niem 2, .sub 3]),
  .inl (.disc 1, [.sig0 2, .sorg 3, .niem 2, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 3, .niem 2]),
  .inl (.disc 1, [.sig0 2, .cdcube 3, .niem 2, .sub 3]),
  .inl (.disc 1, [.sig0 2, .cdcube 3, .niem 2, .sub 7]),
  .inl (.disc 1, [.prSub 2, .sorg 3, .niem 3, .disc 0, .sub 3]),
  .inl (.disc 1, [.prSub 2, .sorg 3, .niem 3, .disc 0, .sub 7]),
  .inl (.disc 1, [.prSub 2, .sorg 3, .niem 3, .fort 1, .sub 3]),
  .inl (.disc 1, [.prSub 2, .sorg 3, .niem 3, .fort 1, .sub 7]),
  .inl (.disc 1, [.sig0 2, .sorg 3, .niem 3, .sub 3]),
  .inl (.disc 1, [.sig0 2, .sorg 3, .niem 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 3, .niem 3, .sub 3]),
  .inl (.disc 1, [.sig0 2, .cdcube 3, .niem 3, .sub 7]),
  .inl (.fort 1, [.sig0 2, .sorg 7, .disc 0, .cdcube 3, .sub 7]),
  .inl (.fort 1, [.sig0 2, .cdcube 7, .disc 0, .sub 3]),
  .inl (.disc 1, [.sig0 2, .sorg 7, .cdcube 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 7, .sub 3]),
  .inl (.disc 1, [.sig0 2, .sorg 7, .niem 2, .cdcube 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 7, .niem 2, .sub 3]),
  .inl (.disc 1, [.prSub 2, .sorg 7, .niem 3, .disc 0, .sub 7]),
  .inl (.disc 1, [.prSub 2, .sorg 7, .niem 3, .fort 1, .sub 7]),
  .inl (.disc 1, [.sig0 2, .sorg 7, .niem 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .sorg 7, .niem 3, .cdcube 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 7, .niem 3, .sub 3]),
  .inl (.disc 1, [.sig0 2, .cdcube 7, .niem 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 7, .niem 3, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 2, .sorg 7, .niem 7, .cdcube 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .starFanNext 0, .niem 3, .fortCantNext 0]),
  .inl (.disc 1, [.sig0 3, .niem 2]),
  .inl (.disc 1, [.sig0 3, .niem 2, .sub 7]),
  .inl (.disc 1, [.prSub 3, .sorg 3, .niem 3, .sig0 2, .sub 3]),
  .inl (.disc 1, [.prSub 3, .sorg 3, .niem 3, .sig0 2, .sub 7]),
  .inl (.disc 1, [.sig0 3, .sorg 7, .niem 2, .sub 7]),
  .inl (.disc 1, [.sig0 3, .cdcube 7, .niem 2]),
  .inl (.disc 1, [.sig0 3, .cdcube 7, .niem 2, .sub 7]),
  .inl (.disc 1, [.sig0 3, .cdcube 7, .niem 2, .fortCantNext 0]),
  .inl (.disc 1, [.prSub 3, .sorg 7, .niem 3, .sig0 2, .sub 7]),
  .inl (.disc 1, [.prSub 3, .sorg 7, .niem 7, .sig0 2, .sub 7]),
  .inl (.disc 1, [.sig0 3, .starFanNext 0, .niem 2, .fortCantNext 0]),
  .inl (.adSub 2, [.sorg 2, .disc 0, .fort 1, .sub 3]),
  .inl (.adSub 2, [.sorg 2, .disc 1, .disc 0, .sub 3]),
  .inl (.adSub 2, [.sorg 2, .disc 1, .fort 1, .sub 3]),
  .inl (.fort 2, [.disc 1, .sub 3]),
  .inl (.disc 2, [.fort 1, .sub 3]),
  .inl (.adSub 2, [.sorg 3, .disc 0, .fort 1, .sub 3]),
  .inl (.adSub 2, [.sorg 3, .disc 0, .fort 1, .sub 7]),
  .inl (.adSub 2, [.sorg 3, .disc 1, .disc 0, .sub 3]),
  .inl (.adSub 2, [.sorg 3, .disc 1, .disc 0, .sub 7]),
  .inl (.adSub 2, [.sorg 3, .disc 1, .fort 1, .sub 3]),
  .inl (.adSub 2, [.sorg 3, .disc 1, .fort 1, .sub 7]),
  .inl (.fort 2, [.sorg 3, .disc 1, .sub 3]),
  .inl (.fort 2, [.sorg 3, .disc 1, .sub 7]),
  .inl (.fort 2, [.cdcube 3, .disc 1])
]

/-- Part 6 of the `677` sorted conditional gap-profile witness recipes. -/
def condRecipesPart6 :
    List (CondAtom × List CondAtom ⊕ CondSingAtom × List CondSingAtom) := [
  .inl (.fort 2, [.cdcube 3, .disc 1, .sub 3]),
  .inl (.fort 2, [.cdcube 3, .disc 1, .sub 7]),
  .inl (.disc 2, [.sorg 3, .fort 1, .sub 3]),
  .inl (.disc 2, [.sorg 3, .fort 1, .sub 7]),
  .inl (.disc 2, [.sorg 3, .niem 3, .fort 1, .sub 3]),
  .inl (.disc 2, [.sorg 3, .niem 3, .fort 1, .sub 7]),
  .inl (.fort 2, [.sorg 7, .disc 1, .cdcube 3, .sub 7]),
  .inl (.fort 2, [.cdcube 7, .disc 1, .sub 3]),
  .inl (.disc 2, [.sorg 7, .niem 3, .fort 1, .sub 7]),
  .inl (.fort 2, [.sig0 3, .disc 1]),
  .inl (.fort 2, [.sig0 3, .disc 1, .sub 7]),
  .inl (.disc 2, [.prSub 3, .sorg 3, .niem 3, .fort 1, .sub 3]),
  .inl (.disc 2, [.prSub 3, .sorg 3, .niem 3, .fort 1, .sub 7]),
  .inl (.fort 2, [.sig0 3, .sorg 7, .disc 1, .sub 7]),
  .inl (.fort 2, [.sig0 3, .cdcube 7, .disc 1]),
  .inl (.fort 2, [.sig0 3, .cdcube 7, .disc 1, .sub 7]),
  .inl (.fort 2, [.sig0 3, .cdcube 7, .disc 1, .fortCantNext 0]),
  .inl (.disc 2, [.prSub 3, .sorg 7, .niem 3, .fort 1, .sub 7]),
  .inl (.disc 2, [.prSub 3, .sorg 7, .niem 7, .fort 1, .sub 7]),
  .inl (.fort 2, [.sig0 3, .starFanNext 0, .disc 1, .fortCantNext 0]),
  .inl (.adSub 3, [.sorg 3, .disc 1, .fort 2, .sub 3]),
  .inl (.adSub 3, [.sorg 3, .disc 1, .fort 2, .sub 7]),
  .inl (.adSub 3, [.sorg 3, .disc 2, .fort 1, .sub 3]),
  .inl (.adSub 3, [.sorg 3, .disc 2, .fort 1, .sub 7]),
  .inl (.adSub 3, [.sorg 7, .disc 1, .fort 2, .sub 7]),
  .inl (.adSub 3, [.sorg 7, .disc 2, .fort 1, .sub 7]),
  .inl (.disc 0, [.sorg 3, .niem 1, .cdcube 2, .sub 4]),
  .inl (.disc 0, [.sorg 3, .niem 2, .cdcube 1, .sub 4]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .cdcube 2, .sub 4]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .niem 1, .cdcube 2, .sub 4]),
  .inl (.disc 0, [.prSub 1, .sorg 3, .niem 2, .sub 4]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .niem 2, .sub 4]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .niem 2, .cdcube 2, .sub 4]),
  .inl (.disc 0, [.sig0 1, .cdcube 3, .niem 2, .sub 4]),
  .inl (.disc 0, [.sig0 1, .sorg 3, .niem 3, .cdcube 2, .sub 4]),
  .inl (.disc 0, [.sig0 1, .sorg 4, .niem 2, .cdcube 3, .sub 4]),
  .inl (.disc 0, [.sig0 1, .sorg 4, .niem 2, .cdcube 3, .sub 7]),
  .inl (.disc 0, [.sig0 1, .cdcube 4, .niem 2, .sub 3]),
  .inl (.disc 0, [.sig0 1, .sorg 4, .niem 3, .cdcube 2, .sub 4]),
  .inl (.disc 0, [.sig0 1, .sorg 4, .niem 3, .cdcube 2, .sub 7]),
  .inl (.disc 0, [.sig0 2, .sorg 3, .niem 1, .sub 4]),
  .inl (.disc 0, [.sig0 2, .cdcube 3, .niem 1, .sub 4]),
  .inl (.disc 0, [.prSub 2, .sorg 3, .niem 2, .sig0 1, .sub 4]),
  .inl (.disc 0, [.prSub 2, .sorg 3, .niem 3, .sig0 1, .sub 4]),
  .inl (.disc 0, [.sig0 2, .sorg 4, .niem 1, .cdcube 3, .sub 4]),
  .inl (.disc 0, [.sig0 2, .sorg 4, .niem 1, .cdcube 3, .sub 7]),
  .inl (.disc 0, [.sig0 2, .cdcube 4, .niem 1, .sub 3]),
  .inl (.disc 0, [.prSub 2, .sorg 4, .niem 3, .sig0 1, .sub 4]),
  .inl (.disc 0, [.prSub 2, .sorg 4, .niem 3, .sig0 1, .sub 7]),
  .inl (.fort 1, [.sorg 3, .disc 0, .cdcube 2, .sub 4]),
  .inl (.disc 1, [.sorg 3, .cdcube 2, .sub 4]),
  .inl (.disc 1, [.sorg 3, .niem 2, .disc 0, .sub 4]),
  .inl (.disc 1, [.sorg 3, .niem 2, .fort 1, .sub 4]),
  .inl (.disc 1, [.sorg 3, .niem 2, .cdcube 2, .sub 4]),
  .inl (.disc 1, [.cdcube 3, .niem 2, .sub 4]),
  .inl (.disc 1, [.sorg 3, .niem 3, .cdcube 2, .sub 4]),
  .inl (.disc 1, [.sorg 4, .niem 2, .cdcube 3, .sub 4]),
  .inl (.disc 1, [.sorg 4, .niem 2, .cdcube 3, .sub 7]),
  .inl (.disc 1, [.cdcube 4, .niem 2, .sub 3]),
  .inl (.disc 1, [.sorg 4, .niem 3, .cdcube 2, .sub 4]),
  .inl (.disc 1, [.sorg 4, .niem 3, .cdcube 2, .sub 7]),
  .inl (.fort 1, [.sig0 2, .sorg 3, .disc 0, .sub 4]),
  .inl (.fort 1, [.sig0 2, .cdcube 3, .disc 0, .sub 4]),
  .inl (.disc 1, [.sig0 2, .sorg 3, .sub 4]),
  .inl (.disc 1, [.sig0 2, .cdcube 3, .sub 4]),
  .inl (.disc 1, [.prSub 2, .sorg 3, .niem 2, .disc 0, .sub 4]),
  .inl (.disc 1, [.prSub 2, .sorg 3, .niem 2, .fort 1, .sub 4]),
  .inl (.disc 1, [.sig0 2, .sorg 3, .niem 2, .sub 4]),
  .inl (.disc 1, [.sig0 2, .cdcube 3, .niem 2, .sub 4]),
  .inl (.disc 1, [.prSub 2, .sorg 3, .niem 3, .disc 0, .sub 4]),
  .inl (.disc 1, [.prSub 2, .sorg 3, .niem 3, .fort 1, .sub 4]),
  .inl (.disc 1, [.sig0 2, .sorg 3, .niem 3, .sub 4]),
  .inl (.disc 1, [.sig0 2, .cdcube 3, .niem 3, .sub 4]),
  .inl (.fort 1, [.sig0 2, .sorg 4, .disc 0, .cdcube 3, .sub 4]),
  .inl (.fort 1, [.sig0 2, .sorg 4, .disc 0, .cdcube 3, .sub 7]),
  .inl (.fort 1, [.sig0 2, .cdcube 4, .disc 0, .sub 3]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .cdcube 3, .sub 4]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .cdcube 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 4, .sub 3]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .niem 2, .cdcube 3, .sub 4]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .niem 2, .cdcube 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 4, .niem 2, .sub 3]),
  .inl (.disc 1, [.prSub 2, .sorg 4, .niem 3, .disc 0, .sub 4]),
  .inl (.disc 1, [.prSub 2, .sorg 4, .niem 3, .disc 0, .sub 7]),
  .inl (.disc 1, [.prSub 2, .sorg 4, .niem 3, .fort 1, .sub 4]),
  .inl (.disc 1, [.prSub 2, .sorg 4, .niem 3, .fort 1, .sub 7]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .niem 3, .sub 4]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .niem 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .niem 3, .cdcube 3, .sub 4]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .niem 3, .cdcube 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 4, .niem 3, .sub 3]),
  .inl (.disc 1, [.sig0 2, .cdcube 4, .niem 3, .sub 4]),
  .inl (.disc 1, [.sig0 2, .cdcube 4, .niem 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .niem 4, .cdcube 3, .sub 4]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .niem 4, .cdcube 3, .sub 7]),
  .inl (.disc 1, [.sig0 2, .sorg 7, .niem 3, .cdcube 4, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 7, .niem 3, .sub 4])
]

/-- Part 7 of the `677` sorted conditional gap-profile witness recipes. -/
def condRecipesPart7 :
    List (CondAtom × List CondAtom ⊕ CondSingAtom × List CondSingAtom) := [
  .inl (.disc 1, [.sig0 2, .sorg 7, .niem 4, .cdcube 3, .sub 7]),
  .inl (.disc 1, [.sig0 3, .niem 2, .sub 4]),
  .inl (.disc 1, [.prSub 3, .sorg 3, .niem 3, .sig0 2, .sub 4]),
  .inl (.disc 1, [.sig0 3, .sorg 4, .niem 2, .sub 4]),
  .inl (.disc 1, [.sig0 3, .sorg 4, .niem 2, .sub 7]),
  .inl (.disc 1, [.sig0 3, .cdcube 4, .niem 2]),
  .inl (.disc 1, [.sig0 3, .cdcube 4, .niem 2, .sub 4]),
  .inl (.disc 1, [.sig0 3, .cdcube 4, .niem 2, .sub 7]),
  .inl (.disc 1, [.prSub 3, .sorg 4, .niem 3, .sig0 2, .sub 4]),
  .inl (.disc 1, [.prSub 3, .sorg 4, .niem 3, .sig0 2, .sub 7]),
  .inl (.disc 1, [.prSub 3, .sorg 4, .niem 4, .sig0 2, .sub 4]),
  .inl (.disc 1, [.prSub 3, .sorg 4, .niem 4, .sig0 2, .sub 7]),
  .inl (.disc 1, [.sig0 3, .sorg 7, .niem 2, .cdcube 4, .sub 7]),
  .inl (.disc 1, [.sig0 3, .cdcube 7, .niem 2, .sub 4]),
  .inl (.disc 1, [.prSub 3, .sorg 7, .niem 4, .sig0 2, .sub 7]),
  .inl (.adSub 2, [.sorg 3, .disc 0, .fort 1, .sub 4]),
  .inl (.adSub 2, [.sorg 3, .disc 1, .disc 0, .sub 4]),
  .inl (.adSub 2, [.sorg 3, .disc 1, .fort 1, .sub 4]),
  .inl (.fort 2, [.sorg 3, .disc 1, .sub 4]),
  .inl (.fort 2, [.cdcube 3, .disc 1, .sub 4]),
  .inl (.disc 2, [.sorg 3, .fort 1, .sub 4]),
  .inl (.disc 2, [.sorg 3, .niem 3, .fort 1, .sub 4]),
  .inl (.fort 2, [.sorg 4, .disc 1, .cdcube 3, .sub 4]),
  .inl (.fort 2, [.sorg 4, .disc 1, .cdcube 3, .sub 7]),
  .inl (.fort 2, [.cdcube 4, .disc 1, .sub 3]),
  .inl (.disc 2, [.sorg 4, .niem 3, .fort 1, .sub 4]),
  .inl (.disc 2, [.sorg 4, .niem 3, .fort 1, .sub 7]),
  .inl (.fort 2, [.sig0 3, .disc 1, .sub 4]),
  .inl (.disc 2, [.prSub 3, .sorg 3, .niem 3, .fort 1, .sub 4]),
  .inl (.fort 2, [.sig0 3, .sorg 4, .disc 1, .sub 4]),
  .inl (.fort 2, [.sig0 3, .sorg 4, .disc 1, .sub 7]),
  .inl (.fort 2, [.sig0 3, .cdcube 4, .disc 1]),
  .inl (.fort 2, [.sig0 3, .cdcube 4, .disc 1, .sub 4]),
  .inl (.fort 2, [.sig0 3, .cdcube 4, .disc 1, .sub 7]),
  .inl (.disc 2, [.prSub 3, .sorg 4, .niem 3, .fort 1, .sub 4]),
  .inl (.disc 2, [.prSub 3, .sorg 4, .niem 3, .fort 1, .sub 7]),
  .inl (.disc 2, [.prSub 3, .sorg 4, .niem 4, .fort 1, .sub 4]),
  .inl (.disc 2, [.prSub 3, .sorg 4, .niem 4, .fort 1, .sub 7]),
  .inl (.fort 2, [.sig0 3, .sorg 7, .disc 1, .cdcube 4, .sub 7]),
  .inl (.fort 2, [.sig0 3, .cdcube 7, .disc 1, .sub 4]),
  .inl (.disc 2, [.prSub 3, .sorg 7, .niem 4, .fort 1, .sub 7]),
  .inl (.adSub 3, [.sorg 3, .disc 1, .fort 2, .sub 4]),
  .inl (.adSub 3, [.sorg 3, .disc 2, .fort 1, .sub 4]),
  .inl (.adSub 3, [.sorg 4, .disc 1, .fort 2, .sub 4]),
  .inl (.adSub 3, [.sorg 4, .disc 1, .fort 2, .sub 7]),
  .inl (.adSub 3, [.sorg 4, .disc 2, .fort 1, .sub 4]),
  .inl (.adSub 3, [.sorg 4, .disc 2, .fort 1, .sub 7]),
  .inl (.disc 0, [.sig0 1, .sorg 4, .niem 2, .cdcube 3, .sub 5]),
  .inl (.disc 0, [.sig0 1, .sorg 4, .niem 3, .cdcube 2, .sub 5]),
  .inl (.disc 0, [.sig0 2, .sorg 4, .niem 1, .cdcube 3, .sub 5]),
  .inl (.disc 0, [.prSub 2, .sorg 4, .niem 3, .sig0 1, .sub 5]),
  .inl (.disc 1, [.sorg 4, .niem 2, .cdcube 3, .sub 5]),
  .inl (.disc 1, [.sorg 4, .niem 3, .cdcube 2, .sub 5]),
  .inl (.fort 1, [.sig0 2, .sorg 4, .disc 0, .cdcube 3, .sub 5]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .cdcube 3, .sub 5]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .niem 2, .cdcube 3, .sub 5]),
  .inl (.disc 1, [.prSub 2, .sorg 4, .niem 3, .disc 0, .sub 5]),
  .inl (.disc 1, [.prSub 2, .sorg 4, .niem 3, .fort 1, .sub 5]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .niem 3, .sub 5]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .niem 3, .cdcube 3, .sub 5]),
  .inl (.disc 1, [.sig0 2, .cdcube 4, .niem 3, .sub 5]),
  .inl (.disc 1, [.sig0 2, .sorg 4, .niem 4, .cdcube 3, .sub 5]),
  .inl (.disc 1, [.sig0 2, .sorg 5, .niem 3, .cdcube 4, .sub 5]),
  .inl (.disc 1, [.sig0 2, .sorg 5, .niem 3, .cdcube 4, .sub 7]),
  .inl (.disc 1, [.sig0 2, .cdcube 5, .niem 3, .sub 4]),
  .inl (.disc 1, [.sig0 2, .sorg 5, .niem 4, .cdcube 3, .sub 5]),
  .inl (.disc 1, [.sig0 2, .sorg 5, .niem 4, .cdcube 3, .sub 7]),
  .inl (.disc 1, [.sig0 3, .sorg 4, .niem 2, .sub 5]),
  .inl (.disc 1, [.sig0 3, .cdcube 4, .niem 2, .sub 5]),
  .inl (.disc 1, [.prSub 3, .sorg 4, .niem 3, .sig0 2, .sub 5]),
  .inl (.disc 1, [.prSub 3, .sorg 4, .niem 4, .sig0 2, .sub 5]),
  .inl (.disc 1, [.sig0 3, .sorg 5, .niem 2, .cdcube 4, .sub 5]),
  .inl (.disc 1, [.sig0 3, .sorg 5, .niem 2, .cdcube 4, .sub 7]),
  .inl (.disc 1, [.sig0 3, .cdcube 5, .niem 2, .sub 4]),
  .inl (.disc 1, [.prSub 3, .sorg 5, .niem 4, .sig0 2, .sub 5]),
  .inl (.disc 1, [.prSub 3, .sorg 5, .niem 4, .sig0 2, .sub 7]),
  .inl (.fort 2, [.sorg 4, .disc 1, .cdcube 3, .sub 5]),
  .inl (.disc 2, [.sorg 4, .niem 3, .fort 1, .sub 5]),
  .inl (.fort 2, [.sig0 3, .sorg 4, .disc 1, .sub 5]),
  .inl (.fort 2, [.sig0 3, .cdcube 4, .disc 1, .sub 5]),
  .inl (.disc 2, [.prSub 3, .sorg 4, .niem 3, .fort 1, .sub 5]),
  .inl (.disc 2, [.prSub 3, .sorg 4, .niem 4, .fort 1, .sub 5]),
  .inl (.fort 2, [.sig0 3, .sorg 5, .disc 1, .cdcube 4, .sub 5]),
  .inl (.fort 2, [.sig0 3, .sorg 5, .disc 1, .cdcube 4, .sub 7]),
  .inl (.fort 2, [.sig0 3, .cdcube 5, .disc 1, .sub 4]),
  .inl (.disc 2, [.prSub 3, .sorg 5, .niem 4, .fort 1, .sub 5]),
  .inl (.disc 2, [.prSub 3, .sorg 5, .niem 4, .fort 1, .sub 7]),
  .inl (.adSub 3, [.sorg 4, .disc 1, .fort 2, .sub 5]),
  .inl (.adSub 3, [.sorg 4, .disc 2, .fort 1, .sub 5]),
  .inl (.disc 1, [.sig0 2, .sorg 5, .niem 3, .cdcube 4, .sub 6]),
  .inl (.disc 1, [.sig0 2, .sorg 5, .niem 4, .cdcube 3, .sub 6]),
  .inl (.disc 1, [.sig0 3, .sorg 5, .niem 2, .cdcube 4, .sub 6]),
  .inl (.disc 1, [.prSub 3, .sorg 5, .niem 4, .sig0 2, .sub 6]),
  .inl (.fort 2, [.sig0 3, .sorg 5, .disc 1, .cdcube 4, .sub 6]),
  .inl (.disc 2, [.prSub 3, .sorg 5, .niem 4, .fort 1, .sub 6])
]

/-- All `677` sorted conditional gap-profile witness recipes (`672` Beth + `5` singular-`ω`). -/
def condRecipes : List (CondAtom × List CondAtom ⊕ CondSingAtom × List CondSingAtom) :=
  condRecipesPart1 ++ condRecipesPart2 ++ condRecipesPart3 ++
    condRecipesPart4 ++ condRecipesPart5 ++ condRecipesPart6 ++
    condRecipesPart7

/-- The `677` gap profiles realised under `ℵ₆ < 𝔠` and refuted under `CH`. -/
def condWitnessRanks : List Rank8 := condRecipes.map condAnyRank

/-- Kernel-checked summary of the `677` conditional witnesses: exact count, strictly sorted keys
(implying `Nodup` in linear time), and every profile has `isChRule = false`. -/
theorem condWitnessRanks_summary :
    condWitnessRanks.length = 677 ∧
    isStrictlySorted (condWitnessRanks.map Rank8.key) = true ∧
    condWitnessRanks.all (fun r ↦ !r.isChRule) = true := by
  decide +kernel

theorem condWitnessRanks_length : condWitnessRanks.length = 677 := condWitnessRanks_summary.1

theorem condWitnessRanks_nodup : condWitnessRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key condWitnessRanks condWitnessRanks_summary.2.1

/-- Every profile in `condWitnessRanks` is realised under `ℵ₆ < 𝔠`. -/
theorem condWitnessRanks_realised (h : Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ condWitnessRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases List.mem_map.mp hr with ⟨item, _, rfl⟩
  rcases item with p | p
  · exact ⟨evalCondSpace h p.1 p.2, instTopEvalCond h p.1 p.2, instInfEvalCond h p.1 p.2,
      instT2EvalCond h p.1 p.2, denseRank8_evalCondSpace h p⟩
  · exact ⟨evalCondSingSpace p.1 p.2, instTopEvalCondSing p.1 p.2, instInfEvalCondSing p.1 p.2,
      instT2EvalCondSing p.1 p.2, denseRank8_evalCondSingSpace h p⟩

/-- **677 pairs of implications**: every profile `r ∈ condWitnessRanks` (all `677`
distinct profiles) is simultaneously realised by an infinite Hausdorff space under `ℵ₆ < 𝔠`
and impossible for all infinite Hausdorff spaces under `CH`. -/
theorem strict_independence_677_profiles {r : Rank8} (hr : r ∈ condWitnessRanks) :
    (Cardinal.aleph.{0} 6 < (𝔠 : Cardinal.{0}) →
      ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
        denseRank8 (classicEightVec X) = r) ∧
    ((𝔠 : Cardinal.{0}) = Cardinal.aleph 1 →
      ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
        denseRank8 (classicEightVec X) ≠ r) := by
  refine ⟨fun h ↦ condWitnessRanks_realised h hr, fun hCH X _ _ _ ↦ ?_⟩
  have hgap : r.isChRule = false := by
    have hall := List.all_eq_true.mp condWitnessRanks_summary.2.2 r hr
    simpa using hall
  exact gapProfile_not_realised_of_ch hCH hgap X

/-- **Conditional cardinality lower bound under `ℵ_ω ≤ 𝔠`**: at least `954` (`277 + 677`)
distinct 40-bit Classic Six binary profiles are realised by infinite Hausdorff spaces. -/
theorem realisedRows_ncard_ge_of_alephOmega_le_continuum
    (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})) :
    954 ≤ realisedRows.ncard := by
  let allRanks : List Rank8 := zfcWitnessRanks ++ condWitnessRanks
  have hall_real : ∀ r ∈ allRanks, ∃ (X : Type) (_ : TopologicalSpace X),
      Infinite X ∧ T2Space X ∧ denseRank8 (classicEightVec X) = r := by
    intro r hr
    rcases List.mem_append.mp hr with hz | hc
    · exact zfcWitnessRanks_realised hz
    · exact condWitnessRanks_realised (lt_of_lt_of_le
      (aleph_lt_aleph.mpr (by exact_mod_cast Ordinal.natCast_lt_omega0 6)) h) hc
  have hdisj : ∀ a ∈ zfcWitnessRanks, ∀ b ∈ condWitnessRanks, a ≠ b := by
    intro a ha b hb hEq
    subst hEq
    have h1 : a.isGchRule = true := List.all_eq_true.mp zfcWitnessRanks_summary.2.2 a ha
    have h2 : !a.isChRule = true := List.all_eq_true.mp condWitnessRanks_summary.2.2 a hb
    have hch1 : a.cont = 1 := by
      simp only [Rank8.isGchRule, Bool.and_eq_true, beq_iff_eq] at h1
      exact h1.1.1.1.1.1.1
    simp [Rank8.isChRule, hch1] at h2
  have hall_nodup : allRanks.Nodup :=
    List.nodup_append.mpr ⟨zfcWitnessRanks_nodup, condWitnessRanks_nodup, hdisj⟩
  have hlen : allRanks.length = 954 := by
    rw [List.length_append, zfcWitnessRanks_length, condWitnessRanks_length]
  rw [← hlen]
  exact length_le_realisedRows_ncard allRanks hall_nodup hall_real

/-! ### Axiom checks -/

assert_standard_axioms realisedRows_ncard_le_zfc
assert_standard_axioms realisedRows_ncard_le_ch
assert_standard_axioms realisedRows_ncard_le_gch
assert_standard_axioms realisedRows_ncard_ge_zfc
assert_standard_axioms realisedRows_ncard_ge_of_ch
assert_standard_axioms realisedRows_ncard_ge_of_gch
assert_standard_axioms realisedRows_ncard_ge_of_gch_higherSouslin
assert_standard_axioms realisedRows_ncard_ge_of_gch_bucketD
assert_standard_axioms realisedRows_ncard_ge_of_gch_bucketsBD
assert_standard_axioms realisedRows_ncard_ge_of_alephOmega_le_continuum
assert_standard_axioms strict_independence_677_profiles

end TopologyByExample.Cardinals
