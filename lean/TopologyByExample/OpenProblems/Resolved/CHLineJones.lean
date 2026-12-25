/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.Resolved.CHLine
import TopologyByExample.Theorems.DoubleJonesConnected
import TopologyByExample.Theorems.HereditarySeparability

/-!
# A hereditarily separable regular space that is not completely regular

Under the continuum hypothesis we take the refinement of the real line in which every colour sees
itself and the colour `0`. The points of colour `1` and the points of colour `2` form two disjoint
closed sets. If a continuous real function has the value `1` at all but countably many points of one
of these sets, then the set of points of colour `0` with values close to `1` is dense in the real
line for the usual topology, and so the function has the value `1` at all but countably many points
of the other set. In the double Jones space over this space the function carries the value `1` from
one level to the next, so the upper end cannot be separated from a closed set on level `0`.

The refinement is a variant of a construction of Juhász, Kunen and Rudin.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CHLine

/-- A colour sees itself and the colour `0`. -/
private def Zero (k j : ℕ) : Prop := j = k ∨ j = 0

private theorem zero_refl (k : ℕ) : Zero k k := Or.inl rfl

private theorem zero_trans (k j i : ℕ) (h : Zero k j) (h' : Zero j i) : Zero k i := by
  unfold Zero at *; omega

variable {d : Data Zero}

private theorem exists_colour_near (k : ℕ) {U : Set ℝ} (hU : IsOpen U) {p : ℝ} (hp : p ∈ U)
    {N : Set ℝ} (hN : N.Countable) : ∃ x ∈ U, d.c x = k ∧ x ∉ N := by
  obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.mp hU p hp
  have h1 : ¬(Icc (p - ε / 2) (p + ε / 2)).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_Icc_real (by linarith), not_le]
    exact Cardinal.aleph0_lt_continuum
  obtain ⟨x, ⟨hx, hk⟩, hxN⟩ := not_subset.mp fun h' ↦ d.colour k _ isClosed_Icc h1 (hN.mono h')
  refine ⟨x, h ?_, hk, hxN⟩
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  constructor <;> linarith [hx.1, hx.2]

private theorem step {f : Line d → ℝ} (hf : Continuous f) (i j : ℕ)
    (h : {x : ℝ | d.c x = i ∧ f x ≠ 1}.Countable) : {x : ℝ | d.c x = j ∧ f x ≠ 1}.Countable := by
  let M (k : ℕ) : Set (Line d) := {x | d.c x = 0 ∧ dist (f x) 1 < 1 / ((k : ℝ) + 1)}
  have hM (k : ℕ) (p : ℝ) : p ∈ closure (val d '' M k) := by
    refine mem_closure_iff.mpr fun U hU hpU ↦ ?_
    let A : Set (Line d) := {x | d.c x = 0 ∧ val d x ∈ U}
    obtain ⟨x₀, hx₀, hx₀', -⟩ := exists_colour_near (d := d) 0 hU hpU countable_empty
    obtain ⟨t, htA, ht⟩ := exists_dense_seq (A := A) ⟨x₀, hx₀', hx₀⟩
    obtain ⟨N, hN, hN'⟩ := exists_countable_exception t
    obtain ⟨a, haU, hai, haN⟩ := exists_colour_near (d := d) i hU hpU (hN.union h)
    rw [mem_union, not_or] at haN
    have h1 : f a = 1 := by
      by_contra h'
      exact haN.2 ⟨hai, h'⟩
    have h2 := hN' (pt d a) haN.1 (fun n ↦ Or.inr (htA n).1)
      (closure_minimal ht isClosed_closure (mem_closure_iff.mpr fun V hV haV ↦ by
        obtain ⟨y, hy, hy', -⟩ := exists_colour_near (d := d) 0 (hV.inter hU) ⟨haV, haU⟩
          countable_empty
        exact ⟨y, hy.1, y, ⟨hy', hy.2⟩, rfl⟩))
    obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff.mp h2 (f ⁻¹' Metric.ball 1 (1 / ((k : ℝ) + 1)))
      (Metric.isOpen_ball.preimage hf) (by
        change f a ∈ Metric.ball (1 : ℝ) (1 / ((k : ℝ) + 1))
        rw [h1]
        exact Metric.mem_ball_self (by positivity))
    exact ⟨val d (t n), (htA n).2, t n, ⟨(htA n).1, hy⟩, rfl⟩
  have hM' (k : ℕ) : ∃ N : Set ℝ, N.Countable ∧ ∀ x : ℝ, x ∉ N →
      dist (f x) 1 ≤ 1 / ((k : ℝ) + 1) := by
    have hne : (M k).Nonempty := by
      obtain ⟨_, -, y, hy, -⟩ := mem_closure_iff.mp (hM k 0) univ isOpen_univ (mem_univ _)
      exact ⟨y, hy⟩
    obtain ⟨t, htM, ht⟩ := exists_dense_seq hne
    obtain ⟨N, hN, hN'⟩ := exists_countable_exception t
    refine ⟨N, hN, fun x hx ↦ ?_⟩
    have h2 := hN' (pt d x) hx (fun n ↦ Or.inr (htM n).1)
      (closure_minimal ht isClosed_closure (hM k x))
    exact closure_minimal (t := {y | dist (f y) 1 ≤ 1 / ((k : ℝ) + 1)})
      (range_subset_iff.mpr fun n ↦ (htM n).2.le)
      (isClosed_le (hf.dist continuous_const) continuous_const) h2
  choose N hN hN' using hM'
  refine (countable_iUnion hN).mono fun x hx ↦ ?_
  by_contra hxN
  simp only [mem_iUnion, not_exists] at hxN
  refine hx.2 (dist_le_zero.mp (ge_of_tendsto tendsto_one_div_add_atTop_nhds_zero_nat
    (Eventually.of_forall fun k ↦ hN' k x (hxN k))))

private theorem isClosed_colour {i : ℕ} (hi : i ≠ 0) : IsClosed {x : Line d | d.c x = i} := by
  have h : IsOpen {x : Line d | d.c x ∈ {j | j ≠ i}} := isOpen_colour fun k hk j hj ↦ by
    rcases hj with rfl | rfl
    · exact hk
    · exact hi.symm
  exact ⟨h⟩

private def jones (d : Data Zero) : DoubleJones.Data (Line d) where
  H := {x | d.c x = 1}
  K := {x | d.c x = 2}
  closedH := isClosed_colour one_ne_zero
  closedK := isClosed_colour two_ne_zero
  disjoint := disjoint_left.mpr fun x (h : d.c x = 1) (h' : d.c x = 2) ↦ by omega

private theorem hereditarilySeparable_jones :
    HereditarilySeparableSpace (DoubleJones.Space (jones d)) := by
  have hs : HereditarilySeparableSpace (Line d) := hereditarilySeparable zero_refl
  let K : Option (Option ℤ) → Set (DoubleJones.Space (jones d))
    | none => {.pos}
    | some none => {.neg}
    | some (some n) => range ((jones d).chart n)
  refine hereditarilySeparableSpace_of_iUnion (K := K) (eq_univ_of_forall fun x ↦ ?_) ?_
  · obtain ⟨_ | _ | ⟨n, y⟩, rfl⟩ := (jones d).surjective_quotient x
    · exact mem_iUnion.mpr ⟨some none, rfl⟩
    · exact mem_iUnion.mpr ⟨none, rfl⟩
    · exact mem_iUnion.mpr ⟨some (some n), y, rfl⟩
  · rintro (_ | _ | n)
    · exact ⟨fun S ↦ have : Countable ({.pos} : Set (DoubleJones.Space (jones d))) :=
        (countable_singleton _).to_subtype; inferInstance⟩
    · exact ⟨fun S ↦ have : Countable ({.neg} : Set (DoubleJones.Space (jones d))) :=
        (countable_singleton _).to_subtype; inferInstance⟩
    · exact hereditarilySeparable_range ((jones d).continuous_chart n) hs.out

private theorem not_completelyRegular : ¬CompletelyRegularSpace (DoubleJones.Space (jones d)) := by
  intro h
  obtain ⟨f, hf, hf0, hf1⟩ := h.completely_regular .pos ((jones d).chart 0 '' (jones d).H)
    (((jones d).closedEmbedding_chart 0).isClosedMap _ (jones d).closedH) (by
      rintro ⟨y, -, h⟩
      cases h)
  let g (n : ℤ) (x : Line d) : ℝ := f ((jones d).chart n x)
  have hg (n : ℤ) : Continuous (g n) :=
    continuous_subtypeVal.comp (hf.comp ((jones d).continuous_chart n))
  have key (n : ℕ) : {x : ℝ | d.c x = 1 ∧ g n x ≠ 1}.Countable ∧
      {x : ℝ | d.c x = 2 ∧ g n x ≠ 1}.Countable := by
    induction n with
    | zero =>
      have h1 : {x : ℝ | d.c x = 1 ∧ g 0 x ≠ 1}.Countable := by
        refine countable_empty.mono fun x hx ↦ hx.2 ?_
        exact congrArg Subtype.val (hf1 (mem_image_of_mem _ (show x ∈ (jones d).H from hx.1)))
      exact ⟨h1, step (hg 0) 1 2 h1⟩
    | succ n ih =>
      by_cases hn : (n : ℤ) % 2 = 0
      · have h1 : {x : ℝ | d.c x = 1 ∧ g (n + 1) x ≠ 1}.Countable :=
          ih.1.mono fun x (hx : d.c x = 1 ∧ g (n + 1) x ≠ 1) ↦ And.intro hx.1 (fun h' ↦
            hx.2 (Eq.trans (congrArg (fun p ↦ (f p : ℝ))
            ((jones d).chart_add_one_of_even hn (show x ∈ (jones d).H from hx.1)).symm) h'))
        exact_mod_cast And.intro h1 (step (hg _) 1 2 h1)
      · have h1 : {x : ℝ | d.c x = 2 ∧ g (n + 1) x ≠ 1}.Countable :=
          ih.2.mono fun x (hx : d.c x = 2 ∧ g (n + 1) x ≠ 1) ↦ And.intro hx.1 (fun h' ↦
            hx.2 (Eq.trans (congrArg (fun p ↦ (f p : ℝ))
            ((jones d).chart_add_one_of_odd hn (show x ∈ (jones d).K from hx.1)).symm) h'))
        exact_mod_cast And.intro (step (hg _) 2 1 h1) h1
  have hy (n : ℤ) : ∃ y : Line d, 0 ≤ n → g n y = 1 := by
    obtain ⟨y, -, hy, hy'⟩ := exists_colour_near (d := d) 1 isOpen_univ (mem_univ 0)
      (key n.toNat).1
    refine ⟨y, fun hn ↦ ?_⟩
    by_contra h'
    rw [Int.toNat_of_nonneg hn] at hy'
    exact hy' ⟨hy, h'⟩
  choose y hy using hy
  have ht : Tendsto (fun n ↦ (f ((jones d).chart n (y n)) : ℝ)) atTop (𝓝 0) := by
    have h1 := (continuous_subtypeVal.comp hf).continuousAt.tendsto.comp ((jones d).tendsto_pos y)
    simp only [Function.comp_apply, hf0] at h1
    exact h1
  have h1 : Tendsto (fun _ : ℤ ↦ (1 : ℝ)) atTop (𝓝 0) := by
    refine ht.congr' ?_
    filter_upwards [eventually_ge_atTop 0] with n hn
    exact hy n hn
  exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds h1)

/-- Under the continuum hypothesis there is a hereditarily separable regular space that is not
completely regular. -/
public theorem op9213_of_ch (h : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    FrontierMined.Curated100Frontier9213 := by
  obtain ⟨d⟩ := exists_data (Sees := Zero) zero_refl zero_trans h
  have := zeroDimensionalSpace (d := d)
  exact ⟨DoubleJones.Space (jones d), inferInstance, hereditarilySeparable_jones, inferInstance,
    not_completelyRegular⟩

end TopologyByExample.OpenProblems.Resolved.CHLine
