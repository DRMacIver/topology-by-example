/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.Ultrafilter
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.Separation.Regular
import Mathlib.Algebra.EuclideanDomain.Basic
import Mathlib.Algebra.EuclideanDomain.Field
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Analysis.Normed.Order.Lattice
import Mathlib.Analysis.RCLike.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.NoetherianSpace
import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Resolved.Helpers.Dimension
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer027
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer033

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer029`

DAG-level domain-clustered bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Averages.lean
section _Consolidated_001

/-!
# TBE-OP-0159 and TBE-OP-1079. Countable compactness fails to be an l-invariant

The construction uses averages of arbitrarily many point evaluations to extend
functions on a countably compact space to one with a closed discrete sequence.
The freedom in an extension is represented by a continuous function on a compact
space, up to one scalar. Both resulting function spaces consist of bounded functions.

TBE-OP-0159 appears as Question 1 in §3 of Ramírez Hernández and Okunev, *Linear
homeomorphisms of function spaces and properties close to countable compactness*.
The contrast with the bounded-length argument for A-equivalence in ZhouXiang Huang,
*Countable compactness is A-invariant*, arXiv:2610.12131v1, inspired this example.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Function Topology
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.Averages

/-! ### Sets of vanishing density across finite rows

The n-th row of D has n+1 points. Sparse sets occupy an asymptotically negligible
fraction of these rows. They form an ideal with a countable diagonalization property. -/

private abbrev B := ℕ × ℕ
private abbrev J (n : ℕ) := Fin (n + 1)
private abbrev D := Σ n : ℕ, J n
private abbrev R := Ultrafilter ℕ

open scoped Classical in
private def sec (S : Set D) (n : ℕ) : Finset (J n) :=
  Finset.univ.filter fun j ↦ (⟨n, j⟩ : D) ∈ S

private def density (S : Set D) (n : ℕ) : ℝ :=
  ((sec S n).card : ℝ) / (n + 1 : ℝ)

private def Sparse (S : Set D) := Tendsto (density S) atTop (𝓝 0)

private theorem density_nonneg (S : Set D) (n : ℕ) : 0 ≤ density S n := by
  unfold density
  positivity

private theorem Sparse.union {S T : Set D} (hS : Sparse S) (hT : Sparse T) :
    Sparse (S ∪ T) := by
  have h : Tendsto (fun n ↦ density S n + density T n) atTop (𝓝 0) := by
    simpa only [add_zero] using Tendsto.add hS hT
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
    (density_nonneg _) (fun n ↦ ?_)
  have he : sec (S ∪ T) n = sec S n ∪ sec T n := by ext; simp only [sec, mem_union,
      Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union]
  unfold density
  rw [he, ← add_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast Finset.card_union_le _ _

private theorem Sparse.empty : Sparse ∅ := by
  have he : density ∅ = fun _ ↦ 0 := by ext; simp only [density, sec, mem_empty_iff_false,
      Finset.filter_false, Finset.card_empty, CharP.cast_eq_zero, zero_div]
  rw [Sparse, he]
  exact tendsto_const_nhds

private theorem Sparse.biUnion {ι : Type} (F : Finset ι) (S : ι → Set D)
    (h : ∀ i, Sparse (S i)) : Sparse (⋃ i ∈ F, S i) := by
  classical
  induction F using Finset.induction_on with
  | empty => simpa only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty] using Sparse.empty
  | insert i s _ ih => simpa only [Finset.mem_insert, iUnion_iUnion_eq_or_left] using (h i).union ih

private theorem Sparse.level (n : ℕ) : Sparse {d | d.1 = n} := by
  refine Tendsto.congr' (f₁ := fun _ ↦ 0) ?_ tendsto_const_nhds
  filter_upwards [eventually_gt_atTop n] with k hk
  simp only [density, sec, mem_ofPred_eq, hk.ne', Finset.filter_false, Finset.card_empty,
      CharP.cast_eq_zero, zero_div]

private theorem Sparse.selector (S : Set D) (h : ∀ n, (sec S n).card ≤ 1) : Sparse S := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    tendsto_one_div_add_atTop_nhds_zero_nat (density_nonneg _) (fun n ↦ ?_)
  exact div_le_div_of_nonneg_right (by exact_mod_cast h n) (by positivity)

private theorem choose_rows (P : ℕ → ℕ → Prop) (hP : ∀ k, ∀ᶠ n in atTop, P n k) :
    ∃ b : ℕ → ℕ, Tendsto b atTop atTop ∧ ∀ᶠ n in atTop, P n (b n) := by
  classical
  let b := fun n ↦ Nat.findGreatest (P n) n
  have hb : Tendsto b atTop atTop := by
    apply tendsto_atTop.mpr
    intro k
    filter_upwards [eventually_ge_atTop k, hP k] with n hn hp
    exact Nat.le_findGreatest hn hp
  refine ⟨b, hb, ?_⟩
  filter_upwards [hP 0] with n hn
  exact Nat.findGreatest_spec (Nat.zero_le n) hn

/-- A countable list of sparse sets is eventually covered by a single sparse set. -/
private theorem diagonal (S : ℕ → Set D) (h : ∀ i, Sparse (S i)) :
    ∃ T, Sparse T ∧ ∀ i, ∀ᶠ n in atTop, ∀ j : J n, (⟨n, j⟩ : D) ∈ S i → (⟨n, j⟩ : D) ∈ T := by
  let A := fun k ↦ ⋃ i ∈ Finset.range (k + 1), S i
  let P := fun n k ↦ density (A k) n ≤ 1 / (k + 1 : ℝ)
  have hP (k : ℕ) : ∀ᶠ n in atTop, P n k := by
    have hA : Tendsto (density (A k)) atTop (𝓝 0) := Sparse.biUnion _ _ h
    exact hA.eventually (ge_mem_nhds (by positivity))
  obtain ⟨b, hb, hspec⟩ := choose_rows P hP
  let T : Set D := {d | d ∈ A (b d.1)}
  refine ⟨T, ?_, fun i ↦ ?_⟩
  · refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
      (tendsto_one_div_add_atTop_nhds_zero_nat.comp hb)
      (Eventually.of_forall (density_nonneg _)) ?_
    filter_upwards [hspec] with n hn
    have hs : sec T n = sec (A (b n)) n := rfl
    unfold density
    rw [hs]
    exact hn
  · filter_upwards [hb.eventually (eventually_ge_atTop i)] with n hn j hj
    exact mem_iUnion₂_of_mem (Finset.mem_range.mpr (Nat.lt_succ_of_le hn)) hj

private abbrev I := {S : Set D // Sparse S}

/-! ### Compact subspaces of the source

The ambient coordinates record an ultrafilter on B and membership in all sparse
subsets of D. A point in a sheet comes from ultrafilters on B and D agreeing on
the level and meeting a prescribed sparse set on D. A center has all membership
bits zero and a free projection to the levels. Its ultrafilter on B must contain
a set with finite vertical sections. -/

private abbrev Q := Ultrafilter B
private abbrev P := Ultrafilter D
private abbrev K := Q × (I → Bool)

open scoped Classical in
private def profile (p : P) (S : I) := decide (S.val ∈ p)

private theorem profile_cont : Continuous profile := by
  apply continuous_pi
  intro S
  apply (continuous_bool_rng true).mpr
  have he : (fun p ↦ profile p S) ⁻¹' {true} = {p : P | S.val ∈ p} := by
    ext p; simp only [profile, mem_preimage, mem_singleton_iff, decide_eq_true_eq, mem_ofPred_eq]
  rw [he]
  exact ⟨ultrafilter_isClosed_basic _, ultrafilter_isOpen_basic _⟩

private theorem push_cont {U V : Type} (f : U → V) : Continuous (Ultrafilter.map f) := by
  apply ultrafilterBasis_is_basis.continuous_iff.mpr
  rintro _ ⟨s, rfl⟩
  exact ultrafilter_isOpen_basic (f ⁻¹' s)

private def high (q : Q) : Prop := Tendsto Prod.fst (q : Filter B) atTop

private theorem high_closed : IsClosed {q : Q | high q} := by
  have he : {q : Q | high q} = ⋂ n : ℕ, {q : Q | {b | n ≤ b.1} ∈ q} := by
    ext q
    simp only [high, mem_ofPred_eq, tendsto_atTop, mem_iInter]
    rfl
  rw [he]
  exact isClosed_iInter fun _ ↦ ultrafilter_isClosed_basic _

private def sheet (S : Set D) : Set K :=
  (fun z : Q × P ↦ (z.1, profile z.2)) ''
    {z | z.1.map Prod.fst = z.2.map Sigma.fst ∧ S ∈ z.2}

private theorem sheet_compact (S : Set D) : IsCompact (sheet S) := by
  have hc := isClosed_eq ((push_cont (Prod.fst : B → ℕ)).comp (continuous_fst (Y := P)))
    ((push_cont (Sigma.fst : D → ℕ)).comp continuous_snd)
  exact (hc.inter ((ultrafilter_isClosed_basic S).preimage continuous_snd)).isCompact.image
    (continuous_fst.prodMk (profile_cont.comp continuous_snd))

private def thin (M : Set B) := ∀ n : ℕ, {m | (n, m) ∈ M}.Finite

private def zero : I → Bool := fun _ ↦ false

private def center (M : Set B) : Set K :=
  (fun q ↦ (q, zero)) '' {q : Q | high q ∧ M ∈ q}

private theorem center_compact (M : Set B) : IsCompact (center M) :=
  (high_closed.inter (ultrafilter_isClosed_basic M)).isCompact.image
    (continuous_id.prodMk continuous_const)

private def core : Set K :=
  {x | (∃ S, Sparse S ∧ x ∈ sheet S) ∨ (∃ M, thin M ∧ x ∈ center M)}

private theorem sheet_sub {S : Set D} (hs : Sparse S) : sheet S ⊆ core :=
  fun _ hx ↦ .inl ⟨_, hs, hx⟩

private theorem center_sub {M : Set B} (hm : thin M) : center M ⊆ core :=
  fun _ hx ↦ .inr ⟨_, hm, hx⟩


private theorem point_of_low (p : P) (h : ¬ Tendsto Sigma.fst (p : Filter D) atTop) :
    ∃ d : D, ∀ᶠ t in p, t = d := by
  rw [tendsto_atTop] at h
  obtain ⟨b, hb⟩ := not_forall.mp h
  have hlt : ∃ᶠ t in (p : Filter D), t.1 < b :=
    (not_eventually.mp hb).mono fun _ ht ↦ lt_of_not_ge ht
  have he : ∃ᶠ t in (p : Filter D), ∃ i : Fin b, t.1 = i.val :=
    hlt.mono fun t ht ↦ ⟨⟨_, ht⟩, rfl⟩
  obtain ⟨i, hi⟩ := frequently_exists.mp he
  have h' : ∃ᶠ t in (p : Filter D), ∃ j : J i.val, t = (⟨i.val, j⟩ : D) := by
    refine hi.mono ?_
    rintro ⟨n, j⟩ hn
    change n = i.val at hn
    subst n
    exact ⟨j, rfl⟩
  obtain ⟨j, hj⟩ := frequently_exists.mp h'
  exact ⟨_, Ultrafilter.frequently_iff_eventually.mp hj⟩

private theorem finite_points (d : ℕ → D) :
    ∃ S, Sparse S ∧ ∃ᶠ i in atTop, d i ∈ S := by
  classical
  by_cases ht : Tendsto (fun i ↦ (d i).1) atTop atTop
  · obtain ⟨f, hmono, hd⟩ := strictMono_subseq_of_tendsto_atTop ht
    refine ⟨range (d ∘ f), Sparse.selector _ ?_, ?_⟩
    · intro n
      rw [Finset.card_le_one]
      intro j hj k hk
      obtain ⟨a, ha⟩ := (Finset.mem_filter.mp hj).2
      obtain ⟨b, hb⟩ := (Finset.mem_filter.mp hk).2
      have e : a = b := hd.injective (show (d (f a)).1 = (d (f b)).1 by
        change ((d ∘ f) a).1 = ((d ∘ f) b).1
        rw [ha, hb])
      subst b
      exact eq_of_heq (Sigma.mk.inj (ha.symm.trans hb)).2
    · exact frequently_iff_seq_forall.mpr ⟨f, hmono.tendsto_atTop, fun i ↦ mem_range_self i⟩
  · rw [tendsto_atTop] at ht
    obtain ⟨n, hn⟩ := not_forall.mp ht
    have he : ∃ᶠ i in atTop, (d i).1 < n := by simpa only [Filter.Frequently, not_lt,
        eventually_atTop, not_exists, not_forall, not_imp, not_le] using hn
    have hf : ∃ᶠ i in atTop, ∃ j : Fin n, (d i).1 = j.val :=
      he.mono fun i hi ↦ ⟨⟨_, hi⟩, rfl⟩
    obtain ⟨j, hj⟩ := frequently_exists.mp hf
    exact ⟨_, Sparse.level j, hj⟩


private theorem capture (p : ℕ → P) (hs : ∀ i, ∃ S, Sparse S ∧ S ∈ p i) :
    ∃ T, Sparse T ∧ ∃ᶠ i in atTop, T ∈ p i := by
  by_cases hl : ∃ᶠ i in atTop, ¬ Tendsto Sigma.fst (p i : Filter D) atTop
  · obtain ⟨f, hf, hp⟩ := frequently_iff_seq_forall.mp hl
    choose d hd using fun i ↦ point_of_low _ (hp i)
    obtain ⟨S, hS, he⟩ := finite_points d
    refine ⟨S, hS, hf.frequently ?_⟩
    exact he.mono fun i hi ↦ (hd i).mono fun t ht ↦ ht.symm ▸ hi
  · have hh : ∀ᶠ i in atTop, Tendsto Sigma.fst (p i : Filter D) atTop := by
      simpa only [eventually_atTop, not_frequently, not_not] using hl
    choose S hS hmem using hs
    obtain ⟨T, hT, hd⟩ := diagonal S hS
    refine ⟨T, hT, Eventually.frequently ?_⟩
    filter_upwards [hh] with i hi
    exact mem_of_superset (inter_mem (hmem i) (hi (hd i))) fun t ht ↦ ht.2 t.2 ht.1

private theorem capture_center (q : ℕ → Q) (hh : ∀ i, high (q i))
    (hs : ∀ i, ∃ M, thin M ∧ M ∈ q i) :
    ∃ T, thin T ∧ ∀ i, T ∈ q i := by
  choose M hM he using hs
  let T : Set B := {b | ∃ i ≤ b.1, b ∈ M i}
  refine ⟨T, fun n ↦ ?_, fun i ↦ ?_⟩
  · apply ((finite_Iic n).biUnion fun i _ ↦ hM i n).subset
    rintro m ⟨i, hi, h⟩
    exact mem_iUnion₂_of_mem (show i ∈ Iic n from hi) h
  · exact mem_of_superset (inter_mem (he i) ((hh i).eventually (eventually_ge_atTop i)))
      fun t ht ↦ ⟨i, ht.2, ht.1⟩


private abbrev Z := ↥core

private instance cc : CountablyCompactSpace Z := by
  apply isCountablyCompact_iff_countablyCompactSpace.mp
  apply IsCountablyCompact.of_seq_clusterPt
  intro u hu
  rcases frequently_or_distrib.mp hu.frequently with h | h
  · obtain ⟨f, hf, he⟩ := frequently_iff_seq_forall.mp h
    have ex (i) : ∃ q p, q.map Prod.fst = p.map Sigma.fst ∧
        (∃ S, Sparse S ∧ S ∈ p) ∧ (q, profile p) = u (f i) := by
      obtain ⟨S, hs, ⟨q, p⟩, ⟨heq, hm⟩, eq⟩ := he i
      exact ⟨q, p, heq, ⟨S, hs, hm⟩, eq⟩
    choose q p hqp hS heq using ex
    obtain ⟨T, ht, hT⟩ := capture p hS
    have hm : ∃ᶠ i in atTop, u i ∈ sheet T :=
      hf.frequently (hT.mono fun i hi ↦ ⟨(q i, p i), ⟨hqp i, hi⟩, heq i⟩)
    obtain ⟨x, hx, hcl⟩ := (sheet_compact T).exists_mapClusterPt_of_frequently hm
    exact ⟨x, sheet_sub ht hx, hcl⟩
  · obtain ⟨f, hf, he⟩ := frequently_iff_seq_forall.mp h
    have ex (i) : ∃ q, high q ∧ (∃ M, thin M ∧ M ∈ q) ∧ (q, zero) = u (f i) := by
      obtain ⟨M, hm, q, ⟨hh, hq⟩, eq⟩ := he i
      exact ⟨q, hh, ⟨M, hm, hq⟩, eq⟩
    choose q hh hM heq using ex
    obtain ⟨T, ht, hT⟩ := capture_center q hh hM
    have hm : ∃ᶠ i in atTop, u i ∈ center T :=
      frequently_iff_seq_forall.mpr ⟨f, hf, fun i ↦ ⟨q i, ⟨hh i, hT i⟩, heq i⟩⟩
    obtain ⟨x, hx, hcl⟩ := (center_compact T).exists_mapClusterPt_of_frequently hm
    exact ⟨x, center_sub ht hx, hcl⟩

/-! ### Adding one copy of βℕ per level

Each new point has zero membership bits, with first coordinate on a single level.
The corresponding samples have the same first coordinate and principal ultrafilters
at each of the n+1 sites of that level. -/

private abbrev L := ℕ × R

private def lift (n : ℕ) (r : R) : Q := r.map (Prod.mk n)

private theorem lift_level (n : ℕ) (r : R) : (lift n r).map Prod.fst = pure n := by
  apply Ultrafilter.coe_injective
  simp only [lift, Ultrafilter.map_map, comp_def, Ultrafilter.coe_map, Filter.map_const,
      Ultrafilter.coe_pure]

private theorem lift_inj : Injective (fun x : L ↦ lift x.1 x.2) := by
  rintro ⟨n, r⟩ ⟨m, s⟩ h
  change lift n r = lift m s at h
  have he : (pure n : R) = pure m := by rw [← lift_level n r, h, lift_level]
  have e : n = m := Ultrafilter.mem_pure.mp (show {m} ∈ (pure n : R) by simp [he])
  have er := congrArg (Ultrafilter.map Prod.snd) h
  exact Prod.ext e (by simpa [lift, Ultrafilter.map_map, Function.comp_def] using er)

private def sample (n : ℕ) (r : R) (j : J n) : Z :=
  ⟨(lift n r, profile (pure ⟨n, j⟩)), sheet_sub (Sparse.level n)
    ⟨(lift n r, pure ⟨n, j⟩), ⟨by simp [lift_level], by simp⟩, rfl⟩⟩

private theorem sample_cont (n : ℕ) (j : J n) :
    Continuous (fun r ↦ sample n r j) :=
  ((push_cont (Prod.mk n : ℕ → B)).prodMk continuous_const).subtype_mk _


private theorem no_extra (n : ℕ) (r : R) : (lift n r, zero) ∉ core := by
  rintro (⟨S, hS, ⟨q, p⟩, ⟨_, hm⟩, he⟩ | ⟨M, _, q, ⟨hh, _⟩, he⟩)
  · have hv : profile p ⟨S, hS⟩ = false := congrFun (congrArg Prod.snd he) ⟨S, hS⟩
    exact (decide_eq_false_iff_not.mp hv) hm
  · have hq : q = lift n r := congrArg Prod.fst he
    subst q
    change map Prod.fst (lift n r : Filter B) ≤ atTop at hh
    rw [← Ultrafilter.coe_map, lift_level, Ultrafilter.coe_pure] at hh
    exact (lt_irrefl n) (hh (eventually_gt_atTop n))

private inductive W where
  | old : Z → W
  | extra : L → W

open W

private def coord : W → K
  | old z => z
  | extra x => (lift x.1 x.2, zero)

private theorem coord_inj : Injective coord := by
  rintro (z|⟨n, r⟩) (y|⟨m, s⟩) h
  · exact congrArg old (Subtype.ext h)
  · exact (no_extra m s (show (lift m s, zero) ∈ core from
      (show (z : K) = (lift m s, zero) from h) ▸ z.property)).elim
  · exact (no_extra n r (show (lift n r, zero) ∈ core from
      (show (y : K) = (lift n r, zero) from h.symm) ▸ y.property)).elim
  · exact congrArg extra (lift_inj (congrArg Prod.fst h))

private instance : TopologicalSpace W := .induced coord inferInstance

private theorem embed : IsEmbedding coord := ⟨⟨rfl⟩, coord_inj⟩

private instance : T35Space W := embed.t35Space

private theorem old_emb : IsEmbedding old :=
  embed.of_comp_iff.mp IsEmbedding.subtypeVal

private theorem old_cont : Continuous old := old_emb.continuous

private theorem fiber_cont (n : ℕ) : Continuous (fun r ↦ extra (n, r)) :=
  embed.isInducing.continuous_iff.mpr
    ((push_cont (Prod.mk n : ℕ → B)).prodMk (continuous_const (y := zero)))

private theorem extra_cont : Continuous extra := by
  rw [continuous_iff_continuousAt]
  rintro ⟨n, r⟩
  have he : ∀ᶠ x in 𝓝 (n, r), x.1 = n :=
    (continuous_fst.tendsto (n, r)).eventually (p := fun m ↦ m = n) (by simp [nhds_discrete])
  exact ((fiber_cont n).continuousAt.comp continuous_snd.continuousAt).congr
    (he.mono (by rintro ⟨m, s⟩ hm; change m = n at hm; subst m; rfl))

private theorem cover (w : W) : (∃ z, w = old z) ∨ ∃ x, w = extra x := by
  cases w <;> simp

private def fiber (n : ℕ) := range fun r ↦ extra (n, r)

private theorem fiber_compact (n : ℕ) : IsCompact (fiber n) :=
  isCompact_range (fiber_cont n)


private theorem fiber_iff (n : ℕ) (w : W) :
    w ∈ fiber n ↔ {b | b.1 = n} ∈ (coord w).1 ∧
      (coord w).2 ⟨_, Sparse.level n⟩ = false := by
  constructor
  · rintro ⟨r, rfl⟩
    exact ⟨show {n} ∈ (lift n r).map Prod.fst by rw [lift_level]; simp, rfl⟩
  · rintro ⟨hm, hv⟩
    cases w with
    | extra x =>
      rcases x with ⟨m, r⟩
      change {n} ∈ (lift m r).map Prod.fst at hm
      rw [lift_level] at hm
      have e : m = n := Ultrafilter.mem_pure.mp hm
      subst m
      exact ⟨r, rfl⟩
    | old z =>
      rcases z with ⟨z, hz⟩
      change {n} ∈ z.1.map Prod.fst at hm
      change z.2 _ = false at hv
      rcases hz with ⟨S, _, ⟨q, p⟩, ⟨he, _⟩, rfl⟩ | ⟨M, _, q, ⟨hh, _⟩, rfl⟩
      · change {n} ∈ q.map Prod.fst at hm
        change q.map Prod.fst = p.map Sigma.fst at he
        rw [he] at hm
        exact (decide_eq_false_iff_not.mp hv hm).elim
      · have hgt : ∀ᶠ m in (q.map Prod.fst : Filter ℕ), n < m :=
          hh.eventually (eventually_gt_atTop n)
        obtain ⟨m, hh', he⟩ :=
          (hgt.and (show ∀ᶠ k in (q.map Prod.fst : Filter ℕ), k = n from hm)).exists
        exact (hh'.ne (show m = n from he).symm).elim

private theorem fiber_open (n : ℕ) : IsOpen (fiber n) := by
  have h := (ultrafilter_isOpen_basic {b : B | b.1 = n}).preimage
    (continuous_fst.comp embed.continuous)
  have g := (isOpen_discrete ({false} : Set Bool)).preimage
    ((continuous_apply (⟨_, Sparse.level n⟩ : I)).comp (continuous_snd.comp embed.continuous))
  convert h.inter g using 1
  exact Set.ext (fiber_iff n)

private theorem fiber_emb (n : ℕ) : IsOpenEmbedding (fun r ↦ extra (n, r)) :=
  ⟨((fiber_cont n).isClosedEmbedding (by
    intro r s he
    exact (Prod.mk.inj (extra.inj he)).2)).isEmbedding, fiber_open n⟩


private theorem test_open (S : I) : IsOpen {w : W | (coord w).2 S = true} :=
  (isOpen_discrete ({true} : Set Bool)).preimage
    ((continuous_apply S).comp (continuous_snd.comp embed.continuous))

private theorem not_cc : ¬ CountablyCompactSpace W := by
  classical
  intro hc
  obtain ⟨r, hr⟩ := Ultrafilter.exists_le (atTop : Filter ℕ)
  let u := fun n : ℕ ↦ extra (n, r)
  obtain ⟨w, _, hw⟩ := hc.isCountablyCompact_univ.seq_clusterPt u
    (.of_forall fun _ ↦ mem_univ _)
  rw [mapClusterPt_iff_frequently] at hw
  rcases w with ⟨z, hz⟩ | ⟨n, s⟩
  · rcases hz with ⟨S, hS, ⟨q, p⟩, ⟨_, hm⟩, rfl⟩ | ⟨M, hM, q, ⟨_, hm⟩, rfl⟩
    · have ht := hw _ ((test_open ⟨S, hS⟩).mem_nhds (decide_eq_true hm))
      exact (Bool.false_ne_true ht.exists.choose_spec)
    · have ho := (ultrafilter_isOpen_basic M).preimage (continuous_fst.comp embed.continuous)
      obtain ⟨n, hn⟩ := (hw _ (ho.mem_nhds hm)).exists
      have hnot := (hM n).compl_mem_cofinite
      rw [Nat.cofinite_eq_atTop] at hnot
      exact (Ultrafilter.compl_mem_iff_notMem.mp (hr hnot)) hn
  · have ht := hw _ ((fiber_open n).mem_nhds ⟨s, rfl⟩)
    obtain ⟨m, hm, ⟨x, hx⟩⟩ := frequently_atTop'.mp ht n
    exact hm.ne (Prod.mk.inj (extra.inj hx)).1


/-! ### The averaging operator -/

private def mean {n : ℕ} (v : J n → ℝ) : ℝ :=
  (∑ j, v j) / (n + 1 : ℝ)

private theorem mean_bound {n : ℕ} (v : J n → ℝ) (M : ℝ) (hv : ∀ j, |v j| ≤ M) :
    |mean v| ≤ M := by
  unfold mean
  rw [abs_div, abs_of_pos (show (0 : ℝ) < n + 1 by positivity), div_le_iff₀ (by positivity)]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  simpa only [J, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_add,
      Nat.cast_one, mul_comm] using (Finset.sum_le_sum (s := Finset.univ) fun j _ ↦ hv j)

private theorem mean_near {n : ℕ} {v : J n → ℝ} {a M ε : ℝ} {S : Set D}
    (hε : 0 < ε) (hM : ∀ j, |v j| ≤ M) (ha : |a| ≤ M)
    (hclose : ∀ j ∉ sec S n, |v j - a| < ε / 2)
    (hsmall : 2 * M * density S n < ε / 2) : |mean v - a| < ε := by
  have hn : 0 < (n + 1 : ℝ) := by positivity
  have h : mean v - a = (∑ j, (v j - a)) / (n + 1 : ℝ) := by
    simp only [mean, J, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ,
        Fintype.card_fin, nsmul_eq_mul, Nat.cast_add, Nat.cast_one, sub_div,
        mul_div_cancel_left₀ _ hn.ne']
  rw [h, abs_div, abs_of_pos hn, div_lt_iff₀ hn]
  refine (Finset.abs_sum_le_sum_abs _ _).trans_lt ?_
  have hsum : ∀ j, |v j - a| ≤ ε / 2 + 2 * M * (if j ∈ sec S n then 1 else 0) := by
    intro j
    split
    · exact (abs_sub _ _).trans (by linarith [hM j])
    · next hj => simpa only [mul_zero, add_zero] using (hclose j hj).le
  refine (Finset.sum_le_sum (fun j _ ↦ hsum j)).trans_lt ?_
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_boole]
  simp only [Finset.sum_const, nsmul_eq_mul, Finset.card_univ, J, Fintype.card_fin,
    Nat.cast_add, Nat.cast_one, Finset.filter_mem_eq_inter, Finset.univ_inter]
  rw [density, ← mul_div_assoc, div_lt_iff₀ hn] at hsmall
  linarith

private def extFn (f : Z → ℝ) : W → ℝ
  | old z => f z
  | extra (n, r) => mean fun j ↦ f (sample n r j)

private theorem ext_old (f : Z → ℝ) (z : Z) : extFn f (old z) = f z := rfl

private theorem ext_add (f g : Z → ℝ) (w : W) :
    extFn (fun z ↦ f z + g z) w = extFn f w + extFn g w := by
  rcases w with z | ⟨n, r⟩
  · rfl
  · simp only [extFn, mean, Finset.sum_add_distrib, add_div]

private theorem ext_mul (c : ℝ) (f : Z → ℝ) (w : W) :
    extFn (fun z ↦ c * f z) w = c * extFn f w := by
  rcases w with z | ⟨n, r⟩
  · rfl
  · simp only [extFn, mean, ← Finset.mul_sum, mul_div_assoc]

private theorem ext_bound (f : Z → ℝ) (M : ℝ) (hf : ∀ z, |f z| ≤ M) (w : W) :
    |extFn f w| ≤ M := by
  rcases w with z | ⟨n, r⟩
  · exact hf z
  · exact mean_bound _ M fun _ ↦ hf _

private theorem ext_eval (w : W) : Continuous (fun f : Z → ℝ ↦ extFn f w) := by
  rcases w with z | ⟨n, r⟩
  · exact continuous_apply _
  · simp only [extFn, mean]
    fun_prop


/-- Control at the old points only requires a separate estimate along the new copies. -/
private theorem patched (g : W → ℝ) (ho : Continuous (g ∘ old))
    (hf : ∀ n, Continuous (fun r ↦ g (extra (n, r))))
    (h : ∀ z ε, 0 < ε → ∀ᶠ w in 𝓝 (old z),
      ∀ x, extra x = w → |g (extra x) - g (old z)| < ε) : Continuous g := by
  apply continuous_iff_continuousAt.mpr
  rintro (z | ⟨n, r⟩)
  · apply Metric.tendsto_nhds.mpr
    intro ε hε
    have hv := Metric.tendsto_nhds.mp (ho.tendsto z) ε hε
    rw [old_emb.isInducing.nhds_eq_comap, eventually_comap] at hv
    filter_upwards [hv, h z ε hε] with w hw ht
    cases w with
    | old t => exact hw t rfl
    | extra x => rw [Real.dist_eq]; exact ht x rfl
  · exact (fiber_emb n).continuousAt_iff.mp ((hf n).continuousAt (x := r))

private theorem sample_control (f : Z → ℝ) (hf : Continuous f) (q : Q)
    (hz : (q, zero) ∈ core) (ε : ℝ) (hε : 0 < ε) :
    ∃ S : Set D, Sparse S ∧ ∃ V ∈ 𝓝 q, ∀ n r, lift n r ∈ V →
      ∀ j ∉ sec S n, |f (sample n r j) - f ⟨(q, zero), hz⟩| < ε := by
  classical
  let z : Z := ⟨(q, zero), hz⟩
  have hv := Metric.tendsto_nhds.mp (hf.tendsto z) ε hε
  rw [IsInducing.subtypeVal.nhds_eq_comap, eventually_comap] at hv
  obtain ⟨V, hV, U, hU, hsub⟩ := mem_nhds_prod_iff.mp hv
  rw [nhds_pi, Filter.mem_pi'] at hU
  obtain ⟨F, t, ht, hsmall⟩ := hU
  refine ⟨⋃ i ∈ F, i.val, Sparse.biUnion F (fun i ↦ i.val) (fun i ↦ i.property),
    V, hV, fun n r hnr j hj ↦ ?_⟩
  rw [← Real.dist_eq]
  apply hsub (a := (sample n r j).val) ⟨hnr, hsmall ?_⟩ _ rfl
  intro i hi
  have hnot : (⟨n, j⟩ : D) ∉ i.val := by
    intro hm
    exact hj (Finset.mem_filter.mpr ⟨Finset.mem_univ _, mem_iUnion₂_of_mem hi hm⟩)
  have he : (sample n r j).val.2 i = zero i := by simp only [sample, profile, Ultrafilter.mem_pure,
      hnot, decide_false, zero]
  rw [he]
  exact mem_of_mem_nhds (ht i)

private theorem at_center (f : Z → ℝ) (hf : Continuous f) (q : Q)
    (hh : high q) (hz : (q, zero) ∈ core) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ p in 𝓝 q, ∀ n r, lift n r = p →
      |extFn f (extra (n, r)) - f ⟨(q, zero), hz⟩| < ε := by
  obtain ⟨S, hS, V, hV, hclose⟩ := sample_control f hf q hz (ε/2) (by positivity)
  have hcompact := (isClosed_univ.isCountablyCompact.image hf.abs).isCompact
  obtain ⟨M, hM⟩ := hcompact.bddAbove
  have hb (z : Z) : |f z| ≤ M := hM (mem_image_of_mem _ (mem_univ z))
  have ht : Tendsto (fun n ↦ 2 * M * density S n) atTop (𝓝 0) := by
    simpa only [mul_zero] using Tendsto.const_mul (2 * M) hS
  let A := {b : B | 2 * M * density S b.1 < ε / 2}
  have ha : A ∈ q := hh.eventually (ht.eventually (gt_mem_nhds (by positivity)))
  filter_upwards [hV, (ultrafilter_isOpen_basic A).mem_nhds ha] with p hp hpa n r he
  subst p
  apply mean_near hε (fun j ↦ hb _) (hb _) (hclose n r hp)
  exact (show ∀ᶠ _ in (r : Filter ℕ), 2 * M * density S n < ε / 2 from hpa).exists.choose_spec

private theorem ext_cont (f : Z → ℝ) (hf : Continuous f) : Continuous (extFn f) := by
  classical
  refine patched _ hf (fun n ↦ ?_) ?_
  · simp only [extFn, mean]
    exact (continuous_finsetSum _ fun j _ ↦ hf.comp (sample_cont n j)).div_const _
  · rintro ⟨z, hz⟩ ε hε
    rcases hz with ⟨S, hS, ⟨q, p⟩, ⟨_, hm⟩, rfl⟩ | ⟨M, _, q, ⟨hh, hm⟩, rfl⟩
    · filter_upwards [(test_open ⟨S, hS⟩).mem_nhds (decide_eq_true hm)] with w hw x he
      subst w
      exact (Bool.false_ne_true hw).elim
    · have hz' : (q, zero) ∈ core := .inr ⟨M, ‹thin M›, q, ⟨hh, hm⟩, rfl⟩
      have hc := at_center f hf q hh hz' ε hε
      have ht := (continuous_fst.comp embed.continuous).tendsto
        (old ⟨(q, zero), by exact .inr ⟨M, ‹thin M›, q, ⟨hh, hm⟩, rfl⟩⟩)
      filter_upwards [ht.eventually hc] with w hw x he
      subst w
      exact hw x.1 x.2 rfl


/-! ### Continuous functions vanishing on the old space -/

private theorem coclosed_iff {F : L → Prop} :
    (∀ᶠ x in coclosedCompact L, F x) ↔ ∀ᶠ n in atTop, ∀ r, F (n, r) := by
  rw [coclosedCompact_eq_cocompact, Filter.Eventually, mem_cocompact, eventually_atTop]
  constructor
  · rintro ⟨T, hT, ht⟩
    obtain ⟨N, hN⟩ := (hT.image continuous_fst).bddAbove
    refine ⟨N+1, fun n hn r ↦ ht (show (n, r) ∈ Tᶜ from ?_)⟩
    exact fun h ↦ (Nat.not_lt.mpr (hN (mem_image_of_mem _ h))) hn
  · rintro ⟨N, hN⟩
    refine ⟨Iio N ×ˢ univ, (finite_Iio _).isCompact.prod isCompact_univ, ?_⟩
    rintro ⟨n, r⟩ h
    exact hN n (not_lt.mp fun hn ↦ h ⟨hn, mem_univ _⟩) r

private theorem graph_center (m : ℕ → ℕ) (p : R) (hp : (p : Filter ℕ) ≤ atTop) :
    ∃ z, Tendsto (fun n ↦ extra (n, pure (m n))) p (𝓝 (old z)) := by
  let u := fun n ↦ (n, m n)
  let q := p.map u
  have hq : high q := by
    change map Prod.fst (q : Filter B) ≤ atTop
    simp only [Ultrafilter.coe_map, map_map, comp_def, map_id', hp, q, u]
  have ht : thin (range u) := by
    intro n
    apply (finite_singleton (m n)).subset
    rintro t ⟨a, ha⟩
    exact (Prod.mk.inj ha).1 ▸ (Prod.mk.inj ha).2.symm
  have hm : range u ∈ q := Ultrafilter.mem_map.mpr (univ_mem' mem_range_self)
  refine ⟨⟨(q, zero), center_sub ht ⟨q, ⟨hq, hm⟩, rfl⟩⟩, embed.tendsto_nhds_iff.mpr ?_⟩
  have hlim : Tendsto (fun n ↦ (pure (u n) : Q)) p (𝓝 q) := by
    exact (Ultrafilter.tendsto_pure_self q).comp (show Tendsto u p q from le_rfl)
  refine (hlim.prodMk_nhds (tendsto_const_nhds (x := zero))).congr' ?_
  exact Eventually.of_forall (by intro n; simp [coord, lift, u])

private theorem vanish (h : W → ℝ) (hc : Continuous h) (hz : ∀ z, h (old z) = 0) :
    Tendsto (h ∘ extra) (coclosedCompact L) (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  rw [coclosed_iff]
  by_contra hn
  have hf : ∃ᶠ n in atTop, ∃ r : R, ε ≤ |h (extra (n, r))| := by
    simpa only [comp_apply, dist_zero_right, Real.norm_eq_abs, not_forall,
        not_lt] using not_eventually.mp hn
  have hp : ∃ᶠ n in atTop, ∃ t : ℕ, ε/2 < |h (extra (n, pure t))| := by
    refine hf.mono ?_
    rintro n ⟨r, hr⟩
    have ht := ((hc.comp (fiber_cont n)).abs.tendsto r).comp (Ultrafilter.tendsto_pure_self r)
    exact (ht.eventually (lt_mem_nhds (show ε/2 < |h (extra (n, r))| by linarith))).exists
  let S := {n | ∃ t : ℕ, ε/2 < |h (extra (n, pure t))|}
  have : ((atTop : Filter ℕ) ⊓ 𝓟 S).NeBot := frequently_iff_neBot.mp hp
  obtain ⟨p, hp'⟩ := Ultrafilter.exists_le ((atTop : Filter ℕ) ⊓ 𝓟 S)
  classical
  let m := fun n ↦ if hn' : n ∈ S then hn'.choose else 0
  obtain ⟨z, hz'⟩ := graph_center m p (hp'.trans inf_le_left)
  have he := (hc.tendsto _).comp hz'
  rw [hz z] at he
  obtain ⟨n, hn', he'⟩ :=
    ((eventually_mem_set.mpr (le_principal_iff.mp (hp'.trans inf_le_right))).and
    (Metric.tendsto_nhds.mp he (ε/2) (by positivity))).exists
  simp only [Function.comp_apply, Real.dist_eq, sub_zero, m, dite_eq_left hn'] at he'
  exact (lt_asymm he' hn'.choose_spec)


private theorem lift_zero (h : L → ℝ) (hc : Continuous h)
    (ht : Tendsto h (coclosedCompact L) (𝓝 0)) :
    ∃ g : W → ℝ, Continuous g ∧ (∀ z, g (old z) = 0) ∧ ∀ x, g (extra x) = h x := by
  let g : W → ℝ := fun w ↦ match w with
    | old _ => 0
    | extra x => h x
  refine ⟨g, patched g continuous_const (fun n ↦ ?_) ?_, fun _ ↦ rfl, fun _ ↦ rfl⟩
  · exact hc.comp (continuous_const.prodMk continuous_id)
  · intro z ε hε
    obtain ⟨N, hN⟩ := eventually_atTop.mp (coclosed_iff.mp (Metric.tendsto_nhds.mp ht ε hε))
    let T := ⋃ i ∈ Finset.range N, fiber i
    have hclosed : IsClosed T :=
      isClosed_biUnion_finset fun i _ ↦ (fiber_compact i).isClosed
    have hz : old z ∉ T := by simp only [Finset.mem_range, fiber, mem_iUnion, mem_range,
        reduceCtorEq, exists_const, exists_false, not_false_eq_true, T]
    filter_upwards [hclosed.isOpen_compl.mem_nhds hz] with w hw x he
    subst w
    have hl : N ≤ x.1 := by
      by_contra! hn
      exact hw (mem_iUnion₂_of_mem (Finset.mem_range.mpr hn)
        (show extra x ∈ fiber x.1 from ⟨x.2, rfl⟩))
    rw [← Real.dist_eq]
    exact hN _ hl x.2

private def extensionData : AverageTransfer.Data Z W L where
  old := old
  extra := extra
  extFn := extFn
  old_cont := old_cont
  extra_cont := extra_cont
  cover := by
    rintro (z | x)
    · exact .inl ⟨z, rfl⟩
    · exact .inr ⟨x, rfl⟩
  extend := ext_cont
  agree := ext_old
  add := ext_add
  mul := ext_mul
  eval := ext_eval
  bound := ext_bound
  vanish := vanish
  lift := lift_zero

/-- TBE-OP-0159. Linear equivalence need not preserve countable compactness. -/
public theorem not_lInvariant : ¬ TkachukCpVol4.LEquivPreservesCountablyCompact :=
  (extensionData.counterexample not_cc).left

/-- TBE-OP-1079. The same counterexample works for bounded functions. -/
public theorem not_boundedInvariant :
    ¬ QagtPartQ3.TkachukCpBoundedLinHomeoPreservesCountablyCompact :=
  (extensionData.counterexample not_cc).right

end TopologyByExample.OpenProblems.Solutions.Averages

end

end _Consolidated_001

-- Source: Dimension/SipachevaTargets.lean
section _Consolidated_002

/-!
# Four catalogue problems from a pair of spaces with a positive-dimensional product

Given spaces `C₁` and `S₂` with the properties of `SipachevaSpaces`, Sipacheva's groups
`G₁ = LinFreeBoolean C₁` and `supportSubgroup S₂ ≤ CantorFreeBoolean` satisfy the hypotheses of
`TargetReductions`, so they settle TBE-OP-2815, TBE-OP-0901 and TBE-OP-0243 negatively and
TBE-OP-0676 positively.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.FreeBoolean TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension.SipachevaReduction

variable {C₁ : Type} [TopologicalSpace C₁] {S₂ : Set (ℕ → Bool)}

/-- The data of `SipachevaSpaces`, unpacked into a retraction of `G₁ × supportSubgroup S₂` onto
`C₁ × S₂`, together with the instances needed by the reductions. -/
theorem exists_retraction (h : SipachevaSpaces C₁ S₂) :
    TotallySeparatedSpace C₁ ∧ LindelofSpace (LinFreeBoolean C₁) ∧
    ∃ (s : C₁ × S₂ → LinFreeBoolean C₁ × supportSubgroup S₂)
      (r : LinFreeBoolean C₁ × supportSubgroup S₂ → C₁ × S₂),
      Continuous s ∧ Continuous r ∧ ∀ z, r (s z) = z := by
  obtain ⟨a, ha, hac, hbase⟩ := h.exists_tree
  refine ⟨totallySeparatedSpace_of_injective ha hac,
    lindelofSpace_linFreeBoolean h.lindelofSpace_pi, ?_⟩
  by_cases hne : Nonempty (C₁ × S₂)
  · obtain ⟨⟨x₀, y₀⟩⟩ := hne
    refine ⟨Prod.map ιLin inclS₂, Prod.map (retractionG₁ a x₀) (retractionS₂ y₀),
      continuous_ιLin.prodMap continuous_inclS₂,
      (continuous_retractionG₁ ha hac x₀ hbase).prodMap (continuous_retractionS₂ y₀),
      fun z => ?_⟩
    obtain ⟨x, y⟩ := z
    exact Prod.ext (retractionG₁_ιLin a x₀ x) (retractionS₂_inclS₂ y₀ y)
  · have : IsEmpty (C₁ × S₂) := not_nonempty_iff.1 hne
    exact absurd stronglyZeroDimensional_of_isEmpty h.not_stronglyZeroDimensional

/-- TBE-OP-2815 fails, given `SipachevaSpaces`. -/
theorem not_productRFactorizableAndSubgroupSigmaCompact_of_spaces (h : SipachevaSpaces C₁ S₂) :
    ¬ ArhangelskiiTkachenkoGroups2.ProductRFactorizableAndSubgroupSigmaCompactRFactorizable := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := exists_retraction h
  exact not_productRFactorizableAndSubgroupSigmaCompact (LinFreeBoolean C₁) CantorFreeBoolean
    (C₁ × S₂) (supportSubgroup S₂) h.not_stronglyZeroDimensional s r hs hr hrs

/-- TBE-OP-0901 fails, given `SipachevaSpaces`. -/
theorem not_moscowLindelofGroupProductDimFormula_of_spaces (h : SipachevaSpaces C₁ S₂) :
    ¬ TopologicalGroups.MoscowLindelofGroupProductDimFormula := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := exists_retraction h
  exact not_moscowLindelofGroupProductDimFormula (LinFreeBoolean C₁) CantorFreeBoolean
    (C₁ × S₂) (supportSubgroup S₂) h.not_stronglyZeroDimensional s r hs hr hrs

/-- TBE-OP-0676 holds, given `SipachevaSpaces`. -/
theorem moscowTopologicalGroupProductDimExceedsSum_of_spaces (h : SipachevaSpaces C₁ S₂) :
    Opit2Ch57To70.MoscowTopologicalGroupProductDimExceedsSum := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := exists_retraction h
  exact moscowTopologicalGroupProductDimExceedsSum (LinFreeBoolean C₁) CantorFreeBoolean
    (C₁ × S₂) (supportSubgroup S₂) h.not_stronglyZeroDimensional s r hs hr hrs

/-- TBE-OP-0243 fails, given `SipachevaSpaces`. -/
theorem not_dikranjanShakhmatovSubgroupDimMonotonicity_of_spaces (h : SipachevaSpaces C₁ S₂) :
    ¬ TopologicalGroups.DikranjanShakhmatovSubgroupDimMonotonicity := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := exists_retraction h
  exact not_dikranjanShakhmatovSubgroupDimMonotonicity (LinFreeBoolean C₁) CantorFreeBoolean
    (C₁ × S₂) (supportSubgroup S₂) h.not_stronglyZeroDimensional s r hs hr hrs

end TopologyByExample.Dimension.SipachevaReduction

end

end _Consolidated_002

-- Source: TbeOp3516.lean
section _Consolidated_003

/-!
# A Tychonoff space whose off-diagonal square is Sokolov is cosmic

Tkachuk asked whether a Tychonoff space `X` must have a countable network when the
off-diagonal square `(X × X) \ Δ` is a Sokolov space. This file answers yes
(`TopologyByExample.OpenProblems.Solutions.TbeOp3516.proved`).

The argument has two applications of the Sokolov property to `Y = (X × X) \ Δ`, for `X` with
at least two points.

* With the closed sets `F n = {p | (p 0).1 = (p n).2}` one gets a continuous `f : Y → Y`
  whose image has a countable network and which maps pairs `u, v` with `u.1 = v.2` to pairs
  with the same property. Hence `f (x, y) = (g x, g y)` for an injective `g`, so `f` is
  injective (`injective_of_sokolov_offDiag`).
* A continuous injection of a regular `T₁` space into a regular space, with image having a
  countable network, yields a countable family of closed sets separating ordered pairs of
  points (`exists_separating_closed_of_injective`). Feeding such a family to the Sokolov
  property gives a map which fixes every point, so the space itself has a countable network
  (`hasCountableNetwork_of_sokolov_of_separating`).

Finally `X` is the image of `Y` under the first projection.

## References

* V. V. Tkachuk, *Sixteen years of `C_p`-theory*, Questions and Answers in General Topology
  35 (2017), Problem 28, p. 20 (statement read).

No published source recording the answer was found. The argument was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and by Lean. The shortcut through the
injectivity of `f` (instead of a separate continuity argument for `g`) is the agents' own. Not
claimed as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3516

universe u

variable {Y : Type u} [TopologicalSpace Y]

/-- A Sokolov space with a sequence of closed sets separating ordered pairs of points (for
`u ≠ v` some member contains `u` but not `v`) has a countable network. -/
theorem hasCountableNetwork_of_sokolov_of_separating (hS : IsSokolovSpace Y)
    (D : ℕ → Set Y) (hD : ∀ n, IsClosed (D n))
    (hsep : ∀ u v : Y, u ≠ v → ∃ n, u ∈ D n ∧ v ∉ D n) : HasCountableNetwork Y := by
  obtain ⟨h, -, hnet, hF⟩ := hS.2 (fun n => {p | p 0 ∈ D n})
    (fun n => (hD n).preimage (continuous_apply 0))
  have hid : ∀ y, h y = y := by
    intro y
    by_contra hne
    obtain ⟨n, hyn, hhn⟩ := hsep y (h y) (Ne.symm hne)
    exact hhn (hF n (fun _ => y) hyn)
  refine FreeBoolean.hasCountableNetwork_of_surjective hnet continuous_subtypeVal ?_
  intro y
  exact ⟨⟨y, y, hid y⟩, rfl⟩

/-- A continuous injection `f` of a `T₁` space into a regular space whose image has a countable
network gives a sequence of closed sets separating ordered pairs of points. -/
theorem exists_separating_closed_of_injective {W : Type*} [TopologicalSpace W] [RegularSpace W]
    [T1Space W] {f : Y → W} (hf : Continuous f) (hinj : Injective f)
    (hnet : HasCountableNetwork (range f)) :
    ∃ D : ℕ → Set Y, (∀ n, IsClosed (D n)) ∧ ∀ u v : Y, u ≠ v → ∃ n, u ∈ D n ∧ v ∉ D n := by
  obtain ⟨N, hN, hNnet⟩ := hnet
  obtain ⟨e, he⟩ := (hN.insert univ).exists_eq_range (insert_nonempty _ _)
  set f' : Y → range f := rangeFactorization f
  have hf' : Continuous f' := hf.subtype_mk _
  refine ⟨fun n => f' ⁻¹' closure (e n), fun n => isClosed_closure.preimage hf', ?_⟩
  intro u v huv
  have hne : f' v ≠ f' u := fun h => huv (hinj (congrArg Subtype.val h)).symm
  obtain ⟨C, hC, hCc, hCs⟩ := exists_mem_nhds_isClosed_subset
    (isOpen_compl_singleton.mem_nhds hne.symm)
  obtain ⟨M, hM, huM, hMC⟩ :=
    hNnet (interior C) isOpen_interior (f' u) (mem_interior_iff_mem_nhds.mpr hC)
  have hMe : M ∈ range e := he ▸ mem_insert_of_mem _ hM
  obtain ⟨n, rfl⟩ := hMe
  refine ⟨n, subset_closure huM, fun hv => ?_⟩
  have : f' v ∈ C := closure_minimal (hMC.trans interior_subset) hCc hv
  exact hCs this rfl

/-- The off-diagonal square of a space. -/
abbrev OffDiag (X : Type u) : Set (X × X) := {p : X × X | p.1 ≠ p.2}

/-- If the off-diagonal square `Y` of a Hausdorff space with at least two points is Sokolov,
some continuous injection `Y → Y` has image with a countable network. -/
theorem injective_of_sokolov_offDiag {X : Type u} [TopologicalSpace X] [T2Space X]
    [Nontrivial X] (hS : IsSokolovSpace (OffDiag X)) :
    ∃ f : OffDiag X → OffDiag X, Continuous f ∧ Injective f ∧ HasCountableNetwork (range f) := by
  obtain ⟨f, hfc, hnet, hF⟩ := hS.2
    (fun n => {p : Fin (n + 1) → OffDiag X | (p 0).val.1 = (p (Fin.last n)).val.2})
    (fun n => isClosed_eq (by fun_prop) (by fun_prop))
  have H : ∀ u v : OffDiag X, u.val.1 = v.val.2 → (f u).val.1 = (f v).val.2 := fun u v huv =>
    hF 1 ![u, v] huv
  choose o ho using fun x : X => exists_ne x
  let a : X → OffDiag X := fun x => ⟨(x, o x), (ho x).symm⟩
  let b : X → OffDiag X := fun x => ⟨(o x, x), ho x⟩
  let g : X → X := fun x => (f (a x)).val.1
  have hfst : ∀ u : OffDiag X, (f u).val.1 = g u.val.1 := fun u =>
    (H u (b u.val.1) rfl).trans (H (a u.val.1) (b u.val.1) rfl).symm
  have hsnd : ∀ v : OffDiag X, (f v).val.2 = g v.val.2 := fun v =>
    (H (a v.val.2) v rfl).symm.trans (hfst (a v.val.2))
  have hg : Injective g := by
    intro x y hxy
    by_contra hne
    let w : OffDiag X := ⟨(x, y), hne⟩
    exact (f w).property ((hfst w).trans (hxy.trans (hsnd w).symm))
  refine ⟨f, hfc, fun u v huv => ?_, hnet⟩
  refine Subtype.ext (Prod.ext (hg ?_) (hg ?_))
  · rw [← hfst, ← hfst, huv]
  · rw [← hsnd, ← hsnd, huv]

/-- A Tychonoff space whose off-diagonal square is a Sokolov space has a countable network. -/
theorem proved : TkachukOffDiagonalSokolovIsCosmic := by
  intro X _ _ hS
  rcases subsingleton_or_nontrivial X with hX | hX
  · refine ⟨{univ}, countable_singleton _, fun U _ x hx => ⟨univ, rfl, mem_univ x, ?_⟩⟩
    exact fun y _ => Subsingleton.elim x y ▸ hx
  obtain ⟨f, hfc, hinj, hnet⟩ := injective_of_sokolov_offDiag (X := X) hS
  obtain ⟨D, hD, hsep⟩ := exists_separating_closed_of_injective hfc hinj hnet
  have hY := hasCountableNetwork_of_sokolov_of_separating hS D hD hsep
  refine FreeBoolean.hasCountableNetwork_of_surjective hY
    (continuous_fst.comp continuous_subtypeVal) fun x => ?_
  obtain ⟨y, hy⟩ := exists_ne x
  exact ⟨⟨(x, y), hy.symm⟩, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3516

end

end _Consolidated_003

-- Source: TbeOp4560.lean
section _Consolidated_004

/-!
# TBE-OP-4560: The `Z`-Isbell topology `t_1^Z` on `C(Y, Z)` need not be completely regular

We disprove `QagtPartQ2.GeorgiouZIsbellTopologyCompletelyRegular`
(Georgiou, QAGT 32(1), Question 2, p. 31).

Immediate corollary of `TbeOp4561`: `Bool` is discrete (hence completely regular), while
`(C(ArensFort, Bool), zIsbellTopology ArensFort Bool)` is not regular and hence not completely
regular.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4560

open TopologyByExample.OpenProblems.QagtPartQ2
open TopologyByExample.OpenProblems.Solutions.TbeOp3110
open TopologyByExample.OpenProblems.Solutions.TbeOp4561

/-- Disproof of `QagtPartQ2.GeorgiouZIsbellTopologyCompletelyRegular` (TBE-OP-4560). -/
theorem disproved : ¬ GeorgiouZIsbellTopologyCompletelyRegular := by
  intro h
  have hCR : @CompletelyRegularSpace C(TbeOp3110.ArensFort, Bool)
      (zIsbellTopology TbeOp3110.ArensFort Bool) :=
    h TbeOp3110.ArensFort Bool inferInstance
  let _ : TopologicalSpace C(TbeOp3110.ArensFort, Bool) :=
    zIsbellTopology TbeOp3110.ArensFort Bool
  exact not_regular_of_isSplitting_of_isOpen_openGH
    (zIsbellTopology TbeOp3110.ArensFort Bool)
    isSplitting_zIsbell isOpen_openGH_zIsbell inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp4560

end

end _Consolidated_004
