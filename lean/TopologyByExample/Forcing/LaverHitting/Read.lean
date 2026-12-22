/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Names
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Reading a table in the generic submodel

A table from the elementary submodel gives a name there by taking checked
indices paired with the witnessing conditions. Unbounded tables are read
as infinite sets of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open TransitiveModel ZFFormula PPointLimit

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {θ N D : ZFSet.{u}}

private theorem table_name (hm : Model M.carrier θ N) (hP : Q.P ∈ N)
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

theorem table_read (hm : Model M.carrier θ N) (hP : Q.P ∈ N) (ho : Q.one = ∅)
    (hD : D ∈ N) (hu : UnboundedTable Q D) {G : Set ZFSet.{u}} (hg : IsGeneric Q G) :
    ∃ A ∈ genericSubmodel Q N G, IsInfiniteSubOmega A ∧
      ∀ i ∈ A, ∃ p ∈ G, ZFSet.pair p i ∈ D := by
  obtain ⟨σ, hσ, he⟩ := table_name (Q := Q) hm hP hD
  have hz : (∅ : ZFSet.{u}) ∈ G := ho ▸ hg.one_mem
  have hn : IsName Q.P σ := by
    refine isName_iff.mpr fun z h ↦ ?_
    obtain ⟨p, hp, i, _, _, rfl⟩ := (he _).mp h
    exact ⟨_, p, rfl, hp, isName_check (ho ▸ Q.one_mem_P) _⟩
  have hread (i) (hi : i ∈ val G σ) :
      i ∈ ZFSet.omega ∧ ∃ p ∈ G, ZFSet.pair p i ∈ D := by
    obtain ⟨c, p, hc, hp, rfl⟩ := mem_val.mp hi
    obtain ⟨r, _, j, hj, hd, heq⟩ := (he _).mp hc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    rw [val_check hz]
    exact ⟨hj, _, hp, hd⟩
  refine ⟨_, (mem_genericSubmodel_iff Q hg.one_mem).mpr ⟨σ, hσ, hn, rfl⟩,
    ⟨fun _ hi ↦ (hread _ hi).1, fun m hm' ↦ ?_⟩, fun _ hi ↦ (hread _ hi).2⟩
  let W := ZFSet.sep (fun i ↦ m ∈ i) ZFSet.omega
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hW : W ∈ M.carrier := sep_mem_of_definable
    (((Delta0Pred.mem nonempty 0 1).spec (M.model.trans hw hm')).toDefinable.of_iff
      fun _ _ ↦ Iff.rfl) hw
  have hd : Q.IsDense (choices Q D W) := by
    intro r hr
    obtain ⟨i, hi, hmi, p, hp, hpr, hpi⟩ := hu r hr m hm'
    exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, i, ZFSet.mem_sep.mpr ⟨hi, hmi⟩, hpi⟩, hpr⟩
  obtain ⟨p, hp, hc⟩ := hg.meets_dense _ (choices_mem Q (hm.trans hD) hW) hd
  obtain ⟨hp', i, hi, hpi⟩ := ZFSet.mem_sep.mp hc
  obtain ⟨hi', hmi⟩ := ZFSet.mem_sep.mp hi
  exact ⟨i, mem_val.mpr ⟨_, p, (he _).mpr ⟨p, hp', i, hi', hpi, rfl⟩, hp, val_check hz _⟩, hmi⟩

/-- Witnesses for two tables at the same index. -/
@[expose] def Joint {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
    (D X v : ZFSet.{u}) : Prop :=
  ∃ a ∈ P.P, ∃ b ∈ P.P, ∃ i ∈ ZFSet.omega, P.Le v a ∧ P.Le v b ∧
    ZFSet.pair a i ∈ D ∧ ZFSet.pair b i ∈ X

/-- All unbounded tables in N can be met together with X densely below q. -/
@[expose] def Guard {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
    (N X q : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, UnboundedTable P D → ∀ r ∈ P.P, P.Le r q →
    ∃ v ∈ P.P, P.Le v r ∧ Joint P D X v

variable {X τ q : ZFSet.{u}}

/-- X gives the membership decisions for τ when read in a generic extension. -/
@[expose] def Reads (Q : ForcingPoset M.carrier) (X τ : ZFSet.{u}) :=
  ∀ G : Set ZFSet.{u}, IsGeneric Q G → ∀ i ∈ ZFSet.omega,
    i ∈ val G τ ↔ ∃ b ∈ G, ZFSet.pair b i ∈ X

theorem HitAt.guard (h : HitAt M Q N τ q) (hm : Model M.carrier θ N)
    (hP : Q.P ∈ N) (ho : Q.one = ∅) (hx : Reads Q X τ) : Guard Q N X q := by
  intro D hd hu r hr hrq
  obtain ⟨G, hg, hrg⟩ := exists_generic M Q hr
  obtain ⟨A, ha, hai, hread⟩ := table_read hm hP ho hd hu hg
  obtain ⟨i, hi, hi'⟩ := h G hg (hg.upward hrg hrq.mem_right hrq) A ha hai
  obtain ⟨a, hag, hda⟩ := hread i hi
  obtain ⟨b, hbg, hxb⟩ := (hx G hg i (hai.1 hi)).mp hi'
  obtain ⟨w, hw, hwa, hwb⟩ := hg.directed hag hbg
  obtain ⟨v, hv, hvw, hvr⟩ := hg.directed hw hrg
  exact ⟨v, hg.subset hv, hvr, a, hg.subset hag, b, hg.subset hbg, i, hai.1 hi,
    hvw.trans hwa, hvw.trans hwb, hda, hxb⟩

theorem definable_joint {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
    (hd : D ∈ V) (hx : X ∈ V) : Definable1 V (Joint P D X) := by
  have ht := trans (M := V)
  have he := nonempty (M := V)
  exact (Delta0Pred.bex_const ht P.P_mem (Delta0Pred.bex_const ht P.P_mem
    (Delta0Pred.bex_const ht omega_mem ((P.delta0_le 3 2).and ((P.delta0_le 3 1).and
      ((Delta0Pred.pair_mem_const ht he hd 2 0).and
        (Delta0Pred.pair_mem_const ht he hx 1 0))))))).toDefinable

theorem Guard.hitAt (h : Guard Q N X q) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ)
    (hP : Q.P ∈ N) (hl : Q.le ∈ N) (ho : Q.one = ∅)
    (hX : X ∈ M.carrier) (hx : Reads Q X τ) : HitAt M Q N τ q := by
  have ho' : Q.one ∈ N := ho.symm ▸
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩
  intro G hg hq
  refine hits_of_tables hg hm.mem hm.regular hm.omega hm.elem.2.2 hpow hP hl ho'
    (fun D hd hu ↦ ?_)
  obtain ⟨v, hv, ⟨a, ha, b, hb, i, hi, hva, hvb, hda, hxb⟩, -⟩ :=
    hg.meets_definable_denseBelow hq (definable_joint Q (hm.trans hd) hX) (h D hd hu)
  exact ⟨a, hg.upward hv ha hva, i, (hx G hg i hi).mpr ⟨b, hg.upward hv hb hvb, hxb⟩, hda⟩

end TopologyByExample.Forcing.LaverHitting
