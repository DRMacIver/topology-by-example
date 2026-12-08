/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSix
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Kernel-checked ZFC and conditional witnesses for the Classic Six classification

This module builds a tropical (max-additive) disjoint-sum witness evaluator over our parameterized
infinite Hausdorff families (`SpacesCore` and `SpacesAdvanced`), verifying:

* **114 distinct ZFC witnesses** (`realisedRows_ncard_ge_zfc`), all lying inside the `306`-element
  GCH core (`zfcWitnessRanks_subset_gch`).
* **630 distinct conditional gap-profile witnesses** under `ℵ_ω ≤ 𝔠`
  (`condWitnessRanks_realised`), boosting total realised profiles to at least `744`
  (`realisedRows_ncard_ge_of_alephOmega_le_continuum`).
* **630 machine-checked strict ZFC-independence pairs** (`strict_independence_630_profiles`):
  every one of the `630` gap profiles is realised by an explicit infinite Hausdorff space under
  `ℵ_ω ≤ 𝔠` (which holds in the Cohen model `L[Add(ω, ℵ_ω)]`) and refuted for all infinite
  Hausdorff spaces under `CH` (`𝔠 = ℵ₁`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal

namespace TopologyByExample.Cardinals

/-! ### Strict cardinal chains: the ZFC Beth chain and the `ℵ_ω ≤ 𝔠` chain -/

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

/-- The 12-level strict cardinal chain available under `ℵ_ω ≤ 𝔠`:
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

theorem condChain_strictMono (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})) :
    StrictMono condChain := by
  refine strictMono_nat_of_lt_succ fun k ↦ ?_
  match k with
  | 0 =>
    change (ℵ₀ : Cardinal.{0}) < Cardinal.aleph.{0} 1
    rw [← Cardinal.aleph_zero]
    exact Cardinal.aleph_lt_aleph.mpr zero_lt_one
  | 1 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast show (1 : Nat) < 2 by omega)
  | 2 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast show (2 : Nat) < 3 by omega)
  | 3 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast show (3 : Nat) < 4 by omega)
  | 4 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast show (4 : Nat) < 5 by omega)
  | 5 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast show (5 : Nat) < 6 by omega)
  | 6 =>
    change Cardinal.aleph.{0} (6 : Nat) < bethChain 1
    rw [bethChain_one]
    exact (Cardinal.aleph_lt_aleph.mpr (Ordinal.natCast_lt_omega0 6)).trans_le h
  | n + 7 =>
    exact bethChain_strictMono (Nat.lt_succ_self (n + 1))

theorem aleph0_le_condChain (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    (k : Nat) : (ℵ₀ : Cardinal.{0}) ≤ condChain k :=
  (condChain_strictMono h).monotone (Nat.zero_le k)

theorem condChain_le_continuum (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    {k : Nat} (hk : k ≤ 7) : condChain k ≤ (𝔠 : Cardinal.{0}) := by
  rw [← condChain_seven]
  exact (condChain_strictMono h).monotone hk

/-! ### Computable dense rank on `Nat` and strict-monotone bridge -/

/-- Computable dense rank of coordinate `i` in `w : Fin 8 → Nat`. -/
def denseRankNatCoord (w : Fin 8 → Nat) (i : Fin 8) : Nat :=
  (((List.finRange 8).map w).filter fun x ↦ x < w i).dedup.length

/-- Computable dense `Rank8` of a `Nat`-valued 8-tuple `w : Fin 8 → Nat`. -/
def denseRankNat8 (w : Fin 8 → Nat) : Rank8 where
  a0 := denseRankNatCoord w 0
  cont := denseRankNatCoord w 1
  c := denseRankNatCoord w 2
  d := denseRankNatCoord w 3
  w := denseRankNatCoord w 4
  L := denseRankNatCoord w 5
  chi := denseRankNatCoord w 6
  card := denseRankNatCoord w 7

theorem denseRankCoord_comp_strictMono {f : Nat → Cardinal.{0}} (hf : StrictMono f)
    (w : Fin 8 → Nat) (i : Fin 8) :
    denseRankCoord (fun j ↦ f (w j)) i = denseRankNatCoord w i := by
  unfold denseRankCoord denseRankNatCoord
  let L : List Nat := (((List.finRange 8).map w).filter fun x ↦ x < w i).dedup
  have hnodup : L.Nodup := List.nodup_dedup _
  have hset : {x ∈ range (fun j ↦ f (w j)) | x < f (w i)} = f '' (L.toFinset : Set Nat) := by
    ext y
    simp only [mem_ofPred_eq, mem_range, mem_image, Finset.mem_coe, List.mem_toFinset, L,
      List.mem_dedup, List.mem_filter, List.mem_map, List.mem_finRange, true_and,
      decide_eq_true_eq]
    constructor
    · rintro ⟨⟨j, rfl⟩, hlt⟩
      exact ⟨w j, ⟨⟨j, rfl⟩, hf.lt_iff_lt.mp hlt⟩, rfl⟩
    · rintro ⟨n, ⟨⟨j, rfl⟩, hlt⟩, rfl⟩
      exact ⟨⟨j, rfl⟩, hf hlt⟩
  rw [hset, Set.ncard_image_of_injective _ hf.injective, Set.ncard_coe_finset,
    List.toFinset_card_of_nodup hnodup]

theorem denseRank8_comp_strictMono {f : Nat → Cardinal.{0}} (hf : StrictMono f)
    (w : Fin 8 → Nat) :
    denseRank8 (fun j ↦ f (w j)) = denseRankNat8 w := by
  apply Rank8.ext_get
  intro i
  rw [denseRank8_get, denseRankCoord_comp_strictMono hf w i]
  fin_cases i <;> rfl

/-- Base-8 integer key of a `Rank8` (for linear-time `Nodup` checking via sorted adjacency). -/
def Rank8.key (r : Rank8) : Nat :=
  ((((((r.a0 * 8 + r.cont) * 8 + r.c) * 8 + r.d) * 8 + r.w) * 8 + r.L) * 8 + r.chi) * 8 + r.card

/-- Check that a list of natural numbers is strictly increasing. -/
def isStrictlySorted : List Nat → Bool
  | [] => true
  | [_] => true
  | a :: b :: t => a < b && isStrictlySorted (b :: t)

theorem pairwise_lt_of_isStrictlySorted :
    ∀ L : List Nat, isStrictlySorted L = true → L.Pairwise (· < ·)
  | [], _ => List.Pairwise.nil
  | [_], _ => List.pairwise_singleton _ _
  | a :: b :: t, h => by
    simp only [isStrictlySorted, Bool.and_eq_true, decide_eq_true_eq] at h
    have ih := pairwise_lt_of_isStrictlySorted (b :: t) h.2
    rw [List.pairwise_cons] at ih ⊢
    refine ⟨fun x hx ↦ ?_, List.pairwise_cons.mpr ih⟩
    rcases List.mem_cons.mp hx with rfl | hxt
    · exact h.1
    · exact h.1.trans (ih.1 x hxt)

theorem nodup_of_isStrictlySorted_map {α : Type*} (f : α → Nat) (L : List α)
    (h : isStrictlySorted (L.map f) = true) : L.Nodup := by
  have hp : (L.map f).Pairwise (· < ·) := pairwise_lt_of_isStrictlySorted _ h
  have hnd : (L.map f).Nodup := hp.imp fun hab ↦ ne_of_lt hab
  exact List.Nodup.of_map f hnd

/-! ### Part 1: ZFC tropical witness evaluator (114 distinct GCH-core profiles) -/

/-- Exact ZFC atomic infinite `T₂` spaces over `bethChain`. -/
inductive ZfcAtom where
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
  deriving DecidableEq, Repr

namespace ZfcAtom

/-- The exact Classic Six level vector `(c, d, w, L, χ, |X|)` of a `ZfcAtom` in `bethChain`. -/
def vec : ZfcAtom → Fin 6 → Nat
  | .disc k => ![k, k, k, k, 0, k]
  | .fort k => ![k, k, k, 0, k, k]
  | .sig0 k => ![0, k, k, 0, k, k]
  | .cant0 => ![0, 0, 0, 0, 0, 1]
  | .cant1 => ![0, 0, 1, 0, 1, 2]
  | .cdcube1 => ![0, 0, 1, 0, 1, 0]
  | .sorg1 => ![0, 0, 1, 0, 0, 1]
  | .niem1 => ![0, 0, 1, 1, 0, 1]
  | .adSub1 => ![1, 1, 1, 0, 0, 1]
  | .prSub1 => ![0, 1, 1, 1, 0, 1]
  | .sepFilter => ![0, 0, 2, 1, 2, 1]
  | .filter k => ![k, k, k + 1, k, k + 1, k]
  | .adCant k => ![k + 1, k + 1, k + 1, 0, k, k + 1]
  | .prCantFort k => ![k, k + 1, k + 1, k + 1, k, k + 1]
  | .fortCantNext k => ![k, k, k + 1, 0, k + 1, k + 2]
  | .sig0CantNext k => ![0, k, k + 1, 0, k + 1, k + 2]
  | .katFilter k => ![k, k, k + 2, k + 2, k + 1, k + 2]

/-- Realising infinite Hausdorff topological space for each `ZfcAtom`. -/
noncomputable def space : ZfcAtom → Type
  | .disc k => DiscreteCard (bethChain k)
  | .fort k => FortCard (bethChain k)
  | .sig0 k => SigmaZero (bethChain k)
  | .cant0 => CantorCube (ℵ₀ : Cardinal.{0})
  | .cant1 => CantorCube (𝔠 : Cardinal.{0})
  | .cdcube1 => CountableDenseCube (𝔠 : Cardinal.{0}) le_rfl
  | .sorg1 => SorgenfreySub (𝔠 : Cardinal.{0}) le_rfl
  | .niem1 => NiemytzkiSub (𝔠 : Cardinal.{0}) le_rfl
  | .adSub1 => AlexandroffDup (SubspaceCantor (𝔠 : Cardinal.{0}) le_rfl)
  | .prSub1 => PixleyRoy (SubspaceCantor (𝔠 : Cardinal.{0}) le_rfl)
  | .sepFilter => SeparableFilterSpace
  | .filter k => FilterSpace (bethChain k)
  | .adCant k => AlexandroffDup (CantorCube (bethChain k))
  | .prCantFort k => PixleyRoy (CantorCube (bethChain k)) ⊕ FortCard (bethChain k)
  | .fortCantNext k => FortCard (bethChain k) × CantorCube ((2 : Cardinal.{0}) ^ bethChain k)
  | .sig0CantNext k => SigmaZero (bethChain k) × CantorCube ((2 : Cardinal.{0}) ^ bethChain k)
  | .katFilter k => KatetovDiscrete (bethChain k) ⊕ FilterSpace (bethChain k)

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
    have : Infinite (FortCard (bethChain k)) := FortCard.infinite (aleph0_le_bethChain k)
    exact Infinite.of_injective Sum.inr Sum.inr_injective
  | fortCantNext k =>
    have : Infinite (FortCard (bethChain k)) := FortCard.infinite (aleph0_le_bethChain k)
    exact Infinite.of_injective (fun x : FortCard (bethChain k) ↦ (x, fun _ ↦ false))
      fun _ _ h ↦ (Prod.mk.inj h).1
  | sig0CantNext k =>
    have : Infinite (SigmaZero (bethChain k)) := SigmaZero.infinite (aleph0_le_bethChain k)
    exact Infinite.of_injective (fun x : SigmaZero (bethChain k) ↦ (x, fun _ ↦ false))
      fun _ _ h ↦ (Prod.mk.inj h).1
  | katFilter k =>
    have : Infinite (FilterSpace (bethChain k)) := FilterSpace.infinite (aleph0_le_bethChain k)
    exact Infinite.of_injective Sum.inr Sum.inr_injective

theorem instT2 (a : ZfcAtom) : T2Space a.space := by
  cases a <;> dsimp only [space] <;> infer_instance

/-- Soundness of every `ZfcAtom`: its actual `classicSixVec` equals `bethChain ∘ a.vec`. -/
theorem sound (a : ZfcAtom) :
    classicSixVec a.space = fun i ↦ bethChain (a.vec i) := by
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
    change classicSixVec (a.space ⊕ evalZfcSpace b t) = _
    ext i
    rw [classicSixVec_sum, ZfcAtom.sound a, ih b]
    exact (bethChain_strictMono.monotone.map_max).symm

/-- Predicted dense `Rank8` of a `ZfcAtom` recipe. -/
def zfcRecipeRank (p : ZfcAtom × List ZfcAtom) : Rank8 :=
  let v := zfcRecipeVec p.1 p.2
  denseRankNat8 ![0, 1, v 0, v 1, v 2, v 3, v 4, v 5]

theorem denseRank8_evalZfcSpace (p : ZfcAtom × List ZfcAtom) :
    denseRank8 (classicEightVec (evalZfcSpace p.1 p.2)) = zfcRecipeRank p := by
  have hvec := evalZfcSpace_sound p.1 p.2
  have h8 : classicEightVec (evalZfcSpace p.1 p.2) =
      fun j ↦ bethChain ((![0, 1, zfcRecipeVec p.1 p.2 0, zfcRecipeVec p.1 p.2 1,
        zfcRecipeVec p.1 p.2 2, zfcRecipeVec p.1 p.2 3, zfcRecipeVec p.1 p.2 4,
        zfcRecipeVec p.1 p.2 5] : Fin 8 → Nat) j) := by
    ext j
    fin_cases j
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

/-- All `114` sorted ZFC witness recipes (each a disjoint sum of `≤ 5` atoms). -/
def zfcRecipes : List (ZfcAtom × List ZfcAtom) := [
  (.disc 0, []),
  (.cant0, []),
  (.cant0, [.sorg1]),
  (.cdcube1, []),
  (.cant0, [.cdcube1]),
  (.cant0, [.cant1]),
  (.cant0, [.sorg1, .niem1]),
  (.cant0, [.cdcube1, .niem1]),
  (.cant0, [.cant1, .niem1]),
  (.cant0, [.sepFilter, .niem1]),
  (.cant0, [.sepFilter, .niem1, .cant1]),
  (.cant0, [.katFilter 0, .cant1]),
  (.cant0, [.sepFilter, .katFilter 0, .cant1]),
  (.cant0, [.sig0 1, .cdcube1]),
  (.cant0, [.sig0 1, .cant1]),
  (.cant0, [.prSub1, .sorg1, .niem1]),
  (.cant0, [.prSub1, .cdcube1, .niem1]),
  (.cant0, [.prSub1, .cant1, .niem1]),
  (.cant0, [.sig0 1, .sig0CantNext 1]),
  (.cant0, [.prSub1, .sepFilter, .niem1]),
  (.cant0, [.prSub1, .sepFilter, .niem1, .cant1]),
  (.cant0, [.prSub1, .sepFilter, .niem1, .sig0CantNext 1]),
  (.cant0, [.prSub1, .katFilter 0, .cant1]),
  (.cant0, [.prSub1, .sepFilter, .katFilter 0, .cant1]),
  (.cant0, [.prSub1, .sepFilter, .katFilter 0, .sig0CantNext 1]),
  (.cant0, [.sig0 2, .cant1]),
  (.cant0, [.sig0 2, .sig0CantNext 1]),
  (.cant0, [.sig0 2, .sepFilter, .niem1, .cant1]),
  (.cant0, [.sig0 2, .sepFilter, .niem1, .sig0CantNext 1]),
  (.cant0, [.sig0 2, .sepFilter, .katFilter 0, .cant1]),
  (.cant0, [.sig0 2, .sepFilter, .katFilter 0, .sig0CantNext 1]),
  (.cant0, [.sig0 2, .sig0CantNext 2]),
  (.cant0, [.sig0 2, .sig0CantNext 2, .niem1]),
  (.cant0, [.sig0 2, .sig0CantNext 2, .katFilter 0]),
  (.cant0, [.sig0 3, .katFilter 0, .sig0CantNext 1]),
  (.cant0, [.sig0 3, .sig0CantNext 2, .katFilter 0]),
  (.cant0, [.sig0 3, .sig0CantNext 3, .katFilter 0]),
  (.adSub1, [.sorg1, .cant0]),
  (.adSub1, [.cdcube1, .cant0]),
  (.adSub1, [.cant1, .cant0]),
  (.adSub1, [.sorg1, .niem1, .cant0]),
  (.adSub1, [.cdcube1, .niem1, .cant0]),
  (.adSub1, [.cant1, .niem1]),
  (.adSub1, [.fortCantNext 1, .cant0]),
  (.adSub1, [.sepFilter, .niem1, .cant0]),
  (.adSub1, [.sepFilter, .niem1, .cant1]),
  (.adSub1, [.sepFilter, .niem1, .fortCantNext 1]),
  (.adSub1, [.katFilter 0, .cant1]),
  (.adSub1, [.sepFilter, .katFilter 0, .cant1]),
  (.adSub1, [.sepFilter, .katFilter 0, .fortCantNext 1]),
  (.adSub1, [.katFilter 1, .sepFilter, .fortCantNext 1]),
  (.adSub1, [.sig0 2, .cant0, .cant1]),
  (.adSub1, [.sig0 2, .fortCantNext 1, .cant0]),
  (.adSub1, [.sig0 2, .sepFilter, .niem1, .cant1]),
  (.adSub1, [.sig0 2, .sepFilter, .niem1, .fortCantNext 1]),
  (.adSub1, [.prCantFort 1, .katFilter 0, .cant1]),
  (.adSub1, [.prCantFort 1, .sepFilter, .katFilter 0, .cant1]),
  (.adSub1, [.prCantFort 1, .sepFilter, .katFilter 0, .fortCantNext 1]),
  (.adSub1, [.sig0 2, .sig0CantNext 2, .cant0]),
  (.adSub1, [.sig0 2, .sig0CantNext 2, .niem1]),
  (.adSub1, [.prCantFort 1, .sig0CantNext 2, .katFilter 0]),
  (.adSub1, [.prCantFort 1, .katFilter 1, .sepFilter, .fortCantNext 1]),
  (.adSub1, [.prCantFort 1, .katFilter 1, .sig0CantNext 2]),
  (.adSub1, [.sig0 3, .katFilter 0, .fortCantNext 1]),
  (.adSub1, [.sig0 3, .sig0CantNext 2, .katFilter 0]),
  (.adSub1, [.sig0 3, .sig0CantNext 3, .katFilter 0]),
  (.adCant 1, [.cant0, .cant1]),
  (.adCant 1, [.cant0, .fort 2, .cant1]),
  (.adCant 1, [.cant0, .fortCantNext 1]),
  (.adCant 1, [.niem1, .cant1]),
  (.adCant 1, [.sepFilter, .niem1, .cant1]),
  (.adCant 1, [.sepFilter, .niem1, .fortCantNext 1]),
  (.disc 2, [.cant0]),
  (.adCant 1, [.katFilter 0, .cant1]),
  (.adCant 1, [.sepFilter, .katFilter 0, .cant1]),
  (.adCant 1, [.sepFilter, .katFilter 0, .fortCantNext 1]),
  (.adCant 1, [.fortCantNext 2, .cant0]),
  (.adCant 1, [.fortCantNext 2, .niem1]),
  (.adCant 1, [.filter 2, .katFilter 0, .cant1]),
  (.adCant 1, [.filter 2, .katFilter 0, .fortCantNext 1]),
  (.adCant 1, [.filter 2, .katFilter 0, .fortCantNext 2]),
  (.adCant 1, [.katFilter 1, .sepFilter, .fortCantNext 1]),
  (.adCant 1, [.katFilter 1, .filter 2, .fortCantNext 1]),
  (.adCant 1, [.katFilter 1, .filter 2, .fortCantNext 2]),
  (.adCant 1, [.katFilter 2, .filter 2, .fortCantNext 2]),
  (.adCant 1, [.sig0 3, .cant0, .fortCantNext 1]),
  (.adCant 1, [.sig0 3, .fortCantNext 2, .cant0]),
  (.adCant 1, [.sig0 3, .niem1, .fortCantNext 1]),
  (.adCant 1, [.sig0 3, .fortCantNext 2, .niem1]),
  (.adCant 1, [.sig0 3, .filter 2, .katFilter 0, .fortCantNext 1]),
  (.adCant 1, [.sig0 3, .filter 2, .katFilter 0, .fortCantNext 2]),
  (.adCant 1, [.prCantFort 2, .katFilter 1, .sepFilter, .fortCantNext 1]),
  (.adCant 1, [.prCantFort 2, .katFilter 1, .filter 2, .fortCantNext 1]),
  (.adCant 1, [.prCantFort 2, .katFilter 1, .filter 2, .fortCantNext 2]),
  (.adCant 1, [.sig0 3, .sig0CantNext 3, .cant0]),
  (.adCant 1, [.sig0 3, .sig0CantNext 3, .niem1]),
  (.adCant 1, [.sig0 3, .sig0CantNext 3, .katFilter 0]),
  (.adCant 1, [.prCantFort 2, .sig0CantNext 3, .katFilter 1]),
  (.adCant 1, [.prCantFort 2, .katFilter 2, .filter 2, .fortCantNext 2]),
  (.adCant 1, [.prCantFort 2, .katFilter 2, .sig0CantNext 3]),
  (.adCant 1, [.sig0 4, .katFilter 1, .fortCantNext 2]),
  (.adCant 1, [.sig0 4, .sig0CantNext 3, .katFilter 1]),
  (.adCant 1, [.sig0 4, .sig0CantNext 4, .katFilter 1]),
  (.adCant 2, [.cant0, .fortCantNext 1]),
  (.adCant 2, [.niem1, .sepFilter, .fortCantNext 1]),
  (.adCant 2, [.katFilter 0, .sepFilter, .fortCantNext 1]),
  (.adCant 2, [.filter 2, .katFilter 0, .fortCantNext 1]),
  (.adCant 2, [.filter 2, .katFilter 0, .fortCantNext 2]),
  (.adCant 2, [.katFilter 1, .sepFilter, .fortCantNext 1]),
  (.adCant 2, [.fortCantNext 3, .katFilter 0]),
  (.adCant 2, [.sig0 4, .katFilter 0, .fortCantNext 2]),
  (.adCant 2, [.sig0 4, .fortCantNext 3, .katFilter 0]),
  (.adCant 2, [.sig0 4, .sig0CantNext 4, .katFilter 0]),
  (.adCant 3, [.katFilter 0, .filter 2, .fortCantNext 2])
]

/-- The `114` ZFC-realised Classic Six dense rank profiles. -/
def zfcWitnessRanks : List Rank8 := zfcRecipes.map zfcRecipeRank

/-- Kernel-checked summary of the `114` ZFC witnesses: exact count, strictly sorted keys
(implying `Nodup`), and membership in the `306`-element GCH core. -/
theorem zfcWitnessRanks_summary :
    zfcWitnessRanks.length = 114 ∧
    isStrictlySorted (zfcWitnessRanks.map Rank8.key) = true ∧
    zfcWitnessRanks.all Rank8.isGchRule = true := by
  decide +kernel

theorem zfcWitnessRanks_length : zfcWitnessRanks.length = 114 := zfcWitnessRanks_summary.1

theorem zfcWitnessRanks_nodup : zfcWitnessRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key zfcWitnessRanks zfcWitnessRanks_summary.2.1

/-- Every profile in `zfcWitnessRanks` is realised in ZFC by an explicit infinite `T₂` space. -/
theorem zfcWitnessRanks_realised {r : Rank8} (hr : r ∈ zfcWitnessRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases List.mem_map.mp hr with ⟨p, _, rfl⟩
  exact ⟨evalZfcSpace p.1 p.2, instTopEvalZfc p.1 p.2, instInfEvalZfc p.1 p.2,
    instT2EvalZfc p.1 p.2, denseRank8_evalZfcSpace p⟩

/-- **ZFC cardinality lower bound**: at least `114` distinct 40-bit Classic Six binary profiles
are realised in ZFC by infinite Hausdorff spaces (all lying inside the `306`-element GCH core). -/
theorem realisedRows_ncard_ge_zfc : 114 ≤ realisedRows.ncard := by
  have hsub : ((zfcWitnessRanks.map Rank8.row).toFinset : Set (Fin 40 → Bool)) ⊆ realisedRows := by
    intro row hrow
    rw [Finset.mem_coe, List.mem_toFinset] at hrow
    rcases List.mem_map.mp hrow with ⟨r, hr, rfl⟩
    obtain ⟨X, tX, hinf, ht2, hrank⟩ := zfcWitnessRanks_realised hr
    exact ⟨X, tX, hinf, ht2, by rw [classicSixRow_eq_rank_row, hrank]⟩
  have hnodup_row : (zfcWitnessRanks.map Rank8.row).Nodup := by
    refine List.Nodup.map_on (fun r₁ hr₁ r₂ hr₂ hrow ↦ ?_) zfcWitnessRanks_nodup
    obtain ⟨X₁, _, _, _, h1⟩ := zfcWitnessRanks_realised hr₁
    obtain ⟨X₂, _, _, _, h2⟩ := zfcWitnessRanks_realised hr₂
    exact Rank8.row_injective_of_valid
      (h1 ▸ denseRank8_isDense _) (h1 ▸ denseRank8_isZfcCore X₁)
      (h2 ▸ denseRank8_isDense _) (h2 ▸ denseRank8_isZfcCore X₂) hrow
  have hfin : realisedRows.Finite :=
    (Finset.finite_toSet _).subset
      (realisedRows_subset_list zfcCandidates fun X ↦ denseRank8_mem_zfcCandidates X)
  calc
    114 = (zfcWitnessRanks.map Rank8.row).length := by rw [List.length_map, zfcWitnessRanks_length]
    _ = (zfcWitnessRanks.map Rank8.row).toFinset.card :=
      (List.toFinset_card_of_nodup hnodup_row).symm
    _ = ((zfcWitnessRanks.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      (Set.ncard_coe_finset _).symm
    _ ≤ realisedRows.ncard := Set.ncard_le_ncard hsub hfin

/-! ### Part 2: Conditional tropical witness evaluator under `ℵ_ω ≤ 𝔠` (630 gap profiles) -/

/-- Exact atomic infinite `T₂` spaces over `condChain` under `ℵ_ω ≤ 𝔠`. -/
inductive CondAtom where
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
  deriving DecidableEq, Repr

namespace CondAtom

/-- Exact Classic Six level vector `(c, d, w, L, χ, |X|)` of a `CondAtom` in `condChain`. -/
def vec : CondAtom → Fin 6 → Nat
  | .disc i => ![i, i, i, i, 0, i]
  | .fort i => ![i, i, i, 0, i, i]
  | .sig0 i => ![0, i, i, 0, i, i]
  | .sub i => ![0, 0, 0, 0, 0, i.val]
  | .cdcube i => ![0, 0, i.val, 0, i.val, 0]
  | .sorg i => ![0, 0, i.val, 0, 0, i.val]
  | .niem i => ![0, 0, i.val, i.val, 0, i.val]
  | .adSub i => ![i.val, i.val, i.val, 0, 0, i.val]
  | .prSub i => ![0, i.val, i.val, i.val, 0, i.val]
  | .sepFilter => ![0, 0, 8, 7, 8, 7]
  | .adCant b =>
    let k := condBethIdx b
    let k1 := condBethIdx (b + 1)
    ![k1, k1, k1, 0, k, k1]
  | .fortCantNext b =>
    let k := condBethIdx b
    let k1 := condBethIdx (b + 1)
    let k2 := condBethIdx (b + 2)
    ![k, k, k1, 0, k1, k2]
  | .sig0CantNext b =>
    let k := condBethIdx b
    let k1 := condBethIdx (b + 1)
    let k2 := condBethIdx (b + 2)
    ![0, k, k1, 0, k1, k2]
  | .katFilter b =>
    let k := condBethIdx b
    let k1 := condBethIdx (b + 1)
    let k2 := condBethIdx (b + 2)
    ![k, k, k2, k2, k1, k2]

/-- Realising infinite Hausdorff space for each `CondAtom` under `ℵ_ω ≤ 𝔠`. -/
noncomputable def space (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})) :
    CondAtom → Type
  | .disc i => DiscreteCard (condChain i)
  | .fort i => FortCard (condChain i)
  | .sig0 i => SigmaZero (condChain i)
  | .sub i =>
    SubspaceCantor (condChain i.val) (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | .cdcube i =>
    CountableDenseCube (condChain i.val) (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | .sorg i =>
    SorgenfreySub (condChain i.val) (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | .niem i =>
    NiemytzkiSub (condChain i.val) (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | .adSub i =>
    AlexandroffDup
      (SubspaceCantor (condChain i.val) (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt)))
  | .prSub i =>
    PixleyRoy
      (SubspaceCantor (condChain i.val) (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt)))
  | .sepFilter => SeparableFilterSpace
  | .adCant b => AlexandroffDup (CantorCube (bethChain b))
  | .fortCantNext b => FortCard (bethChain b) × CantorCube ((2 : Cardinal.{0}) ^ bethChain b)
  | .sig0CantNext b => SigmaZero (bethChain b) × CantorCube ((2 : Cardinal.{0}) ^ bethChain b)
  | .katFilter b => KatetovDiscrete (bethChain b) ⊕ FilterSpace (bethChain b)

noncomputable instance instTop (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    (a : CondAtom) : TopologicalSpace (a.space h) := by
  cases a <;> dsimp only [space] <;> infer_instance

theorem instInf (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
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
  | sorg i => exact SorgenfreySub.infinite (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | niem i => exact NiemytzkiSub.infinite (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))
  | adSub i =>
    have : Infinite (SubspaceCantor (condChain i.val)
        (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))) :=
      SubspaceCantor.infinite (aleph0_le_condChain h i.val) _
    exact AlexandroffDup.infinite
  | prSub i =>
    have : Infinite (SubspaceCantor (condChain i.val)
        (condChain_le_continuum h (Nat.lt_succ_iff.mp i.isLt))) :=
      SubspaceCantor.infinite (aleph0_le_condChain h i.val) _
    exact PixleyRoy.infinite
  | sepFilter => exact SeparableFilterSpace.infinite
  | adCant b =>
    have : Infinite (CantorCube (bethChain b)) := CantorCube.infinite (aleph0_le_bethChain b)
    exact AlexandroffDup.infinite
  | fortCantNext b =>
    have : Infinite (FortCard (bethChain b)) := FortCard.infinite (aleph0_le_bethChain b)
    exact Infinite.of_injective (fun x : FortCard (bethChain b) ↦ (x, fun _ ↦ false))
      fun _ _ h ↦ (Prod.mk.inj h).1
  | sig0CantNext b =>
    have : Infinite (SigmaZero (bethChain b)) := SigmaZero.infinite (aleph0_le_bethChain b)
    exact Infinite.of_injective (fun x : SigmaZero (bethChain b) ↦ (x, fun _ ↦ false))
      fun _ _ h ↦ (Prod.mk.inj h).1
  | katFilter b =>
    have : Infinite (FilterSpace (bethChain b)) := FilterSpace.infinite (aleph0_le_bethChain b)
    exact Infinite.of_injective Sum.inr Sum.inr_injective

theorem instT2 (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    (a : CondAtom) : T2Space (a.space h) := by
  cases a <;> dsimp only [space] <;> infer_instance

/-- Soundness of every `CondAtom`: under `ℵ_ω ≤ 𝔠`, `classicSixVec (a.space h)` matches
`condChain ∘ a.vec`. -/
theorem sound (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})) (a : CondAtom) :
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

end CondAtom

/-- Disjoint sum of a non-empty list of `CondAtom` spaces under `ℵ_ω ≤ 𝔠`. -/
noncomputable def evalCondSpace (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})) :
    CondAtom → List CondAtom → Type
  | a, [] => a.space h
  | a, b :: l => a.space h ⊕ evalCondSpace h b l

noncomputable instance instTopEvalCond
    (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    (a : CondAtom) (l : List CondAtom) : TopologicalSpace (evalCondSpace h a l) := by
  induction l generalizing a with
  | nil => exact CondAtom.instTop h a
  | cons b t ih =>
    letI := CondAtom.instTop h a
    letI := ih b
    exact inferInstanceAs (TopologicalSpace (a.space h ⊕ evalCondSpace h b t))

theorem instInfEvalCond (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    (a : CondAtom) (l : List CondAtom) : Infinite (evalCondSpace h a l) := by
  cases l with
  | nil => exact CondAtom.instInf h a
  | cons b t =>
    have : Infinite (a.space h) := CondAtom.instInf h a
    exact inferInstanceAs (Infinite (a.space h ⊕ evalCondSpace h b t))

theorem instT2EvalCond (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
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

theorem evalCondSpace_sound (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    (a : CondAtom) (l : List CondAtom) :
    classicSixVec (evalCondSpace h a l) = fun j ↦ condChain (condRecipeVec a l j) := by
  induction l generalizing a with
  | nil => exact CondAtom.sound h a
  | cons b t ih =>
    have : Infinite (a.space h) := CondAtom.instInf h a
    have : Infinite (evalCondSpace h b t) := instInfEvalCond h b t
    change classicSixVec (a.space h ⊕ evalCondSpace h b t) = _
    ext j
    rw [classicSixVec_sum, CondAtom.sound h a, ih b]
    exact ((condChain_strictMono h).monotone.map_max).symm

/-- Predicted dense `Rank8` of a `CondAtom` recipe. -/
def condRecipeRank (p : CondAtom × List CondAtom) : Rank8 :=
  let v := condRecipeVec p.1 p.2
  denseRankNat8 ![0, 7, v 0, v 1, v 2, v 3, v 4, v 5]

theorem denseRank8_evalCondSpace (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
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

/-- Part 1 of the `630` conditional gap-profile witness recipes. -/
def condRecipesPart1 : List (CondAtom × List CondAtom) := [
  (.disc 0, [.sub 1]),
  (.disc 0, [.sorg 1, .sub 1]),
  (.disc 0, [.sorg 1, .sub 7]),
  (.disc 0, [.cdcube 1]),
  (.disc 0, [.cdcube 1, .sub 1]),
  (.disc 0, [.cdcube 1, .sub 7]),
  (.disc 0, [.sorg 1, .niem 1, .sub 1]),
  (.disc 0, [.sorg 1, .niem 1, .sub 7]),
  (.disc 0, [.cdcube 1, .niem 1, .sub 1]),
  (.disc 0, [.cdcube 1, .niem 1, .sub 7]),
  (.disc 0, [.sorg 7, .cdcube 1, .sub 7]),
  (.disc 0, [.cdcube 7, .sub 1]),
  (.disc 0, [.sorg 7, .niem 1, .sub 7]),
  (.disc 0, [.sorg 7, .niem 1, .cdcube 1, .sub 7]),
  (.disc 0, [.cdcube 7, .niem 1, .sub 1]),
  (.disc 0, [.cdcube 7, .niem 1, .sub 7]),
  (.disc 0, [.cdcube 7, .niem 1, .fortCantNext 0]),
  (.disc 0, [.sorg 7, .niem 7, .cdcube 1, .sub 7]),
  (.disc 0, [.sig0 1]),
  (.disc 0, [.sig0 1, .sub 7]),
  (.disc 0, [.prSub 1, .sorg 1, .niem 1, .sub 1]),
  (.disc 0, [.prSub 1, .sorg 1, .niem 1, .sub 7]),
  (.disc 0, [.sig0 1, .niem 1]),
  (.disc 0, [.sig0 1, .niem 1, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 7, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 7]),
  (.disc 0, [.sig0 1, .cdcube 7, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 7, .fortCantNext 0]),
  (.disc 0, [.prSub 1, .sorg 7, .niem 1, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 7, .niem 1, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 7, .niem 1]),
  (.disc 0, [.sig0 1, .cdcube 7, .niem 1, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 7, .niem 1, .fortCantNext 0]),
  (.disc 0, [.prSub 1, .sorg 7, .niem 7, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 7, .niem 7, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 7, .niem 7, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 7, .niem 7, .fortCantNext 0]),
  (.sepFilter, [.sig0 1]),
  (.sepFilter, [.sig0 1, .fortCantNext 0]),
  (.disc 0, [.sig0 1, .katFilter 0, .cdcube 7, .fortCantNext 0]),
  (.sepFilter, [.sig0 1, .katFilter 0, .fortCantNext 0]),
  (.disc 0, [.sig0 7, .niem 1]),
  (.disc 0, [.sig0 7, .niem 1, .fortCantNext 0]),
  (.disc 0, [.prSub 7, .sorg 7, .niem 7, .sig0 1, .sub 7]),
  (.disc 0, [.sig0 7, .sig0CantNext 1, .niem 1]),
  (.disc 0, [.sig0 8, .niem 1]),
  (.disc 0, [.sig0 8, .niem 1, .sig0CantNext 1]),
  (.disc 0, [.sig0 8, .sig0CantNext 2, .niem 1]),
  (.adSub 1, [.sorg 1, .disc 0, .sub 1]),
  (.adSub 1, [.sorg 1, .disc 0, .sub 7]),
  (.fort 1, [.disc 0]),
  (.fort 1, [.disc 0, .sub 7]),
  (.disc 1, [.disc 0]),
  (.disc 1, [.disc 0, .sub 7]),
  (.disc 1, [.fort 1]),
  (.disc 1, [.fort 1, .sub 7]),
  (.adSub 1, [.sorg 7, .disc 0, .sub 7]),
  (.fort 1, [.sorg 7, .disc 0, .sub 7]),
  (.fort 1, [.cdcube 7, .disc 0]),
  (.fort 1, [.cdcube 7, .disc 0, .sub 7]),
  (.fort 1, [.cdcube 7, .disc 0, .fortCantNext 0]),
  (.disc 1, [.sorg 7, .disc 0, .sub 7]),
  (.disc 1, [.sorg 7, .fort 1, .sub 7]),
  (.disc 1, [.cdcube 7]),
  (.disc 1, [.cdcube 7, .sub 7]),
  (.disc 1, [.cdcube 7, .fortCantNext 0]),
  (.disc 1, [.sorg 7, .niem 7, .disc 0, .sub 7]),
  (.disc 1, [.sorg 7, .niem 7, .fort 1, .sub 7]),
  (.disc 1, [.cdcube 7, .niem 7, .sub 7]),
  (.disc 1, [.cdcube 7, .niem 7, .fortCantNext 0]),
  (.disc 1, [.sepFilter]),
  (.disc 1, [.sepFilter, .fortCantNext 0]),
  (.disc 1, [.katFilter 0, .cdcube 7, .fortCantNext 0]),
  (.disc 1, [.sepFilter, .katFilter 0, .fortCantNext 0]),
  (.fort 1, [.sig0 7, .disc 0]),
  (.fort 1, [.sig0 7, .disc 0, .fortCantNext 0]),
  (.disc 1, [.sig0 7]),
  (.disc 1, [.sig0 7, .fortCantNext 0]),
  (.disc 1, [.prSub 7, .sorg 7, .niem 7, .disc 0, .sub 7]),
  (.disc 1, [.prSub 7, .sorg 7, .niem 7, .fort 1, .sub 7]),
  (.disc 1, [.sig0 7, .niem 7]),
  (.disc 1, [.sig0 7, .niem 7, .fortCantNext 0]),
  (.fort 1, [.sig0 7, .sig0CantNext 1, .disc 0]),
  (.disc 1, [.sig0 7, .sig0CantNext 1]),
  (.disc 1, [.sig0 7, .sepFilter]),
  (.disc 1, [.sig0 7, .sepFilter, .fortCantNext 0]),
  (.disc 1, [.sig0 7, .sepFilter, .sig0CantNext 1]),
  (.disc 1, [.sig0 7, .katFilter 0, .fortCantNext 0]),
  (.disc 1, [.sig0 7, .sepFilter, .katFilter 0, .fortCantNext 0]),
  (.disc 1, [.sig0 7, .sepFilter, .katFilter 0, .sig0CantNext 1]),
  (.fort 1, [.sig0 8, .disc 0]),
  (.fort 1, [.sig0 8, .disc 0, .sig0CantNext 1]),
  (.disc 1, [.sig0 8]),
  (.disc 1, [.sig0 8, .sig0CantNext 1]),
  (.disc 1, [.sig0 8, .sepFilter]),
  (.disc 1, [.sig0 8, .sepFilter, .sig0CantNext 1]),
  (.disc 1, [.sig0 8, .sepFilter, .katFilter 0]),
  (.disc 1, [.sig0 8, .sepFilter, .katFilter 0, .sig0CantNext 1]),
  (.fort 1, [.sig0 8, .sig0CantNext 2, .disc 0]),
  (.disc 1, [.sig0 8, .sig0CantNext 2]),
  (.disc 1, [.sig0 8, .sig0CantNext 2, .sepFilter]),
  (.disc 1, [.sig0 8, .sig0CantNext 2, .katFilter 0]),
  (.disc 1, [.sig0 9, .katFilter 0]),
  (.disc 1, [.sig0 9, .katFilter 0, .sig0CantNext 2]),
  (.disc 1, [.sig0 9, .sig0CantNext 3, .katFilter 0])
]

/-- Part 2 of the `630` conditional gap-profile witness recipes. -/
def condRecipesPart2 : List (CondAtom × List CondAtom) := [
  (.adSub 7, [.sorg 7, .disc 0, .fort 1, .sub 7]),
  (.adSub 7, [.sorg 7, .disc 1, .disc 0, .sub 7]),
  (.adSub 7, [.sorg 7, .disc 1, .fort 1, .sub 7]),
  (.fort 7, [.disc 1]),
  (.fort 7, [.disc 1, .fortCantNext 0]),
  (.disc 7, [.fort 1]),
  (.fort 7, [.fortCantNext 1, .disc 1]),
  (.fort 7, [.sig0 8, .disc 1]),
  (.fort 7, [.sig0 8, .disc 1, .fortCantNext 1]),
  (.fort 7, [.sig0 8, .sig0CantNext 2, .disc 1]),
  (.adCant 1, [.disc 1, .fort 7, .fortCantNext 0]),
  (.fort 8, [.disc 1]),
  (.fort 8, [.disc 1, .fortCantNext 1]),
  (.disc 8, [.fort 1]),
  (.fort 8, [.fortCantNext 2, .disc 1]),
  (.fort 8, [.sig0 9, .disc 1]),
  (.fort 8, [.sig0 9, .disc 1, .fortCantNext 2]),
  (.fort 8, [.sig0 9, .sig0CantNext 3, .disc 1]),
  (.adCant 2, [.disc 1, .fort 8, .fortCantNext 1]),
  (.disc 0, [.sorg 1, .sub 2]),
  (.disc 0, [.cdcube 1, .sub 2]),
  (.disc 0, [.sorg 1, .niem 1, .sub 2]),
  (.disc 0, [.cdcube 1, .niem 1, .sub 2]),
  (.disc 0, [.sorg 2, .cdcube 1, .sub 2]),
  (.disc 0, [.sorg 2, .cdcube 1, .sub 7]),
  (.disc 0, [.cdcube 2, .sub 1]),
  (.disc 0, [.sorg 2, .niem 1, .sub 2]),
  (.disc 0, [.sorg 2, .niem 1, .sub 7]),
  (.disc 0, [.sorg 2, .niem 1, .cdcube 1, .sub 2]),
  (.disc 0, [.sorg 2, .niem 1, .cdcube 1, .sub 7]),
  (.disc 0, [.cdcube 2, .niem 1, .sub 1]),
  (.disc 0, [.cdcube 2, .niem 1, .sub 2]),
  (.disc 0, [.cdcube 2, .niem 1, .sub 7]),
  (.disc 0, [.sorg 2, .niem 2, .cdcube 1, .sub 2]),
  (.disc 0, [.sorg 2, .niem 2, .cdcube 1, .sub 7]),
  (.disc 0, [.sorg 7, .niem 1, .cdcube 2, .sub 7]),
  (.disc 0, [.cdcube 7, .niem 1, .sub 2]),
  (.disc 0, [.sorg 7, .niem 2, .cdcube 1, .sub 7]),
  (.disc 0, [.sig0 1, .sub 2]),
  (.disc 0, [.prSub 1, .sorg 1, .niem 1, .sub 2]),
  (.disc 0, [.sig0 1, .niem 1, .sub 2]),
  (.disc 0, [.sig0 1, .sorg 2, .sub 2]),
  (.disc 0, [.sig0 1, .sorg 2, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 2]),
  (.disc 0, [.sig0 1, .cdcube 2, .sub 2]),
  (.disc 0, [.sig0 1, .cdcube 2, .sub 7]),
  (.disc 0, [.prSub 1, .sorg 2, .niem 1, .sub 2]),
  (.disc 0, [.prSub 1, .sorg 2, .niem 1, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 2, .niem 1, .sub 2]),
  (.disc 0, [.sig0 1, .sorg 2, .niem 1, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 2, .niem 1]),
  (.disc 0, [.sig0 1, .cdcube 2, .niem 1, .sub 2]),
  (.disc 0, [.sig0 1, .cdcube 2, .niem 1, .sub 7]),
  (.disc 0, [.prSub 1, .sorg 2, .niem 2, .sub 2]),
  (.disc 0, [.prSub 1, .sorg 2, .niem 2, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 2, .niem 2, .sub 2]),
  (.disc 0, [.sig0 1, .sorg 2, .niem 2, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 2, .niem 2, .sub 2]),
  (.disc 0, [.sig0 1, .cdcube 2, .niem 2, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 7, .cdcube 2, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 7, .sub 2]),
  (.disc 0, [.sig0 1, .sorg 7, .niem 1, .cdcube 2, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 7, .niem 1, .sub 2]),
  (.disc 0, [.prSub 1, .sorg 7, .niem 2, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 7, .niem 2, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 7, .niem 2, .cdcube 2, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 7, .niem 2, .sub 2]),
  (.disc 0, [.sig0 1, .cdcube 7, .niem 2, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 7, .niem 2, .fortCantNext 0]),
  (.disc 0, [.sig0 1, .sorg 7, .niem 7, .cdcube 2, .sub 7]),
  (.disc 0, [.sig0 2, .niem 1]),
  (.disc 0, [.sig0 2, .niem 1, .sub 7]),
  (.disc 0, [.prSub 2, .sorg 2, .niem 2, .sig0 1, .sub 2]),
  (.disc 0, [.prSub 2, .sorg 2, .niem 2, .sig0 1, .sub 7]),
  (.disc 0, [.sig0 2, .sorg 7, .niem 1, .sub 7]),
  (.disc 0, [.sig0 2, .cdcube 7, .niem 1]),
  (.disc 0, [.sig0 2, .cdcube 7, .niem 1, .sub 7]),
  (.disc 0, [.sig0 2, .cdcube 7, .niem 1, .fortCantNext 0]),
  (.disc 0, [.prSub 2, .sorg 7, .niem 2, .sig0 1, .sub 7]),
  (.disc 0, [.prSub 2, .sorg 7, .niem 7, .sig0 1, .sub 7]),
  (.adSub 1, [.sorg 1, .disc 0, .sub 2]),
  (.fort 1, [.disc 0, .sub 2]),
  (.disc 1, [.disc 0, .sub 2]),
  (.disc 1, [.fort 1, .sub 2]),
  (.adSub 1, [.sorg 2, .disc 0, .sub 2]),
  (.adSub 1, [.sorg 2, .disc 0, .sub 7]),
  (.fort 1, [.sorg 2, .disc 0, .sub 2]),
  (.fort 1, [.sorg 2, .disc 0, .sub 7]),
  (.fort 1, [.cdcube 2, .disc 0]),
  (.fort 1, [.cdcube 2, .disc 0, .sub 2]),
  (.fort 1, [.cdcube 2, .disc 0, .sub 7]),
  (.disc 1, [.sorg 2, .disc 0, .sub 2]),
  (.disc 1, [.sorg 2, .disc 0, .sub 7]),
  (.disc 1, [.sorg 2, .fort 1, .sub 2]),
  (.disc 1, [.sorg 2, .fort 1, .sub 7]),
  (.disc 1, [.cdcube 2]),
  (.disc 1, [.cdcube 2, .sub 2]),
  (.disc 1, [.cdcube 2, .sub 7]),
  (.disc 1, [.sorg 2, .niem 2, .disc 0, .sub 2]),
  (.disc 1, [.sorg 2, .niem 2, .disc 0, .sub 7]),
  (.disc 1, [.sorg 2, .niem 2, .fort 1, .sub 2]),
  (.disc 1, [.sorg 2, .niem 2, .fort 1, .sub 7]),
  (.disc 1, [.cdcube 2, .niem 2, .sub 2]),
  (.disc 1, [.cdcube 2, .niem 2, .sub 7]),
  (.fort 1, [.sorg 7, .disc 0, .cdcube 2, .sub 7])
]

/-- Part 3 of the `630` conditional gap-profile witness recipes. -/
def condRecipesPart3 : List (CondAtom × List CondAtom) := [
  (.fort 1, [.cdcube 7, .disc 0, .sub 2]),
  (.disc 1, [.sorg 7, .cdcube 2, .sub 7]),
  (.disc 1, [.cdcube 7, .sub 2]),
  (.disc 1, [.sorg 7, .niem 2, .disc 0, .sub 7]),
  (.disc 1, [.sorg 7, .niem 2, .fort 1, .sub 7]),
  (.disc 1, [.sorg 7, .niem 2, .cdcube 2, .sub 7]),
  (.disc 1, [.cdcube 7, .niem 2, .sub 2]),
  (.disc 1, [.cdcube 7, .niem 2, .sub 7]),
  (.disc 1, [.cdcube 7, .niem 2, .fortCantNext 0]),
  (.disc 1, [.sorg 7, .niem 7, .cdcube 2, .sub 7]),
  (.fort 1, [.sig0 2, .disc 0]),
  (.fort 1, [.sig0 2, .disc 0, .sub 7]),
  (.disc 1, [.sig0 2]),
  (.disc 1, [.sig0 2, .sub 7]),
  (.disc 1, [.prSub 2, .sorg 2, .niem 2, .disc 0, .sub 2]),
  (.disc 1, [.prSub 2, .sorg 2, .niem 2, .disc 0, .sub 7]),
  (.disc 1, [.prSub 2, .sorg 2, .niem 2, .fort 1, .sub 2]),
  (.disc 1, [.prSub 2, .sorg 2, .niem 2, .fort 1, .sub 7]),
  (.disc 1, [.sig0 2, .niem 2]),
  (.disc 1, [.sig0 2, .niem 2, .sub 7]),
  (.fort 1, [.sig0 2, .sorg 7, .disc 0, .sub 7]),
  (.fort 1, [.sig0 2, .cdcube 7, .disc 0]),
  (.fort 1, [.sig0 2, .cdcube 7, .disc 0, .sub 7]),
  (.fort 1, [.sig0 2, .cdcube 7, .disc 0, .fortCantNext 0]),
  (.disc 1, [.sig0 2, .sorg 7, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 7]),
  (.disc 1, [.sig0 2, .cdcube 7, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 7, .fortCantNext 0]),
  (.disc 1, [.prSub 2, .sorg 7, .niem 2, .disc 0, .sub 7]),
  (.disc 1, [.prSub 2, .sorg 7, .niem 2, .fort 1, .sub 7]),
  (.disc 1, [.sig0 2, .sorg 7, .niem 2, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 7, .niem 2]),
  (.disc 1, [.sig0 2, .cdcube 7, .niem 2, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 7, .niem 2, .fortCantNext 0]),
  (.disc 1, [.prSub 2, .sorg 7, .niem 7, .disc 0, .sub 7]),
  (.disc 1, [.prSub 2, .sorg 7, .niem 7, .fort 1, .sub 7]),
  (.disc 1, [.sig0 2, .sorg 7, .niem 7, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 7, .niem 7, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 7, .niem 7, .fortCantNext 0]),
  (.disc 1, [.sig0 2, .sepFilter]),
  (.disc 1, [.sig0 2, .sepFilter, .fortCantNext 0]),
  (.disc 1, [.sig0 2, .katFilter 0, .cdcube 7, .fortCantNext 0]),
  (.disc 1, [.sig0 2, .sepFilter, .katFilter 0, .fortCantNext 0]),
  (.disc 1, [.sig0 7, .niem 2]),
  (.disc 1, [.sig0 7, .niem 2, .fortCantNext 0]),
  (.disc 1, [.prSub 7, .sorg 7, .niem 7, .sig0 2, .sub 7]),
  (.disc 1, [.sig0 7, .sig0CantNext 1, .niem 2]),
  (.disc 1, [.sig0 8, .niem 2]),
  (.disc 1, [.sig0 8, .niem 2, .sig0CantNext 1]),
  (.disc 1, [.sig0 8, .sig0CantNext 2, .niem 2]),
  (.adSub 2, [.sorg 2, .disc 0, .fort 1, .sub 2]),
  (.adSub 2, [.sorg 2, .disc 0, .fort 1, .sub 7]),
  (.adSub 2, [.sorg 2, .disc 1, .disc 0, .sub 2]),
  (.adSub 2, [.sorg 2, .disc 1, .disc 0, .sub 7]),
  (.adSub 2, [.sorg 2, .disc 1, .fort 1, .sub 2]),
  (.adSub 2, [.sorg 2, .disc 1, .fort 1, .sub 7]),
  (.fort 2, [.disc 1]),
  (.fort 2, [.disc 1, .sub 7]),
  (.disc 2, [.fort 1]),
  (.disc 2, [.fort 1, .sub 7]),
  (.adSub 2, [.sorg 7, .disc 0, .fort 1, .sub 7]),
  (.adSub 2, [.sorg 7, .disc 1, .disc 0, .sub 7]),
  (.adSub 2, [.sorg 7, .disc 1, .fort 1, .sub 7]),
  (.fort 2, [.sorg 7, .disc 1, .sub 7]),
  (.fort 2, [.cdcube 7, .disc 1]),
  (.fort 2, [.cdcube 7, .disc 1, .sub 7]),
  (.fort 2, [.cdcube 7, .disc 1, .fortCantNext 0]),
  (.disc 2, [.sorg 7, .fort 1, .sub 7]),
  (.disc 2, [.sorg 7, .niem 7, .fort 1, .sub 7]),
  (.fort 2, [.sig0 7, .disc 1]),
  (.fort 2, [.sig0 7, .disc 1, .fortCantNext 0]),
  (.disc 2, [.prSub 7, .sorg 7, .niem 7, .fort 1, .sub 7]),
  (.fort 2, [.sig0 7, .sig0CantNext 1, .disc 1]),
  (.fort 2, [.sig0 8, .disc 1]),
  (.fort 2, [.sig0 8, .disc 1, .sig0CantNext 1]),
  (.fort 2, [.sig0 8, .sig0CantNext 2, .disc 1]),
  (.adSub 7, [.sorg 7, .disc 1, .fort 2, .sub 7]),
  (.adSub 7, [.sorg 7, .disc 2, .fort 1, .sub 7]),
  (.disc 0, [.sorg 2, .cdcube 1, .sub 3]),
  (.disc 0, [.sorg 2, .niem 1, .sub 3]),
  (.disc 0, [.sorg 2, .niem 1, .cdcube 1, .sub 3]),
  (.disc 0, [.cdcube 2, .niem 1, .sub 3]),
  (.disc 0, [.sorg 2, .niem 2, .cdcube 1, .sub 3]),
  (.disc 0, [.sorg 3, .niem 1, .cdcube 2, .sub 3]),
  (.disc 0, [.sorg 3, .niem 1, .cdcube 2, .sub 7]),
  (.disc 0, [.cdcube 3, .niem 1, .sub 2]),
  (.disc 0, [.sorg 3, .niem 2, .cdcube 1, .sub 3]),
  (.disc 0, [.sorg 3, .niem 2, .cdcube 1, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 2, .sub 3]),
  (.disc 0, [.sig0 1, .cdcube 2, .sub 3]),
  (.disc 0, [.prSub 1, .sorg 2, .niem 1, .sub 3]),
  (.disc 0, [.sig0 1, .sorg 2, .niem 1, .sub 3]),
  (.disc 0, [.sig0 1, .cdcube 2, .niem 1, .sub 3]),
  (.disc 0, [.prSub 1, .sorg 2, .niem 2, .sub 3]),
  (.disc 0, [.sig0 1, .sorg 2, .niem 2, .sub 3]),
  (.disc 0, [.sig0 1, .cdcube 2, .niem 2, .sub 3]),
  (.disc 0, [.sig0 1, .sorg 3, .cdcube 2, .sub 3]),
  (.disc 0, [.sig0 1, .sorg 3, .cdcube 2, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 3, .sub 2]),
  (.disc 0, [.sig0 1, .sorg 3, .niem 1, .cdcube 2, .sub 3]),
  (.disc 0, [.sig0 1, .sorg 3, .niem 1, .cdcube 2, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 3, .niem 1, .sub 2]),
  (.disc 0, [.prSub 1, .sorg 3, .niem 2, .sub 3]),
  (.disc 0, [.prSub 1, .sorg 3, .niem 2, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 3, .niem 2, .sub 3])
]

/-- Part 4 of the `630` conditional gap-profile witness recipes. -/
def condRecipesPart4 : List (CondAtom × List CondAtom) := [
  (.disc 0, [.sig0 1, .sorg 3, .niem 2, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 3, .niem 2, .cdcube 2, .sub 3]),
  (.disc 0, [.sig0 1, .sorg 3, .niem 2, .cdcube 2, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 3, .niem 2, .sub 2]),
  (.disc 0, [.sig0 1, .cdcube 3, .niem 2, .sub 3]),
  (.disc 0, [.sig0 1, .cdcube 3, .niem 2, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 3, .niem 3, .cdcube 2, .sub 3]),
  (.disc 0, [.sig0 1, .sorg 3, .niem 3, .cdcube 2, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 7, .niem 2, .cdcube 3, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 7, .niem 2, .sub 3]),
  (.disc 0, [.sig0 1, .sorg 7, .niem 3, .cdcube 2, .sub 7]),
  (.disc 0, [.sig0 2, .niem 1, .sub 3]),
  (.disc 0, [.prSub 2, .sorg 2, .niem 2, .sig0 1, .sub 3]),
  (.disc 0, [.sig0 2, .sorg 3, .niem 1, .sub 3]),
  (.disc 0, [.sig0 2, .sorg 3, .niem 1, .sub 7]),
  (.disc 0, [.sig0 2, .cdcube 3, .niem 1]),
  (.disc 0, [.sig0 2, .cdcube 3, .niem 1, .sub 3]),
  (.disc 0, [.sig0 2, .cdcube 3, .niem 1, .sub 7]),
  (.disc 0, [.prSub 2, .sorg 3, .niem 2, .sig0 1, .sub 3]),
  (.disc 0, [.prSub 2, .sorg 3, .niem 2, .sig0 1, .sub 7]),
  (.disc 0, [.prSub 2, .sorg 3, .niem 3, .sig0 1, .sub 3]),
  (.disc 0, [.prSub 2, .sorg 3, .niem 3, .sig0 1, .sub 7]),
  (.disc 0, [.sig0 2, .sorg 7, .niem 1, .cdcube 3, .sub 7]),
  (.disc 0, [.sig0 2, .cdcube 7, .niem 1, .sub 3]),
  (.disc 0, [.prSub 2, .sorg 7, .niem 3, .sig0 1, .sub 7]),
  (.adSub 1, [.sorg 2, .disc 0, .sub 3]),
  (.fort 1, [.sorg 2, .disc 0, .sub 3]),
  (.fort 1, [.cdcube 2, .disc 0, .sub 3]),
  (.disc 1, [.sorg 2, .disc 0, .sub 3]),
  (.disc 1, [.sorg 2, .fort 1, .sub 3]),
  (.disc 1, [.cdcube 2, .sub 3]),
  (.disc 1, [.sorg 2, .niem 2, .disc 0, .sub 3]),
  (.disc 1, [.sorg 2, .niem 2, .fort 1, .sub 3]),
  (.disc 1, [.cdcube 2, .niem 2, .sub 3]),
  (.fort 1, [.sorg 3, .disc 0, .cdcube 2, .sub 3]),
  (.fort 1, [.sorg 3, .disc 0, .cdcube 2, .sub 7]),
  (.fort 1, [.cdcube 3, .disc 0, .sub 2]),
  (.disc 1, [.sorg 3, .cdcube 2, .sub 3]),
  (.disc 1, [.sorg 3, .cdcube 2, .sub 7]),
  (.disc 1, [.cdcube 3, .sub 2]),
  (.disc 1, [.sorg 3, .niem 2, .disc 0, .sub 3]),
  (.disc 1, [.sorg 3, .niem 2, .disc 0, .sub 7]),
  (.disc 1, [.sorg 3, .niem 2, .fort 1, .sub 3]),
  (.disc 1, [.sorg 3, .niem 2, .fort 1, .sub 7]),
  (.disc 1, [.sorg 3, .niem 2, .cdcube 2, .sub 3]),
  (.disc 1, [.sorg 3, .niem 2, .cdcube 2, .sub 7]),
  (.disc 1, [.cdcube 3, .niem 2, .sub 2]),
  (.disc 1, [.cdcube 3, .niem 2, .sub 3]),
  (.disc 1, [.cdcube 3, .niem 2, .sub 7]),
  (.disc 1, [.sorg 3, .niem 3, .cdcube 2, .sub 3]),
  (.disc 1, [.sorg 3, .niem 3, .cdcube 2, .sub 7]),
  (.disc 1, [.sorg 7, .niem 2, .cdcube 3, .sub 7]),
  (.disc 1, [.cdcube 7, .niem 2, .sub 3]),
  (.disc 1, [.sorg 7, .niem 3, .cdcube 2, .sub 7]),
  (.fort 1, [.sig0 2, .disc 0, .sub 3]),
  (.disc 1, [.sig0 2, .sub 3]),
  (.disc 1, [.prSub 2, .sorg 2, .niem 2, .disc 0, .sub 3]),
  (.disc 1, [.prSub 2, .sorg 2, .niem 2, .fort 1, .sub 3]),
  (.disc 1, [.sig0 2, .niem 2, .sub 3]),
  (.fort 1, [.sig0 2, .sorg 3, .disc 0, .sub 3]),
  (.fort 1, [.sig0 2, .sorg 3, .disc 0, .sub 7]),
  (.fort 1, [.sig0 2, .cdcube 3, .disc 0]),
  (.fort 1, [.sig0 2, .cdcube 3, .disc 0, .sub 3]),
  (.fort 1, [.sig0 2, .cdcube 3, .disc 0, .sub 7]),
  (.disc 1, [.sig0 2, .sorg 3, .sub 3]),
  (.disc 1, [.sig0 2, .sorg 3, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 3]),
  (.disc 1, [.sig0 2, .cdcube 3, .sub 3]),
  (.disc 1, [.sig0 2, .cdcube 3, .sub 7]),
  (.disc 1, [.prSub 2, .sorg 3, .niem 2, .disc 0, .sub 3]),
  (.disc 1, [.prSub 2, .sorg 3, .niem 2, .disc 0, .sub 7]),
  (.disc 1, [.prSub 2, .sorg 3, .niem 2, .fort 1, .sub 3]),
  (.disc 1, [.prSub 2, .sorg 3, .niem 2, .fort 1, .sub 7]),
  (.disc 1, [.sig0 2, .sorg 3, .niem 2, .sub 3]),
  (.disc 1, [.sig0 2, .sorg 3, .niem 2, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 3, .niem 2]),
  (.disc 1, [.sig0 2, .cdcube 3, .niem 2, .sub 3]),
  (.disc 1, [.sig0 2, .cdcube 3, .niem 2, .sub 7]),
  (.disc 1, [.prSub 2, .sorg 3, .niem 3, .disc 0, .sub 3]),
  (.disc 1, [.prSub 2, .sorg 3, .niem 3, .disc 0, .sub 7]),
  (.disc 1, [.prSub 2, .sorg 3, .niem 3, .fort 1, .sub 3]),
  (.disc 1, [.prSub 2, .sorg 3, .niem 3, .fort 1, .sub 7]),
  (.disc 1, [.sig0 2, .sorg 3, .niem 3, .sub 3]),
  (.disc 1, [.sig0 2, .sorg 3, .niem 3, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 3, .niem 3, .sub 3]),
  (.disc 1, [.sig0 2, .cdcube 3, .niem 3, .sub 7]),
  (.fort 1, [.sig0 2, .sorg 7, .disc 0, .cdcube 3, .sub 7]),
  (.fort 1, [.sig0 2, .cdcube 7, .disc 0, .sub 3]),
  (.disc 1, [.sig0 2, .sorg 7, .cdcube 3, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 7, .sub 3]),
  (.disc 1, [.sig0 2, .sorg 7, .niem 2, .cdcube 3, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 7, .niem 2, .sub 3]),
  (.disc 1, [.prSub 2, .sorg 7, .niem 3, .disc 0, .sub 7]),
  (.disc 1, [.prSub 2, .sorg 7, .niem 3, .fort 1, .sub 7]),
  (.disc 1, [.sig0 2, .sorg 7, .niem 3, .sub 7]),
  (.disc 1, [.sig0 2, .sorg 7, .niem 3, .cdcube 3, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 7, .niem 3, .sub 3]),
  (.disc 1, [.sig0 2, .cdcube 7, .niem 3, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 7, .niem 3, .fortCantNext 0]),
  (.disc 1, [.sig0 2, .sorg 7, .niem 7, .cdcube 3, .sub 7]),
  (.disc 1, [.sig0 3, .niem 2]),
  (.disc 1, [.sig0 3, .niem 2, .sub 7]),
  (.disc 1, [.prSub 3, .sorg 3, .niem 3, .sig0 2, .sub 3]),
  (.disc 1, [.prSub 3, .sorg 3, .niem 3, .sig0 2, .sub 7]),
  (.disc 1, [.sig0 3, .sorg 7, .niem 2, .sub 7])
]

/-- Part 5 of the `630` conditional gap-profile witness recipes. -/
def condRecipesPart5 : List (CondAtom × List CondAtom) := [
  (.disc 1, [.sig0 3, .cdcube 7, .niem 2]),
  (.disc 1, [.sig0 3, .cdcube 7, .niem 2, .sub 7]),
  (.disc 1, [.sig0 3, .cdcube 7, .niem 2, .fortCantNext 0]),
  (.disc 1, [.prSub 3, .sorg 7, .niem 3, .sig0 2, .sub 7]),
  (.disc 1, [.prSub 3, .sorg 7, .niem 7, .sig0 2, .sub 7]),
  (.adSub 2, [.sorg 2, .disc 0, .fort 1, .sub 3]),
  (.adSub 2, [.sorg 2, .disc 1, .disc 0, .sub 3]),
  (.adSub 2, [.sorg 2, .disc 1, .fort 1, .sub 3]),
  (.fort 2, [.disc 1, .sub 3]),
  (.disc 2, [.fort 1, .sub 3]),
  (.adSub 2, [.sorg 3, .disc 0, .fort 1, .sub 3]),
  (.adSub 2, [.sorg 3, .disc 0, .fort 1, .sub 7]),
  (.adSub 2, [.sorg 3, .disc 1, .disc 0, .sub 3]),
  (.adSub 2, [.sorg 3, .disc 1, .disc 0, .sub 7]),
  (.adSub 2, [.sorg 3, .disc 1, .fort 1, .sub 3]),
  (.adSub 2, [.sorg 3, .disc 1, .fort 1, .sub 7]),
  (.fort 2, [.sorg 3, .disc 1, .sub 3]),
  (.fort 2, [.sorg 3, .disc 1, .sub 7]),
  (.fort 2, [.cdcube 3, .disc 1]),
  (.fort 2, [.cdcube 3, .disc 1, .sub 3]),
  (.fort 2, [.cdcube 3, .disc 1, .sub 7]),
  (.disc 2, [.sorg 3, .fort 1, .sub 3]),
  (.disc 2, [.sorg 3, .fort 1, .sub 7]),
  (.disc 2, [.sorg 3, .niem 3, .fort 1, .sub 3]),
  (.disc 2, [.sorg 3, .niem 3, .fort 1, .sub 7]),
  (.fort 2, [.sorg 7, .disc 1, .cdcube 3, .sub 7]),
  (.fort 2, [.cdcube 7, .disc 1, .sub 3]),
  (.disc 2, [.sorg 7, .niem 3, .fort 1, .sub 7]),
  (.fort 2, [.sig0 3, .disc 1]),
  (.fort 2, [.sig0 3, .disc 1, .sub 7]),
  (.disc 2, [.prSub 3, .sorg 3, .niem 3, .fort 1, .sub 3]),
  (.disc 2, [.prSub 3, .sorg 3, .niem 3, .fort 1, .sub 7]),
  (.fort 2, [.sig0 3, .sorg 7, .disc 1, .sub 7]),
  (.fort 2, [.sig0 3, .cdcube 7, .disc 1]),
  (.fort 2, [.sig0 3, .cdcube 7, .disc 1, .sub 7]),
  (.fort 2, [.sig0 3, .cdcube 7, .disc 1, .fortCantNext 0]),
  (.disc 2, [.prSub 3, .sorg 7, .niem 3, .fort 1, .sub 7]),
  (.disc 2, [.prSub 3, .sorg 7, .niem 7, .fort 1, .sub 7]),
  (.adSub 3, [.sorg 3, .disc 1, .fort 2, .sub 3]),
  (.adSub 3, [.sorg 3, .disc 1, .fort 2, .sub 7]),
  (.adSub 3, [.sorg 3, .disc 2, .fort 1, .sub 3]),
  (.adSub 3, [.sorg 3, .disc 2, .fort 1, .sub 7]),
  (.adSub 3, [.sorg 7, .disc 1, .fort 2, .sub 7]),
  (.adSub 3, [.sorg 7, .disc 2, .fort 1, .sub 7]),
  (.disc 0, [.sorg 3, .niem 1, .cdcube 2, .sub 4]),
  (.disc 0, [.sorg 3, .niem 2, .cdcube 1, .sub 4]),
  (.disc 0, [.sig0 1, .sorg 3, .cdcube 2, .sub 4]),
  (.disc 0, [.sig0 1, .sorg 3, .niem 1, .cdcube 2, .sub 4]),
  (.disc 0, [.prSub 1, .sorg 3, .niem 2, .sub 4]),
  (.disc 0, [.sig0 1, .sorg 3, .niem 2, .sub 4]),
  (.disc 0, [.sig0 1, .sorg 3, .niem 2, .cdcube 2, .sub 4]),
  (.disc 0, [.sig0 1, .cdcube 3, .niem 2, .sub 4]),
  (.disc 0, [.sig0 1, .sorg 3, .niem 3, .cdcube 2, .sub 4]),
  (.disc 0, [.sig0 1, .sorg 4, .niem 2, .cdcube 3, .sub 4]),
  (.disc 0, [.sig0 1, .sorg 4, .niem 2, .cdcube 3, .sub 7]),
  (.disc 0, [.sig0 1, .cdcube 4, .niem 2, .sub 3]),
  (.disc 0, [.sig0 1, .sorg 4, .niem 3, .cdcube 2, .sub 4]),
  (.disc 0, [.sig0 1, .sorg 4, .niem 3, .cdcube 2, .sub 7]),
  (.disc 0, [.sig0 2, .sorg 3, .niem 1, .sub 4]),
  (.disc 0, [.sig0 2, .cdcube 3, .niem 1, .sub 4]),
  (.disc 0, [.prSub 2, .sorg 3, .niem 2, .sig0 1, .sub 4]),
  (.disc 0, [.prSub 2, .sorg 3, .niem 3, .sig0 1, .sub 4]),
  (.disc 0, [.sig0 2, .sorg 4, .niem 1, .cdcube 3, .sub 4]),
  (.disc 0, [.sig0 2, .sorg 4, .niem 1, .cdcube 3, .sub 7]),
  (.disc 0, [.sig0 2, .cdcube 4, .niem 1, .sub 3]),
  (.disc 0, [.prSub 2, .sorg 4, .niem 3, .sig0 1, .sub 4]),
  (.disc 0, [.prSub 2, .sorg 4, .niem 3, .sig0 1, .sub 7]),
  (.fort 1, [.sorg 3, .disc 0, .cdcube 2, .sub 4]),
  (.disc 1, [.sorg 3, .cdcube 2, .sub 4]),
  (.disc 1, [.sorg 3, .niem 2, .disc 0, .sub 4]),
  (.disc 1, [.sorg 3, .niem 2, .fort 1, .sub 4]),
  (.disc 1, [.sorg 3, .niem 2, .cdcube 2, .sub 4]),
  (.disc 1, [.cdcube 3, .niem 2, .sub 4]),
  (.disc 1, [.sorg 3, .niem 3, .cdcube 2, .sub 4]),
  (.disc 1, [.sorg 4, .niem 2, .cdcube 3, .sub 4]),
  (.disc 1, [.sorg 4, .niem 2, .cdcube 3, .sub 7]),
  (.disc 1, [.cdcube 4, .niem 2, .sub 3]),
  (.disc 1, [.sorg 4, .niem 3, .cdcube 2, .sub 4]),
  (.disc 1, [.sorg 4, .niem 3, .cdcube 2, .sub 7]),
  (.fort 1, [.sig0 2, .sorg 3, .disc 0, .sub 4]),
  (.fort 1, [.sig0 2, .cdcube 3, .disc 0, .sub 4]),
  (.disc 1, [.sig0 2, .sorg 3, .sub 4]),
  (.disc 1, [.sig0 2, .cdcube 3, .sub 4]),
  (.disc 1, [.prSub 2, .sorg 3, .niem 2, .disc 0, .sub 4]),
  (.disc 1, [.prSub 2, .sorg 3, .niem 2, .fort 1, .sub 4]),
  (.disc 1, [.sig0 2, .sorg 3, .niem 2, .sub 4]),
  (.disc 1, [.sig0 2, .cdcube 3, .niem 2, .sub 4]),
  (.disc 1, [.prSub 2, .sorg 3, .niem 3, .disc 0, .sub 4]),
  (.disc 1, [.prSub 2, .sorg 3, .niem 3, .fort 1, .sub 4]),
  (.disc 1, [.sig0 2, .sorg 3, .niem 3, .sub 4]),
  (.disc 1, [.sig0 2, .cdcube 3, .niem 3, .sub 4]),
  (.fort 1, [.sig0 2, .sorg 4, .disc 0, .cdcube 3, .sub 4]),
  (.fort 1, [.sig0 2, .sorg 4, .disc 0, .cdcube 3, .sub 7]),
  (.fort 1, [.sig0 2, .cdcube 4, .disc 0, .sub 3]),
  (.disc 1, [.sig0 2, .sorg 4, .cdcube 3, .sub 4]),
  (.disc 1, [.sig0 2, .sorg 4, .cdcube 3, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 4, .sub 3]),
  (.disc 1, [.sig0 2, .sorg 4, .niem 2, .cdcube 3, .sub 4]),
  (.disc 1, [.sig0 2, .sorg 4, .niem 2, .cdcube 3, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 4, .niem 2, .sub 3]),
  (.disc 1, [.prSub 2, .sorg 4, .niem 3, .disc 0, .sub 4]),
  (.disc 1, [.prSub 2, .sorg 4, .niem 3, .disc 0, .sub 7]),
  (.disc 1, [.prSub 2, .sorg 4, .niem 3, .fort 1, .sub 4]),
  (.disc 1, [.prSub 2, .sorg 4, .niem 3, .fort 1, .sub 7]),
  (.disc 1, [.sig0 2, .sorg 4, .niem 3, .sub 4])
]

/-- Part 6 of the `630` conditional gap-profile witness recipes. -/
def condRecipesPart6 : List (CondAtom × List CondAtom) := [
  (.disc 1, [.sig0 2, .sorg 4, .niem 3, .sub 7]),
  (.disc 1, [.sig0 2, .sorg 4, .niem 3, .cdcube 3, .sub 4]),
  (.disc 1, [.sig0 2, .sorg 4, .niem 3, .cdcube 3, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 4, .niem 3, .sub 3]),
  (.disc 1, [.sig0 2, .cdcube 4, .niem 3, .sub 4]),
  (.disc 1, [.sig0 2, .cdcube 4, .niem 3, .sub 7]),
  (.disc 1, [.sig0 2, .sorg 4, .niem 4, .cdcube 3, .sub 4]),
  (.disc 1, [.sig0 2, .sorg 4, .niem 4, .cdcube 3, .sub 7]),
  (.disc 1, [.sig0 2, .sorg 7, .niem 3, .cdcube 4, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 7, .niem 3, .sub 4]),
  (.disc 1, [.sig0 2, .sorg 7, .niem 4, .cdcube 3, .sub 7]),
  (.disc 1, [.sig0 3, .niem 2, .sub 4]),
  (.disc 1, [.prSub 3, .sorg 3, .niem 3, .sig0 2, .sub 4]),
  (.disc 1, [.sig0 3, .sorg 4, .niem 2, .sub 4]),
  (.disc 1, [.sig0 3, .sorg 4, .niem 2, .sub 7]),
  (.disc 1, [.sig0 3, .cdcube 4, .niem 2]),
  (.disc 1, [.sig0 3, .cdcube 4, .niem 2, .sub 4]),
  (.disc 1, [.sig0 3, .cdcube 4, .niem 2, .sub 7]),
  (.disc 1, [.prSub 3, .sorg 4, .niem 3, .sig0 2, .sub 4]),
  (.disc 1, [.prSub 3, .sorg 4, .niem 3, .sig0 2, .sub 7]),
  (.disc 1, [.prSub 3, .sorg 4, .niem 4, .sig0 2, .sub 4]),
  (.disc 1, [.prSub 3, .sorg 4, .niem 4, .sig0 2, .sub 7]),
  (.disc 1, [.sig0 3, .sorg 7, .niem 2, .cdcube 4, .sub 7]),
  (.disc 1, [.sig0 3, .cdcube 7, .niem 2, .sub 4]),
  (.disc 1, [.prSub 3, .sorg 7, .niem 4, .sig0 2, .sub 7]),
  (.adSub 2, [.sorg 3, .disc 0, .fort 1, .sub 4]),
  (.adSub 2, [.sorg 3, .disc 1, .disc 0, .sub 4]),
  (.adSub 2, [.sorg 3, .disc 1, .fort 1, .sub 4]),
  (.fort 2, [.sorg 3, .disc 1, .sub 4]),
  (.fort 2, [.cdcube 3, .disc 1, .sub 4]),
  (.disc 2, [.sorg 3, .fort 1, .sub 4]),
  (.disc 2, [.sorg 3, .niem 3, .fort 1, .sub 4]),
  (.fort 2, [.sorg 4, .disc 1, .cdcube 3, .sub 4]),
  (.fort 2, [.sorg 4, .disc 1, .cdcube 3, .sub 7]),
  (.fort 2, [.cdcube 4, .disc 1, .sub 3]),
  (.disc 2, [.sorg 4, .niem 3, .fort 1, .sub 4]),
  (.disc 2, [.sorg 4, .niem 3, .fort 1, .sub 7]),
  (.fort 2, [.sig0 3, .disc 1, .sub 4]),
  (.disc 2, [.prSub 3, .sorg 3, .niem 3, .fort 1, .sub 4]),
  (.fort 2, [.sig0 3, .sorg 4, .disc 1, .sub 4]),
  (.fort 2, [.sig0 3, .sorg 4, .disc 1, .sub 7]),
  (.fort 2, [.sig0 3, .cdcube 4, .disc 1]),
  (.fort 2, [.sig0 3, .cdcube 4, .disc 1, .sub 4]),
  (.fort 2, [.sig0 3, .cdcube 4, .disc 1, .sub 7]),
  (.disc 2, [.prSub 3, .sorg 4, .niem 3, .fort 1, .sub 4]),
  (.disc 2, [.prSub 3, .sorg 4, .niem 3, .fort 1, .sub 7]),
  (.disc 2, [.prSub 3, .sorg 4, .niem 4, .fort 1, .sub 4]),
  (.disc 2, [.prSub 3, .sorg 4, .niem 4, .fort 1, .sub 7]),
  (.fort 2, [.sig0 3, .sorg 7, .disc 1, .cdcube 4, .sub 7]),
  (.fort 2, [.sig0 3, .cdcube 7, .disc 1, .sub 4]),
  (.disc 2, [.prSub 3, .sorg 7, .niem 4, .fort 1, .sub 7]),
  (.adSub 3, [.sorg 3, .disc 1, .fort 2, .sub 4]),
  (.adSub 3, [.sorg 3, .disc 2, .fort 1, .sub 4]),
  (.adSub 3, [.sorg 4, .disc 1, .fort 2, .sub 4]),
  (.adSub 3, [.sorg 4, .disc 1, .fort 2, .sub 7]),
  (.adSub 3, [.sorg 4, .disc 2, .fort 1, .sub 4]),
  (.adSub 3, [.sorg 4, .disc 2, .fort 1, .sub 7]),
  (.disc 0, [.sig0 1, .sorg 4, .niem 2, .cdcube 3, .sub 5]),
  (.disc 0, [.sig0 1, .sorg 4, .niem 3, .cdcube 2, .sub 5]),
  (.disc 0, [.sig0 2, .sorg 4, .niem 1, .cdcube 3, .sub 5]),
  (.disc 0, [.prSub 2, .sorg 4, .niem 3, .sig0 1, .sub 5]),
  (.disc 1, [.sorg 4, .niem 2, .cdcube 3, .sub 5]),
  (.disc 1, [.sorg 4, .niem 3, .cdcube 2, .sub 5]),
  (.fort 1, [.sig0 2, .sorg 4, .disc 0, .cdcube 3, .sub 5]),
  (.disc 1, [.sig0 2, .sorg 4, .cdcube 3, .sub 5]),
  (.disc 1, [.sig0 2, .sorg 4, .niem 2, .cdcube 3, .sub 5]),
  (.disc 1, [.prSub 2, .sorg 4, .niem 3, .disc 0, .sub 5]),
  (.disc 1, [.prSub 2, .sorg 4, .niem 3, .fort 1, .sub 5]),
  (.disc 1, [.sig0 2, .sorg 4, .niem 3, .sub 5]),
  (.disc 1, [.sig0 2, .sorg 4, .niem 3, .cdcube 3, .sub 5]),
  (.disc 1, [.sig0 2, .cdcube 4, .niem 3, .sub 5]),
  (.disc 1, [.sig0 2, .sorg 4, .niem 4, .cdcube 3, .sub 5]),
  (.disc 1, [.sig0 2, .sorg 5, .niem 3, .cdcube 4, .sub 5]),
  (.disc 1, [.sig0 2, .sorg 5, .niem 3, .cdcube 4, .sub 7]),
  (.disc 1, [.sig0 2, .cdcube 5, .niem 3, .sub 4]),
  (.disc 1, [.sig0 2, .sorg 5, .niem 4, .cdcube 3, .sub 5]),
  (.disc 1, [.sig0 2, .sorg 5, .niem 4, .cdcube 3, .sub 7]),
  (.disc 1, [.sig0 3, .sorg 4, .niem 2, .sub 5]),
  (.disc 1, [.sig0 3, .cdcube 4, .niem 2, .sub 5]),
  (.disc 1, [.prSub 3, .sorg 4, .niem 3, .sig0 2, .sub 5]),
  (.disc 1, [.prSub 3, .sorg 4, .niem 4, .sig0 2, .sub 5]),
  (.disc 1, [.sig0 3, .sorg 5, .niem 2, .cdcube 4, .sub 5]),
  (.disc 1, [.sig0 3, .sorg 5, .niem 2, .cdcube 4, .sub 7]),
  (.disc 1, [.sig0 3, .cdcube 5, .niem 2, .sub 4]),
  (.disc 1, [.prSub 3, .sorg 5, .niem 4, .sig0 2, .sub 5]),
  (.disc 1, [.prSub 3, .sorg 5, .niem 4, .sig0 2, .sub 7]),
  (.fort 2, [.sorg 4, .disc 1, .cdcube 3, .sub 5]),
  (.disc 2, [.sorg 4, .niem 3, .fort 1, .sub 5]),
  (.fort 2, [.sig0 3, .sorg 4, .disc 1, .sub 5]),
  (.fort 2, [.sig0 3, .cdcube 4, .disc 1, .sub 5]),
  (.disc 2, [.prSub 3, .sorg 4, .niem 3, .fort 1, .sub 5]),
  (.disc 2, [.prSub 3, .sorg 4, .niem 4, .fort 1, .sub 5]),
  (.fort 2, [.sig0 3, .sorg 5, .disc 1, .cdcube 4, .sub 5]),
  (.fort 2, [.sig0 3, .sorg 5, .disc 1, .cdcube 4, .sub 7]),
  (.fort 2, [.sig0 3, .cdcube 5, .disc 1, .sub 4]),
  (.disc 2, [.prSub 3, .sorg 5, .niem 4, .fort 1, .sub 5]),
  (.disc 2, [.prSub 3, .sorg 5, .niem 4, .fort 1, .sub 7]),
  (.adSub 3, [.sorg 4, .disc 1, .fort 2, .sub 5]),
  (.adSub 3, [.sorg 4, .disc 2, .fort 1, .sub 5]),
  (.disc 1, [.sig0 2, .sorg 5, .niem 3, .cdcube 4, .sub 6]),
  (.disc 1, [.sig0 2, .sorg 5, .niem 4, .cdcube 3, .sub 6]),
  (.disc 1, [.sig0 3, .sorg 5, .niem 2, .cdcube 4, .sub 6]),
  (.disc 1, [.prSub 3, .sorg 5, .niem 4, .sig0 2, .sub 6]),
  (.fort 2, [.sig0 3, .sorg 5, .disc 1, .cdcube 4, .sub 6]),
  (.disc 2, [.prSub 3, .sorg 5, .niem 4, .fort 1, .sub 6])
]

/-- All `630` sorted conditional gap-profile witness recipes under `ℵ_ω ≤ 𝔠`. -/
def condRecipes : List (CondAtom × List CondAtom) :=
  condRecipesPart1 ++ condRecipesPart2 ++ condRecipesPart3 ++
    condRecipesPart4 ++ condRecipesPart5 ++ condRecipesPart6

/-- The `630` gap profiles realised under `ℵ_ω ≤ 𝔠` and refuted under `CH`. -/
def condWitnessRanks : List Rank8 := condRecipes.map condRecipeRank

/-- Kernel-checked summary of the `630` conditional witnesses: exact count, strictly sorted keys
(implying `Nodup`), and every profile has `isChRule = false` (a strict gap profile). -/
theorem condWitnessRanks_summary :
    condWitnessRanks.length = 630 ∧
    isStrictlySorted (condWitnessRanks.map Rank8.key) = true ∧
    condWitnessRanks.all (fun r ↦ !r.isChRule) = true := by
  decide +kernel

theorem condWitnessRanks_length : condWitnessRanks.length = 630 := condWitnessRanks_summary.1

theorem condWitnessRanks_nodup : condWitnessRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key condWitnessRanks condWitnessRanks_summary.2.1

/-- Every profile in `condWitnessRanks` is realised under `ℵ_ω ≤ 𝔠`. -/
theorem condWitnessRanks_realised (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ condWitnessRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases List.mem_map.mp hr with ⟨p, _, rfl⟩
  exact ⟨evalCondSpace h p.1 p.2, instTopEvalCond h p.1 p.2, instInfEvalCond h p.1 p.2,
    instT2EvalCond h p.1 p.2, denseRank8_evalCondSpace h p⟩

/-- **630 strict ZFC-independence pairs**: every profile `r ∈ condWitnessRanks` (all `630`
distinct profiles) is simultaneously realised by an infinite Hausdorff space under `ℵ_ω ≤ 𝔠`
and impossible for all infinite Hausdorff spaces under `CH`. -/
theorem strict_independence_630_profiles {r : Rank8} (hr : r ∈ condWitnessRanks) :
    (Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}) →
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

/-- **Conditional cardinality lower bound under `ℵ_ω ≤ 𝔠`**: at least `744` (`114 + 630`)
distinct 40-bit Classic Six binary profiles are realised by infinite Hausdorff spaces. -/
theorem realisedRows_ncard_ge_of_alephOmega_le_continuum
    (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})) :
    744 ≤ realisedRows.ncard := by
  let allRanks : List Rank8 := zfcWitnessRanks ++ condWitnessRanks
  have hall_real : ∀ r ∈ allRanks, ∃ (X : Type) (_ : TopologicalSpace X),
      Infinite X ∧ T2Space X ∧ denseRank8 (classicEightVec X) = r := by
    intro r hr
    rcases List.mem_append.mp hr with hz | hc
    · exact zfcWitnessRanks_realised hz
    · exact condWitnessRanks_realised h hc
  have hdisj : ∀ a ∈ zfcWitnessRanks, ∀ b ∈ condWitnessRanks, a ≠ b := by
    intro a ha b hb hEq
    subst hEq
    have h1 : a.isGchRule = true := List.all_eq_true.mp zfcWitnessRanks_summary.2.2 a ha
    have h2 : !a.isChRule = true := List.all_eq_true.mp condWitnessRanks_summary.2.2 a hb
    have hch1 : a.cont = 1 := by
      simp only [Rank8.isGchRule, Bool.and_eq_true, beq_iff_eq] at h1
      exact h1.1.1.1.1.1
    simp [Rank8.isChRule, hch1] at h2
  have hall_nodup : allRanks.Nodup :=
    List.nodup_append.mpr ⟨zfcWitnessRanks_nodup, condWitnessRanks_nodup, hdisj⟩
  have hnodup_row : (allRanks.map Rank8.row).Nodup := by
    refine List.Nodup.map_on (fun r₁ hr₁ r₂ hr₂ hrow ↦ ?_) hall_nodup
    obtain ⟨X₁, _, _, _, h1⟩ := hall_real r₁ hr₁
    obtain ⟨X₂, _, _, _, h2⟩ := hall_real r₂ hr₂
    exact Rank8.row_injective_of_valid
      (h1 ▸ denseRank8_isDense _) (h1 ▸ denseRank8_isZfcCore X₁)
      (h2 ▸ denseRank8_isDense _) (h2 ▸ denseRank8_isZfcCore X₂) hrow
  have hsub : ((allRanks.map Rank8.row).toFinset : Set (Fin 40 → Bool)) ⊆ realisedRows := by
    intro row hrow
    rw [Finset.mem_coe, List.mem_toFinset] at hrow
    rcases List.mem_map.mp hrow with ⟨r, hr, rfl⟩
    obtain ⟨X, tX, hinf, ht2, hrank⟩ := hall_real r hr
    exact ⟨X, tX, hinf, ht2, by rw [classicSixRow_eq_rank_row, hrank]⟩
  have hfin : realisedRows.Finite :=
    (Finset.finite_toSet _).subset
      (realisedRows_subset_list zfcCandidates fun X ↦ denseRank8_mem_zfcCandidates X)
  calc
    744 = (allRanks.map Rank8.row).length := by
      rw [List.length_map, List.length_append, zfcWitnessRanks_length, condWitnessRanks_length]
    _ = (allRanks.map Rank8.row).toFinset.card :=
      (List.toFinset_card_of_nodup hnodup_row).symm
    _ = ((allRanks.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      (Set.ncard_coe_finset _).symm
    _ ≤ realisedRows.ncard := Set.ncard_le_ncard hsub hfin

/-! ### Axiom checks -/

assert_standard_axioms realisedRows_ncard_le_zfc
assert_standard_axioms realisedRows_ncard_le_ch
assert_standard_axioms realisedRows_ncard_le_gch
assert_standard_axioms realisedRows_ncard_ge_zfc
assert_standard_axioms realisedRows_ncard_ge_of_alephOmega_le_continuum
assert_standard_axioms strict_independence_630_profiles

end TopologyByExample.Cardinals
