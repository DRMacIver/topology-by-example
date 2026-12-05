import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-! ## Basic facts about a metric `ρ` and its balls -/

section StoneBasic

variable {X : Type u}

private theorem st_tri {ρ : X → X → ℝ} (hρ : IsMetric ρ) (a b c : X) :
    ρ a c ≤ ρ a b + ρ b c := by
  obtain ⟨⟨_, _, _, h⟩, _⟩ := hρ
  exact h a b c

private theorem st_symm {ρ : X → X → ℝ} (hρ : IsMetric ρ) (a b : X) :
    ρ a b = ρ b a := by
  obtain ⟨⟨_, _, h, _⟩, _⟩ := hρ
  exact h a b

private theorem st_self {ρ : X → X → ℝ} (hρ : IsMetric ρ) (a : X) :
    ρ a a = 0 := by
  obtain ⟨⟨h, _, _, _⟩, _⟩ := hρ
  exact h a

private theorem st_mem_ball {ρ : X → X → ℝ} {c x : X} {r : ℝ} :
    x ∈ openBall ρ c r ↔ ρ c x < r := Iff.rfl

/-- Openness in the metric topology, written with the metric. -/
private theorem st_isOpen_iff [TopologicalSpace X] {ρ : X → X → ℝ}
    (hτ : metricTopology ρ = ‹TopologicalSpace X›) {V : Set X} :
    IsOpen V ↔ ∀ x ∈ V, ∃ r > 0, ∀ y, ρ x y < r → y ∈ V := by
  subst hτ
  exact Iff.rfl

private theorem st_isOpen_ball [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (hτ : metricTopology ρ = ‹TopologicalSpace X›) (c : X) (r : ℝ) :
    IsOpen (openBall ρ c r) := by
  rw [st_isOpen_iff hτ]
  intro x hx
  rw [st_mem_ball] at hx
  refine ⟨r - ρ c x, by linarith, fun y hy => ?_⟩
  rw [st_mem_ball]
  have := st_tri hρ c x y
  linarith

end StoneBasic

/-! ## The sets of the book's construction

Fix a metric `ρ`, a well-order `r` on the index set `S`, and an open cover `U`.
`stF i` is the union of the families `stVi j t` for `j < i`, which is the set
`⋃_{j<i} ⋃_t V_{t,j}` of the book. `stVi i s` is the set `V_{s,i}`: the union of the
balls `B(c, 2⁻ⁱ)` over the points `c` with conditions (1)-(3) of the book. -/

section StoneSets

variable {X : Type u} {S : Type u}

private noncomputable def stVfam (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (A : Set X) (i : ℕ)
    (s : S) : Set X :=
  ⋃ c ∈ {c : X | c ∉ A ∧ c ∈ U s ∧ (∀ t, c ∈ U t → ¬ r t s) ∧
      openBall ρ c (3 * (1 / 2 : ℝ) ^ i) ⊆ U s},
    openBall ρ c ((1 / 2 : ℝ) ^ i)

private noncomputable def stF (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) : ℕ → Set X
  | 0 => ∅
  | i + 1 => stF ρ r U i ∪ ⋃ s, stVfam ρ r U (stF ρ r U i) i s

private noncomputable def stVi (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (i : ℕ) (s : S) : Set X :=
  stVfam ρ r U (stF ρ r U i) i s

private noncomputable def stV (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (p : S × ℕ) : Set X :=
  stVi ρ r U p.2 p.1

private theorem stF_mono (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) :
    Monotone (stF ρ r U) := by
  apply monotone_nat_of_le_succ
  intro i
  show stF ρ r U i ⊆ stF ρ r U i ∪ ⋃ s, stVfam ρ r U (stF ρ r U i) i s
  exact Set.subset_union_left

private theorem stVi_subset_F (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X)
    {j i : ℕ} (t : S) (hji : j < i) : stVi ρ r U j t ⊆ stF ρ r U i := by
  intro x hx
  have h1 : x ∈ stF ρ r U (j + 1) := by
    show x ∈ stF ρ r U j ∪ ⋃ s, stVfam ρ r U (stF ρ r U j) j s
    exact Set.mem_union_right _ (Set.mem_iUnion.2 ⟨t, hx⟩)
  exact stF_mono ρ r U (Nat.succ_le_of_lt hji) h1

private theorem exists_of_mem_stF (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (x : X) :
    ∀ i : ℕ, x ∈ stF ρ r U i → ∃ (j : ℕ) (t : S), x ∈ stVi ρ r U j t
  | 0, h => by simp [stF] at h
  | i + 1, h => by
    have h' : x ∈ stF ρ r U i ∪ ⋃ s, stVfam ρ r U (stF ρ r U i) i s := h
    rcases h' with h1 | h1
    · exact exists_of_mem_stF ρ r U x i h1
    · obtain ⟨s, hs⟩ := Set.mem_iUnion.1 h1
      exact ⟨i, s, hs⟩

private theorem mem_stVi_iff (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (i : ℕ) (s : S)
    (x : X) :
    x ∈ stVi ρ r U i s ↔ ∃ c : X, (c ∉ stF ρ r U i ∧ c ∈ U s ∧ (∀ t, c ∈ U t → ¬ r t s) ∧
      openBall ρ c (3 * (1 / 2 : ℝ) ^ i) ⊆ U s) ∧ x ∈ openBall ρ c ((1 / 2 : ℝ) ^ i) := by
  unfold stVi stVfam
  simp only [Set.mem_iUnion, Set.mem_ofPred_eq, exists_prop]

private theorem stVi_subset_U (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (i : ℕ)
    (s : S) : stVi ρ r U i s ⊆ U s := by
  intro x hx
  obtain ⟨c, ⟨_, _, _, hsub⟩, hxc⟩ := (mem_stVi_iff ρ r U i s x).1 hx
  rw [st_mem_ball] at hxc
  have hq : (0 : ℝ) < (1 / 2) ^ i := by positivity
  exact hsub (st_mem_ball.2 (by linarith))

private theorem stVi_isOpen [TopologicalSpace X] (ρ : X → X → ℝ) (r : S → S → Prop)
    (U : S → Set X) (hρ : IsMetric ρ) (hτ : metricTopology ρ = ‹TopologicalSpace X›) (i : ℕ)
    (s : S) : IsOpen (stVi ρ r U i s) := by
  unfold stVi stVfam
  exact isOpen_biUnion fun c _ => st_isOpen_ball hρ hτ c _

/-- Points of `V_{s₁,i}` and `V_{s₂,i}` for `s₁ < s₂` are at distance `> 2⁻ⁱ` (book's (4)). -/
private theorem stVi_sep (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (hρ : IsMetric ρ)
    (i : ℕ) (s1 s2 : S) (h12 : r s1 s2) (x1 x2 : X)
    (h1 : x1 ∈ stVi ρ r U i s1) (h2 : x2 ∈ stVi ρ r U i s2) :
    (1 / 2 : ℝ) ^ i < ρ x1 x2 := by
  obtain ⟨c1, ⟨_, _, _, hsub1⟩, hx1⟩ := (mem_stVi_iff ρ r U i s1 x1).1 h1
  obtain ⟨c2, ⟨_, _, hfirst2, _⟩, hx2⟩ := (mem_stVi_iff ρ r U i s2 x2).1 h2
  have hc2 : c2 ∉ U s1 := fun h => hfirst2 s1 h h12
  rw [st_mem_ball] at hx1 hx2
  have hq : (0 : ℝ) < (1 / 2) ^ i := by positivity
  have hd : 3 * (1 / 2 : ℝ) ^ i ≤ ρ c1 c2 := by
    by_contra hlt
    exact hc2 (hsub1 (st_mem_ball.2 (not_le.1 hlt)))
  have t1 := st_tri hρ c1 x1 c2
  have t2 := st_tri hρ x1 x2 c2
  have sy := st_symm hρ c2 x2
  linarith

/-- Two points of distance `< δ ≤ 2⁻⁽ⁱ⁺¹⁾` from a common point lie in members of one index only. -/
private theorem stVi_eq_of_close (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X)
    (hρ : IsMetric ρ) [IsWellOrder S r] {i : ℕ} {x y1 y2 : X} {s1 s2 : S} {δ : ℝ}
    (hδ : δ ≤ (1 / 2 : ℝ) ^ (i + 1)) (h1 : ρ x y1 < δ) (h2 : ρ x y2 < δ)
    (hy1 : y1 ∈ stVi ρ r U i s1) (hy2 : y2 ∈ stVi ρ r U i s2) : s1 = s2 := by
  have hpow : (1 / 2 : ℝ) ^ i = 2 * (1 / 2 : ℝ) ^ (i + 1) := by
    rw [pow_succ]
    ring
  rcases trichotomous_of r s1 s2 with h | h | h
  · have hlt := stVi_sep ρ r U hρ i s1 s2 h y1 y2 hy1 hy2
    have t := st_tri hρ y1 x y2
    have sy := st_symm hρ y1 x
    linarith
  · exact h
  · have hlt := stVi_sep ρ r U hρ i s2 s1 h y2 y1 hy2 hy1
    have t := st_tri hρ y2 x y1
    have sy := st_symm hρ y2 x
    linarith

/-- Each level `V_{·,n}` is a discrete family. -/
private theorem stV_discrete_level [TopologicalSpace X] (ρ : X → X → ℝ) (r : S → S → Prop)
    (U : S → Set X) (hρ : IsMetric ρ) (hτ : metricTopology ρ = ‹TopologicalSpace X›)
    [IsWellOrder S r] (n : ℕ) :
    DiscreteFamily (fun p : {p : S × ℕ // p.2 = n} => stV ρ r U p.1) := by
  intro x
  refine ⟨openBall ρ x ((1 / 2 : ℝ) ^ (n + 1)), ⟨st_isOpen_ball hρ hτ x _, ?_⟩, ?_⟩
  · rw [st_mem_ball, st_self hρ]
    positivity
  · intro p hp q hq
    obtain ⟨y1, hy1W, hy1A⟩ := hp
    obtain ⟨y2, hy2W, hy2A⟩ := hq
    obtain ⟨⟨s1, i1⟩, h1⟩ := p
    obtain ⟨⟨s2, i2⟩, h2⟩ := q
    have hi1 : i1 = n := h1
    have hi2 : i2 = n := h2
    have e1 : y1 ∈ stVi ρ r U i1 s1 := hy1A
    have e2 : y2 ∈ stVi ρ r U i2 s2 := hy2A
    rw [hi1] at e1
    rw [hi2] at e2
    have hs : s1 = s2 :=
      stVi_eq_of_close ρ r U hρ le_rfl (st_mem_ball.1 hy1W) (st_mem_ball.1 hy2W) e1 e2
    exact Subtype.ext (Prod.ext hs (hi1.trans hi2.symm))

/-- The family is locally finite (book's argument with the balls `B(x, 2⁻ᴺ)`). -/
private theorem stV_locallyFinite [TopologicalSpace X] (ρ : X → X → ℝ) (r : S → S → Prop)
    (U : S → Set X) (hρ : IsMetric ρ) (hτ : metricTopology ρ = ‹TopologicalSpace X›)
    [IsWellOrder S r] (hcov : ∀ x : X, ∃ (j : ℕ) (t : S), x ∈ stVi ρ r U j t) :
    LocallyFiniteFamily (stV ρ r U) := by
  intro x
  obtain ⟨j, t, hx⟩ := hcov x
  obtain ⟨r0, hr0, hball⟩ := (st_isOpen_iff hτ).1 (stVi_isOpen ρ r U hρ hτ j t) x hx
  obtain ⟨N0, hN0⟩ := exists_pow_lt_of_lt_one (half_pos hr0) (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨N, hjN, hN0N⟩ : ∃ N : ℕ, j < N ∧ N0 ≤ N := ⟨N0 + j + 1, by omega, by omega⟩
  have hanti : ∀ a b : ℕ, a ≤ b → (1 / 2 : ℝ) ^ b ≤ (1 / 2 : ℝ) ^ a :=
    fun a b h => pow_le_pow_of_le_one (by norm_num) (by norm_num) h
  have hsmall : ∀ i : ℕ, N ≤ i → (1 / 2 : ℝ) ^ i < r0 / 2 := fun i hi =>
    lt_of_le_of_lt (hanti N0 i (le_trans hN0N hi)) hN0
  have hsmallN : (1 / 2 : ℝ) ^ N < r0 / 2 := lt_of_le_of_lt (hanti N0 N hN0N) hN0
  -- Points of `V_{s,i}` with `i ≥ N` are far from `x` (book's (2) at the level of `x`).
  have hA : ∀ (i : ℕ) (s : S) (y : X), N ≤ i → ρ x y < (1 / 2 : ℝ) ^ N →
      y ∈ stVi ρ r U i s → False := by
    intro i s y hi hxy hy
    obtain ⟨c, ⟨hcF, _, _, _⟩, hyc⟩ := (mem_stVi_iff ρ r U i s y).1 hy
    rw [st_mem_ball] at hyc
    have hji : j < i := lt_of_lt_of_le hjN hi
    have hcx : r0 ≤ ρ x c := by
      by_contra hlt
      exact hcF (stVi_subset_F ρ r U t hji (hball c (not_le.1 hlt)))
    have t1 := st_tri hρ x y c
    have sy := st_symm hρ y c
    have h1 := hsmall i hi
    linarith
  refine ⟨openBall ρ x ((1 / 2 : ℝ) ^ N), ⟨st_isOpen_ball hρ hτ x _, ?_⟩, ?_⟩
  · rw [st_mem_ball, st_self hρ]
    positivity
  · have hsub : ∀ i : ℕ, i < N → Set.Subsingleton {p : S × ℕ | p.2 = i ∧
        (openBall ρ x ((1 / 2 : ℝ) ^ N) ∩ stV ρ r U p).Nonempty} := by
      intro i hi p hp q hq
      obtain ⟨hp2, y1, hy1W, hy1V⟩ := hp
      obtain ⟨hq2, y2, hy2W, hy2V⟩ := hq
      have e1 : y1 ∈ stVi ρ r U i p.1 := by
        rw [← hp2]
        exact hy1V
      have e2 : y2 ∈ stVi ρ r U i q.1 := by
        rw [← hq2]
        exact hy2V
      have hδ : (1 / 2 : ℝ) ^ N ≤ (1 / 2 : ℝ) ^ (i + 1) := hanti (i + 1) N hi
      have hs := stVi_eq_of_close ρ r U hρ hδ (st_mem_ball.1 hy1W) (st_mem_ball.1 hy2W) e1 e2
      exact Prod.ext hs (hp2.trans hq2.symm)
    have hPsub : {p : S × ℕ | (openBall ρ x ((1 / 2 : ℝ) ^ N) ∩ stV ρ r U p).Nonempty} ⊆
        ⋃ i ∈ Set.Iio N, {p : S × ℕ | p.2 = i ∧
          (openBall ρ x ((1 / 2 : ℝ) ^ N) ∩ stV ρ r U p).Nonempty} := by
      intro p hp
      have hpN : p.2 < N := by
        by_contra hc
        obtain ⟨y, hyW, hyV⟩ := hp
        exact hA p.2 p.1 y (not_lt.1 hc) (st_mem_ball.1 hyW) hyV
      exact Set.mem_iUnion₂.2 ⟨p.2, hpN, ⟨rfl, hp⟩⟩
    exact Set.Finite.subset
      (Set.Finite.biUnion (Set.finite_Iio N) fun i hi => (hsub i hi).finite) hPsub

/-- The sets `V_{s,i}` cover `X` (book's cover argument). -/
private theorem stV_cover [TopologicalSpace X] (ρ : X → X → ℝ) (r : S → S → Prop)
    (U : S → Set X) (hρ : IsMetric ρ) (hτ : metricTopology ρ = ‹TopologicalSpace X›)
    [IsWellOrder S r] (hcov : ⋃ s, U s = univ) (hopen : ∀ s, IsOpen (U s)) (x : X) :
    ∃ (j : ℕ) (t : S), x ∈ stVi ρ r U j t := by
  have hmem : x ∈ ⋃ s, U s := by
    rw [hcov]
    exact Set.mem_univ x
  obtain ⟨s0, hs0⟩ := Set.mem_iUnion.1 hmem
  obtain ⟨s, hs, hmin⟩ :=
    WellFounded.has_min (IsWellOrder.wf (α := S) (r := r)) {s | x ∈ U s} ⟨s0, hs0⟩
  have hxs : x ∈ U s := hs
  obtain ⟨r0, hr0, hball⟩ := (st_isOpen_iff hτ).1 (hopen s) x hxs
  obtain ⟨i, hi⟩ :=
    exists_pow_lt_of_lt_one (div_pos hr0 (by norm_num : (0 : ℝ) < 3)) (by norm_num : (1 / 2 : ℝ) < 1)
  by_cases hF : x ∈ stF ρ r U i
  · obtain ⟨j, t, hj⟩ := exists_of_mem_stF ρ r U x i hF
    exact ⟨j, t, hj⟩
  · refine ⟨i, s, ?_⟩
    rw [mem_stVi_iff]
    refine ⟨x, ⟨hF, hxs, fun t ht => hmin t ht, ?_⟩, ?_⟩
    · intro y hy
      rw [st_mem_ball] at hy
      apply hball y
      linarith
    · rw [st_mem_ball, st_self hρ]
      positivity

end StoneSets

/-- Engelking 4.4.1 (the Stone theorem). In a metrizable space, every open cover has an open refinement
that is both locally finite and σ-discrete. The refinement is an indexed family `V : T → Set X`, as in the
book, where `IsRefinement V U` says each member of `V` lies in some member of the cover `U`. -/
theorem exists_openRefinement_locallyFinite_sigmaDiscrete {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) {S : Type u} (U : S → Set X) (hU : IsOpenCover U) :
    ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧
      LocallyFiniteFamily V ∧ IsSigmaDiscreteFamily V := by
  obtain ⟨ρ, hρ, hτ⟩ := hX
  obtain ⟨hcov, hopen⟩ := hU
  have hcov' : ∀ x : X, ∃ (j : ℕ) (t : S), x ∈ stVi ρ WellOrderingRel U j t :=
    stV_cover ρ WellOrderingRel U hρ hτ hcov hopen
  refine ⟨S × ℕ, stV ρ WellOrderingRel U, ?_, ?_, ?_, ?_⟩
  · unfold IsOpenCover IsCover
    refine ⟨Set.eq_univ_of_forall fun x => ?_,
      fun p => stVi_isOpen ρ WellOrderingRel U hρ hτ p.2 p.1⟩
    obtain ⟨j, t, hx⟩ := hcov' x
    exact Set.mem_iUnion.2 ⟨(t, j), hx⟩
  · unfold IsRefinement
    intro p
    exact ⟨p.1, stVi_subset_U ρ WellOrderingRel U p.2 p.1⟩
  · exact stV_locallyFinite ρ WellOrderingRel U hρ hτ hcov'
  · unfold IsSigmaDiscreteFamily
    exact ⟨fun n => {p : S × ℕ | p.2 = n},
      fun n => stV_discrete_level ρ WellOrderingRel U hρ hτ n,
      fun p => ⟨p.2, show p.2 = p.2 from rfl⟩⟩

end Engelking
