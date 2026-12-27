/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ScheepersWqn
public import TopologyByExample.Theorems.AlphaHitting
public import TopologyByExample.OpenProblems.Resolved.SmallHitting
import all TopologyByExample.OpenProblems.Resolved.ScheepersWqn
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Sets of reals that avoid sequences

Under the Laver principles, a set of reals whose space of continuous functions has the diagonal
sequence property avoids sequences: Dow's argument turns the diagonal property into α₁, and this is
applied to continuous functions that peak at a prescribed distance from a given point. Without
further hypotheses, a hereditarily Hurewicz set of reals avoids sequences.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LaverSelections

open Alpha SelectionPrinciples

/-- If for a null sequence of null sequences of continuous functions one can choose one function
from each to obtain a null sequence. -/
def HasDiagonal (X : Type) [TopologicalSpace X] : Prop :=
  ∀ f : ℕ → ℕ → C(X, ℝ), (∀ n x, Tendsto (fun m ↦ f n m x) atTop (𝓝 0)) →
    ∃ k : ℕ → ℕ, ∀ x, Tendsto (fun n ↦ f n (k n) x) atTop (𝓝 0)

theorem hasDiagonal_of_selection {X : Type} [TopologicalSpace X]
    (h : SelectionS1 (gammaCovers X) (gammaCovers X)) : HasDiagonal X := by
  intro f hf
  obtain ⟨k, hk⟩ := ScheepersWqn.diagonal_of_gamma h (fun n m ↦ ⟨f n m, (f n m).continuous⟩)
    fun n ↦ (ScheepersWqn.pointwise _).mpr (hf n)
  exact ⟨k, (ScheepersWqn.pointwise _).mp hk⟩

/-- The infinite countable families of nonzero continuous functions that converge to zero. -/
def nullFamilies (X : Type) [TopologicalSpace X] : Set (Set (CpSpace X)) :=
  {A | A.Countable ∧ A.Infinite ∧ (⟨fun _ ↦ (0 : ℝ), continuous_const⟩ : CpSpace X) ∉ A ∧
    ∀ U, IsOpen U → (⟨fun _ ↦ (0 : ℝ), continuous_const⟩ : CpSpace X) ∈ U → (A \ U).Finite}

/-- The selection principle `S₁(Γ₀, Γ₀)` for the space of continuous functions. -/
def NullSelection (X : Type) [TopologicalSpace X] : Prop :=
  ∀ A : ℕ → Set (CpSpace X), (∀ n, A n ∈ nullFamilies X) →
    ∃ f : ℕ → CpSpace X, (∀ n, f n ∈ A n) ∧ range f ∈ nullFamilies X

theorem nullSelection_of_selection {X : Type} [TopologicalSpace X]
    (h : SelectionS1 (gammaCovers X) (gammaCovers X)) : NullSelection X :=
  ScheepersWqn.null_iff_wqn.mpr (ScheepersWqn.wqn_of_diagonal (ScheepersWqn.diagonal_of_gamma h))

theorem hasDiagonal_of_null {X : Type} [TopologicalSpace X] (h : NullSelection X) :
    HasDiagonal X := by
  intro f hf
  obtain ⟨k, hk⟩ := ScheepersWqn.diagonal_of_wqn (ScheepersWqn.null_iff_wqn.mp h)
    (fun n m ↦ ⟨f n m, (f n m).continuous⟩) fun n ↦ (ScheepersWqn.pointwise _).mpr (hf n)
  exact ⟨k, (ScheepersWqn.pointwise _).mp hk⟩

/-- Convergence in the space of continuous functions is pointwise convergence. -/
theorem tendsto_cp {X : Type} [TopologicalSpace X] {f : ℕ → CpSpace X} {g : CpSpace X} :
    Tendsto f atTop (𝓝 g) ↔ ∀ x, Tendsto (fun n ↦ (f n).val x) atTop (𝓝 (g.val x)) := by
  have h : Tendsto f atTop (𝓝 g) ↔ Tendsto (fun n ↦ (f n).val) atTop (𝓝 g.val) :=
    tendsto_subtype_rng (p := fun g : X → ℝ ↦ Continuous g)
  rw [h, tendsto_pi_nhds]

/-- The diagonal property gives α₂ for the space of continuous functions. -/
theorem two_of_hasDiagonal {X : Type} [TopologicalSpace X] (h : HasDiagonal X) :
    Space .two (CpSpace X) := by
  constructor
  intro g s hs _
  let e (n : ℕ) : ℕ ↪ s n := (hs n).2.1.natEmbedding
  have hinj (n) : Function.Injective fun m ↦ (e n m).val :=
    Subtype.val_injective.comp (e n).injective
  have hlim (n : ℕ) : Tendsto (fun m ↦ (e n m).val) atTop (𝓝 g) := by
    rw [← Nat.cofinite_eq_atTop]
    intro U hU
    refine (((hs n).2.2 U hU).preimage (f := fun m ↦ (e n m).val) (hinj n).injOn).subset
      fun m hm ↦ ⟨(e n m).property, hm⟩
  let F (p m : ℕ) : C(X, ℝ) := ⟨fun x ↦ (e p.unpair.1 (p.unpair.2 + m)).val.val x - g.val x,
    (e p.unpair.1 (p.unpair.2 + m)).val.property.sub g.property⟩
  obtain ⟨k, hk⟩ := h F fun p x ↦ by
    have h1 := tendsto_cp.mp ((hlim p.unpair.1).comp
      (tendsto_atTop_mono (fun m ↦ Nat.le_add_left m p.unpair.2) tendsto_id)) x
    have h2 := h1.sub_const (g.val x)
    rw [sub_self] at h2
    exact h2
  let a (p : ℕ) : CpSpace X := (e p.unpair.1 (p.unpair.2 + k p)).val
  have ha : Tendsto a atTop (𝓝 g) := tendsto_cp.mpr fun x ↦ by
    have h1 := (hk x).add_const (g.val x)
    simpa [F, a] using h1
  have hpair {n j : ℕ} (q : ℕ × ℕ) (hq : q = (n, j)) (l : ℕ) :
      (e q.1 (q.2 + l)).val = (e n (j + l)).val := by
    subst hq
    rfl
  have hrow (n : ℕ) : (s n ∩ range a).Infinite := by
    have h1 : (range fun j ↦ j + k (Nat.pair n j)).Infinite :=
      infinite_of_not_bddAbove fun ⟨M, hM⟩ ↦ by
        have : M + 1 + k (Nat.pair n (M + 1)) ≤ M := hM (mem_range_self (M + 1))
        omega
    refine (h1.image (hinj n).injOn).mono ?_
    rintro _ ⟨_, ⟨j, rfl⟩, rfl⟩
    exact ⟨(e n _).property, Nat.pair n j, hpair _ (Nat.unpair_pair n j) _⟩
  refine ⟨range a, ?_, countable_range a, (hrow 0).mono inter_subset_right, fun U hU ↦ ?_, hrow⟩
  · rintro _ ⟨p, rfl⟩
    exact mem_iUnion.mpr ⟨_, (e p.unpair.1 (p.unpair.2 + k p)).property⟩
  · have h1 := ha hU
    rw [← Nat.cofinite_eq_atTop] at h1
    refine (Set.Finite.image a h1).subset ?_
    rintro _ ⟨⟨p, rfl⟩, hp⟩
    exact ⟨p, hp, rfl⟩

/-- A continuous function on the line with a peak at one that vanishes at zero and far away. -/
noncomputable def peak (u : ℝ) : ℝ := max 0 (1 - |u - 1|)

theorem continuous_peak : Continuous peak :=
  continuous_const.max (continuous_const.sub (continuous_id.sub continuous_const).abs)

theorem peak_zero : peak 0 = 0 := by simp [peak]

theorem peak_of_two_le {u : ℝ} (h : 2 ≤ u) : peak u = 0 := by
  unfold peak
  rw [abs_of_nonneg (by linarith)]
  exact max_eq_left (by linarith)

theorem peak_ge {u : ℝ} (h : 1 / 2 ≤ u) (h' : u ≤ 1) : 1 / 2 ≤ peak u := by
  unfold peak
  rw [abs_of_nonpos (by linarith)]
  exact le_max_of_le_right (by linarith)

theorem tendsto_two_pow_mul {d : ℝ} (hd : 0 < d) : Tendsto (fun m : ℕ ↦ 2 ^ m * d) atTop atTop :=
  (tendsto_pow_atTop_atTop_of_one_lt (one_lt_two : (1 : ℝ) < 2)).atTop_mul_const hd

/-- A positive number `d ≤ 2⁻ʰ` satisfies `1/2 ≤ 2ᵐ d ≤ 1` for some `m ≥ h`. -/
theorem exists_scale {d : ℝ} (hd : 0 < d) {h : ℕ} (hle : 2 ^ h * d ≤ 1) :
    ∃ m, h ≤ m ∧ 1 / 2 ≤ 2 ^ m * d ∧ 2 ^ m * d ≤ 1 := by
  classical
  have hex : ∃ m, 1 < 2 ^ m * d := ((tendsto_two_pow_mul hd).eventually_gt_atTop 1).exists
  have h1 := Nat.find_spec hex
  have hlt : h < Nat.find hex := by
    by_contra hc
    have h2 : (2 : ℝ) ^ Nat.find hex ≤ 2 ^ h := pow_le_pow_right₀ one_le_two (not_lt.mp hc)
    nlinarith
  obtain ⟨m, hm⟩ : ∃ m, Nat.find hex = m + 1 := Nat.exists_eq_succ_of_ne_zero (by omega)
  have h3 := Nat.find_min hex (m := m) (by omega)
  rw [hm, pow_succ] at h1
  exact ⟨m, by omega, by linarith, not_lt.mp h3⟩

/-- The diagonal property gives avoidance of sequences under the Laver principles. -/
theorem avoids_of_hasDiagonal (hp : LaverPrinciples) {X : Set ℝ} (h : HasDiagonal X) :
    Avoids X := by
  intro z
  rcases X.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀⟩
  · exact ⟨fun _ ↦ 1, fun _ ↦ one_pos, fun x hx ↦ hx.elim⟩
  let T (e : ℕ) (x : ℝ) : ℝ := peak (2 ^ e.unpair.2 * |x - z e.unpair.1|)
  have hT (e : ℕ) : Continuous (T e) :=
    continuous_peak.comp (continuous_const.mul (continuous_id.sub continuous_const).abs)
  let C : Set ℝ := range fun p : ℕ × ℕ ↦
    (T p.1 x₀ - T p.2 x₀) / (1 / ((p.2 : ℝ) + 1) - 1 / ((p.1 : ℝ) + 1))
  obtain ⟨t, ht, htC⟩ : ∃ t ∈ Ioo (0 : ℝ) 1, t ∉ C := by
    by_contra! hc
    have h1 := Real.Ioo_countable_iff.mp ((countable_range _).mono hc)
    norm_num at h1
  let G (e : ℕ) : CpSpace X := ⟨fun x ↦ T e x + t * (1 / ((e : ℝ) + 1)),
    ((hT e).comp continuous_subtypeVal).add continuous_const⟩
  have hG : Function.Injective G := by
    intro e e' he
    by_contra hne
    have h1 : T e x₀ + t * (1 / ((e : ℝ) + 1)) = T e' x₀ + t * (1 / ((e' : ℝ) + 1)) :=
      congrArg (fun g : CpSpace X ↦ g.val ⟨x₀, hx₀⟩) he
    have h2 : 1 / ((e' : ℝ) + 1) - 1 / ((e : ℝ) + 1) ≠ 0 := by
      intro h3
      have h4 : (e' : ℝ) + 1 = e + 1 := by
        simpa using sub_eq_zero.mp h3
      exact hne (by exact_mod_cast (add_right_cancel h4).symm)
    refine htC ⟨(e, e'), ?_⟩
    simp only
    rw [div_eq_iff h2]
    linarith
  have hrow (i : ℕ) : Tendsto (fun m ↦ G (Nat.pair i m)) atTop (𝓝 (ScheepersWqn.zeroFn X)) := by
    refine tendsto_cp.mpr fun x ↦ ?_
    have h1 : Tendsto (fun m ↦ T (Nat.pair i m) x) atTop (𝓝 0) := by
      simp only [T, Nat.unpair_pair]
      rcases (abs_nonneg ((x : ℝ) - z i)).eq_or_lt with h0 | h0
      · simp [← h0, peak_zero]
      · refine tendsto_const_nhds.congr' ?_
        filter_upwards [(tendsto_two_pow_mul h0).eventually_ge_atTop 2] with m hm
        exact (peak_of_two_le hm).symm
    have h2 : Tendsto (fun m : ℕ ↦ t * (1 / ((Nat.pair i m : ℕ) + 1 : ℝ))) atTop (𝓝 (t * 0)) :=
      (tendsto_one_div_add_atTop_nhds_zero_nat.comp
        (tendsto_atTop_mono (fun m ↦ Nat.right_le_pair i m) tendsto_id)).const_mul t
    have h3 := h1.add h2
    rw [mul_zero, add_zero] at h3
    exact h3
  have hrinj (i : ℕ) : Function.Injective fun m ↦ G (Nat.pair i m) := fun m m' hm ↦
    (Nat.pair_eq_pair.mp (hG hm)).2
  obtain ⟨V, -, -, -, hV, hVs⟩ := (one_of_two_of_laver hp (two_of_hasDiagonal h)).out
    (ScheepersWqn.zeroFn X) (fun i ↦ range fun m ↦ G (Nat.pair i m))
    (fun i ↦ ⟨countable_range _, infinite_range_of_injective (hrinj i), fun U hU ↦ by
      have h1 := hrow i hU
      rw [← Nat.cofinite_eq_atTop] at h1
      refine (Set.Finite.image (fun m ↦ G (Nat.pair i m)) h1).subset ?_
      rintro _ ⟨⟨m, rfl⟩, hm⟩
      exact ⟨m, hm, rfl⟩⟩) (by intro he; cases he)
  have hh (i : ℕ) : ∃ N, ∀ m, N ≤ m → G (Nat.pair i m) ∈ V := by
    have h1 : {m | G (Nat.pair i m) ∉ V}.Finite :=
      ((hVs i).preimage (hrinj i).injOn).subset fun m hm ↦ ⟨mem_range_self m, hm⟩
    obtain ⟨N, hN⟩ := h1.bddAbove
    exact ⟨N + 1, fun m hm ↦ by_contra fun hc ↦ by
      have : m ≤ N := hN hc
      omega⟩
  choose N hN using hh
  refine ⟨fun i ↦ (1 / 2) ^ N i, fun i ↦ by positivity, fun x hx ↦ ?_⟩
  let W : Set (CpSpace X) := {g | |g.val ⟨x, hx⟩| < 1 / 2}
  have hW : W ∈ 𝓝 (ScheepersWqn.zeroFn X) := by
    have hc : Continuous fun g : CpSpace X ↦ |g.val ⟨x, hx⟩| :=
      ((continuous_apply (⟨x, hx⟩ : X)).comp continuous_subtypeVal).abs
    refine (isOpen_lt hc continuous_const).mem_nhds ?_
    change |(0 : ℝ)| < 1 / 2
    norm_num
  have hfin : (G ⁻¹' (V \ W)).Finite := (hV W hW).preimage hG.injOn
  have hfin' := hfin.image fun e ↦ e.unpair.1
  have hev : ∀ᶠ i in cofinite, i ∉ (fun e ↦ (Nat.unpair e).1) '' (G ⁻¹' (V \ W)) :=
    hfin'.compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at hev
  filter_upwards [hev] with i hi
  by_contra! hc
  have hd : 0 < |x - z i| := abs_pos.mpr (sub_ne_zero.mpr hc.1)
  have hle : 2 ^ N i * |x - z i| ≤ 1 := by
    calc (2 : ℝ) ^ N i * |x - z i| ≤ 2 ^ N i * (1 / 2) ^ N i :=
          mul_le_mul_of_nonneg_left hc.2 (by positivity)
      _ = 1 := by rw [← mul_pow]; norm_num
  obtain ⟨m, hm, h1, h2⟩ := exists_scale hd hle
  refine hi ⟨Nat.pair i m, ⟨hN i m hm, fun hw ↦ ?_⟩, by simp⟩
  have h3 : |T (Nat.pair i m) x + t * (1 / ((Nat.pair i m : ℕ) + 1 : ℝ))| < 1 / 2 := hw
  have h4 : 1 / 2 ≤ T (Nat.pair i m) x := by
    simp only [T, Nat.unpair_pair]
    exact peak_ge h1 h2
  have h5 : 0 ≤ t * (1 / ((Nat.pair i m : ℕ) + 1 : ℝ)) := mul_nonneg ht.1.le (by positivity)
  exact absurd ((le_abs_self _).trans_lt h3) (not_lt.mpr (by linarith))

end TopologyByExample.OpenProblems.Resolved.LaverSelections
