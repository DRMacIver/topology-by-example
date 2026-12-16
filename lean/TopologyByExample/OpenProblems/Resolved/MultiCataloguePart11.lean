/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Order.FixedPoints
public import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.ContinuousMap.T0Sierpinski
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Order
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Ultrafilter
public import TopologyByExample.Axioms.ConsolidatedPart04
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Resolved.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard07
import TopologyByExample.OpenProblems.Resolved.Helpers.FreeBoolean
public import TopologyByExample.OpenProblems.Resolved.Helpers.General
public import TopologyByExample.OpenProblems.Resolved.MultiCatalogue
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart02
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart07
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.Resolved.TkachukCpVol4
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ColumnRefinement
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DoubleArrow
import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompleteArcSpace
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Consolidated.General
public import TopologyByExample.Theorems.Consolidated.GeneralPart03
public import TopologyByExample.Theorems.Consolidated.OcaTrivial
import TopologyByExample.Theorems.Consolidated.Sweep29
public import TopologyByExample.Theorems.DomainTheoryLandmarks
import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart11`

Consolidated from 19 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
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
    simpa using Tendsto.add hS hT
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
    (density_nonneg _) (fun n ↦ ?_)
  have he : sec (S ∪ T) n = sec S n ∪ sec T n := by ext; simp [sec]
  unfold density
  rw [he, ← add_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast Finset.card_union_le _ _

private theorem Sparse.empty : Sparse ∅ := by
  have he : density ∅ = fun _ ↦ 0 := by ext; simp [density, sec]
  rw [Sparse, he]
  exact tendsto_const_nhds

private theorem Sparse.biUnion {ι : Type} (F : Finset ι) (S : ι → Set D)
    (h : ∀ i, Sparse (S i)) : Sparse (⋃ i ∈ F, S i) := by
  classical
  induction F using Finset.induction_on with
  | empty => simpa using Sparse.empty
  | insert i s _ ih => simpa using (h i).union ih

private theorem Sparse.level (n : ℕ) : Sparse {d | d.1 = n} := by
  refine Tendsto.congr' (f₁ := fun _ ↦ 0) ?_ tendsto_const_nhds
  filter_upwards [eventually_gt_atTop n] with k hk
  simp [density, sec, hk.ne']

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
    ext p; simp [profile]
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
    have he : ∃ᶠ i in atTop, (d i).1 < n := by simpa [Filter.Frequently] using hn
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
      simpa using hl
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
  simp [lift, Ultrafilter.coe_map, Function.comp_def, Filter.map_const]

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
  simpa [J, mul_comm] using (Finset.sum_le_sum (s := Finset.univ) fun j _ ↦ hv j)

private theorem mean_near {n : ℕ} {v : J n → ℝ} {a M ε : ℝ} {S : Set D}
    (hε : 0 < ε) (hM : ∀ j, |v j| ≤ M) (ha : |a| ≤ M)
    (hclose : ∀ j ∉ sec S n, |v j - a| < ε / 2)
    (hsmall : 2 * M * density S n < ε / 2) : |mean v - a| < ε := by
  have hn : 0 < (n + 1 : ℝ) := by positivity
  have h : mean v - a = (∑ j, (v j - a)) / (n + 1 : ℝ) := by
    simp [mean, Finset.sum_sub_distrib, J, sub_div, mul_div_cancel_left₀ _ hn.ne']
  rw [h, abs_div, abs_of_pos hn, div_lt_iff₀ hn]
  refine (Finset.abs_sum_le_sum_abs _ _).trans_lt ?_
  have hsum : ∀ j, |v j - a| ≤ ε / 2 + 2 * M * (if j ∈ sec S n then 1 else 0) := by
    intro j
    split
    · exact (abs_sub _ _).trans (by linarith [hM j])
    · next hj => simpa using (hclose j hj).le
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
  · simp [extFn, mean, Finset.sum_add_distrib, add_div]

private theorem ext_mul (c : ℝ) (f : Z → ℝ) (w : W) :
    extFn (fun z ↦ c * f z) w = c * extFn f w := by
  rcases w with z | ⟨n, r⟩
  · rfl
  · simp [extFn, mean, ← Finset.mul_sum, mul_div_assoc]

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
  have he : (sample n r j).val.2 i = zero i := by simp [sample, profile, zero, hnot]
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
    simpa using Tendsto.const_mul (2 * M) hS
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
    simp [q, Ultrafilter.coe_map, u, Function.comp_def, hp]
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
    simpa [Real.dist_eq, Function.comp_def] using not_eventually.mp hn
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
    have hz : old z ∉ T := by simp [T, fiber]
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

-- Source: FixedPointProducts.lean
section _Consolidated_002

/-!
# Fixed points on products with homotopy obstructions

A retraction preserves asphericity and torsion freeness of the fundamental
group. The arguments use the same homotopy constructions as the proofs for
stick spaces in `Spaces.CWCompactLandmarks` and the retraction argument of
`FiniteT0FullAsphericalCertRetract` in this library.

For products of two spaces with the fixed point property, it suffices for the
second coordinate of a self-map to be constant on each copy of the first
factor. This occurs for a path connected first factor and a totally path
disconnected second factor. The corresponding argument for the Sierpiński
factor uses specialization and the least fixed point of a monotone map. A
large index set gives the cardinality witnesses. Indexing by the open subsets
of the ultrafilter space gives an embedding of βℕ.

The retraction proofs adapt arguments by Gemini and Claude under the direction of
David R. MacIver. Codex (OpenAI GPT-6) wrote this file under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FixedPointProducts

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A retract of an aspherical space is aspherical. -/
theorem aspherical_of_retract (s : C(X, Y)) (r : C(Y, X)) (h : ∀ x, r (s x) = x)
    (ha : AsphericalSpace Y) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ⟨fun a b ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ a b fun p q ↦ ?_
  let lift (g : GenLoop (Fin n) X x) : GenLoop (Fin n) Y (s x) :=
    ⟨s.comp g.val, fun u hu ↦ congrArg s (g.property u hu)⟩
  have he (g : GenLoop (Fin n) X x) : r.comp (lift g).val = g.val :=
    ContinuousMap.ext fun t ↦ h (g t)
  obtain ⟨H⟩ := Quotient.exact ((ha.out (s x) n hn).elim ⟦lift p⟧ ⟦lift q⟧)
  exact Quotient.sound ⟨(H.compContinuousMap r).cast (he p) (he q)⟩

/-- The maps induced by a section and its retraction split on each fundamental group. -/
theorem fundamentalGroup_leftInverse (s : C(X, Y)) (r : C(Y, X))
    (h : ∀ x, r (s x) = x) (x : X) :
    Function.LeftInverse (FundamentalGroup.mapOfEq r (h x))
      (FundamentalGroup.mapOfEq s (x := x) rfl) := by
  intro g
  rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
  rcases g with ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (h (γ t)).symm) rfl⟩

/-- Torsion freeness of the fundamental group passes to retracts. -/
theorem torsionFree_of_retract (s : C(X, Y)) (r : C(Y, X)) (h : ∀ x, r (s x) = x)
    (ht : TorsionFreeFundamentalGroupSpace Y) : TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  apply (fundamentalGroup_leftInverse s r h x).injective
  rw [map_one]
  apply ht.out (s x) _ n hn
  rw [← map_pow, hg, map_one]

/-- Any nonaspherical first factor obstructs asphericity of the product. -/
theorem not_aspherical_prod (h : ¬AsphericalSpace X) [Nonempty Y] :
    ¬AsphericalSpace (X × Y) :=
  let y := Classical.choice (inferInstance : Nonempty Y)
  fun hp ↦ h (aspherical_of_retract ⟨fun x ↦ (x, y), continuous_id.prodMk continuous_const⟩
    ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl) hp)

/-- Fundamental group torsion in a factor persists in the product. -/
theorem not_torsionFree_prod (h : ¬TorsionFreeFundamentalGroupSpace X) [Nonempty Y] :
    ¬TorsionFreeFundamentalGroupSpace (X × Y) :=
  let y := Classical.choice (inferInstance : Nonempty Y)
  fun hp ↦ h (torsionFree_of_retract ⟨fun x ↦ (x, y), continuous_id.prodMk continuous_const⟩
    ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl) hp)

/-- In the product under consideration a continuous self-map descends to
the space of path components by the second projection. -/
theorem snd_eq [PathPreconnectedSpace X] [TotallyPathDisconnectedSpace Y]
    {f : X × Y → X × Y} (hf : Continuous f) (x x' : X) (y : Y) :
    (f (x, y)).2 = (f (x', y)).2 :=
  TotallyPathDisconnectedSpace.eq_of_joined _ _
    ((PathPreconnectedSpace.joined x x').map
      (hf.snd.comp (continuous_id.prodMk continuous_const)))

/-- Fix the second coordinate first, then restrict to its invariant fiber. -/
theorem fixedPoint_prod [Nonempty X] [PathPreconnectedSpace X]
    [TotallyPathDisconnectedSpace Y] (hx : FixedPointProperty X) (hy : FixedPointProperty Y) :
    FixedPointProperty (X × Y) := by
  refine ⟨fun f hf ↦ ?_⟩
  let x₀ := Classical.choice (inferInstance : Nonempty X)
  obtain ⟨y, hy'⟩ := hy.out (fun y ↦ (f (x₀, y)).2)
    (hf.snd.comp (continuous_const.prodMk continuous_id))
  obtain ⟨x, hx'⟩ := hx.out (fun x ↦ (f (x, y)).1)
    (hf.fst.comp (continuous_id.prodMk continuous_const))
  exact ⟨(x, y), Prod.ext hx' ((snd_eq hf x x₀ y).trans hy')⟩

/-- Rigidity of the second factor forces every homeomorphism of the product
to preserve its second coordinate. -/
theorem snd_homeomorph [PathPreconnectedSpace X] [TotallyPathDisconnectedSpace Y]
    (hr : RigidSpace Y) (e : X × Y ≃ₜ X × Y) (x : X) (y : Y) : (e (x, y)).2 = y := by
  let g : Y ≃ₜ Y := {
    toFun := fun z ↦ (e (x, z)).2
    invFun := fun z ↦ (e.symm (x, z)).2
    left_inv := fun z ↦ (snd_eq e.symm.continuous x (e (x, z)).1 (e (x, z)).2).trans
      (congrArg Prod.snd (e.symm_apply_apply (x, z)))
    right_inv := fun z ↦ (snd_eq e.continuous x (e.symm (x, z)).1 (e.symm (x, z)).2).trans
      (congrArg Prod.snd (e.apply_symm_apply (x, z)))
    continuous_toFun := e.continuous.snd.comp (continuous_const.prodMk continuous_id)
    continuous_invFun := e.symm.continuous.snd.comp (continuous_const.prodMk continuous_id) }
  exact DFunLike.congr_fun (hr.out g) y

/-- Distinct path components of the product cannot be interchanged. -/
theorem not_homogeneous_prod [Nonempty X] [PathPreconnectedSpace X] [Nontrivial Y]
    [TotallyPathDisconnectedSpace Y] (hr : RigidSpace Y) : ¬HomogeneousSpace (X × Y) := by
  intro h
  let x := Classical.choice (inferInstance : Nonempty X)
  obtain ⟨y, z, hyz⟩ := exists_pair_ne Y
  obtain ⟨e, he⟩ := h.out (x, y) (x, z)
  exact hyz ((snd_homeomorph hr e x y).symm.trans (congrArg Prod.snd he))

/-- Specialization on a Sierpiński power is reverse pointwise implication. -/
theorem power_specializes {ι : Type*} {u v : ι → Prop} : u ⤳ v ↔ v ≤ u :=
  specializes_pi.trans (forall_congr' fun _ ↦ Topology.IsUpperSet.specializes_iff_le)

/-- Every continuous map of a power of the Sierpiński space is monotone
for the pointwise order, so its least fixed point supplies a witness. -/
theorem fixedPoint_sierpinski (ι : Type*) : FixedPointProperty (ι → Prop) := by
  refine ⟨fun f hf ↦ ?_⟩
  let g : (ι → Prop) →o (ι → Prop) := ⟨f, fun _ _ hu ↦
    power_specializes.mp ((power_specializes.mpr hu).map hf)⟩
  exact ⟨g.lfp, g.map_lfp⟩

/-- The top element specializes to every point of a Sierpiński power. The
first coordinate of a self-map is constant on each such fiber when the
first factor is T₁. -/
theorem fixedPoint_prod_sierpinski [T1Space X] (ι : Type*) (h : FixedPointProperty X) :
    FixedPointProperty (X × (ι → Prop)) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out (fun x ↦ (f (x, ⊤)).1)
    (hf.fst.comp (continuous_id.prodMk continuous_const))
  obtain ⟨z, hz⟩ := (fixedPoint_sierpinski ι).out (fun z ↦ (f (x, z)).2)
    (hf.snd.comp (continuous_const.prodMk continuous_id))
  have hs : ⊤ ⤳ z := power_specializes.mpr le_top
  have he := hs.map (hf.fst.comp (continuous_const (y := x) |>.prodMk continuous_id))
  exact ⟨(x, z), Prod.ext (he.eq.symm.trans hx) hz⟩

/-- Distinct comparable points in one fiber disprove the T₁ property. -/
theorem not_t1_prod_sierpinski [Nonempty X] (ι : Type*) [Nonempty ι] :
    ¬T1Space (X × (ι → Prop)) := by
  intro _
  let x := Classical.choice (inferInstance : Nonempty X)
  have hs : (⊤ : ι → Prop) ⤳ ⊥ := power_specializes.mpr le_top
  exact top_ne_bot (congrArg Prod.snd ((specializes_refl x).prod hs).eq)

open TopologicalSpace ColumnRefinement

private theorem no_connected_nhds {A : Type} [TopologicalSpace A] (U : Set A)
    (hu : IsOpen U) (hne : U.Nonempty) (ht : IsTotallyDisconnected U)
    (hc : ∀ V : Set A, IsOpen V → V.Nonempty → ¬V.Countable) : ¬LocallyConnectedSpace A := by
  intro h
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, hsub, hv, hxv, hconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h x U (hu.mem_nhds hx)
  exact hc V hv ⟨x, hxv⟩ (ht V hsub hconn.isPreconnected).countable

/-- An open column in the complement of the old dispersion set has no connected
open neighborhoods. -/
theorem not_locallyConnected {A : Type} [τ : TopologicalSpace A] (p : Frame A)
    (ht : IsTotallyDisconnected p.Rᶜ) : ¬@LocallyConnectedSpace A p.topology := by
  refine @no_connected_nhds A p.topology _ (p.isOpen_column default)
    ⟨p.e (0, default, default), 0, default, rfl⟩ ?_ ?_
  · intro V hsub hV
    apply ht V
    · intro x hx
      obtain ⟨j, t, rfl⟩ := hsub hx
      exact p.avoid _
    intro u v hu hv
    exact hV u v (p.finer _ hu) (p.finer _ hv)
  rintro V hV ⟨x, hx⟩ hc
  obtain ⟨U, hU, hxU, h⟩ := p.spread hV hx
  obtain ⟨y, hy, -, hn⟩ := h U V hU ⟨x, hxU, hxU⟩ (p.small_of_countable hc)
  exact hn hy

private theorem column_factor :
    ∃ (A : Type) (_ : TopologicalSpace A),
      Properties A ∧ FixedPointProperty A ∧ RigidSpace A ∧ ¬LocallyConnectedSpace A := by
  have := RigidDendrite.compactSpace
  have := RigidDendrite.metrizableSpace
  have := RigidDendrite.nontrivial
  have := RigidDendrite.connectedSpace
  have := RigidDendrite.secondCountableTopology
  have := RigidDendrite.fixedPointProperty
  have := RigidDendrite.rigidSpace
  obtain ⟨p, ht⟩ := Frame.rigidDendrite_frame
  exact ⟨_, p.topology, @Properties.mk _ p.topology p.cardinal_eq_continuum p.submetrizableSpace
    p.pseudocompactSpace p.anticompact p.meagre p.not_countablyTight p.not_semiregular
    p.not_weightAtMostContinuum p.not_lindelof p.not_countablyMetacompact p.not_ccc,
    p.fixedPointProperty, p.rigidSpace, not_locallyConnected p ht⟩

private theorem slice (x : X) [T1Space X] : IsClosedEmbedding (Prod.mk x : Y → X × Y) := by
  refine ⟨isEmbedding_prodMkRight x, ?_⟩
  have he : range (Prod.mk x : Y → X × Y) = Prod.fst ⁻¹' {x} := by
    ext ⟨a, b⟩
    simp [eq_comm]
  rw [he]
  exact isClosed_singleton.preimage continuous_fst

private theorem semi_factor [Nonempty X] (h : SemiregularSpace (X × Y)) :
    SemiregularSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) ?_⟩
  · rw [← hs]
    exact isOpen_interior
  intro y U hy hu
  obtain ⟨W, hw, hxy, hsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show (x, y) ∈ Prod.snd ⁻¹' U from hy) (hu.preimage continuous_snd)
  obtain ⟨A, B, ha, hb, hxa, hyb, hab⟩ := isOpen_prod_iff.mp (h.isTopologicalBasis.isOpen hw)
    x y hxy
  refine ⟨interior (closure B), ?_, interior_maximal subset_closure hb hyb, ?_⟩
  · exact subset_antisymm (interior_mono (closure_minimal interior_subset isClosed_closure))
      (interior_maximal subset_closure isOpen_interior)
  intro z hz
  have hrect : (x, z) ∈ interior (closure (A ×ˢ B)) := by
    rw [closure_prod_eq, interior_prod_eq]
    exact ⟨interior_maximal subset_closure ha hxa, hz⟩
  exact hsub (show (x, z) ∈ W by
    rw [← hw]
    exact interior_mono (closure_mono hab) hrect)

/-- Properties of the product with the refined rigid dendrite. -/
structure ProductProperties (A : Type) [TopologicalSpace A] : Prop where
  /-- A fixed point exists for every endomorphism. -/
  fixed : FixedPointProperty A
  /-- Higher homotopy survives from the projective plane. -/
  asph : ¬AsphericalSpace A
  /-- Fundamental group torsion survives from the projective plane. -/
  torsion : ¬TorsionFreeFundamentalGroupSpace A
  /-- The product is Hausdorff. -/
  hausdorff : T2Space A
  /-- It is nonempty. -/
  nonempty : Nonempty A
  /-- Path components are preserved by all homeomorphisms. -/
  homogeneous : ¬HomogeneousSpace A
  /-- There is more than one path component. -/
  path : ¬PathPreconnectedSpace A
  /-- An open column obstructs local connectedness. -/
  localConn : ¬LocallyConnectedSpace A
  /-- Projection pulls back the meagre cover of the second factor. -/
  meagre : IsMeagre (univ : Set A)
  /-- The columns give an uncountable cellular family. -/
  ccc : ¬∀ S : Set (Set A), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable
  /-- The countable cover on a closed slice has no point-finite open refinement. -/
  countMeta : ¬CountablyMetacompactSpace A
  /-- No countable subcover in general. -/
  lindelof : ¬LindelofSpace A
  /-- The second factor has no compact neighborhoods. -/
  weak : ¬WeaklyLocallyCompactSpace A
  /-- Semiregularity fails in the second factor. -/
  semi : ¬SemiregularSpace A
  /-- Large weight is witnessed by the second factor. -/
  weight : ¬WeightAtMostContinuum A
  /-- Closure is not determined by countable subsets. -/
  tight : ¬CountablyTightSpace A
  /-- Radiality would descend to the second factor. -/
  radial : ¬RadialSpace A
  /-- Sequentiality would descend by the second projection. -/
  sequential : ¬SequentialSpace A

private theorem product_properties
    (ha : ¬AsphericalSpace RealProjectivePlane)
    (ht : ¬TorsionFreeFundamentalGroupSpace RealProjectivePlane) :
    ∃ (X : Type) (_ : TopologicalSpace X), ProductProperties X := by
  obtain ⟨A, t, h, fixed, rigid, hl⟩ := column_factor
  have := h.infinite
  have := h.submetric
  have := h.anti
  have := RealProjectivePlane.nonempty
  have := RealProjectivePlane.t2Space
  have := RealProjectivePlane.pathPreconnectedSpace
  let x := Classical.choice RealProjectivePlane.nonempty
  have he := slice (Y := A) x
  have hweak : ¬WeaklyLocallyCompactSpace A := by
    intro _
    have : AlexandrovDiscrete A :=
      alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
    exact h.semi inferInstance
  refine ⟨RealProjectivePlane × A, inferInstance, ?_⟩
  refine {
    fixed := fixedPoint_prod PolishSpaces.realProjectivePlane_fixedPointProperty fixed
    asph := not_aspherical_prod ha
    torsion := not_torsionFree_prod ht
    hausdorff := inferInstance
    nonempty := inferInstance
    homogeneous := not_homogeneous_prod rigid
    path := ?_
    localConn := fun _ ↦ hl (locallyConnectedSpace_of_prod_right (X := RealProjectivePlane))
    meagre := ?_
    ccc := fun hc ↦ h.ccc (ccc_of_ccc_prod_right hc)
    countMeta := fun _ ↦ h.countMeta he.countablyMetacompactSpace
    lindelof := fun _ ↦ h.lindelof he.LindelofSpace
    weak := fun hw ↦ hweak (weaklyLocallyCompactSpace_prod_iff.mp hw).2
    semi := fun hs ↦ h.semi (semi_factor hs)
    weight := fun hw ↦ h.weight (CompactHausdorff.weightAtMostContinuum_prod_iff.mp hw).2
    tight := fun _ ↦ h.tight (CompactHausdorff.product_countablyTight_right
      (X := RealProjectivePlane))
    radial := fun _ ↦ h.not_radial
      (CompactHausdorff.product_radial_right (X := RealProjectivePlane))
    sequential := fun _ ↦ h.not_sequential
      (isQuotientMap_snd (X := RealProjectivePlane)).sequentialSpace }
  · intro hp
    obtain ⟨y, z, hyz⟩ := exists_pair_ne A
    have hpath := pathPreconnectedSpace_of_prod_right (X := RealProjectivePlane) (Y := A)
    exact hyz (TotallyPathDisconnectedSpace.eq_of_joined _ _ (hpath.joined y z))
  · simpa using h.meagre.preimage_of_isOpenMap
      (continuous_snd (X := RealProjectivePlane)) isOpenMap_snd

namespace ProductProperties

variable {A : Type} [TopologicalSpace A] (h : ProductProperties A)

include h

private theorem regular : ¬RegularSpace A := fun _ ↦ h.semi inferInstance

private theorem normal : ¬NormalSpace A := by
  have := h.hausdorff
  exact fun _ ↦ h.regular inferInstance

private theorem compact : ¬CompactSpace A := fun _ ↦ h.lindelof inferInstance

private theorem not_baire : ¬BaireSpace A := by
  have := h.nonempty
  exact fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty h.meagre

private theorem not_separable : ¬SeparableSpace A := by
  intro _
  apply h.ccc
  intro S ho hp
  exact hp.countable_of_isOpen (fun s hs ↦ (ho s hs).1) (fun s hs ↦ (ho s hs).2)

private theorem not_hereditarilySeparable : ¬HereditarilySeparableSpace A := by
  intro hs
  have := hs.out Set.univ
  exact h.not_separable ((Homeomorph.Set.univ A).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ A).continuous)

private theorem not_hereditarilyParacompact : ¬HereditarilyParacompactSpace A := by
  intro hp
  have := (Homeomorph.Set.univ A).paracompactSpace_iff.mp (hp.out Set.univ)
  exact h.countMeta inferInstance

private theorem not_coreCompact : ¬CoreCompactSpace A := by
  intro hc
  have := h.hausdorff
  have : SoberSpace A := soberSpace_of_t2Space
  have : WellFilteredSpace A := wellFilteredSpace_of_soberSpace
  have : LocallyCompactSpace A := locallyCompactSpace_of_wellFiltered_of_coreCompact
  exact h.weak inferInstance

private theorem not_countablyCompact : ¬CountablyCompactSpace A :=
  fun _ ↦ h.countMeta inferInstance

private theorem not_limitPointCompact :
    ¬∀ s : Set A, s.Infinite → ∃ x, AccPt x (Filter.principal s) := by
  have := h.hausdorff
  exact fun hlim ↦ h.not_countablyCompact (countablyCompactSpace_of_limitPointCompact hlim)

private theorem not_frechet : ¬FrechetUrysohnSpace A := fun _ ↦ h.sequential inferInstance

private theorem not_first : ¬FirstCountableTopology A := fun _ ↦ h.not_frechet inferInstance

end ProductProperties

private abbrev S := RealProjectivePlane × (Set (Set ℕ) → Prop)

private theorem sierpinski_fixed : FixedPointProperty S := by
  have := RealProjectivePlane.t2Space
  exact fixedPoint_prod_sierpinski _ PolishSpaces.realProjectivePlane_fixedPointProperty

private theorem sierpinski_not_t1 : ¬T1Space S := by
  have := RealProjectivePlane.nonempty
  exact not_t1_prod_sierpinski _

private theorem sierpinski_not_unique : ¬UniqueSequentialLimitsSpace S :=
  fun _ ↦ sierpinski_not_t1 t1Space_of_uniqueSequentialLimitsSpace

private theorem sierpinski_not_kc : ¬KCSpace S :=
  fun _ ↦ sierpinski_not_unique uniqueSequentialLimitsSpace_of_kcSpace

private theorem sierpinski_not_square : ¬KCSquare S :=
  fun _ ↦ sierpinski_not_kc kcSpace_of_kcSquare

private theorem large : ¬ Cardinal.mk S ≤ 2 ^ Cardinal.continuum := by
  let x := Classical.choice RealProjectivePlane.nonempty
  let f : Set (Set (Set ℕ)) → S := fun t ↦ (x, fun b ↦ b ∈ t)
  have hi : Function.Injective f := by
    intro a b h
    exact Set.ext fun t ↦ Iff.of_eq (congrFun (congrArg Prod.snd h) t)
  have hle := Cardinal.mk_le_of_injective hi
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    at hle
  exact (lt_of_lt_of_le (Cardinal.cantor _) hle).not_ge

private theorem not_continuum : ¬ Cardinal.mk S = Cardinal.continuum :=
  fun h ↦ large (h.le.trans (Cardinal.cantor _).le)

private abbrev B := RealProjectivePlane × (Opens (Ultrafilter ℕ) → Prop)

private theorem beta_fixed : FixedPointProperty B := by
  have := RealProjectivePlane.t2Space
  exact fixedPoint_prod_sierpinski _ PolishSpaces.realProjectivePlane_fixedPointProperty

private theorem beta_contains : ContainsBetaNat B := by
  let x := Classical.choice RealProjectivePlane.nonempty
  exact ⟨⟨_, (isEmbedding_prodMkRight x).comp (productOfMemOpens_isEmbedding (Ultrafilter ℕ))⟩⟩

end TopologyByExample.FixedPointProducts

namespace TopologyByExample.OpenProblems.Solutions.FixedPointProducts

open TopologyByExample.FixedPointProducts FrontierMined

private theorem ha : ¬AsphericalSpace RealProjectivePlane :=
  CWManifolds.realProjectivePlane_not_aspherical

private theorem ht : ¬TorsionFreeFundamentalGroupSpace RealProjectivePlane :=
  CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup

/-- TBE-OP-7800. Fixed-point property, not metrizable, fundamental group with torsion. -/
theorem op7800 : Curated100Frontier7800 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.regular inferInstance, h.torsion⟩

/-- TBE-OP-7801. Fixed-point property, not aspherical, not metrizable. -/
theorem op7801 : Curated100Frontier7801 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.regular inferInstance⟩

/-- TBE-OP-7924. Fixed-point property, not aspherical, not Corson compact. -/
theorem op7924 : Curated100Frontier7924 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hc ↦ h.compact hc.out.1⟩

/-- TBE-OP-7925. Fixed-point property, not Corson compact, fundamental group with torsion. -/
theorem op7925 : Curated100Frontier7925 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hc ↦ h.compact hc.out.1, h.torsion⟩

/-- TBE-OP-7929. Fixed-point property, not aspherical, not completely metrizable. -/
theorem op7929 : Curated100Frontier7929 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.regular inferInstance⟩

/-- TBE-OP-7931. Fixed-point property, not completely metrizable, fundamental group with
torsion. -/
theorem op7931 : Curated100Frontier7931 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.regular inferInstance, h.torsion⟩

/-- TBE-OP-7991. Fixed-point property, not perfectly normal, fundamental group with torsion. -/
theorem op7991 : Curated100Frontier7991 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.normal inferInstance, h.torsion⟩

/-- TBE-OP-7994. Fixed-point property, not aspherical, not perfectly normal. -/
theorem op7994 : Curated100Frontier7994 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.normal inferInstance⟩

/-- TBE-OP-8016. Fixed-point property, not KC, fundamental group with torsion. -/
theorem op8016 : Curated100Frontier8016 := by
  exact ⟨S, inferInstance, sierpinski_fixed, sierpinski_not_kc, not_torsionFree_prod ht⟩

/-- TBE-OP-8020. Fixed-point property, not aspherical, not KC. -/
theorem op8020 : Curated100Frontier8020 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, sierpinski_not_kc⟩

/-- TBE-OP-8028. Fixed-point property, not KC square, fundamental group with torsion. -/
theorem op8028 : Curated100Frontier8028 := by
  exact ⟨S, inferInstance, sierpinski_fixed, sierpinski_not_square, not_torsionFree_prod ht⟩

/-- TBE-OP-8031. Fixed-point property, not aspherical, not KC square. -/
theorem op8031 : Curated100Frontier8031 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, sierpinski_not_square⟩

/-- TBE-OP-8037. Fixed-point property, not Hausdorff, fundamental group with torsion. -/
theorem op8037 : Curated100Frontier8037 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    fun _ ↦ sierpinski_not_t1 inferInstance, not_torsionFree_prod ht⟩

/-- TBE-OP-8040. Fixed-point property, not aspherical, not Hausdorff. -/
theorem op8040 : Curated100Frontier8040 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_aspherical_prod ha, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8041. Fixed-point property, not aspherical, not completely regular. -/
theorem op8041 : Curated100Frontier8041 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.regular inferInstance⟩

/-- TBE-OP-8045. Fixed-point property, not completely regular, fundamental group with torsion.
-/
theorem op8045 : Curated100Frontier8045 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.regular inferInstance, h.torsion⟩

/-- TBE-OP-8054. Fixed-point property, fundamental group with torsion, not Urysohn. -/
theorem op8054 : Curated100Frontier8054 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_torsionFree_prod ht, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8058. Fixed-point property, not aspherical, not Urysohn. -/
theorem op8058 : Curated100Frontier8058 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_aspherical_prod ha, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8091. Fixed-point property, not aspherical, not dyadic. -/
theorem op8091 : Curated100Frontier8091 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hc ↦ h.compact hc.out.1⟩

/-- TBE-OP-8092. Fixed-point property, not dyadic, fundamental group with torsion. -/
theorem op8092 : Curated100Frontier8092 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hc ↦ h.compact hc.out.1, h.torsion⟩

/-- TBE-OP-8117. Fixed-point property, not aspherical, not CW-complex. -/
theorem op8117 : Curated100Frontier8117 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.localConn CWComplexes.cw_locallyConnected⟩

/-- TBE-OP-8121. Fixed-point property, not CW-complex, fundamental group with torsion. -/
theorem op8121 : Curated100Frontier8121 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.localConn CWComplexes.cw_locallyConnected, h.torsion⟩

/-- TBE-OP-8150. Fixed-point property, not fully normal, fundamental group with torsion. -/
theorem op8150 : Curated100Frontier8150 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hf ↦ h.normal hf.1.normalSpace, h.torsion⟩

/-- TBE-OP-8151. Fixed-point property, not aspherical, not fully normal. -/
theorem op8151 : Curated100Frontier8151 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hf ↦ h.normal hf.1.normalSpace⟩

/-- TBE-OP-8246. Fixed-point property, not regular, fundamental group with torsion. -/
theorem op8246 : Curated100Frontier8246 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.regular, h.torsion⟩

/-- TBE-OP-8249. Fixed-point property, not aspherical, not regular. -/
theorem op8249 : Curated100Frontier8249 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.regular⟩

/-- TBE-OP-8255. Fixed-point property, not functionally Hausdorff, fundamental group with
torsion. -/
theorem op8255 : Curated100Frontier8255 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    fun _ ↦ sierpinski_not_t1 inferInstance, not_torsionFree_prod ht⟩

/-- TBE-OP-8258. Fixed-point property, not aspherical, not functionally Hausdorff. -/
theorem op8258 : Curated100Frontier8258 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_aspherical_prod ha, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8359. Fixed-point property, not T₁, fundamental group with torsion. -/
theorem op8359 : Curated100Frontier8359 := by
  exact ⟨S, inferInstance, sierpinski_fixed, sierpinski_not_t1, not_torsionFree_prod ht⟩

/-- TBE-OP-8363. Fixed-point property, not aspherical, not T₁. -/
theorem op8363 : Curated100Frontier8363 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, sierpinski_not_t1⟩

/-- TBE-OP-8370. Fixed-point property, fundamental group with torsion, nonunique sequential
limits. -/
theorem op8370 : Curated100Frontier8370 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_torsionFree_prod ht, sierpinski_not_unique⟩

/-- TBE-OP-8372. Fixed-point property, not aspherical, nonunique sequential limits. -/
theorem op8372 : Curated100Frontier8372 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, sierpinski_not_unique⟩

/-- TBE-OP-8574. Fixed-point property, not submetrizable, fundamental group with torsion. -/
theorem op8574 : Curated100Frontier8574 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    fun _ ↦ sierpinski_not_t1 inferInstance, not_torsionFree_prod ht⟩

/-- TBE-OP-8578. Fixed-point property, not aspherical, not submetrizable. -/
theorem op8578 : Curated100Frontier8578 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_aspherical_prod ha, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8579. Fixed-point property, not aspherical, not compact. -/
theorem op8579 : Curated100Frontier8579 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.compact⟩

/-- TBE-OP-8583. Fixed-point property, not compact, fundamental group with torsion. -/
theorem op8583 : Curated100Frontier8583 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.compact, h.torsion⟩

/-- TBE-OP-8701. Contains a copy of $\beta\mathbb{N}$, fixed-point property, fundamental group
with torsion. -/
theorem op8701 : Curated100Frontier8701 := by
  exact ⟨B, inferInstance, beta_contains, beta_fixed, not_torsionFree_prod ht⟩

/-- TBE-OP-8704. Contains a copy of $\beta\mathbb{N}$, fixed-point property, not aspherical. -/
theorem op8704 : Curated100Frontier8704 := by
  exact ⟨B, inferInstance, beta_contains, beta_fixed, not_aspherical_prod ha⟩

/-- TBE-OP-8752. Fixed-point property, not aspherical, not countably paracompact. -/
theorem op8752 : Curated100Frontier8752 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-8756. Fixed-point property, not countably paracompact, fundamental group with
torsion. -/
theorem op8756 : Curated100Frontier8756 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.torsion⟩

/-- TBE-OP-8857. Fixed-point property, not paracompact, fundamental group with torsion. -/
theorem op8857 : Curated100Frontier8857 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.torsion⟩

/-- TBE-OP-8861. Fixed-point property, not aspherical, not paracompact. -/
theorem op8861 : Curated100Frontier8861 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-8979. Fixed-point property, not aspherical, not countably metacompact. -/
theorem op8979 : Curated100Frontier8979 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.countMeta⟩

/-- TBE-OP-8988. Fixed-point property, not countably metacompact, fundamental group with
torsion. -/
theorem op8988 : Curated100Frontier8988 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.countMeta, h.torsion⟩

/-- TBE-OP-8999. Fixed-point property, not realcompact, fundamental group with torsion. -/
theorem op8999 : Curated100Frontier8999 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.regular inferInstance, h.torsion⟩

/-- TBE-OP-9000. Fixed-point property, not second countable, fundamental group with torsion. -/
theorem op9000 : Curated100Frontier9000 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.not_first inferInstance, h.torsion⟩

/-- TBE-OP-9004. Fixed-point property, not aspherical, not realcompact. -/
theorem op9004 : Curated100Frontier9004 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.regular inferInstance⟩

/-- TBE-OP-9005. Fixed-point property, not aspherical, not second countable. -/
theorem op9005 : Curated100Frontier9005 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.not_first inferInstance⟩

/-- TBE-OP-9033. Fixed-point property, not metacompact, fundamental group with torsion. -/
theorem op9033 : Curated100Frontier9033 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.torsion⟩

/-- TBE-OP-9037. Fixed-point property, not aspherical, not metacompact. -/
theorem op9037 : Curated100Frontier9037 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-9038. Fixed-point property, not aspherical, uncountable tightness. -/
theorem op9038 : Curated100Frontier9038 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.tight⟩

/-- TBE-OP-9041. Fixed-point property, uncountable tightness, fundamental group with torsion.
-/
theorem op9041 : Curated100Frontier9041 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.tight, h.torsion⟩

/-- TBE-OP-9102. Fixed-point property, not sequential, fundamental group with torsion. -/
theorem op9102 : Curated100Frontier9102 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.sequential, h.torsion⟩

/-- TBE-OP-9105. Fixed-point property, not aspherical, not sequential. -/
theorem op9105 : Curated100Frontier9105 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.sequential⟩

/-- TBE-OP-9151. Fixed-point property, not Fréchet–Urysohn, fundamental group with torsion. -/
theorem op9151 : Curated100Frontier9151 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_frechet, h.torsion⟩

/-- TBE-OP-9158. Fixed-point property, not aspherical, not Fréchet–Urysohn. -/
theorem op9158 : Curated100Frontier9158 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_frechet⟩

/-- TBE-OP-9331. Fixed-point property, no σ-locally finite base, fundamental group with
torsion. -/
theorem op9331 : Curated100Frontier9331 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.not_first inferInstance, h.torsion⟩

/-- TBE-OP-9342. Fixed-point property, not aspherical, no σ-locally finite base. -/
theorem op9342 : Curated100Frontier9342 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.not_first inferInstance⟩

/-- TBE-OP-9399. Fixed-point property, not fully T₄, fundamental group with torsion. -/
theorem op9399 : Curated100Frontier9399 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.normal inferInstance, h.torsion⟩

/-- TBE-OP-9432. Fixed-point property, not aspherical, not fully T₄. -/
theorem op9432 : Curated100Frontier9432 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.normal inferInstance⟩

/-- TBE-OP-9433. Fixed-point property, not aspherical, not first countable. -/
theorem op9433 : Curated100Frontier9433 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_first⟩

/-- TBE-OP-9452. Fixed-point property, not first countable, fundamental group with torsion. -/
theorem op9452 : Curated100Frontier9452 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_first, h.torsion⟩

/-- TBE-OP-9490. Fixed-point property, not semiregular, fundamental group with torsion. -/
theorem op9490 : Curated100Frontier9490 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.semi, h.torsion⟩

/-- TBE-OP-9495. Fixed-point property, not aspherical, not semiregular. -/
theorem op9495 : Curated100Frontier9495 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.semi⟩

/-- TBE-OP-9560. Fixed-point property, not radial, fundamental group with torsion. -/
theorem op9560 : Curated100Frontier9560 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.radial, h.torsion⟩

/-- TBE-OP-9574. Fixed-point property, not aspherical, not radial. -/
theorem op9574 : Curated100Frontier9574 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.radial⟩

/-- TBE-OP-9646. Fixed-point property, not hereditarily paracompact, fundamental group with
torsion. -/
theorem op9646 : Curated100Frontier9646 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_hereditarilyParacompact, h.torsion⟩

/-- TBE-OP-9657. Fixed-point property, not aspherical, not hereditarily paracompact. -/
theorem op9657 : Curated100Frontier9657 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_hereditarilyParacompact⟩

/-- TBE-OP-9702. Fixed-point property, not aspherical, not countably compact. -/
theorem op9702 : Curated100Frontier9702 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_countablyCompact⟩

/-- TBE-OP-9720. Fixed-point property, not countably compact, fundamental group with torsion.
-/
theorem op9720 : Curated100Frontier9720 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_countablyCompact, h.torsion⟩

/-- TBE-OP-9795. Fixed-point property, not Lindelöf, fundamental group with torsion. -/
theorem op9795 : Curated100Frontier9795 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.lindelof, h.torsion⟩

/-- TBE-OP-9796. Fixed-point property, not normal, fundamental group with torsion. -/
theorem op9796 : Curated100Frontier9796 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.normal, h.torsion⟩

/-- TBE-OP-9806. Fixed-point property, not aspherical, not Lindelöf. -/
theorem op9806 : Curated100Frontier9806 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.lindelof⟩

/-- TBE-OP-9807. Fixed-point property, not aspherical, not normal. -/
theorem op9807 : Curated100Frontier9807 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.normal⟩

/-- TBE-OP-9913. Fixed-point property, not aspherical, not completely normal. -/
theorem op9913 : Curated100Frontier9913 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.normal inferInstance⟩

/-- TBE-OP-9917. Fixed-point property, not completely normal, fundamental group with torsion.
-/
theorem op9917 : Curated100Frontier9917 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.normal inferInstance, h.torsion⟩

/-- TBE-OP-9978. Fixed-point property, fundamental group with torsion, not weakly locally
compact. -/
theorem op9978 : Curated100Frontier9978 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.torsion, h.weak⟩

/-- TBE-OP-9987. Fixed-point property, not aspherical, not weakly locally compact. -/
theorem op9987 : Curated100Frontier9987 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.weak⟩

/-- TBE-OP-10022. Fixed-point property, not hereditarily separable, fundamental group with
torsion. -/
theorem op10022 : Curated100Frontier10022 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_hereditarilySeparable, h.torsion⟩

/-- TBE-OP-10024. Fixed-point property, not σ-compact, fundamental group with torsion. -/
theorem op10024 : Curated100Frontier10024 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.lindelof inferInstance, h.torsion⟩

/-- TBE-OP-10036. Fixed-point property, not aspherical, not hereditarily separable. -/
theorem op10036 : Curated100Frontier10036 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_hereditarilySeparable⟩

/-- TBE-OP-10037. Fixed-point property, not aspherical, not σ-compact. -/
theorem op10037 : Curated100Frontier10037 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.lindelof inferInstance⟩

/-- TBE-OP-10089. Fixed-point property, not σ-locally compact, fundamental group with torsion.
-/
theorem op10089 : Curated100Frontier10089 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hc ↦ h.weak hc.2, h.torsion⟩

/-- TBE-OP-10117. Fixed-point property, not aspherical, not σ-locally compact. -/
theorem op10117 : Curated100Frontier10117 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hc ↦ h.weak hc.2⟩

/-- TBE-OP-10220. Fixed-point property, not limit point compact, fundamental group with
torsion. -/
theorem op10220 : Curated100Frontier10220 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_limitPointCompact, h.torsion⟩

/-- TBE-OP-10225. Fixed-point property, not sequentially compact, fundamental group with
torsion. -/
theorem op10225 : Curated100Frontier10225 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.not_countablyCompact inferInstance, h.torsion⟩

/-- TBE-OP-10231. Fixed-point property, not aspherical, not limit point compact. -/
theorem op10231 : Curated100Frontier10231 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_limitPointCompact⟩

/-- TBE-OP-10233. Fixed-point property, not aspherical, not sequentially compact. -/
theorem op10233 : Curated100Frontier10233 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.not_countablyCompact inferInstance⟩

/-- TBE-OP-10234. Fixed-point property, not aspherical, uncountably many disjoint nonempty
opens. -/
theorem op10234 : Curated100Frontier10234 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.ccc⟩

/-- TBE-OP-10247. Fixed-point property, uncountably many disjoint nonempty opens, fundamental
group with torsion. -/
theorem op10247 : Curated100Frontier10247 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.ccc, h.torsion⟩

/-- TBE-OP-10317. Fixed-point property, not hereditarily Lindelöf, fundamental group with
torsion. -/
theorem op10317 : Curated100Frontier10317 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.lindelof inferInstance, h.torsion⟩

/-- TBE-OP-10318. Fixed-point property, not locally arc connected, fundamental group with
torsion. -/
theorem op10318 : Curated100Frontier10318 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.localConn inferInstance, h.torsion⟩

/-- TBE-OP-10319. Fixed-point property, not locally relatively compact, fundamental group with
torsion. -/
theorem op10319 : Curated100Frontier10319 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.weak inferInstance, h.torsion⟩

/-- TBE-OP-10349. Fixed-point property, not aspherical, not hereditarily Lindelöf. -/
theorem op10349 : Curated100Frontier10349 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.lindelof inferInstance⟩

/-- TBE-OP-10350. Fixed-point property, not aspherical, not locally arc connected. -/
theorem op10350 : Curated100Frontier10350 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.localConn inferInstance⟩

/-- TBE-OP-10351. Fixed-point property, not aspherical, not locally relatively compact. -/
theorem op10351 : Curated100Frontier10351 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.weak inferInstance⟩

/-- TBE-OP-10352. Fixed-point property, not aspherical, not Baire. -/
theorem op10352 : Curated100Frontier10352 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_baire⟩

/-- TBE-OP-10356. Fixed-point property, not Baire, fundamental group with torsion. -/
theorem op10356 : Curated100Frontier10356 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_baire, h.torsion⟩

/-- TBE-OP-10439. Fixed-point property, not path connected, fundamental group with torsion. -/
theorem op10439 : Curated100Frontier10439 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.path, h.torsion⟩

/-- TBE-OP-10440. Fixed-point property, meagre, fundamental group with torsion. -/
theorem op10440 : Curated100Frontier10440 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hn ↦ hn h.meagre, h.torsion⟩

/-- TBE-OP-10449. Fixed-point property, not aspherical, not path connected. -/
theorem op10449 : Curated100Frontier10449 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.path⟩

/-- TBE-OP-10450. Fixed-point property, not aspherical, meagre. -/
theorem op10450 : Curated100Frontier10450 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-10482. Fixed-point property, not locally compact, fundamental group with torsion. -/
theorem op10482 : Curated100Frontier10482 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.weak inferInstance, h.torsion⟩

/-- TBE-OP-10483. Fixed-point property, not locally path connected, fundamental group with
torsion. -/
theorem op10483 : Curated100Frontier10483 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.localConn inferInstance, h.torsion⟩

/-- TBE-OP-10491. Fixed-point property, not aspherical, not locally compact. -/
theorem op10491 : Curated100Frontier10491 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.weak inferInstance⟩

/-- TBE-OP-10492. Fixed-point property, not aspherical, not locally path connected. -/
theorem op10492 : Curated100Frontier10492 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.localConn inferInstance⟩

/-- TBE-OP-10590. Fixed-point property, not locally connected, fundamental group with torsion.
-/
theorem op10590 : Curated100Frontier10590 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.localConn, h.torsion⟩

/-- TBE-OP-10611. Fixed-point property, not aspherical, not locally connected. -/
theorem op10611 : Curated100Frontier10611 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.localConn⟩

/-- TBE-OP-10612. Fixed-point property, not aspherical, cardinality above $2^{\mathfrak{c}}$.
-/
theorem op10612 : Curated100Frontier10612 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, large⟩

/-- TBE-OP-10613. Fixed-point property, not aspherical, not core-compact. -/
theorem op10613 : Curated100Frontier10613 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_coreCompact⟩

/-- TBE-OP-10621. Fixed-point property, cardinality above $2^{\mathfrak{c}}$, fundamental group
with torsion. -/
theorem op10621 : Curated100Frontier10621 := by
  exact ⟨S, inferInstance, sierpinski_fixed, large, not_torsionFree_prod ht⟩

/-- TBE-OP-10631. Fixed-point property, not core-compact, fundamental group with torsion. -/
theorem op10631 : Curated100Frontier10631 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_coreCompact, h.torsion⟩

/-- TBE-OP-10674. Fixed-point property, not separable, fundamental group with torsion. -/
theorem op10674 : Curated100Frontier10674 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_separable, h.torsion⟩

/-- TBE-OP-10681. Fixed-point property, not aspherical, not separable. -/
theorem op10681 : Curated100Frontier10681 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_separable⟩

/-- TBE-OP-10768. Fixed-point property, not aspherical, cardinality different from
$\mathfrak{c}$. -/
theorem op10768 : Curated100Frontier10768 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, not_continuum⟩

/-- TBE-OP-10773. Fixed-point property, cardinality different from $\mathfrak{c}$, fundamental
group with torsion. -/
theorem op10773 : Curated100Frontier10773 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_continuum, not_torsionFree_prod ht⟩

/-- TBE-OP-10851. Fixed-point property, fundamental group with torsion, weight above
$\mathfrak{c}$. -/
theorem op10851 : Curated100Frontier10851 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.torsion, h.weight⟩

/-- TBE-OP-10871. Fixed-point property, not arc connected, fundamental group with torsion. -/
theorem op10871 : Curated100Frontier10871 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.path inferInstance, h.torsion⟩

/-- TBE-OP-10872. Fixed-point property, not arc connected, not aspherical. -/
theorem op10872 : Curated100Frontier10872 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.path inferInstance, h.asph⟩

/-- TBE-OP-10873. Fixed-point property, not aspherical, weight above $\mathfrak{c}$. -/
theorem op10873 : Curated100Frontier10873 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.weight⟩

/-- TBE-OP-11116. Fixed-point property, not homogeneous, fundamental group with torsion. -/
theorem op11116 : Curated100Frontier11116 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.homogeneous, h.torsion⟩

/-- TBE-OP-11131. Fixed-point property, not aspherical, not homogeneous. -/
theorem op11131 : Curated100Frontier11131 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.FixedPointProducts

end
end _Consolidated_002

-- Source: CpFiniteImage/DoubleJump.lean
section _Consolidated_003

/-!
# A noncosmic σ-compact image from the double arrow

Threshold the jumps of a real-valued function across the adjacent pairs. To see that only
finitely many jumps remain, cover the compact set of ordered pairs with a large increase by
open rectangles that straddle an adjacent cut. An adjacent pair belongs to precisely one
such rectangle. A finite sum of continuous step functions realizes any finite profile.

This file was written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.FiniteCoordinates

private abbrev I := unitInterval
private abbrev K := DoubleArrow
private def label (d : I) : I := ⟨((d:ℝ) + 1) / 3, by
  constructor <;> linarith [d.property.1, d.property.2]⟩

private theorem label_pos (d : I) : 0 < label d := show (0:ℝ) < _ by
  change 0 < ((d:ℝ) + 1) / 3
  linarith [d.property.1]

private theorem label_lt (d : I) : label d < 1 := show _ < (1:ℝ) by
  change ((d:ℝ) + 1) / 3 < 1
  linarith [d.property.2]

private theorem label_inj : Injective label := by
  intro a b h
  apply Subtype.ext
  have he := congrArg Subtype.val h
  change ((a:ℝ) + 1) / 3 = ((b:ℝ) + 1) / 3 at he
  linarith

private abbrev lo (d : I) := DoubleArrow.lower (label d) (label_pos d)
private abbrev hi (d : I) := DoubleArrow.upper (label d) (label_lt d)
private theorem gap (d : I) : lo d ⋖ hi d := DoubleArrow.lower_covBy_upper

private theorem finite_jumps (f : CpSpace K) :
    {d : I | 1 ≤ f.val (hi d) - f.val (lo d)}.Finite := by
  classical
  let A : Set (K × K) := {q | q.1 ≤ q.2} ∩ {q | f.val q.1 + 1 ≤ f.val q.2}
  have hc : IsCompact A := ((isClosed_le continuous_fst continuous_snd).inter
    (isClosed_le ((f.property.comp continuous_fst).add continuous_const)
      (f.property.comp continuous_snd))).isCompact
  let Cut := {c : K × K // c.1 ⋖ c.2}
  let rect (c : Cut) : Set (K × K) := Iio c.val.2 ×ˢ Ioi c.val.1
  have cov : A ⊆ ⋃ c : Cut, rect c := by
    rintro ⟨a, b⟩ ⟨hab, hf⟩
    have hlt : a < b := hab.lt_of_ne (by
      rintro rfl
      change f.val a + 1 ≤ f.val a at hf
      linarith)
    obtain ⟨c, d, hac, hcd, hdb⟩ := DoubleArrow.exists_covBy_between hlt
    exact mem_iUnion.mpr ⟨⟨(c, d), hcd⟩, hac.trans_lt hcd.lt, hcd.lt.trans_le hdb⟩
  obtain ⟨T, hT⟩ := hc.elim_finite_subcover rect (fun _ ↦ isOpen_Iio.prod isOpen_Ioi) cov
  have hlo : Injective lo := fun i j h ↦ label_inj (congrArg DoubleArrow.proj h)
  refine ((T.finite_toSet.image (fun c : Cut ↦ c.val.1)).preimage hlo.injOn).subset ?_
  intro i h
  have ha : (lo i, hi i) ∈ A := ⟨(gap _).le, by
    change f.val (lo i) + 1 ≤ f.val (hi i)
    change 1 ≤ f.val (hi i) - f.val (lo i) at h
    linarith⟩
  obtain ⟨c, hc, hm⟩ := mem_iUnion₂.mp (hT ha)
  exact ⟨c, hc, le_antisymm ((gap i).le_of_lt hm.2) (c.property.le_of_lt hm.1)⟩

private def step (d : I) (x : K) : ℝ := if lo d < x then 1 else 0

private theorem continuous_step (d : I) : Continuous (step d) := by
  have hcl : IsClosed (Ioi (lo d)) := (gap d).Ioi_eq ▸ isClosed_Ici
  apply continuous_if _ continuous_const.continuousOn continuous_const.continuousOn
  intro z hz
  change z ∈ frontier (Ioi (lo d)) at hz
  rw [(show IsClopen (Ioi (lo d)) from ⟨hcl, isOpen_Ioi⟩).frontier_eq] at hz
  exact hz.elim

private theorem step_diff (i j : I) :
    step i (hi j) - step i (lo j) = if i=j then 1 else 0 := by
  change (if lo i < hi j then (1:ℝ) else 0) - (if lo i < lo j then 1 else 0) = _
  by_cases h : i=j
  · subst j
    simp [(gap i).lt]
  · have hl := label_inj.ne h
    rcases lt_or_gt_of_ne hl with hh|hh <;> simp [lo, hi, hh, hh.le, hh.not_gt, hh.not_ge, h]

/-- The finite-support cube is also a continuous image of functions on the double arrow. -/
theorem double_surjection :
    ∃ φ : CpSpace DoubleArrow → Y unitInterval, Continuous φ ∧ Surjective φ := by
  classical
  let φ (f : CpSpace K) : Y I := ⟨fun d ↦ clip (f.val (hi d) - f.val (lo d)),
    (finite_jumps f).subset (fun d h ↦ le_of_not_ge (fun h' ↦ h (clip_zero h')))⟩
  have ev (x : K) : Continuous fun f : CpSpace K ↦ f.val x :=
    (continuous_apply x).comp continuous_subtypeVal
  refine ⟨φ, (continuous_pi fun d : I ↦ continuous_clip.comp ((ev (hi d)).sub
    (ev (lo d)))).subtype_mk _, ?_⟩
  intro y
  let T := y.property.toFinset
  let f (x : K) := ∑ i ∈ T, ((y.val i : ℝ) + 1) * step i x
  have hf : Continuous f :=
    continuous_finsetSum _ fun i _ ↦ continuous_const.mul (continuous_step i)
  refine ⟨⟨f, hf⟩, Subtype.ext (funext fun d ↦ ?_)⟩
  change clip ((∑ i ∈ T, _ * step i (hi d)) - ∑ i ∈ T, _ * step i (lo d)) = _
  rw [← Finset.sum_sub_distrib]
  simp_rw [← mul_sub, step_diff, mul_ite, mul_one, mul_zero]
  by_cases hd : d ∈ T
  · simpa [hd] using clip_shift (y.val d)
  · have hy : y.val d = 0 := by
      by_contra h
      exact hd (y.property.mem_toFinset.mpr h)
    simp [hd, hy, clip_zero (by norm_num : (0:ℝ) ≤ 1)]

/-- Tkachuk's perfectly normal compact example question. -/
theorem not_perfect_countableNetwork :
    ¬ TkachukCpOpenProblems.PerfectlyNormalCompactCpSigmaCompactImageCountableNetwork := by
  obtain ⟨φ, hφ, hs⟩ := double_surjection
  intro h
  exact no_network I (h K (Y I) φ inferInstance inferInstance inferInstance inferInstance
    inferInstance (sigmaCompact I) hφ hs)

/-- The same question is repeated in Tkachuk’s survey. -/
theorem not_perfect_cosmic :
    ¬ QagtPartQ2.TkachukPerfectlyNormalCompactCpOntoSigmaCompactCosmic := by
  obtain ⟨φ, hφ, hs⟩ := double_surjection
  intro h
  exact no_network I (h K (Y I) φ inferInstance inferInstance inferInstance inferInstance
    (sigmaCompact I) hφ hs)

end TopologyByExample.OpenProblems.Solutions.FiniteCoordinates

end
end _Consolidated_003

-- Source: CpIntervalPseudocompact/CpBasics.lean
section _Consolidated_004

/-!
# Basic facts about `C_p(X, [0, 1])` and its evaluation maps into tori

For a Tychonoff space `X`, write `C = C_p(X, [0, 1])` with the topology of pointwise convergence.
This file proves the following standard facts.

* `exists_cp_eq_on_finset`: every function from a finite subset of `X` to `[0, 1]` is the
  restriction of a member of `C`.
* `angleMap A : C → 𝕋^A`, `f ↦ (2π f(a))_(a ∈ A)`, is continuous (`continuous_angleMap`), where
  `𝕋 = ℝ / 2πℤ` is the circle group.
* `nonempty_interior_closure_angleMap`: if `S` is dense in `C`, then for every open `O` meeting
  `S` the image `angleMap A '' (O ∩ S)` is somewhere dense in `𝕋^A`; and
  `dense_angleMap_image`: the image of `S` is dense.
* `exists_cp_eq_on_of_forall_angle`: if every point of `𝕋^A` is a difference of two points of
  `angleMap A '' C`, then every function `A → [0, 1]` is the restriction of a member of `C`.
* `C` is a regular space.

These facts were written up by the agents (they are not claimed as new) to replace a step of
the proof of Theorem 4.3 of A. V. Osipov, arXiv:2610.04487v1 (preprint), whose cited source
(V. V. Tkachuk, RACSAM 115 (2021), Theorem 3.3) was not read. Using the circle group, in which
translations are homeomorphisms, replaces Osipov's translation argument inside `[0, 1]^A`; the
map of `[0, 1]` onto the circle itself appears in Osipov's proof of another implication of the
same theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.CpIntervalPseudocompact

open OpenProblems.QagtPartQ3

variable {X : Type} [TopologicalSpace X]

/-! ### Finite interpolation -/

/-- In a Tychonoff space, every function from a finite set of points to `[0, 1]` is the
restriction of a continuous function `X → [0, 1]`. -/
theorem exists_cp_eq_on_finset [T35Space X] (F : Finset X) (v : X → Icc (0 : ℝ) 1) :
    ∃ f : CpUnitInterval X, ∀ x ∈ F, f.val x = v x := by
  classical
  have hsep : ∀ x : X, ∃ g : X → ℝ, Continuous g ∧
      (x ∈ F → g x = 1 ∧ ∀ y ∈ F, y ≠ x → g y = 0) := by
    intro x
    by_cases hx : x ∈ F
    · have hK : IsClosed ((F.erase x : Finset X) : Set X) := (F.erase x).finite_toSet.isClosed
      have hxK : x ∉ ((F.erase x : Finset X) : Set X) := by simp
      obtain ⟨g, hg, hgx, hgK⟩ := CompletelyRegularSpace.completely_regular x _ hK hxK
      refine ⟨fun y ↦ 1 - (g y : ℝ), continuous_const.sub (continuous_subtypeVal.comp hg),
        fun _ ↦ ⟨by simp [hgx], fun y hy hyx ↦ ?_⟩⟩
      have : g y = 1 := hgK (by simp [hyx, hy])
      simp [this]
    · exact ⟨fun _ ↦ 0, continuous_const, fun h ↦ absurd h hx⟩
  choose g hgc hg using hsep
  let s : X → ℝ := fun y ↦ ∑ x ∈ F, (v x : ℝ) * g x y
  have hs : Continuous s :=
    continuous_finsetSum _ fun x _ ↦ continuous_const.mul (hgc x)
  have hsv : ∀ y ∈ F, s y = v y := by
    intro y hy
    simp only [s]
    rw [Finset.sum_eq_single y]
    · simp [(hg y hy).1]
    · intro x hx hxy
      simp [(hg x hx).2 y hy (Ne.symm hxy)]
    · intro h
      exact absurd hy h
  refine ⟨⟨fun y ↦ projIcc 0 1 zero_le_one (s y), continuous_projIcc.comp hs⟩, ?_⟩
  intro x hx
  simp only
  rw [hsv x hx, projIcc_val]

/-! ### The evaluation maps into tori -/

/-- The evaluation map `C_p(X, [0, 1]) → 𝕋^A`, `f ↦ (2π f(a))_(a ∈ A)`. -/
def angleMap (A : Set X) (f : CpUnitInterval X) : A → Real.Angle := fun a ↦ angleOf (f.val a)

/-- The map `r ↦ 2πr` from `ℝ` to the circle `ℝ / 2πℤ`. -/
def realAngle (r : ℝ) : Real.Angle := ((2 * Real.pi * r : ℝ) : Real.Angle)

/-- `angleOf` is `realAngle` on the underlying real number. -/
theorem angleOf_eq_realAngle (x : Icc (0 : ℝ) 1) : angleOf x = realAngle x.val := rfl

/-- The map `r ↦ 2πr` into the circle is continuous. -/
theorem continuous_realAngle : Continuous realAngle :=
  Real.Angle.continuous_coe.comp (continuous_const.mul continuous_id)

/-- The map `r ↦ 2πr` into the circle is open. -/
theorem isOpenMap_realAngle : IsOpenMap realAngle := by
  have h1 : IsOpenMap ((↑) : ℝ → Real.Angle) :=
    QuotientAddGroup.isOpenMap_coe (N := AddSubgroup.zmultiples (2 * Real.pi))
  exact h1.comp (Homeomorph.mulLeft₀ (2 * Real.pi) Real.two_pi_pos.ne').isOpenMap

/-- The map `angleOf : [0, 1] → 𝕋` is continuous. -/
theorem continuous_angleOf : Continuous angleOf :=
  continuous_realAngle.comp continuous_subtypeVal

/-- The evaluation map `angleMap A` is continuous. -/
theorem continuous_angleMap (A : Set X) : Continuous (angleMap A) :=
  continuous_pi fun a ↦ continuous_angleOf.comp
    ((continuous_apply (a : X)).comp continuous_subtypeVal)

/-- Every angle is `2πx` for some `x ∈ [0, 1]`. -/
theorem exists_angleOf_eq (θ : Real.Angle) : ∃ x : Icc (0 : ℝ) 1, angleOf x = θ := by
  have hpi := Real.pi_pos
  have h1 := Real.Angle.neg_pi_lt_toReal θ
  have h2 := Real.Angle.toReal_le_pi θ
  by_cases hneg : θ.toReal < 0
  · refine ⟨⟨θ.toReal / (2 * Real.pi) + 1, ?_, ?_⟩, ?_⟩
    · rw [← sub_nonneg]
      have : -(1 / 2 : ℝ) < θ.toReal / (2 * Real.pi) := by
        rw [lt_div_iff₀ (by positivity)]; linarith
      linarith
    · have : θ.toReal / (2 * Real.pi) < 0 := div_neg_of_neg_of_pos hneg (by positivity)
      linarith
    · simp only [angleOf]
      rw [mul_add, mul_div_cancel₀ _ (by positivity), mul_one, Real.Angle.coe_add,
        Real.Angle.coe_two_pi, add_zero, Real.Angle.coe_toReal]
  · push Not at hneg
    refine ⟨⟨θ.toReal / (2 * Real.pi), div_nonneg hneg (by positivity), ?_⟩, ?_⟩
    · rw [div_le_one (by positivity)]; linarith
    · simp only [angleOf]
      rw [mul_div_cancel₀ _ (by positivity), Real.Angle.coe_toReal]

/-! ### Somewhere density of the images of dense sets -/

/-- Inside a neighbourhood of a point of `[0, 1]` there is a nonempty open set of reals contained
in `[0, 1]`. -/
theorem exists_open_subset_of_mem_nhds {p : Icc (0 : ℝ) 1} {t : Set (Icc (0 : ℝ) 1)}
    (ht : t ∈ 𝓝 p) : ∃ J : Set ℝ, IsOpen J ∧ J.Nonempty ∧ J ⊆ Icc 0 1 ∧
      ∀ q : Icc (0 : ℝ) 1, q.val ∈ J → q ∈ t := by
  rw [mem_nhds_subtype] at ht
  obtain ⟨u, hu, hut⟩ := ht
  refine ⟨interior u ∩ Ioo 0 1, isOpen_interior.inter isOpen_Ioo, ?_,
    inter_subset_right.trans Ioo_subset_Icc_self,
    fun q hq ↦ hut (show q.val ∈ u from interior_subset hq.1)⟩
  have hp : p.val ∈ closure (Ioo (0 : ℝ) 1) := by
    rw [closure_Ioo zero_ne_one]; exact p.property
  exact mem_closure_iff_nhds.mp hp _ (interior_mem_nhds.mpr hu)

/-- The key density lemma: for finitely many points `i ∈ I` and nonempty open sets `J i ⊆ [0, 1]`,
the angle images of the members `h` of a dense set with `h i ∈ J i` for `i ∈ I` are dense in the
open set of points of `𝕋^A` whose coordinates at `i ∈ I ∩ A` lie in `2π J i`. -/
theorem pi_subset_closure_angleMap [T35Space X] {S : Set (CpUnitInterval X)} (hS : Dense S)
    (A : Set X) {I : Set X} (hI : I.Finite) (J : X → Set ℝ) (hJo : ∀ i ∈ I, IsOpen (J i))
    (hJn : ∀ i ∈ I, (J i).Nonempty) (hJI : ∀ i ∈ I, J i ⊆ Icc 0 1) :
    (Subtype.val ⁻¹' I : Set A).pi (fun a ↦ realAngle '' J a) ⊆
      closure (angleMap A '' {h ∈ S | ∀ i ∈ I, (h.val i).val ∈ J i}) := by
  classical
  intro y hy
  rw [mem_closure_iff_nhds]
  intro N hN
  rw [nhds_pi, Filter.mem_pi] at hN
  obtain ⟨G, hG, s, hs, hGN⟩ := hN
  -- choose the target values
  have hv : ∀ x : X, ∃ w : Icc (0 : ℝ) 1, (x ∈ I → w.val ∈ J x) ∧
      ∀ hA : x ∈ A, (x ∈ I ∨ (⟨x, hA⟩ : A) ∈ G) → angleOf w = y ⟨x, hA⟩ := by
    intro x
    by_cases hxI : x ∈ I
    · by_cases hxA : x ∈ A
      · obtain ⟨r, hrJ, hr⟩ := hy ⟨x, hxA⟩ hxI
        exact ⟨⟨r, hJI x hxI hrJ⟩, fun _ ↦ hrJ, fun _ _ ↦ hr⟩
      · obtain ⟨r, hrJ⟩ := hJn x hxI
        exact ⟨⟨r, hJI x hxI hrJ⟩, fun _ ↦ hrJ, fun hA ↦ absurd hA hxA⟩
    · by_cases hxA : x ∈ A
      · obtain ⟨w, hw⟩ := exists_angleOf_eq (y ⟨x, hxA⟩)
        exact ⟨w, fun h ↦ absurd h hxI, fun _ _ ↦ hw⟩
      · exact ⟨0, fun h ↦ absurd h hxI, fun hA ↦ absurd hA hxA⟩
  choose v hvI hvA using hv
  have hfin : (I ∪ Subtype.val '' G).Finite := hI.union (hG.image _)
  obtain ⟨f, hf⟩ := exists_cp_eq_on_finset hfin.toFinset v
  -- the neighbourhood of `f` cut out by the constraints
  let U : Set (CpUnitInterval X) :=
    (⋂ i ∈ I, {h | (h.val i).val ∈ J i}) ∩ (⋂ a ∈ G, {h | angleMap A h a ∈ s a})
  have hU : U ∈ 𝓝 f := by
    refine inter_mem ((biInter_mem hI).mpr fun i hi ↦ ?_) ((biInter_mem hG).mpr fun a ha ↦ ?_)
    · have hc : Continuous fun h : CpUnitInterval X ↦ (h.val i).val :=
        continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)
      refine hc.continuousAt.preimage_mem_nhds ((hJo i hi).mem_nhds ?_)
      rw [hf i (by simp [hi])]
      exact hvI i hi
    · refine ((continuous_apply a).comp (continuous_angleMap A)).continuousAt.preimage_mem_nhds
        ?_
      have : angleMap A f a = y a := by
        simp only [angleMap]
        rw [hf a (by simp [ha])]
        exact hvA a a.property (Or.inr ha)
      simp only [Function.comp_apply]
      rw [this]
      exact hs a
  obtain ⟨h, hhU, hhS⟩ := mem_closure_iff_nhds.mp (hS f) U hU
  refine ⟨angleMap A h, hGN fun a ha ↦ ?_, h, ⟨hhS, fun i hi ↦ ?_⟩, rfl⟩
  · exact (mem_iInter₂.mp hhU.2) a ha
  · exact (mem_iInter₂.mp hhU.1) i hi

/-- If `S` is dense in `C_p(X, [0, 1])` and an open set `O` meets `S`, then the image of `O ∩ S`
in `𝕋^A` is somewhere dense. -/
theorem nonempty_interior_closure_angleMap [T35Space X] {S : Set (CpUnitInterval X)}
    (hS : Dense S) (A : Set X) {O : Set (CpUnitInterval X)} (hO : IsOpen O)
    (hOS : (O ∩ S).Nonempty) : (interior (closure (angleMap A '' (O ∩ S)))).Nonempty := by
  classical
  obtain ⟨f₀, hf₀O, -⟩ := hOS
  have hO' : O ∈ 𝓝 f₀ := hO.mem_nhds hf₀O
  obtain ⟨P, hP, hPO⟩ := (mem_nhds_induced Subtype.val f₀ O).mp hO'
  rw [nhds_pi, Filter.mem_pi] at hP
  obtain ⟨I, hI, t, ht, hIP⟩ := hP
  have hJ : ∀ i : X, ∃ J : Set ℝ, IsOpen J ∧ J.Nonempty ∧ J ⊆ Icc 0 1 ∧
      ∀ q : Icc (0 : ℝ) 1, q.val ∈ J → q ∈ t i := fun i ↦ exists_open_subset_of_mem_nhds (ht i)
  choose J hJo hJn hJI hJt using hJ
  have hsub := pi_subset_closure_angleMap hS A hI J (fun i _ ↦ hJo i) (fun i _ ↦ hJn i)
    (fun i _ ↦ hJI i)
  have hmono : {h ∈ S | ∀ i ∈ I, (h.val i).val ∈ J i} ⊆ O ∩ S :=
    fun h hh ↦ ⟨hPO (hIP fun i hi ↦ hJt i _ (hh.2 i hi)), hh.1⟩
  have hopen : IsOpen ((Subtype.val ⁻¹' I : Set A).pi (fun a ↦ realAngle '' J a)) :=
    isOpen_set_pi (hI.preimage Subtype.val_injective.injOn)
      fun a _ ↦ isOpenMap_realAngle _ (hJo a)
  have hne : ((Subtype.val ⁻¹' I : Set A).pi (fun a ↦ realAngle '' J a)).Nonempty :=
    ⟨fun a ↦ realAngle (hJn a).some, fun a _ ↦ ⟨_, (hJn a).some_mem, rfl⟩⟩
  obtain ⟨y, hy⟩ := hne
  exact ⟨y, interior_maximal (hsub.trans (closure_mono (image_mono hmono))) hopen hy⟩

/-- If `S` is dense in `C_p(X, [0, 1])`, then its image in `𝕋^A` is dense. -/
theorem dense_angleMap_image [T35Space X] {S : Set (CpUnitInterval X)} (hS : Dense S)
    (A : Set X) : Dense (angleMap A '' S) := by
  have h := pi_subset_closure_angleMap hS A (I := ∅) finite_empty (fun _ ↦ univ)
    (fun i hi ↦ absurd hi (notMem_empty i)) (fun i hi ↦ absurd hi (notMem_empty i))
    (fun i hi ↦ absurd hi (notMem_empty i))
  intro y
  refine closure_mono (image_mono (sep_subset _ _)) (h ?_)
  intro a ha
  exact absurd ha (notMem_empty _)

/-! ### Extraction of an extension from differences of angles -/

/-- If every point of `𝕋^A` is the difference of two points of the image of `angleMap A`, then
every function `A → [0, 1]` is the restriction of a continuous function `X → [0, 1]`. -/
theorem exists_cp_eq_on_of_forall_angle (A : Set X)
    (h : ∀ u : A → Real.Angle, ∃ g₁ g₂ : CpUnitInterval X,
      ∀ a : A, angleMap A g₁ a = u a + angleMap A g₂ a)
    (s : X → Icc (0 : ℝ) 1) : ∃ f : CpUnitInterval X, ∀ x ∈ A, f.val x = s x := by
  obtain ⟨g₁, g₂, hg⟩ := h fun a ↦ ((Real.arccos (1 - 2 * (s a : ℝ)) : ℝ) : Real.Angle)
  let c : X → ℝ := fun x ↦ (1 - Real.cos (2 * Real.pi * ((g₁.val x : ℝ) - g₂.val x))) / 2
  have hc : Continuous c := by
    have h1 : Continuous fun x ↦ (g₁.val x : ℝ) := continuous_subtypeVal.comp g₁.property
    have h2 : Continuous fun x ↦ (g₂.val x : ℝ) := continuous_subtypeVal.comp g₂.property
    exact (continuous_const.sub (Real.continuous_cos.comp
      (continuous_const.mul (h1.sub h2)))).div_const _
  have hmem : ∀ x, c x ∈ Icc (0 : ℝ) 1 := by
    intro x
    have := Real.neg_one_le_cos (2 * Real.pi * ((g₁.val x : ℝ) - g₂.val x))
    have := Real.cos_le_one (2 * Real.pi * ((g₁.val x : ℝ) - g₂.val x))
    constructor <;> simp only [c] <;> linarith
  refine ⟨⟨fun x ↦ ⟨c x, hmem x⟩, hc.subtype_mk _⟩, fun x hx ↦ ?_⟩
  have hgx := hg ⟨x, hx⟩
  simp only [angleMap, angleOf] at hgx
  have hcos : Real.cos (2 * Real.pi * ((g₁.val x : ℝ) - g₂.val x)) = 1 - 2 * (s x : ℝ) := by
    have := congrArg Real.Angle.cos (eq_sub_of_add_eq hgx.symm)
    rw [← Real.Angle.coe_sub, Real.Angle.cos_coe, Real.Angle.cos_coe, ← mul_sub] at this
    rw [← this, Real.cos_arccos]
    · linarith [(s x).property.2]
    · linarith [(s x).property.1]
  apply Subtype.ext
  simp only [c, hcos]
  ring

/-! ### Regularity -/

/-- `C_p(X, [0, 1])` is a regular space. -/
instance : RegularSpace (CpUnitInterval X) := inferInstance

end TopologyByExample.CpIntervalPseudocompact

end
end
end _Consolidated_004

-- Source: CpIntervalPseudocompact/Pseudocompact.lean
section _Consolidated_005

/-!
# `ω`-fullness makes `C_p(X, [0, 1])` pseudocompact

If every function from a countable subset of `X` to `[0, 1]` extends to a continuous function
`X → [0, 1]` (`OmegaFull X`), then `C_p(X, [0, 1])` is pseudocompact.

The argument: if `Φ : C_p(X, [0, 1]) → ℝ` is continuous and unbounded above, pick `fₙ` with
`Φ fₙ > n` and a basic neighbourhood `Uₙ` of `fₙ` on which `Φ > n`, supported on a finite set
`Fₙ ⊆ X`. The restrictions of the `fₙ` to the countable set `A = ⋃ Fₙ` have a cluster point in the
compact space `[0, 1]^A`, which extends to some `g ∈ C(X, [0, 1])`. Near `g`, `Φ` is below
`Φ g + 1`, but by `ω`-fullness on finite sets every neighbourhood of `g` meets `Uₙ` for
arbitrarily large `n`.

This is a standard argument of `C_p`-theory (in A. V. Osipov, arXiv:2610.04487v1, preprint, the
implication from `b`-discreteness to pseudocompactness is cited from V. V. Tkachuk, Topology
Appl. 22 (1986), Lemma 3.4, which was not read). The proof here is the agents' own and is not
claimed as new.

## Main results

* `exists_basic_of_mem_nhds`: basic neighbourhoods in `C_p(X, [0, 1])`.
* `pseudocompactSpace_of_omegaFull`: the main result.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.CpIntervalPseudocompact

open OpenProblems.QagtPartQ3 (CpUnitInterval)

variable {X : Type} [TopologicalSpace X]

/-- Every neighbourhood of `f` in `C_p(X, [0, 1])` contains a basic neighbourhood: one given by
neighbourhoods of the values of `f` at finitely many points. -/
theorem exists_basic_of_mem_nhds {f : CpUnitInterval X} {U : Set (CpUnitInterval X)}
    (hU : U ∈ 𝓝 f) : ∃ F : Set X, F.Finite ∧ ∃ t : X → Set (Icc (0 : ℝ) 1),
      (∀ i, t i ∈ 𝓝 (f.val i)) ∧ ∀ h : CpUnitInterval X, (∀ i ∈ F, h.val i ∈ t i) → h ∈ U := by
  rw [nhds_induced, Filter.mem_comap] at hU
  obtain ⟨s, hs, hsU⟩ := hU
  rw [nhds_pi, Filter.mem_pi] at hs
  obtain ⟨F, hF, t, ht, hFt⟩ := hs
  exact ⟨F, hF, t, ht, fun h hh ↦ hsU (hFt fun i hi ↦ hh i hi)⟩

/-- Under `ω`-fullness, every continuous real function on `C_p(X, [0, 1])` is bounded above. -/
theorem bddAbove_range_of_omegaFull (hX : OmegaFull X) {Φ : CpUnitInterval X → ℝ}
    (hΦ : Continuous Φ) : BddAbove (range Φ) := by
  by_contra hb
  rw [not_bddAbove_iff] at hb
  have hb' : ∀ n : ℕ, ∃ x, (n : ℝ) < Φ x := fun n ↦ by
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hb n
    exact ⟨x, hx⟩
  choose f hf using hb'
  -- basic neighbourhoods of `f n` on which `Φ > n`
  have hU : ∀ n : ℕ, Φ ⁻¹' Ioi (n : ℝ) ∈ 𝓝 (f n) := fun n ↦
    hΦ.continuousAt.preimage_mem_nhds (Ioi_mem_nhds (hf n))
  choose F hF t ht htU using fun n ↦ exists_basic_of_mem_nhds (hU n)
  set A : Set X := ⋃ n, F n with hA_def
  have hA : A.Countable := countable_iUnion fun n ↦ (hF n).countable
  -- a cluster point of the restrictions to `A`
  obtain ⟨σ, -, hσ⟩ := (isCompact_univ (X := A → Icc (0 : ℝ) 1)).exists_mapClusterPt
    (f := atTop) (u := fun n (a : A) ↦ (f n).val a) (by simp)
  classical
  obtain ⟨g, hg⟩ := hX A hA (fun x ↦ if hx : x ∈ A then σ ⟨x, hx⟩ else 0)
  have hgσ : ∀ a : A, g.val a = σ a := fun a ↦ by simp [hg a a.property]
  -- a basic neighbourhood of `g` on which `Φ < Φ g + 1`
  have hV : Φ ⁻¹' Iio (Φ g + 1) ∈ 𝓝 g :=
    hΦ.continuousAt.preimage_mem_nhds (Iio_mem_nhds (lt_add_one _))
  obtain ⟨G, hG, s, hs, hsV⟩ := exists_basic_of_mem_nhds hV
  -- the restrictions come back to the corresponding neighbourhood of `σ` infinitely often
  have hN : {τ : A → Icc (0 : ℝ) 1 | ∀ a : A, (a : X) ∈ G → τ a ∈ s a} ∈ 𝓝 σ := by
    have hfin : {a : A | (a : X) ∈ G}.Finite :=
      hG.preimage (Subtype.val_injective.injOn)
    have : {a : A | (a : X) ∈ G}.pi (fun a ↦ s a) ∈ 𝓝 σ :=
      (set_pi_mem_nhds_iff hfin σ).2 fun a _ ↦ by rw [← hgσ a]; exact hs a
    filter_upwards [this] with τ hτ a ha using hτ a ha
  obtain ⟨n, hnN, hn⟩ := ((hσ.frequently hN).and_eventually
    (eventually_ge_atTop ⌈Φ g + 1⌉₊)).exists
  -- glue `f n` on `F n` with `g` on `G`
  obtain ⟨h, hh⟩ := hX (F n ∪ G) ((hF n).union hG).countable
    (fun x ↦ if x ∈ F n then (f n).val x else g.val x)
  have h1 : n < Φ h := by
    have : h ∈ Φ ⁻¹' Ioi (n : ℝ) := htU n h fun i hi ↦ by
      rw [hh i (Or.inl hi), ite_eq_left_iff.mpr (fun h ↦ absurd hi h)]
      exact mem_of_mem_nhds (ht n i)
    exact this
  have h2 : Φ h < Φ g + 1 := by
    have : h ∈ Φ ⁻¹' Iio (Φ g + 1) := hsV h fun i hi ↦ by
      rw [hh i (Or.inr hi)]
      split_ifs with hiF
      · have hiA : i ∈ A := mem_iUnion.2 ⟨n, hiF⟩
        exact hnN ⟨i, hiA⟩ hi
      · exact mem_of_mem_nhds (hs i)
    exact this
  have h3 : Φ g + 1 ≤ n := (Nat.le_ceil _).trans (by exact_mod_cast hn)
  linarith

/-- If `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`, then `C_p(X, [0, 1])` is pseudocompact. -/
theorem pseudocompactSpace_of_omegaFull (hX : OmegaFull X) :
    PseudocompactSpace (CpUnitInterval X) where
  bddAbove_and_bddBelow_range Φ := by
    refine ⟨bddAbove_range_of_omegaFull hX Φ.continuous, ?_⟩
    have := bddAbove_range_of_omegaFull hX (Φ := fun x ↦ -Φ x) Φ.continuous.neg
    obtain ⟨M, hM⟩ := this
    refine ⟨-M, ?_⟩
    rintro _ ⟨x, rfl⟩
    have := hM ⟨x, rfl⟩
    simp only at this
    linarith

end TopologyByExample.CpIntervalPseudocompact

end
end
end _Consolidated_005

-- Source: DimIndexed.lean
section _Consolidated_006

/-!
# Stability for indexed systems of closed sets

For the reduction from `m + 1` to `m`, a nonempty family can be enumerated and padded
with empty sets. Conversely, in a pairwise disjoint indexed family only the empty set
can occur at several indices. Passing to the range therefore permits an expansion
to be assigned to a single representative of each member.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.CoverTests

variable {X : Type} [TopologicalSpace X] {m : ℕ}

private theorem systems_of_indexed (hm : 2 ≤ m)
    (h : ∀ k : ℕ → ℕ, (∀ n, 2 ≤ k n ∧ k n ≤ m) → ExpandsIndexed k X) :
    ExpandsSystems (· = univ) m X := by
  classical
  intro Φ hΦ hactive
  have hne (n : ℕ) : (Φ n).Nonempty :=
    show n ∈ {j | (Φ j).Nonempty} from hactive.symm ▸ mem_univ n
  choose base hbase using hne
  have (n : ℕ) : Finite (Φ n) := (hΦ n).2.2.1.to_subtype
  let N (n : ℕ) := (Φ n).ncard
  let k (n : ℕ) := max 2 (N n)
  let e (n : ℕ) : Φ n ≃ Fin (N n) := Finite.equivFin _
  let label (n : ℕ) (i : Fin (k n)) : Φ n :=
    if hi : i.val < N n then (e n).symm ⟨i.val, hi⟩ else ⟨base n, hbase n⟩
  let F (n : ℕ) (i : Fin (k n)) : Set X :=
    if i.val < N n then (label n i).val else ∅
  have hlabel (n : ℕ) (G : Φ n) : ∃ i, label n i = G ∧ F n i = G.val := by
    let j := e n G
    let i : Fin (k n) := ⟨j.val, j.isLt.trans_le (le_max_right 2 (N n))⟩
    have hi : i.val < N n := j.isLt
    have he : (⟨i.val, hi⟩ : Fin (N n)) = e n G := rfl
    refine ⟨i, ?_, ?_⟩
    · simp [label, hi, he]
    · simp [F, label, hi, he]
  have hcl (n : ℕ) (i : Fin (k n)) : IsClosed (F n i) := by
    by_cases hi : i.val < N n
    · simpa [F, hi] using (hΦ n).1 _ (label n i).property
    · simp [F, hi]
  have hdis (n : ℕ) : Pairwise fun i j ↦ Disjoint (F n i) (F n j) := by
    intro i j hij
    by_cases hi : i.val < N n
    · by_cases hj : j.val < N n
      · have hn : (label n i).val ≠ (label n j).val := by
          intro he
          have hl : label n i = label n j := Subtype.ext he
          have he' : (⟨i.val, hi⟩ : Fin (N n)) = ⟨j.val, hj⟩ :=
            (e n).symm.injective (by simpa [label, hi, hj] using hl)
          exact hij (Fin.ext (congrArg (fun a : Fin (N n) ↦ a.val) he'))
        have h' : Disjoint (label n i).val (label n j).val :=
          (hΦ n).2.1 (label n i).property (label n j).property hn
        simpa [F, hi, hj] using h'
      · simp [F, hj]
    · simp [F, hi]
  obtain ⟨O, ho, hd, hc⟩ := h k (fun n ↦ ⟨le_max_left _ _, max_le hm (hΦ n).2.2.2⟩)
    F hcl hdis
  let V (n : ℕ) (G : Set X) := ⋃ i, ⋃ _ : (label n i).val = G, O n i
  refine ⟨V, fun n ↦ ⟨?_, ?_⟩, eq_univ_of_forall fun x ↦ ?_⟩
  · intro G hG
    refine ⟨isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ (ho n i).1, ?_⟩
    obtain ⟨i, hi, he⟩ := hlabel n ⟨G, hG⟩
    intro x hx
    exact mem_iUnion₂.mpr ⟨i, congrArg Subtype.val hi, (ho n i).2 (he.symm ▸ hx)⟩
  · intro G _ H _ hGH
    refine disjoint_left.mpr fun x hxG hxH ↦ ?_
    obtain ⟨i, rfl, hi⟩ := mem_iUnion₂.mp hxG
    obtain ⟨j, rfl, hj⟩ := mem_iUnion₂.mp hxH
    exact disjoint_left.mp (hd n (fun he ↦ hGH (congrArg (fun i ↦ (label n i).val) he)))
      hi hj
  · obtain ⟨n, i, hi⟩ := hc x
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨_, (label n i).property,
      mem_iUnion₂.mpr ⟨i, rfl, hi⟩⟩⟩

private theorem indexed_of_systems (h : ExpandsSystems (· = univ) m X)
    (k : ℕ → ℕ) (hk : ∀ n, 2 ≤ k n ∧ k n ≤ m) : ExpandsIndexed k X := by
  classical
  intro F hF hdF
  let Φ (n : ℕ) := range (F n)
  have hΦ (n : ℕ) : (∀ G ∈ Φ n, IsClosed G) ∧ (Φ n).PairwiseDisjoint id ∧
      (Φ n).Finite ∧ (Φ n).ncard ≤ m := by
    refine ⟨?_, ?_, finite_range _, ?_⟩
    · rintro _ ⟨i, rfl⟩
      exact hF n i
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
      exact hdF n (fun he ↦ hij (congrArg (F n) he))
    · have hcard : (Φ n).ncard ≤ k n := by
        simpa only [Φ, Nat.card_coe_set_eq, Nat.card_fin] using Finite.card_range_le (F n)
      exact hcard.trans (hk n).2
  have hne : {n | (Φ n).Nonempty} = univ := by
    refine eq_univ_of_forall fun n ↦ ?_
    let i : Fin (k n) := ⟨0, by have := (hk n).1; omega⟩
    exact ⟨F n i, mem_range_self i⟩
  obtain ⟨O, hO, hc⟩ := h Φ hΦ hne
  have hex (n : ℕ) (G : Φ n) : ∃ i, F n i = G.val := G.property
  choose r hr using hex
  let p (n : ℕ) (i : Fin (k n)) := r n ⟨F n i, mem_range_self i⟩
  have hp (n : ℕ) (i : Fin (k n)) : F n (p n i) = F n i :=
    hr n ⟨F n i, mem_range_self i⟩
  have hpp (n : ℕ) (i : Fin (k n)) : p n (p n i) = p n i :=
    congrArg (r n) (Subtype.ext (hp n i))
  let V (n : ℕ) (i : Fin (k n)) := if i = p n i then O n (F n i) else ∅
  have hyes (n : ℕ) (i : Fin (k n)) (hi : i = p n i) : V n i = O n (F n i) :=
    ite_eq_left hi
  have hno (n : ℕ) (i : Fin (k n)) (hi : i ≠ p n i) : V n i = ∅ :=
    ite_eq_right hi
  refine ⟨V, fun n i ↦ ?_, fun n i j hij ↦ ?_, fun x ↦ ?_⟩
  · by_cases hi : i = p n i
    · rw [hyes n i hi]
      exact (hO n).1 _ (mem_range_self i)
    · have hems : F n i = ∅ := by
        have hdis : Disjoint (F n i) (F n (p n i)) := hdF n hi
        rwa [hp, disjoint_self] at hdis
      rw [hno n i hi, hems]
      exact ⟨isOpen_empty, subset_rfl⟩
  · by_cases hi : i = p n i
    · by_cases hj : j = p n j
      · have hn : F n i ≠ F n j := by
          intro he
          have h' : p n i = p n j := congrArg (r n) (Subtype.ext he)
          exact hij (hi.trans (h'.trans hj.symm))
        change Disjoint (V n i) (V n j)
        rw [hyes n i hi, hyes n j hj]
        exact (hO n).2 (mem_range_self i) (mem_range_self j) hn
      · change Disjoint (V n i) (V n j)
        rw [hno n j hj]
        exact disjoint_empty _
    · change Disjoint (V n i) (V n j)
      rw [hno n i hi]
      exact empty_disjoint _
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ n, ⋃ G ∈ Φ n, O n G)
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_iUnion₂.mp hn
    refine ⟨n, p n i, ?_⟩
    rwa [hyes n (p n i) (hpp n i).symm, hp]

/-- For normal spaces, expansion of every indexed sequence with row sizes between two and
`m` implies expansion with row sizes between two and `m + 1`. -/
theorem indexed_stability [NormalSpace X] (hm : 2 ≤ m)
    (h : ∀ k : ℕ → ℕ, (∀ n, 2 ≤ k n ∧ k n ≤ m) → ExpandsIndexed k X) :
    ∀ k : ℕ → ℕ, (∀ n, 2 ≤ k n ∧ k n ≤ m + 1) → ExpandsIndexed k X :=
  indexed_of_systems (expandsSystems_succ hm (systems_of_indexed hm h))

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_006

-- Source: CpIntervalPseudocompact/CountableClosed.lean
section _Consolidated_007

/-!
# A Tychonoff space whose countable subsets are closed, without `ω`-full `C(X, [0, 1])`

We build a Tychonoff space `Space` in which every countable subset is closed, but on which some
`[0, 1]`-valued function on a countable set has no continuous extension, so that
`¬ OmegaFull Space`.

The space is a subspace of `(ω₂ + 1) × (ω + 1)`, both factors with the order topology, written
here as `WithTop Omega2 × ℕ∞`. Its points are

* `(γ + 1, n)` for `γ < ω₂` and `n < ω` (these points are isolated);
* `(α, ω)` for `α` in the set `A` of points of cofinality `ω₁` below `ω₂`;
* `(ω₂, n)` for `n < ω`.

Being a subspace of a product of linearly ordered spaces, it is Tychonoff. A countable set `C`
misses a neighbourhood of every point outside it: at `(α, ω)` because the first coordinates of
points of `C` below `α` are bounded below `α`, and at `(ω₂, n)` because all first coordinates of
points of `C` are bounded below `ω₂`. Finally, a continuous `f` that is `0` at `(ω₂, n)` for even
`n` and `1` for odd `n` is close to these values on a tail of each row; taking `α ∈ A` above all
these tails, continuity at `(α, ω)` forces two isolated points of adjacent rows, with the same
first coordinate, to have values close to each other, a contradiction.

## References

* A. V. Osipov, arXiv:2610.04487v1 (2026), an arXiv preprint (read), Example 6.4, which attributes
  its space to T. Isiwata, Topology Proc. 11 (1986), Example 2 (not read). We use the subspace
  described above, with `A` the set of points of cofinality `ω₁` below `ω₂`, a variant of the
  space described there. The proofs here are the agents' own; the result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.CpIntervalPseudocompact.CountableClosed

/-- The ordinal `ω₂ + 1`, as `ω₂` with a top point added. -/
abbrev W : Type := WithTop Omega2

/-- The order topology on `ω₂ + 1`. -/
instance : TopologicalSpace W := Preorder.topology W

instance : OrderTopology W := ⟨rfl⟩

/-- The underlying set of the space, inside `(ω₂ + 1) × (ω + 1)`. -/
def carrier : Set (W × ℕ∞) :=
  {p | (∃ γ : Omega2, p.fst = ↑(Order.succ γ) ∧ p.snd ≠ ⊤) ∨
    (∃ α ∈ E, p.fst = ↑α ∧ p.snd = ⊤) ∨ (p.fst = ⊤ ∧ p.snd ≠ ⊤)}

/-- The space: `carrier` with the subspace topology. -/
abbrev Space : Type := carrier

instance : T35Space Space := inferInstance

/-! ### Facts about `ω₂` -/

/-- The points of cofinality `ω₁` are unbounded in `ω₂`. -/
theorem exists_mem_E_gt (β : Omega2) : ∃ α ∈ E, β < α := by
  obtain ⟨α, hα, hle⟩ := isStationary_E.isCofinal (Order.succ β)
  exact ⟨α, hα, (Order.lt_succ β).trans_le hle⟩

/-- Below a point of cofinality `ω₁`, successors stay below it. -/
theorem succ_lt_of_mem_E {α γ : Omega2} (hα : α ∈ E) (hγ : γ < α) : Order.succ γ < α := by
  obtain ⟨δ, hδ, h⟩ := exists_bound_of_mem_E hα (countable_singleton γ)
    (fun s hs ↦ (mem_singleton_iff.mp hs) ▸ hγ)
  exact (Order.succ_le_of_lt (h γ rfl)).trans_lt hδ

/-! ### Topological facts -/

/-- Successor points of `ω₂` are isolated in `ω₂ + 1`. -/
theorem isOpen_singleton_succ (γ : Omega2) : IsOpen ({↑(Order.succ γ)} : Set W) := by
  have : ({↑(Order.succ γ)} : Set W) = Ioo ↑γ ↑(Order.succ (Order.succ γ)) := by
    ext x
    induction x using WithTop.recTopCoe with
    | top => simp
    | coe y =>
      simp only [mem_singleton_iff, WithTop.coe_inj, mem_Ioo, WithTop.coe_lt_coe]
      constructor
      · rintro rfl
        exact ⟨Order.lt_succ γ, Order.lt_succ _⟩
      · rintro ⟨h1, h2⟩
        exact le_antisymm (Order.lt_succ_iff.mp h2) (Order.succ_le_of_lt h1)
  rw [this]
  exact isOpen_Ioo

/-- The interval `(γ, α + 1)` is the interval `(γ, α]`. -/
theorem Ioo_succ_eq (γ α : Omega2) :
    Ioo (↑γ : W) ↑(Order.succ α) = Ioc (↑γ : W) ↑α := by
  ext x
  induction x using WithTop.recTopCoe with
  | top => simp
  | coe y => simp [Order.lt_succ_iff]

/-- A point of `ω₂ + 1` below a point of `ω₂` is a point of `ω₂`. -/
theorem fst_ne_top_of_lt {x : W} {β : Omega2} (h : x < ↑β) : ∃ b : Omega2, x = ↑b := by
  induction x using WithTop.recTopCoe with
  | top => exact absurd h (not_lt.mpr le_top)
  | coe b => exact ⟨b, rfl⟩

/-! ### Countable sets are closed -/

/-- Every countable subset of the space is closed. -/
theorem isClosed_of_countable (C : Set Space) (hC : C.Countable) : IsClosed C := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  rw [mem_nhds_subtype]
  -- the first coordinates (in `ω₂`) of points of `C`
  set S : Set Omega2 := WithTop.some ⁻¹' ((fun c : Space ↦ c.val.fst) '' C) with hS
  have hSc : S.Countable := (hC.image _).preimage WithTop.coe_injective
  rcases x.property with ⟨γ, h1, h2⟩ | ⟨α, hα, h1, h2⟩ | ⟨h1, h2⟩
  · refine ⟨{x.val}, IsOpen.mem_nhds ?_ rfl, ?_⟩
    · rw [← Prod.mk.eta (p := x.val), ← singleton_prod_singleton, h1]
      exact (isOpen_singleton_succ γ).prod (ENat.isOpen_singleton h2)
    · intro y hy
      rw [mem_preimage, mem_singleton_iff] at hy
      rw [Subtype.ext hy]
      exact hx
  · obtain ⟨δ, hδα, hδ⟩ := exists_bound_of_mem_E hα (S := S ∩ Iio α)
      (hSc.mono inter_subset_left) (fun s hs ↦ hs.2)
    refine ⟨Ioo (↑δ : W) ↑(Order.succ α) ×ˢ univ, (isOpen_Ioo.prod isOpen_univ).mem_nhds ?_, ?_⟩
    · refine ⟨?_, mem_univ _⟩
      rw [h1, Ioo_succ_eq]
      exact ⟨WithTop.coe_lt_coe.mpr hδα, le_rfl⟩
    · rintro y ⟨hy, -⟩ hyC
      rw [Ioo_succ_eq] at hy
      obtain ⟨b, hb⟩ := fst_ne_top_of_lt (hy.2.trans_lt (WithTop.coe_lt_coe.mpr (Order.lt_succ α)))
      rw [hb] at hy
      have hbα : b ≤ α := WithTop.coe_le_coe.mp hy.2
      rcases hbα.lt_or_eq with hlt | rfl
      · have hbS : b ∈ S ∩ Iio α := ⟨⟨y, hyC, hb⟩, hlt⟩
        exact absurd (hδ b hbS) (not_lt.mpr (WithTop.coe_lt_coe.mp hy.1).le)
      · rcases y.property with ⟨γ', h1', -⟩ | ⟨α', -, h1', h2'⟩ | ⟨h1', -⟩
        · rw [hb, WithTop.coe_inj] at h1'
          have := succ_lt_of_mem_E hα (h1' ▸ Order.lt_succ γ')
          exact (h1' ▸ this).false
        · have hxy : y = x := Subtype.ext (Prod.ext (by rw [hb, h1]) (by rw [h2, h2']))
          exact hx (hxy ▸ hyC)
        · rw [hb] at h1'
          exact WithTop.coe_ne_top h1'
  · obtain ⟨δ, hδ⟩ := exists_gt_of_countable hSc
    refine ⟨Ioi (↑δ : W) ×ˢ {x.val.snd},
      (isOpen_Ioi.prod (ENat.isOpen_singleton h2)).mem_nhds ⟨?_, rfl⟩, ?_⟩
    · rw [h1]
      exact WithTop.coe_lt_top δ
    · rintro y ⟨hy1, hy2⟩ hyC
      by_cases hft : y.val.fst = ⊤
      · have hxy : y = x := Subtype.ext (Prod.ext (by rw [hft, h1]) hy2)
        exact hx (hxy ▸ hyC)
      · obtain ⟨b, hfy⟩ := WithTop.ne_top_iff_exists.mp hft
        have hbS : b ∈ S := ⟨y, hyC, hfy.symm⟩
        rw [← hfy, mem_Ioi, WithTop.coe_lt_coe] at hy1
        exact (hδ b hbS).asymm hy1

/-! ### The space is not `ω`-full -/

/-- The point `(ω₂, n)`. -/
def topPt (n : ℕ) : Space := ⟨(⊤, (n : ℕ∞)), Or.inr (Or.inr ⟨rfl, ENat.natCast_ne_top n⟩)⟩

/-- The isolated point `(γ + 1, n)`. -/
def succPt (γ : Omega2) (n : ℕ) : Space :=
  ⟨(↑(Order.succ γ), (n : ℕ∞)), Or.inl ⟨γ, rfl, ENat.natCast_ne_top n⟩⟩

/-- The point `(α, ω)`, for `α` of cofinality `ω₁`. -/
def limPt (α : Omega2) (hα : α ∈ E) : Space := ⟨(↑α, ⊤), Or.inr (Or.inl ⟨α, hα, rfl, rfl⟩)⟩

/-- A neighbourhood of `(ω₂, n)` contains a tail of the row `n`. -/
theorem tail_of_mem_nhds_topPt {n : ℕ} {U : Set Space} (hU : U ∈ 𝓝 (topPt n)) :
    ∃ γ : Omega2, ∀ β, γ ≤ β → succPt β n ∈ U := by
  rw [mem_nhds_subtype] at hU
  obtain ⟨u, hu, hsub⟩ := hU
  change u ∈ 𝓝 ((⊤ : W), (n : ℕ∞)) at hu
  rw [nhds_prod_eq] at hu
  obtain ⟨s, hs, t, ht, hst⟩ := mem_prod_iff.mp hu
  obtain ⟨l, hl, hls⟩ := exists_Ioc_subset_of_mem_nhds hs
    ⟨↑(Classical.arbitrary Omega2), WithTop.coe_lt_top _⟩
  obtain ⟨γ, rfl⟩ := WithTop.ne_top_iff_exists.mp hl.ne
  refine ⟨γ, fun β hβ ↦ hsub (hst ⟨hls ⟨?_, le_top⟩, mem_of_mem_nhds ht⟩)⟩
  exact WithTop.coe_lt_coe.mpr (hβ.trans_lt (Order.lt_succ β))

/-- A neighbourhood of `(α, ω)` contains the isolated points `(β + 1, k)` for `β` in a left
neighbourhood of `α` and all large `k`. -/
theorem corner_of_mem_nhds_limPt {α : Omega2} (hα : α ∈ E) {U : Set Space}
    (hU : U ∈ 𝓝 (limPt α hα)) :
    ∃ δ < α, ∃ m : ℕ, ∀ β, δ ≤ β → Order.succ β ≤ α → ∀ k : ℕ, m < k → succPt β k ∈ U := by
  rw [mem_nhds_subtype] at hU
  obtain ⟨u, hu, hsub⟩ := hU
  change u ∈ 𝓝 ((α : W), (⊤ : ℕ∞)) at hu
  rw [nhds_prod_eq] at hu
  obtain ⟨s, hs, t, ht, hst⟩ := mem_prod_iff.mp hu
  obtain ⟨γ₀, hγ₀⟩ := exists_lt_of_mem_E hα
  obtain ⟨l, hl, hls⟩ := exists_Ioc_subset_of_mem_nhds hs ⟨↑γ₀, WithTop.coe_lt_coe.mpr hγ₀⟩
  obtain ⟨δ, rfl⟩ := WithTop.ne_top_iff_exists.mp (hl.trans (WithTop.coe_lt_top α)).ne
  obtain ⟨l', hl', hlt⟩ := exists_Ioc_subset_of_mem_nhds ht ⟨0, ENat.natCast_lt_top 0⟩
  obtain ⟨m, rfl⟩ := ENat.ne_top_iff_exists.mp hl'.ne
  refine ⟨δ, WithTop.coe_lt_coe.mp hl, m, fun β hβ hβα k hk ↦
    hsub (hst ⟨hls ⟨?_, ?_⟩, hlt ⟨?_, le_top⟩⟩)⟩
  · exact WithTop.coe_lt_coe.mpr (hβ.trans_lt (Order.lt_succ β))
  · exact WithTop.coe_le_coe.mpr hβα
  · change (m : ℕ∞) < k
    exact_mod_cast hk

/-- The function equal to `0` on even rows and to `1` on odd rows. -/
def parity (x : Space) : Icc (0 : ℝ) 1 :=
  if Even x.val.snd.toNat then ⟨0, left_mem_Icc.mpr zero_le_one⟩
  else ⟨1, right_mem_Icc.mpr zero_le_one⟩

/-- The function `parity` on the countable set of points `(ω₂, n)` has no continuous extension
to the space. -/
theorem not_omegaFull : ¬ OmegaFull Space := by
  intro h
  obtain ⟨f, hf⟩ := h (range topPt) (countable_range _) parity
  let g : Space → ℝ := fun x ↦ (f.val x : ℝ)
  have hgc : Continuous g := continuous_subtypeVal.comp f.property
  have near : ∀ x : Space, {y | |g y - g x| < 1 / 5} ∈ 𝓝 x := fun x ↦
    hgc.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num))
  have hrow : ∀ n : ℕ, ∃ γ : Omega2, ∀ β, γ ≤ β → |g (succPt β n) - g (topPt n)| < 1 / 5 :=
    fun n ↦ tail_of_mem_nhds_topPt (near (topPt n))
  choose γ hγ using hrow
  obtain ⟨b, hb⟩ := exists_gt_of_countable (countable_range γ)
  obtain ⟨α, hα, hbα⟩ := exists_mem_E_gt b
  obtain ⟨δ, hδα, m, hm⟩ := corner_of_mem_nhds_limPt hα (near (limPt α hα))
  have hβα : Order.succ (max b δ) ≤ α := (succ_lt_of_mem_E hα (max_lt hbα hδα)).le
  have hγβ : ∀ n, γ n ≤ max b δ := fun n ↦ (hb _ ⟨n, rfl⟩).le.trans (le_max_left _ _)
  have h0 := hγ (2 * m + 2) _ (hγβ _)
  have h1 := hγ (2 * m + 3) _ (hγβ _)
  have h2 : |g (succPt (max b δ) (2 * m + 2)) - g (limPt α hα)| < 1 / 5 :=
    hm _ (le_max_right _ _) hβα _ (by omega)
  have h3 : |g (succPt (max b δ) (2 * m + 3)) - g (limPt α hα)| < 1 / 5 :=
    hm _ (le_max_right _ _) hβα _ (by omega)
  have ev : Even (2 * m + 2) := ⟨m + 1, by ring⟩
  have od : ¬ Even (2 * m + 3) := Nat.not_even_iff_odd.mpr ⟨m + 1, by ring⟩
  have e0 : g (topPt (2 * m + 2)) = 0 := by
    change ((f.val (topPt _) : ℝ)) = 0
    rw [hf _ (mem_range_self _)]
    simp only [parity, topPt, ENat.toNat_natCast, ev, ↓reduceIte]
  have e1 : g (topPt (2 * m + 3)) = 1 := by
    change ((f.val (topPt _) : ℝ)) = 1
    rw [hf _ (mem_range_self _)]
    simp only [parity, topPt, ENat.toNat_natCast, od, ↓reduceIte]
  rw [e0] at h0
  rw [e1] at h1
  rw [abs_lt] at h0 h1 h2 h3
  linarith [h0.1, h0.2, h1.1, h1.2, h2.1, h2.2, h3.1, h3.2]

end TopologyByExample.CpIntervalPseudocompact.CountableClosed

end
end
end _Consolidated_007

-- Source: TbeOp3516.lean
section _Consolidated_008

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
end _Consolidated_008

-- Source: InitialSegmentCantor/Cases.lean
section _Consolidated_009

/-!
# Catalogue applications of a refined well-ordered Cantor subspace

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor

open FrontierMined

private theorem has_t2 : T2Space InitialFacts.Space := by
  have := InitialFacts.has_totallySeparated
  exact inferInstance

private theorem has_kcSquare : KCSquare InitialFacts.Space := by
  have := has_t2
  exact kcSquare_of_t2Space

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace InitialFacts.Space) := by
  intro h
  apply InitialFacts.no_lindelof
  exact inferInstance

private theorem has_urysohn : T25Space InitialFacts.Space := by
  have := InitialFacts.has_totallySeparated
  exact inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace InitialFacts.Space := by
  have := InitialFacts.has_totallySeparated
  exact inferInstance

private theorem has_kcSpace : KCSpace InitialFacts.Space := by
  have := has_t2
  exact kcSpace_of_t2Space

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace InitialFacts.Space := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_t1 : T1Space InitialFacts.Space := by
  have := has_t2
  exact inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace InitialFacts.Space := by
  have := InitialFacts.has_totallySeparated
  exact inferInstance

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace InitialFacts.Space := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_hasCountableDispersionSet : HasCountableDispersionSet InitialFacts.Space := by
  have := has_totallyDisconnected
  exact inferInstance

/-- TBE-OP-7673 follows from the Cantor subspace refined by initial segments. -/
theorem op7673 : Curated100Frontier7673 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_kcSquare,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7681 follows from the Cantor subspace refined by initial segments. -/
theorem op7681 : Curated100Frontier7681 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_t2,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7694 follows from the Cantor subspace refined by initial segments. -/
theorem op7694 : Curated100Frontier7694 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_urysohn,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7705 follows from the Cantor subspace refined by initial segments. -/
theorem op7705 : Curated100Frontier7705 :=
  ⟨InitialFacts.Space, inferInstance, has_functionallyHausdorff,
    InitialFacts.has_hereditarilySeparable, no_hereditarilyLindelof⟩

/-- TBE-OP-7797 follows from the Cantor subspace refined by initial segments. -/
theorem op7797 : Curated100Frontier7797 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_uniqueSequentialLimits, no_hereditarilyLindelof⟩

/-- TBE-OP-7817 follows from the Cantor subspace refined by initial segments. -/
theorem op7817 : Curated100Frontier7817 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_kcSpace,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7882 follows from the Cantor subspace refined by initial segments. -/
theorem op7882 : Curated100Frontier7882 :=
  ⟨InitialFacts.Space, inferInstance, has_functionallyHausdorff,
    InitialFacts.has_hereditarilySeparable, InitialFacts.no_lindelof⟩

/-- TBE-OP-7911 follows from the Cantor subspace refined by initial segments. -/
theorem op7911 : Curated100Frontier7911 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_t1,
    no_hereditarilyLindelof⟩

/-- TBE-OP-8030 follows from the Cantor subspace refined by initial segments. -/
theorem op8030 : Curated100Frontier8030 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_kcSpace,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8038 follows from the Cantor subspace refined by initial segments. -/
theorem op8038 : Curated100Frontier8038 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_kcSquare,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8055 follows from the Cantor subspace refined by initial segments. -/
theorem op8055 : Curated100Frontier8055 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_t2,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8056 follows from the Cantor subspace refined by initial segments. -/
theorem op8056 : Curated100Frontier8056 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_urysohn,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8155 follows from the Cantor subspace refined by initial segments. -/
theorem op8155 : Curated100Frontier8155 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable, has_t1,
    InitialFacts.no_lindelof⟩

/-- TBE-OP-8189 follows from the Cantor subspace refined by initial segments. -/
theorem op8189 : Curated100Frontier8189 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_uniqueSequentialLimits, InitialFacts.no_lindelof⟩

/-- TBE-OP-8280 follows from the Cantor subspace refined by initial segments. -/
theorem op8280 : Curated100Frontier8280 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_totallySeparated, InitialFacts.no_lindelof⟩

/-- TBE-OP-8727 follows from the Cantor subspace refined by initial segments. -/
theorem op8727 : Curated100Frontier8727 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_submetrizable, InitialFacts.no_lindelof⟩

/-- TBE-OP-8745 follows from the Cantor subspace refined by initial segments. -/
theorem op8745 : Curated100Frontier8745 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyDisconnected, InitialFacts.no_lindelof⟩

/-- TBE-OP-8779 follows from the Cantor subspace refined by initial segments. -/
theorem op8779 : Curated100Frontier8779 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_totallySeparated, no_hereditarilyLindelof⟩

/-- TBE-OP-9455 follows from the Cantor subspace refined by initial segments. -/
theorem op9455 : Curated100Frontier9455 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyDisconnected, no_hereditarilyLindelof⟩

/-- TBE-OP-9527 follows from the Cantor subspace refined by initial segments. -/
theorem op9527 : Curated100Frontier9527 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyDisconnected, InitialFacts.no_metacompact⟩

/-- TBE-OP-9595 follows from the Cantor subspace refined by initial segments. -/
theorem op9595 : Curated100Frontier9595 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_submetrizable, no_hereditarilyLindelof⟩

/-- TBE-OP-9596 follows from the Cantor subspace refined by initial segments. -/
theorem op9596 : Curated100Frontier9596 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyPathDisconnected, no_hereditarilyLindelof⟩

/-- TBE-OP-9696 follows from the Cantor subspace refined by initial segments. -/
theorem op9696 : Curated100Frontier9696 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    has_totallyPathDisconnected, InitialFacts.no_lindelof⟩

/-- TBE-OP-9797 follows from the Cantor subspace refined by initial segments. -/
theorem op9797 : Curated100Frontier9797 :=
  ⟨InitialFacts.Space, inferInstance, has_hasCountableDispersionSet,
    InitialFacts.has_hereditarilySeparable, no_hereditarilyLindelof⟩

/-- TBE-OP-10028 follows from the Cantor subspace refined by initial segments. -/
theorem op10028 : Curated100Frontier10028 :=
  ⟨InitialFacts.Space, inferInstance, InitialFacts.has_hereditarilySeparable,
    InitialFacts.has_totallySeparated, InitialFacts.no_metacompact⟩

/-- TBE-OP-10321 follows from the Cantor subspace refined by initial segments. -/
theorem op10321 : Curated100Frontier10321 :=
  ⟨InitialFacts.Space, inferInstance, has_hasCountableDispersionSet,
    InitialFacts.has_hereditarilySeparable, InitialFacts.no_lindelof⟩

end TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor

end
end _Consolidated_009

-- Source: OcaBridges.lean
section _Consolidated_010

/-!
# Bridges between the formulations of the Open Coloring Axiom

The library states Todorčević's Open Coloring Axiom in several ways:

* `SetTheory.OCA`: separable metric spaces, open symmetric `K₀`, distinct pairs;
* `OcaTrivial.OCAT`: separable metrizable spaces, open symmetric irreflexive `G`;
* `Opit2Ch18To37.OpenColoringAxiom` and `PearlTopologyProceedings2.OpenColoringAxiom`: the same
  statement as `OCAT`, written out twice (they are definitionally equal to `OCAT`, so
  `Iff.rfl` identifies them);
* `PorterWoodsMonkSetTheory.OCATodorcevicProp`: second countable metrizable spaces, open
  symmetric `K`, distinct pairs.

All of them are equivalent to `SetTheory.OCA`, hence (`SetTheory.ocaBaire_iff_oca`) to the axiom
for subsets of Baire space, `SetTheory.OCABaire`.

## Main results

* `SetTheory.oca_iff_ocat`, `SetTheory.oca_iff_ocaTodorcevicProp`: the equivalences.
* `SetTheory.ocaT_of_ocaBaire` and the further `*_of_ocaBaire` and `ocaBaire_of_*`
  implications.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SetTheory

open TopologicalSpace

/-- `OCA` for separable metric spaces implies `OCAT`. -/
theorem ocat_of_oca (h : OCA) : OpenProblems.Solutions.OcaTrivial.OCAT := by
  intro X _ hsep hmet G hG hsymm hirr
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  rcases h X G hG hsymm with ⟨H, hH, hHhom⟩ | ⟨C, hC, hChom⟩
  · exact Or.inr ⟨H, hH, hHhom⟩
  · refine Or.inl ⟨C, Set.iUnion_eq_univ_iff.mpr (fun x => ?_), fun n x hx y hy => ?_⟩
    · exact Set.mem_iUnion.mp (hC ▸ Set.mem_univ x)
    · by_cases hxy : x = y
      · exact hxy ▸ hirr x
      · exact hChom n x hx y hy hxy

/-- `OCAT` implies `OCA` for separable metric spaces. -/
theorem oca_of_ocat (h : OpenProblems.Solutions.OcaTrivial.OCAT) : OCA := by
  intro X _ _ K₀ hK₀ hsymm
  let G : Set (X × X) := K₀ ∩ {p | p.1 ≠ p.2}
  have hG : IsOpen G := hK₀.inter (isOpen_ne_fun continuous_fst continuous_snd)
  have hGsymm : ∀ x y, (x, y) ∈ G → (y, x) ∈ G := fun x y hxy =>
    ⟨hsymm x y hxy.1, fun e => hxy.2 e.symm⟩
  rcases h X inferInstance inferInstance G hG hGsymm (fun x hx => hx.2 rfl) with
    ⟨C, hC, hChom⟩ | ⟨H, hH, hHhom⟩
  · refine Or.inr ⟨C, hC, fun n x hx y hy hxy hK => hChom n x hx y hy ⟨hK, hxy⟩⟩
  · exact Or.inl ⟨H, hH, fun x hx y hy hxy => (hHhom x hx y hy hxy).1⟩

/-- The formulation of `OCA` for separable metric spaces agrees with `OCAT`. -/
theorem oca_iff_ocat : OCA ↔ OpenProblems.Solutions.OcaTrivial.OCAT :=
  ⟨ocat_of_oca, oca_of_ocat⟩

/-- The two copies of `OpenColoringAxiom` in the library are `OCAT` written out again. -/
theorem opit2OpenColoringAxiom_iff_ocat :
    OpenProblems.Opit2Ch18To37.OpenColoringAxiom ↔ OpenProblems.Solutions.OcaTrivial.OCAT :=
  Iff.rfl

/-- See `opit2OpenColoringAxiom_iff_ocat`. -/
theorem pearlOpenColoringAxiom_iff_ocat :
    OpenProblems.PearlTopologyProceedings2.OpenColoringAxiom ↔
      OpenProblems.Solutions.OcaTrivial.OCAT :=
  Iff.rfl

/-- `OCA` for separable metric spaces implies Todorčević's formulation on second countable
metrizable spaces. -/
theorem ocaTodorcevicProp_of_oca (h : OCA) :
    OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp := by
  intro X _ hsc hmet K hK hsymm
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have : SeparableSpace X := inferInstance
  rcases h X K hK hsymm with ⟨H, hH, hHhom⟩ | ⟨C, hC, hChom⟩
  · exact Or.inr ⟨H, hH, hHhom⟩
  · exact Or.inl ⟨C, hC, hChom⟩

/-- Todorčević's formulation on second countable metrizable spaces implies `OCA`. -/
theorem oca_of_ocaTodorcevicProp (h : OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp) :
    OCA := by
  intro X _ _ K₀ hK₀ hsymm
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  rcases h X inferInstance inferInstance K₀ hK₀ hsymm with ⟨C, hC, hChom⟩ | ⟨H, hH, hHhom⟩
  · exact Or.inr ⟨C, hC, hChom⟩
  · exact Or.inl ⟨H, hH, hHhom⟩

/-- `OCA` for separable metric spaces agrees with `OCATodorcevicProp`. -/
theorem oca_iff_ocaTodorcevicProp :
    OCA ↔ OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp :=
  ⟨ocaTodorcevicProp_of_oca, oca_of_ocaTodorcevicProp⟩

/-- The axiom for subsets of Baire space implies `OCAT`. -/
theorem ocaT_of_ocaBaire (h : OCABaire) : OpenProblems.Solutions.OcaTrivial.OCAT :=
  ocat_of_oca (oca_of_ocaBaire h)

/-- The axiom for subsets of Baire space implies `OpenColoringAxiom`. -/
theorem openColoringAxiom_of_ocaBaire (h : OCABaire) :
    OpenProblems.Opit2Ch18To37.OpenColoringAxiom :=
  ocat_of_oca (oca_of_ocaBaire h)

/-- The axiom for subsets of Baire space implies `OCATodorcevicProp`. -/
theorem ocaTodorcevicProp_of_ocaBaire (h : OCABaire) :
    OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp :=
  ocaTodorcevicProp_of_oca (oca_of_ocaBaire h)

/-- `OCAT` implies the axiom for subsets of Baire space. -/
theorem ocaBaire_of_ocaT (h : OpenProblems.Solutions.OcaTrivial.OCAT) : OCABaire :=
  ocaBaire_of_oca (oca_of_ocat h)

/-- `OCATodorcevicProp` implies the axiom for subsets of Baire space. -/
theorem ocaBaire_of_ocaTodorcevicProp
    (h : OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp) : OCABaire :=
  ocaBaire_of_oca (oca_of_ocaTodorcevicProp h)

end TopologyByExample.SetTheory

end
end _Consolidated_010

-- Source: PolishReuse.lean
section _Consolidated_011

/-!
# Polish witnesses from rigid spaces and products

The rigid punctured product projects onto Baire space. Its disconnection rules out
contractibility and the fixed-point property. The rigid comb attachment supplies finite
dimension and a square obstructing countable dispersion sets. Products with the plane
and with the countable power of the line supply dimension bounds independently of the
other factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PolishReuse

open PolishSpaces FrontierMined

section PuncturedProduct

open Spaces.RigidNowhereLocallyCompactPolish

/-- TBE-OP-5729. The punctured product is disconnected. -/
theorem op5729 : ¬PartialMatchRigidNowhereLocallyCompactPolishHasConnected :=
  not_preconnectedSpace

/-- TBE-OP-5731. Its disconnection rules out path connectedness. -/
theorem op5731 : ¬PartialMatchRigidNowhereLocallyCompactPolishHasPathConnected := by
  intro h
  have : PathPreconnectedSpace Space := h
  exact not_preconnectedSpace inferInstance

private theorem no_isolated : ¬HasIsolatedPoint Space := fun _ ↦
  hasIsolatedPoint_not_nowhereLocallyCompact nowhereLocallyCompactSpace

/-- TBE-OP-5361. The punctured product is rigid and fails contractibility. -/
theorem op5361 :
    PolishSpacesRowMUA3x006NotLocallyConnectedAndNotContractibleAndRigid :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, fun _ ↦ op5731 contractible_pathPreconnected,
    Sweep29CRigidPolish.not_locallyConnectedSpace, rigidSpace, separableSpace⟩

/-- TBE-OP-5365. Disconnectedness precludes the fixed-point property. -/
theorem op5365 :
    PolishSpacesRowMUA3x010NotLocallyConnectedAndNotFixedPointPropertyAndRigid :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace,
    fun _ ↦ not_preconnectedSpace fixedPointProperty_preconnected,
    Sweep29CRigidPolish.not_locallyConnectedSpace, rigidSpace, separableSpace⟩

/-- TBE-OP-5388. The punctured product is crowded and fails path connectedness. -/
theorem op5388 :
    PolishSpacesRowMUA3x035NotPathConnectedAndNotHasIsolatedPointAndRigid :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, no_isolated, op5731,
    rigidSpace, separableSpace⟩

/-- TBE-OP-5406. The punctured product is crowded and disconnected. -/
theorem op5406 :
    PolishSpacesRowMUA3x054NotConnectedAndNotHasIsolatedPointAndRigid :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, not_preconnectedSpace, no_isolated,
    rigidSpace, separableSpace⟩

end PuncturedProduct

section Comb

open Spaces.RigidCompactCombAttachment

/-- TBE-OP-5412. The rigid comb attachment is weakly infinite-dimensional. -/
theorem op5412 :
    PolishSpacesRowMUA3x060NotLocallyConnectedAndRigidAndWeaklyInfiniteDimensional :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, not_locallyConnectedSpace,
    rigidSpace, separableSpace, Sweep29CComb.weaklyInfiniteDimensionalSpace⟩

/-- TBE-OP-5453. No countable set disperses the rigid comb attachment. -/
theorem op5453 :
    PolishSpacesRowMUA3x102NotLocallyConnectedAndNotHasCountableDispersionSetH78D32E :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, Sweep29CComb.not_hasCountableDispersionSet,
    not_locallyConnectedSpace, rigidSpace, separableSpace⟩

/-- TBE-OP-5507. The rigid comb attachment is countable-dimensional. -/
theorem op5507 :
    PolishSpacesRowMUA3x156NotLocallyConnectedAndRigidAndCountableDimensional :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, Sweep29CComb.countableDimensionalSpace,
    not_locallyConnectedSpace, rigidSpace, separableSpace⟩

end Comb

/-- TBE-OP-5419. The plane supplies dimension above one and the comb obstructs
local connectedness. -/
theorem op5419 :
    PolishSpacesRowMUA4x067ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAH98DBEE := by
  have := plane_finiteDimensional
  have := Sweep29CComb.finiteDimensionalSpace_combSpace
  have : CountableDimensionalSpace (ℝ × ℝ) :=
    finiteDimensional_secondCountable_regular_countableDimensional
  have : CountableDimensionalSpace CombSpace :=
    finiteDimensional_secondCountable_regular_countableDimensional
  exact ⟨(ℝ × ℝ) × CombSpace, inferInstance, inferInstance, inferInstance,
    prod_countableDimensional, prod_not_dimAtMostOne_of_left not_dimAtMostOneSpace_plane,
    fun _ ↦ CombSpace.not_locallyConnectedSpace (locallyConnectedSpace_of_prod_right (X := ℝ × ℝ)),
    inferInstance⟩

/-- TBE-OP-5485. The circle retracts from the product, which also contains a closed copy
of the countable power of the line. -/
theorem op5485 :
    PolishSpacesRowMUA4x134ConnectedAndNotContractibleAndNowhereLocallyCompacH26C540 := by
  have := realPower_nowhereLocallyCompact
  refine ⟨Circle × (ℕ → ℝ), inferInstance, inferInstance, inferInstance,
    fun h ↦ circle_not_contractible (prod_contractible_iff.mp h).1,
    prod_not_countableDimensional_of_right ?_, prod_nowhereLocallyCompact_of_right,
    inferInstance⟩
  intro h
  exact not_weaklyInfiniteDimensionalSpace_realPower
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- TBE-OP-5463. The same product has infinite dimension. -/
theorem op5463 :
    PolishSpacesRowMUA4x112ConnectedAndNotContractibleAndNowhereLocallyCompacH330CBF := by
  have := realPower_nowhereLocallyCompact
  exact ⟨Circle × (ℕ → ℝ), inferInstance, inferInstance, inferInstance,
    fun h ↦ circle_not_contractible (prod_contractible_iff.mp h).1,
    prod_not_finiteDimensional_of_right not_finiteDimensionalSpace_realPower,
    prod_nowhereLocallyCompact_of_right, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.PolishReuse

end
end _Consolidated_011

-- Source: FrontierRemainder.lean
section _Consolidated_012

/-!
# Products of the double arrow and subspaces of complete arc spaces

The square of the double arrow cannot be perfectly normal, since a compact Hausdorff space
with a countable intersection of open sets as its diagonal is metrizable. Multiplication by
Cantor space then rules out complete normality by Katětov's theorem. Both operations preserve
first countability, separability and zero-dimensionality.

In the complete arc space over a separable vertex space, retain all vertices and only the edges
between points of a countable dense set. The resulting closed subspace is separable and locally
connected. Applied to the Franklin–Rajagopalan space, it retains a closed non-Lindelöf subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.FrontierRemainder

open TopologicalSpace FrontierMined

private theorem square_not_perfect : ¬ PerfectlyNormalSpace (DoubleArrow × DoubleArrow) :=
  CompactHausdorff.compact_t2_not_metrizable_prod_not_perfectlyNormal
    DoubleArrow.not_metrizableSpace

/-- TBE-OP-5008. The double arrow square is compact, separable, first countable and
zero-dimensional, but fails perfect normality. -/
theorem op5008 :
    CompactHausdorffRowMUA4x013SeparableAndFirstCountableAndNotPerfectlyNormaHE3E3D4 :=
  ⟨DoubleArrow × DoubleArrow, inferInstance, inferInstance, inferInstance, square_not_perfect,
    inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-5009. Multiplying the square by Cantor space obstructs hereditary paracompactness. -/
theorem op5009 :
    CompactHausdorffRowMUA4x014CountableChainConditionAndFirstCountableAndNotH8570DF := by
  refine ⟨(DoubleArrow × DoubleArrow) × (ℕ → Bool), inferInstance, inferInstance,
    countableChainCondition_of_separableSpace, inferInstance, fun _ ↦ ?_,
    inferInstance, inferInstance⟩
  exact not_completelyNormalSpace_prod square_not_perfect Sweep29E1.tendsto_indicator_singleton
    Sweep29E1.indicator_singleton_ne CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

section SparseGraph

open Set Topology CompleteArcSpace

variable {X : Type*} [TopologicalSpace X]

/-- The closed subspace of the complete arc space retaining all vertices and only those edges
whose two endpoints belong to the prescribed set. -/
def graph (D : Set X) : Set (CompleteArcSpace X) := { z |
  match z with
  | Sum.inl _ => True
  | Sum.inr (e, _) => e.val.1 ∈ D ∧ e.val.2 ∈ D }

/-- The selected vertices and edges form a closed subspace. -/
theorem closed_graph (D : Set X) : IsClosed (graph D) := by
  rw [← isOpen_compl_iff]
  apply isOpen_of_disjoint_range_vertex (W := (graph D)ᶜ) (fun _ h ↦ h trivial)
  intro e
  exact isOpen_const (p := ¬ (e.val.1 ∈ D ∧ e.val.2 ∈ D))

private def vert (D : Set X) (x : X) : graph D := ⟨vertex x, trivial⟩

private theorem vertex_closed (D : Set X) : IsClosedEmbedding (vert D) :=
  (closed_graph D).isClosedEmbedding_subtypeVal.of_comp_iff.mp isClosedEmbedding_vertex

private def incEdge {D : Set X} (e : Edge D) := (⟨(e.val.1.val, e.val.2.val),
  fun h ↦ e.property (Subtype.ext h)⟩ : Edge X)

/-- Countably many edges over a separable vertex set give a separable graph. -/
theorem graph_separable {D : Set X} [Countable D] [SeparableSpace X] :
    SeparableSpace (graph D) := by
  let edge (e : Edge D) (t : OpenI) : graph D :=
    ⟨edgePt (incEdge e) t, e.val.1.property, e.val.2.property⟩
  have hcov : range (vert D) ∪ (⋃ e, range (edge e)) = univ := by
    apply eq_univ_of_forall
    rintro ⟨x | ⟨e, t⟩, hx⟩
    · exact Or.inl (mem_range_self x)
    · let f : Edge D := ⟨(⟨_, hx.1⟩, ⟨_, hx.2⟩), fun h ↦ e.property (congrArg Subtype.val h)⟩
      exact Or.inr (mem_iUnion.2 ⟨f, t, rfl⟩)
  apply isSeparable_univ_iff.1
  rw [← hcov]
  exact (isSeparable_range (vertex_closed D).continuous).union (IsSeparable.iUnion fun e ↦
    isSeparable_range ((continuous_edgePt (incEdge e)).subtype_mk _))

omit [TopologicalSpace X] in
/-- An edge interval lies in a set as soon as its endpoints and interior parameter values do. -/
private theorem arc_maps {e : Edge X} {B : Set unitInterval} {V : Set (CompleteArcSpace X)}
    (h₀ : 0 ∈ B → vertex e.val.1 ∈ V) (h₁ : 1 ∈ B → vertex e.val.2 ∈ V)
    (ht : ∀ s : OpenI, (⟨s.val, s.property.1.le, s.property.2.le⟩ : unitInterval) ∈ B →
      edgePt e s ∈ V) : MapsTo (edgeArcFun e) B V := by
  intro r hr
  by_cases h : r = 0
  · subst r; simpa only [edgeArcFun_zero] using h₀ hr
  by_cases h' : r = 1
  · subst r; simpa only [edgeArcFun_one] using h₁ hr
  let s : OpenI := ⟨r.val, lt_of_le_of_ne r.property.1 (fun he ↦ h (Subtype.ext he.symm)),
    lt_of_le_of_ne r.property.2 (fun he ↦ h' (Subtype.ext he))⟩
  rw [show r = ⟨s.val, s.property.1.le, s.property.2.le⟩ from rfl, edgeArcFun_of_mem_Ioo]
  exact ht s hr

private theorem preconnected_half {D U : Set X} (hd : Dense D) (ho : IsOpen U)
    {a : X} (ha : a ∈ U ∩ D) (ε : X → X → ℝ) :
    IsPreconnected (halfEdgeNbhd U (fun _ ↦ U) ε ∩ graph D) := by
  let N := halfEdgeNbhd U (fun _ ↦ U) ε ∩ graph D
  let A := connectedComponentIn N (vertex a)
  have hbase : vertex a ∈ A := mem_connectedComponentIn ⟨ha.1, trivial⟩
  have hpass {B : Set unitInterval} {e : Edge X} (hc : IsPreconnected B)
      (hm : MapsTo (edgeArcFun e) B N) {r : unitInterval} (hr : r ∈ B)
      (hA : edgeArcFun e r ∈ A) :
      ∀ s ∈ B, edgeArcFun e s ∈ A := by
    have he := connectedComponentIn_eq hA
    intro s hs
    change _ ∈ connectedComponentIn N (vertex a)
    rw [he]
    exact (hc.image _ (continuous_edgeArcFun e).continuousOn).subset_connectedComponentIn
      (mem_image_of_mem _ hr) hm.image_subset (mem_image_of_mem _ hs)
  have hv {u : X} (hu : u ∈ U ∩ D) : vertex u ∈ A := by
    by_cases he : a = u
    · exact he ▸ hbase
    let e : Edge X := ⟨(a, u), he⟩
    have hm : MapsTo (edgeArcFun e) univ N := arc_maps
      (fun _ ↦ ⟨ha.1, trivial⟩) (fun _ ↦ ⟨hu.1, trivial⟩)
      (fun _ _ ↦ ⟨Or.inl ⟨a, ha.1, ha.1, hu.1⟩, ha.2, hu.2⟩)
    simpa only [edgeArcFun_one] using hpass isPreconnected_univ hm (mem_univ 0)
      (by simpa only [edgeArcFun_zero] using hbase) 1 (mem_univ _)
  apply isPreconnected_connectedComponentIn.subset_closure
    (connectedComponentIn_subset N (vertex a))
  rintro (u | ⟨e,t⟩) hz
  · exact closure_mono (image_subset_iff.2 fun _ hu ↦ hv hu)
      (mem_closure_image continuous_vertex.continuousAt (ho.inter_closure ⟨hz.1, hd u⟩))
  · obtain ⟨hc, hb, hd'⟩ := hz
    let r : unitInterval := ⟨t.val, t.property.1.le, t.property.2.le⟩
    change edgePt e t ∈ closure A
    apply subset_closure
    rw [← edgeArcFun_of_mem_Ioo e t]
    change edgeArcFun e r ∈ A
    rcases hc with ⟨_, _, hu, hv'⟩ | ⟨hu, ht⟩ | ⟨hv', ht⟩
    · have hm : MapsTo (edgeArcFun e) univ N := arc_maps (fun _ ↦ ⟨hu, trivial⟩)
        (fun _ ↦ ⟨hv', trivial⟩) fun _ _ ↦ ⟨Or.inl ⟨_, hu, hu, hv'⟩, hb, hd'⟩
      exact hpass isPreconnected_univ hm (mem_univ 0)
        (by simpa only [edgeArcFun_zero] using hv ⟨hu, hb⟩) r (mem_univ _)
    · have hm : MapsTo (edgeArcFun e) (Iic r) N := arc_maps (fun _ ↦ ⟨hu, trivial⟩)
        (fun h ↦ (t.property.2.not_ge (show (1 : ℝ) ≤ t.val from h)).elim)
        fun s hs ↦ ⟨Or.inr (Or.inl ⟨hu, lt_of_le_of_lt (show s.val ≤ t.val from hs) ht⟩),
          hb, hd'⟩
      exact hpass isPreconnected_Iic hm (show (0 : unitInterval) ∈ Iic r from r.property.1)
        (by simpa only [edgeArcFun_zero] using hv ⟨hu, hb⟩) r le_rfl
    · have hm : MapsTo (edgeArcFun e) (Ici r) N := arc_maps
        (fun h ↦ (t.property.1.not_ge (show t.val ≤ 0 from h)).elim) (fun _ ↦ ⟨hv', trivial⟩)
        fun s hs ↦ ⟨Or.inr (Or.inr ⟨hv', lt_of_lt_of_le ht (show t.val ≤ s.val from hs)⟩),
          hb, hd'⟩
      exact hpass isPreconnected_Ici hm (show (1 : unitInterval) ∈ Ici r from r.property.2)
        (by simpa only [edgeArcFun_one] using hv ⟨hv', hd'⟩) r le_rfl

/-- Keeping all edges between a dense set of vertices gives a locally connected graph. -/
theorem graph_locallyConnected {D : Set X} (hd : Dense D) :
    LocallyConnectedSpace (graph D) := by
  classical
  rw [locallyConnectedSpace_iff_connected_subsets]
  rintro ⟨z, hzD⟩ S hS
  obtain ⟨V, hVS, hV, hzV⟩ := mem_nhds_iff.1 hS
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
  rcases z with x | ⟨e, t⟩
  · obtain ⟨U, ho, hx, hv, he⟩ := (isOpen_iff.1 hW).2.2.2 x hzV
    obtain ⟨a, haU, haD⟩ := hd.inter_open_nonempty U ho ⟨x, hx⟩
    have hwidth (u v : X) : ∃ r : ℝ, 0 < r ∧
        ∀ hu : u ∈ U, ∀ h : u ≠ v,
          (∀ t : OpenI, t.val < r → edgePt ⟨(u, v), h⟩ t ∈ W) ∧
          (∀ t : OpenI, 1 - r < t.val → edgePt ⟨(v, u), h.symm⟩ t ∈ W) := by
      by_cases h : u ∈ U ∧ u ≠ v
      · obtain ⟨⟨r, hr, hrW⟩, s, hs, hsW⟩ := (isOpen_iff.1 hW).2.2.1 u (hv h.1) v h.2
        exact ⟨min r s, lt_min hr hs, fun _ _ ↦
          ⟨fun t ht ↦ hrW t (ht.trans_le (min_le_left ..)), fun t ht ↦
            hsW t ((sub_le_sub_left (min_le_right ..) _).trans_lt ht)⟩⟩
      · exact ⟨1, one_pos, fun hu huv ↦ (h ⟨hu, huv⟩).elim⟩
    choose ε hε hεW using hwidth
    let C := halfEdgeNbhd U (fun _ ↦ U) ε
    have hC : IsOpen C := isOpen_halfEdgeNbhd ho (fun _ _ ↦ ho) (fun _ hu ↦ hu)
      (fun _ _ ↦ Subset.rfl) (fun u _ v _ ↦ hε u v)
    have hCW : C ⊆ W := by
      rintro (u | ⟨e, s⟩) hu
      · exact hv hu
      · rcases hu with ⟨_, _, h₁, h₂⟩ | ⟨h₁, ht⟩ | ⟨h₂, ht⟩
        · exact he _ h₁ _ h₂ _ s
        · exact (hεW _ _ h₁ e.property).1 s ht
        · exact (hεW _ _ h₂ e.property.symm).2 s ht
    refine ⟨Subtype.val ⁻¹' C, (hC.preimage continuous_subtypeVal).mem_nhds hx, ?_,
      (preimage_mono hCW).trans hVS⟩
    apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [image_preimage_eq_inter_range, Subtype.range_coe]
    exact preconnected_half hd ho ⟨haU, haD⟩ ε
  · have hWt : edgePt e ⁻¹' W ∈ 𝓝 t :=
      ((isOpen_iff.1 hW).2.1 e).mem_nhds hzV
    obtain ⟨P, hP, hPc, hPW⟩ := locallyConnectedSpace_iff_connected_subsets.1
      (isOpen_Ioo.isOpenEmbedding_subtypeVal.locallyConnectedSpace : LocallyConnectedSpace OpenI)
      t _ hWt
    let emb (s : OpenI) : graph D := ⟨edgePt e s, hzD⟩
    have hEmb : IsOpenEmbedding emb := by
      apply IsOpenEmbedding.of_continuous_injective_isOpenMap
        ((continuous_edgePt e).subtype_mk _)
        (fun _ _ h ↦ edgePt_injective e (congrArg Subtype.val h))
      intro Q hQ
      have hEq : emb '' Q = Subtype.val ⁻¹' (edgePt e '' Q) := by
        ext z
        exact ⟨fun ⟨u, hu, h⟩ ↦ ⟨u, hu, congrArg Subtype.val h⟩,
          fun ⟨u, hu, h⟩ ↦ ⟨u, hu, Subtype.ext h⟩⟩
      rw [hEq]
      exact ((isOpenEmbedding_edgePt e).isOpenMap _ hQ).preimage continuous_subtypeVal
    obtain ⟨O, hOP, hO, htO⟩ := mem_nhds_iff.1 hP
    exact ⟨emb '' P, Filter.mem_of_superset ((hEmb.isOpenMap O hO).mem_nhds
      (mem_image_of_mem emb htO)) (image_mono hOP), hPc.image _ hEmb.continuous.continuousOn,
      fun _ ⟨s, hs, h⟩ ↦ h ▸ hVS (hPW hs)⟩

end SparseGraph

/-- TBE-OP-5157. The sparse graph over the Franklin–Rajagopalan space retains a closed
non-Lindelöf copy of its vertex space while gaining local connectedness. -/
theorem op5157 :
    OtherPropertiesRowMUA5x009RegularAndNormalAndLocallyConnectedAndSeparableH99CCED := by
  let D := Set.range FranklinRajagopalan.nat
  have hD : Countable D := (Set.countable_range _).to_subtype
  have : NormalSpace (graph D) := (closed_graph D).isClosedEmbedding_subtypeVal.normalSpace
  refine ⟨graph D, inferInstance, fun _ ↦ ?_, graph_locallyConnected
    FranklinRajagopalan.dense_range_nat, inferInstance, inferInstance, graph_separable⟩
  have : LindelofSpace FranklinRajagopalan := (vertex_closed D).LindelofSpace
  exact FranklinRajagopalan.not_compactSpace LindelofSpace.compactSpace

end TopologyByExample.OpenProblems.Solutions.FrontierRemainder

end
end _Consolidated_012

-- Source: BouquetTail.lean
section _Consolidated_013

/-!
# The right-order tail of the countable bouquet

Collapsing the integers in the real line gives a separable locally path connected space
failing first countability. Its right-order tail extension retains these properties and
is countably compact but not Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.BouquetTail

open TopologicalSpace RightOrderOmegaOneTail FrontierMined

/-- TBE-OP-5333. The countable bouquet is an open subspace of the tail extension. -/
theorem op5333 :
    OtherPropertiesRowMUA7x219T0AndCompletelyNormalAndLocallyPathConnectedAndHCF5FEB := by
  have := CountableBouquet.locallyInjectivelyPathConnectedSpace
  have hs : SeparableSpace CountableBouquet :=
    Collapse.surjective_mk.denseRange.separableSpace Collapse.continuous_mk
  refine ⟨RightOrderOmegaOneTail CountableBouquet, inferInstance, inferInstance, inferInstance,
    fun _ ↦ CountableBouquet.not_firstCountableTopology ?_, not_lindelofSpace,
    locallyPathConnectedSpace_iff.2 inferInstance, TailSweep.separable_iff.2 hs, inferInstance⟩
  exact isOpenEmbedding_inl.isEmbedding.firstCountableTopology

end TopologyByExample.OpenProblems.Solutions.BouquetTail

end
end _Consolidated_013

-- Source: TbeOp0336/Reduced.lean
section _Consolidated_014

/-!
# A minimal connected restriction of a two-to-one map

As in Heath's reduction to a crisp restriction, minimize the image with
connected full preimage. Confluence then forces injectivity on each
subcontinuum whose image is a proper part of that minimum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua

private theorem connected_inter {X ι : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [Nonempty ι] (V : ι → Set X) (hd : Directed (· ⊇ ·) V)
    (hc : ∀ i, IsClosed (V i)) (hp : ∀ i, IsConnected (V i)) :
    IsConnected (⋂ i, V i) := by
  have hk (i) := (hc i).isCompact
  refine ⟨IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed V
    hd (fun i => (hp i).1) hk hc, ?_⟩
  apply (isPreconnected_iff_subset_of_fully_disjoint_closed (isClosed_iInter hc)).mpr
  intro A B ha hb hcov hdis
  obtain ⟨U, W, hu, hw, hau, hbw, hd'⟩ := normal_separation ha hb hdis
  obtain ⟨i, hi⟩ := exists_subset_nhds_of_isCompact' hd hk hc
    ((hu.union hw).mem_nhdsSet.mpr (hcov.trans (union_subset_union hau hbw)))
  rcases isPreconnected_iff_subset_of_disjoint.mp (hp i).2 U W hu hw hi
    (by rw [hd'.inter_eq, inter_empty]) with h | h
  · left
    intro x hx
    exact (hcov hx).resolve_right fun hB => disjoint_left.mp hd' (h (mem_iInter.mp hx i)) (hbw hB)
  · right
    intro x hx
    exact (hcov hx).resolve_left fun hA => disjoint_left.mp hd' (hau hA) (h (mem_iInter.mp hx i))

variable {X Y : Type} {f : X → Y}

/-- A fiber can be given by naming its two distinct points. -/
theorem pair (h : IsExactlyKToOne 2 f) (z : Y) :
    ∃ x y, x ≠ y ∧ f x = z ∧ f y = z ∧ ∀ u, f u = z → u = x ∨ u = y := by
  obtain ⟨x, y, he, hp⟩ := Set.ncard_eq_two.mp (h z).2
  have eq (u : X) : f u = z ↔ u = x ∨ u = y := by
    simpa only [mem_preimage, mem_singleton_iff, mem_insert_iff] using
      (show u ∈ f ⁻¹' {z} ↔ u ∈ ({x,y} : Set X) from hp ▸ Iff.rfl)
  exact ⟨x, y, he, (eq x).mpr (.inl rfl), (eq y).mpr (.inr rfl), fun u => (eq u).mp⟩

theorem pair_unique (h : IsExactlyKToOne 2 f) {x y z : X} (hne : x ≠ y)
    (hx : f y = f x) (hz : f z = f x) : z = x ∨ z = y := by
  obtain ⟨a, b, _, _, _, hab⟩ := pair h (f x)
  rcases hab x rfl with ha | ha <;> rcases hab y hx with hb | hb <;>
    rcases hab z hz with hc | hc <;> grind

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- The preimage is connected and a duplicate pair in a subcontinuum forces it
to map onto all of K. -/
structure Reduced (f : X → Y) (K : Set Y) : Prop where
  closed : IsClosed K
  conn : IsConnected K
  pre : IsConnected (f ⁻¹' K)
  inj : ∀ H : Set X, IsCompact H → IsPreconnected H → f '' H ⊆ K → f '' H ≠ K → InjOn f H

variable [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]

/-- A two-to-one map onto a space with nested intersecting subcontinua has a
minimal connected restriction. -/
theorem reduce [ConnectedSpace X] [ConnectedSpace Y] (hn : HasNestedSubcontinua Y)
    (hf : Continuous f) (h : IsExactlyKToOne 2 f) : ∃ K, Reduced f K := by
  let S : Set (Set Y) := {K | IsClosed K ∧ IsConnected K ∧ IsConnected (f ⁻¹' K)}
  have hs : univ ∈ S := ⟨isClosed_univ, isConnected_univ, by
    rw [preimage_univ]; exact isConnected_univ⟩
  have chain (c : Set (Set Y)) (hc : c ⊆ S) (hd : IsChain (· ⊆ ·) c) (hne : c.Nonempty) :
      ∃ K ∈ S, ∀ s ∈ c, K ⊆ s := by
    let := hne.to_subtype
    have dir : Directed (· ⊇ ·) (fun s : c => s.val) :=
      (show IsChain (· ⊇ ·) c from hd.symm).directedOn.directed_val
    have dir' : Directed (· ⊇ ·) (fun s : c => f ⁻¹' s.val) := by
      intro i j
      obtain ⟨k, hki, hkj⟩ := dir i j
      exact ⟨k, preimage_mono hki, preimage_mono hkj⟩
    have cl (s : c) : IsClosed s.val := (hc s.property).1
    refine ⟨⋂ s : c, s.val, ⟨isClosed_iInter cl, connected_inter _ dir cl
      (fun s => (hc s.property).2.1), ?_⟩, fun s hsc =>
        iInter_subset (fun t : c => t.val) ⟨s, hsc⟩⟩
    rw [preimage_iInter]
    exact connected_inter _ dir' (fun s => (cl s).preimage hf)
      (fun s => (hc s.property).2.2)
  obtain ⟨K, _, hk⟩ := zorn_superset_nonempty S chain univ hs
  obtain ⟨ck, hk', pk⟩ := hk.prop
  refine ⟨K, ck, hk', pk, ?_⟩
  intro H ch hh hsub hne x hx y hy he
  by_contra hxy
  apply hne
  apply Subset.antisymm hsub
  apply hk.le_of_le
  · refine ⟨(ch.image hf).isClosed, ⟨⟨_, mem_image_of_mem _ hx⟩, hh.image _ hf.continuousOn⟩,
      ⟨⟨x, mem_image_of_mem _ hx⟩, ?_⟩⟩
    have reach (a : X) (ha : a ∈ f ⁻¹' (f '' H)) :
        ∃ U ⊆ f ⁻¹' (f '' H), a ∈ U ∧ (U ∩ H).Nonempty ∧ IsPreconnected U := by
      have onto : f '' H ⊆ f '' (f ⁻¹' K) := image_mono (image_subset_iff.mp hsub)
      obtain ⟨U, _, _, hu, hau, heq⟩ := TierS.Op0088.lift_through hn hf
        (ck.preimage hf) pk.2 onto (ch.image hf) (hh.image _ hf.continuousOn)
        (hsub ha) ha
      obtain ⟨z, hz, hz'⟩ := (show f x ∈ f '' U from heq.symm ▸ mem_image_of_mem f hx)
      refine ⟨U, image_subset_iff.mp heq.subset, hau, ⟨z, hz, ?_⟩, hu⟩
      rcases pair_unique h hxy he.symm hz' with rfl | rfl <;> assumption
    refine isPreconnected_of_forall_pair fun a ha b hb => ?_
    obtain ⟨U, us, au, um, uc⟩ := reach a ha
    obtain ⟨V, vs, bv, vm, vc⟩ := reach b hb
    have hs' : H ⊆ f ⁻¹' (f '' H) := subset_preimage_image _ _
    exact ⟨(U ∪ H) ∪ V, union_subset (union_subset us hs') vs, .inl (.inl au), .inr bv,
      (uc.union' um hh).union' (vm.imp fun _ h => ⟨.inr h.2, h.1⟩) vc⟩
  · exact hsub

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end
end _Consolidated_014

-- Source: TbeOp0421.lean
section _Consolidated_015

/-!
# TBE-OP-0421: Michael's selection theorem fails for convex `G_δ` targets

Filippov's counterexample (Comment. Math. Univ. Carolin. 45 (2004), 735–737), in the
product-of-simplices variant formalized in `Solutions/TbeOp0153.lean`, refutes both
`MichaelSelectionConvexGDelta` and its compact-metric variant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0421

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.TbeOp0153

/-- Convexity in the `t • x + (1 - t) • y` form, from the `(1 - t) • x + t • y` form. -/
theorem convex_swap {V : Type} [AddCommGroup V] [Module ℝ V] {C : Set V}
    (h : RecentProgress2.IsRealConvex C) : Opit1GeneralContinuaAlgCp.IsRealConvex C := by
  intro x hx y hy t h0 h1
  have := h x hx y hy (1 - t) (by linarith) (by linarith)
  simpa [sub_sub_cancel] using this

/-- Verified resolution of TBE-OP-0421. -/
public theorem disproved : ¬ Opit1GeneralContinuaAlgCp.MichaelSelectionConvexGDelta := by
  intro h
  exact not_exists_selection (h simplexProd B inferInstance inferInstance inferInstance Y
    (convex_swap isRealConvex_Y) isGδ_Y Φ isLscMultimap_Φ
    fun x => ⟨Φ_nonempty x, isClosed_Φ x, convex_swap (isRealConvex_Φ x)⟩)

/-- The compact metrizable variant (Remark 3.5) fails by the same example. -/
public theorem disproved_compactMetric :
    ¬ Opit1GeneralContinuaAlgCp.MichaelSelectionConvexGDeltaCompactMetric := by
  intro h
  exact not_exists_selection (h simplexProd B inferInstance inferInstance inferInstance Y
    (convex_swap isRealConvex_Y) isGδ_Y Φ isLscMultimap_Φ
    fun x => ⟨Φ_nonempty x, isClosed_Φ x, convex_swap (isRealConvex_Φ x)⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0421

end _Consolidated_015

-- Source: TbeOp0382.lean
section _Consolidated_016

/-!
# A non-pseudocompact ccc space without remote points

For Dow's question (TBE-OP-0382), use countably many copies of the same compact
space of edge labels. A remote point would force a bound on each label, varying
with the copy. The obstruction in `triangle_bounds` rules this out. The same
space is Lindelöf, giving a negative answer to TBE-OP-2153. It also refutes the
conclusion of TBE-OP-0985 in ZFC, so that implication is equivalent to the
negation of the continuum hypothesis.

For background on the finite choices for remote points and ultrapower cofinality,
see Alan Dow, *Two results on special points*, §§1–2.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0382

open Filter Set Topology Cardinal OpenProblems
open scoped _root_.OnePoint

variable {W : Type} {c : W → W → W → ℕ}

/-- In each copy, prescribe a single coordinate to be infinite. -/
private theorem infinite_nowhere_dense (e : ℕ → W × W) :
    IsNowhereDense {z : ℕ × allowed c | z.2.val (e z.1) = ∞} := by
  have hclosed : IsClosed {z : ℕ × allowed c | z.2.val (e z.1) = ∞} := by
    apply isOpen_compl_iff.mp
    apply isOpen_prod_iff.mpr
    intro n x hx
    let O := {y : allowed c | y.val (e n) = ∞}
    have ho : IsClosed O :=
      isClosed_eq ((continuous_apply _).comp continuous_subtypeVal) continuous_const
    refine ⟨{n}, Oᶜ, isOpen_discrete _, ho.isOpen_compl, rfl, hx, ?_⟩
    rintro ⟨m,y⟩ ⟨hm, hy⟩
    change m = n at hm
    subst m
    exact hy
  apply hclosed.isNowhereDense_iff.mpr
  apply eq_empty_of_forall_notMem
  rintro ⟨n,x⟩ hx
  obtain ⟨u, v, _, hv, hn, h, hsub⟩ := isOpen_prod_iff.mp isOpen_interior n x hx
  obtain ⟨y, hy, hfin⟩ := finite_label hv h (e n)
  exact hfin (interior_subset (hsub (show (n,y) ∈ u ×ˢ v from ⟨hn, hy⟩)))

/-- A compact subset of the label space avoiding infinity lies below a finite bound. -/
private theorem compact_bound {S : Set (OnePoint ℕ)} (hS : IsCompact S) (h : ∞ ∉ S) :
    ∃ m : ℕ, ∀ x ∈ S, ∃ k : ℕ, k ≤ m ∧ ↑k = x := by
  have hc := ((OnePoint.isClosed_iff_of_notMem h).mp hS.isClosed).2
  obtain ⟨m, hm⟩ := (isCompact_iff_finite.mp hc).bddAbove
  refine ⟨m, fun x hx => ?_⟩
  obtain ⟨k, rfl⟩ := OnePoint.ne_infty_iff_exists.mp (show x ≠ ∞ by
    intro he
    exact h (he ▸ hx))
  exact ⟨k, hm (show k ∈ OnePoint.some ⁻¹' S from hx), rfl⟩

/-- A remote limit of an ultrafilter would give a finite bound on a chosen edge,
depending only on the summand, on a member of the ultrafilter. -/
private theorem edge_bound {p : StoneCech (ℕ × allowed c)} (hp : IsRemotePoint p)
    {L : Ultrafilter (ℕ × allowed c)}
    (hL : Tendsto stoneCechUnit (L : Filter (ℕ × allowed c)) (𝓝 p))
    (e : ℕ → W × W) :
    ∃ f : ℕ → ℕ, ∀ᶠ z in (L : Filter (ℕ × allowed c)),
      ∃ k : ℕ, k ≤ f z.1 ∧ ↑k = z.2.val (e z.1) := by
  let D := {z : ℕ × allowed c | z.2.val (e z.1) = ∞}
  have hD : p ∉ closure (stoneCechUnit '' D) := hp.2 D (infinite_nowhere_dense e)
  obtain ⟨C, hC, hclosed, hsub⟩ :=
    exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hD)
  have hb (n : ℕ) : ∃ m : ℕ, ∀ x : allowed c, stoneCechUnit (n, x) ∈ C →
      ∃ k : ℕ, k ≤ m ∧ ↑k = x.val (e n) := by
    let A := {x : allowed c | stoneCechUnit (n, x) ∈ C}
    have hA : IsClosed A := hclosed.preimage
      (continuous_stoneCechUnit.comp (continuous_const.prodMk continuous_id))
    let g (x : allowed c) := x.val (e n)
    have hg : Continuous g := (continuous_apply _).comp continuous_subtypeVal
    have hn : ∞ ∉ g '' A := by
      rintro ⟨x, hx, he⟩
      exact hsub hx (subset_closure (mem_image_of_mem stoneCechUnit (show (n,x) ∈ D from he)))
    obtain ⟨m, hm⟩ := compact_bound (hA.isCompact.image hg) hn
    exact ⟨m, fun x hx => hm _ (mem_image_of_mem g hx)⟩
  choose f hf using hb
  refine ⟨f, ?_⟩
  filter_upwards [hL hC] with z hz
  exact hf _ _ hz

/-- An ultrafilter on the domain with a prescribed limit in its compactification. -/
private theorem lift_point {X : Type} [TopologicalSpace X] (p : StoneCech X) :
    ∃ L : Ultrafilter X, Tendsto stoneCechUnit (L : Filter X) (𝓝 p) := by
  have : (comap stoneCechUnit (𝓝 p)).NeBot := by
    rw [← map_neBot_iff stoneCechUnit, map_comap]
    exact denseRange_stoneCechUnit.nhdsWithin_neBot p
  exact ⟨Ultrafilter.of _, tendsto_iff_comap.mpr (Ultrafilter.of_le _)⟩

/-- Even for a countable sum of copies of one compact ccc Hausdorff space, there
need not be any remote point. -/
theorem compact_example :
    ∃ (K : Type) (_ : TopologicalSpace K), Nonempty K ∧ CompactSpace K ∧ T2Space K ∧
      topCellularity (ℕ × K) ≤ ℵ₀ ∧ ∀ p : StoneCech (ℕ × K), ¬ IsRemotePoint p := by
  obtain ⟨V, t, ht⟩ := triangle_bounds
  let c (i j k : ℕ × V) := t i.2 j.2 k.2 i.1
  let e (a b : V) (n : ℕ) : (ℕ × V) × (ℕ × V) := ((n, a), (n, b))
  refine ⟨allowed c, inferInstance, inferInstance, inferInstance, inferInstance,
    cellularity c, ?_⟩
  intro p hp
  obtain ⟨L, hL⟩ := lift_point p
  choose f hf using fun a b => edge_bound hp hL (e a b)
  obtain ⟨a, b, d, habd⟩ := ht (L.map Prod.fst) f
  rw [Ultrafilter.coe_map, eventually_map] at habd
  obtain ⟨z, h, ha, hb, hd⟩ :=
    (habd.and ((hf a b).and ((hf a d).and (hf b d)))).exists
  have hlow (i j : V) (hl : ∃ k : ℕ, k ≤ f i j z.1 ∧ ↑k = z.2.val (e i j z.1))
      (hlt : f i j z.1 < t a b d z.1) : z.2.val (e i j z.1) ∈ low (t a b d z.1) := by
    obtain ⟨k, hk, heq⟩ := hl
    exact ⟨k, hk.trans_lt hlt, heq⟩
  exact z.2.property (z.1,a) (z.1,b) (z.1,d)
    ⟨hlow a b ha h.1, hlow a d hb h.2.1, hlow b d hd h.2.2⟩

private theorem unbounded (K : Type) [TopologicalSpace K] [Nonempty K] :
    ¬ PseudocompactSpace (ℕ × K) := by
  intro h
  let f : C(ℕ × K, ℝ) :=
    ⟨fun z => z.1, (continuous_of_discreteTopology (f := Nat.cast)).comp continuous_fst⟩
  obtain ⟨r, hr⟩ := (h.bddAbove_and_bddBelow_range f).1
  obtain ⟨n, hn⟩ := exists_nat_gt r
  exact hn.not_ge (hr (mem_range_self (f := f) (n, Classical.arbitrary K)))

/-- TBE-OP-0382. -/
theorem ccc_nonpseudocompact_no_remote :
    BetaNatAndUltrafilters.CccNonPseudocompactNoRemotePoints := by
  obtain ⟨K, hK, hne, hc, h₂, hccc, hp⟩ := compact_example
  exact ⟨ℕ × K, inferInstance, inferInstance, hccc, unbounded K, hp⟩

/-- TBE-OP-2153. -/
theorem not_lindelof_noncompact_has_remote :
    ¬ PorterWoodsMonkSetTheory.LindelofNonCompactHasRemotePoint := by
  obtain ⟨K, hK, hne, hc, h₂, _, hp⟩ := compact_example
  intro h
  have hn : ¬ CompactSpace (ℕ × K) := fun _ => unbounded K inferInstance
  obtain ⟨p, hremote⟩ := h (ℕ × K) inferInstance inferInstance hn
  exact hp p hremote

private theorem ccc_image {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : topCellularity X ≤ ℵ₀) {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : topCellularity Y ≤ ℵ₀ := by
  refine le_trans ?_ hX
  apply csSup_le'
  rintro _ ⟨F, hF, hdisj, rfl⟩
  apply le_csSup
  · refine ⟨#(Set X), ?_⟩
    rintro _ ⟨G, _, _, rfl⟩
    exact mk_set_le G
  refine ⟨preimage f '' F, ?_, ?_, mk_image_eq hs.preimage_injective⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨(hF _ hU).1.preimage hf, (hF _ hU).2.preimage hs⟩
  · apply pairwiseDisjoint_iff.mpr
    rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ ⟨x, hx, hy⟩
    exact congrArg (preimage f) (pairwiseDisjoint_iff.mp hdisj hU hV ⟨f x, hx, hy⟩)

/-- The conclusion in Dow's question fails in ZFC, hence also assuming CH. -/
theorem not_remote_of_open_ccc :
    ¬ ∀ (X : Type) [TopologicalSpace X], T35Space X → ¬ PseudocompactSpace X →
      (∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ topCellularity ↥U ≤ (ℵ₀ : Cardinal.{0}) ∧
        ¬ PseudocompactSpace ↥(closure U)) →
      ∃ p : StoneCech X, IsRemotePoint p := by
  intro h
  obtain ⟨K, hK, hne, hc, h₂, hccc, hp⟩ := compact_example
  let e := Homeomorph.Set.univ (ℕ × K)
  have hn : ¬ PseudocompactSpace (closure (univ : Set (ℕ × K))) := by
    rw [closure_univ]
    intro h'
    exact unbounded K (PseudocompactSpace.of_surjective e.continuous e.surjective)
  obtain ⟨p, hremote⟩ := h (ℕ × K) inferInstance (unbounded K)
    ⟨univ, isOpen_univ, univ_nonempty, ccc_image hccc e.symm.continuous e.symm.surjective, hn⟩
  exact hp p hremote

/-- Reduction for TBE-OP-0985. The whole space is the required open ccc subspace.
This identifies the conditional assertion with the failure of CH. -/
theorem dow_conditional_iff_not_ch :
    PearlTopologyProceedings1.PearlNewClassicDowChOpenCccHasRemotePoints ↔
      (𝔠 : Cardinal.{0}) ≠ Cardinal.aleph 1 := by
  exact ⟨fun h hCH => not_remote_of_open_ccc (h hCH), fun h hCH => False.elim (h hCH)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0382

end
end _Consolidated_016

-- Source: TbeOp0454.lean
section _Consolidated_017

/-!
# A compact group in which every dense subgroup has uncountable tightness

The subgroup questions formalized here from Arhangel'skii and Tkachenko, *Topological Groups
and Related Structures*, Problems 4.1.4, 9.8.1 and 9.8.2, allow nonabelian groups. We use a
central extension of binary cubes. The square of an element over `(x, y, a)` is the matrix
`x ⊗ y + a Δ`, where `Δ` is the identity matrix.

In a dense subgroup let `A` consist of the matrices over zero with finitely many distinct
rows. It contains every square of an element of the subgroup with `a = 0`. By continuity
its closure contains every rank-one matrix and hence every matrix supported on finitely
many rows. Such truncations converge to the full matrix.

For `a = 1` the square lies outside the closure of any countable subset of `A`. Indeed, two
indices agree on their `x`-bits and on every row label in the countable subset. Those two
rows still agree in the closure, whereas the diagonal term separates them in the square.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0454

/-- The index set is larger than the set of sequences of naturals. -/
abbrev Index := Set (ℕ → ℕ)

/-- The additive quotient, consisting of two binary vectors and a single bit. -/
abbrev Base := (Index → ZMod 2) × (Index → ZMod 2) × ZMod 2

/-- The central coordinate, a binary matrix viewed as a function of its row index. -/
abbrev Rows := Index → Index → ZMod 2

/-- The underlying product of the extension. -/
@[ext]
structure Cube where
  /-- The two vectors and the bit. -/
  v : Base
  /-- The matrix. -/
  z : Rows

/-- Identity matrix. -/
def diagonal : Rows := by
  classical
  exact fun i j => if i = j then 1 else 0

/-- The bilinear correction to addition of matrices. -/
def twist (v w : Base) : Rows :=
  fun i j => v.1 i * w.2.1 j + v.2.2 * w.2.2 * diagonal i j

/-- There is no correction when the left operand lies over zero. -/
theorem twist_zero_left (v : Base) : twist 0 v = 0 := by
  funext i j
  simp [twist]

instance : Mul Cube := ⟨fun g h => ⟨g.v + h.v, g.z + h.z + twist g.v h.v⟩⟩

instance : One Cube := ⟨⟨0, 0⟩⟩

instance : Inv Cube := ⟨fun g => ⟨g.v, g.z + twist g.v g.v⟩⟩

instance : Group Cube := by
  refine Group.ofLeftAxioms ?_ ?_ ?_
  · intro g h k
    apply Cube.ext
    · exact add_assoc g.v h.v k.v
    · change g.z + h.z + twist g.v h.v + k.z + twist (g.v + h.v) k.v =
        g.z + (h.z + k.z + twist h.v k.v) + twist g.v (h.v + k.v)
      funext i j
      simp only [Pi.add_apply, twist, Prod.fst_add, Prod.snd_add]
      ring
  · intro g
    apply Cube.ext
    · exact zero_add g.v
    · change 0 + g.z + twist 0 g.v = g.z
      rw [zero_add, twist_zero_left, add_zero]
  · intro g
    apply Cube.ext
    · exact ZModModule.add_self g.v
    · change g.z + twist g.v g.v + g.z + twist g.v g.v = 0
      rw [add_assoc, ZModModule.add_self]

/-- Embed a matrix as an element over zero. -/
def central (z : Rows) : Cube := ⟨0, z⟩

private theorem central_mul (z t : Rows) : central z * central t = central (z + t) := by
  change Cube.mk (0 + 0) (z + t + twist 0 0) = Cube.mk 0 (z + t)
  rw [zero_add, twist_zero_left, add_zero]

private theorem central_inv (z : Rows) : (central z)⁻¹ = central z := by
  change Cube.mk 0 (z + twist 0 0) = Cube.mk 0 z
  rw [twist_zero_left, add_zero]

/-- The square depends only on the base coordinate. -/
theorem square (g : Cube) : g * g = central (twist g.v g.v) := by
  change Cube.mk (g.v + g.v) (g.z + g.z + twist g.v g.v) = Cube.mk 0 _
  rw [ZModModule.add_self, ZModModule.add_self, zero_add]

/-- Product coordinates of the extension. -/
def coords : Cube ≃ Base × Rows where
  toFun g := (g.v, g.z)
  invFun p := ⟨p.1, p.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

instance : TopologicalSpace Cube := TopologicalSpace.induced coords inferInstance

/-- The topology on the extension is the product topology. -/
def coordinates : Cube ≃ₜ Base × Rows := coords.toHomeomorphOfIsInducing ⟨rfl⟩

instance : CompactSpace Cube := coordinates.symm.compactSpace

instance : T2Space Cube := coordinates.symm.t2Space

private theorem continuous_v : Continuous Cube.v := coordinates.continuous.fst

private theorem continuous_z : Continuous Cube.z := coordinates.continuous.snd

private theorem continuous_mk {X : Type} [TopologicalSpace X] {v : X → Base} {z : X → Rows}
    (hv : Continuous v) (hz : Continuous z) : Continuous fun x => Cube.mk (v x) (z x) :=
  coordinates.symm.continuous.comp (hv.prodMk hz)

private theorem continuous_twist {X : Type} [TopologicalSpace X] {v w : X → Base}
    (hv : Continuous v) (hw : Continuous w) : Continuous fun x => twist (v x) (w x) :=
  continuous_pi fun i => continuous_pi fun j =>
    (((continuous_apply i).comp hv.fst).mul ((continuous_apply j).comp hw.snd.fst)).add
      ((hv.snd.snd.mul hw.snd.snd).mul continuous_const)

instance : IsTopologicalGroup Cube where
  continuous_mul := by
    have h := continuous_v.comp (continuous_fst (X := Cube) (Y := Cube))
    have k := continuous_v.comp (continuous_snd (X := Cube) (Y := Cube))
    exact continuous_mk (h.add k)
      (((continuous_z.comp continuous_fst).add (continuous_z.comp continuous_snd)).add
        (continuous_twist h k))
  continuous_inv := continuous_mk continuous_v
    (continuous_z.add (continuous_twist continuous_v continuous_v))

/-- Central elements with only finitely many different rows. -/
def finiteRows : Subgroup Cube where
  carrier := {g | g.v = 0 ∧ (range g.z).Finite}
  one_mem' := ⟨rfl, finite_range_const⟩
  mul_mem' := by
    rintro g h ⟨hg, hs⟩ ⟨hh, ht⟩
    change g.v + h.v = 0 ∧ (range (g.z + h.z + twist g.v h.v)).Finite
    rw [hg, hh, zero_add, twist_zero_left, add_zero]
    refine ⟨rfl, ((hs.prod ht).image (fun p => p.1 + p.2)).subset ?_⟩
    rintro _ ⟨i, rfl⟩
    exact ⟨(g.z i, h.z i), ⟨mem_range_self _, mem_range_self _⟩, rfl⟩
  inv_mem' := by
    rintro ⟨v, z⟩ ⟨hv, hz⟩
    change v = 0 at hv
    subst v
    change (central z)⁻¹ ∈ {g | g.v = 0 ∧ (range g.z).Finite}
    rw [central_inv]
    exact ⟨rfl, hz⟩

private theorem bit_open (a : ZMod 2) : IsOpen {g : Cube | g.v.2.2 = a} :=
  (isOpen_discrete {a}).preimage continuous_v.snd.snd

private theorem square_mapsTo (H : Subgroup Cube) :
    MapsTo (fun g : Cube => g * g) ({g | g.v.2.2 = 0} ∩ (H : Set Cube))
      (↑(H ⊓ finiteRows) : Set Cube) := by
  rintro g ⟨hg, hH⟩
  refine ⟨H.mul_mem hH hH, ?_⟩
  change g * g ∈ finiteRows
  rw [square]
  refine ⟨rfl, (finite_range (fun a : ZMod 2 => fun j => a * g.v.2.1 j)).subset ?_⟩
  rintro _ ⟨i, rfl⟩
  refine ⟨g.v.1 i, ?_⟩
  change g.v.2.2 = 0 at hg
  funext j
  simp [central, twist, hg]

variable {H : Subgroup Cube}

/-- Every rank-one matrix belongs to the closure. The open bit condition allows
approximation by elements of the dense subgroup before taking squares. -/
theorem rankOne_mem (hH : Dense (H : Set Cube)) (x y : Index → ZMod 2) :
    central (fun i j => x i * y j) ∈ (H ⊓ finiteRows).topologicalClosure := by
  let g : Cube := ⟨(x, y, 0), 0⟩
  have hg := (square_mapsTo H).closure (continuous_id.mul continuous_id)
    (hH.open_subset_closure_inter (bit_open 0) (show g.v.2.2 = 0 from rfl))
  change g * g ∈ (H ⊓ finiteRows).topologicalClosure at hg
  rw [square] at hg
  have he : twist g.v g.v = fun i j => x i * y j := by
    funext i j
    simp [g, twist]
  rwa [he] at hg

/-- All matrices are in this closure, by finite sums of single rows and a limit. -/
theorem central_mem (hH : Dense (H : Set Cube)) (z : Rows) :
    central z ∈ (H ⊓ finiteRows).topologicalClosure := by
  classical
  let cut (s : Finset Index) : Rows := fun i => if i ∈ s then z i else 0
  have hcut (s : Finset Index) : central (cut s) ∈ (H ⊓ finiteRows).topologicalClosure := by
    induction s using Finset.induction_on with
    | empty =>
      have he : cut ∅ = 0 := by
        funext i
        simp [cut]
      rw [he]
      exact (H ⊓ finiteRows).topologicalClosure.one_mem
    | @insert i s hi ih =>
      let x : Index → ZMod 2 := fun j => if j = i then 1 else 0
      have he : cut (insert i s) = (fun j k => x j * z i k) + cut s := by
        funext j k
        by_cases h : j = i
        · subst j
          simp [x, cut, hi]
        · simp [x, cut, h]
      rw [he, ← central_mul]
      exact (H ⊓ finiteRows).topologicalClosure.mul_mem (rankOne_mem hH x (z i)) ih
  have ht : Tendsto cut atTop (𝓝 z) := by
    refine tendsto_pi_nhds.mpr fun i => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop ({i} : Finset Index)] with s hs
    simp [cut, Finset.singleton_subset_iff.mp hs]
  have hc : Continuous central := continuous_mk continuous_const continuous_id
  exact (H ⊓ finiteRows).isClosed_topologicalClosure.mem_of_tendsto
    ((hc.tendsto _).comp ht) (Eventually.of_forall hcut)

/-- For a lift with final bit one, its square lies outside the closure of every
countable set of central elements with finitely many different rows. -/
theorem square_not_mem_closure {g : Cube} (hg : g.v.2.2 = 1) {D : Set Cube}
    (hD : D ⊆ finiteRows) (hc : D.Countable) : g * g ∉ closure D := by
  have : Countable D := hc.to_subtype
  obtain ⟨i, j, hij, hx, hr⟩ := common_pair g.v.1 (fun d : D => d.val.z)
    (fun d => (hD d.property).2.countable)
  have hclosed : IsClosed {d : Cube | d.z i = d.z j} :=
    isClosed_eq ((continuous_apply i).comp continuous_z) ((continuous_apply j).comp continuous_z)
  have hd : D ⊆ {d : Cube | d.z i = d.z j} := fun d h => hr ⟨d, h⟩
  intro h
  have he : (g * g).z i = (g * g).z j := closure_minimal hd hclosed h
  rw [square] at he
  have he' := congrFun he i
  simp [central, twist, diagonal, hx, hg, hij.symm] at he'

/-- Every dense subgroup of the compact Hausdorff group `Cube` fails countable tightness. -/
theorem not_countablyTight (hH : Dense (H : Set Cube)) : ¬ CountablyTightSpace H := by
  obtain ⟨g, hg, hb⟩ := hH.exists_mem_open (bit_open 1) ⟨⟨(0, 0, 1), 0⟩, rfl⟩
  let p : H := ⟨g * g, H.mul_mem hg hg⟩
  let A := {h : H | h.val ∈ finiteRows}
  have hp : p ∈ closure A := by
    rw [closure_subtype]
    have hs : (↑(H ⊓ finiteRows) : Set Cube) ⊆ Subtype.val '' A :=
      fun d hd => ⟨⟨d, hd.1⟩, hd.2, rfl⟩
    apply closure_mono hs
    change g * g ∈ (H ⊓ finiteRows).topologicalClosure
    rw [square]
    exact central_mem hH _
  intro ht
  obtain ⟨D, hD, hc, hd⟩ := ht.out A p hp
  refine square_not_mem_closure (g := g) hb ?_ (hc.image Subtype.val) (closure_subtype.mp hd)
  rintro _ ⟨d, h, rfl⟩
  exact hD h

open ArhangelskiiTkachenkoGroups1 ArhangelskiiTkachenkoGroups2

/-- TBE-OP-0454. A sequential dense subgroup would be countably tight. -/
theorem not_denseSequentialSubgroup : ¬ At414CompactGroupDenseSequentialSubgroup := by
  intro h
  obtain ⟨H, hH, hs⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH CompactHausdorff.sequential_countablyTight

/-- TBE-OP-0232. A compact group can have no countably tight dense subgroup. -/
theorem not_denseCountablyTightSubgroup : ¬ At414CompactGroupDenseCountablyTightSubgroup := by
  intro h
  obtain ⟨H, hH, ht⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH ht

/-- TBE-OP-0653. The countably compact monolithic variant still requires countable tightness. -/
theorem not_denseCountablyCompactMonolithicTightSubgroup :
    ¬ At414CompactGroupDenseCountablyCompactMonolithicTightSubgroup := by
  intro h
  obtain ⟨H, hH, _, _, ht⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH ht

/-- TBE-OP-1135. The counterexample also excludes countably compact dense subgroups
of countable tightness. -/
theorem not_denseCountablyCompactCountablyTightSubgroup :
    ¬ CompactGroupDenseCountablyCompactCountablyTightSubgroup := by
  intro h
  obtain ⟨H, hH, _, ht⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH ht

/-- TBE-OP-1136. Adding countable compactness to sequentiality also fails. -/
theorem not_denseCountablyCompactSequentialSubgroup :
    ¬ CompactGroupDenseCountablyCompactSequentialSubgroup := by
  intro h
  obtain ⟨H, hH, _, hs⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH CompactHausdorff.sequential_countablyTight

end TopologyByExample.OpenProblems.Solutions.TbeOp0454

end
end
end _Consolidated_017

-- Source: TbeOp9993.lean
section _Consolidated_018

/-!
# A scattered space with the fixed-point property that is not contractible (TBE-OP-9993)

The fourteen-point finite model of the circle `circleFppCode` has the fixed-point property and is
not contractible (`TopologyByExample.OpenProblems.Solutions.TbeOp10459.CircleModel`). In a finite
space with the topology of upper sets a maximal point of a nonempty set is isolated in it, so
the space is scattered.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologyByExample.FinitePoset TopologyByExample.FinitePoset.MapSearch.Examples
open TopologyByExample.OpenProblems.Solutions.TbeOp10459

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9993

/-- TBE-OP-9993: a fourteen-point finite model of the circle has the fixed-point property, is
scattered, and is not contractible. -/
theorem curated100Frontier9993 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9993 :=
  ⟨circleFppCode.Space, inferInstance, CircleModel.fixedPointProperty,
    CircleModel.scatteredSpace, CircleModel.not_contractibleSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9993

end
end _Consolidated_018

-- Source: CccDowker.lean
section _Consolidated_019

/-!
# Rudin's problem B2 on the countable chain condition

This is a direct corollary of Deklan Webster's separable Dowker space (TBE-OP-0067).
Pick a point of the countable dense set in each member of a disjoint family of nonempty
open sets. These points are distinct, so the family is countable. We use Lucas Wiman's
formalization of this implication in terms of cellularity.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CccDowker

/-- TBE-OP-0746. There exists a Dowker space of countable cellularity in ZFC. -/
theorem proved : PearlTopologyProceedings2.RudinB2CccDowkerSpaceZfc := by
  obtain ⟨X, t, hX, hsep⟩ := SeparableDowker.proved
  exact ⟨X, t, hX, topCellularity_le_aleph0_of_separableSpace X⟩

end TopologyByExample.OpenProblems.Solutions.CccDowker

end
end _Consolidated_019
