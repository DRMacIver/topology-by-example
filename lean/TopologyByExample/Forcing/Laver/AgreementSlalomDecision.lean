/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.LaverDecision

/-!
# The decision relation of a slalom name

Tag each forced graph pair of a slalom by its coordinate, the
condition forcing it and a candidate successor index. The relation
belongs to the model by definability of atomic membership forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.AgreementSlalom

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {τ n V a k : ZFSet.{u}}

/-- The condition forces the graph pair `(n,a)` into the name `τ`. -/
def Entry (M : Set ZFSet.{u}) [TransitiveModel M] (τ n a V : ZFSet.{u}) : Prop :=
  ForcesMem (laverPoset M) V (check (laverPoset M).one (ZFSet.pair n a)) τ

/-- Definability of a forced graph entry, uniformly in the coordinate,
list and condition. -/
theorem definable_entry (hτ : τ ∈ M) (n a V : ℕ) :
    DefinablePred M fun ρ ↦ Entry M τ (ρ n) (ρ a) (ρ V) := by
  let P := laverPoset M
  have hd : DefinablePred M (fun ρ ↦ ∃ p ∈ M, p = ZFSet.pair (ρ n) (ρ a) ∧
      ∃ σ ∈ M, σ = check P.one p ∧ ForcesMem P (ρ V) σ τ) :=
    DefinablePred.ex ((Delta0Pred.isPair trans nonempty (n + 1) (a + 1) 0).toDefinable.and
      (DefinablePred.ex (((definable2_check P.one_mem).reindex (fun | 0 => 1 | _ => 0)).and
        (((definable3_forcesMem P).reindex (fun | 0 => V + 3 | 1 => 1 | _ => 0)).spec hτ))))
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨_, _, rfl, _, _, rfl, h⟩
    exact h
  have hp := pair_mem (hρ n) (hρ a)
  exact ⟨_, hp, rfl, _, check_mem P.one_mem hp, rfl, h⟩

/-- Reading an entry in the generic extension is equivalent to a
condition in the filter forcing it. -/
theorem entry_iff {G : Set ZFSet.{u}} (hG : IsGeneric (laverPoset M) G)
    (hτ : τ ∈ M) (hname : IsName (laverP M) τ) (hn : n ∈ M) (ha : a ∈ M) :
    ZFSet.pair n a ∈ val G τ ↔ ∃ V ∈ G, Entry M τ n a V := by
  have h := truth_mem hG (check_mem (laverPoset M).one_mem (pair_mem hn ha)) hτ
    (isName_check (laverPoset M).one_mem_P (ZFSet.pair n a)) hname
  rw [val_check hG.one_mem] at h
  exact h

/-- All tags associated to the forced graph pairs of `τ`, using the
internal power set of ω as the possible lists. -/
noncomputable def decisions (M : Set ZFSet.{u}) [TransitiveModel M] (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega, ∃ V ∈ laverP M, ∃ k ∈ ZFSet.omega,
    ∃ a ∈ powersetIn M ZFSet.omega, p = ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∧
      Entry M τ n a V)
    (ZFSet.prod ZFSet.omega (ZFSet.prod (laverP M)
      (ZFSet.prod ZFSet.omega (powersetIn M ZFSet.omega))))

private theorem definable_tag :
    DefinablePred M fun ρ ↦ ρ 4 = ZFSet.pair (ρ 3) (ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0))) := by
  have hd : DefinablePred M (fun ρ ↦ ∃ y ∈ M, y = ZFSet.pair (ρ 1) (ρ 0) ∧
      ∃ z ∈ M, z = ZFSet.pair (ρ 2) y ∧ ρ 4 = ZFSet.pair (ρ 3) z) :=
    DefinablePred.ex ((Delta0Pred.isPair trans nonempty 2 1 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isPair trans nonempty 4 1 0).and
        (Delta0Pred.isPair trans nonempty 5 0 6)).toDefinable))
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨_, _, rfl, _, _, rfl, h⟩
    exact h
  have hy := pair_mem (hρ 1) (hρ 0)
  exact ⟨_, hy, rfl, _, pair_mem (hρ 2) hy, rfl, h⟩

/-- The decision relation belongs to the model. -/
theorem decisions_mem (hτ : τ ∈ M) : decisions M τ ∈ M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hB := powersetIn_mem hw
  have hd : Definable1 M (fun p ↦ ∃ n ∈ ZFSet.omega, ∃ V ∈ laverP M, ∃ k ∈ ZFSet.omega,
      ∃ a ∈ powersetIn M ZFSet.omega, p = ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∧
        Entry M τ n a V) :=
    DefinablePred.bex_const trans hw (DefinablePred.bex_const trans laverP_mem
      (DefinablePred.bex_const trans hw (DefinablePred.bex_const trans hB
        (definable_tag.and (definable_entry hτ 3 0 2)))))
  exact sep_mem_of_definable hd (prod_mem hw (prod_mem laverP_mem (prod_mem hw hB)))

/-- Membership of a tag recovers its forced graph entry. -/
theorem mem_decisions :
    ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∈ decisions M τ ↔
      n ∈ ZFSet.omega ∧ V ∈ laverP M ∧ k ∈ ZFSet.omega ∧ a ∈ powersetIn M ZFSet.omega ∧
        Entry M τ n a V := by
  rw [decisions, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, m, hm, W, hW, i, hi, b, hb, he, ho⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, he''⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he''
    exact ⟨hm, hW, hi, hb, ho⟩
  rintro ⟨hn, hV, hk, ha, he⟩
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr
    ⟨hV, ZFSet.pair_mem_prod.mpr ⟨hk, ha⟩⟩⟩, n, hn, V, hV, k, hk, a, ha, rfl, he⟩

end TopologyByExample.Forcing.AgreementSlalom
