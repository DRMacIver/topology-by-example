/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomKept.Reading
import all TopologyByExample.Forcing.RandomKept.Reading
public import TopologyByExample.Forcing.RandomKept.Front
public import TopologyByExample.Forcing.PartitionTight.Closure
import all TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.PartitionForcing.Different.Poset
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.RandomGuess.Submodel
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# Sequences of trees in an elementary submodel

The statement that relative measures converge along the successors of the stem of a Laver tree is
given by a bounded formula with parameters in each suitable elementary submodel. Hence sequences of
trees with this property, together with their limits, can be chosen in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept

open TransitiveModel PartitionTight ProperIteration PPointLimit RandomGuess Encodable

variable {M : Set ZFSet.{u}} [TransitiveModel M] {θ N C E F S T X Y p s t v : ZFSet.{u}}
  {I : Info.{u}}

/-- The submodel contains the information about Laver forcing. -/
structure LaverModel (M : Set ZFSet.{u}) [TransitiveModel M] (θ N : ZFSet.{u}) (I : Info.{u}) :
    Prop where
  arith : ArithModel M θ N
  cond : laverP M ∈ N
  le : (laverPoset M).le ∈ N
  seqs : finSeqs ZFSet.omega ∈ N
  correct : I.Correct M
  info : I.In {x | x ∈ N}

private theorem bdef_snoc {t s r : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : BTerm N t)
    (hs : BTerm N s) (hr : BTerm N r) : BDef N (fun ρ ↦ t ρ = snoc (s ρ) (r ρ)) :=
  BDef.atom (B := fun a b c _ ↦ a = snoc b c) (fun i j k _ ↦ PureDelta0.isSnoc j k i)
    (fun _ _ _ _ _ ↦ Iff.rfl) ht hs hr ht

/-- Having a given stem, as a bounded formula. -/
private def StemB (X t : ZFSet.{u}) : Prop := t ∈ X ∧ (∀ u ∈ X, (∀ a ∈ u, a ∈ t) ∨ ∀ a ∈ t, a ∈ u) ∧
  ∀ u ∈ X, (∀ a ∈ t, a ∈ u) → ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, n ∈ k ∧ ∃ w ∈ X, w = snoc u k

private theorem stemB_iff : StemB X t ↔ IsLaverStem X t := by
  simp only [StemB, exists_eq_right, IsLaverStem, ZFSet.subset_def]

/-- **The information belongs to the submodel.** -/
theorem exists_laverModel (h : ArithModel M θ N) (hP : laverP M ∈ N)
    (hle : (laverPoset M).le ∈ N) : ∃ I, LaverModel M θ N I := by
  have hne := h.nonempty
  have hω := h.omega
  have h𝒩 := h.arithClosed
  have hF : finSeqs ZFSet.omega.{u} ∈ N := elemSubmodel_finSeqs_mem h.model.mem h.model.regular
    h.model.omega h.model.elem.2.2 hω hω
  obtain ⟨r₁, h₁, h₁'⟩ := MeasuredQSet.exists_rel_model h (ar_strRel h𝒩)
  obtain ⟨r₂, h₂, h₂'⟩ := MeasuredQSet.exists_rel_model h (ar_loRel h𝒩)
  obtain ⟨r₃, h₃, h₃'⟩ := MeasuredQSet.exists_rel_model h (ar_upRel h𝒩)
  obtain ⟨s₁, h₄, h₄'⟩ := MeasuredQSet.exists_rel_model h (ar_strRel' h𝒩)
  obtain ⟨s₂, h₅, h₅'⟩ := MeasuredQSet.exists_rel_model h (ar_loRel' h𝒩)
  have hprod {A B : ZFSet.{u}} (hA : A ∈ N) (hB : B ∈ N) : ZFSet.prod A B ∈ N :=
    prod_mem_submodel h.model hA hB
  have hv (i : ℕ) : BTerm N fun ρ ↦ ρ i := .var hne i
  have hst := sep_mem_model h.model (hprod hP hF) (R := fun z ↦ ∃ X ∈ laverP M,
    ∃ t ∈ finSeqs ZFSet.omega, z = ZFSet.pair X t ∧ StemB X t) (by
      unfold StemB
      bdef hne [bdef_snoc (hv _) (hv _) (hv _)])
  have hsu := sep_mem_model h.model (hprod hP (hprod hF hω)) (R := fun z ↦ ∃ X ∈ laverP M,
    ∃ t ∈ finSeqs ZFSet.omega, ∃ k ∈ ZFSet.omega, (∃ y ∈ z, ∃ x ∈ y, x = ZFSet.pair t k ∧
      z = ZFSet.pair X x) ∧ ∃ s ∈ finSeqs ZFSet.omega, s = snoc t k ∧ StemB X s) (by
      unfold StemB
      bdef hne [bdef_snoc (hv _) (hv _) (hv _)])
  obtain ⟨st, h₆, h₆'⟩ : ∃ st ∈ N, ∀ X t, ZFSet.pair X t ∈ st ↔ X ∈ laverP M ∧
      t ∈ finSeqs ZFSet.omega ∧ IsLaverStem X t := by
    refine ⟨_, hst, fun X t ↦ ?_⟩
    refine ZFSet.mem_sep.trans ?_
    rw [ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, X', h1, t', h2, he, h3⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h1, h2, stemB_iff.mp h3⟩
    · exact fun ⟨h1, h2, h3⟩ ↦ ⟨⟨h1, h2⟩, X, h1, t, h2, rfl, stemB_iff.mpr h3⟩
  obtain ⟨su, h₇, h₇'⟩ : ∃ su ∈ N, ∀ X t k, ZFSet.pair X (ZFSet.pair t k) ∈ su ↔ X ∈ laverP M ∧
      t ∈ finSeqs ZFSet.omega ∧ k ∈ ZFSet.omega ∧ IsLaverStem X (snoc t k) := by
    refine ⟨_, hsu, fun X t k ↦ ?_⟩
    refine ZFSet.mem_sep.trans ?_
    rw [ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, X', h1, t', h2, k', h3, ⟨y, -, x, -, rfl, he⟩, s, -, rfl, h4⟩
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨h1, h2, h3, stemB_iff.mp h4⟩
    · refine fun ⟨h1, h2, h3, h4⟩ ↦ ⟨⟨h1, h2, h3⟩, X, h1, t, h2, k, h3, ⟨{X, ZFSet.pair t k}, ?_, _,
        ZFSet.mem_pair.mpr (.inr rfl), rfl, rfl⟩, _, snoc_mem_finSeqs h2 h3, rfl, stemB_iff.mpr h4⟩
      simp [ZFSet.pair]
  exact ⟨⟨st, su, r₁, r₂, r₃, s₁, s₂⟩, h, hP, hle, hF, ⟨h₆', h₇', h₁', h₂', h₃', h₄', h₅'⟩,
    ⟨h₆, h₇, h₁, h₂, h₃, h₄, h₅⟩⟩

namespace LaverModel

variable (h : LaverModel M θ N I)

include h

/-- Members of the submodel. -/
theorem nodes (ht : t ∈ finSeqs ZFSet.omega) : t ∈ N :=
  elemSubmodel_countable_subset h.arith.model.mem h.arith.model.regular h.arith.model.omega
    h.arith.model.elem.2.2 h.seqs isCountableIn_finSeqs_omega ht

/-- The statement that the tree `X` satisfies the conclusion of `exists_fronted`, as a bounded
formula. -/
private def FrontB (P l F X : ZFSet.{u}) : Prop := ∀ R ∈ P, ZFSet.pair R X ∈ l → ∃ t ∈ X,
  ∃ d ∈ F, ∃ Y ∈ P, ((∀ u ∈ Y, u ∈ X ∧ ((∀ a ∈ u, a ∈ t) ∨ ∀ a ∈ t, a ∈ u)) ∧
    ∀ u ∈ X, ((∀ a ∈ u, a ∈ t) ∨ ∀ a ∈ t, a ∈ u) → u ∈ Y) ∧ ZFSet.pair Y d ∈ l ∧
      ∃ R' ∈ P, ZFSet.pair R' R ∈ l ∧ ZFSet.pair R' Y ∈ l

/-- **Sequences of trees.** Let a property of trees and numbers be given by a bounded formula with
parameters in the submodel. If the trees with the property are dense with respect to pure
extensions, then the submodel contains a sequence of trees with the property and with convergent
relative measures, and the sequence of the limits is arithmetical. -/
theorem exists_sequence (hE : E ∈ N) (hEd : Down M E) {Ψ : ZFSet.{u} → ZFSet.{u} → Prop}
    (hΨ : BDef N fun ρ ↦ Ψ (ρ 0) (ρ 1)) (hex : ∀ i : ℕ, ∃ X₀ ∈ laverP M, ∃ t, IsLaverStem X₀ t ∧
      ∀ X, (laverPoset M).Le X X₀ → IsLaverStem X t → ∃ X', (laverPoset M).Le X' X ∧
        IsLaverStem X' t ∧ Ψ (zfNat i) X') :
    ∃ (X t : ℕ → ZFSet.{u}) (d : ℕ → ℕ → Str → ℝ), (∀ i, X i ∈ N ∧ X i ∈ laverP M ∧
      IsLaverStem (X i) (t i) ∧ Ψ (zfNat i) (X i) ∧ Reads M E (X i) (t i) (d i)) ∧
        Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ tab (d p.1) := by
  have hm := h.arith.model
  have hne := h.arith.nonempty
  have hω := h.arith.omega
  have hP := h.cond
  have hle := h.le
  have hF := h.seqs
  have hI := h.correct
  have i₁ : I.st ∈ N := h.info.st
  have i₂ : I.su ∈ N := h.info.su
  have i₃ : I.r₁ ∈ N := h.info.r₁
  have i₄ : I.r₂ ∈ N := h.info.r₂
  have i₅ : I.r₃ ∈ N := h.info.r₃
  have i₆ : I.s₁ ∈ N := h.info.s₁
  have i₇ : I.s₂ ∈ N := h.info.s₂
  have hIM : I.In M := ⟨hm.trans i₁, hm.trans i₂, hm.trans i₃, hm.trans i₄, hm.trans i₅,
    hm.trans i₆, hm.trans i₇⟩
  have hB := sep_mem_model hm (prod_mem_submodel hm hω hP) (R := fun z ↦ ∃ i ∈ ZFSet.omega,
    ∃ X ∈ laverP M, z = ZFSet.pair i X ∧ Ψ i X ∧ ReadF M I E X) (by
      have h1 : BDef N fun ρ ↦ Ψ (ρ 1) (ρ 0) := bdef_reindex hΨ fun | 0 => 1 | _ => 0
      unfold ReadF NearF
      bdef hne [h1])
  obtain ⟨f, hf, h1, h2, h3⟩ := exists_uniformization hm hω hP hB
  have key (i : ℕ) : ∃ X ∈ N, X ∈ laverP M ∧ ZFSet.pair (zfNat i) X ∈ f := by
    obtain ⟨X₀, hX₀, t, ht, hd⟩ := hex i
    obtain ⟨X, hX, hXt, hXr⟩ := exists_reads hI hIM (hm.trans hE) hEd (mem_laverP.mp hX₀) ht
    obtain ⟨X', hX', ht', hΨ'⟩ := hd X hX hXt
    obtain ⟨d, hd⟩ := hXr t hXt.1 fun _ h ↦ h
    obtain ⟨Y, hY, hYf⟩ := h2 _ (zfNat_mem_omega i) X' hX'.mem_left (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, hX'.mem_left⟩, _, zfNat_mem_omega i, X',
        hX'.mem_left, rfl, hΨ', (readF_iff hI hEd hX'.mem_left ht').mpr ⟨d, hd.mono hX'⟩⟩)
    have hi := h.arith.nat i
    obtain ⟨Z, hZ, hZ'⟩ := hm.pick (sep_mem_model hm hP (R := fun X ↦ ZFSet.pair (zfNat i) X ∈ f)
      (by bdef hne)) ⟨Y, ZFSet.mem_sep.mpr ⟨hY, hYf⟩⟩
    exact ⟨Z, hZ, ZFSet.mem_sep.mp hZ'⟩
  choose X hXN hXP hXf using key
  have h4 (i : ℕ) : ∃ t d, IsLaverStem (X i) t ∧ Ψ (zfNat i) (X i) ∧ Reads M E (X i) t d := by
    obtain ⟨-, j, -, Y, -, he, h5, h6⟩ := ZFSet.mem_sep.mp (h1 _ (hXf i))
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨t, ht⟩ := (mem_laverP.mp (hXP i)).2.2.2
    obtain ⟨d, hd⟩ := (readF_iff hI hEd (hXP i) ht).mp h6
    exact ⟨t, d, ht, h5, hd⟩
  choose t d ht hΨX hd using h4
  refine ⟨X, t, d, fun i ↦ ⟨hXN i, hXP i, ht i, hΨX i, hd i⟩, ?_⟩
  have h5 := ar_of_bdef h.arith (R := fun i c _ _ _ ↦ ∃ X ∈ laverP M, ZFSet.pair i X ∈ f ∧
    LowF M I E X c) (by
      unfold LowF
      bdef hne)
  refine (h5.comp h.arith.arithClosed (f := fun p : ℕ × ℕ ↦ (p.1, p.2, 0, 0, 0)) (.pair .fst (.pair
    .snd (.const _)))).of_iff fun ⟨i, c⟩ ↦ ?_
  constructor
  · rintro ⟨Y, hY, hYf, hl⟩
    obtain rfl := h3 _ (zfNat_mem_omega i) _ hY _ (hXP i) hYf (hXf i)
    exact (lowF_iff hI hY (ht i) (hd i) c).mp hl
  · exact fun hc ↦ ⟨_, hXP i, hXf i, (lowF_iff hI (hXP i) (ht i) (hd i) c).mpr hc⟩

end LaverModel

end TopologyByExample.Forcing.RandomKept
