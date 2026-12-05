import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- A member of an open cover of `X` containing a given point. -/
private theorem i516_mem_of_cover {X : Type u} [TopologicalSpace X] {𝓦 : Set (Set X)} (hc : IsOpenCoverSet 𝓦) (x : X) :
    ∃ B ∈ 𝓦, x ∈ B := by
  have hc1 : ⋃₀ 𝓦 = univ := hc.1
  have hx : x ∈ ⋃₀ 𝓦 := by rw [hc1]; trivial
  exact Set.mem_sUnion.1 hx

/-- A member of a family contains its own star. -/
private theorem i516_self_subset_star {X : Type u} [TopologicalSpace X] {𝓦 : Set (Set X)} {B : Set X} (hB : B ∈ 𝓦) :
    B ⊆ starOfSetSet 𝓦 B :=
  fun z hz => mem_starOfSetSet_iff.2 ⟨B, hB, ⟨z, hz, hz⟩, hz⟩

/-- The set `U_{s,i}`: the union of the interiors of those `V` whose star with respect to `W i` lies in `s`.
This is open, and it is the set of points having a neighbourhood `V` with `St(V, W i) ⊆ s`. -/
private def i516_ustar {X : Type u} [TopologicalSpace X] (W : ℕ → Set (Set X)) (s : Set X) (i : ℕ) : Set X :=
  ⋃ (V : Set X) (_ : starOfSetSet (W i) V ⊆ s), interior V

private theorem i516_isOpen_ustar {X : Type u} [TopologicalSpace X] (W : ℕ → Set (Set X)) (s : Set X) (i : ℕ) :
    IsOpen (i516_ustar W s i) :=
  isOpen_iUnion fun _ => isOpen_iUnion fun _ => isOpen_interior

private theorem i516_mem_ustar {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} {s : Set X} {i : ℕ} {x : X} :
    x ∈ i516_ustar W s i ↔ ∃ V : Set X, starOfSetSet (W i) V ⊆ s ∧ x ∈ interior V := by
  simp only [i516_ustar, mem_iUnion, exists_prop]

private theorem i516_ustar_subset {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} {s : Set X} {i : ℕ}
    (hc : IsOpenCoverSet (W i)) : i516_ustar W s i ⊆ s := by
  intro x hx
  obtain ⟨V, hV, hxV⟩ := i516_mem_ustar.1 hx
  obtain ⟨B, hB, hxB⟩ := i516_mem_of_cover hc x
  apply hV
  exact mem_starOfSetSet_iff.2 ⟨B, hB, ⟨x, interior_subset hxV, hxB⟩, hxB⟩

/-- Book's claim (6): if `x ∈ U_{s,i}` and `y ∉ U_{s,i+1}`, no member of `W (i+1)` contains both. -/
private theorem i516_key {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} (hcov : ∀ n, IsOpenCoverSet (W n))
    (hstar : ∀ n, IsStarRefinementSet (W (n + 1)) (W n)) {s : Set X} {i : ℕ} {x y : X}
    (hx : x ∈ i516_ustar W s i) (hy : y ∉ i516_ustar W s (i + 1)) {B : Set X}
    (hB : B ∈ W (i + 1)) (hxB : x ∈ B) (hyB : y ∈ B) : False := by
  obtain ⟨V, hV, hxV⟩ := i516_mem_ustar.1 hx
  obtain ⟨A, hA, hSt⟩ : ∃ A ∈ W i, starOfSetSet (W (i + 1)) B ⊆ A := by
    obtain ⟨⟨A, hA⟩, hSt⟩ := hstar i ⟨B, hB⟩
    exact ⟨A, hA, hSt⟩
  have hxA : x ∈ A := hSt (i516_self_subset_star hB hxB)
  have hAs : A ⊆ s := by
    intro z hz
    apply hV
    exact mem_starOfSetSet_iff.2 ⟨A, hA, ⟨x, interior_subset hxV, hxA⟩, hz⟩
  have hBs : starOfSetSet (W (i + 1)) B ⊆ s := fun z hz => hAs (hSt hz)
  have hBo : IsOpen B := (hcov (i + 1)).2 B hB
  have hBsub : B ⊆ i516_ustar W s (i + 1) := fun z hz =>
    i516_mem_ustar.2 ⟨B, hBs, by rw [hBo.interior_eq]; exact hz⟩
  exact hy (hBsub hyB)

/-- The pieces `V_{s,i} = U_{s,i} \ closure (⋃_{t < s} U_{t,i+1})`, made open by removing a closure. -/
private def i516_below {X : Type u} [TopologicalSpace X] (W : ℕ → Set (Set X)) (𝒰 : Set (Set X)) (s : ↥𝒰) (i : ℕ) : Set X :=
  ⋃ (t : ↥𝒰) (_ : WellOrderingRel t s), i516_ustar W (t : Set X) (i + 1)

private def i516_piece {X : Type u} [TopologicalSpace X] (W : ℕ → Set (Set X)) (𝒰 : Set (Set X)) (s : ↥𝒰) (i : ℕ) : Set X :=
  i516_ustar W (s : Set X) i ∩ (closure (i516_below W 𝒰 s i))ᶜ

private theorem i516_mem_piece {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} {𝒰 : Set (Set X)} {s : ↥𝒰} {i : ℕ} {x : X} :
    x ∈ i516_piece W 𝒰 s i ↔
      x ∈ i516_ustar W (s : Set X) i ∧ x ∉ closure (i516_below W 𝒰 s i) :=
  Iff.rfl

private theorem i516_isOpen_piece {X : Type u} [TopologicalSpace X] (W : ℕ → Set (Set X)) (𝒰 : Set (Set X)) (s : ↥𝒰) (i : ℕ) :
    IsOpen (i516_piece W 𝒰 s i) :=
  (i516_isOpen_ustar W _ i).inter isClosed_closure.isOpen_compl

private theorem i516_piece_not_both {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} {𝒰 : Set (Set X)}
    (hcov : ∀ n, IsOpenCoverSet (W n)) (hstar : ∀ n, IsStarRefinementSet (W (n + 1)) (W n))
    {s₁ s₂ : ↥𝒰} {i : ℕ} (hr : WellOrderingRel s₁ s₂) {x y : X}
    (hx : x ∈ i516_piece W 𝒰 s₁ i) (hy : y ∈ i516_piece W 𝒰 s₂ i) {B : Set X}
    (hB : B ∈ W (i + 1)) (hxB : x ∈ B) (hyB : y ∈ B) : False := by
  have hsub : i516_ustar W (s₁ : Set X) (i + 1) ⊆ i516_below W 𝒰 s₂ i := fun z hz =>
    mem_iUnion₂.2 ⟨s₁, hr, hz⟩
  have hy' : y ∉ i516_ustar W (s₁ : Set X) (i + 1) := fun hyu =>
    (i516_mem_piece.1 hy).2 (subset_closure (hsub hyu))
  exact i516_key hcov hstar (i516_mem_piece.1 hx).1 hy' hB hxB hyB

private theorem i516_piece_eq {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} {𝒰 : Set (Set X)}
    (hcov : ∀ n, IsOpenCoverSet (W n)) (hstar : ∀ n, IsStarRefinementSet (W (n + 1)) (W n))
    {s₁ s₂ : ↥𝒰} {i : ℕ} {B : Set X} (hB : B ∈ W (i + 1)) {y₁ y₂ : X}
    (hy₁ : y₁ ∈ i516_piece W 𝒰 s₁ i) (hy₂ : y₂ ∈ i516_piece W 𝒰 s₂ i)
    (h₁ : y₁ ∈ B) (h₂ : y₂ ∈ B) : s₁ = s₂ := by
  by_contra hne
  rcases trichotomous_of WellOrderingRel s₁ s₂ with h | h | h
  · exact i516_piece_not_both hcov hstar h hy₁ hy₂ hB h₁ h₂
  · exact hne h
  · exact i516_piece_not_both hcov hstar h hy₂ hy₁ hB h₂ h₁

/-- Some `U_{s,1}` contains each point. -/
private theorem i516_exists_ustar {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} (𝒰 : Set (Set X))
    (hcov : ∀ n, IsOpenCoverSet (W n)) (hstar : ∀ n, IsStarRefinementSet (W (n + 1)) (W n))
    (hW0 : W 0 = 𝒰) (x : X) : ∃ (s : ↥𝒰) (i : ℕ), x ∈ i516_ustar W (s : Set X) i := by
  obtain ⟨B, hB, hxB⟩ := i516_mem_of_cover (hcov 1) x
  have hBo : IsOpen B := (hcov 1).2 B hB
  obtain ⟨A, hA, hSt⟩ : ∃ A ∈ W 0, starOfSetSet (W 1) B ⊆ A := by
    obtain ⟨⟨A, hA⟩, hSt⟩ := hstar 0 ⟨B, hB⟩
    exact ⟨A, hA, hSt⟩
  rw [hW0] at hA
  refine ⟨⟨A, hA⟩, 1, i516_mem_ustar.2 ⟨B, hSt, ?_⟩⟩
  rw [hBo.interior_eq]
  exact hxB

/-- Every point lies in some piece `V_{s,i}` (taking the least `s` with `x ∈ U_{s,i}` for some `i`). -/
private theorem i516_exists_piece {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} (𝒰 : Set (Set X))
    (hcov : ∀ n, IsOpenCoverSet (W n)) (hstar : ∀ n, IsStarRefinementSet (W (n + 1)) (W n))
    (hW0 : W 0 = 𝒰) (x : X) : ∃ (s : ↥𝒰) (i : ℕ), x ∈ i516_piece W 𝒰 s i := by
  have hne : {s : ↥𝒰 | ∃ i : ℕ, x ∈ i516_ustar W (s : Set X) i}.Nonempty := by
    obtain ⟨s, i, hs⟩ := i516_exists_ustar 𝒰 hcov hstar hW0 x
    exact ⟨s, i, hs⟩
  have hwf : WellFounded (WellOrderingRel : ↥𝒰 → ↥𝒰 → Prop) := WellOrderingRel.isWellOrder.wf
  set T := {s : ↥𝒰 | ∃ i : ℕ, x ∈ i516_ustar W (s : Set X) i} with hT
  set s0 := hwf.min T hne with hs0
  have hmem : ∃ i : ℕ, x ∈ i516_ustar W (s0 : Set X) i := hwf.min_mem T hne
  have hmin : ∀ t : ↥𝒰, WellOrderingRel t s0 → ∀ j : ℕ, x ∉ i516_ustar W (t : Set X) j := by
    intro t ht j hj
    have htT : t ∈ T := ⟨j, hj⟩
    exact hwf.not_lt_min T htT ht
  obtain ⟨i, hi⟩ := hmem
  refine ⟨s0, i, i516_mem_piece.2 ⟨hi, fun hcl => ?_⟩⟩
  obtain ⟨B, hB, hxB⟩ := i516_mem_of_cover (hcov (i + 1 + 1)) x
  obtain ⟨z, hzB, hzS⟩ := mem_closure_iff.1 hcl B ((hcov (i + 1 + 1)).2 B hB) hxB
  have hzS' : z ∈ ⋃ (t : ↥𝒰) (_ : WellOrderingRel t s0), i516_ustar W (t : Set X) (i + 1) := hzS
  obtain ⟨t, ht, hzt⟩ := mem_iUnion₂.1 hzS'
  exact i516_key hcov hstar hzt (hmin t ht (i + 1 + 1)) hB hzB hxB

/-- A family of sets indexed by `S` is discrete as an unindexed family when each point has a neighbourhood
meeting at most one member (with distinct indices). -/
private theorem i516_discreteSet_range {X : Type u} [TopologicalSpace X] {S : Type u} (A : S → Set X)
    (h : ∀ x : X, ∃ U : Set X, IsNbhd x U ∧
      ∀ s₁ s₂ : S, (U ∩ A s₁).Nonempty → (U ∩ A s₂).Nonempty → s₁ = s₂) :
    DiscreteSet (Set.range A) := by
  unfold DiscreteSet DiscreteFamily
  intro x
  obtain ⟨U, hU, hsub⟩ := h x
  refine ⟨U, hU, ?_⟩
  rintro ⟨_, ⟨s₁, rfl⟩⟩ h₁ ⟨_, ⟨s₂, rfl⟩⟩ h₂
  have := hsub s₁ s₂ h₁ h₂
  subst this
  rfl

/-- Engelking 5.1.16. If every open cover of a space `X` has an open star refinement, then every open
cover of `X` also has an open σ-discrete refinement. Covers are unindexed families `Set (Set X)`, and
refinement is taken for the unindexed covers, as in the glossary (`IsSigmaDiscreteSet`, `IsRefinement`). -/
theorem exists_isOpenCoverSet_isSigmaDiscreteSet_refinement_of_forall_isOpenStarRefinement
    {X : Type u} [TopologicalSpace X]
    (h : ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
      ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ IsStarRefinementSet 𝒱 𝒰) :
    ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
      ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ IsSigmaDiscreteSet 𝒱 ∧
        IsRefinement (fun V : 𝒱 => (V : Set X)) (fun U : 𝒰 => (U : Set X)) := by
  classical
  have hstep : ∀ 𝒲 : Set (Set X), ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒲 →
      (IsOpenCoverSet 𝒱 ∧ IsStarRefinementSet 𝒱 𝒲) := by
    intro 𝒲
    by_cases hc : IsOpenCoverSet 𝒲
    · obtain ⟨𝒱, h1⟩ := h 𝒲 hc
      exact ⟨𝒱, fun _ => h1⟩
    · exact ⟨∅, fun h' => absurd h' hc⟩
  choose R hR using hstep
  intro 𝒰 h𝒰
  obtain ⟨W, hW0, hWs⟩ : ∃ W : ℕ → Set (Set X), W 0 = 𝒰 ∧ ∀ n, W (n + 1) = R (W n) :=
    ⟨fun n => Nat.rec (motive := fun _ => Set (Set X)) 𝒰 (fun _ 𝒲 => R 𝒲) n, rfl, fun n => rfl⟩
  have hcov : ∀ n, IsOpenCoverSet (W n) := by
    intro n
    induction n with
    | zero => rw [hW0]; exact h𝒰
    | succ n ih => rw [hWs n]; exact (hR _ ih).1
  have hstar : ∀ n, IsStarRefinementSet (W (n + 1)) (W n) := fun n => by
    rw [hWs n]; exact (hR _ (hcov n)).2
  have hcover : IsOpenCoverSet (Set.range (fun p : ↥𝒰 × ℕ => i516_piece W 𝒰 p.1 p.2)) := by
    refine ⟨Set.eq_univ_of_forall fun x => ?_, ?_⟩
    · obtain ⟨s, i, hx⟩ := i516_exists_piece 𝒰 hcov hstar hW0 x
      exact Set.mem_sUnion.2 ⟨i516_piece W 𝒰 s i, ⟨(s, i), rfl⟩, hx⟩
    · rintro _ ⟨p, rfl⟩
      exact i516_isOpen_piece W 𝒰 p.1 p.2
  have hdisc : ∀ i : ℕ, DiscreteSet (Set.range (fun s : ↥𝒰 => i516_piece W 𝒰 s i)) := by
    intro i
    apply i516_discreteSet_range
    intro x
    obtain ⟨B, hB, hxB⟩ := i516_mem_of_cover (hcov (i + 1)) x
    refine ⟨B, ⟨(hcov (i + 1)).2 B hB, hxB⟩, ?_⟩
    rintro s₁ s₂ ⟨y₁, h₁B, hy₁⟩ ⟨y₂, h₂B, hy₂⟩
    exact i516_piece_eq hcov hstar hB hy₁ hy₂ h₁B h₂B
  refine ⟨Set.range (fun p : ↥𝒰 × ℕ => i516_piece W 𝒰 p.1 p.2), hcover, ?_, ?_⟩
  · refine ⟨fun i => Set.range (fun s : ↥𝒰 => i516_piece W 𝒰 s i), hdisc, ?_⟩
    ext V
    constructor
    · rintro ⟨⟨s, i⟩, rfl⟩
      exact Set.mem_iUnion.2 ⟨i, ⟨s, rfl⟩⟩
    · intro hV
      obtain ⟨i, hV'⟩ := Set.mem_iUnion.1 hV
      obtain ⟨s, rfl⟩ := hV'
      exact ⟨(s, i), rfl⟩
  · rintro ⟨V, hV⟩
    obtain ⟨⟨s, i⟩, rfl⟩ := hV
    exact ⟨s, fun z hz => i516_ustar_subset (hcov i) (i516_mem_piece.1 hz).1⟩

end Engelking
