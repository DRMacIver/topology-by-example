/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuVec
public import TopologyByExample.Spaces.TinyBundle004
public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.SuslinTreeCompletion
public import TopologyByExample.Theorems.CrookedPlaneRefinement
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin045
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TreeIncidenceRealisation
public import TopologyByExample.Theorems.LeafBundle032
public import TopologyByExample.Theorems.MillerPlaneContinuum
public import Mathlib.Topology.InductiveDimension.Functions

/-!
# Zero-dimensional meagre Peng–Wu group product

Every coordinate projection of the Peng–Wu group `PengWu.Space ⊆ ω₁ → ℝ` avoids `1` by
rational independence of the wave values `theta_fresh`. Any additive subgroup `H ≤ ℝ` with
`1 ∉ H` avoids `1 / (n + 1)` for all `n : ℕ`, giving a clopen basis of intervals
`(x - 1 / (n + 1), x + 1 / (n + 1)) ∩ H`. Hence `PengWu.Space` is zero-dimensional.

Multiplying `PengWu.Space` by the zero-dimensional meagre non-σ-compact Polish-like space
`ℕ → ℚ` yields `PengWuZeroDim.Space`: a hereditarily Lindelöf (hence perfectly normal,
Lindelöf, ccc), non-separable, Fréchet–Urysohn, non-first-countable, zero-dimensional,
meagre, non-σ-compact topological group of cardinality continuum (witnessing Row 6751).

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.OpenProblems.Solutions.MooreLSpace
open TopologyByExample.PengWu

namespace TopologyByExample.PengWuZeroDim

/-! ### Zero-dimensionality of `PengWu.Space` -/

/-- Any additive subgroup of `ℝ` omitting `1` is zero-dimensional. -/
private theorem zeroDimensional_of_one_notMem (H : AddSubgroup ℝ) (h1 : (1 : ℝ) ∉ H) :
    ZeroDimensionalSpace H := by
  have hinv : ∀ n : ℕ, (1 / ((n : ℝ) + 1)) ∉ H := by
    intro n hmem
    have hmul : ((n + 1 : ℕ) • (1 / ((n : ℝ) + 1))) ∈ H := H.nsmul_mem hmem (n + 1)
    have heq : ((n + 1 : ℕ) • (1 / ((n : ℝ) + 1))) = (1 : ℝ) := by
      rw [nsmul_eq_mul]
      push_cast
      field_simp
    exact h1 (heq ▸ hmul)
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) fun x U hxU hUo ↦ ?_
  obtain ⟨V, hVo, hVU⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.mp hUo
  have hxV : (x : ℝ) ∈ V := by
    rw [← hVU] at hxU
    exact hxU
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hVo (x : ℝ) hxV
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  let δ : ℝ := 1 / ((n : ℝ) + 1)
  have hδpos : 0 < δ := by positivity
  let W : Set H := {y | (x : ℝ) - δ < (y : ℝ) ∧ (y : ℝ) < (x : ℝ) + δ}
  have hWopen : IsOpen W :=
    (isOpen_Ioo (a := (x : ℝ) - δ) (b := (x : ℝ) + δ)).preimage continuous_subtypeVal
  have hWclosed : IsClosed W := by
    have heq : W = {y : H | (x : ℝ) - δ ≤ (y : ℝ) ∧ (y : ℝ) ≤ (x : ℝ) + δ} := by
      ext y; constructor
      · rintro ⟨hl, hr⟩; exact ⟨hl.le, hr.le⟩
      · rintro ⟨hl, hr⟩
        refine ⟨lt_of_le_of_ne hl fun heq ↦ hinv n ?_, lt_of_le_of_ne hr fun heq ↦ hinv n ?_⟩
        · have hsub : (x : ℝ) - (y : ℝ) = δ := by linarith
          change δ ∈ H
          rw [← hsub]
          exact H.sub_mem x.property y.property
        · have hsub : (y : ℝ) - (x : ℝ) = δ := by linarith
          change δ ∈ H
          rw [← hsub]
          exact H.sub_mem y.property x.property
    rw [heq]
    exact (isClosed_Icc (a := (x : ℝ) - δ) (b := (x : ℝ) + δ)).preimage continuous_subtypeVal
  refine ⟨W, ⟨hWclosed, hWopen⟩, ⟨by linarith, by linarith⟩, fun y hy ↦ ?_⟩
  rw [← hVU]
  apply hball
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  exact ⟨by linarith [hy.1], by linarith [hy.2]⟩

/-- For `α < β`, `generator β α` lies outside `hull (wave '' hull (theta '' Iio β))`. -/
private theorem generator_notMem_hull {α β : Ω} (h : α < β) :
    generator β α ∉ hull (wave '' (↑(hull (theta '' Iio β)) : Set ℝ)) := by
  let n := osc (fun b a ↦ weight a b) traceBelow α β
  let k := ⌊theta α * n + theta β⌋
  let M := hull (theta '' Iio β)
  have ha : theta α ∈ M := Submodule.subset_span (mem_insert_of_mem _ ⟨α, h, rfl⟩)
  have hone : (1 : ℝ) ∈ M := Submodule.subset_span (mem_insert _ _)
  have hm : theta α * n - k ∈ M := by
    have hmul := M.smul_mem (n : ℚ) ha
    have hk := M.smul_mem (k : ℚ) hone
    simpa [Rat.smul_def, mul_comm] using M.sub_mem hmul hk
  have hn := theta_fresh β 1 one_ne_zero _ hm
  rw [one_smul, ← add_sub_assoc, add_comm (theta β)] at hn
  rw [generator, ite_eq_left h]
  exact hn

/-- For `γ < β`, `generator γ α` lies inside `hull (wave '' hull (theta '' Iio β))`. -/
private theorem generator_mem_hull_of_lt {α γ β : Ω} (hγβ : γ < β) :
    generator γ α ∈ hull (wave '' (↑(hull (theta '' Iio β)) : Set ℝ)) := by
  by_cases hαγ : α < γ
  · rw [generator, ite_eq_left hαγ]
    apply Submodule.subset_span
    apply mem_insert_of_mem
    refine ⟨Int.fract (theta α * osc (fun b a ↦ weight a b) traceBelow α γ + theta γ), ?_, rfl⟩
    let M := hull (theta '' Iio β)
    have hα : theta α ∈ M := Submodule.subset_span (mem_insert_of_mem _ ⟨α, hαγ.trans hγβ, rfl⟩)
    have hγ : theta γ ∈ M := Submodule.subset_span (mem_insert_of_mem _ ⟨γ, hγβ, rfl⟩)
    have hone : (1 : ℝ) ∈ M := Submodule.subset_span (mem_insert _ _)
    let n := osc (fun b a ↦ weight a b) traceBelow α γ
    let k := ⌊theta α * n + theta γ⌋
    have hmul : theta α * n ∈ M := by
      simpa [Rat.smul_def, mul_comm] using M.smul_mem (n : ℚ) hα
    have hk : (k : ℝ) ∈ M := by
      simpa [Rat.smul_def] using M.smul_mem (k : ℚ) hone
    change theta α * n + theta γ - k ∈ M
    exact M.sub_mem (M.add_mem hmul hγ) hk
  · rw [generator, ite_eq_right hαγ]
    exact Submodule.zero_mem _

/-- No finite `ℤ`-linear combination of generators equals `1` at any coordinate `α`. -/
private theorem sum_generators_ne_one (α : Ω) (F : Finset Ω) (c : Ω → ℤ) :
    (∑ γ ∈ F, (c γ : ℝ) * generator γ α) ≠ 1 := by
  classical
  induction F using Finset.strongInduction with
  | H s ih =>
    by_cases hne : s.Nonempty
    · let β : Ω := s.max' hne
      have hβs : β ∈ s := Finset.max'_mem s hne
      have hlt : ∀ γ ∈ s.erase β, γ < β := fun γ hγ ↦
        lt_of_le_of_ne (Finset.le_max' s γ (Finset.mem_of_mem_erase hγ))
          (Finset.ne_of_mem_erase hγ)
      have hsum : (∑ γ ∈ s, (c γ : ℝ) * generator γ α) =
          (c β : ℝ) * generator β α + ∑ γ ∈ s.erase β, (c γ : ℝ) * generator γ α :=
        (Finset.add_sum_erase s _ hβs).symm
      rw [hsum]
      by_cases hcβ : c β = 0
      · rw [hcβ, Int.cast_zero, zero_mul, zero_add]
        exact ih (s.erase β) (Finset.erase_ssubset hβs)
      · by_cases hαβ : α < β
        · intro heq
          let W := hull (wave '' (↑(hull (theta '' Iio β)) : Set ℝ))
          have h1W : (1 : ℝ) ∈ W := Submodule.subset_span (mem_insert _ _)
          have hrestW : (∑ γ ∈ s.erase β, (c γ : ℝ) * generator γ α) ∈ W := by
            refine Submodule.sum_mem W fun γ hγ ↦ ?_
            have hγW : generator γ α ∈ W := generator_mem_hull_of_lt (hlt γ hγ)
            simpa [Rat.smul_def] using W.smul_mem (c γ : ℚ) hγW
          have hdiffW : (1 : ℝ) - ∑ γ ∈ s.erase β, (c γ : ℝ) * generator γ α ∈ W :=
            W.sub_mem h1W hrestW
          have hcβ' : (c β : ℝ) ≠ 0 := by exact_mod_cast hcβ
          have hgen_eq : generator β α =
              ((c β : ℚ)⁻¹ : ℚ) • ((1 : ℝ) - ∑ γ ∈ s.erase β, (c γ : ℝ) * generator γ α) := by
            rw [Rat.smul_def, Rat.cast_inv, Rat.cast_intCast]
            have h1 : (c β : ℝ) * generator β α =
                1 - ∑ γ ∈ s.erase β, (c γ : ℝ) * generator γ α := by linarith
            rw [← h1]
            field_simp
          exact generator_notMem_hull hαβ (hgen_eq ▸ W.smul_mem _ hdiffW)
        · rw [generator, ite_eq_right hαβ, mul_zero, zero_add]
          exact ih (s.erase β) (Finset.erase_ssubset hβs)
    · rw [Finset.not_nonempty_iff_eq_empty.mp hne, Finset.sum_empty]
      norm_num

/-- Every element of `PengWu.subgroup` is a finite `ℤ`-linear combination of generators. -/
private theorem exists_finset_int_comb {x : Ω → ℝ} (hx : x ∈ PengWu.subgroup) :
    ∃ (F : Finset Ω) (c : Ω → ℤ), ∀ α, x α = ∑ γ ∈ F, (c γ : ℝ) * generator γ α := by
  classical
  induction hx using AddSubgroup.closure_induction with
  | mem a ha =>
    obtain ⟨β, rfl⟩ := ha
    exact ⟨{β}, fun _ ↦ 1, fun α ↦ by simp⟩
  | zero =>
    exact ⟨∅, fun _ ↦ 0, fun _ ↦ by simp⟩
  | add x y _ _ ihx ihy =>
    obtain ⟨Fx, cx, hx⟩ := ihx
    obtain ⟨Fy, cy, hy⟩ := ihy
    refine ⟨Fx ∪ Fy, fun γ ↦ (if γ ∈ Fx then cx γ else 0) + (if γ ∈ Fy then cy γ else 0),
      fun α ↦ ?_⟩
    simp only [Pi.add_apply, hx α, hy α, Int.cast_add, add_mul, Finset.sum_add_distrib]
    congr 1
    · rw [← Finset.sum_subset Finset.subset_union_left]
      · refine Finset.sum_congr rfl fun γ hγ ↦ by simp [hγ]
      · intro γ _ hγ; simp [hγ]
    · rw [← Finset.sum_subset Finset.subset_union_right]
      · refine Finset.sum_congr rfl fun γ hγ ↦ by simp [hγ]
      · intro γ _ hγ; simp [hγ]
  | neg x _ ihx =>
    obtain ⟨Fx, cx, hx⟩ := ihx
    refine ⟨Fx, fun γ ↦ -cx γ, fun α ↦ ?_⟩
    simp [hx α, Finset.sum_neg_distrib]

theorem one_notMem_coord (α : Ω) (x : PengWu.Space) : x.val α ≠ 1 := by
  obtain ⟨F, c, hc⟩ := exists_finset_int_comb x.property
  rw [hc α]
  exact sum_generators_ne_one α F c

/-- The Peng–Wu group is zero-dimensional. -/
theorem pengWu_zeroDimensionalSpace : ZeroDimensionalSpace PengWu.Space := by
  let H (α : Ω) : AddSubgroup ℝ :=
    PengWu.subgroup.map (Pi.evalAddMonoidHom (fun _ : Ω ↦ ℝ) α)
  have h1 (α : Ω) : (1 : ℝ) ∉ H α := by
    rintro ⟨x, hx, hxe⟩
    exact one_notMem_coord α ⟨x, hx⟩ hxe
  have hzd (α : Ω) : ZeroDimensionalSpace (H α) := zeroDimensional_of_one_notMem (H α) (h1 α)
  let : ∀ α : Ω, ZeroDimensionalSpace (H α) := hzd
  have hpi : ZeroDimensionalSpace (∀ α : Ω, H α) :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  let emb : PengWu.Space → (∀ α : Ω, H α) := fun x α ↦ ⟨x.val α, ⟨x.val, x.property, rfl⟩⟩
  have hind : IsInducing emb := by
    have hcomp : (fun f : ∀ α : Ω, H α ↦ fun α ↦ (f α).val) ∘ emb = Subtype.val := rfl
    have hc1 : Continuous emb :=
      continuous_pi fun α ↦ ((continuous_apply α).comp continuous_subtypeVal).subtype_mk _
    have hc2 : Continuous (fun f : ∀ α : Ω, H α ↦ fun α ↦ (f α).val) :=
      continuous_pi fun α ↦ continuous_subtypeVal.comp (continuous_apply α)
    exact IsInducing.of_comp hc1 hc2 (by rw [hcomp]; exact IsInducing.subtypeVal)
  exact hind.hasSmallInductiveDimensionLT inferInstance

/-- `PengWu.Space` embeds into `PengWuVec.Space` (and hence is Fréchet–Urysohn). -/
theorem pengWu_frechetUrysohnSpace : FrechetUrysohnSpace PengWu.Space := by
  have hsub : ∀ x ∈ PengWu.subgroup, x ∈ PengWuVec.submodule := by
    intro x hx
    induction hx using AddSubgroup.closure_induction with
    | mem a ha => exact Submodule.subset_span ha
    | zero => exact Submodule.zero_mem _
    | add _ _ _ _ ih1 ih2 => exact Submodule.add_mem _ ih1 ih2
    | neg _ _ ih => exact Submodule.neg_mem _ ih
  let emb : PengWu.Space → PengWuVec.Space := fun x ↦ ⟨x.val, hsub x.val x.property⟩
  have hemb : IsEmbedding emb := by
    refine IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal ?_
    exact IsEmbedding.subtypeVal
  let : FrechetUrysohnSpace PengWuVec.Space := PengWuVec.frechet
  refine ⟨fun A x hx ↦ ?_⟩
  have hfx : emb x ∈ closure (emb '' A) :=
    image_closure_subset_closure_image hemb.continuous (mem_image_of_mem emb hx)
  obtain ⟨u, hu, hlim⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (emb '' A) hfx
  choose v hvA hvu using hu
  refine ⟨v, hvA, ?_⟩
  rw [hemb.isInducing.tendsto_nhds_iff]
  simpa only [Function.comp_def, hvu] using hlim

/-! ### The zero-dimensional meagre Peng–Wu product (`PengWu.Space × (ℕ → ℚ)`, Row 6751) -/

/-- Product of the Peng–Wu group with the countable rational power `ℕ → ℚ`. -/
abbrev Space : Type := PengWu.Space × (ℕ → ℚ)

instance : Nonempty Space := ⟨(0, 0)⟩

instance : Nontrivial Space := ⟨(0, 0), (0, fun _ ↦ 1), fun h ↦ by
  have := congrFun (congrArg Prod.snd h) 0
  norm_num at this⟩

instance : ZeroDimensionalSpace Space := by
  let : ZeroDimensionalSpace PengWu.Space := pengWu_zeroDimensionalSpace
  have hu : (Set.univ : Set ℚ).Countable := Set.countable_univ
  let : ZeroDimensionalSpace (Set.univ : Set ℚ) := hu.zeroDimensionalSpace
  let : ZeroDimensionalSpace ℚ :=
    (Homeomorph.zeroDimensionalSpace_iff (Homeomorph.Set.univ ℚ)).mp inferInstance
  let : ZeroDimensionalSpace (ℕ → ℚ) :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  exact zeroDimensionalSpace_prod_iff.mpr ⟨inferInstance, inferInstance⟩

theorem admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Space :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

theorem hereditarilyLindelofSpace : HereditarilyLindelofSpace Space := by
  let : HereditarilyLindelofSpace PengWu.Space := PengWu.hereditary
  exact SatW1.hereditarilyLindelofSpace_prod_of_secondCountable

theorem frechetUrysohnSpace : FrechetUrysohnSpace Space := by
  have hsub : ∀ x ∈ PengWu.subgroup, x ∈ PengWuVec.submodule := by
    intro x hx
    induction hx using AddSubgroup.closure_induction with
    | mem a ha => exact Submodule.subset_span ha
    | zero => exact Submodule.zero_mem _
    | add _ _ _ _ ih1 ih2 => exact Submodule.add_mem _ ih1 ih2
    | neg _ _ ih => exact Submodule.neg_mem _ ih
  let emb : Space → PengWuVec.Space × (ℕ → ℝ) :=
    fun p ↦ (⟨p.1.val, hsub p.1.val p.1.property⟩, fun n ↦ (p.2 n : ℝ))
  have hemb1 : IsEmbedding
      (fun x : PengWu.Space ↦ (⟨x.val, hsub x.val x.property⟩ : PengWuVec.Space)) :=
    IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      IsEmbedding.subtypeVal
  have hemb2 : IsEmbedding (fun f : ℕ → ℚ ↦ fun n ↦ (f n : ℝ)) := by
    have hq : IsEmbedding ((↑) : ℚ → ℝ) := Rat.isEmbedding_coe_real
    exact IsEmbedding.piMap fun _ ↦ hq
  have hemb : IsEmbedding emb := hemb1.prodMap hemb2
  let : FrechetUrysohnSpace (PengWuVec.Space × (ℕ → ℝ)) := PengWuVec.frechet_prod
  refine ⟨fun A x hx ↦ ?_⟩
  have hfx : emb x ∈ closure (emb '' A) :=
    image_closure_subset_closure_image hemb.continuous (mem_image_of_mem emb hx)
  obtain ⟨u, hu, hlim⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (emb '' A) hfx
  choose v hvA hvu using hu
  refine ⟨v, hvA, ?_⟩
  rw [hemb.isInducing.tendsto_nhds_iff]
  simpa only [Function.comp_def, hvu] using hlim

theorem not_separableSpace : ¬ SeparableSpace Space := fun _ ↦
  PengWu.not_separable
    ((Prod.fst_surjective (α := PengWu.Space) (β := ℕ → ℚ)).denseRange.separableSpace
      continuous_fst)

theorem card : #Space = 𝔠 := by
  refine le_antisymm ?_ ?_
  · rw [mk_prod, lift_id, lift_id]
    have h1 : #PengWu.Space ≤ 𝔠 :=
      PengWu.cardinality.le.trans aleph_one_le_continuum
    have h2 : #(ℕ → ℚ) ≤ 𝔠 := by
      rw [mk_arrow, lift_id, lift_id, mk_nat, Cardinal.mk_eq_aleph0 ℚ, ← two_power_aleph0]
      calc ℵ₀ ^ ℵ₀ ≤ (2 ^ ℵ₀) ^ ℵ₀ := power_le_power_right (le_of_lt (cantor ℵ₀))
        _ = 2 ^ (ℵ₀ * ℵ₀) := by rw [← power_mul]
        _ = 2 ^ ℵ₀ := by rw [aleph0_mul_aleph0]
    exact (mul_le_mul' h1 h2).trans_eq continuum_mul_self
  · let inj : (ℕ → Bool) → Space := fun f ↦ (0, fun n ↦ if f n then 1 else 0)
    have hinj : Function.Injective inj := fun f g h ↦ funext fun n ↦ by
      have hn := congrFun (congrArg Prod.snd h) n
      cases hf : f n <;> cases hg : g n <;> simp [inj, hf, hg] at hn ⊢
    calc 𝔠 = 2 ^ ℵ₀ := two_power_aleph0.symm
      _ = #(ℕ → Bool) := by rw [mk_arrow, mk_bool, mk_nat, lift_id, lift_id]
      _ ≤ #Space := mk_le_of_injective hinj

theorem isMeagre_univ : IsMeagre (Set.univ : Set Space) := by
  have hnd : ∀ q : ℚ, IsNowhereDense ({p : Space | p.2 0 = q}) := fun q ↦ by
    have hcl : IsClosed ({p : Space | p.2 0 = q}) :=
      isClosed_singleton.preimage ((continuous_apply 0).comp continuous_snd)
    change interior (closure {p : Space | p.2 0 = q}) = ∅
    rw [hcl.closure_eq]
    by_contra hne
    obtain ⟨⟨x, f⟩, hmem⟩ := ne_empty_iff_nonempty.mp hne
    have hopen : IsOpen (interior {p : Space | p.2 0 = q}) := isOpen_interior
    rw [isOpen_prod_iff] at hopen
    obtain ⟨U, V, _, hV, hxU, hfV, hUV⟩ := hopen x f hmem
    rw [isOpen_pi_iff] at hV
    obtain ⟨I, u, hu, hIu⟩ := hV f hfV
    have h0 : ∃ q' : ℚ, q' ≠ q ∧ (0 ∈ I → q' ∈ u 0) := by
      by_cases h0I : (0 : ℕ) ∈ I
      · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hu 0 h0I).1 (f 0) (hu 0 h0I).2
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
        let q₁ : ℚ := f 0 + (1 : ℚ) / (n + 1)
        let q₂ : ℚ := f 0 + (1 : ℚ) / (n + 2)
        have hq1_in : q₁ ∈ u 0 := by
          apply hball
          rw [Metric.mem_ball, Rat.dist_eq]
          have hs : (q₁ : ℝ) - (f 0 : ℝ) = 1 / ((n : ℝ) + 1) := by dsimp [q₁]; push_cast; ring
          rw [hs, abs_of_pos (by positivity)]; exact hn
        have hq2_in : q₂ ∈ u 0 := by
          apply hball
          rw [Metric.mem_ball, Rat.dist_eq]
          have hs : (q₂ : ℝ) - (f 0 : ℝ) = 1 / ((n : ℝ) + 2) := by dsimp [q₂]; push_cast; ring
          rw [hs, abs_of_pos (by positivity)]
          have hlt : (1 : ℝ) / ((n : ℝ) + 2) < 1 / ((n : ℝ) + 1) := by
            gcongr; linarith
          exact hlt.trans hn
        have hne12 : q₁ ≠ q₂ := by
          intro h
          have hsub : (1 : ℚ) / (n + 1) = (1 : ℚ) / (n + 2) := by dsimp [q₁, q₂] at h; linarith
          have hcast : ((n : ℚ) + 2) = (n : ℚ) + 1 := by
            have h1 : (n : ℚ) + 1 ≠ 0 := by positivity
            have h2 : (n : ℚ) + 2 ≠ 0 := by positivity
            field_simp at hsub; linarith
          linarith
        by_cases hq1 : q₁ = q
        · exact ⟨q₂, fun h ↦ hne12 (hq1.trans h.symm), fun _ ↦ hq2_in⟩
        · exact ⟨q₁, hq1, fun _ ↦ hq1_in⟩
      · exact ⟨q + 1, by linarith, fun h ↦ (h0I h).elim⟩
    obtain ⟨q', hq'ne, hq'u⟩ := h0
    let f' : ℕ → ℚ := Function.update f 0 q'
    have hf'V : f' ∈ V := hIu fun k hk ↦ by
      by_cases hk0 : k = 0
      · subst hk0; simpa [f'] using hq'u hk
      · simpa [f', hk0] using (hu k hk).2
    have hmem' : (x, f') ∈ {p : Space | p.2 0 = q} := interior_subset (hUV ⟨hxU, hf'V⟩)
    exact hq'ne (by simpa [f'] using hmem')
  have huniv : (Set.univ : Set Space) = ⋃ q : ℚ, {p : Space | p.2 0 = q} := by
    ext ⟨_, f⟩; simp
  rw [huniv]
  exact isMeagre_iUnion fun q ↦ (hnd q).isMeagre

theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set Space) :=
  not_not_intro isMeagre_univ

theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace Space := by
  intro hsc
  have hrat : SigmaCompactSpace (ℕ → ℚ) :=
    sigmaCompactSpace_of_surjective continuous_snd
      (Prod.snd_surjective (α := PengWu.Space) (β := ℕ → ℚ))
  obtain ⟨K, hKc, hKcov⟩ := hrat.exists_compact_covering
  -- Any compact subset of `ℕ → ℚ` has compact (hence finite or bounded) projection to `ℚ`;
  -- even simpler: `ℕ → ℚ` is homeomorphic to a closed subspace of `ℕ → ℝ`? No, just diagonalise:
  -- any compact `K_n ⊆ ℕ → ℚ` has bounded projection at coordinate `n` in `ℝ`.
  have hbd : ∀ n : ℕ, ∃ M : ℤ, ∀ f ∈ K n, (f n : ℝ) < M := by
    intro n
    have hcomp : IsCompact (((fun q : ℚ ↦ (q : ℝ)) ∘ fun f : ℕ → ℚ ↦ f n) '' K n) :=
      (hKc n).image (Rat.continuous_coe_real.comp (continuous_apply n))
    obtain ⟨B, hB⟩ := hcomp.isBounded.subset_closedBall (0 : ℝ)
    obtain ⟨M, hM⟩ := exists_int_gt B
    refine ⟨M, fun f hf ↦ ?_⟩
    have hmem := hB (mem_image_of_mem _ hf)
    rw [Metric.mem_closedBall, Real.dist_eq, sub_zero] at hmem
    change |(f n : ℝ)| ≤ B at hmem
    linarith [le_abs_self (f n : ℝ)]
  choose M hM using hbd
  let f : ℕ → ℚ := fun n ↦ (M n : ℚ)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (by rw [hKcov]; exact mem_univ f)
  have hlt := hM n f hn
  simp [f] at hlt

end TopologyByExample.PengWuZeroDim
