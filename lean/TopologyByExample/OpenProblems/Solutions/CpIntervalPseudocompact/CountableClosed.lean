/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Instances.ENat
public import TopologyByExample.OpenProblems.Solutions.DowkerAlephTwo.Ordinals
public import TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Defs

/-!
# A Tychonoff space whose countable subsets are closed, without `ω`-full `C(X, [0, 1])`

We build a Tychonoff space `Space` in which every countable subset is closed, but on which some
`[0, 1]`-valued function on a countable set has no continuous extension, so that
`¬ OmegaFull Space`.

The space is a subspace of `(ω₂ + 1) × (ω + 1)`, both factors with the order topology, written
here as `WithTop Omega2 × ℕ∞`. Its points are

* `(γ + 1, n)` for `γ < ω₂` and `n < ω` (these points are isolated);
* `(α, ω)` for `α` in the set `A` of points of cofinality `ω₁` below `ω₂`;
* `(ω₂, n)` for `n < ω`.

Being a subspace of a product of linearly ordered spaces, it is Tychonoff. A countable set `C`
misses a neighbourhood of every point outside it: at `(α, ω)` because the first coordinates of
points of `C` below `α` are bounded below `α`, and at `(ω₂, n)` because all first coordinates of
points of `C` are bounded below `ω₂`. Finally, a continuous `f` that is `0` at `(ω₂, n)` for even
`n` and `1` for odd `n` is close to these values on a tail of each row; taking `α ∈ A` above all
these tails, continuity at `(α, ω)` forces two isolated points of adjacent rows, with the same
first coordinate, to have values close to each other, a contradiction.

## References

* A. V. Osipov, arXiv:2610.04487v1 (2026), an arXiv preprint (read), Example 6.4, which attributes
  its space to T. Isiwata, Topology Proc. 11 (1986), Example 2 (not read). We use the subspace
  described above, with `A` the set of points of cofinality `ω₁` below `ω₂`, a variant of the
  space described there. The proofs here are the agents' own; the result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.CpIntervalPseudocompact.CountableClosed

/-- The ordinal `ω₂ + 1`, as `ω₂` with a top point added. -/
abbrev W : Type := WithTop Omega2

/-- The order topology on `ω₂ + 1`. -/
instance : TopologicalSpace W := Preorder.topology W

instance : OrderTopology W := ⟨rfl⟩

/-- The underlying set of the space, inside `(ω₂ + 1) × (ω + 1)`. -/
def carrier : Set (W × ℕ∞) :=
  {p | (∃ γ : Omega2, p.fst = ↑(Order.succ γ) ∧ p.snd ≠ ⊤) ∨
    (∃ α ∈ E, p.fst = ↑α ∧ p.snd = ⊤) ∨ (p.fst = ⊤ ∧ p.snd ≠ ⊤)}

/-- The space: `carrier` with the subspace topology. -/
abbrev Space : Type := carrier

instance : T35Space Space := inferInstance

/-! ### Facts about `ω₂` -/

/-- The points of cofinality `ω₁` are unbounded in `ω₂`. -/
theorem exists_mem_E_gt (β : Omega2) : ∃ α ∈ E, β < α := by
  obtain ⟨α, hα, hle⟩ := isStationary_E.isCofinal (Order.succ β)
  exact ⟨α, hα, (Order.lt_succ β).trans_le hle⟩

/-- Below a point of cofinality `ω₁`, successors stay below it. -/
theorem succ_lt_of_mem_E {α γ : Omega2} (hα : α ∈ E) (hγ : γ < α) : Order.succ γ < α := by
  obtain ⟨δ, hδ, h⟩ := exists_bound_of_mem_E hα (countable_singleton γ)
    (fun s hs ↦ (mem_singleton_iff.mp hs) ▸ hγ)
  exact (Order.succ_le_of_lt (h γ rfl)).trans_lt hδ

/-! ### Topological facts -/

/-- Successor points of `ω₂` are isolated in `ω₂ + 1`. -/
theorem isOpen_singleton_succ (γ : Omega2) : IsOpen ({↑(Order.succ γ)} : Set W) := by
  have : ({↑(Order.succ γ)} : Set W) = Ioo ↑γ ↑(Order.succ (Order.succ γ)) := by
    ext x
    induction x using WithTop.recTopCoe with
    | top => simp
    | coe y =>
      simp only [mem_singleton_iff, WithTop.coe_inj, mem_Ioo, WithTop.coe_lt_coe]
      constructor
      · rintro rfl
        exact ⟨Order.lt_succ γ, Order.lt_succ _⟩
      · rintro ⟨h1, h2⟩
        exact le_antisymm (Order.lt_succ_iff.mp h2) (Order.succ_le_of_lt h1)
  rw [this]
  exact isOpen_Ioo

/-- The interval `(γ, α + 1)` is the interval `(γ, α]`. -/
theorem Ioo_succ_eq (γ α : Omega2) :
    Ioo (↑γ : W) ↑(Order.succ α) = Ioc (↑γ : W) ↑α := by
  ext x
  induction x using WithTop.recTopCoe with
  | top => simp
  | coe y => simp [Order.lt_succ_iff]

/-- A point of `ω₂ + 1` below a point of `ω₂` is a point of `ω₂`. -/
theorem fst_ne_top_of_lt {x : W} {β : Omega2} (h : x < ↑β) : ∃ b : Omega2, x = ↑b := by
  induction x using WithTop.recTopCoe with
  | top => exact absurd h (not_lt.mpr le_top)
  | coe b => exact ⟨b, rfl⟩

/-! ### Countable sets are closed -/

/-- Every countable subset of the space is closed. -/
theorem isClosed_of_countable (C : Set Space) (hC : C.Countable) : IsClosed C := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  rw [mem_nhds_subtype]
  -- the first coordinates (in `ω₂`) of points of `C`
  set S : Set Omega2 := WithTop.some ⁻¹' ((fun c : Space ↦ c.val.fst) '' C) with hS
  have hSc : S.Countable := (hC.image _).preimage WithTop.coe_injective
  rcases x.property with ⟨γ, h1, h2⟩ | ⟨α, hα, h1, h2⟩ | ⟨h1, h2⟩
  · refine ⟨{x.val}, IsOpen.mem_nhds ?_ rfl, ?_⟩
    · rw [← Prod.mk.eta (p := x.val), ← singleton_prod_singleton, h1]
      exact (isOpen_singleton_succ γ).prod (ENat.isOpen_singleton h2)
    · intro y hy
      rw [mem_preimage, mem_singleton_iff] at hy
      rw [Subtype.ext hy]
      exact hx
  · obtain ⟨δ, hδα, hδ⟩ := exists_bound_of_mem_E hα (S := S ∩ Iio α)
      (hSc.mono inter_subset_left) (fun s hs ↦ hs.2)
    refine ⟨Ioo (↑δ : W) ↑(Order.succ α) ×ˢ univ, (isOpen_Ioo.prod isOpen_univ).mem_nhds ?_, ?_⟩
    · refine ⟨?_, mem_univ _⟩
      rw [h1, Ioo_succ_eq]
      exact ⟨WithTop.coe_lt_coe.mpr hδα, le_rfl⟩
    · rintro y ⟨hy, -⟩ hyC
      rw [Ioo_succ_eq] at hy
      obtain ⟨b, hb⟩ := fst_ne_top_of_lt (hy.2.trans_lt (WithTop.coe_lt_coe.mpr (Order.lt_succ α)))
      rw [hb] at hy
      have hbα : b ≤ α := WithTop.coe_le_coe.mp hy.2
      rcases hbα.lt_or_eq with hlt | rfl
      · have hbS : b ∈ S ∩ Iio α := ⟨⟨y, hyC, hb⟩, hlt⟩
        exact absurd (hδ b hbS) (not_lt.mpr (WithTop.coe_lt_coe.mp hy.1).le)
      · rcases y.property with ⟨γ', h1', -⟩ | ⟨α', -, h1', h2'⟩ | ⟨h1', -⟩
        · rw [hb, WithTop.coe_inj] at h1'
          have := succ_lt_of_mem_E hα (h1' ▸ Order.lt_succ γ')
          exact (h1' ▸ this).false
        · have hxy : y = x := Subtype.ext (Prod.ext (by rw [hb, h1]) (by rw [h2, h2']))
          exact hx (hxy ▸ hyC)
        · rw [hb] at h1'
          exact WithTop.coe_ne_top h1'
  · obtain ⟨δ, hδ⟩ := exists_gt_of_countable hSc
    refine ⟨Ioi (↑δ : W) ×ˢ {x.val.snd},
      (isOpen_Ioi.prod (ENat.isOpen_singleton h2)).mem_nhds ⟨?_, rfl⟩, ?_⟩
    · rw [h1]
      exact WithTop.coe_lt_top δ
    · rintro y ⟨hy1, hy2⟩ hyC
      by_cases hft : y.val.fst = ⊤
      · have hxy : y = x := Subtype.ext (Prod.ext (by rw [hft, h1]) hy2)
        exact hx (hxy ▸ hyC)
      · obtain ⟨b, hfy⟩ := WithTop.ne_top_iff_exists.mp hft
        have hbS : b ∈ S := ⟨y, hyC, hfy.symm⟩
        rw [← hfy, mem_Ioi, WithTop.coe_lt_coe] at hy1
        exact (hδ b hbS).asymm hy1

/-! ### The space is not `ω`-full -/

/-- The point `(ω₂, n)`. -/
def topPt (n : ℕ) : Space := ⟨(⊤, (n : ℕ∞)), Or.inr (Or.inr ⟨rfl, ENat.natCast_ne_top n⟩)⟩

/-- The isolated point `(γ + 1, n)`. -/
def succPt (γ : Omega2) (n : ℕ) : Space :=
  ⟨(↑(Order.succ γ), (n : ℕ∞)), Or.inl ⟨γ, rfl, ENat.natCast_ne_top n⟩⟩

/-- The point `(α, ω)`, for `α` of cofinality `ω₁`. -/
def limPt (α : Omega2) (hα : α ∈ E) : Space := ⟨(↑α, ⊤), Or.inr (Or.inl ⟨α, hα, rfl, rfl⟩)⟩

/-- A neighbourhood of `(ω₂, n)` contains a tail of the row `n`. -/
theorem tail_of_mem_nhds_topPt {n : ℕ} {U : Set Space} (hU : U ∈ 𝓝 (topPt n)) :
    ∃ γ : Omega2, ∀ β, γ ≤ β → succPt β n ∈ U := by
  rw [mem_nhds_subtype] at hU
  obtain ⟨u, hu, hsub⟩ := hU
  change u ∈ 𝓝 ((⊤ : W), (n : ℕ∞)) at hu
  rw [nhds_prod_eq] at hu
  obtain ⟨s, hs, t, ht, hst⟩ := mem_prod_iff.mp hu
  obtain ⟨l, hl, hls⟩ := exists_Ioc_subset_of_mem_nhds hs
    ⟨↑(Classical.arbitrary Omega2), WithTop.coe_lt_top _⟩
  obtain ⟨γ, rfl⟩ := WithTop.ne_top_iff_exists.mp hl.ne
  refine ⟨γ, fun β hβ ↦ hsub (hst ⟨hls ⟨?_, le_top⟩, mem_of_mem_nhds ht⟩)⟩
  exact WithTop.coe_lt_coe.mpr (hβ.trans_lt (Order.lt_succ β))

/-- A neighbourhood of `(α, ω)` contains the isolated points `(β + 1, k)` for `β` in a left
neighbourhood of `α` and all large `k`. -/
theorem corner_of_mem_nhds_limPt {α : Omega2} (hα : α ∈ E) {U : Set Space}
    (hU : U ∈ 𝓝 (limPt α hα)) :
    ∃ δ < α, ∃ m : ℕ, ∀ β, δ ≤ β → Order.succ β ≤ α → ∀ k : ℕ, m < k → succPt β k ∈ U := by
  rw [mem_nhds_subtype] at hU
  obtain ⟨u, hu, hsub⟩ := hU
  change u ∈ 𝓝 ((α : W), (⊤ : ℕ∞)) at hu
  rw [nhds_prod_eq] at hu
  obtain ⟨s, hs, t, ht, hst⟩ := mem_prod_iff.mp hu
  obtain ⟨γ₀, hγ₀⟩ := exists_lt_of_mem_E hα
  obtain ⟨l, hl, hls⟩ := exists_Ioc_subset_of_mem_nhds hs ⟨↑γ₀, WithTop.coe_lt_coe.mpr hγ₀⟩
  obtain ⟨δ, rfl⟩ := WithTop.ne_top_iff_exists.mp (hl.trans (WithTop.coe_lt_top α)).ne
  obtain ⟨l', hl', hlt⟩ := exists_Ioc_subset_of_mem_nhds ht ⟨0, ENat.natCast_lt_top 0⟩
  obtain ⟨m, rfl⟩ := ENat.ne_top_iff_exists.mp hl'.ne
  refine ⟨δ, WithTop.coe_lt_coe.mp hl, m, fun β hβ hβα k hk ↦
    hsub (hst ⟨hls ⟨?_, ?_⟩, hlt ⟨?_, le_top⟩⟩)⟩
  · exact WithTop.coe_lt_coe.mpr (hβ.trans_lt (Order.lt_succ β))
  · exact WithTop.coe_le_coe.mpr hβα
  · change (m : ℕ∞) < k
    exact_mod_cast hk

/-- The function equal to `0` on even rows and to `1` on odd rows. -/
def parity (x : Space) : Icc (0 : ℝ) 1 :=
  if Even x.val.snd.toNat then ⟨0, left_mem_Icc.mpr zero_le_one⟩
  else ⟨1, right_mem_Icc.mpr zero_le_one⟩

/-- The function `parity` on the countable set of points `(ω₂, n)` has no continuous extension
to the space. -/
theorem not_omegaFull : ¬ OmegaFull Space := by
  intro h
  obtain ⟨f, hf⟩ := h (range topPt) (countable_range _) parity
  let g : Space → ℝ := fun x ↦ (f.val x : ℝ)
  have hgc : Continuous g := continuous_subtypeVal.comp f.property
  have near : ∀ x : Space, {y | |g y - g x| < 1 / 5} ∈ 𝓝 x := fun x ↦
    hgc.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num))
  have hrow : ∀ n : ℕ, ∃ γ : Omega2, ∀ β, γ ≤ β → |g (succPt β n) - g (topPt n)| < 1 / 5 :=
    fun n ↦ tail_of_mem_nhds_topPt (near (topPt n))
  choose γ hγ using hrow
  obtain ⟨b, hb⟩ := exists_gt_of_countable (countable_range γ)
  obtain ⟨α, hα, hbα⟩ := exists_mem_E_gt b
  obtain ⟨δ, hδα, m, hm⟩ := corner_of_mem_nhds_limPt hα (near (limPt α hα))
  have hβα : Order.succ (max b δ) ≤ α := (succ_lt_of_mem_E hα (max_lt hbα hδα)).le
  have hγβ : ∀ n, γ n ≤ max b δ := fun n ↦ (hb _ ⟨n, rfl⟩).le.trans (le_max_left _ _)
  have h0 := hγ (2 * m + 2) _ (hγβ _)
  have h1 := hγ (2 * m + 3) _ (hγβ _)
  have h2 : |g (succPt (max b δ) (2 * m + 2)) - g (limPt α hα)| < 1 / 5 :=
    hm _ (le_max_right _ _) hβα _ (by omega)
  have h3 : |g (succPt (max b δ) (2 * m + 3)) - g (limPt α hα)| < 1 / 5 :=
    hm _ (le_max_right _ _) hβα _ (by omega)
  have ev : Even (2 * m + 2) := ⟨m + 1, by ring⟩
  have od : ¬ Even (2 * m + 3) := Nat.not_even_iff_odd.mpr ⟨m + 1, by ring⟩
  have e0 : g (topPt (2 * m + 2)) = 0 := by
    change ((f.val (topPt _) : ℝ)) = 0
    rw [hf _ (mem_range_self _)]
    simp only [parity, topPt, ENat.toNat_natCast, ev, ↓reduceIte]
  have e1 : g (topPt (2 * m + 3)) = 1 := by
    change ((f.val (topPt _) : ℝ)) = 1
    rw [hf _ (mem_range_self _)]
    simp only [parity, topPt, ENat.toNat_natCast, od, ↓reduceIte]
  rw [e0] at h0
  rw [e1] at h1
  rw [abs_lt] at h0 h1 h2 h3
  linarith [h0.1, h0.2, h1.1, h1.2, h2.1, h2.2, h3.1, h3.2]

end TopologyByExample.CpIntervalPseudocompact.CountableClosed
