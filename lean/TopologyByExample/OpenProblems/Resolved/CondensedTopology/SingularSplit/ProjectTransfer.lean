/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectOrder
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectReflect
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Sequence.BinaryAll
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Predense sets of the small product remain predense

Consider the product of compact-promise factors over a model and the product over a larger model
with the same ordinals, with more labels and more promises. Suppose that for each code in the small
model there is a set of natural numbers such that all reals from which it can be recovered have
one color, which contains prescribed labels. Then every predense set of the small product in the
small model is predense in the large product.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project

open Forcing Forcing.TransitiveModel Forcing.OpenSplit Forcing.FSFrame Forcing.FilterMiller
open SplitModel SplitModel.TraceFamily TrivialAutomorphisms
open SplitModel.Factor (Keeps Valid)

/-- New reals of a single color. For each finite set of labels and each set `z` of tuples of natural
numbers there is a set `x` of natural numbers with the following property. All those reals in the
set `X` of tested reals which are new for `z` and `x` have the same color, and it contains the
labels. New reals belong to every submodel which contains `z` and `x`, and `x` is computed from
each of them and `z`. -/
def Supply (V : Set ZFSet.{u}) [TransitiveModel V] (X C I : ZFSet.{u}) : Prop :=
  ∀ s ∈ V, IsFiniteIn V s → s ⊆ I → ∀ z ∈ V, z ⊆ tuples →
    ∃ x : Set ℕ, Real V x ∧ ∃ A, s ⊆ A ∧
      ∀ y ∈ cantorRealsIn V, New V z x y → y ∈ X → apply C y = A

/-- Enough pairs of submodels such that the reals of the second one outside the first one have a
single color. The second one has to be larger, but no genericity is needed. -/
theorem Supply.of_models {V : Set ZFSet.{u}} [TransitiveModel V] {X C I : ZFSet.{u}}
    (h : ∀ s ∈ V, IsFiniteIn V s → s ⊆ I → ∀ z ∈ V, z ⊆ tuples →
      ∃ N N' : Set ZFSet.{u}, ∃ _ : TransitiveModel N, ∃ _ : TransitiveModel N',
        z ∈ N ∧ N ⊆ N' ∧ N' ⊆ V ∧ (∃ x : Set ℕ, Real N' x ∧ ¬ Real N x) ∧
          ∃ A, s ⊆ A ∧ ∀ y ∈ cantorRealsIn N', y ∉ N → y ∈ X → apply C y = A) :
    Supply V X C I := by
  intro s hs hsf hsI z hz hzt
  obtain ⟨N, N', _, _, hzN, hNN, hNV, ⟨x, hxN, hx⟩, A, hsA, hA⟩ := h s hs hsf hsI z hz hzt
  exact ⟨x, hNV hxN, A, hsA, fun y hy hn hyX ↦ hA y (mem_cantorRealsIn.2
    ⟨hn.mem N' hNV (hNN hzN) hxN, (mem_cantorRealsIn.1 hy).2⟩)
      (fun hyN ↦ hx (hn.recovers.real hzN hyN)) hyX⟩

assert_standard_axioms Supply.of_models

section Tables

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Values in a model at finitely many places are given by a function in the model. -/
theorem exists_table {S : Set ZFSet.{u}} (hS : S.Finite) (u : ZFSet.{u} → ZFSet.{u})
    (h : ∀ j ∈ S, j ∈ V ∧ u j ∈ V) : ∃ f ∈ V, ∀ j ∈ S, apply f j = u j := by
  obtain ⟨f, hf, -, hm⟩ := exists_isFiniteIn_of_finite (M := V)
    (hS.image fun j ↦ ZFSet.pair j (u j)) (by
      rintro - ⟨j, hj, rfl⟩
      exact pair_mem (h j hj).1 (h j hj).2)
  refine ⟨f, hf, fun j hj ↦ apply_eq_of_mem ⟨fun z hz ↦ ?_, fun a b c hb hc ↦ ?_⟩
    ((hm _).2 ⟨j, hj, rfl⟩)⟩
  · obtain ⟨i, -, rfl⟩ := (hm z).1 hz
    exact ⟨i, _, rfl⟩
  obtain ⟨i, -, hi⟩ := (hm _).1 hb
  obtain ⟨k, -, hk⟩ := (hm _).1 hc
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 hi
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 hk
  rfl

/-- The points protected at one position form a single promise. -/
theorem exists_kept {X E : ZFSet.{u}} (hX : X ∈ V) (h : Factor.Promises V X)
    (hE : E ∈ sepB V X) (n : ZFSet.{u}) : ∃ K ∈ X, ∀ y, y ∈ K ↔ Keeps X E n y := by
  have hw := prod_mem (M := V) omega_mem hX
  have hfin := finite_of_mem_finSubsetsIn hw hE
  have key (S : Set ZFSet.{u}) (hS : S.Finite) (hs : ∀ K ∈ S, K ∈ X) :
      ∃ K ∈ X, ∀ y, y ∈ K ↔ ∃ F ∈ S, y ∈ F := by
    induction S, hS using Set.Finite.induction_on with
    | empty => exact ⟨∅, h.empty, by simp⟩
    | @insert K S _ _ ih =>
      obtain ⟨L, hL, hy⟩ := ih fun F hF ↦ hs F (Or.inr hF)
      refine ⟨K ∪ L, h.union K (hs K (Or.inl rfl)) L hL, fun y ↦ ?_⟩
      rw [ZFSet.mem_union, hy]
      simp only [Set.mem_insert_iff, exists_eq_or_imp]
  have hs : {K | ZFSet.pair n K ∈ E}.Finite := by
    refine (hfin.image pairSnd).subset fun K hK ↦ ⟨_, hK, pairSnd_pair _ _⟩
  obtain ⟨K, hK, hy⟩ := key _ hs fun K hK ↦
    (ZFSet.pair_mem_prod.1 (subset_of_mem_finSubsetsIn hw hE hK)).2
  refine ⟨K, hK, fun y ↦ (hy y).trans ⟨?_, ?_⟩⟩
  · rintro ⟨F, hF, hyF⟩
    exact ⟨F, (ZFSet.pair_mem_prod.1 (subset_of_mem_finSubsetsIn hw hE hF)).2, hF, hyF⟩
  rintro ⟨F, -, hF, hyF⟩
  exact ⟨F, hF, hyF⟩

end Tables

/-- The two parts of a condition at a label. -/
theorem at_part {V : Set ZFSet.{u}} [TransitiveModel V] {I T Y p a : ZFSet.{u}} {hI : I ∈ V}
    {hT : T ∈ V} {hf : ZFSet.IsFunc I Y T} (hp : p ∈ (Factor.array hI hT hf).product.P)
    (ha : a ∈ dom p) : a ∈ I ∧
      apply p a = ZFSet.pair (pairFst (apply p a)) (pairSnd (apply p a)) ∧
      ZFSet.pair (pairFst (apply p a)) (pairSnd (apply p a)) ∈
        Factor.conditions V (apply T a) := by
  obtain ⟨h1, h2⟩ := (Factor.array hI hT hf).at_label hp ha
  replace h2 : apply p a ∈ Factor.conditions V (apply T a) := h2
  obtain ⟨b, _, F, _, he, _⟩ := ZFSet.mem_pairSep.1 h2
  have h3 : apply p a = ZFSet.pair (pairFst (apply p a)) (pairSnd (apply p a)) := by
    rw [he, pairFst_pair, pairSnd_pair]
  exact ⟨h1, h3, h3 ▸ h2⟩

/-- Some point protected by a condition has a node listed in a set of labels, positions and
nodes. -/
def Hits (V : Set ZFSet.{u}) [TransitiveModel V] (T p w : ZFSet.{u}) : Prop :=
  ∃ a ∈ dom p, ∃ i ∈ ZFSet.omega, ∃ x ∈ cantorRealsIn V, ∃ s ∈ rndBinSeqs,
    ZFSet.pair (ZFSet.pair a i) s ∈ w ∧ s ⊆ x ∧ Keeps (apply T a) (pairSnd (apply p a)) i x

variable {V₀ V : Set ZFSet.{u}} [TransitiveModel V₀] [TransitiveModel V]
  {X C I₀ T₀ I T Y₀ Y 𝒟 R q : ZFSet.{u}} {hI₀ : I₀ ∈ V₀} {hT₀ : T₀ ∈ V₀}
  {hf₀ : ZFSet.IsFunc I₀ Y₀ T₀} {hI : I ∈ V} {hT : T ∈ V} {hf : ZFSet.IsFunc I Y T}

/-- **Reflection of a condition.** For each condition of the large product there is a condition of
the small one with the same cylinders at the small labels, whose protected points hit all members
of a given set of finite lists, provided that the points protected by the large condition do. -/
theorem Inside.reflect (h : Inside V₀ V X C I₀ T₀ I T)
    (hO : ∀ α ∈ V, ZFSet.IsOrdinal α → α ∈ V₀) (hS : Supply V₀ X C I₀)
    (hq : q ∈ (Factor.array hI hT hf).product.P) (hR : R ∈ V₀)
    (hRs : R ⊆ finSubsetsIn V₀ (ZFSet.prod (ZFSet.prod I₀ ZFSet.omega) rndBinSeqs))
    (hhit : ∀ w ∈ R, Hits V T q w) :
    ∃ p ∈ (Factor.array hI₀ hT₀ hf₀).product.P, (∀ a, a ∈ dom p ↔ a ∈ dom q ∧ a ∈ I₀) ∧
      (∀ a ∈ dom p, pairFst (apply p a) = pairFst (apply q a)) ∧ ∀ w ∈ R, Hits V₀ T₀ p w := by
  classical
  let A := Factor.array hI₀ hT₀ hf₀
  let B := Factor.array hI hT hf
  have hω := omega_mem (M := V₀)
  have hB := rndBinSeqs_mem (M := V₀)
  let c (a : ZFSet.{u}) := pairFst (apply q a)
  let E (a : ZFSet.{u}) := pairSnd (apply q a)
  have hval (a) (ha : a ∈ dom q) : ZFSet.pair (c a) (E a) ∈ Factor.conditions V (apply T a) :=
    (at_part hq ha).2.2
  have hE (a) (ha : a ∈ dom q) : E a ∈ sepB V (apply T a) :=
    (Factor.mem_conditions.1 (hval a ha)).2.1
  have hTa (a) : apply T a ∈ V := Factor.entry_mem hT a
  have hcA (a) (ha : a ∈ dom q) : c a ∈ sepA V₀ :=
    stems V₀ V ▸ (Factor.mem_conditions.1 (hval a ha)).1
  -- the active labels
  have hQf : {a | a ∈ dom q ∧ a ∈ I₀}.Finite := (B.finite hq).subset fun _ h ↦ h.1
  obtain ⟨Q, hQ, hQfin, hQm⟩ := exists_isFiniteIn_of_finite (M := V₀) hQf
    fun a ha ↦ trans hI₀ ha.2
  -- the coordinates
  have hJf : (⋃ a ∈ {a | a ∈ dom q ∧ a ∈ I₀},
      (fun z ↦ ZFSet.pair a (pairFst z)) '' {z | z ∈ E a}).Finite := hQf.biUnion fun a ha ↦
    (finite_of_mem_finSubsetsIn (prod_mem omega_mem (hTa a)) (hE a ha.1)).image _
  obtain ⟨J, hJ, hJfin, hJm'⟩ := exists_isFiniteIn_of_finite (M := V₀) hJf fun j hj ↦ by
    obtain ⟨a, ha, z, hz, rfl⟩ := Set.mem_iUnion₂.1 hj
    obtain ⟨n, hn, F, -, rfl⟩ := ZFSet.mem_prod.1
      (subset_of_mem_finSubsetsIn (prod_mem omega_mem (hTa a)) (hE a ha.1) hz)
    simp only [pairFst_pair]
    exact pair_mem (trans hI₀ ha.2) (trans hω hn)
  have hJm {j} : j ∈ J ↔ ∃ a ∈ dom q, a ∈ I₀ ∧ ∃ n ∈ ZFSet.omega, ∃ F ∈ apply T a,
      ZFSet.pair n F ∈ E a ∧ j = ZFSet.pair a n := by
    rw [hJm']
    constructor
    · intro hj
      obtain ⟨a, ha, z, hz, rfl⟩ := Set.mem_iUnion₂.1 hj
      obtain ⟨n, hn, F, hF, rfl⟩ := ZFSet.mem_prod.1
        (subset_of_mem_finSubsetsIn (prod_mem omega_mem (hTa a)) (hE a ha.1) hz)
      exact ⟨a, ha.1, ha.2, n, hn, F, hF, hz, by simp only [pairFst_pair]⟩
    rintro ⟨a, ha, ha', n, -, F, -, hF, rfl⟩
    exact Set.mem_iUnion₂.2 ⟨a, ⟨ha, ha'⟩, _, hF, by simp only [pairFst_pair]⟩
  have hJa {j} (hj : j ∈ J) : pairFst j ∈ dom q ∧ pairFst j ∈ I₀ ∧ pairSnd j ∈ ZFSet.omega ∧
      j = ZFSet.pair (pairFst j) (pairSnd j) := by
    obtain ⟨a, ha, ha', n, hn, F, -, hF, rfl⟩ := hJm.1 hj
    simp only [pairFst_pair, pairSnd_pair, and_true]
    exact ⟨ha, ha', hn⟩
  -- the compact sets
  let K (j : ZFSet.{u}) := ZFSet.sep
    (fun y ↦ Keeps (apply T (pairFst j)) (E (pairFst j)) (pairSnd j) y) (cantorRealsIn V)
  have hK (j) (hj : j ∈ J) : K j ∈ apply T (pairFst j) := by
    obtain ⟨ha, ha', -⟩ := hJa hj
    obtain ⟨L, hL, hy⟩ := exists_kept (hTa _) (h.promises _ ha') (hE _ ha) (pairSnd j)
    convert hL using 1
    ext y
    rw [ZFSet.mem_sep, hy]
    exact and_iff_right_of_imp fun hk ↦ (h.large _ ha' L hL).1.2 ((hy y).2 hk)
  have hKm {j y} (hy : y ∈ K j) := ZFSet.mem_sep.1 hy
  have hKl (j) (hj : j ∈ J) := h.large _ (hJa hj).2.1 _ (hK j hj)
  have hrank (j) (hj : j ∈ J) : ∃ idx ρ, Ranking (K j) idx ρ (aleph1In V) :=
    exists_ranking (hKl j hj).1.1 (hKl j hj).1.2 (hKl j hj).2.1 (hKl j hj).2.2
  choose! idx ρ hrank using hrank
  have hsupp (j) (hj : j ∈ J) := h.trace _ (hJa hj).2.1 _ (hK j hj)
  choose! L hL hLK using hsupp
  have hE₀ := cantorRealsIn_mem (M := V₀)
  have hX := h.test
  have hL' (j) (hj : j ∈ J) := (mem_allowed hX).1 (hL j hj)
  -- the tables of old points and of forbidden nodes
  obtain ⟨o, ho, hoj⟩ := exists_table (V := V₀) hJfin.finite L fun j hj ↦
    ⟨trans hJ hj, (hL' j hj).1.1⟩
  obtain ⟨r, hr, hra⟩ := exists_table (V := V₀) hQfin.finite c fun a ha ↦
    ⟨trans hQ ha, trans sepA_mem (hcA a ((hQm a).1 ha).1)⟩
  have hJQ {j} (hj : j ∈ J) : pairFst j ∈ Q := (hQm _).2 ⟨(hJa hj).1, (hJa hj).2.1⟩
  let O := ZFSet.pairSep (fun j x ↦ x ∈ X → x ∈ apply o j) J (cantorRealsIn V₀)
  let U := ZFSet.pairSep (fun j s ↦ ZFSet.pair (pairSnd j) s ∈ apply r (pairFst j)) J rndBinSeqs
  -- the requirements
  have hP : ZFSet.prod J rndBinSeqs ∈ V₀ := prod_mem hJ hB
  have hFc : IsCountableIn V₀ (finSubsetsIn V₀ (ZFSet.prod J rndBinSeqs)) :=
    isCountableIn_finSubsetsIn hP (isCountableIn_prod hJ hB
      (isCountableIn_of_isFiniteIn hJ hJfin) isCountableIn_rndBinSeqs)
  have hFm := finSubsetsIn_mem hP
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hFm hω
    (empty_mem_finSubsetsIn hP) hFc
  let Lists (n w : ZFSet.{u}) := ∀ j ∈ J, ∀ s ∈ rndBinSeqs,
    ZFSet.pair j s ∈ apply e n ↔ ZFSet.pair j s ∈ w
  have hlists : Definable2 V₀ Lists := by
    unfold Lists
    zfdef
  let N := ZFSet.sep (fun n ↦ ∃ w ∈ R, Lists n w) ZFSet.omega
  let W := ZFSet.pairSep (fun n y ↦ y ∈ apply e n) ZFSet.omega (ZFSet.prod J rndBinSeqs)
  let D : Data V₀ :=
    { J := J, δ := aleph1In V, O := O, U := U, W := W, N := N
      memJ := hJ
      memδ := hO _ aleph1In_mem isOrdinal_aleph1In
      memO := pairSep_mem (by zfdef) hJ hE₀
      memU := pairSep_mem (by zfdef) hJ hB
      memW := pairSep_mem (by zfdef) hω hP
      memN := sep_mem_of_definable (by zfdef [hlists]) hω
      subN := ZFSet.sep_subset
      ord := isOrdinal_aleph1In
      real := fun j x hx ↦ (pair_mem_pairSep.1 hx).2.1 }
  have hfits : Fits D K idx ρ := by
    refine ⟨hJfin.finite, fun j hj x hx ↦ (mem_cantorRealsIn.1 (hKm hx).1).2, hrank,
      fun j hj x hx hv ↦ ?_, fun j hj x hx s hs hsx ↦ ?_, fun n hn ↦ ?_⟩
    · have hx₀ : x ∈ cantorRealsIn V₀ :=
        mem_cantorRealsIn.2 ⟨hv, (mem_cantorRealsIn.1 (hKm hx).1).2⟩
      exact pair_mem_pairSep.2 ⟨hj, hx₀, fun hxX ↦ (hoj j hj).symm ▸ hLK j hj x hx hxX⟩
    · obtain ⟨-, hs, hU⟩ := pair_mem_pairSep.1 hs
      rw [hra _ (hJQ hj)] at hU
      obtain ⟨ha, -, hn, -⟩ := hJa hj
      exact (Factor.mem_conditions.1 (hval _ ha)).2.2 _ hn x (hKm hx).1 (hKm hx).2
        ⟨s, hs, hU, hsx⟩
    obtain ⟨hnω, w, hw, hli⟩ := ZFSet.mem_sep.1 (show n ∈ N from hn)
    obtain ⟨a, haq, i, hi, x, hx, s, hs, hsw, hsx, hk⟩ := hhit w hw
    have haI : a ∈ I₀ := (ZFSet.pair_mem_prod.1 (ZFSet.pair_mem_prod.1 (subset_of_mem_finSubsetsIn
      (prod_mem (prod_mem hI₀ hω) hB) (hRs hw) hsw)).1).1
    have hj : ZFSet.pair a i ∈ J :=
      let ⟨F, h4, h5, _⟩ := hk
      hJm.2 ⟨a, haq, haI, i, hi, F, h4, h5, rfl⟩
    refine ⟨_, hj, x, ZFSet.mem_sep.2 ⟨hx, ?_⟩, s, hs, pair_mem_pairSep.2
      ⟨hnω, ZFSet.pair_mem_prod.2 ⟨hj, hs⟩, (hli _ hj s hs).2 hsw⟩, hsx⟩
    rw [pairFst_pair, pairSnd_pair]
    exact hk
  obtain ⟨z, hz, hzt, hsmall⟩ := hfits.exists_small
  obtain ⟨x, hx, S, hQS, hcol⟩ := hS Q hQ hQfin (fun a ha ↦ ((hQm a).1 ha).2) z hz hzt
  obtain ⟨F, hF⟩ := hsmall x hx
  -- the new sets are small promises
  have hFT (j) (hj : j ∈ J) : F j ∈ apply T₀ (pairFst j) := by
    obtain ⟨-, haI, -⟩ := hJa hj
    have haV := trans hI₀ haI
    rw [h.small _ haI, family_iff hX h.color haV]
    refine ⟨⟨hF.mem j hj, hF.real j hj⟩, hF.countable j hj, hF.closed j hj, ?_⟩
    obtain ⟨h1, h2⟩ := (colors_iff (K := L j) hX h.color haV).2
      ⟨_, hL j hj, fun _ hx _ ↦ hx⟩
    have hpt (y) (hy : y ∈ F j) (hyX : y ∈ X) : y ∈ L j ∨ apply C y = S := by
      rcases hF.point j hj y hy with h3 | h3
      · exact Or.inl (hoj j hj ▸ (pair_mem_pairSep.1 h3).2.2 hyX)
      exact Or.inr (hcol y (hF.real j hj hy) h3 hyX)
    constructor
    · refine (h1.insert S).subset ?_
      rintro - ⟨y, ⟨hy, hy'⟩, rfl⟩
      rcases hpt y hy hy' with h3 | h3
      exacts [Or.inr ⟨y, ⟨h3, hy'⟩, rfl⟩, Or.inl h3]
    refine h2.subset ?_
    rintro y ⟨hy, hy', hya⟩
    rcases hpt y hy hy' with h3 | h3
    exacts [⟨h3, hy', hya⟩, (hya (h3 ▸ hQS (hJQ hj))).elim]
  -- the small condition
  obtain ⟨p, hp, hpd, hpa⟩ := A.assemble (S := {a | a ∈ Q}) hQfin.finite
    (fun a ha ↦ ((hQm a).1 ha).2)
    (fun a y ↦ ∃ G, y = ZFSet.pair (c a) G ∧ ∀ j ∈ J, pairFst j = a → ∀ x ∈ F j,
      Keeps (apply T₀ a) G (pairSnd j) x) fun a ha ↦ by
    obtain ⟨haq, haI⟩ := (hQm a).1 ha
    have hfin : {j | j ∈ J ∧ pairFst j = a}.Finite := hJfin.finite.subset fun _ h ↦ h.1
    obtain ⟨G, hG, hGm⟩ := exists_mem_finSubsetsIn (M := V₀)
      (A := ZFSet.prod ZFSet.omega (apply T₀ a)) (prod_mem hω (Factor.entry_mem hT₀ a))
      (S := (fun j ↦ ZFSet.pair (pairSnd j) (F j)) '' {j | j ∈ J ∧ pairFst j = a})
      (hfin.image _) (by
        rintro - ⟨j, ⟨hj, rfl⟩, rfl⟩
        exact ZFSet.pair_mem_prod.2 ⟨(hJa hj).2.2.1, hFT j hj⟩)
    refine ⟨ZFSet.pair (c a) G, Factor.mem_conditions.2 ⟨hcA a haq, hG, ?_⟩, G, rfl, ?_⟩
    · rintro i hi x hx ⟨H, -, hH, hxH⟩ ⟨s, hs, hsc, hsx⟩
      obtain ⟨j, ⟨hj, rfl⟩, hje⟩ := (hGm _).1 hH
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 hje
      exact hF.safe j hj x hxH s hs
        (pair_mem_pairSep.2 ⟨hj, hs, (hra _ ha).symm ▸ hsc⟩) hsx
    rintro j hj rfl x hx
    exact ⟨F j, hFT j hj, (hGm _).2 ⟨j, ⟨hj, rfl⟩, rfl⟩, hx⟩
  refine ⟨p, hp, fun a ↦ (hpd a).trans (hQm a), fun a ha ↦ ?_, fun w hw ↦ ?_⟩
  · obtain ⟨G, hG, -⟩ := hpa a ((hpd a).1 ha)
    rw [hG, pairFst_pair]
  have hwf := (mem_finSubsetsIn_iff (prod_mem (prod_mem hI₀ hω) hB)).1 (hRs hw)
  have hw' : w ∩ ZFSet.prod J rndBinSeqs ∈ finSubsetsIn V₀ (ZFSet.prod J rndBinSeqs) :=
    mem_finSubsetsIn_of_finite hP (hwf.2.subset fun _ h ↦ (ZFSet.mem_inter.1 h).1)
      fun _ h ↦ (ZFSet.mem_inter.1 h).2
  obtain ⟨n, hn, hne⟩ := hes _ hw'
  have hen := apply_eq_of_mem (isFunction_of_isFunc hef) hne
  have hnN : n ∈ N := by
    refine ZFSet.mem_sep.2 ⟨hn, w, hw, fun j hj s hs ↦ ?_⟩
    rw [hen, ZFSet.mem_inter]
    exact and_iff_left (ZFSet.pair_mem_prod.2 ⟨hj, hs⟩)
  obtain ⟨j, hj, y, hy, s, hs, hW, hsy⟩ := hF.meets n hnN
  have h1 := (pair_mem_pairSep.1 hW).2.2
  rw [hen] at h1
  obtain ⟨-, -, hjω, hje⟩ := hJa hj
  obtain ⟨G, hG, hGk⟩ := hpa _ (hJQ hj)
  refine ⟨pairFst j, (hpd _).2 (hJQ hj), pairSnd j, hjω, y, hF.real j hj hy, s, hs,
    hje ▸ (ZFSet.mem_inter.1 h1).1, hsy, ?_⟩
  rw [hG, pairSnd_pair]
  exact hGk j hj rfl y hy

/-- The labels, positions and nodes of a condition. -/
def nodes (I₀ d : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun y ↦ pairFst (pairFst y) ∈ dom d ∧
  ZFSet.pair (pairSnd (pairFst y)) (pairSnd y) ∈ pairFst (apply d (pairFst (pairFst y))))
    (ZFSet.prod (ZFSet.prod I₀ ZFSet.omega) rndBinSeqs)

theorem mem_nodes {d a i s : ZFSet.{u}} : ZFSet.pair (ZFSet.pair a i) s ∈ nodes I₀ d ↔
    ((a ∈ I₀ ∧ i ∈ ZFSet.omega) ∧ s ∈ rndBinSeqs) ∧ a ∈ dom d ∧
      ZFSet.pair i s ∈ pairFst (apply d a) := by
  rw [nodes, ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
  simp only [pairFst_pair, pairSnd_pair]

theorem nodes_finite {d : ZFSet.{u}} (hd : d ∈ (Factor.array hI₀ hT₀ hf₀).product.P) :
    nodes I₀ d ∈ finSubsetsIn V₀ (ZFSet.prod (ZFSet.prod I₀ ZFSet.omega) rndBinSeqs) := by
  have hω := omega_mem (M := V₀)
  have hB := rndBinSeqs_mem (M := V₀)
  refine mem_finSubsetsIn_of_finite (prod_mem (prod_mem hI₀ hω) hB) ?_ ZFSet.sep_subset
  have h1 : (⋃ a ∈ {a | a ∈ dom d}, (fun z ↦ ZFSet.pair (ZFSet.pair a (pairFst z)) (pairSnd z)) ''
      {z | z ∈ pairFst (apply d a)}).Finite := by
    refine ((Factor.array hI₀ hT₀ hf₀).finite hd).biUnion fun a ha ↦ ?_
    exact (finite_of_mem_finSubsetsIn (prod_mem hω hB)
      (Factor.mem_conditions.1 (at_part hd ha).2.2).1).image _
  refine h1.subset fun y hy ↦ ?_
  obtain ⟨y', hy', s, -, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hy)
  obtain ⟨a, -, i, -, rfl⟩ := ZFSet.mem_prod.1 hy'
  obtain ⟨-, h2, h3⟩ := mem_nodes.1 hy
  exact Set.mem_iUnion₂.2 ⟨a, h2, _, h3, by simp only [pairFst_pair, pairSnd_pair]⟩

/-- **Predense sets remain predense.** -/
theorem Inside.predense (h : Inside V₀ V X C I₀ T₀ I T)
    (hO : ∀ α ∈ V, ZFSet.IsOrdinal α → α ∈ V₀) (hS : Supply V₀ X C I₀) (h𝒟 : 𝒟 ∈ V₀)
    (hsub : 𝒟 ⊆ (Factor.array hI₀ hT₀ hf₀).product.P)
    (hpre : ∀ p ∈ (Factor.array hI₀ hT₀ hf₀).product.P,
      ∃ d ∈ 𝒟, (Factor.array hI₀ hT₀ hf₀).product.Compat d p)
    (hq : q ∈ (Factor.array hI hT hf).product.P) :
    ∃ d ∈ 𝒟, (Factor.array hI hT hf).product.Compat d q := by
  by_contra! hno
  let A := Factor.array hI₀ hT₀ hf₀
  let B := Factor.array hI hT hf
  have hω := omega_mem (M := V₀)
  have hB := rndBinSeqs_mem (M := V₀)
  have hQf : {a | a ∈ dom q ∧ a ∈ I₀}.Finite := (B.finite hq).subset fun _ h ↦ h.1
  obtain ⟨Q, hQ, -, hQm⟩ := exists_isFiniteIn_of_finite (M := V₀) hQf fun a ha ↦ trans hI₀ ha.2
  obtain ⟨r, hr, hra⟩ := exists_table (V := V₀) hQf (fun a ↦ pairFst (apply q a)) fun a ha ↦ by
    have h1 := (Factor.mem_conditions.1 (at_part hq ha.1).2.2).1
    rw [stems V₀ V] at h1
    exact ⟨trans hI₀ ha.2, trans sepA_mem h1⟩
  let Clean (d : ZFSet.{u}) := ∀ a ∈ Q, a ∈ dom d →
    Apart V₀ (apply T₀ a) (pairSnd (apply d a)) (apply r a)
  have hE₀ := cantorRealsIn_mem (M := V₀)
  have hclean : Definable1 V₀ Clean := by
    unfold Clean Apart Keeps Covered
    zfdef
  have hG := prod_mem (M := V₀) (prod_mem hI₀ hω) hB
  let R := ZFSet.sep (fun w ↦ ∃ d ∈ 𝒟, Clean d ∧
    ∀ y ∈ ZFSet.prod (ZFSet.prod I₀ ZFSet.omega) rndBinSeqs, y ∈ w ↔
      pairFst (pairFst y) ∈ dom d ∧ ZFSet.pair (pairSnd (pairFst y)) (pairSnd y) ∈
        pairFst (apply d (pairFst (pairFst y))))
    (finSubsetsIn V₀ (ZFSet.prod (ZFSet.prod I₀ ZFSet.omega) rndBinSeqs))
  have hR : R ∈ V₀ := sep_mem_of_definable (by zfdef [hclean]) (finSubsetsIn_mem hG)
  have hRm {w} (hw : w ∈ R) : ∃ d ∈ 𝒟, Clean d ∧ w = nodes I₀ d := by
    obtain ⟨hw, d, hd, hc, h1⟩ := ZFSet.mem_sep.1 hw
    refine ⟨d, hd, hc, ZFSet.ext fun y ↦ ?_⟩
    rw [nodes, ZFSet.mem_sep]
    have h2 := subset_of_mem_finSubsetsIn hG hw (x := y)
    exact ⟨fun hy ↦ ⟨h2 hy, (h1 y (h2 hy)).1 hy⟩, fun hy ↦ (h1 y hy.1).2 hy.2⟩
  obtain ⟨p, hp, hpd, hpa, hhit⟩ := h.reflect (hI₀ := hI₀) (hT₀ := hT₀) (hf₀ := hf₀) hO hS hq hR
    ZFSet.sep_subset fun w hw ↦ by
      obtain ⟨d, hd, hcl, rfl⟩ := hRm hw
      have h1 := hno d hd
      rw [show (Factor.array hI hT hf).product.Compat d q ↔ _ from
        B.compat_iff (h.mem_product (hsub hd)) hq] at h1
      push Not at h1
      obtain ⟨a, had, haq, h1⟩ := h1
      obtain ⟨haI, hda, hdc⟩ := at_part (hsub hd) had
      obtain ⟨-, hqa, hqc⟩ := at_part hq haq
      replace h1 : ¬ (Factor.poset (Factor.entry_mem hT a)).Compat (apply d a) (apply q a) := h1
      rw [hda, hqa, factor_compat _ (h.condition haI hT₀ hT hdc) hqc] at h1
      have h2 := (h.apart_iff haI (Factor.mem_conditions.1 hdc).2.1 hT₀).2
        (hcl a ((hQm a).2 ⟨haq, haI⟩) had)
      rw [hra a ⟨haq, haI⟩] at h2
      have h3 : ¬ Apart V (apply T a) (pairSnd (apply q a)) (pairFst (apply d a)) :=
        fun h' ↦ h1 ⟨h2, h'⟩
      unfold Apart at h3
      push Not at h3
      obtain ⟨i, hi, x, hx, hk, s, hs, hsb, hsx⟩ := h3
      exact ⟨a, haq, i, hi, x, hx, s, hs, mem_nodes.2 ⟨⟨⟨haI, hi⟩, hs⟩, had, hsb⟩, hsx, hk⟩
  obtain ⟨d, hd, hcomp⟩ := hpre p hp
  have hcomp' := (A.compat_iff (hsub hd) hp).1 hcomp
  have hpart (a) (hap : a ∈ dom p) (had : a ∈ dom d) :
      Apart V₀ (apply T₀ a) (pairSnd (apply d a)) (pairFst (apply p a)) ∧
      Apart V₀ (apply T₀ a) (pairSnd (apply p a)) (pairFst (apply d a)) := by
    have h1 : (Factor.poset (Factor.entry_mem hT₀ a)).Compat (apply d a) (apply p a) :=
      hcomp' a had hap
    obtain ⟨-, hda, hdc⟩ := at_part (hsub hd) had
    obtain ⟨-, hpa, hpc⟩ := at_part hp hap
    rwa [hda, hpa, factor_compat _ hdc hpc] at h1
  have hw : nodes I₀ d ∈ R := by
    refine ZFSet.mem_sep.2 ⟨nodes_finite (hsub hd), d, hd, fun a ha had ↦ ?_, fun y hy ↦ ?_⟩
    · have h1 := (hQm a).1 ha
      have h2 := (hpd a).2 h1
      rw [hra a h1, ← hpa a h2]
      exact (hpart a h2 had).1
    rw [nodes, ZFSet.mem_sep, and_iff_right hy]
  obtain ⟨a, hap, i, hi, x, hx, s, hs, hsw, hsx, hk⟩ := hhit _ hw
  obtain ⟨-, had, hsd⟩ := mem_nodes.1 hsw
  exact (hpart a hap had).2 i hi x hx hk ⟨s, hs, hsd, hsx⟩

assert_standard_axioms Inside.predense

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project
