/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.StemForcing.Reading
import TopologyByExample.Forcing.Arithmetic.Submodel
import TopologyByExample.Forcing.Cardinals.InfiniteSets
import TopologyByExample.Forcing.FilterMiller.Coding
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.Proper.ClubWitness
import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
import TopologyByExample.Forcing.ProperForcingAxiom.Statement
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.Submodels.FiniteCharacter

/-!
# Sequences of conditions in an elementary submodel

The statement that relative measures converge along the successors of the stem of a condition is
given by a bounded formula with parameters in each suitable elementary submodel. Hence sequences of
conditions with this property, together with their limits, can be chosen in the submodel. The
submodel also contains rich sequences of sets of immediate successors.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept.Stem

open TransitiveModel PartitionTight ProperIteration PPointLimit RandomGuess Encodable

variable {M : Set ZFSet.{u}} [TransitiveModel M] {ℙ : ForcingPoset M}
  {St : ZFSet.{u} → ZFSet.{u} → Prop} {θ N C E F S T X Y p s t v : ZFSet.{u}}
  {I : Info.{u}}

/-- The submodel contains the information about the forcing and its stems. -/
structure StemModel (ℙ : ForcingPoset M) (St : ZFSet.{u} → ZFSet.{u} → Prop) (θ N : ZFSet.{u})
    (I : Info.{u}) : Prop where
  stemmed : Stemmed ℙ St
  arith : ArithModel M θ N
  cond : ℙ.P ∈ N
  le : ℙ.le ∈ N
  seqs : finSeqs ZFSet.omega ∈ N
  subsets : powersetIn M ZFSet.omega ∈ N
  relations : powersetIn M (ZFSet.prod ZFSet.omega ZFSet.omega) ∈ N
  correct : Correct ℙ St I
  info : I.In {x | x ∈ N}

/-- Appending a term to a finite sequence is a bounded operation. -/
theorem bdef_snoc {t s r : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : BTerm N t)
    (hs : BTerm N s) (hr : BTerm N r) : BDef N (fun ρ ↦ t ρ = snoc (s ρ) (r ρ)) :=
  BDef.atom (B := fun a b c _ ↦ a = snoc b c) (fun i j k _ ↦ PureDelta0.isSnoc j k i)
    (fun _ _ _ _ _ ↦ Iff.rfl) ht hs hr ht

/-- Natural numbers inject into the conditions of a forcing with stems. -/
theorem Stemmed.omega_injects (hS : Stemmed ℙ St) : HasInjectionIn M ZFSet.omega ℙ.P := by
  have hd := hS.definable
  obtain ⟨t, ht⟩ := hS.exists_stem _ ℙ.one_mem_P
  have htF := hS.seq ht
  have htM : t ∈ M := trans (finSeqs_mem_of_mem omega_mem) htF
  have hsn {i : ℕ} : DefTerm M (fun ρ ↦ snoc t (ρ i)) := .snoc (.const htM) (.var i)
  let A := ZFSet.sep (fun Y ↦ ∃ k ∈ ZFSet.omega, St Y (snoc t k)) ℙ.P
  have hA : A ∈ M := sep_mem_of_definable (by zfdef [hd, hsn]) ℙ.P_mem
  obtain ⟨k₀, -, Y₀, hY₀, hs₀⟩ := hS.exists_succ ht 0
  obtain ⟨f, hf, hff, -, hfs⟩ := exists_sequence_of_definable hA
    (ZFSet.mem_sep.mpr ⟨hY₀.mem_left, _, zfNat_mem_omega k₀, hs₀⟩)
    (R := fun _ X Y ↦ ∀ k ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega, St X (snoc t k) → St Y (snoc t l) →
      k ∈ l) (by zfdef [hd, hsn]) fun j _ X hX ↦ by
      obtain ⟨-, k, hk, hXk⟩ := ZFSet.mem_sep.mp hX
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨l, hl, Y, hY, hYl⟩ := hS.exists_succ ht k
      refine ⟨Y, ZFSet.mem_sep.mpr ⟨hY.mem_left, _, zfNat_mem_omega l, hYl⟩,
        fun k' hk' l' hl' h h' ↦ ?_⟩
      rw [snoc_inj htF hk' hk (hS.unique h hXk),
        snoc_inj htF hl' (zfNat_mem_omega l) (hS.unique h' hYl)]
      exact zfNat_mem_iff.mpr hl
  have hk (n : ℕ) : ∃ k : ℕ, St (apply f (zfNat n)) (snoc t (zfNat k)) := by
    obtain ⟨-, k, hk, h⟩ := ZFSet.mem_sep.mp (apply_mem_codomain hff (zfNat_mem_omega n))
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, h⟩
  choose k hk using hk
  have hkm : StrictMono k := strictMono_nat_of_lt_succ fun n ↦ zfNat_mem_iff.mp
    (hfs _ (zfNat_mem_omega n) _ (zfNat_mem_omega _) _ (zfNat_mem_omega _) (hk n) (hk (n + 1)))
  refine ⟨f, hf, ⟨fun z hz ↦ ?_, hff.2⟩, fun m hm n hn y _ h h' ↦ ?_⟩
  · obtain ⟨n, hn, Y, hY, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, (ZFSet.mem_sep.mp hY).1⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hfi := isFunction_of_isFunc hff
    have h1 := hk m
    rw [apply_eq_of_mem hfi h, ← apply_eq_of_mem hfi h'] at h1
    rw [hkm.injective (zfNat_injective (snoc_inj htF (zfNat_mem_omega _) (zfNat_mem_omega _)
      (hS.unique h1 (hk n))))]

/-- **The information belongs to the submodel.** -/
theorem exists_stemModel (hS : Stemmed ℙ St) (h : ArithModel M θ N) (hP : ℙ.P ∈ N)
    (hle : ℙ.le ∈ N) (hpow : powersetIn M ℙ.P ∈ heredCardLtIn M θ) {st : ZFSet.{u}} (hst : st ∈ N)
    (hsti : ∀ X t, ZFSet.pair X t ∈ st ↔ St X t) : ∃ I, StemModel ℙ St θ N I := by
  have hne := h.nonempty
  have hω := h.omega
  have hi := hS.omega_injects
  have hp₁ := powerset_mem h.model ℙ.P_mem hpow hω hi
  have hp₂ := powerset_mem h.model ℙ.P_mem hpow (prod_mem_submodel h.model hω hω)
    (hasInjectionIn_prod_of_infinite ℙ.P_mem hi omega_mem omega_mem hi hi)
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
  have hsu := sep_mem_model h.model (hprod hP (hprod hF hω)) (R := fun z ↦ ∃ X ∈ ℙ.P,
    ∃ t ∈ finSeqs ZFSet.omega, ∃ k ∈ ZFSet.omega, (∃ y ∈ z, ∃ x ∈ y, x = ZFSet.pair t k ∧
      z = ZFSet.pair X x) ∧ ∃ s ∈ finSeqs ZFSet.omega, s = snoc t k ∧ ZFSet.pair X s ∈ st) (by
      bdef hne [bdef_snoc (hv _) (hv _) (hv _)])
  have h₆' : ∀ X t, ZFSet.pair X t ∈ st ↔ X ∈ ℙ.P ∧ t ∈ finSeqs ZFSet.omega ∧ St X t :=
    fun X t ↦ (hsti X t).trans ⟨fun h ↦ ⟨hS.mem h, hS.seq h, h⟩, fun h ↦ h.2.2⟩
  obtain ⟨su, h₇, h₇'⟩ : ∃ su ∈ N, ∀ X t k, ZFSet.pair X (ZFSet.pair t k) ∈ su ↔ X ∈ ℙ.P ∧
      t ∈ finSeqs ZFSet.omega ∧ k ∈ ZFSet.omega ∧ St X (snoc t k) := by
    refine ⟨_, hsu, fun X t k ↦ ?_⟩
    refine ZFSet.mem_sep.trans ?_
    rw [ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, X', h1, t', h2, k', h3, ⟨y, -, x, -, rfl, he⟩, s, -, rfl, h4⟩
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨h1, h2, h3, (hsti _ _).mp h4⟩
    · refine fun ⟨h1, h2, h3, h4⟩ ↦ ⟨⟨h1, h2, h3⟩, X, h1, t, h2, k, h3, ⟨{X, ZFSet.pair t k}, ?_, _,
        ZFSet.mem_pair.mpr (.inr rfl), rfl, rfl⟩, _, snoc_mem_finSeqs h2 h3, rfl, (hsti _ _).mpr h4⟩
      simp [ZFSet.pair]
  exact ⟨⟨st, su, r₁, r₂, r₃, s₁, s₂⟩, hS, h, hP, hle, hF, hp₁, hp₂,
    ⟨h₆', h₇', h₁', h₂', h₃', h₄', h₅'⟩, ⟨hst, h₇, h₁, h₂, h₃, h₄, h₅⟩⟩

namespace StemModel

variable (h : StemModel ℙ St θ N I)

include h

/-- Members of the submodel. -/
theorem nodes (ht : t ∈ finSeqs ZFSet.omega) : t ∈ N :=
  elemSubmodel_countable_subset h.arith.model.mem h.arith.model.regular h.arith.model.omega
    h.arith.model.elem.2.2 h.seqs isCountableIn_finSeqs_omega ht

/-- **Rich sequences of successors in the submodel.** -/
theorem exists_rich (hC : C ∈ N) (hv : St C v) : ∃ E ∈ N, IsRich ℙ St C v E := by
  have hm := h.arith.model
  have hne := h.arith.nonempty
  have hω := h.arith.omega
  have hP := h.cond
  have hle := h.le
  have hsu : I.su ∈ N := h.info.su
  have hst : I.st ∈ N := h.info.st
  have hp₁ := h.subsets
  have hvN := h.nodes (h.stemmed.seq hv)
  have hI := h.correct
  have hvF := h.stemmed.seq hv
  let T (E : ZFSet.{u}) : Prop := (∀ j ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      ∃ k ∈ ZFSet.omega, n ∈ k ∧ ZFSet.pair j k ∈ E) ∧
    (∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ZFSet.pair j k ∈ E →
      ∃ Y ∈ ℙ.P, ZFSet.pair Y C ∈ ℙ.le ∧ ZFSet.pair Y (ZFSet.pair v k) ∈ I.su) ∧
    ∀ B ∈ powersetIn M ZFSet.omega, (∀ j ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      ∃ k ∈ B, n ∈ k ∧ ZFSet.pair j k ∈ E) → ∃ W ∈ ℙ.P, ZFSet.pair W C ∈ ℙ.le ∧
        ZFSet.pair W v ∈ I.st ∧ ∀ k ∈ ZFSet.omega, ∀ Y ∈ ℙ.P, ZFSet.pair Y W ∈ ℙ.le →
          ZFSet.pair Y (ZFSet.pair v k) ∈ I.su → k ∈ B
  have hT : BDef N fun ρ ↦ T (ρ 0) := by unfold T; bdef hne
  have key {E : ZFSet.{u}} (hE : E ⊆ ZFSet.prod ZFSet.omega ZFSet.omega) :
      T E ↔ IsRich ℙ St C v E := by
    constructor
    · rintro ⟨h1, h2, h3⟩
      refine ⟨hE, h1, fun j hj k hk h4 ↦ ?_, fun B hB h4 ↦ ?_⟩
      · obtain ⟨Y, hY, hYC, hYs⟩ := h2 j hj k hk h4
        exact ⟨Y, hY, hYC, ((hI.su _ _ _).mp hYs).2.2.2⟩
      · obtain ⟨W, hW, hWC, hWs, h5⟩ := h3 B hB h4
        exact ⟨W, hW, hWC, ((hI.st _ _).mp hWs).2.2, fun k hk Y hY hYW hYs ↦
          h5 k hk Y hY hYW ((hI.su _ _ _).mpr ⟨hY, hvF, hk, hYs⟩)⟩
    · rintro ⟨-, h1, h2, h3⟩
      refine ⟨h1, fun j hj k hk h4 ↦ ?_, fun B hB h4 ↦ ?_⟩
      · obtain ⟨Y, hY, hYC, hYs⟩ := h2 j hj k hk h4
        exact ⟨Y, hY, hYC, (hI.su _ _ _).mpr ⟨hY, hvF, hk, hYs⟩⟩
      · obtain ⟨W, hW, hWC, hWs, h5⟩ := h3 B hB h4
        exact ⟨W, hW, hWC, (hI.st _ _).mpr ⟨hW, hvF, hWs⟩, fun k hk Y hY hYW hYs ↦
          h5 k hk Y hY hYW ((hI.su _ _ _).mp hYs).2.2.2⟩
  obtain ⟨E, hE, hEr⟩ := h.stemmed.rich hv
  have hωM := omega_mem (M := M)
  obtain ⟨E', hE', h1⟩ := hm.pick (sep_mem_model hm h.relations (R := T) hT)
    ⟨E, ZFSet.mem_sep.mpr ⟨(mem_powersetIn (prod_mem hωM hωM)).mpr ⟨hE, hEr.sub⟩,
      (key hEr.sub).mpr hEr⟩⟩
  obtain ⟨h2, h3⟩ := ZFSet.mem_sep.mp h1
  exact ⟨E', hE', (key ((mem_powersetIn (prod_mem hωM hωM)).mp h2).2).mp h3⟩

/-- The statement `Fronted`, as a bounded formula. -/
def FrontB (P l st F X : ZFSet.{u}) : Prop := ∀ R ∈ P, ZFSet.pair R X ∈ l →
  ∃ t ∈ finSeqs ZFSet.omega, ∃ Y ∈ P, (ZFSet.pair Y X ∈ l ∧ ZFSet.pair Y t ∈ st ∧
    ∀ Z ∈ P, ZFSet.pair Z X ∈ l → ZFSet.pair Z t ∈ st → ZFSet.pair Z Y ∈ l) ∧
      ∃ d ∈ F, ZFSet.pair Y d ∈ l ∧ ∃ R' ∈ P, ZFSet.pair R' R ∈ l ∧ ZFSet.pair R' Y ∈ l

/-- **Sequences of conditions.** Let a property of conditions and numbers be given by a bounded
  formula with
parameters in the submodel. If the conditions with the property are dense with respect to pure
extensions, then the submodel contains a sequence of conditions with the property and with
  convergent
relative measures, and the sequence of the limits is arithmetical. -/
theorem exists_sequence (hE : E ∈ N) (hEd : Down ℙ E) {Ψ : ZFSet.{u} → ZFSet.{u} → Prop}
    (hΨ : BDef N fun ρ ↦ Ψ (ρ 0) (ρ 1)) (hex : ∀ i : ℕ, ∃ X₀ ∈ ℙ.P, ∃ t, St X₀ t ∧
      ∀ X, ℙ.Le X X₀ → St X t → ∃ X', ℙ.Le X' X ∧
        St X' t ∧ Ψ (zfNat i) X') :
    ∃ (X t : ℕ → ZFSet.{u}) (d : ℕ → ℕ → Str → ℝ), (∀ i, X i ∈ N ∧ X i ∈ ℙ.P ∧
      St (X i) (t i) ∧ Ψ (zfNat i) (X i) ∧ Reads ℙ St E (X i) (t i) (d i)) ∧
        Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ tab (d p.1) := by
  have hm := h.arith.model
  have hne := h.arith.nonempty
  have hω := h.arith.omega
  have hP := h.cond
  have hle := h.le
  have hF := h.seqs
  have hS := h.stemmed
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
    ∃ X ∈ ℙ.P, z = ZFSet.pair i X ∧ Ψ i X ∧ ReadF ℙ I E X) (by
      have h1 : BDef N fun ρ ↦ Ψ (ρ 1) (ρ 0) := bdef_reindex hΨ fun | 0 => 1 | _ => 0
      unfold ReadF NearF
      bdef hne [h1])
  obtain ⟨f, hf, h1, h2, h3⟩ := exists_uniformization hm hω hP hB
  have key (i : ℕ) : ∃ X ∈ N, X ∈ ℙ.P ∧ ZFSet.pair (zfNat i) X ∈ f := by
    obtain ⟨X₀, hX₀, t, ht, hd⟩ := hex i
    obtain ⟨X, hX, hXt, hXr⟩ := exists_reads hS hI hIM (hm.trans hE) hEd ht
    obtain ⟨X', hX', ht', hΨ'⟩ := hd X hX hXt
    obtain ⟨d, hd⟩ := hXr
    obtain ⟨Y, hY, hYf⟩ := h2 _ (zfNat_mem_omega i) X' hX'.mem_left (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, hX'.mem_left⟩, _, zfNat_mem_omega i, X',
        hX'.mem_left, rfl, hΨ', (readF_iff hI hEd hS ht').mpr ⟨d, hd.mono hX'⟩⟩)
    have hi := h.arith.nat i
    obtain ⟨Z, hZ, hZ'⟩ := hm.pick (sep_mem_model hm hP (R := fun X ↦ ZFSet.pair (zfNat i) X ∈ f)
      (by bdef hne)) ⟨Y, ZFSet.mem_sep.mpr ⟨hY, hYf⟩⟩
    exact ⟨Z, hZ, ZFSet.mem_sep.mp hZ'⟩
  choose X hXN hXP hXf using key
  have h4 (i : ℕ) : ∃ t d, St (X i) t ∧ Ψ (zfNat i) (X i) ∧ Reads ℙ St E (X i) t d := by
    obtain ⟨-, j, -, Y, -, he, h5, h6⟩ := ZFSet.mem_sep.mp (h1 _ (hXf i))
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨t, ht⟩ := hS.exists_stem _ (hXP i)
    obtain ⟨d, hd⟩ := (readF_iff hI hEd hS ht).mp h6
    exact ⟨t, d, ht, h5, hd⟩
  choose t d ht hΨX hd using h4
  refine ⟨X, t, d, fun i ↦ ⟨hXN i, hXP i, ht i, hΨX i, hd i⟩, ?_⟩
  have h5 := ar_of_bdef h.arith (R := fun i c _ _ _ ↦ ∃ X ∈ ℙ.P, ZFSet.pair i X ∈ f ∧
    LowF ℙ I E X c) (by
      unfold LowF
      bdef hne)
  refine (h5.comp h.arith.arithClosed (f := fun p : ℕ × ℕ ↦ (p.1, p.2, 0, 0, 0)) (.pair .fst (.pair
    .snd (.const _)))).of_iff fun ⟨i, c⟩ ↦ ?_
  constructor
  · rintro ⟨Y, hY, hYf, hl⟩
    obtain rfl := h3 _ (zfNat_mem_omega i) _ hY _ (hXP i) hYf (hXf i)
    exact (lowF_iff hI hS (ht i) (hd i) c).mp hl
  · exact fun hc ↦ ⟨_, hXP i, hXf i, (lowF_iff hI hS (ht i) (hd i) c).mpr hc⟩

end StemModel

end TopologyByExample.Forcing.RandomKept.Stem
