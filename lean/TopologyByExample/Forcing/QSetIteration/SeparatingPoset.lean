/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Apply
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Universe.QSet
import all TopologyByExample.Forcing.Universe.QSet

/-!
# The poset making a set of reals relatively `F_σ`

Let `Y ⊆ X` be sets of reals. A condition is a pair `(a, E)` of finite sets: `a` consists of pairs
`(n, s)`, which promise that the closed set with number `n` is disjoint from the basic open set of
`s`, and `E` consists of pairs `(n, x)` with `x ∈ Y`, which promise that the closed set with number
`n` contains `x`. If a filter meets the obvious dense sets, then the union of the closed sets has
intersection `Y` with `X`.

The first coordinate gives a countable colouring with directed colour classes. The label of a
condition is the set of codes of all pairs `(n, s)` which the second coordinate forbids.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The internally finite subsets of a member of a model are its finite subsets. -/
theorem mem_finSubsetsIn_iff {A a : ZFSet.{u}} (hA : A ∈ N) :
    a ∈ b3FinSubsetsIn N A ↔ a ⊆ A ∧ Set.Finite {x | x ∈ a} := by
  rw [mem_b3FinSubsetsIn hA]
  refine ⟨fun h ↦ ⟨h.2.1, CohenSymmetry.finite_out h.2.2⟩, fun ⟨h, hf⟩ ↦ ?_⟩
  obtain ⟨b, hb, -, hba⟩ := CohenSymmetry.realise_finite hf fun _ hx ↦ trans hA (h hx)
  obtain rfl : b = a := ZFSet.ext hba
  exact ⟨hb, h, CohenSymmetry.finite_in hb hf⟩

/-- The union of two finite sets is finite. -/
theorem finite_union {a b : ZFSet.{u}} (ha : Set.Finite {x | x ∈ a}) (hb : Set.Finite {x | x ∈ b}) :
    Set.Finite {x | x ∈ a ∪ b} :=
  (ha.union hb).subset fun _ h ↦ ZFSet.mem_union.mp h

/-- Adding an element to a finite set gives a finite set. -/
theorem finite_insert {x a : ZFSet.{u}} (ha : Set.Finite {x | x ∈ a}) :
    Set.Finite {y | y ∈ insert x a} :=
  (ha.insert x).subset fun _ h ↦ ZFSet.mem_insert_iff.mp h

/-- The promises of `a` and `E` do not contradict each other. -/
@[expose] def NoConflict (a E : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ s ∈ rndBinSeqs.{u}, ZFSet.pair n s ∈ a → ∀ x, ZFSet.pair n x ∈ E → ¬ s ⊆ x

/-- The possible first coordinates. -/
noncomputable abbrev sepA (N : Set ZFSet.{u}) [TransitiveModel N] : ZFSet.{u} :=
  b3FinSubsetsIn N (ZFSet.prod ZFSet.omega rndBinSeqs)

/-- The possible second coordinates. -/
noncomputable abbrev sepB (N : Set ZFSet.{u}) [TransitiveModel N] (Y : ZFSet.{u}) : ZFSet.{u} :=
  b3FinSubsetsIn N (ZFSet.prod ZFSet.omega Y)

/-- The set of first coordinates belongs to the model. -/
theorem sepA_mem : sepA N ∈ N := b3FinSubsetsIn_mem (prod_mem omega_mem rndBinSeqs_mem)

variable {Y : ZFSet.{u}}

/-- The set of second coordinates belongs to the model. -/
theorem sepB_mem (hY : Y ∈ N) : sepB N Y ∈ N := b3FinSubsetsIn_mem (prod_mem omega_mem hY)

/-- The set of conditions. -/
private noncomputable def sepP (N : Set ZFSet.{u}) [TransitiveModel N] (Y : ZFSet.{u}) :
    ZFSet.{u} := ZFSet.pairSep NoConflict (sepA N) (sepB N Y)

private theorem mem_sepP {a E : ZFSet.{u}} :
    ZFSet.pair a E ∈ sepP N Y ↔ a ∈ sepA N ∧ E ∈ sepB N Y ∧ NoConflict a E := by
  rw [sepP, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a', ha, b', hb, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, h⟩
  · exact fun ⟨ha, hb, h⟩ ↦ ⟨a, ha, E, hb, rfl, h⟩

private theorem exists_of_mem_sepP {p : ZFSet.{u}} (hp : p ∈ sepP N Y) :
    ∃ a ∈ sepA N, ∃ E ∈ sepB N Y, p = ZFSet.pair a E ∧ NoConflict a E := by
  obtain ⟨a, ha, E, hE, rfl, h⟩ := ZFSet.mem_pairSep.mp hp
  exact ⟨a, ha, E, hE, rfl, h⟩

private theorem sepP_mem (hY : Y ∈ N) : sepP N Y ∈ N := by
  have hR : Definable2 N (fun a E ↦ ∀ n ∈ ZFSet.omega, ∀ s ∈ rndBinSeqs.{u}, ZFSet.pair n s ∈ a →
      ∀ x ∈ Y, ZFSet.pair n x ∈ E → ¬ s ⊆ x) :=
    ((PureDelta0.ball 2 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 2).imp (PureDelta0.ball 6
      ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.subset 1 0).not))))).toDefinable2 (M := N)
        [ZFSet.omega, rndBinSeqs, Y] (by simp [omega_mem, rndBinSeqs_mem, hY])).of_iff
          fun _ _ ↦ Iff.rfl
  have h := pairSep_mem hR sepA_mem (sepB_mem hY)
  convert h using 1
  ext z
  rw [sepP, ZFSet.mem_pairSep, ZFSet.mem_pairSep]
  refine exists_congr fun a ↦ and_congr_right fun _ ↦ exists_congr fun E ↦ and_congr_right
    fun hE ↦ and_congr_right fun _ ↦ ?_
  have hE := ((mem_finSubsetsIn_iff (prod_mem omega_mem hY)).mp hE).1
  exact ⟨fun h n hn s hs hns x _ hx ↦ h n hn s hs hns x hx, fun h n hn s hs hns x hx ↦
    h n hn s hs hns x (ZFSet.pair_mem_prod.mp (hE hx)).2 hx⟩

/-- The order: both coordinates grow. -/
private def SepLe (A B p q : ZFSet.{u}) : Prop :=
  ∃ a ∈ A, ∃ E ∈ B, ∃ b ∈ A, ∃ D ∈ B, p = ZFSet.pair a E ∧ q = ZFSet.pair b D ∧ b ⊆ a ∧ D ⊆ E

private theorem sepLe_iff {a E b D : ZFSet.{u}} :
    ZFSet.pair (ZFSet.pair a E) (ZFSet.pair b D) ∈
      ZFSet.pairSep (SepLe (sepA N) (sepB N Y)) (sepP N Y) (sepP N Y) ↔
      ZFSet.pair a E ∈ sepP N Y ∧ ZFSet.pair b D ∈ sepP N Y ∧ b ⊆ a ∧ D ⊆ E := by
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨p, hp, q, hq, he, a', -, E', -, b', -, D', -, rfl, rfl, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hp, hq, h⟩
  · intro ⟨hp, hq, h⟩
    obtain ⟨ha, hE, -⟩ := mem_sepP.mp hp
    obtain ⟨hb, hD, -⟩ := mem_sepP.mp hq
    exact ⟨_, hp, _, hq, rfl, a, ha, E, hE, b, hb, D, hD, rfl, rfl, h⟩

/-- The empty set is a finite subset. -/
theorem empty_mem_finSubsetsIn {A : ZFSet.{u}} (hA : A ∈ N) : ∅ ∈ b3FinSubsetsIn N A :=
  (mem_finSubsetsIn_iff hA).mpr ⟨ZFSet.empty_subset _, by simp⟩

private theorem one_mem_sepP (hY : Y ∈ N) : ZFSet.pair ∅ ∅ ∈ sepP N Y :=
  mem_sepP.mpr ⟨empty_mem_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem),
    empty_mem_finSubsetsIn (prod_mem omega_mem hY), fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The poset making `Y` relatively `F_σ`. -/
private noncomputable def sepPoset (N : Set ZFSet.{u}) [TransitiveModel N] (Y : ZFSet.{u})
    (hY : Y ∈ N) : ForcingPoset N where
  P := sepP N Y
  le := ZFSet.pairSep (SepLe (sepA N) (sepB N Y)) (sepP N Y) (sepP N Y)
  one := ZFSet.pair ∅ ∅
  P_mem := sepP_mem hY
  le_mem := pairSep_mem
    (((PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 4 (PureDelta0.bex 6
      ((PureDelta0.isPair 3 2 4).and ((PureDelta0.isPair 1 0 5).and
        ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2)))))))).toDefinable2 (M := N)
          [sepA N, sepB N Y] (by simp [sepA_mem, sepB_mem hY])).of_iff fun _ _ ↦ Iff.rfl)
            (sepP_mem hY) (sepP_mem hY)
  one_mem := trans (sepP_mem hY) (one_mem_sepP hY)
  one_mem_P := one_mem_sepP hY
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ by
    obtain ⟨a, -, E, -, rfl, -⟩ := exists_of_mem_sepP hp
    exact sepLe_iff.mpr ⟨hp, hp, fun _ h ↦ h, fun _ h ↦ h⟩
  le_trans := fun p q r hpq hqr ↦ by
    obtain ⟨p', hp, q', hq, he, -⟩ := ZFSet.mem_pairSep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨q', -, r', hr, he, -⟩ := ZFSet.mem_pairSep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨a, -, E, -, rfl, -⟩ := exists_of_mem_sepP hp
    obtain ⟨b, -, D, -, rfl, -⟩ := exists_of_mem_sepP hq
    obtain ⟨c, -, C, -, rfl, -⟩ := exists_of_mem_sepP hr
    obtain ⟨-, -, h1, h2⟩ := sepLe_iff.mp hpq
    obtain ⟨-, -, h3, h4⟩ := sepLe_iff.mp hqr
    exact sepLe_iff.mpr ⟨hp, hr, fun _ h ↦ h1 (h3 h), fun _ h ↦ h2 (h4 h)⟩
  le_one := fun p hp ↦ by
    obtain ⟨a, -, E, -, rfl, -⟩ := exists_of_mem_sepP hp
    exact sepLe_iff.mpr ⟨hp, one_mem_sepP hY, ZFSet.empty_subset _, ZFSet.empty_subset _⟩

/-- The code of the pairs `(n, s)` forbidden by `E`. -/
private noncomputable def sepLabel (h E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun m ↦ ∃ n ∈ ZFSet.omega, ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair (ZFSet.pair n s) m ∈ h ∧
    ∃ x, ZFSet.pair n x ∈ E ∧ s ⊆ x) ZFSet.omega

/-- The poset has a linked colouring. -/
private theorem exists_linked {d : EscapeData.{u}} (hY : Y ∈ N) (hd : d.In N)
    {h : ZFSet.{u}} (hh : h ∈ N)
    (hhi : IsInjection (ZFSet.prod ZFSet.omega rndBinSeqs.{u}) ZFSet.omega h)
    (hF : d.F = b3FinSubsetsIn N ZFSet.omega) (hZ : ∀ E ∈ sepB N Y, sepLabel h E ∈ d.Z) :
    ∃ c ∈ N, ∃ e ∈ N, LinkedPoset d (sepPoset N Y hY) c e := by
  have hAN := sepA_mem (N := N)
  have hBN := sepB_mem hY
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hS : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hP := sepP_mem hY
  have hWS := prod_mem hW hS
  obtain ⟨k, hk, hki⟩ : IsCountableIn N (sepA N) :=
    b3_hasInjectionIn_finSubsetsIn hWS hW (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) ⟨h, hh, hhi⟩
  have hkf := isFunction_of_isFunc hki.1
  -- The colouring.
  let C (p n : ZFSet.{u}) := ∃ a ∈ sepA N, ∃ E ∈ sepB N Y, p = ZFSet.pair a E ∧ ZFSet.pair a n ∈ k
  have hC : Definable2 N C := ((PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
    (PureDelta0.pair_mem 1 3 6)))).toDefinable2 (M := N) [sepA N, sepB N Y, k]
      (by simp [hAN, hBN, hk])).of_iff fun _ _ ↦ Iff.rfl
  have hCm {a E n : ZFSet.{u}} (hp : ZFSet.pair a E ∈ sepP N Y) :
      ZFSet.pair (ZFSet.pair a E) n ∈ ZFSet.pairSep C (sepP N Y) ZFSet.omega ↔
        ZFSet.pair a n ∈ k := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨p, -, m, -, he, a', -, E', -, rfl, h⟩
      obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact h
    · intro h
      obtain ⟨ha, hE, -⟩ := mem_sepP.mp hp
      exact ⟨_, hp, n, (ZFSet.pair_mem_prod.mp (hki.1.1 h)).2, rfl, a, ha, E, hE, rfl, h⟩
  -- The labelling.
  let L (p z : ZFSet.{u}) := ∃ a ∈ sepA N, ∃ E ∈ sepB N Y, p = ZFSet.pair a E ∧
    ((∀ m ∈ z, m ∈ ZFSet.omega) ∧ ∀ m ∈ ZFSet.omega, m ∈ z ↔ ∃ n ∈ ZFSet.omega,
      ∃ s ∈ rndBinSeqs.{u}, (∃ q ∈ ZFSet.prod ZFSet.omega rndBinSeqs.{u}, q = ZFSet.pair n s ∧
        ZFSet.pair q m ∈ h) ∧ ∃ x ∈ Y, ZFSet.pair n x ∈ E ∧ s ⊆ x)
  have hL : Definable2 N L := ((PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
    ((PureDelta0.ball 3 (PureDelta0.mem 0 7)).and (PureDelta0.ball 6 ((PureDelta0.mem 0 4).iff
      (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.bex 11 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.pair_mem 0 3 13))).and (PureDelta0.bex 13
          ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.subset 1 0)))))))))))).toDefinable2 (M := N)
            [sepA N, sepB N Y, ZFSet.omega, rndBinSeqs, ZFSet.prod ZFSet.omega rndBinSeqs, h, Y]
              (by simp [hAN, hBN, hW, hS, hWS, hh, hY])).of_iff fun _ _ ↦ Iff.rfl
  have hLe {a E z : ZFSet.{u}} (hE : E ∈ sepB N Y) (ha : a ∈ sepA N) :
      L (ZFSet.pair a E) z ↔ z = sepLabel h E := by
    have hEs := ((mem_finSubsetsIn_iff (prod_mem hW hY)).mp hE).1
    have key (m : ZFSet.{u}) : (∃ n ∈ ZFSet.omega,
        ∃ s ∈ rndBinSeqs.{u}, (∃ q ∈ ZFSet.prod ZFSet.omega rndBinSeqs.{u}, q = ZFSet.pair n s ∧
          ZFSet.pair q m ∈ h) ∧ ∃ x ∈ Y, ZFSet.pair n x ∈ E ∧ s ⊆ x) ↔
        ∃ n ∈ ZFSet.omega, ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair (ZFSet.pair n s) m ∈ h ∧
          ∃ x, ZFSet.pair n x ∈ E ∧ s ⊆ x := by
      refine exists_congr fun n ↦ and_congr_right fun hn ↦ exists_congr fun s ↦ and_congr_right
        fun hs ↦ and_congr ⟨fun ⟨q, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr
          ⟨hn, hs⟩, rfl, h⟩⟩ ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩, fun ⟨x, h⟩ ↦
            ⟨x, (ZFSet.pair_mem_prod.mp (hEs h.1)).2, h⟩⟩
    constructor
    · rintro ⟨a', -, E', -, he, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      ext m
      rw [sepLabel, ZFSet.mem_sep]
      exact ⟨fun hm ↦ ⟨h1 m hm, (key m).mp ((h2 m (h1 m hm)).mp hm)⟩,
        fun ⟨hm, h⟩ ↦ (h2 m hm).mpr ((key m).mpr h)⟩
    · rintro rfl
      refine ⟨a, ha, E, hE, rfl, fun m hm ↦ (ZFSet.mem_sep.mp hm).1, fun m hm ↦ ?_⟩
      rw [key m, sepLabel, ZFSet.mem_sep, and_iff_right hm]
  have hLm {a E z : ZFSet.{u}} (hp : ZFSet.pair a E ∈ sepP N Y) :
      ZFSet.pair (ZFSet.pair a E) z ∈ ZFSet.pairSep L (sepP N Y) d.Z ↔ z = sepLabel h E := by
    obtain ⟨ha, hE, -⟩ := mem_sepP.mp hp
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨p, -, z', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (hLe hE ha).mp h
    · intro h
      exact ⟨_, hp, z, h ▸ hZ E hE, rfl, (hLe hE ha).mpr h⟩
  refine ⟨_, pairSep_mem hC hP hW, _, pairSep_mem hL hP hd.Z, ⟨fun z hz ↦ ?_, fun p hp ↦ ?_⟩,
    ⟨fun z hz ↦ ?_, fun p hp ↦ ?_⟩, fun n hn p hp q hq hpn hqn ↦ ?_,
      fun p q hpq n hn hqn z hz hqz ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨a, ha, E, -, rfl, -⟩ := exists_of_mem_sepP hp
    exact ⟨apply k a, (hCm hp).mpr (pair_apply_mem hkf (dom_eq_of_isFunc hki.1 ▸ ha)),
      fun n hn ↦ (apply_eq_of_mem hkf ((hCm hp).mp hn)).symm⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨a, -, E, -, rfl, -⟩ := exists_of_mem_sepP hp
    exact ⟨_, (hLm hp).mpr rfl, fun n hn ↦ (hLm hp).mp hn⟩
  · obtain ⟨a, ha, E, hE, rfl, haE⟩ := exists_of_mem_sepP hp
    obtain ⟨b, hb, D, hD, rfl, hbD⟩ := exists_of_mem_sepP hq
    obtain rfl := hki.2 a ha b hb n hn ((hCm hp).mp hpn) ((hCm hq).mp hqn)
    have hWY := prod_mem hW hY
    obtain ⟨hE1, hE2⟩ := (mem_finSubsetsIn_iff hWY).mp hE
    obtain ⟨hD1, hD2⟩ := (mem_finSubsetsIn_iff hWY).mp hD
    have hr : ZFSet.pair a (E ∪ D) ∈ sepP N Y := mem_sepP.mpr ⟨ha, (mem_finSubsetsIn_iff hWY).mpr
      ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (fun h ↦ hE1 h) fun h ↦ hD1 h, finite_union hE2 hD2⟩,
      fun n hn s hs hns x hx ↦ (ZFSet.mem_union.mp hx).elim (haE n hn s hs hns x)
        (hbD n hn s hs hns x)⟩
    exact ⟨_, hr, (hCm hr).mpr ((hCm hp).mp hpn),
      sepLe_iff.mpr ⟨hr, hp, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
      sepLe_iff.mpr ⟨hr, hq, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩
  · obtain ⟨b, hb, D, hD, rfl, hbD⟩ := exists_of_mem_sepP hpq.mem_left
    obtain ⟨a, ha, E, hE, rfl, haE⟩ := exists_of_mem_sepP hpq.mem_right
    obtain ⟨hp, hq, hab, hED⟩ := sepLe_iff.mp hpq
    obtain rfl := (hLm hq).mp hqz
    obtain ⟨hb1, hb2⟩ := (mem_finSubsetsIn_iff hWS).mp hb
    let O := ZFSet.sep (fun m ↦ ∃ q ∈ b, ZFSet.pair q m ∈ h) ZFSet.omega
    have hO : O ∈ d.F := by
      rw [hF, mem_finSubsetsIn_iff hW]
      refine ⟨ZFSet.sep_subset, (hb2.image (apply h)).subset fun m hm ↦ ?_⟩
      obtain ⟨-, q, hq, hqm⟩ := ZFSet.mem_sep.mp hm
      exact ⟨q, hq, apply_eq_of_mem (isFunction_of_isFunc hhi.1) hqm⟩
    have hOav {D' : ZFSet.{u}} : Avoids O (sepLabel h D') ↔ NoConflict b D' := by
      constructor
      · intro hav n hn s hs hns x hx hsx
        have hm := pair_apply_mem (isFunction_of_isFunc hhi.1) (dom_eq_of_isFunc hhi.1 ▸ hb1 hns)
        have hmω := (ZFSet.pair_mem_prod.mp (hhi.1.1 hm)).2
        exact hav _ (ZFSet.mem_sep.mpr ⟨hmω, _, hns, hm⟩)
          (ZFSet.mem_sep.mpr ⟨hmω, n, hn, s, hs, hm, x, hx, hsx⟩)
      · intro hno m hm hm'
        obtain ⟨hmω, q, hq, hqm⟩ := ZFSet.mem_sep.mp hm
        obtain ⟨-, n, hn, s, hs, hnm, x, hx, hsx⟩ := ZFSet.mem_sep.mp hm'
        obtain rfl := hhi.2 q (hb1 hq) _ (ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩) m hmω hqm hnm
        exact hno n hn s hs hq x hx hsx
    refine ⟨O, hO, hOav.mpr fun n hn s hs hns x hx ↦ hbD n hn s hs hns x (hED hx),
      fun r hr hrn z' hz' hrz hOz ↦ ?_⟩
    obtain ⟨a', ha', E', hE', rfl, -⟩ := exists_of_mem_sepP hr
    obtain rfl := hki.2 a ha a' ha' n hn ((hCm hq).mp hqn) ((hCm hr).mp hrn)
    obtain rfl := (hLm hr).mp hrz
    have hbE := hOav.mp hOz
    have hWY := prod_mem hW hY
    obtain ⟨hE1, hE2⟩ := (mem_finSubsetsIn_iff hWY).mp hE'
    obtain ⟨hD1, hD2⟩ := (mem_finSubsetsIn_iff hWY).mp hD
    have hr' : ZFSet.pair b (D ∪ E') ∈ sepP N Y := mem_sepP.mpr ⟨hb, (mem_finSubsetsIn_iff hWY).mpr
      ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (fun h ↦ hD1 h) fun h ↦ hE1 h, finite_union hD2 hE2⟩,
      fun n hn s hs hns x hx ↦ (ZFSet.mem_union.mp hx).elim (hbD n hn s hs hns x)
        (hbE n hn s hs hns x)⟩
    exact ⟨_, hr', sepLe_iff.mpr ⟨hr', hp, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
      sepLe_iff.mpr ⟨hr', hr, hab, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

/-- Some initial segment of `x` is not an initial segment of any member of a finite set of other
reals. -/
private theorem exists_separating {x : ZFSet.{u}} (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x)
    {S : Set ZFSet.{u}} (hS : S.Finite)
    (h : ∀ y ∈ S, ZFSet.IsFunc ZFSet.omega (zfNat 2) y ∧ x ≠ y) :
    ∃ s ∈ rndBinSeqs.{u}, s ⊆ x ∧ ∀ y ∈ S, ¬ s ⊆ y := by
  obtain ⟨m, hm⟩ := ((Filter.eventually_all_finite hS).mpr fun y hy ↦
    eventually_separated hx (h y hy).1).exists
  have hs : restrict x (zfNat m) ⊆ x := fun _ h ↦ (mem_restrict.mp h).1
  exact ⟨_, restrict_mem_rndBinSeqs_of_cantor hx m, hs, fun y hy hsy ↦
    (h y hy).2 (hm y hy _ (isFunc_restrict hx m) hs hsy)⟩

/-- The first coordinates of the pairs in a finite set form a finite set. -/
theorem finite_fst {a : ZFSet.{u}} (ha : Set.Finite {x | x ∈ a}) :
    Set.Finite {n | ∃ s, ZFSet.pair n s ∈ a} := by
  classical
  refine (ha.image fun z ↦ if h : ∃ n s, z = ZFSet.pair n s then h.choose else ∅).subset ?_
  rintro n ⟨s, hs⟩
  refine ⟨_, hs, ?_⟩
  have h : ∃ n' s', ZFSet.pair n s = ZFSet.pair n' s' := ⟨n, s, rfl⟩
  dsimp only
  rw [dite_eq_left h]
  exact (ZFSet.pair_inj.mp h.choose_spec.choose_spec).1.symm

/-- A section of a finite set of pairs is finite. -/
theorem finite_section {a n : ZFSet.{u}} (ha : Set.Finite {x | x ∈ a}) :
    Set.Finite {s | ZFSet.pair n s ∈ a} :=
  ha.preimage (f := ZFSet.pair n) fun _ _ _ _ h ↦ (ZFSet.pair_inj.mp h).2

/-- The dense sets, indexed by pairs `(n, x)`. -/
private def SepDense (X Y A B P z : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∃ x ∈ X, ∃ a ∈ A, ∃ E ∈ B, ∃ j ∈ ZFSet.prod ZFSet.omega X, ∃ p ∈ P,
    j = ZFSet.pair n x ∧ p = ZFSet.pair a E ∧ z = ZFSet.pair j p ∧
      ((x ∈ Y ∧ ∃ m ∈ ZFSet.omega, ZFSet.pair m x ∈ E) ∨
        (x ∉ Y ∧ ∃ s ∈ rndBinSeqs.{u}, s ⊆ x ∧ ZFSet.pair n s ∈ a))

private theorem definable1_sepDense {X : ZFSet.{u}} (hX : X ∈ N) (hY : Y ∈ N) :
    Definable1 N (SepDense X Y (sepA N) (sepB N Y) (sepP N Y)) :=
  ((PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
    (PureDelta0.bex 12 ((PureDelta0.isPair 5 4 1).and ((PureDelta0.isPair 3 2 0).and
      ((PureDelta0.isPair 1 0 6).and (((PureDelta0.mem 4 9).and (PureDelta0.bex 7
        (PureDelta0.pair_mem 0 5 3))).or ((PureDelta0.mem 4 9).not.and (PureDelta0.bex 14
          ((PureDelta0.subset 0 5).and (PureDelta0.pair_mem 6 0 4)))))))))))))).toDefinable1
            (M := N) [ZFSet.omega, X, Y, sepA N, sepB N Y, ZFSet.prod ZFSet.omega X, sepP N Y,
              rndBinSeqs] (by simp [omega_mem, hX, hY, sepA_mem, sepB_mem hY, sepP_mem hY,
                prod_mem omega_mem hX, rndBinSeqs_mem])).of_iff fun _ _ ↦ Iff.rfl

private theorem sepDense_iff {X n x a E : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hx : x ∈ X)
    (hp : ZFSet.pair a E ∈ sepP N Y) :
    SepDense X Y (sepA N) (sepB N Y) (sepP N Y) (ZFSet.pair (ZFSet.pair n x) (ZFSet.pair a E)) ↔
      ((x ∈ Y ∧ ∃ m ∈ ZFSet.omega, ZFSet.pair m x ∈ E) ∨
        (x ∉ Y ∧ ∃ s ∈ rndBinSeqs.{u}, s ⊆ x ∧ ZFSet.pair n s ∈ a)) := by
  constructor
  · rintro ⟨n', -, x', -, a', -, E', -, j, -, p, -, rfl, rfl, he, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  · intro h
    obtain ⟨ha, hE, -⟩ := mem_sepP.mp hp
    exact ⟨n, hn, x, hx, a, ha, E, hE, _, ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩, _, hp, rfl, rfl, rfl, h⟩

/-- The sets of conditions given by `SepDense` are dense. -/
private theorem exists_sepDense {X : ZFSet.{u}} (hY : Y ∈ N) (hYX : Y ⊆ X)
    (hXC : X ⊆ cantorRealsIn N) {n x p : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hx : x ∈ X)
    (hp : p ∈ sepP N Y) : ∃ q, (sepPoset N Y hY).Le q p ∧
      SepDense X Y (sepA N) (sepB N Y) (sepP N Y) (ZFSet.pair (ZFSet.pair n x) q) := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hWS := prod_mem hW (rndBinSeqs_mem (M := N))
  have hWY := prod_mem hW hY
  obtain ⟨a, ha, E, hE, rfl, haE⟩ := exists_of_mem_sepP hp
  obtain ⟨ha1, ha2⟩ := (mem_finSubsetsIn_iff hWS).mp ha
  obtain ⟨hE1, hE2⟩ := (mem_finSubsetsIn_iff hWY).mp hE
  by_cases hxY : x ∈ Y
  · obtain ⟨m, hm⟩ : ∃ m : ℕ, ∀ s, ZFSet.pair (zfNat m) s ∉ a := by
      have hf : Set.Finite {m : ℕ | ∃ s, ZFSet.pair (zfNat.{u} m) s ∈ a} :=
        (finite_fst ha2).preimage (f := zfNat) zfNat_injective.injOn
      obtain ⟨m, hm⟩ := hf.exists_notMem
      exact ⟨m, fun s hs ↦ hm ⟨s, hs⟩⟩
    have hq : ZFSet.pair a (insert (ZFSet.pair (zfNat m) x) E) ∈ sepP N Y := by
      refine mem_sepP.mpr ⟨ha, (mem_finSubsetsIn_iff hWY).mpr ⟨fun z hz ↦ ?_, finite_insert hE2⟩,
        fun k hk s hs hks y hy ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
        exacts [ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, hxY⟩, hE1 hz]
      · rcases ZFSet.mem_insert_iff.mp hy with he | hy
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact (hm s hks).elim
        · exact haE k hk s hs hks y hy
    exact ⟨_, sepLe_iff.mpr ⟨hq, hp, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩,
      (sepDense_iff hn hx hq).mpr (.inl ⟨hxY, _, zfNat_mem_omega m, ZFSet.mem_insert _ _⟩)⟩
  · have hXf {y : ZFSet.{u}} (hy : y ∈ X) := (mem_cantorRealsIn.mp (hXC hy)).2
    obtain ⟨s, hs, hsx, hsy⟩ := exists_separating (hXf hx) (S := {y | ZFSet.pair n y ∈ E})
      (finite_section hE2) fun y hy ↦ by
        have hyY := (ZFSet.pair_mem_prod.mp (hE1 hy)).2
        exact ⟨hXf (hYX hyY), fun h ↦ hxY (h ▸ hyY)⟩
    have hq : ZFSet.pair (insert (ZFSet.pair n s) a) E ∈ sepP N Y := by
      refine mem_sepP.mpr ⟨(mem_finSubsetsIn_iff hWS).mpr ⟨fun z hz ↦ ?_, finite_insert ha2⟩, hE,
        fun k hk t ht hkt y hy ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
        exacts [ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩, ha1 hz]
      · rcases ZFSet.mem_insert_iff.mp hkt with he | hkt
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact hsy y hy
        · exact haE k hk t ht hkt y hy
    exact ⟨_, sepLe_iff.mpr ⟨hq, hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h⟩,
      (sepDense_iff hn hx hq).mpr (.inr ⟨hxY, s, hs, hsx, ZFSet.mem_insert _ _⟩)⟩

/-- A filter meeting the dense sets gives countably many closed sets whose union has intersection
`Y` with `X`. -/
private theorem exists_closed_sets {X H : ZFSet.{u}} (hYN : Y ∈ N) (hH : H ∈ N)
    (hHP : H ⊆ sepP N Y)
    (hdir : ∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, (sepPoset N Y hYN).Le r p ∧ (sepPoset N Y hYN).Le r q)
    (hmeet : ∀ n ∈ ZFSet.omega, ∀ x ∈ X, ∃ q ∈ H,
      SepDense X Y (sepA N) (sepB N Y) (sepP N Y) (ZFSet.pair (ZFSet.pair n x) q)) :
    ∃ ℱ ∈ N, IsCountableIn N ℱ ∧ ∀ x ∈ X, x ∈ Y ↔ ∃ T ∈ ℱ, InTreeBody x T := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hS : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  let Q (n T : ZFSet.{u}) := ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ ∀ p ∈ H, ∀ a ∈ sepA N, ∀ E ∈ sepB N Y,
    p = ZFSet.pair a E → ∀ t ∈ rndBinSeqs.{u}, ZFSet.pair n t ∈ a → ¬ t ⊆ s
  have hQ : Definable2 N Q := ((PureDelta0.ball 2 ((PureDelta0.mem 0 2).iff (PureDelta0.ball 4
    (PureDelta0.ball 6 (PureDelta0.ball 8 ((PureDelta0.isPair 1 0 2).imp (PureDelta0.ball 6
      ((PureDelta0.pair_mem 5 0 2).imp (PureDelta0.subset 0 4).not)))))))).toDefinable2 (M := N)
        [rndBinSeqs, H, sepA N, sepB N Y] (by simp [hS, hH, sepA_mem, sepB_mem hYN])).of_iff
          fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hFf, hFQ⟩ := exists_selector_of_definable hW (powersetIn_mem hS) hQ fun n hn ↦
    ⟨ZFSet.sep (fun s ↦ ∀ p ∈ H, ∀ a ∈ sepA N, ∀ E ∈ sepB N Y, p = ZFSet.pair a E →
        ∀ t ∈ rndBinSeqs.{u}, ZFSet.pair n t ∈ a → ¬ t ⊆ s) rndBinSeqs,
      (mem_powersetIn hS).mpr ⟨sep_mem_of_definable (((PureDelta0.ball 1 (PureDelta0.ball 3
        (PureDelta0.ball 5 ((PureDelta0.isPair 1 0 2).imp (PureDelta0.ball 7
          ((PureDelta0.pair_mem 9 0 2).imp (PureDelta0.subset 0 4).not)))))).toDefinable1
            (M := N) [H, sepA N, sepB N Y, rndBinSeqs, n]
              (by simp [hS, hH, sepA_mem, sepB_mem hYN, trans hW hn])).of_iff
                fun _ _ ↦ Iff.rfl) hS, ZFSet.sep_subset⟩, fun s hs ↦ by simp [ZFSet.mem_sep, hs]⟩
  have hFa {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :=
    pair_apply_mem (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf ▸ hn)
  refine ⟨ran F, ran_mem hF, hasInjectionIn_ran_of_func hW hF hFf, fun x hx ↦ ⟨fun hxY ↦ ?_, ?_⟩⟩
  · obtain ⟨q, hq, hqd⟩ := hmeet _ (zfNat_mem_omega 0) x hx
    obtain ⟨a, -, E, -, rfl, haE⟩ := exists_of_mem_sepP (hHP hq)
    obtain ⟨-, m, hm, hmx⟩ | ⟨h, -⟩ := (sepDense_iff (zfNat_mem_omega 0) hx (hHP hq)).mp hqd
    · refine ⟨_, mem_ran.mpr ⟨m, hFa hm⟩, fun s hs hsx ↦ (hFQ m hm s hs).mpr ?_⟩
      rintro p hp b - D - rfl t ht hmt hts
      obtain ⟨r, hr, hr1, hr2⟩ := hdir _ hq _ hp
      obtain ⟨c, -, C, -, rfl, hcC⟩ := exists_of_mem_sepP (hHP hr)
      exact hcC m hm t ht ((sepLe_iff.mp hr2).2.2.1 hmt) x ((sepLe_iff.mp hr1).2.2.2 hmx)
        fun _ h ↦ hsx (hts h)
    · exact (h hxY).elim
  · rintro ⟨T, hT, hxT⟩
    obtain ⟨n, hn⟩ := mem_ran.mp hT
    have hnω := (ZFSet.pair_mem_prod.mp (hFf.1 hn)).1
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hFf) hn
    by_contra hxY
    obtain ⟨q, hq, hqd⟩ := hmeet n hnω x hx
    obtain ⟨a, ha, E, hE, rfl, haE⟩ := exists_of_mem_sepP (hHP hq)
    obtain ⟨h, -⟩ | ⟨-, s, hs, hsx, hns⟩ := (sepDense_iff hnω hx (hHP hq)).mp hqd
    · exact hxY h
    · exact (hFQ n hnω s hs).mp (hxT s hs hsx) _ hq a ha E hE rfl s hs hns fun _ h ↦ h

/-- A set of at most `ℵ₁` reals of an inner model, the subsets of `ω` of which are the parameters
of the iteration, is a `Q`-set in the last model. -/
theorem Book.Ready.isQSetIn {M : CTM.{u}} {B : Book M} {d : EscapeData.{u}} {I : ZFSet.{u}}
    {s : Prop} (hr : B.Ready d I s) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)
    {M₀ : Set ZFSet.{u}} [TransitiveModel M₀] (hM₀ : M₀ ⊆ M.carrier)
    (hZ : d.Z = powersetIn M₀ ZFSet.omega) (hF : d.F = b3FinSubsetsIn M₀ ZFSet.omega)
    {X : ZFSet.{u}} (hX : X ∈ M₀) (hXC : X ⊆ cantorRealsIn M₀)
    (hX1 : HasInjectionIn M.carrier X (aleph1In M.carrier)) :
    IsQSetIn (M.extend _ hG).carrier X := by
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hMN₀ := hM₀.trans hMN
  have hXC' : X ⊆ cantorRealsIn (M.extend _ hG).carrier := fun x hx ↦
    let h := mem_cantorRealsIn.mp (hXC hx); mem_cantorRealsIn.mpr ⟨hMN₀ h.1, h.2⟩
  refine ⟨hXC', fun Y hY hYX ↦ ?_⟩
  have hW : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  have hW₀ : ZFSet.omega.{u} ∈ M₀ := omega_mem
  have hS₀ : rndBinSeqs.{u} ∈ M₀ := rndBinSeqs_mem
  have h1 := aleph1In_mem (M := (M.extend _ hG).carrier)
  have h1c := isCardinalIn_aleph1In (M := (M.extend _ hG).carrier)
  have hω1 : ZFSet.omega ⊆ aleph1In (M.extend _ hG).carrier := omega_subset_alephNatIn 1
  have h1e : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨h, hh, hhi⟩ : IsCountableIn M₀ (ZFSet.prod ZFSet.omega rndBinSeqs.{u}) :=
    isCountableIn_prod hW₀ hS₀ isCountableIn_omega isCountableIn_rndBinSeqs
  have hdN := hr.data.mono hMN
  have hWX₀ := prod_mem hW₀ hX
  obtain ⟨c, hc, e, he, hL⟩ := exists_linked hY hdN (hMN₀ hh) hhi (by
      rw [hF]
      ext a
      rw [mem_finSubsetsIn_iff hW₀, mem_finSubsetsIn_iff hW]) fun E hE ↦ by
    obtain ⟨hE1, hE2⟩ := (mem_finSubsetsIn_iff (prod_mem hW hY)).mp hE
    have hE1' : E ⊆ ZFSet.prod ZFSet.omega X := fun z hz ↦ by
      obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hE1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hYX hx⟩
    have hE₀ : E ∈ M₀ := trans (b3FinSubsetsIn_mem hWX₀)
      ((mem_finSubsetsIn_iff hWX₀).mpr ⟨hE1', hE2⟩)
    have hWS₀ := prod_mem hW₀ hS₀
    rw [hZ, mem_powersetIn hW₀]
    refine ⟨?_, ZFSet.sep_subset⟩
    have hR : Definable1 M₀ (fun m ↦ ∃ n ∈ ZFSet.omega, ∃ s ∈ rndBinSeqs.{u},
        (∃ q ∈ ZFSet.prod ZFSet.omega rndBinSeqs.{u}, q = ZFSet.pair n s ∧ ZFSet.pair q m ∈ h) ∧
          ∃ x ∈ X, ZFSet.pair n x ∈ E ∧ s ⊆ x) :=
      ((PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.bex 5 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.pair_mem 0 3 7))).and (PureDelta0.bex 7 ((PureDelta0.pair_mem 2 0 9).and
          (PureDelta0.subset 1 0)))))).toDefinable1 (M := M₀)
            [ZFSet.omega, rndBinSeqs, ZFSet.prod ZFSet.omega rndBinSeqs, h, X, E]
              (by simp [hW₀, hS₀, hWS₀, hh, hX, hE₀])).of_iff fun _ _ ↦ Iff.rfl
    refine sep_mem_of_definable (hR.of_iff fun ρ _ ↦ ?_) hW₀
    refine exists_congr fun n ↦ and_congr_right fun hn ↦ exists_congr fun s ↦ and_congr_right
        fun hs ↦ and_congr ⟨fun ⟨q, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr
          ⟨hn, hs⟩, rfl, h⟩⟩ ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩, fun ⟨x, h⟩ ↦
            ⟨x, (ZFSet.pair_mem_prod.mp (hE1' h.1)).2, h⟩⟩
  have hX1' : HasInjectionIn (M.extend _ hG).carrier X (aleph1In (M.extend _ hG).carrier) :=
    h1e ▸ hX1.in_larger_model hMN
  have hXN := hMN₀ hX
  have hω1i := hasInjectionIn_of_subset hW hω1
  have hY1 := hasInjectionIn_trans hY hXN h1 (hasInjectionIn_of_subset hY hYX) hX1'
  have hWX1 := hasInjectionIn_prod_of_bounds h1 h1c hω1 hW hXN hω1i hX1'
  have hP1 : HasInjectionIn (M.extend _ hG).carrier (sepPoset _ Y hY).P
      (aleph1In (M.extend _ hG).carrier) :=
    hasInjectionIn_trans (sepPoset _ Y hY).P_mem (prod_mem sepA_mem (sepB_mem hY)) h1
      (hasInjectionIn_of_subset (sepPoset _ Y hY).P_mem fun z hz ↦ by
        obtain ⟨a, ha, E, hE, rfl, -⟩ := exists_of_mem_sepP hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hE⟩)
      (hasInjectionIn_prod_of_bounds h1 h1c hω1 sepA_mem (sepB_mem hY)
        (b3_hasInjectionIn_finSubsetsIn (prod_mem hW rndBinSeqs_mem) h1 h1c hω1
          (hasInjectionIn_prod_of_bounds h1 h1c hω1 hW rndBinSeqs_mem hω1i
            (hasInjectionIn_trans rndBinSeqs_mem hW h1 isCountableIn_rndBinSeqs hω1i)))
        (b3_hasInjectionIn_finSubsetsIn (prod_mem hW hY) h1 h1c hω1
          (hasInjectionIn_prod_of_bounds h1 h1c hω1 hW hY hω1i hY1)))
  have hJP := prod_mem (prod_mem hW hXN) (sepP_mem hY)
  obtain ⟨H, hH, hHP, -, -, hHd, hHm⟩ := hr.exists_filter hG (sepPoset _ Y hY) (hL.hasCCC hc) hP1
    (.inl ⟨c, hc, e, he, hL⟩) (prod_mem hW hXN) hWX1
    (sep_mem_of_definable (definable1_sepDense hXN hY) hJP) (by
      intro j hj p hp
      obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp hj
      obtain ⟨q, hq, h⟩ := exists_sepDense hY hYX hXC' hn hx hp
      exact ⟨q, hq, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hq.mem_left⟩, h⟩⟩)
  refine exists_closed_sets hY hH hHP hHd fun n hn x hx ↦ ?_
  obtain ⟨q, hq, h⟩ := hHm _ (ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩)
  exact ⟨q, hq, (ZFSet.mem_sep.mp h).2⟩

end TopologyByExample.Forcing
