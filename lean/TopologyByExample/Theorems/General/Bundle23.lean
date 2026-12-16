/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.LocallyConvex.BalancedCoreHull
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.LocallyFinite
import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.MetricSpace.Cauchy
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.ShrinkingLemma
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Spaces.General.Bundle28
import all TopologyByExample.Spaces.General.Bundle28
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.CompactHausdorff.Bundle07
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
import all TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.GroupsAndActions.Bundle04
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
import all TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
public import TopologyByExample.Spaces.SetTheoretic.Bundle04
public import TopologyByExample.Spaces.General.Bundle26
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.RealAndMetric.Bundle11
public import TopologyByExample.Spaces.SorgenfreyLine
import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle08
import all TopologyByExample.Spaces.CofiniteAndFilter.Bundle08
public import TopologyByExample.Spaces.VanMillPolBaire.Bundle01
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
import all TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorff.Bundle03
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle07
import all TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle10
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle09
public import TopologyByExample.Theorems.General.Bundle12
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle21
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBase.Bundle01
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SpaceProperties.Bundle01
public import TopologyByExample.Theorems.SpaceProperties.DeletedPlankRadial
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.General.Bundle23`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.NewHelperBaseMainClosures
section _Consolidated_001

/-!
# Main-property closures for seven transfer-counterexample base spaces

Proves the minimal generating sets of main topological properties for seven base spaces used in
operator transfer counterexamples:

1. `van-mill-pol-stationary-factor` (`SupSpace vanMillPolStationary`) and
2. `van-mill-pol-costationary-factor` (`SupSpace vanMillPolStationaryᶜ`);
3. `continuum-sequential-fan` (`CoreProductTransfers.ContinuumSequentialFan`);
4. `real-cofinite-fan` (`CorePowerTransfers.RealCofiniteFan`);
5. `wilansky-ultrafilter-space` (`Spaces.WilanskyUltrafilterSpace.Space`) and
6. `wilansky-coherence-space` (`CoreOnePointTransfers.WilanskyCoherenceSpace`, homeomorphic to
   `WilanskyUltrafilterSpace.Space`);
7. `novak-cofinite-extension` (`Spaces.NovakCofiniteExtension.Space`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.NewHelperBaseMainClosures

/-! ## Section 1: Van Mill–Pol stationary and co-stationary factors -/

section VanMillPolFactors

open OpenProblems.Solutions.StationaryBaire

/-- `DOmega` is discrete, hence completely metrizable (and in particular metrizable). -/
private theorem isCompletelyMetrizableSpace_dOmega : IsCompletelyMetrizableSpace DOmega := by
  classical
  let m : MetricSpace DOmega :=
    { dist := fun x y ↦ if x = y then 0 else 1
      dist_self := fun x ↦ by simp
      dist_comm := fun x y ↦ by
        by_cases h : x = y
        · subst h; simp
        · simp [h, Ne.symm h]
      dist_triangle := fun x y z ↦ by
        by_cases hxy : x = y <;> by_cases hyz : y = z <;> by_cases hxz : x = z <;> simp_all
      eq_of_dist_eq_zero := fun {x y} h ↦ by by_contra hne; simp [hne] at h }
  have htop : m.toUniformSpace.toTopologicalSpace = (inferInstance : TopologicalSpace DOmega) := by
    refine le_antisymm ?_ bot_le
    intro s _
    rw [@Metric.isOpen_iff _ m.toPseudoMetricSpace]
    intro x hx
    refine ⟨1 / 2, by norm_num, fun y hy ↦ ?_⟩
    have hxy : x = y := by
      by_contra hne
      have hd : @dist DOmega m.toDist y x = 1 := by
        change (if y = x then (0 : ℝ) else 1) = 1
        simp [Ne.symm hne]
      rw [@Metric.mem_ball _ m.toPseudoMetricSpace] at hy
      linarith
    exact hxy ▸ hx
  have hcomp : @CompleteSpace DOmega m.toUniformSpace := by
    refine @Metric.complete_of_cauchySeq_tendsto _ m.toPseudoMetricSpace fun u hu ↦ ?_
    rw [@Metric.cauchySeq_iff DOmega _ m.toPseudoMetricSpace] at hu
    obtain ⟨N, hN⟩ := hu (1 / 2) (by norm_num)
    refine ⟨u N, ?_⟩
    rw [@Metric.tendsto_atTop _ _ m.toPseudoMetricSpace]
    intro ε hε
    refine ⟨N, fun n hn ↦ ?_⟩
    have hlt := hN n hn N le_rfl
    have heq : u n = u N := by
      by_contra hne
      have hd : @dist DOmega m.toDist (u n) (u N) = 1 := by
        change (if u n = u N then (0 : ℝ) else 1) = 1
        simp [hne]
      linarith
    rw [heq, @dist_self _ m.toPseudoMetricSpace]
    exact hε
  exact ⟨⟨m, htop, hcomp⟩⟩

/-- Every `SupSpace S` is metrizable as a subspace of the countable product `ℕ → DOmega`. -/
theorem supSpace_metrizableSpace (S : Set OmegaOne) : MetrizableSpace (SupSpace S) := by
  have : IsCompletelyMetrizableSpace DOmega := isCompletelyMetrizableSpace_dOmega
  have : IsCompletelyMetrizableSpace (ℕ → DOmega) := inferInstance
  have : MetrizableSpace (ℕ → DOmega) := inferInstance
  exact IsEmbedding.subtypeVal.metrizableSpace

/-- Every `SupSpace S` is zero-dimensional, with clopen cylinders forming a base. -/
theorem supSpace_zeroDimensionalSpace (S : Set OmegaOne) : ZeroDimensionalSpace (SupSpace S) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) fun x U hxU hUo ↦ ?_
  obtain ⟨m, hm⟩ := exists_cyl_mem_of_isOpen hUo hxU
  let V : Set (SupSpace S) := {y | y.val ∈ cyl (pref x.val m)}
  have hVo : IsOpen V := (isOpen_cyl _).preimage continuous_subtypeVal
  have hVc : IsClosed V := by
    have hcyl_c : IsClosed (cyl (pref x.val m)) := by
      have : cyl (pref x.val m) = ⋂ i : Fin (pref x.val m).length,
          (fun g : ℕ → DOmega ↦ g i) ⁻¹' {DOmega.toOmega.symm (pref x.val m)[(i : ℕ)]} := by
        ext g
        simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
        constructor
        · intro h i
          rw [← h i i.isLt]
          simp
        · intro h i hi
          have := h ⟨i, hi⟩
          simp only at this
          simp [this]
      rw [this]
      exact isClosed_iInter fun i ↦ (isClosed_discrete _).preimage (continuous_apply _)
    exact hcyl_c.preimage continuous_subtypeVal
  exact ⟨V, ⟨hVc, hVo⟩, mem_cyl_pref x.val m, fun y hy ↦ hm y.val y.property hy⟩

/-- If `S ⊆ ω₁` is unbounded, `SupSpace S` has cardinality `𝔠`. -/
theorem supSpace_cardinality_c {S : Set OmegaOne} (hS : Unbounded S) :
    #(SupSpace S) = 𝔠 := by
  apply le_antisymm
  · have h1 : #(SupSpace S) ≤ #(ℕ → DOmega) := Cardinal.mk_subtype_le _
    have hDO : #DOmega = Cardinal.aleph 1 := OrdinalCardinalities.omegaOne
    have hDO_le : #DOmega ≤ 𝔠 := by
      rw [hDO, Cardinal.aleph_one_le_iff]
      exact Cardinal.aleph0_lt_continuum
    calc #(SupSpace S)
        ≤ #(ℕ → DOmega) := h1
      _ = (#DOmega) ^ ℵ₀ := by
          rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.mk_nat, Cardinal.lift_id,
            Cardinal.lift_id]
      _ ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right hDO_le
      _ = 𝔠 := Cardinal.continuum_power_aleph0
  · obtain ⟨α, hαS, hαgt⟩ := hS ⊥
    let ι : (ℕ → Bool) → SupSpace S := fun b ↦
      ⟨fun n ↦ match n with
        | 0 => DOmega.toOmega.symm α
        | k + 1 => if b k then DOmega.toOmega.symm α else DOmega.toOmega.symm ⊥, by
        have hsup : seqSup (fun n ↦ match n with
            | 0 => DOmega.toOmega.symm α
            | k + 1 => if b k then DOmega.toOmega.symm α else DOmega.toOmega.symm ⊥) = α := by
          apply le_antisymm
          · refine seqSup_le fun n ↦ ?_
            cases n with
            | zero => simp
            | succ k =>
              by_cases hb : b k <;> simp [hb]
          · simpa using le_seqSup (fun n ↦ match n with
              | 0 => DOmega.toOmega.symm α
              | k + 1 => if b k then DOmega.toOmega.symm α else DOmega.toOmega.symm ⊥) 0
        rwa [hsup]⟩
    have hinj : Injective ι := by
      intro b₁ b₂ h
      funext k
      have hk := congrArg (fun x : SupSpace S ↦ DOmega.toOmega (x.val (k + 1))) h
      dsimp [ι] at hk
      cases hb₁ : b₁ k <;> cases hb₂ : b₂ k
      · rfl
      · simp only [hb₁, hb₂, Bool.false_eq_true, ↓reduceIte, Equiv.apply_symm_apply] at hk
        exact (ne_of_lt hαgt hk).elim
      · simp only [hb₁, hb₂, ↓reduceIte, Equiv.apply_symm_apply] at hk
        exact (ne_of_gt hαgt hk).elim
      · rfl
    have h2 : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.mk_bool, Cardinal.mk_nat,
        Cardinal.lift_id, Cardinal.lift_id, Cardinal.two_power_aleph0]
    exact h2 ▸ Cardinal.mk_le_of_injective hinj

/-- If `S ⊆ ω₁` is unbounded, `SupSpace S` does not satisfy the countable chain condition. -/
theorem supSpace_not_ccc {S : Set OmegaOne} (hS : Unbounded S) :
    ¬ (∀ U : Set (Set (SupSpace S)), (∀ u ∈ U, IsOpen u ∧ u.Nonempty) →
      U.PairwiseDisjoint id → U.Countable) := by
  intro hccc
  let f : OmegaOne → Set (SupSpace S) := fun α ↦ {x | x.val ∈ cyl [α]}
  have hf_open : ∀ α, IsOpen (f α) := fun α ↦ (isOpen_cyl [α]).preimage continuous_subtypeVal
  have hf_ne : ∀ α, (f α).Nonempty := fun α ↦ by
    obtain ⟨g, hgc, hgS⟩ := exists_mem_cyl hS [α]
    exact ⟨⟨g, hgS⟩, hgc⟩
  have hf_disj : Pairwise (Disjoint on f) := fun α β hab ↦ by
    rw [Function.onFun, Set.disjoint_left]
    intro x hxα hxβ
    have h1 : DOmega.toOmega (x.val 0) = α := hxα 0 (by simp)
    have h2 : DOmega.toOmega (x.val 0) = β := hxβ 0 (by simp)
    exact hab (h1.symm.trans h2)
  have hf_inj : Injective f := fun α β hab ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := hf_ne α
    exact Set.disjoint_left.mp (hf_disj hne) hx (hab ▸ hx)
  have hcount : (range f).Countable := hccc (range f)
    (by rintro _ ⟨α, rfl⟩; exact ⟨hf_open α, hf_ne α⟩)
    (by
      rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne
      exact hf_disj fun h ↦ hne (by rw [h]))
  have hOm_c : Countable OmegaOne :=
    countable_univ_iff.1 ((hcount.preimage hf_inj).mono fun _ _ ↦ mem_range_self _)
  have h1 : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at h1
  exact not_lt_of_ge h1 Cardinal.aleph0_lt_aleph_one

/-- If both `S` and `Sᶜ` are stationary in `ω₁`, then `SupSpace S` is not completely metrizable. -/
theorem supSpace_not_completelyMetrizable {S : Set OmegaOne}
    (hS : FirstCountableCorsonNonEberlein.IsStationary S)
    (hSc : FirstCountableCorsonNonEberlein.IsStationary Sᶜ) :
    ¬ IsCompletelyMetrizableSpace (SupSpace S) := by
  intro hcm
  obtain ⟨m₀, hm₀_eq, hm₀_comp⟩ := hcm.complete
  have hball_open : ∀ (x : SupSpace S) (r : ℝ),
      IsOpen (@Metric.ball _ m₀.toPseudoMetricSpace x r) := fun x r ↦ by
    rw [← hm₀_eq]
    exact @Metric.isOpen_ball _ m₀.toPseudoMetricSpace x r
  have : BaireSpace (SupSpace Sᶜ) := baireSpace_supSpace hSc
  have hSu : Unbounded S := unbounded_of_isStationary hS
  have hScu : Unbounded Sᶜ := unbounded_of_isStationary hSc
  have : Nonempty (SupSpace Sᶜ) := by
    obtain ⟨g, _, hg⟩ := exists_mem_cyl hScu []
    exact ⟨⟨g, hg⟩⟩
  let U : ℕ → Set (ℕ → DOmega) := fun n ↦
    ⋃ (s : List OmegaOne)
      (_ : @Metric.diam _ m₀.toPseudoMetricSpace ({x : SupSpace S | x.val ∈ cyl s}) <
          1 / ((n : ℝ) + 1) ∧
        @Bornology.IsBounded _ m₀.toPseudoMetricSpace.toBornology
          ({x : SupSpace S | x.val ∈ cyl s})), cyl s
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    isOpen_iUnion fun s ↦ isOpen_iUnion fun _ ↦ isOpen_cyl s
  have hUd : ∀ n, Dense (Subtype.val ⁻¹' U n : Set (SupSpace Sᶜ)) := by
    intro n
    rw [dense_iff_inter_open]
    intro W hWo ⟨y, hyW⟩
    obtain ⟨k0, hk0⟩ := exists_cyl_mem_of_isOpen hWo hyW
    obtain ⟨g, hgm, hgS⟩ := exists_mem_cyl hSu (pref y.val k0)
    let x : SupSpace S := ⟨g, hgS⟩
    have hε : (0 : ℝ) < 1 / (3 * ((n : ℝ) + 1)) := by positivity
    obtain ⟨k, hk⟩ := exists_cyl_mem_of_isOpen (hball_open x _)
      (@Metric.mem_ball_self _ m₀.toPseudoMetricSpace x _ hε)
    set r := max k0 k
    have hsub_ball : {z : SupSpace S | z.val ∈ cyl (pref x.val r)} ⊆
        @Metric.ball _ m₀.toPseudoMetricSpace x (1 / (3 * ((n : ℝ) + 1))) := by
      intro z hz
      exact hk z.val z.property (cyl_pref_mono x.val (le_max_right k0 k) hz)
    have hbdd : @Bornology.IsBounded _ m₀.toPseudoMetricSpace.toBornology
        {z : SupSpace S | z.val ∈ cyl (pref x.val r)} :=
      (@Metric.isBounded_ball (SupSpace S) _ _ m₀.toPseudoMetricSpace).subset hsub_ball
    have hdiam : @Metric.diam _ m₀.toPseudoMetricSpace
        {z : SupSpace S | z.val ∈ cyl (pref x.val r)} < 1 / ((n : ℝ) + 1) := by
      have h1 : @Metric.diam _ m₀.toPseudoMetricSpace
          {z : SupSpace S | z.val ∈ cyl (pref x.val r)} ≤
          2 * (1 / (3 * ((n : ℝ) + 1))) := by
        let _ : MetricSpace (SupSpace S) := m₀
        exact (Metric.diam_mono hsub_ball Metric.isBounded_ball).trans (Metric.diam_ball hε.le)
      have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      calc @Metric.diam _ m₀.toPseudoMetricSpace
              {z : SupSpace S | z.val ∈ cyl (pref x.val r)}
          ≤ 2 * (1 / (3 * ((n : ℝ) + 1))) := h1
        _ < 1 / ((n : ℝ) + 1) := by
            rw [mul_one_div, div_lt_div_iff₀ (by positivity) hpos]
            linarith
    obtain ⟨h, hhr, hhSc⟩ := exists_mem_cyl hScu (pref x.val r)
    have hhm : h ∈ cyl (pref y.val k0) := by
      have hpref : pref y.val k0 <+: pref x.val r := by
        have h1 := pref_prefix_pref x.val (le_max_left k0 k)
        have h2 : pref x.val k0 = pref y.val k0 := by
          simpa [length_pref] using cyl_pref_eq_of_mem hgm
        rwa [h2] at h1
      exact cyl_subset_of_prefix hpref hhr
    refine ⟨⟨h, hhSc⟩, hk0 h hhSc hhm, ?_⟩
    exact mem_iUnion₂.2 ⟨pref x.val r, ⟨hdiam, hbdd⟩, hhr⟩
  have hd_inter : Dense (⋂ n, (Subtype.val ⁻¹' U n : Set (SupSpace Sᶜ))) :=
    dense_iInter_of_isOpen (fun n ↦ (hUo n).preimage continuous_subtypeVal) hUd
  obtain ⟨y, hy⟩ := hd_inter.nonempty
  have hy_spec : ∀ n : ℕ, ∃ s : List OmegaOne,
      y.val ∈ cyl s ∧
      @Metric.diam _ m₀.toPseudoMetricSpace ({x : SupSpace S | x.val ∈ cyl s}) <
        1 / ((n : ℝ) + 1) ∧
      @Bornology.IsBounded _ m₀.toPseudoMetricSpace.toBornology
        ({x : SupSpace S | x.val ∈ cyl s}) := by
    intro n
    obtain ⟨s, ⟨hd, hb⟩, hys⟩ := mem_iUnion₂.1 (mem_iInter.1 hy n)
    exact ⟨s, hys, hd, hb⟩
  choose s hys hdiam hbdd using hy_spec
  let k : ℕ → ℕ := fun n ↦
    Nat.rec (max 0 (s 0).length) (fun m km ↦ max (max km (m + 1)) (s (m + 1)).length) n
  have hk_mono : Monotone k := monotone_nat_of_le_succ fun m ↦
    (le_max_left _ _).trans (le_max_left _ _)
  have hk_ge_id : ∀ n, n ≤ k n := by
    intro n
    cases n with
    | zero => exact Nat.zero_le _
    | succ m => exact (le_max_right _ _).trans (le_max_left _ _)
  have hk_ge_len : ∀ n, (s n).length ≤ k n := by
    intro n
    cases n with
    | zero => exact le_max_right _ _
    | succ m => exact le_max_right _ _
  have hpick : ∀ n, ∃ x : SupSpace S, x.val ∈ cyl (pref y.val (k n)) := fun n ↦ by
    obtain ⟨g, hgc, hgS⟩ := exists_mem_cyl hSu (pref y.val (k n))
    exact ⟨⟨g, hgS⟩, hgc⟩
  choose x hx using hpick
  have hx_mem_s : ∀ {n j}, n ≤ j → x j ∈ {z : SupSpace S | z.val ∈ cyl (s n)} := by
    intro n j hnj
    have h1 : (x j).val ∈ cyl (pref y.val (k n)) :=
      cyl_pref_mono y.val (hk_mono hnj) (hx j)
    have h2 : (x j).val ∈ cyl (pref y.val (s n).length) :=
      cyl_pref_mono y.val (hk_ge_len n) h1
    rwa [cyl_pref_eq_of_mem (hys n)] at h2
  have hcauchy : @CauchySeq (SupSpace S) ℕ m₀.toUniformSpace _ x := by
    rw [@Metric.cauchySeq_iff (SupSpace S) _ m₀.toPseudoMetricSpace]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun j hj n hn ↦ ?_⟩
    have hxj := hx_mem_s hj
    have hxn := hx_mem_s hn
    let _ : MetricSpace (SupSpace S) := m₀
    exact (Metric.dist_le_diam_of_mem (hbdd N) hxj hxn).trans_lt ((hdiam N).trans hN)
  obtain ⟨z, hz⟩ :=
    @cauchySeq_tendsto_of_complete (SupSpace S) ℕ m₀.toUniformSpace _ hm₀_comp x hcauchy
  have hz' : Tendsto x atTop (𝓝 z) := by rwa [← hm₀_eq]
  have hz_val : Tendsto (fun n ↦ (x n).val) atTop (𝓝 z.val) :=
    (continuous_subtypeVal.tendsto z).comp hz'
  have hy_val : Tendsto (fun n ↦ (x n).val) atTop (𝓝 y.val) := by
    rw [tendsto_nhds]
    intro V hVo hyV
    obtain ⟨j, hj⟩ := exists_cyl_subset hVo hyV
    exact eventually_atTop.2 ⟨j, fun n hn ↦ hj (cyl_pref_mono y.val (hn.trans (hk_ge_id n)) (hx n))⟩
  have hzy : z.val = y.val := tendsto_nhds_unique hz_val hy_val
  exact y.property (hzy ▸ z.property)

/-- `SupSpace vanMillPolStationary` is metrizable. -/
theorem vanMillPolStationary_metrizable :
    MetrizableSpace (SupSpace CoreProductTransfers.vanMillPolStationary) :=
  supSpace_metrizableSpace _

/-- `SupSpace vanMillPolStationary` is zero-dimensional. -/
theorem vanMillPolStationary_zeroDimensional :
    ZeroDimensionalSpace (SupSpace CoreProductTransfers.vanMillPolStationary) :=
  supSpace_zeroDimensionalSpace _

/-- `SupSpace vanMillPolStationary` has cardinality `𝔠`. -/
theorem vanMillPolStationary_cardinality_c :
    #(SupSpace CoreProductTransfers.vanMillPolStationary) = 𝔠 :=
  supSpace_cardinality_c
    (unbounded_of_isStationary CoreProductTransfers.vanMillPolStationary_isStationary)

/-- `SupSpace vanMillPolStationary` does not satisfy the countable chain condition. -/
theorem vanMillPolStationary_not_ccc :
    ¬ (∀ U : Set (Set (SupSpace CoreProductTransfers.vanMillPolStationary)),
      (∀ u ∈ U, IsOpen u ∧ u.Nonempty) → U.PairwiseDisjoint id → U.Countable) :=
  supSpace_not_ccc
    (unbounded_of_isStationary CoreProductTransfers.vanMillPolStationary_isStationary)

/-- `SupSpace vanMillPolStationary` is not completely metrizable. -/
theorem vanMillPolStationary_not_completelyMetrizable :
    ¬ IsCompletelyMetrizableSpace (SupSpace CoreProductTransfers.vanMillPolStationary) :=
  supSpace_not_completelyMetrizable
    CoreProductTransfers.vanMillPolStationary_isStationary
    CoreProductTransfers.vanMillPolStationary_compl_isStationary

/-- `SupSpace vanMillPolStationaryᶜ` is metrizable. -/
theorem vanMillPolCostationary_metrizable :
    MetrizableSpace (SupSpace CoreProductTransfers.vanMillPolStationaryᶜ) :=
  supSpace_metrizableSpace _

/-- `SupSpace vanMillPolStationaryᶜ` is zero-dimensional. -/
theorem vanMillPolCostationary_zeroDimensional :
    ZeroDimensionalSpace (SupSpace CoreProductTransfers.vanMillPolStationaryᶜ) :=
  supSpace_zeroDimensionalSpace _

/-- `SupSpace vanMillPolStationaryᶜ` has cardinality `𝔠`. -/
theorem vanMillPolCostationary_cardinality_c :
    #(SupSpace CoreProductTransfers.vanMillPolStationaryᶜ) = 𝔠 :=
  supSpace_cardinality_c
    (unbounded_of_isStationary CoreProductTransfers.vanMillPolStationary_compl_isStationary)

/-- `SupSpace vanMillPolStationaryᶜ` does not satisfy the countable chain condition. -/
theorem vanMillPolCostationary_not_ccc :
    ¬ (∀ U : Set (Set (SupSpace CoreProductTransfers.vanMillPolStationaryᶜ)),
      (∀ u ∈ U, IsOpen u ∧ u.Nonempty) → U.PairwiseDisjoint id → U.Countable) :=
  supSpace_not_ccc
    (unbounded_of_isStationary CoreProductTransfers.vanMillPolStationary_compl_isStationary)

/-- `SupSpace vanMillPolStationaryᶜ` is not completely metrizable. -/
theorem vanMillPolCostationary_not_completelyMetrizable :
    ¬ IsCompletelyMetrizableSpace (SupSpace CoreProductTransfers.vanMillPolStationaryᶜ) :=
  supSpace_not_completelyMetrizable
    CoreProductTransfers.vanMillPolStationary_compl_isStationary
    (by simpa [compl_compl] using CoreProductTransfers.vanMillPolStationary_isStationary)

end VanMillPolFactors

/-! ## Section 2: General one-nonisolated-point lemmas and the two fans -/

section OneNonisolatedPoint

variable {X : Type*} [TopologicalSpace X]

/-- A space with at most one non-isolated point is paracompact. -/
theorem paracompactSpace_of_one_nonisolated (v : X)
    (hiso : ∀ x : X, x ≠ v → IsOpen ({x} : Set X)) : ParacompactSpace X := by
  refine ⟨fun ι s hso hs ↦ ?_⟩
  have hv : v ∈ ⋃ i, s i := hs ▸ mem_univ v
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 hv
  classical
  refine ⟨Option {x : X // x ∉ s i₀},
    fun o ↦ match o with | none => s i₀ | some x => {x.val},
    ?_, ?_, ?_, ?_⟩
  · rintro (_ | x)
    · exact hso i₀
    · exact hiso x.val (fun h ↦ x.property (h ▸ hi₀))
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ s i₀
    · exact mem_iUnion.2 ⟨none, hx⟩
    · exact mem_iUnion.2 ⟨some ⟨x, hx⟩, mem_singleton x⟩
  · intro x
    by_cases hx : x ∈ s i₀
    · refine ⟨s i₀, (hso i₀).mem_nhds hx, (finite_singleton none).subset ?_⟩
      rintro (_ | y) ⟨z, hz1, hz2⟩
      · exact mem_singleton none
      · exact (y.property (mem_singleton_iff.1 hz1 ▸ hz2)).elim
    · have hxo : IsOpen ({x} : Set X) := hiso x (fun h ↦ hx (h ▸ hi₀))
      refine ⟨{x}, hxo.mem_nhds (mem_singleton x),
        (finite_singleton (some ⟨x, hx⟩)).subset ?_⟩
      rintro (_ | y) ⟨z, hz1, hz2⟩
      · exact (hx (mem_singleton_iff.1 hz2 ▸ hz1)).elim
      · have hxy : y.val = x := (mem_singleton_iff.1 hz1).symm.trans (mem_singleton_iff.1 hz2)
        exact mem_singleton_iff.2 (congrArg some (Subtype.ext hxy))
  · rintro (_ | x)
    · exact ⟨i₀, Subset.rfl⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hs ▸ mem_univ x.val)
      exact ⟨i, singleton_subset_iff.2 hi⟩

/-- A space with at most one non-isolated point is scattered. -/
theorem scatteredSpace_of_one_nonisolated (v : X)
    (hiso : ∀ x : X, x ≠ v → IsOpen ({x} : Set X)) : ScatteredSpace X where
  eq_empty_of_preperfect s hs := by
    by_contra hne
    obtain ⟨x, hxs⟩ := Set.ne_empty_iff_nonempty.1 hne
    have hacc : ∀ y ∈ s, y = v := by
      intro y hys
      by_contra hyv
      have hacc_y : AccPt y (𝓟 s) := hs y hys
      rw [accPt_iff_nhds] at hacc_y
      obtain ⟨z, ⟨hz1, _⟩, hzy⟩ := hacc_y {y} ((hiso y hyv).mem_nhds (mem_singleton y))
      exact hzy (mem_singleton_iff.1 hz1)
    have hs_eq : s = {v} := Set.ext fun y ↦
      ⟨hacc y, fun hy ↦ by rw [mem_singleton_iff.1 hy]; exact hacc x hxs ▸ hxs⟩
    have hv_acc : AccPt v (𝓟 s) := hs v (hs_eq ▸ mem_singleton v)
    rw [hs_eq, accPt_iff_nhds] at hv_acc
    obtain ⟨z, ⟨_, hzv⟩, hne_v⟩ := hv_acc univ univ_mem
    exact hne_v (mem_singleton_iff.1 hzv)

/-- A space with at most one non-isolated point is completely normal. -/
theorem completelyNormalSpace_of_one_nonisolated (v : X)
    (hiso : ∀ x : X, x ≠ v → IsOpen ({x} : Set X)) : CompletelyNormalSpace X := by
  refine ⟨fun s t hst hts ↦ ?_⟩
  rw [Filter.disjoint_iff]
  by_cases hvs : v ∈ closure s
  · have hvt : v ∉ t := fun h ↦ Set.disjoint_left.mp hst hvs h
    have ht_open : IsOpen t := by
      have : t = ⋃ x ∈ t, {x} := (biUnion_of_singleton t).symm
      rw [this]
      exact isOpen_biUnion fun x hx ↦ hiso x (fun h ↦ hvt (h ▸ hx))
    refine ⟨(closure t)ᶜ, isClosed_closure.isOpen_compl.mem_nhdsSet.2 hts.subset_compl_right,
      t, ht_open.mem_nhdsSet.2 Subset.rfl, disjoint_compl_left.mono_right subset_closure⟩
  · have hs_open : IsOpen s := by
      have : s = ⋃ x ∈ s, {x} := (biUnion_of_singleton s).symm
      rw [this]
      exact isOpen_biUnion fun x hx ↦ hiso x (fun h ↦ hvs (subset_closure (h ▸ hx)))
    refine ⟨s, hs_open.mem_nhdsSet.2 Subset.rfl,
      (closure s)ᶜ, isClosed_closure.isOpen_compl.mem_nhdsSet.2 hst.symm.subset_compl_right,
      disjoint_compl_right.mono_left subset_closure⟩

end OneNonisolatedPoint

section ContinuumSequentialFanClosures

open CoreProductTransfers
open CoreProductTransfers.ContinuumSequentialFan
local notation "ContinuumSequentialFan" => CoreProductTransfers.ContinuumSequentialFan

/-- `ContinuumSequentialFan` is `T₁`. -/
theorem continuumSequentialFan_t1 : T1Space ContinuumSequentialFan := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff, ContinuumSequentialFan.isOpen_iff]
  intro hv f
  cases x with
  | none => exact (hv rfl).elim
  | some p =>
    refine (finite_singleton p.2).subset fun n hn ↦ ?_
    simp only [mem_compl_iff, not_not] at hn
    exact (pt_inj.1 hn).2

/-- `ContinuumSequentialFan` has cardinality `𝔠`. -/
theorem continuumSequentialFan_cardinality_c : #ContinuumSequentialFan = 𝔠 := by
  have heq : #ContinuumSequentialFan = #((ℕ → ℕ) × ℕ) + 1 := by
    change #(Option ((ℕ → ℕ) × ℕ)) = _
    rw [Cardinal.mk_option]
  rw [heq, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_pi,
    Cardinal.prod_const, Cardinal.mk_nat, Cardinal.lift_id,
    Cardinal.aleph0_power_aleph0,
    Cardinal.mul_eq_left Cardinal.aleph0_le_continuum (le_of_lt Cardinal.aleph0_lt_continuum)
      Cardinal.aleph0_ne_zero,
    Cardinal.add_eq_left Cardinal.aleph0_le_continuum
      (Cardinal.one_lt_aleph0.le.trans Cardinal.aleph0_le_continuum)]

/-- `ContinuumSequentialFan` is paracompact. -/
theorem continuumSequentialFan_paracompact : ParacompactSpace ContinuumSequentialFan :=
  paracompactSpace_of_one_nonisolated vertex fun x hx ↦ by
    cases x with
    | none => exact (hx rfl).elim
    | some p => exact isOpen_singleton_pt p.1 p.2

/-- `ContinuumSequentialFan` is scattered. -/
theorem continuumSequentialFan_scattered : ScatteredSpace ContinuumSequentialFan := by
  have : T1Space ContinuumSequentialFan := continuumSequentialFan_t1
  exact scatteredSpace_of_one_nonisolated vertex fun x hx ↦ by
    cases x with
    | none => exact (hx rfl).elim
    | some p => exact isOpen_singleton_pt p.1 p.2

/-- `ContinuumSequentialFan` is perfectly normal. -/
theorem continuumSequentialFan_perfectlyNormal : PerfectlyNormalSpace ContinuumSequentialFan := by
  have : T1Space ContinuumSequentialFan := continuumSequentialFan_t1
  have : NormalSpace ContinuumSequentialFan :=
    (completelyNormalSpace_of_one_nonisolated vertex fun x hx ↦ by
      cases x with
      | none => exact (hx rfl).elim
      | some p => exact isOpen_singleton_pt p.1 p.2).toNormalSpace
  refine ⟨fun F hF ↦ ?_⟩
  by_cases hv : vertex ∈ F
  · let U : ℕ → Set ContinuumSequentialFan := fun k ↦
      F ∪ {x | ∃ f n, k ≤ n ∧ x = pt f n}
    have hUo : ∀ k, IsOpen (U k) := by
      intro k
      rw [ContinuumSequentialFan.isOpen_iff]
      intro _ f
      refine (finite_Iio k).subset fun n hn ↦ ?_
      by_contra hge
      simp only [mem_Iio, not_lt] at hge
      exact hn (Or.inr ⟨f, n, hge, rfl⟩)
    have hFeq : F = ⋂ k, U k := by
      ext x
      simp only [mem_iInter, U, mem_union, mem_ofPred_eq]
      constructor
      · intro hx k; exact Or.inl hx
      · intro hx
        cases x with
        | none => exact hv
        | some p =>
          rcases hx (p.2 + 1) with h | ⟨f, n, hle, heq⟩
          · exact h
          · obtain ⟨_, rfl⟩ := pt_inj.1 heq
            omega
    rw [hFeq]
    exact IsGδ.iInter_of_isOpen hUo
  · have hFo : IsOpen F := by
      rw [ContinuumSequentialFan.isOpen_iff]
      intro h; exact (hv h).elim
    exact hFo.isGδ

/-- `ContinuumSequentialFan` is not first countable. -/
theorem continuumSequentialFan_not_firstCountable :
    ¬ FirstCountableTopology ContinuumSequentialFan := by
  intro h
  obtain ⟨U, hUopen, hUbasis⟩ := (nhds_basis_opens vertex).exists_antitone_subbasis
  have hpick : ∀ k : ℕ, ∃ n : ℕ, pt (fun _ ↦ k) n ∈ U k := fun k ↦ by
    have hfin : {n : ℕ | pt (fun _ ↦ k) n ∉ U k}.Finite :=
      (ContinuumSequentialFan.isOpen_iff.1 (hUopen k).2) (hUopen k).1 (fun _ ↦ k)
    obtain ⟨n, hn⟩ := (Set.infinite_univ.sdiff hfin).nonempty
    exact ⟨n, by simpa using hn.2⟩
  choose n hn using hpick
  let V : Set ContinuumSequentialFan := (range (fun k : ℕ ↦ pt (fun _ ↦ k) (n k)))ᶜ
  have hVo : IsOpen V := by
    rw [ContinuumSequentialFan.isOpen_iff]
    intro _ f
    refine (finite_singleton (n (f 0))).subset fun m hm ↦ ?_
    simp only [V, mem_compl_iff, not_not, mem_range] at hm
    obtain ⟨k, hk⟩ := hm
    obtain ⟨hfk, rfl⟩ := pt_inj.1 hk
    have h0 : k = f 0 := congrFun hfk 0
    subst h0
    rfl
  have hvV : vertex ∈ V := by
    rintro ⟨k, hk⟩
    exact pt_ne_vertex _ _ hk
  obtain ⟨k, hk⟩ := hUbasis.mem_iff.1 (hVo.mem_nhds hvV)
  exact hk (hn k) ⟨k, rfl⟩

end ContinuumSequentialFanClosures

section RealCofiniteFanClosures

open CorePowerTransfers
open CorePowerTransfers.RealCofiniteFan

/-- `RealCofiniteFan` is `T₁`. -/
theorem realCofiniteFan_t1 : T1Space RealCofiniteFan := by
  refine ⟨fun a ↦ ?_⟩
  rw [← isOpen_compl_iff]
  intro hv y
  cases a with
  | vertex => exact (hv rfl).elim
  | pt x₀ y₀ =>
    refine (finite_singleton x₀).subset fun x hx ↦ ?_
    simp only [mem_compl_iff, not_not] at hx
    cases hx
    rfl

/-- `RealCofiniteFan` has cardinality `𝔠`. -/
theorem realCofiniteFan_cardinality_c : #RealCofiniteFan = 𝔠 := by
  let e : RealCofiniteFan ≃ Option (ℝ × ℝ) :=
    { toFun := fun a ↦ match a with | vertex => none | pt x y => some (x, y)
      invFun := fun o ↦ match o with | none => vertex | some (x, y) => pt x y
      left_inv := fun a ↦ by cases a <;> rfl
      right_inv := fun o ↦ by cases o with | none => rfl | some p => rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_prod, Cardinal.lift_id,
    Cardinal.mk_real, Cardinal.mul_eq_self Cardinal.aleph0_le_continuum,
    Cardinal.add_eq_left Cardinal.aleph0_le_continuum
      (Cardinal.one_lt_aleph0.le.trans Cardinal.aleph0_le_continuum)]

/-- `RealCofiniteFan` is paracompact. -/
theorem realCofiniteFan_paracompact : ParacompactSpace RealCofiniteFan :=
  paracompactSpace_of_one_nonisolated vertex fun a ha ↦ by
    cases a with
    | vertex => exact (ha rfl).elim
    | pt x y => exact isOpen_singleton_pt x y

/-- `RealCofiniteFan` is scattered. -/
theorem realCofiniteFan_scattered : ScatteredSpace RealCofiniteFan := by
  have : T1Space RealCofiniteFan := realCofiniteFan_t1
  exact scatteredSpace_of_one_nonisolated vertex fun a ha ↦ by
    cases a with
    | vertex => exact (ha rfl).elim
    | pt x y => exact isOpen_singleton_pt x y

/-- `RealCofiniteFan` is completely normal. -/
theorem realCofiniteFan_completelyNormal : CompletelyNormalSpace RealCofiniteFan := by
  have : T1Space RealCofiniteFan := realCofiniteFan_t1
  exact completelyNormalSpace_of_one_nonisolated vertex fun a ha ↦ by
    cases a with
    | vertex => exact (ha rfl).elim
    | pt x y => exact isOpen_singleton_pt x y

/-- `RealCofiniteFan` is not perfectly normal (`{vertex}` is closed but not `G_δ`). -/
theorem realCofiniteFan_not_perfectlyNormal : ¬ PerfectlyNormalSpace RealCofiniteFan := by
  intro hpn
  have : T1Space RealCofiniteFan := realCofiniteFan_t1
  have hgd : IsGδ ({vertex} : Set RealCofiniteFan) := isClosed_singleton.isGδ
  obtain ⟨U, hUo, hUc, hUeq⟩ := hgd
  have hbad : (⋃ u ∈ U, {x : ℝ | pt x 0 ∉ u}).Countable :=
    hUc.biUnion fun u hu ↦
      (hUo u hu ((hUeq.symm ▸ mem_singleton vertex) u hu) 0).countable
  have hex : ∃ x : ℝ, x ∉ ⋃ u ∈ U, {x : ℝ | pt x 0 ∉ u} := by
    by_contra hall
    push Not at hall
    have hrc : Countable ℝ := countable_univ_iff.1 (hbad.mono fun x _ ↦ hall x)
    exact not_lt_of_ge (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0) Cardinal.aleph0_lt_continuum
  obtain ⟨x, hx⟩ := hex
  have hmem : pt x 0 ∈ ⋂₀ U := by
    intro u hu
    by_contra hnot
    exact hx (mem_iUnion₂.2 ⟨u, hu, hnot⟩)
  rw [← hUeq] at hmem
  cases hmem

/-- `RealCofiniteFan` is not first countable. -/
theorem realCofiniteFan_not_firstCountable : ¬ FirstCountableTopology RealCofiniteFan := by
  intro h
  obtain ⟨U, hUopen, hUbasis⟩ := (nhds_basis_opens vertex).exists_antitone_subbasis
  have hpick : ∀ k : ℕ, ∃ x : ℝ, pt x (k : ℝ) ∈ U k := fun k ↦ by
    have hfin : {x : ℝ | pt x (k : ℝ) ∉ U k}.Finite := (hUopen k).2 (hUopen k).1 (k : ℝ)
    obtain ⟨x, hx⟩ := (Set.infinite_univ.sdiff hfin).nonempty
    exact ⟨x, by simpa using hx.2⟩
  choose x hx using hpick
  let V : Set RealCofiniteFan := (range (fun k : ℕ ↦ pt (x k) (k : ℝ)))ᶜ
  have hVo : IsOpen V := by
    intro _ y
    by_cases hy : ∃ k : ℕ, (k : ℝ) = y
    · obtain ⟨k, rfl⟩ := hy
      refine (finite_singleton (x k)).subset fun z hz ↦ ?_
      simp only [V, mem_compl_iff, not_not, mem_range] at hz
      obtain ⟨m, hm⟩ := hz
      have h1 : x m = z ∧ (m : ℝ) = (k : ℝ) := RealCofiniteFan.pt.inj hm
      have hmk : m = k := Nat.cast_injective h1.2
      subst hmk
      exact h1.1.symm
    · have hemp : {z : ℝ | pt z y ∉ V} = ∅ := by
        ext z
        simp only [V, mem_ofPred_eq, mem_compl_iff, not_not, mem_range, mem_empty_iff_false,
          iff_false]
        rintro ⟨k, hk⟩
        have h1 : x k = z ∧ (k : ℝ) = y := RealCofiniteFan.pt.inj hk
        exact hy ⟨k, h1.2⟩
      rw [hemp]
      exact finite_empty
  have hvV : vertex ∈ V := by
    rintro ⟨k, hk⟩
    cases hk
  obtain ⟨k, hk⟩ := hUbasis.mem_iff.1 (hVo.mem_nhds hvV)
  exact hk (hx k) ⟨k, rfl⟩

/-- `RealCofiniteFan` is not Lindelöf. -/
theorem realCofiniteFan_not_lindelof : ¬ LindelofSpace RealCofiniteFan := by
  intro hL
  let D : Set RealCofiniteFan := range (fun y : ℝ ↦ pt 0 y)
  have hDc : IsClosed D := by
    rw [← isOpen_compl_iff]
    intro _ y
    refine (finite_singleton (0 : ℝ)).subset fun x hx ↦ ?_
    simp only [D, mem_compl_iff, not_not, mem_range] at hx
    obtain ⟨y', hy'⟩ := hx
    exact (RealCofiniteFan.pt.inj hy').1.symm
  let U : Option ℝ → Set RealCofiniteFan
    | none => Dᶜ
    | some y => {pt 0 y}
  have hUo : ∀ i, IsOpen (U i) := by
    rintro (_ | y)
    · exact hDc.isOpen_compl
    · exact isOpen_singleton_pt 0 y
  have hcov : (univ : Set RealCofiniteFan) ⊆ ⋃ i, U i := by
    intro a _
    by_cases ha : a ∈ D
    · obtain ⟨y, rfl⟩ := ha
      exact mem_iUnion.2 ⟨some y, mem_singleton _⟩
    · exact mem_iUnion.2 ⟨none, ha⟩
  obtain ⟨s, hsc, hs⟩ := isLindelof_univ.elim_countable_subcover U hUo hcov
  have hrc : Countable ℝ := by
    have hsub : (univ : Set ℝ) ⊆ (Option.some : ℝ → Option ℝ) ⁻¹' s := by
      intro y _
      obtain ⟨i, his, hi⟩ := mem_iUnion₂.1 (hs (mem_univ (pt 0 y)))
      rcases i with _ | y'
      · exact (hi ⟨y, rfl⟩).elim
      · have hyy : y = y' := (RealCofiniteFan.pt.inj (mem_singleton_iff.1 hi)).2
        exact hyy ▸ his
    exact countable_univ_iff.1 ((hsc.preimage (Option.some_injective ℝ)).mono hsub)
  exact not_lt_of_ge (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0) Cardinal.aleph0_lt_continuum

/-- `RealCofiniteFan` is not weakly locally compact. -/
theorem realCofiniteFan_not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace RealCofiniteFan := by
  intro h
  obtain ⟨K, hKcomp, hKnhds⟩ := exists_compact_mem_nhds (vertex : RealCofiniteFan)
  obtain ⟨W, hWK, hWo, hvW⟩ := mem_nhds_iff.1 hKnhds
  have hpick : ∀ n : ℕ, ∃ x : ℝ, pt x (n : ℝ) ∈ W := fun n ↦ by
    have hfin : {x : ℝ | pt x (n : ℝ) ∉ W}.Finite := hWo hvW (n : ℝ)
    obtain ⟨x, hx⟩ := (Set.infinite_univ.sdiff hfin).nonempty
    exact ⟨x, by simpa using hx.2⟩
  choose x hx using hpick
  let D : Set RealCofiniteFan := range (fun n : ℕ ↦ pt (x n) (n : ℝ))
  have hDc : IsClosed D := by
    rw [← isOpen_compl_iff]
    intro _ y
    by_cases hy : ∃ n : ℕ, (n : ℝ) = y
    · obtain ⟨n, rfl⟩ := hy
      refine (finite_singleton (x n)).subset fun z hz ↦ ?_
      simp only [D, mem_compl_iff, not_not, mem_range] at hz
      obtain ⟨m, hm⟩ := hz
      have h1 : x m = z ∧ (m : ℝ) = (n : ℝ) := RealCofiniteFan.pt.inj hm
      have hmn : m = n := Nat.cast_injective h1.2
      subst hmn
      exact h1.1.symm
    · have hemp : {z : ℝ | pt z y ∉ Dᶜ} = ∅ := by
        ext z
        simp only [D, mem_ofPred_eq, mem_compl_iff, not_not, mem_range, mem_empty_iff_false,
          iff_false]
        rintro ⟨n, hn⟩
        exact hy ⟨n, (RealCofiniteFan.pt.inj hn).2⟩
      rw [hemp]
      exact finite_empty
  have hDK : D ⊆ K := by
    rintro _ ⟨n, rfl⟩
    exact hWK (hx n)
  have hDcomp : IsCompact D := hKcomp.of_isClosed_subset hDc hDK
  obtain ⟨s, hs⟩ := hDcomp.elim_finite_subcover (fun n : ℕ ↦ {pt (x n) (n : ℝ)})
    (fun n ↦ isOpen_singleton_pt (x n) (n : ℝ))
    (fun a ha ↦ by obtain ⟨n, rfl⟩ := ha; exact mem_iUnion.2 ⟨n, mem_singleton _⟩)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset s
  obtain ⟨n, hns, hmn⟩ := mem_iUnion₂.1 (hs ⟨m, rfl⟩)
  have hEq : m = n := Nat.cast_injective (RealCofiniteFan.pt.inj (mem_singleton_iff.1 hmn)).2
  exact hm (hEq ▸ hns)

end RealCofiniteFanClosures

/-! ## Section 3: Wilansky ultrafilter space and Wilansky coherence space -/

section WilanskyClosures

open Spaces.WilanskyUltrafilterSpace
open CoreOnePointTransfers

/-- `WilanskyCoherenceSpace` and `WilanskyUltrafilterSpace.Space` are homeomorphic (indeed
definitionally identical). -/
private def wilanskyHomeomorph :
    WilanskyCoherenceSpace ≃ₜ Spaces.WilanskyUltrafilterSpace.Space where
  toFun := id
  invFun := id
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_def.2 fun _ h ↦ h
  continuous_invFun := continuous_def.2 fun _ h ↦ h

private def wWin (b : Label) (S : Set ℕ) : Set Spaces.WilanskyUltrafilterSpace.Space :=
  insert (tip b) (nat '' S)

private theorem tip_mem_wWin {b c : Label} {S : Set ℕ} : tip c ∈ wWin b S ↔ c = b := by
  simp [wWin, tip, nat]

private theorem nat_mem_wWin {b : Label} {S : Set ℕ} {n : ℕ} : nat n ∈ wWin b S ↔ n ∈ S := by
  simp [wWin, tip, nat]

private theorem isOpen_wWin (b : Label) {S : Set ℕ} (hS : S ∈ traceFilter b) :
    IsOpen (wWin b S) := by
  intro c hc
  obtain rfl := tip_mem_wWin.1 hc
  simpa only [show nat ⁻¹' wWin c S = S from Set.ext fun _ ↦ nat_mem_wWin] using hS

private theorem isOpen_nat_singleton (n : ℕ) :
    IsOpen ({nat n} : Set Spaces.WilanskyUltrafilterSpace.Space) := fun _ hl ↦
  (Sum.inr_ne_inl (mem_singleton_iff.1 hl)).elim

private theorem exists_free_ultrafilter : Nonempty Free := by
  have hne : NeBot (cofinite : Filter ℕ) := cofinite_neBot
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cofinite : Filter ℕ)
  exact ⟨⟨u, hu⟩⟩

private theorem isCompact_wWin_none :
    IsCompact (wWin none univ) := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (tip_mem_wWin.2 rfl))
  have hmiss : (nat ⁻¹' U i₀)ᶜ.Finite := mem_cofinite.1 (hUo i₀ none hi₀)
  have hrem : (wWin none univ \ U i₀).Finite := by
    have hsub : wWin none univ \ U i₀ ⊆ nat '' (nat ⁻¹' U i₀)ᶜ := by
      rintro x ⟨hx, hxn⟩
      rcases hx with rfl | ⟨n, -, rfl⟩
      · exact (hxn hi₀).elim
      · exact ⟨n, hxn, rfl⟩
    exact (hmiss.image nat).subset hsub
  classical
  have hrem_cov : ∀ x ∈ wWin none univ \ U i₀, ∃ i, x ∈ U i :=
    fun x hx ↦ mem_iUnion.1 (hcov hx.1)
  choose f hf using hrem_cov
  let s : Finset ι := insert i₀
    (hrem.toFinset.attach.image fun x ↦ f x.val (hrem.mem_toFinset.1 x.property))
  refine ⟨s, fun x hx ↦ ?_⟩
  by_cases hxi : x ∈ U i₀
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hxi⟩
  · have hxrem : x ∈ wWin none univ \ U i₀ := ⟨hx, hxi⟩
    refine mem_iUnion₂.2 ⟨f x hxrem, Finset.mem_insert_of_mem ?_, hf x hxrem⟩
    exact Finset.mem_image.2
      ⟨⟨x, hrem.mem_toFinset.2 hxrem⟩, Finset.mem_attach _ _, rfl⟩

/-- `WilanskyUltrafilterSpace.Space` is coherent. -/
theorem wilanskyUltrafilter_coherent : CoherentSpace Spaces.WilanskyUltrafilterSpace.Space :=
  (Homeomorph.coherentSpace_iff wilanskyHomeomorph).1 coherentSpace_wilanskyCoherence

/-- `WilanskyUltrafilterSpace.Space` has countable tightness. -/
theorem wilanskyUltrafilter_countablyTight :
    CountablyTightSpace Spaces.WilanskyUltrafilterSpace.Space := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.2 hxA, countable_singleton x, subset_closure (mem_singleton x)⟩
  · cases x with
    | inl n =>
      exfalso
      obtain ⟨y, hy1, hyA⟩ := mem_closure_iff.1 hx {nat n} (isOpen_nat_singleton n) rfl
      exact hxA (show nat n ∈ A from mem_singleton_iff.1 hy1 ▸ hyA)
    | inr l =>
      refine ⟨A ∩ range nat, inter_subset_left, (countable_range nat).mono inter_subset_right, ?_⟩
      rw [mem_closure_iff]
      intro U hUo hlU
      obtain ⟨y, ⟨hyU, hyW⟩, hyA⟩ := mem_closure_iff.1 hx (U ∩ wWin l univ)
        (hUo.inter (isOpen_wWin l univ_mem)) ⟨hlU, tip_mem_wWin.2 rfl⟩
      rcases hyW with rfl | ⟨n, -, rfl⟩
      · exact (hxA hyA).elim
      · exact ⟨nat n, hyU, hyA, ⟨n, rfl⟩⟩

/-- `WilanskyUltrafilterSpace.Space` is countably metacompact. -/
theorem wilanskyUltrafilter_countablyMetacompact :
    CountablyMetacompactSpace Spaces.WilanskyUltrafilterSpace.Space := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  have hUne : U.Nonempty := by
    obtain ⟨u, hu, _⟩ := mem_sUnion.1 (hU ▸ mem_univ (nat 0))
    exact ⟨u, hu⟩
  obtain ⟨e, he⟩ := hUc.exists_eq_range hUne
  have hcov : ∀ x : Spaces.WilanskyUltrafilterSpace.Space, ∃ n : ℕ, x ∈ e n := fun x ↦ by
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hU ▸ mem_univ x)
    rw [he] at hu
    obtain ⟨n, rfl⟩ := hu
    exact ⟨n, hxu⟩
  let idx : Label → ℕ := fun l ↦ Nat.find (hcov (tip l))
  let W : ℕ → Set Spaces.WilanskyUltrafilterSpace.Space := fun n ↦
    (e n ∩ (nat '' Ici n)) ∪ {x | ∃ l : Label, idx l = n ∧ x = tip l}
  let V : Set (Set Spaces.WilanskyUltrafilterSpace.Space) :=
    range W ∪ range (fun k : ℕ ↦ ({nat k} : Set Spaces.WilanskyUltrafilterSpace.Space))
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro _ (⟨n, rfl⟩ | ⟨k, rfl⟩)
    · intro l hl
      have hidx : idx l = n := by
        rcases hl with ⟨_, k, _, hk⟩ | ⟨l', hl', heq⟩
        · exact (Sum.inl_ne_inr hk).elim
        · have hll : l = l' := Sum.inr.inj heq
          exact hll ▸ hl'
      have hlen : tip l ∈ e n := hidx ▸ Nat.find_spec (hcov (tip l))
      have heUo : IsOpen (e n) := hUo (e n) (he ▸ mem_range_self n)
      have hmem1 : nat ⁻¹' (e n) ∈ traceFilter l := heUo l hlen
      have hmem2 : Ici n ∈ traceFilter l := by
        have hle : traceFilter l ≤ cofinite := by
          cases l with | none => exact le_rfl | some p => exact p.1.property
        exact hle ((finite_Iio n).subset fun k hk ↦ by simpa using hk)
      refine mem_of_superset (inter_mem hmem1 hmem2) fun k ⟨hk1, hk2⟩ ↦ ?_
      exact Or.inl ⟨hk1, k, hk2, rfl⟩
    · exact isOpen_nat_singleton k
  · refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | inl k =>
      exact mem_sUnion.2 ⟨{nat k}, Or.inr ⟨k, rfl⟩, mem_singleton _⟩
    | inr l =>
      exact mem_sUnion.2 ⟨W (idx l), Or.inl ⟨idx l, rfl⟩, Or.inr ⟨l, rfl, rfl⟩⟩
  · intro x
    cases x with
    | inl k =>
      have hsub : {v : V | nat k ∈ (v : Set Spaces.WilanskyUltrafilterSpace.Space)} ⊆
          Subtype.val ⁻¹' (W '' (Iic k) ∪ { {nat k} }) := by
        rintro ⟨v, (⟨n, rfl⟩ | ⟨m, rfl⟩)⟩ hkv
        · rcases hkv with ⟨_, j, hj, hjk⟩ | ⟨l, _, hlk⟩
          · have hkj : j = k := Sum.inl.inj hjk
            subst hkj
            exact Or.inl ⟨n, hj, rfl⟩
          · exact (Sum.inl_ne_inr hlk).elim
        · have hkm : k = m := Sum.inl.inj (mem_singleton_iff.1 hkv)
          subst hkm
          exact Or.inr rfl
      refine (((finite_Iic k).image W).union (finite_singleton _)).preimage
        Subtype.val_injective.injOn |>.subset hsub
    | inr l =>
      have hsub : {v : V | tip l ∈ (v : Set Spaces.WilanskyUltrafilterSpace.Space)} ⊆
          Subtype.val ⁻¹' {W (idx l)} := by
        rintro ⟨v, (⟨n, rfl⟩ | ⟨m, rfl⟩)⟩ hlv
        · rcases hlv with ⟨_, j, _, hj⟩ | ⟨l', hl', heq⟩
          · exact (Sum.inl_ne_inr hj).elim
          · have hll : l = l' := Sum.inr.inj heq
            subst hll
            exact mem_singleton_iff.2 (congrArg W hl'.symm)
        · exact (Sum.inr_ne_inl (mem_singleton_iff.1 hlv)).elim
      exact ((finite_singleton _).preimage Subtype.val_injective.injOn).subset hsub
  · rintro _ (⟨n, rfl⟩ | ⟨k, rfl⟩)
    · refine ⟨e n, he ▸ mem_range_self n, ?_⟩
      rintro x (⟨hx, _⟩ | ⟨l, rfl, rfl⟩)
      · exact hx
      · exact Nat.find_spec (hcov (tip l))
    · obtain ⟨n, hn⟩ := hcov (nat k)
      exact ⟨e n, he ▸ mem_range_self n, singleton_subset_iff.2 hn⟩

/-- `WilanskyUltrafilterSpace.Space` is not countably paracompact. -/
theorem wilanskyUltrafilter_not_countablyParacompact :
    ¬ CountablyParacompactSpace Spaces.WilanskyUltrafilterSpace.Space := by
  intro hcp
  obtain ⟨u⟩ := exists_free_ultrafilter
  let U : ℕ → Set Spaces.WilanskyUltrafilterSpace.Space
    | 0 => (range (fun k : ℕ ↦ tip (some (u, k + 1))))ᶜ
    | k + 1 => wWin (some (u, k + 1)) univ
  have hUo : ∀ n, IsOpen (U n) := by
    intro n
    cases n with
    | zero =>
      intro l _
      have hpre : nat ⁻¹' (range (fun k : ℕ ↦ tip (some (u, k + 1))))ᶜ = univ := by
        ext m; simp [nat, tip]
      rw [hpre]
      exact univ_mem
    | succ k => exact isOpen_wWin _ univ_mem
  have hcov : ⋃₀ range U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range (fun k : ℕ ↦ tip (some (u, k + 1)))
    · obtain ⟨k, rfl⟩ := hx
      exact mem_sUnion.2 ⟨U (k + 1), ⟨k + 1, rfl⟩, tip_mem_wWin.2 rfl⟩
    · exact mem_sUnion.2 ⟨U 0, ⟨0, rfl⟩, hx⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := hcp.locallyFinite_refinement (range U)
    (countable_range U) (by rintro _ ⟨n, rfl⟩; exact hUo n) hcov
  have hpick : ∀ k : ℕ, ∃ v : V,
      tip (some (u, k + 1)) ∈ (v : Set Spaces.WilanskyUltrafilterSpace.Space) :=
    fun k ↦ by
      obtain ⟨v, hvV, hv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ (tip (some (u, k + 1))))
      exact ⟨⟨v, hvV⟩, hv⟩
  choose v hv using hpick
  have hv_inj : Injective v := by
    intro j k hjk
    obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hVref (v j).val (v j).property
    have hj : tip (some (u, j + 1)) ∈ U n := hsub (hv j)
    have hk : tip (some (u, k + 1)) ∈ U n := hsub (hjk ▸ hv k)
    cases n with
    | zero => exact (hj ⟨j, rfl⟩).elim
    | succ m =>
      have h1 := tip_mem_wWin.1 hj
      have h2 := tip_mem_wWin.1 hk
      have h3 : j + 1 = k + 1 := congrArg Prod.snd (Option.some.inj (h1.trans h2.symm))
      omega
  obtain ⟨N, hNnhds, hNfin⟩ := hVlf (tip (some (u, 0)))
  obtain ⟨W, hWN, hWo, hW0⟩ := mem_nhds_iff.1 hNnhds
  have hW_u : nat ⁻¹' W ∈ u.val := hWo (some (u, 0)) hW0
  have hall : ∀ k : ℕ, ((v k : Set Spaces.WilanskyUltrafilterSpace.Space) ∩ N).Nonempty := by
    intro k
    have hvk_u : nat ⁻¹' (v k : Set Spaces.WilanskyUltrafilterSpace.Space) ∈ u.val :=
      hVo (v k).val (v k).property (some (u, k + 1)) (hv k)
    obtain ⟨m, hm1, hm2⟩ := u.val.nonempty_of_mem (u.val.inter_mem hvk_u hW_u)
    exact ⟨nat m, hm1, hWN hm2⟩
  have hinf : (range v).Infinite := infinite_range_of_injective hv_inj
  exact hinf (hNfin.subset fun w hw ↦ by obtain ⟨k, rfl⟩ := hw; exact hall k)

/-- `WilanskyUltrafilterSpace.Space` is not metacompact. -/
theorem wilanskyUltrafilter_not_metacompact :
    ¬ MetacompactSpace Spaces.WilanskyUltrafilterSpace.Space := by
  intro hm
  let U : Set (Set Spaces.WilanskyUltrafilterSpace.Space) := range (fun l : Label ↦ wWin l univ)
  have hUo : ∀ u ∈ U, IsOpen u := by
    rintro _ ⟨l, rfl⟩; exact isOpen_wWin l univ_mem
  have hcov : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | inl n => exact mem_sUnion.2 ⟨wWin none univ, ⟨none, rfl⟩, nat_mem_wWin.2 trivial⟩
    | inr l => exact mem_sUnion.2 ⟨wWin l univ, ⟨l, rfl⟩, tip_mem_wWin.2 rfl⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := hm.pointFinite_refinement U hUo hcov
  have hpick : ∀ l : Label, ∃ v : V,
      tip l ∈ (v : Set Spaces.WilanskyUltrafilterSpace.Space) := fun l ↦ by
    obtain ⟨v, hvV, hv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ (tip l))
    exact ⟨⟨v, hvV⟩, hv⟩
  choose v hv using hpick
  have hv_inj : Injective v := by
    intro l₁ l₂ h
    obtain ⟨_, ⟨l, rfl⟩, hsub⟩ := hVref (v l₁).val (v l₁).property
    have h1 := tip_mem_wWin.1 (hsub (hv l₁))
    have h2 := tip_mem_wWin.1 (hsub (h ▸ hv l₂))
    exact h1.trans h2.symm
  have hv_nat : ∀ l : Label, ∃ n : ℕ,
      nat n ∈ (v l : Set Spaces.WilanskyUltrafilterSpace.Space) := fun l ↦ by
    have hmem : nat ⁻¹' (v l : Set Spaces.WilanskyUltrafilterSpace.Space) ∈ traceFilter l :=
      hVo (v l).val (v l).property l (hv l)
    have hne : NeBot (traceFilter l) := by
      cases l with
      | none => exact cofinite_neBot
      | some p => exact p.1.val.neBot
    exact hne.nonempty_of_mem hmem
  have hVsub : range v ⊆ ⋃ n : ℕ,
      {w : V | nat n ∈ (w : Set Spaces.WilanskyUltrafilterSpace.Space)} := by
    rintro _ ⟨l, rfl⟩
    obtain ⟨n, hn⟩ := hv_nat l
    exact mem_iUnion.2 ⟨n, hn⟩
  have hrc : (range v).Countable :=
    (countable_iUnion fun n ↦ (hVpf (nat n)).countable).mono hVsub
  have hLabel_c : Countable Label :=
    countable_univ_iff.1 ((hrc.preimage hv_inj).mono fun _ _ ↦ mem_range_self _)
  have : Countable Spaces.WilanskyUltrafilterSpace.Space := inferInstance
  exact DispersionCardinality.wilansky_not_le
    (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_le_continuum)

/-- `WilanskyUltrafilterSpace.Space` is not extremally disconnected. -/
theorem wilanskyUltrafilter_not_extremallyDisconnected :
    ¬ ExtremallyDisconnected Spaces.WilanskyUltrafilterSpace.Space := by
  intro hed
  let A : Set Spaces.WilanskyUltrafilterSpace.Space := nat '' {n : ℕ | Even n}
  have hAo : IsOpen A := fun _ hl ↦ by
    obtain ⟨n, _, hn⟩ := hl
    exact (Sum.inl_ne_inr hn).elim
  have hcl_open : IsOpen (closure A) := hed.open_closure A hAo
  have hnone : tip none ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hU
    have hfin : (nat ⁻¹' U)ᶜ.Finite := mem_cofinite.1 (hUo none hU)
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine ⟨nat (2 * (N + 1)), ?_, ⟨2 * (N + 1), ⟨N + 1, by ring⟩, rfl⟩⟩
    by_contra hnot
    have hle : 2 * (N + 1) ≤ N := hN hnot
    omega
  have hcof : (nat ⁻¹' closure A)ᶜ.Finite := mem_cofinite.1 (hcl_open none hnone)
  obtain ⟨N, hN⟩ := hcof.bddAbove
  have hodd : nat (2 * N + 1) ∈ closure A := by
    by_contra hnot
    have hle : 2 * N + 1 ≤ N := hN hnot
    omega
  obtain ⟨y, hy1, ⟨k, hk, hy2⟩⟩ :=
    mem_closure_iff.1 hodd {nat (2 * N + 1)} (isOpen_nat_singleton _) rfl
  have heq : k = 2 * N + 1 := Sum.inl.inj (hy2.trans (mem_singleton_iff.1 hy1))
  obtain ⟨m, hm⟩ := hk
  omega

/-- `WilanskyUltrafilterSpace.Space` is not a KC space. -/
theorem wilanskyUltrafilter_not_kcSpace : ¬ KCSpace Spaces.WilanskyUltrafilterSpace.Space := by
  intro hkc
  have hcl : IsClosed (wWin none univ) := hkc.isClosed_of_isCompact _ isCompact_wWin_none
  obtain ⟨u⟩ := exists_free_ultrafilter
  have hmem : tip (some (u, 0)) ∉ wWin none univ := fun h ↦ by
    have := tip_mem_wWin.1 h
    cases this
  have hu : nat ⁻¹' (wWin none univ)ᶜ ∈ u.val := hcl.isOpen_compl (some (u, 0)) hmem
  have hemp : nat ⁻¹' (wWin none univ)ᶜ = ∅ := by
    ext n; simp [nat_mem_wWin]
  rw [hemp] at hu
  exact u.val.empty_notMem hu

/-- `WilanskyUltrafilterSpace.Space` is not locally relatively compact. -/
theorem wilanskyUltrafilter_not_locallyRelativelyCompact :
    ¬ LocallyRelativelyCompactSpace Spaces.WilanskyUltrafilterSpace.Space := by
  intro h
  obtain ⟨u⟩ := exists_free_ultrafilter
  obtain ⟨U, hUo, hU0, hK⟩ := h.exists_isOpen_isCompact_closure (tip (some (u, 0)))
  have hU_u : nat ⁻¹' U ∈ u.val := hUo (some (u, 0)) hU0
  have hall : ∀ n : ℕ, tip (some (u, n)) ∈ closure U := fun n ↦ by
    rw [mem_closure_iff]
    intro V hVo hVn
    have hV_u : nat ⁻¹' V ∈ u.val := hVo (some (u, n)) hVn
    obtain ⟨m, hmV, hmU⟩ := u.val.nonempty_of_mem (u.val.inter_mem hV_u hU_u)
    exact ⟨nat m, hmV, hmU⟩
  have hcov : closure U ⊆ ⋃ l : Label, wWin l univ := by
    rintro (n | l) _
    · exact mem_iUnion.2 ⟨none, nat_mem_wWin.2 trivial⟩
    · exact mem_iUnion.2 ⟨l, tip_mem_wWin.2 rfl⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover _ (fun l ↦ isOpen_wWin l univ_mem) hcov
  have hf : (range (fun n : ℕ ↦ (some (u, n) : Label))).Finite := s.finite_toSet.subset (by
    rintro _ ⟨n, rfl⟩
    obtain ⟨l, hls, hwl⟩ := mem_iUnion₂.1 (hs (hall n))
    have hl : some (u, n) = l := tip_mem_wWin.1 hwl
    change some (u, n) ∈ (s : Set Label)
    exact hl ▸ hls)
  exact (infinite_range_of_injective (f := fun n : ℕ ↦ (some (u, n) : Label))
    (fun _ _ hnm ↦ by simpa using hnm)) hf

/-- `WilanskyUltrafilterSpace.Space` is pseudocompact. -/
theorem wilanskyUltrafilter_pseudocompact :
    PseudocompactSpace Spaces.WilanskyUltrafilterSpace.Space := by
  refine ⟨fun f ↦ ?_⟩
  have hnat : Tendsto nat atTop (𝓝 (tip none)) := by
    rw [tendsto_nhds]
    intro V hVo hV
    rw [← Nat.cofinite_eq_atTop]
    exact hVo none hV
  have hf_tend : Tendsto (fun n ↦ f (nat n)) atTop (𝓝 (f (tip none))) :=
    (f.continuous.tendsto _).comp hnat
  obtain ⟨M, hM⟩ := (hf_tend.isCompact_insert_range).isBounded.subset_closedBall (0 : ℝ)
  have hrange_le : ∀ n : ℕ, f (nat n) ∈ Icc (-M) M := fun n ↦ by
    have h1 : f (nat n) ∈ Metric.closedBall (0 : ℝ) M := hM (Or.inr ⟨n, rfl⟩)
    rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_le] at h1
    exact h1
  have hdense : Dense (range nat) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    cases x with
    | inl n => exact ⟨nat n, hxU, n, rfl⟩
    | inr l =>
      have hne : NeBot (traceFilter l) := by
        cases l with | none => exact cofinite_neBot | some p => exact p.1.val.neBot
      obtain ⟨n, hn⟩ := hne.nonempty_of_mem (hUo l hxU)
      exact ⟨nat n, hn, n, rfl⟩
  have hcl : IsClosed (f ⁻¹' Icc (-M) M) := isClosed_Icc.preimage f.continuous
  have hsub : range nat ⊆ f ⁻¹' Icc (-M) M := by
    rintro _ ⟨n, rfl⟩; exact hrange_le n
  have hall : ∀ x, f x ∈ Icc (-M) M := fun x ↦ by
    have : (univ : Set Spaces.WilanskyUltrafilterSpace.Space) ⊆ f ⁻¹' Icc (-M) M :=
      hdense.closure_eq ▸ closure_minimal hsub hcl
    exact this (mem_univ x)
  exact ⟨⟨M, by rintro _ ⟨x, rfl⟩; exact (hall x).2⟩,
    ⟨-M, by rintro _ ⟨x, rfl⟩; exact (hall x).1⟩⟩

/-- `WilanskyUltrafilterSpace.Space` is scattered. -/
theorem wilanskyUltrafilter_scattered :
    ScatteredSpace Spaces.WilanskyUltrafilterSpace.Space where
  eq_empty_of_preperfect s hs := by
    by_contra hne
    obtain ⟨x, hxs⟩ := Set.ne_empty_iff_nonempty.1 hne
    have hno_nat : ∀ n : ℕ, nat n ∉ s := fun n hn ↦ by
      have hacc := accPt_iff_nhds.1 (hs (nat n) hn) {nat n}
        ((isOpen_nat_singleton n).mem_nhds (mem_singleton _))
      obtain ⟨y, ⟨hy1, _⟩, hyn⟩ := hacc
      exact hyn (mem_singleton_iff.1 hy1)
    cases x with
    | inl n => exact hno_nat n hxs
    | inr l =>
      have hacc := accPt_iff_nhds.1 (hs (tip l) hxs) (wWin l univ)
        ((isOpen_wWin l univ_mem).mem_nhds (tip_mem_wWin.2 rfl))
      obtain ⟨y, ⟨hyW, hys⟩, hyl⟩ := hacc
      rcases hyW with rfl | ⟨n, -, rfl⟩
      · exact hyl rfl
      · exact hno_nat n hys

/-- `WilanskyUltrafilterSpace.Space` is not semiregular. -/
theorem wilanskyUltrafilter_not_semiregular :
    ¬ SemiregularSpace Spaces.WilanskyUltrafilterSpace.Space := by
  intro hsr
  obtain ⟨u⟩ := exists_free_ultrafilter
  obtain ⟨V, hVreg, hVnone, hVsub⟩ :=
    hsr.isTopologicalBasis.exists_subset_of_mem_open (tip_mem_wWin.2 rfl)
      (isOpen_wWin none univ_mem)
  have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
  have hVcof : nat ⁻¹' V ∈ cofinite := hVo none hVnone
  have hcl_all : ∀ l : Label, tip l ∈ closure V := fun l ↦ by
    rw [mem_closure_iff]
    intro W hWo hlW
    have hle : traceFilter l ≤ cofinite := by
      cases l with | none => exact le_rfl | some p => exact p.1.property
    have hne : NeBot (traceFilter l) := by
      cases l with | none => exact cofinite_neBot | some p => exact p.1.val.neBot
    obtain ⟨n, hnW, hnV⟩ := hne.nonempty_of_mem (inter_mem (hWo l hlW) (hle hVcof))
    exact ⟨nat n, hnW, hnV⟩
  have hcl_open : IsOpen (closure V) := by
    intro l _
    have hle : traceFilter l ≤ cofinite := by
      cases l with | none => exact le_rfl | some p => exact p.1.property
    exact mem_of_superset (hle hVcof) (preimage_mono subset_closure)
  have hmemV : tip (some (u, 0)) ∈ V := by
    rw [← hVreg, hcl_open.interior_eq]
    exact hcl_all (some (u, 0))
  have hcontra := tip_mem_wWin.1 (hVsub hmemV)
  cases hcontra

/-- `WilanskyUltrafilterSpace.Space` is not sequentially discrete. -/
theorem wilanskyUltrafilter_not_sequentiallyDiscrete :
    ¬ SequentiallyDiscreteSpace Spaces.WilanskyUltrafilterSpace.Space := by
  intro hsd
  have hnat : Tendsto nat atTop (𝓝 (tip none)) := by
    rw [tendsto_nhds]
    intro V hVo hV
    rw [← Nat.cofinite_eq_atTop]
    exact hVo none hV
  obtain ⟨n, hn⟩ := (hsd.eventually_eq_of_tendsto nat (tip none) hnat).exists
  exact Sum.inl_ne_inr hn

/-- `WilanskyUltrafilterSpace.Space` is weakly locally compact. -/
theorem wilanskyUltrafilter_weaklyLocallyCompact :
    WeaklyLocallyCompactSpace Spaces.WilanskyUltrafilterSpace.Space where
  exists_compact_mem_nhds x := by
    cases x with
    | inl n =>
      exact ⟨{nat n}, isCompact_singleton, (isOpen_nat_singleton n).mem_nhds (mem_singleton _)⟩
    | inr l =>
      refine ⟨insert (tip l) (wWin none univ), isCompact_wWin_none.insert (tip l), ?_⟩
      refine Filter.mem_of_superset ((isOpen_wWin l univ_mem).mem_nhds (tip_mem_wWin.2 rfl)) ?_
      rintro y (rfl | ⟨n, -, rfl⟩)
      · exact mem_insert _ _
      · exact mem_insert_of_mem _ (nat_mem_wWin.2 trivial)

/-! ### Transfers to `WilanskyCoherenceSpace` via `wilanskyHomeomorph` -/

/-- `WilanskyCoherenceSpace` has cardinality at most `2 ^ 𝔠`. -/
theorem wilanskyCoherence_cardinality_le : #WilanskyCoherenceSpace ≤ 2 ^ 𝔠 :=
  (Cardinal.mk_congr wilanskyHomeomorph.toEquiv) ▸ DispersionCardinality.wilansky_le

/-- `WilanskyCoherenceSpace` does not have cardinality `𝔠`. -/
theorem wilanskyCoherence_not_cardinality_c : ¬ (#WilanskyCoherenceSpace = 𝔠) := fun h ↦
  DispersionCardinality.wilansky_not_le
    ((Cardinal.mk_congr wilanskyHomeomorph.toEquiv).symm ▸ h.le)

/-- `WilanskyCoherenceSpace` does not have cardinality `< 𝔠`. -/
theorem wilanskyCoherence_not_cardinality_lt_c : ¬ (#WilanskyCoherenceSpace < 𝔠) := fun h ↦
  DispersionCardinality.wilansky_not_le
    ((Cardinal.mk_congr wilanskyHomeomorph.toEquiv).symm ▸ h.le)

/-- `WilanskyCoherenceSpace` is separable. -/
theorem wilanskyCoherence_separable : SeparableSpace WilanskyCoherenceSpace :=
  (Homeomorph.separableSpace_iff wilanskyHomeomorph).2 Spaces.WilanskyUltrafilterSpace.separable

/-- `WilanskyCoherenceSpace` has unique sequential limits. -/
theorem wilanskyCoherence_uniqueSequentialLimits :
    UniqueSequentialLimitsSpace WilanskyCoherenceSpace :=
  (Homeomorph.uniqueSequentialLimitsSpace_iff wilanskyHomeomorph).2
    Spaces.WilanskyUltrafilterSpace.unique

/-- `WilanskyCoherenceSpace` has countable tightness. -/
theorem wilanskyCoherence_countablyTight : CountablyTightSpace WilanskyCoherenceSpace :=
  (Homeomorph.countablyTightSpace_iff wilanskyHomeomorph).2 wilanskyUltrafilter_countablyTight

/-- `WilanskyCoherenceSpace` is countably metacompact. -/
theorem wilanskyCoherence_countablyMetacompact :
    CountablyMetacompactSpace WilanskyCoherenceSpace :=
  (Homeomorph.countablyMetacompactSpace_iff wilanskyHomeomorph).2
    wilanskyUltrafilter_countablyMetacompact

/-- `WilanskyCoherenceSpace` is not countably paracompact. -/
theorem wilanskyCoherence_not_countablyParacompact :
    ¬ CountablyParacompactSpace WilanskyCoherenceSpace := fun h ↦
  wilanskyUltrafilter_not_countablyParacompact
    ((Homeomorph.countablyParacompactSpace_iff wilanskyHomeomorph).1 h)

/-- `WilanskyCoherenceSpace` is not extremally disconnected. -/
theorem wilanskyCoherence_not_extremallyDisconnected :
    ¬ ExtremallyDisconnected WilanskyCoherenceSpace := fun h ↦
  wilanskyUltrafilter_not_extremallyDisconnected
    ((Homeomorph.extremallyDisconnected_iff wilanskyHomeomorph).1 h)

/-- `WilanskyCoherenceSpace` is not a KC space. -/
theorem wilanskyCoherence_not_kcSpace : ¬ KCSpace WilanskyCoherenceSpace := fun h ↦
  wilanskyUltrafilter_not_kcSpace ((Homeomorph.kcSpace_iff wilanskyHomeomorph).1 h)

/-- `WilanskyCoherenceSpace` is not locally relatively compact. -/
theorem wilanskyCoherence_not_locallyRelativelyCompact :
    ¬ LocallyRelativelyCompactSpace WilanskyCoherenceSpace := fun h ↦
  wilanskyUltrafilter_not_locallyRelativelyCompact
    ((Homeomorph.locallyRelativelyCompactSpace_iff wilanskyHomeomorph).1 h)

/-- `WilanskyCoherenceSpace` is not metacompact. -/
theorem wilanskyCoherence_not_metacompact : ¬ MetacompactSpace WilanskyCoherenceSpace := fun h ↦
  wilanskyUltrafilter_not_metacompact ((Homeomorph.metacompactSpace_iff wilanskyHomeomorph).1 h)

/-- `WilanskyCoherenceSpace` is pseudocompact. -/
theorem wilanskyCoherence_pseudocompact : PseudocompactSpace WilanskyCoherenceSpace :=
  (Homeomorph.pseudocompactSpace_iff wilanskyHomeomorph).2 wilanskyUltrafilter_pseudocompact

/-- `WilanskyCoherenceSpace` is scattered. -/
theorem wilanskyCoherence_scattered : ScatteredSpace WilanskyCoherenceSpace :=
  (Homeomorph.scatteredSpace_iff wilanskyHomeomorph).2 wilanskyUltrafilter_scattered

/-- `WilanskyCoherenceSpace` is not semiregular. -/
theorem wilanskyCoherence_not_semiregular : ¬ SemiregularSpace WilanskyCoherenceSpace := fun h ↦
  wilanskyUltrafilter_not_semiregular ((Homeomorph.semiregularSpace_iff wilanskyHomeomorph).1 h)

/-- `WilanskyCoherenceSpace` is not sequentially discrete. -/
theorem wilanskyCoherence_not_sequentiallyDiscrete :
    ¬ SequentiallyDiscreteSpace WilanskyCoherenceSpace := fun h ↦
  wilanskyUltrafilter_not_sequentiallyDiscrete
    ((Homeomorph.sequentiallyDiscreteSpace_iff wilanskyHomeomorph).1 h)

/-- `WilanskyCoherenceSpace` is weakly locally compact. -/
theorem wilanskyCoherence_weaklyLocallyCompact :
    WeaklyLocallyCompactSpace WilanskyCoherenceSpace :=
  (Homeomorph.weaklyLocallyCompactSpace_iff wilanskyHomeomorph).2
    wilanskyUltrafilter_weaklyLocallyCompact

end WilanskyClosures

/-! ## Section 4: Novák cofinite extension -/

section NovakCofiniteExtensionClosures

open Spaces.NovakCofiniteExtension

private theorem isClosedEmbedding_base_novak :
    IsClosedEmbedding (base (X := NovakSpace.Carrier)) := by
  have hcont : Continuous (base (X := NovakSpace.Carrier)) :=
    continuous_def.2 fun _ h ↦ h.1
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap hcont Sum.inl_injective fun s hs ↦ ?_
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun _ ↦ ?_⟩
  · rw [preimage_compl,
      preimage_image_eq _ (show Injective (base (X := NovakSpace.Carrier)) from Sum.inl_injective)]
    exact hs.isOpen_compl
  · change (Sum.inr ⁻¹'
      ((Sum.inl : NovakSpace.Carrier → Spaces.NovakCofiniteExtension.Space) '' s)ᶜ)ᶜ.Finite
    rw [preimage_compl, compl_compl, preimage_inr_image_inl]
    exact finite_empty

private theorem continuous_extra_novak :
    Continuous (extra (X := NovakSpace.Carrier)) :=
  continuous_def.2 fun _ h ↦ _root_.CofiniteTopology.isOpen_iff.2 fun ⟨a, ha⟩ ↦ h.2 ⟨extra a, ha⟩

/-- Every nonempty open subset of `NovakCofiniteExtension.Space` is arc connected. -/
private theorem injectivelyPathConnectedSpace_of_isOpen
    {U : Set Spaces.NovakCofiniteExtension.Space}
    (hUo : IsOpen U) : InjectivelyPathConnectedSpace U := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hfin : (extra ⁻¹' U)ᶜ.Finite := hUo.2 ⟨x.val, x.property⟩
  let bad : Set ℝ :=
    (_root_.CofiniteTopology.of ⁻¹' (extra ⁻¹' U)ᶜ) ∪
      (_root_.CofiniteTopology.of ⁻¹' (extra ⁻¹' {x.val, y.val}))
  have hbad_fin : bad.Finite := by
    refine (hfin.preimage _root_.CofiniteTopology.of.injective.injOn).union ?_
    exact (((finite_singleton y.val).insert x.val).preimage Sum.inr_injective.injOn).preimage
      _root_.CofiniteTopology.of.injective.injOn
  obtain ⟨M, hM⟩ := hbad_fin.bddAbove.exists_ge 0
  let shift : ℝ → Spaces.NovakCofiniteExtension.Space := fun t ↦
    extra (_root_.CofiniteTopology.of (t + M + 1))
  have hshift_mem : ∀ t : ℝ, 0 < t → shift t ∈ U ∧ shift t ≠ x.val ∧ shift t ≠ y.val := by
    intro t ht
    have hnot : t + M + 1 ∉ bad := fun hmem ↦ by
      have hle := hM.2 _ hmem
      linarith
    have h1 : shift t ∈ U := by
      by_contra hnotU
      exact hnot (Or.inl hnotU)
    have h2 : shift t ≠ x.val := fun heq ↦ hnot (Or.inr (Or.inl heq))
    have h3 : shift t ≠ y.val := fun heq ↦ hnot (Or.inr (Or.inr heq))
    exact ⟨h1, h2, h3⟩
  let g : unitInterval → Spaces.NovakCofiniteExtension.Space := fun t ↦
    if (t : ℝ) = 0 then x.val else if (t : ℝ) = 1 then y.val else shift (t : ℝ)
  have hg_mem : ∀ t : unitInterval, g t ∈ U := fun t ↦ by
    dsimp [g]
    split_ifs with h0 h1
    · exact x.property
    · exact y.property
    · exact (hshift_mem t (lt_of_le_of_ne t.property.1 (Ne.symm h0))).1
  have hg_inj : Injective g := by
    intro s t hst
    dsimp [g] at hst
    split_ifs at hst with hs0 ht0 ht1 hs1 ht0' ht1' hs1' ht0''
    · exact Subtype.ext (hs0.trans ht0.symm)
    · exact (hxy (Subtype.ext hst)).elim
    · exact ((hshift_mem t (lt_of_le_of_ne t.property.1 (Ne.symm ht0))).2.1 hst.symm).elim
    · exact (hxy (Subtype.ext hst.symm)).elim
    · exact Subtype.ext (hs1.trans ht1'.symm)
    · exact ((hshift_mem t (lt_of_le_of_ne t.property.1 (Ne.symm ht0'))).2.2 hst.symm).elim
    · exact ((hshift_mem s (lt_of_le_of_ne s.property.1 (Ne.symm hs0))).2.1 hst).elim
    · exact ((hshift_mem s (lt_of_le_of_ne s.property.1 (Ne.symm hs0))).2.2 hst).elim
    · have h1 := _root_.CofiniteTopology.of.injective (Sum.inr.inj hst)
      exact Subtype.ext (by linarith)
  have hg_cont : Continuous g := by
    rw [continuous_def]
    intro W hWo
    by_cases hWne : W.Nonempty
    · have hWfin : (extra ⁻¹' W)ᶜ.Finite := hWo.2 hWne
      have hpre_fin : (g ⁻¹' W)ᶜ.Finite := by
        have hsub : (g ⁻¹' W)ᶜ ⊆ {(0 : unitInterval), 1} ∪
            (fun t : unitInterval ↦ _root_.CofiniteTopology.of ((t : ℝ) + M + 1)) ⁻¹'
              (extra ⁻¹' W)ᶜ := by
          intro t ht
          by_cases h0 : (t : ℝ) = 0
          · exact Or.inl (Or.inl (Subtype.ext h0))
          · by_cases h1 : (t : ℝ) = 1
            · exact Or.inl (Or.inr (Subtype.ext h1))
            · right
              change shift (t : ℝ) ∉ W
              intro hmem
              exact ht (by simp only [mem_preimage, g, h0, h1, ↓reduceIte]; exact hmem)
        have hinj : Injective
            (fun t : unitInterval ↦ _root_.CofiniteTopology.of ((t : ℝ) + M + 1)) := by
          intro s t h
          have := _root_.CofiniteTopology.of.injective h
          exact Subtype.ext (by linarith)
        exact (((finite_singleton (1 : unitInterval)).insert (0 : unitInterval)).union
          (hWfin.preimage hinj.injOn)).subset hsub
      exact hpre_fin.isClosed.isOpen_compl |> fun h ↦ by simpa using h
    · rw [Set.not_nonempty_iff_eq_empty.1 hWne, preimage_empty]
      exact isOpen_empty
  refine ⟨{ toFun := fun t ↦ ⟨g t, hg_mem t⟩
            continuous_toFun := hg_cont.subtype_mk hg_mem
            source' := Subtype.ext (by simp [g])
            target' := Subtype.ext (by simp [g]) },
    fun s t h ↦ hg_inj (congrArg Subtype.val h)⟩

/-- `NovakCofiniteExtension.Space` is arc connected. -/
theorem novakCofiniteExtension_injectivelyPathConnected :
    InjectivelyPathConnectedSpace Spaces.NovakCofiniteExtension.Space := by
  have : InjectivelyPathConnectedSpace (univ : Set Spaces.NovakCofiniteExtension.Space) :=
    injectivelyPathConnectedSpace_of_isOpen isOpen_univ
  exact injectivelyPathConnectedSpace_of_homeomorph
    (Homeomorph.Set.univ Spaces.NovakCofiniteExtension.Space) inferInstance

/-- `NovakCofiniteExtension.Space` is locally arc connected. -/
theorem novakCofiniteExtension_locallyInjectivelyPathConnected :
    LocallyInjectivelyPathConnectedSpace Spaces.NovakCofiniteExtension.Space where
  exists_open _ U hUo hxU := ⟨U, hUo, hxU, Subset.rfl, injectivelyPathConnectedSpace_of_isOpen hUo⟩

/-- `NovakCofiniteExtension.Space` has cardinality at most `2 ^ 𝔠`. -/
theorem novakCofiniteExtension_cardinality_le :
    #Spaces.NovakCofiniteExtension.Space ≤ 2 ^ 𝔠 := by
  change #(NovakSpace.Carrier ⊕ Spaces.NovakCofiniteExtension.A) ≤ 2 ^ 𝔠
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id]
  have h1 : #NovakSpace.Carrier ≤ 2 ^ 𝔠 := NovakSpace.cardinalityAtMostTwoToContinuum
  have h2 : #Spaces.NovakCofiniteExtension.A ≤ 2 ^ 𝔠 := by
    have : #Spaces.NovakCofiniteExtension.A = 𝔠 := by
      rw [Cardinal.mk_congr _root_.CofiniteTopology.of.symm, Cardinal.mk_real]
    rw [this]
    exact (Cardinal.cantor 𝔠).le
  exact (add_le_add h1 h2).trans (by
    rw [Cardinal.add_eq_self (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)])

/-- `NovakCofiniteExtension.Space` does not have cardinality `𝔠`. -/
theorem novakCofiniteExtension_not_cardinality_c :
    ¬ (#Spaces.NovakCofiniteExtension.Space = 𝔠) := by
  intro h
  have hle : #NovakSpace.Carrier ≤ 𝔠 := h ▸ Cardinal.mk_le_of_injective Sum.inl_injective
  have hlt : 𝔠 < #NovakSpace.Carrier := by
    rw [NovakSpace.cardinal_carrier]
    exact Cardinal.cantor 𝔠
  exact not_lt_of_ge hle hlt

/-- `NovakCofiniteExtension.Space` is coherent. -/
theorem novakCofiniteExtension_coherent : CoherentSpace Spaces.NovakCofiniteExtension.Space where
  isCompact_inter K₁ K₂ hK₁ _ hK₂ _ := by
    have hb₁ : IsCompact (base ⁻¹' K₁ : Set NovakSpace.Carrier) :=
      isClosedEmbedding_base_novak.isProperMap.isCompact_preimage hK₁
    have hb₂ : IsCompact (base ⁻¹' K₂ : Set NovakSpace.Carrier) :=
      isClosedEmbedding_base_novak.isProperMap.isCompact_preimage hK₂
    have hb12 : IsCompact (base ⁻¹' (K₁ ∩ K₂) : Set NovakSpace.Carrier) :=
      hb₁.inter hb₂
    have he12 : IsCompact (extra ⁻¹' (K₁ ∩ K₂) : Set Spaces.NovakCofiniteExtension.A) :=
      NoetherianSpace.isCompact (extra ⁻¹' (K₁ ∩ K₂))
    have hcov : K₁ ∩ K₂ =
        (base '' (base ⁻¹' (K₁ ∩ K₂))) ∪ (extra '' (extra ⁻¹' (K₁ ∩ K₂))) := by
      ext z
      rcases z with x | a
      · constructor
        · intro h; exact Or.inl ⟨x, h, rfl⟩
        · rintro (⟨y, hy, hxy⟩ | ⟨y, _, hxy⟩)
          · exact (Sum.inl_injective hxy) ▸ hy
          · exact (Sum.inr_ne_inl hxy).elim
      · constructor
        · intro h; exact Or.inr ⟨a, h, rfl⟩
        · rintro (⟨y, _, hxy⟩ | ⟨y, hy, hxy⟩)
          · exact (Sum.inl_ne_inr hxy).elim
          · exact (Sum.inr_injective hxy) ▸ hy
    rw [hcov]
    exact (hb12.image isClosedEmbedding_base_novak.continuous).union
      (he12.image continuous_extra_novak)

/-- `NovakCofiniteExtension.Space` does not have countable tightness. -/
theorem novakCofiniteExtension_not_countablyTight :
    ¬ CountablyTightSpace Spaces.NovakCofiniteExtension.Space := fun _ ↦
  NovakSpace.not_countablyTightSpace
    (CorePowerTransfers.countablyTightSpace_of_isInducing isClosedEmbedding_base_novak.isInducing)

/-- `NovakCofiniteExtension.Space` does not have a countable dispersion set. -/
theorem novakCofiniteExtension_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet Spaces.NovakCofiniteExtension.Space := by
  intro h
  obtain ⟨D, hDc, hDt⟩ := h.exists_set
  let S : Set Spaces.NovakCofiniteExtension.Space := range extra \ D
  have hS_sub : S ⊆ Dᶜ := sdiff_subset_compl _ _
  have hS_pre : IsPreconnected S := by
    refine IsPreirreducible.isPreconnected fun U V hUo hVo hSU hSV ↦ ?_
    obtain ⟨x, hxS, hxU⟩ := hSU
    obtain ⟨y, hyS, hyV⟩ := hSV
    have hUfin : (extra ⁻¹' U)ᶜ.Finite := hUo.2 ⟨x, hxU⟩
    have hVfin : (extra ⁻¹' V)ᶜ.Finite := hVo.2 ⟨y, hyV⟩
    have hbad : ((extra ⁻¹' D) ∪ (extra ⁻¹' U)ᶜ ∪ (extra ⁻¹' V)ᶜ).Countable :=
      ((hDc.preimage Sum.inr_injective).union hUfin.countable).union hVfin.countable
    have hex : ∃ a : Spaces.NovakCofiniteExtension.A,
        a ∉ (extra ⁻¹' D) ∪ (extra ⁻¹' U)ᶜ ∪ (extra ⁻¹' V)ᶜ := by
      by_contra hall
      push Not at hall
      have hAc : Countable Spaces.NovakCofiniteExtension.A :=
        countable_univ_iff.1 (hbad.mono fun a _ ↦ hall a)
      have hrc : Countable ℝ :=
        (Equiv.countable_iff _root_.CofiniteTopology.of.symm).1 hAc
      exact not_lt_of_ge (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0) Cardinal.aleph0_lt_continuum
    obtain ⟨a, ha⟩ := hex
    simp only [mem_union, mem_preimage, mem_compl_iff, not_or, not_not] at ha
    exact ⟨extra a, ⟨⟨a, rfl⟩, ha.1.1⟩, ha.1.2, ha.2⟩
  have hS_unc : ¬ S.Countable := fun hSc ↦ by
    have hrc : Countable ℝ := by
      have h1 : (range (extra (X := NovakSpace.Carrier))).Countable :=
        (hSc.union hDc).mono fun z hz ↦ by
          by_cases hD : z ∈ D
          · exact Or.inr hD
          · exact Or.inl ⟨hz, hD⟩
      have hAc : Countable Spaces.NovakCofiniteExtension.A :=
        countable_univ_iff.1 ((h1.preimage Sum.inr_injective).mono fun _ _ ↦ mem_range_self _)
      exact (Equiv.countable_iff _root_.CofiniteTopology.of.symm).1 hAc
    exact not_lt_of_ge (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0) Cardinal.aleph0_lt_continuum
  have hS_nontriv : S.Nontrivial := by
    by_contra hsub
    exact hS_unc (Set.not_nontrivial_iff.1 hsub).countable
  obtain ⟨x, hxS, y, hyS, hxy⟩ := hS_nontriv
  exact hxy (hDt S hS_sub hS_pre hxS hyS)

/-- `NovakCofiniteExtension.Space` is of second category in itself. -/
theorem novakCofiniteExtension_secondCategory :
    ¬ IsMeagre (univ : Set Spaces.NovakCofiniteExtension.Space) := by
  intro hm
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm
  obtain ⟨S, hSnd, hSc, huniv⟩ := hm
  have hfin : ∀ s ∈ S, (extra ⁻¹' s).Finite := by
    intro s hs
    by_contra hinf
    have hinf' : (extra ⁻¹' s).Infinite := hinf
    have hdense : Dense s := by
      rw [dense_iff_inter_open]
      intro U hUo hUne
      have hUfin : (extra ⁻¹' U)ᶜ.Finite := hUo.2 hUne
      obtain ⟨a, ha⟩ := (hinf'.sdiff hUfin).nonempty
      exact ⟨extra a, by simpa using ha.2, ha.1⟩
    have hint : interior (closure s) = univ := by
      rw [hdense.closure_eq, interior_univ]
    have hemp : interior (closure s) = ∅ := hSnd s hs
    rw [hint] at hemp
    exact Set.univ_nonempty.ne_empty hemp
  have hAc : Countable Spaces.NovakCofiniteExtension.A := by
    have hsub : (univ : Set Spaces.NovakCofiniteExtension.A) ⊆ ⋃ s ∈ S, extra ⁻¹' s := by
      intro a _
      obtain ⟨s, hsS, has⟩ := mem_sUnion.1 (huniv (mem_univ (extra a)))
      exact mem_iUnion₂.2 ⟨s, hsS, has⟩
    exact countable_univ_iff.1 ((hSc.biUnion fun s hs ↦ (hfin s hs).countable).mono hsub)
  have hrc : Countable ℝ := (Equiv.countable_iff _root_.CofiniteTopology.of.symm).1 hAc
  exact not_lt_of_ge (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0) Cardinal.aleph0_lt_continuum

/-- `NovakCofiniteExtension.Space` is separable. -/
theorem novakCofiniteExtension_separable :
    SeparableSpace Spaces.NovakCofiniteExtension.Space := by
  refine ⟨⟨range (fun n : ℕ ↦ extra (_root_.CofiniteTopology.of (n : ℝ))),
    countable_range _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  have hUfin : (extra ⁻¹' U)ᶜ.Finite := hUo.2 hUne
  have hinf : (range (fun n : ℕ ↦ _root_.CofiniteTopology.of (n : ℝ))).Infinite :=
    infinite_range_of_injective (_root_.CofiniteTopology.of.injective.comp Nat.cast_injective)
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (hinf.sdiff hUfin).nonempty
  exact ⟨extra (_root_.CofiniteTopology.of (n : ℝ)), by simpa using hn, n, rfl⟩

/-- `NovakCofiniteExtension.Space` is not sequentially compact. -/
theorem novakCofiniteExtension_not_seqCompact :
    ¬ SeqCompactSpace Spaces.NovakCofiniteExtension.Space := by
  intro hsc
  apply NovakSpace.not_seqCompactSpace
  rw [← isSeqCompact_univ_iff]
  intro u _
  obtain ⟨y, _, φ, hφ, ht⟩ := isSeqCompact_univ (x := fun n ↦ base (u n)) (fun _ ↦ mem_univ _)
  have hy_mem : y ∈ range (base (X := NovakSpace.Carrier)) :=
    isClosedEmbedding_base_novak.isClosed_range.mem_of_tendsto ht
      (Eventually.of_forall fun n ↦ mem_range_self _)
  obtain ⟨x, rfl⟩ := hy_mem
  refine ⟨x, mem_univ x, φ, hφ, ?_⟩
  exact isClosedEmbedding_base_novak.isInducing.tendsto_nhds_iff.2
    (show Tendsto (base ∘ (u ∘ φ)) atTop (𝓝 (base x)) from ht)

/-- `NovakCofiniteExtension.Space` does not have unique sequential limits. -/
theorem novakCofiniteExtension_not_uniqueSequentialLimits :
    ¬ UniqueSequentialLimitsSpace Spaces.NovakCofiniteExtension.Space := by
  intro hus
  let u : ℕ → Spaces.NovakCofiniteExtension.Space :=
    fun n ↦ extra (_root_.CofiniteTopology.of (n : ℝ))
  have ht : ∀ z : Spaces.NovakCofiniteExtension.Space, Tendsto u atTop (𝓝 z) := fun z ↦ by
    rw [tendsto_nhds]
    intro U hUo hzU
    have hfin : (extra ⁻¹' U)ᶜ.Finite := hUo.2 ⟨z, hzU⟩
    have hpre : {n : ℕ | u n ∉ U}.Finite :=
      hfin.preimage (_root_.CofiniteTopology.of.injective.comp Nat.cast_injective).injOn
    obtain ⟨N, hN⟩ := hpre.bddAbove.exists_ge 0
    exact eventually_atTop.2 ⟨N + 1, fun n hn ↦ by
      by_contra hnot
      have hle := hN.2 _ hnot
      omega⟩
  have heq := hus.eq_of_tendsto (ht (extra (_root_.CofiniteTopology.of (0 : ℝ))))
    (ht (extra (_root_.CofiniteTopology.of (1 : ℝ))))
  have h01 : (0 : ℝ) = 1 := _root_.CofiniteTopology.of.injective (Sum.inr.inj heq)
  norm_num at h01

/-- `NovakCofiniteExtension.Space` is not weakly locally compact. -/
theorem novakCofiniteExtension_not_weaklyLocallyCompact :
    ¬ WeaklyLocallyCompactSpace Spaces.NovakCofiniteExtension.Space := by
  intro h
  apply NovakSpace.not_weaklyLocallyCompactSpace
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨K, hKcomp, hKnhds⟩ := h.exists_compact_mem_nhds (base x)
  exact ⟨base ⁻¹' K, isClosedEmbedding_base_novak.isProperMap.isCompact_preimage hKcomp,
    isClosedEmbedding_base_novak.continuous.continuousAt.preimage_mem_nhds hKnhds⟩

end NovakCofiniteExtensionClosures

end TopologyByExample.NewHelperBaseMainClosures

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.OpenProblemSpaceProperties
section _Consolidated_002

/-!
# Newly proved properties of canonical and operator-constructed spaces

Aggregator module re-exporting property proofs for canonical spaces and spaces constructed from
them via canonical operators (`TopologyByExample.Theorems.SpaceProperties.*`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblemSpaceProperties

/-- Mysior's space has finite Cantor–Bendixson rank. -/
theorem mysior_finiteCantorBendixsonRank : FiniteCantorBendixsonRankSpace Mysior :=
  TopologyByExample.SpaceProperties.MysiorCantorBendixson.finiteCantorBendixsonRankSpace

/-- The deleted Tychonoff plank is radial. -/
theorem deletedTychonoffPlank_radial : RadialSpace DeletedTychonoffPlank :=
  TopologyByExample.SpaceProperties.DeletedPlankRadial.radial_deletedPlank

/-- The arcless hereditarily decomposable continuum has a countable dispersion set. -/
theorem arclessDecomposableContinuum_hasCountableDispersionSet :
    HasCountableDispersionSet SineInsertionConstruction.Space :=
  TopologyByExample.SpaceProperties.ArclessDispersion.hasCountableDispersionSet

/-- The open long ray is homogeneous. -/
theorem openLongRay_homogeneous : HomogeneousSpace OpenLongRay :=
  TopologyByExample.SpaceProperties.OpenLongRayHomeo.homogeneous_openLongRay

/-- The open long ray has the homeomorphism fixed-point property. -/
theorem openLongRay_hfpp : HomeomorphismFixedPointProperty OpenLongRay :=
  TopologyByExample.SpaceProperties.OpenLongRayHomeo.hfpp_openLongRay

/-- The open long ray is not bihomogeneous. -/
theorem openLongRay_not_bihomogeneous : ¬ BihomogeneousSpace OpenLongRay :=
  TopologyByExample.SpaceProperties.OpenLongRayHomeo.not_bihomogeneous_openLongRay

/-- The countable power of the pseudo-arc is not weakly infinite-dimensional. -/
theorem countablePower_pseudoArc_not_weaklyInfiniteDimensional :
    ¬ WeaklyInfiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
  TopologyByExample.SpaceProperties.PseudoArcPowerDim.not_weaklyInfiniteDimensional

/-- The countable power of the cofinite topology on `ℕ` is not coherent. -/
theorem countablePower_cofiniteNat_not_coherent :
    ¬ CoherentSpace (ℕ → CofiniteTopology ℕ) :=
  TopologyByExample.SpaceProperties.CofinitePowerCoherent.not_coherentSpace

/-- The countable power of the Sorgenfrey line is not countably paracompact. -/
theorem countablePower_sorgenfreyLine_not_countablyParacompact :
    ¬ CountablyParacompactSpace (ℕ → SorgenfreyLine) := by
  intro h
  let e (p : SorgenfreyLine × SorgenfreyLine) (n : ℕ) := if n = 0 then p.1 else p.2
  let r (f : ℕ → SorgenfreyLine) := (f 0, f 1)
  have he : Continuous e := continuous_pi fun n ↦ by
    by_cases hn : n = 0
    · simpa [e, hn] using
        (continuous_fst : Continuous (Prod.fst : SorgenfreyLine × SorgenfreyLine → SorgenfreyLine))
    · simpa [e, hn] using
        (continuous_snd : Continuous (Prod.snd : SorgenfreyLine × SorgenfreyLine → SorgenfreyLine))
  have hr : Continuous r := (continuous_apply 0).prodMk (continuous_apply 1)
  have hleft : Function.LeftInverse r e := fun _ ↦ rfl
  exact SorgenfreyLine.not_countablyParacompactSpace_prod
    (hleft.isClosedEmbedding hr he).countablyParacompactSpace

/-- The countable power of the line with two origins is arc-connected. -/
theorem countablePower_lineTwoOrigins_injectivelyPathConnected :
    InjectivelyPathConnectedSpace (ℕ → LineWithOrigins Bool) :=
  TopologyByExample.SpaceProperties.LineTwoOriginsPowerArc.injectivelyPathConnectedSpace

/-- `ℕ × OnePoint ℕ` does not have a compact-open topological homeomorphism group. -/
theorem nat_prod_onePointNat_not_compactOpenHomeoGroup :
    ¬ CompactOpenHomeoGroup (ℕ × OnePoint ℕ) :=
  TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_compactOpenHomeoGroup

/-- `OnePoint ℕ ⊕ ℕ` does not have a compact-open topological homeomorphism group. -/
theorem onePointNat_sum_nat_not_compactOpenHomeoGroup :
    ¬ CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ) :=
  TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblemSpaceProperties

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.Orthocompactness
section _Consolidated_003

/-!
# Orthocompactness

A space is *orthocompact* if every open cover has an interior-preserving open refinement: the
intersection of any subfamily is open. A point-finite open family is interior-preserving, since a
nonempty intersection of its members involves only finitely many of them; so every metacompact
space is orthocompact (`TopologyByExample.orthocompact_of_metacompactSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

universe u

/-- A space `X` is *orthocompact* if every open cover has an open interior-preserving
refinement. -/
def Orthocompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : Set (Set X), (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = univ ∧
      ∀ 𝒲 ⊆ 𝒱, IsOpen (⋂₀ 𝒲)

/-- A point-finite family of open sets is interior-preserving. -/
theorem isOpen_sInter_of_pointFinite {X : Type u} [TopologicalSpace X] {𝒱 : Set (Set X)}
    (hopen : ∀ V ∈ 𝒱, IsOpen V) (hfin : ∀ x, {V ∈ 𝒱 | x ∈ V}.Finite) {𝒲 : Set (Set X)}
    (h𝒲 : 𝒲 ⊆ 𝒱) : IsOpen (⋂₀ 𝒲) := by
  rcases (⋂₀ 𝒲).eq_empty_or_nonempty with he | ⟨z, hz⟩
  · rw [he]; exact isOpen_empty
  exact ((hfin z).subset fun W hW ↦ ⟨h𝒲 hW, mem_sInter.1 hz W hW⟩).isOpen_sInter
    fun W hW ↦ hopen W (h𝒲 hW)

/-- Every metacompact space is orthocompact. -/
theorem orthocompact_of_metacompactSpace {X : Type u} [TopologicalSpace X]
    [MetacompactSpace X] : Orthocompact X := by
  intro 𝒰 h𝒰 hcov
  obtain ⟨𝒱, h𝒱, hfin⟩ := finite_refinement h𝒰 hcov
  exact ⟨𝒱, fun V hV ↦ ⟨h𝒱.isOpen V hV, h𝒱.refines V hV⟩, h𝒱.cover,
    fun 𝒲 h ↦ isOpen_sInter_of_pointFinite h𝒱.isOpen hfin h⟩

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PairDensity
section _Consolidated_004

/-!
# Density at most continuum under common constructions

An open embedding missing a single point preserves and reflects the density bound.
In particular the compact supercontinuum star has density above the continuum,
as its open part projects onto a larger discrete space. The upper sets of
the successor of the continuum give a Noetherian example with large density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

open Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

namespace SmallDensity

/-- A sum has density at most continuum precisely when both summands do. -/
theorem sum : density (X ⊕ Y) ≤ 𝔠 ↔ density X ≤ 𝔠 ∧ density Y ≤ 𝔠 := by
  rw [density_sum, max_le_iff]

/-- Project a dense set to the first factor. -/
theorem fst [Nonempty Y] (h : density (X × Y) ≤ 𝔠) : density X ≤ 𝔠 :=
  (density_le_of_continuous_surjective continuous_fst Prod.fst_surjective).trans h

/-- Project a dense set to the second factor. -/
theorem snd [Nonempty X] (h : density (X × Y) ≤ 𝔠) : density Y ≤ 𝔠 :=
  (density_le_of_continuous_surjective continuous_snd Prod.snd_surjective).trans h

/-- Forgetting the refinement gives a continuous surjection. -/
theorem cofiniteRefinement (h : density (CofiniteRefinement X) ≤ 𝔠) : density X ≤ 𝔠 :=
  (density_le_of_continuous_surjective CofiniteRefinement.continuous_val
    CofiniteRefinement.equiv.surjective).trans h

/-- A countable power has the same density bound as its base. -/
theorem countablePower : density (ℕ → X) ≤ 𝔠 ↔ density X ≤ 𝔠 := by
  constructor
  · intro h
    exact (density_le_of_continuous_surjective (continuous_apply 0)
      (fun x ↦ ⟨fun _ ↦ x, rfl⟩)).trans h
  · intro h
    obtain ⟨D, hd, hn⟩ := (density_le_iff aleph0_le_continuum).mp h
    let E : Set (ℕ → X) := Set.pi univ fun _ ↦ D
    refine (density_le_iff aleph0_le_continuum).mpr ⟨E, dense_pi _ fun _ _ ↦ hd, ?_⟩
    let f : E → ℕ → D := fun z n ↦ ⟨z.val n, z.property n (mem_univ n)⟩
    have hi : Function.Injective f := fun _ _ hz ↦
      Subtype.ext (funext fun n ↦ congrArg Subtype.val (congrFun hz n))
    refine (mk_le_of_injective hi).trans ?_
    rw [mk_arrow, mk_nat, lift_aleph0, lift_uzero]
    exact (power_le_power_right hn).trans_eq continuum_power_aleph0

private theorem addPoint {f : X → Y} (hf : IsOpenEmbedding f) (p : Y)
    (hp : ∀ y, y = p ∨ y ∈ range f) : density Y ≤ 𝔠 ↔ density X ≤ 𝔠 := by
  rw [density_le_iff aleph0_le_continuum, density_le_iff aleph0_le_continuum]
  constructor
  · rintro ⟨D, hd, hn⟩
    refine ⟨f ⁻¹' D, ?_, ?_⟩
    · rw [dense_iff_inter_open]
      intro U ho hne
      obtain ⟨_, ⟨x, hx, rfl⟩, hxD⟩ :=
        hd.inter_open_nonempty (f '' U) (hf.isOpenMap U ho) (hne.image f)
      exact ⟨x, hx, hxD⟩
    · let g : (f ⁻¹' D) → D := fun x ↦ ⟨f x, x.property⟩
      have hi : Function.Injective g := fun _ _ e ↦
        Subtype.ext (hf.injective (congrArg Subtype.val e))
      exact (mk_le_of_injective hi).trans hn
  · rintro ⟨D, hd, hn⟩
    refine ⟨insert p (f '' D), ?_, ?_⟩
    · rw [dense_iff_inter_open]
      intro U ho hne
      obtain ⟨y, hy⟩ := hne
      rcases hp y with rfl | ⟨x, rfl⟩
      · exact ⟨y, hy, mem_insert _ _⟩
      obtain ⟨z, hz, hzD⟩ :=
        hd.inter_open_nonempty (f ⁻¹' U) (ho.preimage hf.continuous) ⟨x, hy⟩
      exact ⟨f z, hz, mem_insert_of_mem _ ⟨z, hzD, rfl⟩⟩
    · exact mk_insert_le.trans ((add_le_add (mk_image_le.trans hn)
        (one_le_aleph0.trans aleph0_le_continuum)).trans_eq (add_eq_self aleph0_le_continuum))

/-- Adjoining the closed point of the open extension preserves the bound both ways. -/
theorem openExtension : density (OpenExtension X) ≤ 𝔠 ↔ density X ≤ 𝔠 := by
  apply addPoint OpenExtension.isOpenEmbedding_some OpenExtension.point
  rintro (_ | x)
  · exact Or.inl rfl
  · exact Or.inr ⟨x, rfl⟩

/-- Adjoining the cofinite point preserves the bound both ways. -/
theorem cofinitePoint : density (CofinitePoint X) ≤ 𝔠 ↔ density X ≤ 𝔠 := by
  apply addPoint CofinitePoint.openEmbedding CofinitePoint.point
  rintro (_ | x)
  · exact Or.inl rfl
  · exact Or.inr ⟨x, rfl⟩

/-- The one-point compactification has the bound precisely when the original space does. -/
theorem onePoint : density (OnePoint X) ≤ 𝔠 ↔ density X ≤ 𝔠 :=
  addPoint OnePoint.isOpenEmbedding_coe OnePoint.infty
    (OnePoint.forall.mpr ⟨Or.inl rfl, fun x ↦ Or.inr ⟨x, rfl⟩⟩)

/-- The isolated outer layer of the duplicate lies inside every dense set. -/
theorem duplicate (h : density (AlexandroffDuplicate X) ≤ 𝔠) : #X ≤ 𝔠 := by
  obtain ⟨D, hd, hn⟩ := (density_le_iff aleph0_le_continuum).mp h
  let f : X → D := fun x ↦ ⟨AlexandroffDuplicate.outer x,
    hd.mem_of_isOpen_singleton (AlexandroffDuplicate.isOpen_singleton_outer x)⟩
  have hi : Function.Injective f := fun _ _ he ↦
    AlexandroffDuplicate.outer_inj.mp (congrArg Subtype.val he)
  exact (mk_le_of_injective hi).trans hn

/-- Delete the cone point and project from the remaining open cylinder. -/
theorem uniformCone : density (UniformCone X) ≤ 𝔠 ↔ density X ≤ 𝔠 := by
  have hh : ∀ y : UniformCone X, y = UniformCone.apex ∨ y ∈ range UniformCone.of := by
    rintro (_ | x)
    · exact Or.inl rfl
    · exact Or.inr ⟨x, rfl⟩
  rw [addPoint UniformCone.isOpenEmbedding_of UniformCone.apex hh]
  constructor
  · intro h
    have : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
    exact (density_le_of_continuous_surjective continuous_fst Prod.fst_surjective).trans h
  · intro h
    obtain ⟨D, hd, hn⟩ := (density_le_iff aleph0_le_continuum).mp h
    refine (density_le_iff aleph0_le_continuum).mpr
      ⟨D ×ˢ (univ : Set ConeHeight), hd.prod dense_univ, ?_⟩
    have hh' : #(univ : Set ConeHeight) ≤ #ℝ :=
      (mk_univ.trans_le (mk_le_of_injective Subtype.val_injective))
    rw [mk_real] at hh'
    have hle : Cardinal.lift.{u} #(univ : Set ConeHeight) ≤ 𝔠 := by
      simpa only [lift_continuum] using Cardinal.lift_le.{u}.mpr hh'
    rw [mk_congr (Equiv.Set.prod _ _), mk_prod, lift_uzero]
    exact (mul_le_mul' hn hle).trans_eq (mul_eq_self aleph0_le_continuum)

end SmallDensity

/-- Each dense subset of the star meets all of its open spikes. -/
theorem CompactSupercontinuumStar.not_smallDensity :
    ¬ density CompactSupercontinuumStar.Space ≤ 𝔠 := by
  intro h
  have hbase := SmallDensity.onePoint.mp h
  have : Nonempty (Set.Ico (0 : ℝ) 1) := ⟨⟨0, le_rfl, zero_lt_one⟩⟩
  unfold CompactSupercontinuumStar.Base at hbase
  rw [density_prod_discrete_left, max_le_iff] at hbase
  have hd := card_le_continuum_iff.mp hbase.1
  rw [mk_congr (WithTopology.equiv (Set ℝ) ⊥), mk_set, mk_real] at hd
  exact (cantor 𝔠).not_ge hd

/-- Every infinite subspace of a cofinite space has a countably infinite dense subset. -/
theorem HasCofiniteTopology.hereditarilySeparable [HasCofiniteTopology X] :
    HereditarilySeparableSpace X := by
  constructor
  intro s
  have : HasCofiniteTopology s := of_embedding IsEmbedding.subtypeVal
  rcases finite_or_infinite s with hs | hs
  · exact ⟨⟨univ, finite_univ.countable, dense_univ⟩⟩
  let f := Infinite.natEmbedding s
  refine ⟨⟨range f, countable_range f, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U ho hne
  by_contra hn
  apply infinite_range_of_injective f.injective
  exact ((out U).mp ho hne).subset fun x hx hu ↦ hn ⟨x, hu, hx⟩

/-- A countable local π-base in a nonempty cofinite space has complements covering
all but at most one point. -/
theorem HasCofiniteTopology.countable_of_piCharacter [HasCofiniteTopology X]
    [h : CountablePiCharacter X] : Countable X := by
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr hne =>
    obtain ⟨x⟩ := hne
    obtain ⟨B, hb, hc⟩ := h.out x
    have hcov : (⋃ U ∈ B, Uᶜ).Countable :=
      hc.biUnion fun U hu ↦ ((out U).mp (hb.1 U hu).1 (hb.1 U hu).2).countable
    apply countable_univ_iff.mp
    refine (hcov.insert x).mono fun y _ ↦ ?_
    by_cases hy : y = x
    · exact Or.inl hy
    have : T1Space X := t1
    obtain ⟨U, hu, he⟩ := hb.2 {y}ᶜ isClosed_singleton.isOpen_compl (Ne.symm hy)
    exact Or.inr (mem_iUnion₂.mpr ⟨U, hu, fun hU ↦ he hU rfl⟩)

/-- After the first move only finitely many points need to be covered. -/
theorem HasCofiniteTopology.strategicallyRothberger [HasCofiniteTopology X] :
    CoverGames.Wins .point .one .history X := by
  have := canonical (A := X)
  have e := homeomorph (_root_.CofiniteTopology.of (X := X))
  exact (CoverGames.wins_iff e).mpr CoverGames.cofinite_space

/-- Selecting an open set containing a focal point suffices on every turn. -/
theorem HasFocalPoint.markovRothberger_pair [h : HasFocalPoint X] :
    CoverGames.Wins .point .one .current X := by
  obtain ⟨p, hp⟩ := h.out
  apply CoverGames.markov_of_sequence (fun _ ↦ p)
  exact fun x ↦ ⟨0, fun _ ho hx ↦ (hp x).mem_open ho hx⟩

namespace UpperSetSupercontinuumOrdinal

/-- The initial ordinal of the successor of the continuum, with all upper sets open. -/
abbrev Space := Topology.WithUpperSet (Order.succ Cardinal.continuum.{0}).ord.ToType

/-- The space has the successor cardinal of the continuum, hence is nonempty. -/
theorem nonempty : Nonempty Space := by
  change Nonempty (Order.succ Cardinal.continuum.{0}).ord.ToType
  rw [Ordinal.nonempty_toType_iff, ne_eq, ord_eq_zero]
  exact (continuum_pos.trans (Order.lt_succ _)).ne'

/-- Cantor's theorem bounds the successor by the power set cardinal. -/
theorem cardinality : #Space ≤ 2 ^ 𝔠 := by
  change #(Order.succ Cardinal.continuum.{0}).ord.ToType ≤ 2 ^ 𝔠
  rw [mk_ord_toType]
  exact Order.succ_le_of_lt (cantor 𝔠)

/-- Upper sets in a linear order form a chain under inclusion. -/
theorem hereditarilyConnected : HereditarilyConnectedSpace Space := by
  let : LinearOrder Space :=
    inferInstanceAs (LinearOrder (Order.succ Cardinal.continuum.{0}).ord.ToType)
  exact hereditarilyConnectedSpace_iff_isChain_isOpen.mpr fun _ hs _ ht _ ↦
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs).total
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp ht)

/-- Every dense subset is cofinal in the successor cardinal. -/
theorem not_smallDensity : ¬ density Space ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hn⟩ := (density_le_iff aleph0_le_continuum).mp h
  have hc : IsCofinal D := by
    intro x
    obtain ⟨y, hy, hyD⟩ := hd.inter_open_nonempty (Ici x)
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)) nonempty_Ici
    exact ⟨y, hyD, hy⟩
  have hle : Order.cof (Order.succ Cardinal.continuum.{0}).ord.ToType ≤ 𝔠 :=
    (Order.cof_le hc).trans hn
  rw [Ordinal.cof_toType, (isRegular_succ aleph0_le_continuum).cof_ord] at hle
  exact (Order.lt_succ 𝔠).not_ge hle

end UpperSetSupercontinuumOrdinal

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.PairVectors
section _Consolidated_005

/-!
# Neighbourhoods and examples of real topological vector spaces

We use balanced neighbourhoods for the local contraction and differences of
open sets for the countability criterion in topological groups. A countable
set of distance codes witnesses failure of pseudonormality in two powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every one-point space carries the zero vector space structure. -/
theorem vectorTopology_of_singleton [Subsingleton X] (h : ¬ IsEmpty X) :
    RealVectorTopologySpace X := by
  let : Unique X := uniqueOfSubsingleton (Classical.choice (not_isEmpty_iff.mp h))
  exact (Homeomorph.vectorTopology_iff
    (_root_.Homeomorph.homeomorphOfUnique X (Fin 0 → ℝ))).mpr vectorTopology

/-- The ordering of a singleton is a compatible well order. -/
theorem point_ordinalTopology : OrdinalTopologySpace Unit :=
  ⟨inferInstance, inferInstance, ⟨Subsingleton.elim _ _⟩⟩

/-- The linear operations on the indiscrete real line are continuous. -/
theorem indiscreteReals_vectorTopology : RealVectorTopologySpace (WithTopology ℝ ⊤) := by
  let e := WithTopology.equiv ℝ ⊤
  let : AddCommGroup (WithTopology ℝ ⊤) := e.addCommGroup
  let : Module ℝ (WithTopology ℝ ⊤) := e.addEquiv.module ℝ
  have : ContinuousAdd (WithTopology ℝ ⊤) := ⟨continuous_of_indiscreteTopology⟩
  have : ContinuousNeg (WithTopology ℝ ⊤) := ⟨continuous_of_indiscreteTopology⟩
  exact ⟨‹_›, ‹_›, ⟨⟩, ⟨continuous_of_indiscreteTopology⟩⟩

/-- The copy of the continuum cube inside the real power contains a copy of βℕ. -/
theorem RealsContinuumPower.containsBetaNat : ContainsBetaNat RealsContinuumPower := by
  obtain ⟨⟨f, hf⟩⟩ := CompactHausdorff.continuumCube_containsBetaNat
  have he : IsEmbedding (fun x : ContinuumCube ↦ fun i ↦ (x i : ℝ)) :=
    IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
  exact ⟨⟨_, he.comp hf⟩⟩

section Balanced

variable [AddCommGroup X] [Module ℝ X] [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]

private theorem balanced_basis (x : X) {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ V : Set X, (0 : X) ∈ V ∧ IsOpen V ∧ Balanced ℝ V ∧
      _root_.Homeomorph.addLeft x '' V ⊆ U := by
  let e := _root_.Homeomorph.addLeft x
  have he : e 0 = x := add_zero _
  have hU' : e ⁻¹' U ∈ 𝓝 0 :=
    e.continuous.continuousAt.preimage_mem_nhds (by rwa [he])
  obtain ⟨V, ⟨hv, ho, hb⟩, hsub⟩ := (nhds_basis_open_balanced ℝ X).mem_iff.mp hU'
  exact ⟨V, mem_of_mem_nhds hv, ho, hb, image_subset_iff.mpr hsub⟩

-- Pull back to a Euclidean space even when the topology of the span is not Hausdorff.
private theorem arc_of_balanced {V : Set X} (hb : Balanced ℝ V) :
    InjectivelyPathConnectedSpace V := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  let N := Submodule.span ℝ ({x.val, y.val} : Set X)
  have : FiniteDimensional ℝ N := FiniteDimensional.span_of_finite ℝ (Set.toFinite _)
  let e := (Module.finBasis ℝ N).equivFun.symm
  let f := N.subtype.comp e.toLinearMap
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  have hf : Continuous f := f.continuous_of_finiteDimensional
  have hs := injectivelyPathConnectedSpace_of_starConvex (StarConvex.linear_preimage f
    (show StarConvex ℝ (f 0) V by rw [map_zero]; exact hb.starConvex))
  let g : (f ⁻¹' V) → V := fun a ↦ ⟨f a, a.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hgi : Function.Injective g :=
    fun _ _ he ↦ Subtype.ext (hi (congrArg (fun a : V ↦ a.val) he))
  have lift (a : V) (ha : a.val ∈ N) : ∃ b, g b = a := by
    obtain ⟨b, he⟩ := e.surjective ⟨a.val, ha⟩
    have hfa : f b = a.val := congrArg Subtype.val he
    exact ⟨⟨b, show f b ∈ V by rw [hfa]; exact a.property⟩, Subtype.ext hfa⟩
  obtain ⟨a, ha⟩ := lift x (Submodule.subset_span (by simp))
  obtain ⟨b, hb'⟩ := lift y (Submodule.subset_span (by simp))
  rw [← ha, ← hb']
  exact ArcJoined.map (hs.exists_injective_path a b) hg hgi

end Balanced

/-- The translates of open balanced neighbourhoods of zero contract to their centres. -/
theorem locallyContractible_of_vector [h : RealVectorTopologySpace X] :
    LocalHomotopy.LocalContractible X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  intro x U hU
  let e := _root_.Homeomorph.addLeft x
  obtain ⟨V, hv, ho, hb, hsub⟩ := balanced_basis x hU
  refine ⟨e '' V, (e.isOpenMap V ho).mem_nhds ⟨0, hv, add_zero _⟩, e.isOpenMap V ho,
    hsub, ?_⟩
  exact (e.isEmbedding.homeomorphImage V).contractibleSpace_iff.mp
    (hb.starConvex.contractibleSpace ⟨0, hv⟩)

/-- Open balanced neighbourhoods and their translates are arc connected. -/
theorem locallyArcConnected_of_vector [h : RealVectorTopologySpace X] :
    LocallyInjectivelyPathConnectedSpace X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  refine ⟨fun x U hU hx ↦ ?_⟩
  let e := _root_.Homeomorph.addLeft x
  obtain ⟨V, hv, ho, hb, hsub⟩ := balanced_basis x (hU.mem_nhds hx)
  exact ⟨e '' V, e.isOpenMap V ho, ⟨0, hv, add_zero _⟩, hsub,
    (Homeomorph.injectivelyPathConnectedSpace_iff (e.isEmbedding.homeomorphImage V)).mp
      (arc_of_balanced hb)⟩

/-- The exponential chart takes values in the open positive ray of the half-line. -/
theorem halfLineCharts_of_line (h : LocalModels.Charts X ℝ) :
    LocalModels.Charts X (Ici (0 : ℝ)) := by
  have hi := IsOpenEmbedding.inclusion (Ioi_subset_Ici_self (a := (0 : ℝ)))
    (isOpen_Ioi.preimage continuous_subtypeVal)
  have he := hi.comp Real.expOrderIso.toHomeomorph.isOpenEmbedding
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨e, hx⟩ := h.out x
  exact ⟨e.trans (he.toOpenPartialHomeomorph _), by simpa using hx⟩

/-- The punctured line has full size and fails to be connected. -/
theorem real_not_toronto : ¬ TorontoSpace ℝ := by
  intro h
  let s := ({0} : Set ℝ)ᶜ
  let f : ℝ → s := fun t ↦ ⟨Real.exp t, Real.exp_ne_zero t⟩
  have hi : Function.Injective f := fun _ _ he ↦ Real.exp_injective (congrArg Subtype.val he)
  obtain ⟨e⟩ := h.out s (Cardinal.eq.mp
    (le_antisymm (Cardinal.mk_le_of_injective hi) (Cardinal.mk_set_le _)))
  have hc : IsPreconnected s := isPreconnected_iff_preconnectedSpace.mpr
    (e.surjective.denseRange.preconnectedSpace e.continuous)
  have hm : (-1 : ℝ) ∈ s := neg_ne_zero.mpr one_ne_zero
  have hp : (1 : ℝ) ∈ s := one_ne_zero
  exact hc.ordConnected.out hm hp (show (0 : ℝ) ∈ Icc (-1) 1 by norm_num) rfl

/-- In an R₁ space every point of an irreducible closed set is generic. -/
theorem quasiSober_of_r1 [R1Space X] : QuasiSober X := by
  refine ⟨fun {F} hf hc ↦ ?_⟩
  obtain ⟨x, hx⟩ := hf.1
  refine ⟨x, Set.Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc) ?_⟩
  intro y hy
  rcases specializes_or_disjoint_nhds x y with h | h
  · exact specializes_iff_mem_closure.mp h
  obtain ⟨U, hu, V, hv, hd⟩ := Filter.disjoint_iff.mp h
  obtain ⟨z, _, hzu, hzv⟩ := hf.2 _ _ isOpen_interior isOpen_interior
    ⟨x, hx, mem_interior_iff_mem_nhds.mpr hu⟩ ⟨y, hy, mem_interior_iff_mem_nhds.mpr hv⟩
  exact (Set.disjoint_left.mp hd (interior_subset hzu) (interior_subset hzv)).elim

/-- Right translates of a local π-base produce a countable neighbourhood basis. -/
theorem firstCountable_of_group_piCharacter [h : AdmitsTopologicalGroupStructure X]
    [hp : CountablePiCharacter X] : FirstCountableTopology X := by
  obtain ⟨g, ht⟩ := h.out
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨B, hB, hc⟩ := hp.out x
  let f : X × X → X := fun p ↦ p.1 * p.2⁻¹ * x
  have hf : Continuous f := (continuous_fst.mul continuous_snd.inv).mul continuous_const
  have he (a : X) : f (a, a) = x := by simp [f]
  have hb : (𝓝 x).HasBasis (fun V ↦ V ∈ B) (fun V ↦ f '' (V ×ˢ V)) := by
    refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
    · have hu' : f ⁻¹' U ∈ 𝓝 (x, x) :=
        hf.continuousAt.preimage_mem_nhds (by rwa [he])
      rw [nhds_prod_eq] at hu'
      obtain ⟨s, hs, t, ht', hst⟩ := Filter.mem_prod_iff.mp hu'
      obtain ⟨W, hw, hw', hx⟩ := mem_nhds_iff.mp (inter_mem hs ht')
      obtain ⟨V, hv, hV⟩ := hB.2 W hw' hx
      exact ⟨V, hv, image_subset_iff.mpr ((prod_mono ((hV.trans hw).trans inter_subset_left)
        ((hV.trans hw).trans inter_subset_right)).trans hst)⟩
    · rintro ⟨V, hv, hsub⟩
      obtain ⟨ho, a, ha⟩ := hB.1 V hv
      let e := _root_.Homeomorph.mulRight (a⁻¹ * x)
      have hea : e a = x := by simp [e]
      refine mem_of_superset ((e.isOpenMap V ho).mem_nhds ⟨a, ha, hea⟩) ?_
      rintro _ ⟨b, hb, rfl⟩
      exact hsub ⟨(b, a), ⟨hb, ha⟩, mul_assoc _ _ _⟩
  exact Filter.HasCountableBasis.isCountablyGenerated ⟨hb, hc⟩

/-- A closed copy of the power of the naturals supplies a closed discrete continuum. -/
theorem RealsContinuumPower.closedDiscreteContinuum :
    ∃ s : Set RealsContinuumPower, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  have he := isClosedEmbedding_naturals
  obtain ⟨s, hc, hd, hm⟩ := NaturalsContinuumPower.closedDiscreteContinuum
  refine ⟨_, he.isClosedMap s hc, hd.image he.isInducing, ?_⟩
  rwa [mk_image_eq he.injective]

open SizeThreeGapResolutions in
/-- Coordinate vectors indexed by the reals are uniformly separated in ℓ¹. -/
theorem l1SuperContinuum_closedDiscreteContinuum :
    ∃ s : Set L1SuperContinuum, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  classical
  let i (r : ℝ) : SizeTwoGapResolutions.SuperContinuum := {{r}}
  let f (r : ℝ) : L1SuperContinuum := lp.single (p := 1) (i r) 1
  have hd (r t : ℝ) (hrt : r ≠ t) : 1 ≤ dist (f r) (f t) := by
    have hne : i t ≠ i r := by simp [i, hrt.symm]
    rw [dist_eq_norm]
    simpa [f, lp.single_apply, hne, hne.symm] using
      lp.norm_apply_le_norm one_ne_zero (f r - f t) (i r)
  have hi : Function.Injective f := fun r t he ↦ by
    by_contra hrt
    have h := hd r t hrt
    rw [he, dist_self] at h
    exact one_pos.not_ge h
  exact exists_closed_discrete_continuum_le_of_pairwise_le_dist zero_lt_one hi hd

/-- Point-countable open refinements on a separable space have countably many
nonempty members. -/
theorem lindelof_of_separable_metaLindelof [SeparableSpace X] [h : MetaLindelofSpace X] :
    LindelofSpace X := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun U ho hu ↦ ?_⟩
  obtain ⟨V, hv, hpt⟩ := h.refineCover (range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hu)
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  let W := {v ∈ V 0 | v.Nonempty}
  have hw : W.Countable := by
    apply (hD.biUnion (fun x _ ↦ hpt x)).mono
    rintro v ⟨hv', hn⟩
    obtain ⟨x, hx, hx'⟩ := hd.inter_open_nonempty _ ((hv 0).isOpen v hv') hn
    exact mem_iUnion₂.mpr ⟨x, hx', hv', hx⟩
  have hr (v : W) : ∃ i, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (hv 0).refines v v.property.1
    exact ⟨i, hi⟩
  choose f hf using hr
  have : Countable W := hw
  refine ⟨range f, countable_range _, fun x _ ↦ ?_⟩
  obtain ⟨v, hv', hx⟩ := Refinements.member (hv 0).cover x
  let w : W := ⟨v, hv', x, hx⟩
  exact mem_iUnion₂.mpr ⟨f w, mem_range_self _, hf w hx⟩

/-- The finite order at a point bounds the indices of cover members needed there. -/
theorem countablyMetacompact_of_submeta [h : SubmetacompactSpace X] :
    CountablyMetacompactSpace X := by
  classical
  apply countablyMetacompactSpace_of_exists_closed_shrinking
  intro G hm ho hc
  obtain ⟨V, hv, hfin⟩ := h.refineCover (range G) (forall_mem_range.mpr ho)
    (by rwa [sUnion_range])
  let A (n i : ℕ) : Set X := (⋃₀ {v ∈ V i | ¬ v ⊆ G n})ᶜ
  let C (n : ℕ) := ⋃ i ∈ Iic n, A n i
  refine ⟨C, fun n ↦ (finite_Iic n).isClosed_biUnion (fun i _ ↦ ?_), ?_, ?_⟩
  · apply IsOpen.isClosed_compl
    exact isOpen_sUnion fun v hv' ↦ (hv i).isOpen v hv'.1
  · intro n x hx
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hx
    obtain ⟨v, hv', hxv⟩ := Refinements.member (hv i).cover x
    exact (show v ⊆ G n from Classical.byContradiction fun hn ↦ hi (mem_sUnion.mpr
      ⟨v, ⟨hv', hn⟩, hxv⟩)) hxv
  · apply eq_univ_of_forall
    intro x
    obtain ⟨i, hi⟩ := hfin x
    have hr (v : {v ∈ V i | x ∈ v}) : ∃ j, v.val ⊆ G j := by
      obtain ⟨_, ⟨j, rfl⟩, hj⟩ := (hv i).refines v v.property.1
      exact ⟨j, hj⟩
    choose k hk using hr
    have : Finite {v ∈ V i | x ∈ v} := hi
    obtain ⟨m, hm'⟩ := (finite_range k).bddAbove
    refine mem_iUnion.mpr ⟨max m i, mem_iUnion₂.mpr ⟨i, mem_Iic.mpr (le_max_right m i), ?_⟩⟩
    intro hx
    obtain ⟨v, ⟨hv', hn⟩, hxv⟩ := mem_sUnion.mp hx
    let w : {v ∈ V i | x ∈ v} := ⟨v, hv', hxv⟩
    exact hn ((hk w).trans (hm ((hm' (mem_range_self (f := k) w)).trans (le_max_left _ _))))

/-- A proper specialization spreads to every ordered pair by double transitivity. -/
theorem indiscrete_of_stronglyTwo_not_t1 [h : StronglyTwoHomogeneousSpace X]
    (ht : ¬ T1Space X) : IndiscreteTopology X := by
  rw [t1Space_iff_specializes_imp_eq] at ht
  push Not at ht
  obtain ⟨a, b, hab, hne⟩ := ht
  have hs (x y : X) : x ⤳ y := by
    by_cases hxy : x = y
    · exact hxy ▸ specializes_refl _
    obtain ⟨e, hx, hy⟩ := h.out a b x y hne hxy
    rw [← hx, ← hy]
    exact hab.map e.continuous
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦
    inseparable_iff_specializes_and.mpr ⟨hs x y, hs y x⟩

namespace NaturalsContinuumPower

private theorem modified_codes {b : unitInterval} {a : ℕ → unitInterval}
    (ha : Tendsto a atTop (𝓝 b)) (i : unitInterval) :
    ∃ k : ℕ, (∀ n, Function.update (distanceCode (a n)) b 1 i ≤ k) ∧
      ∀ᶠ n in atTop, Function.update (distanceCode (a n)) b 1 i ≠ 0 := by
  by_cases h : i = b
  · subst i
    exact ⟨1, by simp, by simp⟩
  have hne : b ≠ i := Ne.symm h
  have ht : Tendsto (fun n ↦ 1 / dist (a n) i) atTop (𝓝 (1 / dist b i)) :=
    tendsto_const_nhds.div (ha.dist tendsto_const_nhds) (dist_ne_zero.mpr hne)
  obtain ⟨r, hr⟩ := ht.bddAbove_range
  refine ⟨⌈r⌉₊ + 1, fun n ↦ ?_, ?_⟩
  · rw [Function.update_of_ne h, distanceCode]
    split
    · exact Nat.zero_le _
    exact Nat.add_le_add_right (Nat.ceil_mono (hr (mem_range_self n))) _
  · have hop : IsOpen {x : unitInterval | x ≠ i} := isClosed_singleton.isOpen_compl
    filter_upwards [ha.eventually (hop.mem_nhds hne)] with n hn
    rw [Function.update_of_ne h, Ne, distanceCode_eq_zero_iff]
    exact hn

/-- The distance codes of a countable dense set cannot be separated from
the functions with no zero coordinate. -/
theorem not_pseudonormal : ¬ PseudonormalSpace NaturalsContinuumPower := by
  classical
  intro h
  obtain ⟨D, hD, hd⟩ := exists_countable_dense unitInterval
  let F := distanceCode '' D
  let G := {f : NaturalsContinuumPower | ∀ i, f i ≠ 0}
  have hF : IsClosed F := isClosed_of_subset_discrete_closed (image_subset_range _ _)
    isDiscrete_range_distanceCode isClosed_range_distanceCode
  have hc0 (i : unitInterval) : IsClosed {f : NaturalsContinuumPower | f i ≠ 0} :=
    (isClosed_discrete {n : ℕ | n ≠ 0}).preimage
      (show Continuous (fun f : NaturalsContinuumPower ↦ f i) from continuous_apply i)
  have hG : IsClosed G := by
    simp only [G, ofPred_forall]
    exact isClosed_iInter hc0
  have hdis : Disjoint F G := by
    apply disjoint_left.mpr
    rintro _ ⟨a, _, rfl⟩ hg
    exact hg a ((distanceCode_eq_zero_iff a a).mpr rfl)
  obtain ⟨U, V, ho, hv, hfu, hgv, huv⟩ := h.out (hD.image _) hF hG hdis
  have cover (a : D) := isOpen_pi_iff.mp ho (distanceCode a) (hfu (mem_image_of_mem _ a.property))
  choose I A hA hU using cover
  have : Countable D := hD
  have hc : (⋃ a, (I a : Set unitInterval)).Countable :=
    countable_iUnion fun a ↦ (I a).finite_toSet.countable
  obtain ⟨b, hb⟩ : ∃ b, b ∉ ⋃ a, (I a : Set unitInterval) := by
    by_contra! hn
    have : Countable unitInterval :=
      countable_univ_iff.mp ((eq_univ_of_forall hn) ▸ hc)
    have hle := Cardinal.mk_le_aleph0 (α := unitInterval)
    rw [mk_unitInterval] at hle
    exact aleph0_lt_continuum.not_ge hle
  obtain ⟨a, ha, ht⟩ := mem_closure_iff_seq_limit.mp (hd b)
  let x (n : ℕ) := Function.update (distanceCode (a n)) b 1
  have hu (n) : x n ∈ U := by
    let d : D := ⟨a n, ha n⟩
    apply hU d
    intro i hi
    have hi' : i ≠ b := fun he ↦ hb (mem_iUnion.mpr ⟨d, he ▸ hi⟩)
    rw [show x n i = distanceCode d i from Function.update_of_ne hi' ..]
    exact (hA d i hi).2
  choose k hk hp using modified_codes ht
  have hK : IsCompact (univ.pi fun i ↦ Iic (k i)) :=
    isCompact_univ_pi fun i ↦ (finite_Iic _).isCompact
  obtain ⟨p, _, hcl⟩ := hK.exists_clusterPt (f := map x atTop)
    (le_principal_iff.mpr (eventually_map.mpr (Eventually.of_forall fun n i _ ↦ hk i n)))
  have hg : p ∈ G := by
    intro i
    have hm : {f : NaturalsContinuumPower | f i ≠ 0} ∈ map x atTop := eventually_map.mpr (hp i)
    have hp' := hcl.mem_closure_of_mem _ hm
    rw [(hc0 i).closure_eq] at hp'
    exact hp'
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (hcl.mem_closure_of_mem U
    (eventually_map.mpr (Eventually.of_forall hu))) V hv (hgv hg)
  exact disjoint_left.mp huv hz' hz

end NaturalsContinuumPower

/-- A closed copy of the natural-number power obstructs pseudonormality. -/
theorem RealsContinuumPower.not_pseudonormal : ¬ PseudonormalSpace RealsContinuumPower := by
  intro h
  exact NaturalsContinuumPower.not_pseudonormal
    (PseudonormalSpace.of_isClosedEmbedding isClosedEmbedding_naturals)

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.GenericPairs
section _Consolidated_006

/-!
# Generic points from minimal open sets and local pseudometrics

A directed set is irreducible. In a quasi-sober space a generic point of its
closure is an upper bound. This works without the Kolmogorov axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A minimal open set meeting an irreducible closed set picks out its generic points. -/
theorem ArtinianSpace.quasiSober_pairs [ArtinianSpace X] : QuasiSober X := by
  refine ⟨fun {F} hf hc ↦ ?_⟩
  let S := {U : Opens X | (F ∩ (U : Set X)).Nonempty}
  have hne : S.Nonempty := by
    obtain ⟨x, hx⟩ := hf.1
    exact ⟨⊤, x, hx, trivial⟩
  obtain ⟨U, ⟨x, hx, hU⟩, hmin⟩ := wellFounded_lt.has_min S hne
  refine ⟨x, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc) ?_⟩
  intro y hy
  apply specLE_iff_forall_isOpen.mpr
  intro V hv hyv
  let W : Opens X := ⟨V, hv⟩
  have hW : U ⊓ W ∈ S := hf.2 _ _ U.isOpen hv ⟨x, hx, hU⟩ ⟨y, hy, hyv⟩
  have eq : U ⊓ W = U := inf_le_left.eq_of_not_lt (hmin _ hW)
  exact (inf_eq_left.mp eq) hU

/-- Local pseudometrizability gives an open cover by quasi-sober subspaces. -/
theorem LocallyPseudoMetrizableSpace.quasiSober [h : LocallyPseudoMetrizableSpace X] :
    QuasiSober X := by
  let S := {U : Set X | IsOpen U ∧ PseudoMetrizableSpace U}
  have : ∀ U : S, QuasiSober U := by
    intro U
    have := U.property.2
    exact quasiSober_of_r1
  refine quasiSober_of_open_cover S (fun U ↦ U.property.1) (eq_univ_of_forall fun x ↦ ?_)
  obtain ⟨s, hs, ht⟩ := h.out x
  obtain ⟨U, hUs, ho, hxu⟩ := mem_nhds_iff.mp hs
  exact mem_sUnion.mpr
    ⟨U, ⟨ho, (IsEmbedding.inclusion hUs).isInducing.pseudoMetrizableSpace⟩, hxu⟩

/-- In a quasi-sober Alexandrov space the Scott topology recovers the open sets. -/
theorem scott_of_alexandrov_quasiSober [AlexandrovDiscrete X] [QuasiSober X] :
    ScottTopologySpace X where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro hu
      refine ⟨isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦
        specLE_iff_forall_isOpen.mp hxy U hu hx, ?_⟩
      intro D hne hd s hs hsu
      have hirr : IsIrreducible D := by
        refine ⟨hne, ?_⟩
        rintro V W hv hw ⟨v, hvd, hvv⟩ ⟨w, hwd, hww⟩
        obtain ⟨z, hz, hvz, hwz⟩ := hd v hvd w hwd
        exact ⟨z, hz, specLE_iff_forall_isOpen.mp hvz V hv hvv,
          specLE_iff_forall_isOpen.mp hwz W hw hww⟩
      obtain ⟨p, hp⟩ := QuasiSober.sober hirr.closure isClosed_closure
      have hsp : SpecLE s p := hs.2 p fun d hdD ↦ by
        rw [SpecLE, hp.def]
        exact subset_closure hdD
      obtain ⟨z, hzu, hzd⟩ := mem_closure_iff.mp hp.mem U hu
        (specLE_iff_forall_isOpen.mp hsp U hu hsu)
      exact ⟨z, hzd, hzu⟩
    · intro h
      rw [isOpen_iff_forall_mem_open]
      intro x hx
      let S := {V : Set X | IsOpen V ∧ x ∈ V}
      refine ⟨⋂₀ S, ?_, isOpen_sInter fun _ hv ↦ hv.1, fun _ hv ↦ hv.2⟩
      intro y hy
      exact isSaturated_iff_forall_specLE.mp h.1 x hx y
        (specLE_iff_forall_isOpen.mpr fun V hv hxV ↦ hy V ⟨hv, hxV⟩)

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ParaDirected
section _Consolidated_007

/-!
# Compactness obstructions from intersecting open and closed sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A paracompact hyperconnected space is compact. -/
theorem compactSpace_of_paracompact_hyperconnected [ParacompactSpace X]
    [PreirreducibleSpace X] : CompactSpace X :=
  have : CountablyCompactSpace X :=
    countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
  compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- Upper rays in the real line meet. -/
theorem RealScottSpace.preirreducibleSpace : PreirreducibleSpace RealScottSpace := by
  constructor
  rintro U V hu hv ⟨x,_,hx⟩ ⟨y,_,hy⟩
  exact ⟨⟨max x.val y.val⟩,trivial,
    specLE_iff_forall_isOpen.mp (specLE_iff.mpr (le_max_left _ _)) U hu hx,
    specLE_iff_forall_isOpen.mp (specLE_iff.mpr (le_max_right _ _)) V hv hy⟩

/-- The smaller real lies in both point closures. -/
theorem RealScottSpace.ultraconnectedSpace : UltraconnectedSpace RealScottSpace :=
  ⟨fun x y ↦ ⟨⟨min x.val y.val⟩,specLE_iff.mpr (min_le_left _ _),
    specLE_iff.mpr (min_le_right _ _)⟩⟩

/-- Upper rays in the integers meet. -/
theorem RightOrderIntegers.preirreducibleSpace : PreirreducibleSpace RightOrderIntegers := by
  constructor
  rintro U V hu hv ⟨x,_,hx⟩ ⟨y,_,hy⟩
  obtain ⟨z,hz⟩ := Topology.IsUpper.inter_nonempty_of_isOpen hu hv ⟨x,hx⟩ ⟨y,hy⟩
  exact ⟨z,trivial,hz⟩

/-- The smaller integer lies in both point closures. -/
theorem RightOrderIntegers.ultraconnectedSpace : UltraconnectedSpace RightOrderIntegers := by
  constructor
  intro x y
  exact ⟨min x y, specializes_iff_mem_closure.mp
    (Topology.IsUpper.specializes_iff.mpr (min_le_left _ _)),
    specializes_iff_mem_closure.mp (Topology.IsUpper.specializes_iff.mpr (min_le_right _ _))⟩

namespace Spaces.RationalIntervalsUpperSetSpace

/-- Every pair of intervals admits a common enlargement. -/
theorem preirreducibleSpace : PreirreducibleSpace Interval := by
  constructor
  rintro U V hu hv ⟨x,_,hx⟩ ⟨y,_,hy⟩
  let z : Interval := ⟨min x.l y.l,max x.r y.r,
    lt_of_le_of_lt (min_le_left _ _) (x.lt.trans_le (le_max_left _ _))⟩
  exact ⟨z,trivial,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu
      (show x ≤ z from ⟨min_le_left _ _,le_max_left _ _⟩) hx,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv
      (show y ≤ z from ⟨min_le_right _ _,le_max_right _ _⟩) hy⟩

end Spaces.RationalIntervalsUpperSetSpace

/-- Every nonempty Scott open contains a tail of the maximal points. -/
theorem JohnstoneDcpoSpace.preirreducibleSpace : PreirreducibleSpace JohnstoneDcpoSpace := by
  have tail (U : Set JohnstoneDcpoSpace) (h : IsOpen U) (x : JohnstoneDcpoSpace) (hx : x ∈ U) :
      ∃ n : ℕ, ∀ m ≥ n, (⟨m,⊤⟩ : JohnstoneDcpoSpace) ∈ U := by
    obtain ⟨n,hn⟩ := h.2 x.m (h.1 x hx _ (.inl ⟨rfl,le_top⟩))
    exact ⟨n,fun m hm ↦ h.1 _ (hn n le_rfl) _ (.inr ⟨rfl,n,rfl,hm⟩)⟩
  constructor
  rintro U V hu hv ⟨x,_,hx⟩ ⟨y,_,hy⟩
  obtain ⟨m,hm⟩ := tail U hu x hx
  obtain ⟨n,hn⟩ := tail V hv y hy
  exact ⟨⟨max m n,⊤⟩,trivial,hm _ (le_max_left _ _),hn _ (le_max_right _ _)⟩

open OpenProblems.Solutions.TbeOp0427
open UncountableJohnstone in
/-- The tail argument applies also to the ordinal columns. -/
theorem OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.preirreducibleSpace :
    PreirreducibleSpace OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  apply (Homeomorph.preirreducibleSpace_iff homeomorphVal).mpr
  have tail (U : Set UncountableJohnstone) (h : IsOpen U) (x : UncountableJohnstone)
      (hx : x ∈ U) : ∃ n : OmegaOne, ∀ m ≥ n, top m ∈ U := by
    have ht : ∃ i, top i ∈ U := by
      cases x with
      | fin i j => exact ⟨i,h.1 _ hx _ (.inl rfl)⟩
      | top i => exact ⟨i,hx⟩
    obtain ⟨i,hi⟩ := ht
    obtain ⟨j,hj⟩ := exists_fin_mem_of_top_mem h hi
    exact ⟨j,fun _ hle ↦ h.1 _ hj _ (.inr hle)⟩
  constructor
  rintro U V hu hv ⟨x,_,hx⟩ ⟨y,_,hy⟩
  obtain ⟨m,hm⟩ := tail U hu x hx
  obtain ⟨n,hn⟩ := tail V hv y hy
  exact ⟨top (max m n),trivial,hm _ (le_max_left _ _),hn _ (le_max_right _ _)⟩

namespace SmythPowerdomain

/-- Finite unions witness common specializations in the upper Vietoris topology. -/
theorem ultraconnectedSpace : UltraconnectedSpace (SmythPowerdomain X) := by
  constructor
  intro K L
  let J : SmythPowerdomain X := ⟨K.val ∪ L.val,K.nonempty.mono subset_union_left,
    K.isCompact.union L.isCompact,K.isSaturated.union L.isSaturated⟩
  exact ⟨J,specLE_iff.mpr subset_union_left,specLE_iff.mpr subset_union_right⟩

/-- The Smyth powerdomain is compact precisely when the original space is compact. -/
theorem compactSpace_iff : CompactSpace (SmythPowerdomain X) ↔ CompactSpace X := by
  constructor
  · intro h
    have he : (⋃ K ∈ (univ : Set (SmythPowerdomain X)), K.val) = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      let K : SmythPowerdomain X := ⟨saturation {x},⟨x,subset_saturation _ (mem_singleton _)⟩,
        isCompact_saturation_singleton x,isSaturated_saturation _⟩
      exact mem_iUnion₂.mpr ⟨K,trivial,subset_saturation _ (mem_singleton x)⟩
    exact ⟨he ▸ isCompact_biUnion_val isCompact_univ⟩
  · intro h
    refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
    rcases isEmpty_or_nonempty X with he|he
    · refine ⟨∅,fun K _ ↦ ?_⟩
      exact isEmptyElim K.nonempty.some
    let K : SmythPowerdomain X := ⟨univ,univ_nonempty,isCompact_univ,
      subset_univ _ |>.antisymm (subset_saturation _)⟩
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hc (mem_univ K))
    exact ⟨{i},fun L _ ↦ mem_iUnion₂.mpr ⟨i,Finset.mem_singleton_self i,
      specLE_iff_forall_isOpen.mp (specLE_iff.mpr (show L.val ⊆ K.val from subset_univ _))
        _ (ho i) hi⟩⟩

end SmythPowerdomain
end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.ParaIsolated
section _Consolidated_008

/-!
# Compact subsets and paracompactness in non-Hausdorff spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A compact set together with isolated points gives a paracompact space. -/
theorem paracompactSpace_of_compact_and_isolated {K : Set X} (hK : IsCompact K)
    (hiso : ∀ x ∉ K, IsOpen ({x} : Set X)) : ParacompactSpace X := by
  refine paracompactSpace_iff_sets.mpr fun U hUo hU ↦ ?_
  obtain ⟨t, htU, htf, hKt⟩ := hK.elim_finite_subcover_image (c := id) hUo
    (by simp only [id, ← sUnion_eq_biUnion, hU, subset_univ])
  simp only [id] at hKt
  have hcov : ∀ x, ∃ u ∈ U, x ∈ u := fun x ↦ mem_sUnion.1 (hU.symm ▸ mem_univ x : x ∈ ⋃₀ U)
  choose u hu hxu using hcov
  set W := ⋃₀ t
  have hKW : K ⊆ W := by simp only [W, sUnion_eq_biUnion]; exact hKt
  have hWo : IsOpen W := isOpen_sUnion fun v hv ↦ hUo v (htU hv)
  refine ⟨t ∪ (fun x ↦ {x}) '' Wᶜ, ?_, ?_, ?_, ?_⟩
  · rintro v (hv | ⟨x, hx, rfl⟩)
    · exact hUo v (htU hv)
    · exact hiso x fun h ↦ hx (hKW h)
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ W
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 hx
      exact mem_sUnion.2 ⟨v, Or.inl hv, hxv⟩
    · exact mem_sUnion.2 ⟨{x}, Or.inr ⟨x, hx, rfl⟩, rfl⟩
  · refine locallyFinite_subtype_iff.2 fun x ↦ ?_
    by_cases hx : x ∈ W
    · refine ⟨W, hWo.mem_nhds hx, htf.subset ?_⟩
      rintro v ⟨hv | ⟨y, hy, rfl⟩, hvW⟩
      · exact hv
      · exact absurd (singleton_inter_nonempty.1 hvW) hy
    · refine ⟨{x}, (hiso x fun h ↦ hx (hKW h)).mem_nhds rfl, (htf.insert {x}).subset ?_⟩
      rintro v ⟨hv | ⟨y, hy, rfl⟩, hvx⟩
      · exact Or.inr hv
      · obtain ⟨z, hzy, hzx⟩ := hvx
        rw [mem_singleton_iff] at hzy hzx
        subst hzy hzx
        exact Or.inl rfl
  · rintro v (hv | ⟨x, -, rfl⟩)
    · exact ⟨v, htU hv, subset_rfl⟩
    · exact ⟨u x, hu x, singleton_subset_iff.2 (hxu x)⟩


/-- A paracompact space with a dense compact subset is compact. -/
theorem compactSpace_of_dense_compact [ParacompactSpace X] {K : Set X}
    (hk : IsCompact K) (hd : Dense K) : CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨V,hvo,hv,hf,hs⟩ := precise_refinement U ho (univ_subset_iff.mp hc)
  refine ⟨(hf.finite_nonempty_inter_compact hk).toFinset,fun x _ ↦ ?_⟩
  obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hv x
  obtain ⟨y,hy,hy'⟩ := hd.exists_mem_open (hvo i) ⟨x,hi⟩
  exact mem_iUnion₂.mpr ⟨i,
      by simpa using (show (V i ∩ K).Nonempty from ⟨y,hy',hy⟩),hs i hi⟩

/-- The two exceptional points are compact. -/
theorem CrossFan.paracompactSpace : ParacompactSpace CrossFan := by
  apply paracompactSpace_of_compact_and_isolated
    (show IsCompact ({CrossFan.p,CrossFan.q} : Set CrossFan) from (by simp))
  intro x h
  cases x <;> simp_all [CrossFan.open_pt]

/-- The non-isolated copy has its cofinite topology. -/
theorem UltrafilterCofinite.paracompactSpace : ParacompactSpace UltrafilterCofinite := by
  apply paracompactSpace_of_compact_and_isolated (UltrafilterCofinite.compact_core univ)
  rintro (n|n) h
  · exact (h (mem_image_of_mem _ (mem_univ n))).elim
  exact UltrafilterCofinite.open_isolated n

open Filter
namespace ColumnLimitGrid

/-- The grid with its corner is compact and dense, but the full space is not compact. -/
theorem not_paracompactSpace : ¬ParacompactSpace ColumnLimitGrid := by
  intro h
  have ht : Tendsto grid cofinite (𝓝 corner) := tendsto_nhds.mpr fun _ hu ↦ hu.1
  apply not_compactSpace
  apply compactSpace_of_dense_compact ht.isCompact_insert_range_of_cofinite
  rintro (_|n|p)
  · exact subset_closure (mem_insert _ _)
  case grid => exact subset_closure (mem_insert_of_mem _ (mem_range_self p))
  apply mem_closure_iff.mpr
  intro U hu hx
  obtain ⟨i,hi⟩ := (hu.2 _ hx).exists
  exact ⟨_,hi,mem_insert_of_mem _ (mem_range_self _)⟩

end ColumnLimitGrid

namespace Spaces.WilanskyUltrafilterSpace

/-- The naturals with their cofinite limit form a dense compact subspace. -/
theorem not_paracompactSpace : ¬ParacompactSpace Space := by
  intro h
  have ht : Tendsto nat cofinite (𝓝 (tip none)) := tendsto_nhds.mpr fun _ hu ↦ hu none
  apply not_compact
  apply compactSpace_of_dense_compact ht.isCompact_insert_range_of_cofinite
  rintro (n|l)
  · exact subset_closure (mem_insert_of_mem _ (mem_range_self n))
  apply mem_closure_iff.mpr
  intro U hu hx
  have : NeBot (traceFilter l) := by cases l <;> unfold traceFilter <;> infer_instance
  obtain ⟨i,hi⟩ := Filter.nonempty_of_mem (hu l hx)
  exact ⟨nat i,hi,mem_insert_of_mem _ (mem_range_self _)⟩

end Spaces.WilanskyUltrafilterSpace

namespace CodedCylinderSpace

/-- Every neighbourhood of the empty word is dense. -/
theorem not_paracompactSpace : ¬ParacompactSpace Point := by
  intro h
  apply not_weaklyLocallyCompactSpace
  have : CompactSpace Point := by
    refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
    obtain ⟨V,hvo,hv,hf,hs⟩ := precise_refinement U ho (univ_subset_iff.mp hc)
    obtain ⟨W,hw,hfin⟩ := hf root
    obtain ⟨B,hb,ho',hr⟩ := mem_nhds_iff.mp hw
    refine ⟨hfin.toFinset,fun x _ ↦ ?_⟩
    obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hv x
    obtain ⟨y,hy,hv'⟩ := root_meets ho' hr (hvo i) ⟨x,hi⟩
    exact mem_iUnion₂.mpr ⟨i,
      by simpa using (show (V i ∩ W).Nonempty from ⟨y,hv',hb hy⟩),hs i hi⟩
  infer_instance

end CodedCylinderSpace

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.PerfectShrinking
section _Consolidated_009

/-!
# Shrinking covers in perfectly normal spaces

Follow the regular σ-shrinking criterion discussed by Yajima in
*The shrinking property of Σ-products*, Proposition 1. A countable
locally finite refinement step regroups the open sets with controlled
closures into a single shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a countably paracompact space, countably many pieces per cover member
with closures subordinate to that member suffice for a shrinking. -/
theorem shrinking_of_sigma [h : CountablyParacompactSpace X]
    (hs : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ W : Set X → ℕ → Set X, (∀ u ∈ U, ∀ n, IsOpen (W u n) ∧ closure (W u n) ⊆ u) ∧
        ∀ x, ∃ u ∈ U, ∃ n, x ∈ W u n) : ShrinkingSpace X := by
  constructor
  intro U hu hc
  obtain ⟨W, hw, hcov⟩ := hs U hu hc
  let A (n : ℕ) := ⋃ u ∈ U, W u n
  have ho : ∀ a ∈ range A, IsOpen a := by
    rintro _ ⟨n, rfl⟩
    exact isOpen_biUnion fun u h ↦ (hw u h n).1
  have ha : ⋃₀ range A = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, h, n, hx⟩ := hcov x
    exact mem_sUnion.mpr ⟨A n, mem_range_self n, mem_iUnion₂.mpr ⟨u, h, hx⟩⟩
  obtain ⟨V, hv, hv', hf, hr⟩ := h.locallyFinite_refinement _ (countable_range _) ho ha
  have ex (v : V) : ∃ n, v.val ⊆ A n := by
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨n, hs⟩
  choose k hk using ex
  refine ⟨fun u ↦ ⋃ v : V, v.val ∩ W u (k v), fun u h ↦ ⟨?_, ?_⟩, fun x ↦ ?_⟩
  · exact isOpen_iUnion fun v ↦ (hv _ v.property).inter (hw u h _).1
  · have hl : LocallyFinite fun v : V ↦ v.val ∩ W u (k v) :=
      hf.subset fun _ ↦ inter_subset_left
    rw [hl.closure_iUnion]
    exact iUnion_subset fun v ↦ (closure_mono inter_subset_right).trans (hw u h (k v)).2
  · obtain ⟨v, h, hx⟩ := mem_sUnion.mp (hv'.symm ▸ mem_univ x : x ∈ ⋃₀ V)
    obtain ⟨u, hu, hx'⟩ := mem_iUnion₂.mp (hk ⟨v, h⟩ hx)
    exact ⟨u, hu, mem_iUnion.mpr ⟨⟨v, h⟩, hx, hx'⟩⟩

/-- Perfect normality supplies countably many closed pieces inside each open set. -/
theorem shrinking_of_perfectlyNormal [PerfectlyNormalSpace X] : ShrinkingSpace X := by
  apply shrinking_of_sigma
  intro U hu hc
  have ex (u) (h : u ∈ U) : ∃ W : ℕ → Set X,
      (∀ n, IsOpen (W n) ∧ closure (W n) ⊆ u) ∧ ∀ x ∈ u, ∃ n, x ∈ W n := by
    obtain ⟨G, ho, he⟩ := (hu u h).isClosed_compl.isGδ.eq_iInter_nat
    have sub (n) : (G n)ᶜ ⊆ u := compl_subset_comm.mp (he.subset.trans (iInter_subset G n))
    choose W hw hs ht using fun n ↦ normal_exists_closure_subset
      (ho n).isClosed_compl (hu u h) (sub n)
    refine ⟨W, fun n ↦ ⟨hw n, ht n⟩, fun x hx ↦ ?_⟩
    by_contra! hn
    apply (show x ∈ uᶜ from he.symm ▸ mem_iInter.mpr fun n ↦
      not_not.mp fun h ↦ hn n (hs n h)) hx
  choose! W ho hs using ex
  refine ⟨W, ho, fun x ↦ ?_⟩
  obtain ⟨u, h, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ U)
  exact ⟨u, h, hs u h x hx⟩

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.PointTests
section _Consolidated_010

/-!
# Generic points, focal points and testing by compact spaces

A closed embedding pulls the tests for compact coherence back to closed
subspaces of the test domains. For compact generation we can also work
with open subspaces of the test domains, which are locally compact Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u
variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every nonempty open subspace still has a generic point, so is contractible. -/
theorem HasGenericPoint.localContractible [h : HasGenericPoint X] :
    LocalHomotopy.LocalContractible X := by
  obtain ⟨p, hp⟩ := h.out
  intro x U hu
  obtain ⟨V, hsub, ho, hx⟩ := mem_nhds_iff.mp hu
  have hv := (hp x).mem_open ho hx
  have : HasGenericPoint V :=
    ⟨⟨p, hv⟩, fun z ↦ IsInducing.subtypeVal.specializes_iff.mp (hp z.val)⟩
  exact ⟨V, ho.mem_nhds hx, ho, hsub, HasGenericPoint.contractible⟩

/-- A generic point gives a homotopy unit for the constant multiplication. -/
theorem HasGenericPoint.hSpace [h : HasGenericPoint X] : AdmitsHSpaceStructure X :=
  admitsHSpace_of_generic_point h.out.choose h.out.choose_spec

/-- A focal point gives a homotopy unit for the constant multiplication. -/
theorem HasFocalPoint.hSpace [h : HasFocalPoint X] : AdmitsHSpaceStructure X :=
  admitsHSpace_of_specializes h.out.choose h.out.choose_spec

/-- No family of proper open sets covers a focal point. -/
theorem HasFocalPoint.omegaRothberger [h : HasFocalPoint X] :
    CoverGames.Wins .omega .one .sequence X := by
  obtain ⟨p, hp⟩ := iff_unique_nhds.mp h
  refine ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hu ↦ False.elim ?_⟩
  obtain ⟨V, hv, hsub⟩ := (hu 0).2.2.2 _ (finite_singleton p)
  exact (hu 0).2.2.1 (by intro h; cases h) ((hp V (((hu 0).2.1 _ hv).mem_nhds
    (hsub (mem_singleton _)))) ▸ hv)

namespace CompactTests

/-- Compact coherence passes to closed subspaces. -/
theorem coherent_closed {i : X → Y} (hi : IsClosedEmbedding i)
    [CompactlyCoherentSpace Y] : CompactlyCoherentSpace X := by
  apply CompactlyCoherentSpace.of_isClosed
  intro A ha
  rw [← hi.injective.preimage_image A]
  apply IsClosed.preimage hi.continuous
  apply (CompactlyCoherentSpace.isClosed_iff _).mpr
  intro K hk
  have hc := hi.isClosed_range.preimage (continuous_subtypeVal (p := (· ∈ K)))
  let S := (Subtype.val : K → Y) ⁻¹' range i
  let g : S → i ⁻¹' K := fun z ↦ ⟨(hi.isEmbedding.toHomeomorph).symm
      ⟨z.val.val, z.property⟩, by
    change i (hi.isEmbedding.toHomeomorph.symm ⟨z.val.val, z.property⟩) ∈ K
    convert z.val.property using 1
    exact congrArg Subtype.val (hi.isEmbedding.toHomeomorph.apply_symm_apply _)⟩
  have he (z : S) : i (g z).val = z.val.val :=
    congrArg Subtype.val (hi.isEmbedding.toHomeomorph.apply_symm_apply _)
  have hg : Continuous g := IsInducing.subtypeVal.continuous_iff.mpr
    (hi.isEmbedding.isInducing.continuous_iff.mpr (by
      change Continuous fun z : S ↦ i (g z).val
      simp_rw [he]
      exact continuous_subtypeVal.comp continuous_subtypeVal))
  have hclosed := (ha _ (hi.isCompact_preimage hk)).preimage hg
  convert hc.isClosedEmbedding_subtypeVal.isClosedMap _ hclosed using 1
  ext z
  constructor
  · rintro ⟨x, hx, hz⟩
    let w : S := ⟨z, x, hz⟩
    exact ⟨w, show (g w).val ∈ A by
      rw [hi.injective ((he w).trans hz.symm)]
      exact hx, rfl⟩
  rintro ⟨w, hw, rfl⟩
  exact ⟨_, hw, he w⟩

/-- An open subspace of a compactly generated space is compactly generated. -/
theorem generated_open {i : X → Y} (hi : IsOpenEmbedding i)
    [CompactlyGeneratedSpace Y] : CompactlyGeneratedSpace X := by
  apply compactlyGeneratedSpace_of_isOpen
  intro A ha
  rw [← hi.injective.preimage_image A]
  apply IsOpen.preimage hi.continuous
  apply CompactlyGeneratedSpace.isOpen'
  intro K _ _ _ f hf
  let S := f ⁻¹' range i
  have ho : IsOpen S := hi.isOpen_range.preimage hf
  let g : S → X := fun z ↦ hi.isEmbedding.toHomeomorph.symm ⟨f z.val, z.property⟩
  have he (z : S) : i (g z) = f z.val :=
    congrArg Subtype.val (hi.isEmbedding.toHomeomorph.apply_symm_apply _)
  have hg : Continuous g := hi.isEmbedding.isInducing.continuous_iff.mpr (by
    change Continuous fun z : S ↦ i (g z)
    simp_rw [he]
    exact hf.comp continuous_subtypeVal)
  have : LocallyCompactSpace S := ho.locallyCompactSpace
  have hop : IsOpen (g ⁻¹' A) := CompactlyGeneratedSpace.isOpen' fun L _ _ _ j hj ↦
    ha L (g ∘ j) (hg.comp hj)
  convert ho.isOpenEmbedding_subtypeVal.isOpenMap _ hop using 1
  ext z
  constructor
  · rintro ⟨x, hx, hz⟩
    let w : S := ⟨z, x, hz⟩
    exact ⟨w, show g w ∈ A by
      rw [hi.injective ((he w).trans hz.symm)]
      exact hx, rfl⟩
  rintro ⟨w, hw, rfl⟩
  exact ⟨_, hw, he w⟩

/-- Retracts inherit compact coherence. -/
theorem coherent_retract {i : X → Y} {r : Y → X} (hi : Continuous i)
    (hr : Continuous r) (he : Function.LeftInverse r i)
    [CompactlyCoherentSpace Y] : CompactlyCoherentSpace X := by
  apply CompactlyCoherentSpace.of_isOpen_forall_compactSpace
  intro A ha
  have hop : IsOpen (r ⁻¹' A) := (CompactlyCoherentSpace.isOpen_iff_forall_compactSpace _).mpr
    fun K _ _ f hf ↦ ha K (r ∘ f) (hr.comp hf)
  have hl : (r ∘ i) ⁻¹' A = A := congrArg (fun f : X → X ↦ f ⁻¹' A) he.id
  rw [← hl, preimage_comp]
  exact hop.preimage hi

/-- Both factors of a nonempty product inherit compact coherence. -/
theorem coherent_factors [Nonempty X] [Nonempty Y] (h : CompactlyCoherentSpace (X × Y)) :
    CompactlyCoherentSpace X ∧ CompactlyCoherentSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact ⟨coherent_retract (continuous_id.prodMk (continuous_const (y := y))) continuous_fst
      (fun _ ↦ rfl),
    coherent_retract ((continuous_const (y := x)).prodMk continuous_id) continuous_snd
      (fun _ ↦ rfl)⟩

end CompactTests

/-- The original space is closed in its closed extension. -/
theorem ClosedExtension.coherentBase [CompactlyCoherentSpace (ClosedExtension X)] :
    CompactlyCoherentSpace X :=
  CompactTests.coherent_closed isClosedEmbedding_some

/-- The original space is open in its open extension. -/
theorem OpenExtension.generatedBase [CompactlyGeneratedSpace (OpenExtension X)] :
    CompactlyGeneratedSpace X :=
  CompactTests.generated_open isOpenEmbedding_some

/-- Finite covering dimension passes to the closed copy of the original space. -/
theorem ClosedExtension.finiteDimensionalBase [FiniteDimensionalSpace (ClosedExtension X)] :
    FiniteDimensionalSpace X :=
  PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding isClosedEmbedding_some

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.ProximalCovers
section _Consolidated_011

/-!
# Collectionwise normality and countable paracompactness of proximal spaces

Following Bell's game argument, split an open set along a locally finite cover
whose elements have small closures for the current entourage. Continue as long
as the closure meets two different members of a discrete family. Failure of
coverage or of local finiteness at a point would provide a play with that
point in every ball and no limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology TopologicalSpace UniformSpace
open scoped Uniformity SetRel

namespace TopologyByExample.ProximalSpace

private theorem countable_coarsening {X : Type*} [u : UniformSpace X]
    {D : Set (X × X)} (hd : D ∈ 𝓤 X) :
    ∃ v : UniformSpace X, u ≤ v ∧ IsCountablyGenerated (𝓤[v]) ∧ D ∈ 𝓤[v] := by
  classical
  choose f hf hs hc using (@comp_symm_mem_uniformity_sets X u)
  let E : ℕ → (𝓤 X).sets := Nat.rec ⟨D, hd⟩ (fun _ a ↦ ⟨f a.property, hf a.property⟩)
  let B (n : ℕ) := (E (n + 1)).val
  have hb (n : ℕ) : B n ∈ 𝓤 X := (E (n + 1)).property
  have sub (n : ℕ) : B n ⊆ (E n).val :=
    fun p hp ↦ hc (E n).property ⟨p.2, hp, refl_mem_uniformity (hb n)⟩
  have ha : Antitone B := antitone_nat_of_succ_le fun n ↦ sub (n + 1)
  have base := hasBasis_iInf_principal ha.directed_ge
  let core := UniformSpace.Core.mk' (⨅ n, 𝓟 (B n))
    (fun _ h x ↦ by
      obtain ⟨n, -, hn⟩ := base.mem_iff.mp h
      exact hn (refl_mem_uniformity (hb n)))
    (fun _ h ↦ by
      obtain ⟨n, -, hn⟩ := base.mem_iff.mp h
      have : SetRel.IsSymm (B n) := hs (E n).property
      exact base.mem_iff.mpr ⟨n, trivial, fun p hp ↦ hn (SetRel.symm _ hp)⟩)
    (fun _ h ↦ by
      obtain ⟨n, -, hn⟩ := base.mem_iff.mp h
      exact ⟨B (n + 1), base.mem_iff.mpr ⟨n + 1, trivial, Subset.rfl⟩,
        (hc (E (n + 1)).property).trans hn⟩)
  exact ⟨.ofCore core, show 𝓤 X ≤ ⨅ n, 𝓟 (B n) from le_iInf fun n ↦ le_principal_iff.mpr
    (hb n), base.isCountablyGenerated, base.mem_iff.mpr ⟨0, trivial, sub 0⟩⟩

private theorem small_cover_aux {X : Type*} [u : UniformSpace X] [IsCountablyGenerated (𝓤 X)]
    {D : Set (X × X)} (hd : D ∈ 𝓤 X) :
    ∃ V : X → Set X, (∀ i, IsOpen (V i)) ∧ (⋃ i, V i) = univ ∧ LocallyFinite V ∧
      ∀ i, ∀ x ∈ closure (V i), ∀ y ∈ closure (V i), (x, y) ∈ D := by
  let _ := UniformSpace.pseudoMetricSpace X
  obtain ⟨B, hb, hsym, hbb⟩ := comp_symm_mem_uniformity_sets hd
  obtain ⟨A, ⟨ha, hac⟩, hab⟩ := uniformity_hasBasis_closed.mem_iff.mp hb
  let U (x : X) := interior {y | (y, x) ∈ A}
  obtain ⟨V, hv, hcov, hfin, hsub⟩ := precise_refinement U (fun _ ↦ isOpen_interior)
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr
      (SetRel.ball_mem_nhds x ha)⟩)
  refine ⟨V, hv, hcov, hfin, fun i x hx y hy ↦ ?_⟩
  have hcl : closure (V i) ⊆ {z | (z, i) ∈ A} :=
    closure_minimal ((hsub i).trans interior_subset)
      (hac.preimage (continuous_id.prodMk continuous_const))
  exact hbb ⟨i, hab (hcl hx), SetRel.symm _ (hab (hcl hy))⟩

/-- Every entourage admits a locally finite open cover with small closures. -/
theorem small_cover {X : Type*} [u : UniformSpace X] {D : Set (X × X)} (hd : D ∈ 𝓤 X) :
    ∃ V : X → Set X, (∀ i, IsOpen (V i)) ∧ (⋃ i, V i) = univ ∧ LocallyFinite V ∧
      ∀ i, ∀ x ∈ closure (V i), ∀ y ∈ closure (V i), (x, y) ∈ D := by
  obtain ⟨v, hle, hc, hD⟩ := countable_coarsening hd
  obtain ⟨V, ho, hV, hf, hs⟩ := @small_cover_aux X v hc D hD
  have hl := UniformSpace.toTopologicalSpace_mono hle
  refine ⟨V, fun i ↦ (ho i).mono hl, hV, fun x ↦ ?_, fun i x hx y hy ↦ ?_⟩
  · obtain ⟨W, hw, h⟩ := hf x
    exact ⟨W, UniformSpace.to_nhds_mono hle x hw, h⟩
  · have hsub : closure[u.toTopologicalSpace] (V i) ⊆ closure[v.toTopologicalSpace] (V i) :=
      closure.mono hl
    exact hs i _ (hsub hx) _ (hsub hy)

variable {X : Type*} [TopologicalSpace X]

private structure Splitting (X : Type*) [TopologicalSpace X] where
  cells : ℕ → (ℕ → X) → X → Set X
  stop : Set X → Prop
  pick : X → Set X → X
  op : ∀ n t i, IsOpen (cells n t i)
  cover : ∀ n t, ⋃ i, cells n t i = univ
  finite : ∀ n t, LocallyFinite (cells n t)

namespace Splitting


private def advance (T : Splitting X) (n : ℕ) (t : ℕ → X) (V : Set X) : ℕ → X :=
  Function.update t n (T.pick (t (n - 1)) V)

private inductive Leaf (T : Splitting X) : ℕ → (ℕ → X) → Set X → Set X → Prop
  | done {n t U i} (h : T.stop (U ∩ T.cells n t i)) :
    Leaf T n t U (U ∩ T.cells n t i)
  | next {n t U i L} (h : ¬T.stop (U ∩ T.cells n t i))
    (hl : Leaf T (n + 1) (T.advance n t (U ∩ T.cells n t i)) (U ∩ T.cells n t i) L) :
    Leaf T n t U L

private theorem leaf_spec (T : Splitting X) {n : ℕ} {t : ℕ → X} {U L : Set X}
    (hl : T.Leaf n t U L) (hu : IsOpen U) :
    L ⊆ U ∧ IsOpen L ∧ T.stop L := by
  induction hl with
  | done h => exact ⟨inter_subset_left, hu.inter (T.op _ _ _), h⟩
  | next _ _ ih =>
    obtain ⟨hh, h⟩ := ih (hu.inter (T.op _ _ _))
    exact ⟨hh.trans inter_subset_left, h⟩

private def Good (T : Splitting X) (z : X) (n : ℕ) (t : ℕ → X) (U : Set X) : Prop :=
  (z ∈ U → ∃ L, T.Leaf n t U L ∧ z ∈ L) ∧
    ∃ W ∈ 𝓝 z, {L | T.Leaf n t U L ∧ (L ∩ W).Nonempty}.Finite

private theorem outside (T : Splitting X) {z : X} {n : ℕ} {t : ℕ → X} {U : Set X}
    (hu : IsOpen U) (hz : z ∉ closure U) :
    T.Good z n t U := by
  refine ⟨fun h ↦ (hz (subset_closure h)).elim, (closure U)ᶜ,
    isClosed_closure.isOpen_compl.mem_nhds hz, finite_empty.subset ?_⟩
  rintro L ⟨h, x, hx, hx'⟩
  exact (hx' (subset_closure ((T.leaf_spec h hu).1 hx))).elim

private theorem descend (T : Splitting X) {z : X} {n : ℕ} {t : ℕ → X} {U : Set X}
    (hu : IsOpen U) (hb : ¬T.Good z n t U) :
    ∃ i : X, let V := U ∩ T.cells n t i
         ¬T.stop V ∧ z ∈ closure V ∧ ¬T.Good z (n + 1) (T.advance n t V) V := by
  classical
  let V (i : X) := U ∩ T.cells n t i
  let t' (i : X) := T.advance n t (V i)
  by_contra hn
  have below (i : X) (hi : ¬T.stop (V i)) : T.Good z (n + 1) (t' i) (V i) := by
    by_cases hz : z ∈ closure (V i)
    · exact by_contra fun hg ↦ hn ⟨i, hi, hz, hg⟩
    exact T.outside (hu.inter (T.op _ _ _)) hz
  apply hb
  constructor
  · intro hz
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp (T.cover n t) z
    by_cases h : T.stop (V i)
    · exact ⟨_, .done h, hz, hi⟩
    obtain ⟨L, hl, he⟩ := (below i h).1 ⟨hz, hi⟩
    exact ⟨L, .next h hl, he⟩
  · obtain ⟨W, hw, hwf⟩ := T.finite n t z
    let I := {i | (T.cells n t i ∩ W).Nonempty}
    let children (i : X) := {L | ¬T.stop (V i) ∧ T.Leaf (n + 1) (t' i) (V i) L}
    have aux (i : X) : ∃ N ∈ 𝓝 z, {L ∈ children i | (L ∩ N).Nonempty}.Finite := by
      by_cases h : T.stop (V i)
      · exact ⟨univ, univ_mem, finite_empty.subset fun L hl ↦ (hl.1.1 h).elim⟩
      obtain ⟨N, hn', hf⟩ := (below i h).2
      exact ⟨N, hn', hf.subset fun L hl ↦ ⟨hl.1.2, hl.2⟩⟩
    choose N hN hfin using aux
    refine ⟨W ∩ ⋂ i ∈ I, N i, inter_mem hw ((biInter_mem hwf).mpr fun i _ ↦ hN i),
      ((hwf.image V).union (hwf.biUnion fun i _ ↦ hfin i)).subset ?_⟩
    rintro L ⟨hl, y, hy, hyW, hyN⟩
    cases hl with
    | @done _ _ _ i h =>
      exact .inl ⟨i, ⟨y, hy.2, hyW⟩, rfl⟩
    | @next _ _ _ i _ h hL =>
      have hi : i ∈ I := ⟨y, ((T.leaf_spec hL (hu.inter (T.op _ _ _))).1 hy).2, hyW⟩
      exact .inr (mem_iUnion₂.mpr ⟨i, hi, ⟨h, hL⟩, y, hy, mem_iInter₂.mp hyN i hi⟩)

private theorem branch (T : Splitting X) {z : X} {t₀ : ℕ → X}
    (hb : ¬T.Good z 0 t₀ univ) :
    ∃ (s : ℕ → X) (U : ℕ → Set X), ∀ n, let V := U (n + 1)
      ¬T.stop V ∧ z ∈ closure V ∧ V ⊆ U n ∧
        (∃ i, V ⊆ T.cells n (fun k ↦ if k < n then s k else t₀ k) i) ∧
        s n = T.pick (if n = 0 then t₀ 0 else s (n - 1)) V := by
  classical
  let A (n : ℕ) := {p : (ℕ → X) × Set X // IsOpen p.2 ∧ ¬T.Good z n p.1 p.2}
  let i (n : ℕ) (a : A n) := (T.descend a.property.1 a.property.2).choose
  let B (n : ℕ) (a : A n) := a.val.2 ∩ T.cells n a.val.1 (i n a)
  let step (n : ℕ) (a : A n) : A (n + 1) :=
    ⟨(T.advance n a.val.1 (B n a), B n a), a.property.1.inter (T.op _ _ _),
      (T.descend a.property.1 a.property.2).choose_spec.2.2⟩
  let a : ∀ n, A n := Nat.rec ⟨(t₀, univ), isOpen_univ, hb⟩ step
  let t (n : ℕ) := (a n).val.1
  let U (n : ℕ) := (a n).val.2
  let s (n : ℕ) := T.pick (t n (n - 1)) (U (n + 1))
  have eq (n : ℕ) : t n = fun k ↦ if k < n then s k else t₀ k := by
    induction n with
    | zero => simp [t, a]
    | succ n ih =>
      change Function.update (t n) n (s n) = _
      ext k
      by_cases h : k = n
      · subst k
        simp
      · rw [Function.update_of_ne h, ih]
        simp only [show k < n + 1 ↔ k < n by omega]
  refine ⟨s, U, fun n ↦ ?_⟩
  have h := (T.descend (a n).property.1 (a n).property.2).choose_spec
  refine ⟨h.1, h.2.1, inter_subset_left, ⟨i n (a n), ?_⟩, ?_⟩
  · rw [← eq n]
    exact inter_subset_right
  · change T.pick (t n (n - 1)) _ = _
    rw [eq n]
    cases n <;> simp

end Splitting

private def Sparse {ι : Type*} (H : ι → Set X) (V : Set X) : Prop :=
  ∀ i j, (closure V ∩ H i).Nonempty → (closure V ∩ H j).Nonempty → i = j

private theorem pick_exists {ι : Type*} (H : ι → Set X) (hd : IsDiscreteFamily H) :
    ∃ pick : X → Set X → X, ∀ a V, ¬Sparse H V →
      pick a V ∈ closure V ∧ (∃ i, pick a V ∈ H i) ∧ ∀ i, a ∈ H i → pick a V ∉ H i := by
  classical
  have aux (a : X) (V : Set X) : ∃ x, ¬Sparse H V →
      x ∈ closure V ∧ (∃ i, x ∈ H i) ∧ ∀ i, a ∈ H i → x ∉ H i := by
    by_cases h : Sparse H V
    · exact ⟨a, fun hn ↦ (hn h).elim⟩
    unfold Sparse at h
    push Not at h
    obtain ⟨i, j, ⟨x, hx, hxi⟩, ⟨y, hy, hyj⟩, hij⟩ := h
    have avoid (b : X) (k : ι) (hb : b ∈ H k) (ha : a ∉ H k) : ∀ l, a ∈ H l → b ∉ H l := by
      intro l hl
      exact disjoint_left.mp (hd.pairwiseDisjoint (show k ≠ l from fun e ↦ ha (e ▸ hl))) hb
    by_cases ha : a ∈ H i
    · exact ⟨y, fun _ ↦ ⟨hy, ⟨j, hyj⟩, avoid y j hyj (disjoint_left.mp
        (hd.pairwiseDisjoint hij) ha)⟩⟩
    exact ⟨x, fun _ ↦ ⟨hx, ⟨i, hxi⟩, avoid x i hxi ha⟩⟩
  choose f hf using aux
  exact ⟨f, hf⟩

private theorem separated_cover [h : ProximalSpace X] {ι : Type*} (H : ι → Set X)
    (hd : IsDiscreteFamily H) (x₀ : X) :
    ∃ F : Set (Set X), ⋃₀ F = univ ∧ LocallyFinite (fun L : F ↦ L.val) ∧
      ∀ L ∈ F, Sparse H L := by
  classical
  obtain ⟨u, he, D, hu, win⟩ := h.out
  subst_vars
  choose V ho hv hf hs using fun n (t : ℕ → X) ↦ small_cover (hu n (past t n))
  obtain ⟨pick, hp⟩ := pick_exists H hd
  let T : Splitting X := ⟨V, Sparse H, pick, ho, hv, hf⟩
  let t₀ : ℕ → X := fun _ ↦ x₀
  have good (z : X) : T.Good z 0 t₀ univ := by
    by_contra hb
    obtain ⟨s, U, hall⟩ := T.branch hb
    have plays (n : ℕ) : s n ∈ closure (U (n + 1)) ∧ (∃ i, s n ∈ H i) ∧
        ∀ i, (if n = 0 then x₀ else s (n - 1)) ∈ H i → s n ∉ H i := by
      obtain ⟨hn, _, _, _, heq⟩ := hall n
      rw [heq]
      exact hp _ _ hn
    have legal (n : ℕ) (y : X) (hy : y ∈ closure (U (n + 1))) :
        (s n, y) ∈ D n (past s n) := by
      obtain ⟨i, hi⟩ := (hall n).2.2.2.1
      let t := fun k ↦ if k < n then s k else t₀ k
      have ht : past t n = past s n := funext fun k ↦ ite_eq_left k.isLt
      rw [← ht]
      exact hs n t i _ (closure_mono hi (plays n).1) _ (closure_mono hi hy)
    obtain ⟨x, hx⟩ := win s (fun n ↦ legal n _ (closure_mono (hall (n + 1)).2.2.1
      (plays (n + 1)).1)) z (fun n ↦ legal n _ (hall n).2.1)
    obtain ⟨W, hw, hW, hun⟩ := hd x
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hx.eventually (hw.eventually_mem hW))
    obtain ⟨i, hi⟩ := (plays n).2.1
    obtain ⟨j, hj⟩ := (plays (n + 1)).2.1
    have heq := hun i j ⟨s n, hn n le_rfl, hi⟩ ⟨s (n + 1), hn _ n.le_succ, hj⟩
    exact (plays (n + 1)).2.2 j (by simpa [← heq] using hi) hj
  let F := {L | T.Leaf 0 t₀ univ L}
  refine ⟨F, eq_univ_of_forall fun z ↦ mem_sUnion.mpr ((good z).1 trivial),
    fun z ↦ ?_, fun L hL ↦ (T.leaf_spec hL isOpen_univ).2.2⟩
  obtain ⟨W, hw, hfin⟩ := (good z).2
  refine ⟨W, hw, (hfin.preimage (f := fun L : F ↦ L.val) Subtype.val_injective.injOn).subset ?_⟩
  exact fun L hL ↦ ⟨L.property, hL⟩

/-- In a proximal space discrete closed families have pairwise disjoint open expansions. -/
theorem collectionwiseNormal [ProximalSpace X] : CollectionwiseNormalSpace X := by
  classical
  constructor
  intro S _ hd
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ x ↦ isEmptyElim x,
      fun _ _ _ ↦ by simp⟩
  | inr he =>
    obtain ⟨F, hF, hf, hs⟩ := separated_cover (fun i : S ↦ i.val) hd he.some
    let J (i : S) := {L : F | ¬(closure L.val ∩ i.val).Nonempty}
    let U (i : S) := (⋃ L : J i, closure L.val.val)ᶜ
    refine ⟨U, fun i ↦ ?_, fun i x hx ↦ ?_, fun i j hij ↦ disjoint_left.mpr fun x hi hj ↦ ?_⟩
    · have h := hf.closure.comp_injective (g := fun L : J i ↦ L.val) Subtype.val_injective
      exact (h.isClosed_iUnion (fun _ ↦ isClosed_closure)).isOpen_compl
    · intro hm
      obtain ⟨L, hl⟩ := mem_iUnion.mp hm
      exact L.property ⟨x, hl, hx⟩
    · obtain ⟨L, hl, hx⟩ := mem_sUnion.mp (hF.symm ▸ mem_univ x : x ∈ ⋃₀ F)
      have hit (k : S) (hk : x ∈ U k) : (closure L ∩ k.val).Nonempty :=
        by_contra fun hn ↦ hk (mem_iUnion.mpr ⟨⟨⟨L, hl⟩, hn⟩, subset_closure hx⟩)
      exact hij (hs _ hl i j (hit i hi) (hit j hj))

/-- Apply collectionwise normality to the product with the unit interval. -/
theorem countablyParacompact_covers [h : ProximalSpace X] : CountablyParacompactSpace X := by
  have := h.prod (of_pseudometrizable (X := unitInterval))
  have := collectionwiseNormal (X := X × unitInterval)
  exact countablyParacompactSpace_of_normalSpace_prod_unitInterval

end TopologyByExample.ProximalSpace

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.ProximalDiagonal
section _Consolidated_012

/-!
# Proximal spaces are strongly collectionwise normal

Run the winning strategy on two plays which agree in every even round.
A locally finite splitting can stop when a set has its square inside the
given diagonal neighbourhood. On an infinite branch the two plays must
have a common limit, which rules out bad pairs on every odd round.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

noncomputable section

open Filter Set Topology TopologicalSpace UniformSpace
open scoped Uniformity

namespace TopologyByExample.ProximalSpace

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem root_of_small_cover {ι : Type*} [NormalSpace X] (R : X → X → Prop)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hu : ⋃ i, U i = univ)
    (hf : LocallyFinite U) (hs : ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, R x y) :
    ∃ S, DiagonalNeighbourhood S ∧ ∀ x y z, S x y → S y z → R x z := by
  obtain ⟨C, hc, hC, hsub⟩ := exists_iUnion_eq_closed_subset ho hf.point_finite hu
  let S (x y : X) := ∀ i, (x ∈ C i → y ∈ U i) ∧ (y ∈ C i → x ∈ U i)
  refine ⟨S, fun x ↦ ?_, fun x y z hxy hyz ↦ ?_⟩
  · let A := {i | x ∈ C i}
    let W := (⋂ i ∈ A, U i) ∩ (⋃ i : ↥(Aᶜ), C i)ᶜ
    have hf' := hf.subset hsub
    have hw : IsOpen W := ((hf'.point_finite x).isOpen_biInter fun i _ ↦ ho i).inter
      (((hf'.comp_injective (g := fun i : ↥(Aᶜ) ↦ i.val) Subtype.val_injective).isClosed_iUnion
        (fun _ ↦ hC _)).isOpen_compl)
    refine ⟨W, hw, ⟨mem_iInter₂.mpr (fun i hi ↦ hsub i hi), ?_⟩, fun y hy z hz i ↦ ?_⟩
    · exact fun h ↦ by obtain ⟨i, hi⟩ := mem_iUnion.mp h; exact i.property hi
    have aux (a b : X) (ha : a ∈ W) (hb : b ∈ W) (h : a ∈ C i) : b ∈ U i := by
      have hi : i ∈ A := by_contra fun hn ↦ ha.2 (mem_iUnion.mpr ⟨⟨i, hn⟩, h⟩)
      exact mem_iInter₂.mp hb.1 i hi
    exact ⟨aux y z hy hz, aux z y hz hy⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hc y
  exact hs i x ((hxy i).2 hi) z ((hyz i).1 hi)

private def mix (s : ℕ → X × X) (n : ℕ) : X :=
  if n % 2 = 0 then (s n).1 else (s n).2

private theorem common [RegularSpace X] (R : X → X → Prop) (hr : DiagonalNeighbourhood R)
    (s : ℕ → X × X) {a b : X}
    (ha : Tendsto (fun n ↦ (s n).1) atTop (𝓝 a))
    (hb : Tendsto (mix s) atTop (𝓝 b)) : ∃ n, R (s n).1 (s n).2 := by
  have ht : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ by change n ≤ 2 * n; omega) tendsto_id
  have he : (fun n : ℕ ↦ (s n).1) ∘ (fun n ↦ 2 * n) = mix s ∘ (fun n ↦ 2 * n) := by
    ext n
    simp [mix]
  have h := ha.comp ht
  rw [he] at h
  have heq : 𝓝 a = 𝓝 b := tendsto_nhds_unique_inseparable h (hb.comp ht)
  rw [← heq] at hb
  obtain ⟨U, ho, hu, hU⟩ := hr a
  obtain ⟨k, hk⟩ := eventually_atTop.mp
    ((ha.eventually (ho.eventually_mem hu)).and (hb.eventually (ho.eventually_mem hu)))
  let n := 2 * k + 1
  obtain ⟨h₁, h₂⟩ := hk n (by unfold n; omega)
  rw [mix, ite_eq_right (by unfold n; omega)] at h₂
  exact ⟨n, hU _ h₁ _ h₂⟩

private theorem prod_finite {V : X → Set X} (hf : LocallyFinite V) :
    LocallyFinite (fun i : X × X ↦ V i.1 ×ˢ V i.2) := by
  rintro ⟨x, y⟩
  obtain ⟨U, hu, hU⟩ := hf x
  obtain ⟨W, hw, hW⟩ := hf y
  refine ⟨U ×ˢ W, prod_mem_nhds hu hw, (hU.prod hW).subset ?_⟩
  rintro i ⟨p, hp, hp'⟩
  exact ⟨⟨p.1, hp.1, hp'.1⟩, ⟨p.2, hp.2, hp'.2⟩⟩

private def diag (L : Set (X × X)) : Set X := {x | (x, x) ∈ L}

/-- Every diagonal neighbourhood on a proximal space admits a locally finite
open cover by sets whose squares are inside the neighbourhood. -/
public theorem diagonal_cover [h : ProximalSpace X] (R : X → X → Prop)
    (hr : DiagonalNeighbourhood R) :
    ∃ (ι : Type u) (U : ι → Set X), (∀ i, IsOpen (U i)) ∧ ⋃ i, U i = univ ∧
      LocallyFinite U ∧ ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, R x y := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact ⟨X, fun _ ↦ ∅, fun _ ↦ isOpen_empty, eq_univ_of_forall fun x ↦ isEmptyElim x,
      fun x ↦ isEmptyElim x, fun i ↦ isEmptyElim i⟩
  | inr he =>
  let x₀ := he.some
  obtain ⟨u, heq, D, hu, win⟩ := h.out
  subst_vars
  choose V ho hv hf hs using fun n (t : ℕ → X × X) ↦ small_cover
    (inter_mem (hu n (past (fun k ↦ (t k).1) n)) (hu n (past (mix t) n)))
  let stop (L : Set (X × X)) := ∀ x ∈ diag L, ∀ y ∈ diag L, R x y
  have ex (L : Set (X × X)) : ∃ p : X × X, ¬stop L →
      p.1 ∈ diag L ∧ p.2 ∈ diag L ∧ ¬R p.1 p.2 := by
    by_cases hl : stop L
    · exact ⟨(x₀, x₀), fun hn ↦ (hn hl).elim⟩
    unfold stop at hl
    push Not at hl
    obtain ⟨x, hx, y, hy, hn⟩ := hl
    exact ⟨(x, y), fun _ ↦ ⟨hx, hy, hn⟩⟩
  choose pick hp using ex
  let T : Splitting (X × X) :=
    ⟨fun n t i ↦ V n t i.1 ×ˢ V n t i.2, stop, fun _ ↦ pick,
      fun n t i ↦ (ho n t i.1).prod (ho n t i.2),
      fun n t ↦ iUnion_eq_univ_iff.mpr fun p ↦ by
        obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp (hv n t) p.1
        obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp (hv n t) p.2
        exact ⟨(i, j), hi, hj⟩, fun n t ↦ prod_finite (hf n t)⟩
  let t₀ : ℕ → X × X := fun _ ↦ (x₀, x₀)
  have good (z : X) : T.Good (z, z) 0 t₀ univ := by
    by_contra hb
    obtain ⟨s, U, hall⟩ := T.branch hb
    let a (n : ℕ) := (s n).1
    let b := mix s
    have pair (n : ℕ) :
        a n ∈ diag (U (n + 1)) ∧ b n ∈ diag (U (n + 1)) ∧ ¬R (s n).1 (s n).2 := by
      obtain ⟨hn, _, _, _, he⟩ := hall n
      have hh := hp _ hn
      change s n = pick _ at he
      unfold a b mix
      rw [he]
      split <;> exact ⟨hh.1, by tauto, hh.2.2⟩
    have legal (n : ℕ) (x y : X) (hx : x ∈ diag (U (n + 1)))
        (hy : (y, y) ∈ closure (U (n + 1))) :
        (x, y) ∈ D n (past a n) ∩ D n (past b n) := by
      obtain ⟨i, hi⟩ := (hall n).2.2.2.1
      let t := fun k ↦ if k < n then s k else t₀ k
      have ha : past (fun k ↦ (t k).1) n = past a n := by
        ext k
        simp [past, t, a]
      have hb : past (mix t) n = past b n := by
        ext k
        simp [past, t, b, mix]
      rw [← ha, ← hb]
      have hy' : (y, y) ∈ closure (V n t i.1 ×ˢ V n t i.2) := closure_mono hi hy
      rw [closure_prod_eq] at hy'
      exact hs n t i.1 _ (subset_closure (hi (a := (x, x)) hx).1) _ hy'.1
    obtain ⟨x, hx⟩ := win a (fun n ↦ (legal n _ _ (pair n).1
      (subset_closure ((hall (n + 1)).2.2.1 (pair (n + 1)).1))).1) z
      fun n ↦ (legal n _ _ (pair n).1 (hall n).2.1).1
    obtain ⟨y, hy⟩ := win b (fun n ↦ (legal n _ _ (pair n).2.1
      (subset_closure ((hall (n + 1)).2.2.1 (pair (n + 1)).2.1))).2) z
      fun n ↦ (legal n _ _ (pair n).2.1 (hall n).2.1).2
    obtain ⟨n, hn⟩ := common R hr s hx hy
    exact (pair n).2.2 hn
  let F := {L | T.Leaf 0 t₀ univ L}
  refine ⟨F, fun L ↦ diag L.val, fun L ↦ ?_, iUnion_eq_univ_iff.mpr fun z ↦ ?_,
    fun z ↦ ?_, fun L ↦ (T.leaf_spec L.property isOpen_univ).2.2⟩
  · exact (T.leaf_spec L.property isOpen_univ).2.1.preimage (continuous_id.prodMk continuous_id)
  · obtain ⟨L, hL, hz⟩ := (good z).1 trivial
    exact ⟨⟨L, hL⟩, hz⟩
  obtain ⟨W, hw, hfin⟩ := (good z).2
  refine ⟨diag W, (continuous_id.prodMk continuous_id).continuousAt hw,
    (hfin.preimage (f := fun L : F ↦ L.val) Subtype.val_injective.injOn).subset ?_⟩
  rintro L ⟨p, hp, hp'⟩
  exact ⟨L.property, (p, p), hp, hp'⟩

/-- Proximal spaces are strongly collectionwise normal. -/
public theorem stronglyCollectionwiseNormal [ProximalSpace X] :
    StronglyCollectionwiseNormalSpace X := by
  have := collectionwiseNormal (X := X)
  constructor
  intro R hr
  obtain ⟨_, U, ho, hu, hf, hs⟩ := diagonal_cover R hr
  exact root_of_small_cover R U ho hu hf hs

end TopologyByExample.ProximalSpace

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.SinglePointBoundaries
section _Consolidated_013

/-!
# Open branches with a single boundary point

An open set whose closure adds at most one excluded point becomes clopen
after that point is removed. Such sets persist under actual arc attachments:
the new interval belongs to the branch exactly when its attachment point does.
This gives a way to distinguish the branches retained in an inverse limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X]

/-- An open branch whose closure adds at most one excluded point. -/
structure PointBoundary (U : Set X) (c : X) : Prop where
  /-- The branch is open. -/
  isOpen : IsOpen U
  /-- The specified point does not belong to the branch. -/
  not_mem : c ∉ U
  /-- There are no other boundary points. -/
  closure_subset : closure U ⊆ insert c U

/-- A branch with a single boundary point is clopen in the punctured space. -/
theorem PointBoundary.isClopen_puncture {U : Set X} {c : X} (h : PointBoundary U c) :
    IsClopen ((Subtype.val : ({c}ᶜ : Set X) → X) ⁻¹' U) := by
  refine ⟨?_, h.isOpen.preimage continuous_subtypeVal⟩
  apply isClosed_of_closure_subset
  intro x hx
  have hc : x.val ∈ closure U :=
    (closure_minimal (preimage_mono subset_closure)
      (isClosed_closure.preimage continuous_subtypeVal)) hx
  rcases h.closure_subset hc with he | hm
  · exact False.elim (x.property (mem_singleton_iff.mpr he))
  · exact hm

/-- In a second-countable locally connected space, a puncture has countably many components. -/
theorem countable_puncture_components [T1Space X] [SecondCountableTopology X]
    [LocallyConnectedSpace X] (c : X) : Countable (ConnectedComponents ({c}ᶜ : Set X)) := by
  let : LocallyConnectedSpace ({c}ᶜ : Set X) :=
    isClosed_singleton.isOpen_compl.locallyConnectedSpace
  let : SeparableSpace (ConnectedComponents ({c}ᶜ : Set X)) :=
    ConnectedComponents.isQuotientMap_coe.separableSpace
  exact separableSpace_iff_countable.mp inferInstance

namespace ArcAttachment

variable [T2Space X] (p : X)

/-- The newly attached open arm has only the attachment point in its boundary. -/
theorem pointBoundary_newArm : PointBoundary {z : Space p | height p z ≠ 0} (base p p) := by
  refine ⟨(isClosed_singleton.preimage (height p).continuous).isOpen_compl, ?_, ?_⟩
  · simp [height, base]
  · intro z hz
    by_cases ht : height p z = 0
    · have hp : projection p z = p := by
        apply closure_minimal (t := projection p ⁻¹' {p}) ?_
          (isClosed_singleton.preimage (projection p).continuous) hz
        intro w hw
        exact w.property.resolve_left hw
      exact Or.inl (Subtype.ext (Prod.ext hp ht))
    · exact Or.inr ht

omit [T2Space X] in
/-- A one-point boundary is retained exactly under an actual arc attachment. -/
theorem PointBoundary.preimage_projection {U : Set X} {c : X} (h : PointBoundary U c) :
    PointBoundary (projection p ⁻¹' U) (base p c) := by
  refine ⟨h.isOpen.preimage (projection p).continuous, h.not_mem, ?_⟩
  intro z hz
  have hproj : projection p z ∈ closure U :=
    closure_minimal (preimage_mono subset_closure)
      (isClosed_closure.preimage (projection p).continuous) hz
  rcases h.closure_subset hproj with hc | hU
  · by_cases ht : height p z = 0
    · exact Or.inl (Subtype.ext (Prod.ext hc ht))
    · have hzP : projection p z = p := z.property.resolve_left ht
      have hcp : c = p := hc.symm.trans hzP
      let V : Set (Space p) := {w | height p w ≠ 0}
      have hVo : IsOpen V := (isClosed_singleton.preimage (height p).continuous).isOpen_compl
      obtain ⟨w, hwV, hwU⟩ := mem_closure_iff.mp hz V hVo ht
      have hwP : projection p w = p := w.property.resolve_left hwV
      change projection p w ∈ U at hwU
      rw [hwP, ← hcp] at hwU
      exact False.elim (h.not_mem hwU)
  · exact Or.inr hU

end ArcAttachment
end DendriteTheory

namespace SequentialInverseLimit

open DendriteTheory

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- A compatible tail of one-point boundaries gives a one-point boundary in the inverse limit. -/
theorem pointBoundary_limit (c : Limit f) (n : ℕ) (U : ∀ m, Set (X m))
    (hU : ∀ m, n ≤ m → PointBoundary (U m) (c.val m))
    (hbond : ∀ m, n ≤ m → U (m + 1) = f m ⁻¹' U m) :
    PointBoundary (projection f n ⁻¹' U n) c := by
  have hmem (m : ℕ) (hnm : n ≤ m) (z : Limit f) :
      projection f m z ∈ U m ↔ projection f n z ∈ U n := by
    induction m, hnm using Nat.le_induction with
    | base => rfl
    | succ m hnm ih =>
      rw [hbond m hnm]
      change f m (projection f (m + 1) z) ∈ U m ↔ _
      rw [bonding_projection]
      exact ih
  refine ⟨(hU n le_rfl).isOpen.preimage (projection f n).continuous,
    (hU n le_rfl).not_mem, ?_⟩
  intro z hz
  by_cases hzU : projection f n z ∈ U n
  · exact Or.inr hzU
  · apply Or.inl
    have heq (m : ℕ) (hnm : n ≤ m) : projection f m z = projection f m c := by
      have hsub : projection f n ⁻¹' U n ⊆ projection f m ⁻¹' closure (U m) :=
        fun w hw ↦ subset_closure ((hmem m hnm w).mpr hw)
      have hzcl := closure_minimal hsub
        (isClosed_closure.preimage (projection f m).continuous) hz
      rcases (hU m hnm).closure_subset hzcl with he | hu
      · exact he
      · exact False.elim (hzU ((hmem m hnm z).mp hu))
    apply Subtype.ext
    funext m
    rcases le_total n m with hnm | hmn
    · exact heq m hnm
    · exact projection_eq_of_le f hmn (heq n le_rfl)

end SequentialInverseLimit
end TopologyByExample

end
end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.SinglePointUnique
section _Consolidated_014

/-!
# Uniqueness of limits after adding a point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace SinglePointUnique

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem reflect {i : X → Y} (hi : Function.Injective i) (hc : Continuous i)
    [h : UniqueSequentialLimitsSpace Y] : UniqueSequentialLimitsSpace X :=
  ⟨fun ha hb ↦ hi (h.eq_of_tendsto ((hc.tendsto _).comp ha) ((hc.tendsto _).comp hb))⟩

/-- The original space embeds in the one-point compactification. -/
theorem opc [UniqueSequentialLimitsSpace (OnePoint X)] : UniqueSequentialLimitsSpace X :=
  reflect OnePoint.coe_injective OnePoint.continuous_coe

private theorem tail {i : X → Y} (hi : IsOpenEmbedding i) {u : ℕ → Y} {x : X}
    (hu : Tendsto u atTop (𝓝 (i x))) :
    ∃ v : ℕ → X, ∃ N : ℕ, (∀ n, i (v n) = u (n+N)) ∧ Tendsto v atTop (𝓝 x) := by
  obtain ⟨N,hN⟩ := eventually_atTop.mp
    (hu.eventually (hi.isOpen_range.mem_nhds (mem_range_self x)))
  choose v hv using fun n ↦ (show ∃ z, i z = u (n + N) from hN _ (Nat.le_add_left N n))
  refine ⟨v,N,hv,hi.isEmbedding.tendsto_nhds_iff.mpr ?_⟩
  simpa [Function.comp_def,hv] using hu.comp (tendsto_add_atTop_nat N)

private theorem discrete_part [T1Space Y] [SequentiallyDiscreteSpace X]
    {i : X → Y} (hi : IsOpenEmbedding i) {p : Y} (h : ∀ y, y = p ∨ y ∈ range i) :
    UniqueSequentialLimitsSpace Y := by
  have aux {u : ℕ → Y} {x : X} {y : Y}
      (hx : Tendsto u atTop (𝓝 (i x))) (hy : Tendsto u atTop (𝓝 y)) : i x = y := by
    obtain ⟨v,N,hv,ht⟩ := tail hi hx
    by_contra he
    have hm := (hy.comp (tendsto_add_atTop_nat N)).eventually
      (isOpen_compl_singleton.mem_nhds (show y ∈ ({i x} : Set Y)ᶜ from Ne.symm he))
    obtain ⟨n,hn,hne⟩ :=
      ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto v x ht).and hm).exists
    exact hne ((hv n).symm.trans (congrArg i hn))
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  rcases h a with rfl|⟨x,rfl⟩
  · rcases h b with rfl|⟨y,rfl⟩
    · rfl
    exact (aux hb ha).symm
  exact aux ha hb

open CofinitePoint in
/-- The extension has unique limits exactly when the original space is sequentially discrete. -/
theorem cofinitePoint_iff :
    UniqueSequentialLimitsSpace (CofinitePoint X) ↔ SequentiallyDiscreteSpace X := by
  constructor
  · intro h
    have := t1Space_of_uniqueSequentialLimitsSpace (X := CofinitePoint X)
    have := (CofinitePoint.t1Space_iff (X := X)).mp this
    apply CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    rintro ⟨⟨f,x,hf,ht⟩⟩
    have hc := (openEmbedding.injective.comp hf).tendsto_cofinite.mono_right cofinite_le
    rw [Nat.cofinite_eq_atTop] at hc
    cases h.eq_of_tendsto hc ((openEmbedding.continuous.tendsto x).comp ht)
  · intro _
    have := uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace (X := X)
    have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
    have := (CofinitePoint.t1Space_iff (X := X)).mpr this
    refine discrete_part openEmbedding (p := point) ?_
    rintro (_|x)
    · exact Or.inl rfl
    exact Or.inr ⟨x,rfl⟩

open RealsCocountablePoint in
/-- The real part is open, sequentially closed and Hausdorff. -/
theorem reals : UniqueSequentialLimitsSpace RealsCocountablePoint := by
  have aux {u : ℕ → RealsCocountablePoint} {x : ℝ} {y : RealsCocountablePoint}
      (hx : Tendsto u atTop (𝓝 (ofReal x))) (hy : Tendsto u atTop (𝓝 y)) :
      ofReal x = y := by
    obtain ⟨v,N,hv,ht⟩ := tail isOpenEmbedding_ofReal hx
    have h : Tendsto (ofReal ∘ v) atTop (𝓝 y) := by
      simpa [Function.comp_def,hv] using hy.comp (tendsto_add_atTop_nat N)
    obtain ⟨z,rfl⟩ := isSeqClosed_range_ofReal (fun n ↦ mem_range_self (v n)) h
    exact congrArg ofReal
      (tendsto_nhds_unique ht (isOpenEmbedding_ofReal.isEmbedding.tendsto_nhds_iff.mpr h))
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  rcases eq_infty_or_exists a with rfl|⟨x,rfl⟩
  · rcases eq_infty_or_exists b with rfl|⟨y,rfl⟩
    · rfl
    exact (aux hb ha).symm
  exact aux ha hb

open CompactUltrafilterTopology

/-- The compactified ultrafilter topology has unique sequential limits. -/
theorem ultra : UniqueSequentialLimitsSpace CompactUltrafilterTopology := by
  let e := UltrafilterTopology.equivNat (hyperfilter ℕ)
  have := UltrafilterTopology.anticompactSpace_hyperfilter
  have := UltrafilterTopology.t1Space_hyperfilter
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := UltrafilterTopology (hyperfilter ℕ))
  have he : IsOpenEmbedding (nat ∘ e) := by
    apply IsOpenEmbedding.of_continuous_injective_isOpenMap _
      (nat_injective.comp e.injective)
    · intro S hs
      rcases UltrafilterTopology.isOpen_iff.mp hs with h|rfl
      · refine CompactUltrafilterTopology.isOpen_iff.mpr (Or.inr ⟨?_,?_⟩)
        · refine mem_of_superset (UltrafilterTopology.mem_filter.mp h) fun n hn ↦ ?_
          exact ⟨e.symm n,hn,by simp⟩
        · rintro ⟨x,_,hx⟩
          exact (nat_ne_infty _ hx).elim
      simp
    · refine continuous_def.mpr fun U ho ↦ ?_
      rcases CompactUltrafilterTopology.isOpen_iff.mp ho with rfl|⟨hu,_⟩
      · simp
      exact UltrafilterTopology.isOpen_iff.mpr (Or.inl (UltrafilterTopology.mem_filter.mpr hu))
  refine discrete_part he (p := infty) ?_
  rintro ⟨_|n⟩
  · exact Or.inl rfl
  exact Or.inr ⟨e.symm n,by simp [nat]⟩

/-- The positive integers and infinity form a compact set missing a closure point. -/
theorem not_kc : ¬ KCSpace CompactUltrafilterTopology := by
  intro h
  let u (n : ℕ) := nat (n + 1)
  have ht : Tendsto u atTop (𝓝 infty) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    have hf := ((CompactUltrafilterTopology.isOpen_iff.mp ho).resolve_left
      (Set.Nonempty.ne_empty ⟨_,hu⟩)).2 hu
    have hg : ∀ᶠ n : ℕ in atTop, nat n ∈ U := by
      rw [← Nat.cofinite_eq_atTop]
      exact hf
    exact (tendsto_add_atTop_nat 1).eventually hg
  have hc := h.isClosed_of_isCompact _ ht.isCompact_insert_range
  have hm : nat 0 ∈ (insert infty (range u))ᶜ := by
    rintro (he|⟨n,he⟩)
    · exact nat_ne_infty _ he
    exact Nat.succ_ne_zero _ (nat_injective he)
  have hf := ((CompactUltrafilterTopology.isOpen_iff.mp hc.isOpen_compl).resolve_left
    (Set.Nonempty.ne_empty ⟨_,hm⟩)).1
  obtain ⟨n,hn,hne⟩ := Filter.nonempty_of_mem (inter_mem hf
    (hyperfilter_le_cofinite (eventually_cofinite_ne 0)))
  cases n with
  | zero => exact hne rfl
  | succ n => exact hn (Or.inr ⟨n,rfl⟩)

end SinglePointUnique

end TopologyByExample

end

end _Consolidated_014
