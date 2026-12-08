/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSix
public import TopologyByExample.Cardinals.SpacesFrontier
public import TopologyByExample.Crosswalk.AssertDecl

/-!
# Kernel-checked ZFC and conditional witnesses for the Classic Six classification

This module builds tropical (max-additive) disjoint-sum witness evaluators over our parameterized
infinite Hausdorff families (`SpacesCore`, `SpacesAdvanced`, and `SpacesFrontier`), verifying:

* **174 distinct ZFC witnesses** (`realisedRows_ncard_ge_zfc`), comprising `158` Beth-chain
  recipes and `16` singular-cofinality (`ℶ_ω < ℶ_ω ^ ℵ₀`) Baire-family recipes, all lying inside
  the `306`-element GCH core (`zfcWitnessRanks_summary`).
* **677 distinct conditional gap-profile witnesses** under `ℵ_ω ≤ 𝔠`
  (`condWitnessRanks_realised`), comprising `672` Beth-chain gap recipes and `5` singular-`ω` gap
  recipes, boosting total realised profiles to at least `851`
  (`realisedRows_ncard_ge_of_alephOmega_le_continuum`).
* **677 machine-checked strict ZFC-independence pairs** (`strict_independence_677_profiles`):
  every one of the `677` gap profiles is realised by an explicit infinite Hausdorff space under
  `ℵ_ω ≤ 𝔠` (which holds in the Cohen model `L[Add(ω, ℵ_ω)]`) and refuted for all infinite
  Hausdorff spaces under `CH` (`𝔠 = ℵ₁`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal

namespace TopologyByExample.Cardinals

/-! ### Strict cardinal chains: Beth, singular `ℶ_ω`, and `ℵ_ω ≤ 𝔠` chains -/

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
    exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast Nat.zero_lt_one)
  | 1 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast (by omega : (1 : Nat) < 2))
  | 2 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast (by omega : (2 : Nat) < 3))
  | 3 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast (by omega : (3 : Nat) < 4))
  | 4 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast (by omega : (4 : Nat) < 5))
  | 5 => exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast (by omega : (5 : Nat) < 6))
  | 6 =>
    change Cardinal.aleph.{0} 6 < bethChain 1
    rw [bethChain_one]
    exact lt_of_lt_of_le
      (Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast Ordinal.natCast_lt_omega0 6)) h
  | n + 7 =>
    exact Cardinal.cantor (bethChain (n + 1))

theorem aleph0_le_condChain (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    (k : Nat) : (ℵ₀ : Cardinal.{0}) ≤ condChain k :=
  (condChain_strictMono h).monotone (Nat.zero_le k)

theorem condChain_le_continuum (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    {k : Nat} (hk : k ≤ 7) : condChain k ≤ (𝔠 : Cardinal.{0}) := by
  simpa [condChain_seven] using (condChain_strictMono h).monotone hk

/-- The 5-level conditional singular-`ω` chain under `ℵ_ω ≤ 𝔠`:
`0 ↦ ℵ₀`, `1 ↦ ℵ₁`, `2 ↦ 𝔠`, `3 ↦ ℶ_ω`, `4 ↦ ℶ_ω ^ ℵ₀`. -/
noncomputable def condSingChain : Nat → Cardinal.{0}
  | 0 => (ℵ₀ : Cardinal.{0})
  | 1 => Cardinal.aleph.{0} 1
  | 2 => (𝔠 : Cardinal.{0})
  | 3 => bethOmega
  | 4 => bethOmega ^ (ℵ₀ : Cardinal.{0})
  | n + 5 => (2 : Cardinal.{0}) ^ condSingChain (n + 4)

theorem condSingChain_strictMono (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})) :
    StrictMono condSingChain := by
  refine strictMono_nat_of_lt_succ fun k ↦ ?_
  match k with
  | 0 =>
    change (ℵ₀ : Cardinal.{0}) < Cardinal.aleph.{0} 1
    rw [← Cardinal.aleph_zero]
    exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast Nat.zero_lt_one)
  | 1 =>
    exact lt_of_lt_of_le
      (Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast Ordinal.natCast_lt_omega0 1)) h
  | 2 =>
    have h1 : bethSeq 1 = (𝔠 : Cardinal.{0}) := Cardinal.two_power_aleph0
    change (𝔠 : Cardinal.{0}) < bethOmega
    rw [← h1]
    exact bethSeq_lt_bethOmega 1
  | 3 => exact bethOmega_lt_pow_aleph0
  | n + 4 => exact Cardinal.cantor (condSingChain (n + 4))

/-! ### Computable dense rank of a `Nat`-valued 8-tuple -/

/-- Computable dense rank of a single coordinate inside a `Nat`-valued 8-tuple. -/
def denseRankNatCoord (f : Fin 8 → Nat) (i : Fin 8) : Nat :=
  let vals : List Nat := [f 0, f 1, f 2, f 3, f 4, f 5, f 6, f 7]
  (vals.dedup.filter (· < f i)).length

/-- Computable `Rank8` of a `Nat`-valued 8-tuple. -/
def denseRankNat8 (f : Fin 8 → Nat) : Rank8 :=
  ⟨denseRankNatCoord f 0, denseRankNatCoord f 1, denseRankNatCoord f 2, denseRankNatCoord f 3,
   denseRankNatCoord f 4, denseRankNatCoord f 5, denseRankNatCoord f 6, denseRankNatCoord f 7⟩

/-- Composing a `Nat`-valued 8-tuple with any strictly monotone chain `g : Nat → Cardinal`
computes `denseRank8` purely from `Nat` comparisons. -/
theorem denseRank8_comp_strictMono {g : Nat → Cardinal.{0}} (hg : StrictMono g)
    (f : Fin 8 → Nat) :
    denseRank8 (fun i ↦ g (f i)) = denseRankNat8 f := by
  have hcoord : ∀ i : Fin 8, denseRankCoord (fun j ↦ g (f j)) i = denseRankNatCoord f i := by
    intro i
    unfold denseRankCoord denseRankNatCoord
    let vals : List Nat := [f 0, f 1, f 2, f 3, f 4, f 5, f 6, f 7]
    let filt : List Nat := vals.dedup.filter (· < f i)
    have hnodup : filt.Nodup := (List.nodup_dedup vals).filter _
    have hset : {x ∈ range (fun j : Fin 8 ↦ g (f j)) | x < g (f i)} =
        ((filt.map g).toFinset : Set Cardinal.{0}) := by
      ext x
      simp only [mem_ofPred_eq, mem_range, Finset.mem_coe, List.mem_toFinset, List.mem_map,
        filt, List.mem_filter, List.mem_dedup, decide_eq_true_eq]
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
  simp only [denseRank8, denseRankNat8, hcoord]

/-! ### Linear-time `Nodup` certification via strictly sorted `Rank8.key` -/

/-- Base-8 integer encoding of a `Rank8` (injective on valid ranks whose entries lie in `0..7`). -/
def Rank8.key (r : Rank8) : Nat :=
  (((((((r.a0 * 8 + r.cont) * 8 + r.c) * 8 + r.d) * 8 + r.w) * 8 + r.L) * 8 + r.chi) * 8 + r.card)

/-- Linear-time strict-ascending check on a list of natural numbers. -/
def isStrictlySorted : List Nat → Bool
  | [] => true
  | [_] => true
  | a :: b :: l => decide (a < b) && isStrictlySorted (b :: l)

theorem lt_of_mem_of_isStrictlySorted : ∀ {a : Nat} {l : List Nat},
    isStrictlySorted (a :: l) = true → ∀ x ∈ l, a < x
  | _, [], _, _, hx => by cases hx
  | a, b :: t, h, x, hx => by
    simp only [isStrictlySorted, Bool.and_eq_true, decide_eq_true_eq] at h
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

/-! ### Part 1: ZFC Beth-chain and singular-`ω` witness evaluators (174 GCH-core profiles) -/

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

/-- Predicted dense `Rank8` of a unified ZFC recipe (`ZfcAtom` or `SingAtom`). -/
def zfcAnyRank : (ZfcAtom × List ZfcAtom ⊕ SingAtom × List SingAtom) → Rank8
  | .inl p => zfcRecipeRank p
  | .inr p => singRecipeRank p

/-- Part 1 of the `174` sorted ZFC GCH-core witness recipes. -/
def zfcRecipesPart1 : List (ZfcAtom × List ZfcAtom ⊕ SingAtom × List SingAtom) := [
  .inl (.disc 0, []),
  .inl (.cant0, []),
  .inl (.cant0, [.sorg1]),
  .inl (.cdcube1, []),
  .inl (.cant0, [.cdcube1]),
  .inl (.cant0, [.cant1]),
  .inl (.cant0, [.sorg1, .niem1]),
  .inl (.cant0, [.cdcube1, .niem1]),
  .inl (.cant0, [.cant1, .niem1]),
  .inl (.cant0, [.starFanNext 0, .cant1]),
  .inl (.cant0, [.sepFilter, .niem1]),
  .inl (.cant0, [.sepFilter, .niem1, .cant1]),
  .inl (.cant0, [.katFilter 0, .cant1]),
  .inl (.cant0, [.sepFilter, .katFilter 0, .cant1]),
  .inl (.cant0, [.sig0 1, .cdcube1]),
  .inl (.cant0, [.sig0 1, .cant1]),
  .inl (.cant0, [.prSub1, .sorg1, .niem1]),
  .inl (.cant0, [.prSub1, .cdcube1, .niem1]),
  .inl (.cant0, [.prSub1, .cant1, .niem1]),
  .inl (.cant0, [.sig0 1, .starFanHalf 1, .cant1]),
  .inl (.cant0, [.sig0 1, .sig0CantNext 1]),
  .inl (.cant0, [.prSub1, .sepFilter, .niem1]),
  .inl (.cant0, [.prSub1, .sepFilter, .niem1, .cant1]),
  .inl (.cant0, [.prSub1, .sepFilter, .niem1, .sig0CantNext 1]),
  .inl (.cant0, [.prSub1, .katFilter 0, .cant1]),
  .inl (.cant0, [.prSub1, .sepFilter, .katFilter 0, .cant1]),
  .inl (.cant0, [.prSub1, .sepFilter, .katFilter 0, .sig0CantNext 1]),
  .inl (.cant0, [.prSub1, .sepFilterSig 1, .katFilter 0, .cant1]),
  .inl (.cant0, [.prSub1, .starFanNext 1, .katFilter 0, .sig0CantNext 1]),
  .inl (.cant0, [.prSub1, .katDenseSig 1, .sepFilter, .sig0CantNext 1]),
  .inl (.cant0, [.sig0 2, .cant1]),
  .inl (.cant0, [.sig0 2, .sig0CantNext 1]),
  .inl (.cant0, [.sig0 2, .sepFilter, .niem1, .cant1]),
  .inl (.cant0, [.sig0 2, .sepFilter, .niem1, .sig0CantNext 1]),
  .inl (.cant0, [.sig0 2, .sepFilter, .katFilter 0, .cant1]),
  .inl (.cant0, [.sig0 2, .sepFilter, .katFilter 0, .sig0CantNext 1]),
  .inl (.cant0, [.sig0 2, .starFanHalf 2, .sig0CantNext 1]),
  .inl (.cant0, [.sig0 2, .sig0CantNext 2]),
  .inl (.cant0, [.sig0 2, .starFanHalf 2, .niem1, .sig0CantNext 1]),
  .inl (.cant0, [.sig0 2, .sig0CantNext 2, .niem1]),
  .inl (.cant0, [.sig0 2, .sepFilterSig 1, .katFilter 0, .cant1]),
  .inl (.cant0, [.sig0 2, .starFanHalf 2, .katFilter 0, .sig0CantNext 1]),
  .inl (.cant0, [.sig0 2, .sig0CantNext 2, .katFilter 0]),
  .inl (.cant0, [.sig0 2, .katDenseSig 1, .sepFilter, .sig0CantNext 1]),
  .inl (.cant0, [.sig0 2, .starFanHalf 2, .katDenseSig 1, .sig0CantNext 1]),
  .inl (.cant0, [.sig0 2, .sig0CantNext 2, .katDenseSig 1]),
  .inl (.cant0, [.sig0 2, .sepFilterSig 2, .katDenseSig 1, .sig0CantNext 1]),
  .inl (.cant0, [.sig0 2, .starFanNext 2, .katDenseSig 1, .sig0CantNext 2]),
  .inl (.cant0, [.sig0 2, .katDenseSig 2, .sig0CantNext 2]),
  .inl (.cant0, [.sig0 3, .katFilter 0, .sig0CantNext 1]),
  .inl (.cant0, [.sig0 3, .sig0CantNext 2, .katFilter 0]),
  .inl (.cant0, [.sig0 3, .starFanHalf 3, .katFilter 0, .sig0CantNext 2]),
  .inl (.cant0, [.sig0 3, .sig0CantNext 3, .katFilter 0]),
  .inl (.adSub1, [.sorg1, .cant0]),
  .inl (.adSub1, [.cdcube1, .cant0]),
  .inl (.adSub1, [.cant1, .cant0]),
  .inl (.adSub1, [.sorg1, .niem1, .cant0]),
  .inl (.adSub1, [.cdcube1, .niem1, .cant0]),
  .inl (.adSub1, [.cant1, .niem1]),
  .inl (.adSub1, [.starFanHalf 1, .cant0, .cant1]),
  .inl (.adSub1, [.fortCantNext 1, .cant0]),
  .inl (.adSub1, [.sepFilter, .niem1, .cant0]),
  .inl (.adSub1, [.sepFilter, .niem1, .cant1]),
  .inl (.adSub1, [.sepFilter, .niem1, .fortCantNext 1]),
  .inl (.adSub1, [.katFilter 0, .cant1]),
  .inl (.adSub1, [.sepFilter, .katFilter 0, .cant1]),
  .inl (.adSub1, [.sepFilter, .katFilter 0, .fortCantNext 1]),
  .inl (.adSub1, [.sepFilterSig 1, .katFilter 0, .cant1]),
  .inl (.adSub1, [.starFanNext 1, .katFilter 0, .fortCantNext 1]),
  .inl (.adSub1, [.katFilter 1, .sepFilter, .fortCantNext 1]),
  .inl (.adSub1, [.sig0 2, .cant0, .cant1]),
  .inl (.adSub1, [.sig0 2, .fortCantNext 1, .cant0]),
  .inl (.adSub1, [.sig0 2, .sepFilter, .niem1, .cant1]),
  .inl (.adSub1, [.sig0 2, .sepFilter, .niem1, .fortCantNext 1]),
  .inl (.adSub1, [.prCantFort 1, .katFilter 0, .cant1]),
  .inl (.adSub1, [.prCantFort 1, .sepFilter, .katFilter 0, .cant1]),
  .inl (.adSub1, [.prCantFort 1, .sepFilter, .katFilter 0, .fortCantNext 1]),
  .inl (.adSub1, [.sig0 2, .starFanHalf 2, .cant0, .fortCantNext 1]),
  .inl (.adSub1, [.sig0 2, .sig0CantNext 2, .cant0]),
  .inl (.adSub1, [.sig0 2, .starFanHalf 2, .niem1, .fortCantNext 1]),
  .inl (.adSub1, [.sig0 2, .sig0CantNext 2, .niem1]),
  .inl (.adSub1, [.prCantFort 1, .sepFilterSig 1, .katFilter 0, .cant1]),
  .inl (.adSub1, [.prCantFort 1, .starFanHalf 2, .katFilter 0, .fortCantNext 1]),
  .inl (.adSub1, [.prCantFort 1, .sig0CantNext 2, .katFilter 0]),
  .inl (.adSub1, [.prCantFort 1, .katFilter 1, .sepFilter, .fortCantNext 1]),
  .inl (.adSub1, [.prCantFort 1, .katFilter 1, .starFanHalf 2, .fortCantNext 1]),
  .inl (.adSub1, [.prCantFort 1, .katFilter 1, .sig0CantNext 2])
]

/-- Part 2 of the `174` sorted ZFC GCH-core witness recipes. -/
def zfcRecipesPart2 : List (ZfcAtom × List ZfcAtom ⊕ SingAtom × List SingAtom) := [
  .inl (.adSub1, [.prCantFort 1, .sepFilterSig 2, .katFilter 1, .fortCantNext 1]),
  .inl (.adSub1, [.prCantFort 1, .starFanNext 2, .katFilter 1, .sig0CantNext 2]),
  .inl (.adSub1, [.prCantFort 1, .katDenseSig 2, .sig0CantNext 2]),
  .inl (.adSub1, [.sig0 3, .katFilter 0, .fortCantNext 1]),
  .inl (.adSub1, [.sig0 3, .sig0CantNext 2, .katFilter 0]),
  .inl (.adSub1, [.sig0 3, .starFanHalf 3, .katFilter 0, .sig0CantNext 2]),
  .inl (.adSub1, [.sig0 3, .sig0CantNext 3, .katFilter 0]),
  .inl (.adCant 1, [.cant0, .cant1]),
  .inl (.adCant 1, [.cant0, .fort 2, .cant1]),
  .inl (.adCant 1, [.cant0, .fortCantNext 1]),
  .inl (.adCant 1, [.niem1, .cant1]),
  .inl (.adCant 1, [.sepFilter, .niem1, .cant1]),
  .inl (.adCant 1, [.sepFilter, .niem1, .fortCantNext 1]),
  .inl (.disc 2, [.cant0]),
  .inr (.baire, []),
  .inl (.adCant 1, [.katFilter 0, .cant1]),
  .inr (.baire, [.fort 1]),
  .inl (.adCant 1, [.sepFilter, .katFilter 0, .cant1]),
  .inl (.adCant 1, [.sepFilter, .katFilter 0, .fortCantNext 1]),
  .inl (.adCant 1, [.starFanHalf 2, .cant0, .fortCantNext 1]),
  .inl (.adCant 1, [.fortCantNext 2, .cant0]),
  .inl (.adCant 1, [.starFanHalf 2, .niem1, .fortCantNext 1]),
  .inl (.adCant 1, [.fortCantNext 2, .niem1]),
  .inr (.sorgBaire, []),
  .inr (.sorgBaire, [.fort 1]),
  .inr (.sorgBaire, [.fort 3]),
  .inl (.adCant 1, [.filter 2, .katFilter 0, .cant1]),
  .inl (.adCant 1, [.filter 2, .katFilter 0, .fortCantNext 1]),
  .inl (.adCant 1, [.filter 2, .katFilter 0, .fortCantNext 2]),
  .inr (.treeBaire, []),
  .inr (.treeBaire, [.fort 1]),
  .inl (.adCant 1, [.katFilter 1, .sepFilter, .fortCantNext 1]),
  .inl (.adCant 1, [.katFilter 1, .filter 2, .fortCantNext 1]),
  .inl (.adCant 1, [.katFilter 1, .filter 2, .fortCantNext 2]),
  .inl (.adCant 1, [.sepFilterSig 2, .katFilter 1, .fortCantNext 1]),
  .inl (.adCant 1, [.starFanNext 2, .katFilter 1, .fortCantNext 2]),
  .inl (.adCant 1, [.katFilter 2, .filter 2, .fortCantNext 2]),
  .inl (.adCant 1, [.sig0 3, .cant0, .fortCantNext 1]),
  .inl (.adCant 1, [.sig0 3, .fortCantNext 2, .cant0]),
  .inl (.adCant 1, [.sig0 3, .niem1, .fortCantNext 1]),
  .inl (.adCant 1, [.sig0 3, .fortCantNext 2, .niem1]),
  .inl (.adCant 1, [.sig0 3, .filter 2, .katFilter 0, .fortCantNext 1]),
  .inl (.adCant 1, [.sig0 3, .filter 2, .katFilter 0, .fortCantNext 2]),
  .inr (.prBaire, []),
  .inr (.prBaire, [.fort 1]),
  .inl (.adCant 1, [.prCantFort 2, .katFilter 1, .sepFilter, .fortCantNext 1]),
  .inl (.adCant 1, [.prCantFort 2, .katFilter 1, .filter 2, .fortCantNext 1]),
  .inl (.adCant 1, [.prCantFort 2, .katFilter 1, .filter 2, .fortCantNext 2]),
  .inl (.adCant 1, [.sig0 3, .starFanHalf 3, .cant0, .fortCantNext 2]),
  .inl (.adCant 1, [.sig0 3, .sig0CantNext 3, .cant0]),
  .inl (.adCant 1, [.sig0 3, .starFanHalf 3, .niem1, .fortCantNext 2]),
  .inl (.adCant 1, [.sig0 3, .sig0CantNext 3, .niem1]),
  .inl (.adCant 1, [.sig0 3, .starFanHalf 3, .katFilter 0, .fortCantNext 2]),
  .inl (.adCant 1, [.sig0 3, .sig0CantNext 3, .katFilter 0]),
  .inl (.adCant 1, [.prCantFort 2, .sepFilterSig 2, .katFilter 1, .fortCantNext 1]),
  .inl (.adCant 1, [.prCantFort 2, .starFanHalf 3, .katFilter 1, .fortCantNext 2]),
  .inl (.adCant 1, [.prCantFort 2, .sig0CantNext 3, .katFilter 1]),
  .inl (.adCant 1, [.prCantFort 2, .katFilter 2, .filter 2, .fortCantNext 2]),
  .inl (.adCant 1, [.prCantFort 2, .katFilter 2, .starFanHalf 3, .fortCantNext 2]),
  .inl (.adCant 1, [.prCantFort 2, .katFilter 2, .sig0CantNext 3]),
  .inl (.adCant 1, [.prCantFort 2, .sepFilterSig 3, .katFilter 2, .fortCantNext 2]),
  .inl (.adCant 1, [.prCantFort 2, .starFanNext 3, .katFilter 2, .sig0CantNext 3]),
  .inl (.adCant 1, [.prCantFort 2, .katDenseSig 3, .sig0CantNext 3]),
  .inl (.adCant 1, [.sig0 4, .katFilter 1, .fortCantNext 2]),
  .inl (.adCant 1, [.sig0 4, .sig0CantNext 3, .katFilter 1]),
  .inl (.adCant 1, [.sig0 4, .starFanHalf 4, .katFilter 1, .sig0CantNext 3]),
  .inl (.adCant 1, [.sig0 4, .sig0CantNext 4, .katFilter 1]),
  .inl (.adCant 2, [.cant0, .fortCantNext 1]),
  .inl (.adCant 2, [.niem1, .sepFilter, .fortCantNext 1]),
  .inr (.adBaire, []),
  .inr (.adBaire, [.fort 1]),
  .inl (.adCant 2, [.katFilter 0, .sepFilter, .fortCantNext 1]),
  .inl (.adCant 2, [.filter 2, .katFilter 0, .fortCantNext 1]),
  .inl (.adCant 2, [.filter 2, .katFilter 0, .fortCantNext 2]),
  .inl (.adCant 2, [.katFilter 1, .sepFilter, .fortCantNext 1]),
  .inr (.baire, [.fort 2]),
  .inl (.adCant 2, [.starFanHalf 3, .katFilter 0, .fortCantNext 2]),
  .inl (.adCant 2, [.fortCantNext 3, .katFilter 0]),
  .inr (.sorgBaire, [.fort 2]),
  .inr (.treeBaire, [.fort 2]),
  .inl (.adCant 2, [.sig0 4, .katFilter 0, .fortCantNext 2]),
  .inl (.adCant 2, [.sig0 4, .fortCantNext 3, .katFilter 0]),
  .inr (.prBaire, [.fort 2]),
  .inl (.adCant 2, [.sig0 4, .starFanHalf 4, .katFilter 0, .fortCantNext 3]),
  .inl (.adCant 2, [.sig0 4, .sig0CantNext 4, .katFilter 0]),
  .inl (.adCant 3, [.katFilter 0, .filter 2, .fortCantNext 2]),
  .inr (.adBaire, [.fort 2])
]

/-- All `174` sorted ZFC witness recipes (`158` Beth-chain + `16` singular-`ω`). -/
def zfcRecipes : List (ZfcAtom × List ZfcAtom ⊕ SingAtom × List SingAtom) :=
  zfcRecipesPart1 ++ zfcRecipesPart2

/-- The `174` GCH-core profiles realised in ZFC. -/
def zfcWitnessRanks : List Rank8 := zfcRecipes.map zfcAnyRank

/-- Kernel-checked summary of the `174` ZFC witnesses: exact count, strictly sorted keys
(implying `Nodup` in linear time), and GCH-core membership. -/
theorem zfcWitnessRanks_summary :
    zfcWitnessRanks.length = 174 ∧
    isStrictlySorted (zfcWitnessRanks.map Rank8.key) = true ∧
    zfcWitnessRanks.all Rank8.isGchRule = true := by
  decide +kernel

theorem zfcWitnessRanks_length : zfcWitnessRanks.length = 174 := zfcWitnessRanks_summary.1

theorem zfcWitnessRanks_nodup : zfcWitnessRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key zfcWitnessRanks zfcWitnessRanks_summary.2.1

/-- Every profile in `zfcWitnessRanks` is realised by an infinite Hausdorff space in ZFC. -/
theorem zfcWitnessRanks_realised {r : Rank8} (hr : r ∈ zfcWitnessRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases List.mem_map.mp hr with ⟨item, _, rfl⟩
  rcases item with p | p
  · exact ⟨evalZfcSpace p.1 p.2, instTopEvalZfc p.1 p.2, instInfEvalZfc p.1 p.2,
      instT2EvalZfc p.1 p.2, denseRank8_evalZfcSpace p⟩
  · exact ⟨evalSingSpace p.1 p.2, instTopEvalSing p.1 p.2, instInfEvalSing p.1 p.2,
      instT2EvalSing p.1 p.2, denseRank8_evalSingSpace p⟩

/-- **ZFC cardinality lower bound**: at least `174` distinct 40-bit Classic Six binary profiles
are realised by infinite Hausdorff spaces in ZFC (all inside the `306`-element GCH core). -/
theorem realisedRows_ncard_ge_zfc : 174 ≤ realisedRows.ncard := by
  have hnodup_row : (zfcWitnessRanks.map Rank8.row).Nodup := by
    refine List.Nodup.map_on (fun r₁ hr₁ r₂ hr₂ hrow ↦ ?_) zfcWitnessRanks_nodup
    obtain ⟨X₁, _, _, _, h1⟩ := zfcWitnessRanks_realised hr₁
    obtain ⟨X₂, _, _, _, h2⟩ := zfcWitnessRanks_realised hr₂
    exact Rank8.row_injective_of_valid
      (h1 ▸ denseRank8_isDense _) (h1 ▸ denseRank8_isZfcCore X₁)
      (h2 ▸ denseRank8_isDense _) (h2 ▸ denseRank8_isZfcCore X₂) hrow
  have hsub : ((zfcWitnessRanks.map Rank8.row).toFinset : Set (Fin 40 → Bool)) ⊆ realisedRows := by
    intro row hrow
    rw [Finset.mem_coe, List.mem_toFinset] at hrow
    rcases List.mem_map.mp hrow with ⟨r, hr, rfl⟩
    obtain ⟨X, tX, hinf, ht2, hrank⟩ := zfcWitnessRanks_realised hr
    exact ⟨X, tX, hinf, ht2, by rw [classicSixRow_eq_rank_row, hrank]⟩
  have hfin : realisedRows.Finite :=
    (Finset.finite_toSet _).subset
      (realisedRows_subset_list zfcCandidates fun X ↦ denseRank8_mem_zfcCandidates X)
  calc
    174 = (zfcWitnessRanks.map Rank8.row).length := by
      rw [List.length_map, zfcWitnessRanks_length]
    _ = (zfcWitnessRanks.map Rank8.row).toFinset.card :=
      (List.toFinset_card_of_nodup hnodup_row).symm
    _ = ((zfcWitnessRanks.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      (Set.ncard_coe_finset _).symm
    _ ≤ realisedRows.ncard := Set.ncard_le_ncard hsub hfin

/-! ### Part 2: Conditional (`ℵ_ω ≤ 𝔠`) witness evaluators (677 gap profiles) -/

/-- Atomic infinite Hausdorff spaces instantiated on the 12-level chain `condChain`
available under `ℵ_ω ≤ 𝔠`. -/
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

/-- Concrete carrier `Type` of each conditional atomic space under `ℵ_ω ≤ 𝔠`. -/
noncomputable def space (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})) :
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

theorem instT2 (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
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
    ext j
    change classicSixVec (a.space h ⊕ evalCondSpace h b t) j = _
    rw [classicSixVec_sum, congrFun (CondAtom.sound h a) j, congrFun (ih b) j]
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

theorem evalCondSingSpace_sound (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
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
    (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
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

/-- The `677` gap profiles realised under `ℵ_ω ≤ 𝔠` and refuted under `CH`. -/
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

/-- Every profile in `condWitnessRanks` is realised under `ℵ_ω ≤ 𝔠`. -/
theorem condWitnessRanks_realised (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ condWitnessRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases List.mem_map.mp hr with ⟨item, _, rfl⟩
  rcases item with p | p
  · exact ⟨evalCondSpace h p.1 p.2, instTopEvalCond h p.1 p.2, instInfEvalCond h p.1 p.2,
      instT2EvalCond h p.1 p.2, denseRank8_evalCondSpace h p⟩
  · exact ⟨evalCondSingSpace p.1 p.2, instTopEvalCondSing p.1 p.2, instInfEvalCondSing p.1 p.2,
      instT2EvalCondSing p.1 p.2, denseRank8_evalCondSingSpace h p⟩

/-- **677 strict ZFC-independence pairs**: every profile `r ∈ condWitnessRanks` (all `677`
distinct profiles) is simultaneously realised by an infinite Hausdorff space under `ℵ_ω ≤ 𝔠`
and impossible for all infinite Hausdorff spaces under `CH`. -/
theorem strict_independence_677_profiles {r : Rank8} (hr : r ∈ condWitnessRanks) :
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

/-- **Conditional cardinality lower bound under `ℵ_ω ≤ 𝔠`**: at least `851` (`174 + 677`)
distinct 40-bit Classic Six binary profiles are realised by infinite Hausdorff spaces. -/
theorem realisedRows_ncard_ge_of_alephOmega_le_continuum
    (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})) :
    851 ≤ realisedRows.ncard := by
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
    851 = (allRanks.map Rank8.row).length := by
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
assert_standard_axioms strict_independence_677_profiles

end TopologyByExample.Cardinals
