import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_16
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
