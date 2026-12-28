/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Basic
public import TopologyByExample.Forcing.TreeNormality.UnpredictableModel
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.Unpredictable.Swap
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.Unpredictable.Trees

/-!
# The unpredictability principle in the Mathias models

A Mathias condition with stem `s` and infinite part `A` stands for the infinite sets which consist
of the terms of `s` and of members of `A`. Adding the number `0` to a set which does not contain it,
and removing it from a set which contains it, gives an automorphism of order two of Mathias forcing.
A condition is fixed if `0` belongs to `A`, and otherwise only the stem changes. A condition whose
stem contains `0` is incompatible with one whose stem and infinite part do not contain `0`. So the
unpredictability principle holds in the Mathias models of Souslin's hypothesis, together with their
profiles.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel ProperIteration CoherentNormality UniverseProfile Mathias

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s t v A B X p q k : ZFSet.{u}}

/-! ### Increasing sequences and their sets of terms -/

private theorem notMem_ran_empty : v ∉ ran (∅ : ZFSet.{u}) := fun h ↦ by
  obtain ⟨a, ha⟩ := mem_ran.mp h
  exact ZFSet.notMem_empty _ ha

private theorem mem_ran_snoc : v ∈ ran (snoc s k) ↔ v = k ∨ v ∈ ran s := by
  constructor
  · intro h
    obtain ⟨a, ha⟩ := mem_ran.mp h
    rcases mem_snoc.mp ha with he | ha
    · exact .inl (ZFSet.pair_inj.mp he).2
    · exact .inr (mem_ran.mpr ⟨a, ha⟩)
  · rintro (rfl | h)
    · exact mem_ran.mpr ⟨_, mem_snoc.mpr (.inl rfl)⟩
    · obtain ⟨a, ha⟩ := mem_ran.mp h
      exact mem_ran.mpr ⟨a, mem_snoc.mpr (.inr ha)⟩

private theorem ran_subset_omega (h : Node ∅ ZFSet.omega s) (hv : v ∈ ran s) :
    v ∈ ZFSet.omega := by
  induction h with
  | base => exact (notMem_ran_empty hv).elim
  | step _ hk _ ih =>
    rcases mem_ran_snoc.mp hv with rfl | hv
    exacts [hk, ih hv]

private theorem mem_of_node (h : Node s A t) (hv : v ∈ ran t) : v ∈ ran s ∨ v ∈ A := by
  induction h with
  | base => exact .inl hv
  | step _ hk _ ih =>
    rcases mem_ran_snoc.mp hv with rfl | hv
    exacts [.inr hk, ih hv]

private theorem ran_mono (h : Node s A t) (hv : v ∈ ran s) : v ∈ ran t := by
  induction h with
  | base => exact hv
  | step _ _ _ ih => exact mem_ran_snoc.mpr (.inr ih)

/-- An increasing sequence is a node, if its new terms belong to the set and are larger than the
terms of the stem. -/
private theorem node_of_ran (ht : Node ∅ ZFSet.omega t) (hs : Node ∅ ZFSet.omega s)
    (h1 : ∀ v ∈ ran s, v ∈ ran t) (h2 : ∀ v ∈ ran t, v ∉ ran s → v ∈ A ∧ Above s v) :
    Node s A t := by
  induction ht generalizing s A with
  | base =>
    cases hs with
    | base => exact .base
    | step _ _ _ => exact (notMem_ran_empty (h1 _ (mem_ran_snoc.mpr (.inl rfl)))).elim
  | @step t k ht hk ha ih =>
    by_cases hks : k ∈ ran s
    · cases hs with
      | base => exact (notMem_ran_empty hks).elim
      | @step s l hs hl hsl =>
        have hlk : l = k := by
          rcases mem_ran_snoc.mp hks with h | h
          · exact h.symm
          · rcases mem_ran_snoc.mp (h1 l (mem_ran_snoc.mpr (.inl rfl))) with h' | h'
            · exact h'
            · exact (ZFSet.mem_asymm (hsl k h) (ha l h')).elim
        subst hlk
        have h3 : ∀ v ∈ ran t, v ∈ ran s := fun v hv ↦ by
          by_contra hvs
          have hvl : v ≠ l := fun h ↦ ZFSet.mem_irrefl _ (ha l (h ▸ hv))
          have h4 := (h2 v (mem_ran_snoc.mpr (.inr hv)) fun h ↦
            (mem_ran_snoc.mp h).elim hvl hvs).2 l (mem_ran_snoc.mpr (.inl rfl))
          exact ZFSet.mem_asymm h4 (ha v hv)
        have h5 : Node s ∅ t := ih hs (fun v hv ↦ (mem_ran_snoc.mp
          (h1 v (mem_ran_snoc.mpr (.inr hv)))).resolve_left fun h ↦
            ZFSet.mem_irrefl _ (hsl l (h ▸ hv))) fun v hv h ↦ (h (h3 v hv)).elim
        cases h5 with
        | base => exact .base
        | step _ h _ => exact (ZFSet.notMem_empty _ h).elim
    · have h3 := h2 k (mem_ran_snoc.mpr (.inl rfl)) hks
      exact .step (ih hs (fun v hv ↦ (mem_ran_snoc.mp (h1 v hv)).resolve_left fun h ↦
        hks (h ▸ hv)) fun v hv h ↦ h2 v (mem_ran_snoc.mpr (.inr hv)) h) h3.1 ha

private theorem eq_of_ran (ht : Node ∅ ZFSet.omega t) (hs : Node ∅ ZFSet.omega s)
    (h : ∀ v, v ∈ ran s ↔ v ∈ ran t) : s = t := by
  have h1 : Node s ∅ t := node_of_ran ht hs (fun v ↦ (h v).mp) fun v hv hn ↦
    (hn ((h v).mpr hv)).elim
  cases h1 with
  | base => rfl
  | step _ h' _ => exact (ZFSet.notMem_empty _ h').elim

/-! ### Changing the membership of zero -/

/-- The number `0` is a term of exactly one of the two sequences, and the other terms agree. -/
private def Toggle (s t : ZFSet.{u}) : Prop := ∀ v, v ∈ ran t ↔ (v ∈ ran s ↔ v ≠ ∅)

private theorem Toggle.symm (h : Toggle s t) : Toggle t s := fun v ↦ by
  have := h v
  tauto

private theorem empty_mem_of_mem (hk : k ∈ ZFSet.omega) (h : k ≠ ∅) : ∅ ∈ k := by
  have ho := isOrdinal_omega.{u}
  rcases (ho.mem ZFSet.omega_zero).mem_trichotomous (ho.mem hk) with h' | h' | h'
  · exact h'
  · exact (h h'.symm).elim
  · exact (ZFSet.notMem_empty _ h').elim

private theorem Toggle.above (h : Toggle s t) (hk : k ∈ ZFSet.omega) (hk0 : k ≠ ∅)
    (ha : Above s k) : Above t k := fun v hv ↦ by
  by_cases hv0 : v = ∅
  · exact hv0 ▸ empty_mem_of_mem hk hk0
  · exact ha v (((h v).mp hv).mpr hv0)

private theorem exists_toggle (hs : Node ∅ ZFSet.omega s) :
    ∃ t, Node ∅ ZFSet.omega t ∧ Toggle s t := by
  induction hs with
  | base =>
    refine ⟨snoc ∅ ∅, .step .base ZFSet.omega_zero fun v hv ↦ (notMem_ran_empty hv).elim,
      fun v ↦ ?_⟩
    have h := notMem_ran_empty (v := v)
    rw [mem_ran_snoc]
    tauto
  | @step s k hs hk ha ih =>
    by_cases hk0 : k = ∅
    · subst hk0
      refine ⟨∅, .base, fun v ↦ ?_⟩
      have h := notMem_ran_empty (v := v)
      have h' : v ∉ ran s := fun hv ↦ ZFSet.notMem_empty _ (ha v hv)
      rw [mem_ran_snoc]
      tauto
    · obtain ⟨t, ht, h⟩ := ih
      refine ⟨snoc t k, .step ht hk (h.above hk hk0 ha), fun v ↦ ?_⟩
      have h1 := h v
      have h2 : v = k → v ≠ ∅ := fun h ↦ h ▸ hk0
      rw [mem_ran_snoc, mem_ran_snoc]
      tauto

/-! ### The involution -/

/-- The stem of the image of the condition given by `s` and `A`. -/
private def Move (A s t : ZFSet.{u}) : Prop := (∅ ∈ A ∧ t = s) ∨ (∅ ∉ A ∧ Toggle s t)

private theorem Move.symm (h : Move A s t) : Move A t s :=
  h.imp (fun h ↦ ⟨h.1, h.2.symm⟩) fun h ↦ ⟨h.1, h.2.symm⟩

private theorem Move.unique (h : Move A s t) (h' : Move A s v) (ht : Node ∅ ZFSet.omega t)
    (hv : Node ∅ ZFSet.omega v) : t = v := by
  rcases h with ⟨h0, h⟩ | ⟨h0, h⟩ <;> rcases h' with ⟨h0', h'⟩ | ⟨h0', h'⟩
  · exact h.trans h'.symm
  · exact (h0' h0).elim
  · exact (h0 h0').elim
  · exact eq_of_ran hv ht fun x ↦ (h x).trans (h' x).symm

omit [TransitiveModel N] in
private theorem exists_move (h : Cond N s A) : ∃ t, Cond N t A ∧ Move A s t := by
  by_cases h0 : ∅ ∈ A
  · exact ⟨s, h, .inl ⟨h0, rfl⟩⟩
  · obtain ⟨t, ht, h1⟩ := exists_toggle h.incr
    exact ⟨t, ⟨ht.seq empty_mem_finSeqs_omega fun _ h ↦ h, ht, h.mem, h.inf, fun k hk ↦
      h1.above (h.inf.1 hk) (fun h ↦ h0 (h ▸ hk)) (h.above k hk)⟩, .inr ⟨h0, h1⟩⟩

omit [TransitiveModel N] in
private theorem notMem_ran (h : Cond N s A) (h0 : ∅ ∈ A) : v ∉ ran s :=
  fun hv ↦ ZFSet.notMem_empty _ (h.above _ h0 v hv)

omit [TransitiveModel N] in
/-- The involution preserves the order. -/
private theorem Move.node {s' t' : ZFSet.{u}} (h : Cond N s A) (hX : Cond N t X)
    (h' : Cond N s' A) (hX' : Cond N t' X) (hs : Move A s s') (ht : Move X t t')
    (hn : Node s A t) (hXA : X ⊆ A) : Node s' A t' := by
  rcases hs with ⟨h0, rfl⟩ | ⟨h0, hs⟩
  · rcases ht with ⟨-, rfl⟩ | ⟨-, ht⟩
    · exact hn
    · refine node_of_ran hX'.incr h.incr (fun v hv ↦ (notMem_ran h h0 hv).elim)
        fun v hv _ ↦ ⟨?_, fun w hw ↦ (notMem_ran h h0 hw).elim⟩
      by_cases hv0 : v = ∅
      · exact hv0 ▸ h0
      · exact (mem_of_node hn (((ht v).mp hv).mpr hv0)).resolve_left (notMem_ran h h0)
  · rcases ht with ⟨h1, -⟩ | ⟨-, ht⟩
    · exact (h0 (hXA h1)).elim
    have h2 (v : ZFSet.{u}) (h3 : v = ∅) : v ∈ ran t ↔ v ∈ ran s :=
      ⟨fun hv ↦ (mem_of_node hn hv).resolve_right (h3 ▸ h0), ran_mono hn⟩
    refine node_of_ran hX'.incr h'.incr (fun v hv ↦ ?_) fun v hv hvs ↦ ?_
    · have h3 := h2 v
      have h4 := hs v
      have h5 := ht v
      have h6 : v ∈ ran s → v ∈ ran t := ran_mono hn
      tauto
    · have h7 : v ∈ A := by
        have h3 := h2 v
        have h4 := hs v
        have h5 := ht v
        have h6 : v ∈ ran t → v ∈ ran s ∨ v ∈ A := mem_of_node hn
        tauto
      exact ⟨h7, h'.above v h7⟩

/-- The relation between the codes of a condition and of its image, with a pair of the set of finite
sequences and the set of natural numbers as parameter. -/
@[expose] def IsMoved (V : Set ZFSet.{u}) (p q c : ZFSet.{u}) : Prop :=
  ∃ F ∈ V, ∃ w ∈ V, c = ZFSet.pair F w ∧ ∃ s ∈ F, ∃ t ∈ F, CodeOn p s w ∧ CodeOn q t w ∧
    (∀ k ∈ w, snoc s k ∈ p ↔ snoc t k ∈ q) ∧ ∃ z ∈ w, z = ∅ ∧
      ((snoc s z ∈ p ∧ t = s) ∨ (snoc s z ∉ p ∧ ∀ v ∈ w, v ∈ ran t ↔ (v ∈ ran s ↔ v ≠ z)))

theorem isMoved_def : PureFormula fun V (ρ : ℕ → ZFSet.{u}) ↦ IsMoved V (ρ 0) (ρ 1) (ρ 2) :=
  -- After the four quantifiers `t, s, w, F` are the variables `0, 1, 2, 3`.
  .ex (.ex (((PureDelta0.isPair 1 0 4).and (PureDelta0.bex 1 (PureDelta0.bex 2
    ((delta0_codeOn 4 1 2).and ((delta0_codeOn 5 0 2).and
      ((PureDelta0.ball 2 ((PureDelta0.snoc_mem 5 2 0).iff (PureDelta0.snoc_mem 6 1 0))).and
        (PureDelta0.bex 2 ((PureDelta0.isEmpty 0).and
          (((PureDelta0.snoc_mem 5 2 0).and (PureDelta0.eq 1 2)).or
            ((PureDelta0.snoc_mem 5 2 0).not.and (PureDelta0.ball 3
              ((PureDelta0.mem_ran 0 2).iff ((PureDelta0.mem_ran 0 3).iff
                (PureDelta0.eq 0 1).not))))))))))))).toPureFormula))

private theorem isMoved_iff (h : Cond N s A) (h' : Cond N t B) :
    IsMoved N (code s A) (code t B) (ZFSet.pair (finSeqs ZFSet.omega) ZFSet.omega) ↔
      B = A ∧ Move A s t := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hc := code_mem (trans hF h.seq) h.mem
  have hc' := code_mem (trans hF h'.seq) h'.mem
  have hz : snoc s ∅ ∈ code s A ↔ ∅ ∈ A := snoc_mem_code h.seq h.inf.1 ZFSet.omega_zero
  constructor
  · rintro ⟨F, -, w, -, he, s', hs, t', ht, h1, h2, h3, _, -, rfl, h4⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨A', hA, he⟩ := (codeOn_iff hc hs).mp h1
    obtain ⟨rfl, rfl⟩ := h.code_inj hA he
    obtain ⟨B', hB, he⟩ := (codeOn_iff hc' ht).mp h2
    obtain ⟨rfl, rfl⟩ := h'.code_inj hB he
    have hBA : B = A := ZFSet.ext fun k ↦ by
      by_cases hk : k ∈ ZFSet.omega
      · rw [← snoc_mem_code h.seq h.inf.1 hk, h3 k hk, snoc_mem_code h'.seq h'.inf.1 hk]
      · exact iff_of_false (fun h ↦ hk (h'.inf.1 h)) fun h' ↦ hk (h.inf.1 h')
    refine ⟨hBA, h4.imp (And.imp_left hz.mp) fun ⟨h5, h6⟩ ↦ ⟨mt hz.mpr h5, fun v ↦ ?_⟩⟩
    by_cases hv : v ∈ ZFSet.omega
    · exact h6 v hv
    · have h7 := mt (ran_subset_omega h.incr) hv
      have h8 := mt (ran_subset_omega h'.incr) hv
      have h9 : v ≠ ∅ := fun h ↦ hv (h ▸ ZFSet.omega_zero)
      tauto
  · rintro ⟨rfl, hm⟩
    refine ⟨_, hF, _, omega_mem, rfl, s, h.seq, t, h'.seq, (codeOn_iff hc h.seq).mpr ⟨_, h, rfl⟩,
      (codeOn_iff hc' h'.seq).mpr ⟨_, h', rfl⟩, fun k hk ↦ ?_, ∅, ZFSet.omega_zero, rfl,
      hm.imp (And.imp_left hz.mpr) fun ⟨h5, h6⟩ ↦ ⟨mt hz.mp h5, fun v _ ↦ h6 v⟩⟩
    rw [snoc_mem_code h.seq h.inf.1 hk, snoc_mem_code h'.seq h'.inf.1 hk]

/-- The sequence with the only term `0`, with all positive numbers. -/
noncomputable abbrev zeroCode : ZFSet.{u} := code (snoc ∅ ∅) (tail (snoc ∅ ∅) ZFSet.omega)

private theorem cond_zeroCode : Cond N (snoc ∅ ∅) (tail (snoc ∅ ∅) ZFSet.omega) :=
  cond_top.node (.step .base ZFSet.omega_zero fun _ hv ↦ (notMem_ran_empty hv).elim)

theorem zeroCode_mem : zeroCode.{u} ∈ N :=
  code_mem (trans (finSeqs_mem_of_mem omega_mem) (cond_zeroCode (N := N)).seq)
    (cond_zeroCode (N := N)).mem

/-- Changing the membership of `0` gives an involution of Mathias forcing. -/
theorem hasInvolution_mathias (N : CTM.{u}) : letI := N.model
    HasInvolution IsMoved (ZFSet.pair (finSeqs ZFSet.omega) ZFSet.omega) zeroCode N
      (mathiasPoset N.carrier) := by
  classical
  have := N.model
  have hex (p : ZFSet.{u}) (hp : p ∈ (mathiasPoset N.carrier).P) : ∃ q, ∃ s t A,
      Cond N.carrier s A ∧ Cond N.carrier t A ∧ p = code s A ∧ q = code t A ∧ Move A s t := by
    obtain ⟨s, A, h, rfl⟩ := mem_mathiasP.mp hp
    obtain ⟨t, ht, hm⟩ := exists_move h
    exact ⟨_, s, t, A, h, ht, rfl, rfl, hm⟩
  let f (p : ZFSet.{u}) : ZFSet.{u} :=
    if h : p ∈ (mathiasPoset N.carrier).P then (hex p h).choose else ∅
  have hf {s t A : ZFSet.{u}} (h : Cond N.carrier s A) (h' : Cond N.carrier t A)
      (hm : Move A s t) : f (code s A) = code t A := by
    have hp := code_mem_P h
    obtain ⟨s', t', A', h1, h2, h3, h4, h5⟩ := (hex _ hp).choose_spec
    obtain ⟨rfl, rfl⟩ := h.code_inj h1 h3
    simp only [f, dite_eq_left hp]
    rw [h4, h5.unique hm h2.incr h'.incr]
  refine ⟨f, fun p hp ↦ ?_, fun p hp q hq ↦ ?_, fun p q hpq ↦ ?_, code_mem_P cond_zeroCode, ?_⟩
  · obtain ⟨s, A, h, rfl⟩ := mem_mathiasP.mp hp
    obtain ⟨t, ht, hm⟩ := exists_move h
    rw [hf h ht hm]
    exact ⟨code_mem_P ht, hf ht h hm.symm⟩
  · obtain ⟨s, A, h, rfl⟩ := mem_mathiasP.mp hp
    obtain ⟨t, B, h', rfl⟩ := mem_mathiasP.mp hq
    obtain ⟨t', ht, hm⟩ := exists_move h
    rw [isMoved_iff h h', hf h ht hm]
    constructor
    · rintro ⟨rfl, hm'⟩
      rw [hm'.unique hm h'.incr ht.incr]
    · intro he
      obtain ⟨rfl, rfl⟩ := h'.code_inj ht he
      exact ⟨rfl, hm⟩
  · obtain ⟨s, A, t, X, h, h', rfl, rfl, hn, hs⟩ := mem_mathiasLe.mp hpq
    obtain ⟨s', h1, hm⟩ := exists_move h
    obtain ⟨t', h2, hm'⟩ := exists_move h'
    rw [hf h h1 hm, hf h' h2 hm']
    exact code_le_code h1 h2 (hm.node h h' h1 h2 hm' hn hs) hs
  · have h : Cond N.carrier _ _ := cond_zeroCode
    obtain ⟨t, ht, hm⟩ := exists_move h
    have h0 : (∅ : ZFSet.{u}) ∈ ran (snoc ∅ ∅) := mem_ran_snoc.mpr (.inl rfl)
    have h1 : (∅ : ZFSet.{u}) ∉ tail (snoc ∅ ∅) ZFSet.omega := fun h1 ↦
      ZFSet.notMem_empty _ ((mem_tail.mp h1).2 _ h0)
    rw [hf h ht hm]
    rintro ⟨r, -, h2, h3⟩
    obtain ⟨v, X, h4, rfl, h5, -⟩ := (le_code_iff h).mp h2
    obtain ⟨h6, -⟩ := (code_le_code_iff ht h4).mp h3
    have h7 := (hm.resolve_left fun h ↦ h1 h.1).2 ∅
    rcases mem_of_node h6 (ran_mono h5 h0) with h8 | h8
    · exact (h7.mp h8).mp h0 rfl
    · exact h1 h8

/-- **The unpredictability principle in the Mathias models without Souslin trees**, with
`𝔰, 𝔟, 𝔡, non(ℳ) > ℵ₁`, `cov(ℳ) = ℵ₁` and Borel's conjecture, and with either value of
`2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_mathias_unpredictable (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnpredictabilityPrincipleIn N.carrier :=
  exists_unpredictable (exists_mathias_noTree power)
    (fun _ ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
    (fun _ ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
    (fun _ ↦ isDetermined_of_eq mathiasPoset supplies_mathias) isMoved_def
    (fun M ↦ have := M.model; pair_mem (finSeqs_mem_of_mem omega_mem) omega_mem)
    (fun M ↦ have := M.model; zeroCode_mem)
    fun _ ↦ supplies_mathias.mono fun N _ h ↦ h ▸ hasInvolution_mathias N

end TopologyByExample.Forcing.Unpredictable
