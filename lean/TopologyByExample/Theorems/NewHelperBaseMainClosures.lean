/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.MetricSpace.Cauchy
public import TopologyByExample.Operators.CoreOnePointTransfers
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.MarkerSeparation
public import TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakTightness
public import TopologyByExample.Spaces.VanMillPolBaire.BaireStationary
public import TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.UniqueSequentialLimits
import all TopologyByExample.Spaces.WilanskyUltrafilterSpace
import all TopologyByExample.Spaces.NovakCofiniteExtension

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

/-- Every nonempty open subset of `NovakCofiniteExtension.Space` is injectively path connected. -/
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

/-- `NovakCofiniteExtension.Space` is injectively path connected. -/
theorem novakCofiniteExtension_injectivelyPathConnected :
    InjectivelyPathConnectedSpace Spaces.NovakCofiniteExtension.Space := by
  have : InjectivelyPathConnectedSpace (univ : Set Spaces.NovakCofiniteExtension.Space) :=
    injectivelyPathConnectedSpace_of_isOpen isOpen_univ
  exact injectivelyPathConnectedSpace_of_homeomorph
    (Homeomorph.Set.univ Spaces.NovakCofiniteExtension.Space) inferInstance

/-- `NovakCofiniteExtension.Space` is locally injectively path connected. -/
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
