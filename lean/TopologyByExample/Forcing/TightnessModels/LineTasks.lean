/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.PartitionQSet.Codes
public import TopologyByExample.Forcing.TightnessModels.AgreeingTower
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# Coding forcings for towers which agree with a given tower

Let `B₀` be a tower of the ground model. We consider the countable support iteration in which each
stage forces with the coding forcing for a tower, a family and a set given by the bookkeeping
function and the preceding generic filter, provided that the rows of the tower are those of `B₀` at
all indices in a closed unbounded set; otherwise the forcing is trivial. The tower and the family
need not belong to the ground model. The iterands satisfy the isomorphism condition, have the slalom
property and preserve Souslin trees, and they preserve the lines whose marks are given by `B₀`.

We also allow the empty relation for `B₀`. Then there is no condition on the towers.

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

/-- The relation `B₀` is empty, or `B` has the same rows as `B₀` at all indices in a closed
unbounded set. So the empty relation gives no condition. -/
def Fits (W : Set ZFSet.{u}) (I B₀ B : ZFSet.{u}) : Prop := B₀ = ∅ ∨ Agrees W I B₀ B

/-- The family `A` if the tower `B` fits `B₀`, and the empty set otherwise. -/
def gate (W : Set ZFSet.{u}) (I B₀ B A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun _ ↦ Fits W I B₀ B) A

/-- For towers which fit `B₀` the family is not changed. -/
theorem gate_eq {W : Set ZFSet.{u}} {I B₀ B A : ZFSet.{u}} (h : Fits W I B₀ B) :
    gate W I B₀ B A = A := ZFSet.ext fun _ ↦ ZFSet.mem_sep.trans (and_iff_left h)

/-- The restricted family belongs to the model. -/
theorem gate_mem {W : Set ZFSet.{u}} [TransitiveModel W] {I B₀ B A : ZFSet.{u}} (hA : A ∈ W) :
    gate W I B₀ B A ∈ W := by
  by_cases h : Fits W I B₀ B
  · rwa [gate_eq h]
  · convert empty_mem W
    exact (ZFSet.eq_empty _).mpr fun z hz ↦ h (ZFSet.mem_sep.mp hz).2

/-- If the restricted family belongs to a tower, then the tower fits `B₀`. -/
theorem fits_of_isTower {W : Set ZFSet.{u}} [TransitiveModel W] {I B₀ B A : ZFSet.{u}}
    (hT : BoundedQSet.IsTower W I B (gate W I B₀ B A)) : Fits W I B₀ B := by
  obtain ⟨g, hg, hgf⟩ : ∃ g ∈ W, ZFSet.IsFunc ZFSet.omega ZFSet.omega g := by
    have hω := omega_mem (M := W)
    obtain ⟨g, hg, hgf, -⟩ := exists_selector_of_definable (P := fun x y ↦ x = y) hω hω
      (by zfdef) fun i hi ↦ ⟨i, hi, rfl⟩
    exact ⟨g, hg, hgf⟩
  obtain ⟨i, hi, -⟩ := hT.2.2.2.2 g hg hgf
  obtain ⟨k, -, -, hk⟩ := hT.2.2.2.1 i hi ∅ ZFSet.omega_zero
  exact (ZFSet.mem_sep.mp hk).2

/-- The coding forcing for the tower, the family and the set of indices described by `c`, if the
tower fits `B₀`. -/
def linePoset (W : Set ZFSet.{u}) [TransitiveModel W] {I K e c g : ZFSet.{u}} (B₀ : ZFSet.{u})
    (hI : I ∈ W) (hK : K ∈ W) (he : e ∈ W) (hc : c ∈ W) (hg : g ∈ W) : ForcingPoset W :=
  mixPoset W hI (part_mem hK (nat_mem 1) hc hg)
    (gate_mem (I := I) (B₀ := B₀) (B := part K (zfNat 1) c g) (part_mem hK (nat_mem 2) hc hg)) he
    hc hg

/-! ### The formula -/

/-- The assignment with other values of the variables `11` and `12`. -/
def change (ρ : ℕ → ZFSet.{u}) (B A : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  fun i ↦ if i = 11 then B else if i = 12 then A else ρ i

/-- The formula for the order. The variable `11` is the set of all pairs of an index and a
number, and the variable `12` is the given tower. -/
def LineMixOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ B ∈ W, ∃ A ∈ W,
    (∀ z ∈ W, z ∈ B ↔ z ∈ ρ 11 ∧ ∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair z (ρ 4)) ∈ ρ 9) ∧
    (∀ z ∈ W, z ∈ A ↔ (z ∈ ρ 11 ∧ ∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair z (ρ 8)) ∈ ρ 9) ∧
      (ρ 12 = ∅ ∨ ∃ E ∈ W, (E ⊆ ρ 6 ∧ (∀ α ∈ ρ 6, ∃ β ∈ E, α ∈ β) ∧
        ∀ α ∈ ρ 6, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ E, β ∈ γ ∧ γ ∈ α) → α ∈ E) ∧
        ∀ d ∈ E, ∀ k ∈ ρ 7, ZFSet.pair d k ∈ B ↔ ZFSet.pair d k ∈ ρ 12)) ∧
    MixOn W (change ρ B A)

private theorem pure_part (B n m : ℕ) : PureFormula (fun _ : Set ZFSet.{u} ↦ fun ρ ↦
    ρ 0 ∈ ρ (B + m) ∧ ∃ p ∈ ρ (10 + m), ZFSet.pair p (ZFSet.pair (ρ 0) (ρ (n + m))) ∈
      ρ (9 + m)) :=
  (PureDelta0.mem 0 (B + m)).toPureFormula.and
    (.bex (10 + m) (CanjarIteration.pure_triple 0 1 (n + m + 1) (9 + m + 1)))

open PureDelta0 in
/-- The order is given by a formula. -/
theorem pure_lineMixOn : PureFormula (LineMixOn.{u}) := by
  have h₁ : PureFormula fun (_ : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
      (ρ 0 ⊆ ρ 10 ∧ (∀ α ∈ ρ 10, ∃ β ∈ ρ 0, α ∈ β) ∧
        ∀ α ∈ ρ 10, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ ρ 0, β ∈ γ ∧ γ ∈ α) → α ∈ ρ 0) ∧
        ∀ d ∈ ρ 0, ∀ k ∈ ρ 11, ZFSet.pair d k ∈ ρ 3 ↔ ZFSet.pair d k ∈ ρ 16 :=
    (((subset 0 10).and ((ball 10 (bex 1 (mem 1 0))).and (ball 10 ((isEmpty 0).not.imp
      ((ball 0 (bex 2 ((mem 1 0).and (mem 0 2)))).imp (mem 0 1)))))).and
        (ball 0 (ball 12 ((pair_mem 1 0 5).iff (pair_mem 1 0 18))))).toPureFormula
  refine PureFormula.of_iff (.ex (.ex ((PureFormula.all ((mem 0 2).toPureFormula.iff
    (pure_part 11 4 3))).and ((PureFormula.all ((mem 0 1).toPureFormula.iff
      ((pure_part 11 8 3).and ((isEmpty 15).toPureFormula.or h₁.ex)))).and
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
def lineConsts (M : Set ZFSet.{u}) [TransitiveModel M] (e B₀ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 11 => ZFSet.prod (aleph1In M) ZFSet.omega
  | 12 => B₀
  | 13 => e
  | i => constants (aleph1In M) i

/-- The constants of the formula belong to the model. -/
theorem lineConsts_mem {e B₀ : ZFSet.{u}} (he : e ∈ M) (hB₀ : B₀ ∈ M) (i : ℕ) :
    lineConsts M e B₀ i ∈ M := by
  unfold lineConsts
  split
  exacts [prod_mem aleph1In_mem omega_mem, hB₀, he, constants_mem aleph1In_mem i]

/-- The coding forcings for towers, as posets given by a formula. -/
def lineData {e B₀ : ZFSet.{u}} (he : e ∈ M) (hB₀ : B₀ ∈ M) : Described M where
  form := LineMixOn
  par := lineConsts M e B₀
  X := rndBinSeqs
  one := rndBinSeqs
  pure := pure_lineMixOn
  par_mem := lineConsts_mem he hB₀
  X_mem := rndBinSeqs_mem
  one_mem := rndBinSeqs_mem
  one_subset := fun _ h ↦ h
  poset := fun N _ hN _ _ hc hg ↦
    linePoset N B₀ (hN aleph1In_mem) (hN (prod_mem aleph1In_mem omega_mem)) (hN he) hc hg
  poset_one := fun _ _ _ _ _ _ _ ↦ mixPoset_one
  poset_subset := fun _ _ _ _ _ _ _ _ ↦ mixPoset_subset
  form_iff := fun N _ hN c g hc hg σ hσ τ hτ ↦ by
    let K := ZFSet.prod (aleph1In M) ZFSet.omega
    have hK : K ∈ N := hN (prod_mem aleph1In_mem omega_mem)
    have hB := part_mem (n := zfNat 1) hK (nat_mem 1) hc hg
    have hA := gate_mem (I := aleph1In M) (B₀ := B₀) (B := part K (zfNat 1) c g)
      (part_mem (n := zfNat 2) hK (nat_mem 2) hc hg)
    let ρ := change (assign (lineConsts M e B₀) c g σ τ) (part K (zfNat 1) c g)
      (gate N (aleph1In M) B₀ (part K (zfNat 1) c g) (part K (zfNat 2) c g))
    have hρ (i) : ρ i ∈ N := by
      have h (i) : lineConsts M e B₀ i ∈ N := hN (lineConsts_mem he hB₀ i)
      unfold ρ change
      split
      · exact hB
      split
      · exact hA
      unfold assign
      split
      exacts [hσ, hτ, h _, h _, h _, h _, h _, h _, hc, hg, h _, h _, h _, h _]
    have key : MixOn N ρ ↔ (linePoset N B₀ (hN aleph1In_mem) hK (hN he) hc hg).Le σ τ := by
      refine mixOn_iff (I := aleph1In M) (ρ := ρ) hρ (hI := hN aleph1In_mem) (hB := hB) (hA := hA)
        (he := hN he) (hc := hc) (hg := hg) fun i h2 h8 ↦ ?_
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | i <;> first | omega | rfl
    refine Iff.trans ⟨?_, fun h ↦ ⟨_, hB, _, hA, fun z _ ↦ ZFSet.mem_sep,
      fun z _ ↦ ZFSet.mem_sep.trans (and_congr ZFSet.mem_sep Iff.rfl), h⟩⟩ key
    rintro ⟨B, hB', A, hA', h₁, h₂, h⟩
    obtain rfl : B = part K (zfNat 1) c g := ZFSet.ext fun z ↦
      ⟨fun hz ↦ ZFSet.mem_sep.mpr ((h₁ z (trans hB' hz)).mp hz),
        fun hz ↦ (h₁ z (trans hB hz)).mpr (ZFSet.mem_sep.mp hz)⟩
    obtain rfl : A = gate N (aleph1In M) B₀ (part K (zfNat 1) c g) (part K (zfNat 2) c g) :=
      ZFSet.ext fun z ↦ by
        have h₃ {z} : z ∈ gate N (aleph1In M) B₀ (part K (zfNat 1) c g) (part K (zfNat 2) c g) ↔
            _ := ZFSet.mem_sep.trans (and_congr ZFSet.mem_sep Iff.rfl)
        exact ⟨fun hz ↦ h₃.mpr ((h₂ z (trans hA' hz)).mp hz),
          fun hz ↦ (h₂ z (trans hA hz)).mpr (h₃.mp hz)⟩
    exact h

/-! ### The iterands -/

variable (M : CTM.{u}) {e B₀ b : ZFSet.{u}} (he : e ∈ M.carrier)
  (hB₀ : B₀ ∈ M.carrier) (hb : b ∈ M.carrier)

/-- The iteration of length `ω₂` of the coding forcings for the towers given by `b`. -/
abbrev lineSpec : CSIterSpec M (aleph2In M.carrier) := (lineData he hB₀).spec hb

/-- The iterands satisfy the isomorphism condition. -/
theorem supplies_line_isPicIn :
    Supplies (lineSpec M he hB₀ hb) fun N Q ↦ IsPicIn N.carrier Q := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  rw [(lineData he hB₀).eval_eq hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK]
  exact isPicIn_of_finSeqs (mixPoset_isProper (W := (M.extend P hK).carrier)
    (hc := subset_genericExtension P hK.one_mem (entry_mem hb (trans aleph2In_mem hβ)))
    (hg := genericSet_mem_genericExtension P hK.toIsFilter) (isIndex_extend M hK))
    fun T hT _ hx ↦ rndBinSeqs_subset_finSeqs ((lineData he hB₀).poset_subset _ _ _ _ T hT hx)

/-- The iterands have the slalom property. -/
theorem supplies_line_slalom : Supplies (lineSpec M he hB₀ hb) fun N Q ↦
    ∀ H (hH : IsGeneric Q H), Slalom N.carrier (N.extend Q hH).carrier := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK H hH
  exact mixPoset_slalom (W := (M.extend P hK).carrier) (hc := subset_genericExtension P hK.one_mem
    (entry_mem hb (trans aleph2In_mem hβ)))
    (hg := genericSet_mem_genericExtension P hK.toIsFilter) (isIndex_extend M hK)
    ((lineData he hB₀).eval_eq hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK) hH

/-- The iterands give bounding extensions. -/
theorem supplies_line_givesBounding : Supplies (lineSpec M he hB₀ hb) GivesBounding :=
  (supplies_line_slalom M he hB₀ hb).mono fun _ _ h H hH ↦ (h H hH).bounding

/-- The iterands preserve Souslin trees. -/
theorem supplies_line_preservesSouslin : Supplies (lineSpec M he hB₀ hb) PreservesSouslin := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK H hH T hT hTS
  exact mixPoset_souslin (M.extend P hK) (hc := subset_genericExtension P hK.one_mem (entry_mem hb
    (trans aleph2In_mem hβ))) (hg := genericSet_mem_genericExtension P hK.toIsFilter)
    (isIndex_extend M hK)
    ((lineData he hB₀).eval_eq hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK) hT hTS hH

/-- The coding forcings for towers can be used at the stages without a task. -/
theorem isBackdrop_line : IsBackdrop (lineSpec M he hB₀ hb) where
  pic := supplies_line_isPicIn M he hB₀ hb
  bounding := supplies_line_givesBounding M he hB₀ hb
  small := fun _ _ ↦ mixData_small M ⟨e, e, e, he, he, he⟩

variable {M} in
/-- **The iterands preserve lines.** This holds if `B₀` is not empty, at the stages at which the
given set has the element `∅`. -/
theorem preservesLines_line {C Ω X β : ZFSet.{u}} (hX : ∀ (W : Set ZFSet.{u}) [TransitiveModel W],
      ∀ θ N, PartitionTight.ArithModel W θ N → X ∈ N → e ∈ N ∧ rndBinSeqs.{u} ∈ N)
    (h0 : B₀ ≠ ∅) (hβ : β ∈ M.carrier) (h : ∅ ∈ entry b β)
    {P : ForcingPoset M.carrier} {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    PartitionTight.PreservesLines (M.extend P hK).carrier
      ((lineData he hB₀).stagePoset P hK hb hβ) C Ω B₀ X := by
  refine preservesLines_mixPoset_of_agrees (M := M.extend P hK)
    (hc := subset_genericExtension P hK.one_mem (entry_mem hb hβ))
    (hg := genericSet_mem_genericExtension P hK.toIsFilter) (isIndex_extend M hK) h
    ZFSet.sep_subset (fun z hz ↦ ?_) (fun hT ↦ (fits_of_isTower hT).resolve_left h0) (hX _)
  exact (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hz).1).1

end TopologyByExample.Forcing.TowerCoding
