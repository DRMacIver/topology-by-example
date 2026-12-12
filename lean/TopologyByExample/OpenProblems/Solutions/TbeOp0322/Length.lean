/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.LengthBarrier

/-!
# Constructing the escape length of an NSS group

The word norm of reciprocal escape times detects the given topology.
The finite power bound also controls conjugation uniformly on compact sets.
This follows the strategy of the Gleason and Yamabe estimates in Tao,
*Hilbert's Fifth Problem and Related Topics*, §1.5.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

variable {G : Type} [Group G]

/-- Subadditivity bounds the length of every power. -/
theorem length_pow {f : G → ℝ} (h1 : f 1 = 0) (hm : ∀ x y, f (x * y) ≤ f x + f y)
    (x : G) (n : ℕ) : f (x ^ n) ≤ n * f x := by
  induction n with
  | zero => simp [h1]
  | succ n ih =>
    rw [pow_succ]
    apply (hm _ _).trans
    push_cast
    linarith

namespace NssLength

variable {U : Set G}

private noncomputable def len (U : Set G) : G → ℝ := wordNorm (price U)

private theorem len_upper (hU : 1 ∈ U) (x : G) (n : ℕ) (h : ∀ j ≤ n, x ^ j ∈ U) :
    len U x ≤ 1 / ((n : ℝ) + 1) :=
  (wordNorm_le (nonneg hU) x).trans (le x n h)

variable [TopologicalSpace G] [IsTopologicalGroup G]

private theorem len_continuous (hu : U ∈ 𝓝 1) (hs : U⁻¹ = U) : Continuous (len U) := by
  have h := nonneg (mem_of_mem_nhds hu)
  rw [Metric.continuous_iff']
  intro x ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have ht : ∀ᶠ y in 𝓝 x, ∀ i ∈ Iic n, (y * x⁻¹) ^ i ∈ U := by
    apply (eventually_all_finite (finite_Iic n)).mpr
    intro i _
    have hf : Continuous (fun y ↦ (y * x⁻¹) ^ i) :=
      (continuous_id.mul continuous_const).pow i
    exact hf.continuousAt (by simpa)
  filter_upwards [ht] with y hy
  have hb : len U (y * x⁻¹) < ε :=
    (len_upper (mem_of_mem_nhds hu) _ n hy).trans_lt hn
  have hxy : len U y ≤ len U (y * x⁻¹) + len U x := by
    simpa [len] using wordNorm_mul h (y * x⁻¹) x
  have hyx : len U x ≤ len U (y * x⁻¹) + len U y := by
    have he := wordNorm_mul h (y * x⁻¹)⁻¹ y
    rw [wordNorm_inv h (inv hs)] at he
    simpa [len] using he
  rw [Real.dist_eq, abs_sub_lt_iff]
  constructor <;> linarith

private def Small (U : Set G) : Prop :=
  ∀ V ∈ 𝓝 (1 : G), ∃ r : ℝ, 0 < r ∧ ∀ x, len U x < r → x ∈ V

private theorem len_small [T2Space G] [LocallyCompactSpace G] (hw : Weighted G)
    (hu : U ∈ 𝓝 1) (hs : U⁻¹ = U) (hd : Detect U) : Small U := by
  obtain ⟨W, hn, hc, hi, ht⟩ := exists_compact_power_subset 5 hu
  have hW : W ⊆ U := by
    have := Set.pow_subset_pow_right (mem_of_mem_nhds hn) (by decide : 1 ≤ 5)
    rw [pow_one] at this
    exact this.trans ht
  have h1 := mem_of_mem_nhds hu
  obtain ⟨r, hr, hb⟩ := barrier hw h1 hs hd hn hc hi ht
  intro V hv
  obtain ⟨n, hn', hp⟩ := hd V hv
  refine ⟨r / n, by positivity, fun x hx ↦ hp x fun j hj ↦ hW (hb _ ?_)⟩
  have h := nonneg h1
  apply (length_pow (wordNorm_one h) (wordNorm_mul h) x j).trans_lt
  exact (mul_le_mul_of_nonneg_right (by exact_mod_cast hj : (j : ℝ) ≤ n)
    (wordNorm_nonneg h _)).trans_lt ((lt_div_iff₀' (by positivity : 0 < (n : ℝ))).mp hx)

omit [IsTopologicalGroup G] in
private theorem len_pos [T2Space G] (h : Small U) (x : G) (hx : x ≠ 1) : 0 < len U x := by
  obtain ⟨_, hr, hb⟩ := h {x}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hx))
  exact hr.trans_le (le_of_not_gt fun he ↦ hb x he rfl)

private theorem len_conj [T2Space G] (hu : U ∈ 𝓝 1) (h : Small U)
    (K : Set G) (hk : IsCompact K) :
    ∃ C : ℝ, 0 < C ∧ ∀ g ∈ K, ∀ x, len U (g * x * g⁻¹) ≤ C * len U x := by
  let F (p : G × G) := p.1 * p.2 * p.1⁻¹
  have hf : Continuous F := (continuous_fst.mul continuous_snd).mul continuous_fst.inv
  have he : K ×ˢ ({1} : Set G) ⊆ F ⁻¹' interior U := by
    rintro ⟨g, x⟩ ⟨_, hx⟩
    change x = 1 at hx
    subst x
    simpa [F] using mem_interior_iff_mem_nhds.mpr hu
  obtain ⟨A, B, _, ho, ha, hb, ht⟩ :=
    generalized_tube_lemma hk isCompact_singleton (isOpen_interior.preimage hf) he
  obtain ⟨r, hr, hl⟩ := h B (ho.mem_nhds (hb rfl))
  refine ⟨2 / r, by positivity, fun g hg x ↦ ?_⟩
  by_cases hx : x = 1
  · subst x
    simp [len, wordNorm_one (nonneg (mem_of_mem_nhds hu))]
  have hx' := len_pos h x hx
  let n := ⌊(r / 2) / len U x⌋₊
  have hun : (n : ℝ) * len U x ≤ r / 2 :=
    (le_div_iff₀ hx').mp (Nat.floor_le (by positivity))
  apply (len_upper (mem_of_mem_nhds hu) _ n ?_).trans
  · have hm := (div_lt_iff₀ hx').mp (Nat.lt_floor_add_one ((r / 2) / len U x))
    rw [div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) hr]
    change r / 2 < ((n : ℝ) + 1) * len U x at hm
    linarith
  · intro j hj
    rw [conj_pow]
    have h1 := nonneg (mem_of_mem_nhds hu)
    have hy : len U (x ^ j) < r := by
      apply (length_pow (wordNorm_one h1) (wordNorm_mul h1) x j).trans_lt
      exact (mul_le_mul_of_nonneg_right (by exact_mod_cast hj : (j : ℝ) ≤ n)
        hx'.le).trans_lt (hun.trans_lt (by linarith))
    exact interior_subset (show g * x ^ j * g⁻¹ ∈ interior U from
      ht (show (g, x ^ j) ∈ A ×ˢ B from ⟨ha hg, hl _ hy⟩))

end NssLength

open NssLength in
/-- The weighted trapping estimate gives a bounded escape length on an NSS group. -/
theorem exists_length [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    [LocallyCompactSpace G] (hw : Weighted G) (h : RecentProgress3Part1.IsNssGroup G) :
    Nonempty (EscapeLength G) := by
  obtain ⟨U, hu, hs, hd⟩ := exists_detect h
  have h1 := mem_of_mem_nhds hu
  have hh := nonneg h1
  have ht := len_small hw hu hs hd
  refine ⟨⟨len U, wordNorm_nonneg hh, ?_, wordNorm_one hh, len_pos ht,
    wordNorm_inv hh (inv hs), wordNorm_mul hh, len_continuous hu hs, ht, ⟨U, hu, ?_⟩,
    len_conj hu ht⟩⟩
  · intro x
    simpa using len_upper h1 x 0 (by simpa)
  · intro x n hn
    apply (mul_le_mul_of_nonneg_left (len_upper h1 x n hn) (Nat.cast_nonneg _)).trans
    rw [← mul_div_assoc, div_le_iff₀ (by positivity)]
    linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
