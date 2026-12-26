/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.MartinAxiom
public import TopologyByExample.Forcing.LaverHitting.Names
public import TopologyByExample.Forcing.PPoint.LimitGeneric
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Reading a table in the generic submodel

A table from the elementary submodel gives a name there by taking checked indices paired with the
witnessing conditions. The positive table of a name for an initial stage of an iteration decides
the name at all later stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open TransitiveModel ZFFormula PPointLimit

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {θ N D : ZFSet.{u}}

/-- A table in the elementary submodel gives a name for the set of its indices. -/
theorem table_name (hm : Model M.carrier θ N) (hP : Q.P ∈ N)
    (hD : D ∈ N) :
    ∃ σ ∈ N, ∀ z, z ∈ σ ↔
      ∃ p ∈ Q.P, ∃ i ∈ ZFSet.omega, ZFSet.pair p i ∈ D ∧ z = ZFSet.pair (check ∅ i) p := by
  let V := heredCardLtIn M.carrier θ
  have ht := heredCardLtIn_isTransitive hm.mem hm.regular.1
  have he := hm.elem.2.2
  have hw := elemSubmodel_omega_mem hm.mem hm.regular hm.omega he ⟨_, hP⟩
  have hz := elemSubmodel_empty_mem hm.mem hm.regular hm.omega he ⟨_, hP⟩
  obtain ⟨C, hc, hC⟩ := exists_checkImage_mem_heredCardLtIn hm.mem hm.regular hm.omega (he.1 hw)
  let R (c p : ZFSet.{u}) := ∃ i ∈ ZFSet.omega, ZFSet.pair p i ∈ D ∧ c = check ∅ i
  let σ := ZFSet.pairSep R C Q.P
  have hd : Definable2 M.carrier R := DefinablePred.bex_const M.model.trans omega_mem
    ((Delta0Pred.pair_mem_const M.model.trans nonempty (hm.trans hD) 2 0).toDefinable.and
      ((definable2_check (empty_mem M.carrier)).reindex (fun | 0 => 0 | _ => 1)))
  have hσ : σ ∈ V := by
    have hc' := ((mem_heredCardLtIn hm.mem hm.regular.1).mp hc).1
    refine subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 (pairSep_mem hd hc' Q.P_mem)
      (prod_mem_heredCardLtIn hm.mem hm.regular hm.omega hc (he.1 hP)) ?_
    intro z h
    obtain ⟨c, hc', p, hp, rfl, _⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨hc', hp⟩
  have hiff (z) : z ∈ σ ↔ ∃ p ∈ Q.P, ∃ i ∈ ZFSet.omega, ZFSet.pair p i ∈ D ∧
      z = ZFSet.pair (check ∅ i) p := by
    constructor
    · intro h
      obtain ⟨c, _, p, hp, rfl, i, hi, hd', rfl⟩ := ZFSet.mem_pairSep.mp h
      exact ⟨p, hp, i, hi, hd', rfl⟩
    rintro ⟨p, hp, i, hi, hd', rfl⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, (hC _).mpr ⟨i, hi, rfl⟩, p, hp, rfl, i, hi, hd', rfl⟩
  refine ⟨σ, ?_, hiff⟩
  let ρ : ℕ → ZFSet.{u} := fun | 0 => Q.P | 1 => ZFSet.omega | 2 => D | _ => ∅
  have hρ (j) : ρ j ∈ N := by rcases j with _ | _ | _ | _ <;> assumption
  obtain ⟨φ, hφ⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (PureFormula.bex 2 (PureFormula.bex 4 ((PureDelta0.pair_mem 1 0 6).toPureFormula.and
      (PureFormula.ex (((pureFormula_isCheck.reindex (fun | 0 => 8 | 1 => 1 | _ => 0))).and
        (PureDelta0.isPair 0 2 3).toPureFormula))))))
  refine elemSubmodel_mem_of_unique_def he (φ := φ) hρ hσ fun X hx ↦ ?_
  rw [hφ {z | z ∈ V} (fun _ _ hu hv ↦ ht _ hu hv) _ (fun j ↦ by
    cases j with
    | zero => exact hx
    | succ j => exact he.1 (hρ j))]
  have heq (z) : (∃ p ∈ Q.P, ∃ i ∈ ZFSet.omega, ZFSet.pair p i ∈ D ∧
      ∃ c ∈ V, (∃ f ∈ V, IsCheckApprox ∅ f ∧ i ∈ dom f ∧ ZFSet.pair i c ∈ f) ∧
        z = ZFSet.pair c p) ↔ z ∈ σ := by
    rw [hiff]
    constructor
    · rintro ⟨p, hp, i, hi, hd', c, _, ⟨f, _, hf, hi', hic⟩, rfl⟩
      have hce := (apply_eq_of_mem hf.1 hic).symm.trans (hf.apply_eq hi')
      exact ⟨p, hp, i, hi, hd', by rw [hce]⟩
    rintro ⟨p, hp, i, hi, hd', rfl⟩
    have hi' := ht _ (he.1 hw) hi
    exact ⟨p, hp, i, hi, hd', _, check_mem_heredCardLtIn hm.mem hm.regular hm.omega
      (he.1 hz) hi', exists_checkApprox_mem_heredCardLtIn hm.mem hm.regular hm.omega
        (he.1 hz) hi', rfl⟩
  constructor
  · intro h
    exact ZFSet.ext fun z ↦
      ⟨fun h' ↦ (heq z).mp ((h z (ht _ hx h')).mp h'),
        fun h' ↦ (h z (ht _ hσ h')).mpr ((heq z).mpr h')⟩
  rintro rfl z _
  exact (heq z).symm

/-- Witnesses for two tables at the same index. -/
@[expose] def Joint {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
    (D X v : ZFSet.{u}) : Prop :=
  ∃ a ∈ P.P, ∃ b ∈ P.P, ∃ i ∈ ZFSet.omega, P.Le v a ∧ P.Le v b ∧
    ZFSet.pair a i ∈ D ∧ ZFSet.pair b i ∈ X

variable {X τ q : ZFSet.{u}}

/-- X gives the membership decisions for τ when read in a generic extension. -/
@[expose] def Reads (Q : ForcingPoset M.carrier) (X τ : ZFSet.{u}) :=
  ∀ G : Set ZFSet.{u}, IsGeneric Q G → ∀ i ∈ ZFSet.omega,
    i ∈ val G τ ↔ ∃ b ∈ G, ZFSet.pair b i ∈ X

/-- The conditions which are witnesses for two tables form a definable class. -/
theorem definable_joint {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
    (hd : D ∈ V) (hx : X ∈ V) : Definable1 V (Joint P D X) := by
  have ht := trans (M := V)
  have he := nonempty (M := V)
  exact (Delta0Pred.bex_const ht P.P_mem (Delta0Pred.bex_const ht P.P_mem
    (Delta0Pred.bex_const ht omega_mem ((P.delta0_le 3 2).and ((P.delta0_le 3 1).and
      ((Delta0Pred.pair_mem_const ht he hd 2 0).and
        (Delta0Pred.pair_mem_const ht he hx 1 0))))))).toDefinable

section Later

variable {κ k l : ZFSet.{u}} {S : CSIterSpec M κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}

/-- The positive table of a name for an initial stage decides the name at the later stages. -/
theorem reads_later (hkl : k ⊆ l) (ht : τ ∈ M.carrier) (hn : IsName (P S hk).P τ) :
    Reads (P S hl) (positive (P S hk) τ) τ := by
  intro G hg i hi
  let K := {p | p ∈ (P S hk).P ∧ p ∈ G}
  have hg' := csIter_generic_restrict S hk hl hkl hg
  have he : {p | p ∈ G ∧ p ∈ (P S hk).P} = K := by ext; exact and_comm
  rw [val_eq_of_inter_eq he hn, truth_positive hg' ht hn hi]
  exact exists_congr fun b ↦ ⟨fun h ↦ ⟨h.1.2, h.2⟩, fun h ↦
    ⟨⟨(pair_positive.mp h.2).1, h.1⟩, h.2⟩⟩

/-- A name for an initial stage is a name for the later stages. -/
theorem name_later (hkl : k ⊆ l) {τ : ZFSet.{u}} (hn : IsName (P S hk).P τ) :
    IsName (P S hl).P τ := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, p, rfl, hp, hs⟩ := isName_iff.mp hn z hz
  exact ⟨σ, p, rfl, (lift_le hl hkl ((P S hk).le_refl _ hp)).mem_left, name_later hkl hs⟩
termination_by τ.rank
decreasing_by exact rank_lt_of_mem_dom (mem_dom.mpr ⟨_, hz⟩)

end Later

end TopologyByExample.Forcing.LaverHitting
