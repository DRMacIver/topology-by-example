/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# Isomorphic elementary submodels

Assume CH and let `S₀` be a countable nonempty subset of `H(θ)`, where `ω₂ ⊆ H(θ)`. There are
`i < j < ω₂` and two countable elementary submodels of `H(θ)` which contain `S₀`, the first with `i`
and the second with `j` as a member, and an isomorphism which maps `i` to `j` and fixes their common
part.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ChainConditions

/-- `(ξ, b)` realizes the diagram `(e_C, D, E)` above `α`, where `b : W3 ↠ Nmap(ξ)` places `ξ` at
`(0, 0)` and `e_C(n)` at `(2, n)`, and every ordinal in `Nmap(ξ) ∩ ξ` appears in `ran e_C`. -/
private def IsoWitness (Nmap H PH W3 eC D E α ξ b : ZFSet.{u}) : Prop :=
  α ⊆ ξ ∧
  ∃ N ∈ PH, ZFSet.pair ξ N ∈ Nmap ∧
    (∀ x ∈ N, ∃ p ∈ W3, ZFSet.pair p x ∈ b) ∧
    (∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b → x ∈ N) ∧
    ZFSet.pair (ZFSet.pair (zfNat.{u} 0) ∅) ξ ∈ b ∧
    (∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ H, ZFSet.pair n x ∈ eC →
      ZFSet.pair (ZFSet.pair (zfNat.{u} 2) n) x ∈ b) ∧
    (∀ x ∈ N, x ∈ ξ → ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ eC) ∧
    (∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
      (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y))

private theorem pureDelta0_isoWitness :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=ξ, 1=b, 2=eC, 3=D, 4=E, 5=α, 6=Nmap, 7=H, 8=PH, 9=W3, 10=ω, 11=(0,0), 12=2`
      (∀ x ∈ ρ 5, x ∈ ρ 0) ∧
      ∃ N ∈ ρ 8, ZFSet.pair (ρ 0) N ∈ ρ 6 ∧
        (∀ x ∈ N, ∃ p ∈ ρ 9, ZFSet.pair p x ∈ ρ 1) ∧
        (∀ p ∈ ρ 9, ∀ x ∈ ρ 7, ZFSet.pair p x ∈ ρ 1 → x ∈ N) ∧
        ZFSet.pair (ρ 11) (ρ 0) ∈ ρ 1 ∧
        (∀ n ∈ ρ 10, ∀ x ∈ ρ 7, ZFSet.pair n x ∈ ρ 2 →
          ∃ p ∈ ρ 9, p = ZFSet.pair (ρ 12) n ∧ ZFSet.pair p x ∈ ρ 1) ∧
        (∀ x ∈ N, x ∈ ρ 0 → ∃ n ∈ ρ 10, ZFSet.pair n x ∈ ρ 2) ∧
        (∀ p ∈ ρ 9, ∀ q ∈ ρ 9, ∀ x ∈ ρ 7, ∀ y ∈ ρ 7,
          ZFSet.pair p x ∈ ρ 1 → ZFSet.pair q y ∈ ρ 1 →
          (ZFSet.pair p q ∈ ρ 3 ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ ρ 4 ↔ x = y))) :=
  (PureDelta0.subset 5 0).and
  (PureDelta0.bex 8 ((PureDelta0.pair_mem 1 0 7).and
    ((PureDelta0.ball 0 (PureDelta0.bex 11 (PureDelta0.pair_mem 0 1 4))).and
    ((PureDelta0.ball 10 (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 4).imp
      (PureDelta0.mem 0 2)))).and
    ((PureDelta0.pair_mem 12 1 2).and
    ((PureDelta0.ball 11 (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.bex 12 ((PureDelta0.isPair 16 2 0).and (PureDelta0.pair_mem 0 1 5)))))).and
    ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).imp
      (PureDelta0.bex 12 (PureDelta0.pair_mem 0 1 5)))).and
    (PureDelta0.ball 10 (PureDelta0.ball 11 (PureDelta0.ball 10 (PureDelta0.ball 11
      ((PureDelta0.pair_mem 3 1 6).imp ((PureDelta0.pair_mem 2 0 6).imp
        (((PureDelta0.pair_mem 3 2 8).iff (PureDelta0.mem 1 0)).and
         ((PureDelta0.pair_mem 3 2 9).iff (PureDelta0.eq 1 0))))))))))))))))

/-- The ordinal `β` is closed over `α`: `α ∈ β`, `β` contains the ordinals below `ω₂` in `Nmap(ξ)`
for `ξ ∈ α`, and each diagram `(e_C, D, E)` with `ran e_C ⊆ α ∪ ⋃_{ξ ∈ α} Nmap(ξ)` which is realized
above `α` is realized above `α` by some `ξ' ∈ β`. -/
private def IsoStepCond (w2 Nmap H PH W3 PW3Sq BSp ESp α β : ZFSet.{u}) : Prop :=
  α ∈ β ∧
  (∀ ξ ∈ α, ∀ N ∈ PH, ZFSet.pair ξ N ∈ Nmap → ∀ x ∈ N, x ∈ w2 → x ∈ β) ∧
  (∀ eC ∈ ESp,
    (∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ H, ZFSet.pair n x ∈ eC →
      x ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ PH, ZFSet.pair ξ N ∈ Nmap ∧ x ∈ N) →
    ∀ D ∈ PW3Sq, ∀ E ∈ PW3Sq,
      (∃ ξ ∈ w2, ∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α ξ b) →
      ∃ ξ' ∈ β, ∃ b' ∈ BSp, IsoWitness Nmap H PH W3 eC D E α ξ' b')

private theorem definable2_isoStepCond {M : Set ZFSet.{u}} [TransitiveModel M]
    {Nmap H PH W3 PW3Sq BSp ESp : ZFSet.{u}}
    (hNmapM : Nmap ∈ M) (hHM : H ∈ M) (hPHM : PH ∈ M) (hW3M : W3 ∈ M)
    (hPW3SqM : PW3Sq ∈ M) (hBSpM : BSp ∈ M) (hESpM : ESp ∈ M)
    (hW3Pairs : ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat.{u} 2) n ∈ W3) :
    Definable2 M (IsoStepCond (aleph2In M) Nmap H PH W3 PW3Sq BSp ESp) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have h00M : ZFSet.pair (zfNat.{u} 0) ∅ ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hWRaw := pureDelta0_isoWitness.{u}
  -- `0=α, 1=β, 2=ω₂, 3=Nmap, 4=H, 5=PH, 6=W3, 7=PW3Sq, 8=BSp, 9=ESp, 10=ω, 11=(0,0), 12=2`
  let shiftW : ℕ → ℕ
    | 0 => 1 | 1 => 0 | 2 => 4 | 3 => 3 | 4 => 2 | 5 => 5 | 6 => 8 | 7 => 9
    | 8 => 10 | 9 => 11 | 10 => 15 | 11 => 16 | _ => 17
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ∈ ρ 1 ∧
      (∀ ξ ∈ ρ 0, ∀ N ∈ ρ 5, ZFSet.pair ξ N ∈ ρ 3 → ∀ x ∈ N, x ∈ ρ 2 → x ∈ ρ 1) ∧
      (∀ eC ∈ ρ 9,
        (∀ n ∈ ρ 10, ∀ x ∈ ρ 4, ZFSet.pair n x ∈ eC →
          x ∈ ρ 0 ∨ ∃ ξ ∈ ρ 0, ∃ N ∈ ρ 5, ZFSet.pair ξ N ∈ ρ 3 ∧ x ∈ N) →
        ∀ D ∈ ρ 7, ∀ E ∈ ρ 7,
          (∃ ξ ∈ ρ 2, ∃ b ∈ ρ 8,
            (∀ x ∈ ρ 0, x ∈ ξ) ∧
            ∃ N ∈ ρ 5, ZFSet.pair ξ N ∈ ρ 3 ∧
              (∀ x ∈ N, ∃ p ∈ ρ 6, ZFSet.pair p x ∈ b) ∧
              (∀ p ∈ ρ 6, ∀ x ∈ ρ 4, ZFSet.pair p x ∈ b → x ∈ N) ∧
              ZFSet.pair (ρ 11) ξ ∈ b ∧
              (∀ n ∈ ρ 10, ∀ x ∈ ρ 4, ZFSet.pair n x ∈ eC →
                ∃ p ∈ ρ 6, p = ZFSet.pair (ρ 12) n ∧ ZFSet.pair p x ∈ b) ∧
              (∀ x ∈ N, x ∈ ξ → ∃ n ∈ ρ 10, ZFSet.pair n x ∈ eC) ∧
              (∀ p ∈ ρ 6, ∀ q ∈ ρ 6, ∀ x ∈ ρ 4, ∀ y ∈ ρ 4,
                ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
                (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y))) →
          ∃ ξ' ∈ ρ 1, ∃ b' ∈ ρ 8,
            (∀ x ∈ ρ 0, x ∈ ξ') ∧
            ∃ N ∈ ρ 5, ZFSet.pair ξ' N ∈ ρ 3 ∧
              (∀ x ∈ N, ∃ p ∈ ρ 6, ZFSet.pair p x ∈ b') ∧
              (∀ p ∈ ρ 6, ∀ x ∈ ρ 4, ZFSet.pair p x ∈ b' → x ∈ N) ∧
              ZFSet.pair (ρ 11) ξ' ∈ b' ∧
              (∀ n ∈ ρ 10, ∀ x ∈ ρ 4, ZFSet.pair n x ∈ eC →
                ∃ p ∈ ρ 6, p = ZFSet.pair (ρ 12) n ∧ ZFSet.pair p x ∈ b') ∧
              (∀ x ∈ N, x ∈ ξ' → ∃ n ∈ ρ 10, ZFSet.pair n x ∈ eC) ∧
              (∀ p ∈ ρ 6, ∀ q ∈ ρ 6, ∀ x ∈ ρ 4, ∀ y ∈ ρ 4,
                ZFSet.pair p x ∈ b' → ZFSet.pair q y ∈ b' →
                (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y)))) :=
    (PureDelta0.mem 0 1).and
    ((PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.ball 0 ((PureDelta0.mem 0 5).imp (PureDelta0.mem 0 4)))))).and
    (PureDelta0.ball 9
      ((PureDelta0.ball 11 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 2).imp
        ((PureDelta0.mem 0 3).or
          (PureDelta0.bex 3 (PureDelta0.bex 9 ((PureDelta0.pair_mem 1 0 8).and
            (PureDelta0.mem 2 0)))))))).imp
      (PureDelta0.ball 8 (PureDelta0.ball 9
        ((PureDelta0.bex 5 (PureDelta0.bex 12 (hWRaw.reindex shiftW))).imp
         (PureDelta0.bex 4 (PureDelta0.bex 12 (hWRaw.reindex shiftW)))))))))
  refine (hRaw.toDefinable2
    [aleph2In M, Nmap, H, PH, W3, PW3Sq, BSp, ESp, ZFSet.omega.{u},
      ZFSet.pair (zfNat.{u} 0) ∅, zfNat.{u} 2] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
        assumption).of_iff fun ρ _ => ?_
  simp only [IsoStepCond, IsoWitness, envCons_zero, envCons_succ, envOfList,
    List.getD_cons_zero, List.getD_cons_succ]
  have hWitIff : ∀ eC D E ξ b : ZFSet.{u},
      ((∀ x ∈ ρ 0, x ∈ ξ) ∧
        ∃ N ∈ PH, ZFSet.pair ξ N ∈ Nmap ∧
          (∀ x ∈ N, ∃ p ∈ W3, ZFSet.pair p x ∈ b) ∧
          (∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b → x ∈ N) ∧
          ZFSet.pair (ZFSet.pair (zfNat.{u} 0) ∅) ξ ∈ b ∧
          (∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ H, ZFSet.pair n x ∈ eC →
            ∃ p ∈ W3, p = ZFSet.pair (zfNat.{u} 2) n ∧ ZFSet.pair p x ∈ b) ∧
          (∀ x ∈ N, x ∈ ξ → ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ eC) ∧
          (∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
            (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y))) ↔
      ((ρ 0 ⊆ ξ) ∧
        ∃ N ∈ PH, ZFSet.pair ξ N ∈ Nmap ∧
          (∀ x ∈ N, ∃ p ∈ W3, ZFSet.pair p x ∈ b) ∧
          (∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b → x ∈ N) ∧
          ZFSet.pair (ZFSet.pair (zfNat.{u} 0) ∅) ξ ∈ b ∧
          (∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ H, ZFSet.pair n x ∈ eC →
            ZFSet.pair (ZFSet.pair (zfNat.{u} 2) n) x ∈ b) ∧
          (∀ x ∈ N, x ∈ ξ → ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ eC) ∧
          (∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
            (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y))) := by
    intro eC D E ξ b
    refine and_congr Iff.rfl (exists_congr fun N => and_congr_right fun _ =>
      and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => and_congr ?_ Iff.rfl)
    refine forall_congr' fun n => imp_congr_right fun hn => forall_congr' fun x =>
      imp_congr_right fun _ => imp_congr_right fun _ =>
      ⟨fun ⟨p, _, hp, hpx⟩ => hp ▸ hpx,
        fun hpx => ⟨ZFSet.pair (zfNat 2) n, hW3Pairs n hn, rfl, hpx⟩⟩
  refine and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun eC =>
    imp_congr_right fun _ => imp_congr_right fun _ => forall_congr' fun D =>
    imp_congr_right fun _ => forall_congr' fun E => imp_congr_right fun _ =>
    imp_congr (exists_congr fun ξ => and_congr_right fun _ => exists_congr fun b =>
      and_congr_right fun _ => hWitIff eC D E ξ b)
      (exists_congr fun ξ' => and_congr_right fun _ => exists_congr fun b' =>
      and_congr_right fun _ => hWitIff eC D E ξ' b')

/-- Definability of `∃ b ∈ BSp, IsoWitness ... α ξ b` in `(ξ, eC, D, E)`. -/
private theorem isoStep_witness_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {Nmap H PH W3 BSp α : ZFSet.{u}} (hNmapM : Nmap ∈ M) (hHM : H ∈ M) (hPHM : PH ∈ M)
    (hW3M : W3 ∈ M) (hBSpM : BSp ∈ M) (hαM : α ∈ M)
    (hW3Pairs : ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat.{u} 2) n ∈ W3) :
    DefinablePred M (fun ρ =>
      ∃ b ∈ BSp, IsoWitness Nmap H PH W3 (ρ 1) (ρ 2) (ρ 3) α (ρ 0) b) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h00M : ZFSet.pair (zfNat.{u} 0) ∅ ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  let sh : ℕ → ℕ
    | 0 => 1 | 1 => 0 | 2 => 2 | 3 => 3 | 4 => 4 | 5 => 6 | 6 => 7
    | 7 => 8 | 8 => 9 | 9 => 10 | 10 => 11 | 11 => 12 | _ => 13
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ b ∈ ρ 4,
        (∀ x ∈ ρ 5, x ∈ ρ 0) ∧
        ∃ N ∈ ρ 8, ZFSet.pair (ρ 0) N ∈ ρ 6 ∧
          (∀ x ∈ N, ∃ p ∈ ρ 9, ZFSet.pair p x ∈ b) ∧
          (∀ p ∈ ρ 9, ∀ x ∈ ρ 7, ZFSet.pair p x ∈ b → x ∈ N) ∧
          ZFSet.pair (ρ 11) (ρ 0) ∈ b ∧
          (∀ n ∈ ρ 10, ∀ x ∈ ρ 7, ZFSet.pair n x ∈ ρ 1 →
            ∃ p ∈ ρ 9, p = ZFSet.pair (ρ 12) n ∧ ZFSet.pair p x ∈ b) ∧
          (∀ x ∈ N, x ∈ ρ 0 → ∃ n ∈ ρ 10, ZFSet.pair n x ∈ ρ 1) ∧
          (∀ p ∈ ρ 9, ∀ q ∈ ρ 9, ∀ x ∈ ρ 7, ∀ y ∈ ρ 7,
            ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
            (ZFSet.pair p q ∈ ρ 2 ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ ρ 3 ↔ x = y))) :=
    PureDelta0.bex 4 (pureDelta0_isoWitness.{u}.reindex sh)
  let rot : ℕ → ℕ
    | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 0 | n => n
  have hP4 : DefinablePred M (fun ρ =>
      ∃ b ∈ BSp,
        (∀ x ∈ α, x ∈ ρ 0) ∧
        ∃ N ∈ PH, ZFSet.pair (ρ 0) N ∈ Nmap ∧
          (∀ x ∈ N, ∃ p ∈ W3, ZFSet.pair p x ∈ b) ∧
          (∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b → x ∈ N) ∧
          ZFSet.pair (ZFSet.pair (zfNat.{u} 0) ∅) (ρ 0) ∈ b ∧
          (∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ H, ZFSet.pair n x ∈ ρ 1 →
            ∃ p ∈ W3, p = ZFSet.pair (zfNat.{u} 2) n ∧ ZFSet.pair p x ∈ b) ∧
          (∀ x ∈ N, x ∈ ρ 0 → ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ ρ 1) ∧
          (∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
            (ZFSet.pair p q ∈ ρ 2 ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ ρ 3 ↔ x = y))) := by
    have h0 := hRaw.toDefinablePred (M := M)
    have h1 := (h0.reindex rot).spec hBSpM
    have h2 := (h1.reindex rot).spec hαM
    have h3 := (h2.reindex rot).spec hNmapM
    have h4 := (h3.reindex rot).spec hHM
    have h5 := (h4.reindex rot).spec hPHM
    have h6 := (h5.reindex rot).spec hW3M
    have h7 := (h6.reindex rot).spec hW
    have h8 := (h7.reindex rot).spec h00M
    have h9 := (h8.reindex rot).spec hTwoM
    exact h9.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, rot]
  refine hP4.of_iff fun ρ _ => ?_
  refine exists_congr fun b => and_congr_right fun _ => and_congr Iff.rfl
    (exists_congr fun N => and_congr_right fun _ => and_congr_right fun _ =>
    and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
    and_congr ?_ Iff.rfl)
  refine forall_congr' fun n => imp_congr_right fun hn => forall_congr' fun x =>
    imp_congr_right fun _ => imp_congr_right fun _ =>
    ⟨fun ⟨p, _, hp, hpx⟩ => hp ▸ hpx,
      fun hpx => ⟨ZFSet.pair (zfNat 2) n, hW3Pairs n hn, rfl, hpx⟩⟩

/-- `Uα := α ∪ ⋃_{ξ ∈ α} apply Nmap ξ` has size `≤ ℵ₁`. -/
private theorem isoStep_Uα_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    {H Nmap α : ZFSet.{u}} (hHM : H ∈ M) (hNmapM : Nmap ∈ M)
    (hNmapFunc : ZFSet.IsFunc (aleph2In M) (TransitiveModel.powersetIn M H) Nmap)
    (hNCnt : ∀ ξ ∈ aleph2In M, IsCountableIn M (apply Nmap ξ)) (hα2 : α ∈ aleph2In M) :
    HasInjectionIn M (α ∪ ZFSet.sUnion (ran (restrict Nmap α))) (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hαM : α ∈ M := hTrans h2M hα2
  have hPHM : TransitiveModel.powersetIn M H ∈ M := TransitiveModel.powersetIn_mem hHM
  let Nrestr := restrict Nmap α
  have hNrM : Nrestr ∈ M := restrict_mem hNmapM hαM
  let S := ZFSet.sUnion (ran Nrestr)
  have hSM : S ∈ M := TransitiveModel.sUnion_mem (ran_mem hNrM)
  have hUαM : α ∪ S ∈ M := TransitiveModel.union_mem hαM hSM
  have hαInj1 : HasInjectionIn M α (aleph1In M) := hasInjectionIn_of_mem_cardSuccIn h1M hα2
  have hNrFn : IsFunction Nrestr := isFunction_restrict (isFunction_of_isFunc hNmapFunc)
  have hNrDom : dom Nrestr = α := ZFSet.ext fun ξ => by
    rw [dom_restrict, dom_eq_of_isFunc hNmapFunc, ZFSet.mem_inter]
    exact ⟨fun h => h.2, fun h => ⟨isOrdinal_aleph2In.isTransitive _ hα2 h, h⟩⟩
  have hSunInj1 : HasInjectionIn M S (aleph1In M) := by
    refine hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) hαM hαInj1 hNrM hNrFn hNrDom fun ξ hξα => ?_
    have hApp : apply Nrestr ξ = apply Nmap ξ := apply_eq_of_mem hNrFn
      (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hNmapFunc)
        (dom_eq_of_isFunc hNmapFunc ▸ isOrdinal_aleph2In.isTransitive _ hα2 hξα), hξα⟩)
    rw [hApp]
    exact hasInjectionIn_trans (hTrans hPHM (apply_mem_codomain hNmapFunc
      (isOrdinal_aleph2In.isTransitive _ hα2 hξα))) hW h1M
      (hNCnt ξ (isOrdinal_aleph2In.isTransitive _ hα2 hξα))
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
  let U2 : ZFSet.{u} := {α, S}
  have hU2M : U2 ∈ M := TransitiveModel.upair_mem hαM hSM
  have hU2Sub : α ∪ S ⊆ ZFSet.sUnion U2 := fun x hx =>
    (ZFSet.mem_union.mp hx).elim
      (fun h => ZFSet.mem_sUnion.mpr ⟨α, ZFSet.mem_pair.mpr (Or.inl rfl), h⟩)
      (fun h => ZFSet.mem_sUnion.mpr ⟨S, ZFSet.mem_pair.mpr (Or.inr rfl), h⟩)
  let idU2 := ZFSet.sep (fun p => ∃ x ∈ U2, p = ZFSet.pair x x) (ZFSet.prod U2 U2)
  have hId : ZFSet.IsFunc U2 U2 idU2 := by
    refine ⟨ZFSet.sep_subset, fun x hx => ⟨x, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, x, hx, rfl⟩, fun y hy => ?_⟩⟩
    obtain ⟨_, z, _, hEq⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
  have hIdM : idU2 ∈ M :=
    TransitiveModel.sep_mem_of_definable
      (((PureDelta0.bex 1 (PureDelta0.isPair 0 0 1)).toDefinable1 [U2] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hU2M).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hU2M hU2M)
  have hSUnionInj : HasInjectionIn M (ZFSet.sUnion U2) (aleph1In M) := by
    have hRanEq : ran idU2 = U2 := by
      ext x; rw [mem_ran]; constructor
      · rintro ⟨a, ha⟩; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset ha)).2
      · intro hx; exact ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, x, hx, rfl⟩⟩
    rw [← hRanEq]
    refine hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) hU2M (hasInjectionIn_trans hU2M hW h1M
        (isCountableIn_upair hαM hSM) (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
      hIdM (isFunction_of_isFunc hId) (dom_eq_of_isFunc hId) fun x hx => ?_
    have hApp : apply idU2 x = x := apply_eq_of_mem (isFunction_of_isFunc hId)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, x, hx, rfl⟩)
    rw [hApp]
    rcases ZFSet.mem_pair.mp hx with rfl | rfl
    · exact hαInj1
    · exact hSunInj1
  exact hasInjectionIn_trans hUαM (TransitiveModel.sUnion_mem hU2M) h1M
    (hasInjectionIn_of_subset hUαM hU2Sub) hSUnionInj

/-- Under `CH`, every `α ∈ ω₂^M` has a closure step `β ∈ ω₂^M` satisfying `IsoStepCond`. -/
private theorem isoStep_exists {M : Set ZFSet.{u}} [TransitiveModel M] (hCH : CHIn M)
    {H Nmap : ZFSet.{u}} (hHM : H ∈ M) (hNmapM : Nmap ∈ M)
    (hNmapFunc : ZFSet.IsFunc (aleph2In M) (TransitiveModel.powersetIn M H) Nmap)
    (hNCnt : ∀ ξ ∈ aleph2In M, IsCountableIn M (apply Nmap ξ))
    {α : ZFSet.{u}} (hα2 : α ∈ aleph2In M) :
    let PH := TransitiveModel.powersetIn M H
    let W3 := ZFSet.prod (zfNat.{u} 3) ZFSet.omega.{u}
    let PW3Sq := TransitiveModel.powersetIn M (ZFSet.prod W3 W3)
    let BSp := TransitiveModel.funsIn M W3 H
    let ESp := TransitiveModel.funsIn M ZFSet.omega.{u} H
    ∃ β ∈ aleph2In M, α ∈ β ∧ IsoStepCond (aleph2In M) Nmap H PH W3 PW3Sq BSp ESp α β := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW2 : ZFSet.omega.{u} ∈ aleph2In M :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
  have h2Reg : IsRegularCardinalIn M (aleph2In M) :=
    (isRegularCardinalIn_cardSuccIn h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)).1
  have h2Lim : IsLimitOrdinal (aleph2In M) := isLimitOrdinal_aleph2In
  have hαM : α ∈ M := hTrans h2M hα2
  let PH := TransitiveModel.powersetIn M H; have hPHM : PH ∈ M := TransitiveModel.powersetIn_mem hHM
  let W3 := ZFSet.prod (zfNat.{u} 3) ZFSet.omega.{u}
  have h3M : zfNat.{u} 3 ∈ M := hTrans hW (zfNat_mem_omega 3)
  have hW3M : W3 ∈ M := TransitiveModel.prod_mem h3M hW
  let W3Sq := ZFSet.prod W3 W3; have hW3SqM : W3Sq ∈ M := TransitiveModel.prod_mem hW3M hW3M
  let PW3Sq := TransitiveModel.powersetIn M W3Sq
  have hPW3SqM : PW3Sq ∈ M := TransitiveModel.powersetIn_mem hW3SqM
  let BSp := TransitiveModel.funsIn M W3 H
  have hBSpM : BSp ∈ M := TransitiveModel.funsIn_mem hW3M hHM
  let ESp := TransitiveModel.funsIn M ZFSet.omega.{u} H
  have hESpM : ESp ∈ M := TransitiveModel.funsIn_mem hW hHM
  let Nrestr := restrict Nmap α
  have hNrM : Nrestr ∈ M := restrict_mem hNmapM hαM
  let Uα := α ∪ ZFSet.sUnion (ran Nrestr)
  have hUαM : Uα ∈ M := TransitiveModel.union_mem hαM (TransitiveModel.sUnion_mem (ran_mem hNrM))
  have hUαInj1 : HasInjectionIn M Uα (aleph1In M) :=
    isoStep_Uα_inj hHM hNmapM hNmapFunc hNCnt hα2
  -- Bound 1: `Uα ∩ ω₂` bounded below `β₁ ∈ ω₂`.
  have hU2M : Uα ∩ aleph2In M ∈ M := TransitiveModel.inter_mem hUαM h2M
  obtain ⟨β₁, hβ₁2, hβ₁Bnd⟩ := exists_bound_lt_of_regular h2M h2Reg hW2 hU2M
    (fun _ hx => (ZFSet.mem_inter.mp hx).2) ⟨aleph1In M, aleph1In_mem_aleph2In,
      hasInjectionIn_trans hU2M hUαM h1M
        (hasInjectionIn_of_subset hU2M fun _ hx => (ZFSet.mem_inter.mp hx).1) hUαInj1⟩
  -- Bound 2: `Fα := funsIn M ω Uα`, `PW3Sq`, and least witnesses `W₂ ⊆ ω₂` have size `≤ ℵ₁`.
  let Fα := TransitiveModel.funsIn M ZFSet.omega.{u} Uα
  have hFαM : Fα ∈ M := TransitiveModel.funsIn_mem hW hUαM
  have hFαInj1 : HasInjectionIn M Fα (aleph1In M) :=
    hasInjectionIn_funsIn_omega_of_inj_aleph1 hCH hUαM hUαInj1
  have hW3Cnt : HasInjectionIn M W3 ZFSet.omega.{u} :=
    hasInjectionIn_trans hW3M (TransitiveModel.prod_mem hW hW) hW
      (hasInjectionIn_prod_map h3M hW hW hW
        (hasInjectionIn_of_subset h3M fun z hz =>
          isOrdinal_omega.isTransitive _ (zfNat_mem_omega 3) hz) (hasInjectionIn_refl hW))
      hasInjectionIn_omega_prod_omega
  have hW3SqCnt : HasInjectionIn M W3Sq ZFSet.omega.{u} :=
    hasInjectionIn_trans hW3SqM (TransitiveModel.prod_mem hW hW) hW
      (hasInjectionIn_prod_map hW3M hW3M hW hW hW3Cnt hW3Cnt) hasInjectionIn_omega_prod_omega
  have hPW3SqInj1 : HasInjectionIn M PW3Sq (aleph1In M) :=
    hasInjectionIn_trans hPW3SqM (TransitiveModel.powersetIn_mem hW) h1M
      (hasInjectionIn_powersetIn_of_hasInjectionIn hW3SqM hW hW3SqCnt) hCH
  let Triples := ZFSet.prod Fα (ZFSet.prod PW3Sq PW3Sq)
  have hTriplesM : Triples ∈ M :=
    TransitiveModel.prod_mem hFαM (TransitiveModel.prod_mem hPW3SqM hPW3SqM)
  have h1Prod1 : HasInjectionIn M (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) :=
    hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  have hTriplesInj1 : HasInjectionIn M Triples (aleph1In M) :=
    hasInjectionIn_trans hTriplesM (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hFαM (TransitiveModel.prod_mem hPW3SqM hPW3SqM) h1M h1M hFαInj1
        (hasInjectionIn_trans (TransitiveModel.prod_mem hPW3SqM hPW3SqM)
          (TransitiveModel.prod_mem h1M h1M) h1M
          (hasInjectionIn_prod_map hPW3SqM hPW3SqM h1M h1M hPW3SqInj1 hPW3SqInj1) h1Prod1))
      h1Prod1
  have hWitDef4 : DefinablePred M (fun ρ =>
      ∃ b ∈ BSp, IsoWitness Nmap H PH W3 (ρ 1) (ρ 2) (ρ 3) α (ρ 0) b) :=
    isoStep_witness_def hNmapM hHM hPHM hW3M hBSpM hαM fun n hn =>
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hn⟩
  -- `W₂`: least `ξ ∈ ω₂` realizing some `(eC, D, E) ∈ Triples`.
  let W₂ := ZFSet.sep (fun ξ => ∃ eC ∈ Fα, ∃ D ∈ PW3Sq, ∃ E ∈ PW3Sq,
    (∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α ξ b) ∧
    ∀ η ∈ ξ, ¬ ∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α η b) (aleph2In M)
  have hW₂M : W₂ ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hFαM (DefinablePred.bex_const hTrans hPW3SqM
      (DefinablePred.bex_const hTrans hPW3SqM
        ((hWitDef4.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
         (DefinablePred.ball hTrans 3
          (hWitDef4.reindex (fun | 0 => 0 | 1 => 3 | 2 => 2 | 3 => 1 | n => n)).not))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) h2M
  have hW₂Inj1 : HasInjectionIn M W₂ (aleph1In M) := by
    let g := ZFSet.sep (fun pr => ∃ t ∈ Triples, ∃ ξ ∈ W₂, pr = ZFSet.pair t ξ ∧
      ∃ eC ∈ Fα, ∃ D ∈ PW3Sq, ∃ E ∈ PW3Sq, t = ZFSet.pair eC (ZFSet.pair D E) ∧
        (∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α ξ b) ∧
        ∀ η ∈ ξ, ¬ ∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α η b) (ZFSet.prod Triples W₂)
    have hNe := TransitiveModel.nonempty (M := M)
    have hgM : g ∈ M := by
      have hD : Definable1 M (fun pr => ∃ t ∈ Triples, ∃ ξ ∈ W₂, pr = ZFSet.pair t ξ ∧
          ∃ eC ∈ Fα, ∃ D ∈ PW3Sq, ∃ E ∈ PW3Sq,
            (∃ u ∈ ZFSet.prod PW3Sq PW3Sq, t = ZFSet.pair eC u ∧ u = ZFSet.pair D E) ∧
            (∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α ξ b) ∧
            ∀ η ∈ ξ, ¬ ∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α η b) :=
        (DefinablePred.bex_const hTrans hTriplesM (DefinablePred.bex_const hTrans hW₂M
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (DefinablePred.bex_const hTrans hFαM (DefinablePred.bex_const hTrans hPW3SqM
              (DefinablePred.bex_const hTrans hPW3SqM
                ((DefinablePred.bex_const hTrans (TransitiveModel.prod_mem hPW3SqM hPW3SqM)
                  ((Delta0Pred.isPair hTrans hNe 3 0 5).and
                    (Delta0Pred.isPair hTrans hNe 2 1 0)).toDefinable).and
                 ((hWitDef4.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
                  (DefinablePred.ball hTrans 3
                    (hWitDef4.reindex
                      (fun | 0 => 0 | 1 => 3 | 2 => 2 | 3 => 1 | n => n)).not))))))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => ?_)
        (TransitiveModel.prod_mem hTriplesM hW₂M)
      refine exists_congr fun t => and_congr_right fun _ => exists_congr fun ξ =>
        and_congr_right fun _ => and_congr_right fun _ => exists_congr fun eC =>
        and_congr_right fun _ => exists_congr fun D => and_congr_right fun hD =>
        exists_congr fun E => and_congr_right fun hE => and_congr
        ⟨fun ⟨u, _, h1, h2⟩ => h2 ▸ h1,
          fun h => ⟨ZFSet.pair D E, ZFSet.pair_mem_prod.mpr ⟨hD, hE⟩, h, rfl⟩⟩ Iff.rfl
    -- `g` is a partial function from `Triples` surjecting onto `W₂`, so `W₂ ↪ Triples ↪ ω₁`!
    let domG := dom g
    have hDomGM : domG ∈ M := dom_mem hgM
    have hgFn : IsFunction g := by
      refine ⟨fun p hp => by
          obtain ⟨_, t, _, ξ, _, rfl, _⟩ := ZFSet.mem_sep.mp hp; exact ⟨t, ξ, rfl⟩,
        fun t ξ₁ ξ₂ h1 h2 => ?_⟩
      obtain ⟨_, _, _, _, hξ₁W, hE1, eC₁, _, D₁, _, E₁, _, ht1, hW1, hMin1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, _, _, _, hξ₂W, hE2, eC₂, _, D₂, _, E₂, _, ht2, hW2, hMin2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      obtain ⟨rfl, hDE⟩ := ZFSet.pair_inj.mp (ht1.symm.trans ht2)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hDE
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem (ZFSet.mem_sep.mp hξ₁W).1)
        (isOrdinal_aleph2In.mem (ZFSet.mem_sep.mp hξ₂W).1) with hlt | heq | hgt
      · exact (hMin2 ξ₁ hlt hW1).elim
      · exact heq
      · exact (hMin1 ξ₂ hgt hW2).elim
    have hW₂Dom : HasInjectionIn M W₂ domG :=
      hasInjectionIn_of_hasSurjectionIn hW₂M hDomGM ⟨g, hgM,
        ⟨fun p hp => by
            obtain ⟨t, ξ, rfl⟩ := hgFn.1 p hp
            exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨ξ, hp⟩,
              (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hp)).2⟩,
          fun t ht => let ⟨ξ, hξ⟩ := mem_dom.mp ht
            ⟨ξ, hξ, fun ξ' hξ' => hgFn.2 t ξ' ξ hξ' hξ⟩⟩,
        fun ξ hξW => by
          obtain ⟨_, eC, heC, D, hD, E, hE, hW, hMin⟩ := ZFSet.mem_sep.mp hξW
          let t := ZFSet.pair eC (ZFSet.pair D E)
          have htT : t ∈ Triples := ZFSet.pair_mem_prod.mpr ⟨heC, ZFSet.pair_mem_prod.mpr ⟨hD, hE⟩⟩
          have htξ : ZFSet.pair t ξ ∈ g := ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨htT, hξW⟩, t, htT, ξ, hξW, rfl, eC, heC, D, hD, E, hE,
              rfl, hW, hMin⟩
          exact ⟨t, mem_dom.mpr ⟨ξ, htξ⟩, htξ⟩⟩
    exact hasInjectionIn_trans hW₂M hDomGM h1M hW₂Dom
      (hasInjectionIn_trans hDomGM hTriplesM h1M
        (hasInjectionIn_of_subset hDomGM fun t ht =>
          let ⟨ξ, hξ⟩ := mem_dom.mp ht; (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hξ)).1)
        hTriplesInj1)
  obtain ⟨β₂, hβ₂2, hβ₂Bnd⟩ := exists_bound_lt_of_regular h2M h2Reg hW2 hW₂M
    (fun _ hx => (ZFSet.mem_sep.mp hx).1) ⟨aleph1In M, aleph1In_mem_aleph2In, hW₂Inj1⟩
  -- Take `β := max(insert α α, β₁, β₂) ∈ ω₂`.
  have hMax : ∀ x ∈ aleph2In M, ∀ y ∈ aleph2In M, x ∪ y ∈ aleph2In M := fun x hx y hy => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hx)
      (isOrdinal_aleph2In.mem hy) with h | rfl | h
    · have : x ∪ y = y := ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_union.mp hz).elim
        (fun hzx => (isOrdinal_aleph2In.mem hy).isTransitive _ h hzx) id,
        fun hzy => ZFSet.mem_union.mpr (Or.inr hzy)⟩
      rwa [this]
    · have : x ∪ x = x := ZFSet.ext fun z => by simp only [ZFSet.mem_union, or_self]
      rwa [this]
    · have : x ∪ y = x := ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_union.mp hz).elim id
        (fun hzy => (isOrdinal_aleph2In.mem hx).isTransitive _ h hzy),
        fun hzx => ZFSet.mem_union.mpr (Or.inl hzx)⟩
      rwa [this]
  let β := insert α α ∪ β₁ ∪ β₂
  have hβ2 : β ∈ aleph2In M := hMax _ (hMax _ (h2Lim.2.2 α hα2) β₁ hβ₁2) β₂ hβ₂2
  have hαβ : α ∈ β :=
    ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert α α))))
  refine ⟨β, hβ2, hαβ, hαβ, fun ξ hξα N _ hξN x hxN hx2 => ?_,
    fun eC heCE heCRan D hD E hE ⟨ξ, hξ2, b, hbB, hWit⟩ => ?_⟩
  · have hxU : x ∈ Uα := ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr
      ⟨N, mem_ran.mpr ⟨ξ, pair_mem_restrict.mpr ⟨hξN, hξα⟩⟩, hxN⟩))
    exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inr (hβ₁Bnd x (ZFSet.mem_inter.mpr ⟨hxU, hx2⟩)))))
  · have heCFα : eC ∈ Fα := by
      obtain ⟨heCM, heCFunc⟩ := (TransitiveModel.mem_funsIn hW hHM).mp heCE
      refine (TransitiveModel.mem_funsIn hW hUαM).mpr ⟨heCM, fun p hp => ?_, heCFunc.2⟩
      obtain ⟨n, hnW, x, hxH, rfl⟩ := ZFSet.mem_prod.mp (heCFunc.1 hp)
      refine ZFSet.pair_mem_prod.mpr ⟨hnW, ?_⟩
      rcases heCRan n hnW x hxH hp with hxα | ⟨ζ, hζα, N, _, hζN, hxN⟩
      · exact ZFSet.mem_union.mpr (Or.inl hxα)
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr
          ⟨N, mem_ran.mpr ⟨ζ, pair_mem_restrict.mpr ⟨hζN, hζα⟩⟩, hxN⟩))
    let T : Set Ordinal.{u} :=
      { o | ∃ η ∈ aleph2In M, o = η.rank ∧ ∃ b' ∈ BSp, IsoWitness Nmap H PH W3 eC D E α η b' }
    obtain ⟨η₀, hη₀2, hη₀r, b₀, hb₀B, hWit₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T
        ⟨ξ.rank, ξ, hξ2, rfl, b, hbB, hWit⟩
    have hη₀W₂ : η₀ ∈ W₂ := ZFSet.mem_sep.mpr ⟨hη₀2, eC, heCFα, D, hD, E, hE, ⟨b₀, hb₀B, hWit₀⟩,
      fun η' hη' ⟨b', hb'B, hWit'⟩ => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
        ⟨η', isOrdinal_aleph2In.isTransitive _ hη₀2 hη', rfl, b', hb'B, hWit'⟩
        (hη₀r ▸ ZFSet.rank_lt_of_mem hη')⟩
    exact ⟨η₀, ZFSet.mem_union.mpr (Or.inr (hβ₂Bnd η₀ hη₀W₂)), b₀, hb₀B, hWit₀⟩

/-- Builds `b : W3 ↠ N` and its `∈`/`=` diagrams `D, E ⊆ W3 × W3` from surjections `s : ω ↠ N` and
`eC : ω → N` with `ξ ∈ N`. -/
private theorem isoSubmodels_build_b_and_diagrams {M : Set ZFSet.{u}} [TransitiveModel M]
    {H N ξ s eC : ZFSet.{u}} (hHM : H ∈ M) (hNM : N ∈ M) (hNH : N ⊆ H)
    (hξN : ξ ∈ N) (hsM : s ∈ M) (hsFunc : ZFSet.IsFunc ZFSet.omega.{u} N s)
    (hsSurj : ∀ x ∈ N, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ s)
    (heCM : eC ∈ M) (heCFunc : ZFSet.IsFunc ZFSet.omega.{u} N eC) :
    let W3 := ZFSet.prod (zfNat.{u} 3) ZFSet.omega.{u}
    ∃ b ∈ TransitiveModel.funsIn M W3 H,
      ∃ D ∈ TransitiveModel.powersetIn M (ZFSet.prod W3 W3),
      ∃ E ∈ TransitiveModel.powersetIn M (ZFSet.prod W3 W3),
        (∀ x ∈ N, ∃ p ∈ W3, ZFSet.pair p x ∈ b) ∧
        (∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b → x ∈ N) ∧
        ZFSet.pair (ZFSet.pair (zfNat.{u} 0) ∅) ξ ∈ b ∧
        (∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ H, ZFSet.pair n x ∈ eC →
          ZFSet.pair (ZFSet.pair (zfNat.{u} 2) n) x ∈ b) ∧
        (∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
          (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h0M : zfNat.{u} 0 ∈ M := hTrans hW (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M := hTrans hW (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have h3M : zfNat.{u} 3 ∈ M := hTrans hW (zfNat_mem_omega 3)
  have hξM : ξ ∈ M := hTrans hNM hξN
  let W3 := ZFSet.prod (zfNat.{u} 3) ZFSet.omega.{u}
  have hW3M : W3 ∈ M := TransitiveModel.prod_mem h3M hW
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by have := zfNat_injective h; omega
  have h02 : zfNat.{u} 0 ≠ zfNat.{u} 2 := fun h => by have := zfNat_injective h; omega
  have h12 : zfNat.{u} 1 ≠ zfNat.{u} 2 := fun h => by have := zfNat_injective h; omega
  let b := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ N,
    (z = ZFSet.pair (ZFSet.pair (zfNat.{u} 0) n) x ∧ x = ξ) ∨
    (z = ZFSet.pair (ZFSet.pair (zfNat.{u} 1) n) x ∧ ZFSet.pair n x ∈ s) ∨
    (z = ZFSet.pair (ZFSet.pair (zfNat.{u} 2) n) x ∧ ZFSet.pair n x ∈ eC)) (ZFSet.prod W3 H)
  have hbM : b ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=z, 1=ω, 2=N, 3=W3, 4=0, 5=1, 6=2, 7=ξ, 8=s, 9=eC`
        ∃ n ∈ ρ 1, ∃ x ∈ ρ 2,
          (∃ p ∈ ρ 3, p = ZFSet.pair (ρ 4) n ∧ ρ 0 = ZFSet.pair p x ∧ x = ρ 7) ∨
          (∃ p ∈ ρ 3, p = ZFSet.pair (ρ 5) n ∧ ρ 0 = ZFSet.pair p x ∧ ZFSet.pair n x ∈ ρ 8) ∨
          (∃ p ∈ ρ 3, p = ZFSet.pair (ρ 6) n ∧ ρ 0 = ZFSet.pair p x ∧ ZFSet.pair n x ∈ ρ 9)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.bex 5 ((PureDelta0.isPair 7 2 0).and
            ((PureDelta0.isPair 0 1 3).and (PureDelta0.eq 1 10)))).or
        ((PureDelta0.bex 5 ((PureDelta0.isPair 8 2 0).and
            ((PureDelta0.isPair 0 1 3).and (PureDelta0.pair_mem 2 1 11)))).or
         (PureDelta0.bex 5 ((PureDelta0.isPair 9 2 0).and
            ((PureDelta0.isPair 0 1 3).and (PureDelta0.pair_mem 2 1 12)))))))
    refine TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1
      [ZFSet.omega.{u}, N, W3, zfNat.{u} 0, zfNat.{u} 1, zfNat.{u} 2, ξ, s, eC] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff
      fun ρ _ => ?_) (TransitiveModel.prod_mem hW3M hHM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hn => exists_congr fun x =>
      and_congr_right fun _ => or_congr ?_ (or_congr ?_ ?_)
    · exact ⟨fun ⟨p, _, hp, h1, h2⟩ => ⟨hp ▸ h1, h2⟩, fun ⟨h1, h2⟩ =>
        ⟨ZFSet.pair (zfNat 0) n, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)), hn⟩, rfl, h1, h2⟩⟩
    · exact ⟨fun ⟨p, _, hp, h1, h2⟩ => ⟨hp ▸ h1, h2⟩, fun ⟨h1, h2⟩ =>
        ⟨ZFSet.pair (zfNat 1) n, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _
          (ZFSet.mem_insert _ _), hn⟩, rfl, h1, h2⟩⟩
    · exact ⟨fun ⟨p, _, hp, h1, h2⟩ => ⟨hp ▸ h1, h2⟩, fun ⟨h1, h2⟩ =>
        ⟨ZFSet.pair (zfNat 2) n, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hn⟩, rfl, h1, h2⟩⟩
  have hbMem : ∀ i n x, ZFSet.pair (ZFSet.pair i n) x ∈ b ↔
      n ∈ ZFSet.omega.{u} ∧ x ∈ N ∧
      ((i = zfNat.{u} 0 ∧ x = ξ) ∨
       (i = zfNat.{u} 1 ∧ ZFSet.pair n x ∈ s) ∨
       (i = zfNat.{u} 2 ∧ ZFSet.pair n x ∈ eC)) := by
    intro i n x; simp only [b, ZFSet.mem_sep, ZFSet.pair_mem_prod]; constructor
    · rintro ⟨_, n', hn', x', hx', hOr⟩
      rcases hOr with ⟨hE, h1⟩ | ⟨hE, h1⟩ | ⟨hE, h1⟩
      · obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hE; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        exact ⟨hn', hx', Or.inl ⟨rfl, h1⟩⟩
      · obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hE; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        exact ⟨hn', hx', Or.inr (Or.inl ⟨rfl, h1⟩)⟩
      · obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hE; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        exact ⟨hn', hx', Or.inr (Or.inr ⟨rfl, h1⟩)⟩
    · rintro ⟨hn, hx, ⟨rfl, h1⟩ | ⟨rfl, h1⟩ | ⟨rfl, h1⟩⟩
      · exact ⟨⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)), hn⟩, hNH hx⟩,
          n, hn, x, hx, Or.inl ⟨rfl, h1⟩⟩
      · exact ⟨⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _), hn⟩,
          hNH hx⟩, n, hn, x, hx, Or.inr (Or.inl ⟨rfl, h1⟩)⟩
      · exact ⟨⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hn⟩, hNH hx⟩,
          n, hn, x, hx, Or.inr (Or.inr ⟨rfl, h1⟩)⟩
  have hbFunc : ZFSet.IsFunc W3 H b := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    obtain ⟨i, hi3, n, hnW, rfl⟩ := ZFSet.mem_prod.mp hp
    rcases ZFSet.mem_insert_iff.mp hi3 with rfl | hi2
    · obtain ⟨x, hnx, hxU⟩ := heCFunc.2 n hnW
      have hxN := (ZFSet.pair_mem_prod.mp (heCFunc.1 hnx)).2
      refine ⟨x, (hbMem _ _ _).mpr ⟨hnW, hxN, Or.inr (Or.inr ⟨rfl, hnx⟩)⟩, fun y hy => ?_⟩
      obtain ⟨_, _, ⟨h, _⟩ | ⟨h, _⟩ | ⟨_, hny⟩⟩ := (hbMem _ _ _).mp hy
      · exact (h02 h.symm).elim
      · exact (h12 h.symm).elim
      · exact hxU y hny
    · rcases ZFSet.mem_insert_iff.mp hi2 with rfl | hi1
      · obtain ⟨x, hnx, hxU⟩ := hsFunc.2 n hnW
        have hxN := (ZFSet.pair_mem_prod.mp (hsFunc.1 hnx)).2
        refine ⟨x, (hbMem _ _ _).mpr ⟨hnW, hxN, Or.inr (Or.inl ⟨rfl, hnx⟩)⟩, fun y hy => ?_⟩
        obtain ⟨_, _, ⟨h, _⟩ | ⟨_, hny⟩ | ⟨h, _⟩⟩ := (hbMem _ _ _).mp hy
        · exact (h01 h.symm).elim
        · exact hxU y hny
        · exact (h12 h).elim
      · rcases ZFSet.mem_insert_iff.mp hi1 with rfl | hi0
        · refine ⟨ξ, (hbMem _ _ _).mpr ⟨hnW, hξN, Or.inl ⟨rfl, rfl⟩⟩, fun y hy => ?_⟩
          obtain ⟨_, _, ⟨_, hEq⟩ | ⟨h, _⟩ | ⟨h, _⟩⟩ := (hbMem _ _ _).mp hy
          · exact hEq
          · exact (h01 h).elim
          · exact (h02 h).elim
        · exact (ZFSet.notMem_empty _ hi0).elim
  let D := ZFSet.sep (fun z => ∃ p ∈ W3, ∃ q ∈ W3, z = ZFSet.pair p q ∧
    ∃ x ∈ H, ∃ y ∈ H, ZFSet.pair p x ∈ b ∧ ZFSet.pair q y ∈ b ∧ x ∈ y) (ZFSet.prod W3 W3)
  let E := ZFSet.sep (fun z => ∃ p ∈ W3, ∃ q ∈ W3, z = ZFSet.pair p q ∧
    ∃ x ∈ H, ∃ y ∈ H, ZFSet.pair p x ∈ b ∧ ZFSet.pair q y ∈ b ∧ x = y) (ZFSet.prod W3 W3)
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ q ∈ ρ 1, ρ 0 = ZFSet.pair p q ∧
          ∃ x ∈ ρ 2, ∃ y ∈ ρ 2, ZFSet.pair p x ∈ ρ 3 ∧ ZFSet.pair q y ∈ ρ 3 ∧ x ∈ y) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 3 1 7).and
          ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [W3, H, b] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW3M hW3M)
  have hEM : E ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ q ∈ ρ 1, ρ 0 = ZFSet.pair p q ∧
          ∃ x ∈ ρ 2, ∃ y ∈ ρ 2, ZFSet.pair p x ∈ ρ 3 ∧ ZFSet.pair q y ∈ ρ 3 ∧ x = y) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 3 1 7).and
          ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.eq 1 0)))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [W3, H, b] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW3M hW3M)
  refine ⟨b, (TransitiveModel.mem_funsIn hW3M hHM).mpr ⟨hbM, hbFunc⟩,
    D, (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW3M hW3M)).mpr
      ⟨hDM, ZFSet.sep_subset⟩,
    E, (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW3M hW3M)).mpr
      ⟨hEM, ZFSet.sep_subset⟩,
    fun x hxN => ?_, fun p hp x _ hpx => ?_,
    (hbMem _ _ _).mpr ⟨ZFSet.omega_zero, hξN, Or.inl ⟨rfl, rfl⟩⟩,
    fun n hnW x _ hnx => (hbMem _ _ _).mpr ⟨hnW, (ZFSet.pair_mem_prod.mp (heCFunc.1 hnx)).2,
      Or.inr (Or.inr ⟨rfl, hnx⟩)⟩,
    fun p hp q hq x hxH y hyH hpx hqy => ?_⟩
  · obtain ⟨n, hnW, hnx⟩ := hsSurj x hxN
    exact ⟨ZFSet.pair (zfNat 1) n,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _), hnW⟩,
      (hbMem _ _ _).mpr ⟨hnW, hxN, Or.inr (Or.inl ⟨rfl, hnx⟩)⟩⟩
  · obtain ⟨i, _, n, _, rfl⟩ := ZFSet.mem_prod.mp hp; exact ((hbMem _ _ _).mp hpx).2.1
  · constructor
    · simp only [D, ZFSet.mem_sep, ZFSet.pair_mem_prod]; constructor
      · rintro ⟨_, p', _, q', _, hEq, x', _, y', _, hp'x', hq'y', hxy⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [(isFunction_of_isFunc hbFunc).2 p x x' hpx hp'x',
          (isFunction_of_isFunc hbFunc).2 q y y' hqy hq'y']; exact hxy
      · intro hxy; exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, x, hxH, y, hyH, hpx, hqy, hxy⟩
    · simp only [E, ZFSet.mem_sep, ZFSet.pair_mem_prod]; constructor
      · rintro ⟨_, p', _, q', _, hEq, x', _, y', _, hp'x', hq'y', hxy⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [(isFunction_of_isFunc hbFunc).2 p x x' hpx hp'x',
          (isFunction_of_isFunc hbFunc).2 q y y' hqy hq'y']; exact hxy
      · intro hxy; exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, x, hxH, y, hyH, hpx, hqy, hxy⟩

/-- Given a countable subset `C` of `γStar ∪ ⋃_{ξ ∈ γStar} N_ξ` (where `γStar = ⋃_{δ ∈ ω₁} γ δ`),
finds `δ₀ ∈ ω₁` such that every `x ∈ C` already lies in `γ δ₀ ∪ ⋃_{ξ ∈ γ δ₀} N_ξ`. -/
private theorem isoSubmodels_find_delta0 {M : Set ZFSet.{u}} [TransitiveModel M]
    {H Nmap γ C : ZFSet.{u}} (hHM : H ∈ M) (hNmapM : Nmap ∈ M)
    (hNmapFunc : ZFSet.IsFunc (aleph2In M) (TransitiveModel.powersetIn M H) Nmap)
    (hγM : γ ∈ M) (hγFunc : ZFSet.IsFunc (aleph1In M) (aleph2In M) γ)
    (hγMono : ∀ δ₁ ∈ aleph1In M, ∀ δ₂ ∈ aleph1In M, δ₁ ∈ δ₂ → apply γ δ₁ ∈ apply γ δ₂)
    (hCM : C ∈ M) (hCCnt : IsCountableIn M C)
    (hCSub : C ⊆ ZFSet.sUnion (ran γ) ∪ ZFSet.sUnion (ran (restrict Nmap (ZFSet.sUnion (ran γ))))) :
    ∃ δ₀ ∈ aleph1In M, ∀ x ∈ C, x ∈ apply γ δ₀ ∨
      ∃ ξ ∈ apply γ δ₀, ∃ N ∈ TransitiveModel.powersetIn M H, ZFSet.pair ξ N ∈ Nmap ∧ x ∈ N := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW1 : ZFSet.omega.{u} ∈ aleph1In M :=
    mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega
  let PH := TransitiveModel.powersetIn M H
  have hPHM : PH ∈ M := TransitiveModel.powersetIn_mem hHM
  let Atδ (δ x : ZFSet.{u}) : Prop :=
    ∃ α ∈ aleph2In M, ZFSet.pair δ α ∈ γ ∧
      (x ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ PH, ZFSet.pair ξ N ∈ Nmap ∧ x ∈ N)
  have hAtδRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ α ∈ ρ 2, ZFSet.pair (ρ 0) α ∈ ρ 3 ∧
        (ρ 1 ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ ρ 4, ZFSet.pair ξ N ∈ ρ 5 ∧ ρ 1 ∈ N)) :=
    PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and
      ((PureDelta0.mem 2 0).or (PureDelta0.bex 0 (PureDelta0.bex 6
        ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.mem 4 0))))))
  have hCAtSome : ∀ x ∈ C, ∃ δ ∈ aleph1In M, Atδ δ x := fun x hxC => by
    rcases ZFSet.mem_union.mp (hCSub hxC) with hxStar | hxU
    · obtain ⟨α, hαR, hxα⟩ := ZFSet.mem_sUnion.mp hxStar
      obtain ⟨δ, hδα⟩ := mem_ran.mp hαR
      obtain ⟨hδ1, hα2⟩ := ZFSet.pair_mem_prod.mp (hγFunc.1 hδα)
      exact ⟨δ, hδ1, α, hα2, hδα, Or.inl hxα⟩
    · obtain ⟨N, hNR, hxN⟩ := ZFSet.mem_sUnion.mp hxU
      obtain ⟨ξ, hξN⟩ := mem_ran.mp hNR
      obtain ⟨hξN', x', hx'S, y', hEq⟩ := mem_restrict.mp hξN
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨α, hαR, hξα⟩ := ZFSet.mem_sUnion.mp hx'S
      obtain ⟨δ, hδα⟩ := mem_ran.mp hαR
      obtain ⟨hδ1, hα2⟩ := ZFSet.pair_mem_prod.mp (hγFunc.1 hδα)
      exact ⟨δ, hδ1, α, hα2, hδα, Or.inr ⟨ξ, hξα, N,
        (ZFSet.pair_mem_prod.mp (hNmapFunc.1 hξN')).2, hξN', hxN⟩⟩
  let hits := ZFSet.sep (fun δ => ∃ x ∈ C, Atδ δ x ∧ ∀ η ∈ δ, ¬ Atδ η x) (aleph1In M)
  have hHitsM : hits ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, (∃ α ∈ ρ 2, ZFSet.pair (ρ 0) α ∈ ρ 3 ∧
            (x ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ ρ 4, ZFSet.pair ξ N ∈ ρ 5 ∧ x ∈ N)) ∧
          ∀ η ∈ ρ 0, ¬ ∃ α ∈ ρ 2, ZFSet.pair η α ∈ ρ 3 ∧
            (x ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ ρ 4, ZFSet.pair ξ N ∈ ρ 5 ∧ x ∈ N)) :=
      PureDelta0.bex 1
        ((hAtδRaw.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 6)).and
         (PureDelta0.ball 1
          (hAtδRaw.reindex (fun | 0 => 0 | 1 => 1 | 2 => 4 | 3 => 5 | 4 => 6 | _ => 7)).not))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [C, aleph2In M, γ, PH, Nmap]
      fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [Atδ, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) h1M
  have hHitsCnt : IsCountableIn M hits := by
    let g := ZFSet.sep (fun pr => ∃ x ∈ C, ∃ δ ∈ hits, pr = ZFSet.pair x δ ∧
      Atδ δ x ∧ ∀ η ∈ δ, ¬ Atδ η x) (ZFSet.prod C hits)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ δ ∈ ρ 2, ρ 0 = ZFSet.pair x δ ∧
            (∃ α ∈ ρ 3, ZFSet.pair δ α ∈ ρ 4 ∧
              (x ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ ρ 5, ZFSet.pair ξ N ∈ ρ 6 ∧ x ∈ N)) ∧
            ∀ η ∈ δ, ¬ ∃ α ∈ ρ 3, ZFSet.pair η α ∈ ρ 4 ∧
              (x ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ ρ 5, ZFSet.pair ξ N ∈ ρ 6 ∧ x ∈ N)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((hAtδRaw.reindex (fun | 0 => 0 | 1 => 1 | 2 => 5 | 3 => 6 | 4 => 7 | _ => 8)).and
           (PureDelta0.ball 0
            (hAtδRaw.reindex (fun | 0 => 0 | 1 => 2 | 2 => 6 | 3 => 7 | 4 => 8 | _ => 9)).not))))
      exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1
        [C, hits, aleph2In M, γ, PH, Nmap] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
        simp only [Atδ, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hCM hHitsM)
    refine isCountableIn_of_hasSurjectionIn hHitsM hCM
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hxC => ?_⟩, fun δ hδ => ?_⟩ hCCnt
    · obtain ⟨δ₁, hδ₁1, hAt₁⟩ := hCAtSome x hxC
      let T : Set Ordinal.{u} := { o | ∃ δ ∈ aleph1In M, o = δ.rank ∧ Atδ δ x }
      obtain ⟨δ₀, hδ₀1, hδ₀r, hAt₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T ⟨δ₁.rank, δ₁, hδ₁1, rfl, hAt₁⟩
      have hMin : ∀ η ∈ δ₀, ¬ Atδ η x := fun η hη hAt =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
          ⟨η, isOrdinal_aleph1In.isTransitive _ hδ₀1 hη, rfl, hAt⟩
          (hδ₀r ▸ ZFSet.rank_lt_of_mem hη)
      have hδ₀H : δ₀ ∈ hits := ZFSet.mem_sep.mpr ⟨hδ₀1, x, hxC, hAt₀, hMin⟩
      refine ⟨δ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxC, hδ₀H⟩, x, hxC, δ₀, hδ₀H, rfl,
        hAt₀, hMin⟩, fun δ' hδ' => ?_⟩
      obtain ⟨_, _, _, _, hδ'H, hEq, hAt', hMin'⟩ := ZFSet.mem_sep.mp hδ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hδ'H).1)
        (isOrdinal_aleph1In.mem hδ₀1) with hlt | heq | hgt
      · exact (hMin δ' hlt hAt').elim
      · exact heq
      · exact (hMin' δ₀ hgt hAt₀).elim
    · obtain ⟨_, x, hxC, hAt, hMin⟩ := ZFSet.mem_sep.mp hδ
      exact ⟨x, hxC, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxC, hδ⟩,
        x, hxC, δ, hδ, rfl, hAt, hMin⟩⟩
  obtain ⟨δ₀, hδ₀1, hδ₀Bnd⟩ := exists_bound_lt_of_regular h1M isRegularCardinalIn_aleph1In hW1
    hHitsM (fun _ hx => (ZFSet.mem_sep.mp hx).1) ⟨ZFSet.omega, hW1, hHitsCnt⟩
  refine ⟨δ₀, hδ₀1, fun x hxC => ?_⟩
  obtain ⟨δ₁, hδ₁1, hAt₁⟩ := hCAtSome x hxC
  let T : Set Ordinal.{u} := { o | ∃ δ ∈ aleph1In M, o = δ.rank ∧ Atδ δ x }
  obtain ⟨δ', hδ'1, hδ'r, α', hα'2, hδ'α', hOr⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T ⟨δ₁.rank, δ₁, hδ₁1, rfl, hAt₁⟩
  have hδ'H : δ' ∈ hits := ZFSet.mem_sep.mpr ⟨hδ'1, x, hxC, ⟨α', hα'2, hδ'α', hOr⟩,
    fun η hη hAt => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
      ⟨η, isOrdinal_aleph1In.isTransitive _ hδ'1 hη, rfl, hAt⟩
      (hδ'r ▸ ZFSet.rank_lt_of_mem hη)⟩
  have hα'Eq : α' = apply γ δ' := (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hδ'α').symm
  have hSub : α' ⊆ apply γ δ₀ :=
    (isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc hδ₀1)).isTransitive _
      (hα'Eq ▸ hγMono δ' hδ'1 δ₀ hδ₀1 (hδ₀Bnd δ' hδ'H))
  exact hOr.elim (fun h => Or.inl (hSub h)) (fun ⟨ξ, hξ, rest⟩ => Or.inr ⟨ξ, hSub hξ, rest⟩)

/-- Builds the `∈`-isomorphism `h : N₁ ≅ N₂` in `M` from two surjections `b₁ : W3 ↠ N₁` and `b :
W3 ↠ N₂` sharing diagrams `D, E`. -/
private theorem isoSubmodels_build_iso {M : Set ZFSet.{u}} [TransitiveModel M]
    {H W3 D E N₁ N₂ b₁ b : ZFSet.{u}} (hW3M : W3 ∈ M) (hN₁M : N₁ ∈ M) (hN₂M : N₂ ∈ M)
    (hN₁H : N₁ ⊆ H) (hN₂H : N₂ ⊆ H)
    (hb₁M : b₁ ∈ M) (hb₁Func : ZFSet.IsFunc W3 H b₁)
    (hb₁Surj : ∀ x ∈ N₁, ∃ p ∈ W3, ZFSet.pair p x ∈ b₁)
    (hb₁Ran : ∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b₁ → x ∈ N₁)
    (hb₁DE : ∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b₁ → ZFSet.pair q y ∈ b₁ →
      (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y))
    (hbM : b ∈ M) (hbFunc : ZFSet.IsFunc W3 H b)
    (hbSurj : ∀ x ∈ N₂, ∃ p ∈ W3, ZFSet.pair p x ∈ b)
    (hbRan : ∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b → x ∈ N₂)
    (hbDE : ∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
      (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y)) :
    ∃ h ∈ M, IsMemIso N₁ N₂ h ∧
      ∀ x y, ZFSet.pair x y ∈ h ↔
        x ∈ N₁ ∧ y ∈ N₂ ∧ ∃ p ∈ W3, ZFSet.pair p x ∈ b₁ ∧ ZFSet.pair p y ∈ b := by
  let h := ZFSet.sep (fun z => ∃ x ∈ N₁, ∃ y ∈ N₂, z = ZFSet.pair x y ∧
    ∃ p ∈ W3, ZFSet.pair p x ∈ b₁ ∧ ZFSet.pair p y ∈ b) (ZFSet.prod N₁ N₂)
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair x y ∧
          ∃ p ∈ ρ 3, ZFSet.pair p x ∈ ρ 4 ∧ ZFSet.pair p y ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.pair_mem 0 1 8)))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [N₁, N₂, W3, b₁, b]
      fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hN₁M hN₂M)
  have hhMem : ∀ x y, ZFSet.pair x y ∈ h ↔
      x ∈ N₁ ∧ y ∈ N₂ ∧ ∃ p ∈ W3, ZFSet.pair p x ∈ b₁ ∧ ZFSet.pair p y ∈ b := fun x y => by
    simp only [h, ZFSet.mem_sep, ZFSet.pair_mem_prod]; constructor
    · rintro ⟨⟨hx, hy⟩, x', _, y', _, hEq, hEx⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact ⟨hx, hy, hEx⟩
    · rintro ⟨hx, hy, hEx⟩; exact ⟨⟨hx, hy⟩, x, hx, y, hy, rfl, hEx⟩
  have hhFunc : ZFSet.IsFunc N₁ N₂ h := by
    refine ⟨ZFSet.sep_subset, fun x hxN₁ => ?_⟩
    obtain ⟨p, hpW3, hpx⟩ := hb₁Surj x hxN₁
    obtain ⟨y, hpy, _⟩ := hbFunc.2 p hpW3
    have hyH := (ZFSet.pair_mem_prod.mp (hbFunc.1 hpy)).2
    have hyN₂ : y ∈ N₂ := hbRan p hpW3 y hyH hpy
    refine ⟨y, (hhMem x y).mpr ⟨hxN₁, hyN₂, p, hpW3, hpx, hpy⟩, fun y' hy' => ?_⟩
    obtain ⟨_, hy'N₂, q, hqW3, hqx, hqy'⟩ := (hhMem x y').mp hy'
    have hEqE : ZFSet.pair q p ∈ E :=
      (hb₁DE q hqW3 p hpW3 x (hN₁H hxN₁) x (hN₁H hxN₁) hqx hpx).2.mpr rfl
    exact (hbDE q hqW3 p hpW3 y' (hN₂H hy'N₂) y hyH hqy' hpy).2.mp hEqE
  have hhInj : IsInjection N₁ N₂ h := by
    refine ⟨hhFunc, fun x₁ hx₁ x₂ hx₂ y hy h1 h2 => ?_⟩
    obtain ⟨_, _, p, hpW3, hpx₁, hpy⟩ := (hhMem x₁ y).mp h1
    obtain ⟨_, _, q, hqW3, hqx₂, hqy⟩ := (hhMem x₂ y).mp h2
    have hEqE : ZFSet.pair p q ∈ E :=
      (hbDE p hpW3 q hqW3 y (hN₂H hy) y (hN₂H hy) hpy hqy).2.mpr rfl
    exact (hb₁DE p hpW3 q hqW3 x₁ (hN₁H hx₁) x₂ (hN₁H hx₂) hpx₁ hqx₂).2.mp hEqE
  have hhSurj : IsSurjection N₁ N₂ h := ⟨hhFunc, fun y hyN₂ => by
    obtain ⟨p, hpW3, hpy⟩ := hbSurj y hyN₂
    obtain ⟨x, hpx, _⟩ := hb₁Func.2 p hpW3
    have hxN₁ : x ∈ N₁ := hb₁Ran p hpW3 x (ZFSet.pair_mem_prod.mp (hb₁Func.1 hpx)).2 hpx
    exact ⟨x, hxN₁, (hhMem x y).mpr ⟨hxN₁, hyN₂, p, hpW3, hpx, hpy⟩⟩⟩
  refine ⟨h, hhM, ⟨⟨hhInj, hhSurj⟩, fun x hxN₁ y hyN₁ => ?_⟩, hhMem⟩
  have hpx := pair_apply_mem (isFunction_of_isFunc hhFunc) (dom_eq_of_isFunc hhFunc ▸ hxN₁)
  have hpy := pair_apply_mem (isFunction_of_isFunc hhFunc) (dom_eq_of_isFunc hhFunc ▸ hyN₁)
  obtain ⟨_, haxN₂, p, hpW3, hpx₁, hpx₂⟩ := (hhMem _ _).mp hpx
  obtain ⟨_, hayN₂, q, hqW3, hqy₁, hqy₂⟩ := (hhMem _ _).mp hpy
  exact ((hb₁DE p hpW3 q hqW3 x (hN₁H hxN₁) y (hN₁H hyN₁) hpx₁ hqy₁).1.symm.trans
    (hbDE p hpW3 q hqW3 _ (hN₂H haxN₂) _ (hN₂H hayN₂) hpx₂ hqy₂).1)

/-- Under `CH`, given `θ ∈ M`, `S₀ ⊆ H(θ)^M` countable and nonempty, and `ω₂^M ⊆ H(θ)^M`, there
exist `i ∈ j ∈ ω₂^M`, countable `N₁, N₂ ≺ H(θ)^M` containing `S₀` with `i ∈ N₁`, `j ∈ N₂`, and an
`∈`-isomorphism `h : N₁ ≅ N₂` in `M` such that: 1. `apply h i = j`, 2. `h` fixes `N₁ ∩ N₂`
pointwise, 3. `N₁ ∩ i = N₂ ∩ j`, and 4. `N₁ ∩ ω₂^M ⊆ j`. -/
theorem exists_isomorphic_submodels_of_ch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) {θ S₀ : ZFSet.{u}} (hθM : θ ∈ M)
    (hS₀M : S₀ ∈ M) (hS₀H : S₀ ⊆ heredCardLtIn M θ)
    (hS₀Cnt : IsCountableIn M S₀) (hS₀Ne : ∃ x, x ∈ S₀)
    (h2SubH : aleph2In M ⊆ heredCardLtIn M θ) :
    ∃ i ∈ aleph2In M, ∃ j ∈ aleph2In M, i ∈ j ∧
      ∃ N₁ ∈ M, ∃ N₂ ∈ M, ∃ h ∈ M,
        IsCountableElemSubmodel M N₁ (heredCardLtIn M θ) ∧
        IsCountableElemSubmodel M N₂ (heredCardLtIn M θ) ∧
        S₀ ⊆ N₁ ∧ S₀ ⊆ N₂ ∧ i ∈ N₁ ∧ j ∈ N₂ ∧
        IsMemIso N₁ N₂ h ∧ apply h i = j ∧
        (∀ x ∈ N₁, x ∈ N₂ → apply h x = x) ∧
        (∀ x, (x ∈ N₁ ∧ x ∈ i) ↔ (x ∈ N₂ ∧ x ∈ j)) ∧
        (∀ x ∈ N₁, x ∈ aleph2In M → x ∈ j) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW1 : ZFSet.omega.{u} ∈ aleph1In M := mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega
  have hW2 : ZFSet.omega.{u} ∈ aleph2In M :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hW1
  have h2Reg : IsRegularCardinalIn M (aleph2In M) :=
    (isRegularCardinalIn_cardSuccIn h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)).1
  let H := heredCardLtIn M θ
  have hHM : H ∈ M := heredCardLtIn_mem hθM
  obtain ⟨R, hRM, hWO⟩ := exists_strictWellOrder_mem (M := M) hHM
  obtain ⟨Nmap, hNmapM, hNmapFunc, hNmapApp⟩ :=
    exists_skolemHull_map hHM hRM hS₀M h2M hS₀H h2SubH
  have hNCnt : ∀ ξ ∈ aleph2In M, IsCountableIn M (apply Nmap ξ) := fun ξ hξ => by
    rw [hNmapApp ξ hξ]
    have hXSub : insert ξ S₀ ⊆ H := fun x hx =>
      (ZFSet.mem_insert_iff.mp hx).elim (· ▸ h2SubH hξ) (fun h => hS₀H h)
    have hXCnt : IsCountableIn M (insert ξ S₀) :=
      isCountableIn_insert (hTrans h2M hξ) hS₀M hS₀Cnt
    exact isCountableIn_skolemHull hHM hRM (TransitiveModel.insert_mem (hTrans h2M hξ) hS₀M)
      hXSub hWO hXCnt
  let PH := TransitiveModel.powersetIn M H; have hPHM : PH ∈ M := TransitiveModel.powersetIn_mem hHM
  let W3 := ZFSet.prod (zfNat.{u} 3) ZFSet.omega.{u}
  have hW3M : W3 ∈ M := TransitiveModel.prod_mem (hTrans hW (zfNat_mem_omega 3)) hW
  let PW3Sq := TransitiveModel.powersetIn M (ZFSet.prod W3 W3)
  have hPW3SqM : PW3Sq ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hW3M hW3M)
  let BSp := TransitiveModel.funsIn M W3 H
  have hBSpM : BSp ∈ M := TransitiveModel.funsIn_mem hW3M hHM
  let ESp := TransitiveModel.funsIn M ZFSet.omega.{u} H
  have hESpM : ESp ∈ M := TransitiveModel.funsIn_mem hW hHM
  have hW3Pairs : ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat.{u} 2) n ∈ W3 := fun n hn =>
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hn⟩
  obtain ⟨γ, hγM, hγFunc, hγMono, hγStep⟩ := exists_closing_omega1_chain h2M h2Reg
    aleph1In_mem_aleph2In
    (definable2_isoStepCond hNmapM hHM hPHM hW3M hPW3SqM hBSpM hESpM hW3Pairs)
    fun α hα2 => isoStep_exists hCH hHM hNmapM hNmapFunc hNCnt hα2
  let γStar := ZFSet.sUnion (ran γ)
  have hRanSub : ran γ ⊆ aleph2In M := fun y hy =>
    let ⟨_, hδy⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hγFunc.1 hδy)).2
  obtain ⟨βB, hβB2, hβBBnd⟩ := exists_bound_lt_of_regular h2M h2Reg hW2 (ran_mem hγM) hRanSub
    ⟨aleph1In M, aleph1In_mem_aleph2In, hasInjectionIn_of_hasSurjectionIn (ran_mem hγM) h1M
      ⟨γ, hγM, ⟨fun p hp => by
          obtain ⟨δ, y, rfl⟩ := (isFunction_of_isFunc hγFunc).1 p hp
          exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (hγFunc.1 hp)).1,
            mem_ran.mpr ⟨δ, hp⟩⟩, hγFunc.2⟩,
        fun y hy => let ⟨δ, hδy⟩ := mem_ran.mp hy
          ⟨δ, (ZFSet.pair_mem_prod.mp (hγFunc.1 hδy)).1, hδy⟩⟩⟩
  have hγStarOrd : ZFSet.IsOrdinal γStar :=
    isOrdinal_sUnion fun y hy => isOrdinal_aleph2In.mem (hRanSub hy)
  have hγStar2 : γStar ∈ aleph2In M := by
    have hSub : γStar ⊆ βB := fun z hz => let ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp hz
      (isOrdinal_aleph2In.mem hβB2).isTransitive _ (hβBBnd y hy) hzy
    rcases ZFSet.IsOrdinal.mem_trichotomous hγStarOrd (isOrdinal_aleph2In.mem hβB2) with h | rfl | h
    · exact isOrdinal_aleph2In.isTransitive _ hβB2 h
    · exact hβB2
    · exact (ZFSet.mem_irrefl βB (hSub h)).elim
  have h1Lim := (isLimitOrdinal_of_isCardinalIn h1M isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)).2.2
  have hγMemStar : ∀ δ ∈ aleph1In M, apply γ δ ∈ γStar := fun δ hδ =>
    ZFSet.mem_sUnion.mpr ⟨apply γ (insert δ δ),
      mem_ran.mpr ⟨insert δ δ, pair_apply_mem (isFunction_of_isFunc hγFunc)
        (dom_eq_of_isFunc hγFunc ▸ h1Lim δ hδ)⟩,
      hγMono δ hδ (insert δ δ) (h1Lim δ hδ) (ZFSet.mem_insert δ δ)⟩
  let NStar := apply Nmap γStar
  have hNStarPH : NStar ∈ PH := apply_mem_codomain hNmapFunc hγStar2
  have hNStarM : NStar ∈ M := ((TransitiveModel.mem_powersetIn hHM).mp hNStarPH).1
  have hNStarH : NStar ⊆ H := ((TransitiveModel.mem_powersetIn hHM).mp hNStarPH).2
  have hγStarM : γStar ∈ M := hTrans h2M hγStar2
  let UStar := γStar ∪ ZFSet.sUnion (ran (restrict Nmap γStar))
  have hUStarM : UStar ∈ M := TransitiveModel.union_mem hγStarM
    (TransitiveModel.sUnion_mem (ran_mem (restrict_mem hNmapM hγStarM)))
  let C := NStar ∩ UStar
  have hCM : C ∈ M := TransitiveModel.inter_mem hNStarM hUStarM
  have hCCnt : IsCountableIn M C := isCountableIn_of_subset hCM hNStarM
    (fun _ hx => (ZFSet.mem_inter.mp hx).1) (hNCnt γStar hγStar2)
  have hBaseSub : ∀ ξ ∈ aleph2In M, insert ξ S₀ ⊆ H := fun ξ hξ y hy =>
    (ZFSet.mem_insert_iff.mp hy).elim (· ▸ h2SubH hξ) (fun h => hS₀H h)
  have hCNe : ∃ x, x ∈ C := by
    obtain ⟨x₀, hx₀S₀⟩ := hS₀Ne
    have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M :=
      isOrdinal_aleph1In.isTransitive _ hW1 ZFSet.omega_zero
    have h11 : insert (∅ : ZFSet.{u}) ∅ ∈ aleph1In M := h1Lim ∅ h01
    have hLt := hγMono ∅ h01 (insert ∅ ∅) h11 (ZFSet.mem_insert ∅ ∅)
    have h0Star : (∅ : ZFSet.{u}) ∈ γStar := hγStarOrd.isTransitive _ (hγMemStar _ h11)
      (match ZFSet.eq_empty_or_nonempty (apply γ ∅) with
      | Or.inl hEq => by rw [hEq] at hLt; exact hLt
      | Or.inr ⟨z, hz⟩ =>
        (isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc h11)).isTransitive _ hLt
          (match ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty
              (isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc h01)) with
          | Or.inl h => h
          | Or.inr (Or.inl h) => (ZFSet.notMem_empty z (h ▸ hz)).elim
          | Or.inr (Or.inr h) => (ZFSet.notMem_empty _ h).elim))
    have h02 : (∅ : ZFSet.{u}) ∈ aleph2In M := isOrdinal_aleph2In.isTransitive _ hγStar2 h0Star
    exact ⟨x₀, ZFSet.mem_inter.mpr ⟨by
        change x₀ ∈ apply Nmap γStar; rw [hNmapApp γStar hγStar2]
        exact skolemHull_subset_base (hBaseSub γStar hγStar2) (ZFSet.mem_insert_of_mem _ hx₀S₀),
      ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨apply Nmap ∅,
        mem_ran.mpr ⟨∅, pair_mem_restrict.mpr
          ⟨pair_apply_mem (isFunction_of_isFunc hNmapFunc) (dom_eq_of_isFunc hNmapFunc ▸ h02),
            h0Star⟩⟩, by
        rw [hNmapApp ∅ h02]
        exact skolemHull_subset_base (hBaseSub ∅ h02) (ZFSet.mem_insert_of_mem _ hx₀S₀)⟩))⟩⟩
  obtain ⟨δ₀, hδ₀1, hCInα₀⟩ := isoSubmodels_find_delta0 hHM hNmapM hNmapFunc hγM hγFunc hγMono
    hCM hCCnt fun _ hx => (ZFSet.mem_inter.mp hx).2
  let α₀ := apply γ δ₀
  obtain ⟨c₀, hc₀⟩ := hCNe
  obtain ⟨eC, heCM, heCFunc, heCSurj⟩ := hasSurjectionIn_of_hasInjectionIn hCM hW hc₀ hCCnt
  have hγStarNS : γStar ∈ NStar := by
    change γStar ∈ apply Nmap γStar; rw [hNmapApp γStar hγStar2]
    exact skolemHull_subset_base (hBaseSub γStar hγStar2) (ZFSet.mem_insert _ _)
  obtain ⟨s, hsM, hsFunc, hsSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hNStarM hW hγStarNS (hNCnt γStar hγStar2)
  have heCFuncN : ZFSet.IsFunc ZFSet.omega.{u} NStar eC :=
    ⟨fun p hp => let ⟨n, hn, x, hxC, hE⟩ := ZFSet.mem_prod.mp (heCFunc.1 hp)
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, (ZFSet.mem_inter.mp hxC).1⟩, heCFunc.2⟩
  obtain ⟨b, hbB, D, hDP, E, hEP, hbSurj, hbRan, hb0, hb2, hbDE⟩ :=
    isoSubmodels_build_b_and_diagrams hHM hNStarM hNStarH hγStarNS hsM hsFunc hsSurj heCM heCFuncN
  have heCESp : eC ∈ ESp := (TransitiveModel.mem_funsIn hW hHM).mpr ⟨heCM,
    fun p hp => let ⟨n, hn, x, hxN, hE⟩ := ZFSet.mem_prod.mp (heCFuncN.1 hp)
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, hNStarH hxN⟩, heCFunc.2⟩
  have hWitStar : IsoWitness Nmap H PH W3 eC D E α₀ γStar b :=
    ⟨hγStarOrd.isTransitive _ (hγMemStar δ₀ hδ₀1),
      NStar, hNStarPH, pair_apply_mem (isFunction_of_isFunc hNmapFunc)
        (dom_eq_of_isFunc hNmapFunc ▸ hγStar2), hbSurj, hbRan, hb0, hb2,
      fun x hxNS hxStar =>
        heCSurj x (ZFSet.mem_inter.mpr ⟨hxNS, ZFSet.mem_union.mpr (Or.inl hxStar)⟩),
      hbDE⟩
  obtain ⟨i, hiB, b₁, hb₁B, _, N₁, hN₁PH, hiN₁, hb₁Surj, hb₁Ran, hb₁0, hb₁2, hb₁Init, hb₁DE⟩ :=
    (hγStep δ₀ hδ₀1).2.2 eC heCESp (fun n _ x _ hnx =>
      hCInα₀ x (ZFSet.pair_mem_prod.mp (heCFunc.1 hnx)).2) D hDP E hEP
      ⟨γStar, hγStar2, b, hbB, hWitStar⟩
  have hδ₀S : insert δ₀ δ₀ ∈ aleph1In M := h1Lim δ₀ hδ₀1
  have hδ₀SS : insert (insert δ₀ δ₀) (insert δ₀ δ₀) ∈ aleph1In M := h1Lim _ hδ₀S
  have hiStar : i ∈ γStar := hγStarOrd.isTransitive _ (hγMemStar _ hδ₀S) hiB
  have hi2 : i ∈ aleph2In M := isOrdinal_aleph2In.isTransitive _ hγStar2 hiStar
  have hN₁Eq : N₁ = apply Nmap i := (apply_eq_of_mem (isFunction_of_isFunc hNmapFunc) hiN₁).symm
  have hN₁M : N₁ ∈ M := ((TransitiveModel.mem_powersetIn hHM).mp hN₁PH).1
  have hN₁H : N₁ ⊆ H := ((TransitiveModel.mem_powersetIn hHM).mp hN₁PH).2
  obtain ⟨hbM, hbFunc⟩ := (TransitiveModel.mem_funsIn hW3M hHM).mp hbB
  obtain ⟨hb₁M, hb₁Func⟩ := (TransitiveModel.mem_funsIn hW3M hHM).mp hb₁B
  obtain ⟨h, hhM, hhIso, hhMem⟩ := isoSubmodels_build_iso hW3M hN₁M hNStarM hN₁H hNStarH
    hb₁M hb₁Func hb₁Surj hb₁Ran hb₁DE hbM hbFunc hbSurj hbRan hbDE
  have hiN₁Mem : i ∈ N₁ := by
    rw [hN₁Eq, hNmapApp i hi2]; exact skolemHull_subset_base (hBaseSub i hi2) (ZFSet.mem_insert _ _)
  have hhi : apply h i = γStar := apply_eq_of_mem (isFunction_of_isFunc hhIso.1.1.1)
    ((hhMem i γStar).mpr ⟨hiN₁Mem, hγStarNS, ZFSet.pair (zfNat 0) ∅,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert _ _)), ZFSet.omega_zero⟩, hb₁0, hb0⟩)
  have hFix : ∀ x ∈ N₁, x ∈ NStar → apply h x = x := fun x hxN₁ hxNS => by
    obtain ⟨n, hnW, hnx⟩ := heCSurj x (ZFSet.mem_inter.mpr ⟨hxNS, ZFSet.mem_union.mpr (Or.inr
      (ZFSet.mem_sUnion.mpr ⟨N₁, mem_ran.mpr ⟨i, pair_mem_restrict.mpr ⟨hiN₁, hiStar⟩⟩, hxN₁⟩))⟩)
    exact apply_eq_of_mem (isFunction_of_isFunc hhIso.1.1.1)
      ((hhMem x x).mpr ⟨hxN₁, hxNS, ZFSet.pair (zfNat 2) n, hW3Pairs n hnW,
        hb₁2 n hnW x (hN₁H hxN₁) hnx, hb2 n hnW x (hNStarH hxNS) hnx⟩)
  have hInitEq : ∀ x, (x ∈ N₁ ∧ x ∈ i) ↔ (x ∈ NStar ∧ x ∈ γStar) := fun x =>
    ⟨fun ⟨hxN₁, hxi⟩ => by
        obtain ⟨n, hnW, hnx⟩ := hb₁Init x hxN₁ hxi
        have hxNS : x ∈ NStar := (ZFSet.pair_mem_prod.mp (heCFuncN.1 hnx)).2
        exact ⟨hxNS, hhi ▸ hFix x hxN₁ hxNS ▸ (hhIso.2 x hxN₁ i hiN₁Mem).mp hxi⟩,
      fun ⟨hxNS, hxStar⟩ => by
        obtain ⟨n, hnW, hnx⟩ :=
          heCSurj x (ZFSet.mem_inter.mpr ⟨hxNS, ZFSet.mem_union.mpr (Or.inl hxStar)⟩)
        have hxN₁ : x ∈ N₁ := hb₁Ran _ (hW3Pairs n hnW) x (hNStarH hxNS)
          (hb₁2 n hnW x (hNStarH hxNS) hnx)
        exact ⟨hxN₁, (hhIso.2 x hxN₁ i hiN₁Mem).mpr (by rw [hFix x hxN₁ hxNS, hhi]; exact hxStar)⟩⟩
  have hN₁Sub : ∀ x ∈ N₁, x ∈ aleph2In M → x ∈ γStar := fun x hxN₁ hx2 =>
    hγStarOrd.isTransitive _ (hγMemStar _ hδ₀SS)
      ((hγStep _ hδ₀S).2.1 i hiB N₁ hN₁PH hiN₁ x hxN₁ hx2)
  have hElOf : ∀ ξ (hξ : ξ ∈ aleph2In M), IsCountableElemSubmodel M (apply Nmap ξ) H ∧
      S₀ ⊆ apply Nmap ξ := fun ξ hξ => by
    rw [hNmapApp ξ hξ]
    exact ⟨⟨skolemHull_mem_general hHM hRM (TransitiveModel.insert_mem (hTrans h2M hξ) hS₀M),
        hNmapApp ξ hξ ▸ hNCnt ξ hξ, skolemHull_subset_ambient,
        fun φ ρ hρ => skolemHull_realize_iff hWO φ ρ hρ⟩,
      fun x hx => skolemHull_subset_base (hBaseSub ξ hξ) (ZFSet.mem_insert_of_mem _ hx)⟩
  exact ⟨i, hi2, γStar, hγStar2, hiStar, N₁, hN₁M, NStar, hNStarM, h, hhM,
    hN₁Eq ▸ (hElOf i hi2).1, (hElOf γStar hγStar2).1, hN₁Eq ▸ (hElOf i hi2).2,
    (hElOf γStar hγStar2).2, hiN₁Mem, hγStarNS, hhIso, hhi, hFix, hInitEq, hN₁Sub⟩

end ChainConditions

end TopologyByExample.Forcing
