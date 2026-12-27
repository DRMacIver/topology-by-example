/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Poset
public import TopologyByExample.Forcing.Iteration.UniformForces
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A uniform formula for the order

The order of the forcing for a family of closed sets is given by one formula in all models. The
family is decoded from a set of the ground model by means of a generic filter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

/-- The family coded by `c`, decoded with the filter `g`. -/
def decode (I c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ p ∈ g, ZFSet.pair p z ∈ c) (ZFSet.prod I rndBinSeqs.{u})

/-- Membership of a pair in the decoded family. -/
theorem pair_mem_decode {I c g i t : ZFSet.{u}} (hi : i ∈ I) (ht : t ∈ rndBinSeqs.{u}) :
    ZFSet.pair i t ∈ decode I c g ↔ ∃ p ∈ g, ZFSet.pair p (ZFSet.pair i t) ∈ c :=
  ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩, h⟩⟩

/-- Point-countability of the decoded family, for the formula below. -/
def CountableOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (∀ i ∈ ρ 6, ∀ t ∈ ρ 2, ∀ s ∈ ρ 2, s ⊆ t → (∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair i t) ∈ ρ 9) →
    ∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair i s) ∈ ρ 9) ∧
  ∀ x ∈ W, ZFSet.IsFunc (ρ 7) (ρ 8) x → ∃ e ∈ W, ZFSet.IsFunc (ρ 7) (ρ 6) e ∧
    ∀ i ∈ ρ 6, (∀ t ∈ ρ 2, t ⊆ x → ∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair i t) ∈ ρ 9) →
      ∃ n ∈ ρ 7, ZFSet.pair n i ∈ e

/-- The condition of being a thin tree, for the formula below. -/
def ThinOn (ρ : ℕ → ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  (T ⊆ ρ 2 ∧ SacksShapeOn T (ρ 3) (ρ 4) (ρ 5)) ∧
    ∀ i ∈ ρ 6, ∀ t ∈ T, ∃ s ∈ T, t ⊆ s ∧
      ¬ ∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair i s) ∈ ρ 9

/-- The formula for the order. -/
def OrderOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (ρ 0 = ρ 2 ∨ CountableOn W ρ ∧ ThinOn ρ (ρ 0)) ∧
    (ρ 1 = ρ 2 ∨ CountableOn W ρ ∧ ThinOn ρ (ρ 1)) ∧ ρ 0 ⊆ ρ 1

open CanjarIteration in
private theorem pure_countableOn : PureFormula (CountableOn.{u}) := by
  unfold CountableOn
  repeat' first
    | with_reducible exact (PureDelta0.isFunc _ _ _).toPureFormula
    | with_reducible refine pure_ex ?_
    | with_reducible refine pure_all ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact pure_triple _ _ _ _
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula

open CanjarIteration in
private theorem pure_thinOn (k : ℕ) :
    PureFormula (fun _ (ρ : ℕ → ZFSet.{u}) ↦ ThinOn ρ (ρ k)) := by
  unfold ThinOn
  refine PureFormula.and (PureFormula.and (PureDelta0.subset _ _).toPureFormula
    ((PureDelta0.sacksShape.reindex (fun | 0 => k | 1 => 3 | 2 => 4 | _ => 5)).toPureFormula)) ?_
  repeat' first
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible exact pure_triple _ _ _ _
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula

/-- The order between thin trees is given by a formula. -/
theorem pure_orderOn : PureFormula (OrderOn.{u}) :=
  (((PureDelta0.eq 0 2).toPureFormula.or (pure_countableOn.and (pure_thinOn 0))).and
    (((PureDelta0.eq 1 2).toPureFormula.or (pure_countableOn.and (pure_thinOn 1))).and
      (PureDelta0.subset 0 1).toPureFormula))

/-- The constants of the formula. -/
def constants (I : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 2 => rndBinSeqs.{u}
  | 3 => ∅
  | 4 => zfNat.{u} 1
  | 5 => finSeqs ZFSet.omega.{u}
  | 6 => I
  | 7 => ZFSet.omega.{u}
  | _ => zfNat.{u} 2

/-- The constants of the formula belong to the model. -/
theorem constants_mem {V : Set ZFSet.{u}} [TransitiveModel V] {I : ZFSet.{u}} (hI : I ∈ V) :
    ∀ i, constants I i ∈ V
  | 2 => rndBinSeqs_mem
  | 3 => empty_mem V
  | 4 => trans omega_mem (zfNat_mem_omega 1)
  | 5 => finSeqs_mem_of_mem omega_mem
  | 6 => hI
  | 7 => omega_mem
  | 0 | 1 | _ + 8 => trans omega_mem (zfNat_mem_omega 2)

/-- The formula describes the order of the forcing for the decoded family. -/
theorem orderOn_iff {W : Set ZFSet.{u}} [TransitiveModel W] {I : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (h0 : ρ 0 ∈ W) (h1 : ρ 1 ∈ W) (hρ : ∀ i, 2 ≤ i → i ≤ 8 → ρ i = constants I i) :
    OrderOn W ρ ↔ ZFSet.pair (ρ 0) (ρ 1) ∈ thinLe W I (decode I (ρ 9) (ρ 10)) := by
  have h2 : ρ 2 = rndBinSeqs.{u} := hρ 2 (by decide) (by decide)
  have h3 : ρ 3 = ∅ := hρ 3 (by decide) (by decide)
  have h4 : ρ 4 = zfNat 1 := hρ 4 (by decide) (by decide)
  have h5 : ρ 5 = finSeqs ZFSet.omega := hρ 5 (by decide) (by decide)
  have h6 : ρ 6 = I := hρ 6 (by decide) (by decide)
  have h7 : ρ 7 = ZFSet.omega := hρ 7 (by decide) (by decide)
  have h8 : ρ 8 = zfNat 2 := hρ 8 (by decide) (by decide)
  have hc : CountableOn W ρ ↔ PointCountable W I (decode I (ρ 9) (ρ 10)) := by
    unfold CountableOn PointCountable RowBranch
    rw [h2, h6, h7, h8]
    refine and_congr (forall₂_congr fun i hi ↦ forall₂_congr fun t ht ↦ forall₂_congr fun s hs ↦
      imp_congr_right fun _ ↦ ?_) (forall₂_congr fun x hx ↦ imp_congr_right fun _ ↦
        exists_congr fun e ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          forall₂_congr fun i hi ↦ imp_congr_left ?_)
    · rw [pair_mem_decode hi ht, pair_mem_decode hi hs]
    · exact forall₂_congr fun t ht ↦ imp_congr_right fun _ ↦ (pair_mem_decode hi ht).symm
  have ht {T} (hT : T ∈ W) : ThinOn ρ T ↔ IsThin W I (decode I (ρ 9) (ρ 10)) T := by
    unfold ThinOn IsThin
    rw [h2, h3, h4, h5, h6]
    constructor
    · rintro ⟨⟨hs, h⟩, h'⟩
      refine ⟨⟨hT, hs, h⟩, fun i hi t ht ↦ ?_⟩
      obtain ⟨s, hsT, hts, hn⟩ := h' i hi t ht
      exact ⟨s, hsT, hts, fun h ↦ hn ((pair_mem_decode hi (hs hsT)).mp h)⟩
    · rintro ⟨⟨-, hs, h⟩, h'⟩
      refine ⟨⟨hs, h⟩, fun i hi t ht ↦ ?_⟩
      obtain ⟨s, hsT, hts, hn⟩ := h' i hi t ht
      exact ⟨s, hsT, hts, fun h ↦ hn ((pair_mem_decode hi (hs hsT)).mpr h)⟩
  unfold OrderOn
  rw [pair_mem_thinLe, hc, ht h0, ht h1, h2]
  rfl

/-- The decoded family belongs to every model containing the code and the filter. -/
theorem decode_mem {W : Set ZFSet.{u}} [TransitiveModel W] {I c g : ZFSet.{u}} (hI : I ∈ W)
    (hc : c ∈ W) (hg : g ∈ W) : decode I c g ∈ W :=
  sep_mem_of_definable (by zfdef) (prod_mem hI rndBinSeqs_mem)

end TopologyByExample.Forcing.PartitionForcing
