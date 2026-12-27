/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.LaverHitting.Model
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.CantorSpace.Luzin
import TopologyByExample.Forcing.CantorSpace.NullCodes
import TopologyByExample.Forcing.CantorSpace.Rothberger
import TopologyByExample.Forcing.CantorSpace.Sierpinski
import TopologyByExample.Forcing.Cohen.Covering
import TopologyByExample.Forcing.Cohen.Luzin
import TopologyByExample.Forcing.Cohen.Reals
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.Sequence.Binary

/-!
# The splitting number in the Laver model

If every ω-hitting family of infinite subsets of ω has an ω-hitting subfamily of size at most
ℵ₁, then 𝔰 = ℵ₁. Copy ω × 2 into ω, and let `H` consist of the infinite sets `B` which never
contain the codes of both `(n, 0)` and `(n, 1)`. By the Baire category theorem `H` is
ω-hitting: a sufficiently generic `x` in Cantor space gives the set of all codes of pairs
`(n, 1 - x n)`, together with everything which is not a code. Let `G` be an ω-hitting
subfamily of size at most ℵ₁. Given an infinite `A`, some `B` in `G` meets both `A × {0}` and
`A × {1}` in infinite sets. Then `{n | (n, 0) ∈ B}` meets `A` in an infinite set, and misses
the infinitely many `n` in `A` with `(n, 1) ∈ B`. So these sets form a splitting family.

The Laver model satisfies the hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace SmallHittingIn

/-- The number `i` codes the pair `(a, z)`. -/
private def Code (Q ι a z i : ZFSet.{u}) : Prop :=
  ∃ q ∈ Q, q = ZFSet.pair a z ∧ ZFSet.pair q i ∈ ι

/-- The bits of `s` put `i` in the set of codes determined by `s`. -/
private def Put (w o e Q ι s i : ZFSet.{u}) : Prop :=
  ∀ a ∈ w, (Code Q ι a e i → ZFSet.pair a o ∈ s) ∧ (Code Q ι a o i → ZFSet.pair a e ∈ s)

private theorem code_def (Q ι a z i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Code (ρ Q) (ρ ι) (ρ a) (ρ z) (ρ i)) :=
  PureDelta0.bex Q ((PureDelta0.isPair (a + 1) (z + 1) 0).and
    (PureDelta0.pair_mem 0 (i + 1) (ι + 1)))

private theorem put_def (w o e Q ι s i : ℕ) : PureDelta0
    (fun ρ : ℕ → ZFSet.{u} ↦ Put (ρ w) (ρ o) (ρ e) (ρ Q) (ρ ι) (ρ s) (ρ i)) :=
  PureDelta0.ball w (((code_def (Q + 1) (ι + 1) 0 (e + 1) (i + 1)).imp
    (PureDelta0.pair_mem 0 (o + 1) (s + 1))).and
      ((code_def (Q + 1) (ι + 1) 0 (o + 1) (i + 1)).imp
        (PureDelta0.pair_mem 0 (e + 1) (s + 1))))

private theorem code_iff {ι a z i : ZFSet.{u}} (ha : a ∈ ZFSet.omega) (hz : z ∈ ZFSet.omega) :
    Code natPairs ι a z i ↔ ZFSet.pair (ZFSet.pair a z) i ∈ ι :=
  ⟨fun ⟨_, _, h, h'⟩ ↦ h ▸ h', fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha, hz⟩, rfl, h⟩⟩

private theorem code_inj {ι a z b y i : ZFSet.{u}} (hι : IsInjection natPairs ZFSet.omega ι)
    (h : Code natPairs ι a z i) (h' : Code natPairs ι b y i) : a = b ∧ z = y := by
  obtain ⟨_, hq, rfl, hi⟩ := h
  obtain ⟨_, hq', rfl, hi'⟩ := h'
  exact ZFSet.pair_inj.mp (hι.2 _ hq _ hq' i (ZFSet.pair_mem_prod.mp (hι.1.1 hi)).2 hi hi')

/-- Only finitely many numbers code pairs whose first member is below `k`. -/
private theorem code_bound {ι : ZFSet.{u}} (hι : IsInjection natPairs ZFSet.omega ι) (k : ℕ) :
    ∃ b : ℕ, ∀ a z i : ZFSet.{u}, a ∈ zfNat k → z ∈ zfNat 2 → Code natPairs ι a z i →
    i ∈ zfNat b := by
  have h (p : Fin k × Fin 2) : ∃ b : ℕ,
      apply ι (ZFSet.pair (zfNat p.1.val) (zfNat p.2.val)) = zfNat.{u} b :=
    mem_omega_iff.mp (apply_mem_codomain hι.1
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩))
  choose f hf using h
  refine ⟨Finset.univ.sup f + 1, fun a z i ha hz ⟨q, _, hq, hi⟩ ↦ ?_⟩
  obtain ⟨a, hak, rfl⟩ := mem_zfNat_nat_iff.mp ha
  obtain ⟨z, hzk, rfl⟩ := mem_zfNat_nat_iff.mp hz
  rw [← apply_eq_of_mem (isFunction_of_isFunc hι.1) hi, hq, hf (⟨a, hak⟩, ⟨z, hzk⟩)]
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (Finset.le_sup (Finset.mem_univ _)))

/-- The binary sequences which put nothing above `m` from the `n`-th row of `D`. -/
private def tree (ι D n m : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ∀ i ∈ ZFSet.omega, m ∈ i → ZFSet.pair n i ∈ D →
    ¬ Put ZFSet.omega (zfNat 1) ∅ natPairs ι s i) rndBinSeqs

private theorem tree_nowhereDense {ι D n m : ZFSet.{u}} (hι : IsInjection natPairs ZFSet.omega ι)
    (hm : m ∈ ZFSet.omega)
    (hD : ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D) :
    IsNowhereDenseTree (tree ι D n m) := by
  refine ⟨ZFSet.sep_subset, fun s hs ↦ ?_⟩
  obtain ⟨_, hk, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, hb⟩ := code_bound hι k
  obtain ⟨i, hi, hbi, hid⟩ := hD _ (zfNat_mem_omega (max m b))
  have ho : zfNat.{u} 1 ∈ ZFSet.omega := zfNat_mem_omega 1
  have he : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  have hit := (isOrdinal_omega.mem hi).isTransitive
  have hmi : zfNat m ∈ i := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    exact zfNat_mem_iff.mpr ((le_max_left _ _).trans_lt (zfNat_mem_iff.mp hbi))
  have hlate (a z : ZFSet.{u}) (ha : a ∈ ZFSet.omega) (hz : z ∈ zfNat 2)
      (hc : Code natPairs ι a z i) : a ∉ dom s := fun has ↦ by
    have h := hb a z i ((dom_eq_of_isFunc hf) ▸ has) hz hc
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    have h₁ := zfNat_mem_iff.mp h
    have h₂ := zfNat_mem_iff.mp hbi
    omega
  have key : ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ Put ZFSet.omega (zfNat 1) ∅ natPairs ι t i := by
    by_cases h : ∃ a ∈ ZFSet.omega, ∃ z ∈ zfNat 2, Code natPairs ι a z i
    · obtain ⟨a, ha, z, hz, hc⟩ := h
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp ha
      rcases mem_zfNat_two_iff.mp hz with rfl | rfl
      · obtain ⟨t, ht, hst, hd, hfill⟩ := extend_const_mem_rndBinSeqs hs zfNat_one_mem_two (j + 1)
        have hp := hfill _ (hd (zfNat_mem_iff.mpr j.lt_succ_self)) (hlate _ _ ha hz hc)
        refine ⟨t, ht, hst, fun b _ ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
        · exact (code_inj hι hc h).1 ▸ hp
        · exact (empty_ne_zfNat_one (code_inj hι hc h).2).elim
      · obtain ⟨t, ht, hst, hd, hfill⟩ :=
          extend_const_mem_rndBinSeqs hs empty_mem_zfNat_two (j + 1)
        have hp := hfill _ (hd (zfNat_mem_iff.mpr j.lt_succ_self)) (hlate _ _ ha hz hc)
        refine ⟨t, ht, hst, fun b _ ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
        · exact (empty_ne_zfNat_one (code_inj hι hc h).2.symm).elim
        · exact (code_inj hι hc h).1 ▸ hp
    · push Not at h
      exact ⟨s, hs, fun _ h ↦ h, fun a ha ↦ ⟨fun hc ↦ (h a ha _ empty_mem_zfNat_two hc).elim,
        fun hc ↦ (h a ha _ zfNat_one_mem_two hc).elim⟩⟩
  obtain ⟨t, ht, hst, hp⟩ := key
  exact ⟨t, ht, hst, fun h ↦ (ZFSet.mem_sep.mp h).2 i hi hmi hid hp⟩

/-- A sufficiently generic Cantor real puts infinitely many members of every row. -/
private theorem exists_real {ι D : ZFSet.{u}} (hιM : ι ∈ M)
    (hι : IsInjection natPairs ZFSet.omega ι)
    (hDM : D ∈ M) (hD : ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D) :
    ∃ x ∈ cantorRealsIn M, ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, m ∈ i ∧
      ZFSet.pair n i ∈ D ∧ Put ZFSet.omega (zfNat 1) ∅ natPairs ι x i := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hQ : natPairs.{u} ∈ M := prod_mem hw hw
  have ho : zfNat.{u} 1 ∈ M := trans hw (zfNat_mem_omega 1)
  have he : (∅ : ZFSet.{u}) ∈ M := empty_mem M
  let l : List ZFSet.{u} := [ZFSet.omega, zfNat 1, ∅, natPairs, ι, D, rndBinSeqs]
  have hl : ∀ p ∈ l, p ∈ M := by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false]
    rintro p (rfl | rfl | rfl | rfl | rfl | rfl | rfl) <;> assumption
  let R (q T : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, q = ZFSet.pair n m ∧
    ∀ s ∈ rndBinSeqs, s ∈ T ↔ ∀ i ∈ ZFSet.omega, m ∈ i → ZFSet.pair n i ∈ D →
      ¬ Put ZFSet.omega (zfNat 1) ∅ natPairs ι s i
  have hR : Definable2 M R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ ρ 2, ∃ m ∈ ρ 2, ρ 0 = ZFSet.pair n m ∧
        ∀ s ∈ ρ 8, s ∈ ρ 1 ↔ ∀ i ∈ ρ 2, m ∈ i → ZFSet.pair n i ∈ ρ 7 →
          ¬ Put (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) s i) :=
      PureDelta0.bex 2 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 10 ((PureDelta0.mem 0 4).iff (PureDelta0.ball 5
          ((PureDelta0.mem 2 0).imp ((PureDelta0.pair_mem 3 0 11).imp
            (put_def 6 7 8 9 10 1 0).not)))))))
    exact (h.toDefinable2 l hl).of_iff fun _ _ ↦ Iff.rfl
  have htree (n m : ZFSet.{u}) (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) :
      tree ι D n m ∈ M := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ i ∈ ρ 1, ρ 9 ∈ i →
        ZFSet.pair (ρ 8) i ∈ ρ 6 → ¬ Put (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 0) i) :=
      PureDelta0.ball 1 ((PureDelta0.mem 10 0).imp ((PureDelta0.pair_mem 9 0 7).imp
        (put_def 2 3 4 5 6 1 0).not))
    refine sep_mem_of_definable ((h.toDefinable1 (l ++ [n, m]) ?_).of_iff fun _ _ ↦ Iff.rfl) hB
    intro p hp
    rcases List.mem_append.mp hp with hp | hp
    · exact hl p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl
    · exact trans hw hn
    · exact trans hw hm
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable hQ (powersetIn_mem hB) hR (by
    intro q hq
    obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp hq
    exact ⟨tree ι D n m, (mem_powersetIn hB).mpr ⟨htree n m hn hm, ZFSet.sep_subset⟩,
      n, hn, m, hm, rfl, fun s hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩)
  have heq (n m : ZFSet.{u}) (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) :
      apply F (ZFSet.pair n m) = tree ι D n m := by
    have hq := ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩
    obtain ⟨n', _, m', _, he, h⟩ := hs _ hq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    ext s
    by_cases hsB : s ∈ rndBinSeqs
    · unfold tree
      rw [ZFSet.mem_sep, and_iff_right hsB]
      exact h s hsB
    exact iff_of_false
      (fun h' ↦ hsB (((mem_powersetIn hB).mp (apply_mem_codomain hf hq)).2 h'))
      fun h' ↦ hsB (ZFSet.sep_subset h')
  obtain ⟨x, hx, ha⟩ := baire_avoid_countable_nwd (ran_mem hF)
    (hasInjectionIn_trans (ran_mem hF) hQ hw (hasInjectionIn_ran_of_func hQ hF hf)
      hasInjectionIn_omega_prod_omega) (by
    intro T hT
    obtain ⟨q, hq⟩ := mem_ran.mp hT
    obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hf.1 hq)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hf) hq, heq n m hn hm]
    exact tree_nowhereDense hι hm (hD n hn))
  refine ⟨x, hx, fun n hn m hm ↦ ?_⟩
  have hq := pair_apply_mem (isFunction_of_isFunc hf) (a := ZFSet.pair n m)
    ((dom_eq_of_isFunc hf).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩)
  have h := ha _ (mem_ran.mpr ⟨_, hq⟩)
  rw [heq n m hn hm] at h
  unfold InTreeBody at h
  push Not at h
  obtain ⟨s, hsB, hsx, hs⟩ := h
  by_contra hc
  push Not at hc
  exact hs (ZFSet.mem_sep.mpr ⟨hsB, fun i hi hmi hid hp ↦ hc i hi hmi hid fun a ha ↦
    ⟨fun h ↦ hsx ((hp a ha).1 h), fun h ↦ hsx ((hp a ha).2 h)⟩⟩)

/-- Small ω-hitting subfamilies give a splitting family of size at most ℵ₁. -/
theorem splittingNumberEqAleph1In (h : SmallHittingIn M) : SplittingNumberEqAleph1In M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hPw := powersetIn_mem hw
  have hQ : natPairs.{u} ∈ M := prod_mem hw hw
  have ho : zfNat.{u} 1 ∈ M := trans hw (zfNat_mem_omega 1)
  have ho' : zfNat.{u} 1 ∈ ZFSet.omega := zfNat_mem_omega 1
  have he : (∅ : ZFSet.{u}) ∈ M := empty_mem M
  have he' : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  obtain ⟨ι, hιM, hι⟩ := hasInjectionIn_omega_prod_omega (M := M)
  let l : List ZFSet.{u} := [ZFSet.omega, zfNat 1, ∅, natPairs, ι]
  have hl : ∀ p ∈ l, p ∈ M := by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false]
    rintro p (rfl | rfl | rfl | rfl | rfl) <;> assumption
  let Thin (B : ZFSet.{u}) := ∀ a ∈ ZFSet.omega, ∀ i ∈ B, ∀ j ∈ B,
    Code natPairs ι a ∅ i → ¬ Code natPairs ι a (zfNat 1) j
  have hThin : Definable1 M Thin := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ a ∈ ρ 1, ∀ i ∈ ρ 0, ∀ j ∈ ρ 0,
        Code (ρ 4) (ρ 5) a (ρ 3) i → ¬ Code (ρ 4) (ρ 5) a (ρ 2) j) :=
      PureDelta0.ball 1 (PureDelta0.ball 1 (PureDelta0.ball 2
        ((code_def 7 8 2 6 1).imp (code_def 7 8 2 5 0).not)))
    exact (h.toDefinable1 l hl).of_iff fun _ _ ↦ Iff.rfl
  let H := ZFSet.sep (fun B ↦ IsInfiniteSubOmega B ∧ Thin B) (powersetIn M ZFSet.omega)
  have hH : H ∈ M := by
    have h : Definable1 M (fun B ↦ IsInfiniteSubOmega B ∧ Thin B) :=
      definable1_infiniteSubOmega.and hThin
    exact sep_mem_of_definable h hPw
  have hHit : OmegaHittingIn M H := by
    intro D hDM hD
    obtain ⟨x, hx, hr⟩ := exists_real hιM hι hDM hD
    obtain ⟨hxM, hxF⟩ := mem_cantorRealsIn.mp hx
    let B := ZFSet.sep (Put ZFSet.omega (zfNat 1) ∅ natPairs ι x) ZFSet.omega
    have hBM : B ∈ M := by
      refine sep_mem_of_definable (((put_def 1 2 3 4 5 6 0).toDefinable1 (l ++ [x]) ?_).of_iff
        fun _ _ ↦ Iff.rfl) hw
      intro p hp
      rcases List.mem_append.mp hp with hp | hp
      · exact hl p hp
      exact List.mem_singleton.mp hp ▸ hxM
    refine ⟨B, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr ⟨hBM, ZFSet.sep_subset⟩,
      ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩, fun a ha i hi j hj hc hc' ↦ ?_⟩, fun n hn m hm ↦ ?_⟩
    · obtain ⟨i, hi, hmi, -, hp⟩ := hr _ he' m hm
      exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hp⟩, hmi⟩
    · exact empty_ne_zfNat_one ((isFunction_of_isFunc hxF).2 a _ _
        (((ZFSet.mem_sep.mp hj).2 a ha).2 hc') (((ZFSet.mem_sep.mp hi).2 a ha).1 hc))
    · obtain ⟨i, hi, hmi, hd, hp⟩ := hr n hn m hm
      exact ⟨i, hi, hmi, hd, ZFSet.mem_sep.mpr ⟨hi, hp⟩⟩
  obtain ⟨G, hG, hGH, hGs, hGh⟩ := h H hH (fun B hB ↦ (ZFSet.mem_sep.mp hB).2.1) hHit
  let P (B S : ZFSet.{u}) := ∀ n ∈ ZFSet.omega, n ∈ S ↔ ∃ i ∈ B, Code natPairs ι n ∅ i
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ n ∈ ρ 2, n ∈ ρ 1 ↔
        ∃ i ∈ ρ 0, Code (ρ 5) (ρ 6) n (ρ 4) i) :=
      PureDelta0.ball 2 ((PureDelta0.mem 0 2).iff (PureDelta0.bex 1 (code_def 7 8 1 6 0)))
    exact (h.toDefinable2 l hl).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable hG hPw hP (by
    intro B hB
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ i ∈ ρ 6, Code (ρ 4) (ρ 5) (ρ 0) (ρ 3) i) :=
      PureDelta0.bex 6 (code_def 5 6 1 4 0)
    have hd : Definable1 M (fun n ↦ ∃ i ∈ B, Code natPairs ι n ∅ i) := by
      refine (h.toDefinable1 (l ++ [B]) fun p hp ↦ ?_).of_iff fun _ _ ↦ Iff.rfl
      rcases List.mem_append.mp hp with hp | hp
      · exact hl p hp
      exact List.mem_singleton.mp hp ▸ trans hG hB
    exact ⟨_, (mem_powersetIn hw).mpr ⟨sep_mem_of_definable hd hw, ZFSet.sep_subset⟩,
      fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn)⟩)
  have hS : ZFSet.sep IsInfiniteSubOmega (ran F) ∈ M :=
    sep_mem_of_definable definable1_infiniteSubOmega (ran_mem hF)
  refine ⟨_, hS, fun S hS ↦ (ZFSet.mem_sep.mp hS).2,
    hasInjectionIn_trans hS (ran_mem hF) aleph1In_mem
      (hasInjectionIn_of_subset hS ZFSet.sep_subset)
      (hasInjectionIn_trans (ran_mem hF) hG aleph1In_mem
        (hasInjectionIn_ran_of_func hG hF hf) hGs), fun A hA hAi ↦ ?_⟩
  have hAM := ((mem_powersetIn hw).mp hA).1
  let E (q : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, q = ZFSet.pair n i ∧
    ∃ a ∈ A, (n = ∅ ∧ Code natPairs ι a ∅ i) ∨ (n ≠ ∅ ∧ Code natPairs ι a (zfNat 1) i)
  have hE : Definable1 M E := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ ρ 1, ∃ i ∈ ρ 1, ρ 0 = ZFSet.pair n i ∧
        ∃ a ∈ ρ 6, (n = ρ 3 ∧ Code (ρ 4) (ρ 5) a (ρ 3) i) ∨
          (n ≠ ρ 3 ∧ Code (ρ 4) (ρ 5) a (ρ 2) i)) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 8
        (((PureDelta0.eq 2 6).and (code_def 7 8 0 6 1)).or
          ((PureDelta0.eq 2 6).not.and (code_def 7 8 0 5 1))))))
    refine (h.toDefinable1 (l ++ [A]) fun p hp ↦ ?_).of_iff fun _ _ ↦ Iff.rfl
    rcases List.mem_append.mp hp with hp | hp
    · exact hl p hp
    exact List.mem_singleton.mp hp ▸ hAM
  have late (z : ZFSet.{u}) (hz : z ∈ zfNat 2) (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega) :
      ∃ i ∈ ZFSet.omega, m ∈ i ∧ ∃ a ∈ A, Code natPairs ι a z i := by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have hzw := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hz
    by_contra hc
    push Not at hc
    have hv (a : ZFSet.{u}) (ha : a ∈ A) : ∃ i : ℕ, i < m + 1 ∧ Code natPairs ι a z (zfNat i) := by
      have hq := ZFSet.pair_mem_prod.mpr ⟨hAi.1 ha, hzw⟩
      have hv := apply_mem_codomain hι.1 hq
      have hp := pair_apply_mem (isFunction_of_isFunc hι.1) ((dom_eq_of_isFunc hι.1).symm ▸ hq)
      obtain ⟨i, hi⟩ := mem_omega_iff.mp hv
      rw [hi] at hp
      have hcode := (code_iff (hAi.1 ha) hzw).mpr hp
      refine ⟨i, ?_, hcode⟩
      by_contra hlt
      exact hc _ (zfNat_mem_omega i) (zfNat_mem_iff.mpr (by omega)) a ha hcode
    have hinf (N : ℕ) : ∃ n > N, zfNat.{u} n ∈ A := by
      obtain ⟨n, hn, hN⟩ := hAi.2 _ (zfNat_mem_omega N)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hAi.1 hn)
      exact ⟨n, zfNat_mem_iff.mp hN, hn⟩
    have hInf : Infinite {n : ℕ | zfNat.{u} n ∈ A} :=
      Set.infinite_coe_iff.mpr (Set.infinite_of_forall_exists_gt fun N ↦
        let ⟨n, hN, hn⟩ := hinf N; ⟨n, hn, hN⟩)
    choose g hg hgc using hv
    let k (n : {n : ℕ | zfNat.{u} n ∈ A}) : Fin (m + 1) := ⟨g _ n.property, hg _ n.property⟩
    refine not_injective_infinite_finite k fun x y hxy ↦
      Subtype.ext (zfNat_injective (code_inj (y := z) hι (hgc _ x.property) ?_).1)
    rw [show g _ x.property = g _ y.property from congrArg Fin.val hxy]
    exact hgc _ y.property
  let D := ZFSet.sep E natPairs
  obtain ⟨B, hB, hBh⟩ := hGh D (sep_mem_of_definable hE hQ) (by
    intro n hn m hm
    by_cases h0 : n = ∅
    · obtain ⟨i, hi, hmi, a, ha, hc⟩ := late _ empty_mem_zfNat_two m hm
      exact ⟨i, hi, hmi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩,
        n, hn, i, hi, rfl, a, ha, .inl ⟨h0, hc⟩⟩⟩
    · obtain ⟨i, hi, hmi, a, ha, hc⟩ := late _ zfNat_one_mem_two m hm
      exact ⟨i, hi, hmi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩,
        n, hn, i, hi, rfl, a, ha, .inr ⟨h0, hc⟩⟩⟩)
  have hThinB := (ZFSet.mem_sep.mp (hGH hB)).2.2
  -- Large codes belong to pairs with large first member.
  have big (z : ZFSet.{u}) (hz : z ∈ zfNat 2) (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega)
      (hnz : ∀ i, ZFSet.pair n i ∈ D → ∃ a ∈ A, Code natPairs ι a z i)
      (N : ZFSet.{u}) (hN : N ∈ ZFSet.omega) :
      ∃ a ∈ A, N ∈ a ∧ ∃ i ∈ B, Code natPairs ι a z i := by
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨b, hb⟩ := code_bound hι (N + 1)
    obtain ⟨i, _, hbi, hd, hiB⟩ := hBh n hn _ (zfNat_mem_omega b)
    obtain ⟨a, ha, hc⟩ := hnz i hd
    refine ⟨a, ha, ?_, i, hiB, hc⟩
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (hAi.1 ha)
    refine zfNat_mem_iff.mpr (Nat.lt_of_not_le fun hle ↦ ?_)
    exact ZFSet.mem_asymm hbi (hb _ z i (zfNat_mem_iff.mpr (by omega)) hz hc)
  have row0 := big ∅ empty_mem_zfNat_two ∅ he' fun i hd ↦ (by
    obtain ⟨_, _, _, _, hq, a, ha, h⟩ := (ZFSet.mem_sep.mp hd).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
    exact ⟨a, ha, (h.resolve_right fun h ↦ h.1 rfl).2⟩)
  have row1 := big _ zfNat_one_mem_two _ ho' fun i hd ↦ (by
    obtain ⟨_, _, _, _, hq, a, ha, h⟩ := (ZFSet.mem_sep.mp hd).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
    exact ⟨a, ha, (h.resolve_left fun h ↦ empty_ne_zfNat_one h.1.symm).2⟩)
  have hSB := hs B hB
  have hsub := ((mem_powersetIn hw).mp (apply_mem_codomain hf hB)).2
  have hAS : IsInfiniteSubOmega (A ∩ apply F B) := by
    refine ⟨fun a ha ↦ hAi.1 (ZFSet.mem_inter.mp ha).1, fun N hN ↦ ?_⟩
    obtain ⟨a, ha, hNa, hi⟩ := row0 N hN
    exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, (hSB a (hAi.1 ha)).mpr hi⟩, hNa⟩
  refine ⟨apply F B, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨B, pair_apply_mem (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ hB)⟩, hsub, fun N hN ↦ ?_⟩, hAS,
      fun a ha ↦ hAi.1 (ZFSet.mem_sdiff.mp ha).1, fun N hN ↦ ?_⟩
  · obtain ⟨a, ha, hNa⟩ := hAS.2 N hN
    exact ⟨a, (ZFSet.mem_inter.mp ha).2, hNa⟩
  · obtain ⟨a, ha, hNa, j, hj, hc⟩ := row1 N hN
    refine ⟨a, ZFSet.mem_sdiff.mpr ⟨ha, fun haS ↦ ?_⟩, hNa⟩
    obtain ⟨i, hi, hc'⟩ := (hSB a (hAi.1 ha)).mp haS
    exact hThinB a (hAi.1 ha) i hi j hj hc' hc

end SmallHittingIn

/-- `𝔰 = ℵ₁` in the length-ω₂ countable support iteration of Laver forcing over a model of
CH. -/
theorem laver_splittingNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    SplittingNumberEqAleph1In (M.extend (laverIterPoset M) hG).carrier :=
  (smallHittingIn_laver M hCH hG).splittingNumberEqAleph1In

end TopologyByExample.Forcing
