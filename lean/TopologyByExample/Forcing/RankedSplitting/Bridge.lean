/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RankedSplitting.Internal
public import TopologyByExample.Forcing.SplittingCompacta.Bridge
public import TopologyByExample.Theorems.SplittingCompacta.Ranked
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Interpreting the coloring property in the universe

We code sequences of relations on `ω₁` and sequences of natural numbers as functions in
the universe of sets. The support and coloring requirements translate in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel OrdinalCombinatorics TopologyByExample.SplittingCompacta

namespace Ranked

private abbrev Code := Set (OmegaOne × OmegaOne)

variable {A B D N r : ZFSet.{0}} {X L : OmegaOne → Set (OmegaOne × OmegaOne)}
  {i j a : OmegaOne} {m v : ℕ}

private theorem level_iff {X L Z : Code} {n : ℕ} :
    Level (enc pr X) (enc pr L) (enc pr Z) (val j) (val a) (zfNat n) ↔ PairLevel X L Z j a n := by
  constructor
  · rintro ⟨d, hd0, hL, hne, hb⟩
    obtain ⟨d, hd, rfl⟩ := mem_val.mp hd0
    rw [← val_num, pair_mem_enc] at hL
    rw [pair_mem_enc, pair_mem_enc] at hne
    refine ⟨d, hd, hL, hne, fun b hbd0 ↦ ?_⟩
    have := hb _ (val_mem_val.mpr hbd0)
    rwa [pair_mem_enc, pair_mem_enc] at this
  · rintro ⟨d, hd0, hL, hne, hb⟩
    refine ⟨_, val_mem_val.mpr hd0, ?_, ?_, fun b hbd0 ↦ ?_⟩
    · rwa [← val_num, pair_mem_enc]
    · rwa [pair_mem_enc, pair_mem_enc]
    · obtain ⟨b, hbd, rfl⟩ := mem_val.mp hbd0
      rw [pair_mem_enc, pair_mem_enc]
      exact hb b hbd

private def Names (D A : ZFSet.{0}) (X : OmegaOne → Code) : Prop :=
  ZFSet.IsFunc (aleph1In U) D A ∧ ∀ t, ZFSet.pair (val t) (enc pr (X t)) ∈ A

private theorem at_iff (hA : Names D A X) (hB : Names D B L) {t u : OmegaOne} {n : ℕ} :
    At D A B (val j) (val a) (val t) (val u) (zfNat n) ↔ PairLevel (X t) (L t) (X u) j a n := by
  constructor
  · rintro ⟨x, -, l, -, z, -, hx, hl, hz, h⟩
    rw [(isFunction_of_isFunc hA.1).2 _ _ _ hx (hA.2 t),
      (isFunction_of_isFunc hB.1).2 _ _ _ hl (hB.2 t),
      (isFunction_of_isFunc hA.1).2 _ _ _ hz (hA.2 u)] at h
    exact level_iff.mp h
  · exact fun h ↦ ⟨_, (ZFSet.pair_mem_prod.mp (hA.1.1 (hA.2 t))).2,
      _, (ZFSet.pair_mem_prod.mp (hB.1.1 (hB.2 t))).2,
      _, (ZFSet.pair_mem_prod.mp (hA.1.1 (hA.2 u))).2, hA.2 t, hB.2 t, hA.2 u, level_iff.mpr h⟩

private theorem homogeneous_iff (hA : Names D A X) (hB : Names D B L) {R : Set ℕ} {P : Prop}
    (hr : ∀ n, ZFSet.pair (val i) (zfNat n) ∈ r ↔ n ∈ R) (hv : m < v ↔ P) :
    Homogeneous ZFSet.omega (aleph1In U) D r (val i) (val j) (val a) (zfNat m) (zfNat v) A B ↔
      ∀ t u n, PairLevel (X t) (L t) (X u) j a n → m < n → (n ∈ R ↔ P) := by
  constructor
  · intro h t u n htu hn
    exact (hr n).symm.trans ((h _ (val_mem t) _ (val_mem u) _ (zfNat_mem_omega n)
      ((at_iff hA hB).mpr htu) (zfNat_mem_iff.mpr hn)).trans (zfNat_mem_iff.trans hv))
  · intro h t ht u hu n hn htu hm
    obtain ⟨t, rfl⟩ := (mem_aleph1 _).mp ht
    obtain ⟨u, rfl⟩ := (mem_aleph1 _).mp hu
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact (hr n).trans ((h _ _ _ ((at_iff hA hB).mp htu) (zfNat_mem_iff.mp hm)).trans
      (zfNat_mem_iff.trans hv).symm)

private theorem mem_nat (x : ZFSet.{0}) : x ∈ ZFSet.omega ↔ ∃ n, zfNat n = x :=
  mem_omega_iff.trans (exists_congr fun _ ↦ eq_comm)

private theorem bounds_iff (hA : Names D A X) (hB : Names D B L) :
    (∃ K ∈ U, ∃ c ∈ U, Bounds ZFSet.omega (aleph1In U) D A B (val j) (val a) K c) ↔
      ∃ k c : OmegaOne → ℕ, ∀ t u n, k t = k u → c t = c u →
        PairLevel (X t) (L t) (X u) j a n → n ≤ k t := by
  constructor
  · rintro ⟨K, -, C, -, hK, hC, h⟩
    obtain ⟨k, hk⟩ := read_func zfNat_injective mem_aleph1 (fun _ ↦ mem_nat _) hK
    obtain ⟨c, hc⟩ := read_func zfNat_injective mem_aleph1 (fun _ ↦ mem_nat _) hC
    refine ⟨k, c, fun t u n ht hu htu ↦ ?_⟩
    rcases h _ (val_mem t) _ (val_mem u) _ (zfNat_mem_omega n) ((at_iff hA hB).mpr htu)
      _ (zfNat_mem_omega (k t)) _ (zfNat_mem_omega (c t))
      ((hk _ _).mpr rfl) ((hk _ _).mpr ht.symm) ((hc _ _).mpr rfl) ((hc _ _).mpr hu.symm)
      with h' | h'
    · exact (zfNat_mem_iff.mp h').le
    · exact (zfNat_injective h').le
  · rintro ⟨k, c, h⟩
    refine ⟨_, Set.mem_univ _, _, Set.mem_univ _,
      isFunc_graphCode val_injective mem_aleph1 (fun _ ↦ mem_nat _) k,
      isFunc_graphCode val_injective mem_aleph1 (fun _ ↦ mem_nat _) c,
      fun t ht u hu n hn htu r hr s hs hkt hku hct hcu ↦ ?_⟩
    obtain ⟨t, rfl⟩ := (mem_aleph1 _).mp ht
    obtain ⟨u, rfl⟩ := (mem_aleph1 _).mp hu
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp hr
    obtain ⟨s, rfl⟩ := mem_omega_iff.mp hs
    rw [mem_graphCode val_injective zfNat_injective] at hkt hku hct hcu
    have h' := h _ _ _ (hkt.trans hku.symm) (hct.trans hcu.symm) ((at_iff hA hB).mp htu)
    exact (h'.trans_eq hkt).lt_or_eq.imp zfNat_mem_iff.mpr (congrArg zfNat)

private theorem names_off (hD : Covers U D N)
    (h : ∀ t, ∃ C : Set OmegaOne, ZFSet.pair (enc val C) (enc pr (X t)) ∈ N ∧ i ∉ C) :
    ∃ A, Names D A X ∧ Off (aleph1In U) D N (val i) A := by
  have he (t) : enc pr (X t) ∈ D ∧
      ∃ C ∈ D, ZFSet.pair C (enc pr (X t)) ∈ N ∧ val i ∉ C := by
    obtain ⟨C, hC, hi⟩ := h t
    obtain ⟨h₁, h₂⟩ := hD _ (Set.mem_univ _) _ (Set.mem_univ _) hC
    exact ⟨h₂, _, h₁, hC, (code_mem_enc val_injective).not.mpr hi⟩
  let A := graphCode val (enc pr) X
  have hg (t : OmegaOne) : ZFSet.pair (val t) (enc pr (X t)) ∈ A :=
    ZFSet.mem_range.mpr ⟨t, rfl⟩
  have hA : ZFSet.IsFunc (aleph1In U) D A := by
    refine ⟨fun z hz ↦ ?_, fun t ht ↦ ?_⟩
    · obtain ⟨t, rfl⟩ := ZFSet.mem_range.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨val_mem _, (he t).1⟩
    obtain ⟨t, rfl⟩ := (mem_aleph1 _).mp ht
    refine ⟨_, hg t, fun y hy ↦ ?_⟩
    obtain ⟨u, hu⟩ := ZFSet.mem_range.mp hy
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp hu
    exact h₂.symm.trans (congrArg (fun b ↦ enc pr (X b)) (val_injective h₁))
  refine ⟨A, ⟨hA, hg⟩, hA, fun t ht y _ hy ↦ ?_⟩
  obtain ⟨t, rfl⟩ := (mem_aleph1 _).mp ht
  rw [(isFunction_of_isFunc hA).2 _ _ _ hy (hg t)]
  exact (he t).2

private theorem read_off {R : Set OmegaOne → Code → Prop}
    (hR : ∀ x y, ZFSet.pair x y ∈ N → ∃ C E, R C E ∧ enc val C = x ∧ enc pr E = y)
    (h : Off (aleph1In U) D N (val i) A) :
    ∃ X, Names D A X ∧ ∀ t, ∃ C, R C (X t) ∧ i ∉ C := by
  have key (t : OmegaOne) :
      ∃ E, ZFSet.pair (val t) (enc pr E) ∈ A ∧ ∃ C, R C E ∧ i ∉ C := by
    obtain ⟨x, hx, -⟩ := h.1.2 _ (val_mem t)
    obtain ⟨c, -, hc, hi⟩ := h.2 _ (val_mem t) x (ZFSet.pair_mem_prod.mp (h.1.1 hx)).2 hx
    obtain ⟨C, E, hC, rfl, rfl⟩ := hR _ _ hc
    exact ⟨E, hx, C, hC, (code_mem_enc val_injective).not.mp hi⟩
  choose X hX hE using key
  exact ⟨X, ⟨h.1, hX⟩, hE⟩

end Ranked

open Ranked

/-- In the universe the internal property agrees with the one on families of reals. -/
theorem rankedSplittingIn_univ : RankedSplittingIn U ↔ RankedSplitting := by
  classical
  constructor
  · rintro ⟨r, -, N, -, D, -, hs, hD, h⟩
    refine ⟨_, _, HasSupportsIn.read val_injective mem_aleph1 hs, fun i j a m P X L hx hl hp ↦ ?_⟩
    obtain ⟨A, hA, hoA⟩ := names_off hD hx
    obtain ⟨B, hB, hoB⟩ := names_off hD hl
    have hv : m < (if P then m + 1 else m) ↔ P := by
      by_cases hP : P <;> simp [hP]
    exact (bounds_iff hA hB).mp (h _ (val_mem i) _ (val_mem j) _ (val_mem a) _
      (zfNat_mem_omega m) _ (zfNat_mem_omega _) _ (Set.mem_univ _) _ (Set.mem_univ _)
      hoA hoB ((homogeneous_iff (R := {n | ZFSet.pair (val i) (zfNat n) ∈ r}) hA hB
        (fun _ ↦ Iff.rfl) hv).mpr hp))
  · rintro ⟨r, N, hs, h⟩
    obtain ⟨r', N', h', hr, hN⟩ := HasSupportsIn.encode val_injective mem_aleph1 hs
    let D := ZFSet.sUnion (ZFSet.sUnion N')
    refine ⟨r', Set.mem_univ _, N', Set.mem_univ _, D, Set.mem_univ _, h',
      fun _ _ _ _ h ↦ ⟨fst_mem_sUnion_sUnion h, snd_mem_sUnion_sUnion h⟩,
      fun i hi j hj a ha m hm v hv A _ B _ hoA hoB hp ↦ ?_⟩
    obtain ⟨i, rfl⟩ := (mem_aleph1 _).mp hi
    obtain ⟨j, rfl⟩ := (mem_aleph1 _).mp hj
    obtain ⟨a, rfl⟩ := (mem_aleph1 _).mp ha
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    obtain ⟨X, hX, hx⟩ := read_off hN hoA
    obtain ⟨L, hL, hl⟩ := read_off hN hoB
    exact (bounds_iff hX hL).mpr (h i j a m (m < v) X L hx hl
      ((homogeneous_iff hX hL (hr i) Iff.rfl).mp hp))

assert_standard_axioms rankedSplittingIn_univ

end TopologyByExample.Forcing.SplittingCompacta
