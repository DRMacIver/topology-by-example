/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A fan of dyadic sequences at infinity

At each rational we approach from above along dyadics. This gives a map from the
pointed coproduct of convergent sequences, all limits sent to infinity. Capturing
almost every term on every spoke forces infinitely many hits on one compact
sequence at an irrational, by the Baire category theorem.

Written with Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public noncomputable section

open Set Filter Topology OnePoint

namespace TopologyByExample.RationalSequence

private def dyad (q : ℚ) (k : ℕ) : ℤ := ⌊(q : ℝ) * 2 ^ k⌋ + 1

private def right (q : ℚ) (k : ℕ) : ℝ := (dyad q k : ℝ) / 2 ^ k

private theorem lt_right (q : ℚ) (k : ℕ) : (q : ℝ) < right q k := by
  unfold right dyad
  rw [lt_div_iff₀ (by positivity), Int.cast_add, Int.cast_one]
  exact Int.lt_floor_add_one _

private theorem tends_right (q : ℚ) : Tendsto (right q) atTop (𝓝 (q : ℝ)) := by
  have hi : Tendsto (fun k : ℕ ↦ (q : ℝ) + (1 / 2 : ℝ) ^ k) atTop (𝓝 (q : ℝ)) := by
    simpa using tendsto_const_nhds.add
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num))
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hi
    (fun k ↦ (lt_right q k).le) (fun k ↦ ?_)
  have h1 : (1 / 2 : ℝ) ^ k * 2 ^ k = 1 := by rw [← mul_pow]; norm_num
  unfold right dyad
  rw [div_le_iff₀ (by positivity), Int.cast_add, Int.cast_one, add_mul, h1]
  exact add_le_add_left (Int.floor_le _) _

private def embed (x : ℝ) : OnePoint RationalSequence := ↑(toReal.symm x)

private theorem tends_infty (q : ℚ) : Tendsto (embed ∘ right q) atTop (𝓝 ∞) := by
  refine hasBasis_nhds_infty.tendsto_right_iff.mpr fun K hK ↦ ?_
  let p := toReal.symm (q : ℝ)
  have hp : IsOpen ({p} : Set RationalSequence) :=
    isOpen_singleton_of_not_irrational (fun h ↦ h ⟨q, rfl⟩)
  have hc := (hK.2.inter_right hp.isClosed_compl).image continuous_toReal
  have hn : (q : ℝ) ∉ toReal '' (K ∩ {p}ᶜ) := by
    rintro ⟨x, ⟨_, hx⟩, he⟩
    exact hx (toReal.injective he)
  filter_upwards [(tends_right q).eventually (hc.isClosed.isOpen_compl.mem_nhds hn)] with k hk
  refine Or.inl ⟨_, fun h ↦ hk ⟨_, ⟨h, ?_⟩, rfl⟩, rfl⟩
  exact fun he ↦ (lt_right q k).ne' (congrArg toReal he)

private theorem avoids_finite {X : Type*} [TopologicalSpace X] [T1Space X]
    {x : X} {u : ℕ → X} (hu : Tendsto u atTop (𝓝 x)) (hne : ∀ k, u k ≠ x)
    {F : Set X} (hf : F.Finite) : ∀ᶠ k in atTop, u k ∉ F := by
  filter_upwards [hu.eventually ((hf.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
    (show x ∉ F \ {x} by simp))] with k hk
  exact fun he ↦ hk ⟨he, hne k⟩

private theorem spoke (q : ℚ) : (range (embed ∘ right q)).Infinite ∧
    Alpha.Converges ∞ (range (embed ∘ right q)) := by
  have ht := tends_infty q
  constructor
  · intro h
    obtain ⟨k, hk⟩ := (avoids_finite ht (fun _ ↦ coe_ne_infty _) h).exists
    exact hk (mem_range_self _)
  intro U hu
  rw [← Nat.cofinite_eq_atTop] at ht
  refine ((mem_cofinite.mp (ht hu)).image (embed ∘ right q)).subset ?_
  rintro _ ⟨⟨k, rfl⟩, hk⟩
  exact ⟨k, hk, rfl⟩

private def hits (A : Set (OnePoint RationalSequence)) (n : ℕ) : Set ℝ :=
  interior {x | ∃ k ≥ n, embed ((⌊x * 2 ^ k⌋ : ℝ) / 2 ^ k) ∈ A}

private theorem dense_hits {A : Set (OnePoint RationalSequence)}
    (ha : ∀ q, (range (embed ∘ right q) \ A).Finite) (n : ℕ) : Dense (hits A n) := by
  apply dense_iff_exists_between.mpr
  intro a b hab
  obtain ⟨q, hqa, hqb⟩ := exists_rat_btwn hab
  obtain ⟨k, hk, hk', hka⟩ := ((eventually_ge_atTop n).and
    (((tends_right q).eventually (gt_mem_nhds hqb)).and
      (avoids_finite (tends_infty q) (fun _ ↦ coe_ne_infty _) (ha q)))).exists
  have hm : embed (right q k) ∈ A := by
    by_contra h
    exact hka ⟨mem_range_self k, h⟩
  have hp : (0 : ℝ) < 2 ^ k := by positivity
  let u := ((dyad q k : ℝ) + 1) / 2 ^ k
  have hu : right q k < u := (div_lt_div_iff_of_pos_right hp).mpr (lt_add_one _)
  obtain ⟨x, hx, hx'⟩ := exists_between (lt_min hk' hu)
  refine ⟨x, mem_interior_iff_mem_nhds.mpr ?_, hqa.trans ((lt_right q k).trans hx),
    (lt_min_iff.mp hx').1⟩
  refine Filter.mem_of_superset (Ioo_mem_nhds hx (lt_min_iff.mp hx').2) fun y hy ↦ ?_
  have he : ⌊y * 2 ^ k⌋ = dyad q k :=
    Int.floor_eq_iff.mpr ⟨((div_lt_iff₀ hp).mp hy.1).le, (lt_div_iff₀ hp).mp hy.2⟩
  exact ⟨k, hk, by rw [he]; exact hm⟩

/-- The one-point compactification of the rational sequence space fails α₁. -/
theorem not_alpha_one_compactification : ¬ Alpha.Space .one (OnePoint RationalSequence) := by
  intro h
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  obtain ⟨A, _, _, _, hc, hd⟩ := h.out ∞ (fun i ↦ range (embed ∘ right (e i)))
    (fun i ↦ ⟨countable_range _, spoke (e i)⟩) (by simp)
  have ha (q : ℚ) : (range (embed ∘ right q) \ A).Finite := by
    obtain ⟨i, rfl⟩ := he q
    exact hd i
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen
    (fun n ↦ (show IsOpen (hits A n) from isOpen_interior).inter
      (isOpen_compl_singleton (x := (e n : ℝ))))
    (fun n ↦ (dense_hits ha n).inter_of_isOpen_right (dense_compl_singleton _)
      isOpen_compl_singleton)).nonempty
  have hir : Irrational x := by
    rintro ⟨q, rfl⟩
    obtain ⟨i, rfl⟩ := he q
    exact (mem_iInter.mp hx i).2 rfl
  let p := toReal.symm x
  let K := basicNhd p 0
  have hn : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint RationalSequence)) ∈ 𝓝 ∞ :=
    hasBasis_nhds_infty.mem_of_mem ⟨(isCompact_basicNhd p 0).isClosed, isCompact_basicNhd p 0⟩
  have ht := (OnePoint.continuous_coe.tendsto p).comp (tendsto_seq p)
  have hne (k) : ((seq p k : RationalSequence) : OnePoint RationalSequence) ≠ ↑p := by
    intro heq
    exact not_irrational_seq p k ((OnePoint.coe_injective heq).symm ▸
      (show Irrational (toReal p) from hir))
  obtain ⟨n, hn'⟩ := eventually_atTop.1 (avoids_finite ht hne (hc _ hn))
  obtain ⟨k, hk, hka⟩ := interior_subset (mem_iInter.mp hx n).1
  apply hn' k hk
  refine ⟨?_, ?_⟩
  · change embed (approx x k) ∈ A
    rwa [approx_of_irrational hir]
  rintro (⟨z, hz, heq⟩ | heq)
  · exact hz ((OnePoint.coe_injective heq).symm ▸ seq_mem_basicNhd (Nat.zero_le k))
  exact coe_ne_infty _ heq

end TopologyByExample.RationalSequence
