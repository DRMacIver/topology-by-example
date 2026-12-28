/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceExit

/-!
# Decisions about natural rows

For A. Dow's *Compact C-closed spaces need not be sequential*, reflect a
natural number above a given threshold agreeing with a branch at all levels
in a finite set. A separate decision fixes an eventual agreement at the cut.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote

variable (W : Run.{u}) {a b j k m : ZFSet.{u}}

/-- Agreement of a natural row with the branch. -/
def Row (a k j : ZFSet.{u}) := j ∉ W.miss (W.r a) (ZFSet.pair W.O k)

private def rawRow (T : Set ZFSet.{u}) (c g o a k j : ZFSet.{u}) :=
  ∃ i ∈ T, i = ZFSet.pair o k ∧ test T c g a i j

private theorem rowFormula (c g o a k j : ℕ) :
    PureFormula.{u} fun T ρ ↦ rawRow T (ρ c) (ρ g) (ρ o) (ρ a) (ρ k) (ρ j) :=
  PureFormula.ex ((PureDelta0.isPair (o+1) (k+1) 0).toPureFormula.and
    (uniform (c+1) (g+1) (a+1) 0 (j+1)))

private theorem row_iff (ha : a ∈ W.κ) (hk : k ∈ ZFSet.omega) (hj : j ∈ W.O) :
    rawRow W.N.carrier W.D.param W.g W.O a k j ↔ W.Row a k j := by
  have hs : W.M.carrier ⊆ W.N.carrier := subset_genericExtension _ W.generic.one_mem
  have hi := hs (pair_mem aleph1In_mem (trans omega_mem hk))
  rw [rawRow, Row, miss, ZFSet.mem_sep, and_iff_right hj, not_not]
  have he : test W.N.carrier W.D.param W.g a (ZFSet.pair W.O k) j ↔
      Pass W.N.carrier W.O W.D.S.f W.D.L W.D.e W.D.A W.g (W.r a) (ZFSet.pair W.O k) j := by
    rw [Plan.param, test_iff (hs aleph1In_mem) (hs W.D.S.mem)
      (genericSet_mem_genericExtension _ W.generic.toIsFilter) (hs (trans aleph2In_mem ha)),
      path_eq W.D W.B.index_top W.generic ha]
  exact ⟨fun ⟨_, _, h, ht⟩ ↦ he.mp (h ▸ ht), fun h ↦ ⟨_, hi, rfl, he.mpr h⟩⟩

/-- Eventual agreement of rows from a scheduled set, with a fixed threshold. -/
def Tail (a b m j : ZFSet.{u}) :=
  ∀ k ∈ ZFSet.omega, k ∈ W.r b → m ∈ k → W.Row a k j

/-- Force an eventual agreement with its original threshold. -/
theorem fix_tail (ha : a ∈ W.κ) (hb : b ∈ W.κ) (hm : m ∈ ZFSet.omega)
    (hj : j ∈ W.O) (ht : W.Tail a b m j) : W.Secures Set.univ (fun U ↦ U.Tail a b m j) := by
  apply W.secure (T := fun U ↦ U.Tail a b m j)
    (pair_mem (trans aleph2In_mem ha) (trans aleph2In_mem hb))
    (pair_mem (trans aleph1In_mem hj) (trans omega_mem hm))
    (PureFormula.bex_pair 1 (PureFormula.bex_pair 2 (PureFormula.ball 13
      ((delta_column 12 8 3 0 0).toPureFormula.imp
        ((PureDelta0.mem 1 0).toPureFormula.imp (rowFormula 9 8 10 4 0 2)))))) _ ht
  intro H
  let U := W.change H
  change (∃ c d, ZFSet.pair a b = ZFSet.pair c d ∧
    ∃ l n, ZFSet.pair j m = ZFSet.pair l n ∧ ∀ x ∈ ZFSet.omega,
      Column U.D.S.f U.g d x 0 → n ∈ x → rawRow U.N.carrier U.D.param U.g U.O c x l) ↔ _
  simp only [ZFSet.pair_inj, and_assoc, exists_and_left, exists_eq_left']
  refine forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
  rw [U.column hb (W.nat_lt hx), U.row_iff ha hx hj]

/-- A particular natural number meets a finite reflection request. -/
def Witness (a b E m k : ZFSet.{u}) :=
  k ∈ W.r b ∧ m ∈ k ∧ ∀ j ∈ E, W.Row a k j

/-- The requested finite agreements can be forced in the hull. -/
theorem large_rows : W.Large fun N ↦
    ∀ a ∈ W.κ, a ∈ N → ∀ b ∈ W.κ, b ∈ N →
    ∀ E ∈ b3FinSubsetsIn W.M.carrier W.O, E ∈ N → ∀ m ∈ ZFSet.omega,
    (∃ k ∈ ZFSet.omega, W.Witness a b E m k) →
      ∃ k ∈ ZFSet.omega, W.Secures N.toSet (fun U ↦ U.Witness a b E m k) := by
  have hh := W.large_handles
    (Z := ZFSet.prod (ZFSet.prod W.κ W.κ)
      (ZFSet.prod (b3FinSubsetsIn W.M.carrier W.O) ZFSet.omega)) (X := ZFSet.omega)
    (prod_mem (prod_mem aleph2In_mem aleph2In_mem)
      (prod_mem (b3FinSubsetsIn_mem aleph1In_mem) omega_mem)) omega_mem
    (PureFormula.bex_pair 1 (PureFormula.bex_pair 1 (PureFormula.bex_pair 2
      ((delta_column 13 9 2 6 0).toPureFormula.and ((PureDelta0.mem 0 6).toPureFormula.and
        (PureFormula.ball 1 (rowFormula 11 10 12 4 7 0)))))))
    (R := fun U z k ↦ ∃ ab Em, z = ZFSet.pair ab Em ∧ ∃ a b, ab = ZFSet.pair a b ∧
      ∃ E m, Em = ZFSet.pair E m ∧ U.Witness a b E m k) (by
      intro H z hz k hk
      let U := W.change H
      obtain ⟨ab, hab, Em, hem, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hab
      obtain ⟨E, hE, m, -, rfl⟩ := ZFSet.mem_prod.mp hem
      let z := ZFSet.pair (ZFSet.pair a b) (ZFSet.pair E m)
      change (∃ ab Em, z = ZFSet.pair ab Em ∧ ∃ c d, ab = ZFSet.pair c d ∧
        ∃ F n, Em = ZFSet.pair F n ∧ Column U.D.S.f U.g d k 0 ∧ n ∈ k ∧
          ∀ l ∈ F, rawRow U.N.carrier U.D.param U.g U.O c k l) ↔ _
      simp only [z, ZFSet.pair_inj, and_assoc, exists_and_left, exists_eq_left', Witness]
      exact and_congr (U.column hb (W.nat_lt hk)) (and_congr Iff.rfl (forall_congr' fun j ↦
        forall_congr' fun hj ↦ U.row_iff ha hk (((mem_finSubsetsIn_iff aleph1In_mem).mp hE).1 hj))))
  refine hh.mono ?_
  rintro N hn h a ha han b hb hbn E he hen m hm ⟨k, hk, hw⟩
  obtain ⟨x, hx, -, p, hp, hpn, hu⟩ := h _ (ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, ZFSet.pair_mem_prod.mpr ⟨he, hm⟩⟩)
    (hn.pair (hn.pair han hbn) (hn.pair hen (hn.nat hm)))
      ⟨_, hk, _, _, rfl, a, b, rfl, E, m, rfl, hw⟩
  refine ⟨_, hx, p, hp, hpn, fun H hph ↦ ?_⟩
  obtain ⟨ab, Em, heq, c, d, hcd, F, n, hfn, ht⟩ := hu H hph
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hcd
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hfn
  exact ht

end TopologyByExample.OpenProblems.Resolved.Dow.Run
