/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.LeftRay

/-!
# TBE-OP-5193: completely normal, connected, not 1st cnt, separable, not Lindelöf

We prove the row using `WedgeAt LeftRay RealCollapseInt ⊥ star`, where `RealCollapseInt` is the
quotient of `ℝ` collapsing `ℤ` to a single point `star`. The quotient map is closed and surjective
onto a `T₁` space, so `RealCollapseInt` is completely normal, connected, separable, and (by
diagonalisation across `ℤ`) not first countable. Wedging with `LeftRay` at `⊥` preserves complete
normality, connectedness, separability, and failure of first countability, while destroying the
Lindelöf property. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5193

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

private def intSet : Set ℝ := Set.range ((↑) : ℤ → ℝ)

private theorem isClosed_intSet : IsClosed intSet := by
  rw [← isOpen_compl_iff]
  rw [Metric.isOpen_iff]
  intro x hx
  let k : ℤ := ⌊x⌋
  have h1 : (k : ℝ) < x := lt_of_le_of_ne (Int.floor_le x) (fun h ↦ hx ⟨k, h⟩)
  have h2 : x < (k : ℝ) + 1 := Int.lt_floor_add_one x
  refine ⟨min (x - k) (k + 1 - x), lt_min (by linarith) (by linarith), fun y hy ⟨m, hm⟩ ↦ ?_⟩
  rw [Metric.mem_ball, Real.dist_eq] at hy
  have hlt1 : |y - x| < x - k := lt_of_lt_of_le hy (min_le_left _ _)
  have hlt2 : |y - x| < k + 1 - x := lt_of_lt_of_le hy (min_le_right _ _)
  rw [abs_lt] at hlt1 hlt2
  have hm1 : (k : ℝ) < (m : ℝ) := by linarith
  have hm2 : (m : ℝ) < (k : ℝ) + 1 := by linarith
  have hm1' : k < m := by exact_mod_cast hm1
  have hm2' : m < k + 1 := by exact_mod_cast hm2
  omega

private inductive RealCollapseInt : Type
  | star : RealCollapseInt
  | nonint : {x : ℝ // x ∉ intSet} → RealCollapseInt

private noncomputable def q : ℝ → RealCollapseInt := fun x ↦ by
  classical
  exact if h : x ∈ intSet then .star else .nonint ⟨x, h⟩

private theorem q_eq_star_of_mem {x : ℝ} (h : x ∈ intSet) : q x = .star := by
  classical
  simp [q, h]

private theorem q_eq_nonint_of_notMem {x : ℝ} (h : x ∉ intSet) : q x = .nonint ⟨x, h⟩ := by
  classical
  simp [q, h]

private theorem q_surjective : Function.Surjective q := by
  rintro (_ | ⟨x, hx⟩)
  · exact ⟨0, q_eq_star_of_mem ⟨0, by norm_cast⟩⟩
  · exact ⟨x, q_eq_nonint_of_notMem hx⟩

private noncomputable instance : TopologicalSpace RealCollapseInt :=
  TopologicalSpace.coinduced q inferInstance

private theorem isQuotientMap_q : Topology.IsQuotientMap q := ⟨⟨rfl⟩, q_surjective⟩

private theorem continuous_q : Continuous q := isQuotientMap_q.continuous

private theorem q_preimage_star : q ⁻¹' {.star} = intSet := by
  ext x
  by_cases h : x ∈ intSet
  · simp [q_eq_star_of_mem h, h]
  · simp [q_eq_nonint_of_notMem h, h]

private theorem q_preimage_nonint (x : {x : ℝ // x ∉ intSet}) :
    q ⁻¹' {.nonint x} = {x.val} := by
  ext y
  by_cases h : y ∈ intSet
  · simp only [Set.mem_preimage, q_eq_star_of_mem h, Set.mem_singleton_iff, reduceCtorEq,
      false_iff]
    rintro rfl
    exact x.property h
  · simp [q_eq_nonint_of_notMem h, Subtype.ext_iff]

private theorem t1Space_collapse : T1Space RealCollapseInt := by
  refine ⟨fun p ↦ ?_⟩
  rw [← isQuotientMap_q.isClosed_preimage]
  cases p with
  | star =>
    rw [q_preimage_star]
    exact isClosed_intSet
  | nonint x =>
    rw [q_preimage_nonint]
    exact isClosed_singleton

private theorem isClosedMap_q : IsClosedMap q := by
  intro F hF
  rw [← isQuotientMap_q.isClosed_preimage]
  by_cases h : (F ∩ intSet).Nonempty
  · have heq : q ⁻¹' (q '' F) = F ∪ intSet := by
      ext x
      constructor
      · rintro ⟨y, hyF, hyx⟩
        by_cases hx : x ∈ intSet
        · exact Or.inr hx
        · by_cases hy : y ∈ intSet
          · simp [q, hx, hy] at hyx
          · simp only [q, hx, hy, ↓reduceDIte, RealCollapseInt.nonint.injEq, Subtype.mk.injEq]
              at hyx
            exact Or.inl (hyx ▸ hyF)
      · rintro (hxF | hxI)
        · exact ⟨x, hxF, rfl⟩
        · obtain ⟨y, hyF, hyI⟩ := h
          exact ⟨y, hyF, by simp [q, hyI, hxI]⟩
    rw [heq]
    exact hF.union isClosed_intSet
  · have heq : q ⁻¹' (q '' F) = F := by
      ext x
      constructor
      · rintro ⟨y, hyF, hyx⟩
        have hyI : y ∉ intSet := fun hyI ↦ h ⟨y, hyF, hyI⟩
        by_cases hxI : x ∈ intSet
        · simp [q, hyI, hxI] at hyx
        · simp only [q, hyI, hxI, ↓reduceDIte, RealCollapseInt.nonint.injEq, Subtype.mk.injEq]
            at hyx
          exact hyx ▸ hyF
      · intro hxF
        exact ⟨x, hxF, rfl⟩
    rw [heq]
    exact hF

private theorem completelyNormalSpace_collapse : CompletelyNormalSpace RealCollapseInt := by
  classical
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  have hA' : Disjoint (closure (q ⁻¹' A)) (q ⁻¹' B) :=
    Set.disjoint_left.2 fun x hx1 hx2 ↦
      Set.disjoint_left.1 hAB (continuous_q.closure_preimage_subset A hx1) hx2
  have hB' : Disjoint (q ⁻¹' A) (closure (q ⁻¹' B)) :=
    Set.disjoint_left.2 fun x hx1 hx2 ↦
      Set.disjoint_left.1 hBA hx1 (continuous_q.closure_preimage_subset B hx2)
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hA' hB')
  let U' : Set ℝ := if RealCollapseInt.star ∈ A then U else U \ intSet
  let V' : Set ℝ := if RealCollapseInt.star ∈ B then V else V \ intSet
  have hU'o : IsOpen U' := by
    dsimp [U']
    split_ifs
    · exact hUo
    · exact hUo.sdiff isClosed_intSet
  have hV'o : IsOpen V' := by
    dsimp [V']
    split_ifs
    · exact hVo
    · exact hVo.sdiff isClosed_intSet
  have hAU' : q ⁻¹' A ⊆ U' := by
    intro x hx
    dsimp [U']
    split_ifs with hstar
    · exact hAU hx
    · refine ⟨hAU hx, fun hxI ↦ hstar ?_⟩
      simpa [q_eq_star_of_mem hxI] using hx
  have hBV' : q ⁻¹' B ⊆ V' := by
    intro x hx
    dsimp [V']
    split_ifs with hstar
    · exact hBV hx
    · refine ⟨hBV hx, fun hxI ↦ hstar ?_⟩
      simpa [q_eq_star_of_mem hxI] using hx
  have hU'sat : q ⁻¹' (q '' U') = U' := by
    ext x
    constructor
    · rintro ⟨y, hyU', hyx⟩
      by_cases hxI : x ∈ intSet
      · by_cases hstar : RealCollapseInt.star ∈ A
        · exact hAU' (by simpa [q_eq_star_of_mem hxI] using hstar)
        · by_cases hyI : y ∈ intSet
          · simp only [U', hstar, ↓reduceIte] at hyU'
            exact (hyU'.2 hyI).elim
          · simp [q_eq_star_of_mem hxI, q_eq_nonint_of_notMem hyI] at hyx
      · by_cases hyI : y ∈ intSet
        · simp [q_eq_nonint_of_notMem hxI, q_eq_star_of_mem hyI] at hyx
        · rw [q_eq_nonint_of_notMem hxI, q_eq_nonint_of_notMem hyI] at hyx
          have : y = x := congrArg Subtype.val (RealCollapseInt.nonint.inj hyx)
          exact this ▸ hyU'
    · intro hxU'; exact ⟨x, hxU', rfl⟩
  have hV'sat : q ⁻¹' (q '' V') = V' := by
    ext x
    constructor
    · rintro ⟨y, hyV', hyx⟩
      by_cases hxI : x ∈ intSet
      · by_cases hstar : RealCollapseInt.star ∈ B
        · exact hBV' (by simpa [q_eq_star_of_mem hxI] using hstar)
        · by_cases hyI : y ∈ intSet
          · simp only [V', hstar, ↓reduceIte] at hyV'
            exact (hyV'.2 hyI).elim
          · simp [q_eq_star_of_mem hxI, q_eq_nonint_of_notMem hyI] at hyx
      · by_cases hyI : y ∈ intSet
        · simp [q_eq_nonint_of_notMem hxI, q_eq_star_of_mem hyI] at hyx
        · rw [q_eq_nonint_of_notMem hxI, q_eq_nonint_of_notMem hyI] at hyx
          have : y = x := congrArg Subtype.val (RealCollapseInt.nonint.inj hyx)
          exact this ▸ hyV'
    · intro hxV'; exact ⟨x, hxV', rfl⟩
  have hqU'o : IsOpen (q '' U') := by
    rw [← isQuotientMap_q.isOpen_preimage, hU'sat]; exact hU'o
  have hqV'o : IsOpen (q '' V') := by
    rw [← isQuotientMap_q.isOpen_preimage, hV'sat]; exact hV'o
  have hUV' : Disjoint U' V' := by
    refine Set.disjoint_left.2 fun x hxU' hxV' ↦ ?_
    have h1 : x ∈ U := by
      dsimp [U'] at hxU'
      split_ifs at hxU'
      · exact hxU'
      · exact hxU'.1
    have h2 : x ∈ V := by
      dsimp [V'] at hxV'
      split_ifs at hxV'
      · exact hxV'
      · exact hxV'.1
    exact Set.disjoint_left.1 hUV h1 h2
  refine separatedNhds_iff_disjoint.1 ⟨q '' U', q '' V', hqU'o, hqV'o, ?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨x, rfl⟩ := q_surjective p
    exact ⟨x, hAU' hp, rfl⟩
  · intro p hp
    obtain ⟨x, rfl⟩ := q_surjective p
    exact ⟨x, hBV' hp, rfl⟩
  · refine Set.disjoint_left.2 fun p hpU hpV ↦ ?_
    obtain ⟨x, rfl⟩ := q_surjective p
    have hxU : x ∈ U' := hU'sat ▸ hpU
    have hxV : x ∈ V' := hV'sat ▸ hpV
    exact Set.disjoint_left.1 hUV' hxU hxV

private theorem not_firstCountableTopology_collapse :
    ¬FirstCountableTopology RealCollapseInt := by
  intro hfc
  obtain ⟨U, hU⟩ := (nhds (.star : RealCollapseInt)).exists_antitone_basis
  have hstep : ∀ n : ℕ, ∃ ε : ℝ, 0 < ε ∧ ε < 1 / 4 ∧
      Metric.ball (n : ℝ) ε ⊆ q ⁻¹' U n := fun n ↦ by
    have hqn : q (n : ℝ) = .star := q_eq_star_of_mem ⟨(n : ℤ), by norm_cast⟩
    have hnhd : q ⁻¹' U n ∈ nhds (n : ℝ) :=
      continuous_q.continuousAt (x := (n : ℝ)) (hqn ▸ hU.mem n)
    obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hnhd
    exact ⟨min (δ / 2) (1 / 8), lt_min (half_pos hδ) (by norm_num),
      (min_le_right _ _).trans_lt (by norm_num),
      (Metric.ball_subset_ball ((min_le_left _ _).trans (half_lt_self hδ).le)).trans hball⟩
  choose ε hεpos hεlt hεsub using hstep
  let pts : Set ℝ := Set.range fun n : ℕ ↦ (n : ℝ) + ε n / 2
  have hptsClosed : IsClosed pts := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    let N : ℕ := Int.toNat (max (⌊x⌋ + 2) 0)
    let F : Set ℝ := (fun n : ℕ ↦ (n : ℝ) + ε n / 2) '' (Finset.range N : Set ℕ)
    have hFclosed : IsClosed F := ((Finset.range N).finite_toSet.image _).isClosed
    have hxF : x ∉ F := fun ⟨n, _, hn⟩ ↦ hx ⟨n, hn⟩
    refine Filter.mem_of_superset
      ((Metric.isOpen_ball.inter hFclosed.isOpen_compl).mem_nhds
        ⟨Metric.mem_ball_self (by norm_num : (0 : ℝ) < 1 / 2), hxF⟩) ?_
    rintro y ⟨hyball, hyF⟩ ⟨n, rfl⟩
    apply hyF
    refine ⟨n, Finset.mem_range.2 ?_, rfl⟩
    rw [Metric.mem_ball, Real.dist_eq] at hyball
    have h1 : |(n : ℝ) + ε n / 2 - x| < 1 / 2 := hyball
    have h2 : (n : ℝ) + ε n / 2 - x < 1 / 2 := (abs_lt.1 h1).2
    have h3 : x < (⌊x⌋ : ℝ) + 1 := Int.lt_floor_add_one x
    have h4 : 0 < ε n := hεpos n
    have h5 : ((n : ℤ) : ℝ) < ((⌊x⌋ + 2 : ℤ) : ℝ) := by push_cast; linarith
    have h6 : (n : ℤ) < ⌊x⌋ + 2 := by exact_mod_cast h5
    omega
  have hptsDisj : Disjoint pts intSet := by
    refine Set.disjoint_left.2 ?_
    rintro _ ⟨n, rfl⟩ ⟨m, hm⟩
    have h1 : 0 < ε n := hεpos n
    have h2 : ε n < 1 / 4 := hεlt n
    have hm1 : ((n : ℤ) : ℝ) < (m : ℝ) := by push_cast; linarith
    have hm2 : (m : ℝ) < ((n + 1 : ℤ) : ℝ) := by push_cast; linarith
    have hm1' : (n : ℤ) < m := by exact_mod_cast hm1
    have hm2' : m < (n : ℤ) + 1 := by exact_mod_cast hm2
    omega
  let W : Set RealCollapseInt := q '' ptsᶜ
  have hWpre : q ⁻¹' W = ptsᶜ := by
    ext x
    constructor
    · rintro ⟨y, hy, hyx⟩
      by_cases hxI : x ∈ intSet
      · exact Set.disjoint_right.1 hptsDisj hxI
      · by_cases hyI : y ∈ intSet
        · simp [q_eq_nonint_of_notMem hxI, q_eq_star_of_mem hyI] at hyx
        · rw [q_eq_nonint_of_notMem hxI, q_eq_nonint_of_notMem hyI] at hyx
          have : y = x := congrArg Subtype.val (RealCollapseInt.nonint.inj hyx)
          exact this ▸ hy
    · intro hx; exact ⟨x, hx, rfl⟩
  have hWopen : IsOpen W := by
    rw [← isQuotientMap_q.isOpen_preimage, hWpre]
    exact hptsClosed.isOpen_compl
  have hstarW : RealCollapseInt.star ∈ W :=
    ⟨0, Set.disjoint_right.1 hptsDisj ⟨0, by norm_num⟩, q_eq_star_of_mem ⟨0, by norm_num⟩⟩
  obtain ⟨n, hn⟩ := hU.mem_iff.1 (hWopen.mem_nhds hstarW)
  have hptU : q ((n : ℝ) + ε n / 2) ∈ U n := by
    apply hεsub n
    rw [Metric.mem_ball, Real.dist_eq]
    have h1 : 0 < ε n := hεpos n
    rw [add_sub_cancel_left, abs_of_pos (half_pos h1)]
    linarith
  have hptW : (n : ℝ) + ε n / 2 ∈ q ⁻¹' W := hn hptU
  rw [hWpre] at hptW
  exact hptW ⟨n, rfl⟩

/-- TBE-OP-5193 holds: `WedgeAt LeftRay RealCollapseInt ⊥ star` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x055CompletelyNormalAndConnectedAndNotFirstCountablHCC34AF := by
  have : T1Space RealCollapseInt := t1Space_collapse
  have : CompletelyNormalSpace RealCollapseInt := completelyNormalSpace_collapse
  have : PreconnectedSpace RealCollapseInt :=
    ⟨by
      rw [← q_surjective.range_eq]
      exact isPreconnected_range continuous_q⟩
  have : TopologicalSpace.SeparableSpace RealCollapseInt :=
    q_surjective.denseRange.separableSpace continuous_q
  refine ⟨WedgeAt LeftRay RealCollapseInt (⊥ : LeftRay) RealCollapseInt.star, inferInstance,
    leftRayWedge_completelyNormalSpace,
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ not_firstCountableTopology_collapse
      (leftRayWedge_firstCountableTopology_right (Y := RealCollapseInt)
        (y₀ := RealCollapseInt.star)),
    fun _ ↦ LeftRay.not_lindelofSpace
      (wedgeAt_lindelofSpace_left (X := LeftRay) (Y := RealCollapseInt)
        (x₀ := ⊥) (y₀ := RealCollapseInt.star)),
    leftRayWedge_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5193
