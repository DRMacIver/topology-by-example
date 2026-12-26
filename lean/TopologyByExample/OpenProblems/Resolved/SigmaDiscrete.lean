/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.Theorems.MarkovFree
import TopologyByExample.OpenProblems.Resolved.FreeTight

/-!
# Free abelian topological groups that are countable unions of closed discrete subspaces

Let `X` be a Tychonoff space with a continuous injection into a metric space that is the union of
an increasing sequence of closed discrete sets `D n`. Let `E n` be the set of the elements of the
free abelian topological group on `X` whose support is a subset of `D n` with pairwise distances at
least `1 / (n + 1)`. Every point of the group has a neighbourhood that contains no other point of
`E n`. So the group is the union of countably many closed discrete subspaces.

This is used to refute TBE-OP-2382 and TBE-OP-2819.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.OpenProblems.Resolved.FreeTight

namespace TopologyByExample.OpenProblems.Resolved.SigmaDiscrete

variable {X : Type}

/-- The coefficients of an element of the free abelian group. -/
private noncomputable def co (z : FreeAbelianTopGroup X) : X →₀ ℤ :=
  Multiplicative.toAdd (FreeAbelianTopGroup.toFinsupp z)

private theorem co_mul_inv (z g : FreeAbelianTopGroup X) : co (z * g⁻¹) = co z - co g := by
  rw [co, map_mul, map_inv, toAdd_mul, toAdd_inv, ← sub_eq_add_neg]
  rfl

private theorem co_injective : Injective (co (X := X)) := fun _ _ h ↦
  FreeAbelianTopGroup.toFinsupp.injective (Multiplicative.toAdd.injective h)

private theorem hom_eq {F : FreeAbelianTopGroup X →* Multiplicative ℝ} {f : X → ℝ}
    (hF : ∀ x, (F (FreeAbelianTopGroup.ι x)).toAdd = f x) (z : FreeAbelianTopGroup X) :
    (F z).toAdd = (co z).sum fun x c ↦ (c : ℝ) * f x := by
  let L : (X →₀ ℤ) →+ ℝ := Finsupp.liftAddHom fun x ↦
    (AddMonoidHom.mulRight (f x)).comp (Int.castAddHom ℝ)
  have h : F = (AddMonoidHom.toMultiplicative L).comp
      FreeAbelianTopGroup.toFinsupp.toMonoidHom := by
    refine FreeAbelianTopGroup.hom_ext fun x ↦ Multiplicative.toAdd.injective ?_
    rw [hF]
    change f x = L (Finsupp.single x 1)
    simp [L]
  rw [h]
  rfl

/-- If `f` vanishes on the rest of the support, then only the coefficient of `y` matters. -/
private theorem hom_eq_of_support {F : FreeAbelianTopGroup X →* Multiplicative ℝ} {f : X → ℝ}
    (hF : ∀ x, (F (FreeAbelianTopGroup.ι x)).toAdd = f x) (z : FreeAbelianTopGroup X) (y : X)
    (hf : ∀ x, co z x ≠ 0 → x ≠ y → f x = 0) : (F z).toAdd = co z y * f y := by
  classical
  rw [hom_eq hF, Finsupp.sum, Finset.sum_eq_single y]
  · intro x hx hxy
    rw [hf x (Finsupp.mem_support_iff.1 hx) hxy, mul_zero]
  · intro hy
    rw [Finsupp.notMem_support_iff.1 hy, Int.cast_zero, zero_mul]

private theorem isClosed_and_isDiscrete {Y : Type} [TopologicalSpace Y] {E : Set Y}
    (h : ∀ y, ∃ N ∈ 𝓝 y, N ∩ E ⊆ {y}) : IsClosed E ∧ IsDiscrete E := by
  constructor
  · refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy ↦ ?_)
    obtain ⟨N, hN, hNE⟩ := h y
    refine mem_of_superset hN fun z hz hzE ↦ hy ?_
    rw [← mem_singleton_iff.1 (hNE ⟨hz, hzE⟩)]
    exact hzE
  · refine ⟨discreteTopology_subtype_iff.2 fun y hy ↦ ?_⟩
    obtain ⟨N, hN, hNE⟩ := h y
    refine disjoint_iff.1 (disjoint_principal_right.2 (mem_nhdsWithin.2 ?_))
    obtain ⟨O, hON, hO, hyO⟩ := mem_nhds_iff.1 hN
    exact ⟨O, hO, hyO, fun z hz hzE ↦ hz.2 (hNE ⟨hON hz.1, hzE⟩)⟩

variable [TopologicalSpace X] [T35Space X]

private theorem extends_ι : Extends (FreeAbelianTopGroup.ι : X → FreeAbelianTopGroup X) :=
  fun H _ _ _ _ f hf ↦ ((FreeAbelianTopGroup.markov (X := X)).2.2.2 H f hf).exists

/-- A function that extends to a homomorphism and separates a point from a closed set. -/
private theorem exists_bump {O : Set X} (hO : IsOpen O) {y : X} (hy : y ∈ O) :
    ∃ (f : X → ℝ) (F : FreeAbelianTopGroup X →* Multiplicative ℝ), f y = 1 ∧ (∀ x ∉ O, f x = 0) ∧
      Continuous (fun z ↦ (F z).toAdd) ∧ ∀ x, (F (FreeAbelianTopGroup.ι x)).toAdd = f x := by
  obtain ⟨f, hf, hfy, hfO⟩ := CompletelyRegularSpace.completely_regular y Oᶜ hO.isClosed_compl
    (not_not.2 hy)
  let g (x : X) : ℝ := 1 - f x
  have hg : Continuous g := continuous_const.sub (continuous_subtypeVal.comp hf)
  obtain ⟨F, hF, hF'⟩ := extends_ι (Multiplicative ℝ) inferInstance inferInstance
    (fun x ↦ .ofAdd (g x)) (continuous_ofAdd.comp hg)
  exact ⟨g, F, by simp [g, hfy], fun x hx ↦ by simp [g, hfO hx], continuous_toAdd.comp hF,
    fun x ↦ by rw [hF']; rfl⟩

/-- The free abelian topological group on a submetrizable countable union of closed discrete sets is
a countable union of closed discrete sets. -/
public theorem isStronglySigmaDiscreteSpace {Z : Type} [MetricSpace Z] {m : X → Z}
    (hm : Continuous m) (hinj : Injective m) {D : ℕ → Set X} (hD : Monotone D)
    (hDu : ⋃ n, D n = univ) (hDd : ∀ n y, ∃ O, IsOpen O ∧ y ∈ O ∧ O ∩ D n ⊆ {y}) :
    IsStronglySigmaDiscreteSpace (FreeAbelianTopGroup X) := by
  classical
  let E (n : ℕ) : Set (FreeAbelianTopGroup X) := {z | (∀ x, co z x ≠ 0 → x ∈ D n) ∧
    ∀ x y, co z x ≠ 0 → co z y ≠ 0 → x ≠ y → 1 / ((n : ℝ) + 1) ≤ dist (m x) (m y)}
  refine ⟨E, eq_univ_of_forall fun z ↦ mem_iUnion.2 ?_, fun n ↦ isClosed_and_isDiscrete fun g ↦ ?_⟩
  · have h1 : ∀ᶠ n in atTop, ∀ x ∈ (co z).support, x ∈ D n := by
      refine (eventually_all_finset _).2 fun x _ ↦ ?_
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hDu ▸ mem_univ x)
      filter_upwards [eventually_ge_atTop n] with k hk
      exact hD hk hn
    have h2 : ∀ᶠ n : ℕ in atTop, ∀ x ∈ (co z).support, ∀ y ∈ (co z).support, x ≠ y →
        1 / ((n : ℝ) + 1) ≤ dist (m x) (m y) := by
      refine (eventually_all_finset _).2 fun x _ ↦ (eventually_all_finset _).2 fun y _ ↦ ?_
      by_cases hxy : x = y
      · exact .of_forall fun n h ↦ absurd hxy h
      · filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually_le_const
          (dist_pos.2 (hinj.ne hxy))] with n hn _
        exact hn
    obtain ⟨n, hn1, hn2⟩ := (h1.and h2).exists
    exact ⟨n, fun x hx ↦ hn1 x (Finsupp.mem_support_iff.2 hx), fun x y hx hy ↦
      hn2 x (Finsupp.mem_support_iff.2 hx) y (Finsupp.mem_support_iff.2 hy)⟩
  · let δ : ℝ := 1 / ((n : ℝ) + 1)
    have hδ : 0 < δ := by positivity
    choose O hO hyO hOD using hDd n
    let O' (y : X) : Set X := O y \ {x | x ∈ (co g).support ∧ x ≠ y}
    have hO' (y) : IsOpen (O' y) := (hO y).sdiff
      ((co g).support.finite_toSet.subset
        (sep_subset {x | x ∈ (co g).support} fun x ↦ x ≠ y)).isClosed
    have hyO' (y) : y ∈ O' y := ⟨hyO y, fun h ↦ h.2 rfl⟩
    choose f F hfy hfO hFc hF using fun y ↦ exists_bump (hO' y) (hyO' y)
    obtain ⟨H, hH, hHc⟩ := extends_ι.exists_family (X := X) (J := X)
      (fun p x ↦ max 0 (δ - dist (m x) (m p))) δ (fun p x ↦ by
        rw [abs_of_nonneg (le_max_left _ _)]
        exact max_le hδ.le (sub_le_self _ dist_nonneg)) fun x ε hε ↦ by
          filter_upwards [hm.continuousAt.eventually_mem (Metric.closedBall_mem_nhds (m x) hε)]
            with y hy p
          refine (abs_max_sub_max_le_max _ _ _ _).trans ?_
          rw [sub_self, abs_zero, max_eq_right (abs_nonneg _)]
          rw [sub_sub_sub_cancel_left, abs_sub_comm]
          exact (abs_dist_sub_le _ _ _).trans hy
    refine ⟨{z | ∀ y ∈ (co g).support, |(F y z).toAdd - (F y g).toAdd| < 1 / 2} ∩
      {z | ∀ p, |(H p z).toAdd - (H p g).toAdd| < δ}, inter_mem ?_ (hHc g δ hδ), ?_⟩
    · refine (eventually_all_finset _).2 fun y _ ↦ ?_
      have : Continuous fun z ↦ |(F y z).toAdd - (F y g).toAdd| := by
        have := hFc y
        fun_prop
      exact this.continuousAt.eventually_lt continuousAt_const (by norm_num)
    · rintro z ⟨⟨hz1, hz2⟩, hzD, hzs⟩
      have h1 (y) (hy : y ∈ (co g).support) : co z y = co g y := by
        have h2 := hz1 y hy
        rw [hom_eq_of_support (hF y) z y fun x hx hxy ↦ hfO y x fun h ↦
            hxy (hOD y ⟨h.1, hzD x hx⟩),
          hom_eq_of_support (hF y) g y fun x hx hxy ↦ hfO y x fun h ↦
            h.2 ⟨Finsupp.mem_support_iff.2 hx, hxy⟩, hfy, mul_one, mul_one, abs_lt] at h2
        have h3 : (co z y : ℝ) < co g y + 1 := by linarith [h2.2]
        have h4 : (co g y : ℝ) < co z y + 1 := by linarith [h2.1]
        norm_cast at h3 h4
        omega
      have h2 (x) (hx : co (z * g⁻¹) x ≠ 0) : co z x ≠ 0 := fun h ↦ by
        rw [co_mul_inv, Finsupp.sub_apply, h] at hx
        have h3 : co g x ≠ 0 := fun h' ↦ hx (by rw [h', sub_zero])
        exact h3 ((h1 x (Finsupp.mem_support_iff.2 h3)).symm.trans h)
      by_contra hne
      obtain ⟨p, hp⟩ : ∃ p, co (z * g⁻¹) p ≠ 0 := by
        by_contra! h
        refine hne (co_injective (Finsupp.ext fun p ↦ ?_))
        have := h p
        rwa [co_mul_inv, Finsupp.sub_apply, sub_eq_zero] at this
      have h3 := hz2 p
      rw [← toAdd_div, ← map_div, div_eq_mul_inv, hom_eq_of_support (hH p) _ p fun x hx hxp ↦
        max_eq_left (sub_nonpos.2 (hzs x p (h2 x hx) (h2 p hp) hxp)), dist_self, sub_zero,
        max_eq_right hδ.le, abs_mul, abs_of_pos hδ] at h3
      have h4 : (1 : ℝ) ≤ |(co (z * g⁻¹) p : ℝ)| := by
        exact_mod_cast Int.one_le_abs hp
      nlinarith

end TopologyByExample.OpenProblems.Resolved.SigmaDiscrete
