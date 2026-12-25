/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.KillingGroups
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.Topology.UniformSpace.Uniformizable

/-!
# Free topological linear spaces over the discrete reals are paracompact

Let `X` be a metrizable space, and let `L` be the free topological linear space on `X` over the
field of real numbers with the discrete topology. The points of `X` are a linear basis of `L`, so
the elements of `L` are words with letters over the points of `X`, and the criterion of
`KillingLetters.Letters.paracompactSpace` can be applied. The coefficients of a word are read off by
the linear functional `σ` that is `1` on `X`; it is continuous for the discrete topology of the real
numbers, so only finitely many sequences of coefficients matter near a given point.

This proves TBE-OP-3982, a question of Banakh, Choban, Guran and Protasov.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter MeasureTheory
open scoped NNReal ENNReal

namespace TopologyByExample.OpenProblems.Resolved.FreeLinearParacompact

open KillingLetters

section Linear

variable {X L : Type} [AddCommGroup L] [Module ℝ L] {i : X → L}

/-- The words with letters over `S`. -/
private def words (i : X → L) (S : Set X) : Submodule ℝ L := Submodule.span ℝ (i '' S)

private theorem i_mem {S : Set X} {x : X} (h : x ∈ S) : i x ∈ words i S :=
  Submodule.subset_span (mem_image_of_mem _ h)

private theorem words_mono {S S' : Set X} (h : S ⊆ S') : words i S ≤ words i S' :=
  Submodule.span_mono (image_mono h)

private theorem exists_words (hi : ⊤ ≤ Submodule.span ℝ (range i)) (g : L) :
    ∃ S : Finset X, g ∈ words i S := by
  classical
  induction hi (Submodule.mem_top (x := g)) using Submodule.span_induction with
  | mem g hg =>
    obtain ⟨x, rfl⟩ := hg
    exact ⟨{x}, i_mem (by simp)⟩
  | zero => exact ⟨∅, zero_mem _⟩
  | add g h _ _ hg hh =>
    obtain ⟨S, hS⟩ := hg
    obtain ⟨S', hS'⟩ := hh
    exact ⟨S ∪ S', add_mem (words_mono (by simp) hS) (words_mono (by simp) hS')⟩
  | smul a g _ hg =>
    obtain ⟨S, hS⟩ := hg
    exact ⟨S, Submodule.smul_mem _ a hS⟩

omit [Module ℝ L] in
private theorem isTopologicalAddGroup {τ : TopologicalSpace L}
    (h : @IsTopologicalGroup (Multiplicative L) τ _) : @IsTopologicalAddGroup L τ _ :=
  { continuous_add := h.continuous_mul
    continuous_neg := h.continuous_inv }

private theorem continuous_smul_of_nhds {τ : TopologicalSpace L} (h : @IsTopologicalAddGroup L τ _)
    (a : ℝ) (h0 : ∀ U ∈ @nhds L τ 0, ∃ W ∈ @nhds L τ 0, ∀ w ∈ W, a • w ∈ U) :
    @Continuous L L τ τ fun v ↦ a • v := by
  refine continuous_of_continuousAt_zero (DistribSMul.toAddMonoidHom L a) fun U hU ↦ ?_
  rw [map_zero] at hU
  obtain ⟨W, hW, h⟩ := h0 U hU
  exact mem_map.2 (mem_of_superset hW h)

variable {r : Set X → L →ₗ[ℝ] L} (hr : ∀ B x, (x ∈ B → r B (i x) = i x) ∧ (x ∉ B → r B (i x) = 0))

/-- The refined topology is not finer than the topology of the free space. -/
private def Fine (i : X → L) (_ : Set X → L →ₗ[ℝ] L) [TopologicalSpace X] [t : TopologicalSpace L] :
    Prop :=
  ∀ τ : TopologicalSpace L, @IsTopologicalAddGroup L τ _ → τ ≤ t →
    (∀ a : ℝ, @Continuous L L τ τ fun v ↦ a • v) → @Continuous X L _ τ i → t ≤ τ

variable [MetricSpace X] [tL : TopologicalSpace L] [IsTopologicalAddGroup L]

include hr in
/-- The free space is a space of words. -/
private theorem exists_letters (hi : ⊤ ≤ Submodule.span ℝ (range i)) (hic : Continuous i)
    (hs : ∀ a : ℝ, Continuous fun v : L ↦ a • v) (hf : Fine i r) :
    ∃ 𝓛 : Letters X L, (∀ B, 𝓛.r B = r B) ∧ ∀ S g, 𝓛.Supp S g ↔ g ∈ words i S := by
  let R (B : Set X) : Multiplicative L →* Multiplicative L :=
    AddMonoidHom.toMultiplicative (r B).toAddMonoidHom
  have h1 {S : Finset X} {g : L} {B B' : Set X} (hg : g ∈ words i S)
      (h : ∀ m ∈ S, m ∈ B ↔ m ∈ B') : r B g = r B' g := by
    refine LinearMap.eqOn_span (f := r B) (g := r B') ?_ hg
    rintro _ ⟨x, hx, rfl⟩
    by_cases hB : x ∈ B
    · rw [(hr _ x).1 hB, (hr _ x).1 ((h _ hx).1 hB)]
    · rw [(hr _ x).2 hB, (hr _ x).2 fun hB' ↦ hB ((h _ hx).2 hB')]
  have h2 {S S' : Finset X} {g : L} {B : Set X} (hg : g ∈ words i S)
      (h : ∀ m ∈ S, m ∈ B → m ∈ S') : r B g ∈ words i S' := by
    have h1 : words i S ≤ (words i S').comap (r B) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨x, hx, rfl⟩
      rw [SetLike.mem_coe, Submodule.mem_comap]
      by_cases hB : x ∈ B
      · rw [(hr _ x).1 hB]
        exact i_mem (h _ hx hB)
      · rw [(hr _ x).2 hB]
        exact zero_mem _
    exact h1 hg
  have h3 {S : Finset X} {g : L} {B : Set X} (hg : g ∈ words i S) (h : ∀ m ∈ S, m ∈ B) :
      r B g = g := by
    refine LinearMap.eqOn_span (f := r B) (g := LinearMap.id) ?_ hg
    rintro _ ⟨x, hx, rfl⟩
    exact (hr _ x).1 (h _ hx)
  let 𝓛 : Letters X (Multiplicative L) :=
    lettersOfMostly R (fun S g ↦ g.toAdd ∈ words i S) (fun g ↦ exists_words hi g.toAdd)
      h1 h2 h3 fun hY c V hV ε hε ↦ by
        have k0 : Continuous fun x ↦ Multiplicative.ofAdd (i x) := continuous_ofAdd.comp hic
        obtain ⟨τ, k1, k2, k3, k4⟩ := exists_topology hY c
        have k5 := continuous_letters (X := X) (f := id) (r := R) (i := fun x ↦
          Multiplicative.ofAdd (i x))
          (tG := instTopologicalSpaceMultiplicative) k0 continuous_id hr k1 k4
        have k6 : tL ≤ (τ : TopologicalSpace L) := by
          have k7 := isTopologicalAddGroup k1
          refine hf τ k7 k2 (fun a ↦ continuous_smul_of_nhds k7 a fun U hU ↦ ?_) k5
          obtain ⟨V', hV', ε', hε', hU'⟩ := k4 U hU
          have k8 : {v : L | a • v ∈ V'} ∈ @nhds L tL 0 :=
            (hs a).continuousAt.preimage_mem_nhds (by rw [smul_zero]; exact hV')
          refine ⟨mostly (G := Multiplicative L) R c {v : L | a • v ∈ V'} ε' ∩ {v : L | a • v ∈ V'},
            @inter_mem _ (@nhds L τ 0) _ _ (k3 _ k8 ε' hε') ((le_iff_nhds _ _).1 k2 1 k8),
              fun w hw ↦ hU' ⟨hw.2, fun l hl ↦ ?_⟩⟩
          refine lt_of_le_of_lt (measure_mono ?_) (hw.1 l hl)
          exact fun t ht ↦ ⟨ht.1, fun h' ↦ ht.2 (by
            have h9 : a • r {m | t < l m} w ∈ V' := h'
            rwa [← map_smul] at h9)⟩
        exact (le_iff_nhds _ _).1 k6 0 (k3 V hV ε hε)
  exact ⟨⟨fun B ↦ r B, fun S g ↦ g ∈ words i S, exists_words hi, h1, h2, h3, 𝓛.close⟩,
    fun _ ↦ rfl, fun _ _ ↦ Iff.rfl⟩

end Linear

/-! ### Coefficients -/

section Coefficients

variable {X L : Type} [PseudoMetricSpace X] [TopologicalSpace L] (𝓛 : Letters X L) {σ : L → ℝ}
  (hσ : ∀ s, IsClopen (σ ⁻¹' {s}))

/-- The part of the time at which the functional `σ` has the value `s`. -/
private noncomputable def share (σ : L → ℝ) (l : X → ℝ) (s : ℝ) (g : L) : ℝ :=
  𝓛.mean ((σ ⁻¹' {s}).indicator fun _ ↦ 1) l g

omit [TopologicalSpace L] in
private theorem indicator_mem (σ : L → ℝ) (s : ℝ) (g : L) :
    0 ≤ (σ ⁻¹' {s}).indicator (fun _ ↦ (1 : ℝ)) g ∧
      (σ ⁻¹' {s}).indicator (fun _ ↦ (1 : ℝ)) g ≤ 1 :=
  ⟨indicator_nonneg (fun _ _ ↦ zero_le_one) _, indicator_le_self' (fun _ _ ↦ zero_le_one) _⟩

include hσ in
private theorem continuous_share {c : ℝ≥0} {l : X → ℝ} (hl : LipschitzWith c l) (s : ℝ) :
    Continuous (share 𝓛 σ l s) :=
  𝓛.continuous_mean (continuous_const.indicator fun a ha ↦ by simp [(hσ s).frontier_eq] at ha)
    (indicator_mem σ s) hl

include hσ in
/-- Near `g` only finitely many values have a large share. -/
private theorem exists_nhds_share {c : ℝ≥0} {l : X → ℝ} (hl : LipschitzWith c l) (g : L) :
    ∃ N ∈ 𝓝 g, {s | ∃ y ∈ N, 2 / 3 < share 𝓛 σ l s y}.Finite := by
  classical
  obtain ⟨N, hN, h⟩ := 𝓛.close c g (fun z ↦ σ ⁻¹' {σ z}) (fun z ↦ (hσ _).isOpen.mem_nhds rfl)
    (ENNReal.ofReal (1 / 3)) (by simp)
  obtain ⟨S, hS⟩ := 𝓛.exists_supp g
  refine ⟨N, hN, ((S.powerset.finite_toSet).image fun S' : Finset X ↦ σ (𝓛.r ↑S' g)).subset ?_⟩
  rintro s ⟨y, hy, hs⟩
  by_contra hc
  have h1 (t : ℝ) : σ (𝓛.r {m | t < l m} g) ≠ s := fun h ↦ by
    refine hc ⟨S.filter fun m ↦ t < l m,
      Finset.mem_coe.2 (Finset.mem_powerset.2 (Finset.filter_subset _ _)), ?_⟩
    rw [← h]
    exact congrArg σ (𝓛.r_congr hS fun m hm ↦ by simp [hm])
  let A : Set ℝ := {t | 𝓛.r {m | t < l m} y ∈ σ ⁻¹' {s}}
  have hA : MeasurableSet A := 𝓛.measurableSet_r l y _
  have h2 : share 𝓛 σ l s y = volume.real (Ioo 0 1 ∩ A) := by
    have h3 (t : ℝ) : (σ ⁻¹' {s}).indicator (fun _ ↦ (1 : ℝ)) (𝓛.r {m | t < l m} y) =
        A.indicator (fun _ ↦ (1 : ℝ)) t := rfl
    simp only [share, Letters.mean, h3]
    rw [setIntegral_indicator hA, setIntegral_const, smul_eq_mul, mul_one]
  have h4 : volume (Ioo 0 1 ∩ A) < ENNReal.ofReal (1 / 3) := by
    refine lt_of_le_of_lt (measure_mono ?_) (h y hy l hl)
    exact fun t ht ↦ ⟨ht.1, fun h' ↦ h1 t ((mem_singleton_iff.1 h').symm.trans ht.2)⟩
  have h5 : volume.real (Ioo 0 1 ∩ A) < 1 / 3 := by
    rw [Measure.real, ← ENNReal.toReal_ofReal (show (0 : ℝ) ≤ 1 / 3 by norm_num)]
    exact (ENNReal.toReal_lt_toReal (ne_top_of_lt h4) ENNReal.ofReal_ne_top).2 h4
  linarith

private theorem share_eq_one {l : X → ℝ} {g g' : L} {s : ℝ}
    (h : ∀ t ∈ Ioo (0 : ℝ) 1, 𝓛.r {m | t < l m} g = g') (hg : σ g' = s) :
    share 𝓛 σ l s g = 1 := by
  rw [share, 𝓛.mean_eq h]
  exact indicator_of_mem (mem_preimage.2 hg) _

end Coefficients

/-! ### The gadgets -/

section Gadget

variable {X L : Type} [MetricSpace X] [AddCommGroup L] [Module ℝ L] [TopologicalSpace L]
  [IsTopologicalAddGroup L] {i : X → L} {r : Set X → L →ₗ[ℝ] L}

private theorem gadget (hr : ∀ B x, (x ∈ B → r B (i x) = i x) ∧ (x ∉ B → r B (i x) = 0))
    (hic : Continuous i) (hs : ∀ a : ℝ, Continuous fun v : L ↦ a • v)
    (𝓛 : Letters X L) (h𝓛 : ∀ B, 𝓛.r B = r B) (hS : ∀ S g, 𝓛.Supp S g ↔ g ∈ words i S)
    {σ : L →ₗ[ℝ] ℝ} (hσi : ∀ x, σ (i x) = 1) (hσ : ∀ s, IsClopen (σ ⁻¹' {s}))
    {b : ℕ × X → X → ℝ} (hb : ∀ P, LipschitzWith 1 (b P)) (hb0 : ∀ P m, 0 ≤ b P m)
    {𝒰 : Set (Set L)} (hU : ∀ U ∈ 𝒰, IsOpen U) (hcov : ⋃₀ 𝒰 = univ) : 𝓛.Gadget b 𝒰 := by
  classical
  let := IsTopologicalAddGroup.rightUniformSpace L
  have h1 (z : L) : ∃ h : L → ℝ, Continuous h ∧ (∀ g, 0 ≤ h g) ∧
      0 < h z ∧ ∃ U ∈ 𝒰, ∀ g, 0 < h g → g ∈ U := by
    obtain ⟨U, hU𝒰, hzU⟩ := mem_sUnion.1 (hcov ▸ mem_univ z : z ∈ ⋃₀ 𝒰)
    obtain ⟨h, hh, hz, hU'⟩ := CompletelyRegularSpace.completely_regular z Uᶜ
      (hU U hU𝒰).isClosed_compl (fun h ↦ h hzU)
    refine ⟨fun g ↦ 1 - h g, continuous_const.sub (continuous_subtypeVal.comp hh),
      fun g ↦ sub_nonneg.2 (h g).property.2, by simp [hz], U, hU𝒰, fun g hg ↦ ?_⟩
    by_contra hgU
    have := hU' hgU
    simp [this] at hg
  choose h hh hh0 hhz hhU using h1
  -- one function for all words with the coefficients `ρ` over the members of `𝒮`
  let near (𝒮 : Finset (ℕ × X)) (ρ : 𝒮 → ℝ) (z : L) : Prop :=
    ∀ y : 𝒮 → X, (∀ P, 0 < b P.val (y P)) → 0 < h z (∑ P, ρ P • i (y P))
  have h2 (𝒮 : Finset (ℕ × X)) (ρ : 𝒮 → ℝ) : ∃ z, (∃ z, near 𝒮 ρ z) → near 𝒮 ρ z := by
    by_cases hz : ∃ z, near 𝒮 ρ z
    · exact ⟨hz.choose, fun _ ↦ hz.choose_spec⟩
    · exact ⟨0, fun h ↦ absurd h hz⟩
  choose z hz using h2
  have hlip (c : ℕ) (P : ℕ × X) : LipschitzWith (c * 1) fun m ↦ (c : ℝ) * b P m :=
    LipschitzWith.of_dist_le_mul fun x y ↦ by
      have := (hb P).dist_le_mul x y
      rw [Real.dist_eq, ← mul_sub, abs_mul, Nat.abs_cast, ← Real.dist_eq]
      push_cast at this ⊢
      nlinarith [Nat.cast_nonneg (α := ℝ) c]
  let q (c : ℕ) (P : ℕ × X) (s : ℝ) (g : L) : ℝ :=
    max 0 (share 𝓛 σ (fun m ↦ (c : ℝ) * b P m) s g - 2 / 3)
  have hq0 (c P s g) : 0 ≤ q c P s g := le_max_left _ _
  refine ⟨fun 𝒮 ↦ 𝒮 → ℝ, fun _ c 𝒮 ρ g ↦ (∏ P, q c P.val (ρ P) g) * h (z 𝒮 ρ) g,
    fun _ c 𝒮 ρ ↦ ⟨?_, fun g ↦ ?_, ?_⟩, fun _ c 𝒮 g ↦ ?_, fun S g hg ↦ ⟨0, ?_⟩⟩
  · refine (continuous_finsetProd _ fun P _ ↦ ?_).mul (hh _)
    exact continuous_const.max ((continuous_share 𝓛 hσ (hlip c P) _).sub continuous_const)
  · exact mul_nonneg (Finset.prod_nonneg fun P _ ↦ hq0 _ _ _ _) (hh0 _ _)
  · obtain ⟨U, hU, h3⟩ := hhU (z 𝒮 ρ)
    exact ⟨U, hU, fun g hg ↦ h3 g ((hh0 _ g).lt_of_ne' (right_ne_zero_of_mul hg.ne'))⟩
  · choose N hN hNf using fun P : 𝒮 ↦ exists_nhds_share 𝓛 hσ (hlip c P) g
    refine ⟨⋂ P, N P, iInter_mem.2 hN, (Set.Finite.pi' hNf).subset ?_⟩
    rintro ρ ⟨y, hy, hyN⟩ P
    refine ⟨y, mem_iInter.1 hyN P, ?_⟩
    by_contra! h4
    refine left_ne_zero_of_mul hy (Finset.prod_eq_zero (Finset.mem_univ P) ?_)
    exact max_eq_left (by linarith)
  · obtain ⟨e, he⟩ := Submodule.mem_span_image_finset_iff_exists_fun' ℝ |>.1 ((hS S g).1 hg)
    have h3 : {y : X → X | 0 < h g (∑ m ∈ S, e m • i (y m))} ∈ 𝓝 (id : X → X) := by
      have : Continuous fun y : X → X ↦ h g (∑ m ∈ S, e m • i (y m)) :=
        (hh g).comp (continuous_finsetSum _ fun m _ ↦
          (hs _).comp (hic.comp (continuous_apply m)))
      refine (isOpen_lt continuous_const this).mem_nhds ?_
      simpa [he] using hhz g
    rw [nhds_pi, Filter.mem_pi] at h3
    obtain ⟨I, -, V, hV, hVh⟩ := h3
    refine ⟨V, hV, fun c 𝒮 p hp hp' hc hinj ↦ ?_⟩
    have hbp {m} (hm : m ∈ S) : 0 < b (p m) m :=
      pos_of_mul_pos_right (one_pos.trans_le (hc m hm).1) (Nat.cast_nonneg c)
    obtain ⟨y, hy'⟩ : ∃ y : ℕ × X → X, ∀ P ∈ 𝒮, y P ∈ S ∧ p (y P) = P := by
      refine ⟨fun P ↦ if hP : ∃ m ∈ S, p m = P then hP.choose else P.2, fun P hP ↦ ?_⟩
      dsimp only
      rw [dite_eq_left (hp' P hP)]
      exact (hp' P hP).choose_spec
    have hy P hP := (hy' P hP).1
    have hyp P hP := (hy' P hP).2
    have hyp' {m} (hm : m ∈ S) : y (p m) = m := by
      refine hinj _ (hy _ (hp m hm)) m hm ?_
      rw [hyp _ (hp m hm)]
      exact hbp hm
    -- the sum over `𝒮` is a sum over `S`
    have hsum (F : ℕ × X → L) : ∑ P : 𝒮, F P.val = ∑ m ∈ S, F (p m) := by
      rw [Finset.sum_coe_sort 𝒮 F]
      exact Finset.sum_nbij' y p hy hp (fun P hP ↦ hyp P hP) (fun m hm ↦ hyp' hm)
        fun P hP ↦ by rw [hyp P hP]
    refine ⟨fun P ↦ e (y P.val), mul_pos (Finset.prod_pos fun P _ ↦ ?_) ?_⟩
    · obtain ⟨P, hP⟩ := P
      have hyS := hy P hP
      have h5 : share 𝓛 σ (fun m ↦ (c : ℝ) * b P m) (e (y P)) g = 1 := by
        refine share_eq_one 𝓛 (g' := e (y P) • i (y P)) (fun t ht ↦ ?_) (by simp [hσi])
        rw [h𝓛, ← he, map_sum, Finset.sum_eq_single_of_mem _ hyS]
        · rw [map_smul, (hr _ _).1]
          have := (hc _ hyS).1
          rw [hyp P hP] at this
          exact ht.2.trans_le this
        · intro m hm hne
          rw [map_smul, (hr _ _).2, smul_zero]
          have h6 : b P m = 0 := by
            by_contra h6
            refine hne (hinj _ hyS m hm ?_).symm
            rw [hyp P hP]
            exact (hb0 _ _).lt_of_ne' h6
          simp [h6, ht.1.le]
      simp only [q, h5]
      norm_num
    · have h7 : near 𝒮 (fun P ↦ e (y P.val)) g := fun x hx ↦ by
        let x' (P : ℕ × X) : X := if hP : P ∈ 𝒮 then x ⟨P, hP⟩ else y P
        have hx' (P : 𝒮) : x P = x' P.val := by simp [x']
        have h8 : ∑ P : 𝒮, e (y P.val) • i (x P) = ∑ m ∈ S, e m • i (if m ∈ S then x' (p m)
          else m) := by
          simp only [hx']
          rw [hsum fun P ↦ e (y P) • i (x' P)]
          exact Finset.sum_congr rfl fun m hm ↦ by rw [hyp' hm, ite_eq_left hm]
        rw [h8]
        refine hVh (a := fun m ↦ if m ∈ S then x' (p m) else m) fun m _ ↦ ?_
        dsimp only
        split_ifs with hm
        · refine (hc m hm).2 _ ?_
          have := hx ⟨p m, hp m hm⟩
          rwa [hx'] at this
        · exact mem_of_mem_nhds (hV m)
      have h9 := hz 𝒮 (fun P ↦ e (y P.val)) ⟨g, h7⟩ (fun P ↦ y P.val) fun P ↦ by
        have := hbp (hy P.val P.property)
        rwa [hyp P.val P.property] at this
      rw [hsum fun P ↦ e (y P) • i (y P)] at h9
      rwa [Finset.sum_congr rfl fun m hm ↦ by rw [hyp' hm], he] at h9

end Gadget

private theorem t2Space_bot (Y : Type) : @T2Space Y ⊥ := by
  let : TopologicalSpace Y := ⊥
  have : DiscreteTopology Y := ⟨rfl⟩
  infer_instance

private theorem isClopen_preimage_bot {Y Z : Type} [TopologicalSpace Y] {f : Y → Z}
    (hf : @Continuous Y Z _ ⊥ f) (s : Z) : IsClopen (f ⁻¹' {s}) := by
  let : TopologicalSpace Z := ⊥
  have : DiscreteTopology Z := ⟨rfl⟩
  exact (isClopen_discrete {s}).preimage hf

/-- TBE-OP-3982: the free topological linear space on a metrizable space over the discrete field
of real numbers is paracompact. -/
public theorem op3982 :
    SpmAndArxivSurveys.BanakhChobanFreeTopologicalLinearSpaceDiscreteRealParacompact := by
  classical
  intro X _ L _ _ tL _ i hadd hs hi hU
  have : IsTopologicalAddGroup L :=
    { continuous_add := hadd
      continuous_neg := by simpa using hs (-1) }
  have hadds (S : Submodule ℝ L) : Continuous fun p : S × S ↦ p.1 + p.2 := continuous_add
  -- the points of `X` are a basis
  have hspan : ⊤ ≤ Submodule.span ℝ (range i) := by
    let S := Submodule.span ℝ (range i)
    obtain ⟨φ, ⟨h1, h2, h3, h4⟩, -⟩ := hU S (hadds S)
      (fun a ↦ ((hs a).comp continuous_subtypeVal).subtype_mk _)
      (fun x ↦ ⟨i x, Submodule.subset_span (mem_range_self x)⟩) (hi.continuous.subtype_mk _)
    have h5 : (fun v ↦ (φ v : L)) = id := (hU L hadd hs i hi.continuous).unique
      ⟨continuous_subtypeVal.comp h1, fun u v ↦ by rw [h2]; rfl, fun a u ↦ by rw [h3]; rfl,
        fun x ↦ by rw [h4]⟩
      ⟨continuous_id, fun _ _ ↦ rfl, fun _ _ ↦ rfl, fun _ ↦ rfl⟩
    exact fun v _ ↦ by
      have h6 : (φ v : L) = v := congrFun h5 v
      exact h6 ▸ (φ v).property
  have hli : LinearIndependent ℝ i := by
    refine linearIndependent_iff'.2 fun s g hg x hx ↦ ?_
    let f (y : X) : ℝ := ∏ z ∈ s.erase x, dist y z
    obtain ⟨φ, ⟨-, h2, h3, h4⟩, -⟩ := hU ℝ continuous_add (fun a ↦ continuous_const_smul a) f
      (continuous_finsetProd _ fun z _ ↦ continuous_id.dist continuous_const)
    let ψ : L →ₗ[ℝ] ℝ := { toFun := φ, map_add' := h2, map_smul' := h3 }
    have h5 : ψ (∑ y ∈ s, g y • i y) = g x * f x := by
      rw [map_sum, Finset.sum_eq_single_of_mem x hx]
      · rw [map_smul, smul_eq_mul]
        exact congrArg _ (h4 x)
      · intro y hy hyx
        have h6 : f y = 0 := Finset.prod_eq_zero (Finset.mem_erase.2 ⟨hyx, hy⟩) (dist_self y)
        rw [map_smul, smul_eq_mul, show ψ (i y) = f y from h4 y, h6, mul_zero]
    rw [hg, map_zero] at h5
    refine (mul_eq_zero.1 h5.symm).resolve_right (Finset.prod_ne_zero_iff.2 fun z hz ↦ ?_)
    exact dist_ne_zero.2 (Finset.ne_of_mem_erase hz).symm
  let B := Module.Basis.mk hli hspan
  let r (A : Set X) : L →ₗ[ℝ] L := B.constr ℝ fun x ↦ if x ∈ A then i x else 0
  have hr (A : Set X) (x : X) : (x ∈ A → r A (i x) = i x) ∧ (x ∉ A → r A (i x) = 0) := by
    have h1 : r A (i x) = if x ∈ A then i x else 0 := by
      have := B.constr_basis ℝ (fun x ↦ if x ∈ A then i x else 0) x
      rwa [Module.Basis.mk_apply] at this
    exact ⟨fun h ↦ by rw [h1, ite_eq_left h], fun h ↦ by rw [h1, ite_eq_right h]⟩
  have hT2 (τ : TopologicalSpace L) (h : τ ≤ tL) : @T2Space L τ := t2Space_antitone h ‹_›
  have huniq := hU L hadd hs i hi.continuous
  have hcid : Continuous (id : L → L) := continuous_id
  have hfine : Fine i r := fun τ k1 k2 k3 k4 ↦ by
    have hT := hT2 τ k2
    obtain ⟨φ, ⟨h1, h2, h3, h4⟩, -⟩ := @hU L _ _ τ hT k1.continuous_add k3 i k4
    have h5 : φ = id := huniq.unique
      ⟨continuous_le_rng k2 h1, h2, h3, h4⟩
      ⟨hcid, fun _ _ ↦ rfl, fun _ _ ↦ rfl, fun _ ↦ rfl⟩
    exact continuous_id_iff_le.1 (h5 ▸ h1)
  -- the sum of the coefficients
  obtain ⟨σ, ⟨h1, h2, h3, h4⟩, -⟩ := @hU ℝ _ _ ⊥ (t2Space_bot ℝ)
    (by let : TopologicalSpace ℝ := ⊥; have : DiscreteTopology ℝ := ⟨rfl⟩
        exact continuous_of_discreteTopology)
    (fun a ↦ continuous_bot) (fun _ ↦ 1) (@continuous_const X ℝ _ ⊥ 1)
  let σ' : L →ₗ[ℝ] ℝ := { toFun := σ, map_add' := h2, map_smul' := h3 }
  have hσ (s : ℝ) : IsClopen (σ' ⁻¹' {s}) :=
    isClopen_preimage_bot h1 s
  obtain ⟨𝓛, h𝓛, hS⟩ := exists_letters hr hspan hi.continuous hs hfine
  obtain ⟨b, hb, hb0, hbd, hbV⟩ := exists_base X
  exact 𝓛.paracompactSpace hb hb0 hbd hbV fun 𝒰 hO hcov ↦
    gadget hr hi.continuous hs 𝓛 h𝓛 hS (σ := σ') h4 hσ hb hb0 hO hcov

end TopologyByExample.OpenProblems.Resolved.FreeLinearParacompact
