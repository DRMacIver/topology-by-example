/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Master
public import TopologyByExample.Forcing.SouslinFree.Countable.Iterand
import TopologyByExample.Forcing.Submodels.BoundedSeparation

/-!
# Iterands which meet countably many dense sets of a submodel

Let N be a countable elementary submodel and suppose that below each condition of N there is
a condition meeting countably many given sets, each dense in the part of the poset in N but
not necessarily belonging to N. Then the poset is row preserving. Forcing with perfect trees
of various kinds has this property by fusion.

The collection of the dense sets and tables follows the construction of a master condition
for Laver forcing written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Below each condition of a countable elementary submodel N there is a condition below which
countably many given sets are predense, provided each of them is dense in the part of the
poset which lies in N. -/
def MeetsTraces (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ {θ N A T : ZFSet.{u}}, θ ∈ V → IsRegularCardinalIn V θ → ZFSet.omega ∈ θ →
    IsCountableElemSubmodel V N (heredCardLtIn V θ) → Q.P ∈ N → Q.le ∈ N →
    A ∈ V → IsCountableIn V A →
    (∀ E ∈ A, ∀ W ∈ N, W ∈ Q.P → ∃ X ∈ N, X ∈ E ∧ Q.Le X W) →
    T ∈ N → T ∈ Q.P → ∃ S, Q.Le S T ∧ ∀ E ∈ A, IsPredenseBelow Q E S

/-- A condition settles a table if each number which can be put into the named set by some
extension is put into it already. -/
def Settles (Q : ForcingPoset V) (D T : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, (∃ a ∈ Q.P, Q.Le T a ∧ ZFSet.pair a i ∈ D) ∨
    ∀ a ∈ Q.P, Q.Le a T → ZFSet.pair a i ∉ D

end TopologyByExample.Forcing.RowHitting

namespace TopologyByExample.Forcing.IndexedRows

open TransitiveModel
open LaverHitting (choices choices_mem)
open RowHitting (MeetsTraces)

variable {V : Set ZFSet.{u}} [TransitiveModel V]

variable {Q : ForcingPoset V} {J θ N e H T D : ZFSet.{u}}

/-- Some element of H can be put into the set named by a table D of N, by a condition of N
below a given one. -/
theorem choice_below (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ) (hw : ZFSet.omega ∈ θ)
    (hn : IsCountableElemSubmodel V N (heredCardLtIn V θ)) (hP : Q.P ∈ N) (hl : Q.le ∈ N)
    (hit : ∀ W ∈ N, MeetsSet J e W → ∃ i ∈ W, i ∈ H) (hD : D ∈ N) (h : SetTable J Q e D)
    (hT : T ∈ N) (hTP : T ∈ Q.P) : ∃ X ∈ N, ∃ i ∈ ZFSet.omega, i ∈ H ∧
      ZFSet.pair X i ∈ D ∧ Q.Le X T := by
  have hwN := elemSubmodel_omega_mem hθ hr hw hn.2.2 ⟨_, hP⟩
  let W := ZFSet.sep (fun i ↦ ∃ a ∈ Q.P, Q.Le a T ∧ ZFSet.pair a i ∈ D) ZFSet.omega
  have hW : W ∈ N := by
    refine elemSubmodel_sep_mem_of_pureDelta0 hθ hr hw hn hwN
      (PureDelta0.bex 1 ((PureDelta0.pair_mem 0 4 3).and (PureDelta0.pair_mem 0 1 5)))
      [Q.P, Q.le, T, D] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl) <;> assumption
  obtain ⟨i, hi, hiH⟩ := hit W hW ⟨ZFSet.sep_subset, fun m hm ↦ by
    obtain ⟨i, hi, hie, ha⟩ := h T hTP m hm
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, ha⟩, hie⟩⟩
  obtain ⟨hiw, a, ha, haT, haD⟩ := ZFSet.mem_sep.mp hi
  have hiN := elemSubmodel_omega_subset hθ hr hw hn.2.2 ⟨_, hP⟩ hiw
  have hC : ZFSet.sep (fun a ↦ Q.Le a T ∧ ZFSet.pair a i ∈ D) Q.P ∈ N := by
    refine elemSubmodel_sep_mem_of_pureDelta0 hθ hr hw hn hP
      ((PureDelta0.pair_mem 0 2 1).and (PureDelta0.pair_mem 0 3 4))
      [Q.le, T, i, D] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl) <;> assumption
  have hh := heredCardLtIn_isTransitive hθ hr.1
  have hac : a ∈ ZFSet.sep (fun a ↦ Q.Le a T ∧ ZFSet.pair a i ∈ D) Q.P :=
    ZFSet.mem_sep.mpr ⟨ha, haT, haD⟩
  obtain ⟨X, hX, hXC⟩ := elemSubmodel_witness hn.2.2 (φ := .mem 0 1) (ρ := fun _ ↦ ZFSet.sep _ Q.P)
    (fun _ ↦ hC) ⟨a, hh _ (hn.2.2.1 hC) hac, hac⟩
  have hXC' : X ∈ ZFSet.sep (fun a ↦ Q.Le a T ∧ ZFSet.pair a i ∈ D) Q.P := hXC
  obtain ⟨-, hXT, hXD⟩ := ZFSet.mem_sep.mp hXC'
  exact ⟨X, hX, i, hiw, hiH, hXD, hXT⟩

private theorem definable_setTable (hj : J ∈ V) (he : e ∈ V) : Definable1 V (SetTable J Q e) := by
  have ht := trans (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  exact (Delta0Pred.ball_const ht Q.P_mem (Delta0Pred.ball_const ht hj
    (Delta0Pred.bex_const ht hw ((Delta0Pred.pair_mem_const ht nonempty he 1 0).and
      (Delta0Pred.bex_const ht Q.P_mem ((Q.delta0_le 0 3).and
        (Delta0Pred.pair_mem ht nonempty 0 1 4))))))).toDefinable

/-- Collect the sets of answers to all the tables in the submodel. -/
theorem collect_setTables (hn : N ∈ V) (hc : IsCountableIn V N) (hj : J ∈ V) (he : e ∈ V)
    (hh : H ∈ V) :
    ∃ A ∈ V, IsCountableIn V A ∧
      ∀ E, E ∈ A ↔ ∃ D ∈ N, SetTable J Q e D ∧ E = choices Q D H := by
  have ht := trans (M := V)
  refine LaverHitting.collect hn hc (powersetIn_mem Q.P_mem) (definable_setTable hj he)
    (fun D ↦ choices Q D H)
    (fun D hd _ ↦ (mem_powersetIn Q.P_mem).mpr
      ⟨choices_mem Q (ht hn hd) hh, ZFSet.sep_subset⟩) ?_
    (fun _ he ↦ ((mem_powersetIn Q.P_mem).mp he).2)
  refine (Delta0Pred.ball_const ht Q.P_mem ((Delta0Pred.mem nonempty 0 2).iff
    (Delta0Pred.bex_const ht hh (Delta0Pred.pair_mem ht nonempty 1 0 2)))).toDefinable.of_iff
      fun _ _ ↦ forall_congr' fun _ ↦ imp_congr_right fun ha ↦ ?_
  exact iff_congr Iff.rfl ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨ha, h⟩, fun h ↦ (ZFSet.mem_sep.mp h).2⟩

/-- A poset with conditions meeting countably many traces is row preserving. -/
theorem rowPreserving_of_meetsTraces (h : MeetsTraces V Q) : RowPreserving V Q := by
  intro J e θ N H T hθ hr h1 hp hn hP hl hj he _ hH hit hT hTP
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have heV := trans hn.1 he
  obtain ⟨A, ha, hca, hA⟩ := LaverHitting.collect_dense Q hn.1 hn.2.1
  obtain ⟨B, hb, hcb, hB⟩ := collect_setTables (Q := Q) hn.1 hn.2.1 (trans hn.1 hj) heV hH
  obtain ⟨S, hs, hp⟩ := h hθ hr hw hn hP hl (union_mem ha hb)
    (isCountableIn_union ha hb hca hcb) (fun E hE W hW hWP ↦ by
      rcases ZFSet.mem_union.mp hE with hE | hE
      · obtain ⟨D, hd, ⟨-, hden⟩, rfl⟩ := (hA _).mp hE
        obtain ⟨X, hX, hXN, hXW⟩ := elemSubmodel_dense_witness hθ hr hn.2.2 Q hP hl hd hden hWP hW
        exact ⟨X, hXN, ZFSet.mem_inter.mpr ⟨hX, hXN⟩, hXW⟩
      obtain ⟨D, hd, ht, rfl⟩ := (hB _).mp hE
      obtain ⟨X, hX, i, -, hi, hXD, hXW⟩ := choice_below hθ hr hw hn hP hl hit hd ht hW hWP
      exact ⟨X, hX, ZFSet.mem_sep.mpr ⟨hXW.mem_left, i, hi, hXD⟩, hXW⟩) hT hTP
  exact ⟨S, hs, ⟨hs.mem_left, fun D hd hsub hden ↦ hp _
    (ZFSet.mem_union.mpr (.inl ((hA _).mpr ⟨D, hd, ⟨hsub, hden⟩, rfl⟩)))⟩,
    fun D hd hu ↦ hp _ (ZFSet.mem_union.mpr (.inr ((hB _).mpr ⟨D, hd, hu, rfl⟩)))⟩

/-- A proper poset adding no sets of natural numbers is row preserving: the submodel contains a
dense set of conditions settling each table. -/
theorem rowPreserving_of_settles (hproper : IsProperIn V Q)
    (h : ∀ D ∈ V, ∀ T ∈ Q.P, ∃ S, Q.Le S T ∧ RowHitting.Settles Q D S) : RowPreserving V Q := by
  intro J e θ N H T hθ hr h1 hp hn hP hl _ he _ hH hit hT hTP
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  obtain ⟨S, -, hST, hg⟩ := hproper θ hθ hr h1 hp N hn hP hl T hTP hT
  refine ⟨S, hST, hg, fun D hD ht r hr' ↦ ?_⟩
  have hwN := elemSubmodel_omega_mem hθ hr hw hn.2.2 ⟨_, hP⟩
  let Z := ZFSet.sep (RowHitting.Settles Q D) Q.P
  have hZ : Z ∈ N := by
    refine elemSubmodel_sep_mem_of_pureDelta0 hθ hr hw hn hP
      (PureDelta0.ball 4 ((PureDelta0.bex 2 ((PureDelta0.pair_mem 2 0 4).and
        (PureDelta0.pair_mem 0 1 5))).or (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 2 4).imp
          (PureDelta0.pair_mem 0 1 5).not)))) [Q.P, Q.le, D, ZFSet.omega] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl) <;> assumption
  obtain ⟨a, ha, hca⟩ := hg.2 Z hZ ZFSet.sep_subset (fun p hp ↦ by
    obtain ⟨S, hS, hs⟩ := h D (trans hn.1 hD) p hp
    exact ⟨S, ZFSet.mem_sep.mpr ⟨hS.mem_left, hs⟩, hS⟩) r hr'
  obtain ⟨haZ, haN⟩ := ZFSet.mem_inter.mp ha
  obtain ⟨haP, has⟩ := ZFSet.mem_sep.mp haZ
  obtain ⟨X, -, i, hiw, hi, hiD, hXa⟩ := choice_below hθ hr hw hn hP hl hit hD ht haN haP
  obtain ⟨b, hb, hab, hbD⟩ := (has i hiw).resolve_right
    fun h ↦ h X hXa.mem_left hXa hiD
  obtain ⟨s, hs, hsr, hsa⟩ := hca
  exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, i, hi, hbD⟩, s, hs, hsr, hsa.trans hab⟩

end TopologyByExample.Forcing.IndexedRows

namespace TopologyByExample.Forcing.RowHitting

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- A poset with conditions meeting countably many traces is row preserving. -/
theorem MeetsTraces.rowPreserving (h : MeetsTraces V Q) : RowPreserving V Q :=
  .of_indexed (IndexedRows.rowPreserving_of_meetsTraces h)

/-- Row preserving posets are proper. -/
theorem RowPreserving.isProperIn (h : RowPreserving V Q) : IsProperIn V Q := by
  intro θ hθ hr h1 hp N hn hP hl T hT hTN
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hwN := elemSubmodel_omega_mem hθ hr hw hn.2.2 ⟨_, hP⟩
  have he := LaverHitting.reflect_relation hθ hr hw hn.2.2 hwN hwN
    (P := fun a _ ↦ a = a) (Delta0Pred.eq nonempty 0 0).toDefinable
    (PureDelta0.eq 1 1).toPureFormula (ρ := fun _ ↦ Q.P) (fun _ ↦ hP) fun _ _ _ _ ↦ Iff.rfl
  obtain ⟨S, hS, hg, -⟩ := h _ hθ hr h1 hp hn hP hl he
    ⟨fun _ h ↦ h, fun m hm ↦ ⟨m, hm, ZFSet.mem_pairSep.mpr ⟨m, hm, m, hm, rfl, rfl⟩⟩⟩
    omega_mem (fun W _ hW ↦ by
      obtain ⟨i, hi, -⟩ := hW.2 ∅ ZFSet.omega_zero
      exact ⟨i, hi, hW.1 hi⟩) hTN hT
  exact ⟨S, hS.mem_left, hS, hg⟩

end TopologyByExample.Forcing.RowHitting
