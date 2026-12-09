/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.DualDiscrete
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.MetrizableDeterminedExtend
public import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The character group of a dense subgroup of a compact metrizable abelian group is discrete

Let `G` be a compact first-countable abelian group and `D` a dense subgroup. We construct a
compact subset `L` of `D` such that the trivial character is the only continuous character of
`D` mapping `L` into the open right half-plane `H`; by the criterion of `DualDiscrete`, the
character group of `D` is then discrete in the compact-open topology.

Construction. Take a neighbourhood sequence `U n` of `1` with `U 0 = G` that is eventually
inside every neighbourhood of `1`. Put `m n = 2 ^ (n + 2)` and let `W n` be the set of `x` with
`x ^ j ∈ U n` for `j ≤ m n`. Choose neighbourhoods `Y n` with `Y n / Y n ⊆ W (n + 1)` and put
`V n = ⋂_{k < n} (Y k ∩ U (k + 1))`, so that `V 0 = G`, `V n * V (n + 1)⁻¹ ⊆ W n` and `V n` is
eventually inside every neighbourhood of `1`. By compactness and density there are finite sets
`F n ⊆ D` containing `1` with `G = ⋃_{f ∈ F n} f V n`. The set `L` consists of `1` and the
powers `e ^ j`, `1 ≤ j ≤ m n`, of the elements `e = f⁻¹ f'` (`f ∈ F n`, `f' ∈ F (n + 1)`)
that lie in `W n`. The `n`-th level of `L` is finite and contained in `U n`, so `L` is compact.

If a continuous character `ψ` of `D` maps `L` into `H`, extend it to a continuous character
`χ` of `G`. Every `e` as above has `‖χ e - 1‖ ≤ π / 2 ^ (n + 3)`. Given `g ∈ G`, choose
`f n ∈ F n` with `g ∈ f n * V n`, starting from `f 0 = 1`; then `(f n)⁻¹ f (n + 1)` is such an
`e`, so `‖χ (f n) - 1‖ ≤ π / 4`, and choosing `n` with `‖χ - 1‖ < 1 - π / 4` on `V n` gives
`‖χ g - 1‖ < 1`, so `χ g ∈ H`. Thus `χ` maps `G` into `H` and is trivial, hence so is `ψ`.

This is a direct argument for the compact case written for this project; it is not taken from
the literature and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Filter Topology Real

/-- On the circle, `‖z w - 1‖ ≤ ‖z - 1‖ + ‖w - 1‖`. -/
theorem norm_mul_sub_one_le (z w : Circle) :
    ‖((z * w : Circle) : ℂ) - 1‖ ≤ ‖(z : ℂ) - 1‖ + ‖(w : ℂ) - 1‖ := by
  have : ((z * w : Circle) : ℂ) - 1 = (z : ℂ) * ((w : ℂ) - 1) + ((z : ℂ) - 1) := by
    push_cast; ring
  rw [this]
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul, Circle.norm_coe, one_mul, add_comm]

/-- A point of the circle at distance less than `1` from `1` lies in the open right
half-plane. -/
theorem mem_halfPlane_of_norm_sub_one_lt (z : Circle) (h : ‖(z : ℂ) - 1‖ < 1) :
    z ∈ halfPlane := by
  simp only [halfPlane, mem_ofPred_eq]
  by_contra hle
  push Not at hle
  have h1 : |((z : ℂ) - 1).re| ≤ ‖(z : ℂ) - 1‖ := Complex.abs_re_le_norm _
  rw [Complex.sub_re, Complex.one_re, abs_of_nonpos (by linarith)] at h1
  linarith

/-- If `u` is indexed by a sigma type with finite fibres and its `n`-th fibre is eventually
inside every neighbourhood of `x`, then `insert x (range u)` is compact. -/
theorem isCompact_insert_range_sigma {X : Type*} [TopologicalSpace X] {κ : ℕ → Type*}
    [∀ n, Finite (κ n)] (x : X) (u : (Σ n, κ n) → X)
    (hu : ∀ N ∈ 𝓝 x, ∀ᶠ n in atTop, ∀ k, u ⟨n, k⟩ ∈ N) :
    IsCompact (insert x (range u)) := by
  apply Filter.Tendsto.isCompact_insert_range_of_cofinite
  intro N hN
  obtain ⟨n₀, hn₀⟩ := eventually_atTop.1 (hu N hN)
  rw [mem_map, mem_cofinite]
  refine ((finite_Iio n₀).sigma fun _ _ => toFinite (univ : Set (κ _))).subset ?_
  rintro ⟨n, k⟩ hnk
  simp only [mem_compl_iff, mem_preimage] at hnk
  simp only [mem_sigma_iff, mem_Iio, mem_univ, and_true]
  by_contra h
  push Not at h
  exact hnk (hn₀ n h k)

/-- In a first-countable space, a sequence of neighbourhoods of `x` starting with the whole
space and eventually inside every neighbourhood of `x`. -/
theorem exists_nhds_seq_univ {X : Type*} [TopologicalSpace X] [FirstCountableTopology X]
    (x : X) : ∃ U : ℕ → Set X, U 0 = univ ∧ (∀ n, U n ∈ 𝓝 x) ∧
      ∀ N ∈ 𝓝 x, ∀ᶠ n in atTop, U n ⊆ N := by
  obtain ⟨B, hB⟩ := (𝓝 x).exists_antitone_basis
  refine ⟨fun n => Nat.casesOn n univ B, rfl, ?_, ?_⟩
  · rintro (_ | n)
    · exact univ_mem
    · exact hB.mem n
  · intro N hN
    obtain ⟨i, -, hi⟩ := hB.toHasBasis.mem_iff.1 hN
    rw [eventually_atTop]
    refine ⟨i + 1, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    exact (hB.antitone (by omega : i ≤ k)).trans hi

/-- Telescoping estimate. Suppose every `g` lies in `f * V n` for some `f ∈ F n`, with
`V 0` everything and `1 ∈ F 0`, that `V n * (V (n + 1))⁻¹ ⊆ W n`, and that every quotient
`f⁻¹ f'` (`f ∈ F n`, `f' ∈ F (n + 1)`) lying in `W n` is moved by `χ` by at most
`π / 2 ^ (n + 3)`. Then every `g` lies in some `f * V n` with `‖χ f - 1‖ ≤ π/4 - π/2^(n+2)`. -/
theorem exists_mem_chain_bound {G FF : Type*} [Group G] [FunLike FF G Circle]
    [MonoidHomClass FF G Circle] (χ : FF) (V W F : ℕ → Set G) (hV0 : V 0 = univ)
    (hF0 : (1 : G) ∈ F 0) (hF : ∀ n g, ∃ f ∈ F n, f⁻¹ * g ∈ V n)
    (hVW : ∀ n a b, a ∈ V n → b ∈ V (n + 1) → a * b⁻¹ ∈ W n)
    (hE : ∀ n, ∀ f ∈ F n, ∀ f' ∈ F (n + 1), f⁻¹ * f' ∈ W n →
      ‖(χ (f⁻¹ * f') : ℂ) - 1‖ ≤ π / 2 ^ (n + 3))
    (g : G) (n : ℕ) :
    ∃ f ∈ F n, f⁻¹ * g ∈ V n ∧ ‖(χ f : ℂ) - 1‖ ≤ π / 4 - π / 2 ^ (n + 2) := by
  induction n with
  | zero => exact ⟨1, hF0, by simp [hV0], by norm_num⟩
  | succ n ih =>
    obtain ⟨f, hf, hfg, hfb⟩ := ih
    obtain ⟨f', hf', hf'g⟩ := hF (n + 1) g
    have hw : f⁻¹ * f' ∈ W n := by
      have := hVW n _ _ hfg hf'g
      simpa [mul_assoc] using this
    refine ⟨f', hf', hf'g, ?_⟩
    have h1 := hE n f hf f' hf' hw
    have hff : f' = f * (f⁻¹ * f') := by group
    have h2 : ‖(χ f' : ℂ) - 1‖ ≤ ‖(χ f : ℂ) - 1‖ + ‖(χ (f⁻¹ * f') : ℂ) - 1‖ := by
      conv_lhs => rw [hff, map_mul]
      exact norm_mul_sub_one_le _ _
    have h3 : π / 2 ^ (n + 2) = 2 * (π / 2 ^ (n + 3)) := by
      rw [pow_succ _ (n + 2)]; field_simp
    have h4 : π / 2 ^ (n + 1 + 2) = π / 2 ^ (n + 3) := by ring_nf
    rw [h4]
    linarith

variable {G : Type*} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a compact group, for a dense subgroup `D` and a neighbourhood `N` of `1`, finitely many
translates `f N` with `f ∈ D` (one of them `1 N`) cover the group. -/
theorem exists_finset_cover [CompactSpace G] {D : Subgroup G} (hD : Dense (D : Set G))
    {N : Set G} (hN : N ∈ 𝓝 (1 : G)) :
    ∃ F : Finset D, (1 : D) ∈ F ∧ ∀ g : G, ∃ f ∈ F, (f : G)⁻¹ * g ∈ N := by
  classical
  have hO : IsOpen (interior N) := isOpen_interior
  have h1O : (1 : G) ∈ interior N := mem_interior_iff_mem_nhds.2 hN
  have hopen : ∀ d : D, IsOpen {g : G | (d : G)⁻¹ * g ∈ interior N} :=
    fun d => hO.preimage (continuous_const.mul continuous_id)
  have hcover : (univ : Set G) ⊆ ⋃ d : D, {g : G | (d : G)⁻¹ * g ∈ interior N} := by
    intro g _
    have hW : IsOpen {x : G | x⁻¹ * g ∈ interior N} :=
      hO.preimage (continuous_id.inv.mul continuous_const)
    obtain ⟨x, hxD, hxW⟩ := hD.exists_mem_open hW ⟨g, by simpa using h1O⟩
    exact mem_iUnion.2 ⟨⟨x, hxD⟩, hxW⟩
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover _ hopen hcover
  refine ⟨insert 1 t, Finset.mem_insert_self _ _, fun g => ?_⟩
  obtain ⟨d, hd, hdg⟩ := mem_iUnion₂.1 (ht (mem_univ g))
  exact ⟨d, Finset.mem_insert_of_mem hd, interior_subset hdg⟩

/-- The continuous characters of a dense subgroup of a compact first-countable abelian group
form a discrete group in the compact-open topology. -/
theorem discreteTopology_continuousMonoidHom_of_dense [CompactSpace G]
    [FirstCountableTopology G] {D : Subgroup G} (hD : Dense (D : Set G)) :
    DiscreteTopology (ContinuousMonoidHom D Circle) := by
  classical
  obtain ⟨U, hU0, hUn, hUt⟩ := exists_nhds_seq_univ (1 : G)
  set m : ℕ → ℕ := fun n => 2 ^ (n + 2) with hm
  set W : ℕ → Set G := fun n => {x | ∀ j : ℕ, j ≤ m n → x ^ j ∈ U n} with hW
  have hWn : ∀ n, W n ∈ 𝓝 (1 : G) := by
    intro n
    have hj : ∀ j : ℕ, ∀ᶠ x in 𝓝 (1 : G), x ^ j ∈ U n := fun j =>
      ((continuous_pow j).tendsto' 1 1 (one_pow j)).eventually_mem (hUn n)
    have h' : ∀ᶠ x in 𝓝 (1 : G), ∀ j ∈ Finset.range (m n + 1), x ^ j ∈ U n :=
      (eventually_all_finset _).2 fun j _ => hj j
    filter_upwards [h'] with x hx j hjm
    exact hx j (Finset.mem_range.2 (Nat.lt_succ_of_le hjm))
  have hW0 : W 0 = univ := by
    ext x
    simp [hW, hU0]
  choose Y hYn hY using fun n => exists_nhds_split_inv (hWn (n + 1))
  set V : ℕ → Set G := fun n => ⋂ k ∈ Finset.range n, (Y k ∩ U (k + 1)) with hV
  have hV0 : V 0 = univ := by simp [hV]
  have hVn : ∀ n, V n ∈ 𝓝 (1 : G) := fun n =>
    (biInter_finset_mem (Finset.range n)).2 fun k _ => inter_mem (hYn k) (hUn (k + 1))
  have hVsub : ∀ n k, k < n → V n ⊆ Y k ∩ U (k + 1) := fun n k hk =>
    biInter_subset_of_mem (Finset.mem_coe.2 (Finset.mem_range.2 hk))
  have hVW : ∀ n a b, a ∈ V n → b ∈ V (n + 1) → a * b⁻¹ ∈ W n := by
    rintro (_ | n) a b ha hb
    · rw [hW0]
      exact mem_univ _
    · have := hY n a (hVsub _ n (by omega) ha).1 b (hVsub _ n (by omega) hb).1
      rwa [div_eq_mul_inv] at this
  have hVt : ∀ N ∈ 𝓝 (1 : G), ∀ᶠ n in atTop, V n ⊆ N := by
    intro N hN
    obtain ⟨n₀, hn₀⟩ := eventually_atTop.1 (hUt N hN)
    rw [eventually_atTop]
    exact ⟨n₀ + 1, fun n hn =>
      (hVsub n n₀ (by omega)).trans (inter_subset_right.trans (hn₀ _ (by omega)))⟩
  choose F hF1 hF using fun n => exists_finset_cover hD (hVn n)
  let κ : ℕ → Type _ := fun n => (F n) × (F (n + 1)) × Fin (m n)
  let e : (Σ n, κ n) → D := fun i => ((i.2.1 : D))⁻¹ * (i.2.2.1 : D)
  let u : (Σ n, κ n) → D := fun i =>
    if ((e i : D) : G) ∈ W i.1 then e i ^ ((i.2.2.2 : ℕ) + 1) else 1
  have hu : ∀ i, ((u i : D) : G) ∈ U i.1 := by
    intro i
    by_cases h : ((e i : D) : G) ∈ W i.1
    · simp only [u, h, ↓reduceIte, SubgroupClass.coe_pow]
      exact h _ i.2.2.2.isLt
    · simp only [u, h, ↓reduceIte, OneMemClass.coe_one]
      exact mem_of_mem_nhds (hUn _)
  have hK : IsCompact (insert (1 : D) (range u)) := by
    apply isCompact_insert_range_sigma
    intro N hN
    obtain ⟨N', hN', hN'N⟩ := (mem_nhds_subtype _ _ _).1 hN
    filter_upwards [hUt N' hN'] with n hn k
    exact hN'N (hn (hu ⟨n, k⟩))
  apply discreteTopology_continuousMonoidHom_of_isCompact hK
  intro φ hφ
  obtain ⟨χ, hχ⟩ := exists_extend_of_dense hD φ
  let Fs : ℕ → Set G := fun n => Subtype.val '' (F n : Set D)
  have hE : ∀ n, ∀ f ∈ Fs n, ∀ f' ∈ Fs (n + 1), f⁻¹ * f' ∈ W n →
      ‖(χ (f⁻¹ * f') : ℂ) - 1‖ ≤ π / 2 ^ (n + 3) := by
    rintro n _ ⟨d, hd, rfl⟩ _ ⟨d', hd', rfl⟩ hw
    have hpow : ∀ j : ℕ, 1 ≤ j → j ≤ m n → χ ((d : G)⁻¹ * d') ^ j ∈ halfPlane := by
      intro j hj1 hjm
      let i : Σ n, κ n := ⟨n, ⟨d, hd⟩, ⟨d', hd'⟩, ⟨j - 1, by omega⟩⟩
      have hui : u i = ((d : D)⁻¹ * d') ^ j := by
        have hj' : j - 1 + 1 = j := by omega
        have hw' : ((e i : D) : G) ∈ W n := by simpa [e, i] using hw
        simp only [u, hw', ↓reduceIte, e, i, hj']
      have := hφ (mem_insert_of_mem _ (mem_range_self i))
      rw [hui, ← hχ] at this
      simpa using this
    have := norm_sub_one_le_of_pow_mem_halfPlane _ (Nat.one_le_two_pow : 1 ≤ m n) hpow
    have hmn : ((m n : ℕ) : ℝ) = 2 ^ (n + 2) := by simp [hm]
    rw [hmn] at this
    calc _ ≤ π / (2 * 2 ^ (n + 2)) := this
      _ = π / 2 ^ (n + 3) := by ring_nf
  have hset : {x : G | ‖(χ x : ℂ) - 1‖ < 1 - π / 4} ∈ 𝓝 (1 : G) := by
    apply IsOpen.mem_nhds
    · exact isOpen_lt (continuous_norm.comp
        ((continuous_subtypeVal.comp χ.continuous).sub continuous_const)) continuous_const
    · simp only [mem_ofPred_eq, map_one, Circle.coe_one, sub_self, norm_zero]
      linarith [pi_lt_four]
  obtain ⟨n, hn⟩ := (hVt _ hset).exists
  have hall : ∀ g : G, χ g ∈ halfPlane := by
    intro g
    obtain ⟨f, _, hfg, hfb⟩ := exists_mem_chain_bound χ V W Fs hV0
      ⟨1, hF1 0, rfl⟩ (fun n g => by
        obtain ⟨f, hf, hfg⟩ := hF n g
        exact ⟨f, ⟨f, hf, rfl⟩, hfg⟩) hVW hE g n
    have hgf : g = f * (f⁻¹ * g) := by group
    have h1 := hn hfg
    simp only [mem_ofPred_eq] at h1
    have h2 : ‖(χ g : ℂ) - 1‖ ≤ ‖(χ f : ℂ) - 1‖ + ‖(χ (f⁻¹ * g) : ℂ) - 1‖ := by
      conv_lhs => rw [hgf, map_mul]
      exact norm_mul_sub_one_le _ _
    have h3 : 0 < π / 2 ^ (n + 2) := by positivity
    exact mem_halfPlane_of_norm_sub_one_lt _ (by linarith)
  ext d
  rw [← hχ d, eq_one_of_forall_mem_halfPlane χ hall]
  rfl

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
