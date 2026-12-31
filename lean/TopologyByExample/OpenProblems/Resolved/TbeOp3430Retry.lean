/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Forcing.HittingRows.QSetModels
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.ConvergenceModels.OmegaHitting
import TopologyByExample.Forcing.PowerCollapse.Sequences
import TopologyByExample.Forcing.ProperModels.Stem
import TopologyByExample.OpenProblems.Resolved.SmallHitting
import TopologyByExample.Axioms.Independence.Club
import Mathlib.MeasureTheory.Function.Floor
import all TopologyByExample.OpenProblems.Resolved.TbeOp3430
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic

/-!
# Heredity of Borel τ to γ selection

Adapt the countable support construction in Forcing/HittingRows/AvoidPoset,
AvoidRows, AvoidIteration and QSetModels, written by Claude (Anthropic's AI model)
under the direction of David R. MacIver. At each coding stage let the bookkeeping
supply the entire almost disjoint family as well as the subset to separate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3430Retry

open Forcing TransitiveModel Hechler AvoidCoding ProperIteration ProperPreservation
open RowHitting
open BoundedQSet hiding target
open PartitionForcing hiding stagePoset
open PartitionForcing.Different

/-- Marked rows meet the separator finitely, and infinite rows almost disjoint from
all marked rows meet the separator infinitely. -/
@[expose] public def splitRows (W B L : ZFSet.{0}) : Prop :=
  ∀ ξ ∈ W, (ZFSet.pair ξ ZFSet.omega ∈ B →
    ¬ Often fun k ↦ k ∈ L ∧ ZFSet.pair ξ k ∈ B) ∧
    ((Often fun k ↦ ZFSet.pair ξ k ∈ B) →
      (∀ η ∈ W, ZFSet.pair η ZFSet.omega ∈ B →
        ¬ Often fun k ↦ ZFSet.pair ξ k ∈ B ∧ ZFSet.pair η k ∈ B) →
      Often fun k ↦ k ∈ L ∧ ZFSet.pair ξ k ∈ B)

/-- Separation for any list of ℵ₁ sets of integers. Column ω records the marks. -/
@[expose] public def separatesIn (N : Set ZFSet.{0}) [TransitiveModel N] : Prop :=
  ∀ B ∈ N, ∃ L ∈ N, splitRows (aleph1In N) B L

private theorem sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], (Satisfies N φ ↔ separatesIn N) :=
  HasSentence.of_uniform (by unfold separatesIn splitRows Often; uform_auto)

section Stage

variable {N : Set ZFSet.{0}} [TransitiveModel N] {W c g : ZFSet.{0}}

private def rows (W c g : ZFSet.{0}) := target (ZFSet.prod W W) c g

private def marks (W c g : ZFSet.{0}) := ZFSet.pairSep
  (fun p ξ ↦ ZFSet.pair p (ZFSet.pair ξ ZFSet.omega) ∈ c) g W

private theorem rows_mem (hW : W ∈ N) (hc : c ∈ N) (hg : g ∈ N) : rows W c g ∈ N := by
  unfold rows target
  exact sep_mem_of_definable (by zfdef) (prod_mem hW hW)

private theorem marks_mem (hW : W ∈ N) (hc : c ∈ N) (hg : g ∈ N) : marks W c g ∈ N := by
  have hw : ZFSet.omega.{0} ∈ N := omega_mem
  exact pairSep_mem (by zfdef) hg hW

private def cond (T : Set ZFSet.{0}) (X F w W c g x s : ZFSet.{0}) : Prop :=
  x ⊆ X ∧ (∀ v ∈ F, ZFSet.pair v w ∈ x ↔ v = s ∧ ¬ v = ∅) ∧
  ∀ v ∈ F, ∀ D ∈ T, D ⊆ w → (∀ m ∈ w, ∃ j ∈ w, m ∈ j ∧ j ∈ D) →
    (∀ k ∈ D, ZFSet.pair v k ∈ x) → ∃ ξ ∈ W, (∃ p ∈ g, ZFSet.pair p (ZFSet.pair ξ w) ∈ c) ∧
      ∀ m ∈ w, ∃ j ∈ w, m ∈ j ∧ j ∈ D ∧ j ∈ W ∧ ∃ p ∈ g, ZFSet.pair p (ZFSet.pair ξ j) ∈ c

private def order (T : Set ZFSet.{0}) (ρ : ℕ → ZFSet.{0}) : Prop :=
  ∃ s ∈ ρ 3, ∃ t ∈ ρ 3, cond T (ρ 2) (ρ 3) (ρ 4) (ρ 6) (ρ 9) (ρ 10) (ρ 0) s ∧
    cond T (ρ 2) (ρ 3) (ρ 4) (ρ 6) (ρ 9) (ρ 10) (ρ 1) t ∧ t ⊆ s ∧
    (∀ v ∈ ρ 3, ∀ k ∈ ρ 4, ZFSet.pair v k ∈ ρ 1 → ZFSet.pair v k ∈ ρ 0) ∧
    ∀ v ∈ ρ 3, ∀ k ∈ ρ 4, t ⊆ v → (∃ r ∈ ρ 3, r = snoc v k ∧ r ⊆ s) → ¬ ZFSet.pair v k ∈ ρ 1

open CanjarIteration in
private theorem pure_order : PureFormula order := by
  unfold order cond
  repeat' first
    | with_reducible refine PureFormula.iff ?_ ?_
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.isSnoc _ _ _).toPureFormula
    | with_reducible refine pure_all ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact (pair_pair_mem _ _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.isEmpty _).toPureFormula

omit [TransitiveModel N] in
private theorem cond_iff (X F x s : ZFSet.{0}) :
    cond N X F ZFSet.omega W c g x s ↔
    CondOn N X F ZFSet.omega W (rows W c g) (marks W c g) g x s := by
  unfold cond CondOn SmallOn rows marks target
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦
    forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
    imp_congr_right fun _ ↦ exists_congr fun ξ ↦ and_congr_right fun hξ ↦ ?_
  simp only [ZFSet.mem_sep, ZFSet.pair_mem_prod, pair_mem_pairSep, hξ, true_and, and_self_left]

private def stageData (M : Set ZFSet.{0}) [TransitiveModel M] : Iterand.Described M where
  form := order
  par := par (aleph1In M) ∅
  X := cells
  one := ∅
  pure := pure_order
  par_mem := par_mem aleph1In_mem (empty_mem M)
  X_mem := cells_mem
  one_mem := empty_mem M
  one_subset := ZFSet.empty_subset _
  poset := fun _ _ hN _ _ hc hg ↦ poset (hN aleph1In_mem)
    (rows_mem (hN aleph1In_mem) hc hg) (marks_mem (hN aleph1In_mem) hc hg) hg
  poset_one := fun _ _ _ _ _ _ _ ↦ rfl
  poset_subset := fun _ _ _ _ _ _ _ _ ↦ poset_subset
  form_iff := by
    intro N _ hN c g hc hg x hx y hy
    rw [poset_le hx hy]
    unfold order Below AvoidOn
    exact exists_congr fun s ↦ and_congr_right fun _ ↦ exists_congr fun t ↦
      and_congr_right fun _ ↦ and_congr (cond_iff _ _ _ _) (and_congr (cond_iff _ _ _ _) Iff.rfl)

end Stage

private theorem split_generic {N : CTM.{0}} {K : Set ZFSet.{0}}
    {W B c g : ZFSet.{0}} (hW : W ∈ N.carrier) (hc : c ∈ N.carrier) (hg : g ∈ N.carrier)
    (hw : ZFSet.omega ∈ W) (hs : ZFSet.omega ⊆ W)
    (hB : ∀ z ∈ ZFSet.prod W W, z ∈ B ↔ ∃ p ∈ g, ZFSet.pair p z ∈ c)
    {H : Set ZFSet.{0}} (hH : IsGeneric
      (poset hW (rows_mem hW hc hg) (marks_mem hW hc hg) hg) H)
    (hK : (N.extend _ hH).carrier ⊆ K) : ∃ L ∈ K, splitRows W B L := by
  have hr := rows_mem hW hc hg
  have hm := marks_mem hW hc hg
  have hS := rel_mem hW hm hg
  have hP := ForcingPoset.P_mem (poset hW hr hm hg)
  obtain ⟨e, he, hcopy⟩ := exists_isCopy (hW := hW) (hB := hr) (hc := hm) (hg := hg)
  obtain ⟨h1, h2, h3, h4⟩ := genericSet_spec hH
  have hsub := subset_genericExtension _ hH.one_mem
  have mark (ξ) : ZFSet.pair ∅ ξ ∈ rel W (marks W c g) g ↔ ξ ∈ W ∧
      ZFSet.pair ξ ZFSet.omega ∈ B := by
    rw [pair_mem_rel, target, ZFSet.mem_sep]
    refine and_congr_right fun hξ ↦ ?_
    rw [hB _ (ZFSet.pair_mem_prod.mpr ⟨hξ,hw⟩)]
    simp only [marks, pair_mem_pairSep,hξ,true_and,and_self_left]
  have row {ξ k} (hξ : ξ ∈ W) (hk : k ∈ ZFSet.omega) :
      ZFSet.pair ξ k ∈ rows W c g ↔ ZFSet.pair ξ k ∈ B := by
    have hh := ZFSet.pair_mem_prod.mpr ⟨hξ,hs hk⟩
    rw [rows, target, ZFSet.mem_sep, and_iff_right hh, hB _ hh]
  refine ⟨_, hK (Avoid.values_mem (hsub (Avoid.small_mem hr hS)) (hsub he) h1),
    fun ξ hξ ↦ ⟨fun h ho ↦ ?_, fun ho hd ↦ ?_⟩⟩
  · exact Avoid.not_often_values hcopy hr hS hP he h2 h3 h4 ((mark ξ).mpr ⟨hξ,h⟩)
      (ho.mono fun k hk h ↦ ⟨h.1,(row hξ hk).mpr h.2⟩)
  have haa : ∀ η, ZFSet.pair ∅ η ∈ rel W (marks W c g) g →
      ¬ Often fun k ↦ ZFSet.pair ξ k ∈ rows W c g ∧ ZFSet.pair η k ∈ rows W c g := by
    intro η hη hh
    obtain ⟨hη,h⟩ := (mark η).mp hη
    exact hd η hη h (hh.mono fun k hk h ↦ ⟨(row hξ hk).mp h.1, (row hη hk).mp h.2⟩)
  exact (Avoid.often_values hcopy hr hS hP he (trans hW hξ) h4
    (ho.mono fun k hk h ↦ (row hξ hk).mpr h) haa).mono fun k hk h ↦ ⟨h.1,(row hξ hk).mp h.2⟩

section Iteration

variable {M : CTM.{0}} {b : ZFSet.{0}} (hb : b ∈ M.carrier)

private abbrev sequenceSpec := (stageData M.carrier).spec hb

private theorem isTame_seq : IsTame (sequenceSpec hb) where
  pic := (stageData M.carrier).supplies_spec hb fun _ hN _ _ hc hg ↦
    isPicIn_poset (hN aleph1In_mem) (rows_mem (hN aleph1In_mem) hc hg)
      (marks_mem (hN aleph1In_mem) hc hg) hg
  rows := (stageData M.carrier).supplies_spec hb fun _ hN _ _ hc hg ↦
    rowPreservingFor_poset (hN aleph1In_mem) (rows_mem (hN aleph1In_mem) hc hg)
      (marks_mem (hN aleph1In_mem) hc hg) hg
  small := by
    intro γ P hcc hs
    have h : cells.{0} ∈ PartitionForcing.Small M.carrier :=
      cells_small aleph2In_mem aleph2_regular omega_mem_aleph2
    exact (stageData M.carrier).names_small hcc hs (fun _ hz ↦ small_trans h hz)
      (hasInjectionIn_trans cells_mem (tc_mem cells_mem) aleph1In_mem
        (hasInjectionIn_of_subset cells_mem (subset_tc _)) (small_size h))

private abbrev mixed := mix (sequenceSpec hb)
  (hechlerSpec M aleph2In_mem isOrdinal_aleph2In) (tasks_mem hb)

private theorem tame : IsTame (mixed hb) :=
  ⟨supplies_mix _ (isTame_seq hb).pic (isTame_hechler M).pic,
    supplies_mix _ (isTame_seq hb).rows (isTame_hechler M).rows,
    .mix _ (isTame_seq hb).small (isTame_hechler M).small⟩

private theorem all_pic : AllPic (mixed hb) :=
  allPic_mix _ (isTame_seq hb).pic (isTame_hechler M).pic

private theorem last_model (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) {G : Set ZFSet.{0}}
    (hG : IsGeneric (csIterPoset M (mixed hb) (ZFSet.mem_insert _ _)) G) :
    (SmallHittingIn (M.extend _ hG).carrier ∧ ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier) ∧
      separatesIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  have ha := all_pic hb
  have ht := tame hb
  have hf := isFunction_of_isFunc hbf
  refine ⟨⟨ha.smallHittingIn hCH (fun γ hγ K hK ↦ ht.rows.stage γ hγ K hK) hG,
    ha.not_bounding hCH hG (fun α hα ↦ ?_)⟩, ?_⟩
  · obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
    have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl
    exact ⟨β,hβ,hαβ,fun hβ K hK ↦ mix_of_notMem _ (supplies_hechler_addsDominating M _ _)
      hβ hs hK⟩
  have hPs : (csIterPoset M (mixed hb) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier :=
    Iterand.small_conditions_of_stage _ (ha.aleph2CC hCH) ht.small _ _
  have e1 : aleph1In N = aleph1In M.carrier := iter_aleph1 ha.proper (ZFSet.mem_insert _ _) hG
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hsm {ξ : ZFSet.{0}} (hξ : ξ ∈ aleph1In M.carrier) : ξ ∈ PartitionForcing.Small M.carrier :=
    ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hξ)
  change separatesIn N
  intro B hB
  rw [e1]
  obtain ⟨E, hE, ⟨-,hE1⟩, α, hα, hEX⟩ :=
    exists_smallName_of_small (ha.aleph2CC hCH) hPs hG (prod_mem h1 h1)
    (fun z hz ↦ by
      obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hz
      exact small_pair (hsm hi) (hsm hj))
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In) hB
  by_cases hem : E = ∅
  · have no {ξ k} (hξ : ξ ∈ aleph1In M.carrier) (hk : k ∈ ZFSet.omega) :
        ZFSet.pair ξ k ∉ B := by
      intro h
      obtain ⟨p,-,hp⟩ := (hEX α hα (fun _ t ↦ t) _
        (ZFSet.pair_mem_prod.mpr ⟨hξ,omega_subset_aleph1In hk⟩)).mp h
      exact ZFSet.notMem_empty _ (hem ▸ hp)
    refine ⟨∅,empty_mem N,fun ξ hξ ↦ ⟨fun _ h ↦ ?_,fun h _ ↦ ?_⟩⟩
    · obtain ⟨k,hk,-,-,h⟩ := h ∅ ZFSet.omega_zero
      exact no hξ hk h
    obtain ⟨k,hk,-,h⟩ := h ∅ ZFSet.omega_zero
    exact (no hξ hk h).elim
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs E hE α hα
  have hK := generic_upTo hG hβ
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  have hs : β ∈ tasks M b := (mem_tasks hf hβ hbβ).mpr ⟨hem,hE1⟩
  have hev := (stageData M.carrier).eval_of_sameStage hb (S := mixed hb) (.mix_left _ hs) hβ hK
  revert hH
  rw [hev]
  intro hH hsubW
  have hMK := subset_genericExtension _ hK.one_mem
  refine split_generic (hMK h1) (hMK (entry_mem hb (trans h2 hβ)))
    (genericSet_mem_genericExtension _ hK.toIsFilter)
    omega_mem_aleph1In omega_subset_aleph1In ?_ hH hsubW
  intro z hz
  rw [hEX β hβ hαβ z hz, entry_eq hf hbβ]
  exact exists_congr fun p ↦ and_congr_left' (mem_genericSet hK.subset).symm

end Iteration

/-- The joint hypothesis used for heredity. -/
@[expose] public def Hypotheses := Alpha.LaverPrinciples ∧ separatesIn Set.univ

/-- Countable support iteration of Hechler forcing and the avoiding posets. -/
public def consistent : ConsistentWithZFC Hypotheses where
  sentence := .and laverPrinciplesSentence sentence.choose
  isSentence := by
    change max _ _ = 0
    rw [isSentence_laverPrinciplesSentence, sentence.choose_spec.1]
    rfl
  faithful := and_congr laverPrinciplesSentence_univ_iff (sentence.choose_spec.2 _)
  model := by
    obtain ⟨M, hM⟩ := exists_isGround.{0} false
    obtain ⟨b,hb,hbf,hbs⟩ := PartitionForcing.exists_book (hM.gch rfl)
    obtain ⟨G,hG,-⟩ := exists_generic M (csIterPoset M (mixed hb) (ZFSet.mem_insert _ _))
      (ForcingPoset.one_mem_P _)
    exact ⟨M.extend _ hG, (and_congr (laverPrinciplesSentence_iff _)
      (sentence.choose_spec.2 _)).mpr (last_model hb hM.ch hbf hbs hG)⟩


open Set Cardinal Filter SelectionPrinciples TbeOp3430 Opit2Ch01To17
open UniverseCode

private theorem separator (h : separatesIn Set.univ) {X : Type} (hc : #X ≤ ℵ₁)
    (a : X → Set ℕ) (hi : ∀ x, (a x).Infinite)
    (had : ∀ x y, x ≠ y → (a x ∩ a y).Finite) (A : Set X) :
    ∃ L : Set ℕ, ∀ x, x ∈ A ↔ ¬ (L ∩ a x).Infinite := by
  let w := UniverseCode.ord aleph1In_univ_eq_omegaOneOrd
  have hw : #omegaOneOrd.ToType = ℵ₁ := by
    rw [mk_toType, omegaOneOrd, Ordinal.card_omega, Nat.cast_zero, zero_add]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hc.trans_eq hw.symm)
  let i (x : X) := w.enc (e x)
  have hinj : Function.Injective i := w.inj.comp e.injective
  let B := ZFSet.pairSep (fun ξ k ↦ ∃ x : X, ξ = i x ∧
    (k = ZFSet.omega ∧ x ∈ A ∨ k ∈ nat.subsetCode (a x))) (aleph1In univ)
    (insert ZFSet.omega ZFSet.omega)
  have mark (ξ) : ZFSet.pair ξ ZFSet.omega ∈ B ↔ ∃ x ∈ A, ξ = i x := by
    refine pair_mem_pairSep.trans ⟨?_,?_⟩
    · rintro ⟨-, -, x, hx, ⟨-, ha⟩ | ha⟩
      · exact ⟨x, ha, hx⟩
      obtain ⟨n, _, hn⟩ := nat.mem_subsetCode.mp ha
      exact (ZFSet.mem_irrefl _ (hn ▸ nat.mem n)).elim
    rintro ⟨x,ha,rfl⟩
    exact ⟨w.mem _, ZFSet.mem_insert _ _, x, rfl, .inl ⟨rfl,ha⟩⟩
  have row (x) (n) : ZFSet.pair (i x) (nat.enc n) ∈ B ↔ n ∈ a x := by
    refine pair_mem_pairSep.trans ⟨?_,fun hn ↦
      ⟨w.mem _, ZFSet.mem_insert_of_mem _ (nat.mem n), x, rfl, .inr (nat.enc_mem.mpr hn)⟩⟩
    rintro ⟨-, -, y, he, hy⟩
    obtain rfl := hinj he
    exact nat.enc_mem.mp (hy.resolve_left fun h ↦ ZFSet.mem_irrefl _ (h.1 ▸ nat.mem n))
  obtain ⟨L, -, hL⟩ := h B (mem_univ _)
  let D := {n | nat.enc n ∈ L}
  have hits (x) : (Often fun k ↦ k ∈ L ∧ ZFSet.pair (i x) k ∈ B) ↔ (D ∩ a x).Infinite := by
    rw [Often, unbounded_omega_iff]
    simp only [row]
    rfl
  refine ⟨D, fun x ↦ Iff.trans ?_ (not_congr (hits x))⟩
  have hh := hL (i x) (w.mem _)
  refine ⟨fun hx ↦ hh.1 ((mark _).mpr ⟨x,hx,rfl⟩), fun h' ↦ ?_⟩
  by_contra hx
  refine h' (hh.2 ?_ ?_)
  · rw [Often, unbounded_omega_iff]
    simpa only [row, ofPred_mem_eq] using hi x
  intro η _ hη
  obtain ⟨y,hy,rfl⟩ := (mark η).mp hη
  rw [Often, unbounded_omega_iff]
  simp only [row]
  exact fun h ↦ h (had x y (fun he ↦ hx (he ▸ hy)))

private theorem borel_small (h : separatesIn Set.univ) {X : Set ℝ} (hc : #X ≤ ℵ₁)
    (A : Set X) : IsBorelSet A := by
  obtain ⟨e,he⟩ := Countable.exists_injective_nat (ℕ × ℤ)
  let f (x : X) (n : ℕ) := e (n, ⌊n * (x.val : ℝ)⌋)
  have hinf (x : X) : (range (f x)).Infinite :=
    infinite_range_of_injective (fun _ _ hh ↦ (Prod.mk.inj (he hh)).1)
  have dis (x y : X) (hlt : x.val < y.val) : (range (f x) ∩ range (f y)).Finite := by
    have hp := sub_pos.mpr hlt
    obtain ⟨N,hN⟩ := exists_nat_gt (1 / (y.val - x.val))
    refine ((finite_Iic N).image (f x)).subset ?_
    rintro z ⟨⟨n,rfl⟩,m,hm⟩
    obtain ⟨rfl,hfloor⟩ := Prod.mk.inj (he hm)
    refine ⟨m,mem_Iic.mpr (le_of_not_gt fun h ↦ ?_),rfl⟩
    have hlt' := (div_lt_iff₀ hp).mp (hN.trans (Nat.cast_lt.mpr h))
    have hl := Int.floor_le ((m : ℝ) * x)
    rw [← hfloor] at hl
    linarith [Int.lt_floor_add_one ((m : ℝ) * y)]
  have had (x y : X) (hne : x ≠ y) : (range (f x) ∩ range (f y)).Finite := by
    rcases lt_or_gt_of_ne (show x.val ≠ y.val from fun h ↦ hne (Subtype.ext h)) with h | h
    · exact dis x y h
    rw [inter_comm]
    exact dis y x h
  obtain ⟨L, hL⟩ := separator h hc _ hinf had A
  let U (k : ℕ) := {x : X | k ∈ L ∩ range (f x)}
  have hu (k) : MeasurableSet (U k) := by
    by_cases hk : k ∈ L
    · have eq : U k = ⋃ n, {x : X | f x n = k} := by ext; simp [U,hk]
      rw [eq]
      apply MeasurableSet.iUnion
      intro n
      have hm : Measurable fun x : X ↦ f x n :=
        (measurable_of_countable (fun z : ℤ ↦ e (n,z))).comp
          ((measurable_const.mul measurable_subtypeVal).floor)
      exact hm (measurableSet_singleton k)
    simp [U,hk]
  have eq : A = (⋂ n : ℕ, ⋃ k > n, U k)ᶜ := by
    ext x
    rw [hL,mem_compl_iff]
    simp only [mem_iInter, mem_iUnion]
    exact not_congr ⟨fun h n ↦ by
      obtain ⟨k,hk,hn⟩ := h.exists_gt n
      exact ⟨k,hn,hk⟩, fun h ↦ infinite_of_forall_exists_gt fun n ↦ by
        obtain ⟨k,hn,hk⟩ := h n
        exact ⟨k,hk,hn⟩⟩
  rw [eq,borel_iff, ← BorelSpace.measurable_eq (α := X)]
  exact (MeasurableSet.iInter fun n ↦ MeasurableSet.iUnion fun k ↦
    MeasurableSet.iUnion fun _ ↦ hu k).compl


private theorem avoids {X : Set ℝ}
    (h : SelectionS1 (borelTauCovers X) (borelGammaCovers X)) : LaverSelections.Avoids X := by
  intro z
  let d (m : ℕ) := 1 / ((m : ℝ) + 1)
  let G (n m : ℕ) := {x : X | x.val = z n ∨ d m < |x.val - z n|}
  have hb (n m) : IsBorelSet (G n m) := by
    have hc : IsClosed {x : X | x.val = z n} :=
      isClosed_eq continuous_subtypeVal continuous_const
    have ho : IsOpen {x : X | d m < |x.val - z n|} :=
      isOpen_lt continuous_const ((continuous_subtypeVal.sub continuous_const).abs)
    rw [borel_iff, ← BorelSpace.measurable_eq (α := X)]
    exact hc.measurableSet.union ho.measurableSet
  have hl (x : X) (n : ℕ) : ∀ᶠ m in atTop, x ∈ G n m := by
    by_cases he : x.val = z n
    · exact Eventually.of_forall fun _ ↦ Or.inl he
    exact (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const
      (abs_pos.mpr (sub_ne_zero.mpr he))).mono fun _ hh ↦ Or.inr hh
  obtain ⟨g,hg⟩ := select_borel (tau_iff.mpr h) G hb hl
  exact ⟨fun i ↦ d (g i), fun _ ↦ by unfold d; positivity, fun x hx ↦ hg ⟨x,hx⟩⟩

private theorem of_surjection {X Y : Set ℝ} (h : ∀ A : Set X, IsBorelSet A)
    {f : X → Y} (hf : Function.Surjective f)
    (hx : SelectionS1 (borelTauCovers X) (borelGammaCovers X)) :
    SelectionS1 (borelTauCovers Y) (borelGammaCovers Y) := by
  intro U hu
  let p (A : Set Y) : Set X := f ⁻¹' A
  have hi : Function.Injective p := by
    intro A B he
    ext y
    obtain ⟨x,rfl⟩ := hf y
    exact Set.ext_iff.mp he x
  have pull (n) : p '' U n ∈ borelTauCovers X := by
    obtain ⟨hc,hh,-,hl,ht⟩ := hu n
    refine ⟨⟨hc.nonempty.image _, fun x ↦ ?_, ?_⟩, hh.image _, fun _ _ ↦ h _, fun x ↦ ?_,
      fun x y ↦ ?_⟩
    · obtain ⟨A,ha,hx⟩ := hc.covers (f x)
      exact ⟨p A,mem_image_of_mem _ ha,hx⟩
    · rintro ⟨A,ha,he⟩
      have he' : A = Set.univ := hi he
      exact hc.not_univ (he' ▸ ha)
    · refine ((hl (f x)).image hi.injOn).mono ?_
      rintro _ ⟨A,⟨ha,hx⟩,rfl⟩
      exact ⟨mem_image_of_mem _ ha,hx⟩
    rcases ht (f x) (f y) with h | h
    · left
      refine (h.image p).subset ?_
      rintro _ ⟨⟨A,ha,rfl⟩,hx,hy⟩
      exact ⟨A,⟨ha,hx,hy⟩,rfl⟩
    · right
      refine (h.image p).subset ?_
      rintro _ ⟨⟨A,ha,rfl⟩,hy,hx⟩
      exact ⟨A,⟨ha,hy,hx⟩,rfl⟩
  obtain ⟨V,hv,hg,-,-⟩ := hx _ pull
  choose W hw he using hv
  have eq : range V = p '' range W := by
    rw [← image_univ, ← image_univ, image_image]
    exact congrArg (fun f : ℕ → Set X ↦ f '' univ) (funext he).symm
  rw [eq] at hg
  refine ⟨W, hw, ⟨⟨range_nonempty _, fun y ↦ ?_, ?_⟩, (infinite_image_iff hi.injOn).mp
    hg.infinite, fun y ↦ ?_⟩, countable_range _, ?_⟩
  · obtain ⟨x,rfl⟩ := hf y
    obtain ⟨_,⟨A,ha,rfl⟩,hx⟩ := hg.covers x
    exact ⟨A,ha,hx⟩
  · exact fun ha ↦ hg.not_univ (mem_image_of_mem p ha)
  · obtain ⟨x,rfl⟩ := hf y
    refine (finite_image_iff hi.injOn).mp ((hg.finite_missing x).subset ?_)
    rintro _ ⟨A,⟨ha,hx⟩,rfl⟩
    exact ⟨mem_image_of_mem _ ha,hx⟩
  rintro _ ⟨n,rfl⟩
  exact (hu n).2.2.1 _ (hw n)

/-- In the model of the two hypotheses, every set with Borel τ to γ
selection has size at most ℵ₁ and all its subsets are Borel. -/
public theorem proved (h : Hypotheses) : TsabanS1BorelTauGammaHereditary := by
  classical
  intro X Y hsub hx
  by_cases he : IsEmpty Y
  · exact tau_of_countable
  obtain ⟨y⟩ := not_isEmpty_iff.mp he
  let f (x : X) : Y := if h : x.val ∈ Y then ⟨x,h⟩ else y
  have hf : Function.Surjective f := by
    intro z
    exact ⟨⟨z,hsub z.property⟩, by simp [f,z.property]⟩
  exact of_surjection (borel_small h.2 ((avoids hx).card_le h.1.1)) hf hx

end TopologyByExample.OpenProblems.Resolved.TbeOp3430Retry
