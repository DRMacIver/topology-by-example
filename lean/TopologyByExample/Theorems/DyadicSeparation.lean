/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.SparseTwin051
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.SeparationMore

/-!
# Separation by dyadic histories

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.RationalSequence

private def cut (x : ℝ) (n : ℕ) : ℝ := (⌊x * 2 ^ n⌋ : ℝ) / 2 ^ n

private theorem cut_cut (x : ℝ) (n j : ℕ) :
    cut (cut x n) j = cut x (min j n) := by
  unfold cut
  rcases le_total j n with h | h
  · rw [min_eq_left h]
    congr 2
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    have hm : (↑(2 ^ k : ℕ) : ℝ) = 2 ^ k := by norm_cast
    rw [pow_add, ← hm]
    rw [show (↑⌊x * (2 ^ j * ↑(2 ^ k : ℕ))⌋ : ℝ) / (2 ^ j * ↑(2 ^ k : ℕ)) * 2 ^ j =
      (↑⌊x * 2 ^ j * ↑(2 ^ k : ℕ)⌋ : ℝ) / ↑(2 ^ k : ℕ) by
      rw [mul_assoc]; field_simp]
    rw [Int.floor_div_natCast, Int.floor_intCast, Int.mul_natCast_floor_div_cancel (by positivity)]
  · rw [min_eq_right h]
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [pow_add, show (↑⌊x * 2 ^ n⌋ : ℝ) / 2 ^ n * (2 ^ n * 2 ^ k) =
      ↑(⌊x * 2 ^ n⌋ * (2 : ℤ) ^ k) by push_cast; field_simp]
    rw [Int.floor_intCast]
    push_cast
    field_simp

private theorem seq_cut {x : RationalSequence} (hx : Irrational (toReal x)) (n : ℕ) :
    seq x n = toReal.symm (cut (toReal x) n) := by
  rw [seq, approx_of_irrational hx]
  rfl

private theorem closed_irr {s : Set RationalSequence} (hs : s ⊆ irrationals) : IsClosed s := by
  apply isOpen_compl_iff.mp
  exact isOpen_iff.mpr fun x _ ↦ .of_forall fun k h ↦ not_irrational_seq x k (hs h)

private theorem cut_locally_constant {x : ℝ} (hx : Irrational x) (n : ℕ) :
    ∀ᶠ y in 𝓝 x, cut y n = cut x n := by
  have hi : Irrational (x * 2 ^ n) := by
    simpa using hx.mul_natCast (by positivity : (2 : ℕ) ^ n ≠ 0)
  have hlo := lt_of_le_of_ne (Int.floor_le (x * 2 ^ n)) (hi.ne_int _).symm
  have hc : Continuous fun y : ℝ ↦ y * 2 ^ n := continuous_id.mul continuous_const
  filter_upwards [(hc.tendsto x).eventually (Ioo_mem_nhds hlo (Int.lt_floor_add_one _))]
    with y hy
  unfold cut
  rw [Int.floor_eq_iff.mpr ⟨hy.1.le, hy.2⟩]

/-- A countable dense family of irrational branches cannot be separated
from the remaining irrational branches. -/
theorem not_pseudonormal : ¬ PseudonormalSpace RationalSequence := by
  intro h
  obtain ⟨T, hi, hc, hd⟩ := dense_irrational.exists_countable_dense_subset
  let S := toReal.symm '' T
  have hs : S ⊆ irrationals := by
    rintro _ ⟨y, hy, rfl⟩
    exact hi hy
  obtain ⟨U, V, hu, hv, hsu, hsv, huv⟩ :=
    h.out (hc.image toReal.symm) (closed_irr hs)
      (closed_irr (show irrationals \ S ⊆ irrationals from sdiff_subset))
      (disjoint_sdiff_right)
  let W (n : ℕ) := interior {x : ℝ | ∃ k ≥ n, toReal.symm (cut x k) ∈ U}
  have hw (n) : Dense (W n) := by
    apply hd.mono
    intro x hx
    obtain ⟨k, hk, hu'⟩ := ((eventually_ge_atTop n).and
      (isOpen_iff.mp hu _ (hsu ⟨x, hx, rfl⟩))).exists
    rw [seq_cut (x := toReal.symm x) (hi hx)] at hu'
    apply mem_interior_iff_mem_nhds.mpr
    filter_upwards [cut_locally_constant (hi hx) k] with y hy
    exact ⟨k, hk, by rw [hy]; exact hu'⟩
  have hw' : Dense (⋂ n, W n) := dense_iInter_of_isOpen (fun _ ↦ isOpen_interior) hw
  have hg : IsGδ (⋂ n, W n) := .iInter fun _ ↦ isOpen_interior.isGδ
  obtain ⟨x, ⟨hx, hxt⟩, hxw⟩ := (Dense.inter_of_Gδ
    (IsGδ.setOfPred_irrational.inter hc.isGδ_compl) hg
    (Dense.inter_of_Gδ IsGδ.setOfPred_irrational hc.isGδ_compl dense_irrational
      (hc.dense_compl ℝ)) hw').nonempty
  have hv' : toReal.symm x ∈ V :=
    hsv ⟨hx, by rintro ⟨y, hy, he⟩; exact hxt (toReal.symm.injective he ▸ hy)⟩
  obtain ⟨n, hn⟩ := eventually_atTop.mp (isOpen_iff.mp hv _ hv')
  obtain ⟨k, hk, hk'⟩ := interior_subset (mem_iInter.mp hxw n)
  exact disjoint_left.mp huv hk' (by
    simpa only [seq_cut (x := toReal.symm x) hx, Equiv.apply_symm_apply] using hn k hk)

/-- The last decisive value is low. The two thresholds leave a gap,
so a convergent sequence cannot change its decision infinitely often. -/
private def low (a : ℕ → ℝ) : Prop :=
  ∃ k, a k < 1 / 3 ∧ ∀ j ≥ k, a j < 2 / 3

private theorem stable {a : ℕ → ℝ} {r : ℝ} (ha : Tendsto a atTop (𝓝 r)) :
    ∀ᶠ n in atTop, low (fun j ↦ a (min j n)) ↔ low a := by
  by_cases h : low a
  · obtain ⟨k, hk, hk'⟩ := h
    filter_upwards [eventually_ge_atTop k] with n hn
    exact iff_of_true ⟨k, by simpa only [min_eq_left hn] using hk, fun j hj ↦ hk' _ (le_min hj hn)⟩
      ⟨k, hk, hk'⟩
  by_cases hs : ∀ᶠ j in atTop, a j < 2 / 3
  · obtain ⟨N, hN⟩ := eventually_atTop.mp hs
    filter_upwards [eventually_ge_atTop N] with n hn
    refine iff_of_false ?_ h
    rintro ⟨k, hk, hk'⟩
    refine h ⟨min k n, hk, fun j hj ↦ ?_⟩
    rcases le_total n j with hnj | hjn
    · exact hN j (hn.trans hnj)
    rcases le_or_gt k j with hkj | hjk
    · simpa only [min_eq_left hjn] using hk' j hkj
    · exact hN j (hn.trans ((min_le_iff.mp hj).resolve_left hjk.not_ge))
  have hr : 1 / 3 < r := by
    by_contra! hr
    exact hs (ha.eventually (gt_mem_nhds (by linarith : r < 2 / 3)))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ha.eventually (lt_mem_nhds hr))
  obtain ⟨m, hm, hm'⟩ := not_forall.mp (fun he : ∀ j ≥ N, a j < 2 / 3 ↦
    hs (eventually_atTop.mpr ⟨N, he⟩)) |>.imp fun _ ↦ not_forall.mp
  filter_upwards [eventually_ge_atTop m] with n hn
  refine iff_of_false ?_ h
  rintro ⟨k, hk, hk'⟩
  by_cases hkm : k ≤ m
  · exact hm' (by simpa only [min_eq_left hn] using hk' m hkm)
  exact (hN _ (le_min (hm.trans (le_of_not_ge hkm)) (hm.trans hn))).not_ge hk.le

private def history (f : RationalSequence → ℝ) (x : RationalSequence) (n : ℕ) : ℝ :=
  f (toReal.symm (cut (toReal x) n))

private def chosen (f : RationalSequence → ℝ) : Set RationalSequence :=
  {x | f x = 0 ∨ (f x ≠ 1 ∧ low (history f x))}

private theorem agree {f : RationalSequence → ℝ} {x : RationalSequence}
    (h : Tendsto (history f x) atTop (𝓝 (f x))) : x ∈ chosen f ↔ low (history f x) := by
  constructor
  · rintro (hx | ⟨_, hh⟩)
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (h.eventually
        (gt_mem_nhds (show f x < 1 / 3 by rw [hx]; norm_num)))
      exact ⟨N, hN N le_rfl, fun i hi ↦ (hN i hi).trans (by norm_num)⟩
    exact hh
  · rintro ⟨k, hk, hk'⟩
    refine Or.inr ⟨fun he ↦ ?_, k, hk, hk'⟩
    obtain ⟨j, hj, hj'⟩ := ((eventually_ge_atTop k).and
      (h.eventually (lt_mem_nhds (show 2 / 3 < f x by rw [he]; norm_num)))).exists
    exact hj'.not_ge (hk' j hj).le

private theorem clopen_chosen {f : RationalSequence → ℝ} (hf : Continuous f) :
    IsClopen (chosen f) := by
  have ev (x : RationalSequence) : ∀ᶠ n in atTop, seq x n ∈ chosen f ↔ x ∈ chosen f := by
    by_cases hx : Irrational (toReal x)
    · have ha : Tendsto (history f x) atTop (𝓝 (f x)) := by
        unfold history
        simpa only [Function.comp_def, seq_cut hx] using
          (hf.tendsto x).comp (tendsto_seq x)
      filter_upwards [stable ha] with n hn
      have he : history f (seq x n) = fun j ↦ history f x (min j n) := by
        funext j
        simp only [history, seq_cut hx, Equiv.apply_symm_apply, cut_cut]
      have ht : Tendsto (history f (seq x n)) atTop (𝓝 (f (seq x n))) := by
        apply tendsto_const_nhds.congr'
        filter_upwards [eventually_ge_atTop n] with j hj
        rw [he]
        simp only [min_eq_right hj, seq_cut hx, history]
      rw [agree ht, agree ha, he]
      exact hn
    exact .of_forall fun n ↦ by rw [seq_of_not_irrational hx]
  exact ⟨isOpen_compl_iff.mp (isOpen_iff.mpr fun x hx ↦
    (ev x).mono fun _ he ↦ mt he.mp hx),
    isOpen_iff.mpr fun x hx ↦ (ev x).mono fun _ he ↦ he.mpr hx⟩

/-- Two disjoint zero sets can be separated by a clopen dyadic colouring. -/
theorem stronglyZeroDimensional : StronglyZeroDimensionalSpace RationalSequence := by
  constructor
  rintro _ _ ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩ hd
  have hn (x : RationalSequence) : |f x| + |g x| ≠ 0 := by
    intro he
    obtain ⟨h, h'⟩ := (add_eq_zero_iff_of_nonneg (abs_nonneg _) (abs_nonneg _)).mp he
    exact disjoint_left.mp hd (abs_eq_zero.mp h) (abs_eq_zero.mp h')
  let p := fun x ↦ |f x| / (|f x| + |g x|)
  have hp : Continuous p := hf.abs.div (hf.abs.add hg.abs) hn
  refine ⟨_, clopen_chosen hp, fun x hx ↦ Or.inl ?_, fun x hx hx' ↦ ?_⟩
  · change f x = 0 at hx
    simp [p, hx]
  · change g x = 0 at hx
    have he : p x = 1 := (div_eq_one_iff_eq (hn x)).mpr (by simp [hx])
    exact hx'.elim (fun h ↦ one_ne_zero (he.symm.trans h)) fun h ↦ h.1 he

end TopologyByExample.RationalSequence
