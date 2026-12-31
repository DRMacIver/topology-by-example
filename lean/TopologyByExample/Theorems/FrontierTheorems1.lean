/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Tactic.TypeStar

/-!
# Order, convergence and the structure of open sets

A collection of elementary ZFC implications connecting B-spaces, C-spaces,
generic points, endomorphism countability, partition topologies, door spaces,
Noetherian arc-connected spaces, and spaces in which countable sets are closed.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-! ### 1. Homogeneous B-spaces are first-countable -/

/-- A homogeneous B-space has a least open neighbourhood at every point, so it is
first-countable. -/
theorem firstCountableTopology_of_bSpace_of_homogeneous
    [hB : BSpace X] [hH : HomogeneousSpace X] : FirstCountableTopology X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨y, -, hSopen, -⟩ := hB.exists_open_saturation univ isOpen_univ x trivial
  have hS_least : ∀ U : Set X, IsOpen U → y ∈ U → saturation ({y} : Set X) ⊆ U :=
    fun U hU hyU _ hz ↦ hz U ⟨hU, singleton_subset_iff.mpr hyU⟩
  obtain ⟨e, hey⟩ := hH.out y x
  have hEx_open : IsOpen (e '' saturation ({y} : Set X)) := e.isOpenMap _ hSopen
  have hEx_mem : x ∈ e '' saturation ({y} : Set X) :=
    ⟨y, subset_saturation _ (mem_singleton y), hey⟩
  have hnhds : 𝓝 x = 𝓟 (e '' saturation ({y} : Set X)) := by
    refine le_antisymm ?_ ?_
    · rw [le_principal_iff]
      exact hEx_open.mem_nhds hEx_mem
    · intro U hU
      obtain ⟨V, hVU, hVopen, hxV⟩ := mem_nhds_iff.mp hU
      refine mem_principal.mpr fun z hz ↦ hVU ?_
      obtain ⟨w, hw, rfl⟩ := hz
      have hwy : y ∈ e ⁻¹' V := by simpa [hey] using hxV
      exact hS_least (e ⁻¹' V) (hVopen.preimage e.continuous) hwy hw
  rw [hnhds]
  infer_instance

/-! ### 2. Generic point with countably many endomorphisms is second-countable -/

/-- If a space has a generic point and only countably many continuous self-maps,
then it has only countably many open sets and is therefore second-countable. -/
theorem secondCountableTopology_of_hasGenericPoint_of_countableEndomorphisms
    [hG : HasGenericPoint X] [hE : CountableEndomorphisms X] : SecondCountableTopology X := by
  classical
  have hCountOpens : Countable (Opens X) := by
    by_cases hsub : Subsingleton X
    · have : Finite X := @Finite.of_subsingleton X hsub
      have : Finite (Set X) := inferInstance
      have : Finite (Opens X) :=
        Finite.of_injective (fun U : Opens X ↦ (U : Set X)) fun _ _ h ↦ SetLike.coe_injective h
      infer_instance
    · rw [not_subsingleton_iff_nontrivial] at hsub
      obtain ⟨p, hp⟩ := hG.out
      obtain ⟨q, hqp⟩ := exists_ne p
      let encode (U : Opens X) : C(X, X) :=
        ⟨fun x ↦ if x ∈ U then p else q, by
          rw [continuous_def]
          intro V hV
          by_cases hpV : p ∈ V
          · by_cases hqV : q ∈ V
            · have : (fun x ↦ if x ∈ U then p else q) ⁻¹' V = univ := by
                ext x; by_cases hx : x ∈ U <;> simp [hx, hpV, hqV]
              rw [this]; exact isOpen_univ
            · have : (fun x ↦ if x ∈ U then p else q) ⁻¹' V = (U : Set X) := by
                ext x; by_cases hx : x ∈ U <;> simp [hx, hpV, hqV]
              rw [this]; exact U.isOpen
          · have hp_empty : ∀ z : X, z ∉ V := fun z hz ↦
              hpV ((hp z).mem_open hV hz)
            by_cases hqV : q ∈ V
            · exact (hp_empty q hqV).elim
            · have : (fun x ↦ if x ∈ U then p else q) ⁻¹' V = ∅ := by
                ext x; by_cases hx : x ∈ U <;> simp [hx, hpV, hqV]
              rw [this]; exact isOpen_empty⟩
      have hinj : Injective encode := by
        intro U₁ U₂ h
        ext x
        have hx := congrArg (fun f : C(X, X) ↦ f x) h
        change (if x ∈ U₁ then p else q) = (if x ∈ U₂ then p else q) at hx
        by_cases h1 : x ∈ U₁ <;> by_cases h2 : x ∈ U₂ <;> simp_all [Ne.symm hqp]
      have : Countable C(X, X) := hE.out
      exact hinj.countable
  have hB : IsTopologicalBasis (range (fun U : Opens X ↦ (U : Set X))) :=
    isTopologicalBasis_of_isOpen_of_nhds
      (by rintro _ ⟨U, rfl⟩; exact U.isOpen)
      (fun x U hx hU ↦ ⟨U, ⟨⟨U, hU⟩, rfl⟩, hx, Subset.rfl⟩)
  exact ⟨⟨_, countable_range _, hB.eq_generateFrom⟩⟩

/-! ### 3. Zero-dimensional spaces with open components have a partition topology -/

/-- A zero-dimensional space in which every point has a connected neighbourhood has
every open set closed (a partition topology). -/
theorem partitionTopologySpace_of_zeroDimensional_of_openComponents
    [ZeroDimensionalSpace X] (hC : LocalHomotopy.OpenComponents X) :
    PartitionTopologySpace X := by
  constructor
  intro U hU
  rw [← closure_subset_iff_isClosed]
  intro x hx
  obtain ⟨N, hNnhds, hNconn⟩ := hC x
  obtain ⟨y, hyN, hyU⟩ :=
    mem_closure_iff_nhds.mp hx (interior N) (interior_mem_nhds.mpr hNnhds)
  have hyN' : y ∈ N := interior_subset hyN
  obtain ⟨C, hCclopen, hyC, hCsub⟩ := exists_isClopen_mem_of_isOpen hU hyU
  have hNC : x ∈ C := by
    by_contra hxC
    have := hNconn.isPreconnected C Cᶜ hCclopen.isOpen hCclopen.isClosed.isOpen_compl
      (fun z _ ↦ em (z ∈ C)) ⟨y, hyN', hyC⟩ ⟨x, mem_of_mem_nhds hNnhds, hxC⟩
    obtain ⟨z, _, hzC, hznC⟩ := this
    exact hznC hzC
  exact hCsub hNC

/-- A zero-dimensional space in which every point has a simply connected neighbourhood
has a partition topology. -/
theorem partitionTopologySpace_of_zeroDimensional_of_weakLocalSimple
    [ZeroDimensionalSpace X] (h : LocalHomotopy.WeakLocalSimple X) :
    PartitionTopologySpace X :=
  partitionTopologySpace_of_zeroDimensional_of_openComponents fun x ↦ by
    obtain ⟨s, hs, hssc⟩ := h x
    exact ⟨s, hs, isConnected_iff_connectedSpace.mpr (by
      have : SimplyConnectedSpace s := hssc
      exact inferInstance)⟩

/-- A zero-dimensional space in which every point has a contractible neighbourhood
has a partition topology. -/
theorem partitionTopologySpace_of_zeroDimensional_of_weakLocalContractible
    [ZeroDimensionalSpace X] (h : LocalHomotopy.WeakLocalContractible X) :
    PartitionTopologySpace X :=
  partitionTopologySpace_of_zeroDimensional_of_openComponents fun x ↦ by
    obtain ⟨s, hs, hsc⟩ := h x
    exact ⟨s, hs, isConnected_iff_connectedSpace.mpr (by
      have : ContractibleSpace s := hsc
      exact inferInstance)⟩

/-! ### 4. Extremally disconnected locally pseudometrizable spaces have a partition topology -/

/-- Every extremally disconnected locally pseudometrizable space has a partition
topology. -/
theorem partitionTopologySpace_of_extremallyDisconnected_of_locallyPseudoMetrizable
    [hED : ExtremallyDisconnected X] [hL : LocallyPseudoMetrizableSpace X] :
    PartitionTopologySpace X := by
  constructor
  intro U hU
  rw [← closure_subset_iff_isClosed]
  intro x hx
  obtain ⟨s, hs, hpm⟩ := hL.out x
  let V : Set X := interior s
  have hVopen : IsOpen V := isOpen_interior
  have hxV : x ∈ V := mem_interior_iff_mem_nhds.mpr hs
  have : PseudoMetrizableSpace s := hpm
  let : PseudoMetrizableSpace V :=
    (IsEmbedding.inclusion (interior_subset : V ⊆ s)).pseudoMetrizableSpace
  let : PseudoMetricSpace V := pseudoMetrizableSpacePseudoMetric V
  let x₀ : V := ⟨x, hxV⟩
  have hzero_nhds : {y : V | dist y x₀ = 0} ∈ 𝓝 x₀ := by
    by_contra hnot
    have hstep : ∀ ε : ℝ, 0 < ε → ∃ y : V, 0 < dist y x₀ ∧ dist y x₀ < ε := by
      intro ε hε
      by_contra hnone
      push Not at hnone
      refine hnot (Filter.mem_of_superset (Metric.ball_mem_nhds x₀ hε) fun y hy ↦ ?_)
      rw [Metric.mem_ball] at hy
      have hle : dist y x₀ ≤ 0 := by
        by_contra hpos
        push Not at hpos
        exact not_lt_of_ge (hnone y hpos) hy
      exact le_antisymm hle dist_nonneg
    have hseq : ∃ y : ℕ → V, (∀ n, 0 < dist (y n) x₀) ∧
        (∀ n, dist (y n) x₀ < 1 / ((n : ℝ) + 1)) ∧
        (∀ n, dist (y (n + 1)) x₀ < dist (y n) x₀ / 3) := by
      let step : ∀ (n : ℕ) (p : {y : V // 0 < dist y x₀ ∧ dist y x₀ < 1 / ((n : ℝ) + 1)}),
          {q : {y : V // 0 < dist y x₀ ∧ dist y x₀ < 1 / ((n : ℝ) + 2)} //
            dist q.val x₀ < dist p.val x₀ / 3} := by
        intro n p
        let ε := min (1 / ((n : ℝ) + 2)) (dist p.val x₀ / 3)
        have hε : 0 < ε := lt_min (by positivity) (by linarith [p.property.1])
        have hx := hstep ε hε
        exact ⟨⟨hx.choose, hx.choose_spec.1,
          lt_of_lt_of_le hx.choose_spec.2 (min_le_left _ _)⟩,
          lt_of_lt_of_le hx.choose_spec.2 (min_le_right _ _)⟩
      let pack : ∀ n : ℕ, {y : V // 0 < dist y x₀ ∧ dist y x₀ < 1 / ((n : ℝ) + 1)} :=
        Nat.rec
          (let h := hstep 1 one_pos
           ⟨h.choose, h.choose_spec.1, by simpa using h.choose_spec.2⟩)
          (fun n p ↦
            let q := (step n p).val
            ⟨q.val, q.property.1, by
              have hq : dist q.val x₀ < 1 / ((n : ℝ) + 2) := q.property.2
              have heq : (↑(n + 1) : ℝ) + 1 = (n : ℝ) + 2 := by push_cast; ring
              rw [heq]
              exact hq⟩)
      have hdec : ∀ n : ℕ, dist (pack (n + 1)).val x₀ < dist (pack n).val x₀ / 3 :=
        fun n ↦ (step n (pack n)).property
      exact ⟨fun n ↦ (pack n).val, fun n ↦ (pack n).property.1,
        fun n ↦ (pack n).property.2, hdec⟩
    obtain ⟨y, hy_pos, hy_small, hy_dec⟩ := hseq
    have hlt_pow : ∀ m n, m < n → dist (y n) x₀ < dist (y m) x₀ / 3 := by
      intro m n hmn
      have hmono : ∀ k, dist (y (m + 1 + k)) x₀ ≤ dist (y (m + 1)) x₀ := by
        intro k
        induction k with
        | zero => simp
        | succ k ih =>
          have hd := hy_dec (m + 1 + k)
          have hadd : m + 1 + (k + 1) = m + 1 + k + 1 := by omega
          rw [hadd]
          linarith [hy_pos (m + 1 + k)]
      have heq : n = m + 1 + (n - m - 1) := by omega
      rw [heq]
      exact lt_of_le_of_lt (hmono _) (hy_dec m)
    let r (n : ℕ) : ℝ := dist (y n) x₀ / 3
    have hr_pos : ∀ n, 0 < r n := fun n ↦ by dsimp [r]; linarith [hy_pos n]
    have hdisj : ∀ m n, m ≠ n → Disjoint (Metric.ball (y m) (r m)) (Metric.ball (y n) (r n)) := by
      have hlt : ∀ m n, m < n → Disjoint (Metric.ball (y m) (r m)) (Metric.ball (y n) (r n)) := by
        intro m n hmn
        rw [Set.disjoint_left]
        intro z hzm hzn
        rw [Metric.mem_ball] at hzm hzn
        have htri : dist (y m) x₀ ≤ dist z (y m) + dist z (y n) + dist (y n) x₀ := by
          have h1 := dist_triangle (y m) (y n) x₀
          have h2 := dist_triangle (y m) z (y n)
          rw [dist_comm (y m) z] at h2
          linarith
        have hlt_r : dist (y n) x₀ < dist (y m) x₀ / 3 := hlt_pow m n hmn
        dsimp [r] at hzm hzn
        linarith [hy_pos m]
      intro m n hne
      rcases lt_or_gt_of_ne hne with h | h
      · exact hlt m n h
      · exact (hlt n m h).symm
    let W : Set X := ⋃ k : ℕ, Subtype.val '' Metric.ball (y (2 * k)) (r (2 * k))
    have hWopen : IsOpen W := isOpen_iUnion fun k ↦
      hVopen.isOpenMap_subtypeVal _ Metric.isOpen_ball
    have htend : Tendsto (fun n ↦ (y n : X)) atTop (𝓝 x) := by
      have htV : Tendsto y atTop (𝓝 x₀) := by
        rw [Metric.tendsto_atTop]
        intro ε hε
        obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
        refine ⟨N, fun n hn ↦ lt_trans (hy_small n) ?_⟩
        have hNpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        rw [div_lt_iff₀ hNpos]
        have hltN : 1 / ε < (n : ℝ) + 1 :=
          lt_of_lt_of_le hN (by exact_mod_cast Nat.le_succ_of_le hn)
        have hmul := (div_lt_iff₀ hε).mp hltN
        linarith
      exact (continuous_subtypeVal.tendsto x₀).comp htV
    have htwo : Tendsto (fun k : ℕ ↦ 2 * k) atTop atTop :=
      tendsto_atTop_mono (fun k ↦ Nat.le_mul_of_pos_left k (by decide)) tendsto_id
    have htwo1 : Tendsto (fun k : ℕ ↦ 2 * k + 1) atTop atTop :=
      tendsto_atTop_mono
        (fun k ↦ Nat.le_trans (Nat.le_mul_of_pos_left k (by decide)) (Nat.le_succ _))
        tendsto_id
    have hxW : x ∈ closure W :=
      mem_closure_of_tendsto (htend.comp htwo)
        (Eventually.of_forall fun k ↦
          mem_iUnion.mpr ⟨k, y (2 * k), Metric.mem_ball_self (hr_pos _), rfl⟩)
    have hclW_open : IsOpen (closure W) := hED.open_closure W hWopen
    have hev : ∀ᶠ k in atTop, (y (2 * k + 1) : X) ∈ closure W :=
      (htend.comp htwo1) (hclW_open.mem_nhds hxW)
    obtain ⟨k, hk⟩ := hev.exists
    let O : Set X := Subtype.val '' Metric.ball (y (2 * k + 1)) (r (2 * k + 1))
    have hOopen : IsOpen O := hVopen.isOpenMap_subtypeVal _ Metric.isOpen_ball
    have hyO : (y (2 * k + 1) : X) ∈ O := ⟨y (2 * k + 1), Metric.mem_ball_self (hr_pos _), rfl⟩
    obtain ⟨z, hzO, hzW⟩ := mem_closure_iff.mp hk O hOopen hyO
    obtain ⟨z1, hz1, rfl⟩ := hzO
    obtain ⟨m, z2, hz2, hzeq⟩ := mem_iUnion.mp hzW
    have hz12 : z1 = z2 := Subtype.ext hzeq.symm
    subst hz12
    exact (Set.disjoint_left.mp (hdisj _ _ (by omega : 2 * k + 1 ≠ 2 * m)) hz1 hz2).elim
  have hB0_nhds : Subtype.val '' {y : V | dist y x₀ = 0} ∈ 𝓝 x :=
    hVopen.isOpenMap_subtypeVal.image_mem_nhds hzero_nhds
  obtain ⟨z, ⟨w, hw0, rfl⟩, hzU⟩ := mem_closure_iff_nhds.mp hx _ hB0_nhds
  have hUVopen : IsOpen ((Subtype.val : V → X) ⁻¹' U) := hU.preimage continuous_subtypeVal
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUVopen w hzU
  have hx0_mem : x₀ ∈ Metric.ball w ε := by
    rw [Metric.mem_ball, dist_comm, show dist w x₀ = 0 from hw0]
    exact hε
  exact hball hx0_mem

/-! ### 5. Sequential completely regular F-spaces have a partition topology -/

/-- Every sequential completely regular F-space has a partition topology. -/
theorem partitionTopologySpace_of_sequential_of_completelyRegular_of_fSpace
    [SequentialSpace X] [CompletelyRegularSpace X] [hF : FSpace X] :
    PartitionTopologySpace X := by
  constructor
  intro U hU
  apply IsSeqClosed.isClosed
  intro u x hu hx
  by_contra hxU
  let Good (W : Set X) (y : X) (h : C(X, ℝ)) : Prop :=
    y ∈ W ∧ h y = 1 ∧ (∀ z, 0 ≤ h z ∧ h z ≤ 1) ∧ (∀ z ∉ W, h z = 0)
  have hbump : ∀ (W : Set X), IsOpen W → ∀ y ∈ W, ∃ h : C(X, ℝ), Good W y h := by
    intro W hW y hy
    obtain ⟨f, hf, hfy, hfWc⟩ :=
      CompletelyRegularSpace.completely_regular y Wᶜ hW.isClosed_compl (fun hyc ↦ hyc hy)
    refine ⟨⟨fun z ↦ 1 - (f z : ℝ),
        continuous_const.sub (continuous_subtypeVal.comp hf)⟩, hy, ?_, ?_, ?_⟩
    · simp [hfy]
    · intro z
      have h0 : (0 : ℝ) ≤ (f z : ℝ) := (f z).property.1
      have h1 : (f z : ℝ) ≤ 1 := (f z).property.2
      change 0 ≤ 1 - (f z : ℝ) ∧ 1 - (f z : ℝ) ≤ 1
      exact ⟨by linarith, by linarith⟩
    · intro z hz
      have h1 : f z = 1 := hfWc hz
      change 1 - (f z : ℝ) = 0
      rw [h1]
      norm_num
  have hW_step : ∀ (n : ℕ) (W : Set X), IsOpen W → x ∈ W →
      ∃ (m : ℕ) (h : C(X, ℝ)), m ≥ n ∧ Good (U ∩ W) (u m) h := by
    intro n W hW hxW
    have hev : ∀ᶠ m in atTop, u m ∈ W := hx (hW.mem_nhds hxW)
    obtain ⟨m, hmW, hmn⟩ := (hev.and (eventually_ge_atTop n)).exists
    obtain ⟨h, hh⟩ := hbump (U ∩ W) (hU.inter hW) (u m) ⟨hu m, hmW⟩
    exact ⟨m, h, hmn, hh⟩
  let mkNext (n : ℕ) (prev : {hs : List C(X, ℝ) // ∀ h ∈ hs, h x = 0}) :
      {p : ℕ × C(X, ℝ) // p.fst ≥ n ∧ Good U (u p.fst) p.snd ∧
        ∀ h ∈ prev.val, ∀ z, (1 : ℝ) / 2 ≤ h z → p.snd z = 0} := by
    let W : Set X := {z | ∀ h ∈ prev.val, h z < 1 / 2}
    have hWopen : IsOpen W := by
      have : W = ⋂ h ∈ prev.val, {z | h z < 1 / 2} := by ext z; simp [W]
      rw [this]
      exact prev.val.finite_toSet.isOpen_biInter fun h _ ↦ isOpen_lt h.continuous continuous_const
    have hxW : x ∈ W := fun h hh ↦ by linarith [prev.property h hh]
    let ex := hW_step n W hWopen hxW
    let m := ex.choose
    let hm := ex.choose_spec.choose
    have hspec := ex.choose_spec.choose_spec
    exact ⟨(m, hm), hspec.1,
      ⟨hspec.2.1.1, hspec.2.2.1, hspec.2.2.2.1, fun z hz ↦ hspec.2.2.2.2 z (fun hw ↦ hz hw.1)⟩,
      fun h hh z hz ↦ hspec.2.2.2.2 z (fun hw ↦ not_lt_of_ge hz (hw.2 h hh))⟩
  let build : ∀ n : ℕ, {hs : List C(X, ℝ) // ∀ h ∈ hs, h x = 0} :=
    Nat.rec ⟨[], by simp⟩ fun n prev ↦
      let q := mkNext n prev
      ⟨prev.val ++ [q.val.snd], fun h hh ↦ by
        simp only [List.mem_append, List.mem_singleton] at hh
        rcases hh with hh | rfl
        · exact prev.property h hh
        · exact q.property.2.1.2.2.2 x hxU⟩
  let idx (n : ℕ) : ℕ := (mkNext n (build n)).val.fst
  let hseq (n : ℕ) : C(X, ℝ) := (mkNext n (build n)).val.snd
  have hmem_build : ∀ i j, i < j → hseq i ∈ (build j).val := by
    intro i j hij
    induction j with
    | zero => omega
    | succ j ih =>
      change hseq i ∈ (build j).val ++ [hseq j]
      simp only [List.mem_append, List.mem_singleton]
      rcases Nat.lt_succ_iff_lt_or_eq.mp hij with h | rfl
      · exact Or.inl (ih h)
      · exact Or.inr rfl
  let g (n : ℕ) : C(X, ℝ) :=
    ⟨fun z ↦ max 0 (2 * hseq n z - 1),
      continuous_const.max ((continuous_const.mul (hseq n).continuous).sub continuous_const)⟩
  have hg_nonneg : ∀ n z, 0 ≤ g n z := fun _ _ ↦ le_max_left _ _
  have hg_le_one : ∀ n z, g n z ≤ 1 := fun n z ↦
    max_le zero_le_one (by linarith [((mkNext n (build n)).property.2.1.2.2.1 z).2])
  have hg_one : ∀ n, g n (u (idx n)) = 1 := fun n ↦ by
    change max 0 (2 * hseq n (u (idx n)) - 1) = 1
    rw [(mkNext n (build n)).property.2.1.2.1]
    norm_num
  have hg_disj : ∀ i j, i ≠ j → ∀ z, g i z ≠ 0 → g j z = 0 := by
    have hlt : ∀ i j, i < j → ∀ z, g i z ≠ 0 → g j z = 0 := by
      intro i j hij z hi
      have hgt : (1 : ℝ) / 2 < hseq i z := by
        by_contra hle; push Not at hle
        exact hi (max_eq_left (by linarith))
      have hzero : hseq j z = 0 :=
        (mkNext j (build j)).property.2.2 (hseq i) (hmem_build i j hij) z (le_of_lt hgt)
      change max 0 (2 * hseq j z - 1) = 0
      rw [hzero]; norm_num
    intro i j hne z hi
    rcases lt_or_gt_of_ne hne with h | h
    · exact hlt i j h z hi
    · by_contra hj
      exact hi (hlt j i h z hj)
  have hsum_half : Summable (fun k : ℕ ↦ ((1 : ℝ) / 2) ^ k) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  let mkSum (off : ℕ) : C(X, ℝ) :=
    ⟨fun z ↦ ∑' k : ℕ, ((1 : ℝ) / 2) ^ k * g (2 * k + off) z,
      continuous_tsum (fun k ↦ continuous_const.mul (g (2 * k + off)).continuous) hsum_half
        (fun k z ↦ by
          rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (by positivity) (hg_nonneg _ _))]
          calc ((1 : ℝ) / 2) ^ k * g (2 * k + off) z
              ≤ ((1 : ℝ) / 2) ^ k * 1 := mul_le_mul_of_nonneg_left (hg_le_one _ _) (by positivity)
            _ = ((1 : ℝ) / 2) ^ k := mul_one _)⟩
  let fE : C(X, ℝ) := mkSum 0
  let fO : C(X, ℝ) := mkSum 1
  have hcoz_disj : Disjoint {z | fE z ≠ 0} {z | fO z ≠ 0} := by
    rw [Set.disjoint_left]
    intro z hE hO
    have hE' : ∃ k, g (2 * k + 0) z ≠ 0 := by
      by_contra hnone; push Not at hnone
      refine hE ?_
      change ∑' k : ℕ, ((1 : ℝ) / 2) ^ k * g (2 * k + 0) z = 0
      simp only [hnone, mul_zero, tsum_zero]
    have hO' : ∃ m, g (2 * m + 1) z ≠ 0 := by
      by_contra hnone; push Not at hnone
      refine hO ?_
      change ∑' m : ℕ, ((1 : ℝ) / 2) ^ m * g (2 * m + 1) z = 0
      simp only [hnone, mul_zero, tsum_zero]
    obtain ⟨k, hk⟩ := hE'
    obtain ⟨m, hm⟩ := hO'
    exact hm (hg_disj (2 * k + 0) (2 * m + 1) (by omega) z hk)
  have hmem_coz : ∀ (off k : ℕ), mkSum off (u (idx (2 * k + off))) ≠ 0 := by
    intro off k
    have hsumm :
        Summable (fun j : ℕ ↦ ((1 : ℝ) / 2) ^ j * g (2 * j + off) (u (idx (2 * k + off)))) :=
      Summable.of_nonneg_of_le
        (fun j ↦ mul_nonneg (by positivity) (hg_nonneg _ _))
        (fun j ↦ by
          calc ((1 : ℝ) / 2) ^ j * g (2 * j + off) _
              ≤ ((1 : ℝ) / 2) ^ j * 1 := mul_le_mul_of_nonneg_left (hg_le_one _ _) (by positivity)
            _ = ((1 : ℝ) / 2) ^ j := mul_one _)
        hsum_half
    have hpos : 0 < ((1 : ℝ) / 2) ^ k * g (2 * k + off) (u (idx (2 * k + off))) := by
      rw [hg_one]; positivity
    exact ne_of_gt
      (lt_of_lt_of_le hpos (hsumm.le_tsum k fun j _ ↦ mul_nonneg (by positivity) (hg_nonneg _ _)))
  have hidx_tend : ∀ off, Tendsto (fun k ↦ idx (2 * k + off)) atTop atTop := fun off ↦
    tendsto_atTop_mono
      (fun k ↦ le_trans (by omega : k ≤ 2 * k + off)
        (mkNext (2 * k + off) (build (2 * k + off))).property.1)
      tendsto_id
  have hxE : x ∈ closure {z | fE z ≠ 0} :=
    mem_closure_of_tendsto (hx.comp (hidx_tend 0)) (Eventually.of_forall fun k ↦ hmem_coz 0 k)
  have hxO : x ∈ closure {z | fO z ≠ 0} :=
    mem_closure_of_tendsto (hx.comp (hidx_tend 1)) (Eventually.of_forall fun k ↦ hmem_coz 1 k)
  exact Set.disjoint_left.mp (hF.out fE fO hcoz_disj) hxE hxO

/-- Every F-space that embeds into a W-group has a partition topology. -/
theorem partitionTopologySpace_of_embedsInWGroup_of_fSpace
    [EmbedsInWGroup X] [FSpace X] : PartitionTopologySpace X := by
  have : CompletelyRegularSpace X := EmbedsInWGroup.completelyRegular
  have : WSpace X := EmbedsInWGroup.wSpace
  have : FrechetUrysohnSpace X := WSpace.frechet
  have : SequentialSpace X := inferInstance
  exact partitionTopologySpace_of_sequential_of_completelyRegular_of_fSpace

/-! ### 6. Separable door spaces have countable dispersion sets -/

/-- Every separable door space has a countable dispersion set: the complement of a
countable dense set is discrete and hence totally disconnected. -/
theorem hasCountableDispersionSet_of_door_of_separable
    [hD : DoorSpace X] [hS : SeparableSpace X] : HasCountableDispersionSet X := by
  obtain ⟨D, hDc, hDd⟩ := hS.exists_countable_dense
  refine ⟨D, hDc, ?_⟩
  have hclosed_sub : ∀ S : Set X, S ⊆ Dᶜ → IsClosed S := by
    intro S hSsub
    rcases hD.out S with hopen | hclosed
    · by_cases hne : S.Nonempty
      · obtain ⟨x, hxS, hxD⟩ := hDd.inter_open_nonempty S hopen hne
        exact (hSsub hxS hxD).elim
      · rw [not_nonempty_iff_eq_empty.mp hne]
        exact isClosed_empty
    · exact hclosed
  intro A hAsub hAconn a ha b hb
  by_contra hne
  have hc1 : IsClosed ({a} : Set X) := hclosed_sub {a} (singleton_subset_iff.mpr (hAsub ha))
  have hc2 : IsClosed (A \ {a}) := hclosed_sub (A \ {a}) (sdiff_subset.trans hAsub)
  have hcov : A ⊆ {a} ∪ (A \ {a}) := fun z hz ↦ (em (z = a)).imp_right (fun h ↦ ⟨hz, h⟩)
  have hdisj : A ∩ ({a} ∩ (A \ {a})) = ∅ := by
    ext z
    simp only [mem_inter_iff, mem_singleton_iff, Set.mem_sdiff, mem_empty_iff_false, iff_false,
      not_and]
    rintro _ rfl _ hne'
    exact hne' rfl
  rcases isPreconnected_iff_subset_of_disjoint_closed.mp hAconn {a} (A \ {a}) hc1 hc2 hcov hdisj
      with h | h
  · exact hne (mem_singleton_iff.mp (h hb)).symm
  · exact (h ha).2 rfl

/-! ### 7–8. Noetherian arc-connected and locally arc-connected spaces -/

private theorem subsingleton_of_noetherian_of_arcConnected
    [NoetherianSpace X] [ArcConnectedSpace X] : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hne
  obtain ⟨f, hf⟩ := ArcConnectedSpace.exists_arc x y hne
  let Iopen : Set unitInterval := {t | (t : ℝ) < 1}
  have hcomp : IsCompact (f '' Iopen) := NoetherianSpace.isCompact _
  have hU_open_in : ∀ n : ℕ, IsOpen {t : unitInterval | (t : ℝ) < 1 - 1 / ((n : ℝ) + 2)} :=
    fun _ ↦ isOpen_lt continuous_subtypeVal continuous_const
  have hIcomp : IsCompact Iopen := by
    rw [hf.isInducing.isCompact_iff]
    exact hcomp
  obtain ⟨t, ht⟩ := hIcomp.elim_finite_subcover
    (fun n : ℕ ↦ {z : unitInterval | (z : ℝ) < 1 - 1 / ((n : ℝ) + 2)})
    hU_open_in
    (fun z hz ↦ by
      have hpos : (0 : ℝ) < 1 - (z : ℝ) := by linarith [show (z : ℝ) < 1 from hz]
      obtain ⟨n, hn⟩ := exists_nat_gt (1 / (1 - (z : ℝ)))
      refine mem_iUnion.mpr ⟨n, ?_⟩
      change (z : ℝ) < 1 - 1 / ((n : ℝ) + 2)
      have hdenom : (0 : ℝ) < (n : ℝ) + 2 := by positivity
      have hlt : 1 / ((n : ℝ) + 2) < 1 - (z : ℝ) := by
        rw [div_lt_iff₀ hdenom]
        have h1 : 1 / (1 - (z : ℝ)) < (n : ℝ) + 2 := lt_trans hn (by linarith)
        have h2 := (div_lt_iff₀ hpos).mp h1
        linarith
      linarith)
  let M : ℕ := t.sup id
  have hpt : (⟨1 - 1 / ((M : ℝ) + 2), by
      constructor
      · have : (1 : ℝ) / ((M : ℝ) + 2) ≤ 1 := by rw [div_le_one (by positivity)]; linarith
        linarith
      · have : (0 : ℝ) < 1 / ((M : ℝ) + 2) := by positivity
        linarith⟩ : unitInterval) ∈ Iopen := by
    change 1 - 1 / ((M : ℝ) + 2) < 1
    have : (0 : ℝ) < 1 / ((M : ℝ) + 2) := by positivity
    linarith
  obtain ⟨n, hnM, hmem⟩ := mem_iUnion₂.mp (ht hpt)
  have hleM : n ≤ M := Finset.le_sup (f := id) hnM
  change 1 - 1 / ((M : ℝ) + 2) < 1 - 1 / ((n : ℝ) + 2) at hmem
  have hle : (1 : ℝ) / ((M : ℝ) + 2) ≤ 1 / ((n : ℝ) + 2) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hleM 2)
  linarith

/-- A Noetherian arc-connected space has at most one point and hence finitely many
open sets. -/
theorem finite_opens_of_noetherian_of_arcConnected
    [NoetherianSpace X] [ArcConnectedSpace X] : Finite (Opens X) := by
  have hsub : Subsingleton X := subsingleton_of_noetherian_of_arcConnected
  have : Finite X := @Finite.of_subsingleton X hsub
  have : Finite (Set X) := inferInstance
  exact Finite.of_injective (fun U : Opens X ↦ (U : Set X)) fun _ _ h ↦ SetLike.coe_injective h

/-- Every Noetherian locally arc-connected space is discrete. -/
theorem discreteTopology_of_noetherian_of_locallyArcConnected
    [NoetherianSpace X] [hL : LocallyArcConnectedSpace X] : DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  obtain ⟨V, hVopen, hxV, -, hVarc⟩ := hL.exists_open x univ isOpen_univ trivial
  have : NoetherianSpace V :=
    noetherianSpace_iff_isCompact.mpr fun s ↦ by
      rw [IsInducing.subtypeVal.isCompact_iff]
      exact NoetherianSpace.isCompact (Subtype.val '' s)
  have : ArcConnectedSpace V := hVarc
  have hsub : Subsingleton V := subsingleton_of_noetherian_of_arcConnected
  have hVeq : V = {x} := by
    ext y
    exact ⟨fun hy ↦ congrArg Subtype.val (@Subsingleton.elim V hsub ⟨y, hy⟩ ⟨x, hxV⟩),
      fun hy ↦ hy ▸ hxV⟩
  exact hVeq ▸ hVopen

/-! ### 9. Spaces with countable sets closed and σ-relatively compact are discrete -/

/-- If every countable subset is closed and the space is a countable union of
relatively compact pieces, then the space is countable and discrete. -/
theorem discreteTopology_of_countableSetsClosed_of_sigmaRelative
    [hC : CountableSetsClosed X] [hR : CoverGames.SigmaRelative X] : DiscreteTopology X := by
  obtain ⟨s, hunion, hrel⟩ := hR.out
  have hfin : ∀ n, (s n).Finite := by
    intro n
    by_contra hinf
    let e : ℕ ↪ s n := Set.Infinite.natEmbedding (s n) (Set.not_finite.mp hinf)
    let g (k : ℕ) : X := (e k).val
    have hg_inj : Injective g := fun a b h ↦ e.injective (Subtype.ext h)
    have hg_mem : ∀ k, g k ∈ s n := fun k ↦ (e k).property
    let S : Set X := range g
    have hS_cnt : S.Countable := countable_range g
    let U : Set (Set X) := {Sᶜ} ∪ range (fun k : ℕ ↦ (S \ {g k})ᶜ)
    have hU_legal : CoverGames.Legal .point U := by
      refine ⟨⟨Sᶜ, Or.inl rfl⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
      · rintro _ (rfl | ⟨k, rfl⟩)
        · exact (hC.out S hS_cnt).isOpen_compl
        · exact (hC.out (S \ {g k}) (hS_cnt.mono sdiff_subset)).isOpen_compl
      · intro _ hx
        obtain ⟨x, rfl⟩ := hx
        by_cases hxS : x ∈ S
        · obtain ⟨k, rfl⟩ := hxS
          exact ⟨(S \ {g k})ᶜ, Or.inr ⟨k, rfl⟩, singleton_subset_iff.mpr fun h ↦ h.2 rfl⟩
        · exact ⟨Sᶜ, Or.inl rfl, singleton_subset_iff.mpr hxS⟩
    obtain ⟨V, hVU, hVfin, hVcov⟩ := hrel n U hU_legal
    have hbad : ∃ k : ℕ, (S \ {g k})ᶜ ∉ V := by
      by_contra hall
      push Not at hall
      have hinj : Injective (fun k : ℕ ↦ (S \ {g k})ᶜ) := by
        intro a b hab
        have hEq : S \ {g a} = S \ {g b} := compl_injective hab
        by_contra hne
        have hga : g a ∈ S \ {g b} := ⟨⟨a, rfl⟩, fun h ↦ hne (hg_inj h)⟩
        rw [← hEq] at hga
        exact hga.2 rfl
      exact hVfin.not_infinite (infinite_of_injective_forall_mem hinj hall)
    obtain ⟨k, hk⟩ := hbad
    obtain ⟨u, huV, hgu⟩ := mem_sUnion.mp (hVcov (hg_mem k))
    rcases hVU huV with rfl | ⟨j, rfl⟩
    · exact hgu ⟨k, rfl⟩
    · by_cases hjk : j = k
      · subst hjk; exact hk huV
      · exact hgu ⟨⟨k, rfl⟩, fun h ↦ hjk (hg_inj h).symm⟩
  have hcnt : Countable X := by
    rw [← Set.countable_univ_iff, ← hunion]
    exact countable_iUnion fun n ↦ (hfin n).countable
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  have hc : IsClosed ({x}ᶜ : Set X) := hC.out {x}ᶜ (to_countable _)
  simpa using hc.isOpen_compl

/-! ### 10. C-spaces without nontrivial convergent sequences are B-spaces -/

/-- A C-space with no nontrivial convergent sequence has an open principal upper set
in every open neighbourhood of every point (a B-space). -/
theorem bSpace_of_cSpace_of_not_hasNontrivialConvergentSequence
    [hC : CSpace X] (hN : ¬ HasNontrivialConvergentSequence X) : BSpace X := by
  constructor
  intro U hU x hx
  by_contra hnone
  push Not at hnone
  have hnot_self : ∀ z ∈ U, x ∈ interior (saturation ({z} : Set X)) →
      z ∉ interior (saturation ({z} : Set X)) := by
    intro z hzU hxz hzz
    have hsat_eq : saturation ({z} : Set X) = interior (saturation ({z} : Set X)) := by
      refine subset_antisymm ?_ interior_subset
      intro w hw
      exact hw _ ⟨isOpen_interior, singleton_subset_iff.mpr hzz⟩
    have hopen : IsOpen (saturation ({z} : Set X)) := hsat_eq ▸ isOpen_interior
    exact hnone z hzU hopen (interior_subset hxz)
  let pack : ℕ → {z : X // z ∈ U ∧ x ∈ interior (saturation ({z} : Set X))} :=
    Nat.rec
      (let h0 := hC.exists_mem_interior_saturation U hU x hx
       ⟨h0.choose, h0.choose_spec.1, h0.choose_spec.2⟩)
      (fun _ prev ↦
        let hsub : interior (saturation ({prev.val} : Set X)) ⊆ U := by
          intro w hw
          exact (interior_subset hw) U ⟨hU, singleton_subset_iff.mpr prev.property.1⟩
        let hn := hC.exists_mem_interior_saturation _ isOpen_interior x prev.property.2
        ⟨hn.choose, hsub hn.choose_spec.1, hn.choose_spec.2⟩)
  let y (n : ℕ) : X := (pack n).val
  have hsat_mono : ∀ {a b : X}, b ∈ saturation ({a} : Set X) →
      saturation ({b} : Set X) ⊆ saturation ({a} : Set X) := by
    intro a b hab w hw V hV
    exact hw V ⟨hV.1, singleton_subset_iff.mpr (hab V hV)⟩
  have hstep_mem : ∀ n, y (n + 1) ∈ interior (saturation ({y n} : Set X)) := fun n ↦
    (hC.exists_mem_interior_saturation _ isOpen_interior x (pack n).property.2).choose_spec.1
  have hlt_mem : ∀ m n, m < n → y n ∈ interior (saturation ({y m} : Set X)) := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ n ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hmn with h | rfl
      · exact interior_mono (hsat_mono (interior_subset (ih h))) (hstep_mem n)
      · exact hstep_mem m
  have hinj : Injective y := by
    have hlt : ∀ m n, m < n → y m ≠ y n := fun m n hmn heq ↦
      hnot_self (y m) (pack m).property.1 (pack m).property.2 (heq ▸ hlt_mem m n hmn)
    intro m n heq
    rcases lt_trichotomy m n with h | h | h
    · exact (hlt m n h heq).elim
    · exact h
    · exact (hlt n m h heq.symm).elim
  have htend : Tendsto y atTop (𝓝 (y 0)) := by
    rw [tendsto_def]
    intro V hV
    obtain ⟨W, hWV, hWopen, hy0W⟩ := mem_nhds_iff.mp hV
    refine Eventually.of_forall fun n ↦ hWV ?_
    rcases eq_or_lt_of_le (Nat.zero_le n) with rfl | hpos
    · exact hy0W
    · exact interior_subset (hlt_mem 0 n hpos) W ⟨hWopen, singleton_subset_iff.mpr hy0W⟩
  exact hN ⟨y, y 0, hinj, htend⟩

end TopologyByExample
