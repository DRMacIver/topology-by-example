/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.Charts

/-!
# The unit interval times the countable CW-star

Let `S` be the countable CW-star, the wedge of countably many unit intervals at `0` with the weak
topology, and let `X = [0, 1] × S`. Since `[0, 1]` is a locally compact CW-complex, `X` is a
CW-complex by Whitehead's product theorem.

`X` is not Fréchet–Urysohn. Let `A` be the set of points `(1/(m+1), p_{m,n})`, where `p_{m,n}`
is the point at height `1/(n+1)` on the `m`-th spoke. Every product neighbourhood `[0, δ) × V`
of `(0, centre)` meets `A`: choose `m` with `1/(m+1) < δ`, then `n` so that `p_{m,n} ∈ V`. A
sequence in `A` converging to `(0, centre)` has first coordinates `1/(m_k+1) → 0`, so each spoke
index `m` occurs only finitely often among the `m_k`; choosing on spoke `m` a radius below the
finitely many heights used there gives a neighbourhood of the centre that contains no term of
the sequence.

`X` is a Baire space: every nonempty open set of `X` meets the image of
`[0, 1] × (0, 1)` under `(t, s) ↦ (t, point at height s on spoke i)` for some `i`, which is a
continuous open map from a locally compact Hausdorff space.

This settles `TBE-OP-10823` (a Baire CW-complex that is not Fréchet–Urysohn).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.IntervalTimesCountableStar

open CWStar

/-- The point `1 / (n + 1)` of the unit interval. -/
noncomputable def inv (n : ℕ) : I :=
  ⟨1 / ((n : ℝ) + 1), by positivity, by
    rw [div_le_one (by positivity)]; linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]⟩

theorem inv_pos (n : ℕ) : 0 < (inv n).val := by
  simp only [inv]; positivity

theorem tendsto_inv : Tendsto inv atTop (𝓝 0) := by
  refine tendsto_subtype_rng.mpr ?_
  change Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) atTop (𝓝 ((0 : I) : ℝ))
  rw [Set.Icc.coe_zero]
  exact tendsto_one_div_add_atTop_nhds_zero_nat

/-- The set `A` of points `(1/(m+1), p_{m,n})`. -/
noncomputable def A : Set (I × CountableStar) :=
  range fun p : ℕ × ℕ ↦ (inv p.1, spoke p.1 (inv p.2))

theorem mem_closure_A : ((0 : I), (center : CountableStar)) ∈ closure A := by
  rw [mem_closure_iff]
  intro U hU h0U
  obtain ⟨u, v, hu, hv, h0u, hcv, huv⟩ := isOpen_prod_iff.mp hU _ _ h0U
  obtain ⟨m, hm⟩ := (tendsto_inv.eventually (hu.mem_nhds h0u)).exists
  have hsv : IsOpen (spoke m ⁻¹' v) := (isOpen_iff v).mp hv m
  have h0 : (0 : I) ∈ spoke m ⁻¹' v := by simpa [spoke_zero] using hcv
  obtain ⟨n, hn⟩ := (tendsto_inv.eventually (hsv.mem_nhds h0)).exists
  exact ⟨_, huv ⟨hm, hn⟩, ⟨(m, n), rfl⟩⟩

/-- `[0, 1] × S` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace (I × CountableStar) := by
  intro hfu
  obtain ⟨u, huA, hu⟩ := hfu.closure_subset_seqClosure A mem_closure_A
  choose p hp using huA
  set m : ℕ → ℕ := fun k ↦ (p k).1
  set n : ℕ → ℕ := fun k ↦ (p k).2
  -- The spoke indices tend to infinity.
  have hfst : Tendsto (fun k ↦ (inv (m k)).val) atTop (𝓝 0) := by
    have h := ((continuous_subtypeVal.comp continuous_fst).tendsto _).comp hu
    refine h.congr fun k ↦ ?_
    simp only [Function.comp_apply, ← hp k, m]
  have hK : ∀ M : ℕ, ∃ K : ℕ, ∀ k, K ≤ k → M < m k := by
    intro M
    obtain ⟨K, hK⟩ := eventually_atTop.mp
      (hfst.eventually (gt_mem_nhds (inv_pos M)))
    refine ⟨K, fun k hk ↦ ?_⟩
    have h := hK k hk
    simp only [inv] at h
    by_contra hle
    have hle := not_lt.mp hle
    have : ((m k : ℝ) + 1) ≤ (M : ℝ) + 1 := by exact_mod_cast Nat.add_le_add_right hle 1
    exact absurd h (not_lt.mpr (one_div_le_one_div_of_le (by positivity) this))
  choose K hKspec using hK
  -- The radius on spoke `M` lies below every height used there.
  let N : ℕ → ℕ := fun M ↦ (Finset.range (K M)).sup n
  let δ : ℕ → ℝ := fun M ↦ 1 / ((N M : ℝ) + 2)
  have hδ : ∀ M, 0 < δ M := fun M ↦ by positivity
  have hnbhd : univ ×ˢ starNbhd δ ∈ 𝓝 ((0 : I), (center : CountableStar)) :=
    (isOpen_univ.prod (isOpen_starNbhd hδ)).mem_nhds ⟨trivial, trivial⟩
  obtain ⟨k, hk⟩ := (hu.eventually hnbhd).exists
  have hmem : spoke (m k) (inv (n k)) ∈ starNbhd δ := by
    have := hk.2
    simp only [← hp k] at this
    exact this
  rw [spoke_of_pos _ (inv_pos _)] at hmem
  change (inv (n k)).val < δ (m k) at hmem
  have hkK : k < K (m k) := by
    by_contra hle
    exact lt_irrefl _ (hKspec (m k) k (not_lt.mp hle))
  have hnN : n k ≤ N (m k) := Finset.le_sup (f := n) (Finset.mem_range.mpr hkK)
  simp only [inv, δ] at hmem
  have : ((n k : ℝ) + 1) ≤ (N (m k) : ℝ) + 2 := by
    have : (n k : ℝ) ≤ N (m k) := by exact_mod_cast hnN
    linarith
  exact absurd hmem (not_lt.mpr (one_div_le_one_div_of_le (by positivity) this))

/-- The open chart `[0, 1] × (0, 1) → [0, 1] × S` along spoke `i`. -/
noncomputable def chart (i : ℕ) (q : I × Ioo (0 : ℝ) 1) : I × CountableStar :=
  (q.1, pt i ⟨q.2.val, q.2.property.1, q.2.property.2.le⟩)

theorem pt_eq_spoke (i : ℕ) (s : Ioo (0 : ℝ) 1) :
    (pt i ⟨s.val, s.property.1, s.property.2.le⟩ : CountableStar) =
      spoke i ⟨s.val, s.property.1.le, s.property.2.le⟩ :=
  (spoke_of_pos i (t := ⟨s.val, s.property.1.le, s.property.2.le⟩) s.property.1).symm

theorem continuous_chart (i : ℕ) : Continuous (chart i) := by
  have : chart i = fun q ↦ (q.1, spoke i ⟨q.2.val, q.2.property.1.le, q.2.property.2.le⟩) := by
    funext q; simp only [chart, pt_eq_spoke]
  rw [this]
  exact continuous_fst.prodMk ((continuous_spoke i).comp
    ((continuous_subtypeVal.comp continuous_snd).subtype_mk _))

/-- The image of an open subset of `(0, 1)` on spoke `i` is open in `S`. -/
theorem isOpenMap_pt (i : ℕ) :
    IsOpenMap (fun s : Ioo (0 : ℝ) 1 ↦
      (pt i ⟨s.val, s.property.1, s.property.2.le⟩ : CountableStar)) := by
  classical
  intro U hU
  rw [isOpen_iff]
  intro j
  have hUo : IsOpen ((↑) '' U : Set ℝ) := isOpen_Ioo.isOpenMap_subtypeVal U hU
  by_cases hj : j = i
  · subst hj
    have heq : spoke j ⁻¹' ((fun s : Ioo (0 : ℝ) 1 ↦
        (pt j ⟨s.val, s.property.1, s.property.2.le⟩ : CountableStar)) '' U) =
          (↑) ⁻¹' ((↑) '' U : Set ℝ) := by
      ext t
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨s, hs, hst⟩
        refine ⟨s, hs, ?_⟩
        by_cases ht : t.val = 0
        · simp [spoke, ht] at hst
        · simp only [spoke, ht, ↓reduceDIte, pt.injEq, true_and] at hst
          exact congrArg Subtype.val hst
      · rintro ⟨s, hs, hst⟩
        refine ⟨s, hs, ?_⟩
        rw [spoke_of_pos j (hst ▸ s.property.1)]
        simp only [pt.injEq, true_and]
        exact Subtype.ext hst
    rw [heq]
    exact hUo.preimage continuous_subtypeVal
  · have heq : spoke j ⁻¹' ((fun s : Ioo (0 : ℝ) 1 ↦
        (pt i ⟨s.val, s.property.1, s.property.2.le⟩ : CountableStar)) '' U) = ∅ := by
      ext t
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro s _ hst
      by_cases ht : t.val = 0
      · simp [spoke, ht] at hst
      · simp [spoke, ht, Ne.symm hj] at hst
    rw [heq]
    exact isOpen_empty

theorem isOpenMap_chart (i : ℕ) : IsOpenMap (chart i) :=
  IsOpenMap.id.prodMap (isOpenMap_pt i)

theorem dense_Ioo : Dense {t : I | 0 < t.val ∧ t.val < 1} := by
  rw [dense_iff_inter_open]
  rintro O hO ⟨t, ht⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hO t ht
  set r : ℝ := min (ε / 2) (1 / 4)
  have hr : 0 < r := lt_min (by linarith) (by norm_num)
  have hr2 : r ≤ 1 / 4 := min_le_right _ _
  have hrε : r < ε := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have h0 := t.property.1
  have h1 := t.property.2
  by_cases hlt : t.val < 1 / 2
  · refine ⟨⟨t.val + r, by linarith, by linarith⟩, hball ?_, by
      constructor <;> dsimp only <;> linarith⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    simp only [add_sub_cancel_left]
    rw [abs_of_pos hr]; exact hrε
  · refine ⟨⟨t.val - r, by linarith, by linarith⟩, hball ?_, by
      constructor <;> dsimp only <;> linarith⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    simp only [sub_sub_cancel_left, abs_neg]
    rw [abs_of_pos hr]; exact hrε

/-- `[0, 1] × S` is a Baire space. -/
theorem baireSpace : BaireSpace (I × CountableStar) := by
  refine TbeOp2703.baireSpace_of_local fun V hV ⟨⟨a, x⟩, hax⟩ ↦ ?_
  obtain ⟨i, t, rfl⟩ : ∃ i t, spoke i t = x := by
    cases x with
    | center => exact ⟨0, 0, spoke_zero 0⟩
    | pt i r => exact ⟨i, ⟨r.val, r.property.1.le, r.property.2⟩, spoke_of_pos i r.property.1⟩
  have hO : IsOpen {s : I | (a, spoke i s) ∈ V} :=
    hV.preimage (continuous_const.prodMk (continuous_spoke i))
  obtain ⟨s, hsV, hs0, hs1⟩ := dense_Ioo.inter_open_nonempty _ hO ⟨t, hax⟩
  have : LocallyCompactSpace (Ioo (0 : ℝ) 1) := isOpen_Ioo.locallyCompactSpace
  refine ⟨I × Ioo (0 : ℝ) 1, inferInstance, inferInstance, chart i, continuous_chart i,
    isOpenMap_chart i, ⟨_, ⟨(a, ⟨s.val, hs0, hs1⟩), rfl⟩, ?_⟩⟩
  simp only [chart]
  rw [pt_eq_spoke i ⟨s.val, hs0, hs1⟩]
  exact hsV

/-- `[0, 1] × S` is a CW-complex. -/
theorem cwComplexSpace : CWComplexSpace (I × CountableStar) := by
  have : CWComplexSpace I := CWManifolds.unitInterval_cwComplexSpace
  have : CWComplexSpace CountableStar := CWStar.cwComplexSpace
  exact CWComplexes.prod_cwComplex_of_locallyCompact_left

/-- TBE-OP-10823: a Baire CW-complex that is not Fréchet–Urysohn. -/
theorem op10823 : Curated100Frontier10823 :=
  ⟨I × CountableStar, inferInstance, baireSpace, cwComplexSpace, not_frechetUrysohnSpace⟩

end TopologyByExample.OpenProblems.Solutions.IntervalTimesCountableStar
