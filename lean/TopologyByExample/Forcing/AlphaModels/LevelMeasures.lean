/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.LevelTests
public import TopologyByExample.Forcing.AlphaModels.LevelFamily
public import TopologyByExample.Forcing.AlphaModels.LevelCCC
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.AlphaModels.FairModel
import all TopologyByExample.Forcing.AlphaModels.FairIteration

/-!
# Finite measures as a sequence of relations

For a number `b`, which codes a side and an error, the numbers `Nat.pair b (encode f)` for finite
measures `f` are the points of a relation whose rows are the final segments. A set `a` of natural
numbers gives the hitting set of those `f` for which `a`, or its complement, has almost half of the
mass of `f`. The hitting sets for the sets `a` of a model of the continuum hypothesis meet countably
many suitable sets together (`exists_hit`), and copies of the poset of strings have countably many
tests for them (`hasLevelTests_of_copy`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight Hechler RandomGuess Encodable CreatureQSet
open RowHitting LevelHitting

/-- The set or its complement, according to the side coded by `b`. -/
@[expose] def side' (b : ℕ) (a : Set ℕ) : Set ℕ := {n | b.unpair.1 = 0 ↔ n ∈ a}

theorem side'_zero (k : ℕ) (a : Set ℕ) : side' (Nat.pair 0 k) a = a := by
  ext n; simp [side']

theorem side'_one (k : ℕ) (a : Set ℕ) : side' (Nat.pair 1 k) a = aᶜ := by
  ext n; simp [side']

/-- The set of the measures won by `a`, for all sides and errors. -/
@[expose] def hit (a : Set ℕ) : Set ℕ :=
  {n | ∃ (b : ℕ) (f : Code), n = Nat.pair b (encode f) ∧
    Lin zeroCode zeroCode f (b.unpair.2 + 1) (side' b a)}

theorem mem_hit {b : ℕ} {f : Code} {a : Set ℕ} : Nat.pair b (encode f) ∈ hit a ↔
    Lin zeroCode zeroCode f (b.unpair.2 + 1) (side' b a) := by
  constructor
  · rintro ⟨b', f', he, h⟩
    obtain ⟨rfl, he'⟩ := Nat.pair_eq_pair.mp he
    obtain rfl := encode_injective he'
    exact h
  · exact fun h ↦ ⟨b, f, rfl, h⟩

private theorem par_side : PAr.{u} fun G _ (p : ℕ × Code) ↦
    Lin zeroCode zeroCode p.2 (p.1.unpair.2 + 1) (side' p.1 G) := by
  have hu : Primrec fun p : ℕ × Code ↦ p.1.unpair.2 := Primrec.snd.comp (Primrec.unpair.comp .fst)
  have hv : Primrec fun p : ℕ × Code ↦ p.1.unpair.1 := Primrec.fst.comp (Primrec.unpair.comp .fst)
  -- the inequality for the complement, with both signs of the net mass
  have h1 : PAr.{u} fun G _ (p : ℕ × Code) ↦ Lin zeroCode zeroCode p.2 (p.1.unpair.2 + 1) G :=
    par_lin.{u}.comp (f := fun p : ℕ × Code ↦ ((zeroCode, zeroCode, p.2), p.1.unpair.2 + 1))
      (by parith [hu])
  have h2 : PAr.{u} fun G _ (p : ℕ × Code) ↦ Lin zeroCode p.2 zeroCode (p.1.unpair.2 + 1) G :=
    par_lin.{u}.comp (f := fun p : ℕ × Code ↦ ((zeroCode, p.2, zeroCode), p.1.unpair.2 + 1))
      (by parith [hu])
  have h3 : PAr.{u} fun _ _ (p : ℕ × Code) ↦ p.1.unpair.1 = 0 := by parith [hv]
  refine (((h3.and h1).or ((h3.not).and h2))).of_iff fun G _ p ↦ ?_
  by_cases h : p.1.unpair.1 = 0
  · have : side' p.1 G = G := by ext n; simp [side', h]
    simp [this, h]
  · have : side' p.1 G = Gᶜ := by ext n; simp [side', h]
    rw [this]
    simp only [h, false_and, not_false_eq_true, true_and, false_or, Lin, net_zeroCode, add_zero,
      zero_add, net_compl]
    constructor
    · rintro ⟨h1, h2, h3, h4, h5⟩
      exact ⟨h1, h3, h2, h4, by linarith⟩
    · rintro ⟨h1, h2, h3, h4, h5⟩
      exact ⟨h1, h3, h2, h4, by linarith⟩

/-- The relations: row `m` of relation `b` consists of the numbers `Nat.pair b (encode f)` for the
measures `f` on the numbers from `m` on. -/
@[expose] def measureRows : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ (b m : ℕ) (f : Code), z = ZFSet.pair (zfNat b) (ZFSet.pair (zfNat m)
    (zfNat (Nat.pair b (encode f)))) ∧ IsCode m f)
      (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))

theorem mem_measureRows {b m : ℕ} {i : ZFSet.{u}} :
    ZFSet.pair (zfNat b) (ZFSet.pair (zfNat m) i) ∈ measureRows ↔
      ∃ f : Code, i = zfNat (Nat.pair b (encode f)) ∧ IsCode m f := by
  constructor
  · intro h
    obtain ⟨-, b', m', f, he, hf⟩ := ZFSet.mem_sep.mp h
    obtain ⟨h1, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h2, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := zfNat_injective h1
    obtain rfl := zfNat_injective h2
    exact ⟨f, rfl, hf⟩
  · rintro ⟨f, rfl, hf⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩⟩, b, m, f, rfl, hf⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem measureRows_mem : measureRows.{u} ∈ V := by
  have h𝒩 : ArithClosed (reals V) := arithClosed_reals
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := V) Primrec₂.natPair
  let S : Set ℕ := {n | ∃ a : ℕ × ℕ × Code, n = Nat.pair a.1 (Nat.pair a.2.1
    (Nat.pair a.1 (encode a.2.2))) ∧ IsCode a.2.1 a.2.2}
  have hS : S ∈ reals V := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Code → Prop, Ar (reals V) Q ∧ ∀ m f, IsCode m f ↔ Q (m, f) :=
      ⟨_, ar_isCode h𝒩, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals V) fun n : ℕ ↦ ∃ a : ℕ × ℕ × Code, n = Nat.pair a.1 (Nat.pair a.2.1
        (Nat.pair a.1 (encode a.2.2))) ∧ Q (a.2.1, a.2.2) := by
      arith h𝒩 [hQ, Primrec₂.natPair]
    simpa [Ar, S, h] using this
  have hS' : natSet S ∈ V := hS
  have h : ZFSet.sep (fun z ↦ ∃ b ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
      z = ZFSet.pair b (ZFSet.pair m i) ∧ ∃ c ∈ ZFSet.omega.{u}, ∃ d ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair m i) c ∈ π ∧ ZFSet.pair (ZFSet.pair b c) d ∈ π ∧ d ∈ natSet S)
      (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega)) ∈ V :=
    sep_mem_of_definable (by zfdef) (prod_mem hw (prod_mem hw hw))
  convert h using 1
  ext z
  refine ZFSet.mem_sep.trans (Iff.trans (and_congr_right fun _ ↦ ?_) ZFSet.mem_sep.symm)
  constructor
  · rintro ⟨b, m, f, rfl, hf⟩
    exact ⟨_, zfNat_mem_omega b, _, zfNat_mem_omega m, _, zfNat_mem_omega _, rfl, _,
      zfNat_mem_omega _, _, zfNat_mem_omega _, (hpi _ _ _).mpr rfl, (hpi _ _ _).mpr rfl,
        zfNat_mem_natSet.mpr ⟨(b, m, f), rfl, hf⟩⟩
  · rintro ⟨b, hb, m, hm, i, hi, rfl, c, hc, d, hd, h1, h2, h3⟩
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    obtain rfl := (hpi _ _ _).mp h1
    obtain rfl := (hpi _ _ _).mp h2
    obtain ⟨⟨b', m', f⟩, he, hf⟩ := zfNat_mem_natSet.mp h3
    obtain ⟨h1, he⟩ := Nat.pair_eq_pair.mp he
    obtain ⟨h2, h3⟩ := Nat.pair_eq_pair.mp he
    subst h1 h2 h3
    exact ⟨b, m, f, rfl, hf⟩

theorem levels_measureRows : Levels measureRows.{u} := by
  intro b hb
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  refine ⟨_, zfNat_mem_omega _, pair_level.mpr ⟨⟨zfNat_mem_omega _, zfNat_mem_omega _⟩,
    mem_measureRows.mpr ⟨([m], 1), rfl, one_pos, le_rfl, by simp⟩⟩⟩

/-- The hitting sets of the sets of natural numbers in the model. -/
@[expose] noncomputable def hitFamily (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun H ↦ ∃ a ∈ reals V, H = natSet (hit a)) (powersetIn V ZFSet.omega)

private theorem exists_hit_def : ∃ D : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V D ∧
    ∀ (n : ℕ) (a : Set ℕ), D (zfNat n) (natSet a) ↔ n ∈ hit a := by
  obtain ⟨D, hD, hDi⟩ := exists_definable (R := fun G _ (n : ℕ) ↦ ∃ p : ℕ × Code,
    n = Nat.pair p.1 (encode p.2) ∧ Lin zeroCode zeroCode p.2 (p.1.unpair.2 + 1) (side' p.1 G))
    (PAr.ex (P := fun G _ (n : ℕ) (p : ℕ × Code) ↦ n = Nat.pair p.1 (encode p.2) ∧
      Lin zeroCode zeroCode p.2 (p.1.unpair.2 + 1) (side' p.1 G))
        (PAr.and (by parith [Primrec₂.natPair]) (par_side.{u}.comp .snd)))
  have hD := hD V
  refine ⟨fun n x ↦ D n x x, by zfdef [hD], fun n a ↦ (hDi _ _ _).trans ?_⟩
  simp [hit]

theorem hit_mem {a : Set ℕ} (ha : a ∈ reals V) : hit a ∈ reals V := by
  obtain ⟨D, hD, hDi⟩ := exists_hit_def (V := V)
  have ha' : natSet a ∈ V := ha
  exact mem_reals (P := fun n ↦ D n (natSet a)) (by zfdef [hD]) fun n ↦ hDi n a

theorem mem_hitFamily {H : ZFSet.{u}} : H ∈ hitFamily V ↔ ∃ a ∈ reals V, H = natSet (hit a) := by
  refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
  rintro ⟨a, ha, rfl⟩
  exact natSet_mem_pow (hit_mem ha)

theorem hitFamily_mem : hitFamily V ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hpw := powersetIn_mem hw
  obtain ⟨D, hD, hDi⟩ := exists_hit_def (V := V)
  have h : ZFSet.sep (fun H ↦ ∃ x ∈ powersetIn V ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
      n ∈ H ↔ D n x) (powersetIn V ZFSet.omega) ∈ V := sep_mem_of_definable (by zfdef [hD]) hpw
  convert h using 1
  ext H
  refine ZFSet.mem_sep.trans (Iff.trans (and_congr_right fun hH ↦ ?_) ZFSet.mem_sep.symm)
  obtain ⟨G, -, rfl⟩ := mem_pow hH
  constructor
  · rintro ⟨a, ha, he⟩
    refine ⟨_, natSet_mem_pow ha, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [he, zfNat_mem_natSet, hDi]
  · rintro ⟨x, hx, h⟩
    obtain ⟨a, ha, rfl⟩ := mem_pow hx
    refine ⟨a, ha, ?_⟩
    congr 1
    ext n
    exact zfNat_mem_natSet.symm.trans ((h _ (zfNat_mem_omega n)).trans (hDi n a))

/-- One hitting set meets all suitable sets of a countable set of the model. -/
theorem exists_hit {N : ZFSet.{u}} (hN : N ∈ V) (hc : IsCountableIn V N) :
    ∃ B ∈ hitFamily V, ∀ b ∈ ZFSet.omega, ∀ W ∈ N, MeetsSet (level measureRows b) W →
      ∃ i ∈ W, i ∈ B := by
  have h𝒩 : ArithClosed (reals V) := arithClosed_reals
  obtain ⟨e, he, hei⟩ := hc
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := V) Primrec₂.natPair
  let S : Set ℕ := {c | ∃ n i, c = Nat.pair n i ∧ ∃ W ∈ N, ZFSet.pair W (zfNat n) ∈ e ∧ zfNat i ∈ W}
  have hS : S ∈ reals V := by
    refine mem_reals (P := fun c ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair n i) c ∈ π ∧ ∃ W ∈ N, ZFSet.pair W n ∈ e ∧ i ∈ W)
      (by zfdef) fun c ↦ ?_
    constructor
    · rintro ⟨n, hn, j, hj, hp, h⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨n, j, (hpi _ _ _).mp hp, h⟩
    · rintro ⟨n, j, hc, h⟩
      exact ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega j, (hpi _ _ _).mpr hc, h⟩
  have hSa : Ar (reals V) fun n : ℕ ↦ n ∈ S := by simpa [Ar] using hS
  have hu1 : Primrec fun p : ℕ × ℕ ↦ p.1.unpair.1 := Primrec.fst.comp (Primrec.unpair.comp .fst)
  have hu2 : Primrec fun p : ℕ × ℕ ↦ p.1.unpair.2 := Primrec.snd.comp (Primrec.unpair.comp .fst)
  obtain ⟨a, ha, hab⟩ := exists_balances h𝒩
    (T := fun n ↦ {j | Nat.pair n.unpair.1 (Nat.pair n.unpair.2 j) ∈ S}) (by
      simp only [Set.mem_ofPred_eq]
      arith h𝒩 [hSa, hu1, hu2, Primrec₂.natPair])
  refine ⟨_, mem_hitFamily.mpr ⟨a, ha, rfl⟩, fun b hb W hW hm ↦ ?_⟩
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  obtain ⟨n, hn, -⟩ := hei.1.2 W hW
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hei.1.1 hn)).2
  have hT (j : ℕ) : Nat.pair n (Nat.pair b j) ∈ S ↔ zfNat (Nat.pair b j) ∈ W := by
    constructor
    · rintro ⟨n', i, he', W', hW', h2, h3⟩
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he'
      obtain rfl := hei.2 _ hW' _ hW _ (zfNat_mem_omega n) h2 hn
      exact h3
    · exact fun h ↦ ⟨n, _, rfl, W, hW, hn, h⟩
  have hb' := hab (Nat.pair n b)
  simp only [Nat.unpair_pair, hT] at hb'
  obtain ⟨⟨f, hf, hf0, hfa⟩, g, hg, hg0, hga⟩ := hb' fun m ↦ by
    obtain ⟨i, hi, hie⟩ := hm.2 _ (zfNat_mem_omega m)
    obtain ⟨f, rfl, hf⟩ := mem_measureRows.mp (pair_level.mp hie).2
    exact ⟨f, hf, hi⟩
  have hl {f : Code} {x : Set ℕ} (h : 0 < f.2) (hn : ∀ i ∈ f.1, i ∈ x) :
      Lin zeroCode zeroCode f (b.unpair.2 + 1) x :=
    ⟨by simp [zeroCode], by simp [zeroCode], h, by omega, by
      have := net_nonneg hn
      simp only [net_zeroCode, add_zero]
      positivity⟩
  by_cases h : b.unpair.1 = 0
  · exact ⟨_, hf, zfNat_mem_natSet.mpr (mem_hit.mpr (hl hf0 fun i hi ↦ by
      simpa [side', h] using hfa i hi))⟩
  · exact ⟨_, hg, zfNat_mem_natSet.mpr (mem_hit.mpr (hl hg0 fun i hi ↦ by
      simpa [side', h] using hga i hi))⟩

/-- **Tests for the poset of strings.** In a model of the continuum hypothesis each copy of the
poset of strings has countably many tests for the hitting sets of the sets in a smaller model. -/
theorem hasLevelTests_of_copy (hCH : CHIn V) {Q : ForcingPoset V} {e F : ZFSet.{u}} (he : e ∈ V)
    (hcopy : IsRealCopy summablePoset V Q.le Q.P e)
    (hF : ∀ H ∈ F, ∃ a ∈ reals V, H = natSet (hit a)) : HasLevelTests V Q measureRows F := by
  have h𝒩 : ArithClosed (reals V) := arithClosed_reals
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  intro b hb D hD ht
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := V) Primrec₂.natPair
  have hbV : zfNat.{u} b ∈ V := TransitiveModel.trans hw (zfNat_mem_omega b)
  have hP := Q.P_mem
  let Pos := ZFSet.pairSep (fun j ξ ↦ ∃ i ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair (zfNat b) j) i ∈ π ∧ ZFSet.pair ξ i ∈ D) ZFSet.omega Q.P
  have hPos : Pos ∈ V := pairSep_mem (by zfdef) hw hP
  have hPosm {j : ℕ} {ξ : ZFSet.{u}} : ZFSet.pair (zfNat j) ξ ∈ Pos ↔
      ξ ∈ Q.P ∧ ZFSet.pair ξ (zfNat (Nat.pair b j)) ∈ D := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨j', -, ξ', hξ, h, i, hi, hp, hD⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain rfl := (hpi _ _ _).mp hp
      exact ⟨hξ, hD⟩
    · rintro ⟨hξ, hD⟩
      exact ⟨_, zfNat_mem_omega j, _, hξ, rfl, _, zfNat_mem_omega _, (hpi _ _ _).mpr rfl, hD⟩
  let A := stemRel V Pos Q.P e
  have hA : A ∈ reals V := stemRel_mem hPos hP he
  -- no assignment avoids the relation
  have hdense (s : List Str) : Dense V A s := by
    intro m φ hφ hφs
    have hR : ofPair s (Av φ) ∈ reals V := ofPair_mem h𝒩 s (ar_av h𝒩 hφ)
    have hRc : Cond (ofPair s (Av φ)) := cond_ofPair s hφs
    obtain ⟨ξ, hξ, hξR⟩ := hcopy.surj _ hR hRc
    obtain ⟨i, hi, hie, η, hη, hηξ, hηD⟩ := ht ξ hξ _ (zfNat_mem_omega m)
    obtain ⟨f, rfl, hf⟩ := mem_measureRows.mp (pair_level.mp hie).2
    obtain ⟨U, hU, hUc, hηU⟩ := hcopy.total η hη
    have hUc : Cond U := hUc
    obtain ⟨t, ht⟩ := hUc.1
    have hle := (le_iff_reach ht (isStem_ofPair s (Av φ))).mp
      ((hcopy.le_iff _ hη _ hξ U hU _ hR hUc hRc hηU hξR).mp hηξ)
    exact ⟨(t, f), hle.2.mono fun u ↦ by rw [av_ofPair], hf, t, f, rfl, η, hη,
      hPosm.mpr ⟨hη, hηD⟩, U, hU, hηU, ht, hUc⟩
  obtain ⟨J, hJ, htest⟩ := exists_tests hCH hA b.unpair.2
  have hJa : Ar (reals V) fun n : ℕ ↦ n ∈ J := by simpa [Ar] using hJ
  let c := b.unpair.1
  let S : Set ℕ := {z | ∃ n k j : ℕ, z = Nat.pair (Nat.pair n k) (Nat.pair (Nat.pair c k) j) ∧
    Nat.pair n j ∈ J}
  have hS : S ∈ reals V := by
    have : Ar (reals V) fun z : ℕ ↦ ∃ n k j : ℕ,
        z = Nat.pair (Nat.pair n k) (Nat.pair (Nat.pair c k) j) ∧ Nat.pair n j ∈ J := by
      arith h𝒩 [hJa, Primrec₂.natPair]
    simpa [Ar, S] using this
  have hS' : natSet S ∈ V := hS
  refine ⟨ZFSet.pairSep (fun n i ↦ ∃ z ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n i) z ∈ π ∧
    z ∈ natSet S) ZFSet.omega ZFSet.omega, pairSep_mem (by zfdef) hw hw, fun z hz ↦ ?_, ?_⟩
  · obtain ⟨n, hn, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩
  have hBm {n i : ℕ} : ZFSet.pair (zfNat.{u} n) (zfNat i) ∈ ZFSet.pairSep (fun n i ↦
      ∃ z ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n i) z ∈ π ∧ z ∈ natSet S)
        ZFSet.omega ZFSet.omega ↔ Nat.pair n i ∈ S := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨n', -, i', -, h, z, hz, hp, hzS⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      obtain ⟨z, rfl⟩ := mem_omega_iff.mp hz
      obtain rfl := (hpi _ _ _).mp hp
      exact zfNat_mem_natSet.mp hzS
    · exact fun h ↦ ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega i, rfl, _, zfNat_mem_omega _,
        (hpi _ _ _).mpr rfl, zfNat_mem_natSet.mpr h⟩
  intro H hH hit ξ hξ
  obtain ⟨a, ha, rfl⟩ := hF H hH
  have hside (k : ℕ) : side' (Nat.pair c k) a = side' b a := by simp [side', c]
  have haa : Ar (reals V) fun n : ℕ ↦ n ∈ a := by simpa [Ar] using ha
  have hx : side' b a ∈ reals V := by
    by_cases h : b.unpair.1 = 0
    · have : side' b a = a := by ext n; simp [side', h]
      rwa [this]
    · have : side' b a = aᶜ := by ext n; simp [side', h]
      rw [this]
      exact h𝒩.compl ha
  have hw' := htest _ hx fun n hn k ↦ by
    obtain ⟨i, hi, hiB, hiH⟩ := hit _ (zfNat_mem_omega (Nat.pair n k))
      ⟨_, zfNat_mem_omega (Nat.pair c k), fun m hm ↦ by
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
        obtain ⟨f, hf, hfJ⟩ := hn m
        exact ⟨_, zfNat_mem_omega _, mem_measureRows.mpr ⟨f, rfl, hf⟩, hBm.mpr
          ⟨n, k, _, rfl, hfJ⟩⟩⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨n', k', j, he, hj⟩ := hBm.mp hiB
    obtain ⟨h1, rfl⟩ := Nat.pair_eq_pair.mp he
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp h1
    obtain ⟨b', f, he, hl⟩ := zfNat_mem_natSet.mp hiH
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
    rw [hside] at hl
    exact ⟨f, hj, by simpa using hl⟩
  -- a condition below the given one
  obtain ⟨U, hU, hUc, hξU⟩ := hcopy.total ξ hξ
  have hUc : Cond U := hUc
  obtain ⟨t, ht'⟩ := hUc.1
  obtain ⟨⟨t', f⟩, hr, hfA, hl⟩ := hw' t (hdense t) U hU hUc.2
  obtain ⟨t₁, f₁, he₁, ξ', hξ', hfξ, W, hW, hξW, hWt, hWc⟩ := hfA
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he₁)
  have hC : ofPair t' (fun u ↦ Av U u ∪ Av W u) ∈ reals V := ofPair_mem h𝒩 t'
    ((Ar.or h𝒩 (ar_av h𝒩 hU) (ar_av h𝒩 hW)).of_iff fun _ ↦ Iff.rfl)
  have hCc : Cond (ofPair t' (fun u ↦ Av U u ∪ Av W u)) := cond_ofPair t' fun u ↦
    ne_top_of_le_ne_top (ENNReal.add_ne_top.mpr ⟨hUc.2 u, hWc.2 u⟩) (weight_union_le _ _)
  have hCt := isStem_ofPair t' (fun u ↦ Av U u ∪ Av W u)
  obtain ⟨ζ, hζ, hζC⟩ := hcopy.surj _ hC hCc
  exact ⟨ξ', hξ', _, zfNat_mem_natSet.mpr (mem_hit.mpr hl), (hPosm.mp hfξ).2, ζ, hζ,
    (hcopy.le_iff _ hζ _ hξ _ hC U hU hCc hUc hζC hξU).mpr ((le_iff_reach hCt ht').mpr
      ⟨fun u ↦ by rw [av_ofPair]; exact Set.subset_union_left, hr⟩),
    (hcopy.le_iff _ hζ _ hξ' _ hC W hW hCc hWc hζC hξW).mpr ((le_iff_reach hCt hWt).mpr
      ⟨fun u ↦ by rw [av_ofPair]; exact Set.subset_union_right, .refl _ _⟩)⟩

end TopologyByExample.Forcing.SummableLaver
