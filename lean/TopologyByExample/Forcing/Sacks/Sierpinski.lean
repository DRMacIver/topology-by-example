/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import TopologyByExample.Forcing.Sacks.Luzin

/-!
# Sierpiński Set Preservation in Iterated Sacks Forcing

This module proves that the length-`ω₂` countable-support iteration of Sacks forcing
(`sacksIterPoset M`) preserves ground-model Sierpiński sets, establishing `ExistsSierpinskiSetIn`
in the generic extension over any ground model of `CH`.

## Proof strategy (arithmetic-free slalom covering)

Using the Laver/Sacks localization property (`sacksIter_slalom`) with a single ground-model
pairing injection `ι : ω × ω ↪ ω`, we encode finite sets of binary sequences at a fixed level `D`
as pairs `(D, S) ∈ finLevelPairs M` (`S ⊆ rndLevel D`). Instead of performing arithmetic inside
ZF formulas, we define the ground-model scaling set
`Scale(k, j) := (4 × (k + 1)) × (2^j × sacksIndexSet(ι(k, j)))`
of exact finite cardinality `4 · (k + 1) · 2^j · 2^(ι(k,j)³)`, and declare a pair `(D, S)`
*small* (`SmallPair`) when `Scale(k, j) × S` injects into `rndLevel D`.

Given any `G_δ` null code `c ∈ M[G]`, for each `k` we pick `T_k := c(μ(k))` (where
`μ(k) ≥ |Scale(k, 0)|`) and slice its missing nodes across monotone levels `0 = M_0 ≤ M_1 ≤ ⋯`
into finite level-sets `S_{k,j} ⊆ 2^{M_{k,j+1}}` satisfying `SmallPair(k, j, (M_{k,j+1}, S_{k,j}))`.
A single call to `sacksIter_slalom` captures the map `ι(k, j) ↦ (M_{k,j+1}, S_{k,j})` in a
ground-model slalom `Sl` of size `≤ 2^(ι(k,j)³)`. Filtering `Sl` by `SmallPair` inside `M` yields
for each `k` a ground-model open set `U_k` of Haar measure `< 1/(2(k+1))` covering every missing
node of `T_k`, whose pruned complement `R_k ∈ M` forms a ground-model `G_δ` null code `d` with
`InNullCode x c → InNullCode x d`.

## Main results

- `sacksIter_nullCode_covered_by_ground`: every `G_δ` null code in `M[G]` is covered by a
  ground-model `G_δ` null code in `M`.
- `sacksIter_preserves_sierpinskiSet`: every ground-model Sierpiński set remains Sierpiński.
- `sacksIter_existsSierpinskiSetIn`: `ExistsSierpinskiSetIn` holds in the iterated Sacks model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open TransitiveModel

universe u

/-! ## Section 1: Finite Level Pairs, Scaling Sets, and `SmallPair` -/

section SmallPairHelpers

private theorem zfNat_subset_of_le' {a b : ℕ} (h : a ≤ b) : zfNat.{u} a ⊆ zfNat.{u} b := by
  intro x hx
  obtain ⟨k, hk, rfl⟩ := mem_zfNat_nat_iff.mp hx
  exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le hk h)

/-- The ground-model set of pairs `(D, S)` with `D ∈ ω` and `S ⊆ rndLevel D`. -/
noncomputable def finLevelPairs (N : Set ZFSet.{u}) [TransitiveModel N] : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ D ∈ ZFSet.omega.{u}, ∃ S ∈ powersetIn N rndBinSeqs.{u},
    p = ZFSet.pair D S ∧ S ⊆ rndLevel D)
    (ZFSet.prod ZFSet.omega.{u} (powersetIn N rndBinSeqs.{u}))

/-- `d ∈ ω ∧ L = rndLevel d` is definable in `(d, L)` inside any `[TransitiveModel N]`. -/
theorem definable2_rndLevel {N : Set ZFSet.{u}} [TransitiveModel N] :
    Definable2 N (fun d L => d ∈ ZFSet.omega.{u} ∧ L = rndLevel d) := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ N := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ∈ ρ 2 ∧
      (∀ s ∈ ρ 1, s ∈ ρ 3 ∧ ZFSet.IsFunc (ρ 0) (ρ 4) s) ∧
      (∀ s ∈ ρ 3, ZFSet.IsFunc (ρ 0) (ρ 4) s → s ∈ ρ 1)) :=
    (PureDelta0.mem 0 2).and <|
    (PureDelta0.ball 1 ((PureDelta0.mem 0 4).and (pureDelta0_isFunc 1 5 0))).and
      (PureDelta0.ball 3 ((pureDelta0_isFunc 1 5 0).imp (PureDelta0.mem 0 2)))
  refine ((((hForm.toDefinablePred (M := N)).reindex
    (fun | 0 => 3 | 1 => 4 | 2 => 0 | 3 => 1 | _ => 2)).spec hW).spec hB).spec h2 |>.of_iff
    fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine and_congr_right fun hdW => ?_
  constructor
  · rintro ⟨h1, h2'⟩
    refine ZFSet.ext fun s => ?_
    rw [mem_rndLevel hdW]
    exact ⟨fun hs => (h1 s hs).2, fun hsF => h2' s (mem_finSeqs.mpr ⟨_, hdW, hsF⟩) hsF⟩
  · intro hEq
    rw [hEq]
    exact ⟨fun s hs => ⟨ZFSet.sep_subset hs, (mem_rndLevel hdW).mp hs⟩,
      fun s _ hsF => (mem_rndLevel hdW).mpr hsF⟩

/-- `finLevelPairs N ∈ N` for every `[TransitiveModel N]`. -/
theorem finLevelPairs_mem {N : Set ZFSet.{u}} [TransitiveModel N] :
    finLevelPairs N ∈ N := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hPB : powersetIn N rndBinSeqs.{u} ∈ N := powersetIn_mem hB
  have h2 : zfNat.{u} 2 ∈ N := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ D ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair D S ∧
        ∀ s ∈ S, ZFSet.IsFunc D (ρ 3) s) :=
    PureDelta0.bex 1 <| PureDelta0.bex 3 <|
      (PureDelta0.isPair 1 0 2).and <|
      PureDelta0.ball 0 (pureDelta0_isFunc 2 6 0)
  refine sep_mem_of_definable ((hForm.toDefinable1 (M := N)
    [ZFSet.omega.{u}, powersetIn N rndBinSeqs.{u}, zfNat.{u} 2] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hW
      · exact hPB
      · exact h2).of_iff fun ρ _ => ?_) (prod_mem hW hPB)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun D => and_congr_right fun hDW =>
    exists_congr fun S => and_congr_right fun _ => and_congr_right fun _ => ?_
  exact ⟨fun h s hs => (mem_rndLevel hDW).mpr (h s hs),
    fun h s hs => (mem_rndLevel hDW).mp (h hs)⟩

/-- Any finite `Finset (Fin D → Bool)` gives a pair `(zfNat D, S) ∈ finLevelPairs N`. -/
theorem finset_to_finLevelPairs {N : Set ZFSet.{u}} [TransitiveModel N] (D : ℕ)
    (B : Finset (Fin D → Bool)) :
    let S := ZFSet.sUnion (ZFSet.range (fun f : B => ({binSeqOfFin.{u} D f.val} : ZFSet.{u})))
    S ∈ N ∧ ZFSet.pair (zfNat.{u} D) S ∈ finLevelPairs N ∧
      (∀ t, t ∈ S ↔ ∃ f ∈ B, t = binSeqOfFin.{u} D f) := by
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  let S := ZFSet.sUnion (ZFSet.range (fun f : B => ({binSeqOfFin.{u} D f.val} : ZFSet.{u})))
  have hSM : S ∈ N := sUnion_mem (finite_range_mem fun f =>
    singleton_mem (TransitiveModel.trans hB (binSeqOfFin_mem_rndBinSeqs D f.val)))
  have hSMem : ∀ t, t ∈ S ↔ ∃ f ∈ B, t = binSeqOfFin.{u} D f := by
    intro t
    simp only [S, ZFSet.mem_sUnion, ZFSet.mem_range]
    exact ⟨fun ⟨_, ⟨⟨f, hf⟩, rfl⟩, ht⟩ => ⟨f, hf, ZFSet.mem_singleton.mp ht⟩,
      fun ⟨f, hf, ht⟩ => ⟨_, ⟨⟨f, hf⟩, rfl⟩, ZFSet.mem_singleton.mpr ht⟩⟩
  have hSSubLev : S ⊆ rndLevel (zfNat.{u} D) := fun t ht => by
    obtain ⟨f, _, rfl⟩ := (hSMem t).mp ht
    exact binSeqOfFin_mem_rndLevel D f
  have hSPow : S ∈ powersetIn N rndBinSeqs.{u} :=
    (mem_powersetIn hB).mpr ⟨hSM, fun t ht => ZFSet.sep_subset (hSSubLev ht)⟩
  refine ⟨hSM, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega D, hSPow⟩,
    zfNat.{u} D, zfNat_mem_omega D, S, hSPow, rfl, hSSubLev⟩, hSMem⟩

/-- Helper: `rndLevel d ∈ N` for every `d ∈ ω`. -/
private theorem rndLevel_mem_of_omega {N : Set ZFSet.{u}} [TransitiveModel N] {d : ZFSet.{u}}
    (hd : d ∈ ZFSet.omega.{u}) : rndLevel d ∈ N := by
  obtain ⟨d', rfl⟩ := mem_omega_iff.mp hd
  have hFin := finset_to_finLevelPairs (N := N) d' Finset.univ
  have hEq : rndLevel (zfNat.{u} d') = ZFSet.sUnion (ZFSet.range
      (fun f : (Finset.univ : Finset (Fin d' → Bool)) =>
        ({binSeqOfFin.{u} d' f.val} : ZFSet.{u}))) := ZFSet.ext fun t => by
    rw [hFin.2.2]
    exact ⟨fun ht => let ⟨f, hf⟩ := exists_binSeqOfFin_of_mem_rndLevel ht
        ⟨f, Finset.mem_univ f, hf⟩,
      fun ⟨f, _, hf⟩ => hf ▸ binSeqOfFin_mem_rndLevel d' f⟩
  exact hEq ▸ hFin.1

/-- Scaling set `Scale(N, ι, k, j) = (4 × (k + 1)) × (2^j × sacksIndexSet N (ι(k, j)))` of exact
cardinality `4 * (k + 1) * 2^j * 2^(ι(k, j)^3)`. -/
noncomputable def sacksScale (N : Set ZFSet.{u}) [TransitiveModel N]
    (ι k j : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod
    (ZFSet.prod (zfNat.{u} 4) (insert k k))
    (ZFSet.prod (rndLevel j) (sacksIndexSet N (apply ι (ZFSet.pair k j))))

/-- Exact cardinality equivalence for `sacksScale N ι (zfNat k) (zfNat j)`. -/
private theorem sacksScale_equiv {N : Set ZFSet.{u}} [TransitiveModel N] {ι : ZFSet.{u}}
    (hιF : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} ι)
    (k j : ℕ) :
    ∃ n : ℕ, apply ι (ZFSet.pair (zfNat.{u} k) (zfNat.{u} j)) = zfNat.{u} n ∧
      Nonempty (Fin (4 * (k + 1) * 2 ^ j * 2 ^ (n ^ 3)) ≃
        { x : ZFSet.{u} // x ∈ sacksScale N ι (zfNat.{u} k) (zfNat.{u} j) }) := by
  have hkj : ZFSet.pair (zfNat.{u} k) (zfNat.{u} j) ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega j⟩
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (apply_mem_codomain hιF hkj)
  refine ⟨n, hn, ?_⟩
  have eNat : ∀ m : ℕ, Nonempty (Fin m ≃ { x : ZFSet.{u} // x ∈ zfNat.{u} m }) := fun m =>
    ⟨{ toFun := fun i => ⟨zfNat.{u} i.val, zfNat_mem_iff.mpr i.isLt⟩
       invFun := fun x =>
         ⟨(mem_zfNat_nat_iff.mp x.property).choose, (mem_zfNat_nat_iff.mp x.property).choose_spec.1⟩
       left_inv := fun i => Fin.ext (zfNat_injective
         (mem_zfNat_nat_iff.mp (zfNat_mem_iff.mpr i.isLt)).choose_spec.2.symm)
       right_inv := fun x => Subtype.ext (mem_zfNat_nat_iff.mp x.property).choose_spec.2.symm }⟩
  have eLev : Nonempty ((Fin j → Bool) ≃ { x : ZFSet.{u} // x ∈ rndLevel (zfNat.{u} j) }) :=
    ⟨{ toFun := fun f => ⟨binSeqOfFin.{u} j f, binSeqOfFin_mem_rndLevel j f⟩
       invFun := fun x => (exists_binSeqOfFin_of_mem_rndLevel x.property).choose
       left_inv := fun f => binSeqOfFin_injective j
         (exists_binSeqOfFin_of_mem_rndLevel (binSeqOfFin_mem_rndLevel j f)).choose_spec.symm
       right_inv := fun x => Subtype.ext
         (exists_binSeqOfFin_of_mem_rndLevel x.property).choose_spec.symm }⟩
  have eProd : ∀ A B : ZFSet.{u},
      Nonempty (({ a : ZFSet.{u} // a ∈ A } × { b : ZFSet.{u} // b ∈ B }) ≃
        { p : ZFSet.{u} // p ∈ ZFSet.prod A B }) := fun A B =>
    ⟨{ toFun := fun ab => ⟨ZFSet.pair ab.1.val ab.2.val,
         ZFSet.pair_mem_prod.mpr ⟨ab.1.property, ab.2.property⟩⟩
       invFun := fun p =>
         let h := ZFSet.mem_prod.mp p.property
         (⟨h.choose, h.choose_spec.1⟩, ⟨h.choose_spec.2.choose, h.choose_spec.2.choose_spec.1⟩)
       left_inv := fun ab => by
         have h := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mpr ⟨ab.1.property, ab.2.property⟩)
         obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h.choose_spec.2.choose_spec.2
         exact Prod.ext (Subtype.ext h1.symm) (Subtype.ext h2.symm)
       right_inv := fun p =>
         Subtype.ext (ZFSet.mem_prod.mp p.property).choose_spec.2.choose_spec.2.symm }⟩
  obtain ⟨e4⟩ := eNat 4
  obtain ⟨ek1⟩ := eNat (k + 1)
  obtain ⟨eL⟩ := eLev
  obtain ⟨eS⟩ := sacksIndexSet_equiv (N := N) n
  obtain ⟨eP1⟩ := eProd (zfNat.{u} 4) (zfNat.{u} (k + 1))
  obtain ⟨eP2⟩ := eProd (rndLevel (zfNat.{u} j)) (sacksIndexSet N (zfNat.{u} n))
  obtain ⟨eAll⟩ := eProd (ZFSet.prod (zfNat.{u} 4) (zfNat.{u} (k + 1)))
    (ZFSet.prod (rndLevel (zfNat.{u} j)) (sacksIndexSet N (zfNat.{u} n)))
  have hCardB : Fintype.card (Fin j → Bool) = 2 ^ j := by
    simp [Fintype.card_pi, Fintype.card_bool]
  let eB := (Fintype.equivFinOfCardEq hCardB).symm
  let e1 := (Equiv.prodCongr e4 ek1).trans eP1
  let e2 := (Equiv.prodCongr (eB.trans eL) eS).trans eP2
  let eTot := (Equiv.prodCongr e1 e2).trans eAll
  have hCard : Fintype.card ((Fin 4 × Fin (k + 1)) × (Fin (2 ^ j) × Fin (2 ^ (n ^ 3)))) =
      4 * (k + 1) * 2 ^ j * 2 ^ (n ^ 3) := by
    simp only [Fintype.card_prod, Fintype.card_fin]; ring
  let eFin := (Fintype.equivFinOfCardEq hCard).symm
  refine ⟨eFin.trans (eTot.trans (Equiv.subtypeEquivRight fun x => ?_))⟩
  unfold sacksScale
  rw [hn]; rfl

/-- `Sc = sacksScale N ι k j` is definable in `(k, j, Sc)` when `ι ∈ N` maps `ω × ω → ω`. -/
theorem definable3_sacksScale {N : Set ZFSet.{u}} [TransitiveModel N] {ι : ZFSet.{u}}
    (hιN : ι ∈ N)
    (hιF : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} ι) :
    Definable3 N (fun k j Sc => k ∈ ZFSet.omega.{u} ∧ j ∈ ZFSet.omega.{u} ∧
      Sc = sacksScale N ι k j) := by
  have hTrans := TransitiveModel.trans (M := N)
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have h4 : zfNat.{u} 4 ∈ N := hTrans hW (zfNat_mem_omega 4)
  -- Vars: `0:P2, 1:P1, 2:Lj, 3:idxS, 4:m, 5:kj, 6:k1, 7:k, 8:j, 9:Sc, 10:ω, 11:4, 12:ι`
  have hCore : DefinablePred N (fun ρ =>
      ρ 7 ∈ ρ 10 ∧ ρ 8 ∈ ρ 10 ∧ ρ 6 = insert (ρ 7) (ρ 7) ∧
      ρ 5 = ZFSet.pair (ρ 7) (ρ 8) ∧ ZFSet.pair (ρ 5) (ρ 4) ∈ ρ 12 ∧
      ρ 3 = sacksIndexSet N (ρ 4) ∧ (ρ 8 ∈ ZFSet.omega.{u} ∧ ρ 2 = rndLevel (ρ 8)) ∧
      ρ 1 = ZFSet.prod (ρ 11) (ρ 6) ∧ ρ 0 = ZFSet.prod (ρ 2) (ρ 3) ∧
      ρ 9 = ZFSet.prod (ρ 1) (ρ 0)) :=
    (PureDelta0.mem 7 10).toDefinablePred.and <|
    (PureDelta0.mem 8 10).toDefinablePred.and <|
    (PureDelta0.isSucc 7 6).toDefinablePred.and <|
    (PureDelta0.isPair 7 8 5).toDefinablePred.and <|
    (PureDelta0.pair_mem 5 4 12).toDefinablePred.and <|
    (definable2_sacksIndexSet.reindex (fun | 0 => 4 | _ => 3)).and <|
    (definable2_rndLevel.reindex (fun | 0 => 8 | _ => 2)).and <|
    (pureDelta0_isProd 11 6 1).toDefinablePred.and <|
    (pureDelta0_isProd 2 3 0).toDefinablePred.and <|
    (pureDelta0_isProd 1 0 9).toDefinablePred
  have hEx := DefinablePred.ex <| DefinablePred.ex <| DefinablePred.ex <| DefinablePred.ex <|
    DefinablePred.ex <| DefinablePred.ex <| DefinablePred.ex hCore
  refine (((hEx.reindex (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 0 | 4 => 1 | _ => 2)).spec
    hW).spec h4).spec hιN |>.of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨k1, _, kj, _, m, _, idxS, _, Lj, _, P1, _, P2, _,
      hkW, hjW, rfl, rfl, hpm, rfl, ⟨_, rfl⟩, rfl, rfl, hSc⟩
    have hmEq : m = apply ι (ZFSet.pair (ρ 0) (ρ 1)) :=
      (apply_eq_of_mem (isFunction_of_isFunc hιF) hpm).symm
    exact ⟨hkW, hjW, by rw [hSc, hmEq]; rfl⟩
  · rintro ⟨hkW, hjW, hSc⟩
    have hkj : ZFSet.pair (ρ 0) (ρ 1) ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨hkW, hjW⟩
    have hmW : apply ι (ZFSet.pair (ρ 0) (ρ 1)) ∈ ZFSet.omega.{u} := apply_mem_codomain hιF hkj
    have hIdxM := sacksIndexSet_mem (N := N) (hTrans hW hmW)
    have hLjM := rndLevel_mem_of_omega (N := N) hjW
    have hP1M := prod_mem h4 (hTrans hW (ZFSet.omega_succ hkW))
    have hP2M := prod_mem hLjM hIdxM
    refine ⟨insert (ρ 0) (ρ 0), hTrans hW (ZFSet.omega_succ hkW),
      ZFSet.pair (ρ 0) (ρ 1), pair_mem (hTrans hW hkW) (hTrans hW hjW),
      apply ι (ZFSet.pair (ρ 0) (ρ 1)), hTrans hW hmW,
      sacksIndexSet N (apply ι (ZFSet.pair (ρ 0) (ρ 1))), hIdxM,
      rndLevel (ρ 1), hLjM, _, hP1M, _, hP2M,
      hkW, hjW, rfl, rfl,
      pair_apply_mem (isFunction_of_isFunc hιF) (dom_eq_of_isFunc hιF ▸ hkj),
      rfl, ⟨hjW, rfl⟩, rfl, rfl, hSc⟩

/-- Arithmetic-free smallness predicate for a level-pair `p = (D, S)`:
`D ∈ ω`, `S ⊆ rndLevel D`, and `Scale(N, ι, k, j) × S` injects into `rndLevel D` inside `N`. -/
def SmallPair (N : Set ZFSet.{u}) [TransitiveModel N] (ι k j p : ZFSet.{u}) : Prop :=
  k ∈ ZFSet.omega.{u} ∧ j ∈ ZFSet.omega.{u} ∧
    ∃ D ∈ ZFSet.omega.{u}, ∃ S ∈ powersetIn N rndBinSeqs.{u},
      p = ZFSet.pair D S ∧ S ⊆ rndLevel D ∧
      HasInjectionIn N (ZFSet.prod (sacksScale N ι k j) S) (rndLevel D)

/-- `SmallPair N ι k j p` is definable in `(k, j, p)` inside `N`. -/
theorem definable3_smallPair {N : Set ZFSet.{u}} [TransitiveModel N] {ι : ZFSet.{u}}
    (hιN : ι ∈ N)
    (hιF : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} ι) :
    Definable3 N (SmallPair N ι) := by
  have hTrans := TransitiveModel.trans (M := N)
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hPB : powersetIn N rndBinSeqs.{u} ∈ N := powersetIn_mem hB
  have h2 : zfNat.{u} 2 ∈ N := hTrans hW (zfNat_mem_omega 2)
  -- Binders: `D, S, Sc, Dom, LD` (5 binders):
  -- 0: LD, 1: Dom, 2: Sc, 3: S, 4: D, 5: k, 6: j, 7: p, 8: ω, 9: P(B), 10: 2
  have hCore : DefinablePred N (fun ρ =>
      ρ 4 ∈ ρ 8 ∧ ρ 3 ∈ ρ 9 ∧ ρ 7 = ZFSet.pair (ρ 4) (ρ 3) ∧
      (∀ s ∈ ρ 3, ZFSet.IsFunc (ρ 4) (ρ 10) s) ∧
      (ρ 5 ∈ ZFSet.omega.{u} ∧ ρ 6 ∈ ZFSet.omega.{u} ∧ ρ 2 = sacksScale N ι (ρ 5) (ρ 6)) ∧
      ρ 1 = ZFSet.prod (ρ 2) (ρ 3) ∧
      (ρ 4 ∈ ZFSet.omega.{u} ∧ ρ 0 = rndLevel (ρ 4)) ∧
      HasInjectionIn N (ρ 1) (ρ 0)) :=
    (PureDelta0.mem 4 8).toDefinablePred.and <|
    (PureDelta0.mem 3 9).toDefinablePred.and <|
    (PureDelta0.isPair 4 3 7).toDefinablePred.and <|
    (PureDelta0.ball 3 (pureDelta0_isFunc 5 11 0)).toDefinablePred.and <|
    ((definable3_sacksScale hιN hιF).reindex (fun | 0 => 5 | 1 => 6 | _ => 2)).and <|
    (pureDelta0_isProd 2 3 1).toDefinablePred.and <|
    (definable2_rndLevel.reindex (fun | 0 => 4 | _ => 0)).and <|
    (definable2_hasInjectionIn.reindex (fun | 0 => 1 | _ => 0))
  have hEx := DefinablePred.ex <| DefinablePred.ex <| DefinablePred.ex <|
    DefinablePred.ex <| DefinablePred.ex hCore
  refine (((hEx.reindex (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 0 | 4 => 1 | _ => 2)).spec
    hW).spec hPB).spec h2 |>.of_iff fun ρ _ => ?_
  simp only [SmallPair, Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨D, _, S, _, Sc, _, Dom, _, LD, _, hDW, hSP, hp, hSF,
      ⟨hkW, hjW, rfl⟩, rfl, ⟨_, rfl⟩, hInj⟩
    exact ⟨hkW, hjW, D, hDW, S, hSP, hp, fun s hs => (mem_rndLevel hDW).mpr (hSF s hs), hInj⟩
  · rintro ⟨hkW, hjW, D, hDW, S, hSP, hp, hSSub, hInj⟩
    have hkj : ZFSet.pair (ρ 0) (ρ 1) ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨hkW, hjW⟩
    have hmW := apply_mem_codomain hιF hkj
    have hScM : sacksScale N ι (ρ 0) (ρ 1) ∈ N :=
      prod_mem (prod_mem (hTrans hW (zfNat_mem_omega 4)) (hTrans hW (ZFSet.omega_succ hkW)))
        (prod_mem (rndLevel_mem_of_omega hjW) (sacksIndexSet_mem (hTrans hW hmW)))
    have hSM : S ∈ N := ((mem_powersetIn hB).mp hSP).1
    refine ⟨D, hTrans hW hDW, S, hSM, sacksScale N ι (ρ 0) (ρ 1), hScM,
      ZFSet.prod (sacksScale N ι (ρ 0) (ρ 1)) S, prod_mem hScM hSM, rndLevel D,
      rndLevel_mem_of_omega hDW, hDW, hSP, hp, fun s hs => (mem_rndLevel hDW).mp (hSSub hs),
      ⟨hkW, hjW, rfl⟩, rfl, ⟨hDW, rfl⟩, hInj⟩

/-- External arithmetic equivalence for `SmallPair`: for `k, j, D : ℕ` and
`B : Finset (Fin D → Bool)` with `S = { binSeqOfFin D f | f ∈ B }`,
`SmallPair N ι (zfNat k) (zfNat j) (pair (zfNat D) S)` holds iff
`4 * (k + 1) * 2^j * 2^(n^3) * B.card ≤ 2^D`, where `ι(k, j) = zfNat n`. -/
theorem smallPair_iff_card {N : Set ZFSet.{u}} [TransitiveModel N] {ι : ZFSet.{u}}
    (hιF : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} ι)
    (k j D : ℕ) (B : Finset (Fin D → Bool))
    {S : ZFSet.{u}} (hSMem : ∀ t, t ∈ S ↔ ∃ f ∈ B, t = binSeqOfFin.{u} D f)
    (hSM : S ∈ N) :
    ∀ {n : ℕ}, apply ι (ZFSet.pair (zfNat.{u} k) (zfNat.{u} j)) = zfNat.{u} n →
      (SmallPair N ι (zfNat.{u} k) (zfNat.{u} j) (ZFSet.pair (zfNat.{u} D) S) ↔
        4 * (k + 1) * 2 ^ j * 2 ^ (n ^ 3) * B.card ≤ 2 ^ D) := by
  intro n hn
  obtain ⟨n', hn', ⟨eSc⟩⟩ := sacksScale_equiv (N := N) hιF k j
  have hnEq : n' = n := zfNat_injective (hn'.symm.trans hn)
  subst hnEq
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hSSubLev : S ⊆ rndLevel (zfNat.{u} D) := fun t ht => by
    obtain ⟨f, _, rfl⟩ := (hSMem t).mp ht; exact binSeqOfFin_mem_rndLevel D f
  have hSPow : S ∈ powersetIn N rndBinSeqs.{u} :=
    (mem_powersetIn hB).mpr ⟨hSM, fun t ht => ZFSet.sep_subset (hSSubLev ht)⟩
  let eS : B ≃ { t : ZFSet.{u} // t ∈ S } :=
    { toFun := fun f => ⟨binSeqOfFin.{u} D f.val, (hSMem _).mpr ⟨f.val, f.property, rfl⟩⟩
      invFun := fun t => ⟨((hSMem t.val).mp t.property).choose,
        ((hSMem t.val).mp t.property).choose_spec.1⟩
      left_inv := fun f => Subtype.ext (binSeqOfFin_injective D
        ((hSMem _).mp ((hSMem _).mpr ⟨f.val, f.property, rfl⟩)).choose_spec.2.symm)
      right_inv := fun t => Subtype.ext ((hSMem t.val).mp t.property).choose_spec.2.symm }
  let eLD : (Fin D → Bool) ≃ { t : ZFSet.{u} // t ∈ rndLevel (zfNat.{u} D) } :=
    { toFun := fun f => ⟨binSeqOfFin.{u} D f, binSeqOfFin_mem_rndLevel D f⟩
      invFun := fun t => (exists_binSeqOfFin_of_mem_rndLevel t.property).choose
      left_inv := fun f => binSeqOfFin_injective D
        (exists_binSeqOfFin_of_mem_rndLevel (binSeqOfFin_mem_rndLevel D f)).choose_spec.symm
      right_inv := fun t => Subtype.ext
        (exists_binSeqOfFin_of_mem_rndLevel t.property).choose_spec.symm }
  have hCardDom : Fintype.card (Fin (4 * (k + 1) * 2 ^ j * 2 ^ (n' ^ 3)) × B) =
      4 * (k + 1) * 2 ^ j * 2 ^ (n' ^ 3) * B.card := by
    simp only [Fintype.card_prod, Fintype.card_fin, Fintype.card_coe]
  have hCardCod : Fintype.card (Fin D → Bool) = 2 ^ D := by
    simp [Fintype.card_pi, Fintype.card_bool]
  constructor
  · rintro ⟨_, _, D', _, S', _, hEq, _, g, _, hgF, hgInj⟩
    obtain ⟨hDEq, hSEq⟩ := ZFSet.pair_inj.mp hEq
    subst hDEq hSEq
    let map : Fin (4 * (k + 1) * 2 ^ j * 2 ^ (n' ^ 3)) × B → (Fin D → Bool) := fun ab =>
      let pr := ZFSet.pair (eSc ab.1).val (eS ab.2).val
      have hpr : pr ∈ ZFSet.prod (sacksScale N ι (zfNat.{u} k) (zfNat.{u} j)) S :=
        ZFSet.pair_mem_prod.mpr ⟨(eSc ab.1).property, (eS ab.2).property⟩
      eLD.symm ⟨apply g pr, apply_mem_codomain hgF hpr⟩
    have hMapInj : Function.Injective map := by
      intro ab₁ ab₂ hEqM
      have hValEq : apply g (ZFSet.pair (eSc ab₁.1).val (eS ab₁.2).val) =
          apply g (ZFSet.pair (eSc ab₂.1).val (eS ab₂.2).val) :=
        congrArg Subtype.val (eLD.symm.injective hEqM)
      have hpr₁ : ZFSet.pair (eSc ab₁.1).val (eS ab₁.2).val ∈
          ZFSet.prod (sacksScale N ι (zfNat.{u} k) (zfNat.{u} j)) S :=
        ZFSet.pair_mem_prod.mpr ⟨(eSc ab₁.1).property, (eS ab₁.2).property⟩
      have hpr₂ : ZFSet.pair (eSc ab₂.1).val (eS ab₂.2).val ∈
          ZFSet.prod (sacksScale N ι (zfNat.{u} k) (zfNat.{u} j)) S :=
        ZFSet.pair_mem_prod.mpr ⟨(eSc ab₂.1).property, (eS ab₂.2).property⟩
      have hPair₁ := pair_apply_mem (isFunction_of_isFunc hgF) (dom_eq_of_isFunc hgF ▸ hpr₁)
      have hPair₂ := pair_apply_mem (isFunction_of_isFunc hgF) (dom_eq_of_isFunc hgF ▸ hpr₂)
      have hPrEq := hgInj _ hpr₁ _ hpr₂ _ (apply_mem_codomain hgF hpr₁) hPair₁ (hValEq ▸ hPair₂)
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hPrEq
      exact Prod.ext (eSc.injective (Subtype.ext h1)) (eS.injective (Subtype.ext h2))
    have hLe := Fintype.card_le_of_injective map hMapInj
    rwa [hCardDom, hCardCod] at hLe
  · intro hLe
    refine ⟨zfNat_mem_omega k, zfNat_mem_omega j, zfNat.{u} D, zfNat_mem_omega D, S, hSPow, rfl,
      hSSubLev, ?_⟩
    let eDom := Fintype.equivFinOfCardEq hCardDom
    let eCod := (Fintype.equivFinOfCardEq hCardCod).symm
    let inj : Fin (4 * (k + 1) * 2 ^ j * 2 ^ (n' ^ 3)) × B → (Fin D → Bool) :=
      fun ab => eCod (Fin.castLE hLe (eDom ab))
    have hInj : Function.Injective inj :=
      eCod.injective.comp ((Fin.castLE_injective hLe).comp eDom.injective)
    let g := ZFSet.sUnion (ZFSet.range (fun ab : Fin (4 * (k + 1) * 2 ^ j * 2 ^ (n' ^ 3)) × B =>
      ({ZFSet.pair (ZFSet.pair (eSc ab.1).val (eS ab.2).val) (eLD (inj ab)).val} : ZFSet.{u})))
    have hW : ZFSet.omega.{u} ∈ N := omega_mem
    have hScM : sacksScale N ι (zfNat.{u} k) (zfNat.{u} j) ∈ N :=
      prod_mem (prod_mem (TransitiveModel.trans hW (zfNat_mem_omega 4))
        (TransitiveModel.trans hW (zfNat_mem_omega (k + 1))))
        (prod_mem (rndLevel_mem_of_omega (zfNat_mem_omega j))
          (sacksIndexSet_mem (hn' ▸ TransitiveModel.trans hW (zfNat_mem_omega n'))))
    have hgM : g ∈ N := sUnion_mem (finite_range_mem fun ab =>
      singleton_mem (pair_mem
        (pair_mem (TransitiveModel.trans hScM (eSc ab.1).property)
          (TransitiveModel.trans hSM (eS ab.2).property))
        (TransitiveModel.trans hB (ZFSet.sep_subset (eLD (inj ab)).property))))
    have hgMem : ∀ pr, pr ∈ g ↔ ∃ ab,
        pr = ZFSet.pair (ZFSet.pair (eSc ab.1).val (eS ab.2).val) (eLD (inj ab)).val := by
      intro pr; simp only [g, ZFSet.mem_sUnion, ZFSet.mem_range]
      exact ⟨fun ⟨_, ⟨ab, rfl⟩, h⟩ => ⟨ab, ZFSet.mem_singleton.mp h⟩,
        fun ⟨ab, h⟩ => ⟨_, ⟨ab, rfl⟩, ZFSet.mem_singleton.mpr h⟩⟩
    refine ⟨g, hgM, ⟨fun pr hpr => ?_, fun x hx => ?_⟩, fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩
    · obtain ⟨ab, rfl⟩ := (hgMem pr).mp hpr
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨(eSc ab.1).property, (eS ab.2).property⟩, (eLD (inj ab)).property⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
      let ab := (eSc.symm ⟨a, ha⟩, eS.symm ⟨b, hb⟩)
      have haEq : (eSc ab.1).val = a := congrArg Subtype.val (eSc.apply_symm_apply ⟨a, ha⟩)
      have hbEq : (eS ab.2).val = b := congrArg Subtype.val (eS.apply_symm_apply ⟨b, hb⟩)
      refine ⟨(eLD (inj ab)).val, (hgMem _).mpr ⟨ab, by rw [haEq, hbEq]⟩, fun y' hy' => ?_⟩
      obtain ⟨ab', hEq⟩ := (hgMem _).mp hy'
      obtain ⟨hL, hR⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨hA, hB'⟩ := ZFSet.pair_inj.mp hL
      have hAb : ab' = ab := Prod.ext
        (eSc.injective (Subtype.ext (by rw [← hA, haEq])))
        (eS.injective (Subtype.ext (by rw [← hB', hbEq])))
      subst hAb; exact hR
    · obtain ⟨ab₁, hE1⟩ := (hgMem _).mp h1
      obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨ab₂, hE2⟩ := (hgMem _).mp h2
      obtain ⟨rfl, hy2⟩ := ZFSet.pair_inj.mp hE2
      have hAb : ab₁ = ab₂ := hInj (eLD.injective (Subtype.ext (hy1.symm.trans hy2)))
      rw [hAb]

end SmallPairHelpers

/-! ## Section 2: Missing-Node Slicing, Tail Selection, and Slalom Covering -/

section SierpinskiPreservation

/-- Helper: splitting `Fin D → Bool` into prefix `Fin m → Bool` and suffix `Fin (D - m) → Bool`. -/
private def splitFinBool {m D : ℕ} (hmD : m ≤ D) :
    (Fin D → Bool) ≃ (Fin m → Bool) × (Fin (D - m) → Bool) where
  toFun := fun f => (fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hmD⟩,
    fun j => f ⟨m + j.val, by omega⟩)
  invFun := fun fg i => if h : i.val < m then fg.1 ⟨i.val, h⟩
    else fg.2 ⟨i.val - m, by omega⟩
  left_inv := fun f => funext fun i => by
    by_cases h : i.val < m
    · simp [h]
    · simp only [h, ↓reduceDIte]; congr 1; exact Fin.ext (by dsimp; omega)
  right_inv := fun fg => Prod.ext
    (funext fun i => by simp [i.isLt])
    (funext fun j => by
      have hNot : ¬ m + j.val < m := by omega
      simp only [hNot, ↓reduceDIte]
      exact congrArg fg.2 (Fin.ext (by dsimp; omega)))

/-- Helper: for any prefix-closed tree `T` and levels `m ≤ D`, the set `B(T, m, D)` of length-`D`
missing nodes whose length-`m` prefix lies in `T` satisfies
`|B(T, m, D)| + 2^(D - m) * (2^m - |lvl(T, m)|) = 2^D - |lvl(T, D)|`. -/
private theorem card_newMiss_eq {T : ZFSet.{u}} (hT : rndIsTree T) {m D : ℕ} (hmD : m ≤ D) :
    open Classical in
    (Finset.univ.filter fun f : Fin D → Bool =>
      binSeqOfFin.{u} D f ∉ T ∧
        binSeqOfFin.{u} m (fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hmD⟩) ∈ T).card +
      2 ^ (D - m) * (2 ^ m - (cantorLevelSet T m).card) =
      2 ^ D - (cantorLevelSet T D).card := by
  classical
  let proj : (Fin D → Bool) → (Fin m → Bool) := fun f i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hmD⟩
  let B : Finset (Fin D → Bool) := Finset.univ.filter fun f =>
    binSeqOfFin.{u} D f ∉ T ∧ binSeqOfFin.{u} m (proj f) ∈ T
  let Old : Finset (Fin D → Bool) := Finset.univ.filter fun f => binSeqOfFin.{u} m (proj f) ∉ T
  let MissD : Finset (Fin D → Bool) := Finset.univ.filter fun f => binSeqOfFin.{u} D f ∉ T
  have hUnion : B ∪ Old = MissD := by
    ext f
    simp only [B, Old, MissD, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · rintro (⟨h1, _⟩ | hOld)
      · exact h1
      · intro hInD
        apply hOld
        have hSub : binSeqOfFin.{u} m (proj f) = restrict (binSeqOfFin.{u} D f) (zfNat.{u} m) := by
          refine ZFSet.ext fun pr => ?_; rw [mem_restrict]
          constructor
          · intro hpr; obtain ⟨_, i, rfl⟩ := ZFSet.mem_sep.mp hpr
            refine ⟨(pair_mem_binSeqOfFin_iff D f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hmD⟩ _).mpr rfl,
              zfNat.{u} i.val, zfNat_mem_iff.mpr i.isLt, _, rfl⟩
          · rintro ⟨hprD, a, ha, b, rfl⟩
            obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp ha
            have hb := (pair_mem_binSeqOfFin_iff D f ⟨i, Nat.lt_of_lt_of_le hi hmD⟩ b).mp hprD
            exact (pair_mem_binSeqOfFin_iff m (proj f) ⟨i, hi⟩ b).mpr hb
        rw [hSub]
        exact hT.2 _ hInD (zfNat.{u} m) (zfNat_mem_omega m)
          (dom_binSeqOfFin D f ▸ zfNat_subset_of_le' hmD)
    · intro hNotD
      by_cases hM : binSeqOfFin.{u} m (proj f) ∈ T
      · exact Or.inl ⟨hNotD, hM⟩
      · exact Or.inr hM
  have hDisj : Disjoint B Old := Finset.disjoint_filter.mpr fun _ _ h1 h2 => h2 h1.2
  have hCardMissD : MissD.card = 2 ^ D - (cantorLevelSet T D).card := by
    have hEq : MissD = Finset.univ \ cantorLevelSet T D := by
      ext f; simp [MissD, cantorLevelSet_mem_iff]
    rw [hEq, Finset.card_sdiff, Finset.inter_univ, Finset.card_univ, Fintype.card_pi]
    simp [Fintype.card_bool]
  have hCardOld : Old.card = 2 ^ (D - m) * (2 ^ m - (cantorLevelSet T m).card) := by
    let MissM : Finset (Fin m → Bool) := Finset.univ \ cantorLevelSet T m
    let sp := splitFinBool hmD
    have hBij : Old.card = (MissM ×ˢ (Finset.univ : Finset (Fin (D - m) → Bool))).card := by
      refine Finset.card_bij (fun f _ => sp f) (fun f hf => ?_)
        (fun _ _ _ _ h => sp.injective h) (fun p hp => ?_)
      · rw [Finset.mem_product]
        refine ⟨Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, fun h => ?_⟩, Finset.mem_univ _⟩
        exact (Finset.mem_filter.mp hf).2 ((cantorLevelSet_mem_iff T m _).mp h)
      · refine ⟨sp.symm p, ?_, sp.apply_symm_apply p⟩
        rw [Finset.mem_filter]
        refine ⟨Finset.mem_univ _, ?_⟩
        have hP1 : proj (sp.symm p) = p.1 := congrArg Prod.fst (sp.apply_symm_apply p)
        rw [hP1]
        intro hIn
        exact (Finset.mem_sdiff.mp (Finset.mem_product.mp hp).1).2
          ((cantorLevelSet_mem_iff T m p.1).mpr hIn)
    rw [hBij, Finset.card_product, Finset.card_univ, Fintype.card_pi,
      Finset.card_sdiff, Finset.inter_univ, Finset.card_univ, Fintype.card_pi]
    simp only [Fintype.card_bool, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
    ring
  change B.card + 2 ^ (D - m) * (2 ^ m - (cantorLevelSet T m).card) = _
  rw [← hCardMissD, ← hCardOld, ← hUnion, Finset.card_union_of_disjoint hDisj]

/-- Pure-`ℕ` pigeonhole lemma: for any prefix-closed tree `T` and any `minN, K : ℕ`, there exists
`N ≥ minN` such that for all `D ≥ N`, `K * |B(T, N, D)| ≤ 2^D`. -/
private theorem exists_tail_small_level {T : ZFSet.{u}} (hT : rndIsTree T) (minN K : ℕ) :
    open Classical in
    ∃ N : ℕ, minN ≤ N ∧ ∀ (D : ℕ) (hND : N ≤ D),
      K * (Finset.univ.filter fun f : Fin D → Bool =>
        binSeqOfFin.{u} D f ∉ T ∧
          binSeqOfFin.{u} N (fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hND⟩) ∈ T).card ≤
        2 ^ D := by
  classical
  by_contra hAll; push Not at hAll
  -- For every `n ≥ minN`, pick `step n ≥ n` where `2^(step n) < K * |B(T, n, step n)|`.
  have hStep : ∀ n : ℕ, ∃ (d : ℕ) (hnd : n ≤ d), (minN ≤ n →
      2 ^ d < K * (Finset.univ.filter fun f : Fin d → Bool =>
        binSeqOfFin.{u} d f ∉ T ∧
          binSeqOfFin.{u} n (fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hnd⟩) ∈ T).card) := by
    intro n
    by_cases hn : minN ≤ n
    · obtain ⟨d, hnd, hGt⟩ := hAll n hn
      exact ⟨d, hnd, fun _ => hGt⟩
    · exact ⟨n, le_rfl, fun h => (hn h).elim⟩
  choose step hStepGe hStepGt using hStep
  let seq : ℕ → ℕ := Nat.rec minN (fun _ prev => step prev)
  have hSeqGe : ∀ i : ℕ, minN ≤ seq i := by
    intro i; induction i with
    | zero => exact le_rfl
    | succ m ih => exact ih.trans (hStepGe (seq m))
  have hInd : ∀ i : ℕ, i * 2 ^ (seq i) ≤ K * (2 ^ (seq i) - (cantorLevelSet T (seq i)).card) := by
    intro i; induction i with
    | zero => simp
    | succ m ih =>
      let mN := seq m
      let dN := step mN
      have hmd : mN ≤ dN := hStepGe mN
      have hGt := hStepGt mN (hSeqGe m)
      have hEq := card_newMiss_eq hT hmd
      have hPow : 2 ^ dN = 2 ^ (dN - mN) * 2 ^ mN := by rw [← pow_add, Nat.sub_add_cancel hmd]
      have hMul : m * 2 ^ dN ≤
          K * (2 ^ (dN - mN) * (2 ^ mN - (cantorLevelSet T mN).card)) := by
        calc m * 2 ^ dN = 2 ^ (dN - mN) * (m * 2 ^ mN) := by rw [hPow]; ring
          _ ≤ 2 ^ (dN - mN) * (K * (2 ^ mN - (cantorLevelSet T mN).card)) :=
              Nat.mul_le_mul_left _ ih
          _ = K * (2 ^ (dN - mN) * (2 ^ mN - (cantorLevelSet T mN).card)) := by ring
      change (m + 1) * 2 ^ dN ≤ K * (2 ^ dN - (cantorLevelSet T dN).card)
      have hSum : (m + 1) * 2 ^ dN = m * 2 ^ dN + 2 ^ dN := by ring
      rw [hSum, ← hEq, mul_add, add_comm (K * _)]
      exact Nat.add_le_add hMul (Nat.le_of_lt hGt)
  have hContra := hInd (K + 1)
  have hSubLe : 2 ^ (seq (K + 1)) - (cantorLevelSet T (seq (K + 1))).card ≤ 2 ^ (seq (K + 1)) :=
    Nat.sub_le _ _
  have hPos : 0 < 2 ^ (seq (K + 1)) := Nat.pos_of_ne_zero (by positivity)
  have hBound : (K + 1) * 2 ^ (seq (K + 1)) ≤ K * 2 ^ (seq (K + 1)) :=
    hContra.trans (Nat.mul_le_mul_left K hSubLe)
  nlinarith

/-- Helper: in any `[TransitiveModel N]` containing `ι : ω × ω ↪ ω`, select `μ ∈ omegaFunsIn N`
such that `HasInjectionIn N (sacksScale N ι k ∅) (apply μ k)` for every `k ∈ ω`. -/
private theorem exists_scale0_bound {N : Set ZFSet.{u}} [TransitiveModel N] {ι : ZFSet.{u}}
    (hιN : ι ∈ N)
    (hιF : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} ι) :
    ∃ μ ∈ omegaFunsIn N, ∀ k m : ℕ,
      apply ι (ZFSet.pair (zfNat.{u} k) ∅) = zfNat.{u} m →
      ∃ r : ℕ, apply μ (zfNat.{u} k) = zfNat.{u} r ∧ 4 * (k + 1) * 2 ^ (m ^ 3) ≤ r := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  let Rel (k r : ZFSet.{u}) : Prop :=
    ∃ Sc ∈ N, (k ∈ ZFSet.omega.{u} ∧ (∅ : ZFSet.{u}) ∈ ZFSet.omega.{u} ∧
      Sc = sacksScale N ι k ∅) ∧ HasInjectionIn N Sc r
  have hRelDef : Definable2 N Rel :=
    (DefinablePred.ex <|
      (((definable3_sacksScale hιN hιF).reindex (fun | 0 => 1 | 1 => 3 | _ => 0)).and
        (definable2_hasInjectionIn.reindex (fun | 0 => 0 | _ => 2)))).reindex
      (fun | 0 => 1 | 1 => 2 | _ => 0) |>.spec (empty_mem N) |>.of_iff fun _ _ => by
      simp only [Rel, Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨μ, hμN, hμF, hμSpec⟩ := exists_selector_of_definable (M := N) hW hW hRelDef fun k hk => by
    obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨n, hn, ⟨eSc⟩⟩ := sacksScale_equiv (N := N) hιF k' 0
    let R := 4 * (k' + 1) * 2 ^ 0 * 2 ^ (n ^ 3)
    have hScM : sacksScale N ι (zfNat.{u} k') ∅ ∈ N :=
      prod_mem (prod_mem (TransitiveModel.trans hW (zfNat_mem_omega 4))
        (TransitiveModel.trans hW (zfNat_mem_omega (k' + 1))))
        (prod_mem (rndLevel_mem_of_omega ZFSet.omega_zero)
          (sacksIndexSet_mem (hn ▸ TransitiveModel.trans hW (zfNat_mem_omega n))))
    let g := ZFSet.sUnion (ZFSet.range (fun i : Fin R =>
      ({ZFSet.pair (eSc i).val (zfNat.{u} i.val)} : ZFSet.{u})))
    have hgM : g ∈ N := sUnion_mem (finite_range_mem fun i =>
      singleton_mem (pair_mem (TransitiveModel.trans hScM (eSc i).property)
        (TransitiveModel.trans hW (zfNat_mem_omega i.val))))
    have hgMem : ∀ pr, pr ∈ g ↔ ∃ i : Fin R, pr = ZFSet.pair (eSc i).val (zfNat.{u} i.val) := by
      intro pr; simp only [g, ZFSet.mem_sUnion, ZFSet.mem_range]
      exact ⟨fun ⟨_, ⟨i, rfl⟩, h⟩ => ⟨i, ZFSet.mem_singleton.mp h⟩,
        fun ⟨i, h⟩ => ⟨_, ⟨i, rfl⟩, ZFSet.mem_singleton.mpr h⟩⟩
    refine ⟨zfNat.{u} R, zfNat_mem_omega R, sacksScale N ι (zfNat.{u} k') ∅, hScM,
      ⟨hk, ZFSet.omega_zero, rfl⟩, g, hgM, ⟨fun pr hpr => ?_, fun x hx => ?_⟩,
      fun _ _ _ _ _ _ h1 h2 => ?_⟩
    · obtain ⟨i, rfl⟩ := (hgMem pr).mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨(eSc i).property, zfNat_mem_iff.mpr i.isLt⟩
    · let i := eSc.symm ⟨x, hx⟩
      have hxEq : (eSc i).val = x := congrArg Subtype.val (eSc.apply_symm_apply ⟨x, hx⟩)
      refine ⟨zfNat.{u} i.val, (hgMem _).mpr ⟨i, by rw [hxEq]⟩, fun y' hy' => ?_⟩
      obtain ⟨i', hEq⟩ := (hgMem _).mp hy'
      obtain ⟨hL, hR⟩ := ZFSet.pair_inj.mp hEq
      have hiEq : i' = i := eSc.injective (Subtype.ext (by rw [← hL, hxEq]))
      subst hiEq; exact hR
    · obtain ⟨i₁, hE1⟩ := (hgMem _).mp h1; obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨i₂, hE2⟩ := (hgMem _).mp h2; obtain ⟨rfl, hy2⟩ := ZFSet.pair_inj.mp hE2
      have hiEq : i₁ = i₂ := Fin.ext (zfNat_injective (hy1.symm.trans hy2))
      rw [hiEq]
  refine ⟨μ, mem_omegaFunsIn.mpr ⟨hμN, hμF⟩, fun k m hm => ?_⟩
  obtain ⟨r, hr⟩ := mem_omega_iff.mp (apply_mem_codomain hμF (zfNat_mem_omega k))
  refine ⟨r, hr, ?_⟩
  obtain ⟨_, _, ⟨_, _, rfl⟩, g, _, hgF, hgInj⟩ := hμSpec (zfNat.{u} k) (zfNat_mem_omega k)
  obtain ⟨m', hm', ⟨eSc⟩⟩ := sacksScale_equiv (N := N) hιF k 0
  have hmEq : m' = m := zfNat_injective (hm'.symm.trans hm)
  subst hmEq
  rw [hr] at hgF hgInj
  let map : Fin (4 * (k + 1) * 2 ^ 0 * 2 ^ (m' ^ 3)) → Fin r := fun i =>
    have hmem := apply_mem_codomain hgF (eSc i).property
    ⟨(mem_zfNat_nat_iff.mp hmem).choose, (mem_zfNat_nat_iff.mp hmem).choose_spec.1⟩
  have hMapInj : Function.Injective map := by
    intro i₁ i₂ hEq
    have hVal : apply g (eSc i₁).val = apply g (eSc i₂).val := by
      have h1 := (mem_zfNat_nat_iff.mp (apply_mem_codomain hgF (eSc i₁).property)).choose_spec.2
      have h2 := (mem_zfNat_nat_iff.mp (apply_mem_codomain hgF (eSc i₂).property)).choose_spec.2
      rw [h1, h2]
      exact congrArg zfNat (congrArg Fin.val hEq)
    have hDomG : dom g = sacksScale N ι (zfNat.{u} k) ∅ := dom_eq_of_isFunc hgF
    have hp1 := pair_apply_mem (isFunction_of_isFunc hgF) (by rw [hDomG]; exact (eSc i₁).property)
    have hp2 := pair_apply_mem (isFunction_of_isFunc hgF) (by rw [hDomG]; exact (eSc i₂).property)
    have hp2' : ZFSet.pair (eSc i₂).val (apply g (eSc i₁).val) ∈ g := by rw [hVal]; exact hp2
    exact eSc.injective (Subtype.ext (hgInj _ (eSc i₁).property _ (eSc i₂).property _
      (apply_mem_codomain hgF (eSc i₁).property) hp1 hp2'))
  have hLe := Fintype.card_le_of_injective map hMapInj
  simp only [Fintype.card_fin, pow_zero, mul_one] at hLe
  exact hLe

/-- Helper: select `Nraw ∈ funsIn N (ω × ω) ω` giving tail-small start levels `n = Nraw(k, j)`
such that for all `D ≥ n`, `B(c(μ k), n, D)` satisfies `SmallPair N ι k (j + 1) (D, B)`. -/
private theorem select_tailSmall_fn {N : Set ZFSet.{u}} [TransitiveModel N]
    {ι μ c : ZFSet.{u}} (hιN : ι ∈ N)
    (hιF : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} ι)
    (hμN : μ ∈ N) (hμF : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} μ)
    (hc : IsNullCodeIn N c) :
    ∃ Nraw ∈ funsIn N (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u},
      ∀ k j : ℕ, ∃ n : ℕ, apply Nraw (ZFSet.pair (zfNat.{u} k) (zfNat.{u} j)) = zfNat.{u} n ∧
        ∀ (D : ℕ) (_hnD : n ≤ D),
          ∃ S ∈ N,
            (∀ t ∈ S, t ∈ rndLevel (zfNat.{u} D) ∧ t ∉ apply c (apply μ (zfNat.{u} k)) ∧
              ∃ r ∈ rndBinSeqs.{u}, ZFSet.IsFunc (zfNat.{u} n) (zfNat.{u} 2) r ∧ r ⊆ t ∧
                r ∈ apply c (apply μ (zfNat.{u} k))) ∧
            (∀ t ∈ rndBinSeqs.{u}, ZFSet.IsFunc (zfNat.{u} D) (zfNat.{u} 2) t →
              t ∉ apply c (apply μ (zfNat.{u} k)) →
              (∃ r ∈ rndBinSeqs.{u}, ZFSet.IsFunc (zfNat.{u} n) (zfNat.{u} 2) r ∧ r ⊆ t ∧
                r ∈ apply c (apply μ (zfNat.{u} k))) → t ∈ S) ∧
            SmallPair N ι (zfNat.{u} k) (zfNat.{u} (j + 1)) (ZFSet.pair (zfNat.{u} D) S) := by
  have hTrans := TransitiveModel.trans (M := N)
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hPB : powersetIn N rndBinSeqs.{u} ∈ N := powersetIn_mem hB
  have h2 : zfNat.{u} 2 ∈ N := hTrans hW (zfNat_mem_omega 2)
  obtain ⟨hcN, hcF⟩ := (mem_funsIn hW hPB).mp hc.1
  let TailSmall (kj n : ZFSet.{u}) : Prop :=
    ∃ k ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, kj = ZFSet.pair k j ∧
    ∃ mk ∈ ZFSet.omega.{u}, ZFSet.pair k mk ∈ μ ∧
    ∃ Tk ∈ powersetIn N rndBinSeqs.{u}, ZFSet.pair mk Tk ∈ c ∧
      ∀ D ∈ ZFSet.omega.{u}, n ⊆ D →
        ∃ S ∈ powersetIn N rndBinSeqs.{u},
          (∀ t ∈ S, ZFSet.IsFunc D (zfNat.{u} 2) t ∧ t ∉ Tk ∧
            ∃ r ∈ rndBinSeqs.{u}, ZFSet.IsFunc n (zfNat.{u} 2) r ∧ r ⊆ t ∧ r ∈ Tk) ∧
          (∀ t ∈ rndBinSeqs.{u}, (ZFSet.IsFunc D (zfNat.{u} 2) t ∧ t ∉ Tk ∧
            ∃ r ∈ rndBinSeqs.{u}, ZFSet.IsFunc n (zfNat.{u} 2) r ∧ r ⊆ t ∧ r ∈ Tk) → t ∈ S) ∧
          SmallPair N ι k (insert j j) (ZFSet.pair D S)
  have hTailDef : Definable2 N TailSmall := by
    -- Inner vars under `(D, Tk, j, k, n, ω, P(B), B, 2)` (9 vars) + `S, pDS, j1` (3 binders):
    -- 0: j1, 1: pDS, 2: S, 3: D, 4: Tk, 5: j, 6: k, 7: n, 8: ω, 9: P(B), 10: B, 11: 2
    have hInB : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.IsFunc (ρ 4) (ρ 12) (ρ 0) ∧ ρ 0 ∉ ρ 5 ∧
        ∃ r ∈ ρ 11, ZFSet.IsFunc (ρ 8) (ρ 12) r ∧ r ⊆ ρ 0 ∧ r ∈ ρ 5) :=
      (pureDelta0_isFunc 4 12 0).and <| (PureDelta0.mem 0 5).not.and <|
      PureDelta0.bex 11 <| (pureDelta0_isFunc 9 13 0).and <|
        (PureDelta0.subset 0 1).and (PureDelta0.mem 0 6)
    have hInnerD : DefinablePred N (fun ρ =>
        ∃ S ∈ ρ 6, ∃ pDS ∈ N, pDS = ZFSet.pair (ρ 0) S ∧
        ∃ j1 ∈ ρ 5, j1 = insert (ρ 2) (ρ 2) ∧
          (∀ t ∈ S, ZFSet.IsFunc (ρ 0) (ρ 8) t ∧ t ∉ ρ 1 ∧
            ∃ r ∈ ρ 7, ZFSet.IsFunc (ρ 4) (ρ 8) r ∧ r ⊆ t ∧ r ∈ ρ 1) ∧
          (∀ t ∈ ρ 7, (ZFSet.IsFunc (ρ 0) (ρ 8) t ∧ t ∉ ρ 1 ∧
            ∃ r ∈ ρ 7, ZFSet.IsFunc (ρ 4) (ρ 8) r ∧ r ⊆ t ∧ r ∈ ρ 1) → t ∈ S) ∧
          SmallPair N ι (ρ 3) j1 pDS) :=
      DefinablePred.bex hTrans 6 <| DefinablePred.ex <|
        (PureDelta0.isPair 2 1 0).toDefinablePred.and <|
        DefinablePred.bex hTrans 7 <|
        (PureDelta0.isSucc 5 0).toDefinablePred.and <|
        (PureDelta0.ball 2 hInB).toDefinablePred.and <|
        (PureDelta0.ball 10 (hInB.imp (PureDelta0.mem 0 3))).toDefinablePred.and <|
        (definable3_smallPair hιN hιF).reindex (fun | 0 => 6 | 1 => 0 | _ => 1)
    -- Outer vars: `0: kj, 1: n, 2: ω, 3: μ, 4: P(B), 5: c, 6: B, 7: 2`
    -- After `k, j, mk, Tk, D` (5 binders):
    -- 0: D, 1: Tk, 2: mk, 3: j, 4: k, 5: kj, 6: n, 7: ω, 8: μ, 9: P(B), 10: c, 11: B, 12: 2
    have hForm :=
      DefinablePred.bex hTrans 2 <| DefinablePred.bex hTrans 3 <|
        (PureDelta0.isPair 1 0 2).toDefinablePred.and <|
        DefinablePred.bex hTrans 4 <| (PureDelta0.pair_mem 2 0 6).toDefinablePred.and <|
        DefinablePred.bex hTrans 7 <| (PureDelta0.pair_mem 1 0 9).toDefinablePred.and <|
        DefinablePred.ball hTrans 6 <| (PureDelta0.subset 6 0).toDefinablePred.imp <|
        hInnerD.reindex (fun
          | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 4 | 4 => 6
          | 5 => 7 | 6 => 9 | 7 => 11 | _ => 12)
    refine ((((((hForm.reindex
      (fun | 0 => 6 | 1 => 7 | 2 => 0 | 3 => 1 | 4 => 2 | 5 => 3 | 6 => 4 | _ => 5)).spec
      hW).spec hμN).spec hPB).spec hcN).spec hB).spec h2 |>.of_iff fun ρ _ => ?_
    simp only [TailSmall, Function.comp_apply, envCons_zero, envCons_succ]
    refine exists_congr fun k => and_congr_right fun _ =>
      exists_congr fun j => and_congr_right fun hjW => and_congr_right fun _ =>
      exists_congr fun mk => and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun Tk => and_congr_right fun _ => and_congr_right fun _ =>
      forall_congr' fun D => imp_congr_right fun hDW => imp_congr_right fun _ =>
      exists_congr fun S => and_congr_right fun hSP => ?_
    have hSM := ((mem_powersetIn hB).mp hSP).1
    exact ⟨fun ⟨_, _, rfl, _, _, rfl, h1, h2', hSm⟩ => ⟨h1, h2', hSm⟩,
      fun ⟨h1, h2', hSm⟩ => ⟨ZFSet.pair D S, pair_mem (hTrans hW hDW) hSM, rfl,
        insert j j, ZFSet.omega_succ hjW, rfl, h1, h2', hSm⟩⟩
  obtain ⟨Nraw, hNrawN, hNrawF, hNrawSpec⟩ := exists_selector_of_definable (M := N)
    (prod_mem hW hW) hW hTailDef fun kj hkj => by
    obtain ⟨k, hkW, j, hjW, rfl⟩ := ZFSet.mem_prod.mp hkj
    obtain ⟨k', rfl⟩ := mem_omega_iff.mp hkW
    obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjW
    obtain ⟨mk, hmk⟩ := mem_omega_iff.mp (apply_mem_codomain hμF hkW)
    obtain ⟨idx1, hidx1⟩ := mem_omega_iff.mp (apply_mem_codomain hιF
      (ZFSet.pair_mem_prod.mpr ⟨hkW, zfNat_mem_omega (j' + 1)⟩))
    let K := 4 * (k' + 1) * 2 ^ (j' + 1) * 2 ^ (idx1 ^ 3)
    obtain ⟨n0, _, hn0Spec⟩ := exists_tail_small_level (hc.2 mk).1.1 (j' + 1) K
    refine ⟨zfNat.{u} n0, zfNat_mem_omega n0, zfNat.{u} k', hkW, zfNat.{u} j', hjW, rfl,
      zfNat.{u} mk, zfNat_mem_omega mk, hmk ▸ pair_apply_mem (isFunction_of_isFunc hμF)
        (dom_eq_of_isFunc hμF ▸ hkW),
      apply c (zfNat.{u} mk), apply_mem_codomain hcF (zfNat_mem_omega mk),
      pair_apply_mem (isFunction_of_isFunc hcF) (dom_eq_of_isFunc hcF ▸ zfNat_mem_omega mk),
      fun D hDW hnD => ?_⟩
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hDW
    have hn0LeD : n0 ≤ d := by
      by_contra hlt; push Not at hlt; exact ZFSet.mem_irrefl _ (hnD (zfNat_mem_iff.mpr hlt))
    classical
    let B := Finset.univ.filter fun f : Fin d → Bool =>
      binSeqOfFin.{u} d f ∉ apply c (zfNat.{u} mk) ∧
        binSeqOfFin.{u} n0 (fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hn0LeD⟩) ∈
          apply c (zfNat.{u} mk)
    obtain ⟨hSM, _, hSMem⟩ := finset_to_finLevelPairs (N := N) d B
    have hSPow : ZFSet.sUnion (ZFSet.range fun f : B => ({binSeqOfFin.{u} d f.val} : ZFSet.{u})) ∈
        powersetIn N rndBinSeqs.{u} :=
      (mem_powersetIn hB).mpr ⟨hSM, fun t ht => let ⟨f, _, hf⟩ := (hSMem t).mp ht
        hf ▸ binSeqOfFin_mem_rndBinSeqs d f⟩
    refine ⟨_, hSPow, fun t ht => ?_, fun t _ ⟨htF, hnt, r, _, hrF, hrt, hrT⟩ => ?_,
      (smallPair_iff_card hιF k' (j' + 1) d B hSMem hSM hidx1).mpr (hn0Spec d hn0LeD)⟩
    · obtain ⟨f, hfB, rfl⟩ := (hSMem t).mp ht
      obtain ⟨hnt, hpre⟩ := (Finset.mem_filter.mp hfB).2
      refine ⟨(mem_rndLevel (zfNat_mem_omega d)).mp (binSeqOfFin_mem_rndLevel d f), hnt,
        binSeqOfFin.{u} n0 (fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hn0LeD⟩),
        binSeqOfFin_mem_rndBinSeqs n0 _,
        (mem_rndLevel (zfNat_mem_omega n0)).mp (binSeqOfFin_mem_rndLevel n0 _),
        (binSeqOfFin_subset_iff hn0LeD _ f).mpr (fun _ => rfl), hpre⟩
    · obtain ⟨f, rfl⟩ :=
        exists_binSeqOfFin_of_mem_rndLevel ((mem_rndLevel (zfNat_mem_omega d)).mpr htF)
      obtain ⟨fr, rfl⟩ :=
        exists_binSeqOfFin_of_mem_rndLevel ((mem_rndLevel (zfNat_mem_omega n0)).mpr hrF)
      have hFrEq : fr = fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hn0LeD⟩ :=
        funext fun i => (binSeqOfFin_subset_iff hn0LeD fr f).mp hrt i
      rw [hFrEq] at hrT
      exact (hSMem _).mpr ⟨f, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hnt, hrT⟩, rfl⟩
  refine ⟨Nraw, (mem_funsIn (prod_mem hW hW) hW).mpr ⟨hNrawN, hNrawF⟩, fun k j => ?_⟩
  have hkj := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega j⟩
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (apply_mem_codomain hNrawF hkj)
  refine ⟨n, hn, fun D hnD => ?_⟩
  obtain ⟨k2, _, j2, _, hEq, mk, _, hpmk, Tk, _, hpTk, hAllD⟩ := hNrawSpec _ hkj
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have hmkEq : mk = apply μ (zfNat.{u} k) := (apply_eq_of_mem (isFunction_of_isFunc hμF) hpmk).symm
  have hTkEq : Tk = apply c (apply μ (zfNat.{u} k)) :=
    hmkEq ▸ (apply_eq_of_mem (isFunction_of_isFunc hcF) hpTk).symm
  subst hTkEq
  obtain ⟨S, hSP, h1, h2', hSm⟩ := hAllD (zfNat.{u} D) (zfNat_mem_omega D)
    (hn ▸ zfNat_subset_of_le' hnD)
  rw [hn] at h1 h2'
  exact ⟨S, ((mem_powersetIn hB).mp hSP).1,
    fun t ht => let ⟨hF, hnt, hr⟩ := h1 t ht
      ⟨(mem_rndLevel (zfNat_mem_omega D)).mpr hF, hnt, hr⟩,
    fun t htB htF hnt hr => h2' t htB ⟨htF, hnt, hr⟩, hSm⟩

/-- Helper: verify `SmallPair` for a slice `S = B(c(μ k), d0, d1)` built from `μ` and `Nraw`. -/
private theorem slice_satisfies_smallPair {N : Set ZFSet.{u}} [TransitiveModel N]
    {ι μ c : ZFSet.{u}}
    (hιF : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} ι)
    (hμF : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} μ)
    (hμBnd : ∀ k m : ℕ, apply ι (ZFSet.pair (zfNat.{u} k) ∅) = zfNat.{u} m →
      ∃ r : ℕ, apply μ (zfNat.{u} k) = zfNat.{u} r ∧ 4 * (k + 1) * 2 ^ (m ^ 3) ≤ r)
    (hc : IsNullCodeIn N c) {nrawN : ℕ → ℕ → ℕ}
    (hTailN : ∀ k j D : ℕ, nrawN k j ≤ D →
      ∃ S' ∈ N,
        (∀ t ∈ S', t ∈ rndLevel (zfNat.{u} D) ∧ t ∉ apply c (apply μ (zfNat.{u} k)) ∧
          ∃ r ∈ rndBinSeqs.{u}, ZFSet.IsFunc (zfNat.{u} (nrawN k j)) (zfNat.{u} 2) r ∧ r ⊆ t ∧
            r ∈ apply c (apply μ (zfNat.{u} k))) ∧
        (∀ t ∈ rndBinSeqs.{u}, ZFSet.IsFunc (zfNat.{u} D) (zfNat.{u} 2) t →
          t ∉ apply c (apply μ (zfNat.{u} k)) →
          (∃ r ∈ rndBinSeqs.{u}, ZFSet.IsFunc (zfNat.{u} (nrawN k j)) (zfNat.{u} 2) r ∧ r ⊆ t ∧
            r ∈ apply c (apply μ (zfNat.{u} k))) → t ∈ S') ∧
        SmallPair N ι (zfNat.{u} k) (zfNat.{u} (j + 1)) (ZFSet.pair (zfNat.{u} D) S'))
    {k j d0 d1 : ℕ} (hd0Le1 : d0 ≤ d1)
    (hd0Case : (j = 0 ∧ d0 = 0) ∨ ∃ r, j = r + 1 ∧ nrawN k r ≤ d0)
    {S : ZFSet.{u}} (hSM : S ∈ N)
    (hS1 : ∀ t ∈ S, ZFSet.IsFunc (zfNat.{u} d1) (zfNat.{u} 2) t ∧
      t ∉ apply c (apply μ (zfNat.{u} k)) ∧
      ∃ r ∈ rndBinSeqs.{u}, ZFSet.IsFunc (zfNat.{u} d0) (zfNat.{u} 2) r ∧ r ⊆ t ∧
        r ∈ apply c (apply μ (zfNat.{u} k)))
    (hS2 : ∀ t ∈ rndBinSeqs.{u}, ZFSet.IsFunc (zfNat.{u} d1) (zfNat.{u} 2) t →
      t ∉ apply c (apply μ (zfNat.{u} k)) →
      (∃ r ∈ rndBinSeqs.{u}, ZFSet.IsFunc (zfNat.{u} d0) (zfNat.{u} 2) r ∧ r ⊆ t ∧
        r ∈ apply c (apply μ (zfNat.{u} k))) → t ∈ S) :
    SmallPair N ι (zfNat.{u} k) (zfNat.{u} j) (ZFSet.pair (zfNat.{u} d1) S) := by
  classical
  let B := Finset.univ.filter fun f : Fin d1 → Bool =>
    binSeqOfFin.{u} d1 f ∉ apply c (apply μ (zfNat.{u} k)) ∧
      binSeqOfFin.{u} d0 (fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hd0Le1⟩) ∈
        apply c (apply μ (zfNat.{u} k))
  have hSMem : ∀ t, t ∈ S ↔ ∃ f ∈ B, t = binSeqOfFin.{u} d1 f := by
    intro t; constructor
    · intro ht
      obtain ⟨htF, hnt, r, _, hrF, hrt, hrT⟩ := hS1 t ht
      obtain ⟨f, rfl⟩ :=
        exists_binSeqOfFin_of_mem_rndLevel ((mem_rndLevel (zfNat_mem_omega d1)).mpr htF)
      obtain ⟨fr, rfl⟩ :=
        exists_binSeqOfFin_of_mem_rndLevel ((mem_rndLevel (zfNat_mem_omega d0)).mpr hrF)
      have hFrEq : fr = fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hd0Le1⟩ :=
        funext fun i => (binSeqOfFin_subset_iff hd0Le1 fr f).mp hrt i
      exact ⟨f, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hnt, hFrEq ▸ hrT⟩, rfl⟩
    · rintro ⟨f, hfB, rfl⟩
      obtain ⟨hnt, hpre⟩ := (Finset.mem_filter.mp hfB).2
      exact hS2 _ (binSeqOfFin_mem_rndBinSeqs d1 f)
        ((mem_rndLevel (zfNat_mem_omega d1)).mp (binSeqOfFin_mem_rndLevel d1 f)) hnt
        ⟨binSeqOfFin.{u} d0 _, binSeqOfFin_mem_rndBinSeqs d0 _,
          (mem_rndLevel (zfNat_mem_omega d0)).mp (binSeqOfFin_mem_rndLevel d0 _),
          (binSeqOfFin_subset_iff hd0Le1 _ f).mpr (fun _ => rfl), hpre⟩
  have hkj := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega j⟩
  obtain ⟨idx, hidx⟩ := mem_omega_iff.mp (apply_mem_codomain hιF hkj)
  rw [smallPair_iff_card hιF k j d1 B hSMem hSM hidx]
  rcases hd0Case with ⟨rfl, rfl⟩ | ⟨r, rfl, hnLeD0⟩
  · obtain ⟨μk, hμk, hμGe⟩ := hμBnd k idx hidx
    have hDens := (hc.2 μk).2 d1
    have hCardB : B.card ≤ 2 ^ d1 - (cantorLevelSet (apply c (zfNat.{u} μk)) d1).card := by
      have hEq := card_newMiss_eq (hc.2 μk).1.1 (Nat.zero_le d1)
      have hBEq : B.card = (Finset.univ.filter fun f : Fin d1 → Bool =>
          binSeqOfFin.{u} d1 f ∉ apply c (zfNat.{u} μk) ∧
            binSeqOfFin.{u} 0 (fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt (Nat.zero_le d1)⟩) ∈
              apply c (zfNat.{u} μk)).card := by
        congr 1; ext f; simp [B, hμk]
      rw [hBEq]; omega
    have hSubDens : (μk + 1) * (2 ^ d1 - (cantorLevelSet (apply c (zfNat.{u} μk)) d1).card) ≤
        2 ^ d1 := by
      have hLe : (cantorLevelSet (apply c (zfNat.{u} μk)) d1).card ≤ 2 ^ d1 := by
        have := Finset.card_le_univ (cantorLevelSet (apply c (zfNat.{u} μk)) d1)
        simpa [Fintype.card_pi, Fintype.card_bool] using this
      zify [hLe] at hDens ⊢; nlinarith
    have h1 : 4 * (k + 1) * 2 ^ 0 * 2 ^ (idx ^ 3) ≤ μk + 1 := by
      simp only [pow_zero, mul_one]; omega
    exact (Nat.mul_le_mul h1 hCardB).trans hSubDens
  · obtain ⟨S', hS'N, hS'1, hS'2, hSm'⟩ := hTailN k r d1 (hnLeD0.trans hd0Le1)
    let B' := Finset.univ.filter fun f : Fin d1 → Bool =>
      binSeqOfFin.{u} d1 f ∉ apply c (apply μ (zfNat.{u} k)) ∧
        binSeqOfFin.{u} (nrawN k r)
          (fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt (hnLeD0.trans hd0Le1)⟩) ∈
          apply c (apply μ (zfNat.{u} k))
    have hS'Mem : ∀ t, t ∈ S' ↔ ∃ f ∈ B', t = binSeqOfFin.{u} d1 f := by
      intro t; constructor
      · intro ht
        obtain ⟨htL, hnt, u, _, huF, hut, huT⟩ := hS'1 t ht
        obtain ⟨f, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel htL
        obtain ⟨fu, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel
          ((mem_rndLevel (zfNat_mem_omega (nrawN k r))).mpr huF)
        have hFuEq : fu = fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt (hnLeD0.trans hd0Le1)⟩ :=
          funext fun i => (binSeqOfFin_subset_iff (hnLeD0.trans hd0Le1) fu f).mp hut i
        exact ⟨f, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hnt, hFuEq ▸ huT⟩, rfl⟩
      · rintro ⟨f, hfB', rfl⟩
        obtain ⟨hnt, hpre⟩ := (Finset.mem_filter.mp hfB').2
        exact hS'2 _ (binSeqOfFin_mem_rndBinSeqs d1 f)
          ((mem_rndLevel (zfNat_mem_omega d1)).mp (binSeqOfFin_mem_rndLevel d1 f)) hnt
          ⟨binSeqOfFin.{u} (nrawN k r) _, binSeqOfFin_mem_rndBinSeqs (nrawN k r) _,
            (mem_rndLevel (zfNat_mem_omega (nrawN k r))).mp (binSeqOfFin_mem_rndLevel _ _),
            (binSeqOfFin_subset_iff (hnLeD0.trans hd0Le1) _ f).mpr (fun _ => rfl), hpre⟩
    have hCardB' := (smallPair_iff_card hιF k (r + 1) d1 B' hS'Mem hS'N hidx).mp hSm'
    have hBSub : B ⊆ B' := by
      intro f hf
      obtain ⟨hnt, hpre⟩ := (Finset.mem_filter.mp hf).2
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, hnt, ?_⟩
      obtain ⟨μk, hμk⟩ := mem_omega_iff.mp (apply_mem_codomain hμF (zfNat_mem_omega k))
      rw [hμk] at hpre ⊢
      have hEqR : binSeqOfFin.{u} (nrawN k r)
            (fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt (hnLeD0.trans hd0Le1)⟩) =
          restrict (binSeqOfFin.{u} d0 (fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hd0Le1⟩))
            (zfNat.{u} (nrawN k r)) := by
        refine ZFSet.ext fun pr => ?_; rw [mem_restrict]
        constructor
        · intro hpr; obtain ⟨_, i, rfl⟩ := ZFSet.mem_sep.mp hpr
          exact ⟨(pair_mem_binSeqOfFin_iff d0 _
              ⟨i.val, Nat.lt_of_lt_of_le i.isLt hnLeD0⟩ _).mpr rfl,
            zfNat.{u} i.val, zfNat_mem_iff.mpr i.isLt, _, rfl⟩
        · rintro ⟨hpr0, a, ha, b, rfl⟩
          obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp ha
          have hb := (pair_mem_binSeqOfFin_iff d0 _ ⟨i, Nat.lt_of_lt_of_le hi hnLeD0⟩ b).mp hpr0
          exact (pair_mem_binSeqOfFin_iff (nrawN k r) _ ⟨i, hi⟩ b).mpr hb
      rw [hEqR]
      exact (hc.2 μk).1.1.2 _ hpre (zfNat.{u} (nrawN k r)) (zfNat_mem_omega _)
        (dom_binSeqOfFin d0 _ ▸ zfNat_subset_of_le' hnLeD0)
    exact (Nat.mul_le_mul_left _ (Finset.card_le_card hBSub)).trans hCardB'

/-- Helper: definability of the monotone level relation `MkLevel Nraw k j m`. -/
private theorem definable3_mkLevel {N : Set ZFSet.{u}} [TransitiveModel N] {Nraw : ZFSet.{u}}
    (hNrawN : Nraw ∈ N) :
    Definable3 N (fun k j m =>
      (j = ∅ ∧ m = ∅) ∨
      (j ≠ ∅ ∧ (∀ x ∈ m, x ∈ j ∨ ∃ i ∈ j, ∃ v ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair k i) v ∈ Nraw ∧ x ∈ v) ∧
        (∀ x ∈ j, x ∈ m) ∧
        (∀ i ∈ j, ∀ v ∈ ZFSet.omega.{u},
          ZFSet.pair (ZFSet.pair k i) v ∈ Nraw → ∀ x ∈ v, x ∈ m))) := by
  have hTrans := TransitiveModel.trans (M := N)
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hZ := ((PureDelta0.eq 1 5).and (PureDelta0.eq 2 5)).toDefinablePred (M := N)
  have hNZ1 : DefinablePred N (fun ρ =>
      ∀ x ∈ ρ 2, x ∈ ρ 1 ∨ ∃ i ∈ ρ 1, ∃ v ∈ ρ 3, ∃ ki ∈ N, ki = ZFSet.pair (ρ 0) i ∧
        ZFSet.pair ki v ∈ ρ 4 ∧ x ∈ v) :=
    DefinablePred.ball hTrans 2 <| (PureDelta0.mem 0 2).toDefinablePred.or <|
    DefinablePred.bex hTrans 2 <| DefinablePred.bex hTrans 5 <| DefinablePred.ex <|
      (PureDelta0.isPair 4 2 0).toDefinablePred.and <|
      (PureDelta0.pair_mem 0 1 8).toDefinablePred.and (PureDelta0.mem 3 1).toDefinablePred
  have hNZ2_inner : DefinablePred N (fun ρ =>
      ∀ ki ∈ N, ki = ZFSet.pair (ρ 2) (ρ 1) → ZFSet.pair ki (ρ 0) ∈ ρ 6 →
        ∀ x ∈ ρ 0, x ∈ ρ 4) :=
    ((DefinablePred.ex <|
      (PureDelta0.isPair 3 2 0).toDefinablePred.and <|
      (PureDelta0.pair_mem 0 1 7).toDefinablePred.and <|
      (PureDelta0.ball 1 (PureDelta0.mem 0 6)).toDefinablePred.not).not).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, not_exists, not_and, not_not]
  have hNZ2 := DefinablePred.ball hTrans 1 <| DefinablePred.ball hTrans 4 hNZ2_inner
  have hNZ := (PureDelta0.eq 1 5).toDefinablePred.not.and <|
    hNZ1.and <| (PureDelta0.subset 1 2).toDefinablePred.and hNZ2
  refine (((((hZ.or hNZ).reindex (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 0 | 4 => 1 | _ => 2)).spec
    hW).spec hNrawN).spec (empty_mem N)).of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine or_congr Iff.rfl (and_congr_right fun _ => and_congr (forall_congr' fun x =>
    imp_congr_right fun _ => or_congr Iff.rfl (exists_congr fun i =>
    and_congr_right fun hi => exists_congr fun v => and_congr_right fun _ => ?_))
    (and_congr_right fun _ => forall_congr' fun i => imp_congr_right fun hi =>
      forall_congr' fun v => imp_congr_right fun _ => ?_))
  · exact ⟨fun ⟨_, _, hki, hp, hx⟩ => ⟨hki ▸ hp, hx⟩, fun ⟨hp, hx⟩ =>
      ⟨ZFSet.pair (ρ 0) i, pair_mem (hρ 0) (hTrans (hρ 1) hi), rfl, hp, hx⟩⟩
  · exact ⟨fun h hp => h (ZFSet.pair (ρ 0) i) (pair_mem (hρ 0) (hTrans (hρ 1) hi)) rfl hp,
      fun h _ _ hki hp => h (hki ▸ hp)⟩

/-- Helper: definability of the slicing selector predicate `FSpec`. -/
private theorem definable2_slicingSpec {N : Set ZFSet.{u}} [TransitiveModel N]
    {ι μ c Nraw : ZFSet.{u}} (hιN : ι ∈ N) (hμN : μ ∈ N) (hcN : c ∈ N) (hNrawN : Nraw ∈ N) :
    let MkLevel (k j m : ZFSet.{u}) : Prop :=
      (j = ∅ ∧ m = ∅) ∨
      (j ≠ ∅ ∧ (∀ x ∈ m, x ∈ j ∨ ∃ i ∈ j, ∃ v ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair k i) v ∈ Nraw ∧ x ∈ v) ∧
        (∀ x ∈ j, x ∈ m) ∧
        (∀ i ∈ j, ∀ v ∈ ZFSet.omega.{u},
          ZFSet.pair (ZFSet.pair k i) v ∈ Nraw → ∀ x ∈ v, x ∈ m))
    Definable2 N (fun idx p =>
      (¬ ∃ k ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair k j) idx ∈ ι) ∧
        p = ZFSet.pair ∅ ∅ ∨
      ∃ k ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair k j) idx ∈ ι ∧
      ∃ mk ∈ ZFSet.omega.{u}, ZFSet.pair k mk ∈ μ ∧
      ∃ Tk ∈ powersetIn N rndBinSeqs.{u}, ZFSet.pair mk Tk ∈ c ∧
      ∃ m0 ∈ ZFSet.omega.{u}, MkLevel k j m0 ∧
      ∃ m1 ∈ ZFSet.omega.{u}, MkLevel k (insert j j) m1 ∧
      ∃ S ∈ powersetIn N rndBinSeqs.{u}, p = ZFSet.pair m1 S ∧
        (∀ t ∈ S, ZFSet.IsFunc m1 (zfNat.{u} 2) t ∧ t ∉ Tk ∧
          ∃ r ∈ rndBinSeqs.{u}, ZFSet.IsFunc m0 (zfNat.{u} 2) r ∧ r ⊆ t ∧ r ∈ Tk) ∧
        (∀ t ∈ rndBinSeqs.{u}, ZFSet.IsFunc m1 (zfNat.{u} 2) t → t ∉ Tk →
          (∃ r ∈ rndBinSeqs.{u}, ZFSet.IsFunc m0 (zfNat.{u} 2) r ∧ r ⊆ t ∧ r ∈ Tk) → t ∈ S)) := by
  have hTrans := TransitiveModel.trans (M := N)
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hPB : powersetIn N rndBinSeqs.{u} ∈ N := powersetIn_mem hB
  have h2 : zfNat.{u} 2 ∈ N := hTrans hW (zfNat_mem_omega 2)
  have hMkDef := definable3_mkLevel hNrawN
  have hInRan : DefinablePred N (fun ρ =>
      ∃ k ∈ ρ 2, ∃ j ∈ ρ 2, ∃ kj ∈ N, kj = ZFSet.pair k j ∧ ZFSet.pair kj (ρ 0) ∈ ρ 3) :=
    DefinablePred.bex hTrans 2 <| DefinablePred.bex hTrans 3 <| DefinablePred.ex <|
      (PureDelta0.isPair 2 1 0).toDefinablePred.and (PureDelta0.pair_mem 0 3 6).toDefinablePred
  have hBranch1 := hInRan.not.and (PureDelta0.isPair 9 9 1).toDefinablePred
  have hInS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.IsFunc (ρ 2) (ρ 18) (ρ 0) ∧ ρ 0 ∉ ρ 5 ∧
      ∃ r ∈ ρ 17, ZFSet.IsFunc (ρ 4) (ρ 18) r ∧ r ⊆ ρ 0 ∧ r ∈ ρ 5) :=
    (pureDelta0_isFunc 2 18 0).and <| (PureDelta0.mem 0 5).not.and <|
    PureDelta0.bex 17 <| (pureDelta0_isFunc 5 19 0).and <|
      (PureDelta0.subset 0 1).and (PureDelta0.mem 0 6)
  have hBranch2 :=
    DefinablePred.bex hTrans 2 <| DefinablePred.bex hTrans 3 <| DefinablePred.ex <|
    (PureDelta0.isPair 2 1 0).toDefinablePred.and <|
    (PureDelta0.pair_mem 0 3 6).toDefinablePred.and <|
    DefinablePred.bex hTrans 5 <| (PureDelta0.pair_mem 3 0 8).toDefinablePred.and <|
    DefinablePred.bex hTrans 9 <| (PureDelta0.pair_mem 1 0 11).toDefinablePred.and <|
    DefinablePred.bex hTrans 7 <| (hMkDef.reindex (fun | 0 => 5 | 1 => 4 | _ => 0)).and <|
    DefinablePred.bex hTrans 8 <| (PureDelta0.isSucc 5 0).toDefinablePred.and <|
    DefinablePred.bex hTrans 9 <| (hMkDef.reindex (fun | 0 => 7 | 1 => 1 | _ => 0)).and <|
    DefinablePred.bex hTrans 13 <| (PureDelta0.isPair 1 0 10).toDefinablePred.and <|
    (PureDelta0.ball 0 hInS).toDefinablePred.and <|
    (PureDelta0.ball 16 (hInS.imp (PureDelta0.mem 0 1))).toDefinablePred
  refine (((((((((hBranch1.or hBranch2).reindex
    (fun | 0 => 8 | 1 => 9 | 2 => 0 | 3 => 1 | 4 => 2 | 5 => 3 | 6 => 4 | 7 => 5 | 8 => 6
         | _ => 7)).spec hW).spec hιN).spec hμN).spec hPB).spec hcN).spec
    hB).spec h2).spec (empty_mem N) |>.of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine or_congr (and_congr_left fun _ => not_congr (exists_congr fun k =>
    and_congr_right fun hk => exists_congr fun j => and_congr_right fun hj =>
      ⟨fun ⟨_, _, hEq, hp⟩ => hEq ▸ hp, fun hp =>
        ⟨ZFSet.pair k j, pair_mem (hTrans hW hk) (hTrans hW hj), rfl, hp⟩⟩)) ?_
  refine exists_congr fun k => and_congr_right fun hk =>
    exists_congr fun j => and_congr_right fun hj => ?_
  constructor
  · rintro ⟨_, _, rfl, hp, mk, hmk, hpmk, Tk, hTk, hpTk, m0, hm0, hMk0, _, _, rfl,
      m1, hm1, hMk1, S, hSP, hpS, h1, h2'⟩
    exact ⟨hp, mk, hmk, hpmk, Tk, hTk, hpTk, m0, hm0, hMk0, m1, hm1, hMk1, S, hSP, hpS,
      h1, fun t htB htF hnt hr => h2' t htB ⟨htF, hnt, hr⟩⟩
  · rintro ⟨hp, mk, hmk, hpmk, Tk, hTk, hpTk, m0, hm0, hMk0, m1, hm1, hMk1, S, hSP, hpS, h1, h2'⟩
    exact ⟨ZFSet.pair k j, pair_mem (hTrans hW hk) (hTrans hW hj), rfl, hp, mk, hmk, hpmk,
      Tk, hTk, hpTk, m0, hm0, hMk0, insert j j, ZFSet.omega_succ hj, rfl, m1, hm1, hMk1,
      S, hSP, hpS, h1, fun t htB ⟨htF, hnt, hr⟩ => h2' t htB htF hnt hr⟩

/-- Helper: given `c` (a `G_δ` null code in `N`) and ground-model `ι, μ ∈ M_cls ⊆ N`, build
`F ∈ funsIn N ω (finLevelPairs M_cls)` slicing `c(μ k)` into small level pairs along a monotone
sequence `Mseq k` (`Mseq k 0 = 0`, `j ≤ Mseq k j`). -/
private theorem exists_nullCode_slicing_fn {M_cls N : Set ZFSet.{u}} [TransitiveModel M_cls]
    [TransitiveModel N] (hSub : M_cls ⊆ N) {ι μ c : ZFSet.{u}}
    (hιM : ι ∈ M_cls)
    (hιF : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} ι)
    (hιInj : IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} ι)
    (hμM : μ ∈ M_cls) (hμF : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} μ)
    (hμBnd : ∀ k m : ℕ, apply ι (ZFSet.pair (zfNat.{u} k) ∅) = zfNat.{u} m →
      ∃ r : ℕ, apply μ (zfNat.{u} k) = zfNat.{u} r ∧ 4 * (k + 1) * 2 ^ (m ^ 3) ≤ r)
    (hc : IsNullCodeIn N c) :
    ∃ F ∈ funsIn N ZFSet.omega.{u} (finLevelPairs M_cls),
      ∀ k : ℕ, ∃ Mseq : ℕ → ℕ, Mseq 0 = 0 ∧ (∀ j, Mseq j ≤ Mseq (j + 1)) ∧ (∀ j, j ≤ Mseq j) ∧
        ∀ j : ℕ, ∃ S ∈ N,
          apply F (apply ι (ZFSet.pair (zfNat.{u} k) (zfNat.{u} j))) =
            ZFSet.pair (zfNat.{u} (Mseq (j + 1))) S ∧
          SmallPair N ι (zfNat.{u} k) (zfNat.{u} j)
            (ZFSet.pair (zfNat.{u} (Mseq (j + 1))) S) ∧
          ∀ t ∈ rndLevel (zfNat.{u} (Mseq (j + 1))),
            t ∉ apply c (apply μ (zfNat.{u} k)) →
            restrict t (zfNat.{u} (Mseq j)) ∈ apply c (apply μ (zfNat.{u} k)) → t ∈ S := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hPB : powersetIn N rndBinSeqs.{u} ∈ N := powersetIn_mem hB
  obtain ⟨hcN, hcF⟩ := (mem_funsIn hW hPB).mp hc.1
  obtain ⟨Nraw, hNrawFuns, hNrawSpec⟩ := select_tailSmall_fn (hSub hιM) hιF (hSub hμM) hμF hc
  obtain ⟨hNrawN, hNrawF⟩ := (mem_funsIn (prod_mem hW hW) hW).mp hNrawFuns
  choose nrawN hnrawN hTailN using hNrawSpec
  let MkLevel (k j m : ZFSet.{u}) : Prop :=
    (j = ∅ ∧ m = ∅) ∨
    (j ≠ ∅ ∧ (∀ x ∈ m, x ∈ j ∨ ∃ i ∈ j, ∃ v ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair k i) v ∈ Nraw ∧ x ∈ v) ∧
      (∀ x ∈ j, x ∈ m) ∧
      (∀ i ∈ j, ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair k i) v ∈ Nraw → ∀ x ∈ v, x ∈ m))
  let FSpec (idx p : ZFSet.{u}) : Prop :=
    (¬ ∃ k ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair k j) idx ∈ ι) ∧
      p = ZFSet.pair ∅ ∅ ∨
    ∃ k ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair k j) idx ∈ ι ∧
    ∃ mk ∈ ZFSet.omega.{u}, ZFSet.pair k mk ∈ μ ∧
    ∃ Tk ∈ powersetIn N rndBinSeqs.{u}, ZFSet.pair mk Tk ∈ c ∧
    ∃ m0 ∈ ZFSet.omega.{u}, MkLevel k j m0 ∧
    ∃ m1 ∈ ZFSet.omega.{u}, MkLevel k (insert j j) m1 ∧
    ∃ S ∈ powersetIn N rndBinSeqs.{u}, p = ZFSet.pair m1 S ∧
      (∀ t ∈ S, ZFSet.IsFunc m1 (zfNat.{u} 2) t ∧ t ∉ Tk ∧
        ∃ r ∈ rndBinSeqs.{u}, ZFSet.IsFunc m0 (zfNat.{u} 2) r ∧ r ⊆ t ∧ r ∈ Tk) ∧
      (∀ t ∈ rndBinSeqs.{u}, ZFSet.IsFunc m1 (zfNat.{u} 2) t → t ∉ Tk →
        (∃ r ∈ rndBinSeqs.{u}, ZFSet.IsFunc m0 (zfNat.{u} 2) r ∧ r ⊆ t ∧ r ∈ Tk) → t ∈ S)
  have hFSpecDef : Definable2 N FSpec :=
    definable2_slicingSpec (hSub hιM) (hSub hμM) hcN hNrawN
  let Mseq : ℕ → ℕ → ℕ := fun k j =>
    match j with
    | 0 => 0
    | r + 1 => max (r + 1) ((Finset.range (r + 1)).sup (fun i => nrawN k i))
  have hMkLevelSpec : ∀ k j : ℕ, MkLevel (zfNat.{u} k) (zfNat.{u} j) (zfNat.{u} (Mseq k j)) := by
    intro k j; rcases j with _ | r
    · exact Or.inl ⟨rfl, rfl⟩
    · refine Or.inr ⟨fun h => ZFSet.notMem_empty (zfNat.{u} r) (h ▸ ZFSet.mem_insert _ _),
        fun x hx => ?_, fun x hx => zfNat_subset_of_le' (le_max_left _ _) hx,
        fun i hi v _ hpv x hx => ?_⟩
      · obtain ⟨a, haLt, rfl⟩ := mem_zfNat_nat_iff.mp hx
        rcases lt_or_ge a (r + 1) with hlt | hge
        · exact Or.inl (zfNat_mem_iff.mpr hlt)
        · have hLtSup : a < (Finset.range (r + 1)).sup (fun i => nrawN k i) := by
            dsimp only [Mseq] at haLt; omega
          obtain ⟨i, hiR, hiLt⟩ : ∃ i ∈ Finset.range (r + 1), a < nrawN k i := by
            by_contra hAll; push Not at hAll
            have hSupLe : (Finset.range (r + 1)).sup (fun i => nrawN k i) ≤ a :=
              Finset.sup_le fun i hi => hAll i hi
            omega
          exact Or.inr ⟨zfNat.{u} i, zfNat_mem_iff.mpr (Finset.mem_range.mp hiR),
            zfNat.{u} (nrawN k i), zfNat_mem_omega _,
            hnrawN k i ▸ pair_apply_mem (isFunction_of_isFunc hNrawF)
              (dom_eq_of_isFunc hNrawF ▸ ZFSet.pair_mem_prod.mpr
                ⟨zfNat_mem_omega k, zfNat_mem_omega i⟩),
            zfNat_mem_iff.mpr hiLt⟩
      · obtain ⟨i', hi'Lt, rfl⟩ := mem_zfNat_nat_iff.mp hi
        have hvEq : v = zfNat.{u} (nrawN k i') :=
          (apply_eq_of_mem (isFunction_of_isFunc hNrawF) hpv).symm.trans (hnrawN k i')
        rw [hvEq] at hx
        exact zfNat_subset_of_le'
          ((Finset.le_sup (f := fun i => nrawN k i) (Finset.mem_range.mpr hi'Lt)).trans
            (le_max_right _ _)) hx
  have hMkLevelUniq : ∀ k j m : ZFSet.{u}, MkLevel k j m → ∀ m' : ZFSet.{u}, MkLevel k j m' →
      m = m' := by
    intro k j m hm m' hm'
    rcases hm with ⟨rfl, rfl⟩ | ⟨hjNe, hm1, hm2, hm3⟩
    · rcases hm' with ⟨_, rfl⟩ | ⟨h, _⟩
      · rfl
      · exact (h rfl).elim
    · rcases hm' with ⟨rfl, _⟩ | ⟨_, hm1', hm2', hm3'⟩
      · exact (hjNe rfl).elim
      · exact ZFSet.ext fun x =>
          ⟨fun hx => (hm1 x hx).elim (hm2' x)
              fun ⟨i, hi, v, hv, hp, hxv⟩ => hm3' i hi v hv hp x hxv,
           fun hx => (hm1' x hx).elim (hm2 x)
              fun ⟨i, hi, v, hv, hp, hxv⟩ => hm3 i hi v hv hp x hxv⟩
  have hMseqMono : ∀ k j : ℕ, Mseq k j ≤ Mseq k (j + 1) := by
    intro k j; rcases j with _ | r
    · exact Nat.zero_le _
    · exact max_le_max (Nat.le_succ _) (Finset.sup_mono (Finset.range_mono (Nat.le_succ _)))
  obtain ⟨F, hFN, hFF, hFSpec⟩ := exists_selector_of_definable (M := N) hW
    (hSub (finLevelPairs_mem (N := M_cls))) hFSpecDef fun idx _ => by
    by_cases hIn : ∃ k ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair k j) idx ∈ ι
    · obtain ⟨k, hkW, j, hjW, hkjIdx⟩ := hIn
      obtain ⟨k', rfl⟩ := mem_omega_iff.mp hkW; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjW
      obtain ⟨mk, hmk⟩ := mem_omega_iff.mp (apply_mem_codomain hμF hkW)
      let d0 := Mseq k' j'; let d1 := Mseq k' (j' + 1)
      have hd0Le1 : d0 ≤ d1 := hMseqMono k' j'
      classical
      let B := Finset.univ.filter fun f : Fin d1 → Bool =>
        binSeqOfFin.{u} d1 f ∉ apply c (zfNat.{u} mk) ∧
          binSeqOfFin.{u} d0 (fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hd0Le1⟩) ∈
            apply c (zfNat.{u} mk)
      obtain ⟨hSM_M, hPairM, hSMem⟩ := finset_to_finLevelPairs (N := M_cls) d1 B
      have hSPowN : ZFSet.sUnion (ZFSet.range fun f : B =>
          ({binSeqOfFin.{u} d1 f.val} : ZFSet.{u})) ∈ powersetIn N rndBinSeqs.{u} :=
        (mem_powersetIn hB).mpr ⟨hSub hSM_M, fun t ht => let ⟨f, _, hf⟩ := (hSMem t).mp ht
          hf ▸ binSeqOfFin_mem_rndBinSeqs d1 f⟩
      refine ⟨_, hPairM, Or.inr ⟨zfNat.{u} k', hkW, zfNat.{u} j', hjW, hkjIdx,
        zfNat.{u} mk, zfNat_mem_omega mk, hmk ▸ pair_apply_mem (isFunction_of_isFunc hμF)
          (dom_eq_of_isFunc hμF ▸ hkW),
        apply c (zfNat.{u} mk), apply_mem_codomain hcF (zfNat_mem_omega mk),
        pair_apply_mem (isFunction_of_isFunc hcF) (dom_eq_of_isFunc hcF ▸ zfNat_mem_omega mk),
        zfNat.{u} d0, zfNat_mem_omega d0, hMkLevelSpec k' j',
        zfNat.{u} d1, zfNat_mem_omega d1, hMkLevelSpec k' (j' + 1),
        _, hSPowN, rfl, fun t ht => ?_, fun t _ htF hnt ⟨r, _, hrF, hrt, hrT⟩ => ?_⟩⟩
      · obtain ⟨f, hfB, rfl⟩ := (hSMem t).mp ht
        obtain ⟨hnt, hpre⟩ := (Finset.mem_filter.mp hfB).2
        exact ⟨(mem_rndLevel (zfNat_mem_omega d1)).mp (binSeqOfFin_mem_rndLevel d1 f), hnt,
          binSeqOfFin.{u} d0 (fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hd0Le1⟩),
          binSeqOfFin_mem_rndBinSeqs d0 _,
          (mem_rndLevel (zfNat_mem_omega d0)).mp (binSeqOfFin_mem_rndLevel d0 _),
          (binSeqOfFin_subset_iff hd0Le1 _ f).mpr (fun _ => rfl), hpre⟩
      · obtain ⟨f, rfl⟩ :=
          exists_binSeqOfFin_of_mem_rndLevel ((mem_rndLevel (zfNat_mem_omega d1)).mpr htF)
        obtain ⟨fr, rfl⟩ :=
          exists_binSeqOfFin_of_mem_rndLevel ((mem_rndLevel (zfNat_mem_omega d0)).mpr hrF)
        have hFrEq : fr = fun i => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hd0Le1⟩ :=
          funext fun i => (binSeqOfFin_subset_iff hd0Le1 fr f).mp hrt i
        exact (hSMem _).mpr ⟨f, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hnt, hFrEq ▸ hrT⟩, rfl⟩
    · exact ⟨ZFSet.pair ∅ ∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.omega_zero, (mem_powersetIn (M := M_cls) rndBinSeqs_mem).mpr
          ⟨empty_mem M_cls, ZFSet.empty_subset _⟩⟩,
        ∅, ZFSet.omega_zero, ∅, (mem_powersetIn (M := M_cls) rndBinSeqs_mem).mpr
          ⟨empty_mem M_cls, ZFSet.empty_subset _⟩, rfl, ZFSet.empty_subset _⟩,
        Or.inl ⟨hIn, rfl⟩⟩
  refine ⟨F, (mem_funsIn hW (hSub (finLevelPairs_mem (N := M_cls)))).mpr ⟨hFN, hFF⟩, fun k => ?_⟩
  refine ⟨Mseq k, rfl, hMseqMono k, fun j => by
    rcases j with _ | r
    · exact le_rfl
    · exact le_max_left _ _, fun j => ?_⟩
  have hkj := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega j⟩
  have hPairι := pair_apply_mem (isFunction_of_isFunc hιF) (dom_eq_of_isFunc hιF ▸ hkj)
  rcases hFSpec _ (apply_mem_codomain hιF hkj) with ⟨hNo, _⟩ |
    ⟨k1, hk1, j1, hj1, hkj1, mk, _, hpmk, Tk, _, hpTk,
      m0, _, hMk0, m1, _, hMk1, S, hSP, hFp, hS1, hS2⟩
  · exact (hNo ⟨zfNat.{u} k, zfNat_mem_omega k, zfNat.{u} j, zfNat_mem_omega j, hPairι⟩).elim
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hιInj.2 _ (ZFSet.pair_mem_prod.mpr ⟨hk1, hj1⟩) _ hkj _
      (apply_mem_codomain hιF hkj) hkj1 hPairι)
    have hTkEq : Tk = apply c (apply μ (zfNat.{u} k)) :=
      (apply_eq_of_mem (isFunction_of_isFunc hμF) hpmk).symm ▸
        (apply_eq_of_mem (isFunction_of_isFunc hcF) hpTk).symm
    have hm0Eq : m0 = zfNat.{u} (Mseq k j) := hMkLevelUniq _ _ _ hMk0 _ (hMkLevelSpec k j)
    have hm1Eq : m1 = zfNat.{u} (Mseq k (j + 1)) :=
      hMkLevelUniq _ _ _ hMk1 _ (hMkLevelSpec k (j + 1))
    subst hTkEq hm0Eq hm1Eq
    have hSM : S ∈ N := ((mem_powersetIn hB).mp hSP).1
    have hd0Case : (j = 0 ∧ Mseq k j = 0) ∨ ∃ r, j = r + 1 ∧ nrawN k r ≤ Mseq k j := by
      rcases j with _ | r
      · exact Or.inl ⟨rfl, rfl⟩
      · exact Or.inr ⟨r, rfl, (Finset.le_sup (f := fun i => nrawN k i)
          (Finset.mem_range.mpr (Nat.lt_succ_self r))).trans (le_max_right _ _)⟩
    refine ⟨S, hSM, hFp, slice_satisfies_smallPair hιF hμF hμBnd hc hTailN
      (hMseqMono k j) hd0Case hSM hS1 hS2, fun t htLev hnt hpre => ?_⟩
    have htF := (mem_rndLevel (zfNat_mem_omega (Mseq k (j + 1)))).mp htLev
    have hrF : ZFSet.IsFunc (zfNat.{u} (Mseq k j)) (zfNat.{u} 2)
        (restrict t (zfNat.{u} (Mseq k j))) :=
      ⟨fun pr hpr => let ⟨hprt, a, ha, b, hEq⟩ := mem_restrict.mp hpr
          hEq ▸ ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (htF.1 (hEq ▸ hprt))).2⟩,
       fun a ha => let ⟨b, hab, hu⟩ := htF.2 a (zfNat_subset_of_le' (hMseqMono k j) ha)
          ⟨b, mem_restrict.mpr ⟨hab, a, ha, b, rfl⟩, fun b' hb' => hu b' (mem_restrict.mp hb').1⟩⟩
    exact hS2 t (ZFSet.sep_subset htLev) htF hnt
      ⟨restrict t (zfNat.{u} (Mseq k j)), mem_finSeqs.mpr ⟨_, zfNat_mem_omega _, hrF⟩,
        hrF, fun _ h => (mem_restrict.mp h).1, hpre⟩

/-- Helper: single small pair hit-count bound at depth `d'`. -/
private theorem single_smallPair_hit_bound {N : Set ZFSet.{u}} [TransitiveModel N] {ι p : ZFSet.{u}}
    (hιF : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} ι)
    {k j d' m : ℕ} (hm : apply ι (ZFSet.pair (zfNat.{u} k) (zfNat.{u} j)) = zfNat.{u} m) :
    open Classical in
    4 * (k + 1) * 2 ^ j * 2 ^ (m ^ 3) * (Finset.univ.filter fun f : Fin d' → Bool =>
      SmallPair N ι (zfNat.{u} k) (zfNat.{u} j) p ∧
      ∃ D ∈ ZFSet.omega.{u}, ∃ S ∈ powersetIn N rndBinSeqs.{u},
        p = ZFSet.pair D S ∧ ∃ u ∈ S, u ⊆ binSeqOfFin.{u} d' f).card ≤ 2 ^ d' := by
  classical
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  let HitP : Finset (Fin d' → Bool) := Finset.univ.filter fun f =>
    SmallPair N ι (zfNat.{u} k) (zfNat.{u} j) p ∧
    ∃ D ∈ ZFSet.omega.{u}, ∃ S ∈ powersetIn N rndBinSeqs.{u},
      p = ZFSet.pair D S ∧ ∃ u ∈ S, u ⊆ binSeqOfFin.{u} d' f
  change 4 * (k + 1) * 2 ^ j * 2 ^ (m ^ 3) * HitP.card ≤ 2 ^ d'
  by_cases hNon : HitP.Nonempty
  · obtain ⟨f0, hf0⟩ := hNon
    obtain ⟨hSm, D, hDW, S, hSP, hpDS, u0, hu0S, hu0f⟩ := (Finset.mem_filter.mp hf0).2
    obtain ⟨D', rfl⟩ := mem_omega_iff.mp hDW
    have hSSubLev : S ⊆ rndLevel (zfNat.{u} D') := by
      obtain ⟨_, _, D0, _, S0, _, hEq0, hSub0, _⟩ := hSm
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpDS.symm.trans hEq0)
      exact hSub0
    have hDLe : D' ≤ d' := by
      by_contra hlt; push Not at hlt
      have hSubDom : zfNat.{u} D' ⊆ zfNat.{u} d' := fun a ha => by
        have hdu := dom_eq_of_isFunc ((mem_rndLevel (zfNat_mem_omega D')).mp (hSSubLev hu0S))
        obtain ⟨b, hb⟩ := mem_dom.mp (hdu.symm ▸ ha)
        exact dom_binSeqOfFin d' f0 ▸ mem_dom.mpr ⟨b, hu0f hb⟩
      exact ZFSet.mem_irrefl _ (hSubDom (zfNat_mem_iff.mpr hlt))
    let B_S : Finset (Fin D' → Bool) := Finset.univ.filter fun q => binSeqOfFin.{u} D' q ∈ S
    have hSMem : ∀ t, t ∈ S ↔ ∃ q ∈ B_S, t = binSeqOfFin.{u} D' q := by
      intro t; constructor
      · intro ht
        obtain ⟨q, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel (hSSubLev ht)
        exact ⟨q, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ht⟩, rfl⟩
      · rintro ⟨q, hq, rfl⟩; exact (Finset.mem_filter.mp hq).2
    have hCardS := (smallPair_iff_card hιF k j D' B_S hSMem
      ((mem_powersetIn hB).mp hSP).1 hm).mp (hpDS ▸ hSm)
    have hHitPLe : HitP.card ≤ 2 ^ (d' - D') * B_S.card := by
      let sp := splitFinBool hDLe
      have hCardProd : (B_S ×ˢ (Finset.univ : Finset (Fin (d' - D') → Bool))).card =
          2 ^ (d' - D') * B_S.card := by
        rw [Finset.card_product, Finset.card_univ, Fintype.card_pi]
        simp only [Fintype.card_bool, Finset.prod_const, Finset.card_univ, Fintype.card_fin]; ring
      rw [← hCardProd]
      refine Finset.card_le_card_of_injOn (fun f => sp f) (fun f hf => ?_)
        (fun _ _ _ _ h => sp.injective h)
      obtain ⟨_, _, _, _, _, hp1, u, huS1, huf⟩ := (Finset.mem_filter.mp hf).2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpDS.symm.trans hp1)
      obtain ⟨q, hqB, rfl⟩ := (hSMem u).mp huS1
      have hEqQ : (sp f).1 = q := funext fun i =>
        ((binSeqOfFin_subset_iff hDLe q f).mp huf i).symm
      exact Finset.mem_product.mpr ⟨hEqQ ▸ hqB, Finset.mem_univ _⟩
    have hPow : 2 ^ (d' - D') * 2 ^ D' = 2 ^ d' := by rw [← pow_add, Nat.sub_add_cancel hDLe]
    calc 4 * (k + 1) * 2 ^ j * 2 ^ (m ^ 3) * HitP.card
        ≤ 4 * (k + 1) * 2 ^ j * 2 ^ (m ^ 3) * (2 ^ (d' - D') * B_S.card) :=
          Nat.mul_le_mul_left _ hHitPLe
      _ = 2 ^ (d' - D') * (4 * (k + 1) * 2 ^ j * 2 ^ (m ^ 3) * B_S.card) := by ring
      _ ≤ 2 ^ (d' - D') * 2 ^ D' := Nat.mul_le_mul_left _ hCardS
      _ = 2 ^ d' := hPow
  · rw [Finset.not_nonempty_iff_eq_empty.mp hNon, Finset.card_empty, mul_zero]
    exact Nat.zero_le _

/-- Helper: measure bound for the filtered open set `U k` coming from a slalom `Sl`:
for every `k, d' : ℕ`, `2 * (k + 1) * |Hit(U k, d')| ≤ 2^d'`. -/
private theorem slalom_hit_bound (M : CTM.{u}) {ι Sl : ZFSet.{u}}
    (hιF : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} ι)
    (hSlCard : ∀ m : ℕ, ∃ g ∈ funsIn M.carrier (sacksIndexSet M.carrier (zfNat.{u} m))
      (finLevelPairs M.carrier), apply Sl (zfNat.{u} m) = ran g) (k d' : ℕ) :
    open Classical in
    let U := ZFSet.sep (fun u => ∃ j ∈ ZFSet.omega.{u},
      ∃ p ∈ apply Sl (apply ι (ZFSet.pair (zfNat.{u} k) j)),
        SmallPair M.carrier ι (zfNat.{u} k) j p ∧ ∃ D ∈ ZFSet.omega.{u},
        ∃ S ∈ powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair D S ∧ u ∈ S) rndBinSeqs.{u}
    2 * (k + 1) * (Finset.univ.filter fun f : Fin d' → Bool =>
      ∃ u ∈ U, u ⊆ binSeqOfFin.{u} d' f).card ≤ 2 ^ d' := by
  classical
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hFP : finLevelPairs M.carrier ∈ M.carrier := finLevelPairs_mem
  let U := ZFSet.sep (fun u => ∃ j ∈ ZFSet.omega.{u},
    ∃ p ∈ apply Sl (apply ι (ZFSet.pair (zfNat.{u} k) j)),
      SmallPair M.carrier ι (zfNat.{u} k) j p ∧ ∃ D ∈ ZFSet.omega.{u},
      ∃ S ∈ powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair D S ∧ u ∈ S) rndBinSeqs.{u}
  let Hit : Finset (Fin d' → Bool) := Finset.univ.filter fun f =>
    ∃ u ∈ U, u ⊆ binSeqOfFin.{u} d' f
  let HitJ : ℕ → Finset (Fin d' → Bool) := fun j => Finset.univ.filter fun f =>
    ∃ p ∈ apply Sl (apply ι (ZFSet.pair (zfNat.{u} k) (zfNat.{u} j))),
      SmallPair M.carrier ι (zfNat.{u} k) (zfNat.{u} j) p ∧
      ∃ D ∈ ZFSet.omega.{u}, ∃ S ∈ powersetIn M.carrier rndBinSeqs.{u},
        p = ZFSet.pair D S ∧ ∃ u ∈ S, u ⊆ binSeqOfFin.{u} d' f
  have hHitSub : Hit ⊆ (Finset.range d').biUnion HitJ := by
    intro f hf
    obtain ⟨u, huU, huf⟩ := (Finset.mem_filter.mp hf).2
    obtain ⟨_, j, hjW, p, hpSl, hSm, D, hDW, S, hSP, hpDS, huS⟩ := ZFSet.mem_sep.mp huU
    obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjW
    obtain ⟨D', rfl⟩ := mem_omega_iff.mp hDW
    have hSSubLev : S ⊆ rndLevel (zfNat.{u} D') := by
      obtain ⟨_, _, D0, _, S0, _, hEq0, hSub0, _⟩ := hSm
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpDS.symm.trans hEq0)
      exact hSub0
    have hDLe : D' ≤ d' := by
      by_contra hlt; push Not at hlt
      have hSubDom : zfNat.{u} D' ⊆ zfNat.{u} d' := fun a ha => by
        obtain ⟨b, hb⟩ := mem_dom.mp
          ((dom_eq_of_isFunc ((mem_rndLevel (zfNat_mem_omega D')).mp (hSSubLev huS))).symm ▸ ha)
        exact dom_binSeqOfFin d' f ▸ mem_dom.mpr ⟨b, huf hb⟩
      exact ZFSet.mem_irrefl _ (hSubDom (zfNat_mem_iff.mpr hlt))
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hιF
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega j'⟩))
    let B_S : Finset (Fin D' → Bool) := Finset.univ.filter fun g => binSeqOfFin.{u} D' g ∈ S
    have hSMem : ∀ t, t ∈ S ↔ ∃ g ∈ B_S, t = binSeqOfFin.{u} D' g := by
      intro t; constructor
      · intro ht
        obtain ⟨g, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel (hSSubLev ht)
        exact ⟨g, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ht⟩, rfl⟩
      · rintro ⟨g, hg, rfl⟩; exact (Finset.mem_filter.mp hg).2
    have hCardS := (smallPair_iff_card hιF k j' D' B_S hSMem
      ((mem_powersetIn hB).mp hSP).1 hm).mp (hpDS ▸ hSm)
    obtain ⟨gu, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel (hSSubLev huS)
    have hPosB : 1 ≤ B_S.card :=
      Finset.card_pos.mpr ⟨gu, Finset.mem_filter.mpr ⟨Finset.mem_univ _, huS⟩⟩
    have hPowPos : 1 ≤ 2 ^ (m ^ 3) := Nat.one_le_pow _ _ (by omega)
    have h4j : 4 * 2 ^ j' ≤ 2 ^ d' := by
      have hProdPos : 1 ≤ (k + 1) * (2 ^ (m ^ 3) * B_S.card) :=
        Nat.mul_pos (Nat.succ_pos k) (Nat.mul_pos hPowPos hPosB)
      have h1 : 4 * 2 ^ j' ≤ 4 * (k + 1) * 2 ^ j' * 2 ^ (m ^ 3) * B_S.card := by
        calc 4 * 2 ^ j' = (4 * 2 ^ j') * 1 := (mul_one _).symm
          _ ≤ (4 * 2 ^ j') * ((k + 1) * (2 ^ (m ^ 3) * B_S.card)) := Nat.mul_le_mul_left _ hProdPos
          _ = 4 * (k + 1) * 2 ^ j' * 2 ^ (m ^ 3) * B_S.card := by ring
      exact h1.trans (hCardS.trans (Nat.pow_le_pow_right (by omega) hDLe))
    have hjLt : j' < d' := by
      by_contra hge; push Not at hge
      have hPowLe : 2 ^ d' ≤ 2 ^ j' := Nat.pow_le_pow_right (by omega) hge
      have hPosD : 0 < 2 ^ d' := Nat.pos_of_ne_zero (by positivity)
      omega
    exact Finset.mem_biUnion.mpr ⟨j', Finset.mem_range.mpr hjLt,
      Finset.mem_filter.mpr ⟨Finset.mem_univ _, p, hpSl, hSm, zfNat.{u} D', zfNat_mem_omega D',
        S, hSP, hpDS, binSeqOfFin.{u} D' gu, huS, huf⟩⟩
  have hHitJBound : ∀ j : ℕ, 4 * (k + 1) * 2 ^ j * (HitJ j).card ≤ 2 ^ d' := by
    intro j
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hιF
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega j⟩))
    obtain ⟨g, hgFuns, hSlEq⟩ := hSlCard m
    obtain ⟨_, hgF⟩ :=
      (mem_funsIn (sacksIndexSet_mem (hTrans hW (zfNat_mem_omega m))) hFP).mp hgFuns
    obtain ⟨eIdx⟩ := sacksIndexSet_equiv (N := M.carrier) m
    let HitP : Fin (2 ^ (m ^ 3)) → Finset (Fin d' → Bool) := fun idx =>
      let p := apply g (eIdx idx).val
      Finset.univ.filter fun f =>
        SmallPair M.carrier ι (zfNat.{u} k) (zfNat.{u} j) p ∧
        ∃ D ∈ ZFSet.omega.{u}, ∃ S ∈ powersetIn M.carrier rndBinSeqs.{u},
          p = ZFSet.pair D S ∧ ∃ u ∈ S, u ⊆ binSeqOfFin.{u} d' f
    have hSubJ : HitJ j ⊆ Finset.univ.biUnion HitP := by
      intro f hf
      obtain ⟨p, hpSl, hSm, D, hDW, S, hSP, hpDS, u, huS, huf⟩ := (Finset.mem_filter.mp hf).2
      rw [hm, hSlEq] at hpSl
      obtain ⟨x, hxp⟩ := mem_ran.mp hpSl
      have hxDom : x ∈ sacksIndexSet M.carrier (zfNat.{u} m) :=
        (ZFSet.pair_mem_prod.mp (hgF.1 hxp)).1
      let idx := eIdx.symm ⟨x, hxDom⟩
      have hpEq : apply g (eIdx idx).val = p := by
        rw [congrArg Subtype.val (eIdx.apply_symm_apply ⟨x, hxDom⟩)]
        exact apply_eq_of_mem (isFunction_of_isFunc hgF) hxp
      exact Finset.mem_biUnion.mpr ⟨idx, Finset.mem_univ _,
        Finset.mem_filter.mpr ⟨Finset.mem_univ _, hpEq ▸ hSm, D, hDW, S, hSP,
          hpEq ▸ hpDS, u, huS, huf⟩⟩
    have hSumP : 4 * (k + 1) * 2 ^ j * 2 ^ (m ^ 3) * (HitJ j).card ≤ 2 ^ (m ^ 3) * 2 ^ d' := by
      calc 4 * (k + 1) * 2 ^ j * 2 ^ (m ^ 3) * (HitJ j).card
          ≤ 4 * (k + 1) * 2 ^ j * 2 ^ (m ^ 3) * ∑ idx : Fin (2 ^ (m ^ 3)), (HitP idx).card :=
            Nat.mul_le_mul_left _ ((Finset.card_le_card hSubJ).trans Finset.card_biUnion_le)
        _ = ∑ idx : Fin (2 ^ (m ^ 3)), 4 * (k + 1) * 2 ^ j * 2 ^ (m ^ 3) * (HitP idx).card := by
            rw [Finset.mul_sum]
        _ ≤ ∑ _idx : Fin (2 ^ (m ^ 3)), 2 ^ d' :=
            Finset.sum_le_sum fun idx _ => single_smallPair_hit_bound (N := M.carrier) hιF hm
        _ = 2 ^ (m ^ 3) * 2 ^ d' := by simp
    have hSwap : 2 ^ (m ^ 3) * (4 * (k + 1) * 2 ^ j * (HitJ j).card) ≤ 2 ^ (m ^ 3) * 2 ^ d' := by
      linarith
    exact Nat.le_of_mul_le_mul_left hSwap (Nat.pos_of_ne_zero (by positivity))
  rcases d' with _ | d0
  · have hEmp : Hit = ∅ := Finset.subset_empty.mp (by simpa using hHitSub)
    change 2 * (k + 1) * Hit.card ≤ 2 ^ 0
    rw [hEmp]; simp
  · have hGeomAll : ∀ t : ℕ, ∑ j ∈ Finset.range (t + 1), 2 ^ (t - j) < 2 ^ (t + 1) := by
      intro t; induction t with
      | zero => simp
      | succ m ih =>
        rw [Finset.sum_range_succ, Nat.sub_self, pow_zero]
        have hShift : ∑ j ∈ Finset.range (m + 1), 2 ^ (m + 1 - j) =
            2 * ∑ j ∈ Finset.range (m + 1), 2 ^ (m - j) := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun j hj => ?_
          have hjm : j ≤ m := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
          have hSub : m + 1 - j = (m - j) + 1 := by omega
          rw [hSub, pow_succ]; ring
        rw [hShift, pow_succ (2 : ℕ) (m + 1)]
        omega
    have hGeom := hGeomAll d0
    have hSumAll : 4 * (k + 1) * 2 ^ d0 * Hit.card ≤
        (∑ j ∈ Finset.range (d0 + 1), 2 ^ (d0 - j)) * 2 ^ (d0 + 1) := by
      calc 4 * (k + 1) * 2 ^ d0 * Hit.card
          ≤ 4 * (k + 1) * 2 ^ d0 * ∑ j ∈ Finset.range (d0 + 1), (HitJ j).card :=
            Nat.mul_le_mul_left _ ((Finset.card_le_card hHitSub).trans Finset.card_biUnion_le)
        _ = ∑ j ∈ Finset.range (d0 + 1), 4 * (k + 1) * 2 ^ d0 * (HitJ j).card := by
            rw [Finset.mul_sum]
        _ ≤ ∑ j ∈ Finset.range (d0 + 1), 2 ^ (d0 - j) * 2 ^ (d0 + 1) := by
            refine Finset.sum_le_sum fun j hj => ?_
            have hjd : j ≤ d0 := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
            have hPow : 2 ^ d0 = 2 ^ (d0 - j) * 2 ^ j := by rw [← pow_add, Nat.sub_add_cancel hjd]
            calc 4 * (k + 1) * 2 ^ d0 * (HitJ j).card
                = 2 ^ (d0 - j) * (4 * (k + 1) * 2 ^ j * (HitJ j).card) := by rw [hPow]; ring
              _ ≤ 2 ^ (d0 - j) * 2 ^ (d0 + 1) := Nat.mul_le_mul_left _ (hHitJBound j)
        _ = (∑ j ∈ Finset.range (d0 + 1), 2 ^ (d0 - j)) * 2 ^ (d0 + 1) := by rw [Finset.sum_mul]
    have hFin : 2 * 2 ^ d0 * (2 * (k + 1) * Hit.card) ≤ 2 * 2 ^ d0 * 2 ^ (d0 + 1) := by
      have h1 : (∑ j ∈ Finset.range (d0 + 1), 2 ^ (d0 - j)) * 2 ^ (d0 + 1) ≤
          2 ^ (d0 + 1) * 2 ^ (d0 + 1) := Nat.mul_le_mul_right _ (Nat.le_of_lt hGeom)
      have h2' : 2 ^ (d0 + 1) = 2 * 2 ^ d0 := by rw [pow_succ]; ring
      calc 2 * 2 ^ d0 * (2 * (k + 1) * Hit.card)
          = 4 * (k + 1) * 2 ^ d0 * Hit.card := by ring
        _ ≤ 2 ^ (d0 + 1) * 2 ^ (d0 + 1) := hSumAll.trans h1
        _ = 2 * 2 ^ d0 * 2 ^ (d0 + 1) := by rw [← h2']
    exact Nat.le_of_mul_le_mul_left hFin (by positivity)

/-- Helper: for any open set `U ⊆ rndBinSeqs` satisfying `2 * (k + 1) * |Hit(U, d')| ≤ 2^d'`
for all `d' : ℕ`, the pruned complement
`R := { t ∈ rndBinSeqs | ∀ d ∈ ω, dom t ⊆ d → ∃ s ∈ rndLevel d, t ⊆ s ∧ ∀ u ∈ U, ¬ (u ⊆ s) }`
is a pruned binary tree with level-`n` density `≥ k / (k + 1)`. -/
private theorem pruned_and_dense_of_hit_bound {U : ZFSet.{u}} {k : ℕ}
    (hHitBound : open Classical in ∀ d' : ℕ,
      2 * (k + 1) * (Finset.univ.filter fun f : Fin d' → Bool =>
        ∃ u ∈ U, u ⊆ binSeqOfFin.{u} d' f).card ≤ 2 ^ d') :
    let R := ZFSet.sep (fun t => ∀ d ∈ ZFSet.omega.{u}, dom t ⊆ d →
      ∃ s ∈ rndLevel d, t ⊆ s ∧ ∀ u ∈ U, ¬ (u ⊆ s)) rndBinSeqs.{u}
    rndIsPrunedTree R ∧ ∀ n : ℕ, k * 2 ^ n ≤ (k + 1) * (cantorLevelSet R n).card := by
  classical
  let R := ZFSet.sep (fun t => ∀ d ∈ ZFSet.omega.{u}, dom t ⊆ d →
    ∃ s ∈ rndLevel d, t ⊆ s ∧ ∀ u ∈ U, ¬ (u ⊆ s)) rndBinSeqs.{u}
  refine ⟨⟨⟨ZFSet.sep_subset, fun s hs m hmW hmSub => ?_⟩, ?_, fun s hs => ?_⟩, fun n => ?_⟩
  · -- Prefix closure of `R`.
    obtain ⟨ds, hdsW, hsF⟩ := mem_finSeqs.mp (ZFSet.sep_subset hs)
    have hResF : ZFSet.IsFunc m (zfNat.{u} 2) (restrict s m) :=
      ⟨fun pr hpr => let ⟨hprs, a, ha, b, hEq⟩ := mem_restrict.mp hpr
          hEq ▸ ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hsF.1 (hEq ▸ hprs))).2⟩,
       fun a ha => let ⟨b, hab, hu⟩ := hsF.2 a (dom_eq_of_isFunc hsF ▸ hmSub ha)
          ⟨b, mem_restrict.mpr ⟨hab, a, ha, b, rfl⟩, fun b' hb' => hu b' (mem_restrict.mp hb').1⟩⟩
    refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨m, hmW, hResF⟩, fun d' hd'W hmd' => ?_⟩
    obtain ⟨d1, rfl⟩ := mem_omega_iff.mp hd'W
    obtain ⟨ds1, rfl⟩ := mem_omega_iff.mp hdsW
    let D := max d1 ds1
    have hdsSubD : dom s ⊆ zfNat.{u} D :=
      dom_eq_of_isFunc hsF ▸ zfNat_subset_of_le' (le_max_right _ _)
    obtain ⟨t, htL, hst, htAv⟩ := (ZFSet.mem_sep.mp hs).2 (zfNat.{u} D) (zfNat_mem_omega D) hdsSubD
    obtain ⟨ft, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel htL
    let fs : Fin d1 → Bool := fun i => ft ⟨i.val, Nat.lt_of_lt_of_le i.isLt (le_max_left _ _)⟩
    refine ⟨binSeqOfFin.{u} d1 fs, binSeqOfFin_mem_rndLevel d1 fs, ?_, fun u hu hus => ?_⟩
    · intro pr hpr
      obtain ⟨hprs, a, ha, b, rfl⟩ := mem_restrict.mp hpr
      obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp (hmd' (dom_eq_of_isFunc hResF ▸ ha))
      have hb := (pair_mem_binSeqOfFin_iff D ft ⟨i, Nat.lt_of_lt_of_le hi (le_max_left _ _)⟩ b).mp
        (hst hprs)
      exact (pair_mem_binSeqOfFin_iff d1 fs ⟨i, hi⟩ b).mpr hb
    · exact htAv u hu (fun pr hpr =>
        ((binSeqOfFin_subset_iff (le_max_left _ _) fs ft).mpr (fun _ => rfl)) (hus hpr))
  · -- `∅ ∈ R`.
    refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩,
      fun d' hd'W _ => ?_⟩
    obtain ⟨d1, rfl⟩ := mem_omega_iff.mp hd'W
    have hBnd := hHitBound d1
    have hLt : (Finset.univ.filter fun f : Fin d1 → Bool =>
        ∃ u ∈ U, u ⊆ binSeqOfFin.{u} d1 f).card < 2 ^ d1 := by
      have hPos : 0 < 2 ^ d1 := Nat.pos_of_ne_zero (by positivity)
      nlinarith
    have hCardUniv : (Finset.univ : Finset (Fin d1 → Bool)).card = 2 ^ d1 := by
      simp [Fintype.card_pi, Fintype.card_bool]
    obtain ⟨f, _, hfNot⟩ := Finset.exists_mem_notMem_of_card_lt_card (hCardUniv.symm ▸ hLt)
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, not_exists, not_and] at hfNot
    exact ⟨binSeqOfFin.{u} d1 f, binSeqOfFin_mem_rndLevel d1 f, ZFSet.empty_subset _, hfNot⟩
  · -- Prunedness of `R`.
    obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp (ZFSet.sep_subset hs)
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hmW
    obtain ⟨fs, rfl⟩ :=
      exists_binSeqOfFin_of_mem_rndLevel ((mem_rndLevel (zfNat_mem_omega m')).mpr hsF)
    let extB : Bool → Fin (m' + 1) → Bool := fun b i => if h : i.val < m' then fs ⟨i.val, h⟩ else b
    have hChildEq : ∀ b : Bool,
        insert (ZFSet.pair (dom (binSeqOfFin.{u} m' fs)) (if b then zfNat.{u} 1 else ∅))
          (binSeqOfFin.{u} m' fs) = binSeqOfFin.{u} (m' + 1) (extB b) := by
      intro b; rw [dom_binSeqOfFin]; refine ZFSet.ext fun pr => ?_; rw [ZFSet.mem_insert_iff]
      constructor
      · rintro (rfl | hpr)
        · exact (pair_mem_binSeqOfFin_iff (m' + 1) (extB b) ⟨m', Nat.lt_succ_self m'⟩ _).mpr
            (by simp [extB])
        · obtain ⟨_, i, rfl⟩ := ZFSet.mem_sep.mp hpr
          exact (pair_mem_binSeqOfFin_iff (m' + 1) (extB b) ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ _).mpr
            (by simp [extB, i.isLt])
      · intro hpr; obtain ⟨_, i, rfl⟩ := ZFSet.mem_sep.mp hpr
        by_cases hi : i.val < m'
        · exact Or.inr ((pair_mem_binSeqOfFin_iff m' fs ⟨i.val, hi⟩ _).mpr (by simp [extB, hi]))
        · have hiEq : i.val = m' := by omega
          exact Or.inl (by simp [extB, hiEq])
    by_contra hNone; push Not at hNone
    have hFail : ∀ b : Bool, binSeqOfFin.{u} (m' + 1) (extB b) ∉ R →
        ∃ d : ℕ, m' + 1 ≤ d ∧ ∀ t ∈ rndLevel (zfNat.{u} d),
          binSeqOfFin.{u} (m' + 1) (extB b) ⊆ t → ∃ u ∈ U, u ⊆ t := by
      intro b hNot
      simp only [R, ZFSet.mem_sep, binSeqOfFin_mem_rndBinSeqs, true_and, not_forall] at hNot
      obtain ⟨dW, hdW, hSubD, hNo⟩ := hNot
      obtain ⟨d1, rfl⟩ := mem_omega_iff.mp hdW
      rw [dom_binSeqOfFin] at hSubD
      have hLe : m' + 1 ≤ d1 := by
        by_contra hlt; push Not at hlt; exact ZFSet.mem_irrefl _ (hSubD (zfNat_mem_iff.mpr hlt))
      push Not at hNo; exact ⟨d1, hLe, hNo⟩
    obtain ⟨d0, hd0Ge, hd0Fail⟩ :=
      hFail false (by rw [← hChildEq false]; exact hNone ∅ empty_mem_zfNat_two)
    obtain ⟨d1, hd1Ge, hd1Fail⟩ :=
      hFail true (by rw [← hChildEq true]; exact hNone (zfNat.{u} 1) one_mem_zfNat_two)
    let D := max d0 d1
    have hSubD : dom (binSeqOfFin.{u} m' fs) ⊆ zfNat.{u} D :=
      dom_binSeqOfFin m' fs ▸ zfNat_subset_of_le' (by omega)
    obtain ⟨t, htL, hst, htAv⟩ := (ZFSet.mem_sep.mp hs).2 (zfNat.{u} D) (zfNat_mem_omega D) hSubD
    obtain ⟨ft, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel htL
    cases hBit : ft ⟨m', by omega⟩
    · let t0 :=
        binSeqOfFin.{u} d0 (fun i => ft ⟨i.val, Nat.lt_of_lt_of_le i.isLt (le_max_left _ _)⟩)
      have hSub0 : binSeqOfFin.{u} (m' + 1) (extB false) ⊆ t0 := by
        rw [binSeqOfFin_subset_iff hd0Ge]; intro i
        by_cases hi : i.val < m'
        · simp [extB, hi, (binSeqOfFin_subset_iff (by omega) fs ft).mp hst ⟨i.val, hi⟩]
        · have hiEq : i.val = m' := by omega
          simp only [extB, hi, ↓reduceDIte]; rw [← hBit]; congr 1; exact Fin.ext hiEq.symm
      obtain ⟨u, huU, hut0⟩ := hd0Fail t0 (binSeqOfFin_mem_rndLevel d0 _) hSub0
      exact htAv u huU (fun pr hpr =>
        ((binSeqOfFin_subset_iff (le_max_left _ _) _ ft).mpr (fun _ => rfl)) (hut0 hpr))
    · let t1 :=
        binSeqOfFin.{u} d1 (fun i => ft ⟨i.val, Nat.lt_of_lt_of_le i.isLt (le_max_right _ _)⟩)
      have hSub1 : binSeqOfFin.{u} (m' + 1) (extB true) ⊆ t1 := by
        rw [binSeqOfFin_subset_iff hd1Ge]; intro i
        by_cases hi : i.val < m'
        · simp [extB, hi, (binSeqOfFin_subset_iff (by omega) fs ft).mp hst ⟨i.val, hi⟩]
        · have hiEq : i.val = m' := by omega
          simp only [extB, hi, ↓reduceDIte]; rw [← hBit]; congr 1; exact Fin.ext hiEq.symm
      obtain ⟨u, huU, hut1⟩ := hd1Fail t1 (binSeqOfFin_mem_rndLevel d1 _) hSub1
      exact htAv u huU (fun pr hpr =>
        ((binSeqOfFin_subset_iff (le_max_right _ _) _ ft).mpr (fun _ => rfl)) (hut1 hpr))
  · -- Density bound `k * 2^n ≤ (k + 1) * |cantorLevelSet R n|`.
    have hFailN : ∀ f : Fin n → Bool, binSeqOfFin.{u} n f ∉ R →
        ∃ d : ℕ, n ≤ d ∧ ∀ t ∈ rndLevel (zfNat.{u} d), binSeqOfFin.{u} n f ⊆ t →
          ∃ u ∈ U, u ⊆ t := by
      intro f hNot
      simp only [R, ZFSet.mem_sep, binSeqOfFin_mem_rndBinSeqs, true_and, not_forall] at hNot
      obtain ⟨dW, hdW, hSubD, hNo⟩ := hNot
      obtain ⟨d1, rfl⟩ := mem_omega_iff.mp hdW
      rw [dom_binSeqOfFin] at hSubD
      have hLe : n ≤ d1 := by
        by_contra hlt; push Not at hlt; exact ZFSet.mem_irrefl _ (hSubD (zfNat_mem_iff.mpr hlt))
      push Not at hNo; exact ⟨d1, hLe, hNo⟩
    let dOf : (Fin n → Bool) → ℕ := fun f =>
      if h : binSeqOfFin.{u} n f ∉ R then (hFailN f h).choose else n
    let D := max n (Finset.univ.sup dOf)
    have hnLeD : n ≤ D := le_max_left _ _
    let MissN : Finset (Fin n → Bool) := Finset.univ \ cantorLevelSet R n
    let HitD : Finset (Fin D → Bool) := Finset.univ.filter fun g =>
      ∃ u ∈ U, u ⊆ binSeqOfFin.{u} D g
    let sp := splitFinBool hnLeD
    have hProdLe : 2 ^ (D - n) * MissN.card ≤ HitD.card := by
      have hCardP : (MissN ×ˢ (Finset.univ : Finset (Fin (D - n) → Bool))).card =
          2 ^ (D - n) * MissN.card := by
        rw [Finset.card_product, Finset.card_univ, Fintype.card_pi]
        simp only [Fintype.card_bool, Finset.prod_const, Finset.card_univ, Fintype.card_fin]; ring
      rw [← hCardP]
      refine Finset.card_le_card_of_injOn (fun p => sp.symm p) (fun p hp => ?_)
        (fun _ _ _ _ h => sp.symm.injective h)
      have hpNot : binSeqOfFin.{u} n p.1 ∉ R := fun hIn =>
        (Finset.mem_sdiff.mp (Finset.mem_product.mp hp).1).2
          ((cantorLevelSet_mem_iff _ n p.1).mpr hIn)
      have hSpec := (hFailN p.1 hpNot).choose_spec
      let df := (hFailN p.1 hpNot).choose
      have hdfLeD : df ≤ D := by
        have h1 : df = dOf p.1 := by simp [dOf, hpNot, df]
        have h2 : dOf p.1 ≤ Finset.univ.sup dOf := Finset.le_sup (Finset.mem_univ p.1)
        exact (h1 ▸ h2).trans (le_max_right _ _)
      let g := sp.symm p
      let gdf := binSeqOfFin.{u} df (fun i => g ⟨i.val, Nat.lt_of_lt_of_le i.isLt hdfLeD⟩)
      have hSubDf : binSeqOfFin.{u} n p.1 ⊆ gdf := by
        rw [binSeqOfFin_subset_iff hSpec.1]; intro i
        exact (congrFun (congrArg Prod.fst (sp.apply_symm_apply p)) i).symm
      obtain ⟨u, huU, hug⟩ := hSpec.2 gdf (binSeqOfFin_mem_rndLevel df _) hSubDf
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, u, huU, fun pr hpr =>
        ((binSeqOfFin_subset_iff hdfLeD _ g).mpr (fun _ => rfl)) (hug hpr)⟩
    have hBndD := hHitBound D
    have hPow : 2 ^ D = 2 ^ (D - n) * 2 ^ n := by rw [← pow_add, Nat.sub_add_cancel hnLeD]
    have hMul : 2 ^ (D - n) * (2 * (k + 1) * MissN.card) ≤ 2 ^ (D - n) * 2 ^ n := by
      have h1 : 2 * (k + 1) * (2 ^ (D - n) * MissN.card) ≤ 2 ^ D :=
        (Nat.mul_le_mul_left _ hProdLe).trans hBndD
      linarith [hPow]
    have hCancel := Nat.le_of_mul_le_mul_left hMul (Nat.pos_of_ne_zero (by positivity))
    have hCardMiss : MissN.card = 2 ^ n - (cantorLevelSet R n).card := by
      rw [Finset.card_sdiff, Finset.inter_univ, Finset.card_univ, Fintype.card_pi]
      simp [Fintype.card_bool]
    have hCardLe : (cantorLevelSet R n).card ≤ 2 ^ n := by
      have := Finset.card_le_univ (cantorLevelSet R n)
      simpa [Fintype.card_pi, Fintype.card_bool] using this
    rw [hCardMiss] at hCancel
    zify [hCardLe] at hCancel ⊢
    nlinarith

/-- Helper: build the ground-model null code `d ∈ funsIn M ω (𝒫^M(rndBinSeqs))` from `Sl`. -/
private theorem build_ground_nullCode_from_slalom (M : CTM.{u}) {ι Sl : ZFSet.{u}}
    (hιM : ι ∈ M.carrier)
    (hιF : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} ι)
    (hSlM : Sl ∈ M.carrier)
    (hSlF : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn M.carrier (finLevelPairs M.carrier)) Sl)
    (hSlCard : ∀ m : ℕ, ∃ g ∈ funsIn M.carrier (sacksIndexSet M.carrier (zfNat.{u} m))
      (finLevelPairs M.carrier), apply Sl (zfNat.{u} m) = ran g) :
    let U : ZFSet.{u} → ZFSet.{u} := fun k =>
      ZFSet.sep (fun u => ∃ j ∈ ZFSet.omega.{u}, ∃ p ∈ apply Sl (apply ι (ZFSet.pair k j)),
        SmallPair M.carrier ι k j p ∧ ∃ D ∈ ZFSet.omega.{u},
        ∃ S ∈ powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair D S ∧ u ∈ S) rndBinSeqs.{u}
    let R : ZFSet.{u} → ZFSet.{u} := fun k =>
      ZFSet.sep (fun t => ∀ d ∈ ZFSet.omega.{u}, dom t ⊆ d →
        ∃ s ∈ rndLevel d, t ⊆ s ∧ ∀ u ∈ U k, ¬ (u ⊆ s)) rndBinSeqs.{u}
    ∃ d ∈ M.carrier, IsNullCodeIn M.carrier d ∧
      ∀ k : ℕ, apply d (zfNat.{u} k) = R (zfNat.{u} k) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hPB : powersetIn M.carrier rndBinSeqs.{u} ∈ M.carrier := powersetIn_mem hB
  have hFP : finLevelPairs M.carrier ∈ M.carrier := finLevelPairs_mem
  have hPFP : powersetIn M.carrier (finLevelPairs M.carrier) ∈ M.carrier := powersetIn_mem hFP
  have h2 : zfNat.{u} 2 ∈ M.carrier := hTrans hW (zfNat_mem_omega 2)
  let U : ZFSet.{u} → ZFSet.{u} := fun k =>
    ZFSet.sep (fun u => ∃ j ∈ ZFSet.omega.{u}, ∃ p ∈ apply Sl (apply ι (ZFSet.pair k j)),
      SmallPair M.carrier ι k j p ∧ ∃ D ∈ ZFSet.omega.{u},
      ∃ S ∈ powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair D S ∧ u ∈ S) rndBinSeqs.{u}
  let R : ZFSet.{u} → ZFSet.{u} := fun k =>
    ZFSet.sep (fun t => ∀ d ∈ ZFSet.omega.{u}, dom t ⊆ d →
      ∃ s ∈ rndLevel d, t ⊆ s ∧ ∀ u ∈ U k, ¬ (u ⊆ s)) rndBinSeqs.{u}
  have hInUDef : Definable2 M.carrier (fun k u => u ∈ U k) := by
    have hCore :=
      (PureDelta0.mem 1 3).toDefinablePred.and <|
      DefinablePred.bex hTrans 2 <| DefinablePred.ex <|
      (PureDelta0.isPair 2 1 0).toDefinablePred.and <|
      DefinablePred.bex hTrans 4 <| (PureDelta0.pair_mem 1 0 8).toDefinablePred.and <|
      DefinablePred.bex hTrans 9 <| (PureDelta0.pair_mem 1 0 11).toDefinablePred.and <|
      DefinablePred.bex hTrans 0 <|
      ((definable3_smallPair hιM hιF).reindex (fun | 0 => 5 | 1 => 4 | _ => 0)).and <|
      DefinablePred.bex hTrans 7 <| DefinablePred.bex hTrans 10 <|
      (PureDelta0.isPair 1 0 2).toDefinablePred.and (PureDelta0.mem 8 0).toDefinablePred
    refine (((((((hCore.reindex
      (fun | 0 => 6 | 1 => 7 | 2 => 0 | 3 => 1 | 4 => 2 | 5 => 3 | 6 => 4 | _ => 5)).spec
      hW).spec hB).spec hPB).spec hιM).spec hPFP).spec hSlM).of_iff fun ρ _ => ?_
    simp only [U, ZFSet.mem_sep, Function.comp_apply, envCons_zero, envCons_succ]
    refine and_congr_right fun _ => exists_congr fun j => and_congr_right fun hjW => ?_
    constructor
    · rintro ⟨_, _, rfl, m, _, hpm, Q, _, hpQ, p, hp, hSm, D, hDW, S, hSP, hpDS, huS⟩
      have hmEq : m = apply ι (ZFSet.pair (ρ 0) j) :=
        (apply_eq_of_mem (isFunction_of_isFunc hιF) hpm).symm
      have hQEq : Q = apply Sl m := (apply_eq_of_mem (isFunction_of_isFunc hSlF) hpQ).symm
      rw [hQEq, hmEq] at hp
      exact ⟨p, hp, hSm, D, hDW, S, hSP, hpDS, huS⟩
    · rintro ⟨p, hp, hSm, D, hDW, S, hSP, hpDS, huS⟩
      have hkW : ρ 0 ∈ ZFSet.omega.{u} := hSm.1
      have hkj := ZFSet.pair_mem_prod.mpr ⟨hkW, hjW⟩
      have hmW := apply_mem_codomain hιF hkj
      exact ⟨ZFSet.pair (ρ 0) j, pair_mem (hTrans hW hkW) (hTrans hW hjW), rfl,
        apply ι (ZFSet.pair (ρ 0) j), hmW,
        pair_apply_mem (isFunction_of_isFunc hιF) (dom_eq_of_isFunc hιF ▸ hkj),
        apply Sl (apply ι (ZFSet.pair (ρ 0) j)), apply_mem_codomain hSlF hmW,
        pair_apply_mem (isFunction_of_isFunc hSlF) (dom_eq_of_isFunc hSlF ▸ hmW),
        p, hp, hSm, D, hDW, S, hSP, hpDS, huS⟩
  have hInRDef : Definable2 M.carrier (fun k t => t ∈ R k) := by
    have hAvoidU := DefinablePred.ball hTrans 4 <|
      ((hInUDef.reindex (fun | 0 => 3 | _ => 0)).imp (PureDelta0.subset 0 1).toDefinablePred.not)
    have hForm :=
      (PureDelta0.mem 1 3).toDefinablePred.and <|
      DefinablePred.ball hTrans 2 <|
      (PureDelta0.ball_dom 2 (PureDelta0.mem 0 1)).toDefinablePred.imp <|
      DefinablePred.bex hTrans 4 <|
      (pureDelta0_isFunc 1 6 0).toDefinablePred.and <|
      (PureDelta0.subset 3 0).toDefinablePred.and <|
      hAvoidU.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 5)
    refine ((((hForm.reindex (fun | 0 => 3 | 1 => 4 | 2 => 0 | 3 => 1 | _ => 2)).spec
      hW).spec hB).spec h2).of_iff fun ρ _ => ?_
    simp only [R, ZFSet.mem_sep, Function.comp_apply, envCons_zero, envCons_succ]
    refine and_congr_right fun _ => forall_congr' fun d => imp_congr_right fun hdW =>
      imp_congr (forall_congr' fun _ => Iff.rfl) (exists_congr fun s => ?_)
    exact ⟨fun ⟨_, hsF, hts, hAv⟩ =>
        ⟨(mem_rndLevel hdW).mpr hsF, hts, fun u hu => hAv u (ZFSet.sep_subset hu) hu⟩,
      fun ⟨hsL, hts, hAv⟩ => ⟨ZFSet.sep_subset hsL, (mem_rndLevel hdW).mp hsL, hts,
        fun u _ hu => hAv u hu⟩⟩
  have hRM : ∀ k ∈ ZFSet.omega.{u}, R k ∈ M.carrier := fun k hk => by
    have hEq : R k = ZFSet.sep (fun t => t ∈ R k) rndBinSeqs.{u} :=
      ZFSet.ext fun t => by simp [R]
    exact hEq ▸ sep_mem_of_definable
      ((hInRDef.spec (hTrans hW hk)).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]) hB
  have hEqRDef : Definable2 M.carrier (fun k T => T = R k) := by
    have hForm :=
      (DefinablePred.ball hTrans 1 (hInRDef.reindex (fun | 0 => 1 | _ => 0))).and <|
      (DefinablePred.ball hTrans 2 ((hInRDef.reindex (fun | 0 => 1 | _ => 0)).imp
        (PureDelta0.mem 0 2).toDefinablePred))
    refine ((hForm.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hB).of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact ⟨fun ⟨h1, h2'⟩ => ZFSet.ext fun t => ⟨h1 t, fun ht => h2' t (ZFSet.sep_subset ht) ht⟩,
      fun hEq => hEq ▸ ⟨fun _ h => h, fun _ _ h => h⟩⟩
  obtain ⟨d, hdM, hdF, hdSpec⟩ := exists_selector_of_definable (M := M.carrier) hW hPB hEqRDef
    fun k hk => ⟨R k, (mem_powersetIn hB).mpr ⟨hRM k hk, ZFSet.sep_subset⟩, rfl⟩
  have hdVal : ∀ k : ℕ, apply d (zfNat.{u} k) = R (zfNat.{u} k) := fun k =>
    hdSpec (zfNat.{u} k) (zfNat_mem_omega k)
  refine ⟨d, hdM, ⟨(mem_funsIn hW hPB).mpr ⟨hdM, hdF⟩, fun k => ?_⟩, hdVal⟩
  rw [hdVal k]
  exact pruned_and_dense_of_hit_bound (slalom_hit_bound M hιF hSlCard k)

/-- **Ground-Model Covering of `G_δ` Null Codes**: every `G_δ` null code `c ∈ M[G]` is covered by
some ground-model `G_δ` null code `d ∈ M` (`InNullCode x c → InNullCode x d` for all `x ∈ 2^ω`). -/
theorem sacksIter_nullCode_covered_by_ground (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {c : ZFSet.{u}}
    (hc : IsNullCodeIn (M.extend (sacksIterPoset M) hG).carrier c) :
    ∃ d ∈ M.carrier, IsNullCodeIn M.carrier d ∧
      ∀ x ∈ cantorRealsIn (M.extend (sacksIterPoset M) hG).carrier,
        InNullCode x c → InNullCode x d := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend (sacksIterPoset M) hG).carrier
  have : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
  have hSub := subset_genericExtension (sacksIterPoset M) hG.one_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hFP : finLevelPairs M.carrier ∈ M.carrier := finLevelPairs_mem
  obtain ⟨ι, hιM, hιInj⟩ := hasInjectionIn_omega_prod_omega (M := M.carrier)
  obtain ⟨μ, hμFuns, hμBnd⟩ := exists_scale0_bound (N := M.carrier) hιM hιInj.1
  obtain ⟨hμM, hμF⟩ := mem_omegaFunsIn.mp hμFuns
  obtain ⟨F, hFFuns, hFSpec⟩ := exists_nullCode_slicing_fn (M_cls := M.carrier) (N := MG) hSub
    hιM hιInj.1 hιInj hμM hμF hμBnd hc
  obtain ⟨Sl, hSlFuns, hSlSpec⟩ := sacksIter_slalom M hG hFP hFFuns
  obtain ⟨hSlM, hSlF⟩ := (mem_funsIn hW (powersetIn_mem hFP)).mp hSlFuns
  obtain ⟨d, hdM, hdNull, hdVal⟩ := build_ground_nullCode_from_slalom M hιM hιInj.1 hSlM hSlF
    (fun m => (hSlSpec m).2)
  refine ⟨d, hdM, hdNull, fun x hx hxc k hxRk => ?_⟩
  have hxF := (mem_cantorRealsIn.mp hx).2
  obtain ⟨μk, hμk⟩ := mem_omega_iff.mp (apply_mem_codomain hμF (zfNat_mem_omega k))
  apply hxc μk
  rw [← hμk, inTreeBody_iff_restrict hxF]
  by_contra hNotAll; push Not at hNotAll
  obtain ⟨n0, hn0⟩ := hNotAll
  obtain ⟨Mseq, hM0, hMMono, hMGe, hMSpec⟩ := hFSpec k
  have hNotAt : restrict x (zfNat.{u} (Mseq n0)) ∉ apply c (apply μ (zfNat.{u} k)) := by
    intro hIn; apply hn0
    have hEqR : restrict x (zfNat.{u} n0) =
        restrict (restrict x (zfNat.{u} (Mseq n0))) (zfNat.{u} n0) := by
      refine ZFSet.ext fun pr => ?_; rw [mem_restrict, mem_restrict, mem_restrict]
      exact ⟨fun ⟨h1, a, ha, b, hEq⟩ => ⟨⟨h1, a, zfNat_subset_of_le' (hMGe n0) ha, b, hEq⟩,
          a, ha, b, hEq⟩, fun ⟨⟨h1, _⟩, a, ha, b, hEq⟩ => ⟨h1, a, ha, b, hEq⟩⟩
    have hDom : dom (restrict x (zfNat.{u} (Mseq n0))) = zfNat.{u} (Mseq n0) :=
      dom_eq_of_isFunc ((mem_rndLevel (zfNat_mem_omega (Mseq n0))).mp
        (restrict_mem_rndLevel_of_cantor hxF (Mseq n0)))
    rw [hEqR, hμk]
    exact (hc.2 μk).1.1.2 _ (hμk ▸ hIn) (zfNat.{u} n0) (zfNat_mem_omega n0)
      (hDom.symm ▸ zfNat_subset_of_le' (hMGe n0))
  classical
  have hEx : ∃ r, restrict x (zfNat.{u} (Mseq r)) ∉ apply c (apply μ (zfNat.{u} k)) := ⟨n0, hNotAt⟩
  let r := Nat.find hEx
  have hrNot : restrict x (zfNat.{u} (Mseq r)) ∉ apply c (apply μ (zfNat.{u} k)) :=
    Nat.find_spec hEx
  have hrPos : 0 < r := by
    by_contra h0; push Not at h0
    have hr0 : r = 0 := by omega
    rw [hr0, hM0, hμk] at hrNot
    have hEmp : restrict x (zfNat.{u} 0) = ∅ := ZFSet.ext fun _ => by simp [mem_restrict, zfNat]
    exact hrNot (hEmp ▸ (hc.2 μk).1.2.1)
  let j := r - 1
  have hrEq : r = j + 1 := by omega
  have hjIn : restrict x (zfNat.{u} (Mseq j)) ∈ apply c (apply μ (zfNat.{u} k)) := by
    by_contra hNotJ
    exact Nat.find_min hEx (by omega : j < r) hNotJ
  rw [hrEq] at hrNot
  obtain ⟨S, hSMG, hFEq, hSmMG, hSInc⟩ := hMSpec j
  let u := restrict x (zfNat.{u} (Mseq (j + 1)))
  have huLev := restrict_mem_rndLevel_of_cantor hxF (Mseq (j + 1))
  have hResEq : restrict u (zfNat.{u} (Mseq j)) = restrict x (zfNat.{u} (Mseq j)) := by
    refine ZFSet.ext fun pr => ?_; rw [mem_restrict, mem_restrict, mem_restrict]
    exact ⟨fun ⟨⟨h1, _⟩, a, ha, b, hEq⟩ => ⟨h1, a, ha, b, hEq⟩,
      fun ⟨h1, a, ha, b, hEq⟩ =>
        ⟨⟨h1, a, zfNat_subset_of_le' (hMMono j) ha, b, hEq⟩, a, ha, b, hEq⟩⟩
  have huS : u ∈ S := hSInc u huLev hrNot (hResEq ▸ hjIn)
  have hkj := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega j⟩
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hιInj.1 hkj)
  have hInSl : ZFSet.pair (zfNat.{u} (Mseq (j + 1))) S ∈
      apply Sl (apply ι (ZFSet.pair (zfNat.{u} k) (zfNat.{u} j))) := by
    rw [← hFEq, hm]; exact (hSlSpec m).1
  have hInFP : ZFSet.pair (zfNat.{u} (Mseq (j + 1))) S ∈ finLevelPairs M.carrier := by
    have hSlPow := apply_mem_codomain hSlF (zfNat_mem_omega m)
    exact ((mem_powersetIn hFP).mp hSlPow).2 (hm ▸ hInSl)
  obtain ⟨_, D0, _, S0, hS0PM, hPairEq, hS0Sub⟩ := ZFSet.mem_sep.mp hInFP
  obtain ⟨hDEq, hSEq⟩ := ZFSet.pair_inj.mp hPairEq
  rw [← hSEq] at hS0PM hS0Sub
  rw [← hDEq] at hS0Sub
  let B_S : Finset (Fin (Mseq (j + 1)) → Bool) :=
    Finset.univ.filter fun f => binSeqOfFin.{u} (Mseq (j + 1)) f ∈ S
  have hSMem : ∀ t, t ∈ S ↔ ∃ f ∈ B_S, t = binSeqOfFin.{u} (Mseq (j + 1)) f := by
    intro t; constructor
    · intro ht
      obtain ⟨f, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel (hS0Sub ht)
      exact ⟨f, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ht⟩, rfl⟩
    · rintro ⟨f, hf, rfl⟩; exact (Finset.mem_filter.mp hf).2
  have hSmM : SmallPair M.carrier ι (zfNat.{u} k) (zfNat.{u} j)
      (ZFSet.pair (zfNat.{u} (Mseq (j + 1))) S) :=
    (smallPair_iff_card (N := M.carrier) hιInj.1 k j (Mseq (j + 1)) B_S hSMem
      ((mem_powersetIn hB).mp hS0PM).1 hm).mpr
      ((smallPair_iff_card (N := MG) hιInj.1 k j (Mseq (j + 1)) B_S hSMem hSMG hm).mp hSmMG)
  have huR : u ∈ apply d (zfNat.{u} k) :=
    hxRk u (ZFSet.sep_subset huLev) (fun _ h => (mem_restrict.mp h).1)
  rw [hdVal k] at huR
  have hDomU : dom u ⊆ zfNat.{u} (Mseq (j + 1)) := by
    rw [dom_eq_of_isFunc ((mem_rndLevel (zfNat_mem_omega (Mseq (j + 1)))).mp huLev)]
  obtain ⟨s, _, hus, hsAv⟩ := (ZFSet.mem_sep.mp huR).2 (zfNat.{u} (Mseq (j + 1)))
    (zfNat_mem_omega _) hDomU
  exact hsAv u (ZFSet.mem_sep.mpr ⟨ZFSet.sep_subset huLev, zfNat.{u} j, zfNat_mem_omega j,
    ZFSet.pair (zfNat.{u} (Mseq (j + 1))) S, hInSl, hSmM,
    zfNat.{u} (Mseq (j + 1)), zfNat_mem_omega _, S, hS0PM, rfl, huS⟩) hus

/-- **Sierpiński Set Preservation**: every ground-model Sierpiński set `S ∈ M` remains a
Sierpiński set in the generic extension `M[G]` by `sacksIterPoset M`. -/
theorem sacksIter_preserves_sierpinskiSet (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {S : ZFSet.{u}}
    (hSM : S ∈ M.carrier) (hSUnc : ¬ IsCountableIn M.carrier S)
    (hSSub : S ⊆ cantorRealsIn M.carrier)
    (hSSier : ∀ c ∈ M.carrier, IsNullCodeIn M.carrier c →
      IsCountableIn M.carrier (ZFSet.sep (fun x => InNullCode x c) S)) :
    let MG := (M.extend (sacksIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
    S ∈ MG ∧ ¬ IsCountableIn MG S ∧ S ⊆ cantorRealsIn MG ∧
      ∀ c ∈ MG, IsNullCodeIn MG c →
        IsCountableIn MG (ZFSet.sep (fun x => InNullCode x c) S) := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend (sacksIterPoset M) hG).carrier
  have : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
  have hSub := subset_genericExtension (sacksIterPoset M) hG.one_mem
  have hSSubMG : S ⊆ cantorRealsIn MG := fun x hx =>
    let ⟨hxM, hxF⟩ := mem_cantorRealsIn.mp (hSSub hx)
    mem_cantorRealsIn.mpr ⟨hSub hxM, hxF⟩
  refine ⟨hSub hSM, sacksIter_preserves_uncountable M hG hSM hSUnc, hSSubMG,
    fun c _ hc => ?_⟩
  obtain ⟨d, hdM, hdNull, hCover⟩ := sacksIter_nullCode_covered_by_ground M hG hc
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hcF := ((mem_funsIn (M := MG) (hSub hW) (powersetIn_mem (M := MG) (hSub hB))).mp hc.1).2
  have hdF := ((mem_funsIn (M := M.carrier) hW (powersetIn_mem (M := M.carrier) hB)).mp hdNull.1).2
  have hSepCMG : ZFSet.sep (fun x => InNullCode x c) S ∈ MG :=
    sep_inNullCode_mem (M := MG) (hSub hSM)
      ((mem_funsIn (M := MG) (hSub hW) (powersetIn_mem (M := MG) (hSub hB))).mp hc.1).1 hcF
  have hSepDM : ZFSet.sep (fun x => InNullCode x d) S ∈ M.carrier :=
    sep_inNullCode_mem (M := M.carrier) hSM hdM hdF
  obtain ⟨f, hfM, hfInj⟩ := hSSier d hdM hdNull
  exact isCountableIn_of_subset hSepCMG (hSub hSepDM)
    (fun x hx => let ⟨hxS, hxc⟩ := ZFSet.mem_sep.mp hx
      ZFSet.mem_sep.mpr ⟨hxS, hCover x (hSSubMG hxS) hxc⟩)
    ⟨f, hSub hfM, hfInj⟩

/-- **`ExistsSierpinskiSetIn` in Iterated Sacks Forcing** over any ground model of `CH`. -/
theorem sacksIter_existsSierpinskiSetIn (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    ExistsSierpinskiSetIn (M.extend (sacksIterPoset M) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  obtain ⟨S, hSM, hSUnc, hSSub, hSSier⟩ := chIn_implies_existsSierpinskiSetIn hCH
  exact ⟨S, sacksIter_preserves_sierpinskiSet M hG hSM hSUnc hSSub hSSier⟩

end SierpinskiPreservation

end TopologyByExample.Forcing
