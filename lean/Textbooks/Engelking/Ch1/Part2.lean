/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch1
import Engelking.Ch1.Part1

/-!
# `Engelking.Ch1.Part2` (part 2 of 3)

This module consolidates 48 items of the library, each in its own section, in dependency order:

* `Engelking.Ch1.S1_4.I1_4_17`
* `Engelking.Ch1.S1_4.I1_4_18`
* `Engelking.Ch1.S1_4.I1_4_19`
* `Engelking.Ch1.S1_4.I1_4_2`
* `Engelking.Ch1.S1_4.I1_4_20`
* `Engelking.Ch1.S1_4.I1_4_3`
* `Engelking.Ch1.S1_4.I1_4_4`
* `Engelking.Ch1.S1_4.I1_4_5`
* `Engelking.Ch1.S1_4.I1_4_6`
* `Engelking.Ch1.S1_4.I1_4_7`: Engelking 1.4.7: uniform limits of continuous functions
* `Engelking.Ch1.S1_4.I1_4_8`
* `Engelking.Ch1.S1_4.I1_4_9`
* `Engelking.Ch1.S1_4.I1_4_D_F_sigma_preimage`
* `Engelking.Ch1.S1_4.I1_4_D_composition_continuous`
* `Engelking.Ch1.S1_4.I1_4_D_abs_of_continuous_function`
* `Engelking.Ch1.S1_4.I1_4_D_arithmetic_of_continuous_functions`
* `Engelking.Ch1.S1_4.I1_4_D_composition_closed_open`
* `Engelking.Ch1.S1_4.I1_4_D_continuous_iff_at_each_point`
* `Engelking.Ch1.S1_4.I1_4_D_homeomorphic_is_equivalence`
* `Engelking.Ch1.S1_4.I1_4_D_invariant_inverse_invariant_relations`
* `Engelking.Ch1.S1_4.I1_4_D_topological_property`
* `Engelking.Ch1.S1_4.I1_4_D_open_set_properties_topological`
* `Engelking.Ch1.S1_4.I1_4_D_real_valued_continuity_criterion`
* `Engelking.Ch1.S1_4.I1_4_D_topological_classes_invariant`
* `Engelking.Ch1.S1_5.I1_5_1`
* `Engelking.Ch1.S1_5.I1_5_10`
* `Engelking.Ch1.S1_5.I1_5_11`
* `Engelking.Ch1.S1_5.I1_5_12`
* `Engelking.Ch1.S1_5.I1_5_13`
* `Engelking.Ch1.S1_5.I1_5_14`
* `Engelking.Ch1.S1_5.I1_5_15`
* `Engelking.Ch1.S1_5.I1_5_16`
* `Engelking.Ch1.S1_5.I1_5_17`
* `Engelking.Ch1.S1_5.I1_5_18`
* `Engelking.Ch1.S1_5.I1_5_19`
* `Engelking.Ch1.S1_5.I1_5_2`
* `Engelking.Ch1.S1_5.I1_5_20`
* `Engelking.Ch1.S1_5.I1_5_21`
* `Engelking.Ch1.S1_5.I1_5_22`
* `Engelking.Ch1.S1_5.I1_5_3`
* `Engelking.Ch1.S1_5.I1_5_4`
* `Engelking.Ch1.S1_5.I1_5_5`
* `Engelking.Ch1.S1_5.I1_5_6`
* `Engelking.Ch1.S1_5.I1_5_7`
* `Engelking.Ch1.S1_5.I1_5_8`
* `Engelking.Ch1.S1_5.I1_5_9`
* `Engelking.Ch1.S1_5.I1_5_D_A_not_perfectly_normal`
* `Engelking.Ch1.S1_5.I1_5_D_T1_closed_points`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I1_4_17

open Set Topology
namespace Engelking

universe u

/-! Helpers for the space `Y` of Example 1.4.17. -/

theorem example1417Map_of_mem {x : ℝ} (h : x ∈ posIntegers) : example1417Map x = none := by
  exact dite_eq_left h

theorem example1417Map_of_not_mem {x : ℝ} (h : x ∉ posIntegers) :
    example1417Map x = some ⟨x, h⟩ := by
  exact dite_eq_right h

theorem isClosed_posIntegers : IsClosed posIntegers := by
  have : posIntegers = (Nat.cast : ℕ → ℝ) '' {n | 0 < n} := by
    ext x
    simp only [posIntegers, mem_ofPred_eq, mem_image]
    constructor
    · rintro ⟨n, hn, rfl⟩
      exact ⟨n, hn, rfl⟩
    · rintro ⟨n, hn, rfl⟩
      exact ⟨n, hn, rfl⟩
  rw [this]
  exact Nat.isClosedEmbedding_coe_real.isClosedMap _ (isClosed_discrete _)

/-- Engelking 1.4.17. The map `f : ℝ → Y` from the real line onto the space `Y` of the example
is a closed mapping. -/
theorem example1417Map_isClosedMapping : IsClosedMapping example1417Map := by
  refine ⟨continuous_coinduced_rng, fun A hA => ?_⟩
  rw [isClosed_example1417_iff]
  by_cases hAN : ∃ a ∈ A, a ∈ posIntegers
  · obtain ⟨a0, ha0A, ha0N⟩ := hAN
    have hpre : example1417Map ⁻¹' (example1417Map '' A) = A ∪ posIntegers := by
      ext x
      constructor
      · intro hx
        obtain ⟨a, haA, hfa⟩ := hx
        by_cases hxN : x ∈ posIntegers
        · exact Or.inr hxN
        · left
          by_cases haN : a ∈ posIntegers
          · rw [example1417Map_of_mem haN, example1417Map_of_not_mem hxN] at hfa
            simp at hfa
          · rw [example1417Map_of_not_mem haN, example1417Map_of_not_mem hxN] at hfa
            have hax : a = x := congrArg Subtype.val (Option.some.inj hfa)
            subst hax
            exact haA
      · rintro (hxA | hxN)
        · exact ⟨x, hxA, rfl⟩
        · exact ⟨a0, ha0A, by rw [example1417Map_of_mem hxN, example1417Map_of_mem ha0N]⟩
    rw [hpre]
    exact hA.union isClosed_posIntegers
  · push Not at hAN
    have hpre : example1417Map ⁻¹' (example1417Map '' A) = A := by
      ext x
      constructor
      · intro hx
        obtain ⟨a, haA, hfa⟩ := hx
        by_cases hxN : x ∈ posIntegers
        · exfalso
          rw [example1417Map_of_not_mem (hAN a haA), example1417Map_of_mem hxN] at hfa
          simp at hfa
        · rw [example1417Map_of_not_mem (hAN a haA), example1417Map_of_not_mem hxN] at hfa
          have hax : a = x := congrArg Subtype.val (Option.some.inj hfa)
          subst hax
          exact haA
      · intro hxA
        exact ⟨x, hxA, rfl⟩
    rw [hpre]
    exact hA

/-- Engelking 1.4.17. The neighbourhoods of the point `y₀` in `Y` are exactly the sets
`(U \ N) ∪ {y₀}` with `U` open in `ℝ` and `N ⊆ U`. -/
theorem isNbhd_y0_example1417_iff (y₀ : Example1417Space) (hy₀ : y₀ = none)
    (V : Set Example1417Space) :
    IsNbhd y₀ V ↔
      ∃ U : Set ℝ, IsOpen U ∧ posIntegers ⊆ U ∧
        V = {y : Example1417Space | y = y₀ ∨
          ∃ (x : ℝ) (h : x ∉ posIntegers), x ∈ U ∧ y = some ⟨x, h⟩} := by
  subst hy₀
  constructor
  · rintro ⟨hVo, hy0⟩
    refine ⟨example1417Map ⁻¹' V, isOpen_coinduced.1 hVo, ?_, ?_⟩
    · intro n hn
      show example1417Map n ∈ V
      rw [example1417Map_of_mem hn]
      exact hy0
    · ext y
      constructor
      · intro hy
        cases y with
        | none => exact Or.inl rfl
        | some z =>
          right
          obtain ⟨x, h⟩ := z
          refine ⟨x, h, ?_, rfl⟩
          show example1417Map x ∈ V
          rw [example1417Map_of_not_mem h]
          exact hy
      · rintro (rfl | ⟨x, h, hxU, rfl⟩)
        · exact hy0
        · have hx : example1417Map x ∈ V := hxU
          rw [example1417Map_of_not_mem h] at hx
          exact hx
  · rintro ⟨U, hU, hNU, rfl⟩
    refine ⟨?_, Or.inl rfl⟩
    have hpre : example1417Map ⁻¹'
        {y : Example1417Space | y = none ∨ ∃ (x : ℝ) (h : x ∉ posIntegers), x ∈ U ∧ y = some ⟨x, h⟩}
        = U := by
      ext x
      by_cases h : x ∈ posIntegers
      · rw [Set.mem_preimage, example1417Map_of_mem h]
        exact ⟨fun _ => hNU h, fun _ => Or.inl rfl⟩
      · rw [Set.mem_preimage, example1417Map_of_not_mem h]
        constructor
        · rintro (hm | ⟨x', h', hx'U, hy⟩)
          · simp at hm
          · have hxx : x = x' := congrArg Subtype.val (Option.some.inj hy)
            subst hxx
            exact hx'U
        · intro hxU
          exact Or.inr ⟨x, h, hxU, rfl⟩
    exact isOpen_coinduced.2 (by rw [hpre]; exact hU)

/-- For an open `U ⊆ ℝ` containing `N`, and any `i`, there is a point of `U \ N` above `i`. -/
theorem exists_pt_of_open_containing_N (U : Set ℝ) (hU : IsOpen U) (hN : posIntegers ⊆ U)
    (i : ℕ) : ∃ x ∈ U, (i : ℝ) < x ∧ x ∉ posIntegers := by
  have hmem : ((i + 1 : ℕ) : ℝ) ∈ U := hN ⟨i + 1, Nat.succ_pos i, rfl⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU _ hmem
  have hδpos : 0 < min ε 1 / 2 := by
    have := lt_min hε one_pos
    linarith
  have hδε : min ε 1 / 2 < ε := by
    have := min_le_left ε 1
    linarith
  have hδ1 : min ε 1 / 2 < 1 := by
    have := min_le_right ε 1
    linarith
  refine ⟨((i + 1 : ℕ) : ℝ) + min ε 1 / 2, hball ?_, ?_, ?_⟩
  · rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos hδpos]
    exact hδε
  · push_cast
    linarith
  · rintro ⟨n, hn, hxn⟩
    have h1 : ((i + 1 : ℕ) : ℝ) < (n : ℝ) := by linarith
    have h2 : (n : ℝ) < ((i + 1 : ℕ) : ℝ) + 1 := by linarith
    have h1' : i + 1 < n := by exact_mod_cast h1
    have h2' : n < i + 1 + 1 := by exact_mod_cast h2
    omega

/-- A sequence of reals tending to `+∞` has closed range (the family of its points is locally
finite). -/
theorem isClosed_range_of_le_self (x : ℕ → ℝ) (hx : ∀ i : ℕ, (i : ℝ) ≤ x i) :
    IsClosed (Set.range x) := by
  rw [← Set.iUnion_singleton_eq_range]
  refine LocallyFinite.isClosed_iUnion ?_ (fun i => isClosed_singleton)
  intro y
  refine ⟨Metric.ball y 1, Metric.ball_mem_nhds y one_pos, ?_⟩
  apply (Set.finite_Iic ⌈y + 1⌉₊).subset
  intro i hi
  obtain ⟨z, hz⟩ := hi
  have hz1 : z ∈ ({x i} : Set ℝ) := hz.1
  have hz2 : z ∈ Metric.ball y 1 := hz.2
  rw [mem_singleton_iff] at hz1
  subst hz1
  rw [Metric.mem_ball, Real.dist_eq] at hz2
  have h1 := (abs_lt.1 hz2).2
  have h2 : (i : ℝ) ≤ y + 1 := by linarith [hx i]
  show i ≤ ⌈y + 1⌉₊
  exact_mod_cast h2.trans (Nat.le_ceil _)

/-- A finite family of open sets containing `x` in `ℝ` cannot be a base at `x`. -/
theorem not_finite_isBaseAt_real (x : ℝ) (B : Set (Set ℝ)) (hB : IsBaseAt x B)
    (hfin : B.Finite) : False := by
  have key : ∀ U ∈ B, ∀ᶠ r in 𝓝 (0 : ℝ), ¬ U ⊆ Metric.ball x r := by
    intro U hU
    have hUo := hB.1 U hU
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo.1 x hUo.2
    have hp : x + ε / 2 ∈ U := hball (by
      rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (by linarith)]
      linarith)
    have hd : (0 : ℝ) < dist (x + ε / 2) x := by
      rw [Real.dist_eq, add_sub_cancel_left, abs_of_pos (by linarith)]
      linarith
    filter_upwards [Iio_mem_nhds hd] with r hr hsub
    have := Metric.mem_ball.1 (hsub hp)
    linarith [mem_Iio.1 hr]
  have hev := (Filter.eventually_all_finite hfin).2 key
  have h2 : ∀ᶠ r in 𝓝[>] (0 : ℝ), (∀ U ∈ B, ¬ U ⊆ Metric.ball x r) ∧ r ∈ Ioi 0 :=
    (hev.filter_mono nhdsWithin_le_nhds).and eventually_mem_nhdsWithin
  obtain ⟨r, hr, hr0⟩ := h2.exists
  obtain ⟨U, hU, -, hUsub⟩ := hB.2 (Metric.ball x r)
    ⟨Metric.isOpen_ball, Metric.mem_ball_self hr0⟩
  exact hr U hU hUsub

/-- For `ℝ`, the character at any point is at least `ℵ₀`. -/
theorem aleph0_le_charAt_real (x : ℝ) : Cardinal.aleph0 ≤ charAt x := by
  by_contra h
  push Not at h
  obtain ⟨n, hn⟩ := Cardinal.lt_aleph0.1 h
  obtain ⟨B, hB, hmk⟩ := charAt_le_iff.1 hn.le
  have hfin : B.Finite :=
    Cardinal.lt_aleph0_iff_set_finite.1 (lt_of_le_of_lt hmk Cardinal.natCast_lt_aleph0)
  exact not_finite_isBaseAt_real x B hB hfin

/-- The weight is at least the character at each point. -/
theorem charAt_le_weight_aux {X : Type u} [TopologicalSpace X] (x : X) :
    charAt x ≤ weight X := by
  obtain ⟨B, hB, hc⟩ := exists_isBase_mk_eq_weight (X := X)
  calc charAt x ≤ Cardinal.mk {U | U ∈ B ∧ x ∈ U} := charAt_le_mk (hB.isBaseAt x)
    _ ≤ Cardinal.mk B := Cardinal.mk_le_mk_of_subset (fun U hU => hU.1)
    _ = weight X := hc

/-- Engelking 1.4.17. For every sequence of neighbourhoods of `y₀` in `Y` there is a
neighbourhood `V` of `y₀` containing none of the sets of the sequence. -/
theorem exists_nbhd_y0_example1417_not_subset (y₀ : Example1417Space) (hy₀ : y₀ = none)
    (B : ℕ → Set Example1417Space) (hB : ∀ i, IsNbhd y₀ (B i)) :
    ∃ V : Set Example1417Space, IsNbhd y₀ V ∧ ∀ i, ¬ B i ⊆ V := by
  subst hy₀
  have hW : ∀ i, IsOpen (example1417Map ⁻¹' B i) := fun i => isOpen_coinduced.1 (hB i).1
  have hWN : ∀ i, posIntegers ⊆ example1417Map ⁻¹' B i := fun i n hn => by
    show example1417Map n ∈ B i
    rw [example1417Map_of_mem hn]
    exact (hB i).2
  choose x hxU hxi hxN using fun i => exists_pt_of_open_containing_N _ (hW i) (hWN i) i
  have hSc : IsClosed (Set.range x) := isClosed_range_of_le_self x (fun i => (hxi i).le)
  have hNS : posIntegers ⊆ (Set.range x)ᶜ := by
    rintro n hn ⟨i, hi⟩
    exact hxN i (hi ▸ hn)
  refine ⟨_, (isNbhd_y0_example1417_iff none rfl _).2
    ⟨(Set.range x)ᶜ, hSc.isOpen_compl, hNS, rfl⟩, fun i hsub => ?_⟩
  have hmem : some ⟨x i, hxN i⟩ ∈ B i := by
    have h := hxU i
    rw [Set.mem_preimage, example1417Map_of_not_mem (hxN i)] at h
    exact h
  rcases hsub hmem with h | ⟨x', h', hx'U, hy⟩
  · simp at h
  · have hxx : x i = x' := congrArg Subtype.val (Option.some.inj hy)
    apply hx'U
    rw [← hxx]
    exact Set.mem_range_self i

/-- Engelking 1.4.17. The point `y₀` of `Y` has no countable base of neighbourhoods. -/
theorem not_isBaseAt_y0_example1417_of_countable (y₀ : Example1417Space) (hy₀ : y₀ = none)
    (B : Set (Set Example1417Space)) (hB : B.Countable) : ¬ IsBaseAt y₀ B := by
  intro hbase
  by_cases hne : B.Nonempty
  · obtain ⟨g, hg⟩ := hB.exists_eq_range hne
    have hgn : ∀ i, IsNbhd y₀ (g i) := fun i =>
      hbase.1 (g i) (by rw [hg]; exact Set.mem_range_self i)
    obtain ⟨V, hV, hnot⟩ := exists_nbhd_y0_example1417_not_subset y₀ hy₀ g hgn
    obtain ⟨U, hU, _, hUV⟩ := hbase.2 V hV
    have hUr : U ∈ Set.range g := by rw [← hg]; exact hU
    obtain ⟨i, rfl⟩ := hUr
    exact hnot i hUV
  · obtain ⟨U, hU, _⟩ := hbase.2 Set.univ ⟨isOpen_univ, Set.mem_univ _⟩
    exact hne ⟨U, hU⟩

/-- The character of `Y` at `y₀` is strictly greater than `ℵ₀`. -/
theorem aleph0_lt_charAt_y0_example1417 :
    Cardinal.aleph0 < charAt (X := Example1417Space) none := by
  by_contra h
  push Not at h
  obtain ⟨B, hB, hmk⟩ := charAt_le_iff.1 h
  exact not_isBaseAt_y0_example1417_of_countable none rfl B
    (Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hmk)) hB

/-- Engelking 1.4.17. The character of the space `Y` is strictly greater than `ℵ₀`. -/
theorem aleph0_lt_character_example1417 :
    Cardinal.aleph0 < character Example1417Space :=
  lt_of_lt_of_le aleph0_lt_charAt_y0_example1417 (charAt_le_character _)

/-- Engelking 1.4.17. The weight of the space `Y` is strictly greater than `ℵ₀`. -/
theorem aleph0_lt_weight_example1417 :
    Cardinal.aleph0 < weight Example1417Space :=
  lt_of_lt_of_le aleph0_lt_charAt_y0_example1417 (charAt_le_weight_aux _)

/-- Engelking 1.4.17. The weight of the real line is `ℵ₀`. -/
theorem weight_real_eq_aleph0 : weight ℝ = Cardinal.aleph0 :=
  le_antisymm ((secondCountable_iff (X := ℝ)).2 inferInstance)
    (le_trans (aleph0_le_charAt_real 0) (charAt_le_weight_aux 0))

/-- Engelking 1.4.17. The character of the real line is `ℵ₀`. -/
theorem character_real_eq_aleph0 : character ℝ = Cardinal.aleph0 :=
  le_antisymm ((firstCountable_iff (X := ℝ)).2 inferInstance)
    (le_trans (aleph0_le_charAt_real 0) (charAt_le_character 0))

end Engelking

end I1_4_17

section I1_4_18

open Set Topology

namespace Engelking

/-- Engelking 1.4.18. For a bijection `f` from `X` onto `Y`, the following are equivalent:
`f` is a homeomorphism; `f` is closed; `f` is open; images of closed sets are exactly the closed
sets; preimages of closed sets are exactly the closed sets; images of open sets are exactly the open
sets; preimages of open sets are exactly the open sets. -/
theorem bijective_tfae_isHomeomorphism {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Function.Bijective f) :
    List.TFAE [IsHomeomorphism f,
      IsClosedMapping f,
      IsOpenMapping f,
      (∀ A : Set X, (IsClosed (f '' A) ↔ IsClosed A)),
      (∀ B : Set Y, (IsClosed (f ⁻¹' B) ↔ IsClosed B)),
      (∀ A : Set X, (IsOpen (f '' A) ↔ IsOpen A)),
      (∀ B : Set Y, (IsOpen (f ⁻¹' B) ↔ IsOpen B))] := by
  -- For a bijection, being a homeomorphism is the same as being continuous and closed
  -- (equivalently continuous and open).
  have hHc : IsHomeomorph f ↔ Continuous f ∧ IsClosedMap f := by
    rw [isHomeomorph_iff_continuous_isClosedMap_bijective]
    exact ⟨fun h => ⟨h.1, h.2.1⟩, fun h => ⟨h.1, h.2, hf⟩⟩
  have hHo : IsHomeomorph f ↔ Continuous f ∧ IsOpenMap f :=
    ⟨fun h => ⟨h.continuous, h.isOpenMap⟩, fun h => ⟨h.1, h.2, hf⟩⟩
  -- (iv): images of closed sets are closed iff the sets are; this is `f` being closed
  -- (the book's `f(A) = f(f⁻¹ f(A))` step), and continuity comes from applying it to `f⁻¹(C)`.
  have hA : (∀ A : Set X, (IsClosed (f '' A) ↔ IsClosed A)) ↔ IsHomeomorph f := by
    rw [hHc]
    constructor
    · intro h
      refine ⟨?_, ?_⟩
      · rw [continuous_iff_isClosed]
        intro C hC
        have h2 := (h (f ⁻¹' C)).1
        rw [Set.image_preimage_eq C hf.2] at h2
        exact h2 hC
      · intro A hA
        exact (h A).2 hA
    · rintro ⟨hc, hcm⟩ A
      constructor
      · intro hA
        have := hA.preimage hc
        rwa [Set.preimage_image_eq A hf.1] at this
      · intro hA
        exact hcm _ hA
  -- (iv'): the dual statement with preimages.
  have hB : (∀ B : Set Y, (IsClosed (f ⁻¹' B) ↔ IsClosed B)) ↔ IsHomeomorph f := by
    rw [hHc]
    constructor
    · intro h
      refine ⟨?_, ?_⟩
      · rw [continuous_iff_isClosed]
        intro B hB
        exact (h B).2 hB
      · intro A hA
        have h2 := h (f '' A)
        rw [Set.preimage_image_eq A hf.1] at h2
        exact h2.1 hA
    · rintro ⟨hc, hcm⟩ B
      constructor
      · intro hB
        have := hcm _ hB
        rwa [Set.image_preimage_eq B hf.2] at this
      · intro hB
        exact hB.preimage hc
  -- (v): the open analogue of (iv).
  have hC : (∀ A : Set X, (IsOpen (f '' A) ↔ IsOpen A)) ↔ IsHomeomorph f := by
    rw [hHo]
    constructor
    · intro h
      refine ⟨?_, ?_⟩
      · rw [continuous_def]
        intro C hC
        have h2 := (h (f ⁻¹' C)).1
        rw [Set.image_preimage_eq C hf.2] at h2
        exact h2 hC
      · intro A hA
        exact (h A).2 hA
    · rintro ⟨hc, hom⟩ A
      constructor
      · intro hA
        have := hA.preimage hc
        rwa [Set.preimage_image_eq A hf.1] at this
      · intro hA
        exact hom A hA
  -- (v'): the open analogue of (iv').
  have hD : (∀ B : Set Y, (IsOpen (f ⁻¹' B) ↔ IsOpen B)) ↔ IsHomeomorph f := by
    rw [hHo]
    constructor
    · intro h
      refine ⟨?_, ?_⟩
      · rw [continuous_def]
        intro B hB
        exact (h B).2 hB
      · intro A hA
        have h2 := h (f '' A)
        rw [Set.preimage_image_eq A hf.1] at h2
        exact h2.1 hA
    · rintro ⟨hc, hom⟩ B
      constructor
      · intro hB
        have := hom _ hB
        rwa [Set.image_preimage_eq B hf.2] at this
      · intro hB
        exact hB.preimage hc
  have hi : IsHomeomorphism f ↔ IsHomeomorph f := isHomeomorphism_iff
  have hii : IsClosedMapping f ↔ IsHomeomorph f := by
    rw [isClosedMapping_iff, hHc]
  have hiii : IsOpenMapping f ↔ IsHomeomorph f := by
    rw [isOpenMapping_iff, hHo]
  refine List.tfae_of_forall (b := IsHomeomorph f) ?_
  intro a ha
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at ha
  rcases ha with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact hi
  · exact hii
  · exact hiii
  · exact hA
  · exact hB
  · exact hC
  · exact hD

end Engelking

end I1_4_18

section I1_4_19

open Set Topology
namespace Engelking

universe u v

/-! Auxiliary facts. Multiplication by a non-zero real is a bijection with inverse multiplication
by its reciprocal. For each of the topologies below, both `x ↦ c x` and its reciprocal pull open
sets back to open sets, which is the whole content of the homeomorphism claims. -/

/-- A bijection `f` whose inverse `g` pulls open sets back to open sets is a homeomorphism. -/
private theorem isHomeomorphism_of_inverse {X : Type*} (t : TopologicalSpace X) (f g : X → X)
    (hgf : ∀ x, g (f x) = x) (hfg : ∀ y, f (g y) = y)
    (hf : ∀ U : Set X, IsOpen[t] U → IsOpen[t] (f ⁻¹' U))
    (hg : ∀ U : Set X, IsOpen[t] U → IsOpen[t] (g ⁻¹' U)) :
    @IsHomeomorphism X X t t f := by
  refine ⟨(@continuous_def X X t t f).2 hf, ⟨fun x y h => ?_, fun y => ⟨g y, hfg y⟩⟩, g, hgf,
    (@continuous_def X X t t g).2 hg⟩
  have := congrArg g h
  rwa [hgf, hgf] at this

/-- Multiplication by `a ≠ 0` is a homeomorphism for any topology closed under scaling. -/
private theorem isHomeomorphism_mul_of_scale (t : TopologicalSpace ℝ) {a : ℝ} (ha : a ≠ 0)
    (h : ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ, IsOpen[t] U → IsOpen[t] ((fun x => c * x) ⁻¹' U)) :
    @IsHomeomorphism ℝ ℝ t t (fun x => a * x) :=
  isHomeomorphism_of_inverse t (fun x => a * x) (fun x => a⁻¹ * x)
    (fun x => inv_mul_cancel_left₀ ha x) (fun y => mul_inv_cancel_left₀ ha y)
    (h a ha) (h a⁻¹ (inv_ne_zero ha))

/-- The discrete topology is closed under scaling (all sets are open). -/
private theorem scale_discrete :
    ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ, IsOpen[(⊥ : TopologicalSpace ℝ)] U →
      IsOpen[(⊥ : TopologicalSpace ℝ)] ((fun x => c * x) ⁻¹' U) :=
  fun _ _ _ _ => @isOpen_discrete ℝ ⊥ (discreteTopology_bot ℝ) _

/-- The natural topology is closed under scaling. -/
private theorem scale_natural :
    ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ, IsOpen[(inferInstance : TopologicalSpace ℝ)] U →
      IsOpen[(inferInstance : TopologicalSpace ℝ)] ((fun x => c * x) ⁻¹' U) :=
  fun c _ _ hU => hU.preimage (continuous_const_mul c)

/-- The anti-discrete topology is closed under scaling: its open sets are `∅` and `ℝ`. -/
private theorem scale_antiDiscrete :
    ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ, IsOpen[(⊤ : TopologicalSpace ℝ)] U →
      IsOpen[(⊤ : TopologicalSpace ℝ)] ((fun x => c * x) ⁻¹' U) := by
  intro c _ U hU
  rcases (TopologicalSpace.isOpen_top_iff U).1 hU with rfl | rfl
  · rw [preimage_empty]
    exact @isOpen_empty ℝ ⊤
  · rw [preimage_univ]
    exact @isOpen_univ ℝ ⊤

/-- The topology of Engelking 1.1.8 with base point `0` is closed under scaling by `c ≠ 0`. -/
private theorem scale_cofiniteAtZero :
    ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ, IsOpen[cofiniteAtPoint (0 : ℝ)] U →
      IsOpen[cofiniteAtPoint (0 : ℝ)] ((fun x => c * x) ⁻¹' U) := by
  intro c hc U hU
  rw [isOpen_cofiniteAtPoint_iff] at hU ⊢
  rcases hU with h | h
  · left
    intro h0
    exact h (by simpa using h0)
  · right
    rw [← preimage_compl]
    exact h.preimage (mul_right_injective₀ hc).injOn

/-- The topology of Engelking 1.2.6: the open sets are `∅` and the complements of finite sets. -/
private theorem scale_finiteClosed :
    ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ,
      IsOpen[topologyOfClosedSets (finiteClosedFamily ℝ)] U →
      IsOpen[topologyOfClosedSets (finiteClosedFamily ℝ)] ((fun x => c * x) ⁻¹' U) := by
  intro c hc U hU
  rcases (isOpen_topologyOfFiniteClosedFamily_iff U).1 hU with rfl | ⟨F, hF, rfl⟩
  · rw [preimage_empty]
    exact (isOpen_topologyOfFiniteClosedFamily_iff _).2 (Or.inl rfl)
  · refine (isOpen_topologyOfFiniteClosedFamily_iff _).2 (Or.inr ⟨(fun x => c * x) ⁻¹' F,
      hF.preimage (mul_right_injective₀ hc).injOn, ?_⟩)
    exact preimage_compl

/-- Open sets of the topology of Engelking 1.2.8 with base point `0`: `U = ℝ` or `0 ∉ U`. -/
private theorem isOpen_pointClosure_iff (U : Set ℝ) :
    IsOpen[topologyOfClosureOp (pointClosureOp (0 : ℝ))] U ↔ U = univ ∨ (0 : ℝ) ∉ U := by
  rw [(pointClosureOp_closureOpAxioms (0 : ℝ)).isOpen_topologyOfClosureOp_iff]
  constructor
  · intro h
    by_cases hne : Uᶜ = ∅
    · left
      exact compl_empty_iff.1 hne
    · right
      intro h0
      have h1 : (0 : ℝ) ∈ pointClosureOp (0 : ℝ) Uᶜ := by
        simp only [pointClosureOp, hne, ↓reduceIte]
        exact Or.inr rfl
      rw [h] at h1
      exact h1 h0
  · rintro (rfl | h0)
    · simp [pointClosureOp]
    · by_cases hne : Uᶜ = ∅
      · simp [pointClosureOp, hne]
      · simp only [pointClosureOp, hne, ↓reduceIte]
        exact union_eq_self_of_subset_right (singleton_subset_iff.2 h0)

/-- The topology of Engelking 1.2.8 with base point `0` is closed under scaling by `c ≠ 0`. -/
private theorem scale_pointClosure :
    ∀ c : ℝ, c ≠ 0 → ∀ U : Set ℝ, IsOpen[topologyOfClosureOp (pointClosureOp (0 : ℝ))] U →
      IsOpen[topologyOfClosureOp (pointClosureOp (0 : ℝ))] ((fun x => c * x) ⁻¹' U) := by
  intro c hc U hU
  rcases (isOpen_pointClosure_iff U).1 hU with rfl | h0
  · rw [preimage_univ]
    exact (isOpen_pointClosure_iff _).2 (Or.inl rfl)
  · refine (isOpen_pointClosure_iff _).2 (Or.inr ?_)
    intro h
    exact h0 (by simpa using h)

/-- A subset of the Sorgenfrey line is open once each of its points `x` has some `[x, q[`
inside it. -/
private theorem sorg_isOpen_of_forall' (U : Set SorgenfreyLine)
    (h : ∀ x ∈ U, ∃ q : ℚ, (show ℝ from x) < q ∧
      ∀ y : ℝ, (show ℝ from x) ≤ y → y < q → (show SorgenfreyLine from y) ∈ U) :
    IsOpen U := by
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{S | S ∈ sorgenfreyBase ∧ S ⊆ (U : Set ℝ)}, fun S hS => hS.1, ?_⟩
  apply Set.Subset.antisymm
  · intro x hx
    obtain ⟨q, hxq, hsub⟩ := h x hx
    exact mem_sUnion.2 ⟨(Set.Ico (show ℝ from x : ℝ) (q : ℝ) : Set ℝ),
      ⟨⟨(show ℝ from x : ℝ), q, hxq, rfl⟩, fun y hy => hsub y hy.1 hy.2⟩, le_rfl, hxq⟩
  · apply sUnion_subset
    intro S hS
    exact hS.2

/-! Sorgenfrey line helpers. Open sets of the Sorgenfrey line contain a half-open interval
`[p, s)` around each of their points. -/

/-- In the Sorgenfrey line, an open set `U` containing `x` contains some `[p, s)` with
`p ≤ x < s`, `s` rational. -/
private theorem sorg_open_basic {U : Set SorgenfreyLine} (hU : IsOpen U) {x : ℝ}
    (hx : (show SorgenfreyLine from x) ∈ U) :
    ∃ p : ℝ, ∃ s : ℚ, p ≤ x ∧ x < (s : ℝ) ∧
      ∀ y : ℝ, p ≤ y → y < (s : ℝ) → (show SorgenfreyLine from y) ∈ U := by
  rw [isOpen_sorgenfreyLine_iff] at hU
  obtain ⟨A, hA, hUA⟩ := hU
  have hx' : x ∈ ⋃₀ A := by
    rw [← hUA]
    exact hx
  obtain ⟨S, hS, hxS⟩ := hx'
  obtain ⟨p, s, _, rfl⟩ := hA hS
  refine ⟨p, s, hxS.1, hxS.2, fun y hy1 hy2 => ?_⟩
  have hy : y ∈ ⋃₀ A := ⟨Ico p (s : ℝ), hS, ⟨hy1, hy2⟩⟩
  rw [← hUA] at hy
  exact hy

/-- Multiplication by a positive real maps Sorgenfrey-open sets to Sorgenfrey-open sets. -/
private theorem sorg_scale_pos {c : ℝ} (hc : 0 < c) (U : Set SorgenfreyLine) (hU : IsOpen U) :
    IsOpen (X := SorgenfreyLine) ((fun x : ℝ => c * x : SorgenfreyLine → SorgenfreyLine) ⁻¹' U) := by
  apply sorg_isOpen_of_forall'
  intro x hx
  obtain ⟨p, s, hpx, hxs, hsub⟩ := sorg_open_basic hU (x := c * (show ℝ from x)) hx
  have hx' : (show ℝ from x) < s / c := by
    rw [lt_div_iff₀ hc]
    linarith [mul_comm c (show ℝ from x)]
  obtain ⟨r, hxr, hrq⟩ := exists_rat_btwn hx'
  refine ⟨r, hxr, fun y hy1 hy2 => ?_⟩
  have hr' : (r : ℝ) * c < s := (lt_div_iff₀ hc).1 hrq
  have h2 : c * y < c * r := mul_lt_mul_of_pos_left hy2 hc
  have h3 : c * y < s := by linarith [mul_comm c (r : ℝ)]
  have h4 : p ≤ c * y := le_trans hpx (mul_le_mul_of_nonneg_left hy1 hc.le)
  exact hsub (c * y) h4 h3

/-- Engelking 1.4.19. The discrete topology on the reals: multiplication by a positive real is a
homeomorphism. -/
theorem isHomeomorphism_mul_discrete_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism ℝ ℝ (⊥ : TopologicalSpace ℝ) (⊥ : TopologicalSpace ℝ) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale ⊥ ha.ne' scale_discrete

/-- Engelking 1.4.19. The natural topology on the reals: multiplication by a positive real is a
homeomorphism. -/
theorem isHomeomorphism_mul_natural_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism ℝ ℝ inferInstance inferInstance (fun x => a * x) :=
  isHomeomorphism_mul_of_scale inferInstance ha.ne' scale_natural

/-- Engelking 1.4.19. The topology of Engelking 1.1.8 with base point `0`: multiplication by a
positive real is a homeomorphism. -/
theorem isHomeomorphism_mul_cofiniteAtZero_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism ℝ ℝ (cofiniteAtPoint (0 : ℝ)) (cofiniteAtPoint (0 : ℝ))
      (fun x => a * x) :=
  isHomeomorphism_mul_of_scale (cofiniteAtPoint (0 : ℝ)) ha.ne' scale_cofiniteAtZero

/-- Engelking 1.4.19. The Sorgenfrey line: multiplication by a positive real is a homeomorphism. -/
theorem isHomeomorphism_mul_sorgenfrey_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism SorgenfreyLine SorgenfreyLine _ _
      (fun x : ℝ => a * x : SorgenfreyLine → SorgenfreyLine) :=
  isHomeomorphism_of_inverse _ (fun x : ℝ => a * x : SorgenfreyLine → SorgenfreyLine)
    (fun x : ℝ => a⁻¹ * x : SorgenfreyLine → SorgenfreyLine)
    (fun x => inv_mul_cancel_left₀ ha.ne' (show ℝ from x))
    (fun y => mul_inv_cancel_left₀ ha.ne' (show ℝ from y))
    (fun U hU => sorg_scale_pos ha U hU)
    (fun U hU => sorg_scale_pos (inv_pos.2 ha) U hU)

/-- Engelking 1.4.19. The topology of Engelking 1.2.6 (closed sets are the finite sets and the whole
line): multiplication by a positive real is a homeomorphism. -/
theorem isHomeomorphism_mul_finiteClosed_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism ℝ ℝ (topologyOfClosedSets (finiteClosedFamily ℝ))
      (topologyOfClosedSets (finiteClosedFamily ℝ)) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale _ ha.ne' scale_finiteClosed

/-- Engelking 1.4.19. The topology of Engelking 1.2.8 with base point `0` (closure `A ↦ A ∪ {0}`
for non-empty `A`): multiplication by a positive real is a homeomorphism. -/
theorem isHomeomorphism_mul_pointClosure_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism ℝ ℝ (topologyOfClosureOp (pointClosureOp (0 : ℝ)))
      (topologyOfClosureOp (pointClosureOp (0 : ℝ))) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale _ ha.ne' scale_pointClosure

/-- Engelking 1.4.19. The anti-discrete topology on the reals: multiplication by a positive real is
a homeomorphism. -/
theorem isHomeomorphism_mul_antiDiscrete_of_pos {a : ℝ} (ha : 0 < a) :
    @IsHomeomorphism ℝ ℝ (⊤ : TopologicalSpace ℝ) (⊤ : TopologicalSpace ℝ) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale ⊤ ha.ne' scale_antiDiscrete

/-- Engelking 1.4.19. Multiplication by a negative real is not continuous on the Sorgenfrey line. -/
theorem not_continuous_mul_sorgenfrey_of_neg {a : ℝ} (ha : a < 0) :
    ¬ @Continuous SorgenfreyLine SorgenfreyLine _ _
      (fun x : ℝ => a * x : SorgenfreyLine → SorgenfreyLine) := by
  intro hc
  -- `[0, ∞)` is open in the Sorgenfrey line, but its preimage `(-∞, 0]` is not.
  let U : Set SorgenfreyLine := {p | (0 : ℝ) ≤ (show ℝ from p)}
  have hU : IsOpen U := by
    apply sorg_isOpen_of_forall'
    intro x hx
    obtain ⟨s, hs⟩ := exists_rat_gt (show ℝ from x)
    exact ⟨s, hs, fun y hy _ => le_trans hx hy⟩
  have hV : IsOpen (X := SorgenfreyLine) ((fun x : ℝ => a * x :
      SorgenfreyLine → SorgenfreyLine) ⁻¹' U) := hc.isOpen_preimage U hU
  have h0 : (show SorgenfreyLine from (0 : ℝ)) ∈ ((fun x : ℝ => a * x :
      SorgenfreyLine → SorgenfreyLine) ⁻¹' U) := by
    show (0 : ℝ) ≤ a * 0
    rw [mul_zero]
  obtain ⟨p, s, hp, hs0, hsub⟩ := sorg_open_basic hV h0
  have hspos : (0 : ℝ) < (s : ℝ) := lt_of_le_of_lt le_rfl hs0
  have hypos : (0 : ℝ) < (s : ℝ) / 2 := by linarith
  have hmem := hsub ((s : ℝ) / 2) (by linarith) (by linarith)
  have hneg : a * ((s : ℝ) / 2) < 0 := mul_neg_of_neg_of_pos ha hypos
  have hmem' : (0 : ℝ) ≤ a * ((s : ℝ) / 2) := hmem
  linarith

/-- Engelking 1.4.19. The discrete topology on the reals: multiplication by a negative real is a
homeomorphism. -/
theorem isHomeomorphism_mul_discrete_of_neg {a : ℝ} (ha : a < 0) :
    @IsHomeomorphism ℝ ℝ (⊥ : TopologicalSpace ℝ) (⊥ : TopologicalSpace ℝ) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale ⊥ ha.ne scale_discrete

/-- Engelking 1.4.19. The natural topology on the reals: multiplication by a negative real is a
homeomorphism. -/
theorem isHomeomorphism_mul_natural_of_neg {a : ℝ} (ha : a < 0) :
    @IsHomeomorphism ℝ ℝ inferInstance inferInstance (fun x => a * x) :=
  isHomeomorphism_mul_of_scale inferInstance ha.ne scale_natural

/-- Engelking 1.4.19. The topology of Engelking 1.1.8 with base point `0`: multiplication by a
negative real is a homeomorphism. -/
theorem isHomeomorphism_mul_cofiniteAtZero_of_neg {a : ℝ} (ha : a < 0) :
    @IsHomeomorphism ℝ ℝ (cofiniteAtPoint (0 : ℝ)) (cofiniteAtPoint (0 : ℝ))
      (fun x => a * x) :=
  isHomeomorphism_mul_of_scale (cofiniteAtPoint (0 : ℝ)) ha.ne scale_cofiniteAtZero

/-- Engelking 1.4.19. The topology of Engelking 1.2.6: multiplication by a negative real is a
homeomorphism. -/
theorem isHomeomorphism_mul_finiteClosed_of_neg {a : ℝ} (ha : a < 0) :
    @IsHomeomorphism ℝ ℝ (topologyOfClosedSets (finiteClosedFamily ℝ))
      (topologyOfClosedSets (finiteClosedFamily ℝ)) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale _ ha.ne scale_finiteClosed

/-- Engelking 1.4.19. The topology of Engelking 1.2.8 with base point `0`: multiplication by a
negative real is a homeomorphism. -/
theorem isHomeomorphism_mul_pointClosure_of_neg {a : ℝ} (ha : a < 0) :
    @IsHomeomorphism ℝ ℝ (topologyOfClosureOp (pointClosureOp (0 : ℝ)))
      (topologyOfClosureOp (pointClosureOp (0 : ℝ))) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale _ ha.ne scale_pointClosure

/-- Engelking 1.4.19. The anti-discrete topology on the reals: multiplication by a negative real is
a homeomorphism. -/
theorem isHomeomorphism_mul_antiDiscrete_of_neg {a : ℝ} (ha : a < 0) :
    @IsHomeomorphism ℝ ℝ (⊤ : TopologicalSpace ℝ) (⊤ : TopologicalSpace ℝ) (fun x => a * x) :=
  isHomeomorphism_mul_of_scale ⊤ ha.ne scale_antiDiscrete

end Engelking

end I1_4_19

section I1_4_2

open Set Topology

namespace Engelking

/-- Engelking 1.4.2. Every mapping out of a discrete space is continuous. -/
theorem continuous_of_discreteTopology {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [DiscreteTopology X] (f : X → Y) : Continuous f := by
  -- Every open set of a discrete space is open, so every preimage is open.
  exact _root_.continuous_of_discreteTopology

/-- Engelking 1.4.2. Every mapping into an anti-discrete space is continuous. The anti-discrete
topology on `Y` is the topology `⊤`. -/
theorem continuous_of_antiDiscrete_codomain {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hY : (inferInstance : TopologicalSpace Y) = ⊤) (f : X → Y) : Continuous f := by
  -- The codomain carries the indiscrete topology `⊤`, so every map into it is continuous.
  have : IndiscreteTopology Y := ⟨hY⟩
  exact _root_.continuous_of_indiscreteTopology

end Engelking

end I1_4_2

section I1_4_20

open Set Topology
namespace Engelking

universe u

variable {X Y : Type u}

/-- Auxiliary: a continuous map between cofinite-at-point topologies, as a bijection sending
base point to base point, is continuous. Open sets of the target either avoid the base point
(then so does the preimage) or have finite complement (whose preimage is finite by injectivity). -/
private theorem cof_continuous_of_bijective (x₀ : X) (y₀ : Y) (f : X → Y)
    (hf : Function.Bijective f) (hx : f x₀ = y₀) :
    @Continuous X Y (cofiniteAtPoint x₀) (cofiniteAtPoint y₀) f := by
  refine @continuous_def X Y (cofiniteAtPoint x₀) (cofiniteAtPoint y₀) f |>.2 ?_
  intro V hV
  rcases (isOpen_cofiniteAtPoint_iff y₀ V).1 hV with h | h
  · refine (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl ?_)
    intro hx0
    exact h (by rw [← hx]; exact hx0)
  · refine (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr ?_)
    rw [← Set.preimage_compl]
    exact h.preimage hf.injective.injOn

/-- Engelking 1.4.20. Any bijection between two sets carrying the discrete topology is a
homeomorphism. -/
theorem discrete_isHomeomorphism_of_bijective (f : X → Y) (hf : Function.Bijective f) :
    @IsHomeomorphism X Y ⊥ ⊥ f := by
  refine ⟨continuous_bot, hf, (Equiv.ofBijective f hf).symm, ?_, continuous_bot⟩
  intro x
  exact (Equiv.ofBijective f hf).symm_apply_apply x

/-- Engelking 1.4.20. Two discrete spaces are homeomorphic exactly when their underlying sets
have the same cardinality. -/
theorem discrete_homeomorphic_iff_mk_eq :
    @Homeomorphic X Y ⊥ ⊥ ↔ Cardinal.mk X = Cardinal.mk Y := by
  constructor
  · rintro ⟨f, hf⟩
    exact Cardinal.mk_congr (Equiv.ofBijective f hf.2.1)
  · intro h
    obtain ⟨e⟩ := Cardinal.eq.1 h
    exact ⟨e, discrete_isHomeomorphism_of_bijective e e.bijective⟩

/-- Engelking 1.4.20. Two discrete spaces whose underlying sets have distinct cardinalities are
not homeomorphic. -/
theorem discrete_not_homeomorphic_of_mk_ne (h : Cardinal.mk X ≠ Cardinal.mk Y) :
    ¬ @Homeomorphic X Y ⊥ ⊥ := by
  rw [discrete_homeomorphic_iff_mk_eq]
  exact h

/-- Engelking 1.4.20. For infinite sets `X` and `Y` with the topologies of 1.1.8 (based at points
`x₀` and `y₀`), every one-to-one map of `X` onto `Y` sending `x₀` to `y₀` is a homeomorphism. -/
theorem cofiniteAtPoint_isHomeomorphism_of_bijective [Infinite X] [Infinite Y]
    (x₀ : X) (y₀ : Y) (f : X → Y) (hf : Function.Bijective f) (hx : f x₀ = y₀) :
    @IsHomeomorphism X Y (cofiniteAtPoint x₀) (cofiniteAtPoint y₀) f := by
  let e := Equiv.ofBijective f hf
  have hinv : Function.LeftInverse e.symm f := fun x => e.symm_apply_apply x
  have hinvR : Function.Bijective e.symm := e.symm.bijective
  have hy : e.symm y₀ = x₀ := by
    apply e.injective
    rw [e.apply_symm_apply]
    exact hx.symm
  refine ⟨cof_continuous_of_bijective x₀ y₀ f hf hx, hf,
    e.symm, hinv, ?_⟩
  exact cof_continuous_of_bijective y₀ x₀ e.symm hinvR hy

/-- Engelking 1.4.20. For infinite sets `X` and `Y` of the same cardinality, with the topologies
of 1.1.8 based at points `x₀` and `y₀`, the two spaces are homeomorphic. -/
theorem cofiniteAtPoint_homeomorphic_of_mk_eq [Infinite X] [Infinite Y]
    (x₀ : X) (y₀ : Y) (h : Cardinal.mk X = Cardinal.mk Y) :
    @Homeomorphic X Y (cofiniteAtPoint x₀) (cofiniteAtPoint y₀) := by
  classical
  obtain ⟨e⟩ := Cardinal.eq.1 h
  -- Compose `e` with a transposition moving `e x₀` to `y₀`.
  let f : X → Y := fun x => Equiv.swap (e x₀) y₀ (e x)
  have hf : Function.Bijective f := (Equiv.swap (e x₀) y₀).bijective.comp e.bijective
  have hx : f x₀ = y₀ := Equiv.swap_apply_left _ _
  exact ⟨f, cofiniteAtPoint_isHomeomorphism_of_bijective x₀ y₀ f hf hx⟩

/-- Engelking 1.4.20. For infinite sets `X` and `Y` with the topologies of 1.1.8 based at points
`x₀` and `y₀`, if their cardinalities differ then the spaces are not homeomorphic. -/
theorem cofiniteAtPoint_not_homeomorphic_of_mk_ne [Infinite X] [Infinite Y]
    (x₀ : X) (y₀ : Y) (h : Cardinal.mk X ≠ Cardinal.mk Y) :
    ¬ @Homeomorphic X Y (cofiniteAtPoint x₀) (cofiniteAtPoint y₀) := by
  rintro ⟨f, hf⟩
  exact h (Cardinal.mk_congr (Equiv.ofBijective f hf.2.1))

end Engelking

end I1_4_20

section I1_4_3

open Set Topology

namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.4.3. For two topologies `O₁` and `O₂` on the same set `X`, the identity map
from `(X, O₁)` to `(X, O₂)` is continuous exactly when `O₁` is finer than `O₂`. -/
theorem continuous_id_iff_finer (O₁ O₂ : TopologicalSpace X) :
    @Continuous X X O₁ O₂ id ↔ Finer O₁ O₂ := by
  -- Preimages under the identity are the sets themselves, so both directions
  -- reduce to the definition of `Finer`.
  refine ⟨fun h U hU => ?_, fun h => ?_⟩
  · simpa using @Continuous.isOpen_preimage X X O₁ O₂ id h U hU
  · exact @Continuous.mk X X O₁ O₂ id fun U hU => h U hU

end Engelking

end I1_4_3

section I1_4_4

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.4. In the Sorgenfrey line, a basic set `[x, r)` (with `x < r`, `r` rational) is
both open and closed. -/
theorem isClopen_sorgenfreyLine_Ico (x : ℝ) (r : ℚ) (hxr : x < r) :
    IsClopen (X := SorgenfreyLine) {p : SorgenfreyLine | x ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ)} := by
  -- The set `[x, r)` is a member of the Sorgenfrey base, hence open.
  have basic : ∀ (a : ℝ) (q : ℚ), a < (q : ℝ) → IsOpen (X := SorgenfreyLine) (Set.Ico (α := ℝ) a (q : ℝ)) :=
    fun a q h => (isOpen_sorgenfreyLine_iff _).2
      ⟨{Set.Ico (α := ℝ) a (q : ℝ)}, singleton_subset_iff.2 ⟨a, q, h, rfl⟩, (sUnion_singleton _).symm⟩
  have hO : IsOpen (X := SorgenfreyLine) {p : SorgenfreyLine | x ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ)} :=
    basic x r hxr
  -- Its complement is open: every point of it has a basic neighbourhood `[p, q)` inside it.
  have hC : IsOpen (X := SorgenfreyLine)
      {p : SorgenfreyLine | ¬ (x ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ))} := by
    rw [isOpen_iff_forall_mem_open]
    intro p hp
    rcases lt_or_ge (id p : ℝ) x with h | h
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
      refine ⟨Set.Ico (α := ℝ) (id p : ℝ) (q : ℝ), ?_, basic _ _ hq1, ⟨le_rfl, hq1⟩⟩
      intro y hy
      show ¬ (x ≤ (id y : ℝ) ∧ (id y : ℝ) < (r : ℝ))
      intro h2
      have hy2 : (id y : ℝ) < q := hy.2
      exact lt_irrefl _ (lt_of_lt_of_le (hy2.trans hq2) h2.1)
    · have hr : (r : ℝ) ≤ id p := by
        by_contra h'
        exact hp ⟨h, lt_of_not_ge h'⟩
      obtain ⟨q, hq⟩ := exists_rat_gt (id p : ℝ)
      refine ⟨Set.Ico (α := ℝ) (id p : ℝ) (q : ℝ), ?_, basic _ _ hq, ⟨le_rfl, hq⟩⟩
      intro y hy
      show ¬ (x ≤ (id y : ℝ) ∧ (id y : ℝ) < (r : ℝ))
      intro h2
      have hy1 : (id p : ℝ) ≤ id y := hy.1
      exact lt_irrefl _ (lt_of_le_of_lt (hr.trans hy1) h2.2)
  refine ⟨?_, hO⟩
  rw [← isOpen_compl_iff]
  exact hC

/-- Engelking 1.4.4. In the Sorgenfrey line, the indicator-type formula that takes the value `0` on a
basic set `[x, r)` and `1` elsewhere defines a continuous function into the unit interval. -/
theorem continuous_sorgenfreyLine_indicator_Ico (x : ℝ) (r : ℚ) (hxr : x < r) :
    Continuous (fun y : SorgenfreyLine =>
      if x ≤ (id y : ℝ) ∧ (id y : ℝ) < (r : ℝ) then (0 : unitInterval) else (1 : unitInterval)) := by
  classical
  have hC := isClopen_sorgenfreyLine_Ico x r hxr
  -- A clopen set has empty frontier, so the boundary hypothesis of the piecewise lemma is trivial.
  have hfr : frontier {p : SorgenfreyLine | x ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ)} = ∅ := by
    rw [frontier, hC.1.closure_eq, hC.2.interior_eq, sdiff_self]
  refine continuous_if (f := fun _ => (0 : unitInterval)) (g := fun _ => (1 : unitInterval))
    ?_ continuousOn_const continuousOn_const
  intro a ha
  simp [hfr] at ha

end Engelking

end I1_4_4

section I1_4_5

open Set Topology
namespace Engelking

-- LOCAL DEF: Euclidean distance between two points of the plane ℝ².
noncomputable def euclidDist (p q : ℝ × ℝ) : ℝ :=
  Real.sqrt ((p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2)

-- LOCAL DEF: the base element U_i(x) of Example 1.2.4, for x in the Niemytzki plane and i ≥ 1.
noncomputable def niemytzkiBaseSet (x : NiemytzkiPlane) (i : ℕ) : Set NiemytzkiPlane :=
  if x.1.2 = 0 then tangentDisc x.1.1 (1 / (i : ℝ)) ∪ {x} else centredDisc x (1 / (i : ℝ))

-- LOCAL DEF: the centre of the circle bounding U_i(x) (the tangent point shifted up by 1/i
-- when x lies on the line L₁, and x itself otherwise).
noncomputable def niemytzkiCentre (x : NiemytzkiPlane) (i : ℕ) : ℝ × ℝ :=
  if x.1.2 = 0 then (x.1.1, 1 / (i : ℝ)) else x.1

-- LOCAL DEF: the circle in ℝ² bounding U_i(x), of radius 1/i about `niemytzkiCentre x i`.
noncomputable def niemytzkiCircle (x : NiemytzkiPlane) (i : ℕ) : Set (ℝ × ℝ) :=
  {p | euclidDist p (niemytzkiCentre x i) = 1 / (i : ℝ)}

-- LOCAL DEF: `p` is the point y' of Example 1.4.5 for `x` and `y`: a point of the circle bounding
-- U_i(x) lying on the ray from x through y, other than x itself.
def IsRayExitPoint (x : NiemytzkiPlane) (i : ℕ) (y : NiemytzkiPlane) (p : ℝ × ℝ) : Prop :=
  p ∈ niemytzkiCircle x i ∧
    ∃ t : ℝ, 0 < t ∧ p = (x.1.1 + t * (y.1.1 - x.1.1), x.1.2 + t * (y.1.2 - x.1.2))

-- LOCAL DEF: the function f of Example 1.4.5, built from a choice `yp` of the points y'.
open Classical in
noncomputable def niemytzkiBump (x : NiemytzkiPlane) (i : ℕ) (yp : NiemytzkiPlane → ℝ × ℝ) :
    NiemytzkiPlane → ℝ :=
  fun y =>
    if y = x then 0
    else if y ∈ niemytzkiBaseSet x i then euclidDist x.1 y.1 / euclidDist x.1 (yp y)
    else 1

-- LOCAL DEF: the closed form of f on U_i(x) \ {x}: the ratio |xy|/|xy'|, computed explicitly.
-- For x on L₁ it is |xy|² / (2 d/i) with d the height of y; for x in L₂ it is i·|xy|.
noncomputable def niemytzkiKappa (x : NiemytzkiPlane) (i : ℕ) (p : ℝ × ℝ) : ℝ :=
  if x.1.2 = 0 then
    ((p.1 - x.1.1) ^ 2 + (p.2 - x.1.2) ^ 2) / (2 * (1 / (i : ℝ)) * (p.2 - x.1.2))
  else euclidDist x.1 p / (1 / (i : ℝ))

/-! ### Local copies of the Niemytzki facts used below

The compiled olean of `I1_2_4` predates its auxiliary lemmas, so the few facts needed from it are
restated here under `n45_` names. Their statements are the same as in `I1_2_4`. -/

theorem n45_nonneg (z : NiemytzkiPlane) : 0 ≤ z.1.2 := z.2

theorem n45_exists_index_small {ε : ℝ} (hε : 0 < ε) :
    ∃ i : ℕ, 0 < i ∧ 1 / (i : ℝ) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ⟨n + 1, Nat.succ_pos n, by push_cast; exact hn⟩

theorem n45_one_div_le {i k : ℕ} (hi : 0 < i) (hik : i ≤ k) :
    1 / (k : ℝ) ≤ 1 / (i : ℝ) := by
  apply one_div_le_one_div_of_le
  · exact_mod_cast hi
  · exact_mod_cast hik

theorem n45_abs_lt_of_sq {a b s : ℝ} (hs : 0 ≤ s) (h : a ^ 2 + b ^ 2 < s ^ 2) :
    |a| < s ∧ |b| < s :=
  ⟨abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg b]) hs,
    abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg a]) hs⟩

theorem n45_tangent_mono {a s s' : ℝ} {z : NiemytzkiPlane} (hss : s ≤ s')
    (hz : z ∈ tangentDisc a s) : z ∈ tangentDisc a s' := by
  have hz' : (z.1.1 - a) ^ 2 + (z.1.2 - s) ^ 2 < s ^ 2 := hz
  show (z.1.1 - a) ^ 2 + (z.1.2 - s') ^ 2 < s' ^ 2
  nlinarith [mul_nonneg (n45_nonneg z) (sub_nonneg.2 hss)]

theorem n45_pos_of_mem_tangentDisc {a s : ℝ} {z : NiemytzkiPlane}
    (hz : z ∈ tangentDisc a s) : 0 < z.1.2 := by
  rcases (n45_nonneg z).eq_or_lt with h | h
  · exfalso
    have hz' : (z.1.1 - a) ^ 2 + (z.1.2 - s) ^ 2 < s ^ 2 := hz
    rw [← h] at hz'
    nlinarith [sq_nonneg (z.1.1 - a)]
  · exact h

/-! ### Auxiliary facts about the Euclidean distance -/

theorem euclidDist_nonneg' (p q : ℝ × ℝ) : 0 ≤ euclidDist p q := Real.sqrt_nonneg _

theorem sq_euclidDist' (p q : ℝ × ℝ) :
    euclidDist p q ^ 2 = (p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2 := by
  unfold euclidDist
  exact Real.sq_sqrt (by positivity)

theorem euclidDist_comm' (p q : ℝ × ℝ) : euclidDist p q = euclidDist q p := by
  unfold euclidDist
  congr 1
  ring

theorem euclidDist_self' (p : ℝ × ℝ) : euclidDist p p = 0 := by
  unfold euclidDist
  simp

/-- Distance from `a` to a point on the ray from `a` through `b` scales linearly in the parameter. -/
theorem euclidDist_ray' (a b : ℝ × ℝ) {t : ℝ} (ht : 0 ≤ t) :
    euclidDist a (a.1 + t * (b.1 - a.1), a.2 + t * (b.2 - a.2)) = t * euclidDist a b := by
  unfold euclidDist
  dsimp only
  have h : (a.1 - (a.1 + t * (b.1 - a.1))) ^ 2 + (a.2 - (a.2 + t * (b.2 - a.2))) ^ 2
      = t ^ 2 * ((a.1 - b.1) ^ 2 + (a.2 - b.2) ^ 2) := by ring
  rw [h, Real.sqrt_mul (sq_nonneg t), Real.sqrt_sq ht]

/-- Membership in the circle, phrased with squares. -/
theorem mem_niemytzkiCircle_iff' (x : NiemytzkiPlane) (i : ℕ) (p : ℝ × ℝ) :
    p ∈ niemytzkiCircle x i ↔
      (p.1 - (niemytzkiCentre x i).1) ^ 2 + (p.2 - (niemytzkiCentre x i).2) ^ 2
        = (1 / (i : ℝ)) ^ 2 := by
  have hr : (0 : ℝ) ≤ 1 / (i : ℝ) := by positivity
  constructor
  · intro h
    rw [← sq_euclidDist']
    have h' : euclidDist p (niemytzkiCentre x i) = 1 / (i : ℝ) := h
    rw [h']
  · intro h
    have h2 := sq_euclidDist' p (niemytzkiCentre x i)
    rw [h] at h2
    exact (pow_left_inj₀ (euclidDist_nonneg' _ _) hr two_ne_zero).1 h2

/-- The circle equation for the ray point when `x` lies on `L₁`. -/
theorem niemytzki_circle_L1' (x y : NiemytzkiPlane) (i : ℕ) (hx : x.1.2 = 0) (t : ℝ) :
    ((x.1.1 + t * (y.1.1 - x.1.1)), (x.1.2 + t * (y.1.2 - x.1.2))) ∈ niemytzkiCircle x i ↔
      t * (t * ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2)
        - 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2)) = 0 := by
  rw [mem_niemytzkiCircle_iff']
  have hC : niemytzkiCentre x i = (x.1.1, 1 / (i : ℝ)) := by
    simp only [niemytzkiCentre, ite_eq_left hx]
  rw [hC]
  dsimp only
  rw [hx]
  constructor
  · intro h
    linear_combination h
  · intro h
    linear_combination h

/-- The circle equation for the ray point when `x` lies in `L₂`. -/
theorem niemytzki_circle_L2' (x y : NiemytzkiPlane) (i : ℕ) (hx : x.1.2 ≠ 0) (t : ℝ)
    (ht : 0 ≤ t) :
    ((x.1.1 + t * (y.1.1 - x.1.1)), (x.1.2 + t * (y.1.2 - x.1.2))) ∈ niemytzkiCircle x i ↔
      t * euclidDist x.1 y.1 = 1 / (i : ℝ) := by
  have hC : niemytzkiCentre x i = x.1 := by
    simp only [niemytzkiCentre, ite_eq_right hx]
  show euclidDist _ (niemytzkiCentre x i) = 1 / (i : ℝ) ↔ _
  rw [hC, euclidDist_comm', euclidDist_ray' x.1 y.1 ht]

/-- Two distinct points of the Niemytzki plane differ in a positive squared Euclidean length. -/
theorem niemytzki_sq_pos' {x y : NiemytzkiPlane} (hyx : y ≠ x) :
    0 < (y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2 := by
  by_contra h
  push Not at h
  have h1 : (y.1.1 - x.1.1) ^ 2 = 0 :=
    le_antisymm (by linarith [sq_nonneg (y.1.2 - x.1.2)]) (sq_nonneg _)
  have h2 : (y.1.2 - x.1.2) ^ 2 = 0 :=
    le_antisymm (by linarith [sq_nonneg (y.1.1 - x.1.1)]) (sq_nonneg _)
  have e1 : y.1.1 - x.1.1 = 0 := (pow_eq_zero_iff two_ne_zero).1 h1
  have e2 : y.1.2 - x.1.2 = 0 := (pow_eq_zero_iff two_ne_zero).1 h2
  exact hyx (Subtype.ext (Prod.ext (by linarith) (by linarith)))

theorem euclidDist_pos' {x y : NiemytzkiPlane} (hyx : y ≠ x) : 0 < euclidDist x.1 y.1 := by
  unfold euclidDist
  apply Real.sqrt_pos.2
  have e : (x.1.1 - y.1.1) ^ 2 + (x.1.2 - y.1.2) ^ 2
      = (y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2 := by ring
  rw [e]
  exact niemytzki_sq_pos' hyx

/-- The neighbourhoods in `niemytzkiNbhd` are neighbourhoods of their centre. -/
theorem niemytzki_mem_nhds' {z : NiemytzkiPlane} {V : Set NiemytzkiPlane}
    (hV : V ∈ niemytzkiNbhd z) : V ∈ 𝓝 z :=
  (((niemytzkiNbhd_nbhdSystemAxioms.isNbhdSystem) z).1 V hV).mem_nhds

/-- Engelking 1.4.5. For `x` in the Niemytzki plane, `i ≥ 1`, and a point `y ∈ U_i(x)` with
`y ≠ x`, there is exactly one point of the circle bounding `U_i(x)` on the ray from `x` through `y`
other than `x`. This is the point `y'` used in the example. -/
theorem niemytzkiRayExitPoint_existsUnique (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i)
    (y : NiemytzkiPlane) (hy : y ∈ niemytzkiBaseSet x i) (hyx : y ≠ x) :
    ∃! p : ℝ × ℝ, IsRayExitPoint x i y p := by
  have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  by_cases hx : x.1.2 = 0
  · -- `x` on `L₁`: the circle is tangent to `L₁` at `x`.
    simp only [niemytzkiBaseSet, ite_eq_left hx] at hy
    have hyT : y ∈ tangentDisc x.1.1 (1 / (i : ℝ)) := by
      rcases hy with hy | hy
      · exact hy
      · exact absurd (mem_singleton_iff.1 hy) hyx
    have hd : 0 < y.1.2 := n45_pos_of_mem_tangentDisc hyT
    have hd' : 0 < y.1.2 - x.1.2 := by rw [hx, sub_zero]; exact hd
    have hSpos : 0 < (y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2 :=
      add_pos_of_nonneg_of_pos (sq_nonneg _) (pow_pos hd' 2)
    obtain ⟨t0, ht0def⟩ : ∃ t0 : ℝ, t0 = 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2)
        / ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2) := ⟨_, rfl⟩
    have ht0 : 0 < t0 := by
      rw [ht0def]
      exact div_pos (mul_pos (mul_pos two_pos hr) hd') hSpos
    have ht0S : t0 * ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2)
        = 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2) := by
      rw [ht0def]
      exact div_mul_cancel₀ _ hSpos.ne'
    refine ⟨(x.1.1 + t0 * (y.1.1 - x.1.1), x.1.2 + t0 * (y.1.2 - x.1.2)),
      ⟨?_, t0, ht0, rfl⟩, ?_⟩
    · rw [niemytzki_circle_L1' x y i hx t0, ht0S]
      ring
    · rintro p ⟨hpc, s, hs, rfl⟩
      rw [niemytzki_circle_L1' x y i hx s] at hpc
      have h1 : s * ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2)
          = 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2) := by
        rcases mul_eq_zero.1 hpc with h | h
        · exact absurd h hs.ne'
        · linarith
      have hst : s = t0 := mul_right_cancel₀ hSpos.ne' (h1.trans ht0S.symm)
      rw [hst]
  · -- `x` in `L₂`: the circle is centred at `x`.
    simp only [niemytzkiBaseSet, ite_eq_right hx] at hy
    have hyC : (y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 := hy
    have hσ : 0 < euclidDist x.1 y.1 := euclidDist_pos' hyx
    refine ⟨(x.1.1 + (1 / (i : ℝ)) / euclidDist x.1 y.1 * (y.1.1 - x.1.1),
        x.1.2 + (1 / (i : ℝ)) / euclidDist x.1 y.1 * (y.1.2 - x.1.2)),
      ⟨?_, (1 / (i : ℝ)) / euclidDist x.1 y.1, div_pos hr hσ, rfl⟩, ?_⟩
    · rw [niemytzki_circle_L2' x y i hx _ (div_pos hr hσ).le]
      exact div_mul_cancel₀ _ hσ.ne'
    · rintro p ⟨hpc, s, hs, rfl⟩
      rw [niemytzki_circle_L2' x y i hx s hs.le] at hpc
      have hst : s = (1 / (i : ℝ)) / euclidDist x.1 y.1 := by
        rw [eq_div_iff hσ.ne']
        exact hpc
      rw [hst]

/-! ### The values of `f` -/

/-- On `U_i(x) \ {x}` the value of `f` is the closed form `κ`, since `|xy'| = t·|xy|` where
`t` is the ray parameter of `y'`, and the circle equation pins `t` down. -/
theorem niemytzkiBump_of_base (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i)
    (yp : NiemytzkiPlane → ℝ × ℝ)
    (hyp : ∀ y ∈ niemytzkiBaseSet x i, y ≠ x → IsRayExitPoint x i y (yp y))
    (y : NiemytzkiPlane) (hy : y ∈ niemytzkiBaseSet x i) (hyx : y ≠ x) :
    niemytzkiBump x i yp y = niemytzkiKappa x i y.1 := by
  have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  have hε := euclidDist_pos' hyx
  obtain ⟨hc, t, ht, hpt⟩ := hyp y hy hyx
  rw [hpt] at hc
  unfold niemytzkiBump
  rw [ite_eq_right hyx, ite_eq_left hy]
  unfold niemytzkiKappa
  rw [hpt, euclidDist_ray' x.1 y.1 ht.le]
  by_cases hx : x.1.2 = 0
  · rw [ite_eq_left hx]
    have h1 := (niemytzki_circle_L1' x y i hx t).1 hc
    have h2 : t * ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2)
        = 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2) := by
      rcases mul_eq_zero.1 h1 with h | h
      · exact absurd h ht.ne'
      · linarith
    have hd : 0 < y.1.2 - x.1.2 := by
      have hyT : y ∈ tangentDisc x.1.1 (1 / (i : ℝ)) := by
        simp only [niemytzkiBaseSet, ite_eq_left hx] at hy
        rcases hy with hy | hy
        · exact hy
        · exact absurd (mem_singleton_iff.1 hy) hyx
      rw [hx, sub_zero]
      exact n45_pos_of_mem_tangentDisc hyT
    have hden : 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2) ≠ 0 :=
      (mul_pos (mul_pos two_pos hr) hd).ne'
    rw [div_eq_div_iff (mul_pos ht hε).ne' hden]
    linear_combination (-(euclidDist x.1 y.1)) * h2
  · rw [ite_eq_right hx]
    have h1 := (niemytzki_circle_L2' x y i hx t ht.le).1 hc
    rw [h1]

/-- `κ` takes values in `[0, 1]` on `U_i(x) \ {x}`. -/
theorem niemytzkiKappa_mem_Icc (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i) (y : NiemytzkiPlane)
    (hy : y ∈ niemytzkiBaseSet x i) (hyx : y ≠ x) : niemytzkiKappa x i y.1 ∈ Icc (0 : ℝ) 1 := by
  have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  by_cases hx : x.1.2 = 0
  · have hyT : y ∈ tangentDisc x.1.1 (1 / (i : ℝ)) := by
      simp only [niemytzkiBaseSet, ite_eq_left hx] at hy
      rcases hy with hy | hy
      · exact hy
      · exact absurd (mem_singleton_iff.1 hy) hyx
    have hyT' : (y.1.1 - x.1.1) ^ 2 + (y.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 := hyT
    have hd : 0 < y.1.2 - x.1.2 := by
      rw [hx, sub_zero]
      exact n45_pos_of_mem_tangentDisc hyT
    have hden : 0 < 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2) := mul_pos (mul_pos two_pos hr) hd
    unfold niemytzkiKappa
    rw [ite_eq_left hx]
    constructor
    · exact div_nonneg (by positivity) hden.le
    · rw [div_le_one hden, hx]
      nlinarith [hyT']
  · have hyC : (y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 := by
      simp only [niemytzkiBaseSet, ite_eq_right hx] at hy
      exact hy
    have hsq := sq_euclidDist' x.1 y.1
    unfold niemytzkiKappa
    rw [ite_eq_right hx]
    constructor
    · exact div_nonneg (euclidDist_nonneg' _ _) hr.le
    · rw [div_le_one hr]
      nlinarith [euclidDist_nonneg' x.1 y.1, hsq, hyC, hr]

/-- Engelking 1.4.5. The function `f` defined by the formula of the example takes values in
the closed unit interval `[0, 1]` on the Niemytzki plane. -/
theorem niemytzkiBump_mem_Icc (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i)
    (yp : NiemytzkiPlane → ℝ × ℝ)
    (hyp : ∀ y ∈ niemytzkiBaseSet x i, y ≠ x → IsRayExitPoint x i y (yp y))
    (y : NiemytzkiPlane) :
    niemytzkiBump x i yp y ∈ Icc (0 : ℝ) 1 := by
  by_cases hyx : y = x
  · rw [hyx]
    unfold niemytzkiBump
    simp
  · by_cases hy : y ∈ niemytzkiBaseSet x i
    · rw [niemytzkiBump_of_base x i hi yp hyp y hy hyx]
      exact niemytzkiKappa_mem_Icc x i hi y hy hyx
    · unfold niemytzkiBump
      rw [ite_eq_right hyx, ite_eq_right hy]
      norm_num

/-- For `x ∈ L₂` the value of `f` is `min(1, |xy|·i)` everywhere. -/
theorem niemytzkiBump_eq_min_L2 (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i) (hx : x.1.2 ≠ 0)
    (yp : NiemytzkiPlane → ℝ × ℝ)
    (hyp : ∀ y ∈ niemytzkiBaseSet x i, y ≠ x → IsRayExitPoint x i y (yp y))
    (w : NiemytzkiPlane) :
    niemytzkiBump x i yp w = min 1 (niemytzkiKappa x i w.1) := by
  have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  by_cases hwx : w = x
  · rw [hwx]
    unfold niemytzkiBump
    rw [ite_eq_left rfl]
    unfold niemytzkiKappa
    rw [ite_eq_right hx, euclidDist_self']
    simp
  · by_cases hw : w ∈ niemytzkiBaseSet x i
    · rw [niemytzkiBump_of_base x i hi yp hyp w hw hwx]
      exact (min_eq_right (niemytzkiKappa_mem_Icc x i hi w hw hwx).2).symm
    · unfold niemytzkiBump
      rw [ite_eq_right hwx, ite_eq_right hw]
      have hC : ¬ ((w.1.1 - x.1.1) ^ 2 + (w.1.2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2) := by
        intro h
        apply hw
        simp only [niemytzkiBaseSet, ite_eq_right hx]
        exact h
      push Not at hC
      have hge : 1 ≤ niemytzkiKappa x i w.1 := by
        unfold niemytzkiKappa
        rw [ite_eq_right hx, le_div_iff₀ hr, one_mul]
        nlinarith [euclidDist_nonneg' x.1 w.1, sq_euclidDist' x.1 w.1]
      exact (min_eq_left hge).symm

/-- For `x ∈ L₁` the value of `f` agrees with `min(1, κ)` at every point of `L₂`. -/
theorem niemytzkiBump_eq_min_L1 (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i) (hx : x.1.2 = 0)
    (yp : NiemytzkiPlane → ℝ × ℝ)
    (hyp : ∀ y ∈ niemytzkiBaseSet x i, y ≠ x → IsRayExitPoint x i y (yp y))
    (w : NiemytzkiPlane) (hw2 : 0 < w.1.2) :
    niemytzkiBump x i yp w = min 1 (niemytzkiKappa x i w.1) := by
  have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  have hwx : w ≠ x := by
    intro h
    rw [h, hx] at hw2
    exact lt_irrefl _ hw2
  by_cases hw : w ∈ niemytzkiBaseSet x i
  · rw [niemytzkiBump_of_base x i hi yp hyp w hw hwx]
    exact (min_eq_right (niemytzkiKappa_mem_Icc x i hi w hw hwx).2).symm
  · unfold niemytzkiBump
    rw [ite_eq_right hwx, ite_eq_right hw]
    have hd : 0 < w.1.2 - x.1.2 := by
      rw [hx, sub_zero]
      exact hw2
    have hden : 0 < 2 * (1 / (i : ℝ)) * (w.1.2 - x.1.2) := mul_pos (mul_pos two_pos hr) hd
    have hT : ¬ ((w.1.1 - x.1.1) ^ 2 + (w.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2) := by
      intro h
      apply hw
      simp only [niemytzkiBaseSet, ite_eq_left hx]
      exact Or.inl h
    push Not at hT
    have hge : 1 ≤ niemytzkiKappa x i w.1 := by
      unfold niemytzkiKappa
      rw [ite_eq_left hx, le_div_iff₀ hden, one_mul, hx]
      nlinarith [hT]
    exact (min_eq_left hge).symm

/-! ### Continuity -/

/-- The projection `(a, b) ↦ (a, b)` from the Niemytzki plane to `ℝ²` is continuous. -/
theorem niemytzki_coe_continuousAt' (z : NiemytzkiPlane) :
    ContinuousAt (fun w : NiemytzkiPlane => w.1) z := by
  unfold ContinuousAt
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨k, hk, hks⟩ := n45_exists_index_small (half_pos hε)
  by_cases hz : z.1.2 = 0
  · have hV : tangentDisc z.1.1 (1 / (k : ℝ)) ∪ {z} ∈ niemytzkiNbhd z :=
      Or.inl ⟨hz, k, hk, rfl⟩
    refine Filter.eventually_of_mem (niemytzki_mem_nhds' hV) ?_
    intro w hw
    show dist w.1 z.1 < ε
    rcases hw with hw | hw
    · obtain ⟨h1, h2⟩ := n45_abs_lt_of_sq (by positivity)
        (show (w.1.1 - z.1.1) ^ 2 + (w.1.2 - 1 / (k : ℝ)) ^ 2 < (1 / (k : ℝ)) ^ 2 from hw)
      have h2' := abs_lt.1 h2
      rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, hz, sub_zero]
      exact ⟨by linarith, abs_lt.2 ⟨by linarith [h2'.1], by linarith [h2'.2]⟩⟩
    · rw [mem_singleton_iff.1 hw, dist_self]
      exact hε
  · have hpos : 0 < z.1.2 := lt_of_le_of_ne (n45_nonneg z) (Ne.symm hz)
    have hV : centredDisc z (1 / (k : ℝ)) ∈ niemytzkiNbhd z := Or.inr ⟨hpos, k, hk, rfl⟩
    refine Filter.eventually_of_mem (niemytzki_mem_nhds' hV) ?_
    intro w hw
    show dist w.1 z.1 < ε
    have hw' : (w.1.1 - z.1.1) ^ 2 + (w.1.2 - z.1.2) ^ 2 < (1 / (k : ℝ)) ^ 2 := hw
    obtain ⟨h1, h2⟩ := n45_abs_lt_of_sq (by positivity) hw'
    rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq]
    exact ⟨by linarith, by linarith⟩

/-- If `c ≠ a`, a small tangent disc at `c` misses the tangent disc at `a`. -/
theorem niemytzki_tangent_disjoint {u v a c r s : ℝ} (hs : 0 < s) (hr : 0 < r)
    (h1 : (u - c) ^ 2 + (v - s) ^ 2 < s ^ 2) (h2 : (u - a) ^ 2 + (v - r) ^ 2 < r ^ 2)
    (hδ1 : 4 * s ≤ |c - a|) (hδ2 : 16 * r * s ≤ |c - a| ^ 2) : False := by
  have hvs : v < 2 * s := by
    have h := abs_lt.1 (n45_abs_lt_of_sq hs.le h1).2
    linarith [h.2]
  have hus : |u - c| < s := (n45_abs_lt_of_sq hs.le h1).1
  have hu2 : (u - a) ^ 2 < 2 * r * v := by nlinarith [sq_nonneg v]
  have htri : |c - a| ≤ |u - c| + |u - a| := by
    have h := abs_sub_le c u a
    rw [abs_sub_comm c u] at h
    exact h
  have hm : 3 * |c - a| / 4 ≤ |u - a| := by linarith
  have hm2 : (3 * |c - a| / 4) ^ 2 ≤ (u - a) ^ 2 := by
    nlinarith [sq_abs (u - a), abs_nonneg (c - a), abs_nonneg (u - a)]
  have h3 : 2 * r * v < 4 * r * s := by nlinarith [mul_lt_mul_of_pos_left hvs hr]
  nlinarith [sq_nonneg |c - a|]

/-- Engelking 1.4.5. The function `f` defined by the formula of the example is continuous on the
Niemytzki plane. -/
theorem continuous_niemytzkiBump (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i)
    (yp : NiemytzkiPlane → ℝ × ℝ)
    (hyp : ∀ y ∈ niemytzkiBaseSet x i, y ≠ x → IsRayExitPoint x i y (yp y)) :
    Continuous (niemytzkiBump x i yp) := by
  have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  have hiR : (0 : ℝ) < i := by exact_mod_cast hi
  refine continuous_iff_continuousAt.2 (fun z => ?_)
  by_cases hx : x.1.2 = 0
  · by_cases hzx : z = x
    · -- the point `x` itself: the values near `x` are small
      rw [hzx]
      have hb0 : niemytzkiBump x i yp x = 0 := by
        unfold niemytzkiBump
        simp
      unfold ContinuousAt
      rw [Metric.tendsto_nhds, hb0]
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
      have hNpos : (0 : ℝ) < N := lt_trans (one_div_pos.2 hε) hN
      have hN' : 0 < N := by exact_mod_cast hNpos
      have hk0 : 0 < i * N := Nat.mul_pos hi hN'
      have hNε : 1 < ε * N := by
        rw [div_lt_iff₀ hε] at hN
        linarith
      have hsmall : 1 / ((i * N : ℕ) : ℝ) < ε * (1 / (i : ℝ)) := by
        push_cast
        rw [div_lt_iff₀ (mul_pos hiR hNpos)]
        have e : ε * (1 / (i : ℝ)) * ((i : ℝ) * N) = ε * N := by
          field_simp
        linarith
      have hV : tangentDisc x.1.1 (1 / ((i * N : ℕ) : ℝ)) ∪ {x} ∈ niemytzkiNbhd x :=
        Or.inl ⟨hx, i * N, hk0, rfl⟩
      refine Filter.eventually_of_mem (niemytzki_mem_nhds' hV) ?_
      intro w hw
      have hwnn := (niemytzkiBump_mem_Icc x i hi yp hyp w).1
      rw [Real.dist_eq, sub_zero, abs_of_nonneg hwnn]
      rcases hw with hw | hw
      · by_cases hwx : w = x
        · rw [hwx, hb0]
          exact hε
        · have hwT : w ∈ tangentDisc x.1.1 (1 / (i : ℝ)) :=
            n45_tangent_mono (n45_one_div_le hi (Nat.le_mul_of_pos_right i hN')) hw
          have hwb : w ∈ niemytzkiBaseSet x i := by
            simp only [niemytzkiBaseSet, ite_eq_left hx]
            exact Or.inl hwT
          rw [niemytzkiBump_of_base x i hi yp hyp w hwb hwx]
          have hw2 : 0 < w.1.2 := n45_pos_of_mem_tangentDisc hw
          have hD : (w.1.1 - x.1.1) ^ 2 + (w.1.2 - 1 / ((i * N : ℕ) : ℝ)) ^ 2
              < (1 / ((i * N : ℕ) : ℝ)) ^ 2 := hw
          have hS : (w.1.1 - x.1.1) ^ 2 + (w.1.2 - x.1.2) ^ 2
              < 2 * (1 / ((i * N : ℕ) : ℝ)) * (w.1.2 - x.1.2) := by
            rw [hx]
            nlinarith [hD]
          have hd : 0 < w.1.2 - x.1.2 := by
            rw [hx, sub_zero]
            exact hw2
          have hden : 0 < 2 * (1 / (i : ℝ)) * (w.1.2 - x.1.2) :=
            mul_pos (mul_pos two_pos hr) hd
          have hmul := mul_lt_mul_of_pos_right hsmall (mul_pos two_pos hd)
          unfold niemytzkiKappa
          rw [ite_eq_left hx, div_lt_iff₀ hden]
          nlinarith [hmul, hS]
      · rw [mem_singleton_iff.1 hw, hb0]
        exact hε
    · by_cases hz : z.1.2 = 0
      · -- `z ∈ L₁ \ {x}`: the function is `1` on a neighbourhood of `z`
        have hδ : 0 < |z.1.1 - x.1.1| := by
          apply abs_pos.2
          intro h
          apply hzx
          exact Subtype.ext (Prod.ext (by linarith) (by rw [hz, hx]))
        obtain ⟨k, hk, hks⟩ := n45_exists_index_small
          (lt_min (div_pos hδ (by norm_num : (0 : ℝ) < 4))
            (div_pos (pow_pos hδ 2) (mul_pos (by norm_num : (0 : ℝ) < 16) hr)))
        have hk1 : 4 * (1 / (k : ℝ)) ≤ |z.1.1 - x.1.1| := by
          have h := lt_of_lt_of_le hks (min_le_left _ _)
          linarith
        have hk2 : 16 * (1 / (i : ℝ)) * (1 / (k : ℝ)) ≤ |z.1.1 - x.1.1| ^ 2 := by
          have h := lt_of_lt_of_le hks (min_le_right _ _)
          rw [lt_div_iff₀ (mul_pos (by norm_num) hr)] at h
          nlinarith [h]
        have hV : tangentDisc z.1.1 (1 / (k : ℝ)) ∪ {z} ∈ niemytzkiNbhd z :=
          Or.inl ⟨hz, k, hk, rfl⟩
        have hbz : ∀ w ∈ tangentDisc z.1.1 (1 / (k : ℝ)) ∪ {z},
            niemytzkiBump x i yp w = 1 := by
          intro w hw
          rcases hw with hw | hw
          · have hw2 : 0 < w.1.2 := n45_pos_of_mem_tangentDisc hw
            have hwx : w ≠ x := by
              intro h
              rw [h, hx] at hw2
              exact lt_irrefl _ hw2
            have hwb : w ∉ niemytzkiBaseSet x i := by
              intro hb
              simp only [niemytzkiBaseSet, ite_eq_left hx] at hb
              rcases hb with hb | hb
              · have hks0 : (0 : ℝ) < 1 / (k : ℝ) := one_div_pos.2 (by exact_mod_cast hk)
                exact niemytzki_tangent_disjoint hks0 hr hw hb hk1 hk2
              · exact hwx (mem_singleton_iff.1 hb)
            unfold niemytzkiBump
            rw [ite_eq_right hwx, ite_eq_right hwb]
          · rw [mem_singleton_iff.1 hw]
            have hwb : z ∉ niemytzkiBaseSet x i := by
              intro hb
              simp only [niemytzkiBaseSet, ite_eq_left hx] at hb
              rcases hb with hb | hb
              · have hb' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 :=
                  hb
                rw [hz] at hb'
                nlinarith [sq_nonneg (z.1.1 - x.1.1)]
              · exact hzx (mem_singleton_iff.1 hb)
            unfold niemytzkiBump
            rw [ite_eq_right hzx, ite_eq_right hwb]
        apply (continuousAt_const : ContinuousAt (fun _ : NiemytzkiPlane => (1 : ℝ)) z).congr
        exact Filter.eventually_of_mem (niemytzki_mem_nhds' hV) (fun w hw => (hbz w hw).symm)
      · -- `z ∈ L₂`: near `z` the function is `min(1, κ)`, which is continuous there
        have hpos : 0 < z.1.2 := lt_of_le_of_ne (n45_nonneg z) (Ne.symm hz)
        have hκ : ContinuousAt (fun p : ℝ × ℝ => niemytzkiKappa x i p) z.1 := by
          have hne : 2 * (1 / (i : ℝ)) * (z.1.2 - x.1.2) ≠ 0 := by
            rw [hx, sub_zero]
            exact (mul_pos (mul_pos two_pos hr) hpos).ne'
          have c1 : Continuous (fun p : ℝ × ℝ => (p.1 - x.1.1) ^ 2 + (p.2 - x.1.2) ^ 2) := by
            fun_prop
          have c2 : Continuous (fun p : ℝ × ℝ => 2 * (1 / (i : ℝ)) * (p.2 - x.1.2)) := by
            fun_prop
          have hk := c1.continuousAt.div c2.continuousAt hne
          simp only [niemytzkiKappa, ite_eq_left hx]
          exact hk
        have hF : ContinuousAt (fun p : ℝ × ℝ => min (1 : ℝ) (niemytzkiKappa x i p)) z.1 :=
          (continuous_fst.min continuous_snd).continuousAt.comp (continuousAt_const.prodMk hκ)
        have hcomp : ContinuousAt (fun w : NiemytzkiPlane => min (1 : ℝ) (niemytzkiKappa x i w.1)) z :=
          hF.comp (niemytzki_coe_continuousAt' z)
        refine hcomp.congr ?_
        obtain ⟨k, hk, hks⟩ := n45_exists_index_small hpos
        have hV : centredDisc z (1 / (k : ℝ)) ∈ niemytzkiNbhd z := Or.inr ⟨hpos, k, hk, rfl⟩
        refine Filter.eventually_of_mem (niemytzki_mem_nhds' hV) ?_
        intro w hw
        have hw' : (w.1.1 - z.1.1) ^ 2 + (w.1.2 - z.1.2) ^ 2 < (1 / (k : ℝ)) ^ 2 := hw
        have hw2 : 0 < w.1.2 := by
          have h := abs_lt.1 (n45_abs_lt_of_sq (by positivity) hw').2
          linarith [h.1, h.2]
        exact (niemytzkiBump_eq_min_L1 x i hi hx yp hyp w hw2).symm
  · -- `x ∈ L₂`: the formula `min(1, |xy|·i)` holds on the whole plane
    have heq : niemytzkiBump x i yp = fun w => min (1 : ℝ) (niemytzkiKappa x i w.1) := by
      funext w
      exact niemytzkiBump_eq_min_L2 x i hi hx yp hyp w
    rw [heq]
    have hk : Continuous (fun p : ℝ × ℝ => min (1 : ℝ) (niemytzkiKappa x i p)) := by
      simp only [niemytzkiKappa, ite_eq_right hx]
      apply Continuous.min continuous_const
      apply Continuous.div_const
      unfold euclidDist
      fun_prop
    exact hk.continuousAt.comp (niemytzki_coe_continuousAt' z)

end Engelking

end I1_4_5

section I1_4_6

open Set Topology
namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.4.6. In the space of 1.1.8 (an infinite set with the topology `cofiniteAtPoint x₀`),
every continuous real-valued function is constant outside some countable subset of the space. -/
theorem exists_countable_eq_of_continuous_cofiniteAtPoint (x₀ : X) [Infinite X] (f : X → ℝ)
    (hf : @Continuous X ℝ (cofiniteAtPoint x₀) _ f) :
    ∃ X₀ : Set X, X₀.Countable ∧ ∀ x ∈ X₀ᶜ, f x = f x₀ := by
  classical
  let _inst : TopologicalSpace X := cofiniteAtPoint x₀
  have hf' : Continuous f := hf
  -- A closed set missing `x₀` is finite: its complement is open and contains `x₀`,
  -- so it must have finite complement.
  have hfin : ∀ A : Set X, IsClosed A → x₀ ∉ A → A.Finite := by
    intro A hA hx
    have hopen : IsOpen Aᶜ := isOpen_compl_iff.2 hA
    rcases (isOpen_cofiniteAtPoint_iff x₀ Aᶜ).1 hopen with h | h
    · exact absurd (mem_compl hx) h
    · simpa using h
  -- The sets `S n = {x | 1/(n+1) ≤ |f x - f x₀|}` are closed and avoid `x₀`.
  let S : ℕ → Set X := fun n => {x | 1 / ((n : ℝ) + 1) ≤ |f x - f x₀|}
  have hSc : ∀ n, IsClosed (S n) := fun n =>
    isClosed_le continuous_const (continuous_abs.comp (hf'.sub continuous_const))
  have hSx : ∀ n, x₀ ∉ S n := by
    intro n h
    have h' : 1 / ((n : ℝ) + 1) ≤ 0 := by simpa [S, sub_self] using h
    linarith [show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity]
  refine ⟨⋃ n, S n, Set.countable_iUnion fun n => (hfin _ (hSc n) (hSx n)).countable, ?_⟩
  intro x hx
  have hlt : ∀ n : ℕ, |f x - f x₀| < 1 / ((n : ℝ) + 1) := by
    intro n
    have hn : x ∉ S n := fun h => hx (Set.mem_iUnion.2 ⟨n, h⟩)
    have := hn
    simp only [S, Set.mem_ofPred_eq, not_le] at this
    exact this
  by_contra hne
  have hpos : 0 < |f x - f x₀| := abs_pos.2 (sub_ne_zero.2 hne)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
  linarith [hlt n]

end Engelking

end I1_4_6

section I1_4_7

/-!
## Engelking 1.4.7: uniform limits of continuous functions

Item ids refer to `items/1.4.json`. Glossary conventions are as in `Engelking/Glossary/S1_4.lean`.
-/

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.4.7. A uniform limit of a sequence of continuous real-valued functions on `X`
is a continuous real-valued function. -/
theorem continuous_of_isUniformLimit_of_continuous {f : ℕ → X → ℝ} {g : X → ℝ}
    (hf : ∀ i, Continuous (f i)) (hg : IsUniformLimit f g) :
    Continuous g := by
  -- Continuity at each point, via the book's epsilon/3 argument.
  refine continuous_iff_continuousAt.2 fun x0 => ?_
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  -- Choose k so that `f k` is within ε/3 of `g` everywhere (book's (1)).
  obtain ⟨k, hk⟩ := hg (ε / 3) (by positivity)
  -- `f k` is continuous at `x0`: a neighbourhood `U` of `x0` on which `f k` moves by less
  -- than ε/3 (book's (2)).
  have hU : ∀ᶠ x' in 𝓝 x0, dist (f k x') (f k x0) < ε / 3 :=
    Metric.tendsto_nhds.1 (hf k).continuousAt (ε / 3) (by positivity)
  filter_upwards [hU] with x' hx'
  have h1 : |g x0 - f k x0| < ε / 3 := hk x0 k le_rfl
  have h2 : |g x' - f k x'| < ε / 3 := hk x' k le_rfl
  rw [Real.dist_eq] at hx' ⊢
  obtain ⟨a1, a2⟩ := abs_lt.1 h1
  obtain ⟨b1, b2⟩ := abs_lt.1 h2
  obtain ⟨c1, c2⟩ := abs_lt.1 hx'
  exact abs_lt.2 ⟨by linarith, by linarith⟩

/-- Engelking 1.4.7. A uniform limit of a sequence of continuous functions from `X` to the unit
interval `I` is a real-valued function that is a continuous function from `X` to `I`: it is the
underlying real function of some continuous `I`-valued function on `X`. -/
theorem exists_continuous_unitInterval_of_isUniformLimitI {f : ℕ → X → unitInterval} {g : X → ℝ}
    (hf : ∀ i, Continuous (f i)) (hg : IsUniformLimitI f g) :
    ∃ h : X → unitInterval, Continuous h ∧ ∀ x, ((h x : unitInterval) : ℝ) = g x := by
  -- The real-valued limit is continuous, by the first theorem applied to the real parts.
  have hgc : Continuous g :=
    continuous_of_isUniformLimit_of_continuous
      (f := fun i x => ((f i x : unitInterval) : ℝ))
      (fun i => continuous_subtypeVal.comp (hf i)) hg
  -- The limit takes values in `[0, 1]`: approximating terms lie there, and the limit is
  -- within any positive distance of them.
  have hb : ∀ x, g x ∈ Set.Icc (0 : ℝ) 1 := by
    intro x
    constructor
    · by_contra hneg
      push Not at hneg
      obtain ⟨k, hk⟩ := hg (-g x) (by linarith)
      have this : |g x - ((f k x : unitInterval) : ℝ)| < -g x := hk x k le_rfl
      have h0 : (0 : ℝ) ≤ ((f k x : unitInterval) : ℝ) := (f k x).property.1
      obtain ⟨d1, d2⟩ := abs_lt.1 this
      linarith
    · by_contra hgt
      push Not at hgt
      obtain ⟨k, hk⟩ := hg (g x - 1) (by linarith)
      have this : |g x - ((f k x : unitInterval) : ℝ)| < g x - 1 := hk x k le_rfl
      have h1 : ((f k x : unitInterval) : ℝ) ≤ 1 := (f k x).property.2
      obtain ⟨d1, d2⟩ := abs_lt.1 this
      linarith
  exact ⟨fun x => ⟨g x, hb x⟩, hgc.subtype_mk hb, fun x => rfl⟩

end Engelking

end I1_4_7

section I1_4_8

open Set Topology

namespace Engelking

universe u v w

variable {X : Type u} {S : Type v} {Y : S → Type w} [∀ s, TopologicalSpace (Y s)]

/-- Engelking 1.4.8. For a family of mappings `f s : X → Y s`, each `f s` is continuous with
respect to the topology generated by the base `mapGenBase f`. -/
theorem topologyGeneratedByMaps_continuous (f : ∀ s, X → Y s) (s : S) :
    @Continuous X (Y s) (topologyGeneratedByMaps f) _ (f s) := by
  -- Each `f s` is continuous: the preimage of an open `V ⊆ Y s` is the basic set
  -- `f s ⁻¹' V`, obtained with `t = {s}` and all other factors `univ`.
  classical
  rw [continuous_def]
  intro V hV
  refine TopologicalSpace.GenerateOpen.basic _ ⟨{s}, Function.update (fun r => (univ : Set (Y r))) s V, ?_, ?_⟩
  · intro r
    by_cases h : r = s
    · subst h; simpa using hV
    · simp [Function.update_of_ne h]
  · ext x; simp

/-- Engelking 1.4.8. The topology generated by the base `mapGenBase f` is coarser than every
topology on `X` that makes all the mappings `f s` continuous. -/
theorem topologyGeneratedByMaps_coarsest (f : ∀ s, X → Y s) (O : TopologicalSpace X)
    (hO : ∀ s, @Continuous X (Y s) O _ (f s)) :
    Finer O (topologyGeneratedByMaps f) := by
  -- Every open set of the generated topology is open for `O`; we check this on generators
  -- (the finite intersections of preimages) and close under intersections and unions.
  intro U hU
  induction hU with
  | basic u hu =>
    obtain ⟨t, V, hV, rfl⟩ := hu
    exact isOpen_biInter_finset fun s _ => (hO s).isOpen_preimage _ (hV s)
  | univ => exact isOpen_univ
  | inter a b _ _ ha hb => exact ha.inter hb
  | sUnion S _ ih => exact isOpen_sUnion ih

/-- Engelking 1.4.8. Among all topologies on `X` making every mapping `f s` continuous there is
a coarsest one. -/
theorem exists_coarsest_topology_continuous_maps (f : ∀ s, X → Y s) :
    ∃ O : TopologicalSpace X, (∀ s, @Continuous X (Y s) O _ (f s)) ∧
      ∀ O' : TopologicalSpace X, (∀ s, @Continuous X (Y s) O' _ (f s)) → Finer O' O := by
  refine ⟨topologyGeneratedByMaps f, topologyGeneratedByMaps_continuous f, ?_⟩
  intro O' hO'
  exact topologyGeneratedByMaps_coarsest f O' hO'

/-- Engelking 1.4.8. The family `mapGenBase f` of finite intersections of preimages of open sets
satisfies the base axioms (B1) and (B2). -/
theorem baseAxioms_mapGenBase (f : ∀ s, X → Y s) : BaseAxioms (mapGenBase f) := by
  -- The family is closed under finite intersections: pool the index sets and intersect the
  -- open sets factorwise, using `univ` where an index is absent from one of the two.
  have hinter : ∀ U₁ ∈ mapGenBase f, ∀ U₂ ∈ mapGenBase f, U₁ ∩ U₂ ∈ mapGenBase f := by
    rintro U₁ ⟨t₁, V₁, hV₁, rfl⟩ U₂ ⟨t₂, V₂, hV₂, rfl⟩
    classical
    refine ⟨t₁ ∪ t₂, fun s => (if s ∈ t₁ then V₁ s else univ) ∩ (if s ∈ t₂ then V₂ s else univ),
      ?_, ?_⟩
    · intro s
      apply IsOpen.inter <;> split_ifs
      all_goals first | exact hV₁ s | exact hV₂ s | exact isOpen_univ
    · ext x
      simp only [mem_inter_iff, mem_iInter₂, mem_preimage, Finset.mem_union]
      constructor
      · rintro ⟨h₁, h₂⟩ s hs
        rcases hs with hs | hs
        · have := h₁ s hs
          simp only [hs, ↓reduceIte]
          by_cases hs₂ : s ∈ t₂
          · simp only [hs₂, ↓reduceIte]; exact ⟨this, h₂ s hs₂⟩
          · simp only [hs₂, ↓reduceIte]; exact ⟨this, trivial⟩
        · have := h₂ s hs
          simp only [hs, ↓reduceIte]
          by_cases hs₁ : s ∈ t₁
          · simp only [hs₁, ↓reduceIte]; exact ⟨h₁ s hs₁, this⟩
          · simp only [hs₁, ↓reduceIte]; exact ⟨trivial, this⟩
      · intro h
        constructor
        · intro s hs
          have := (h s (Or.inl hs)).1
          simpa [hs] using this
        · intro s hs
          have := (h s (Or.inr hs)).2
          simpa [hs] using this
  refine ⟨fun U₁ h₁ U₂ h₂ x hx => ⟨U₁ ∩ U₂, hinter U₁ h₁ U₂ h₂, hx, subset_rfl⟩, fun x => ?_⟩
  exact ⟨univ, ⟨∅, fun _ => univ, fun _ => isOpen_univ, by simp⟩, mem_univ x⟩

/-- Engelking 1.4.8. The topology generated by the base `mapGenBase f` is the topology that has
`mapGenBase f` as its base. -/
theorem topologyGeneratedByMaps_eq_topologyOfBase (f : ∀ s, X → Y s) :
    topologyGeneratedByMaps f = topologyOfBase (mapGenBase f) := by
  -- Both sides are the same definition: `topologyOfBase B` is by definition `generateFrom B`.
  rfl

end Engelking

end I1_4_8

section I1_4_9

open Set Topology
namespace Engelking

universe u v w

/-- Engelking 1.4.9. Let `Y` carry the topology generated by a family of mappings `g s : Y → Ys s`.
A mapping `f : X → Y` is continuous exactly when each composite `g s ∘ f` is continuous. -/
theorem continuous_iff_forall_continuous_comp_of_isGeneratedByMaps
    {X : Type u} {S : Type v} {Ys : S → Type w} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [∀ s, TopologicalSpace (Ys s)]
    (g : ∀ s, Y → Ys s) (hg : IsGeneratedByMaps g) (f : X → Y) :
    Continuous f ↔ ∀ s, Continuous (g s ∘ f) := by
  -- Rewrite the topology of `Y` as the infimum of the pulled-back topologies; then continuity
  -- into an infimum is continuity into each member, and continuity into an induced topology
  -- is continuity of the composite.
  rw [isGeneratedByMaps_iff] at hg
  subst hg
  simp only [continuous_iInf_rng, continuous_induced_rng]

end Engelking

end I1_4_9

section I1_4_D_F_sigma_preimage

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.D.F-sigma-preimage. For a continuous mapping `f : X → Y`, the inverse image
of an `F_σ`-set in `Y` is an `F_σ`-set in `X`. -/
theorem isFsigma_preimage {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) {B : Set Y} (hB : IsFsigma B) :
    IsFsigma (f ⁻¹' B) := by
  -- Write `B` as a countable union of closed sets; each `f⁻¹' (F n)` is closed by continuity,
  -- and preimages commute with unions.
  obtain ⟨F, hF, rfl⟩ := hB
  exact ⟨fun n => f ⁻¹' F n, fun n => (hF n).preimage hf, preimage_iUnion⟩

/-- Engelking 1.4.D.F-sigma-preimage. For a continuous mapping `f : X → Y`, the inverse image
of a `G_δ`-set in `Y` is a `G_δ`-set in `X`. -/
theorem isGδ_preimage {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) {B : Set Y} (hB : IsGδ B) :
    IsGδ (f ⁻¹' B) := by
  -- Mathlib already knows that preimages of G_δ sets under continuous maps are G_δ.
  exact hB.preimage hf

end Engelking

end I1_4_D_F_sigma_preimage

section I1_4_D_composition_continuous

open Set Topology

namespace Engelking

universe u v w

/-- Engelking 1.4.D.composition-continuous. For mappings `f : X → Y` and `g : Y → Z`, the preimage
under the composite `g ∘ f` of a set `U` is the preimage under `f` of the preimage under `g` of `U`.
This is the identity used in the book's proof. -/
theorem comp_preimage_eq_preimage_preimage {X : Type u} {Y : Type v} {Z : Type w}
    (f : X → Y) (g : Y → Z) (U : Set Z) :
    (g ∘ f) ⁻¹' U = f ⁻¹' (g ⁻¹' U) := by
  -- A point `x` lies in the left side iff `g (f x) ∈ U`, which is the right-hand condition.
  rfl

/-- Engelking 1.4.D.composition-continuous. If `f : X → Y` and `g : Y → Z` are continuous mappings
of topological spaces, then their composite `g ∘ f` is a continuous mapping of `X` to `Z`. -/
theorem continuous_comp_of_continuous {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    (f : X → Y) (g : Y → Z) (hf : Continuous f) (hg : Continuous g) :
    Continuous (g ∘ f) := by
  -- For open `U ⊆ Z`, `(g ∘ f)⁻¹' U = f⁻¹' (g⁻¹' U)` is open: `g⁻¹' U` is open by continuity
  -- of `g`, and its preimage under `f` is open by continuity of `f`.
  exact hg.comp hf

end Engelking

end I1_4_D_composition_continuous

section I1_4_D_abs_of_continuous_function

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.4.D.abs-of-continuous-function. If `f : X → ℝ` is a continuous function on a
topological space `X`, then the function `x ↦ |f x|` is also continuous. -/
theorem continuous_abs_comp {X : Type u} [TopologicalSpace X] (f : X → ℝ) (hf : Continuous f) :
    Continuous (fun x => |f x|) := by
  -- `|f|` is the composite of `f` with the absolute value, which is continuous on `ℝ`.
  exact continuous_comp_of_continuous f (fun y : ℝ => |y|) hf continuous_abs

end Engelking

end I1_4_D_abs_of_continuous_function

section I1_4_D_arithmetic_of_continuous_functions

open Set Topology

namespace Engelking

universe u

/-! Real-valued continuous functions. -/

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. The pointwise sum of two continuous
real-valued functions is continuous. -/
theorem continuous_add_real {X : Type u} [TopologicalSpace X]
    (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => f x + g x) := by
  exact hf.add hg

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. The pointwise difference of two continuous
real-valued functions is continuous. -/
theorem continuous_sub_real {X : Type u} [TopologicalSpace X]
    (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => f x - g x) := by
  exact hf.sub hg

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. The pointwise product of two continuous
real-valued functions is continuous. -/
theorem continuous_mul_real {X : Type u} [TopologicalSpace X]
    (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => f x * g x) := by
  exact hf.mul hg

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. The pointwise minimum of two continuous
real-valued functions is continuous. -/
theorem continuous_min_real {X : Type u} [TopologicalSpace X]
    (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => min (f x) (g x)) := by
  exact hf.min hg

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. The pointwise maximum of two continuous
real-valued functions is continuous. -/
theorem continuous_max_real {X : Type u} [TopologicalSpace X]
    (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => max (f x) (g x)) := by
  exact hf.max hg

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. For a real number `t` and a continuous
real-valued function `f`, the function `x ↦ t * f x` is continuous. -/
theorem continuous_const_mul_real {X : Type u} [TopologicalSpace X]
    (t : ℝ) (f : X → ℝ) (hf : Continuous f) :
    Continuous (fun x => t * f x) := by
  exact hf.const_mul t

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. If a continuous real-valued function
vanishes at no point, then its pointwise reciprocal is continuous. -/
theorem continuous_inv_real_of_ne_zero {X : Type u} [TopologicalSpace X]
    (f : X → ℝ) (hf : Continuous f) (hne : ∀ x, f x ≠ 0) :
    Continuous (fun x => 1 / f x) := by
  simp only [one_div]
  exact hf.inv₀ hne

/-! Functions into the unit interval `I`. The operations that are always performable in `I`
(minimum, maximum, product) are stated without side hypotheses; for the others the result is
required to lie in `I` (the "provided the operations are performable" clause). -/

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. The pointwise
minimum of two continuous `I`-valued functions is continuous as an `I`-valued function. -/
theorem continuous_min_unitInterval {X : Type u} [TopologicalSpace X]
    (f g : X → unitInterval) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => (⟨min (f x : ℝ) (g x : ℝ), by
      constructor
      · exact le_min (f x).2.1 (g x).2.1
      · exact (min_le_left _ _).trans (f x).2.2⟩ : unitInterval)) := by
  exact Continuous.subtype_mk ((continuous_subtypeVal.comp hf).min (continuous_subtypeVal.comp hg)) _

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. The pointwise
maximum of two continuous `I`-valued functions is continuous as an `I`-valued function. -/
theorem continuous_max_unitInterval {X : Type u} [TopologicalSpace X]
    (f g : X → unitInterval) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => (⟨max (f x : ℝ) (g x : ℝ), by
      constructor
      · exact (le_max_left _ _).trans' (f x).2.1
      · exact max_le (f x).2.2 (g x).2.2⟩ : unitInterval)) := by
  exact Continuous.subtype_mk ((continuous_subtypeVal.comp hf).max (continuous_subtypeVal.comp hg)) _

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. The pointwise
product of two continuous `I`-valued functions is continuous as an `I`-valued function. -/
theorem continuous_mul_unitInterval {X : Type u} [TopologicalSpace X]
    (f g : X → unitInterval) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => (⟨(f x : ℝ) * (g x : ℝ), by
      constructor
      · exact mul_nonneg (f x).2.1 (g x).2.1
      · nlinarith [(f x).2.1, (f x).2.2, (g x).2.1, (g x).2.2]⟩ : unitInterval)) := by
  exact Continuous.subtype_mk ((continuous_subtypeVal.comp hf).mul (continuous_subtypeVal.comp hg)) _

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. If the pointwise
sum of two continuous `I`-valued functions lies in `I`, the sum is continuous as an `I`-valued
function. -/
theorem continuous_add_unitInterval {X : Type u} [TopologicalSpace X]
    (f g : X → unitInterval) (hf : Continuous f) (hg : Continuous g)
    (hperf : ∀ x, (f x : ℝ) + (g x : ℝ) ∈ unitInterval) :
    Continuous (fun x => (⟨(f x : ℝ) + (g x : ℝ), hperf x⟩ : unitInterval)) := by
  exact Continuous.subtype_mk ((continuous_subtypeVal.comp hf).add (continuous_subtypeVal.comp hg)) _

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. If the pointwise
difference of two continuous `I`-valued functions lies in `I`, the difference is continuous as an
`I`-valued function. -/
theorem continuous_sub_unitInterval {X : Type u} [TopologicalSpace X]
    (f g : X → unitInterval) (hf : Continuous f) (hg : Continuous g)
    (hperf : ∀ x, (f x : ℝ) - (g x : ℝ) ∈ unitInterval) :
    Continuous (fun x => (⟨(f x : ℝ) - (g x : ℝ), hperf x⟩ : unitInterval)) := by
  exact Continuous.subtype_mk ((continuous_subtypeVal.comp hf).sub (continuous_subtypeVal.comp hg)) _

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. For a real number
`t` such that `t * f x ∈ I` for all `x`, the function `x ↦ t * f x` is continuous as an
`I`-valued function. -/
theorem continuous_const_mul_unitInterval {X : Type u} [TopologicalSpace X]
    (t : ℝ) (f : X → unitInterval) (hf : Continuous f)
    (hperf : ∀ x, t * (f x : ℝ) ∈ unitInterval) :
    Continuous (fun x => (⟨t * (f x : ℝ), hperf x⟩ : unitInterval)) := by
  exact Continuous.subtype_mk ((continuous_subtypeVal.comp hf).const_mul t) _

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. If an
`I`-valued continuous function vanishes at no point and its pointwise reciprocal lies in `I`, the
reciprocal is continuous as an `I`-valued function. -/
theorem continuous_inv_unitInterval {X : Type u} [TopologicalSpace X]
    (f : X → unitInterval) (hf : Continuous f) (hne : ∀ x, (f x : ℝ) ≠ 0)
    (hperf : ∀ x, 1 / (f x : ℝ) ∈ unitInterval) :
    Continuous (fun x => (⟨1 / (f x : ℝ), hperf x⟩ : unitInterval)) := by
  exact Continuous.subtype_mk (Continuous.div continuous_const (continuous_subtypeVal.comp hf) hne) _

end Engelking

end I1_4_D_arithmetic_of_continuous_functions

section I1_4_D_composition_closed_open

open Set Topology

namespace Engelking

universe u v w

/-- Engelking 1.4.D.composition-closed-open. The composite of two closed mappings `f : X → Y`
and `g : Y → Z` is a closed mapping `g ∘ f : X → Z`. -/
theorem isClosedMapping_comp {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : IsClosedMapping f) (hg : IsClosedMapping g) :
    IsClosedMapping (g ∘ f) := by
  -- Continuity is preserved by composition; the image of a closed set under `g ∘ f`
  -- is the image under `g` of its image under `f`, which is closed at each step.
  refine ⟨hg.1.comp hf.1, fun A hA => ?_⟩
  rw [Set.image_comp]
  exact hg.2 _ (hf.2 A hA)

/-- Engelking 1.4.D.composition-closed-open. The composite of two open mappings `f : X → Y`
and `g : Y → Z` is an open mapping `g ∘ f : X → Z`. -/
theorem isOpenMapping_comp {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : IsOpenMapping f) (hg : IsOpenMapping g) :
    IsOpenMapping (g ∘ f) := by
  -- Same argument with open sets in place of closed ones.
  refine ⟨hg.1.comp hf.1, fun A hA => ?_⟩
  rw [Set.image_comp]
  exact hg.2 _ (hf.2 A hA)

end Engelking

end I1_4_D_composition_closed_open

section I1_4_D_continuous_iff_at_each_point

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.D.continuous-iff-at-each-point. A mapping of spaces is continuous exactly when
it is continuous at every point of the domain, in the sense of `ContinuousAtPt`. -/
theorem mapping_continuous_iff_forall_continuousAtPt {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ x : X, ContinuousAtPt f x :=
  -- Global continuity is the pointwise condition at every point; this is the glossary bridge
  -- between `ContinuousAtPt` (open neighbourhoods) and Mathlib's `ContinuousAt`.
  Engelking.continuous_iff_forall_continuousAtPt

end Engelking

end I1_4_D_continuous_iff_at_each_point

section I1_4_D_homeomorphic_is_equivalence

open Set Topology
namespace Engelking

universe u v w

/-- Engelking 1.4.D.homeomorphic-is-equivalence. The identity mapping of any space is a
homeomorphism. -/
theorem isHomeomorphism_id (X : Type u) [TopologicalSpace X] :
    IsHomeomorphism (id : X → X) := by
  exact isHomeomorphism_iff_exists_homeomorph.2 ⟨Homeomorph.refl X, rfl⟩

/-- Engelking 1.4.D.homeomorphic-is-equivalence. If `f` is a homeomorphism and `g` is its inverse
mapping (the two-sided inverse of the bijection `f`), then `g` is a homeomorphism. -/
theorem isHomeomorphism_inverse {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsHomeomorphism f) {g : Y → X} (hgf : ∀ x : X, g (f x) = x)
    (hfg : ∀ y : Y, f (g y) = y) :
    IsHomeomorphism g := by
  -- Pass to a Mathlib homeomorphism `h` with `⇑h = f`; its inverse is `g`.
  obtain ⟨h, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  have hg_eq : g = ⇑h.symm := funext fun y => by
    rw [eq_comm, h.symm_apply_eq]
    exact (hfg y).symm
  exact isHomeomorphism_iff_exists_homeomorph.2 ⟨h.symm, hg_eq.symm⟩

/-- Engelking 1.4.D.homeomorphic-is-equivalence. The composition of two homeomorphisms is a
homeomorphism. -/
theorem isHomeomorphism_comp_of_isHomeomorphism {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : IsHomeomorphism f) (hg : IsHomeomorphism g) :
    IsHomeomorphism (g ∘ f) := by
  obtain ⟨a, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  obtain ⟨b, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hg
  exact isHomeomorphism_iff_exists_homeomorph.2 ⟨a.trans b, rfl⟩

/-- Engelking 1.4.D.homeomorphic-is-equivalence. Reflexivity: every space is homeomorphic to
itself. -/
theorem homeomorphic_refl_space (X : Type u) [TopologicalSpace X] :
    Homeomorphic X X := by
  exact homeomorphic_iff_nonempty.2 ⟨Homeomorph.refl X⟩

/-- Engelking 1.4.D.homeomorphic-is-equivalence. Symmetry: if `X` is homeomorphic to `Y`, then `Y`
is homeomorphic to `X`. -/
theorem homeomorphic_symm_of {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (h : Homeomorphic X Y) : Homeomorphic Y X := by
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 h
  exact homeomorphic_iff_nonempty.2 ⟨e.symm⟩

/-- Engelking 1.4.D.homeomorphic-is-equivalence. Transitivity: if `X` is homeomorphic to `Y` and
`Y` is homeomorphic to `Z`, then `X` is homeomorphic to `Z`. -/
theorem homeomorphic_trans_of {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    (hXY : Homeomorphic X Y) (hYZ : Homeomorphic Y Z) : Homeomorphic X Z := by
  obtain ⟨e₁⟩ := homeomorphic_iff_nonempty.1 hXY
  obtain ⟨e₂⟩ := homeomorphic_iff_nonempty.1 hYZ
  exact homeomorphic_iff_nonempty.2 ⟨e₁.trans e₂⟩

end Engelking

end I1_4_D_homeomorphic_is_equivalence

section I1_4_D_invariant_inverse_invariant_relations

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.D.invariant-inverse-invariant-relations. A property `P` is an inverse invariant of
a class `M` of mappings exactly when its negation is an invariant of `M`. -/
theorem isInverseInvariantOf_iff_isInvariantOf_not (P : SpaceProperty.{u}) (M : MapClass.{u}) :
    IsInverseInvariantOf P M ↔ IsInvariantOf (fun (X : Type u) [TopologicalSpace X] => ¬ P X) M := by
  unfold IsInverseInvariantOf IsInvariantOf
  constructor
  · -- Given `¬P X` and `P Y` for `f : X → Y`, the inverse invariance gives `P X`: contradiction.
    intro h X Y _ _ f hM hc hs hX hY
    exact hX (h X Y f hM hc hs hY)
  · -- The contrapositive of "`¬P X` implies `¬P Y`" is "`P Y` implies `P X`".
    intro h X Y _ _ f hM hc hs hY
    by_contra hX
    exact h X Y f hM hc hs hX hY

/-- Engelking 1.4.D.invariant-inverse-invariant-relations. If `M₁` is contained in `M₂`, then every
invariant of `M₂` is an invariant of `M₁`. -/
theorem isInvariantOf_of_subclass (P : SpaceProperty.{u}) (M₁ M₂ : MapClass.{u})
    (hM : ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
      M₁ X Y f → M₂ X Y f)
    (h : IsInvariantOf P M₂) : IsInvariantOf P M₁ := by
  unfold IsInvariantOf at *
  intro X Y _ _ f hf hc hs hP
  exact h X Y f (hM X Y f hf) hc hs hP

/-- Engelking 1.4.D.invariant-inverse-invariant-relations. If `M₁` is contained in `M₂`, then every
inverse invariant of `M₂` is an inverse invariant of `M₁`. -/
theorem isInverseInvariantOf_of_subclass (P : SpaceProperty.{u}) (M₁ M₂ : MapClass.{u})
    (hM : ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
      M₁ X Y f → M₂ X Y f)
    (h : IsInverseInvariantOf P M₂) : IsInverseInvariantOf P M₁ := by
  unfold IsInverseInvariantOf at *
  intro X Y _ _ f hf hc hs hY
  exact h X Y f (hM X Y f hf) hc hs hY

end Engelking

end I1_4_D_invariant_inverse_invariant_relations

section I1_4_D_topological_property

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.D.topological-property. A topological property is preserved by homeomorphisms in
both directions: a space has it exactly when every space homeomorphic to it has it. -/
theorem topologicalProperty_iff_forall_homeomorphic {P : SpaceProperty.{u}}
    (hP : IsTopologicalProperty P) (X : Type u) [TopologicalSpace X] :
    P X ↔ ∀ (Y : Type u) [TopologicalSpace Y], Homeomorphic X Y → P Y := by
  constructor
  · -- Forward: push `P` along any homeomorphism `X → Y`, using the invariance hypothesis.
    intro hX Y _ hXY
    obtain ⟨f, hf⟩ := hXY
    exact hP X Y f hf hf.1 hf.2.1.2 hX
  · -- Backward: `X` is homeomorphic to itself, so the hypothesis applies to `Y := X`.
    intro h
    exact h X (homeomorphic_refl_space X)

/-- Engelking 1.4.D.topological-property. For the class of homeomorphisms, being an invariant and
being an inverse invariant coincide. -/
theorem isInvariantOf_homeomorphismClass_iff_isInverseInvariantOf {P : SpaceProperty.{u}} :
    IsInvariantOf P homeomorphismClass ↔ IsInverseInvariantOf P homeomorphismClass :=
  isInverseInvariantOf_homeomorphismClass_iff.symm

/-- Engelking 1.4.D.topological-property. A homeomorphism is a bijection, and it carries open sets
to open sets and back, so it matches the open sets of its domain with those of its codomain. -/
theorem bijective_and_isOpen_image_iff_of_isHomeomorphism {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsHomeomorphism f) :
    Function.Bijective f ∧ ∀ U : Set X, IsOpen (f '' U) ↔ IsOpen U := by
  refine ⟨hf.2.1, fun U => ?_⟩
  -- Replace `f` by the underlying map of a Mathlib homeomorphism and use its open-image lemma.
  obtain ⟨h, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  exact h.isOpen_image

/-- Engelking 1.4.D.topological-property. Any property defined from the family of open sets by a
set-theoretic condition that is invariant under bijections is a topological property. -/
theorem isTopologicalProperty_of_openSets_invariant
    (Q : ∀ (X : Type u), Set (Set X) → Prop)
    (hQ : ∀ (X Y : Type u) (e : X → Y), Function.Bijective e →
      ∀ 𝒪 : Set (Set X), Q X 𝒪 ↔ Q Y ((fun U => e '' U) '' 𝒪)) :
    IsTopologicalProperty (fun (X : Type u) [TopologicalSpace X] => Q X {U : Set X | IsOpen U}) := by
  intro X Y _ _ f hf hc hs hQX
  -- A homeomorphism matches open sets with open sets, so the image family is the open sets of `Y`.
  have himg : (fun U => f '' U) '' {U : Set X | IsOpen U} = {V : Set Y | IsOpen V} := by
    ext V
    constructor
    · rintro ⟨U, hU, rfl⟩
      exact ((bijective_and_isOpen_image_iff_of_isHomeomorphism hf).2 U).2 hU
    · intro hV
      refine ⟨f ⁻¹' V, ?_, ?_⟩
      · exact hc.isOpen_preimage V hV
      · exact hs.image_preimage V
  have h1 := (hQ X Y f (bijective_and_isOpen_image_iff_of_isHomeomorphism hf).1
    {U : Set X | IsOpen U}).1 hQX
  rw [himg] at h1
  exact h1

end Engelking

end I1_4_D_topological_property

section I1_4_D_open_set_properties_topological

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.4.D.open-set-properties-topological: a homeomorphism `f` is a one-to-one
correspondence between the points of `X` and those of `Y`. -/
theorem isHomeomorphism_bijective {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsHomeomorphism f) : Function.Bijective f := by
  exact hf.2.1

/-- Engelking 1.4.D.open-set-properties-topological: a homeomorphism `f` preserves openness of
subsets in both directions, i.e. `f(U)` is open in `Y` exactly when `U` is open in `X`. -/
theorem isOpen_image_iff_of_isHomeomorphism {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsHomeomorphism f) (U : Set X) : IsOpen (f '' U) ↔ IsOpen U := by
  obtain ⟨h, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  exact h.isOpen_image

/-- Engelking 1.4.D.open-set-properties-topological: a homeomorphism `f` induces a one-to-one
correspondence between the open sets of `X` and those of `Y`: the map `U ↦ f(U)` is injective on
open sets of `X` (surjectivity onto the open sets of `Y` is the next statement). -/
theorem injOn_image_isOpen_of_isHomeomorphism {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsHomeomorphism f) :
    Set.InjOn (fun U : Set X => f '' U) {U : Set X | IsOpen U} := by
  intro U _ V _ hUV
  exact Set.image_injective.2 hf.2.1.injective hUV

/-- Engelking 1.4.D.open-set-properties-topological: under images by a homeomorphism `f`, the
open sets of `X` are carried exactly onto the open sets of `Y`. -/
theorem image_setOf_isOpen_eq_of_isHomeomorphism {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsHomeomorphism f) :
    (fun U : Set X => f '' U) '' {U : Set X | IsOpen U} = {V : Set Y | IsOpen V} := by
  obtain ⟨h, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  ext V
  constructor
  · rintro ⟨U, hU, rfl⟩
    exact h.isOpen_image.2 hU
  · intro hV
    refine ⟨⇑h ⁻¹' V, ?_, ?_⟩
    · exact h.continuous.isOpen_preimage V hV
    · exact Set.image_preimage_eq V h.surjective

/-- Engelking 1.4.D.open-set-properties-topological: a property `Q` of a space that is phrased
purely in terms of its family of open sets and set theory (here, `Q Z 𝒪` depends only on the set
`Z` and the family `𝒪` of subsets, and is invariant under relabelling the points by a bijection)
takes the same truth value on homeomorphic spaces. -/
theorem open_set_property_topological
    (Q : ∀ (Z : Type u), Set (Set Z) → Prop)
    (hQ : ∀ (Z W : Type u) (e : Z ≃ W) (𝒪 : Set (Set Z)),
      Q Z 𝒪 ↔ Q W ((fun U : Set Z => (⇑e) '' U) '' 𝒪))
    (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hf : IsHomeomorphism f) :
    Q X {U : Set X | IsOpen U} ↔ Q Y {V : Set Y | IsOpen V} := by
  obtain ⟨h, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  have himg : (fun U : Set X => (⇑h.toEquiv) '' U) '' {U : Set X | IsOpen U} =
      {V : Set Y | IsOpen V} := image_setOf_isOpen_eq_of_isHomeomorphism hf
  have key := hQ X Y h.toEquiv {U : Set X | IsOpen U}
  rw [himg] at key
  exact key

/-- Engelking 1.4.D.open-set-properties-topological: the same invariance, packaged as a statement
that the space property `Z ↦ Q Z {open sets of Z}` is a topological property. -/
theorem isTopologicalProperty_of_open_set_invariant
    (Q : ∀ (Z : Type u), Set (Set Z) → Prop)
    (hQ : ∀ (Z W : Type u) (e : Z ≃ W) (𝒪 : Set (Set Z)),
      Q Z 𝒪 ↔ Q W ((fun U : Set Z => (⇑e) '' U) '' 𝒪)) :
    IsTopologicalProperty (fun (Z : Type u) [TopologicalSpace Z] => Q Z {U : Set Z | IsOpen U}) := by
  intro X Y _ _ f hf _ _ hX
  exact (open_set_property_topological Q hQ X Y f hf).1 hX

end Engelking

end I1_4_D_open_set_properties_topological

section I1_4_D_real_valued_continuity_criterion

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.D.real-valued-continuity-criterion. A real-valued function on a space `X` is
continuous exactly when, at every point and for every positive tolerance, some neighbourhood of the
point keeps the values within that tolerance of the value at the point. -/
theorem continuous_real_iff_forall_isNbhd_abs_sub_lt {X : Type u} [TopologicalSpace X]
    {f : X → ℝ} :
    Continuous f ↔
      ∀ x : X, ∀ ε : ℝ, 0 < ε → ∃ U : Set X, IsNbhd x U ∧ ∀ x' ∈ U, |f x - f x'| < ε := by
  constructor
  · intro hf x ε hε
    -- the preimage of the open ball of radius `ε` about `f x` is a neighbourhood of `x`
    refine ⟨f ⁻¹' Metric.ball (f x) ε, ⟨hf.isOpen_preimage _ Metric.isOpen_ball,
      (Metric.mem_ball_self hε : f x ∈ Metric.ball (f x) ε)⟩, fun x' hx' => ?_⟩
    have h := Metric.mem_ball.1 (show f x' ∈ Metric.ball (f x) ε from hx')
    rw [Real.dist_eq, abs_sub_comm] at h
    exact h
  · intro h
    refine continuous_def.2 fun V hV => ?_
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨δ, hδ, hδV⟩ := Metric.isOpen_iff.1 hV (f x) hx
    obtain ⟨U, ⟨hUo, hxU⟩, hU⟩ := h x δ hδ
    refine ⟨U, fun x' hx' => hδV ?_, hUo, hxU⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_sub_comm]
    exact hU x' hx'

/-- Engelking 1.4.D.real-valued-continuity-criterion. The same criterion for a function from a
space `X` into the closed unit interval `I`, with the distance measured in `ℝ`. -/
theorem continuous_unitInterval_iff_forall_isNbhd_abs_sub_lt {X : Type u} [TopologicalSpace X]
    {f : X → unitInterval} :
    Continuous f ↔
      ∀ x : X, ∀ ε : ℝ, 0 < ε →
        ∃ U : Set X, IsNbhd x U ∧ ∀ x' ∈ U, |(f x : ℝ) - (f x' : ℝ)| < ε := by
  -- continuity into `I` is the same as continuity of the composite with the inclusion into `ℝ`
  have key : Continuous f ↔ Continuous (fun x => ((f x : unitInterval) : ℝ)) :=
    ⟨fun hf => continuous_subtypeVal.comp hf,
      fun hf => hf.subtype_mk fun x => (f x).2⟩
  rw [key]
  exact continuous_real_iff_forall_isNbhd_abs_sub_lt

/-- Engelking 1.4.D.real-valued-continuity-criterion. A sufficient condition for a function
`ℝ → ℝ` to be continuous: the usual `ε`-`δ` estimate at every real point. -/
theorem continuous_of_forall_exists_pos_delta_abs_sub_lt {f : ℝ → ℝ}
    (h : ∀ x : ℝ, ∀ ε : ℝ, 0 < ε →
      ∃ δ : ℝ, 0 < δ ∧ ∀ x' : ℝ, |x - x'| < δ → |f x - f x'| < ε) :
    Continuous f := by
  -- the open ball of radius `δ` about `x` is a neighbourhood on which `f` stays within `ε`
  refine continuous_real_iff_forall_isNbhd_abs_sub_lt.2 fun x ε hε => ?_
  obtain ⟨δ, hδ, hxδ⟩ := h x ε hε
  refine ⟨Metric.ball x δ, ⟨Metric.isOpen_ball, Metric.mem_ball_self hδ⟩, fun x' hx' => ?_⟩
  have h' := Metric.mem_ball.1 hx'
  rw [Real.dist_eq, abs_sub_comm] at h'
  exact hxδ x' h'

end Engelking

end I1_4_D_real_valued_continuity_criterion

section I1_4_D_topological_classes_invariant

open Set Topology
namespace Engelking

universe u

/-! Auxiliary transfer lemmas: a homeomorphism `e : X ≃ₜ Y` carries bases (and bases at points)
of `Y` to bases (and bases at points) of `X` by taking preimages. -/

/-- A homeomorphism pulls a base at `e x` back to a base at `x`. -/
theorem isBaseAt_preimage_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) {x : X} {B : Set (Set Y)} (hB : IsBaseAt (e x) B) :
    IsBaseAt x ((fun U => e ⁻¹' U) '' B) := by
  refine ⟨?_, ?_⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨(hB.1 U hU).1.preimage e.continuous, (hB.1 U hU).2⟩
  · intro W hW
    obtain ⟨U, hU, hxU, hUW⟩ := hB.2 (e '' W) ⟨e.isOpenMap W hW.1, ⟨x, hW.2, rfl⟩⟩
    refine ⟨e ⁻¹' U, ⟨U, hU, rfl⟩, hxU, fun z hz => ?_⟩
    obtain ⟨w, hw, hwz⟩ := hUW (show e z ∈ U from hz)
    rwa [e.injective hwz] at hw

/-- A homeomorphism pulls a base of `Y` back to a base of `X`. -/
theorem isBase_preimage_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) {B : Set (Set Y)} (hB : IsBase B) :
    IsBase ((fun U => e ⁻¹' U) '' B) := by
  rw [isBase_iff_forall_isNbhd] at hB ⊢
  obtain ⟨hopen, h⟩ := hB
  refine ⟨?_, fun x W hW => ?_⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact (hopen U hU).preimage e.continuous
  · obtain ⟨U, hU, hxU, hUW⟩ := h (e x) (e '' W) ⟨e.isOpenMap W hW.1, ⟨x, hW.2, rfl⟩⟩
    refine ⟨e ⁻¹' U, ⟨U, hU, rfl⟩, hxU, fun z hz => ?_⟩
    obtain ⟨w, hw, hwz⟩ := hUW (show e z ∈ U from hz)
    rwa [e.injective hwz] at hw

/-- Weight does not increase along homeomorphisms. -/
theorem weight_le_weight_of_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hc⟩ := exists_isBase_mk_eq_weight (X := Y)
  rw [weight_le_iff]
  exact ⟨_, isBase_preimage_homeo e hB, Cardinal.mk_image_le.trans hc.le⟩

/-- The character of a point is preserved, up to the homeomorphism, in the form needed. -/
theorem charAt_le_charAt_of_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (x : X) : charAt x ≤ charAt (e x) := by
  obtain ⟨B, hB, hc⟩ := exists_isBaseAt_mk_eq_charAt (e x)
  exact charAt_le_iff.2 ⟨_, isBaseAt_preimage_homeo e hB, Cardinal.mk_image_le.trans hc.le⟩

/-- Character does not increase along homeomorphisms. -/
theorem character_le_character_of_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : character X ≤ character Y :=
  character_le_iff.2 fun x => (charAt_le_charAt_of_homeo e x).trans (charAt_le_character _)

/-- Density does not increase along homeomorphisms. -/
theorem density_le_density_of_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : density X ≤ density Y := by
  obtain ⟨A, hA, hc⟩ := exists_dense_mk_eq_density (X := Y)
  exact density_le_iff.2 ⟨e ⁻¹' A, hA.preimage e.isOpenMap,
    (Cardinal.mk_preimage_of_injective _ _ e.injective).trans hc.le⟩

/-! Main results. -/

/-- Engelking 1.4.D.topological-classes-invariant. A property of spaces determines the class of
spaces having it: properties that are equal have the same members. -/
theorem spaceProperty_class_eq_of_eq (P Q : SpaceProperty.{u}) (h : P = Q) :
    ∀ (X : Type u) [TopologicalSpace X], P X ↔ Q X := by
  intro X _
  rw [h]

/-- Engelking 1.4.D.topological-classes-invariant. For a topological property `P`, the class of
spaces with `P` contains, together with a space `X`, every space homeomorphic to `X`. -/
theorem homeomorphic_has_of_isTopologicalProperty (P : SpaceProperty.{u})
    (hP : IsTopologicalProperty P) (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (hXY : Homeomorphic X Y) (hX : P X) : P Y :=
  ((isTopologicalProperty_iff.1 hP) X Y hXY).1 hX

/-- Engelking 1.4.D.topological-classes-invariant. The property "weight at most `m`" is a
topological property, for every cardinal `m`. -/
theorem isTopologicalProperty_weight_le (m : Cardinal.{u}) :
    IsTopologicalProperty (fun (X : Type u) [TopologicalSpace X] => weight X ≤ m) := by
  refine isTopologicalProperty_iff.2 fun X Y _ _ hXY => ?_
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hXY
  show weight X ≤ m ↔ weight Y ≤ m
  exact ⟨fun h => le_trans (weight_le_weight_of_homeo e.symm) h,
    fun h => le_trans (weight_le_weight_of_homeo e) h⟩

/-- Engelking 1.4.D.topological-classes-invariant. The property "character at most `m`" is a
topological property, for every cardinal `m`. -/
theorem isTopologicalProperty_character_le (m : Cardinal.{u}) :
    IsTopologicalProperty (fun (X : Type u) [TopologicalSpace X] => character X ≤ m) := by
  refine isTopologicalProperty_iff.2 fun X Y _ _ hXY => ?_
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hXY
  show character X ≤ m ↔ character Y ≤ m
  exact ⟨fun h => le_trans (character_le_character_of_homeo e.symm) h,
    fun h => le_trans (character_le_character_of_homeo e) h⟩

/-- Engelking 1.4.D.topological-classes-invariant. The property "density at most `m`" is a
topological property, for every cardinal `m`. -/
theorem isTopologicalProperty_density_le (m : Cardinal.{u}) :
    IsTopologicalProperty (fun (X : Type u) [TopologicalSpace X] => density X ≤ m) := by
  refine isTopologicalProperty_iff.2 fun X Y _ _ hXY => ?_
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hXY
  show density X ≤ m ↔ density Y ≤ m
  exact ⟨fun h => le_trans (density_le_density_of_homeo e.symm) h,
    fun h => le_trans (density_le_density_of_homeo e) h⟩

/-- Engelking 1.4.D.topological-classes-invariant. The class of second-countable spaces is
topologically invariant: a space homeomorphic to a second-countable space is second-countable. -/
theorem secondCountable_of_homeomorphic (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (hXY : Homeomorphic X Y) (hX : SecondCountable X) : SecondCountable Y := by
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hXY
  exact le_trans (weight_le_weight_of_homeo e.symm) hX

/-- Engelking 1.4.D.topological-classes-invariant. The class of first-countable spaces is
topologically invariant: a space homeomorphic to a first-countable space is first-countable. -/
theorem firstCountable_of_homeomorphic (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (hXY : Homeomorphic X Y) (hX : FirstCountable X) : FirstCountable Y := by
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hXY
  exact le_trans (character_le_character_of_homeo e.symm) hX

/-- Engelking 1.4.D.topological-classes-invariant. The class of separable spaces is topologically
invariant: a space homeomorphic to a separable space is separable. -/
theorem separable_of_homeomorphic (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (hXY : Homeomorphic X Y) (hX : Separable X) : Separable Y := by
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hXY
  rw [separable_iff] at hX ⊢
  exact (e.surjective.denseRange).separableSpace e.continuous

end Engelking

end I1_4_D_topological_classes_invariant

section I1_5_1

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.1. Every `T₀`-space `X` has cardinality at most `2` raised to the weight `w(X)`
(the book writes `exp w(X)` for this power). -/
theorem card_le_two_pow_weight_of_t0Space (X : Type u) [TopologicalSpace X] [T0Space X] :
    Cardinal.mk X ≤ (2 : Cardinal.{u}) ^ weight X := by
  -- Take a base `B` of cardinality `w(X)`.
  obtain ⟨B, hB, hmk⟩ := exists_isBase_mk_eq_weight (X := X)
  have hBase := (isBase_iff_forall_isNbhd (X := X)).1 hB
  -- Send `x` to the family `B(x)` of basic sets containing it.
  let f : X → Set B := fun x => {U : B | x ∈ (U : Set X)}
  have hf : Function.Injective f := by
    intro x y hxy
    by_contra hne
    -- `T₀`: some open set contains exactly one of `x`, `y`.
    obtain ⟨U, hU, h⟩ := (t0Space_iff_exists_open_exactly_one (X := X)).1 inferInstance x y hne
    -- Shrink that open set to a basic set around the point it contains.
    have key : ∀ a b : X, ∀ W : Set X, IsOpen W → a ∈ W → b ∉ W → f a ≠ f b := by
      intro a b W hW ha hb hab
      obtain ⟨V, hV, haV, hVW⟩ := hBase.2 a W ⟨hW, ha⟩
      have hmem : (⟨V, hV⟩ : B) ∈ f a := haV
      rw [hab] at hmem
      exact hb (hVW hmem)
    rcases h with ⟨hx, hy⟩ | ⟨hy, hx⟩
    · exact key x y U hU hx hy hxy
    · exact key y x U hU hy hx hxy.symm
  calc Cardinal.mk X ≤ Cardinal.mk (Set B) := Cardinal.mk_le_of_injective hf
    _ = 2 ^ Cardinal.mk B := Cardinal.mk_set
    _ = 2 ^ weight X := by rw [hmk]

end Engelking

end I1_5_1

section I1_5_10

open Set Topology
namespace Engelking

/-! Outline. `L₁` is relatively discrete, so every subset of `L₁` is closed. The set `C` of
points of `L₂` with rational coordinates is countable and dense. If the plane were normal, each
`A ⊆ L₁` would get open sets `U_A ⊇ A` and `V_A ⊇ L₁ \ A` with `U_A ∩ V_A = ∅`, and `A ↦ C ∩ U_A`
would be injective on subsets of `L₁`. That gives an injection of the subsets of `ℝ` into the
subsets of the countable set `C`, which is impossible by cardinal arithmetic. -/

/-- The points of `L₂` (second coordinate positive) whose two coordinates are rational. -/
def niemytzkiRatPts : Set NiemytzkiPlane :=
  {z | 0 < z.1.2 ∧ (∃ q : ℚ, (q : ℝ) = z.1.1) ∧ ∃ r : ℚ, (r : ℝ) = z.1.2}

/-- An open subset of `ℝ × ℝ` containing a point with positive second coordinate contains a
point with rational coordinates and positive second coordinate. -/
theorem niemytzki_rat_in_open {O : Set (ℝ × ℝ)} (hO : IsOpen O) {p : ℝ × ℝ} (hp : p ∈ O)
    (hp2 : 0 < p.2) :
    ∃ q : ℚ × ℚ, (((q.1 : ℚ) : ℝ), ((q.2 : ℚ) : ℝ)) ∈ O ∧ (0 : ℝ) < ((q.2 : ℚ) : ℝ) := by
  have hdense : Dense (Set.range fun q : ℚ × ℚ => (((q.1 : ℚ) : ℝ), ((q.2 : ℚ) : ℝ))) :=
    Rat.denseRange_cast.prodMap Rat.denseRange_cast
  have hO' : IsOpen (O ∩ {w : ℝ × ℝ | 0 < w.2}) :=
    hO.inter (isOpen_lt continuous_const continuous_snd)
  obtain ⟨w, ⟨q, rfl⟩, hw⟩ := hdense.exists_mem_open hO' ⟨p, hp, hp2⟩
  exact ⟨q, hw.1, hw.2⟩

/-- A rational pair with positive second coordinate gives a point of `C`. -/
theorem niemytzki_mk_rat_mem {q : ℚ × ℚ} (h : (0 : ℝ) < ((q.2 : ℚ) : ℝ)) :
    (Subtype.mk (((q.1 : ℚ) : ℝ), ((q.2 : ℚ) : ℝ)) h.le : NiemytzkiPlane) ∈ niemytzkiRatPts :=
  ⟨h, ⟨q.1, rfl⟩, ⟨q.2, rfl⟩⟩

/-- Each point `x` of `L₁` has an open neighbourhood whose only point of `L₁` is `x`. -/
theorem niemytzki_open_nbhd_line {x : NiemytzkiPlane} (hx : x.1.2 = 0) :
    ∃ W : Set NiemytzkiPlane, IsOpen W ∧ x ∈ W ∧ ∀ y ∈ W, y.1.2 = 0 → y = x := by
  have hW : tangentDisc x.1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {x} ∈ niemytzkiNbhd x :=
    Or.inl ⟨hx, 1, one_pos, rfl⟩
  refine ⟨tangentDisc x.1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {x},
    ((niemytzkiNbhd_nbhdSystemAxioms.isNbhdSystem x).1 _ hW).1,
    Set.mem_union_right _ (mem_singleton x), ?_⟩
  rintro y (hy | hy) hy0
  · exfalso
    have hy' : (y.1.1 - x.1.1) ^ 2 + (y.1.2 - 1 / ((1 : ℕ) : ℝ)) ^ 2 < (1 / ((1 : ℕ) : ℝ)) ^ 2 :=
      hy
    rw [hy0] at hy'
    nlinarith [sq_nonneg (y.1.1 - x.1.1)]
  · exact hy

/-- Every subset of `L₁` is a closed subset of the Niemytzki plane. -/
theorem niemytzki_isClosed_of_subset_line {A : Set NiemytzkiPlane} (hA : A ⊆ niemytzkiL1) :
    IsClosed A := by
  rw [← closure_eq_iff_isClosed]
  apply Subset.antisymm _ subset_closure
  intro x hx
  have hL : x.1.2 = 0 := isClosed_niemytzkiLine.closure_subset_iff.2 hA hx
  obtain ⟨W, hWo, hxW, hWline⟩ := niemytzki_open_nbhd_line hL
  by_contra hxA
  obtain ⟨y, hyW, hyA⟩ := mem_closure_iff.1 hx W hWo hxW
  have hy0 : y.1.2 = 0 := hA hyA
  have hyx : y = x := hWline y hyW hy0
  subst hyx
  exact hxA hyA

/-- The set `C` of points of `L₂` with rational coordinates is dense in the Niemytzki plane. -/
theorem niemytzkiRatPts_dense : Dense niemytzkiRatPts := by
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨z, hzU⟩ := hne
  obtain ⟨V, hV, hzV, hVU⟩ := (niemytzkiNbhd_nbhdSystemAxioms.isNbhdSystem z).2 U ⟨hU, hzU⟩
  have hV' : (z.1.2 = 0 ∧ ∃ i : ℕ, 0 < i ∧ V = tangentDisc z.1.1 (1 / (i : ℝ)) ∪ {z}) ∨
      (0 < z.1.2 ∧ ∃ i : ℕ, 0 < i ∧ V = centredDisc z (1 / (i : ℝ))) := hV
  have hmem : ∃ c ∈ niemytzkiRatPts, c ∈ V := by
    rcases hV' with ⟨_, i, hi, rfl⟩ | ⟨hz0, i, hi, rfl⟩
    · -- `z ∈ L₁`: use the tangent disc at `z` with radius `r = 1/i`.
      have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
      obtain ⟨c, hc1, hc2⟩ := niemytzki_rat_in_open
        (O := {w : ℝ × ℝ | (w.1 - z.1.1) ^ 2 + (w.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2})
        (isOpen_lt (by fun_prop) continuous_const)
        (p := (z.1.1, 1 / (i : ℝ)))
        (show (z.1.1 - z.1.1) ^ 2 + (1 / (i : ℝ) - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 by
          nlinarith [pow_pos hr 2])
        hr
      exact ⟨_, niemytzki_mk_rat_mem hc2,
        Set.mem_union_left _ (show _ ∈ tangentDisc z.1.1 (1 / (i : ℝ)) from hc1)⟩
    · -- `z ∈ L₂`: use a centred disc at `z`.
      have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
      obtain ⟨c, hc1, hc2⟩ := niemytzki_rat_in_open
        (O := {w : ℝ × ℝ | (w.1 - z.1.1) ^ 2 + (w.2 - z.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2})
        (isOpen_lt (by fun_prop) continuous_const)
        (p := z.1)
        (show (z.1.1 - z.1.1) ^ 2 + (z.1.2 - z.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 by
          nlinarith [pow_pos hr 2])
        hz0
      exact ⟨_, niemytzki_mk_rat_mem hc2, (show _ ∈ centredDisc z (1 / (i : ℝ)) from hc1)⟩
  obtain ⟨c, hcC, hcV⟩ := hmem
  exact ⟨c, hVU hcV, hcC⟩

/-- The set `C` is countable. -/
theorem niemytzkiRatPts_countable : niemytzkiRatPts.Countable := by
  have hR : (Set.range fun q : ℚ × ℚ => (((q.1 : ℚ) : ℝ), ((q.2 : ℚ) : ℝ))).Countable :=
    Set.countable_range _
  have hinj : Function.Injective (fun z : NiemytzkiPlane => z.1) := fun a b h => Subtype.ext h
  have hpre := hR.preimage hinj
  refine Set.Countable.mono ?_ hpre
  rintro z ⟨_, ⟨q1, hq1⟩, ⟨q2, hq2⟩⟩
  exact ⟨(q1, q2), Prod.ext hq1 hq2⟩

/-- Engelking 1.5.10. The Niemytzki plane `L` is not a normal space. -/
theorem not_isNormalSpace_niemytzkiPlane : ¬ IsNormalSpace NiemytzkiPlane := by
  intro hN
  obtain ⟨-, hsep⟩ := hN
  -- Normality applied to `A` and `L₁ \ A`, for every `A ⊆ L₁`.
  have hsplit : ∀ A : Set NiemytzkiPlane, A ⊆ niemytzkiL1 →
      ∃ U V : Set NiemytzkiPlane, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ niemytzkiL1 \ A ⊆ V ∧
        U ∩ V = ∅ := by
    intro A hA
    have hcA : IsClosed A := niemytzki_isClosed_of_subset_line hA
    have hcB : IsClosed (niemytzkiL1 \ A) :=
      niemytzki_isClosed_of_subset_line (sdiff_subset)
    have hd : A ∩ (niemytzkiL1 \ A) = ∅ := by simp
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hsep A (niemytzkiL1 \ A) hcA hcB hd
    exact ⟨U, V, hU, hV, hAU, hBV, hUV⟩
  choose! U V hUo hVo hAU hBV hUV using hsplit
  set C := niemytzkiRatPts with hCdef
  -- Points of `L₁` of the form `(r, 0)`, indexed by `ℝ`.
  obtain ⟨e, he_inj, he⟩ : ∃ e : ℝ → NiemytzkiPlane, Function.Injective e ∧
      ∀ r, (e r).1.2 = 0 :=
    ⟨fun r => Subtype.mk (r, 0) le_rfl, fun a b h => by
      have h1 := congrArg (fun p : NiemytzkiPlane => p.1.1) h
      simpa using h1, fun r => rfl⟩
  have heL : ∀ S : Set ℝ, e '' S ⊆ niemytzkiL1 := by
    rintro S _ ⟨r, -, rfl⟩
    exact he r
  -- Key separation fact: a point of `A \ B` yields a point of `C` in `U_A \ U_B`.
  have one : ∀ A B : Set NiemytzkiPlane, A ⊆ niemytzkiL1 → B ⊆ niemytzkiL1 →
      ∀ x ∈ A, x ∉ B → ∃ c ∈ C, c ∈ U A ∧ c ∉ U B := by
    intro A B hA hB x hxA hxB
    have hxUA : x ∈ U A := hAU A hA hxA
    have hxVB : x ∈ V B := hBV B hB ⟨hA hxA, hxB⟩
    obtain ⟨c, hcC, hcW⟩ :=
      niemytzkiRatPts_dense.exists_mem_open ((hUo A hA).inter (hVo B hB)) ⟨x, hxUA, hxVB⟩
    refine ⟨c, hcC, hcW.1, fun hcUB => ?_⟩
    have hc : c ∈ U B ∩ V B := ⟨hcUB, hcW.2⟩
    rw [hUV B hB] at hc
    simp at hc
  -- Injectivity of `A ↦ C ∩ U_A` on subsets of `L₁`.
  have hkey : ∀ A B : Set NiemytzkiPlane, A ⊆ niemytzkiL1 → B ⊆ niemytzkiL1 →
      (∀ c ∈ C, (c ∈ U A ↔ c ∈ U B)) → A = B := by
    intro A B hA hB hEq
    apply Set.ext
    intro x
    constructor
    · intro hxA
      by_contra hxB
      obtain ⟨c, hcC, hc1, hc2⟩ := one A B hA hB x hxA hxB
      exact hc2 ((hEq c hcC).1 hc1)
    · intro hxB
      by_contra hxA
      obtain ⟨c, hcC, hc1, hc2⟩ := one B A hB hA x hxB hxA
      exact hc2 ((hEq c hcC).2 hc1)
  -- The injection `Set ℝ → Set C`.
  let G : Set ℝ → Set ↥C := fun S => Subtype.val ⁻¹' U (e '' S)
  have hG : Function.Injective G := by
    intro S T hST
    have hEq : ∀ c ∈ C, (c ∈ U (e '' S) ↔ c ∈ U (e '' T)) := by
      intro c hc
      exact Set.ext_iff.1 hST ⟨c, hc⟩
    have hImg : e '' S = e '' T :=
      hkey (e '' S) (e '' T) (heL S) (heL T) hEq
    exact Set.image_injective.2 he_inj hImg
  -- Cardinal arithmetic gives the contradiction.
  have : Countable ↥C := niemytzkiRatPts_countable.to_subtype
  have hcard : Cardinal.mk (Set ℝ) ≤ Cardinal.mk (Set ↥C) := Cardinal.mk_le_of_injective hG
  have hCc : Cardinal.mk ↥C ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real] at hcard
  have h2 : (2 : Cardinal) ^ Cardinal.mk ↥C ≤ 2 ^ Cardinal.aleph0 :=
    Cardinal.power_le_power_left two_ne_zero hCc
  have h3 := hcard.trans h2
  rw [Cardinal.two_power_aleph0] at h3
  exact absurd h3 (not_le.2 (Cardinal.cantor _))

end Engelking

end I1_5_10

section I1_5_11

open Set Topology
namespace Engelking

universe u

/-! ### Urysohn's lemma

The indices are the rationals of `[0,1]`, enumerated once and for all. We build open sets
`V r` inductively: at each stage a finite set `F` of indices (always containing `0` and `1`) is
given together with sets `V r` satisfying the book's conditions (1) and (2) on `F`; a new index
is inserted between its nearest neighbours in `F`, exactly as in the book. -/

/-- The rationals of `[0,1]`, used as the index set. -/
abbrev UR := {q : ℚ // 0 ≤ q ∧ q ≤ 1}

/-- The index `0`. -/
def uz : UR := ⟨0, by norm_num⟩

/-- The index `1`. -/
def uo : UR := ⟨1, by norm_num⟩

theorem uz_le (x : UR) : uz ≤ x := by
  show (0 : ℚ) ≤ x.1
  exact x.2.1

theorem le_uo (x : UR) : x ≤ uo := by
  show x.1 ≤ (1 : ℚ)
  exact x.2.2

theorem uz_lt_uo : uz < uo := by
  show (0 : ℚ) < 1
  norm_num

section Urysohn

variable {X : Type u} [TopologicalSpace X]

/-- A finite stage of the construction: `F` contains `0` and `1`, the sets `V r` (`r ∈ F`) are
open, satisfy `closure (V r) ⊆ V s` for `r < s` in `F`, and satisfy `A ⊆ V 0`, `B ⊆ (V 1)ᶜ`. -/
def UGood (A B : Set X) (F : Finset UR) (V : UR → Set X) : Prop :=
  uz ∈ F ∧ uo ∈ F ∧ (∀ r ∈ F, IsOpen (V r)) ∧
    (∀ r ∈ F, ∀ s ∈ F, r < s → closure (V r) ⊆ V s) ∧
    A ⊆ V uz ∧ B ⊆ (V uo)ᶜ

/-- Adding one index to a finite stage: the sets for the old indices are kept, and the new index
`x` gets an open set sandwiched between the closure of its left neighbour and its right
neighbour, using normality. -/
theorem ugood_extend {A B : Set X} (hX : IsNormalSpace X) {F : Finset UR} {V : UR → Set X}
    (h : UGood A B F V) (x : UR) :
    ∃ V' : UR → Set X, UGood A B (insert x F) V' ∧ ∀ r ∈ F, V' r = V r := by
  obtain ⟨h0, h1, hop, hmon, hA, hB⟩ := h
  by_cases hx : x ∈ F
  · refine ⟨V, ?_, fun _ _ => rfl⟩
    rw [Finset.insert_eq_of_mem hx]
    unfold UGood
    exact ⟨h0, h1, hop, hmon, hA, hB⟩
  have hmon' : ∀ a ∈ F, ∀ b ∈ F, a ≤ b → V a ⊆ V b := by
    intro a ha b hb hab
    rcases eq_or_lt_of_le hab with rfl | hlt
    · exact subset_rfl
    · exact subset_closure.trans (hmon a ha b hb hlt)
  have hne : ∀ r ∈ F, r ≠ x := fun r hr e => hx (e ▸ hr)
  have hL : (F.filter (fun r => r < x)).Nonempty :=
    ⟨uz, Finset.mem_filter.2 ⟨h0, lt_of_le_of_ne (uz_le x) (hne uz h0)⟩⟩
  have hR : (F.filter (fun r => x < r)).Nonempty :=
    ⟨uo, Finset.mem_filter.2 ⟨h1, lt_of_le_of_ne (le_uo x) (hne uo h1).symm⟩⟩
  -- the nearest neighbours of `x` in `F`
  obtain ⟨l, hlF, hlx, hle_l⟩ : ∃ l ∈ F, l < x ∧ ∀ r ∈ F, r < x → r ≤ l :=
    ⟨(F.filter (fun r => r < x)).max' hL,
      (Finset.mem_filter.1 (Finset.max'_mem _ hL)).1,
      (Finset.mem_filter.1 (Finset.max'_mem _ hL)).2,
      fun r hr hrx => Finset.le_max' _ r (Finset.mem_filter.2 ⟨hr, hrx⟩)⟩
  obtain ⟨m, hmF, hxm, hge_m⟩ : ∃ m ∈ F, x < m ∧ ∀ r ∈ F, x < r → m ≤ r :=
    ⟨(F.filter (fun r => x < r)).min' hR,
      (Finset.mem_filter.1 (Finset.min'_mem _ hR)).1,
      (Finset.mem_filter.1 (Finset.min'_mem _ hR)).2,
      fun r hr hrx => Finset.min'_le _ r (Finset.mem_filter.2 ⟨hr, hrx⟩)⟩
  -- normality separates `closure (V l)` from `(V m)ᶜ`
  obtain ⟨_, hN⟩ := hX
  have hcl : closure (V l) ⊆ V m := hmon l hlF m hmF (hlx.trans hxm)
  have hdisj : closure (V l) ∩ (V m)ᶜ = ∅ := by
    ext y
    simp only [mem_inter_iff, mem_compl_iff, mem_empty_iff_false, iff_false, not_and, not_not]
    exact fun hy => hcl hy
  obtain ⟨U, W, hUo, hWo, hKU, hCW, hUW⟩ :=
    hN _ _ isClosed_closure (hop m hmF).isClosed_compl hdisj
  have hUWc : U ⊆ Wᶜ := Disjoint.subset_compl_right (disjoint_iff_inter_eq_empty.2 hUW)
  have hclU : closure U ⊆ V m := by
    intro y hy
    by_contra hn
    exact (closure_minimal hUWc hWo.isClosed_compl hy) (hCW hn)
  have hupd : ∀ r ∈ F, Function.update V x U r = V r := fun r hr =>
    Function.update_of_ne (hne r hr) U V
  have hupx : Function.update V x U x = U := Function.update_self x U V
  refine ⟨Function.update V x U, ?_, fun r hr => hupd r hr⟩
  unfold UGood
  refine ⟨Finset.mem_insert_of_mem h0, Finset.mem_insert_of_mem h1, ?_, ?_, ?_, ?_⟩
  · intro r hr
    rcases Finset.mem_insert.1 hr with hr' | hr'
    · rw [hr', hupx]
      exact hUo
    · rw [hupd r hr']
      exact hop r hr'
  · intro r hr s hs hrs
    rcases Finset.mem_insert.1 hr with hr' | hr' <;>
      rcases Finset.mem_insert.1 hs with hs' | hs'
    · rw [hr'] at hrs
      rw [hs'] at hrs
      exact absurd hrs (lt_irrefl _)
    · have hxs : x < s := by
        rw [← hr']
        exact hrs
      rw [hr', hupx, hupd s hs']
      exact hclU.trans (hmon' m hmF s hs' (hge_m s hs' hxs))
    · have hrx : r < x := by
        rw [← hs']
        exact hrs
      rw [hs', hupx, hupd r hr']
      exact (closure_mono (hmon' r hr' l hlF (hle_l r hr' hrx))).trans hKU
    · rw [hupd r hr', hupd s hs']
      exact hmon r hr' s hs' hrs
  · rw [hupd uz h0]
    exact hA
  · rw [hupd uo h1]
    exact hB

/-- One step of the construction, as a non-dependent function on stages. -/
theorem ugood_step {A B : Set X} (hX : IsNormalSpace X) :
    ∀ (p : Finset UR × (UR → Set X)) (x : UR), ∃ q : Finset UR × (UR → Set X),
      UGood A B p.1 p.2 → UGood A B q.1 q.2 ∧ q.1 = insert x p.1 ∧
        ∀ r ∈ p.1, q.2 r = p.2 r := by
  intro p x
  by_cases h : UGood A B p.1 p.2
  · obtain ⟨V', hV'1, hV'2⟩ := ugood_extend hX h x
    exact ⟨(insert x p.1, V'), fun _ => ⟨hV'1, rfl, hV'2⟩⟩
  · exact ⟨p, fun h' => absurd h' h⟩

/-- The set of rationals `r` (as reals) with `x ∈ V r`. -/
def uSet (V : UR → Set X) (x : X) : Set ℝ :=
  {s | ∃ r : UR, x ∈ V r ∧ ((r.1 : ℚ) : ℝ) = s}

end Urysohn

/-- Engelking 1.5.11 (Urysohn's lemma). In a normal space, any two disjoint closed sets are
separated by a continuous function into the unit interval. -/
theorem exists_separates_of_isNormalSpace (X : Type u) [TopologicalSpace X]
    (hX : IsNormalSpace X) (A B : Set X) (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅) :
    ∃ f : X → unitInterval, Separates f A B := by
  classical
  -- Stage 0: `V 0 = U` and `V 1 = X \ B`, where `A ⊆ U` and `closure U ⊆ X \ B`.
  obtain ⟨_, hN⟩ := id hX
  obtain ⟨U, W, hUo, hWo, hAU, hBW, hUW⟩ := hN A B hA hB hAB
  have hcl0 : closure U ⊆ Bᶜ :=
    (closure_minimal (Disjoint.subset_compl_right (disjoint_iff_inter_eq_empty.2 hUW))
      hWo.isClosed_compl).trans (compl_subset_compl.2 hBW)
  have hzo : uz ≠ uo := ne_of_lt uz_lt_uo
  obtain ⟨V0, hV0⟩ : ∃ V0 : UR → Set X, UGood A B {uz, uo} V0 := by
    refine ⟨fun r => if r = uo then Bᶜ else U, ?_⟩
    unfold UGood
    refine ⟨Finset.mem_insert_self _ _, Finset.mem_insert_of_mem (Finset.mem_singleton_self _),
      ?_, ?_, ?_, ?_⟩
    · intro r _
      dsimp only
      split_ifs
      · exact hB.isOpen_compl
      · exact hUo
    · intro r hr s hs hrs
      simp only [Finset.mem_insert, Finset.mem_singleton] at hr hs
      rcases hr with rfl | rfl <;> rcases hs with rfl | rfl
      · exact absurd hrs (lt_irrefl _)
      · dsimp only
        rw [ite_eq_right hzo, ite_eq_left rfl]
        exact hcl0
      · exact absurd hrs (not_lt.2 uz_lt_uo.le)
      · exact absurd hrs (lt_irrefl _)
    · dsimp only
      rw [ite_eq_right hzo]
      exact hAU
    · dsimp only
      rw [ite_eq_left rfl, compl_compl]
  -- Successive stages, adding the rationals of `[0,1]` one at a time.
  have hstepEx := ugood_step (A := A) (B := B) hX
  choose step hstep using hstepEx
  have : Nonempty UR := ⟨uz⟩
  obtain ⟨e, he⟩ := exists_surjective_nat UR
  obtain ⟨seq, hseq0, hseqS⟩ : ∃ seq : ℕ → Finset UR × (UR → Set X),
      seq 0 = ({uz, uo}, V0) ∧ ∀ n, seq (n + 1) = step (seq n) (e n) :=
    ⟨fun n => Nat.rec (motive := fun _ => Finset UR × (UR → Set X)) ({uz, uo}, V0)
        (fun k p => step p (e k)) n, rfl, fun n => rfl⟩
  have hgood : ∀ n, UGood A B (seq n).1 (seq n).2 := by
    intro n
    induction n with
    | zero =>
      rw [hseq0]
      exact hV0
    | succ n ih =>
      rw [hseqS n]
      exact (hstep (seq n) (e n) ih).1
  have hgood' : ∀ n, (∀ r ∈ (seq n).1, IsOpen ((seq n).2 r)) ∧
      (∀ r ∈ (seq n).1, ∀ s ∈ (seq n).1, r < s → closure ((seq n).2 r) ⊆ (seq n).2 s) ∧
      A ⊆ (seq n).2 uz ∧ B ⊆ ((seq n).2 uo)ᶜ := fun n => by
    obtain ⟨_, _, h3, h4, h5, h6⟩ := hgood n
    exact ⟨h3, h4, h5, h6⟩
  have hFsub : ∀ n, (seq n).1 ⊆ (seq (n + 1)).1 := by
    intro n
    obtain ⟨_, hq1, _⟩ := hstep (seq n) (e n) (hgood n)
    rw [hseqS n, hq1]
    exact Finset.subset_insert _ _
  have hVstep : ∀ n r, r ∈ (seq n).1 → (seq (n + 1)).2 r = (seq n).2 r := by
    intro n r hr
    obtain ⟨_, _, hq3⟩ := hstep (seq n) (e n) (hgood n)
    rw [hseqS n]
    exact hq3 r hr
  have hFle : ∀ n m, n ≤ m → (seq n).1 ⊆ (seq m).1 := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact subset_rfl
    | succ k _ ih => exact ih.trans (hFsub k)
  have hVle : ∀ n m, n ≤ m → ∀ r ∈ (seq n).1, (seq m).2 r = (seq n).2 r := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => intro r _; rfl
    | succ k hk ih =>
      intro r hr
      exact (hVstep k r (hFle n k hk hr)).trans (ih r hr)
  have hcov : ∀ r : UR, ∃ n, r ∈ (seq n).1 := by
    intro r
    obtain ⟨n, rfl⟩ := he r
    refine ⟨n + 1, ?_⟩
    rw [hseqS n, (hstep (seq n) (e n) (hgood n)).2.1]
    exact Finset.mem_insert_self _ _
  choose idx hidx using hcov
  -- the global family `V`
  obtain ⟨V, hVdef⟩ : ∃ V : UR → Set X, ∀ r, V r = (seq (idx r)).2 r :=
    ⟨fun r => (seq (idx r)).2 r, fun r => rfl⟩
  have hVk : ∀ r n, r ∈ (seq n).1 → V r = (seq n).2 r := by
    intro r n hn
    rw [hVdef r]
    rcases le_total (idx r) n with h | h
    · exact (hVle (idx r) n h r (hidx r)).symm
    · exact hVle n (idx r) h r hn
  have hVopen : ∀ r, IsOpen (V r) := by
    intro r
    rw [hVdef r]
    exact (hgood' (idx r)).1 r (hidx r)
  have hVmono : ∀ r s : UR, r < s → closure (V r) ⊆ V s := by
    intro r s hrs
    have hr' : r ∈ (seq (idx r + idx s)).1 := hFle (idx r) _ (Nat.le_add_right _ _) (hidx r)
    have hs' : s ∈ (seq (idx r + idx s)).1 := hFle (idx s) _ (Nat.le_add_left _ _) (hidx s)
    rw [hVk r _ hr', hVk s _ hs']
    exact (hgood' (idx r + idx s)).2.1 r hr' s hs' hrs
  have hVsub : ∀ r s : UR, r ≤ s → V r ⊆ V s := by
    intro r s hrs
    rcases eq_or_lt_of_le hrs with rfl | hlt
    · exact subset_rfl
    · exact subset_closure.trans (hVmono r s hlt)
  have hVA : A ⊆ V uz := by
    rw [hVdef uz]
    exact (hgood' (idx uz)).2.2.1
  have hVB : B ⊆ (V uo)ᶜ := by
    rw [hVdef uo]
    exact (hgood' (idx uo)).2.2.2
  -- the real-valued function
  obtain ⟨g, hg⟩ : ∃ g : X → ℝ, ∀ x, g x = if x ∈ V uo then sInf (uSet V x) else 1 :=
    ⟨fun x => if x ∈ V uo then sInf (uSet V x) else 1, fun x => rfl⟩
  have hbdd : ∀ x, BddBelow (uSet V x) := fun x => ⟨0, by
    rintro s ⟨r, -, rfl⟩
    exact_mod_cast r.2.1⟩
  have hle : ∀ x (r : UR), x ∈ V r → sInf (uSet V x) ≤ ((r.1 : ℚ) : ℝ) :=
    fun x r hx => csInf_le (hbdd x) ⟨r, hx, rfl⟩
  have hnn : ∀ x, x ∈ V uo → 0 ≤ sInf (uSet V x) := fun x _ =>
    Real.sInf_nonneg (by
      rintro s ⟨r, -, rfl⟩
      exact_mod_cast r.2.1)
  have hup : ∀ x, x ∈ V uo → sInf (uSet V x) ≤ 1 := fun x hx =>
    (hle x uo hx).trans (by exact_mod_cast uo.2.2)
  have hg01 : ∀ x, 0 ≤ g x ∧ g x ≤ 1 := by
    intro x
    rw [hg x]
    split_ifs with hx
    · exact ⟨hnn x hx, hup x hx⟩
    · norm_num
  -- continuity, through the open rays
  have hIio : ∀ a : ℝ, IsOpen (g ⁻¹' Iio a) := by
    intro a
    by_cases ha : 1 < a
    · have : g ⁻¹' Iio a = univ := eq_univ_of_forall fun x => lt_of_le_of_lt (hg01 x).2 ha
      rw [this]
      exact isOpen_univ
    · push Not at ha
      have : g ⁻¹' Iio a = ⋃ r : UR, ⋃ (_ : ((r.1 : ℚ) : ℝ) < a), V r := by
        ext x
        simp only [mem_preimage, mem_Iio, mem_iUnion]
        constructor
        · intro hx
          by_cases hxo : x ∈ V uo
          · rw [hg x, ite_eq_left hxo] at hx
            have hne : (uSet V x).Nonempty := ⟨((uo.1 : ℚ) : ℝ), uo, hxo, rfl⟩
            obtain ⟨s, ⟨r, hxr, rfl⟩, hs⟩ := exists_lt_of_csInf_lt hne hx
            exact ⟨r, hs, hxr⟩
          · rw [hg x, ite_eq_right hxo] at hx
            linarith
        · rintro ⟨r, hr, hxr⟩
          have hxo : x ∈ V uo := hVsub r uo (le_uo r) hxr
          rw [hg x, ite_eq_left hxo]
          exact (hle x r hxr).trans_lt hr
      rw [this]
      exact isOpen_iUnion fun r => isOpen_iUnion fun _ => hVopen r
  have hIoi : ∀ b : ℝ, IsOpen (g ⁻¹' Ioi b) := by
    intro b
    by_cases hb : b < 0
    · have : g ⁻¹' Ioi b = univ := eq_univ_of_forall fun x => lt_of_lt_of_le hb (hg01 x).1
      rw [this]
      exact isOpen_univ
    · push Not at hb
      have : g ⁻¹' Ioi b = ⋃ r : UR, ⋃ (_ : b < ((r.1 : ℚ) : ℝ)), (closure (V r))ᶜ := by
        ext x
        simp only [mem_preimage, mem_Ioi, mem_iUnion]
        constructor
        · intro hx
          by_cases hxo : x ∈ V uo
          · rw [hg x, ite_eq_left hxo] at hx
            obtain ⟨q1, hq1b, hq1h⟩ := exists_rat_btwn hx
            have h0q1 : (0 : ℚ) ≤ q1 := by exact_mod_cast (hb.trans hq1b.le)
            have h1q1 : q1 ≤ 1 := by exact_mod_cast (hq1h.le.trans (hup x hxo))
            obtain ⟨q2, hq2a, hq2b⟩ := exists_rat_btwn hq1h
            have h0q2 : (0 : ℚ) ≤ q2 := by exact_mod_cast ((hb.trans hq1b.le).trans hq2a.le)
            have h1q2 : q2 ≤ 1 := by exact_mod_cast (hq2b.le.trans (hup x hxo))
            refine ⟨⟨q1, h0q1, h1q1⟩, hq1b, fun hcl => ?_⟩
            have hlt : (⟨q1, h0q1, h1q1⟩ : UR) < ⟨q2, h0q2, h1q2⟩ := by
              show q1 < q2
              exact_mod_cast hq2a
            have hx2 : x ∈ V ⟨q2, h0q2, h1q2⟩ := hVmono _ _ hlt hcl
            exact absurd (hle x ⟨q2, h0q2, h1q2⟩ hx2) (not_le.2 hq2b)
          · rw [hg x, ite_eq_right hxo] at hx
            obtain ⟨q, hqb, hq1⟩ := exists_rat_btwn hx
            have h0q : (0 : ℚ) ≤ q := by exact_mod_cast (hb.trans hqb.le)
            have h1q : q ≤ 1 := by exact_mod_cast hq1.le
            have hlt : (⟨q, h0q, h1q⟩ : UR) < uo := by
              show q < 1
              exact_mod_cast hq1
            refine ⟨⟨q, h0q, h1q⟩, hqb, fun hcl => hxo ?_⟩
            exact hVmono _ _ hlt hcl
        · rintro ⟨r, hbr, hxr⟩
          rw [hg x]
          by_cases hxo : x ∈ V uo
          · rw [ite_eq_left hxo]
            refine lt_of_lt_of_le hbr (le_csInf ⟨((uo.1 : ℚ) : ℝ), uo, hxo, rfl⟩ ?_)
            rintro s ⟨r', hxr', rfl⟩
            by_contra hlt
            push Not at hlt
            have hr'r : r' < r := by exact_mod_cast hlt
            exact hxr (subset_closure (hVmono r' r hr'r (subset_closure hxr')))
          · rw [ite_eq_right hxo]
            have hr1 : ((r.1 : ℚ) : ℝ) ≤ 1 := by exact_mod_cast r.2.2
            exact lt_of_lt_of_le hbr hr1
      rw [this]
      exact isOpen_iUnion fun r => isOpen_iUnion fun _ => isClosed_closure.isOpen_compl
  have hgc : Continuous g := OrderTopology.continuous_iff.2 fun a => ⟨hIoi a, hIio a⟩
  refine ⟨fun x => ⟨g x, hg01 x⟩, ?_⟩
  unfold Separates
  refine ⟨hgc.subtype_mk hg01, ?_, ?_⟩
  · intro x hx
    apply Subtype.ext
    have hxz : x ∈ V uz := hVA hx
    have hxo : x ∈ V uo := hVsub uz uo uz_lt_uo.le hxz
    have h1 : sInf (uSet V x) ≤ 0 := (hle x uz hxz).trans (by norm_num [uz])
    show g x = 0
    rw [hg x, ite_eq_left hxo]
    exact le_antisymm h1 (hnn x hxo)
  · intro x hx
    apply Subtype.ext
    have hxo : x ∉ V uo := hVB hx
    show g x = 1
    rw [hg x, ite_eq_right hxo]

end Engelking

end I1_5_11

section I1_5_12

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.12. In a normal space, a set is a closed `G_δ`-set exactly when it is the
zero set of a continuous function into the unit interval. -/
theorem isClosed_and_isGδ_iff_exists_continuous_preimage_zero {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (A : Set X) :
    (IsClosed A ∧ IsGδ A) ↔
      ∃ f : X → unitInterval, Continuous f ∧ A = f ⁻¹' {0} := by
  constructor
  · rintro ⟨hAc, hAG⟩
    have : NormalSpace X := (isNormalSpace_iff.1 hX).2
    -- Write `A` as the intersection of open sets `U n`; the complements are closed and miss `A`.
    obtain ⟨U, hUo, hU⟩ := hAG.eq_iInter_nat
    have hAU : ∀ n, A ⊆ U n := fun n => by rw [hU]; exact iInter_subset _ n
    -- Urysohn functions: `0` on `A`, `1` on the closed set `(U n)ᶜ`.
    choose f hf0 hf1 hfI using fun n =>
      exists_continuous_zero_one_of_isClosed hAc (hUo n).isClosed_compl
        (disjoint_compl_right_iff_subset.2 (hAU n))
    -- Weights `1/2^(n+1)`, which sum to `1`.
    set u : ℕ → ℝ := fun n => 1 / 2 / 2 ^ n with hu_def
    have hu_pos : ∀ n, 0 < u n := fun n => by simp only [hu_def]; positivity
    have hu_sum : Summable u := summable_geometric_two' 1
    have hu_tsum : ∑' n, u n = 1 := tsum_geometric_two' 1
    have hbound : ∀ n x, ‖u n * f n x‖ ≤ u n := by
      intro n x
      have h0 : 0 ≤ f n x := (hfI n x).1
      have h1 : f n x ≤ 1 := (hfI n x).2
      rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (hu_pos n).le h0)]
      exact mul_le_of_le_one_right (hu_pos n).le h1
    let g : X → ℝ := fun x => ∑' n, u n * f n x
    have hgc : Continuous g :=
      continuous_tsum (fun n => continuous_const.mul (f n).continuous) hu_sum hbound
    have hgI : ∀ x, g x ∈ Icc (0 : ℝ) 1 := by
      intro x
      refine ⟨tsum_nonneg fun n => mul_nonneg (hu_pos n).le (hfI n x).1, ?_⟩
      rw [← hu_tsum]
      exact Summable.tsum_le_tsum (fun n => mul_le_of_le_one_right (hu_pos n).le (hfI n x).2)
        (Summable.of_nonneg_of_le (fun n => mul_nonneg (hu_pos n).le (hfI n x).1)
          (fun n => mul_le_of_le_one_right (hu_pos n).le (hfI n x).2) hu_sum) hu_sum
    refine ⟨fun x => ⟨g x, hgI x⟩, hgc.subtype_mk hgI, ?_⟩
    ext x
    simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff]
    change x ∈ A ↔ g x = 0
    constructor
    · intro hx
      have hfx : ∀ n, f n x = 0 := fun n => by simpa using hf0 n hx
      simp [g, hfx]
    · intro hg
      by_contra hx
      -- Some `U n` misses `x`, so `f n x = 1` and the series is positive.
      have : ∃ n, x ∉ U n := by
        by_contra h
        push Not at h
        exact hx (hU ▸ mem_iInter.2 h)
      obtain ⟨n, hn⟩ := this
      have h1 : f n x = 1 := by simpa using hf1 n hn
      have hpos : 0 < g x := by
        have hle : u n * f n x ≤ g x :=
          (Summable.of_nonneg_of_le (fun m => mul_nonneg (hu_pos m).le (hfI m x).1)
            (fun m => mul_le_of_le_one_right (hu_pos m).le (hfI m x).2) hu_sum).le_tsum n
            (fun m _ => mul_nonneg (hu_pos m).le (hfI m x).1)
        rw [h1, mul_one] at hle
        exact lt_of_lt_of_le (hu_pos n) hle
      linarith
  · rintro ⟨f, hf, rfl⟩
    refine ⟨isClosed_singleton.preimage hf, ?_⟩
    exact IsGδ.preimage hf isClosed_singleton.isGδ

end Engelking

end I1_5_12

section I1_5_13

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.13. In a normal space, a subset is an open `F_σ`-set if and only if it is the
preimage of `(0, 1]` under some continuous function to the unit interval. -/
theorem isOpen_and_isFsigma_iff_exists_continuous_preimage_Ioc
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) (A : Set X) :
    (IsOpen A ∧ IsFsigma A) ↔
      ∃ f : X → unitInterval, Continuous f ∧ A = f ⁻¹' Set.Ioc (0 : unitInterval) 1 := by
  constructor
  · rintro ⟨hAo, hAF⟩
    -- The complement of `A` is a closed `G_δ`-set, so by 1.5.12 it is the zero set of some `g`.
    have hcl : IsClosed Aᶜ := hAo.isClosed_compl
    have hGδ : IsGδ Aᶜ := isFsigma_iff_isGδ_compl.1 hAF
    obtain ⟨g, hg, hgA⟩ := (isClosed_and_isGδ_iff_exists_continuous_preimage_zero hX Aᶜ).1 ⟨hcl, hGδ⟩
    refine ⟨g, hg, ?_⟩
    -- Hence `A` is the set where `g` is not zero, i.e. where `g` lies in `(0, 1]`.
    ext x
    have hx : x ∈ Aᶜ ↔ g x = 0 := by
      rw [hgA]
      simp
    have hpos : x ∈ A ↔ g x ≠ 0 := by
      simpa using not_congr hx
    rw [hpos, mem_preimage, mem_Ioc]
    constructor
    · intro h
      exact ⟨lt_of_le_of_ne unitInterval.nonneg' (Ne.symm h), unitInterval.le_one'⟩
    · intro h
      exact h.1.ne'
  · rintro ⟨f, hf, rfl⟩
    -- `A = {x | 0 < f x}` is open, and it is the union of the closed sets `{x | 1/(n+1) ≤ f x}`.
    have hset : f ⁻¹' Set.Ioc (0 : unitInterval) 1 = {x | (0 : unitInterval) < f x} := by
      ext x
      simp only [mem_preimage, mem_Ioc, mem_ofPred_eq]
      exact ⟨fun h => h.1, fun h => ⟨h, unitInterval.le_one'⟩⟩
    refine ⟨?_, ?_⟩
    · rw [hset]
      exact isOpen_lt continuous_const hf
    · refine ⟨fun n => f ⁻¹' {x : unitInterval | 1 / ((n : ℝ) + 1) ≤ (x : ℝ)}, fun n => ?_, ?_⟩
      · exact (isClosed_le continuous_const continuous_subtypeVal).preimage hf
      · ext x
        simp only [mem_preimage, mem_iUnion, mem_ofPred_eq, mem_Ioc]
        constructor
        · rintro ⟨h0, -⟩
          have hpos : (0 : ℝ) < (f x : ℝ) := by exact_mod_cast h0
          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
          exact ⟨n, hn.le⟩
        · rintro ⟨n, hn⟩
          have hpos : (0 : ℝ) < (f x : ℝ) := lt_of_lt_of_le (by positivity) hn
          exact ⟨by exact_mod_cast hpos, unitInterval.le_one'⟩

end Engelking

end I1_5_13

section I1_5_14

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.14. For two disjoint functionally closed sets in a space there is one continuous
function into the unit interval whose zero set is the first set and whose one set is the second. -/
theorem exists_continuous_zero_set_eq_A_one_set_eq_B {X : Type u} [TopologicalSpace X]
    {A B : Set X} (hA : IsFunctionallyClosed A) (hB : IsFunctionallyClosed B)
    (hAB : A ∩ B = ∅) :
    ∃ f : X → unitInterval, Continuous f ∧ A = f ⁻¹' {0} ∧ B = f ⁻¹' {1} := by
  -- Take `g` vanishing exactly on `A` and `h` vanishing exactly on `B`.
  obtain ⟨g, hg, rfl⟩ := hA
  obtain ⟨h, hh, rfl⟩ := hB
  -- The two functions cannot both vanish at a point, since that point would lie in `A ∩ B`.
  have hsum : ∀ x, (0 : ℝ) < (g x : ℝ) + (h x : ℝ) := by
    intro x
    rcases (add_nonneg (unitInterval.nonneg (g x)) (unitInterval.nonneg (h x))).lt_or_eq with hlt | heq
    · exact hlt
    · exfalso
      have h1 : (g x : ℝ) = 0 := by linarith [unitInterval.nonneg (g x), unitInterval.nonneg (h x)]
      have h2 : (h x : ℝ) = 0 := by linarith [unitInterval.nonneg (g x), unitInterval.nonneg (h x)]
      have hx : x ∈ g ⁻¹' {0} ∩ h ⁻¹' {0} :=
        ⟨Subtype.ext h1, Subtype.ext h2⟩
      rw [hAB] at hx
      simp at hx
  have hgc : Continuous fun x => (g x : ℝ) := continuous_subtypeVal.comp hg
  have hhc : Continuous fun x => (h x : ℝ) := continuous_subtypeVal.comp hh
  -- The quotient `g / (g + h)` is continuous because the denominator never vanishes.
  have hFc : Continuous fun x => (g x : ℝ) / ((g x : ℝ) + (h x : ℝ)) :=
    hgc.div (hgc.add hhc) fun x => (hsum x).ne'
  have hFI : ∀ x, (g x : ℝ) / ((g x : ℝ) + (h x : ℝ)) ∈ unitInterval := fun x =>
    ⟨div_nonneg (unitInterval.nonneg (g x)) (hsum x).le,
      (div_le_one (hsum x)).2 (by linarith [unitInterval.nonneg (h x)])⟩
  refine ⟨fun x => ⟨(g x : ℝ) / ((g x : ℝ) + (h x : ℝ)), hFI x⟩,
    Continuous.subtype_mk hFc _, ?_, ?_⟩
  · ext x
    simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff]
    simp only [Set.Icc.coe_zero]
    rw [div_eq_zero_iff]
    constructor
    · intro h0
      exact Or.inl h0
    · rintro (h0 | h0)
      · exact h0
      · linarith [hsum x]
  · ext x
    simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff]
    simp only [Set.Icc.coe_one, Set.Icc.coe_zero]
    rw [div_eq_one_iff_eq (hsum x).ne']
    constructor
    · intro h0
      linarith
    · intro h0
      linarith

/-- Engelking 1.5.14. Two disjoint functionally closed sets in a space are completely separated. -/
theorem completelySeparated_of_isFunctionallyClosed_disjoint {X : Type u} [TopologicalSpace X]
    {A B : Set X} (hA : IsFunctionallyClosed A) (hB : IsFunctionallyClosed B)
    (hAB : A ∩ B = ∅) : CompletelySeparated A B := by
  obtain ⟨f, hf, hA', hB'⟩ := exists_continuous_zero_set_eq_A_one_set_eq_B hA hB hAB
  refine ⟨f, hf, fun x hx => ?_, fun x hx => ?_⟩
  · rw [hA'] at hx
    exact hx
  · rw [hB'] at hx
    exact hx

end Engelking

end I1_5_14

section I1_5_15

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.15. A `T₁`-space in which, for every closed `F` and open `W ⊇ F`, there is a
sequence of open sets with union containing `F` and each closure inside `W`, is normal. -/
theorem isNormalSpace_of_forall_exists_seq_closure_subset {X : Type u} [TopologicalSpace X]
    (hX : T1Space X)
    (h : ∀ (F W : Set X), IsClosed F → IsOpen W → F ⊆ W →
      ∃ W' : ℕ → Set X, (∀ n, IsOpen (W' n)) ∧ F ⊆ ⋃ n, W' n ∧ ∀ n, closure (W' n) ⊆ W) :
    IsNormalSpace X := by
  -- Reduce to the separation form of normality (the `T₁` part is `hX`).
  refine isNormalSpace_iff.2 ⟨hX, ⟨fun A B hA hB hd => ?_⟩⟩
  -- Sequences for `A` inside `Bᶜ`, and for `B` inside `Aᶜ`.
  have hAB : A ⊆ Bᶜ := fun a ha hb => Set.disjoint_left.1 hd ha hb
  have hBA : B ⊆ Aᶜ := fun b hb ha => Set.disjoint_left.1 hd ha hb
  obtain ⟨W, hWo, hAW, hWc⟩ := h A Bᶜ hA hB.isOpen_compl hAB
  obtain ⟨V, hVo, hBV, hVc⟩ := h B Aᶜ hB hA.isOpen_compl hBA
  -- The sets `G i` and `H i` of the book, with `j ≤ i` ranging over `Set.Iic i`.
  refine ⟨⋃ n, (W n \ ⋃ j ∈ Set.Iic n, closure (V j)),
    ⋃ n, (V n \ ⋃ j ∈ Set.Iic n, closure (W j)), ?_, ?_, ?_, ?_, ?_⟩
  · -- `G i` is open: an open set minus a finite union of closed sets.
    exact isOpen_iUnion fun n =>
      (hWo n).sdiff ((Set.finite_Iic n).isClosed_biUnion fun j _ => isClosed_closure)
  · -- `H i` is open, by the same argument.
    exact isOpen_iUnion fun n =>
      (hVo n).sdiff ((Set.finite_Iic n).isClosed_biUnion fun j _ => isClosed_closure)
  · -- `A ⊆ ⋃ G i`: points of `A` avoid every `closure (V j)`, since those lie in `Aᶜ`.
    intro a ha
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hAW ha)
    refine Set.mem_iUnion.2 ⟨i, hi, fun hmem => ?_⟩
    obtain ⟨j, _, hj⟩ := Set.mem_iUnion₂.1 hmem
    exact hVc j hj ha
  · -- `B ⊆ ⋃ H i`, symmetrically.
    intro b hb
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hBV hb)
    refine Set.mem_iUnion.2 ⟨i, hi, fun hmem => ?_⟩
    obtain ⟨j, _, hj⟩ := Set.mem_iUnion₂.1 hmem
    exact hWc j hj hb
  · -- `⋃ G i` and `⋃ H j` are disjoint: compare the indices.
    refine Set.disjoint_left.2 fun x hxG hxH => ?_
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hxG
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hxH
    rcases le_total j i with hle | hle
    · -- `j ≤ i`: `x ∈ V j ⊆ closure (V j)`, which `G i` avoids.
      exact hi.2 (Set.mem_iUnion₂.2 ⟨j, Set.mem_Iic.2 hle, subset_closure hj.1⟩)
    · -- `i ≤ j`: `x ∈ W i ⊆ closure (W i)`, which `H j` avoids.
      exact hj.2 (Set.mem_iUnion₂.2 ⟨i, Set.mem_Iic.2 hle, subset_closure hi.1⟩)

end Engelking

end I1_5_15

section I1_5_16

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.16. Regular spaces with a countable base are normal. -/
theorem isNormalSpace_of_secondCountable_of_isRegularSpace (X : Type u) [TopologicalSpace X]
    (hX₁ : SecondCountable X) (hX₂ : IsRegularSpace X) :
    IsNormalSpace X := by
  -- Regularity gives `T₁` and Mathlib's `RegularSpace`; the countable base gives the countable family.
  obtain ⟨hT1, hReg⟩ := (isRegularSpace_iff (X := X)).1 hX₂
  have : SecondCountableTopology X := (secondCountable_iff (X := X)).1 hX₁
  obtain ⟨b, hbc, -, hb⟩ := TopologicalSpace.exists_countable_basis X
  -- Lemma 1.5.15 applies: for closed `F ⊆ W` open, we produce a sequence of basic sets.
  refine isNormalSpace_of_forall_exists_seq_closure_subset (X := X) hT1 ?_
  intro F W hF hW hFW
  -- The basic sets whose closures lie in `W`, together with `∅` (to make the family nonempty).
  set S : Set (Set X) := insert ∅ {B | B ∈ b ∧ closure B ⊆ W} with hS
  have hSc : S.Countable := Set.Countable.insert ∅ (hbc.mono fun B hB => hB.1)
  have hSne : S.Nonempty := ⟨∅, Set.mem_insert _ _⟩
  obtain ⟨f, hf⟩ := hSc.exists_eq_range hSne
  have hmemS : ∀ n, f n ∈ S := fun n => by rw [hf]; exact Set.mem_range_self n
  have key : ∀ B ∈ S, IsOpen B ∧ closure B ⊆ W := by
    rintro B (rfl | ⟨hBb, hBW⟩)
    · exact ⟨isOpen_empty, by rw [closure_empty]; exact Set.empty_subset _⟩
    · exact ⟨hb.isOpen hBb, hBW⟩
  refine ⟨f, fun n => (key _ (hmemS n)).1, ?_, fun n => (key _ (hmemS n)).2⟩
  -- Each point of `F` lies in a basic set whose closure is inside `W`.
  intro x hx
  have hxW : W ∈ 𝓝 x := hW.mem_nhds (hFW hx)
  obtain ⟨t, ht, htc, htW⟩ := exists_mem_nhds_isClosed_subset hxW
  obtain ⟨B, hBb, hxB, hBsub⟩ :=
    hb.exists_subset_of_mem_open (mem_interior_iff_mem_nhds.2 ht) isOpen_interior
  have hBS : B ∈ S := Set.mem_insert_of_mem _ ⟨hBb, (closure_mono (hBsub.trans interior_subset)).trans
    (by rw [htc.closure_eq]; exact htW)⟩
  have hBr : B ∈ Set.range f := by rw [← hf]; exact hBS
  obtain ⟨n, hn⟩ := hBr
  exact Set.mem_iUnion.2 ⟨n, by rw [hn]; exact hxB⟩

end Engelking

end I1_5_16

section I1_5_17

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.17. A countable regular space is normal. -/
theorem isNormalSpace_of_countable_of_isRegularSpace (X : Type u) [TopologicalSpace X]
    (hX₁ : Countable X) (hX₂ : IsRegularSpace X) :
    IsNormalSpace X := by
  -- A regular space is `T₁` and Mathlib-regular; we use both.
  have hT1 : T1Space X := (isRegularSpace_iff.1 hX₂).1
  have : RegularSpace X := (isRegularSpace_iff.1 hX₂).2
  -- By Lemma 1.5.15 it suffices to produce the sequences of open sets.
  refine isNormalSpace_of_forall_exists_seq_closure_subset hT1 ?_
  intro F W hF hW hFW
  -- Every point gets an open set whose closure lies in `W`; points outside `W`
  -- get the empty set, which is harmless.
  have key : ∀ x : X, ∃ U : Set X, IsOpen U ∧ closure U ⊆ W ∧ (x ∈ W → x ∈ U) := by
    intro x
    by_cases hx : x ∈ W
    · obtain ⟨t, ht, htc, htW⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hx)
      exact ⟨interior t, isOpen_interior, (closure_minimal interior_subset htc).trans htW,
        fun _ => mem_interior_iff_mem_nhds.2 ht⟩
    · exact ⟨∅, isOpen_empty, by simp, fun h => absurd h hx⟩
  choose V hVo hVW hVx using key
  rcases isEmpty_or_nonempty X with hE | hNE
  · -- The empty space: take the constant empty sequence.
    refine ⟨fun _ => ∅, fun _ => isOpen_empty, fun x => isEmptyElim x,
      fun _ => by simp⟩
  · -- Countability gives a surjection `ℕ → X`; the sets `V (e n)` cover `F`.
    obtain ⟨e, he⟩ := exists_surjective_nat X
    refine ⟨fun n => V (e n), fun n => hVo (e n), ?_, fun n => hVW (e n)⟩
    intro x hx
    obtain ⟨n, rfl⟩ := he x
    exact Set.mem_iUnion.2 ⟨n, hVx (e n) (hFW hx)⟩

end Engelking

end I1_5_17

section I1_5_18

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.18. In a normal space, every point-finite open cover can be shrunk to an open
cover whose members have closures inside the corresponding members of the original cover. -/
theorem exists_isOpenCover_closure_subset_of_pointFinite {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) {S : Type*} (U : S → Set X)
    (hU : IsOpenCover U) (hpf : PointFinite U) :
    ∃ V : S → Set X, IsOpenCover V ∧ ∀ s, closure (V s) ⊆ U s := by
  -- Engelking's normality (`T₁` plus separation) gives Mathlib's `NormalSpace`.
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  -- The book's Zorn argument on maximal shrinkings is exactly Mathlib's shrinking lemma
  -- (`exists_iUnion_eq_closure_subset`), applied to the whole space as the closed subset.
  obtain ⟨V, hVcover, hVopen, hVcl⟩ :=
    exists_iUnion_eq_closure_subset (u := U) (fun s => hU.2 s) hpf hU.1
  exact ⟨V, ⟨hVcover, hVopen⟩, hVcl⟩

end Engelking

end I1_5_18

section I1_5_19

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.19. Vedenissoff's characterization of perfect normality for a `T₁`-space:
the following are equivalent: perfect normality; every open set is functionally open;
every closed set is functionally closed; and any two disjoint closed sets are exactly the
zero set and the one set of some continuous function to the unit interval. -/
theorem vedenissoff_tfae {X : Type u} [TopologicalSpace X] [T1Space X] :
    [ Engelking.IsPerfectlyNormal X,
      ∀ U : Set X, IsOpen U → IsFunctionallyOpen U,
      ∀ F : Set X, IsClosed F → IsFunctionallyClosed F,
      ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
        ∃ f : X → unitInterval, Continuous f ∧ f ⁻¹' {0} = A ∧ f ⁻¹' {1} = B ].TFAE := by
  tfae_have 1 → 2 := by
    intro h U hU
    obtain ⟨hN, hG⟩ := h
    -- An open set is `F_σ` because its complement is a closed `G_δ`-set.
    have hUF : IsFsigma U := by
      rw [isFsigma_iff_isGδ_compl]
      exact hG Uᶜ hU.isClosed_compl
    -- Normality plus `F_σ` gives a function `f` with `U = f⁻¹((0,1])` (1.5.13).
    obtain ⟨f, hf, hUeq⟩ := (isOpen_and_isFsigma_iff_exists_continuous_preimage_Ioc hN U).1
      ⟨hU, hUF⟩
    refine ⟨f, hf, ?_⟩
    ext x
    rw [hUeq]
    simp only [mem_compl_iff, mem_preimage, mem_Ioc, mem_singleton_iff]
    constructor
    · intro h0
      by_contra h1
      exact h0 ⟨lt_of_le_of_ne unitInterval.nonneg' (Ne.symm h1), unitInterval.le_one'⟩
    · intro h1 hmem
      exact not_lt.2 h1.le hmem.1
  tfae_have 2 → 3 := by
    intro h F hF
    -- The complement of a closed set is open, so it is functionally open.
    have h' := h Fᶜ hF.isOpen_compl
    unfold IsFunctionallyOpen at h'
    rwa [compl_compl] at h'
  tfae_have 3 → 4 := by
    intro h A B hA hB hAB
    obtain ⟨f, hf, hA', hB'⟩ := exists_continuous_zero_set_eq_A_one_set_eq_B
      (h A hA) (h B hB) (disjoint_iff_inter_eq_empty.1 hAB)
    exact ⟨f, hf, hA'.symm, hB'.symm⟩
  tfae_have 4 → 1 := by
    intro h
    unfold IsPerfectlyNormal IsNormalSpace
    refine ⟨⟨inferInstance, ?_⟩, ?_⟩
    · -- Normality: separate `A` and `B` by the open sets `{f < 1/2}` and `{f > 1/2}`.
      intro A B hA hB hAB
      obtain ⟨f, hf, hA0, hB1⟩ := h A B hA hB (disjoint_iff_inter_eq_empty.2 hAB)
      have hfc : Continuous fun x => (f x : ℝ) := continuous_subtypeVal.comp hf
      refine ⟨{x | (f x : ℝ) < 1 / 2}, {x | 1 / 2 < (f x : ℝ)},
        isOpen_lt hfc continuous_const, isOpen_lt continuous_const hfc, ?_, ?_, ?_⟩
      · intro x hx
        have hfx : f x = 0 := by
          rw [← hA0] at hx
          exact hx
        show (f x : ℝ) < 1 / 2
        rw [hfx]
        norm_num
      · intro x hx
        have hfx : f x = 1 := by
          rw [← hB1] at hx
          exact hx
        show 1 / 2 < (f x : ℝ)
        rw [hfx]
        norm_num
      · ext x
        simp only [mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
        intro h1 h2
        linarith
    · -- Each closed `F` is the zero set of some `f` (take the pair `F`, `∅`), hence a `G_δ`.
      intro F hF
      obtain ⟨g, hg, hg0, -⟩ := h F ∅ hF isClosed_empty (Set.disjoint_empty F)
      have hgc : Continuous fun x => (g x : ℝ) := continuous_subtypeVal.comp hg
      have hset : F = ⋂ n : ℕ, {x | (g x : ℝ) < 1 / ((n : ℝ) + 1)} := by
        rw [← hg0]
        ext x
        simp only [mem_preimage, mem_singleton_iff, mem_iInter, mem_ofPred_eq]
        constructor
        · intro h0 n
          have h0' : (g x : ℝ) = 0 := by rw [h0]; simp
          rw [h0']
          positivity
        · intro hn
          by_contra h0
          have hne : (g x : ℝ) ≠ 0 := fun e => h0 (Subtype.ext (e.trans (by simp)))
          have hpos : (0 : ℝ) < (g x : ℝ) :=
            lt_of_le_of_ne (unitInterval.nonneg (g x)) (Ne.symm hne)
          obtain ⟨n, hn'⟩ := exists_nat_one_div_lt hpos
          exact absurd (hn n) (not_lt.2 hn'.le)
      rw [hset]
      exact IsGδ.iInter_of_isOpen fun n => isOpen_lt hgc continuous_const
  tfae_finish

end Engelking

end I1_5_19

section I1_5_2

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.2. If a neighbourhood system on a set `X` satisfies (BP1)-(BP3) and also the
separation property (BP4), then the topology it generates makes `X` a Hausdorff space. -/
theorem t2Space_topologyOfNbhdSystem_of_nbhdSystemSeparated {X : Type u}
    (B : X → Set (Set X)) (hB : NbhdSystemAxioms B) (hsep : NbhdSystemSeparated B) :
    @T2Space X (topologyOfNbhdSystem B) := by
  let _inst : TopologicalSpace X := topologyOfNbhdSystem B
  -- Every member of a neighbourhood system is open in the generated topology: it is a union
  -- of a one-element subfamily of `⋃ x, B x`.
  have hopen : ∀ x : X, ∀ U ∈ B x, IsOpen U := by
    intro x U hU
    have hmem : U ∈ ⋃ y, B y := mem_iUnion.2 ⟨x, hU⟩
    exact (hB.isOpen_topologyOfNbhdSystem_iff).2 ⟨{U}, singleton_subset_iff.2 hmem, (sUnion_singleton U).symm⟩
  -- Given `x ≠ y`, (BP4) gives disjoint basic neighbourhoods, which are open and contain the points.
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨U, hU, V, hV, hUV⟩ := hsep x y hxy
  exact ⟨U, V, hopen x U hU, hopen y V hV, hB.mem x U hU, hB.mem y V hV,
    disjoint_iff_inter_eq_empty.2 hUV⟩

end Engelking

end I1_5_2

section I1_5_20

open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.5.20. The class of `T₁`-spaces is invariant under closed mappings: if `X` is `T₁`
and `f : X → Y` is a closed mapping onto `Y`, then `Y` is `T₁`. -/
theorem t1Space_of_isClosedMapping_surjective (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hf : IsClosedMapping f) (hsurj : Function.Surjective f) (hX : T1Space X) :
    T1Space Y := by
  -- Points are closed: `{f x} = f '' {x}` is the image of a closed set.
  refine ⟨fun y => ?_⟩
  obtain ⟨x, rfl⟩ := hsurj y
  have h := hf.2 {x} isClosed_singleton
  rwa [Set.image_singleton] at h

/-- Engelking 1.5.20. The class of normal spaces is invariant under closed mappings: if `X` is
normal and `f : X → Y` is a closed mapping onto `Y`, then `Y` is normal. -/
theorem isNormalSpace_of_isClosedMapping_surjective (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hf : IsClosedMapping f) (hsurj : Function.Surjective f) (hX : IsNormalSpace X) :
    IsNormalSpace Y := by
  unfold IsNormalSpace at hX ⊢
  obtain ⟨hX1, hXn⟩ := hX
  refine ⟨t1Space_of_isClosedMapping_surjective X Y f hf hsurj hX1, ?_⟩
  intro A B hA hB hAB
  -- Separate the closed preimages in `X`, then push the complements of the complements down.
  have hpre : f ⁻¹' A ∩ f ⁻¹' B = ∅ := by
    rw [← Set.preimage_inter, hAB, Set.preimage_empty]
  obtain ⟨U', V', hU', hV', hAU', hBV', hUV'⟩ :=
    hXn (f ⁻¹' A) (f ⁻¹' B) (IsClosed.preimage hf.1 hA) (IsClosed.preimage hf.1 hB) hpre
  refine ⟨(f '' U'ᶜ)ᶜ, (f '' V'ᶜ)ᶜ, ?_, ?_, ?_, ?_, ?_⟩
  · exact (hf.2 _ hU'.isClosed_compl).isOpen_compl
  · exact (hf.2 _ hV'.isClosed_compl).isOpen_compl
  · intro y hy hyf
    rcases hyf with ⟨x, hx, hxy⟩
    have hxA : x ∈ f ⁻¹' A := by rw [Set.mem_preimage, hxy]; exact hy
    exact hx (hAU' hxA)
  · intro y hy hyf
    rcases hyf with ⟨x, hx, hxy⟩
    have hxB : x ∈ f ⁻¹' B := by rw [Set.mem_preimage, hxy]; exact hy
    exact hx (hBV' hxB)
  · rw [Set.eq_empty_iff_forall_notMem]
    rintro y ⟨hy1, hy2⟩
    obtain ⟨x, rfl⟩ := hsurj y
    have h1 : x ∈ U' := by
      by_contra h
      exact hy1 ⟨x, h, rfl⟩
    have h2 : x ∈ V' := by
      by_contra h
      exact hy2 ⟨x, h, rfl⟩
    exact (Set.eq_empty_iff_forall_notMem.1 hUV') x ⟨h1, h2⟩

/-- Engelking 1.5.20. The class of perfectly normal spaces is invariant under closed mappings: if
`X` is perfectly normal and `f : X → Y` is a closed mapping onto `Y`, then `Y` is perfectly normal. -/
theorem isPerfectlyNormal_of_isClosedMapping_surjective (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hf : IsClosedMapping f) (hsurj : Function.Surjective f) (hX : IsPerfectlyNormal X) :
    IsPerfectlyNormal Y := by
  unfold IsPerfectlyNormal at hX ⊢
  obtain ⟨hXn, hXg⟩ := hX
  refine ⟨isNormalSpace_of_isClosedMapping_surjective X Y f hf hsurj hXn, ?_⟩
  intro F hF
  -- For closed `F ⊆ Y`, write `f⁻¹ F = ⋂ T` with `T` countable and open in `X`.
  -- Then `F = ⋂ {Y \ f '' tᶜ : t ∈ T}`, a countable intersection of open sets.
  have hC : IsClosed (f ⁻¹' F) := IsClosed.preimage hf.1 hF
  obtain ⟨T, hTo, hTc, hTeq⟩ := hXg _ hC
  refine ⟨(fun t => (f '' tᶜ)ᶜ) '' T, ?_, hTc.image _, ?_⟩
  · rintro _ ⟨t, ht, rfl⟩
    exact (hf.2 _ (hTo t ht).isClosed_compl).isOpen_compl
  · ext y
    constructor
    · intro hy
      rw [Set.mem_sInter]
      rintro _ ⟨t, ht, rfl⟩ hyt
      rcases hyt with ⟨x, hx, rfl⟩
      have hxC : x ∈ ⋂₀ T := by
        rw [← hTeq]
        exact hy
      exact hx (hxC t ht)
    · intro hy
      rw [Set.mem_sInter] at hy
      by_contra hF'
      obtain ⟨x, rfl⟩ := hsurj y
      have hxn : x ∉ ⋂₀ T := by
        rw [← hTeq]
        exact hF'
      rw [Set.mem_sInter] at hxn
      push Not at hxn
      obtain ⟨t, ht, hxt⟩ := hxn
      exact hy _ ⟨t, ht, rfl⟩ ⟨x, hxt, rfl⟩

end Engelking

end I1_5_20

section I1_5_21

open Set Topology
namespace Engelking

/-- LOCAL DEF (Engelking 1.5.21): the parity map `f` on the integers, sending even integers to `0`
and odd integers to `1`. -/
def parityMap : IntUpperSpace → TwoPointAntiDiscrete :=
  fun x => let n : ℤ := x; if Even n then false else true

/-- Engelking 1.5.21. The integers with the topology generated by the upper rays `{x ≥ n}` form a
`T₀`-space. -/
theorem intUpperSpace_t0Space : T0Space IntUpperSpace := by
  rw [t0Space_iff_exists_open_exactly_one]
  -- The upper ray from the larger of two distinct integers separates them.
  have hopen : ∀ n : ℤ, IsOpen {z : IntUpperSpace | n ≤ show ℤ from z} := fun n =>
    TopologicalSpace.isOpen_generateFrom_of_mem
      (show {z : IntUpperSpace | n ≤ show ℤ from z} ∈ {U : Set IntUpperSpace | ∃ m : ℤ, U = Ici m}
        from ⟨n, rfl⟩)
  have hcases : ∀ a b : ℤ, a ≠ b → a < b ∨ b < a := fun a b h => lt_or_gt_of_ne h
  intro x y hxy
  rcases hcases x y hxy with h | h
  · exact ⟨{z : IntUpperSpace | (show ℤ from y) ≤ show ℤ from z}, hopen _,
      Or.inr ⟨le_refl (show ℤ from y), not_le.2 h⟩⟩
  · exact ⟨{z : IntUpperSpace | (show ℤ from x) ≤ show ℤ from z}, hopen _,
      Or.inl ⟨le_refl (show ℤ from x), not_le.2 h⟩⟩

/-- Engelking 1.5.21. The parity map from the integers onto the two-point anti-discrete space is
surjective. -/
theorem parityMap_surjective : Function.Surjective parityMap := by
  intro b
  cases b
  · exact ⟨((0 : ℤ) : IntUpperSpace), by
      show (if Even (0 : ℤ) then false else true : Bool) = false
      simp⟩
  · exact ⟨((1 : ℤ) : IntUpperSpace), by
      show (if Even (1 : ℤ) then false else true : Bool) = true
      simp⟩

/-- Engelking 1.5.21. The parity map from the integers to the two-point anti-discrete space is a
closed-and-open mapping. -/
theorem parityMap_isClosedAndOpenMapping :
    IsClosedAndOpenMapping parityMap := by
  -- Open sets of `IntUpperSpace` are upward closed (induction on generation).
  have hup : ∀ U : Set IntUpperSpace, IsOpen U →
      ∀ x y : ℤ, (x : IntUpperSpace) ∈ U → x ≤ y → (y : IntUpperSpace) ∈ U := by
    intro U hU
    have hG : TopologicalSpace.GenerateOpen {U : Set IntUpperSpace | ∃ n : ℤ, U = Ici n} U := hU
    clear hU
    induction hG with
    | basic s hs =>
      obtain ⟨n, rfl⟩ := hs
      intro x y hx hxy
      have hx' : n ≤ x := hx
      show n ≤ y
      exact le_trans hx' hxy
    | univ => intro x y _ _; exact mem_univ _
    | inter s t _ _ ih1 ih2 =>
      intro x y hx hxy
      exact ⟨ih1 x y hx.1 hxy, ih2 x y hx.2 hxy⟩
    | sUnion S _ ih =>
      intro x y hx hxy
      obtain ⟨s, hs, hxs⟩ := hx
      exact ⟨s, hs, ih s hs x y hxs hxy⟩
  -- Consecutive integers have different parities.
  have hpar : ∀ n : ℤ, parityMap (n : IntUpperSpace) ≠ parityMap ((n + 1 : ℤ) : IntUpperSpace) := by
    intro n
    show (if Even n then false else true : Bool) ≠ (if Even (n + 1) then false else true : Bool)
    split_ifs <;> simp_all [← Int.not_even_iff_odd]
  -- On two Boolean values: if `p ≠ r` and `q ≠ p` then `q = r`.
  have bool_aux : ∀ p q r : Bool, p ≠ r → q ≠ p → q = r := by decide
  unfold IsClosedAndOpenMapping IsClosedMapping IsOpenMapping
  refine ⟨⟨continuous_top, ?_⟩, continuous_top, ?_⟩
  · -- A nonempty closed set is downward closed, so it contains two consecutive integers.
    intro A hA
    rcases A.eq_empty_or_nonempty with rfl | ⟨c, hc⟩
    · rw [image_empty]; exact isClosed_empty
    · obtain ⟨c', hc'⟩ : ∃ c' : ℤ, c = c' := ⟨c, rfl⟩
      rw [hc'] at hc
      have hcomp : ∀ y : ℤ, y ≤ c' → (y : IntUpperSpace) ∈ A := by
        intro y hy
        by_contra hyA
        have hcompl : (c' : IntUpperSpace) ∈ Aᶜ :=
          hup Aᶜ hA.isOpen_compl y c' (Set.mem_compl hyA) hy
        exact hcompl hc
      have hmem : ((c' - 1 : ℤ) : IntUpperSpace) ∈ A := hcomp _ (by omega)
      have h2 := hpar (c' - 1)
      rw [sub_add_cancel] at h2
      have himg : parityMap '' A = univ := by
        refine Set.eq_univ_of_forall fun b => ?_
        by_cases hb : parityMap (c' : IntUpperSpace) = b
        · exact ⟨c', hc, hb⟩
        · exact ⟨_, hmem, bool_aux _ _ _ hb h2⟩
      rw [himg]; exact isClosed_univ
  · -- A nonempty open set contains a whole upper ray, hence both parities.
    intro U hU
    rcases U.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · rw [image_empty]; exact isOpen_empty
    · obtain ⟨x', hx'⟩ : ∃ x' : ℤ, x = x' := ⟨x, rfl⟩
      rw [hx'] at hx
      have hx1 : ((x' + 1 : ℤ) : IntUpperSpace) ∈ U := hup U hU x' (x' + 1) hx (by omega)
      have himg : parityMap '' U = univ := by
        refine Set.eq_univ_of_forall fun b => ?_
        by_cases hb : parityMap (x' : IntUpperSpace) = b
        · exact ⟨x', hx, hb⟩
        · exact ⟨_, hx1, bool_aux _ _ _ hb (hpar x').symm⟩
      rw [himg]; exact isOpen_univ

end Engelking

end I1_5_21

section I1_5_22

open Set Topology
namespace Engelking

-- LOCAL DEF
open Classical in
/-- Engelking 1.5.22. The map from the real line to the two-point anti-discrete space that sends
the rationals to `0` (`false`) and the irrationals to `1` (`true`). -/
noncomputable def ratIrratMap : ℝ → TwoPointAntiDiscrete :=
  fun x => if x ∈ Set.range ((↑) : ℚ → ℝ) then false else true

/-- Engelking 1.5.22. The map `ratIrratMap` from the real line onto the two-point anti-discrete
space is surjective. -/
theorem ratIrratMap_surjective : Function.Surjective ratIrratMap := by
  -- The rational `0` goes to `0`, and the irrational `√2` goes to `1`.
  have hrat : (0 : ℝ) ∈ Set.range ((↑) : ℚ → ℝ) := ⟨0, Rat.cast_zero⟩
  have hirr : (√2 : ℝ) ∉ Set.range ((↑) : ℚ → ℝ) := irrational_sqrt_two
  have h0 : ratIrratMap 0 = false := by
    simp [ratIrratMap, hrat]
    rfl
  have h1 : ratIrratMap (√2) = true := by
    simp [ratIrratMap, hirr]
    rfl
  intro y
  cases y
  · exact ⟨0, h0⟩
  · exact ⟨√2, h1⟩

/-- Engelking 1.5.22. The map `ratIrratMap` from the real line to the two-point anti-discrete
space is an open mapping. -/
theorem ratIrratMap_isOpenMapping : IsOpenMapping ratIrratMap := by
  refine ⟨?_, fun A hA => ?_⟩
  · -- The only open sets of the anti-discrete target are `∅` and the whole space.
    rw [continuous_def]
    intro s hs
    rcases (TopologicalSpace.isOpen_top_iff s).1 hs with rfl | rfl
    · simp
    · simp
  · -- The image of an open set is `∅` or everything; a nonempty open set of `ℝ` contains both a
    -- rational and an irrational, so its image contains both `0` and `1`.
    rw [TopologicalSpace.isOpen_top_iff]
    rcases eq_or_ne A ∅ with rfl | hne
    · left
      simp
    · right
      have hne' : A.Nonempty := Set.ne_empty_iff_nonempty.1 hne
      obtain ⟨q, hqA⟩ :=
        (Rat.denseRange_cast : Dense (Set.range ((↑) : ℚ → ℝ))).exists_mem_open hA hne'
      obtain ⟨y, hyi, hyA⟩ := dense_irrational.exists_mem_open hA hne'
      have hx : ratIrratMap (q : ℝ) = false := by
        have hqr : (q : ℝ) ∈ Set.range ((↑) : ℚ → ℝ) := ⟨q, rfl⟩
        simp [ratIrratMap, hqr]
        rfl
      have hy : ratIrratMap y = true := by
        have hyn : y ∉ Set.range ((↑) : ℚ → ℝ) := hyi
        simp [ratIrratMap, hyn]
        rfl
      refine Set.eq_univ_of_forall fun b => ?_
      cases b
      · exact ⟨(q : ℝ), hqA, hx⟩
      · exact ⟨y, hyA, hy⟩

end Engelking

end I1_5_22

section I1_5_3

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.3. A Hausdorff space has cardinality at most `2` raised to the power `2` raised
to its density `d(X)`. -/
theorem card_le_two_pow_two_pow_density_of_t2Space (X : Type u) [TopologicalSpace X] [T2Space X] :
    Cardinal.mk X ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ density X) := by
  obtain ⟨A, hAd, hAc⟩ := exists_dense_mk_eq_density (X := X)
  -- To a point `x` assign the family of traces `U ∩ A` of its neighbourhoods.
  let φ : X → Set (Set A) := fun x => (fun U : Set X => (Subtype.val ⁻¹' U : Set A)) '' {U | U ∈ 𝓝 x}
  have hφ : Function.Injective φ := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
    have h1 : (Subtype.val ⁻¹' U : Set A) ∈ φ x := ⟨U, hU.mem_nhds hxU, rfl⟩
    rw [hxy] at h1
    obtain ⟨V', hV', heq⟩ := h1
    -- A dense set meets the neighbourhood `V ∩ V'` of `y`; that point is in `V'`, hence in `U`.
    obtain ⟨a, haA, haW⟩ := hAd.inter_nhds_nonempty (Filter.inter_mem (hV.mem_nhds hyV) hV')
    have heq' : (Subtype.val ⁻¹' V' : Set A) = Subtype.val ⁻¹' U := heq
    have haU : a ∈ U := by
      have h3 : (⟨a, haA⟩ : A) ∈ (Subtype.val ⁻¹' U : Set A) := by
        rw [← heq']
        exact haW.2
      exact h3
    exact Set.disjoint_left.1 hUV haU haW.1
  calc Cardinal.mk X ≤ Cardinal.mk (Set (Set A)) := Cardinal.mk_le_of_injective hφ
    _ = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ density X) := by
      simp only [Cardinal.mk_set, hAc]

/-- Engelking 1.5.3. A Hausdorff space has cardinality at most its density `d(X)` raised to the
power of its character `χ(X)`. -/
theorem card_le_density_pow_character_of_t2Space (X : Type u) [TopologicalSpace X] [T2Space X] :
    Cardinal.mk X ≤ density X ^ character X := by
  obtain ⟨A, hAd, hAc⟩ := exists_dense_mk_eq_density (X := X)
  rcases isEmpty_or_nonempty X with hX | hX
  · rw [Cardinal.mk_eq_zero X]
    exact zero_le
  obtain ⟨x0⟩ := hX
  -- Choose for every point a base of size at most `χ(X)`.
  have hB : ∀ x : X, ∃ B : Set (Set X), IsBaseAt x B ∧ Cardinal.mk B ≤ character X :=
    fun x => charAt_le_iff.1 (charAt_le_character x)
  choose B hBb hBc using hB
  -- The character is at least `1`, since a base at `x0` is nonempty (use `univ`).
  have hκ1 : 1 ≤ character X := by
    obtain ⟨U, hU, -⟩ := (hBb x0).2 univ ⟨isOpen_univ, mem_univ x0⟩
    calc (1 : Cardinal.{u}) = Cardinal.mk ({U} : Set (Set X)) := (Cardinal.mk_singleton U).symm
      _ ≤ Cardinal.mk (B x0) := Cardinal.mk_le_mk_of_subset (singleton_subset_iff.2 hU)
      _ ≤ character X := hBc x0
  -- Either `A = X`, or both `d(X)` and `χ(X)` are infinite.
  have hcase : A = univ ∨ (Cardinal.aleph0 ≤ density X ∧ Cardinal.aleph0 ≤ character X) := by
    by_cases hd : density X < Cardinal.aleph0
    · left
      have hAfin : A.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (by rw [hAc]; exact hd)
      exact (hAfin.isClosed.closure_eq).symm.trans hAd.closure_eq
    by_cases hκ : character X < Cardinal.aleph0
    · left
      -- Finite character: every point has a finite base, so `{x}` is a neighbourhood of `x`.
      have hx : ∀ x : X, x ∈ A := by
        intro x
        have hfin : (B x).Finite := Cardinal.lt_aleph0_iff_set_finite.1 ((hBc x).trans_lt hκ)
        have hW : (⋂ U ∈ B x, U) ∈ 𝓝 x :=
          (Filter.biInter_mem hfin).2 fun U hU => ((hBb x).1 U hU).mem_nhds
        have hsub : (⋂ U ∈ B x, U) ⊆ {x} := by
          intro z hz
          by_contra hzx
          have hxz : x ∈ ({z}ᶜ : Set X) := fun h => hzx (mem_singleton_iff.2 (Eq.symm h))
          obtain ⟨U, hU, -, hUsub⟩ := (hBb x).2 {z}ᶜ ⟨isOpen_compl_singleton, hxz⟩
          exact hUsub (mem_iInter₂.1 hz U hU) rfl
        have hxs : ({x} : Set X) ∈ 𝓝 x := Filter.mem_of_superset hW hsub
        obtain ⟨z, hzA, hzx⟩ := hAd.inter_nhds_nonempty hxs
        rw [mem_singleton_iff.1 hzx] at hzA
        exact hzA
      exact eq_univ_of_forall hx
    · right
      exact ⟨not_lt.1 hd, not_lt.1 hκ⟩
  rcases hcase with hAu | ⟨hd, hκ⟩
  · -- Here `X = A`, so `|X| = d(X) ≤ d(X)^χ(X)`.
    have hXd : Cardinal.mk X ≤ density X := by
      rw [← hAc, hAu]
      exact Cardinal.mk_univ.ge
    exact hXd.trans (Cardinal.self_le_power _ hκ1)
  · -- Main case: both cardinals infinite.
    -- Choose, for each `x`, a point of `U ∩ A` for every `U` in the base at `x`.
    have hpX : ∀ x : X, ∀ U ∈ B x, ∃ z : X, z ∈ U ∩ A := fun x U hU =>
      by
      obtain ⟨z, hzA, hzU⟩ := hAd.inter_nhds_nonempty ((hBb x).1 U hU).mem_nhds
      exact ⟨z, hzU, hzA⟩
    choose! p hp using hpX
    -- The chosen points at `x`, and the traces of the base members on them.
    let G : X → Set X := fun x => p x '' B x
    let S : X → Set X → Set A := fun x U => Subtype.val ⁻¹' (U ∩ G x)
    have hGc : ∀ x, Cardinal.mk (G x) ≤ character X := fun x =>
      Cardinal.mk_image_le.trans (hBc x)
    have hSc : ∀ x U, Cardinal.mk (S x U) ≤ character X := fun x U =>
      (Cardinal.mk_preimage_of_injective _ _ Subtype.val_injective).trans
        ((Cardinal.mk_le_mk_of_subset inter_subset_right).trans (hGc x))
    -- The family of sets of cardinality at most `χ(X)` in `A`.
    let T : Set (Set A) := {S' | Cardinal.mk S' ≤ character X}
    let F : X → Set T := fun x => (fun U : Set X => (⟨S x U, hSc x U⟩ : T)) '' B x
    let Fam : Set (Set T) := {F' | Cardinal.mk F' ≤ character X}
    have hFc : ∀ x, Cardinal.mk (F x) ≤ character X := fun x => Cardinal.mk_image_le.trans (hBc x)
    have hinj : Function.Injective (fun x => (⟨F x, hFc x⟩ : Fam)) := by
      intro x y hxy
      have hF : F x = F y := congrArg Subtype.val hxy
      by_contra hne
      obtain ⟨U0, V0, hU0, hV0, hxU0, hyV0, hdisj⟩ := t2_separation hne
      obtain ⟨U, hUB, -, hUU0⟩ := (hBb x).2 U0 ⟨hU0, hxU0⟩
      have hmem : (⟨S x U, hSc x U⟩ : T) ∈ F x := ⟨U, hUB, rfl⟩
      rw [hF] at hmem
      obtain ⟨V, hVB, hV_eq⟩ := hmem
      have hSeq : S y V = S x U := congrArg Subtype.val hV_eq
      have hIV : IsNbhd y (V ∩ V0) :=
        ⟨((hBb y).1 V hVB).1.inter hV0, ⟨((hBb y).1 V hVB).2, hyV0⟩⟩
      obtain ⟨W, hWB, hyW, hWsub⟩ := (hBb y).2 (V ∩ V0) hIV
      obtain ⟨hzW, hzA⟩ := hp y W hWB
      -- The chosen point `p y W` lies in `W ⊆ V ∩ V0` and in `G y`.
      have hzV : p y W ∈ V := (hWsub hzW).1
      have hzV0 : p y W ∈ V0 := (hWsub hzW).2
      have hmemS : (⟨p y W, hzA⟩ : A) ∈ S y V := ⟨hzV, ⟨W, hWB, rfl⟩⟩
      rw [hSeq] at hmemS
      exact Set.disjoint_left.1 hdisj (hUU0 hmemS.1) hzV0
    have hg : Cardinal.mk X ≤ Cardinal.mk Fam :=
      Cardinal.mk_le_of_injective hinj
    have hT : Cardinal.mk T ≤ density X ^ character X := by
      have h := Cardinal.mk_bounded_set_le A (character X)
      rw [hAc, max_eq_left hd] at h
      exact h
    have hTd : max (Cardinal.mk T) Cardinal.aleph0 ≤ density X ^ character X :=
      max_le hT (hd.trans (Cardinal.self_le_power _ hκ1))
    calc Cardinal.mk X ≤ Cardinal.mk Fam := hg
      _ ≤ max (Cardinal.mk T) Cardinal.aleph0 ^ character X := Cardinal.mk_bounded_set_le T _
      _ ≤ (density X ^ character X) ^ character X := Cardinal.power_le_power_right hTd
      _ = density X ^ character X := by
        rw [← Cardinal.power_mul, Cardinal.mul_eq_self hκ]

end Engelking

end I1_5_3

section I1_5_4

open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.5.4. For two continuous maps `f, g` from a topological space `X` into a
Hausdorff space `Y`, the set of points where `f` and `g` agree is closed in `X`. -/
theorem isClosed_eq_set_of_continuous_of_t2Space {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y] {f g : X → Y}
    (hf : Continuous f) (hg : Continuous g) :
    IsClosed {x : X | f x = g x} := by
  -- Show the complement {x | f x ≠ g x} is open, i.e. every such point has a neighbourhood
  -- on which f and g still disagree.
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have hne : f x ≠ g x := hx
  -- Hausdorff: disjoint open sets U1 ∋ f x and U2 ∋ g x.
  obtain ⟨U1, U2, hU1, hU2, h1, h2, hdisj⟩ := t2_separation hne
  -- f⁻¹' U1 ∩ g⁻¹' U2 is a neighbourhood of x.
  have hnhds : f ⁻¹' U1 ∩ g ⁻¹' U2 ∈ 𝓝 x :=
    Filter.inter_mem (hf.continuousAt.preimage_mem_nhds (hU1.mem_nhds h1))
      (hg.continuousAt.preimage_mem_nhds (hU2.mem_nhds h2))
  filter_upwards [hnhds] with y hy
  simp only [Set.mem_compl_iff, Set.mem_ofPred_eq]
  intro heq
  have hfy : f y ∈ U1 := hy.1
  have hgy : f y ∈ U2 := by rw [heq]; exact hy.2
  exact Set.disjoint_left.mp hdisj hfy hgy

end Engelking

end I1_5_4

section I1_5_5

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a `T₁`-space in which every neighbourhood `V` of `x` contains the closure of a
neighbourhood of `x` is regular. Take `U = U₁` from the nbhd and separate `x̄` off `F = V⁽ᶜ⁾`. -/
theorem isRegularSpace_of_closure_subset_aux {X : Type u} [TopologicalSpace X] (hX : T1Space X)
    (h : ∀ x : X, ∀ V : Set X, IsNbhd x V → ∃ U : Set X, IsNbhd x U ∧ closure U ⊆ V) :
    IsRegularSpace X := by
  refine ⟨hX, fun x F hF hx => ?_⟩
  -- `Fᶜ` is a neighbourhood of `x`; shrink it to `U` with `closure U ⊆ Fᶜ`.
  obtain ⟨U, hU, hcl⟩ := h x Fᶜ ⟨isOpen_compl_iff.2 hF, hx⟩
  refine ⟨U, (closure U)ᶜ, hU.1, isClosed_closure.isOpen_compl, hU.2, ?_, ?_⟩
  · -- `F` misses `closure U`.
    intro y hy hyc
    exact hcl hyc hy
  · -- `U` and the complement of its closure are disjoint.
    exact eq_empty_iff_forall_notMem.2 fun y hy => hy.2 (subset_closure hy.1)

/-- Auxiliary: regularity gives, for each neighbourhood `V` of `x`, a neighbourhood `U` of `x`
whose closure lies in `V`. -/
theorem exists_nbhd_closure_subset_of_isRegularSpace_aux {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) (x : X) (V : Set X) (hV : IsNbhd x V) :
    ∃ U : Set X, IsNbhd x U ∧ closure U ⊆ V := by
  obtain ⟨_, h⟩ := hX
  -- Separate `x` from the closed set `Vᶜ`.
  obtain ⟨U₁, U₂, h1, h2, hx, hF, hd⟩ :=
    h x Vᶜ (isClosed_compl_iff.2 hV.1) (fun h' => h' hV.2)
  have hsub : closure U₁ ⊆ U₂ᶜ := by
    refine closure_minimal (fun y hy hy2 => ?_) (isClosed_compl_iff.2 h2)
    have hmem : y ∈ U₁ ∩ U₂ := ⟨hy, hy2⟩
    rw [hd] at hmem
    exact hmem
  refine ⟨U₁, ⟨h1, hx⟩, hsub.trans fun y hy => ?_⟩
  by_contra hyV
  exact hy (hF hyV)

/-- Engelking 1.5.5. For a `T₁`-space, regularity can be read off from a fixed subbase: `X` is
regular exactly when, for each point `x` and each neighbourhood `V` of `x` belonging to the subbase,
some neighbourhood `U` of `x` has closure inside `V`. -/
theorem isRegularSpace_iff_closure_subset_of_mem_isSubbase {X : Type u} [TopologicalSpace X]
    (hX : T1Space X) (P : Set (Set X)) (hP : IsSubbase P) :
    IsRegularSpace X ↔
      ∀ x : X, ∀ V ∈ P, IsNbhd x V → ∃ U : Set X, IsNbhd x U ∧ closure U ⊆ V := by
  constructor
  · intro hreg x V _ hV
    exact exists_nbhd_closure_subset_of_isRegularSpace_aux hreg x V hV
  · intro H
    -- Finite intersections of members of `P` containing `x` shrink to a closure-contained nbhd.
    have key : ∀ x : X, ∀ F : Finset (Set X), (↑F : Set (Set X)) ⊆ P →
        x ∈ ⋂₀ (↑F : Set (Set X)) →
        ∃ U : Set X, IsNbhd x U ∧ closure U ⊆ ⋂₀ (↑F : Set (Set X)) := by
      intro x F
      induction F using Finset.induction_on with
      | empty =>
        intro _ _
        exact ⟨univ, ⟨isOpen_univ, mem_univ _⟩, by simp⟩
      | insert V F hVF ih =>
        intro hsub hx
        rw [Finset.coe_insert] at hsub hx ⊢
        rw [sInter_insert] at hx ⊢
        have hVP : V ∈ P := hsub (mem_insert _ _)
        have hsub' : (↑F : Set (Set X)) ⊆ P := (subset_insert _ _).trans hsub
        obtain ⟨U₁, hU₁, hcl₁⟩ := H x V hVP ⟨hP.1 V hVP, hx.1⟩
        obtain ⟨U₂, hU₂, hcl₂⟩ := ih hsub' hx.2
        refine ⟨U₁ ∩ U₂, ⟨hU₁.1.inter hU₂.1, ⟨hU₁.2, hU₂.2⟩⟩, ?_⟩
        exact (closure_inter_subset_inter_closure _ _).trans (inter_subset_inter hcl₁ hcl₂)
    refine isRegularSpace_of_closure_subset_aux hX fun x V hV => ?_
    -- Every neighbourhood of `x` contains a finite intersection of members of `P` around `x`.
    obtain ⟨B, hB, hxB, hBV⟩ := ((isBase_iff_forall_isNbhd).1 hP.2).2 x V hV
    obtain ⟨G, -, hGP, rfl⟩ := hB
    obtain ⟨U, hU, hcl⟩ := key x G hGP hxB
    exact ⟨U, hU, hcl.trans hBV⟩

/-- Engelking 1.5.5 (in particular). For a `T₁`-space, regularity can be read off from all
neighbourhoods: `X` is regular exactly when every neighbourhood `V` of every point `x` contains
the closure of some neighbourhood `U` of `x`. -/
theorem isRegularSpace_iff_closure_subset_of_isNbhd {X : Type u} [TopologicalSpace X]
    (hX : T1Space X) :
    IsRegularSpace X ↔
      ∀ x : X, ∀ V : Set X, IsNbhd x V → ∃ U : Set X, IsNbhd x U ∧ closure U ⊆ V :=
  ⟨fun hreg x V hV => exists_nbhd_closure_subset_of_isRegularSpace_aux hreg x V hV,
    fun H => isRegularSpace_of_closure_subset_aux hX H⟩

end Engelking

end I1_5_5

section I1_5_6

open Set Topology
namespace Engelking

-- LOCAL DEF
/-- Engelking 1.5.6. The set of reciprocals of the nonzero integers, as a subset of the reals. -/
def example156Z : Set ℝ := {z | ∃ n : ℤ, n ≠ 0 ∧ z = 1 / (n : ℝ)}

-- LOCAL DEF
/-- Engelking 1.5.6 (auxiliary). The basic neighbourhood `U_i(x)` of the example: the interval
`(x - 1/i, x + 1/i)`, with the reciprocals removed when `x = 0`. -/
noncomputable def ex156S (x : ℝ) (i : ℕ) : Set ℝ :=
  if x = 0 then Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ)) \ example156Z
  else Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ))

/-- Engelking 1.5.6 (auxiliary): the members of `example156Nbhd x` are the sets `ex156S x i`. -/
theorem mem_example156Nbhd_iff {x : ℝ} {U : Set ℝ} :
    U ∈ example156Nbhd x ↔ ∃ i : ℕ, 0 < i ∧ U = ex156S x i :=
  Iff.rfl

/-- Engelking 1.5.6 (auxiliary): every `ex156S x i` lies in the open interval. -/
theorem ex156S_sub (x : ℝ) (i : ℕ) :
    ex156S x i ⊆ Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ)) := by
  unfold ex156S
  split_ifs
  · exact sdiff_subset
  · exact subset_rfl

/-- Engelking 1.5.6 (auxiliary): for `x ≠ 0` the set is just the interval. -/
theorem ex156S_of_ne {x : ℝ} (hx : x ≠ 0) (i : ℕ) :
    ex156S x i = Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ)) := by
  unfold ex156S
  rw [ite_eq_right hx]

/-- Engelking 1.5.6 (auxiliary): at `0` the set is the interval with the reciprocals removed. -/
theorem ex156S_of_eq_zero (i : ℕ) :
    ex156S 0 i = Ioo (0 - 1 / (i : ℝ)) (0 + 1 / (i : ℝ)) \ example156Z := by
  unfold ex156S
  rw [ite_eq_left rfl]

/-- Engelking 1.5.6 (auxiliary): the basic sets shrink as the index grows. -/
theorem ex156S_mono {x : ℝ} {i j : ℕ} (hi : 0 < i) (h : i ≤ j) :
    ex156S x j ⊆ ex156S x i := by
  have hd : 1 / (j : ℝ) ≤ 1 / (i : ℝ) :=
    one_div_le_one_div_of_le (Nat.cast_pos.2 hi) (Nat.cast_le.2 h)
  have hI : Ioo (x - 1 / (j : ℝ)) (x + 1 / (j : ℝ)) ⊆ Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ)) :=
    Ioo_subset_Ioo (by linarith) (by linarith)
  unfold ex156S
  split_ifs
  · exact fun z hz => ⟨hI hz.1, hz.2⟩
  · exact hI

/-- Engelking 1.5.6 (auxiliary): `x` belongs to its own basic set. -/
theorem ex156S_mem (x : ℝ) {i : ℕ} (hi : 0 < i) : x ∈ ex156S x i := by
  have hpos : 0 < 1 / (i : ℝ) := one_div_pos.2 (Nat.cast_pos.2 hi)
  unfold ex156S
  split_ifs with hx
  · refine ⟨⟨by linarith, by linarith⟩, ?_⟩
    rintro ⟨n, hn, h⟩
    rw [hx] at h
    exact one_div_ne_zero (Int.cast_ne_zero.2 hn) h.symm
  · exact ⟨by linarith, by linarith⟩

/-- Engelking 1.5.6 (auxiliary): a neighbourhood as in the axioms is open in the generated
topology (it is a one-element union of basic sets). -/
theorem ex156_isOpen_of_mem {x : ℝ} {U : Set ℝ} (hB : NbhdSystemAxioms example156Nbhd)
    (hU : U ∈ example156Nbhd x) : IsOpen[topologyOfNbhdSystem example156Nbhd] U :=
  (hB.isOpen_topologyOfNbhdSystem_iff).2
    ⟨{U}, singleton_subset_iff.2 (mem_iUnion.2 ⟨x, hU⟩), (sUnion_singleton U).symm⟩

/-- Engelking 1.5.6 (auxiliary): if an open set contains `x`, some `Ioo (x - 1/j, x + 1/j)`
lies inside it. -/
theorem ex156_small_ball {O : Set ℝ} (hO : IsOpen O) {x : ℝ} (hx : x ∈ O) :
    ∃ j : ℕ, 0 < j ∧ Ioo (x - 1 / (j : ℝ)) (x + 1 / (j : ℝ)) ⊆ O := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO x hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨n + 1, Nat.succ_pos n, fun z hz => hball ?_⟩
  have hc : 1 / ((n + 1 : ℕ) : ℝ) < ε := by
    push_cast
    exact hn
  rw [Metric.mem_ball, Real.dist_eq, abs_sub_lt_iff]
  constructor <;> linarith [hz.1, hz.2]

/-- Engelking 1.5.6 (auxiliary): away from `0`, a point `p` outside `Z` has a basic
neighbourhood (of some index) missing `Z`. -/
theorem ex156_avoid (p : ℝ) (hp : p ∉ example156Z) :
    ∃ j : ℕ, 0 < j ∧ ex156S p j ∩ example156Z = ∅ := by
  by_cases h0 : p = 0
  · subst h0
    refine ⟨1, one_pos, ?_⟩
    rw [ex156S_of_eq_zero]
    exact sdiff_inter_self
  · have hpa : 0 < |p| := abs_pos.2 h0
    obtain ⟨N, hN⟩ := exists_nat_gt (2 / |p|)
    have hNp : 2 < |p| * N := by
      have := (div_lt_iff₀ hpa).1 hN
      linarith
    -- the reciprocals of integers of bounded size form a finite set missing `p`
    set G : Set ℝ := (fun n : ℤ => 1 / (n : ℝ)) '' (Set.Icc (-(N : ℤ)) (N : ℤ) \ {0}) with hG
    have hGfin : G.Finite := ((Set.finite_Icc _ _).sdiff).image _
    have hpG : p ∉ G := by
      rintro ⟨n, ⟨-, hn0⟩, rfl⟩
      exact hp ⟨n, fun h => hn0 h, rfl⟩
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hGfin.isClosed.isOpen_compl p hpG
    have hδ : 0 < min ε (|p| / 2) := lt_min hε (half_pos hpa)
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
    obtain ⟨hdε, hdp⟩ := lt_min_iff.1 hm
    refine ⟨m + 1, Nat.succ_pos m, ?_⟩
    refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro z ⟨hz, n, hn0, rfl⟩
    rw [ex156S_of_ne h0] at hz
    obtain ⟨hl, hr⟩ := hz
    push_cast at hl hr
    -- the distance from `1/n` to `p` is less than `1/(m+1)`
    have hdist : |1 / (n : ℝ) - p| < 1 / ((m : ℝ) + 1) := by
      rw [abs_sub_lt_iff]
      constructor <;> linarith
    have hw : |p| / 2 < |1 / (n : ℝ)| := by
      have h1 := abs_sub_abs_le_abs_sub p (1 / (n : ℝ))
      rw [abs_sub_comm] at h1
      linarith
    have ha' : 0 < |(n : ℝ)| := abs_pos.2 (Int.cast_ne_zero.2 hn0)
    have hwabs : |1 / (n : ℝ)| = 1 / |(n : ℝ)| := by
      rw [abs_div, abs_one]
    rw [hwabs] at hw
    have h2 : |p| / 2 * |(n : ℝ)| < 1 := (lt_div_iff₀ ha').1 hw
    have h3 : |p| * |(n : ℝ)| < 2 := by linarith
    have h4 : |(n : ℝ)| < (N : ℝ) := lt_of_mul_lt_mul_left (by linarith) hpa.le
    have h5 : |n| < (N : ℤ) := by
      have : ((|n| : ℤ) : ℝ) < ((N : ℤ) : ℝ) := by
        rw [Int.cast_abs]
        push_cast
        exact h4
      exact_mod_cast this
    have hnI : n ∈ Set.Icc (-(N : ℤ)) (N : ℤ) := by
      obtain ⟨h6, h7⟩ := abs_lt.1 h5
      exact ⟨h6.le, h7.le⟩
    have hmemG : 1 / (n : ℝ) ∈ G := ⟨n, ⟨hnI, by simpa using hn0⟩, rfl⟩
    have hmemBall : 1 / (n : ℝ) ∈ Metric.ball p ε := by
      rw [Metric.mem_ball, Real.dist_eq]
      linarith
    exact hball hmemBall hmemG

/-- Engelking 1.5.6 (auxiliary): the set `Z` is countable. -/
theorem example156Z_countable : example156Z.Countable := by
  refine (Set.countable_range (fun n : ℤ => 1 / (n : ℝ))).mono ?_
  rintro z ⟨n, -, rfl⟩
  exact ⟨n, rfl⟩

/-- Engelking 1.5.6. The neighbourhood system of the example satisfies (BP1)-(BP3). -/
theorem example156Nbhd_nbhdSystemAxioms : NbhdSystemAxioms example156Nbhd := by
  refine ⟨fun x => ⟨ex156S x 1, mem_example156Nbhd_iff.2 ⟨1, one_pos, rfl⟩⟩,
    fun x U hU => ?_, fun x y U hxU hU => ?_, fun x U₁ h₁ U₂ h₂ => ?_⟩
  · obtain ⟨i, hi, rfl⟩ := mem_example156Nbhd_iff.1 hU
    exact ex156S_mem x hi
  · obtain ⟨i, hi, rfl⟩ := mem_example156Nbhd_iff.1 hU
    by_cases hy : y = 0
    · subst hy
      by_cases hx : x = 0
      · subst hx
        exact ⟨ex156S 0 i, mem_example156Nbhd_iff.2 ⟨i, hi, rfl⟩, subset_rfl⟩
      · rw [ex156S_of_eq_zero] at hxU
        obtain ⟨j₀, hj₀, hsmall⟩ :=
          ex156_small_ball (isOpen_Ioo : IsOpen (Ioo (0 - 1 / (i : ℝ)) (0 + 1 / (i : ℝ)))) hxU.1
        obtain ⟨j₁, hj₁, hdisj⟩ := ex156_avoid x hxU.2
        refine ⟨ex156S x (max j₀ j₁),
          mem_example156Nbhd_iff.2 ⟨max j₀ j₁, lt_of_lt_of_le hj₀ (le_max_left _ _), rfl⟩, ?_⟩
        rw [ex156S_of_eq_zero]
        intro z hz
        have hzj₀ : z ∈ ex156S x j₀ := ex156S_mono hj₀ (le_max_left _ _) hz
        have hzO := hsmall (ex156S_sub x j₀ hzj₀)
        refine ⟨hzO, fun hzZ => ?_⟩
        have h' : z ∈ ex156S x j₁ ∩ example156Z :=
          ⟨ex156S_mono hj₁ (le_max_right _ _) hz, hzZ⟩
        rw [hdisj] at h'
        exact h'
    · rw [ex156S_of_ne hy] at hxU ⊢
      obtain ⟨j₀, hj₀, hsmall⟩ :=
        ex156_small_ball (isOpen_Ioo : IsOpen (Ioo (y - 1 / (i : ℝ)) (y + 1 / (i : ℝ)))) hxU
      refine ⟨ex156S x j₀, mem_example156Nbhd_iff.2 ⟨j₀, hj₀, rfl⟩, ?_⟩
      exact (ex156S_sub x j₀).trans hsmall
  · obtain ⟨i₁, hi₁, rfl⟩ := mem_example156Nbhd_iff.1 h₁
    obtain ⟨i₂, hi₂, rfl⟩ := mem_example156Nbhd_iff.1 h₂
    exact ⟨ex156S x (max i₁ i₂),
      mem_example156Nbhd_iff.2 ⟨max i₁ i₂, lt_of_lt_of_le hi₁ (le_max_left _ _), rfl⟩,
      subset_inter (ex156S_mono hi₁ (le_max_left _ _)) (ex156S_mono hi₂ (le_max_right _ _))⟩

/-- Engelking 1.5.6. The neighbourhood system of the example satisfies (BP4). -/
theorem example156Nbhd_nbhdSystemSeparated : NbhdSystemSeparated example156Nbhd := by
  intro x y hxy
  have hpos : 0 < |x - y| := abs_pos.2 (sub_ne_zero.2 hxy)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hpos)
  refine ⟨ex156S x (n + 1), mem_example156Nbhd_iff.2 ⟨n + 1, Nat.succ_pos n, rfl⟩,
    ex156S y (n + 1), mem_example156Nbhd_iff.2 ⟨n + 1, Nat.succ_pos n, rfl⟩, ?_⟩
  refine Set.eq_empty_iff_forall_notMem.2 ?_
  rintro z ⟨h1, h2⟩
  have h1' := ex156S_sub x (n + 1) h1
  have h2' := ex156S_sub y (n + 1) h2
  push_cast at h1' h2' hn
  obtain ⟨a1, a2⟩ := h1'
  obtain ⟨b1, b2⟩ := h2'
  have key : |x - y| < 2 * (1 / ((n : ℝ) + 1)) := by
    rw [abs_sub_lt_iff]
    constructor <;> linarith
  linarith

/-- Engelking 1.5.6. The space of the example is a Hausdorff space. -/
theorem example156Space_t2Space : T2Space Example156Space :=
  t2Space_topologyOfNbhdSystem_of_nbhdSystemSeparated example156Nbhd
    example156Nbhd_nbhdSystemAxioms example156Nbhd_nbhdSystemSeparated

/-- Engelking 1.5.6 (auxiliary): `Z` is closed in the space of the example, with the
topology of the example (stated with the instance given explicitly). -/
theorem example156Z_isClosed_subspace :
    @IsClosed Example156Space _ {z : Example156Space | (z : ℝ) ∈ example156Z} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro p hp
  obtain ⟨j, hj, hdisj⟩ := ex156_avoid (p : ℝ) hp
  refine ⟨(ex156S p j : Set Example156Space), ?_, ?_, ex156S_mem p hj⟩
  · intro z hz hzZ
    have h' : (z : ℝ) ∈ ex156S p j ∩ example156Z := ⟨hz, hzZ⟩
    rw [hdisj] at h'
    exact h'
  · exact ex156_isOpen_of_mem example156Nbhd_nbhdSystemAxioms ⟨j, hj, rfl⟩

/-- Engelking 1.5.6. The set `Z` is closed in the space of the example. -/
theorem example156Z_isClosed :
    @IsClosed Example156Space _ {z : Example156Space | (z : ℝ) ∈ example156Z} :=
  example156Z_isClosed_subspace

/-- Engelking 1.5.6. The point `0` does not belong to `Z`. -/
theorem zero_not_mem_example156Z : (0 : ℝ) ∉ example156Z := by
  rintro ⟨n, hn, h⟩
  exact one_div_ne_zero (Int.cast_ne_zero.2 hn) h.symm

/-- Engelking 1.5.6. Any open set containing `0` and any open set containing `Z` meet, so
the separation required by regularity fails at `0` and `Z`. -/
theorem example156_open_sets_meet {U₁ U₂ : Set Example156Space}
    (hU₁ : IsOpen U₁) (hU₂ : IsOpen U₂)
    (h0 : ((0 : ℝ) : Example156Space) ∈ U₁)
    (hZ : (example156Z : Set Example156Space) ⊆ U₂) :
    U₁ ∩ U₂ ≠ ∅ := by
  have hnhd := example156Nbhd_nbhdSystemAxioms.isNbhdSystem
  -- a basic neighbourhood of `0` lies in `U₁`
  obtain ⟨V₁, hV₁, -, hV₁U⟩ := (hnhd 0).2 (U₁ : Set ℝ) ⟨hU₁, h0⟩
  obtain ⟨i, hi, rfl⟩ := mem_example156Nbhd_iff.1 hV₁
  -- pick the reciprocal `w = 1/(i+1)`, which lies in `Z` and in `(-1/i, 1/i)`
  have hne : (((i : ℤ) + 1 : ℤ) : ℝ) ≠ 0 := by
    exact_mod_cast (by omega : (i : ℤ) + 1 ≠ 0)
  set w : ℝ := 1 / (((i : ℤ) + 1 : ℤ) : ℝ) with hw_def
  have hwZ : w ∈ example156Z := ⟨(i : ℤ) + 1, by omega, rfl⟩
  have hw2 : (w : Example156Space) ∈ U₂ := hZ hwZ
  have hwne : w ≠ 0 := one_div_ne_zero hne
  -- a basic neighbourhood of `w` lies in `U₂`
  obtain ⟨V₂, hV₂, -, hV₂U⟩ := (hnhd w).2 (U₂ : Set ℝ) ⟨hU₂, hw2⟩
  obtain ⟨k, hk, rfl⟩ := mem_example156Nbhd_iff.1 hV₂
  -- the open set `(-1/i, 1/i) ∩ (w - 1/k, w + 1/k)` contains `w`
  have hwpos : 0 < w := by
    rw [hw_def]
    exact one_div_pos.2 (by exact_mod_cast (by omega : (0 : ℤ) < (i : ℤ) + 1))
  have hwlt : w < 1 / (i : ℝ) := by
    rw [hw_def]
    apply one_div_lt_one_div_of_lt (by exact_mod_cast hi)
    have : (i : ℝ) < (((i : ℤ) + 1 : ℤ) : ℝ) := by exact_mod_cast (by omega : (i : ℤ) < (i : ℤ) + 1)
    exact this
  have hwk : w ∈ ex156S w k := ex156S_mem w hk
  have hO : IsOpen (Ioo (0 - 1 / (i : ℝ)) (0 + 1 / (i : ℝ)) ∩ ex156S w k) := by
    apply IsOpen.inter isOpen_Ioo
    rw [ex156S_of_ne hwne]
    exact isOpen_Ioo
  have hwO : w ∈ Ioo (0 - 1 / (i : ℝ)) (0 + 1 / (i : ℝ)) ∩ ex156S w k := by
    refine ⟨⟨by linarith, by linarith⟩, hwk⟩
  -- the dense complement of `Z` meets this open set
  have hdense : Dense (example156Z)ᶜ := Set.Countable.dense_compl ℝ example156Z_countable
  obtain ⟨z, hzZ, hzO⟩ := hdense.exists_mem_open hO ⟨w, hwO⟩
  have hz1 : z ∈ ex156S 0 i := by
    rw [ex156S_of_eq_zero]
    exact ⟨hzO.1, hzZ⟩
  have hz2 : z ∈ ex156S w k := hzO.2
  intro hempty
  have hmem : ((z : ℝ) : Example156Space) ∈ U₁ ∩ U₂ := ⟨hV₁U hz1, hV₂U hz2⟩
  rw [hempty] at hmem
  exact hmem

/-- Engelking 1.5.6. The space of the example is not a regular space. -/
theorem example156Space_not_isRegularSpace : ¬ IsRegularSpace Example156Space := by
  rintro ⟨-, hreg⟩
  obtain ⟨U₁, U₂, hU₁, hU₂, h0, hZ, hdisj⟩ :=
    hreg ((0 : ℝ) : Example156Space) (example156Z : Set Example156Space)
      example156Z_isClosed_subspace zero_not_mem_example156Z
  exact example156_open_sets_meet hU₁ hU₂ h0 hZ hdisj

end Engelking

end I1_5_6

section I1_5_7

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.7. For every regular space `X`, the weight `w(X)` is at most `2` raised to the
density `d(X)` (the book writes `exp d(X)` for this power). -/
theorem weight_le_two_pow_density_of_isRegularSpace (X : Type u) [TopologicalSpace X]
    (hX : IsRegularSpace X) :
    weight X ≤ (2 : Cardinal.{u}) ^ density X := by
  -- Regularity in Mathlib's form.
  have hR : RegularSpace X := (isRegularSpace_iff.1 hX).2
  -- Fix a dense set `A` with `|A| = d(X)`.
  obtain ⟨A, hAd, hAc⟩ := exists_dense_mk_eq_density (X := X)
  -- The candidate base: the interiors of closures of subsets of `A`.
  have hbase : IsBase ((fun B : Set X => interior (closure B)) '' Set.powerset A) := by
    rw [isBase_iff_forall_isNbhd]
    refine ⟨?_, ?_⟩
    · rintro _ ⟨B, -, rfl⟩
      exact isOpen_interior
    · intro x V hV
      obtain ⟨hVo, hxV⟩ := hV
      -- Regularity gives an open `t ∋ x` with `closure t ⊆ V`.
      obtain ⟨W, hWn, hWc, hWV⟩ := exists_mem_nhds_isClosed_subset (hVo.mem_nhds hxV)
      obtain ⟨t, htW, hto, hxt⟩ := mem_nhds_iff.1 hWn
      have hcl : closure t ⊆ V := (closure_minimal htW hWc).trans hWV
      -- Density: `t ⊆ closure (t ∩ A)`, so `t ⊆ interior (closure (t ∩ A))`.
      have hsub1 : t ⊆ interior (closure (t ∩ A)) :=
        interior_maximal (hAd.open_subset_closure_inter hto) hto
      have hsub2 : interior (closure (t ∩ A)) ⊆ V :=
        (interior_subset.trans (closure_mono inter_subset_left)).trans hcl
      exact ⟨interior (closure (t ∩ A)), ⟨t ∩ A, mem_powerset inter_subset_right, rfl⟩,
        hsub1 hxt, hsub2⟩
  rw [weight_le_iff]
  refine ⟨_, hbase, ?_⟩
  -- Counting: the family has at most `2 ^ |A|` members.
  calc Cardinal.mk ((fun B : Set X => interior (closure B)) '' Set.powerset A)
      ≤ Cardinal.mk (Set.powerset A) := Cardinal.mk_image_le
    _ = (2 : Cardinal.{u}) ^ Cardinal.mk A := Cardinal.mk_powerset A
    _ = (2 : Cardinal.{u}) ^ density X := by rw [hAc]

end Engelking

end I1_5_7

section I1_5_8

open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.5.8. Let `P` be a subbase of a `T₁`-space `X`. Then `X` is a Tychonoff space if and
only if for every point `x` and every member `V` of `P` containing `x`, there is a continuous
`f : X → I` with `f x = 0` and `f = 1` off `V`. -/
theorem isTychonoff_iff_subbase_member_exists_continuous [T1Space X] {P : Set (Set X)}
    (hP : IsSubbase P) :
    IsTychonoff X ↔ ∀ x : X, ∀ V ∈ P, x ∈ V →
      ∃ f : X → unitInterval, Continuous f ∧ f x = 0 ∧ ∀ y ∈ Vᶜ, f y = 1 := by
  constructor
  · -- Necessity: `Vᶜ` is closed and does not contain `x`.
    intro hT x V hV hx
    have hVo : IsOpen V := hP.1 V hV
    exact hT.2 x Vᶜ hVo.isClosed_compl (fun h => h hx)
  · intro h
    refine ⟨inferInstance, fun x F hF hx => ?_⟩
    -- Finitely many members of `P` containing `x`: their maxima of the separating functions
    -- vanish at `x` and equal `1` at every point outside one of the members.
    have key : ∀ s : Finset (Set X), (∀ V ∈ s, V ∈ P ∧ x ∈ V) →
        ∃ g : X → unitInterval, Continuous g ∧ g x = 0 ∧
          ∀ y, (∃ V ∈ s, y ∉ V) → g y = 1 := by
      intro s
      induction s using Finset.induction_on with
      | empty =>
        exact fun _ => ⟨fun _ => 0, continuous_const, rfl, fun y ⟨V, hV, _⟩ => absurd hV (Finset.notMem_empty V)⟩
      | insert a s ha ih =>
        intro hs
        obtain ⟨ga, hga, hgax, hgay⟩ :=
          h x a (hs a (Finset.mem_insert_self a s)).1 (hs a (Finset.mem_insert_self a s)).2
        obtain ⟨gs, hgs, hgsx, hgsy⟩ := ih fun V hV => hs V (Finset.mem_insert_of_mem hV)
        refine ⟨fun y => max (ga y) (gs y), hga.max hgs, by simp [hgax, hgsx], ?_⟩
        rintro y ⟨V, hVs, hyV⟩
        rcases Finset.mem_insert.1 hVs with rfl | hVs'
        · have h1 : ga y = 1 := hgay y hyV
          show max (ga y) (gs y) = 1
          rw [h1]
          exact max_eq_left le_top
        · have h1 : gs y = 1 := hgsy y ⟨V, hVs', hyV⟩
          show max (ga y) (gs y) = 1
          rw [h1]
          exact max_eq_right le_top
    -- `F` is closed and `x ∉ F`, so `Fᶜ` is an open neighbourhood of `x`; by the base property
    -- it contains a finite intersection of members of `P` containing `x`.
    obtain ⟨W, hWB, hxW, hWU⟩ :=
      (isBase_iff_forall_isNbhd.1 hP.2).2 x Fᶜ ⟨hF.isOpen_compl, hx⟩
    obtain ⟨F', hF'ne, hF'P, rfl⟩ := hWB
    obtain ⟨g, hg, hgx, hgy⟩ := key F' fun V hV =>
      ⟨hF'P (Finset.mem_coe.2 hV), Set.mem_sInter.1 hxW V (Finset.mem_coe.2 hV)⟩
    refine ⟨g, hg, hgx, fun y hy => hgy y ?_⟩
    by_contra hcon
    push Not at hcon
    exact hWU (fun V hV => hcon V (Finset.mem_coe.1 hV)) hy

/-- Engelking 1.5.8. Let `X` be a `T₁`-space. Then `X` is a Tychonoff space if and only if for every
point `x` and every neighbourhood `V` of `x`, there is a continuous `f : X → I` with `f x = 0` and
`f = 1` off `V`. -/
theorem isTychonoff_iff_nbhd_exists_continuous [T1Space X] :
    IsTychonoff X ↔ ∀ (x : X) (V : Set X), IsNbhd x V →
      ∃ f : X → unitInterval, Continuous f ∧ f x = 0 ∧ ∀ y ∈ Vᶜ, f y = 1 := by
  -- The family of all open sets is a subbase, so this is the previous theorem for it.
  have hP : IsSubbase {U : Set X | IsOpen U} := by
    rw [isSubbase_iff]
    refine ⟨fun U hU => hU, ?_, ?_⟩
    · exact (TopologicalSpace.generateFrom_setOfPred_isOpen _).symm
    · exact eq_univ_of_forall fun x => mem_sUnion.2 ⟨univ, isOpen_univ, mem_univ x⟩
  exact (isTychonoff_iff_subbase_member_exists_continuous hP).trans
    ⟨fun h x V hV => h x V hV.1 hV.2, fun h x V hV hx => h x V ⟨hV, hx⟩⟩

end Engelking

end I1_5_8

section I1_5_9

open Set Topology
namespace Engelking

/-- Engelking 1.5.9. The extra point `z₀ = (0, -1)` of the space `M`.
-- LOCAL DEF -/
def example159Z0 : Example159Space := ⟨(0, -1), Or.inr rfl⟩

/-- Engelking 1.5.9. The segment `L_i` of the line `L = {y = 0}`, consisting of the points
`(x, 0)` with `i - 1 ≤ x ≤ i`, for `i = 1, 2, …`.
-- LOCAL DEF -/
def example159Seg (i : ℕ) : Set Example159Space :=
  {z | z.1.2 = 0 ∧ (i : ℝ) - 1 ≤ z.1.1 ∧ z.1.1 ≤ i}

/-- Engelking 1.5.9. The basic neighbourhood `U_i(z₀)` of `z₀`: the point `z₀` together with the
points of `M₀` whose first coordinate is at least `i`, for `i = 1, 2, …`.
-- LOCAL DEF -/
def example159Ui (i : ℕ) : Set Example159Space :=
  {z | z = example159Z0 ∨ (0 ≤ z.1.2 ∧ (i : ℝ) ≤ z.1.1)}

/-! ### Auxiliary facts about the space `M` (block A: neighbourhoods on `L`) -/

/-- Auxiliary: the set `A₁(a) ∪ A₂(a)` of `M`, for a point of `L` with first coordinate `a`. -/
def ex159N (a : ℝ) : Set Example159Space :=
  Subtype.val ⁻¹' (example159A1 a ∪ example159A2 a)

/-- Auxiliary: the point `(a, 0)` of `L`. -/
def ex159L (a : ℝ) : Example159Space := ⟨(a, 0), Or.inl le_rfl⟩

/-- Auxiliary: a union of two finite-type sets of points lying on two vertical lines. -/
def ex159S (a b : ℝ) : Set Example159Space :=
  {w | w.1.1 = a ∧ w.1.2 = a - b} ∪ {w | w.1.1 = b ∧ w.1.2 = b - a}

theorem ex159_mem_N {a : ℝ} {w : Example159Space} :
    w ∈ ex159N a ↔ 0 ≤ w.1.2 ∧ w.1.2 ≤ 2 ∧ (w.1.1 = a ∨ w.1.1 = a + w.1.2) := by
  unfold ex159N
  constructor
  · rintro (⟨h1, h2, h3⟩ | ⟨y, h0, h2, h1⟩)
    · exact ⟨h2, h3, Or.inl h1⟩
    · have e1 : w.1.1 = a + y := by rw [h1]
      have e2 : w.1.2 = y := by rw [h1]
      exact ⟨by rw [e2]; exact h0, by rw [e2]; exact h2, Or.inr (by rw [e1, e2])⟩
  · rintro ⟨h0, h2, h3 | h3⟩
    · exact Or.inl ⟨h3, h0, h2⟩
    · exact Or.inr ⟨w.1.2, h0, h2, Prod.ext h3 rfl⟩

theorem ex159_eq_of_L {x y : Example159Space} (hx : x.1.2 = 0) (hy : y.1.2 = 0)
    (h : x.1.1 = y.1.1) : x = y :=
  Subtype.ext (Prod.ext h (hx.trans hy.symm))

theorem ex159_type (x : Example159Space) : x.1.2 = 0 ∨ 0 < x.1.2 ∨ x.1 = (0, -1) := by
  rcases x.2 with h | h
  · rcases h.eq_or_lt with h' | h'
    · exact Or.inl h'.symm
    · exact Or.inr (Or.inl h')
  · exact Or.inr (Or.inr h)

theorem ex159_empty_inter {U V : Set Example159Space} (h : ∀ w, w ∈ U → w ∈ V → False) :
    U ∩ V = ∅ := by
  ext w
  simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  exact fun h1 h2 => h w h1 h2

theorem ex159_mem_L {x : Example159Space} (hx : x.1.2 = 0) (B : Set Example159Space)
    (hB : B.Finite) (hxB : x ∉ B) : ex159N x.1.1 \ B ∈ example159Nbhd x :=
  Or.inl ⟨hx, B, hB, hxB, rfl⟩

theorem ex159_mem_L0 {x : Example159Space} (hx : x.1.2 = 0) :
    ex159N x.1.1 ∈ example159Nbhd x := by
  have h := ex159_mem_L hx ∅ Set.finite_empty (by simp)
  rwa [sdiff_empty] at h

theorem ex159_mem_pos {x : Example159Space} (hx : 0 < x.1.2) :
    ({x} : Set Example159Space) ∈ example159Nbhd x :=
  Or.inr (Or.inl ⟨hx, rfl⟩)

theorem ex159_mem_Z0 {x : Example159Space} (hx : x.1 = (0, -1)) (i : ℕ) (hi : 0 < i) :
    ({x} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ (i : ℝ) ≤ p.1.1}) ∈ example159Nbhd x :=
  Or.inr (Or.inr ⟨hx, i, hi, rfl⟩)

theorem ex159_nbhd_L {x : Example159Space} {U : Set Example159Space} (hx : x.1.2 = 0)
    (hU : U ∈ example159Nbhd x) :
    ∃ B : Set Example159Space, B.Finite ∧ x ∉ B ∧ U = ex159N x.1.1 \ B := by
  rcases hU with ⟨-, B, hB, hxB, hUB⟩ | ⟨h, -⟩ | ⟨h, -⟩
  · exact ⟨B, hB, hxB, hUB⟩
  · linarith
  · norm_num [h] at hx

theorem ex159_nbhd_pos {x : Example159Space} {U : Set Example159Space} (hx : 0 < x.1.2)
    (hU : U ∈ example159Nbhd x) : U = {x} := by
  rcases hU with ⟨h, -⟩ | ⟨-, h⟩ | ⟨h, -⟩
  · linarith
  · exact h
  · norm_num [h] at hx

theorem ex159_nbhd_Z0 {x : Example159Space} {U : Set Example159Space} (hx : x.1 = (0, -1))
    (hU : U ∈ example159Nbhd x) :
    ∃ i : ℕ, 0 < i ∧ U = {x} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ (i : ℝ) ≤ p.1.1} := by
  rcases hU with ⟨h, -⟩ | ⟨h, -⟩ | ⟨-, i, hi, h⟩
  · norm_num [hx] at h
  · norm_num [hx] at h
  · exact ⟨i, hi, h⟩

theorem ex159_self_mem (x : Example159Space) {U : Set Example159Space}
    (hU : U ∈ example159Nbhd x) : x ∈ U := by
  rcases hU with ⟨hx, B, -, hxB, rfl⟩ | ⟨-, rfl⟩ | ⟨-, i, -, rfl⟩
  · exact ⟨ex159_mem_N.2 ⟨hx.ge, by linarith, Or.inl rfl⟩, hxB⟩
  · exact mem_singleton x
  · exact Or.inl (mem_singleton x)

theorem ex159_S_sub {a b : ℝ} (hab : a ≠ b) : ex159N a ∩ ex159N b ⊆ ex159S a b := by
  rintro w ⟨ha, hb⟩
  obtain ⟨-, -, ha'⟩ := ex159_mem_N.1 ha
  obtain ⟨-, -, hb'⟩ := ex159_mem_N.1 hb
  rcases ha' with h1 | h1 <;> rcases hb' with h3 | h3
  · exact absurd (h1.symm.trans h3) hab
  · exact Or.inl ⟨h1, by linarith⟩
  · exact Or.inr ⟨h3, by linarith⟩
  · exact absurd (show a = b by linarith) hab

theorem ex159_S_finite (a b : ℝ) : (ex159S a b).Finite := by
  unfold ex159S
  refine Set.Finite.union ?_ ?_ <;> apply Set.Subsingleton.finite <;>
    rintro u ⟨h1, h2⟩ v ⟨h3, h4⟩ <;> exact Subtype.ext (Prod.ext (by linarith) (by linarith))

theorem ex159_N_inter_finite {a b : ℝ} (hab : a ≠ b) : (ex159N a ∩ ex159N b).Finite :=
  (ex159_S_finite a b).subset (ex159_S_sub hab)

/-! Neighbourhood systems on `L` and the points of `M₀ \ L`: the pairwise separation lemmas. -/

theorem ex159_LL {x y : Example159Space} (hx : x.1.2 = 0) (hy : y.1.2 = 0) (hxy : x ≠ y) :
    ∃ U ∈ example159Nbhd x, ∃ V ∈ example159Nbhd y, U ∩ V = ∅ := by
  have hab : x.1.1 ≠ y.1.1 := fun h => hxy (ex159_eq_of_L hx hy h)
  have hxS : x ∉ ex159S x.1.1 y.1.1 := by
    rintro (⟨-, h2⟩ | ⟨h1, -⟩)
    · exact hab (by linarith)
    · exact hab h1
  refine ⟨ex159N x.1.1 \ ex159S x.1.1 y.1.1, ex159_mem_L hx _ (ex159_S_finite _ _) hxS,
    ex159N y.1.1, ex159_mem_L0 hy, ex159_empty_inter ?_⟩
  intro w hw1 hw2
  obtain ⟨-, -, h3⟩ := ex159_mem_N.1 hw1.1
  obtain ⟨-, -, h4⟩ := ex159_mem_N.1 hw2
  apply hw1.2
  rcases h3 with a | a <;> rcases h4 with b | b
  · exact absurd (a.symm.trans b) hab
  · exact Or.inl ⟨a, by linarith⟩
  · exact Or.inr ⟨b, by linarith⟩
  · exact absurd (by linarith : x.1.1 = y.1.1) hab

theorem ex159_LP {x y : Example159Space} (hx : x.1.2 = 0) (hy : 0 < y.1.2) (hxy : x ≠ y) :
    ∃ U ∈ example159Nbhd x, ∃ V ∈ example159Nbhd y, U ∩ V = ∅ := by
  refine ⟨ex159N x.1.1 \ {y}, ex159_mem_L hx _ (Set.finite_singleton y)
    (fun h => hxy (mem_singleton_iff.1 h)), {y}, ex159_mem_pos hy, ex159_empty_inter ?_⟩
  intro w hw1 hw2
  exact hw1.2 hw2

theorem ex159_PP {x y : Example159Space} (hx : 0 < x.1.2) (hy : 0 < y.1.2) (hxy : x ≠ y) :
    ∃ U ∈ example159Nbhd x, ∃ V ∈ example159Nbhd y, U ∩ V = ∅ :=
  ⟨{x}, ex159_mem_pos hx, {y}, ex159_mem_pos hy, ex159_empty_inter fun _w h1 h2 =>
    hxy ((mem_singleton_iff.1 h1).symm.trans (mem_singleton_iff.1 h2))⟩

theorem ex159_ZL {x y : Example159Space} (hx : x.1 = (0, -1)) (hy : y.1.2 = 0) :
    ∃ U ∈ example159Nbhd x, ∃ V ∈ example159Nbhd y, U ∩ V = ∅ := by
  obtain ⟨n, hn⟩ := exists_nat_gt (y.1.1 + 2)
  have hbig : y.1.1 + 2 < ((n + 1 : ℕ) : ℝ) := by push_cast; linarith
  refine ⟨{x} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((n + 1 : ℕ) : ℝ) ≤ p.1.1},
    ex159_mem_Z0 hx (n + 1) (Nat.succ_pos n), ex159N y.1.1, ex159_mem_L0 hy,
    ex159_empty_inter ?_⟩
  intro w hw1 hw2
  obtain ⟨h0, h2, h3⟩ := ex159_mem_N.1 hw2
  rcases hw1 with h | ⟨-, hc⟩
  · have hx2 : x.1.2 = -1 := by simp [hx]
    have h0' := h0
    rw [mem_singleton_iff.1 h] at h0'
    linarith
  · rcases h3 with h3 | h3 <;> linarith

theorem ex159_ZP {x y : Example159Space} (hx : x.1 = (0, -1)) (hy : 0 < y.1.2)
    (hxy : x ≠ y) :
    ∃ U ∈ example159Nbhd x, ∃ V ∈ example159Nbhd y, U ∩ V = ∅ := by
  obtain ⟨n, hn⟩ := exists_nat_gt y.1.1
  have hbig : y.1.1 < ((n + 1 : ℕ) : ℝ) := by push_cast; linarith
  refine ⟨{x} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((n + 1 : ℕ) : ℝ) ≤ p.1.1},
    ex159_mem_Z0 hx (n + 1) (Nat.succ_pos n), {y}, ex159_mem_pos hy, ex159_empty_inter ?_⟩
  intro w hw1 hw2
  rw [mem_singleton_iff.1 hw2] at hw1
  rcases hw1 with h | ⟨-, hc⟩
  · exact hxy (mem_singleton_iff.1 h).symm
  · linarith

/-! ### The neighbourhood system (BP1)-(BP3) and (BP4) -/

/-- Engelking 1.5.9. The neighbourhood system of the example satisfies (BP1)-(BP3). -/
theorem example159Nbhd_nbhdSystemAxioms : NbhdSystemAxioms example159Nbhd := by
  refine ⟨fun x => ?_, fun x U hU => ex159_self_mem x hU, fun x y U hxU hU => ?_,
    fun x U₁ h₁ U₂ h₂ => ?_⟩
  · rcases ex159_type x with hx | hx | hx
    · exact ⟨_, ex159_mem_L hx ∅ Set.finite_empty (by simp)⟩
    · exact ⟨_, ex159_mem_pos hx⟩
    · exact ⟨_, ex159_mem_Z0 hx 1 one_pos⟩
  · rcases ex159_type y with hy | hy | hy
    · obtain ⟨B, hB, hyB, rfl⟩ := ex159_nbhd_L hy hU
      obtain ⟨hxN, hxB⟩ := hxU
      obtain ⟨h0, -, hc⟩ := ex159_mem_N.1 hxN
      rcases ex159_type x with hx | hx | hx
      · have hxy : x = y := ex159_eq_of_L hx hy (by rcases hc with h | h <;> linarith)
        subst hxy
        exact ⟨_, ex159_mem_L hx B hB hxB, subset_rfl⟩
      · exact ⟨{x}, ex159_mem_pos hx, singleton_subset_iff.2 ⟨hxN, hxB⟩⟩
      · norm_num [hx] at h0
    · obtain rfl := ex159_nbhd_pos hy hU
      obtain rfl := mem_singleton_iff.1 hxU
      exact ⟨_, ex159_mem_pos hy, subset_rfl⟩
    · obtain ⟨i, hi, rfl⟩ := ex159_nbhd_Z0 hy hU
      rcases hxU with hx | ⟨hx0, hxi⟩
      · obtain rfl := mem_singleton_iff.1 hx
        exact ⟨_, hU, subset_rfl⟩
      · rcases ex159_type x with hx' | hx' | hx'
        · refine ⟨ex159N x.1.1, ex159_mem_L0 hx', ?_⟩
          intro w hw
          obtain ⟨hw0, -, hwc⟩ := ex159_mem_N.1 hw
          refine Or.inr ⟨hw0, ?_⟩
          rcases hwc with h | h <;> linarith
        · exact ⟨{x}, ex159_mem_pos hx', singleton_subset_iff.2 (Or.inr ⟨hx0, hxi⟩)⟩
        · norm_num [hx'] at hx0
  · rcases ex159_type x with hx | hx | hx
    · obtain ⟨B₁, hB₁, hxB₁, rfl⟩ := ex159_nbhd_L hx h₁
      obtain ⟨B₂, hB₂, hxB₂, rfl⟩ := ex159_nbhd_L hx h₂
      refine ⟨ex159N x.1.1 \ (B₁ ∪ B₂), ex159_mem_L hx _ (hB₁.union hB₂) ?_, ?_⟩
      · rintro (h | h)
        · exact hxB₁ h
        · exact hxB₂ h
      · intro w hw
        exact ⟨⟨hw.1, fun h => hw.2 (Or.inl h)⟩, ⟨hw.1, fun h => hw.2 (Or.inr h)⟩⟩
    · have e₁ := ex159_nbhd_pos hx h₁
      have e₂ := ex159_nbhd_pos hx h₂
      refine ⟨{x}, ex159_mem_pos hx, ?_⟩
      rw [e₁, e₂]
      exact subset_inter subset_rfl subset_rfl
    · obtain ⟨i, hi, rfl⟩ := ex159_nbhd_Z0 hx h₁
      obtain ⟨j, hj, rfl⟩ := ex159_nbhd_Z0 hx h₂
      refine ⟨{x} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((max i j : ℕ) : ℝ) ≤ p.1.1},
        ex159_mem_Z0 hx (max i j) (lt_max_of_lt_left hi), ?_⟩
      rintro w (h | ⟨h0, hm⟩)
      · exact ⟨Or.inl h, Or.inl h⟩
      · exact ⟨Or.inr ⟨h0, (Nat.cast_le.2 (le_max_left i j)).trans hm⟩,
          Or.inr ⟨h0, (Nat.cast_le.2 (le_max_right i j)).trans hm⟩⟩

/-- Engelking 1.5.9. The neighbourhood system of the example satisfies (BP4). -/
theorem example159Nbhd_nbhdSystemSeparated : NbhdSystemSeparated example159Nbhd := by
  intro x y hxy
  rcases ex159_type x with hx | hx | hx <;> rcases ex159_type y with hy | hy | hy
  · exact ex159_LL hx hy hxy
  · exact ex159_LP hx hy hxy
  · obtain ⟨U, hU, V, hV, h⟩ := ex159_ZL hy hx
    exact ⟨V, hV, U, hU, by rw [inter_comm]; exact h⟩
  · obtain ⟨U, hU, V, hV, h⟩ := ex159_LP hy hx hxy.symm
    exact ⟨V, hV, U, hU, by rw [inter_comm]; exact h⟩
  · exact ex159_PP hx hy hxy
  · obtain ⟨U, hU, V, hV, h⟩ := ex159_ZP hy hx hxy.symm
    exact ⟨V, hV, U, hU, by rw [inter_comm]; exact h⟩
  · exact ex159_ZL hx hy
  · exact ex159_ZP hx hy hxy
  · exact absurd (Subtype.ext (hx.trans hy.symm)) hxy

/-- Engelking 1.5.9. The space `M` is a Hausdorff space. -/
theorem example159Space_t2Space : T2Space Example159Space :=
  t2Space_topologyOfNbhdSystem_of_nbhdSystemSeparated example159Nbhd
    example159Nbhd_nbhdSystemAxioms example159Nbhd_nbhdSystemSeparated

/-! ### Open sets, clopen basic sets, segments (block B) -/

theorem ex159_isOpen_of_mem {x : Example159Space} {U : Set Example159Space}
    (hU : U ∈ example159Nbhd x) : IsOpen U := by
  have hmem : U ∈ ⋃ y, example159Nbhd y := mem_iUnion.2 ⟨x, hU⟩
  exact (example159Nbhd_nbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff).2
    ⟨{U}, singleton_subset_iff.2 hmem, (sUnion_singleton U).symm⟩

theorem ex159_isOpen_iff {U : Set Example159Space} :
    IsOpen U ↔ ∀ w ∈ U, ∃ V ∈ example159Nbhd w, V ⊆ U := by
  constructor
  · intro hU w hw
    obtain ⟨V, hV, -, hVU⟩ := (example159Nbhd_nbhdSystemAxioms.isNbhdSystem w).2 U ⟨hU, hw⟩
    exact ⟨V, hV, hVU⟩
  · intro h
    rw [isOpen_iff_forall_mem_open]
    intro w hw
    obtain ⟨V, hV, hVU⟩ := h w hw
    exact ⟨V, hVU, ex159_isOpen_of_mem hV, ex159_self_mem w hV⟩

theorem ex159_isClopen_L {z : Example159Space} (hz : z.1.2 = 0) {U : Set Example159Space}
    (hU : U ∈ example159Nbhd z) : IsClopen U := by
  obtain ⟨B, hB, hzB, rfl⟩ := ex159_nbhd_L hz hU
  have hzU : z ∈ ex159N z.1.1 \ B := ex159_self_mem z hU
  refine ⟨?_, ?_⟩
  · rw [← isOpen_compl_iff, ex159_isOpen_iff]
    intro w hw
    have hw' : w ∉ ex159N z.1.1 \ B := hw
    rcases ex159_type w with hw0 | hwpos | hwZ
    · have hne : w.1.1 ≠ z.1.1 := fun h => hw' (by rw [ex159_eq_of_L hw0 hz h]; exact hzU)
      have hfin : ((ex159N w.1.1 ∩ ex159N z.1.1) \ {w}).Finite :=
        (ex159_N_inter_finite hne).subset sdiff_subset
      refine ⟨ex159N w.1.1 \ ((ex159N w.1.1 ∩ ex159N z.1.1) \ {w}),
        ex159_mem_L hw0 _ hfin (fun h => h.2 (mem_singleton w)), ?_⟩
      intro u hu huU
      by_cases huw : u = w
      · rw [huw] at huU
        exact hw' huU
      · exact hu.2 ⟨⟨hu.1, huU.1⟩, fun h => huw (mem_singleton_iff.1 h)⟩
    · exact ⟨{w}, ex159_mem_pos hwpos, singleton_subset_iff.2 hw⟩
    · obtain ⟨n, hn⟩ := exists_nat_gt (z.1.1 + 2)
      have hbig : z.1.1 + 2 < ((n + 1 : ℕ) : ℝ) := by push_cast; linarith
      refine ⟨{w} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((n + 1 : ℕ) : ℝ) ≤ p.1.1},
        ex159_mem_Z0 hwZ (n + 1) (Nat.succ_pos n), ?_⟩
      intro u hu huU
      rcases hu with hu | ⟨-, hu1⟩
      · have h0 := (ex159_mem_N.1 huU.1).1
        have h1 : u.1.2 = -1 := by
          rw [mem_singleton_iff.1 hu]
          simp [hwZ]
        linarith
      · obtain ⟨-, h2, h3⟩ := ex159_mem_N.1 huU.1
        rcases h3 with h3 | h3 <;> linarith
  · rw [ex159_isOpen_iff]
    intro w hw
    by_cases hw0 : w.1.2 = 0
    · have hwz : w = z := ex159_eq_of_L hw0 hz (by
        obtain ⟨-, -, hc⟩ := ex159_mem_N.1 hw.1
        rcases hc with h | h <;> linarith [hw0])
      subst hwz
      exact ⟨_, hU, subset_rfl⟩
    · have hpos : 0 < w.1.2 := lt_of_le_of_ne (ex159_mem_N.1 hw.1).1 (Ne.symm hw0)
      exact ⟨{w}, ex159_mem_pos hpos, singleton_subset_iff.2 hw⟩

theorem ex159_isClopen_singleton {z : Example159Space} (hz : 0 < z.1.2) :
    IsClopen ({z} : Set Example159Space) := by
  have := example159Space_t2Space
  exact ⟨isClosed_singleton, ex159_isOpen_of_mem (ex159_mem_pos hz)⟩

theorem ex159_isClosed_seg (i : ℕ) : IsClosed (example159Seg i) := by
  rw [← isOpen_compl_iff, ex159_isOpen_iff]
  intro w hw
  rcases ex159_type w with hw0 | hwpos | hwZ
  · refine ⟨ex159N w.1.1, ex159_mem_L0 hw0, ?_⟩
    intro u hu hus
    have hu1 : u.1.1 = w.1.1 := by
      rcases (ex159_mem_N.1 hu).2.2 with h | h
      · exact h
      · linarith [hus.1]
    have hwu : u = w := ex159_eq_of_L hus.1 hw0 hu1
    exact hw (hwu ▸ hus)
  · exact ⟨{w}, ex159_mem_pos hwpos, singleton_subset_iff.2 hw⟩
  · refine ⟨{w} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((i + 1 : ℕ) : ℝ) ≤ p.1.1},
      ex159_mem_Z0 hwZ (i + 1) (Nat.succ_pos i), ?_⟩
    intro u hu hus
    rcases hu with hu | ⟨-, hu1⟩
    · have h1 : u.1.2 = 0 := hus.1
      rw [mem_singleton_iff.1 hu] at h1
      norm_num [hwZ] at h1
    · push_cast at hu1
      linarith [hus.2.2]

/-- Auxiliary: a continuous `f` vanishing on `L_1` has countably many non-zeros in `A₂`-type
neighbourhoods of any zero `z ∈ L`. -/
theorem ex159_countable_nonzero {f : Example159Space → unitInterval} (hf : Continuous f)
    (z : Example159Space) (hz0 : z.1.2 = 0) (hfz : f z = 0) :
    {w : Example159Space | w ∈ ex159N z.1.1 ∧ f w ≠ 0}.Countable := by
  have hfR : Continuous fun w : Example159Space => (f w : ℝ) := continuous_subtypeVal.comp hf
  have hz' : (f z : ℝ) = 0 := by simp [hfz]
  have hfin : ∀ m : ℕ,
      {w : Example159Space | w ∈ ex159N z.1.1 ∧ 1 / ((m : ℝ) + 1) ≤ (f w : ℝ)}.Finite := by
    intro m
    have hO : IsOpen {w : Example159Space | (f w : ℝ) < 1 / ((m : ℝ) + 1)} :=
      isOpen_lt hfR continuous_const
    have hzO : z ∈ {w : Example159Space | (f w : ℝ) < 1 / ((m : ℝ) + 1)} := by
      show (f z : ℝ) < 1 / ((m : ℝ) + 1)
      rw [hz']
      positivity
    obtain ⟨V, hV, hVO⟩ := (ex159_isOpen_iff.1 hO) z hzO
    obtain ⟨B, hB, -, hVeq⟩ := ex159_nbhd_L hz0 hV
    refine hB.subset ?_
    intro w hw
    by_contra hwB
    have hwV : w ∈ V := by
      rw [hVeq]
      exact ⟨hw.1, hwB⟩
    have h1 : (f w : ℝ) < 1 / ((m : ℝ) + 1) := hVO hwV
    exact absurd hw.2 (not_le.2 h1)
  have hsub : {w : Example159Space | w ∈ ex159N z.1.1 ∧ f w ≠ 0} ⊆
      ⋃ m : ℕ, {w : Example159Space | w ∈ ex159N z.1.1 ∧ 1 / ((m : ℝ) + 1) ≤ (f w : ℝ)} := by
    rintro w ⟨hwN, hwf⟩
    have hpos : (0 : ℝ) < (f w : ℝ) :=
      lt_of_le_of_ne (f w).2.1 (fun h => hwf (Subtype.ext h.symm))
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hpos
    exact mem_iUnion.2 ⟨m, hwN, hm.le⟩
  exact Set.Countable.mono hsub (Set.countable_iUnion fun m => (hfin m).countable)

/-- Auxiliary: for `p ∈ M₀` and `c > p₁ + 2`, some basic neighbourhood of `p` misses `{w : w₁ ≥ c}`
(and `z₀`). -/
theorem ex159_low (p : Example159Space) (hp0 : 0 ≤ p.1.2) (c : ℕ)
    (hc : p.1.1 + 2 < (c : ℝ)) :
    ∃ W ∈ example159Nbhd p, ∀ w ∈ W, 0 ≤ w.1.2 ∧ w.1.1 < (c : ℝ) := by
  rcases hp0.eq_or_lt with h | h
  · refine ⟨ex159N p.1.1, ex159_mem_L0 h.symm, fun w hw => ?_⟩
    obtain ⟨h0, h2, h3⟩ := ex159_mem_N.1 hw
    refine ⟨h0, ?_⟩
    rcases h3 with h3 | h3 <;> linarith
  · refine ⟨{p}, ex159_mem_pos h, fun w hw => ?_⟩
    obtain rfl := mem_singleton_iff.1 hw
    exact ⟨h.le, by linarith⟩

/-- Auxiliary: the step of the induction for the infinitude of the zero sets on `L_i`. -/
theorem ex159_step {f : Example159Space → unitInterval} (hfc : Continuous f) {n : ℕ}
    (hK : (example159Seg n ∩ {z | f z = 0}).Infinite) :
    (example159Seg (n + 1) ∩ {z | f z = 0}).Infinite := by
  have hfR : Continuous fun w : Example159Space => (f w : ℝ) := continuous_subtypeVal.comp hfc
  let e : ℕ ↪ ↥(example159Seg n ∩ {z | f z = 0}) := Set.Infinite.natEmbedding _ hK
  obtain ⟨zs, hzs_def⟩ : ∃ zs : ℕ → Example159Space, ∀ k, zs k = (e k : Example159Space) :=
    ⟨_, fun k => rfl⟩
  have hzs : ∀ k, zs k ∈ example159Seg n ∧ f (zs k) = 0 := fun k => by
    rw [hzs_def]
    exact (e k).2
  have hzs_inj : Function.Injective zs := by
    intro a b h
    apply e.injective
    apply Subtype.ext
    exact (hzs_def a).symm.trans (h.trans (hzs_def b))
  obtain ⟨A, hAdef⟩ : ∃ A : Set ℝ,
      A = (fun w : Example159Space => w.1.1) ''
        (⋃ k, {w : Example159Space | w ∈ ex159N (zs k).1.1 ∧ f w ≠ 0}) := ⟨_, rfl⟩
  have hA : A.Countable := by
    rw [hAdef]
    exact (Set.countable_iUnion fun k =>
      ex159_countable_nonzero hfc (zs k) (hzs k).1.1 (hzs k).2).image _
  have hclaim : ∀ t : Example159Space, t.1.2 = 0 → (n : ℝ) ≤ t.1.1 → t.1.1 ≤ (n : ℝ) + 1 →
      t.1.1 ∉ A → f t = 0 := by
    intro t ht0 htlo hthi htA
    rw [hAdef] at htA
    have hb : ∀ k, 0 ≤ t.1.1 - (zs k).1.1 := fun k =>
      sub_nonneg.2 ((hzs k).1.2.2.trans htlo)
    obtain ⟨pk, hpk⟩ : ∃ pk : ℕ → Example159Space,
        ∀ k, (pk k).1 = (t.1.1, t.1.1 - (zs k).1.1) :=
      ⟨fun k => ⟨(t.1.1, t.1.1 - (zs k).1.1), Or.inl (hb k)⟩, fun k => rfl⟩
    have hpk1 : ∀ k, (pk k).1.1 = t.1.1 := fun k => by rw [hpk k]
    have hpk2 : ∀ k, (pk k).1.2 = t.1.1 - (zs k).1.1 := fun k => by rw [hpk k]
    have hpk_nonneg : ∀ k, 0 ≤ (pk k).1.2 := fun k => by
      rw [hpk2]
      exact hb k
    have hpk_le : ∀ k, (pk k).1.2 ≤ 2 := fun k => by
      rw [hpk2]
      linarith [(hzs k).1.2.1]
    have hpkN : ∀ k, pk k ∈ ex159N (zs k).1.1 := fun k =>
      ex159_mem_N.2 ⟨hpk_nonneg k, hpk_le k, Or.inr (by rw [hpk1, hpk2]; ring)⟩
    have hpk0 : ∀ k, f (pk k) = 0 := by
      intro k
      by_contra hne
      exact htA ⟨pk k, mem_iUnion.2 ⟨k, hpkN k, hne⟩, hpk1 k⟩
    by_contra hft
    have hpos : (0 : ℝ) < (f t : ℝ) :=
      lt_of_le_of_ne (f t).2.1 (fun h => hft (Subtype.ext h.symm))
    have hO : IsOpen {w : Example159Space | (f t : ℝ) / 2 < (f w : ℝ)} :=
      isOpen_lt continuous_const hfR
    have htO : t ∈ {w : Example159Space | (f t : ℝ) / 2 < (f w : ℝ)} := by
      show (f t : ℝ) / 2 < (f t : ℝ)
      linarith
    obtain ⟨V, hV, hVO⟩ := (ex159_isOpen_iff.1 hO) t htO
    obtain ⟨B, hB, -, hVeq⟩ := ex159_nbhd_L ht0 hV
    have hinj : Function.Injective pk := by
      intro a b hab
      have h2 : (pk a).1.2 = (pk b).1.2 := by rw [hab]
      rw [hpk2 a, hpk2 b] at h2
      have h1 : (zs a).1.1 = (zs b).1.1 := by linarith
      exact hzs_inj (ex159_eq_of_L (hzs a).1.1 (hzs b).1.1 h1)
    have hinf : (Set.range pk).Infinite := Set.infinite_range_of_injective hinj
    have hex : ∃ k, pk k ∉ B := by
      by_contra hcon
      push Not at hcon
      exact hinf (hB.subset (by rintro _ ⟨k, rfl⟩; exact hcon k))
    obtain ⟨k, hkB⟩ := hex
    have hmemV : pk k ∈ V := by
      rw [hVeq]
      exact ⟨ex159_mem_N.2 ⟨hpk_nonneg k, hpk_le k, Or.inl (hpk1 k)⟩, hkB⟩
    have h3 : (f t : ℝ) / 2 < (f (pk k) : ℝ) := hVO hmemV
    have h4 : (f (pk k) : ℝ) = 0 := by simp [hpk0 k]
    linarith
  have hIcc : (Set.Icc (n : ℝ) ((n : ℝ) + 1) \ A).Infinite := by
    intro hfin
    have hc : (Set.Icc (n : ℝ) ((n : ℝ) + 1)).Countable :=
      Set.Countable.mono (fun x hx => by
        by_cases hxA : x ∈ A
        · exact Or.inr hxA
        · exact Or.inl ⟨hx, hxA⟩) (hfin.countable.union hA)
    have := Cardinal.Real.Icc_countable_iff.1 hc
    linarith
  have hinj2 : Set.InjOn (fun a : ℝ => ex159L a) (Set.Icc (n : ℝ) ((n : ℝ) + 1) \ A) := by
    intro a _ b _ h
    have := congrArg (fun w : Example159Space => w.1.1) h
    simpa [ex159L] using this
  refine Set.Infinite.mono ?_ ((Set.infinite_image_iff hinj2).2 hIcc)
  rintro _ ⟨a, ha, rfl⟩
  refine ⟨⟨rfl, ?_, ?_⟩, ?_⟩
  · show ((n + 1 : ℕ) : ℝ) - 1 ≤ a
    push_cast
    linarith [ha.1.1]
  · show a ≤ ((n + 1 : ℕ) : ℝ)
    push_cast
    linarith [ha.1.2]
  · exact hclaim (ex159L a) rfl ha.1.1 ha.1.2 ha.2

/-- Auxiliary: the base case `i = 1` of the infinitude of the zero sets on `L_i`. -/
theorem ex159_base {f : Example159Space → unitInterval} (_hfc : Continuous f)
    (hL1 : f '' example159Seg 1 = {0}) : (example159Seg 1 ∩ {z | f z = 0}).Infinite := by
  have hzero : ∀ z ∈ example159Seg 1, f z = 0 := fun z hz =>
    Set.mem_singleton_iff.1 (hL1 ▸ mem_image_of_mem f hz)
  have hmem : ∀ a ∈ Set.Icc (0 : ℝ) 1, ex159L a ∈ example159Seg 1 := by
    intro a ha
    refine ⟨rfl, ?_, ?_⟩
    · show ((1 : ℕ) : ℝ) - 1 ≤ a
      simp only [Nat.cast_one]
      linarith [ha.1]
    · show a ≤ ((1 : ℕ) : ℝ)
      simp only [Nat.cast_one]
      linarith [ha.2]
  have hinj : Set.InjOn (fun a : ℝ => ex159L a) (Set.Icc (0 : ℝ) 1) := by
    intro a _ b _ h
    have := congrArg (fun w : Example159Space => w.1.1) h
    simpa [ex159L] using this
  refine Set.Infinite.mono ?_ ((Set.infinite_image_iff hinj).2 (Set.Icc_infinite zero_lt_one))
  rintro _ ⟨a, ha, rfl⟩
  exact ⟨hmem a ha, hzero _ (hmem a ha)⟩

/-- Auxiliary: the zero sets of `f` on the segments `L_i` are infinite for all `i ≥ 1`. -/
theorem ex159_infinite_aux {f : Example159Space → unitInterval} (hfc : Continuous f)
    (hL1 : f '' example159Seg 1 = {0}) {i : ℕ} (hi : 1 ≤ i) :
    (example159Seg i ∩ {z | f z = 0}).Infinite := by
  induction i, hi using Nat.le_induction with
  | base => exact ex159_base hfc hL1
  | succ n _ ih => exact ex159_step hfc ih

/-- Engelking 1.5.9. For a point `z` of `M₀` (so `0 ≤ z.y`), every member of its neighbourhood
system `𝓑(z)` is an open-and-closed subset of `M`. -/
theorem example159_isClopen_of_mem_nbhd (z : Example159Space) (hz : 0 ≤ z.1.2)
    {U : Set Example159Space} (hU : U ∈ example159Nbhd z) : IsClopen U := by
  rcases ex159_type z with h | h | h
  · exact ex159_isClopen_L h hU
  · rw [ex159_nbhd_pos h hU]
    exact ex159_isClopen_singleton h
  · exfalso
    norm_num [h] at hz

/-- Engelking 1.5.9. Each set `U_i(z₀)` is open in `M`. -/
theorem example159_isOpen_Ui (i : ℕ) : IsOpen (example159Ui i) := by
  rw [ex159_isOpen_iff]
  intro w hw
  have hw' : w = example159Z0 ∨ (0 ≤ w.1.2 ∧ (i : ℝ) ≤ w.1.1) := hw
  by_cases hw0 : w = example159Z0
  · have hwZ : w.1 = (0, -1) := by rw [hw0]; rfl
    refine ⟨{w} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((i + 1 : ℕ) : ℝ) ≤ p.1.1},
      ex159_mem_Z0 hwZ (i + 1) (Nat.succ_pos i), ?_⟩
    intro p hp
    show p = example159Z0 ∨ (0 ≤ p.1.2 ∧ (i : ℝ) ≤ p.1.1)
    rcases hp with h | ⟨h0, hc⟩
    · exact Or.inl ((mem_singleton_iff.1 h).trans hw0)
    · refine Or.inr ⟨h0, ?_⟩
      push_cast at hc
      linarith
  · have hwi : 0 ≤ w.1.2 ∧ (i : ℝ) ≤ w.1.1 := hw'.resolve_left hw0
    rcases hwi.1.eq_or_lt with h0 | h0
    · refine ⟨ex159N w.1.1, ex159_mem_L0 (x := w) h0.symm, ?_⟩
      intro p hp
      obtain ⟨hp0, -, hpc⟩ := ex159_mem_N.1 hp
      show p = example159Z0 ∨ (0 ≤ p.1.2 ∧ (i : ℝ) ≤ p.1.1)
      refine Or.inr ⟨hp0, ?_⟩
      rcases hpc with h | h <;> linarith [hwi.2]
    · exact ⟨{w}, ex159_mem_pos h0, singleton_subset_iff.2 hw⟩

/-- Engelking 1.5.9. In the regularity argument, the point `z₀` lies in `U_{i₀+2}(z₀)`. -/
theorem example159_z0_mem_Ui (i₀ : ℕ) : example159Z0 ∈ example159Ui (i₀ + 2) := by
  show example159Z0 = example159Z0 ∨ _
  exact Or.inl rfl

/-- Engelking 1.5.9. In the regularity argument, the set
`M \ (U_{i₀+2}(z₀) ∪ L_{i₀+1} ∪ L_{i₀+2})` is open in `M`. (The book removes `L_{i₀} ∪ L_{i₀+1}`,
which is an off-by-one error: see docs/DECISIONS.md, D3 errata.) -/
theorem example159_isOpen_compl_Ui_seg (i₀ : ℕ) :
    IsOpen (univ \ (example159Ui (i₀ + 2) ∪ example159Seg (i₀ + 1) ∪ example159Seg (i₀ + 2))) := by
  rw [ex159_isOpen_iff]
  intro w hw
  obtain ⟨-, hwn⟩ := hw
  have hU : w ∉ example159Ui (i₀ + 2) := fun h => hwn (Or.inl (Or.inl h))
  have hS1 : w ∉ example159Seg (i₀ + 1) := fun h => hwn (Or.inl (Or.inr h))
  have hS2 : w ∉ example159Seg (i₀ + 2) := fun h => hwn (Or.inr h)
  have hU' : ¬ (0 ≤ w.1.2 ∧ ((i₀ + 2 : ℕ) : ℝ) ≤ w.1.1) := fun h => hU (Or.inr h)
  have hwne : w ≠ example159Z0 := fun h => hU (by rw [h]; exact example159_z0_mem_Ui i₀)
  have hw0 : 0 ≤ w.1.2 := w.2.resolve_right (fun h => hwne (Subtype.ext h))
  rcases hw0.eq_or_lt with h0 | h0
  · -- `w` lies on `L`: its basic neighbourhood `A₁(w) ∪ A₂(w)` avoids the removed set.
    have hx : w.1.2 = 0 := h0.symm
    have hxlt : w.1.1 < (i₀ : ℝ) := by
      by_contra hc
      push Not at hc
      rcases le_total w.1.1 ((i₀ : ℝ) + 1) with h | h
      · exact hS1 ⟨hx, by push_cast; linarith, by push_cast; linarith⟩
      · rcases le_total w.1.1 ((i₀ : ℝ) + 2) with h' | h'
        · exact hS2 ⟨hx, by push_cast; linarith, by push_cast; linarith⟩
        · exact hU' ⟨hw0, by push_cast; linarith⟩
    refine ⟨ex159N w.1.1, ex159_mem_L0 hx, ?_⟩
    intro p hp
    obtain ⟨hp0, hp2, hpc⟩ := ex159_mem_N.1 hp
    refine ⟨mem_univ _, ?_⟩
    rintro ((hUp | hSp1) | hSp2)
    · rcases hUp with h | ⟨-, hc⟩
      · have : p.1.2 = -1 := by rw [h]; rfl
        linarith
      · push_cast at hc
        rcases hpc with h | h <;> linarith
    · obtain ⟨hy, hlo, -⟩ := hSp1
      push_cast at hlo
      rcases hpc with h | h <;> linarith
    · obtain ⟨hy, hlo, -⟩ := hSp2
      push_cast at hlo
      rcases hpc with h | h <;> linarith
  · -- `w` lies in `M₀ \ L`: its neighbourhood is the singleton `{w}`.
    exact ⟨{w}, ex159_mem_pos h0, singleton_subset_iff.2 ⟨mem_univ _, hwn⟩⟩

/-- Engelking 1.5.9. A closed set `F` not containing `z₀` and missing `U_{i₀}(z₀)` lies in
`M \ (U_{i₀+2}(z₀) ∪ L_{i₀+1} ∪ L_{i₀+2})`. (Corrected from the book's `L_{i₀} ∪ L_{i₀+1}`; see
docs/DECISIONS.md, D3 errata.) -/
theorem example159_subset_compl_Ui_seg {F : Set Example159Space} {i₀ : ℕ}
    (_hFc : IsClosed F) (hz₀ : example159Z0 ∉ F)
    (hF : F ∩ example159Ui i₀ = ∅) :
    F ⊆ univ \ (example159Ui (i₀ + 2) ∪ example159Seg (i₀ + 1) ∪ example159Seg (i₀ + 2)) := by
  -- Everything removed is already inside `U_{i₀}(z₀)` (or is `z₀`), which `F` misses.
  have hempty : ∀ q, q ∈ F → q ∉ example159Ui i₀ := fun q hq hqU => by
    have hm : q ∈ F ∩ example159Ui i₀ := ⟨hq, hqU⟩
    rw [hF] at hm
    exact hm
  intro p hp
  refine ⟨mem_univ _, ?_⟩
  rintro ((hU | hS1) | hS2)
  · rcases hU with h | ⟨h0, hc⟩
    · exact hz₀ (h ▸ hp)
    · push_cast at hc
      exact hempty p hp (Or.inr ⟨h0, by linarith⟩)
  · obtain ⟨hy, hlo, -⟩ := hS1
    push_cast at hlo
    exact hempty p hp (Or.inr ⟨hy.ge, by linarith⟩)
  · obtain ⟨hy, hlo, -⟩ := hS2
    push_cast at hlo
    exact hempty p hp (Or.inr ⟨hy.ge, by linarith⟩)

/-- Engelking 1.5.9. In the regularity argument, the two sets `U_{i₀+2}(z₀)` and
`M \ (U_{i₀+2}(z₀) ∪ L_{i₀} ∪ L_{i₀+1})` are disjoint. -/
theorem example159_disjoint_Ui_compl_Ui_seg (i₀ : ℕ) :
    example159Ui (i₀ + 2) ∩ (univ \ (example159Ui (i₀ + 2) ∪ example159Seg i₀ ∪
      example159Seg (i₀ + 1))) = ∅ :=
  ex159_empty_inter fun _w h1 h2 => h2.2 (Or.inl (Or.inl h1))

/-- Engelking 1.5.9. The space `M` is regular. -/
theorem example159Space_isRegularSpace : IsRegularSpace Example159Space := by
  have := example159Space_t2Space
  refine ⟨inferInstance, fun x F hF hx => ?_⟩
  by_cases hxZ : x.1 = (0, -1)
  · have hFc : IsOpen Fᶜ := hF.isOpen_compl
    obtain ⟨V, hV, hVF⟩ := (ex159_isOpen_iff.1 hFc) x hx
    obtain ⟨j, hj, hVeq⟩ := ex159_nbhd_Z0 hxZ hV
    rw [hVeq] at hVF
    obtain ⟨U1, hU1def⟩ : ∃ U1 : Set Example159Space,
        U1 = {x} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((j + 2 : ℕ) : ℝ) ≤ p.1.1} := ⟨_, rfl⟩
    have hU1mem : U1 ∈ example159Nbhd x := by
      rw [hU1def]
      exact ex159_mem_Z0 hxZ (j + 2) (by omega)
    refine ⟨U1, interior U1ᶜ, ex159_isOpen_of_mem hU1mem, isOpen_interior,
      ex159_self_mem x hU1mem, ?_, ex159_empty_inter fun w h1 h2 => interior_subset h2 h1⟩
    intro p hp
    have hpx : p ≠ x := fun h => hx (h ▸ hp)
    have hp0 : 0 ≤ p.1.2 := by
      rcases p.2 with h | h
      · exact h
      · exact absurd (Subtype.ext (h.trans hxZ.symm)) hpx
    have hplt : p.1.1 < (j : ℝ) := by
      by_contra hc
      push Not at hc
      exact hVF (Or.inr ⟨hp0, hc⟩) hp
    obtain ⟨W, hW, hWlow⟩ := ex159_low p hp0 (j + 2) (by push_cast; linarith)
    have hWsub : W ⊆ U1ᶜ := by
      intro w hw hwU1
      rw [hU1def] at hwU1
      have hwl := hWlow w hw
      rcases hwU1 with h | ⟨-, hc⟩
      · have h' : w.1 = (0, -1) := by
          rw [mem_singleton_iff.1 h]
          exact hxZ
        have h0 := hwl.1
        rw [h'] at h0
        norm_num at h0
      · have hl := hwl.2
        push_cast at hl hc
        linarith
    exact mem_interior.2 ⟨W, hWsub, ex159_isOpen_of_mem hW, ex159_self_mem p hW⟩
  · have hx0 : 0 ≤ x.1.2 := x.2.resolve_right hxZ
    obtain ⟨V, hV, hVF⟩ := (ex159_isOpen_iff.1 hF.isOpen_compl) x hx
    obtain ⟨hVc, hVo⟩ := example159_isClopen_of_mem_nbhd x hx0 hV
    refine ⟨V, Vᶜ, hVo, hVc.isOpen_compl, ex159_self_mem x hV, ?_, inter_compl_self V⟩
    intro p hp hpV
    exact hVF hpV hp

/-- Engelking 1.5.9. If `f : M → I` is continuous and vanishes on `L_1`, then `f(z₀) = 0`. -/
theorem example159_continuous_eq_zero_at_z0 {f : Example159Space → unitInterval}
    (hf : Continuous f) (hL1 : f '' example159Seg 1 = {0}) :
    f example159Z0 = 0 := by
  by_contra hne
  have hpos : (0 : ℝ) < (f example159Z0 : ℝ) :=
    lt_of_le_of_ne (f example159Z0).2.1 (fun h => hne (Subtype.ext h.symm))
  have hfR : Continuous fun w : Example159Space => (f w : ℝ) := continuous_subtypeVal.comp hf
  have hO : IsOpen {w : Example159Space | (f example159Z0 : ℝ) / 2 < (f w : ℝ)} :=
    isOpen_lt continuous_const hfR
  have hzO : example159Z0 ∈ {w : Example159Space | (f example159Z0 : ℝ) / 2 < (f w : ℝ)} := by
    show (f example159Z0 : ℝ) / 2 < (f example159Z0 : ℝ)
    linarith
  obtain ⟨V, hV, hVO⟩ := (ex159_isOpen_iff.1 hO) example159Z0 hzO
  have hz1 : example159Z0.1 = (0, -1) := rfl
  obtain ⟨j, hj, hVeq⟩ := ex159_nbhd_Z0 hz1 hV
  obtain ⟨w, hw⟩ := (ex159_infinite_aux hf hL1 (i := j + 1) (by omega)).nonempty
  have hw0 : w.1.2 = 0 := hw.1.1
  have hwj : (j : ℝ) ≤ w.1.1 := by
    have h := hw.1.2.1
    push_cast at h
    linarith
  have hwV : w ∈ V := by
    rw [hVeq]
    exact Or.inr ⟨hw0.ge, hwj⟩
  have h1 : (f example159Z0 : ℝ) / 2 < (f w : ℝ) := hVO hwV
  have hfw : f w = 0 := hw.2
  have h2 : (f w : ℝ) = 0 := by simp [hfw]
  linarith

/-- Engelking 1.5.9. If `f : M → I` is continuous and vanishes on `L_1`, then for every
`i = 1, 2, …` the set of zeros of `f` on `L_i` is infinite. -/
theorem example159_infinite_zeros_on_seg {f : Example159Space → unitInterval}
    (hf : Continuous f) (hL1 : f '' example159Seg 1 = {0}) {i : ℕ} (hi : 1 ≤ i) :
    (example159Seg i ∩ {z | f z = 0}).Infinite :=
  ex159_infinite_aux hf hL1 hi

/-- Engelking 1.5.9. The space `M` is not completely regular (not Tychonoff). -/
theorem example159Space_not_isTychonoff : ¬ IsTychonoff Example159Space := by
  rintro ⟨-, h⟩
  have hz0seg : example159Z0 ∉ example159Seg 1 := by
    intro hm
    have h1 : example159Z0.1.2 = 0 := hm.1
    norm_num [example159Z0] at h1
  obtain ⟨f, hfc, hf0, hF⟩ := h example159Z0 (example159Seg 1) (ex159_isClosed_seg 1) hz0seg
  have hmem : ∀ a ∈ Set.Icc (0 : ℝ) 1, ex159L a ∈ example159Seg 1 := by
    intro a ha
    refine ⟨rfl, ?_, ?_⟩
    · show ((1 : ℕ) : ℝ) - 1 ≤ a
      simp only [Nat.cast_one]
      linarith [ha.1]
    · show a ≤ ((1 : ℕ) : ℝ)
      simp only [Nat.cast_one]
      linarith [ha.2]
  have hg : (fun y => unitInterval.symm (f y)) '' example159Seg 1 = {0} := by
    apply Set.Subset.antisymm
    · rintro _ ⟨y, hy, rfl⟩
      simp [hF y hy]
    · intro t ht
      rw [Set.mem_singleton_iff] at ht
      refine ⟨ex159L 1, hmem 1 ⟨zero_le_one, le_rfl⟩, ?_⟩
      simp [hF _ (hmem 1 ⟨zero_le_one, le_rfl⟩), ht]
  have h2 := example159_continuous_eq_zero_at_z0
    (f := fun y => unitInterval.symm (f y)) (unitInterval.continuous_symm.comp hfc) hg
  simp [hf0] at h2

end Engelking

end I1_5_9

section I1_5_D_A_not_perfectly_normal

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.5.D.A-not-perfectly-normal. In the space of Example 1.1.8 (the set `X` with the
topology `cofiniteAtPoint x₀`, which is `A(𝔪)` with `𝔪 = #X`), a point other than `x₀` has a
neighbourhood contained in the singleton of that point. -/
theorem cofiniteAtPoint_isolated_of_ne (X : Type u) (x₀ : X) (y : X) (hy : y ≠ x₀) :
    ∃ U : Set X, IsOpen[cofiniteAtPoint x₀] U ∧ y ∈ U ∧ U ⊆ {y} :=
  ⟨{y}, (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl fun h => hy (mem_singleton_iff.1 h).symm),
    mem_singleton y, subset_rfl⟩

/-- Engelking 1.5.D.A-not-perfectly-normal. In the space `A(𝔪)` (with `X` infinite), the point
`x₀` is an accumulation point: every open neighbourhood of `x₀` contains a point other than `x₀`. -/
theorem cofiniteAtPoint_accPoint_x₀ (X : Type u) [Infinite X] (x₀ : X) :
    ∀ U : Set X, IsOpen[cofiniteAtPoint x₀] U → x₀ ∈ U → ∃ z ∈ U, z ≠ x₀ := by
  intro U hU hx
  -- Since `x₀ ∈ U`, openness forces `Uᶜ` to be finite.
  have hfin : Uᶜ.Finite := ((isOpen_cofiniteAtPoint_iff x₀ U).1 hU).resolve_left (fun h => h hx)
  by_contra hcon
  push Not at hcon
  -- Otherwise `U ⊆ {x₀}`, so `Uᶜ` contains the infinite set `{x₀}ᶜ`.
  have hsub : ({x₀}ᶜ : Set X) ⊆ Uᶜ := by
    intro z hz hzU
    exact (mem_compl_iff _ _).1 hz (mem_singleton_iff.2 (hcon z hzU))
  have hinf : ({x₀}ᶜ : Set X).Infinite := (finite_singleton x₀).infinite_compl
  exact (Set.Infinite.mono hsub hinf) hfin

/-- Engelking 1.5.D.A-not-perfectly-normal. In the space `A(𝔪)`, every `F_σ`-set that does not
contain `x₀` is countable. -/
theorem countable_of_isFsigma_not_mem_cofiniteAtPoint (X : Type u) (x₀ : X) (S : Set X)
    (hS : @IsFsigma X (cofiniteAtPoint x₀) S) (hx : x₀ ∉ S) :
    S.Countable := by
  obtain ⟨F, hF, rfl⟩ := hS
  have key : ∀ n, (F n).Finite := by
    intro n
    have hxF : x₀ ∉ F n := fun h' => hx (mem_iUnion.2 ⟨n, h'⟩)
    have hopen : IsOpen[cofiniteAtPoint x₀] (F n)ᶜ :=
      (@isOpen_compl_iff X (F n) (cofiniteAtPoint x₀)).2 (hF n)
    rcases (isOpen_cofiniteAtPoint_iff x₀ _).1 hopen with h2 | h2
    · exact (hxF (by simpa using h2)).elim
    · simpa using h2
  exact Set.countable_iUnion fun n => (key n).countable

/-- Engelking 1.5.D.A-not-perfectly-normal. In the space `A(𝔪)` with `𝔪 > ℵ₀`, the open set
`A(𝔪) \ {x₀}` is not an `F_σ`-set. -/
theorem not_isFsigma_univ_diff_singleton_cofiniteAtPoint (X : Type u) (x₀ : X)
    (hX : Cardinal.aleph0 < Cardinal.mk X) :
    ¬ @IsFsigma X (cofiniteAtPoint x₀) (univ \ {x₀}) := by
  intro hS
  have hcount := countable_of_isFsigma_not_mem_cofiniteAtPoint X x₀ _ hS (by simp)
  -- Adding back `x₀` gives a countable cover of `X`, so `X` would be countable.
  have hu : (univ : Set X).Countable :=
    (hcount.union (countable_singleton x₀)).mono fun z _ => by
      by_cases hz : z = x₀
      · exact Or.inr (mem_singleton_iff.2 hz)
      · exact Or.inl ⟨mem_univ z, fun h => hz (mem_singleton_iff.1 h)⟩
  have hcard : Cardinal.mk X ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hu)
  exact (not_lt.2 hcard) hX

/-- Engelking 1.5.D.A-not-perfectly-normal. The space `A(𝔪)` is not perfectly normal whenever
`𝔪 = #X > ℵ₀`. -/
theorem not_isPerfectlyNormal_cofiniteAtPoint (X : Type u) (x₀ : X)
    (hX : Cardinal.aleph0 < Cardinal.mk X) :
    ¬ @IsPerfectlyNormal X (cofiniteAtPoint x₀) := by
  intro h
  obtain ⟨_, hP⟩ := h
  -- `{x₀}` is closed, so it is a `G_δ`; hence its complement `univ \ {x₀}` is `F_σ`.
  have hc : @IsClosed X (cofiniteAtPoint x₀) {x₀} :=
    (@isOpen_compl_iff X {x₀} (cofiniteAtPoint x₀)).1
      ((isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton x₀)))
  have hG : @IsGδ X (cofiniteAtPoint x₀) {x₀} := hP _ hc
  apply not_isFsigma_univ_diff_singleton_cofiniteAtPoint X x₀ hX
  rw [@isFsigma_iff_isGδ_compl X (cofiniteAtPoint x₀)]
  have hcompl : (univ \ {x₀} : Set X)ᶜ = {x₀} := by ext; simp
  rw [hcompl]
  exact hG

end Engelking

end I1_5_D_A_not_perfectly_normal

section I1_5_D_T1_closed_points

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.T1-closed-points. A topological space is a `T₁`-space exactly when every
singleton subset is closed. -/
theorem t1Space_iff_forall_isClosed_singleton {X : Type u} [TopologicalSpace X] :
    T1Space X ↔ ∀ x : X, IsClosed ({x} : Set X) := by
  constructor
  · -- In a `T₁`-space every singleton is closed.
    intro h x
    exact isClosed_singleton
  · -- Conversely, closed singletons give `T₁` directly: for `x₁ ≠ x₂`, the set
    -- `X \ {x₂}` is open, contains `x₁` and misses `x₂`.
    intro h
    exact ⟨fun x => h x⟩

end Engelking

end I1_5_D_T1_closed_points
