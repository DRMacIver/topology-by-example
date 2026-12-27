/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RefinedLineData
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.Topology.Separation.CompletelyRegular
import TopologyByExample.Theorems.SparseTwin059

/-!
# A countably paracompact refinement of the real line

A set is open in the refined line if with every point it contains almost all members of the
sequence of this point. The topology is finer than the usual one, and the clopen sets form a base.
We prove that the refined line is countably paracompact, and that a continuous real function with
the value `1` on the set of colour `0` takes the value `1` on the set of every even colour.

The construction follows E. K. van Douwen's method for refinements of the topology of the real
line.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RefinedLine

/-- The chosen data. -/
def D : Data := Classical.choice exists_data

/-- The refined line. -/
def Line : Type := ℝ

/-- The real number of a point. -/
def val : Line → ℝ := id

/-- The colour of a point. -/
def col : Line → ℕ := D.c

/-- The sequence of a point. -/
def seq : Line → ℕ → Line := D.s

instance : TopologicalSpace Line where
  IsOpen U := ∀ x ∈ U, ∀ᶠ n in atTop, seq x n ∈ U
  isOpen_univ := by simp
  isOpen_inter U V hU hV x hx := (hU x hx.1).and (hV x hx.2)
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hU, hxU⟩ := hx
    exact (hS U hU x hxU).mono fun n hn ↦ ⟨U, hU, hn⟩

theorem isOpen_iff {U : Set Line} : IsOpen U ↔ ∀ x ∈ U, ∀ᶠ n in atTop, seq x n ∈ U := Iff.rfl

theorem tendsto_val_seq (x : Line) : Tendsto (fun n ↦ val (seq x n)) atTop (𝓝 (val x)) := by
  rcases D.spec x with h | ⟨-, h, -⟩
  · exact tendsto_const_nhds.congr fun n ↦ (h n).symm
  · exact h

theorem continuous_val : Continuous val :=
  continuous_def.mpr fun _ hU x hx ↦ (tendsto_val_seq x).eventually (hU.mem_nhds hx)

/-- The points that are close to a given point in the usual metric form an open set. -/
theorem isOpen_near (x : Line) (ε : ℝ) : IsOpen {y | dist (val y) (val x) < ε} :=
  (Metric.isOpen_ball (x := val x) (ε := ε)).preimage continuous_val

theorem val_injective : Function.Injective val := fun _ _ h ↦ h

theorem submetrizableSpace : SubmetrizableSpace Line :=
  ⟨⟨(inferInstance : TopologicalSpace ℝ), continuous_id_iff_le.mp continuous_val,
    inferInstanceAs (TopologicalSpace.MetrizableSpace ℝ)⟩⟩

theorem sees_trans {k j i : ℕ} (h : Sees k j) (h' : Sees j i) : Sees k i := by
  unfold Sees at *; omega

theorem sees_refl (k : ℕ) : Sees k k := Or.inl rfl

theorem sees_seq (x : Line) (n : ℕ) : Sees (col x) (col (seq x n)) := by
  rcases D.spec x with h | ⟨-, -, h⟩
  · have : col (seq x n) = col x := congrArg D.c (h n)
    exact this ▸ sees_refl _
  · exact h n

/-- A set of colours that contains with a colour all colours seen by it is open. -/
theorem isOpen_col {T : Set ℕ} (h : ∀ k ∈ T, ∀ j, Sees k j → j ∈ T) : IsOpen (col ⁻¹' T) :=
  isOpen_iff.mpr fun x hx ↦ Eventually.of_forall fun n ↦ h _ hx _ (sees_seq x n)

theorem isOpen_sees (k : ℕ) : IsOpen {x | Sees k (col x)} :=
  isOpen_col (T := {j | Sees k j}) fun _ h _ h' ↦ sees_trans h h'

theorem isOpen_ge (m : ℕ) : IsOpen {x | 2 * m + 1 ≤ col x} :=
  isOpen_col (T := {j | 2 * m + 1 ≤ j}) fun k hk j hj ↦ by
    simp only [mem_ofPred_eq] at *; unfold Sees at hj; omega

theorem isOpen_lt (m : ℕ) : IsOpen {x | col x < 2 * m} :=
  isOpen_col (T := {j | j < 2 * m}) fun k hk j hj ↦ by
    simp only [mem_ofPred_eq] at *; unfold Sees at hj; omega

/-- Every neighbourhood contains a clopen neighbourhood. -/
theorem exists_clopen (x : Line) : ∀ U : Set Line, IsOpen U → x ∈ U →
    ∃ C, IsClopen C ∧ x ∈ C ∧ C ⊆ U := by
  induction x using D.wf.induction with
  | h x ih =>
    intro U hU hx
    rcases D.spec x with h | ⟨hlt, ht, -⟩
    · refine ⟨{x}, ⟨?_, ?_⟩, rfl, singleton_subset_iff.mpr hx⟩
      · have : ({x} : Set Line) = val ⁻¹' {val x} := by
          ext y; exact ⟨fun h ↦ congrArg val h, fun h ↦ val_injective h⟩
        rw [this]
        exact isClosed_singleton.preimage continuous_val
      · rintro _ rfl
        exact Eventually.of_forall fun n ↦ h n
    have hC (n : ℕ) : ∃ C, IsClopen C ∧ (seq x n ∈ U → seq x n ∈ C) ∧ C ⊆ U ∧
        ∀ y ∈ C, dist (val y) (val (seq x n)) < 1 / ((n : ℝ) + 1) := by
      by_cases hn : seq x n ∈ U
      · obtain ⟨C, hC, hxC, hCU⟩ := ih (seq x n) (hlt n)
          (U ∩ {y | dist (val y) (val (seq x n)) < 1 / ((n : ℝ) + 1)})
          (hU.inter (isOpen_near _ _))
          ⟨hn, by rw [mem_ofPred_eq, dist_self]; positivity⟩
        exact ⟨C, hC, fun _ ↦ hxC, fun y hy ↦ (hCU hy).1, fun y hy ↦ (hCU hy).2⟩
      · exact ⟨∅, isClopen_empty, fun h ↦ absurd h hn, empty_subset _, fun y hy ↦ hy.elim⟩
    choose C hC hmem hCU hdist using hC
    refine ⟨insert x (⋃ n, C n), ⟨?_, ?_⟩, mem_insert _ _,
      insert_subset hx (iUnion_subset hCU)⟩
    · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro y hy
      replace hy : y ≠ x ∧ ∀ n, y ∉ C n :=
        ⟨fun h ↦ hy (Or.inl h), fun n h ↦ hy (Or.inr (mem_iUnion.mpr ⟨n, h⟩))⟩
      have hd : 0 < dist (val y) (val x) := dist_pos.mpr fun h ↦ hy.1 (val_injective h)
      have h1 : ∀ᶠ n in atTop, dist (val (seq x n)) (val x) < dist (val y) (val x) / 4 :=
        (tendsto_val_seq x).eventually (Metric.ball_mem_nhds _ (by positivity))
      have h2 : ∀ᶠ n : ℕ in atTop, 1 / ((n : ℝ) + 1) < dist (val y) (val x) / 4 :=
        tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (by positivity))
      obtain ⟨N, hN⟩ := eventually_atTop.mp (h1.and h2)
      have h3 : {z | dist (val z) (val y) < dist (val y) (val x) / 4} ∈ 𝓝 y :=
        (isOpen_near _ _).mem_nhds (by rw [mem_ofPred_eq, dist_self]; positivity)
      have h4 : ⋂ n ∈ Iio N, (C n)ᶜ ∈ 𝓝 y :=
        (biInter_mem (finite_Iio N)).mpr fun n _ ↦ (hC n).compl.isOpen.mem_nhds (hy.2 n)
      filter_upwards [h3, h4] with z hz3 hz4
      replace hz3 : dist (val z) (val y) < dist (val y) (val x) / 4 := hz3
      have t1 := dist_triangle (val y) (val z) (val x)
      rw [dist_comm (val y) (val z)] at t1
      rintro (rfl | hz)
      · rw [dist_self] at t1; linarith
      · obtain ⟨n, hn⟩ := mem_iUnion.mp hz
        rcases lt_or_ge n N with h | h
        · exact mem_iInter₂.mp hz4 n h hn
        · have t2 := dist_triangle (val z) (val (seq x n)) (val x)
          have := hdist n z hn
          have := hN n h
          linarith
    · rintro y (rfl | hy)
      · exact ((isOpen_iff.mp hU y hx).mono fun n hn ↦
          Or.inr (mem_iUnion.mpr ⟨n, hmem n hn⟩))
      · obtain ⟨n, hn⟩ := mem_iUnion.mp hy
        exact (isOpen_iff.mp (hC n).isOpen y hn).mono fun m hm ↦
          Or.inr (mem_iUnion.mpr ⟨n, hm⟩)

theorem completelyRegularSpace : CompletelyRegularSpace Line := by
  have hb : TopologicalSpace.IsTopologicalBasis {s : Set Line | IsClopen s} := by
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen)
      fun x U hx hU ↦ ?_
    obtain ⟨C, hC, hxC, hCU⟩ := exists_clopen x U hU hx
    exact ⟨C, hC, hxC, hCU⟩
  have := ZeroDimensionalSpace.of_isTopologicalBasis (fun _ h ↦ h) hb
  infer_instance

/-- A common limit point of prescribed colour. -/
theorem exists_limit (k : ℕ) (S : ℕ → ℕ → Line)
    (h : ¬(⋂ i, closure (range fun j ↦ val (S i j))).Countable)
    (hS : ∀ i j, Sees k (col (S i j))) : ∃ z, col z = k ∧ ∀ i, z ∈ closure (range (S i)) := by
  obtain ⟨z, hz, -, hz'⟩ := D.hit k S h
  refine ⟨z, hz, fun i ↦ mem_closure_iff.mpr fun U hU hzU ↦ ?_⟩
  obtain ⟨n, hn, hn'⟩ := ((hz' hS i).and_eventually (isOpen_iff.mp hU z hzU)).exists
  exact ⟨_, hn', hn⟩

/-- A nonempty set has a countable subset with the same closure in the real line. -/
theorem exists_dense_seq {A : Set Line} (hA : A.Nonempty) :
    ∃ t : ℕ → Line, (∀ n, t n ∈ A) ∧ val '' A ⊆ closure (range fun n ↦ val (t n)) := by
  obtain ⟨t, htA, htc, htd⟩ := (TopologicalSpace.IsSeparable.of_separableSpace
    (val '' A)).exists_countable_dense_subset
  have hne : t.Nonempty := by
    refine ne_empty_iff_nonempty.mp ?_
    rintro rfl
    obtain ⟨a, ha⟩ := hA
    simpa using htd ⟨a, ha, rfl⟩
  obtain ⟨u, rfl⟩ := htc.exists_eq_range hne
  exact ⟨u, fun n ↦ by obtain ⟨a, ha, h⟩ := htA (mem_range_self n); exact h ▸ ha, htd⟩

/-- For closed sets with empty intersection the parts of one colour have only countably many
common limit points in the real line. -/
theorem countable_limits {F : ℕ → Set Line} (hF : ∀ n, IsClosed (F n)) (he : ⋂ n, F n = ∅)
    (k : ℕ) : (⋂ n, closure (val '' {x ∈ F n | col x = k})).Countable := by
  by_contra h
  have hne (n : ℕ) : {x ∈ F n | col x = k}.Nonempty := by
    by_contra hn
    refine h (Countable.mono (iInter_subset _ n) ?_)
    rw [not_nonempty_iff_eq_empty.mp hn]
    simp
  choose t ht ht' using fun n ↦ exists_dense_seq (hne n)
  obtain ⟨z, -, hz⟩ := exists_limit k t
    (fun hc ↦ h (hc.mono (iInter_mono fun n ↦ closure_minimal (ht' n) isClosed_closure)))
    fun i j ↦ (ht i j).2 ▸ sees_refl _
  have : z ∈ ⋂ n, F n := mem_iInter.mpr fun n ↦
    closure_minimal (range_subset_iff.mpr fun j ↦ (ht n j).1) (hF n) (hz n)
  rw [he] at this
  exact this

/-- The refined line is countably paracompact. -/
theorem countablyParacompactSpace : CountablyParacompactSpace Line := by
  refine countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty fun F hF hanti he ↦ ?_
  have hK : (⋃ k, ⋂ n, closure (val '' {x ∈ F n | col x = k})).Countable :=
    countable_iUnion fun k ↦ countable_limits hF he k
  have : Nonempty Line := ⟨(0 : ℝ)⟩
  obtain ⟨e₀, he'⟩ := countable_iff_exists_subset_range.mp hK
  let e : ℕ → Line := e₀
  have hW (i : ℕ) : ∃ n W, IsClopen W ∧ e i ∈ W ∧ Disjoint W (F n) := by
    have : e i ∉ ⋂ n, F n := by rw [he]; exact notMem_empty _
    rw [mem_iInter, not_forall] at this
    obtain ⟨n, hn⟩ := this
    obtain ⟨C, hC, h1, h2⟩ := exists_clopen (e i) (F n)ᶜ (hF n).isOpen_compl hn
    exact ⟨n, C, hC, h1, disjoint_left.mpr h2⟩
  choose N W hWc hWe hWF using hW
  let T (k n : ℕ) : Set Line :=
    {y | Sees k (col y) ∧ ∃ q ∈ F n, col q = k ∧ dist (val y) (val q) < 1 / ((n : ℝ) + 1)}
  have hTo (k n : ℕ) : IsOpen (T k n) := by
    suffices h : IsOpen {y : Line | ∃ q ∈ F n, col q = k ∧
        dist (val y) (val q) < 1 / ((n : ℝ) + 1)} from (isOpen_sees k).inter h
    have : {y : Line | ∃ q ∈ F n, col q = k ∧ dist (val y) (val q) < 1 / ((n : ℝ) + 1)} =
        ⋃ q ∈ {q ∈ F n | col q = k}, {y | dist (val y) (val q) < 1 / ((n : ℝ) + 1)} := by
      ext y
      simp [and_assoc]
    rw [this]
    exact isOpen_biUnion fun q _ ↦ isOpen_near _ _
  have hTa (k : ℕ) {m n : ℕ} (h : m ≤ n) : T k n ⊆ T k m := by
    rintro y ⟨h1, q, hq, hk, hd⟩
    exact ⟨h1, q, hanti h hq, hk, hd.trans_le (Nat.one_div_le_one_div h)⟩
  let U (n : ℕ) : Set Line := (⋃ k, T k n) \ ⋃ i ∈ {i | i ≤ n ∧ N i ≤ n}, W i
  refine ⟨U, fun n ↦ ?_, fun n y hy ↦ ?_, ?_⟩
  · refine (isOpen_iUnion fun k ↦ hTo k n).sdiff (Finite.isClosed_biUnion ?_ fun i _ ↦
      (hWc i).isClosed)
    exact (finite_Iic n).subset fun i hi ↦ hi.1
  · refine ⟨mem_iUnion.mpr ⟨col y, sees_refl _, y, hy, rfl, ?_⟩, ?_⟩
    · rw [dist_self]; positivity
    · intro h
      obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp h
      exact disjoint_left.mp (hWF i) h (hanti hi.2 hy)
  · refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    rw [mem_iInter] at hx
    obtain ⟨k, hk⟩ : ∃ k, ∀ n, x ∈ closure (T k n) := by
      by_contra! hno
      choose M hM using hno
      let m := (Finset.range (col x + 3)).sup M
      have h1 : ⋂ k ∈ Iio (col x + 3), (closure (T k (M k)))ᶜ ∈ 𝓝 x :=
        (biInter_mem (finite_Iio _)).mpr fun k _ ↦ isClosed_closure.isOpen_compl.mem_nhds (hM k)
      have h2 : {y | Sees (col x) (col y)} ∈ 𝓝 x := (isOpen_sees _).mem_nhds (sees_refl _)
      obtain ⟨y, ⟨hy1, hy2⟩, hy3, -⟩ := mem_closure_iff_nhds.mp (hx m) _ (inter_mem h1 h2)
      obtain ⟨k, hk⟩ := mem_iUnion.mp hy3
      have hkl : k < col x + 3 := by
        have := hk.1
        simp only [mem_ofPred_eq] at hy2
        unfold Sees at this hy2
        omega
      exact mem_iInter₂.mp hy1 k hkl
        (subset_closure (hTa k (Finset.le_sup (Finset.mem_range.mpr hkl)) hk))
    have hxK : val x ∈ ⋃ k, ⋂ n, closure (val '' {x ∈ F n | col x = k}) := by
      refine mem_iUnion.mpr ⟨k, mem_iInter.mpr fun n ↦ Metric.mem_closure_iff.mpr fun ε hε ↦ ?_⟩
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt (half_pos hε)
      obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.mp (hk (max m n))
        {y | dist (val y) (val x) < ε / 2} (isOpen_near _ _)
        (by rw [mem_ofPred_eq, dist_self]; exact half_pos hε)
      obtain ⟨-, q, hq, hqk, hd⟩ := hy2
      refine ⟨val q, ⟨q, ⟨hanti (le_max_right m n) hq, hqk⟩, rfl⟩, ?_⟩
      have h1 : 1 / (((max m n : ℕ) : ℝ) + 1) ≤ 1 / ((m : ℝ) + 1) :=
        Nat.one_div_le_one_div (le_max_left m n)
      have h2 := dist_triangle (val x) (val y) (val q)
      have h3 : dist (val y) (val x) < ε / 2 := hy1
      rw [dist_comm] at h3
      linarith
    obtain ⟨i, hi⟩ := he' hxK
    have hxW : x ∈ W i := by
      have : x = e i := val_injective hi.symm
      rw [this]; exact hWe i
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (hx (max i (N i))) (W i) (hWc i).isOpen hxW
    exact hy'.2 (mem_iUnion₂.mpr ⟨i, ⟨le_max_left _ _, le_max_right _ _⟩, hy⟩)

end TopologyByExample.OpenProblems.Resolved.RefinedLine
