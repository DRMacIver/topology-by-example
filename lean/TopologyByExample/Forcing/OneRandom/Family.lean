/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Defs
public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.PartitionTight.Pieces
public import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Strings
import TopologyByExample.Forcing.ProperPreservation.Decided
import TopologyByExample.Forcing.RandomGuess.Uniformity
import TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.RandomGuess.Uniformity
import all TopologyByExample.Forcing.Universe.Borel

/-!
# Small families of sets of natural numbers in transitive models

A family of sets of natural numbers is small in a transitive model `V` of set theory if it is given
by a set in `V` which `V` injects into `ℵ₁`. We show that the images of small families under
arithmetical maps are small, and we express the covering number of the ideal of meagre sets and the
splitting number by small families.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OneRandom

open TransitiveModel PartitionForcing PartitionTight CreatureQSet Encodable Filter

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {𝒜 : Set (Set ℕ)}

/-- The family is given by a set in the model which the model injects into `ℵ₁`. -/
def SmallIn (V : Set ZFSet.{u}) [TransitiveModel V] (𝒜 : Set (Set ℕ)) : Prop :=
  ∃ D ∈ V, HasInjectionIn V D (aleph1In V) ∧ D ⊆ powersetIn V ZFSet.omega ∧
    ∀ S : Set ℕ, natSet S ∈ D ↔ S ∈ 𝒜

/-- The graph of a function as a set of natural numbers. -/
@[expose] def gr (f : ℕ → ℕ) : Set ℕ := {k | f k.unpair.1 = k.unpair.2}

@[simp] theorem pair_mem_gr {f : ℕ → ℕ} {n i : ℕ} : Nat.pair n i ∈ gr f ↔ f n = i := by simp [gr]

theorem gr_injective : Function.Injective gr := fun f g h ↦ funext fun n ↦ by
  have := pair_mem_gr.mp (h ▸ pair_mem_gr.mpr rfl : Nat.pair n (f n) ∈ gr g)
  exact this.symm

/-- Arithmetical functions are given by their graphs. -/
theorem ar_gr {𝒱 : Set (Set ℕ)} (h𝒱 : ArithClosed 𝒱) {f : ℕ → ℕ} :
    (Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2) ↔ gr f ∈ 𝒱 := by
  constructor
  · intro h
    have := h.comp h𝒱 Primrec.unpair
    unfold Ar at this
    simpa [gr] using this
  · intro h
    have h1 : Ar 𝒱 fun k : ℕ ↦ k ∈ gr f := by unfold Ar; simpa using h
    exact (h1.comp h𝒱 (Primrec₂.natPair)).of_iff fun p ↦ pair_mem_gr

namespace SmallIn

/-- The members of a small family belong to the model. -/
theorem mem (h : SmallIn V 𝒜) {S : Set ℕ} (hS : S ∈ 𝒜) : S ∈ reals V := by
  obtain ⟨D, -, -, hD, hA⟩ := h
  exact ((mem_powersetIn omega_mem).mp (hD ((hA S).mpr hS))).1

/-- Small families remain small in larger models with the same `ℵ₁`. -/
theorem mono (h : SmallIn V 𝒜) (hVW : V ⊆ W) (h1 : aleph1In V = aleph1In W) : SmallIn W 𝒜 := by
  obtain ⟨D, hD, ⟨i, hi, hii⟩, hDω, hA⟩ := h
  exact ⟨D, hVW hD, ⟨i, hVW hi, h1 ▸ hii⟩, fun x hx ↦
    have h := (mem_powersetIn omega_mem).mp (hDω hx)
    (mem_powersetIn omega_mem).mpr ⟨hVW h.1, h.2⟩, hA⟩

/-- **Images** of small families under arithmetical maps are small. -/
theorem image (h : SmallIn V 𝒜) {φ : Set ℕ → Set ℕ → Set ℕ}
    (hφ : UAr V fun S U (n : ℕ) ↦ n ∈ φ S U) {U : Set ℕ} (hU : U ∈ reals V) :
    SmallIn V ((fun S ↦ φ S U) '' 𝒜) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := powersetIn_mem hω
  obtain ⟨P, hPd, hPφ⟩ := hφ
  obtain ⟨D, hD, hDi, hDω, hA⟩ := id h
  have hU' : natSet.{u} U ∈ V := hU
  let R (y x : ZFSet.{u}) : Prop := ∀ n ∈ ZFSet.omega.{u}, (n ∈ y ↔ P x (natSet U) n)
  have hR : Definable2 V R := by unfold R; zfdef [hPd]
  have hRφ {S T : Set ℕ} (hS : S ∈ 𝒜) : R (natSet T) (natSet S) ↔ φ S U = T := by
    have h1 (n : ℕ) : P (natSet S) (natSet U) (zfNat n) ↔ n ∈ φ S U :=
      (hPφ S U (h.mem hS) hU n).trans (by simp)
    constructor
    · intro hR
      ext n
      rw [← h1, ← hR _ (zfNat_mem_omega n), zfNat_mem_natSet]
    · rintro rfl n hn
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [h1, zfNat_mem_natSet]
  have hin {S : Set ℕ} (hS : S ∈ 𝒜) : φ S U ∈ reals V := by
    have h1 := UAr.ar ⟨P, hPd, hPφ⟩ (h.mem hS) hU
    unfold Ar at h1
    simpa using h1
  let E := ZFSet.sep (fun y ↦ ∃ x ∈ D, R y x) (powersetIn V ZFSet.omega)
  have hE : E ∈ V := sep_mem_of_definable (by zfdef [hR]) hP
  have hEm (T : Set ℕ) : natSet T ∈ E ↔ T ∈ (fun S ↦ φ S U) '' 𝒜 := by
    rw [ZFSet.mem_sep, mem_powersetIn hω]
    constructor
    · rintro ⟨-, x, hx, hR⟩
      obtain ⟨S, rfl⟩ := exists_natSet ((mem_powersetIn hω).mp (hDω hx)).2
      exact ⟨S, (hA S).mp hx, (hRφ ((hA S).mp hx)).mp hR⟩
    · rintro ⟨S, hS, rfl⟩
      exact ⟨⟨hin hS, natSet_subset _⟩, _, (hA S).mpr hS, (hRφ hS).mpr rfl⟩
  refine ⟨E, hE, hasInjectionIn_trans hE hD aleph1In_mem
    (ProperPreservation.hasInjectionIn_of_determined hE hD hR
      (fun y hy ↦ (ZFSet.mem_sep.mp hy).2) fun y hy y' hy' x hx h1 h2 ↦ ?_) hDi,
    ZFSet.sep_subset, hEm⟩
  obtain ⟨S, rfl⟩ := exists_natSet ((mem_powersetIn hω).mp (hDω hx)).2
  obtain ⟨T, rfl⟩ := exists_natSet ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp hy).1).2
  obtain ⟨T', rfl⟩ := exists_natSet ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp hy').1).2
  have hS := (hA S).mp hx
  rw [← (hRφ hS).mp h1, ← (hRφ hS).mp h2]

end SmallIn

/-! ### The covering number -/

/-- If the covering number is `ℵ₁`, there is a small family of nowhere dense trees which covers all
the points in the model. -/
theorem exists_trees (h : MeagreCoveringEqAleph1In V) : ∃ 𝒯, SmallIn V 𝒯 ∧
    (∀ T ∈ 𝒯, ∀ s : Str, ∃ t : Str, s <+: t ∧ encode t ∉ T) ∧
      ∀ x : ℕ → Bool, (Ar (reals V) fun i ↦ x i = true) → ∃ T ∈ 𝒯, ∀ k, encode (seg x k) ∈ T := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hB := rndBinSeqs_mem (M := V)
  have hP := powersetIn_mem hω
  obtain ⟨K, hK, hKs⟩ := exists_coding (W := V)
  obtain ⟨ℱ, hℱ, hℱi, hℱn, hℱc⟩ := h
  let R (y T : ZFSet.{u}) : Prop := ∀ n ∈ ZFSet.omega.{u},
    (n ∈ y ↔ ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair s n ∈ K ∧ s ∈ T)
  have hR : Definable2 V R := by unfold R; zfdef
  let co (T : ZFSet.{u}) : Set ℕ := {n | ∃ s : Str, encode s = n ∧ toSet s ∈ T}
  have hco (T : ZFSet.{u}) (s : Str) : encode s ∈ co T ↔ toSet s ∈ T :=
    ⟨fun ⟨s', he, hs⟩ ↦ encode_injective he ▸ hs, fun h ↦ ⟨s, rfl, h⟩⟩
  have hRc (S : Set ℕ) (T : ZFSet.{u}) : R (natSet S) T ↔ S = co T := by
    have h1 (n : ℕ) : (∃ s ∈ rndBinSeqs.{u}, ZFSet.pair s (zfNat n) ∈ K ∧ s ∈ T) ↔ n ∈ co T := by
      constructor
      · rintro ⟨s, hs, h1, h2⟩
        obtain ⟨s, rfl⟩ := exists_toSet hs
        exact ⟨s, (hKs s n).mp h1, h2⟩
      · rintro ⟨s, he, hs⟩
        exact ⟨_, toSet_mem s, (hKs s n).mpr he, hs⟩
    constructor
    · intro hR
      ext n
      rw [← h1, ← hR _ (zfNat_mem_omega n), zfNat_mem_natSet]
    · rintro rfl n hn
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [h1, zfNat_mem_natSet]
  have hcoV {T : ZFSet.{u}} (hT : T ∈ ℱ) : co T ∈ reals V := by
    have hTV : T ∈ V := trans hℱ hT
    refine mem_reals (P := fun n ↦ ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair s n ∈ K ∧ s ∈ T) (by zfdef)
      fun n ↦ ?_
    have := (hRc (co T) T).mpr rfl _ (zfNat_mem_omega n)
    rw [← this, zfNat_mem_natSet]
  let E := ZFSet.sep (fun y ↦ ∃ T ∈ ℱ, R y T) (powersetIn V ZFSet.omega)
  have hE : E ∈ V := sep_mem_of_definable (by zfdef [hR]) hP
  have hEm (S : Set ℕ) : natSet S ∈ E ↔ ∃ T ∈ ℱ, S = co T := by
    rw [ZFSet.mem_sep, mem_powersetIn hω]
    constructor
    · rintro ⟨-, T, hT, hR⟩
      exact ⟨T, hT, (hRc S T).mp hR⟩
    · rintro ⟨T, hT, rfl⟩
      exact ⟨⟨hcoV hT, natSet_subset _⟩, T, hT, (hRc _ T).mpr rfl⟩
  refine ⟨{S | ∃ T ∈ ℱ, S = co T}, ⟨E, hE, hasInjectionIn_trans hE hℱ aleph1In_mem
    (ProperPreservation.hasInjectionIn_of_determined hE hℱ hR (fun y hy ↦ (ZFSet.mem_sep.mp hy).2)
      fun y hy y' hy' T hT h1 h2 ↦ ?_) hℱi, ZFSet.sep_subset, hEm⟩, ?_, fun x hx ↦ ?_⟩
  · obtain ⟨S, rfl⟩ := exists_natSet ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp hy).1).2
    obtain ⟨S', rfl⟩ := exists_natSet ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp hy').1).2
    rw [(hRc S T).mp h1, (hRc S' T).mp h2]
  · rintro _ ⟨T, hT, rfl⟩ s
    obtain ⟨t, ht, hst, htT⟩ := (hℱn T hT).2 _ (toSet_mem s)
    obtain ⟨t, rfl⟩ := exists_toSet ht
    exact ⟨t, toSet_subset.mp hst, mt (hco T t).mp htT⟩
  · obtain ⟨X, hX, hXs⟩ := RandomGuess.exists_point hx
    obtain ⟨T, hT, hXT⟩ := hℱc X hX
    exact ⟨_, ⟨T, hT, rfl⟩, fun k ↦ (hco T _).mpr (hXT _ (toSet_mem _) ((hXs _).mpr (by simp)))⟩

private theorem code_mem {f : ℕ → ℕ} : BorelIn.code.{u} f ∈ V ↔ gr f ∈ reals V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  constructor
  · intro h
    refine mem_reals (P := fun k ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair i j) k ∈ φ ∧ ZFSet.pair i j ∈ BorelIn.code f) (by zfdef) fun k ↦ ?_
    simp only [exists_nat, hp, BorelIn.pair_code]
    exact ⟨by rintro ⟨i, j, rfl, h⟩; exact pair_mem_gr.mpr h,
      fun h ↦ ⟨_, _, (Nat.pair_unpair k).symm, h⟩⟩
  · intro h
    have hG : natSet.{u} (gr f) ∈ V := h
    have he : BorelIn.code.{u} f = ZFSet.pairSep (fun i j ↦ ∃ k ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair i j) k ∈ φ ∧ k ∈ natSet (gr f)) ZFSet.omega ZFSet.omega := by
      ext z
      constructor
      · intro hz
        obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp ((BorelIn.isFunc_code f).1 hz)
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        exact RandomGuess.pair_mem_pairSep.mpr ⟨hi, hj, _, zfNat_mem_omega _, (hp _ _ _).mpr rfl,
          zfNat_mem_natSet.mpr (pair_mem_gr.mpr (BorelIn.pair_code.mp hz))⟩
      · intro hz
        obtain ⟨i, hi, j, hj, rfl, k, hk, h1, h2⟩ := ZFSet.mem_pairSep.mp hz
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        rw [hp] at h1
        exact BorelIn.pair_code.mpr (pair_mem_gr.mp (h1 ▸ zfNat_mem_natSet.mp h2))
    rw [he]
    exact pairSep_mem (by zfdef) hω hω

/-- If the covering number is not `ℵ₁`, each small family of functions has a function which agrees
infinitely often with each member. -/
theorem exists_frequently_eq (hcov : ¬ MeagreCoveringEqAleph1In V) (h : SmallIn V 𝒜) :
    ∃ g : ℕ → ℕ, gr g ∈ reals V ∧ ∀ f, gr f ∈ 𝒜 → ∃ᶠ n in atTop, f n = g n := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  have hF : omegaFunsIn V ∈ V := omegaFunsIn_mem
  obtain ⟨D, hD, hDi, hDω, hA⟩ := id h
  let R (x y : ZFSet.{u}) : Prop := ∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
    (ZFSet.pair i j ∈ x ↔ ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair i j) k ∈ φ ∧ k ∈ y)
  have hR : Definable2 V R := by unfold R; zfdef
  have hRc (f : ℕ → ℕ) (S : Set ℕ) : R (BorelIn.code f) (natSet S) ↔ S = gr f := by
    have h1 : R (BorelIn.code f) (natSet S) ↔ ∀ i j : ℕ, f i = j ↔ Nat.pair i j ∈ S := by
      constructor
      · intro h i j
        have := h _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)
        simpa only [exists_nat, hp, BorelIn.pair_code, zfNat_mem_natSet, exists_eq_left] using this
      · intro h i hi j hj
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        simpa only [exists_nat, hp, BorelIn.pair_code, zfNat_mem_natSet, exists_eq_left] using h i j
    rw [h1]
    constructor
    · intro h
      ext k
      rw [← Nat.pair_unpair k, ← h, pair_mem_gr]
    · rintro rfl i j
      exact pair_mem_gr.symm
  let X := ZFSet.sep (fun x ↦ ∃ y ∈ D, R x y) (omegaFunsIn V)
  have hX : X ∈ V := sep_mem_of_definable (by zfdef [hR]) hF
  have hid : gr id ∈ reals V := by
    have h𝒱 := arithClosed_reals (V := V)
    exact (ar_gr h𝒱).mp (by simp only [id]; arith h𝒱)
  obtain ⟨g, hg, hgX⟩ := BorelIn.exists_predicts_of_covering hcov hX ZFSet.sep_subset
    (hasInjectionIn_trans hX hD aleph1In_mem
      (ProperPreservation.hasInjectionIn_of_determined hX hD hR
      (fun x hx ↦ (ZFSet.mem_sep.mp hx).2) fun x hx x' hx' y hy h1 h2 ↦ by
        obtain ⟨S, rfl⟩ := exists_natSet ((mem_powersetIn hω).mp (hDω hy)).2
        obtain ⟨f, rfl, -⟩ := BorelIn.exists_code_in (ZFSet.mem_sep.mp hx).1
        obtain ⟨f', rfl, -⟩ := BorelIn.exists_code_in (ZFSet.mem_sep.mp hx').1
        rw [gr_injective (((hRc f S).mp h1).symm.trans ((hRc f' S).mp h2))]) hDi)
    (code_mem.mpr hid)
  refine ⟨g, code_mem.mp hg, fun f hf ↦ frequently_atTop.mpr fun N ↦ ?_⟩
  exact hgX f (ZFSet.mem_sep.mpr ⟨BorelIn.code_mem_iff.mpr (code_mem.mpr (h.mem hf)), _,
    (hA _).mpr hf, (hRc f _).mpr rfl⟩) N

/-- **The covering number.** If no function in the model agrees infinitely often with every member
of a small family of functions, the covering number is `ℵ₁`. -/
theorem meagreCoveringEqAleph1In_of_small (h : SmallIn V 𝒜)
    (hA : ∀ g : ℕ → ℕ, gr g ∈ reals V → ∃ f, gr f ∈ 𝒜 ∧ ∀ᶠ n in atTop, g n ≠ f n) :
    MeagreCoveringEqAleph1In V := by
  by_contra hcov
  obtain ⟨g, hg, hgA⟩ := exists_frequently_eq hcov h
  obtain ⟨f, hf, hfg⟩ := hA g hg
  exact hgA f hf (hfg.mono fun n hn h ↦ hn h.symm)

/-! ### The splitting number -/

private theorem isInfinite_natSet {S : Set ℕ} : IsInfiniteSubOmega (natSet.{u} S) ↔ S.Infinite := by
  constructor
  · refine fun h ↦ Set.infinite_of_forall_exists_gt fun m ↦ ?_
    obtain ⟨n, hn, hmn⟩ := h.2 _ (zfNat_mem_omega m)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (h.1 hn)
    exact ⟨n, zfNat_mem_natSet.mp hn, zfNat_mem_iff.mp hmn⟩
  · refine fun h ↦ ⟨natSet_subset S, fun m hm ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, hn, hmn⟩ := h.exists_gt m
    exact ⟨_, zfNat_mem_natSet.mpr hn, zfNat_mem_iff.mpr hmn⟩

/-- **The splitting number.** If each infinite set of natural numbers in the model is split by a
member of a small family, the splitting number is `ℵ₁`. -/
theorem splittingNumberEqAleph1In_of_small (h : SmallIn V 𝒜)
    (hA : ∀ A ∈ reals V, A.Infinite → ∃ S ∈ 𝒜, (A ∩ S).Infinite ∧ (A \ S).Infinite) :
    SplittingNumberEqAleph1In V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨D, hD, hDi, hDω, hDA⟩ := h
  let E := ZFSet.sep (fun y ↦ ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ y, m ∈ n) D
  have hE : E ∈ V := sep_mem_of_definable (by zfdef) hD
  refine ⟨E, hE, fun S hS ↦ ?_, hasInjectionIn_trans hE hD aleph1In_mem
    (hasInjectionIn_of_subset hE ZFSet.sep_subset) hDi, fun A hA' hi ↦ ?_⟩
  · obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hS
    exact ⟨((mem_powersetIn hω).mp (hDω h1)).2, h2⟩
  · obtain ⟨hAV, hAω⟩ := (mem_powersetIn hω).mp hA'
    obtain ⟨A, rfl⟩ := exists_natSet hAω
    obtain ⟨S, hS, h1, h2⟩ := hA A hAV (isInfinite_natSet.mp hi)
    have e1 : natSet.{u} A ∩ natSet S = natSet (A ∩ S) := by
      ext z
      rw [ZFSet.mem_inter]
      constructor
      · rintro ⟨hz, hz'⟩
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
        exact zfNat_mem_natSet.mpr ⟨zfNat_mem_natSet.mp hz, zfNat_mem_natSet.mp hz'⟩
      · intro hz
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
        have := zfNat_mem_natSet.mp hz
        exact ⟨zfNat_mem_natSet.mpr this.1, zfNat_mem_natSet.mpr this.2⟩
    have e2 : natSet.{u} A \ natSet S = natSet (A \ S) := by
      ext z
      rw [ZFSet.mem_sdiff]
      constructor
      · rintro ⟨hz, hz'⟩
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
        exact zfNat_mem_natSet.mpr ⟨zfNat_mem_natSet.mp hz, mt zfNat_mem_natSet.mpr hz'⟩
      · intro hz
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
        have := zfNat_mem_natSet.mp hz
        exact ⟨zfNat_mem_natSet.mpr this.1, mt zfNat_mem_natSet.mp this.2⟩
    refine ⟨natSet S, ZFSet.mem_sep.mpr ⟨(hDA S).mpr hS,
      (isInfinite_natSet.mpr (h1.mono Set.inter_subset_right)).2⟩, ?_, ?_⟩
    · exact e1 ▸ isInfinite_natSet.mpr h1
    · exact e2 ▸ isInfinite_natSet.mpr h2

end TopologyByExample.Forcing.OneRandom
