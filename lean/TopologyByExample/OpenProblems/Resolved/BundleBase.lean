/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# The product of two one-point compactifications without its corner

For a discrete space `D` let `Punctured D` be the product of the one-point compactifications of
`D` and of the natural numbers without the point `(∞, ∞)`. For every continuous real function on
this space, all but countably many of the vertical lines carry the same sequence of values as
the line over `∞`. We deduce that the space is strongly zero-dimensional.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Bundle

variable (D : Type) [TopologicalSpace D] [DiscreteTopology D]

/-- The product of two one-point compactifications without its corner. -/
abbrev Punctured : Type :=
  {x : OnePoint D × OnePoint ℕ // ¬ (x.1 = OnePoint.infty ∧ x.2 = OnePoint.infty)}

variable {D}

/-- The points of the vertical line over a point of `D`. -/
def vert (d : D) (m : OnePoint ℕ) : Punctured D := ⟨(d, m), fun h ↦ OnePoint.coe_ne_infty _ h.1⟩

/-- The points of the horizontal line of finite height. -/
def horiz (n : ℕ) (k : OnePoint D) : Punctured D := ⟨(k, n), fun h ↦ OnePoint.coe_ne_infty _ h.2⟩

omit [TopologicalSpace D] [DiscreteTopology D] in
theorem horiz_coe (n : ℕ) (d : D) : horiz n (d : OnePoint D) = vert d (n : OnePoint ℕ) := rfl

omit [TopologicalSpace D] [DiscreteTopology D] in
/-- Every point lies on a vertical line or has the form `(∞, n)`. -/
theorem punctured_cases (x : Punctured D) : (∃ n, x = horiz n OnePoint.infty) ∨
    (∃ d, x = vert d OnePoint.infty) ∨ ∃ (d : D) (n : ℕ), x = vert d (n : OnePoint ℕ) := by
  obtain ⟨⟨k, m⟩, hx⟩ := x
  induction k using OnePoint.rec with
  | infty =>
    induction m using OnePoint.rec with
    | infty => exact (hx ⟨rfl, rfl⟩).elim
    | coe n => exact Or.inl ⟨n, rfl⟩
  | coe d =>
    induction m using OnePoint.rec with
    | infty => exact Or.inr (Or.inl ⟨d, rfl⟩)
    | coe n => exact Or.inr (Or.inr ⟨d, n, rfl⟩)

theorem isOpenEmbedding_vert (d : D) : IsOpenEmbedding (vert d) := by
  refine .of_continuous_injective_isOpenMap (by unfold vert; fun_prop)
    (fun a b h ↦ congrArg (fun x : Punctured D ↦ x.val.2) h) fun O hO ↦ ?_
  have hd : IsOpen ({(d : OnePoint D)} : Set (OnePoint D)) := by
    rw [← image_singleton]
    exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)
  convert (hd.prod hO).preimage continuous_subtypeVal using 1
  ext ⟨⟨k, m⟩, hx⟩
  constructor
  · rintro ⟨m', hm', h⟩
    cases h
    exact ⟨rfl, hm'⟩
  · rintro ⟨rfl, hm⟩
    exact ⟨m, hm, rfl⟩

omit [DiscreteTopology D] in
theorem isOpenEmbedding_horiz (n : ℕ) : IsOpenEmbedding (horiz (D := D) n) := by
  refine .of_continuous_injective_isOpenMap (by unfold horiz; fun_prop)
    (fun a b h ↦ congrArg (fun x : Punctured D ↦ x.val.1) h) fun O hO ↦ ?_
  have hd : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    rw [← image_singleton]
    exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)
  convert (hO.prod hd).preimage continuous_subtypeVal using 1
  ext ⟨⟨k, m⟩, hx⟩
  constructor
  · rintro ⟨m', hm', h⟩
    cases h
    exact ⟨hm', rfl⟩
  · rintro ⟨hk, rfl⟩
    exact ⟨k, hk, rfl⟩

theorem eventually_infty {E : Type} [TopologicalSpace E] [DiscreteTopology E]
    {p : OnePoint E → Prop} :
    (∀ᶠ x in 𝓝 OnePoint.infty, p x) ↔ p OnePoint.infty ∧ ∀ᶠ e : E in cofinite, p e := by
  rw [OnePoint.nhds_infty_eq, eventually_sup, eventually_map, coclosedCompact_eq_cocompact,
    cocompact_eq_cofinite, eventually_pure, and_comm]

theorem eventually_vert_infty {d : D} {p : Punctured D → Prop} :
    (∀ᶠ x in 𝓝 (vert d OnePoint.infty), p x) ↔
      p (vert d OnePoint.infty) ∧ ∀ᶠ n : ℕ in atTop, p (vert d (n : OnePoint ℕ)) := by
  rw [← (isOpenEmbedding_vert d).map_nhds_eq, eventually_map, eventually_infty,
    Nat.cofinite_eq_atTop]

theorem eventually_horiz_infty {n : ℕ} {p : Punctured D → Prop} :
    (∀ᶠ x in 𝓝 (horiz n OnePoint.infty), p x) ↔
      p (horiz n OnePoint.infty) ∧ ∀ᶠ d : D in cofinite, p (vert d (n : OnePoint ℕ)) := by
  rw [← (isOpenEmbedding_horiz n).map_nhds_eq, eventually_map, eventually_infty]
  rfl

theorem nhds_vert (d : D) (n : ℕ) : 𝓝 (vert d (n : OnePoint ℕ)) = pure (vert d n) := by
  rw [← (isOpenEmbedding_vert d).map_nhds_eq, OnePoint.nhds_coe_eq, nhds_discrete, map_pure,
    map_pure]

/-- All but countably many vertical lines carry the same values as the line over `∞`. -/
theorem countable_setOf_ne (f : Punctured D → ℝ) (hf : Continuous f) (n : ℕ) :
    {d : D | f (vert d (n : OnePoint ℕ)) ≠ f (horiz n OnePoint.infty)}.Countable := by
  have h : Tendsto (fun d : D ↦ f (vert d (n : OnePoint ℕ))) cofinite
      (𝓝 (f (horiz n OnePoint.infty))) := by
    intro s hs
    exact (eventually_horiz_infty.1 (hf.continuousAt hs)).2
  refine Countable.mono ?_ h.countable_compl_preimage_ker
  intro d hd hd'
  exact hd (by simpa [ker_nhds] using hd')

/-- The space is strongly zero-dimensional. -/
theorem stronglyZeroDimensional (hD : Uncountable D) : StronglyZeroDimensional (Punctured D) := by
  classical
  intro k f hf
  have hcov : ∀ x, ∃ i, f i x ≠ 0 := fun x ↦ mem_iUnion.1 (hf ▸ mem_univ x)
  choose c hc using hcov
  let C : Set D := ⋃ (i : Fin k) (n : ℕ),
    {d | f i (vert d (n : OnePoint ℕ)) ≠ f i (horiz n OnePoint.infty)}
  have hC : C.Countable := countable_iUnion fun i ↦ countable_iUnion fun n ↦
    countable_setOf_ne _ (f i).continuous n
  have hCe : ∀ d ∉ C, ∀ i (n : ℕ),
      f i (vert d (n : OnePoint ℕ)) = f i (horiz n OnePoint.infty) := by
    intro d hd i n
    by_contra h
    exact hd (mem_iUnion₂.2 ⟨i, n, h⟩)
  obtain ⟨d₀, hd₀⟩ := (ne_univ_iff_exists_notMem C).1 fun h ↦ not_countable_univ (h ▸ hC)
  obtain ⟨e, he⟩ := countable_iff_exists_injOn.1 hC
  let i₀ := c (vert d₀ OnePoint.infty)
  have hev : ∀ (i : Fin k) (d : D), f i (vert d OnePoint.infty) ≠ 0 →
      ∀ᶠ n : ℕ in atTop, f i (vert d (n : OnePoint ℕ)) ≠ 0 := fun i d h ↦
    (eventually_vert_infty.1 ((f i).continuous.continuousAt.eventually_ne h)).2
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hev i₀ d₀ (hc _))
  have hlim : ∀ d ∉ C, f i₀ (vert d OnePoint.infty) ≠ 0 := by
    intro d hd
    have ht : ∀ d, Tendsto (fun n : ℕ ↦ f i₀ (vert d (n : OnePoint ℕ))) atTop
        (𝓝 (f i₀ (vert d OnePoint.infty))) := fun d s hs ↦
      (eventually_vert_infty.1 ((f i₀).continuous.continuousAt hs)).2
    have h : (fun n : ℕ ↦ f i₀ (vert d (n : OnePoint ℕ))) =
        fun n : ℕ ↦ f i₀ (vert d₀ (n : OnePoint ℕ)) :=
      funext fun n ↦ (hCe d hd _ n).trans (hCe d₀ hd₀ _ n).symm
    rw [tendsto_nhds_unique ((ht d).congr (congrFun h)) (ht d₀)]
    exact hc _
  let a : ℕ → Fin k := fun n ↦ if N ≤ n then i₀ else c (horiz n OnePoint.infty)
  let b : D → Fin k := fun d ↦
    if f i₀ (vert d OnePoint.infty) ≠ 0 then i₀ else c (vert d OnePoint.infty)
  have ha : ∀ n, f (a n) (horiz n OnePoint.infty) ≠ 0 := by
    intro n
    by_cases h : N ≤ n
    · simp only [a, h, ite_true]
      rw [← hCe d₀ hd₀]
      exact hN n h
    · simp only [a, h, ite_false]
      exact hc _
  have hb : ∀ d, f (b d) (vert d OnePoint.infty) ≠ 0 := by
    intro d
    by_cases h : f i₀ (vert d OnePoint.infty) ≠ 0
    · simp only [b, h, ite_true, ne_eq, not_false_eq_true]
    · simp only [b, h, ite_false]
      exact hc _
  let χ : Punctured D → Fin k := fun x ↦ x.val.1.elim (x.val.2.elim i₀ a) fun d ↦
    x.val.2.elim (b d) fun n ↦
      if f (a n) x ≠ 0 ∧ (d ∈ C → n < e d) then a n else if f (b d) x ≠ 0 then b d else c x
  have χ₁ : ∀ n, χ (horiz n OnePoint.infty) = a n := fun n ↦ rfl
  have χ₂ : ∀ d, χ (vert d OnePoint.infty) = b d := fun d ↦ rfl
  have χ₃ : ∀ d (n : ℕ), χ (vert d (n : OnePoint ℕ)) =
      if f (a n) (vert d (n : OnePoint ℕ)) ≠ 0 ∧ (d ∈ C → n < e d) then a n
      else if f (b d) (vert d (n : OnePoint ℕ)) ≠ 0 then b d else c (vert d (n : OnePoint ℕ)) :=
    fun d n ↦ rfl
  have hχ : ∀ x, f (χ x) x ≠ 0 := by
    intro x
    rcases punctured_cases x with ⟨n, rfl⟩ | ⟨d, rfl⟩ | ⟨d, n, rfl⟩
    · exact χ₁ n ▸ ha n
    · exact χ₂ d ▸ hb d
    · rw [χ₃]
      split_ifs with h h'
      exacts [h.1, h', hc _]
  have hloc : IsLocallyConstant χ := by
    refine (IsLocallyConstant.iff_eventually_eq χ).2 fun x ↦ ?_
    rcases punctured_cases x with ⟨n, rfl⟩ | ⟨d, rfl⟩ | ⟨d, n, rfl⟩
    · refine eventually_horiz_infty.2 ⟨rfl, ?_⟩
      have h1 := (eventually_horiz_infty.1
        ((f (a n)).continuous.continuousAt.eventually_ne (ha n))).2
      have h2 : ∀ᶠ d : D in cofinite, d ∈ C → n < e d := by
        have hfin : {d | d ∈ C ∧ e d ≤ n}.Finite :=
          Finite.of_finite_image ((finite_Iic n).subset (image_subset_iff.2 fun d hd ↦ hd.2))
            (he.mono fun d hd ↦ hd.1)
        filter_upwards [hfin.compl_mem_cofinite] with d hd hdC
        exact not_le.1 fun h ↦ hd ⟨hdC, h⟩
      filter_upwards [h1, h2] with d hd hd'
      rw [χ₃, χ₁, ite_eq_left ⟨hd, hd'⟩]
    · refine eventually_vert_infty.2 ⟨rfl, ?_⟩
      by_cases hd : d ∈ C
      · filter_upwards [hev _ _ (hb d), eventually_ge_atTop (e d)] with n hn hn'
        rw [χ₃, χ₂, ite_eq_right fun h ↦ hn'.not_gt (h.2 hd), ite_eq_left hn]
      · filter_upwards [eventually_ge_atTop N] with n hn
        have h1 : a n = i₀ := ite_eq_left hn
        have h2 : b d = i₀ := ite_eq_left (hlim d hd)
        rw [χ₃, χ₂, h1, h2, ite_eq_left]
        refine ⟨?_, fun h ↦ (hd h).elim⟩
        rw [hCe d hd, ← hCe d₀ hd₀]
        exact hN n hn
    · rw [nhds_vert]
      exact rfl
  refine ⟨k, fun i ↦ χ ⁻¹' {i}, fun i ↦ ⟨hloc.isClopen_fiber i, i, ?_⟩, ?_⟩
  · rintro x rfl
    exact hχ x
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨χ x, rfl⟩

/-- The sections of a clopen subset of a product with a compact space are locally constant. -/
theorem eventually_section {A F : Type} [TopologicalSpace A] [TopologicalSpace F] [CompactSpace F]
    {G : Set (A × F)} (hG : IsClopen G) (a : A) :
    ∀ᶠ a' in 𝓝 a, ∀ z, (a', z) ∈ G ↔ (a, z) ∈ G := by
  have hloc : ∀ x, ∀ᶠ y in 𝓝 x, (y ∈ G ↔ x ∈ G) := fun x ↦ by
    by_cases hx : x ∈ G
    · filter_upwards [hG.2.mem_nhds hx] with y hy
      simp [hx, hy]
    · filter_upwards [hG.1.isOpen_compl.mem_nhds hx] with y hy
      simp only [hx, iff_false]
      exact hy
  have h := isCompact_univ.eventually_forall_of_forall_eventually (x₀ := a)
    (P := fun a' z ↦ (a', z) ∈ G ↔ (a, z) ∈ G) (K := univ) fun z _ ↦ by
      have h1 := hloc (a, z)
      have h2 : ∀ᶠ p : A × F in 𝓝 (a, z), ((a, p.2) ∈ G ↔ (a, z) ∈ G) :=
        ((show Continuous fun p : A × F ↦ (a, p.2) by fun_prop).tendsto (a, z)).eventually
          (hloc (a, z))
      filter_upwards [h1, h2] with p hp hp'
      exact hp.trans hp'.symm
  exact h.mono fun a' h z ↦ h z (mem_univ z)

end TopologyByExample.OpenProblems.Resolved.Bundle
