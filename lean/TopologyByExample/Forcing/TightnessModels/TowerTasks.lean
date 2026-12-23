/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Backdrop
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# Coding forcings for towers of intermediate models

The coding forcing for a tower `B`, an almost disjoint family `A` and a set `Y` of indices makes
the rows of `A` with index in `Y` separable from the other rows. We consider the countable support
iteration in which each stage forces with the coding forcing for a tower, a family and a set which
are given by the bookkeeping function and the preceding generic filter. So the tower and the family
need not belong to the ground model. The iterands satisfy the isomorphism condition, have the
slalom property and preserve Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TowerCoding

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open PartitionForcing hiding stagePoset

/-- The part with the label `n` of the relation coded by `c`, decoded with the filter `g`. -/
def part (K n c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ p ∈ g, ZFSet.pair p (ZFSet.pair z n) ∈ c) K

/-- The decoded relation belongs to every model containing the code and the filter. -/
theorem part_mem {W : Set ZFSet.{u}} [TransitiveModel W] {K n c g : ZFSet.{u}} (hK : K ∈ W)
    (hn : n ∈ W) (hc : c ∈ W) (hg : g ∈ W) : part K n c g ∈ W :=
  sep_mem_of_definable (by zfdef) hK

/-- The natural numbers belong to every transitive model. -/
theorem nat_mem {W : Set ZFSet.{u}} [TransitiveModel W] (n : ℕ) : zfNat.{u} n ∈ W :=
  trans omega_mem (zfNat_mem_omega n)

/-- The coding forcing for the tower, the family and the set of indices described by `c`. -/
def towerPoset (W : Set ZFSet.{u}) [TransitiveModel W] {I K e c g : ZFSet.{u}} (hI : I ∈ W)
    (hK : K ∈ W) (he : e ∈ W) (hc : c ∈ W) (hg : g ∈ W) : ForcingPoset W :=
  mixPoset W hI (part_mem hK (nat_mem 1) hc hg) (part_mem hK (nat_mem 2) hc hg) he hc hg

/-- The coding forcing for a described tower is proper. -/
theorem towerPoset_isProper {W : Set ZFSet.{u}} [TransitiveModel W] {I K e c g : ZFSet.{u}}
    (hi : IsIndex W I) {hI : I ∈ W} (hK : K ∈ W) (he : e ∈ W) (hc : c ∈ W) (hg : g ∈ W) :
    IsProperIn W (towerPoset W hI hK he hc hg) :=
  mixPoset_isProper hi

/-! ### The formula -/

/-- The assignment with other values of the variables `11` and `12`. -/
def change (ρ : ℕ → ZFSet.{u}) (B A : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  fun i ↦ if i = 11 then B else if i = 12 then A else ρ i

/-- The formula for the order. The variable `11` is the set of all pairs of an index and a
number. -/
def TowerMixOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ B ∈ W, ∃ A ∈ W,
    (∀ z ∈ W, z ∈ B ↔ z ∈ ρ 11 ∧ ∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair z (ρ 4)) ∈ ρ 9) ∧
    (∀ z ∈ W, z ∈ A ↔ z ∈ ρ 11 ∧ ∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair z (ρ 8)) ∈ ρ 9) ∧
    MixOn W (change ρ B A)

private theorem pure_part (B n : ℕ) : PureFormula (fun W : Set ZFSet.{u} ↦ fun ρ ↦
    ∀ z ∈ W, z ∈ ρ B ↔ z ∈ ρ 13 ∧ ∃ p ∈ ρ 12, ZFSet.pair p (ZFSet.pair z (ρ n)) ∈ ρ 11) :=
  .all ((PureDelta0.mem 0 (B + 1)).toPureFormula.iff ((PureDelta0.mem 0 14).toPureFormula.and
    (.bex 13 (CanjarIteration.pure_triple 0 1 (n + 2) 13))))

/-- The order is given by a formula. -/
theorem pure_towerMixOn : PureFormula (TowerMixOn.{u}) := by
  refine PureFormula.of_iff (.ex (.ex ((pure_part 1 6).and ((pure_part 0 10).and
    (pure_mixOn.reindex fun i ↦ if i = 11 then 1 else if i = 12 then 0 else i + 2)))))
    fun W _ ρ _ ↦ ?_
  refine exists_congr fun B ↦ and_congr_right fun _ ↦ exists_congr fun A ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  refine iff_of_eq (congrArg (MixOn W) (funext fun i ↦ ?_))
  simp only [Function.comp_apply, change]
  split
  · rfl
  · split <;> rfl

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The constants of the formula. -/
def towerConsts (M : Set ZFSet.{u}) [TransitiveModel M] (e : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 11 => ZFSet.prod (aleph1In M) ZFSet.omega
  | 13 => e
  | i => constants (aleph1In M) i

/-- The constants of the formula belong to the model. -/
theorem towerConsts_mem {e : ZFSet.{u}} (he : e ∈ M) (i : ℕ) : towerConsts M e i ∈ M := by
  unfold towerConsts
  split
  exacts [prod_mem aleph1In_mem omega_mem, he, constants_mem aleph1In_mem i]

/-- The coding forcings for towers, as posets given by a formula. -/
def towerData {e : ZFSet.{u}} (he : e ∈ M) : Described M where
  form := TowerMixOn
  par := towerConsts M e
  X := rndBinSeqs
  one := rndBinSeqs
  pure := pure_towerMixOn
  par_mem := towerConsts_mem he
  X_mem := rndBinSeqs_mem
  one_mem := rndBinSeqs_mem
  one_subset := fun _ h ↦ h
  poset := fun N _ hN _ _ hc hg ↦
    towerPoset N (hN aleph1In_mem) (hN (prod_mem aleph1In_mem omega_mem)) (hN he) hc hg
  poset_one := fun _ _ _ _ _ _ _ ↦ mixPoset_one
  poset_subset := fun _ _ _ _ _ _ _ _ ↦ mixPoset_subset
  form_iff := fun N _ hN c g hc hg σ hσ τ hτ ↦ by
    let K := ZFSet.prod (aleph1In M) ZFSet.omega
    have hK : K ∈ N := hN (prod_mem aleph1In_mem omega_mem)
    have hB := part_mem (n := zfNat 1) hK (nat_mem 1) hc hg
    have hA := part_mem (n := zfNat 2) hK (nat_mem 2) hc hg
    let ρ := change (assign (towerConsts M e) c g σ τ) (part K (zfNat 1) c g)
      (part K (zfNat 2) c g)
    have hρ (i) : ρ i ∈ N := by
      have h (i) : towerConsts M e i ∈ N := hN (towerConsts_mem he i)
      unfold ρ change
      split
      · exact hB
      split
      · exact hA
      unfold assign
      split
      exacts [hσ, hτ, h _, h _, h _, h _, h _, h _, hc, hg, h _, h _, h _, h _]
    have key : MixOn N ρ ↔ (towerPoset N (hN aleph1In_mem) hK (hN he) hc hg).Le σ τ := by
      refine mixOn_iff (I := aleph1In M) (ρ := ρ) hρ (hI := hN aleph1In_mem) (hB := hB) (hA := hA)
        (he := hN he) (hc := hc) (hg := hg) fun i h2 h8 ↦ ?_
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | i <;> first | omega | rfl
    refine Iff.trans ⟨?_, fun h ↦ ⟨_, hB, _, hA, fun z _ ↦ ZFSet.mem_sep,
      fun z _ ↦ ZFSet.mem_sep, h⟩⟩ key
    rintro ⟨B, hB', A, hA', h₁, h₂, h⟩
    obtain rfl : B = part K (zfNat 1) c g := ZFSet.ext fun z ↦
      ⟨fun hz ↦ ZFSet.mem_sep.mpr ((h₁ z (trans hB' hz)).mp hz),
        fun hz ↦ (h₁ z (trans hB hz)).mpr (ZFSet.mem_sep.mp hz)⟩
    obtain rfl : A = part K (zfNat 2) c g := ZFSet.ext fun z ↦
      ⟨fun hz ↦ ZFSet.mem_sep.mpr ((h₂ z (trans hA' hz)).mp hz),
        fun hz ↦ (h₂ z (trans hA hz)).mpr (ZFSet.mem_sep.mp hz)⟩
    exact h

/-! ### The iterands -/

variable (M : CTM.{u}) {e b : ZFSet.{u}} (he : e ∈ M.carrier) (hb : b ∈ M.carrier)

/-- The iteration of length `ω₂` of the coding forcings for the towers given by `b`. -/
abbrev towerSpec : CSIterSpec M (aleph2In M.carrier) := (towerData he).spec hb

/-- The iterands satisfy the isomorphism condition. -/
theorem supplies_tower_isPicIn :
    Supplies (towerSpec M he hb) fun N Q ↦ IsPicIn N.carrier Q := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  rw [(towerData he).eval_eq hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK]
  have hs := subset_genericExtension P hK.one_mem
  exact isPicIn_of_finSeqs (towerPoset_isProper (isIndex_extend M hK)
    (hs (prod_mem aleph1In_mem omega_mem)) (hs he) (hs (entry_mem hb (trans aleph2In_mem hβ)))
    (genericSet_mem_genericExtension P hK.toIsFilter))
    fun T hT _ hx ↦ rndBinSeqs_subset_finSeqs ((towerData he).poset_subset _ _ _ _ T hT hx)

/-- The iterands have the slalom property. -/
theorem supplies_tower_slalom : Supplies (towerSpec M he hb) fun N Q ↦
    ∀ H (hH : IsGeneric Q H), Slalom N.carrier (N.extend Q hH).carrier := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK H hH
  exact mixPoset_slalom (W := (M.extend P hK).carrier) (hc := subset_genericExtension P hK.one_mem
    (entry_mem hb (trans aleph2In_mem hβ)))
    (hg := genericSet_mem_genericExtension P hK.toIsFilter) (isIndex_extend M hK)
    ((towerData he).eval_eq hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK) hH

/-- The iterands give bounding extensions. -/
theorem supplies_tower_givesBounding : Supplies (towerSpec M he hb) GivesBounding :=
  (supplies_tower_slalom M he hb).mono fun _ _ h H hH ↦ (h H hH).bounding

/-- The iterands preserve Souslin trees. -/
theorem supplies_tower_preservesSouslin : Supplies (towerSpec M he hb) PreservesSouslin := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK H hH T hT hTS
  exact mixPoset_souslin (M.extend P hK) (hc := subset_genericExtension P hK.one_mem (entry_mem hb
    (trans aleph2In_mem hβ))) (hg := genericSet_mem_genericExtension P hK.toIsFilter)
    (isIndex_extend M hK)
    ((towerData he).eval_eq hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK) hT hTS hH

/-- The coding forcings for towers can be used at the stages without a task. -/
theorem isBackdrop_tower : IsBackdrop (towerSpec M he hb) where
  pic := supplies_tower_isPicIn M he hb
  bounding := supplies_tower_givesBounding M he hb
  small := fun _ _ ↦ mixData_small M ⟨e, e, e, he, he, he⟩

end TopologyByExample.Forcing.TowerCoding
