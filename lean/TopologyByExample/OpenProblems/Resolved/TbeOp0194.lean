/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Forcing.Cohen.Power
import TopologyByExample.Forcing.Cohen.Support
import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Cardinals.LeafBundle001
import TopologyByExample.Forcing.Principles.Coding

/-!
# Uniform ultrafilters with inverted characters

Following the Cohen forcing argument of Usuba, *Monotonicity of the ultrafilter
number function*, we add reals indexed by an increasing union of length ω₁.
At each step include all codes for traces based on earlier coordinates. On
the larger set a ground measure makes one stage sufficient per trace. On
the smaller set we use an ultrafilter of maximal character.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0194

open Forcing Forcing.TransitiveModel
open BetaNatAndUltrafilters

private abbrev Z := ZFSet.{0}

private def TracesIn (V : Set Z) [TransitiveModel V] : Prop :=
  ∃ I ∈ V, ∃ J ∈ V, ∃ Y ∈ V, ∃ U ∈ V, ∃ G ∈ V,
    HasInjectionIn V I (powersetIn V ZFSet.omega) ∧
    (∀ x ∈ I, ∃ i ∈ aleph1In V, x ∈ apply J i) ∧
    (∀ i ∈ aleph1In V, ¬ HasInjectionIn V I (apply J i)) ∧
    Y ∈ U ∧ (∀ A ∈ U, ¬ HasInjectionIn V A (aleph1In V)) ∧
    (∀ A ∈ U, ∀ B ∈ U, ∃ D ∈ U, D ⊆ A ∧ D ⊆ B) ∧
    ∀ A ∈ powersetIn V Y, ∃ B ∈ U, ∃ c ∈ I, ∀ y ∈ Y,
      (y ∈ A ∧ y ∈ B) ↔ ∃ p ∈ G, ZFSet.pair y p ∈ c

set_option maxHeartbeats 2000000 in
-- Forming the closed formula requires composing five nested existential quantifiers.
private theorem sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (M : Set Z) [TransitiveModel M]
      (ρ : ℕ → Z), (∀ i, ρ i ∈ M) → (Realize M φ ρ ↔ TracesIn M) := by
  unfold TracesIn
  zf_sentence

/-- A filter base of large sets with few traces and a bound on their number. -/
public def Hypothesis : Prop := TracesIn Set.univ

variable {V : Set Z} [TransitiveModel V] {Y I J : Z}

private noncomputable def step (V : Set Z) [TransitiveModel V] (Y _ r : Z) : Z :=
  let s := ZFSet.sUnion (ran r)
  s ∪ powersetIn V s ∪ powersetIn V
    (ZFSet.prod Y (powersetIn V (ZFSet.prod (ZFSet.prod s ZFSet.omega) (zfNat 2))))

private theorem step_def (hY : Y ∈ V) :
    Definable3 V (fun x r z ↦ z = step V Y x r) := by
  have h2 := zfNat_mem (M := V) 2
  unfold step
  zfdef

private theorem step_mem (hY : Y ∈ V) (x : Z) (_ : x ∈ V) (r : Z) (hr : r ∈ V) :
    step V Y x r ∈ V :=
  let h := sUnion_mem (ran_mem hr)
  union_mem (union_mem h (powersetIn_mem h))
    (powersetIn_mem (prod_mem hY (powersetIn_mem (prod_mem (prod_mem h omega_mem)
      (zfNat_mem 2)))))

private structure Chain (V : Set Z) [TransitiveModel V] (Y I J : Z) : Prop where
  mem : I ∈ V
  graph : J ∈ V
  cover : ∀ x ∈ I, ∃ i ∈ aleph1In V, x ∈ apply J i
  mono : ∀ i ∈ aleph1In V, ∀ j ∈ aleph1In V, i ∈ j → apply J i ⊆ apply J j
  small : ∀ i ∈ aleph1In V, ¬ HasInjectionIn V I (apply J i)
  codes : ∀ i ∈ aleph1In V, ∀ c ∈ V, c ⊆ ZFSet.prod Y
    (powersetIn V (ZFSet.prod (ZFSet.prod (apply J i) ZFSet.omega) (zfNat 2))) → c ∈ I

private theorem exists_chain (hY : Y ∈ V) : ∃ I J, Chain V Y I J := by
  let g := step V Y
  let J := wfRecGraph g (aleph1In V)
  let I := ZFSet.sUnion (ran J)
  have hJ : J ∈ V := wfRecGraph_mem (step_mem hY) (step_def hY) aleph1In_mem
  have hI : I ∈ V := sUnion_mem (ran_mem hJ)
  have val (i : Z) (hi : i ∈ aleph1In V) : apply J i = wfRec g i :=
    (wfRecGraph_props _ _).2.2 _ hi
  have sub (i j : Z) (hi : i ∈ aleph1In V) (hij : i ∈ j) :
      apply J i ⊆ ZFSet.sUnion (ran (wfRecGraph g j)) := by
    rw [val i hi]
    exact fun x hx ↦ ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨i,
      mem_wfRecGraph.mpr ⟨_, hij, rfl⟩⟩, hx⟩
  have inc (i : Z) (hi : i ∈ aleph1In V) : wfRec g i ⊆ I :=
    fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨i, mem_wfRecGraph.mpr ⟨_, hi, rfl⟩⟩, h⟩
  have nxt (i : Z) (hi : i ∈ aleph1In V) :
      g (insert i i) (wfRecGraph g (insert i i)) ⊆ I := by
    rw [← wfRec_eq g (insert i i)]
    exact inc _ (succ_mem_aleph1 hi)
  refine ⟨I, J, hI, hJ, ?_, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨s, hs, hxs⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨i, hi⟩ := mem_ran.mp hs
    obtain ⟨j, hj, he⟩ := mem_wfRecGraph.mp hi
    exact ⟨j, hj, by rw [val j hj, ← (ZFSet.pair_inj.mp he).2]; exact hxs⟩
  · intro i hi j hj hij
    rw [val j hj, wfRec_eq]
    exact fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (sub i j hi hij h))))
  · intro i hi hinj
    have hm := apply_mem hJ (trans aleph1In_mem hi)
    have h := sub i (insert i i) hi (ZFSet.mem_insert_iff.mpr (.inl rfl))
    have hn := sUnion_mem (ran_mem (wfRecGraph_mem (step_mem hY) (step_def hY)
      (trans aleph1In_mem (succ_mem_aleph1 hi))))
    refine not_hasInjectionIn_powersetIn hm (hasInjectionIn_trans (powersetIn_mem hm) hI hm
      (hasInjectionIn_of_subset (powersetIn_mem hm) ?_) hinj)
    intro x hx
    obtain ⟨hxM, hx'⟩ := (mem_powersetIn hm).mp hx
    exact nxt i hi (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr
      ((mem_powersetIn hn).mpr ⟨hxM, fun _ hy ↦ h (hx' hy)⟩)))))
  · intro i hi c hc hs
    have hm := apply_mem hJ (trans aleph1In_mem hi)
    have h := sub i (insert i i) hi (ZFSet.mem_insert_iff.mpr (.inl rfl))
    have hn := sUnion_mem (ran_mem (wfRecGraph_mem (step_mem hY) (step_def hY)
      (trans aleph1In_mem (succ_mem_aleph1 hi))))
    have h2 := zfNat_mem (M := V) 2
    refine nxt i hi (ZFSet.mem_union.mpr (.inr ((mem_powersetIn (prod_mem hY
      (powersetIn_mem (prod_mem (prod_mem hn omega_mem) h2)))).mpr ⟨hc, ?_⟩)))
    intro z hz
    obtain ⟨y, hy, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    obtain ⟨hpM, hp'⟩ := (mem_powersetIn (prod_mem (prod_mem hm omega_mem) h2)).mp hp
    refine ZFSet.pair_mem_prod.mpr ⟨hy, (mem_powersetIn
      (prod_mem (prod_mem hn omega_mem) h2)).mpr ⟨hpM, ?_⟩⟩
    intro w hw
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hp' hw)
    obtain ⟨x, hx, m, hm, rfl⟩ := ZFSet.mem_prod.mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h hx, hm⟩, hb⟩

private theorem Chain.bounded (h : Chain V Y I J) {A : Z}
    (ha : A ∈ antichainsIn V (cohenPoset V I h.mem)) :
    ∃ i ∈ aleph1In V, ∀ p ∈ A,
      p ⊆ ZFSet.prod (ZFSet.prod (apply J i) ZFSet.omega) (zfNat 2) := by
  obtain ⟨haM, hac⟩ := (mem_antichainsIn _).mp ha
  have hJ := h.graph
  have hA := sUnion_mem haM
  have hu : IsCountableIn V (ZFSet.sUnion A) := by
    refine isCountableIn_sUnion_of_isCountableIn haM (cohenPoset_hasCCC h.mem A haM hac) ?_
    intro p hp
    obtain ⟨hm, _, hf, hfin⟩ := (mem_cohenPoset_P h.mem).mp (hac.1 hp)
    exact isCountableIn_of_isFiniteIn hm (isFiniteIn_of_isFunction_dom_finite hm hf hfin)
  let D := dom (dom (ZFSet.sUnion A))
  have hd := dom_mem (dom_mem hA)
  have hc : IsCountableIn V D :=
    hasInjectionIn_trans hd (dom_mem hA) omega_mem (hasInjectionIn_domain (dom_mem hA))
      (hasInjectionIn_trans (dom_mem hA) hA omega_mem (hasInjectionIn_domain hA) hu)
  have hs : D ⊆ I := by
    intro x hx
    obtain ⟨m, hm⟩ := mem_dom.mp hx
    obtain ⟨b, hb⟩ := mem_dom.mp hm
    obtain ⟨p, hp, hz⟩ := ZFSet.mem_sUnion.mp hb
    exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp
      (((mem_cohenPoset_P h.mem).mp (hac.1 hp)).2.1 hz)).1).1
  obtain ⟨f, hf, hfn, hv⟩ := exists_selector_of_definable hd aleph1In_mem
    (P := fun x i ↦ x ∈ apply J i) (by zfdef) (fun x hx ↦ h.cover x (hs hx))
  obtain ⟨j, hj, hlt⟩ := exists_bound_lt_of_regular aleph1In_mem isRegularCardinalIn_aleph1In
    omega_mem_aleph1In (ran_mem hf) (fun x hx ↦ by
      obtain ⟨_, hx⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (hfn.1 hx)).2)
    ⟨_, omega_mem_aleph1In, hasInjectionIn_trans (ran_mem hf) hd omega_mem
      (hasInjectionIn_ran_of_func hd hf hfn) hc⟩
  refine ⟨j, hj, fun p hp z hz ↦ ?_⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp
    (((mem_cohenPoset_P h.mem).mp (hac.1 hp)).2.1 hz)
  obtain ⟨x, hx, m, hm, rfl⟩ := ZFSet.mem_prod.mp ha
  have hxD : x ∈ D := mem_dom.mpr ⟨m, mem_dom.mpr ⟨b, ZFSet.mem_sUnion.mpr ⟨p, hp, hz⟩⟩⟩
  have hi := hlt _ (mem_ran.mpr ⟨x, pair_apply_mem (isFunction_of_isFunc hfn)
    ((dom_eq_of_isFunc hfn).symm ▸ hxD)⟩)
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨h.mono _ (apply_mem_codomain hfn hxD) _ hj hi (hv x hxD), hm⟩, hb⟩

variable {κ U : Z}

private theorem large (h : IsSupercompactIn V κ)
    (u : IsNormalFineKappaCompleteUltrafilterIn V κ κ U)
    {A : Z} (ha : A ∈ U) : ¬ HasInjectionIn V A (aleph1In V) := by
  intro hinj
  obtain ⟨haM, hs⟩ := u.mem_subset_pKappaLambda h.1 h.1 ha
  obtain ⟨α, hα, hαi⟩ := hasInjectionIn_sUnion_lt_of_regular h.1 h.2.2.1 h.2.1 haM
    ⟨_, aleph1In_mem_of_isSupercompactIn h, hinj⟩
    fun x hx ↦ ((mem_pKappaLambdaIn h.1).mp (hs hx)).2.2
  have sub : κ ⊆ ZFSet.sUnion A := by
    intro x hx
    obtain ⟨z, hz⟩ := u.nonempty_of_mem (u.inter_mem _ ha _ (u.fine x hx))
    obtain ⟨hzA, hzx⟩ := ZFSet.mem_inter.mp hz
    exact ZFSet.mem_sUnion.mpr ⟨z, hzA, (ZFSet.mem_sep.mp hzx).2⟩
  exact h.2.2.1.1.2 _ hα (hasInjectionIn_trans h.1 (sUnion_mem haM) (trans h.1 hα)
    (hasInjectionIn_of_subset h.1 sub) hαi)

private theorem compress (h : IsSupercompactIn V κ)
    (u : IsNormalFineKappaCompleteUltrafilterIn V κ κ U)
    (s : Chain V (pKappaLambdaIn V κ κ) I J)
    {F : Z} (hf : F ∈ funsIn V (pKappaLambdaIn V κ κ)
      (antichainsIn V (cohenPoset V I s.mem))) :
    ∃ B ∈ U, ∃ c ∈ I, ∀ y ∈ pKappaLambdaIn V κ κ, ∀ p : Z,
      ZFSet.pair y p ∈ c ↔ y ∈ B ∧ p ∈ apply F y := by
  let Y := pKappaLambdaIn V κ κ
  have hy := pKappaLambdaIn_mem h.1 h.1
  have hJ := s.graph
  have h2 := zfNat_mem (M := V) 2
  obtain ⟨hfM, hfn⟩ := (mem_funsIn hy (antichainsIn_mem _)).mp hf
  let R (i y : Z) := ∀ p ∈ apply F y,
    p ⊆ ZFSet.prod (ZFSet.prod (apply J i) ZFSet.omega) (zfNat 2)
  have hr : Definable2 V R := by unfold R; zfdef
  obtain ⟨g, hg, hgn, hgv⟩ := exists_selector_of_definable aleph1In_mem (powersetIn_mem hy)
    (P := fun i b ↦ ∀ y ∈ Y, y ∈ b ↔ R i y) (by zfdef [hr]) fun i hi ↦ by
      have hiM := trans (aleph1In_mem (M := V)) hi
      refine ⟨ZFSet.sep (R i) Y, (mem_powersetIn hy).mpr
        ⟨sep_mem_of_definable (by zfdef [hr]) hy, ZFSet.sep_subset⟩, ?_⟩
      intro y hy
      rw [ZFSet.mem_sep, and_iff_right hy]
  obtain ⟨i, hi, hb⟩ := u.exists_mem_of_sUnion_mem h.1 h.1 (aleph1In_mem_of_isSupercompactIn h)
    hg hgn (u.mem_of_superset h.1 h.1 u.top_mem (sep_mem_of_definable (by zfdef) hy)
      ZFSet.sep_subset fun y hy ↦ by
        obtain ⟨i, hi, h⟩ := s.bounded (apply_mem_codomain hfn hy)
        exact ZFSet.mem_sep.mpr ⟨hy, i, hi, (hgv i hi y hy).mpr h⟩)
  let P := cohenPoset V I s.mem
  have hp := P.P_mem
  have hbM := trans u.mem hb
  let c := ZFSet.pairSep (fun y p ↦ y ∈ apply g i ∧ p ∈ apply F y) Y P.P
  have hc : c ∈ V := by
    have hiM := trans (aleph1In_mem (M := V)) hi
    exact pairSep_mem (by zfdef) hy hp
  refine ⟨_, hb, c, s.codes i hi c hc ?_, ?_⟩
  · intro z hz
    obtain ⟨y, hy, p, hp, rfl, hB, hF⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hy, (mem_powersetIn (prod_mem
      (prod_mem (apply_mem hJ (trans aleph1In_mem hi)) omega_mem) h2)).mpr
      ⟨trans P.P_mem hp, (hgv i hi y hy).mp hB p hF⟩⟩
  · intro y hy p
    change ZFSet.pair y p ∈ ZFSet.pairSep _ _ _ ↔ _
    rw [pair_mem_pairSep, and_iff_right hy]
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨((mem_antichainsIn _).mp
      (apply_mem_codomain hfn hy)).2.1 h.2, h⟩⟩

private theorem preserve (M : CTM.{0}) {P : ForcingPoset M.carrier}
    (hc : HasCCC M.carrier P) {G : Set Z} (hg : IsGeneric P G)
    {A B : Z} (ha : A ∈ M.carrier) (hb : B ∈ M.carrier)
    (hne : ¬ HasInjectionIn M.carrier A B) :
    ¬ HasInjectionIn (M.extend P hg).carrier A B := by
  have hm : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  have hk := cardIn_mem ha
  have hno : ¬ HasInjectionIn M.carrier (cardIn M.carrier A) B :=
    fun h ↦ hne (hasInjectionIn_trans ha hk hb (hasInjectionIn_cardIn ha) h)
  obtain ⟨a, hm', he⟩ := exists_mem_hasInjectionIn_of_not_hasInjectionIn hk (isOrdinal_cardIn ha)
    hb hno
  have hc' := ccc_preserves_cardinals M P hc hg hk (isCardinalIn_cardIn ha)
  exact fun h ↦ hc'.2 a hm' (hasInjectionIn_trans (hm hk) (hm ha) (hm (trans hk hm'))
    ((hasInjectionIn_cardIn_rev ha).mono hm)
    (hasInjectionIn_trans (hm ha) (hm hb) (hm (trans hk hm')) h (he.mono hm)))

private theorem model (M : CTM.{0}) (h : IsSupercompactIn M.carrier κ) :
    ∃ N : CTM.{0}, TracesIn N.carrier := by
  obtain ⟨U, hu, u⟩ := h.2.2.2 κ h.1 h.2.2.1.1.1 (fun _ hx ↦ hx)
  have hy := pKappaLambdaIn_mem h.1 h.1
  obtain ⟨I, J, s⟩ := exists_chain hy
  let P := cohenPoset M.carrier I s.mem
  obtain ⟨G, hg, -⟩ := exists_generic M P P.one_mem_P
  have hm : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  have hc : HasCCC M.carrier P := cohenPoset_hasCCC s.mem
  have ho := ccc_aleph1In_eq M P hc hg
  refine ⟨M.extend P hg, I, hm s.mem, J, hm s.graph, _, hm hy, U, hm hu,
    genericSet P G, genericSet_mem_genericExtension P hg.toIsFilter,
    cohenPoset_hasInjectionIn_powersetIn_omega M s.mem hg, ?_, ?_, u.top_mem, ?_, ?_, ?_⟩
  · rw [ho]
    exact s.cover
  · rw [ho]
    exact fun i hi ↦ preserve M hc hg s.mem (apply_mem s.graph (trans aleph1In_mem hi))
      (s.small i hi)
  · rw [ho]
    exact fun a ha ↦ preserve M hc hg (trans hu ha) aleph1In_mem (large h u ha)
  · exact fun a ha b hb ↦ ⟨_, u.inter_mem _ ha _ hb, fun _ hx ↦ (ZFSet.mem_inter.mp hx).1,
      fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩
  · intro A ha
    obtain ⟨τ, hτ, hn, rfl⟩ := ((mem_powersetIn (hm hy)).mp ha).1
    obtain ⟨F, hf, _, hv⟩ := ccc_nice_antichain_map M P hy hτ hn
    obtain ⟨B, hb, c, hci, he⟩ := compress h u s hf
    refine ⟨B, hb, c, hci, fun y hy ↦ ?_⟩
    rw [hv y hy G hg]
    constructor
    · rintro ⟨⟨p, hp, hpg⟩, hyb⟩
      exact ⟨p, (mem_genericSet hg.subset).mpr hpg, (he y hy p).mpr ⟨hyb, hp⟩⟩
    · rintro ⟨p, hpg, hpc⟩
      obtain ⟨hyb, hp⟩ := (he y hy p).mp hpc
      exact ⟨⟨p, hp, (mem_genericSet hg.subset).mp hpg⟩, hyb⟩

/-- Cohen forcing over a model with a supercompact cardinal realizes the trace bound. -/
public noncomputable def consistent : ConsistentRelativeToSupercompact Hypothesis := by
  apply Classical.choice
  obtain ⟨φ, hs, hφ⟩ := sentence
  refine ⟨φ, hs, hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _), ?_⟩
  intro M κ h
  obtain ⟨N, hn⟩ := model M h
  exact ⟨N, (hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _)).mpr hn⟩

open Set Filter Cardinal TopologicalSpace

variable {X : Type} {μ : Cardinal.{0}}

/-- A base for the ultrafilter and a local base in the Stone space have the same
minimum cardinality. -/
public theorem character_le_iff (p : Ultrafilter X) :
    topCharacterAt (Ultrafilter X) p ≤ μ ↔
      ∃ B : Set (Set X), #B ≤ μ ∧ (∀ b ∈ B, b ∈ p) ∧ ∀ A ∈ p, ∃ b ∈ B, b ⊆ A := by
  classical
  constructor
  · intro h
    have ne : {κ : Cardinal.{0} | ∃ D : Set (Set (Ultrafilter X)),
        (∀ U ∈ D, IsOpen U ∧ p ∈ U) ∧
        (∀ U, IsOpen U → p ∈ U → ∃ V ∈ D, V ⊆ U) ∧ #D = κ}.Nonempty :=
      ⟨_, {U | IsOpen U ∧ p ∈ U}, fun _ hU ↦ hU,
        fun U ho hp ↦ ⟨U, ⟨ho, hp⟩, Subset.rfl⟩, rfl⟩
    obtain ⟨D, hd, hb, he⟩ := csInf_mem ne
    have hd' (V : D) : ∃ b : Set X, b ∈ p ∧ {q : Ultrafilter X | b ∈ q} ⊆ V.val := by
      obtain ⟨_, ⟨A, rfl⟩, ha, hs⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open
        (hd _ V.property).2 (hd _ V.property).1
      exact ⟨A, ha, hs⟩
    choose b hm hs using hd'
    refine ⟨range b, mk_range_le.trans (he.le.trans h), forall_mem_range.mpr hm, ?_⟩
    intro A ha
    obtain ⟨V, hv, hV⟩ := hb _ (ultrafilter_isOpen_basic A) ha
    refine ⟨_, mem_range_self (f := b) ⟨V, hv⟩, fun x hx ↦ ?_⟩
    exact Ultrafilter.mem_pure.mp (show A ∈ (pure x : Ultrafilter X) from
      @hV (pure x) (hs ⟨V, hv⟩ (Ultrafilter.mem_pure.mpr hx)))
  · rintro ⟨B, hc, hm, hb⟩
    let d (A : Set X) := {q : Ultrafilter X | A ∈ q}
    refine le_trans (b := #(d '' B)) (csInf_le' ⟨_, ?_, ?_, rfl⟩) (mk_image_le.trans hc)
    · rintro _ ⟨A, hA, rfl⟩
      exact ⟨ultrafilter_isOpen_basic A, hm A hA⟩
    · intro U ho hp
      obtain ⟨_, ⟨A, rfl⟩, ha, hs⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hp ho
      obtain ⟨b, hB, hb'⟩ := hb _ ha
      exact ⟨_, mem_image_of_mem d hB, fun q hq ↦ hs (mem_of_superset hq hb')⟩

/-- Any instance of character inversion yields a uniform ultrafilter of small character. -/
public theorem of_inversion (h : CharacterInversionUniformUltrafilters) :
    UncountableCardinalUniformUltrafilterSmallCharacter := by
  obtain ⟨A, B, p, q, hA, _, hAB, _, hq, hlt⟩ := h
  have hunc : ¬ Countable B :=
    fun hc ↦ (aleph0_le_mk A).not_gt (hAB.trans_le (mk_le_aleph0))
  have hub : topCharacterAt (Ultrafilter A) p ≤ (2 : Cardinal) ^ #A := by
    refine (character_le_iff p).mpr ⟨{S | S ∈ p}, (mk_set_le _).trans mk_set.le,
      fun _ h ↦ h, fun S hs ↦ ⟨S, hs, Subset.rfl⟩⟩
  refine ⟨B, q, hunc, hq, hlt.trans_le (hub.trans ?_)⟩
  exact power_le_power_left (by norm_num) hAB.le

private theorem uniform_extension (hX : ℵ₀ ≤ #X) (F : Filter X)
    (hF : ∀ A ∈ F, #X ≤ #A) :
    ∃ p : Ultrafilter X, (∀ A ∈ p, #A = #X) ∧ ∀ A ∈ F, A ∈ p := by
  have zero : #(∅ : Set X) < #X := by simpa using aleph0_pos.trans_le hX
  let E : Filter X :=
    { sets := {A | ∃ B ∈ F, ∃ C : Set X, #C < #X ∧ B \ C ⊆ A}
      univ_sets := ⟨_, univ_mem, _, zero, subset_univ _⟩
      sets_of_superset := by
        rintro A D ⟨B, hb, C, hc, hs⟩ h
        exact ⟨B, hb, C, hc, hs.trans h⟩
      inter_sets := by
        rintro A D ⟨B, hb, C, hc, hs⟩ ⟨B', hb', C', hc', hs'⟩
        exact ⟨_, inter_mem hb hb', C ∪ C',
          (mk_union_le _ _).trans_lt (add_lt_of_lt hX hc hc'),
          fun _ h ↦ ⟨hs ⟨h.1.1, fun e ↦ h.2 (.inl e)⟩,
            hs' ⟨h.1.2, fun e ↦ h.2 (.inr e)⟩⟩⟩ }
  have : E.NeBot := by
    rw [neBot_iff, ne_eq, ← empty_mem_iff_bot]
    rintro ⟨B, hb, C, hc, hs⟩
    exact hc.not_ge ((hF B hb).trans (mk_le_mk_of_subset
      (sdiff_eq_empty.mp (subset_empty_iff.mp hs))))
  refine ⟨Ultrafilter.of E, ?_, fun A ha ↦ Ultrafilter.of_le E (show A ∈ E from
    ⟨A, ha, _, zero, sdiff_subset⟩)⟩
  intro A ha
  refine le_antisymm (mk_set_le A) (not_lt.mp fun h ↦ ?_)
  have hs : Aᶜ ∈ E := ⟨_, univ_mem, A, h, fun _ hx ↦ hx.2⟩
  exact Ultrafilter.compl_mem_iff_notMem.mp (Ultrafilter.of_le E hs) ha

/-- An independent family gives a uniform ultrafilter of the largest possible character.
Every member of the ultrafilter is contained in only finitely many of the generators. -/
public theorem maximal_character (X : Type) [Infinite X] :
    ∃ p : Ultrafilter X, (∀ A ∈ p, #A = #X) ∧
      (2 : Cardinal) ^ #X ≤ topCharacterAt (Ultrafilter X) p := by
  classical
  obtain ⟨e, -, he⟩ := Cardinals.exists_independent_family X
  let cell (P N : Finset (Set X)) := (⋂ s ∈ P, e s) ∩ (⋂ s ∈ N, (e s)ᶜ)
  let F : Filter X :=
    { sets := {A | ∃ P : Finset (Set X), ∀ Q, P ⊆ Q →
        ∃ N, Disjoint Q N ∧ cell Q N ⊆ A}
      univ_sets := ⟨∅, fun _ _ ↦ ⟨∅, disjoint_bot_right, subset_univ _⟩⟩
      sets_of_superset := by
        rintro A B ⟨P, h⟩ hab
        refine ⟨P, fun Q hq ↦ ?_⟩
        obtain ⟨N, hn, hs⟩ := h Q hq
        exact ⟨N, hn, hs.trans hab⟩
      inter_sets := by
        rintro A B ⟨P, h⟩ ⟨P', h'⟩
        refine ⟨P ∪ P', fun Q hq ↦ ?_⟩
        obtain ⟨N, hn, hs⟩ := h Q (Finset.subset_union_left.trans hq)
        obtain ⟨N', hn', hs'⟩ := h' Q (Finset.subset_union_right.trans hq)
        exact ⟨N ∪ N', Finset.disjoint_union_right.mpr ⟨hn, hn'⟩,
          fun x hx ↦ ⟨hs ⟨hx.1, mem_iInter₂.mpr fun s h ↦ mem_iInter₂.mp hx.2 s
            (Finset.mem_union.mpr (.inl h))⟩,
          hs' ⟨hx.1, mem_iInter₂.mpr fun s h ↦ mem_iInter₂.mp hx.2 s
            (Finset.mem_union.mpr (.inr h))⟩⟩⟩ }
  obtain ⟨p, hp, ext⟩ := uniform_extension (aleph0_le_mk X) F (by
    rintro A ⟨P, h⟩
    obtain ⟨N, hn, hs⟩ := h P Subset.rfl
    exact (he _ _ hn).ge.trans (mk_le_mk_of_subset hs))
  have gen (s : Set X) : e s ∈ p := by
    refine ext _ ⟨{s}, fun Q hQ ↦ ⟨∅, disjoint_bot_right, fun x hx ↦ ?_⟩⟩
    exact mem_iInter₂.mp hx.1 s (hQ (Finset.mem_singleton_self s))
  obtain ⟨B, hb, hm, hs⟩ := (character_le_iff p).mp le_rfl
  let L (b : B) : Set (Set X) := {s | b.val ⊆ e s}
  have fin (b : B) : (L b).Finite := by
    by_contra inf
    apply Ultrafilter.compl_mem_iff_notMem.mp _ (hm _ b.property)
    refine ext _ ⟨∅, fun Q _ ↦ ?_⟩
    obtain ⟨s, hs, hq⟩ := (show (L b).Infinite from inf).exists_notMem_finset Q
    refine ⟨{s}, Finset.disjoint_singleton_right.mpr hq, fun x hx hx' ↦ ?_⟩
    exact (mem_iInter₂.mp hx.2 s (Finset.mem_singleton_self _)) (hs hx')
  have cov : (univ : Set (Set X)) ⊆ ⋃ b, L b := by
    intro s _
    obtain ⟨b, h, h'⟩ := hs _ (gen s)
    exact mem_iUnion.mpr ⟨⟨b, h⟩, h'⟩
  let κ := topCharacterAt (Ultrafilter X) p
  have hle : #(Set X) ≤ max κ ℵ₀ := by
    have hω : ℵ₀ ≤ max κ ℵ₀ := le_max_right _ _
    rw [← mul_eq_self hω]
    exact mk_univ.ge.trans ((mk_le_mk_of_subset cov).trans ((mk_iUnion_le L).trans
      (mul_le_mul' (hb.trans (le_max_left _ _))
        (ciSup_le' fun b ↦ (mk_lt_aleph0_iff.mpr (fin b)).le.trans hω))))
  rw [mk_set] at hle
  exact ⟨p, hp, (le_max_iff.mp hle).resolve_right
    ((lt_of_le_of_lt (aleph0_le_mk X) (cantor #X)).not_ge)⟩

private theorem index_bound (hI : HasInjectionIn univ I (powersetIn univ ZFSet.omega))
    (hcov : ∀ x ∈ I, ∃ i ∈ aleph1In univ, x ∈ apply J i)
    (hsmall : ∀ i ∈ aleph1In univ, ¬ HasInjectionIn univ I (apply J i)) :
    ZFSet.card I < 2 ^ (ℵ₁ : Cardinal) := by
  obtain ⟨T, ⟨t⟩⟩ := UniverseCode.exists_type I
  obtain ⟨X, ⟨x⟩⟩ := UniverseCode.exists_type (aleph1In (univ : Set Z))
  let C (i : X) := t.preim (apply J (x.enc i))
  have small (i : X) : #(C i) < ZFSet.card I := by
    rw [← t.card_subsetCode]
    have hsub : t.subsetCode (C i) ⊆ apply J (x.enc i) := by
      intro z hz
      obtain ⟨a, ha, rfl⟩ := t.mem_subsetCode.mp hz
      exact ha
    exact (ZFSet.card_mono hsub).trans_lt (not_le.mp fun h ↦ hsmall _ (x.mem i)
      (hasInjectionIn_univ_iff.mpr h))
  have cov : (univ : Set T) ⊆ ⋃ i, C i := by
    intro a _
    obtain ⟨i, hi, h⟩ := hcov (t.enc a) (t.mem a)
    obtain ⟨j, rfl⟩ := (x.mem_iff i).mp hi
    exact mem_iUnion.mpr ⟨j, h⟩
  have hle : ZFSet.card I ≤ 2 ^ (ℵ₀ : Cardinal) := by
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, card_omega] at hI
    exact hI
  have hk := sum_lt_prod _ (fun _ : X ↦ ZFSet.card I) small
  rw [prod_const, lift_id, lift_id, ← x.card_eq, card_aleph1In_univ] at hk
  calc
    ZFSet.card I = #(univ : Set T) := by rw [mk_univ, t.card_eq]
    _ ≤ #(⋃ i, C i) := mk_le_mk_of_subset cov
    _ < ZFSet.card I ^ ℵ₁ := mk_iUnion_le_sum_mk.trans_lt hk
    _ ≤ (2 ^ (ℵ₀ : Cardinal)) ^ (ℵ₁ : Cardinal) := power_le_power_right hle
    _ = _ := by rw [← power_mul, mul_eq_max le_rfl aleph0_lt_aleph_one.le,
      max_eq_right aleph0_lt_aleph_one.le]

private theorem extract (h : Hypothesis) :
    ∃ (X : Type) (q : Ultrafilter X), ℵ₁ < #X ∧ (∀ A ∈ q, #A = #X) ∧
      topCharacterAt (Ultrafilter X) q < 2 ^ (ℵ₁ : Cardinal) := by
  obtain ⟨I, -, J, -, Y, -, U, -, G, -, hi, hcov, hs, hy, hl, hd, ht⟩ := h
  obtain ⟨T, ⟨t⟩⟩ := UniverseCode.exists_type I
  let S := {κ : Cardinal.{0} | ∃ B ∈ U, B ⊆ Y ∧ ZFSet.card B = κ}
  have hne : S.Nonempty := ⟨_, Y, hy, fun _ h ↦ h, rfl⟩
  obtain ⟨B, hb, hby, he⟩ := csInf_mem hne
  obtain ⟨X, ⟨x⟩⟩ := UniverseCode.exists_type B
  have hx : ℵ₁ < #X := by
    rw [← x.card_eq, ← card_aleph1In_univ, ← not_le, ← hasInjectionIn_univ_iff]
    exact hl B hb
  let F : Filter X :=
    { sets := {A | ∃ D ∈ U, D ⊆ B ∧ x.preim D ⊆ A}
      univ_sets := ⟨B, hb, fun _ h ↦ h, subset_univ _⟩
      sets_of_superset := by
        rintro A A' ⟨D, h, hs, ha⟩ h'
        exact ⟨D, h, hs, ha.trans h'⟩
      inter_sets := by
        rintro A A' ⟨D, h, hs, ha⟩ ⟨D', h', -, ha'⟩
        obtain ⟨E, he, he1, he2⟩ := hd D h D' h'
        exact ⟨E, he, fun _ hz ↦ hs (he1 hz), fun _ hz ↦ ⟨ha (he1 hz), ha' (he2 hz)⟩⟩ }
  obtain ⟨q, hq, ext⟩ := uniform_extension (aleph0_lt_aleph_one.trans hx).le F (by
    rintro A ⟨D, h, hs, ha⟩
    refine le_trans ?_ (mk_le_mk_of_subset ha)
    rw [← x.card_eq, he, ← x.card_subsetCode, x.subsetCode_preim hs]
    exact csInf_le' ⟨_, h, fun _ hz ↦ hby (hs hz), rfl⟩)
  refine ⟨X, q, hx, hq, lt_of_le_of_lt ?_ (index_bound hi hcov hs)⟩
  let C (i : T) := {y : X | ∃ p ∈ G, ZFSet.pair (x.enc y) p ∈ t.enc i}
  refine (character_le_iff q).mpr ⟨{c ∈ range C | c ∈ q},
    (mk_le_mk_of_subset (sep_subset _ _)).trans (mk_range_le.trans t.card_eq.ge),
    fun _ h ↦ h.2, ?_⟩
  intro A ha
  obtain ⟨D, hd', c, hc, hh⟩ := ht (x.subsetCode A) (mem_powersetIn_univ.mpr
    fun _ hz ↦ hby (x.subsetCode_subset A hz))
  obtain ⟨i, rfl⟩ := (t.mem_iff _).mp hc
  have eq : A ∩ x.preim D = C i := by
    ext y
    exact (and_congr x.enc_mem.symm Iff.rfl).trans (hh _ (hby (x.mem y)))
  obtain ⟨E, he', heb, hed⟩ := hd B hb D hd'
  refine ⟨_, ⟨eq.symm ▸ mem_range_self (f := C) i, inter_mem ha ?_⟩, inter_subset_left⟩
  exact ext _ ⟨_, he', heb, fun _ hz ↦ hed hz⟩

/-- In the Cohen model, some uniform ultrafilter on a larger set has character
strictly below the maximal character on the first uncountable cardinal. -/
public theorem proved2141 (h : Hypothesis) : CharacterInversionUniformUltrafilters := by
  obtain ⟨Y, q, hy, hq, hc⟩ := extract h
  obtain ⟨X, ⟨x⟩⟩ := UniverseCode.exists_type (aleph1In (univ : Set Z))
  have hx := x.card_eq.symm.trans card_aleph1In_univ
  have : Infinite X := aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.le.trans hx.ge)
  obtain ⟨p, hp, hm⟩ := maximal_character X
  rw [hx] at hm
  exact ⟨X, Y, p, q, inferInstance, aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.trans hy).le,
    hx.trans_lt hy, hp, hq, hc.trans_le hm⟩

/-- The same ultrafilter on the larger set has character smaller than its power set. -/
public theorem proved0194 (h : Hypothesis) :
    UncountableCardinalUniformUltrafilterSmallCharacter :=
  of_inversion (proved2141 h)

end TopologyByExample.OpenProblems.Resolved.TbeOp0194
