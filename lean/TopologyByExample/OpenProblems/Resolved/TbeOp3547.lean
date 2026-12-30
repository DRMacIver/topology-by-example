/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# Analyticity and linear surjections of pointwise function spaces

Let `X` and `Y` be Tychonoff spaces, with `X` a continuous image of the irrationals, and let
`T : C_p(X) → C_p(Y)` be a continuous linear surjection. If `Y` is nonempty then `Y` is a
continuous image of the irrationals. This answers TBE-OP-3547 positively.

The map sending `y` to the functional `f ↦ (T f) y` embeds `Y` in the product `ℝ^(C(X))`, and its
values lie in the set of finite linear combinations of point evaluations, which is analytic. A
Lindelöf argument shows that the image of `Y` is closed in the product: if `p` were a limit point
outside it, countably many coordinates would separate `p` from the image, giving a positive
function on `Y` which vanishes at `p` in the limit, and a preimage under `T` of its reciprocal
yields a contradiction. A closed subset of the parameter space of the linear combinations is
analytic, hence so is `Y`.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology TopologicalSpace MeasureTheory
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpVol4

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3547

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous linear functional on `C_p(X)` is a finite combination of point evaluations. -/
private theorem exists_combination [T35Space X] (L : C(X, ℝ) →ₗ[ℝ] ℝ)
    (hL : Continuous fun f : CpSpace X ↦ L ⟨f.val, f.property⟩) :
    ∃ (I : Finset X) (c : X → ℝ), ∀ f : C(X, ℝ), L f = ∑ x ∈ I, c x * f x := by
  classical
  let z : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩
  have hopen : IsOpen ((fun f : CpSpace X ↦ L ⟨f.val, f.property⟩) ⁻¹' Ioo (-1) 1) :=
    isOpen_Ioo.preimage hL
  obtain ⟨O, hO, hOeq⟩ := isOpen_induced_iff.mp hopen
  have hOiff : ∀ f : CpSpace X, f.val ∈ O ↔ L ⟨f.val, f.property⟩ ∈ Ioo (-1 : ℝ) 1 :=
    fun f ↦ Set.ext_iff.mp hOeq f
  have hz : z.val ∈ O := by
    refine (hOiff z).mpr ?_
    have : (⟨z.val, z.property⟩ : C(X, ℝ)) = 0 := rfl
    simp [this]
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hO _ hz
  have hvanish : ∀ f : C(X, ℝ), (∀ x ∈ I, f x = 0) → L f = 0 := by
    intro f hf
    by_contra hne
    let t : ℝ := 2 / L f
    have hmem : ⇑(t • f) ∈ O := by
      apply hsub
      intro x hx
      have h0 : (t • f) x = 0 := by simp [hf x hx]
      change (t • f) x ∈ u x
      rw [h0]
      exact (hu x hx).2
    have h2 : L (t • f) ∈ Ioo (-1 : ℝ) 1 := (hOiff ⟨⇑(t • f), (t • f).continuous⟩).mp hmem
    have h3 : L (t • f) = 2 := by
      rw [map_smul, smul_eq_mul]
      exact div_mul_cancel₀ 2 hne
    rw [h3] at h2
    exact absurd h2.2 (by norm_num)
  have hbump : ∀ x : X, ∃ b : C(X, ℝ), b x = 1 ∧ ∀ x' ∈ I, x' ≠ x → b x' = 0 := by
    intro x
    have hK : IsClosed ((I.erase x : Finset X) : Set X) := (I.erase x).finite_toSet.isClosed
    have hx : x ∉ ((I.erase x : Finset X) : Set X) := by simp
    obtain ⟨b, hb, hbx, hbK⟩ :=
      CompletelyRegularSpace.completely_regular x _ hK hx
    refine ⟨⟨fun a ↦ 1 - (b a : ℝ), by fun_prop⟩, by simp [hbx], fun x' hx' hne ↦ ?_⟩
    have : b x' = 1 := hbK (by simp [hx', hne])
    simp [this]
  choose b hb1 hb0 using hbump
  refine ⟨I, fun x ↦ L (b x), fun f ↦ ?_⟩
  have h0 : L (f - ∑ x ∈ I, f x • b x) = 0 := by
    apply hvanish
    intro x' hx'
    have hs : ∑ x ∈ I, f x * b x x' = f x' := by
      rw [Finset.sum_eq_single x']
      · rw [hb1, mul_one]
      · intro x _ hne
        rw [hb0 x x' hx' hne.symm, mul_zero]
      · exact fun h ↦ absurd hx' h
    simp [hs]
  rw [map_sub, sub_eq_zero] at h0
  rw [h0, map_sum]
  refine Finset.sum_congr rfl fun x _ ↦ ?_
  rw [map_smul, smul_eq_mul, mul_comm]

/-- A continuous linear surjection `C_p(X) → C_p(Y)` onto the function space of a nonempty
Tychonoff space transfers analyticity from `X` to `Y`. -/
private theorem analytic_of_surjective [T35Space X] [T35Space Y] [Nonempty Y]
    (g : (ℕ → ℕ) → X) (hg : Continuous g) (hgs : Surjective g)
    (φ : CpSpace X → CpSpace Y) (hφ : Continuous φ) (hφs : Surjective φ)
    (hlin : IsLinearCpMap φ) :
    ∃ k : (ℕ → ℕ) → Y, Continuous k ∧ Surjective k := by
  classical
  let e : Y → CpSpace X → ℝ := fun y f ↦ (φ f).val y
  have he : Continuous e :=
    continuous_pi fun f ↦ (φ f).property
  have hsep : ∀ (y : Y) (U : Set Y), IsOpen U → y ∈ U →
      ∃ f : CpSpace X, e y f = 1 ∧ ∀ y' ∉ U, e y' f = 0 := by
    intro y U hU hy
    obtain ⟨b, hb, hby, hbU⟩ :=
      CompletelyRegularSpace.completely_regular y Uᶜ hU.isClosed_compl (by simpa using hy)
    obtain ⟨f, hf⟩ := hφs ⟨fun a ↦ 1 - (b a : ℝ), by fun_prop⟩
    refine ⟨f, ?_, fun y' hy' ↦ ?_⟩
    · change (φ f).val y = 1
      rw [hf]
      change 1 - (b y : ℝ) = 1
      simp [hby]
    · change (φ f).val y' = 0
      rw [hf]
      change 1 - (b y' : ℝ) = 0
      have : b y' = 1 := hbU hy'
      simp [this]
  have heinj : Injective e := by
    intro y y' h
    by_contra hne
    obtain ⟨f, h1, h0⟩ := hsep y {y'}ᶜ isOpen_compl_singleton hne
    have := h0 y' (by simp)
    rw [← h, h1] at this
    exact one_ne_zero this
  have heind : IsInducing e := by
    rw [isInducing_iff_nhds]
    intro y
    refine le_antisymm (he.tendsto y).le_comap fun U hU ↦ ?_
    obtain ⟨V, hVU, hV, hyV⟩ := mem_nhds_iff.mp hU
    obtain ⟨f, h1, h0⟩ := hsep y V hV hyV
    refine ⟨{q | q f ≠ 0}, ?_, fun y' hy' ↦ hVU ?_⟩
    · refine (isOpen_ne_fun (continuous_apply f) continuous_const).mem_nhds ?_
      change e y f ≠ 0
      rw [h1]
      exact one_ne_zero
    · by_contra h
      exact hy' (h0 y' h)
  -- the parameter space of finite linear combinations of point evaluations
  let W := Σ n : ℕ, (Fin n → ℕ → ℕ) × (Fin n → ℝ)
  let Ψ : W → CpSpace X → ℝ := fun w f ↦ ∑ i, w.2.2 i * f.val (g (w.2.1 i))
  have hΨ : Continuous Ψ := by
    refine continuous_sigma fun n ↦ continuous_pi fun f ↦ ?_
    change Continuous fun a : (Fin n → ℕ → ℕ) × (Fin n → ℝ) ↦ ∑ i, a.2 i * f.val (g (a.1 i))
    have hf : Continuous f.val := f.property
    fun_prop
  have heΨ : range e ⊆ range Ψ := by
    rintro _ ⟨y, rfl⟩
    let L : C(X, ℝ) →ₗ[ℝ] ℝ :=
      { toFun := fun f ↦ (φ ⟨f, f.continuous⟩).val y
        map_add' := fun a b ↦ hlin.1 ⟨a, a.continuous⟩ ⟨b, b.continuous⟩ y
        map_smul' := fun c a ↦ hlin.2 c ⟨a, a.continuous⟩ y }
    have hL : Continuous fun f : CpSpace X ↦ L ⟨f.val, f.property⟩ :=
      (continuous_apply y).comp (continuous_subtypeVal.comp hφ)
    obtain ⟨I, c, hc⟩ := exists_combination L hL
    choose a ha using hgs
    refine ⟨⟨I.card, fun i ↦ a (I.equivFin.symm i), fun i ↦ c (I.equivFin.symm i)⟩, ?_⟩
    funext f
    have h1 : e y f = ∑ x ∈ I, c x * f.val x := hc ⟨f.val, f.property⟩
    rw [h1, ← Finset.sum_coe_sort I]
    change ∑ i : Fin I.card, c (I.equivFin.symm i) * f.val (g (a (I.equivFin.symm i))) = _
    simp only [ha]
    exact I.equivFin.symm.sum_comp fun x : I ↦ c x * f.val x
  have hclosed : IsClosed (range e) := by
    refine isClosed_of_closure_subset fun p hp ↦ ?_
    by_contra hpe
    let V : CpSpace X → Set W := fun f ↦ {w | Ψ w f ≠ p f}
    have hV : ∀ f, IsOpen (V f) := fun f ↦
      isOpen_ne_fun ((continuous_apply f).comp hΨ) continuous_const
    obtain ⟨T, hT, hTV⟩ := isOpen_iUnion_countable V hV
    have hcover : ∀ y : Y, ∃ f ∈ T, e y f ≠ p f := by
      intro y
      obtain ⟨w, hw⟩ := heΨ (mem_range_self y)
      have hne : ∃ f, e y f ≠ p f := by
        by_contra h
        push Not at h
        exact hpe ⟨y, funext h⟩
      obtain ⟨f, hf⟩ := hne
      have : w ∈ ⋃ f, V f := mem_iUnion.mpr ⟨f, by simpa [V, hw] using hf⟩
      rw [← hTV] at this
      obtain ⟨f', hf', hw'⟩ := mem_iUnion₂.mp this
      exact ⟨f', hf', by simpa [V, hw] using hw'⟩
    have hTne : T.Nonempty := by
      obtain ⟨f, hf, -⟩ := hcover (Classical.arbitrary Y)
      exact ⟨f, hf⟩
    obtain ⟨s, hs⟩ := hT.exists_eq_range hTne
    let H : (CpSpace X → ℝ) → ℝ := fun q ↦ ∑' n, (1 / 2 : ℝ) ^ n * min 1 |q (s n) - p (s n)|
    have hterm : ∀ (q : CpSpace X → ℝ) (n : ℕ),
        0 ≤ (1 / 2 : ℝ) ^ n * min 1 |q (s n) - p (s n)| :=
      fun q n ↦ mul_nonneg (by positivity) (le_min zero_le_one (abs_nonneg _))
    have hbound : ∀ (q : CpSpace X → ℝ) (n : ℕ),
        (1 / 2 : ℝ) ^ n * min 1 |q (s n) - p (s n)| ≤ (1 / 2 : ℝ) ^ n :=
      fun q n ↦ mul_le_of_le_one_right (by positivity) (min_le_left _ _)
    have hsum : ∀ q : CpSpace X → ℝ,
        Summable fun n ↦ (1 / 2 : ℝ) ^ n * min 1 |q (s n) - p (s n)| :=
      fun q ↦ Summable.of_nonneg_of_le (hterm q) (hbound q) summable_geometric_two
    have hH : Continuous H := by
      refine continuous_tsum (fun n ↦ ?_) summable_geometric_two fun n q ↦ ?_
      · fun_prop
      · rw [Real.norm_of_nonneg (hterm q n)]
        exact hbound q n
    have hHp : H p = 0 := by simp [H]
    have hHpos : ∀ y : Y, 0 < H (e y) := by
      intro y
      obtain ⟨f, hf, hne⟩ := hcover y
      rw [hs] at hf
      obtain ⟨n, rfl⟩ := hf
      refine (hsum (e y)).tsum_pos (hterm (e y)) n (mul_pos (by positivity) ?_)
      exact lt_min one_pos (abs_pos.mpr (sub_ne_zero.mpr hne))
    obtain ⟨f, hf⟩ := hφs ⟨fun y ↦ (H (e y))⁻¹,
      (hH.comp he).inv₀ fun y ↦ (hHpos y).ne'⟩
    have hone : range e ⊆ {q | q f * H q = 1} := by
      rintro _ ⟨y, rfl⟩
      have : e y f = (H (e y))⁻¹ := by
        change (φ f).val y = _
        rw [hf]
      change e y f * H (e y) = 1
      rw [this, inv_mul_cancel₀ (hHpos y).ne']
    have hcl : IsClosed {q : CpSpace X → ℝ | q f * H q = 1} :=
      isClosed_eq ((continuous_apply f).mul hH) continuous_const
    have := closure_minimal hone hcl hp
    change p f * H p = 1 at this
    rw [hHp, mul_zero] at this
    exact zero_ne_one this
  have han : AnalyticSet (range e) := by
    have h1 : AnalyticSet (Ψ ⁻¹' range e) := (hclosed.preimage hΨ).analyticSet
    have h2 := h1.image_of_continuous hΨ
    rwa [image_preimage_eq_of_subset heΨ] at h2
  obtain ⟨Z, _, _, h, hh, hhr⟩ := analyticSet_iff_exists_polishSpace_range.mp han
  have : Nonempty Z := by
    obtain ⟨a, -⟩ : e (Classical.arbitrary Y) ∈ range h := hhr ▸ mem_range_self _
    exact ⟨a⟩
  obtain ⟨b, hb, hbs⟩ := PolishSpace.exists_nat_nat_continuous_surjective Z
  replace hhr : range (h ∘ b) = range e := by rw [hbs.range_comp, hhr]
  replace hh : Continuous (h ∘ b) := hh.comp hb
  generalize h ∘ b = h at hh hhr
  have hmem : ∀ a, h a ∈ range e := fun a ↦ hhr ▸ mem_range_self a
  choose k hk using hmem
  refine ⟨k, heind.continuous_iff.mpr ?_, fun y ↦ ?_⟩
  · have : e ∘ k = h := funext hk
    rwa [this]
  · have : e y ∈ range h := hhr ▸ mem_range_self y
    obtain ⟨a, ha⟩ := this
    exact ⟨a, heinj ((hk a).trans ha)⟩

/-- Open Problem 4.5.5 of Tkachuk's fourth volume has a positive answer. -/
theorem proved : LinearBiCondensationCpPreservesAnalytic := by
  intro X Y _ _ hX hY hAn hXY _
  obtain ⟨_, g, hg, hgs⟩ := hAn
  obtain ⟨φ, hφ, hφb, hlin⟩ := hXY
  have : Nonempty Y := by
    by_contra h
    rw [not_nonempty_iff] at h
    have h01 : (⟨fun _ ↦ 0, continuous_const⟩ : CpSpace X) = ⟨fun _ ↦ 1, continuous_const⟩ :=
      hφb.1 (Subtype.ext (funext fun y ↦ h.elim y))
    exact zero_ne_one (congrFun (congrArg Subtype.val h01) (g 0))
  exact ⟨hY, analytic_of_surjective g hg hgs φ hφ hφb.2 hlin⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp3547
