/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.Theorems.ArcLikeApproximation
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# General position in finite cubes

Represent a point of an `m`-cube in homogeneous coordinates with first
coordinate one. Independence of at most `m + 1` such vectors suffices to
recover the coefficients of two convex combinations with combined support
of that size.

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Topology unitInterval
namespace TopologyByExample.OpenProblems.Bellamy

open TopologyByExample.ArcLike
open Module

variable {ι : Type*} {m : ℕ}

private abbrev Space (m : ℕ) := ℝ × (Fin m → ℝ)

private theorem avoid_spans [Finite ι] (v : ι → Space m) {U : Set (Space m)} (ho : IsOpen U)
    (hne : U.Nonempty) :
    ∃ z ∈ U, ∀ S : Set ι, S.ncard ≤ m → z ∉ Submodule.span ℝ (v '' S) := by
  classical
  let J := {S : Set ι // S.ncard ≤ m}
  let W (s : J) := Submodule.span ℝ (v '' s.val)
  have hd (s : J) : Dense ((W s : Set (Space m))ᶜ) := by
    rw [← interior_eq_empty_iff_dense_compl]
    by_contra! he
    have hw := (W s).eq_top_of_nonempty_interior' he
    have hle : finrank ℝ (W s) ≤ m :=
      (finrank_span_le_ncard _ ((toFinite s.val).image v)).trans
        ((ncard_image_le (toFinite s.val)).trans s.property)
    rw [hw, finrank_top, finrank_prod, finrank_self, finrank_pi, Fintype.card_fin] at hle
    omega
  have h := dense_iInter_of_isOpen
    (fun s : J ↦ (W s).isClosed_of_finiteDimensional.isOpen_compl) hd
  obtain ⟨z, hz, hm⟩ := h.inter_open_nonempty _ ho hne
  exact ⟨z, hz, fun S hS ↦ mem_iInter.mp hm ⟨S, hS⟩⟩

private theorem choose_vertex [Finite ι] (v : ι → Fin m → ℝ) (a b : Fin m → ℝ)
    (hab : ∀ i, a i < b i) :
    ∃ z : Fin m → ℝ, (∀ i, z i ∈ Ioo (a i) (b i)) ∧
      ∀ S : Set ι, S.ncard ≤ m →
        ((1 : ℝ), z) ∉ Submodule.span ℝ ((fun i ↦ ((1 : ℝ), v i)) '' S) := by
  let U : Set (Space m) := {z | 0 < z.1} ∩
    ⋂ i, {z | a i * z.1 < z.2 i} ∩ {z | z.2 i < b i * z.1}
  have ho : IsOpen U := by
    apply (isOpen_lt continuous_const continuous_fst).inter
    apply isOpen_iInter_of_finite
    intro i
    apply IsOpen.inter <;> apply isOpen_lt <;> fun_prop
  have hne : U.Nonempty := by
    choose c hc using fun i ↦ exists_between (hab i)
    refine ⟨(1, c), (show (0 : ℝ) < 1 from zero_lt_one), mem_iInter.mpr ?_⟩
    intro i
    simpa only [mem_inter_iff, mem_ofPred_eq, mul_one] using hc i
  obtain ⟨z, ⟨hz, hu⟩, hav⟩ := avoid_spans (fun i ↦ ((1 : ℝ), v i)) ho hne
  change 0 < z.1 at hz
  let w := fun i ↦ z.2 i / z.1
  refine ⟨w, ?_, ?_⟩
  · intro i
    obtain ⟨h, h'⟩ := mem_iInter.mp hu i
    exact ⟨(lt_div_iff₀ hz).mpr h, (div_lt_iff₀ hz).mpr h'⟩
  · intro S hs he
    have hh : z.1 • ((1 : ℝ), w) = z := by
      ext i
      · simp
      · simp [w, mul_div_cancel₀ _ hz.ne']
    apply hav S hs
    exact hh ▸ (Submodule.span ℝ _).smul_mem z.1 he

private theorem choose_vertices [Finite ι] (a b : ι → Fin m → ℝ)
    (hab : ∀ t i, a t i < b t i) (T : Set ι) :
    ∃ v : ι → Fin m → ℝ, (∀ t ∈ T, ∀ i, v t i ∈ Ioo (a t i) (b t i)) ∧
      ∀ S ⊆ T, S.ncard ≤ m + 1 → LinearIndepOn ℝ (fun t ↦ ((1 : ℝ), v t)) S := by
  classical
  induction T, toFinite T using Set.Finite.induction_on with
  | empty =>
    refine ⟨0, by simp, fun S h _ ↦ ?_⟩
    rw [subset_empty_iff.mp h]
    exact linearIndepOn_empty _ _
  | @insert t T ht _ ih =>
    obtain ⟨v, hv, hli⟩ := ih
    obtain ⟨z, hz, hav⟩ := choose_vertex v (a t) (b t) (hab t)
    let w := update v t z
    have he : EqOn (fun j ↦ ((1 : ℝ), v j)) (fun j ↦ ((1 : ℝ), w j)) T := by
      intro j hj
      simp [w, update_of_ne (show j ≠ t by rintro rfl; exact ht hj)]
    refine ⟨w, ?_, ?_⟩
    · intro j hj i
      rcases mem_insert_iff.mp hj with rfl | hj'
      · simpa [w] using hz i
      · simpa [w, update_of_ne (show j ≠ t by rintro rfl; exact ht hj')] using hv j hj' i
    · intro S hs hc
      have hst := sdiff_singleton_subset_iff.mpr hs
      by_cases ht' : t ∈ S
      · have hcard : (S \ {t}).ncard ≤ m := by
          rw [ncard_sdiff_singleton_of_mem ht']
          omega
        have hl := (hli _ hst (by omega)).congr (he.mono hst)
        have hi : ((1 : ℝ), w t) ∉
            Submodule.span ℝ ((fun j ↦ ((1 : ℝ), w j)) '' (S \ {t})) := by
          rw [← (he.mono hst).image_eq]
          simpa [w] using hav _ hcard
        simpa only [insert_sdiff_singleton, insert_eq_of_mem ht'] using hl.insert hi
      · have hST : S ⊆ T := fun j hj ↦ (mem_insert_iff.mp (hs hj)).resolve_left
          (by rintro rfl; exact ht' hj)
        exact (hli S hST hc).congr (he.mono hST)

variable {X : Type*} [MetricSpace X] {n : ℕ}

private theorem barycentric_fibers [Fintype ι] (hm : 2 * n + 1 ≤ m)
    {V : ι → Set X} (hord : ∀ x, {t | x ∈ V t}.ncard ≤ n + 1)
    {ρ : PartitionOfUnity ι X univ} (hρ : ρ.IsSubordinate V)
    (v : ι → Fin m → ℝ)
    (hli : ∀ S : Set ι, S.ncard ≤ m + 1 → LinearIndepOn ℝ (fun t ↦ ((1 : ℝ), v t)) S)
    {x y : X} (he : ∀ i, ∑ t, ρ t x * v t i = ∑ t, ρ t y * v t i) :
    ∃ t, x ∈ V t ∧ y ∈ V t := by
  classical
  let S := {t | x ∈ V t} ∪ {t | y ∈ V t}
  have hc : S.ncard ≤ m + 1 :=
    (ncard_union_le _ _).trans ((add_le_add (hord x) (hord y)).trans (by omega))
  let w := fun t ↦ ((1 : ℝ), v t)
  have h : LinearIndepOn ℝ w (S.toFinset : Set ι) := by
    rw [coe_toFinset]
    exact hli S hc
  have hs (z : X) : ∑ t, ρ t z = 1 := by
    simpa only [finsum_eq_sum_of_fintype] using ρ.sum_eq_one (mem_univ z)
  have hmem (z t) (hz : ρ t z ≠ 0) : z ∈ V t := hρ t (subset_tsupport _ hz)
  have hz : ∑ t ∈ S.toFinset, (ρ t x - ρ t y) • w t = 0 := by
    rw [Finset.sum_subset (Finset.subset_univ _) ?_, show
        ∑ t, (ρ t x - ρ t y) • w t = ∑ t, ρ t x • w t - ∑ t, ρ t y • w t by
          simp only [sub_smul, Finset.sum_sub_distrib]]
    · apply sub_eq_zero.mpr
      ext i
      · simp only [Prod.fst_sum, Prod.smul_fst, w, smul_eq_mul, mul_one, hs]
      · simpa only [Prod.snd_sum, Finset.sum_apply, Prod.smul_snd, Pi.smul_apply,
          w, smul_eq_mul] using he i
    · intro t _ ht
      have hx : ρ t x = 0 :=
        by_contra fun hn ↦ ht (mem_toFinset.mpr (Or.inl (hmem _ _ hn)))
      have hy : ρ t y = 0 :=
        by_contra fun hn ↦ ht (mem_toFinset.mpr (Or.inr (hmem _ _ hn)))
      rw [hx, hy, sub_self, zero_smul]
  obtain ⟨t, ht⟩ := ρ.exists_pos (mem_univ x)
  have hx := hmem x t ht.ne'
  have hxy : ρ t x = ρ t y := sub_eq_zero.mp
    (linearIndepOn_finset_iff.mp h _ hz t (mem_toFinset.mpr (Or.inl hx)))
  exact ⟨t, hx, hmem y t (hxy ▸ ht.ne')⟩

variable [CompactSpace X] {ε η : ℝ}

private theorem fine_cover (hd : CoveringDimLe n X) (f : C(X, Fin m → I))
    (hε : 0 < ε) (hη : 0 < η) :
    ∃ (k : ℕ) (V : Fin k → Set X) (u : Fin k → Fin m → I),
      (∀ t, IsOpen (V t)) ∧ (⋃ t, V t) = univ ∧
      (∀ x, {t | x ∈ V t}.ncard ≤ n + 1) ∧
      (∀ t, ∀ x ∈ V t, dist (f x) (u t) < η) ∧
      ∀ t, ∀ x ∈ V t, ∀ y ∈ V t, dist x y < ε := by
  classical
  let U (z : X) := Metric.ball z (ε / 2) ∩ f ⁻¹' Metric.ball (f z) η
  have ho (z) : IsOpen (U z) :=
    Metric.isOpen_ball.inter (Metric.isOpen_ball.preimage f.continuous)
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, Metric.mem_ball_self (half_pos hε), Metric.mem_ball_self hη⟩)
  let e := Fintype.equivFin T
  let z := fun j ↦ (e.symm j).val
  have hcover : (⋃ j, U (z j)) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hT (mem_univ x))
    exact mem_iUnion.mpr ⟨e ⟨y, hy⟩, by simpa only [z, Equiv.symm_apply_apply] using hxy⟩
  obtain ⟨k, V, hv, hc, hm⟩ := hd _ (fun j ↦ U (z j)) (fun j ↦ ho _) hcover
  choose j hj using fun t ↦ (hv t).2
  refine ⟨k, V, fun t ↦ f (z (j t)), fun t ↦ (hv t).1, hc, hm, fun t x hx ↦ (hj t hx).2, ?_⟩
  intro t x hx y hy
  have h₁ := Metric.mem_ball.mp (hj t hx).1
  have h₂ := Metric.mem_ball.mp (hj t hy).1
  exact (dist_triangle_right x y (z (j t))).trans_lt (by linarith)

/-- A compact metric space of covering dimension at most `n` admits arbitrarily
small uniform perturbations of maps into the `m`-cube whose fibers have mesh
below any given positive bound, provided `m ≥ 2 * n + 1`. -/
theorem approximate_small_fibers (hd : CoveringDimLe n X) (hm : 2 * n + 1 ≤ m)
    (f : C(X, Fin m → I)) (hε : 0 < ε) (hη : 0 < η) :
    ∃ g : C(X, Fin m → I), HasSmallFibers g ε ∧ dist g f < η := by
  classical
  let δ := η / 3
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨k, V, u, ho, hc, hord, hclose, hmesh⟩ := fine_cover hd f hε hδ
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ V ho hc.ge
  have hsum (x : X) : ∑ t, ρ t x = 1 := by
    simpa only [finsum_eq_sum_of_fintype] using ρ.sum_eq_one (mem_univ x)
  let a := fun t i ↦ max 0 ((u t i : ℝ) - δ)
  let b := fun t i ↦ min 1 ((u t i : ℝ) + δ)
  have hab (t i) : a t i < b t i := by
    apply max_lt <;> apply lt_min <;> linarith [(u t i).property.1, (u t i).property.2]
  obtain ⟨v, hv, hli⟩ := choose_vertices a b hab univ
  have hvI (t i) : v t i ∈ I := by
    have h := hv t (mem_univ _) i
    exact ⟨(le_max_left _ _).trans h.1.le, h.2.le.trans (min_le_left _ _)⟩
  let G := fun x i ↦ ∑ t, ρ t x * v t i
  have hG (x i) : G x i ∈ I := by
    constructor
    · exact Finset.sum_nonneg fun t _ ↦ mul_nonneg (ρ.nonneg t x) (hvI t i).1
    · rw [← hsum x]
      exact Finset.sum_le_sum fun t _ ↦ mul_le_of_le_one_right (ρ.nonneg t x) (hvI t i).2
  let g : C(X, Fin m → I) :=
    ⟨fun x i ↦ ⟨G x i, hG x i⟩, continuous_pi fun i ↦
      (continuous_finsetSum _ fun t _ ↦ (ρ t).continuous.mul continuous_const).subtype_mk _⟩
  refine ⟨g, ?_, (ContinuousMap.dist_lt_iff hη).mpr ?_⟩
  · intro x y hxy
    have he (i) : G x i = G y i := congrArg Subtype.val (congrFun hxy i)
    obtain ⟨t, hx, hy⟩ := barycentric_fibers hm hord hρ v
      (fun S ↦ hli S (subset_univ _)) he
    exact hmesh t x hx y hy
  intro x
  apply (dist_pi_lt_iff hη).mpr
  intro i
  change |G x i - (f x i : ℝ)| < η
  have hbound (t : Fin k) :
      |ρ t x * (v t i - (f x i : ℝ))| ≤ ρ t x * (2 * δ) := by
    by_cases hz : ρ t x = 0
    · simp [hz]
    have hx : x ∈ V t := hρ t (subset_tsupport _ hz)
    have hf : |(f x i : ℝ) - u t i| < δ := (dist_pi_lt_iff hδ).mp (hclose t x hx) i
    have hl := (le_max_right _ _).trans_lt (hv t (mem_univ _) i).1
    have hu := (hv t (mem_univ _) i).2.trans_le (min_le_right _ _)
    rw [abs_mul, abs_of_nonneg (ρ.nonneg t x)]
    apply mul_le_mul_of_nonneg_left _ (ρ.nonneg t x)
    rw [abs_lt] at hf
    rw [abs_le]
    constructor <;> linarith
  calc
    _ = |∑ t, ρ t x * (v t i - (f x i : ℝ))| := by
      simp only [G, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hsum, one_mul]
    _ ≤ ∑ t, |ρ t x * (v t i - (f x i : ℝ))| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ t, ρ t x * (2 * δ) := Finset.sum_le_sum fun t _ ↦ hbound t
    _ = 2 * δ := by rw [← Finset.sum_mul, hsum, one_mul]
    _ < η := by dsimp [δ]; linarith

end TopologyByExample.OpenProblems.Bellamy
