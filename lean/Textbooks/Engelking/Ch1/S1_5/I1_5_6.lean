import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_D_BP1_BP3
import Engelking.Ch1.S1_5.I1_5_2
open Set Topology
namespace Engelking

-- LOCAL DEF
/-- Engelking 1.5.6. The set of reciprocals of the nonzero integers, as a subset of the reals. -/
def example156Z : Set ℝ := {z | ∃ n : ℤ, n ≠ 0 ∧ z = 1 / (n : ℝ)}

-- LOCAL DEF
/-- Engelking 1.5.6 (auxiliary). The basic neighbourhood `U_i(x)` of the example: the interval
`(x - 1/i, x + 1/i)`, with the reciprocals removed when `x = 0`. -/
noncomputable def ex156S (x : ℝ) (i : ℕ) : Set ℝ :=
  if x = 0 then Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ)) \ example156Z
  else Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ))

/-- Engelking 1.5.6 (auxiliary): the members of `example156Nbhd x` are the sets `ex156S x i`. -/
theorem mem_example156Nbhd_iff {x : ℝ} {U : Set ℝ} :
    U ∈ example156Nbhd x ↔ ∃ i : ℕ, 0 < i ∧ U = ex156S x i :=
  Iff.rfl

/-- Engelking 1.5.6 (auxiliary): every `ex156S x i` lies in the open interval. -/
theorem ex156S_sub (x : ℝ) (i : ℕ) :
    ex156S x i ⊆ Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ)) := by
  unfold ex156S
  split_ifs
  · exact sdiff_subset
  · exact subset_rfl

/-- Engelking 1.5.6 (auxiliary): for `x ≠ 0` the set is just the interval. -/
theorem ex156S_of_ne {x : ℝ} (hx : x ≠ 0) (i : ℕ) :
    ex156S x i = Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ)) := by
  unfold ex156S
  rw [ite_eq_right hx]

/-- Engelking 1.5.6 (auxiliary): at `0` the set is the interval with the reciprocals removed. -/
theorem ex156S_of_eq_zero (i : ℕ) :
    ex156S 0 i = Ioo (0 - 1 / (i : ℝ)) (0 + 1 / (i : ℝ)) \ example156Z := by
  unfold ex156S
  rw [ite_eq_left rfl]

/-- Engelking 1.5.6 (auxiliary): the basic sets shrink as the index grows. -/
theorem ex156S_mono {x : ℝ} {i j : ℕ} (hi : 0 < i) (h : i ≤ j) :
    ex156S x j ⊆ ex156S x i := by
  have hd : 1 / (j : ℝ) ≤ 1 / (i : ℝ) :=
    one_div_le_one_div_of_le (Nat.cast_pos.2 hi) (Nat.cast_le.2 h)
  have hI : Ioo (x - 1 / (j : ℝ)) (x + 1 / (j : ℝ)) ⊆ Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ)) :=
    Ioo_subset_Ioo (by linarith) (by linarith)
  unfold ex156S
  split_ifs
  · exact fun z hz => ⟨hI hz.1, hz.2⟩
  · exact hI

/-- Engelking 1.5.6 (auxiliary): `x` belongs to its own basic set. -/
theorem ex156S_mem (x : ℝ) {i : ℕ} (hi : 0 < i) : x ∈ ex156S x i := by
  have hpos : 0 < 1 / (i : ℝ) := one_div_pos.2 (Nat.cast_pos.2 hi)
  unfold ex156S
  split_ifs with hx
  · refine ⟨⟨by linarith, by linarith⟩, ?_⟩
    rintro ⟨n, hn, h⟩
    rw [hx] at h
    exact one_div_ne_zero (Int.cast_ne_zero.2 hn) h.symm
  · exact ⟨by linarith, by linarith⟩

/-- Engelking 1.5.6 (auxiliary): a neighbourhood as in the axioms is open in the generated
topology (it is a one-element union of basic sets). -/
theorem ex156_isOpen_of_mem {x : ℝ} {U : Set ℝ} (hB : NbhdSystemAxioms example156Nbhd)
    (hU : U ∈ example156Nbhd x) : IsOpen[topologyOfNbhdSystem example156Nbhd] U :=
  (hB.isOpen_topologyOfNbhdSystem_iff).2
    ⟨{U}, singleton_subset_iff.2 (mem_iUnion.2 ⟨x, hU⟩), (sUnion_singleton U).symm⟩

/-- Engelking 1.5.6 (auxiliary): if an open set contains `x`, some `Ioo (x - 1/j, x + 1/j)`
lies inside it. -/
theorem ex156_small_ball {O : Set ℝ} (hO : IsOpen O) {x : ℝ} (hx : x ∈ O) :
    ∃ j : ℕ, 0 < j ∧ Ioo (x - 1 / (j : ℝ)) (x + 1 / (j : ℝ)) ⊆ O := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO x hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨n + 1, Nat.succ_pos n, fun z hz => hball ?_⟩
  have hc : 1 / ((n + 1 : ℕ) : ℝ) < ε := by
    push_cast
    exact hn
  rw [Metric.mem_ball, Real.dist_eq, abs_sub_lt_iff]
  constructor <;> linarith [hz.1, hz.2]

/-- Engelking 1.5.6 (auxiliary): away from `0`, a point `p` outside `Z` has a basic
neighbourhood (of some index) missing `Z`. -/
theorem ex156_avoid (p : ℝ) (hp : p ∉ example156Z) :
    ∃ j : ℕ, 0 < j ∧ ex156S p j ∩ example156Z = ∅ := by
  by_cases h0 : p = 0
  · subst h0
    refine ⟨1, one_pos, ?_⟩
    rw [ex156S_of_eq_zero]
    exact sdiff_inter_self
  · have hpa : 0 < |p| := abs_pos.2 h0
    obtain ⟨N, hN⟩ := exists_nat_gt (2 / |p|)
    have hNp : 2 < |p| * N := by
      have := (div_lt_iff₀ hpa).1 hN
      linarith
    -- the reciprocals of integers of bounded size form a finite set missing `p`
    set G : Set ℝ := (fun n : ℤ => 1 / (n : ℝ)) '' (Set.Icc (-(N : ℤ)) (N : ℤ) \ {0}) with hG
    have hGfin : G.Finite := ((Set.finite_Icc _ _).sdiff).image _
    have hpG : p ∉ G := by
      rintro ⟨n, ⟨-, hn0⟩, rfl⟩
      exact hp ⟨n, fun h => hn0 h, rfl⟩
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hGfin.isClosed.isOpen_compl p hpG
    have hδ : 0 < min ε (|p| / 2) := lt_min hε (half_pos hpa)
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
    obtain ⟨hdε, hdp⟩ := lt_min_iff.1 hm
    refine ⟨m + 1, Nat.succ_pos m, ?_⟩
    refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro z ⟨hz, n, hn0, rfl⟩
    rw [ex156S_of_ne h0] at hz
    obtain ⟨hl, hr⟩ := hz
    push_cast at hl hr
    -- the distance from `1/n` to `p` is less than `1/(m+1)`
    have hdist : |1 / (n : ℝ) - p| < 1 / ((m : ℝ) + 1) := by
      rw [abs_sub_lt_iff]
      constructor <;> linarith
    have hw : |p| / 2 < |1 / (n : ℝ)| := by
      have h1 := abs_sub_abs_le_abs_sub p (1 / (n : ℝ))
      rw [abs_sub_comm] at h1
      linarith
    have ha' : 0 < |(n : ℝ)| := abs_pos.2 (Int.cast_ne_zero.2 hn0)
    have hwabs : |1 / (n : ℝ)| = 1 / |(n : ℝ)| := by
      rw [abs_div, abs_one]
    rw [hwabs] at hw
    have h2 : |p| / 2 * |(n : ℝ)| < 1 := (lt_div_iff₀ ha').1 hw
    have h3 : |p| * |(n : ℝ)| < 2 := by linarith
    have h4 : |(n : ℝ)| < (N : ℝ) := lt_of_mul_lt_mul_left (by linarith) hpa.le
    have h5 : |n| < (N : ℤ) := by
      have : ((|n| : ℤ) : ℝ) < ((N : ℤ) : ℝ) := by
        rw [Int.cast_abs]
        push_cast
        exact h4
      exact_mod_cast this
    have hnI : n ∈ Set.Icc (-(N : ℤ)) (N : ℤ) := by
      obtain ⟨h6, h7⟩ := abs_lt.1 h5
      exact ⟨h6.le, h7.le⟩
    have hmemG : 1 / (n : ℝ) ∈ G := ⟨n, ⟨hnI, by simpa using hn0⟩, rfl⟩
    have hmemBall : 1 / (n : ℝ) ∈ Metric.ball p ε := by
      rw [Metric.mem_ball, Real.dist_eq]
      linarith
    exact hball hmemBall hmemG

/-- Engelking 1.5.6 (auxiliary): the set `Z` is countable. -/
theorem example156Z_countable : example156Z.Countable := by
  refine (Set.countable_range (fun n : ℤ => 1 / (n : ℝ))).mono ?_
  rintro z ⟨n, -, rfl⟩
  exact ⟨n, rfl⟩

/-- Engelking 1.5.6. The neighbourhood system of the example satisfies (BP1)-(BP3). -/
theorem example156Nbhd_nbhdSystemAxioms : NbhdSystemAxioms example156Nbhd := by
  refine ⟨fun x => ⟨ex156S x 1, mem_example156Nbhd_iff.2 ⟨1, one_pos, rfl⟩⟩,
    fun x U hU => ?_, fun x y U hxU hU => ?_, fun x U₁ h₁ U₂ h₂ => ?_⟩
  · obtain ⟨i, hi, rfl⟩ := mem_example156Nbhd_iff.1 hU
    exact ex156S_mem x hi
  · obtain ⟨i, hi, rfl⟩ := mem_example156Nbhd_iff.1 hU
    by_cases hy : y = 0
    · subst hy
      by_cases hx : x = 0
      · subst hx
        exact ⟨ex156S 0 i, mem_example156Nbhd_iff.2 ⟨i, hi, rfl⟩, subset_rfl⟩
      · rw [ex156S_of_eq_zero] at hxU
        obtain ⟨j₀, hj₀, hsmall⟩ :=
          ex156_small_ball (isOpen_Ioo : IsOpen (Ioo (0 - 1 / (i : ℝ)) (0 + 1 / (i : ℝ)))) hxU.1
        obtain ⟨j₁, hj₁, hdisj⟩ := ex156_avoid x hxU.2
        refine ⟨ex156S x (max j₀ j₁),
          mem_example156Nbhd_iff.2 ⟨max j₀ j₁, lt_of_lt_of_le hj₀ (le_max_left _ _), rfl⟩, ?_⟩
        rw [ex156S_of_eq_zero]
        intro z hz
        have hzj₀ : z ∈ ex156S x j₀ := ex156S_mono hj₀ (le_max_left _ _) hz
        have hzO := hsmall (ex156S_sub x j₀ hzj₀)
        refine ⟨hzO, fun hzZ => ?_⟩
        have h' : z ∈ ex156S x j₁ ∩ example156Z :=
          ⟨ex156S_mono hj₁ (le_max_right _ _) hz, hzZ⟩
        rw [hdisj] at h'
        exact h'
    · rw [ex156S_of_ne hy] at hxU ⊢
      obtain ⟨j₀, hj₀, hsmall⟩ :=
        ex156_small_ball (isOpen_Ioo : IsOpen (Ioo (y - 1 / (i : ℝ)) (y + 1 / (i : ℝ)))) hxU
      refine ⟨ex156S x j₀, mem_example156Nbhd_iff.2 ⟨j₀, hj₀, rfl⟩, ?_⟩
      exact (ex156S_sub x j₀).trans hsmall
  · obtain ⟨i₁, hi₁, rfl⟩ := mem_example156Nbhd_iff.1 h₁
    obtain ⟨i₂, hi₂, rfl⟩ := mem_example156Nbhd_iff.1 h₂
    exact ⟨ex156S x (max i₁ i₂),
      mem_example156Nbhd_iff.2 ⟨max i₁ i₂, lt_of_lt_of_le hi₁ (le_max_left _ _), rfl⟩,
      subset_inter (ex156S_mono hi₁ (le_max_left _ _)) (ex156S_mono hi₂ (le_max_right _ _))⟩

/-- Engelking 1.5.6. The neighbourhood system of the example satisfies (BP4). -/
theorem example156Nbhd_nbhdSystemSeparated : NbhdSystemSeparated example156Nbhd := by
  intro x y hxy
  have hpos : 0 < |x - y| := abs_pos.2 (sub_ne_zero.2 hxy)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hpos)
  refine ⟨ex156S x (n + 1), mem_example156Nbhd_iff.2 ⟨n + 1, Nat.succ_pos n, rfl⟩,
    ex156S y (n + 1), mem_example156Nbhd_iff.2 ⟨n + 1, Nat.succ_pos n, rfl⟩, ?_⟩
  refine Set.eq_empty_iff_forall_notMem.2 ?_
  rintro z ⟨h1, h2⟩
  have h1' := ex156S_sub x (n + 1) h1
  have h2' := ex156S_sub y (n + 1) h2
  push_cast at h1' h2' hn
  obtain ⟨a1, a2⟩ := h1'
  obtain ⟨b1, b2⟩ := h2'
  have key : |x - y| < 2 * (1 / ((n : ℝ) + 1)) := by
    rw [abs_sub_lt_iff]
    constructor <;> linarith
  linarith

/-- Engelking 1.5.6. The space of the example is a Hausdorff space. -/
theorem example156Space_t2Space : T2Space Example156Space :=
  t2Space_topologyOfNbhdSystem_of_nbhdSystemSeparated example156Nbhd
    example156Nbhd_nbhdSystemAxioms example156Nbhd_nbhdSystemSeparated

/-- Engelking 1.5.6 (auxiliary): `Z` is closed in the space of the example, with the
topology of the example (stated with the instance given explicitly). -/
theorem example156Z_isClosed_subspace :
    @IsClosed Example156Space _ {z : Example156Space | (z : ℝ) ∈ example156Z} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro p hp
  obtain ⟨j, hj, hdisj⟩ := ex156_avoid (p : ℝ) hp
  refine ⟨(ex156S p j : Set Example156Space), ?_, ?_, ex156S_mem p hj⟩
  · intro z hz hzZ
    have h' : (z : ℝ) ∈ ex156S p j ∩ example156Z := ⟨hz, hzZ⟩
    rw [hdisj] at h'
    exact h'
  · exact ex156_isOpen_of_mem example156Nbhd_nbhdSystemAxioms ⟨j, hj, rfl⟩

/-- Engelking 1.5.6. The set `Z` is closed in the space of the example. -/
theorem example156Z_isClosed :
    @IsClosed Example156Space _ {z : Example156Space | (z : ℝ) ∈ example156Z} :=
  example156Z_isClosed_subspace

/-- Engelking 1.5.6. The point `0` does not belong to `Z`. -/
theorem zero_not_mem_example156Z : (0 : ℝ) ∉ example156Z := by
  rintro ⟨n, hn, h⟩
  exact one_div_ne_zero (Int.cast_ne_zero.2 hn) h.symm

/-- Engelking 1.5.6. Any open set containing `0` and any open set containing `Z` meet, so
the separation required by regularity fails at `0` and `Z`. -/
theorem example156_open_sets_meet {U₁ U₂ : Set Example156Space}
    (hU₁ : IsOpen U₁) (hU₂ : IsOpen U₂)
    (h0 : ((0 : ℝ) : Example156Space) ∈ U₁)
    (hZ : (example156Z : Set Example156Space) ⊆ U₂) :
    U₁ ∩ U₂ ≠ ∅ := by
  have hnhd := example156Nbhd_nbhdSystemAxioms.isNbhdSystem
  -- a basic neighbourhood of `0` lies in `U₁`
  obtain ⟨V₁, hV₁, -, hV₁U⟩ := (hnhd 0).2 (U₁ : Set ℝ) ⟨hU₁, h0⟩
  obtain ⟨i, hi, rfl⟩ := mem_example156Nbhd_iff.1 hV₁
  -- pick the reciprocal `w = 1/(i+1)`, which lies in `Z` and in `(-1/i, 1/i)`
  have hne : (((i : ℤ) + 1 : ℤ) : ℝ) ≠ 0 := by
    exact_mod_cast (by omega : (i : ℤ) + 1 ≠ 0)
  set w : ℝ := 1 / (((i : ℤ) + 1 : ℤ) : ℝ) with hw_def
  have hwZ : w ∈ example156Z := ⟨(i : ℤ) + 1, by omega, rfl⟩
  have hw2 : (w : Example156Space) ∈ U₂ := hZ hwZ
  have hwne : w ≠ 0 := one_div_ne_zero hne
  -- a basic neighbourhood of `w` lies in `U₂`
  obtain ⟨V₂, hV₂, -, hV₂U⟩ := (hnhd w).2 (U₂ : Set ℝ) ⟨hU₂, hw2⟩
  obtain ⟨k, hk, rfl⟩ := mem_example156Nbhd_iff.1 hV₂
  -- the open set `(-1/i, 1/i) ∩ (w - 1/k, w + 1/k)` contains `w`
  have hwpos : 0 < w := by
    rw [hw_def]
    exact one_div_pos.2 (by exact_mod_cast (by omega : (0 : ℤ) < (i : ℤ) + 1))
  have hwlt : w < 1 / (i : ℝ) := by
    rw [hw_def]
    apply one_div_lt_one_div_of_lt (by exact_mod_cast hi)
    have : (i : ℝ) < (((i : ℤ) + 1 : ℤ) : ℝ) := by exact_mod_cast (by omega : (i : ℤ) < (i : ℤ) + 1)
    exact this
  have hwk : w ∈ ex156S w k := ex156S_mem w hk
  have hO : IsOpen (Ioo (0 - 1 / (i : ℝ)) (0 + 1 / (i : ℝ)) ∩ ex156S w k) := by
    apply IsOpen.inter isOpen_Ioo
    rw [ex156S_of_ne hwne]
    exact isOpen_Ioo
  have hwO : w ∈ Ioo (0 - 1 / (i : ℝ)) (0 + 1 / (i : ℝ)) ∩ ex156S w k := by
    refine ⟨⟨by linarith, by linarith⟩, hwk⟩
  -- the dense complement of `Z` meets this open set
  have hdense : Dense (example156Z)ᶜ := Set.Countable.dense_compl ℝ example156Z_countable
  obtain ⟨z, hzZ, hzO⟩ := hdense.exists_mem_open hO ⟨w, hwO⟩
  have hz1 : z ∈ ex156S 0 i := by
    rw [ex156S_of_eq_zero]
    exact ⟨hzO.1, hzZ⟩
  have hz2 : z ∈ ex156S w k := hzO.2
  intro hempty
  have hmem : ((z : ℝ) : Example156Space) ∈ U₁ ∩ U₂ := ⟨hV₁U hz1, hV₂U hz2⟩
  rw [hempty] at hmem
  exact hmem

/-- Engelking 1.5.6. The space of the example is not a regular space. -/
theorem example156Space_not_isRegularSpace : ¬ IsRegularSpace Example156Space := by
  rintro ⟨-, hreg⟩
  obtain ⟨U₁, U₂, hU₁, hU₂, h0, hZ, hdisj⟩ :=
    hreg ((0 : ℝ) : Example156Space) (example156Z : Set Example156Space)
      example156Z_isClosed_subspace zero_not_mem_example156Z
  exact example156_open_sets_meet hU₁ hU₂ h0 hZ hdisj

end Engelking
