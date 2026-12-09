/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.DowHart

/-!
# Cylinders over countable sets in the Cantor cube `2^{ω₁}`

For a countable set `D ⊆ ω₁` and `r : ω₁ → Bool`, the *cylinder* `cyl D r` is the set of points of
the Cantor cube `ω₁ → Bool` that agree with `r` on `D`; these sets form a base of the
`G_δ`-topology of the cube. This file proves the lemma of Dow and Hart that a "big" closed set
contains such a cylinder, in the form needed for maps onto the cube: if `φ : X → (ω₁ → Bool)` is
continuous on a compact space and `Y` is big for `φ`, then `φ '' Y` contains a cylinder over a
countable set. Dow and Hart work with cylinders over initial segments of `ω₁`; allowing arbitrary
countable sets removes their bookkeeping and is all that the later arguments need.

## Main results

* `exists_disjoint_box`: a point outside a closed set has a basic neighbourhood missing it.
* `exists_cyl_subset_image`: the cylinder lemma for big sets.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726,
  lemma on BIG sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

/-- The basic open set of points agreeing with `v` on the finite set `s`. -/
def box (s : Finset OmegaOne) (v : OmegaOne → Bool) : Set (OmegaOne → Bool) :=
  {x | ∀ α ∈ s, x α = v α}

/-- The cylinder of points agreeing with `r` on `D`. -/
def cyl (D : Set OmegaOne) (r : OmegaOne → Bool) : Set (OmegaOne → Bool) :=
  {x | ∀ α ∈ D, x α = r α}

/-- `S` meets every basic open set whose support lies above some fixed `δ`. -/
def BigAbove (S : Set (OmegaOne → Bool)) : Prop :=
  ∃ δ : OmegaOne, ∀ (s : Finset OmegaOne) (v : OmegaOne → Bool), (∀ α ∈ s, δ ≤ α) →
    (S ∩ box s v).Nonempty

theorem BigAbove.mono {S T : Set (OmegaOne → Bool)} (h : BigAbove S) (hST : S ⊆ T) :
    BigAbove T := by
  obtain ⟨δ, hδ⟩ := h
  exact ⟨δ, fun s v hs ↦ (hδ s v hs).mono (inter_subset_inter_left _ hST)⟩

theorem mem_cyl_self (D : Set OmegaOne) (r : OmegaOne → Bool) : r ∈ cyl D r :=
  fun _ _ ↦ rfl

theorem mem_box_self (s : Finset OmegaOne) (v : OmegaOne → Bool) : v ∈ box s v :=
  fun _ _ ↦ rfl

/-- A countable set lies below some point of `ω₁`. -/
theorem exists_forall_lt_of_countable {D : Set OmegaOne} (hD : D.Countable) :
    ∃ δ : OmegaOne, ∀ α ∈ D, α < δ := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hD
  obtain ⟨δ, hδ⟩ := exists_gt b
  exact ⟨δ, fun α hα ↦ (hb hα).trans_lt hδ⟩

/-- A cylinder over a countable set is big. -/
theorem bigAbove_cyl {D : Set OmegaOne} (hD : D.Countable) (r : OmegaOne → Bool) :
    BigAbove (cyl D r) := by
  classical
  obtain ⟨δ, hδ⟩ := exists_forall_lt_of_countable hD
  refine ⟨δ, fun s v hs ↦ ⟨fun α ↦ if α ∈ D then r α else v α, fun α hα ↦ by simp [hα], ?_⟩⟩
  intro α hα
  have : α ∉ D := fun h ↦ absurd (hs α hα) (not_le.2 (hδ α h))
  simp [this]

/-- A point outside a closed set has a basic neighbourhood missing the set. -/
theorem exists_disjoint_box {K : Set (OmegaOne → Bool)} (hK : IsClosed K) {x : OmegaOne → Bool}
    (hx : x ∉ K) : ∃ I : Finset OmegaOne, Disjoint (box I x) K := by
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hK.isOpen_compl x hx
  refine ⟨I, Set.disjoint_left.2 fun z hz ↦ hIu fun α hα ↦ ?_⟩
  rw [hz α hα]
  exact (hu α hα).2

/-- If a cylinder is not contained in a closed set `K`, a cylinder over a larger countable set
inside it misses `K`. -/
theorem exists_cyl_disjoint {K : Set (OmegaOne → Bool)} (hK : IsClosed K) {D : Set OmegaOne}
    {r : OmegaOne → Bool} (h : ¬ cyl D r ⊆ K) :
    ∃ x ∈ cyl D r, ∃ I : Finset OmegaOne, Disjoint (cyl (D ∪ I) x) K := by
  obtain ⟨x, hxc, hxK⟩ := not_subset.1 h
  obtain ⟨I, hI⟩ := exists_disjoint_box hK hxK
  exact ⟨x, hxc, I, hI.mono_left
    (show cyl (D ∪ I) x ⊆ box I x from fun z hz α hα ↦ hz α (Or.inr hα))⟩

/-- Cylinders shrink when the set grows and the function is extended. -/
theorem cyl_subset_cyl {D D' : Set OmegaOne} {r r' : OmegaOne → Bool} (hD : D ⊆ D')
    (hr : ∀ α ∈ D, r' α = r α) : cyl D' r' ⊆ cyl D r :=
  fun _ hx α hα ↦ (hx α (hD hα)).trans (hr α hα)

/-! ## Big closed sets contain cylinders -/

section BigIsBig

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] {φ : X → OmegaOne → Bool}

/-- The cube points whose tail above `δ` is the tail of `φ y` for some `y ∈ Z`. -/
def tailImage (φ : X → OmegaOne → Bool) (δ : OmegaOne) (Z : Set X) : Set (OmegaOne → Bool) :=
  {x | ∃ y ∈ Z, ∀ γ, δ ≤ γ → φ y γ = x γ}

/-- The truncation of a point to its tail above `δ`. -/
def truncate (δ : OmegaOne) (x : OmegaOne → Bool) : OmegaOne → Bool :=
  fun γ ↦ if δ ≤ γ then x γ else false

theorem continuous_truncate (δ : OmegaOne) : Continuous (truncate δ) := by
  refine continuous_pi fun γ ↦ ?_
  simp only [truncate]
  split_ifs
  · exact continuous_apply γ
  · exact continuous_const

theorem truncate_eq_iff {δ : OmegaOne} {x y : OmegaOne → Bool} :
    truncate δ x = truncate δ y ↔ ∀ γ, δ ≤ γ → x γ = y γ := by
  constructor
  · intro h γ hγ
    have := congrFun h γ
    simpa [truncate, hγ] using this
  · intro h
    funext γ
    by_cases hγ : δ ≤ γ <;> simp [truncate, hγ, h]

theorem isClosed_tailImage (hφ : Continuous φ) (δ : OmegaOne) {Z : Set X} (hZ : IsClosed Z) :
    IsClosed (tailImage φ δ Z) := by
  have heq : tailImage φ δ Z = truncate δ ⁻¹' (truncate δ '' (φ '' Z)) := by
    ext x
    simp only [tailImage, mem_preimage, mem_image]
    constructor
    · rintro ⟨y, hy, hyx⟩
      exact ⟨φ y, ⟨y, hy, rfl⟩, truncate_eq_iff.2 hyx⟩
    · rintro ⟨_, ⟨y, hy, rfl⟩, h⟩
      exact ⟨y, hy, truncate_eq_iff.1 h⟩
  rw [heq]
  exact ((hZ.isCompact.image hφ).image (continuous_truncate δ)).isClosed.preimage
    (continuous_truncate δ)

omit [TopologicalSpace X] [CompactSpace X] in
theorem tailImage_of_tail_eq {δ : OmegaOne} {Z : Set X} {x x' : OmegaOne → Bool}
    (hx : x ∈ tailImage φ δ Z) (h : ∀ γ, δ ≤ γ → x γ = x' γ) : x' ∈ tailImage φ δ Z := by
  obtain ⟨y, hy, hyx⟩ := hx
  exact ⟨y, hy, fun γ hγ ↦ (hyx γ hγ).trans (h γ hγ)⟩

omit [TopologicalSpace X] [CompactSpace X] in
theorem tailImage_mono {δ : OmegaOne} {Z Z' : Set X} (h : Z ⊆ Z') :
    tailImage φ δ Z ⊆ tailImage φ δ Z' := by
  rintro x ⟨y, hy, hyx⟩
  exact ⟨y, h hy, hyx⟩

/-- If `Z` is closed and meets every basic set supported above `δ` (through `φ`), then every point
of the cube has the tail of some `φ y`, `y ∈ Z`. -/
theorem tailImage_eq_univ (hφ : Continuous φ) {δ : OmegaOne} {Z : Set X} (hZ : IsClosed Z)
    (hbig : ∀ (s : Finset OmegaOne) (v : OmegaOne → Bool), (∀ α ∈ s, δ ≤ α) →
      ∃ y ∈ Z, ∀ α ∈ s, φ y α = v α) :
    tailImage φ δ Z = univ := by
  classical
  refine eq_univ_of_forall fun x ↦ (isClosed_tailImage hφ δ hZ).closure_subset ?_
  rw [mem_closure_iff]
  intro o ho hxo
  obtain ⟨I, hI⟩ := exists_disjoint_box ho.isClosed_compl (not_not.2 hxo)
  obtain ⟨y, hy, hyx⟩ := hbig (I.filter (δ ≤ ·)) x (fun α hα ↦ (Finset.mem_filter.1 hα).2)
  let z : OmegaOne → Bool := fun γ ↦ if δ ≤ γ then φ y γ else x γ
  have hz : z ∈ box I x := by
    intro α hα
    by_cases h : δ ≤ α
    · simp only [z, h, ite_true]
      exact hyx α (Finset.mem_filter.2 ⟨hα, h⟩)
    · simp [z, h]
  refine ⟨z, ?_, y, hy, fun γ hγ ↦ by simp [z, hγ]⟩
  by_contra hzo
  exact Set.disjoint_left.1 hI hz hzo

/-- The splitting step of the cylinder lemma. -/
theorem exists_split_step (hφ : Continuous φ) {δ : OmegaOne} {Z : Set X} (hZ : IsClosed Z)
    (β : OmegaOne) {S : Finset OmegaOne} {w : OmegaOne → Bool} (hS : ∀ α ∈ S, δ ≤ α)
    (hSZ : box S w ⊆ tailImage φ δ Z) :
    ∃ c : Bool, ∃ S' : Finset OmegaOne, ∃ w' : OmegaOne → Bool, S ⊆ S' ∧
      (∀ α ∈ S, w' α = w α) ∧ (∀ α ∈ S', δ ≤ α) ∧
      box S' w' ⊆ tailImage φ δ (Z ∩ {y | φ y β = c}) := by
  classical
  have hcl : ∀ c : Bool, IsClosed (Z ∩ {y | φ y β = c}) := fun c ↦
    hZ.inter (isClosed_eq ((continuous_apply β).comp hφ) continuous_const)
  have hunion : tailImage φ δ Z ⊆
      tailImage φ δ (Z ∩ {y | φ y β = false}) ∪ tailImage φ δ (Z ∩ {y | φ y β = true}) := by
    rintro x ⟨y, hy, hyx⟩
    cases hb : φ y β
    · exact Or.inl ⟨y, ⟨hy, hb⟩, hyx⟩
    · exact Or.inr ⟨y, ⟨hy, hb⟩, hyx⟩
  by_cases h0 : box S w ⊆ tailImage φ δ (Z ∩ {y | φ y β = false})
  · exact ⟨false, S, w, subset_rfl, fun _ _ ↦ rfl, hS, h0⟩
  obtain ⟨x, hxS, hx0⟩ := not_subset.1 h0
  obtain ⟨I, hI⟩ := exists_disjoint_box (isClosed_tailImage hφ δ (hcl false)) hx0
  refine ⟨true, S ∪ I.filter (δ ≤ ·), x, Finset.subset_union_left, fun α hα ↦ hxS α hα,
    ?_, ?_⟩
  · intro α hα
    rcases Finset.mem_union.1 hα with h | h
    · exact hS α h
    · exact (Finset.mem_filter.1 h).2
  intro z hz
  have hzS : z ∈ box S w := fun α hα ↦ (hz α (Finset.mem_union_left _ hα)).trans (hxS α hα)
  rcases hunion (hSZ hzS) with h | h
  · exfalso
    let z' : OmegaOne → Bool := fun γ ↦ if δ ≤ γ then z γ else x γ
    have hz'I : z' ∈ box I x := by
      intro α hα
      by_cases hδ : δ ≤ α
      · simp only [z', hδ, ite_true]
        exact hz α (Finset.mem_union_right _ (Finset.mem_filter.2 ⟨hα, hδ⟩))
      · simp [z', hδ]
    exact Set.disjoint_left.1 hI hz'I (tailImage_of_tail_eq h fun γ hγ ↦ by simp [z', hγ])
  · exact h

/-- **Dow and Hart's lemma "BIG is big"**, for maps onto the cube: if `Y` is big for a continuous
`φ` on a compact space, then `φ '' Y` contains a cylinder over a countable set. -/
theorem exists_cyl_subset_image (hφ : Continuous φ) {Y : Set X} (hY : IsBig φ Y) :
    ∃ D : Set OmegaOne, D.Countable ∧ ∃ r, cyl D r ⊆ φ '' Y := by
  classical
  obtain ⟨hYc, δ, hδ⟩ := hY
  -- An enumeration of the coordinates below `δ`.
  obtain ⟨e, he⟩ : ∃ e : ℕ → OmegaOne, ∀ γ < δ, ∃ j, e j = γ := by
    rcases (Iio δ).eq_empty_or_nonempty with h | h
    · exact ⟨fun _ ↦ δ, fun γ hγ ↦ absurd (show γ ∈ Iio δ from hγ) (by simp [h])⟩
    · obtain ⟨e, he⟩ := (OmegaOne.countable_Iio δ).exists_eq_range h
      exact ⟨e, fun γ hγ ↦ by
        have : γ ∈ range e := he ▸ (show γ ∈ Iio δ from hγ)
        exact this⟩
  -- The recursion.
  let State := Set X × Finset OmegaOne × (OmegaOne → Bool)
  let Inv : State → Prop := fun st ↦ IsClosed st.1 ∧ st.1 ⊆ Y ∧ (∀ α ∈ st.2.1, δ ≤ α) ∧
    box st.2.1 st.2.2 ⊆ tailImage φ δ st.1
  have hstep : ∀ (n : ℕ) (st : State), Inv st → ∃ st' : State, Inv st' ∧ st'.1 ⊆ st.1 ∧
      (∀ y ∈ st'.1, ∀ y' ∈ st'.1, φ y (e n) = φ y' (e n)) ∧ st.2.1 ⊆ st'.2.1 ∧
      ∀ α ∈ st.2.1, st'.2.2 α = st.2.2 α := by
    rintro n ⟨Z, S, w⟩ ⟨hZ, hZY, hS, hSZ⟩
    obtain ⟨c, S', w', hSS', hww', hS', hS'Z⟩ := exists_split_step hφ hZ (e n) hS hSZ
    refine ⟨(Z ∩ {y | φ y (e n) = c}, S', w'), ⟨hZ.inter (isClosed_eq
      ((continuous_apply _).comp hφ) continuous_const), inter_subset_left.trans hZY, hS', hS'Z⟩,
      inter_subset_left, fun y hy y' hy' ↦ hy.2.trans hy'.2.symm, hSS', hww'⟩
  let st₀ : State := (Y, ∅, fun _ ↦ false)
  have hst₀ : Inv st₀ := ⟨hYc, subset_rfl, by simp [st₀], by
    rw [tailImage_eq_univ hφ hYc hδ]; exact subset_univ _⟩
  let stepFn : ℕ → State → State := fun n st ↦ if h : Inv st then (hstep n st h).choose else st
  let st : ℕ → State := fun n ↦ Nat.rec st₀ (fun n s ↦ stepFn n s) n
  have hsucc : ∀ n, st (n + 1) = stepFn n (st n) := fun _ ↦ rfl
  have hinv : ∀ n, Inv (st n) := by
    intro n
    induction n with
    | zero => exact hst₀
    | succ n ih =>
      rw [hsucc]; simp only [stepFn, dite_eq_left_of_eq_true (eq_true ih)]
      exact (hstep n _ ih).choose_spec.1
  have hrel : ∀ n, (st (n + 1)).1 ⊆ (st n).1 ∧
      (∀ y ∈ (st (n + 1)).1, ∀ y' ∈ (st (n + 1)).1, φ y (e n) = φ y' (e n)) ∧
      (st n).2.1 ⊆ (st (n + 1)).2.1 ∧ ∀ α ∈ (st n).2.1, (st (n + 1)).2.2 α = (st n).2.2 α := by
    intro n
    rw [hsucc]; simp only [stepFn, dite_eq_left_of_eq_true (eq_true (hinv n))]
    exact (hstep n _ (hinv n)).choose_spec.2
  let Z : ℕ → Set X := fun n ↦ (st n).1
  let S : ℕ → Finset OmegaOne := fun n ↦ (st n).2.1
  let w : ℕ → OmegaOne → Bool := fun n ↦ (st n).2.2
  have hZanti : Antitone Z := antitone_nat_of_succ_le fun n ↦ (hrel n).1
  have hSmono : Monotone S := monotone_nat_of_le_succ fun n ↦ (hrel n).2.2.1
  have hwstab : ∀ n m, n ≤ m → ∀ α ∈ S n, w m α = w n α := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ m hm ih => exact fun α hα ↦ ((hrel m).2.2.2 α (hSmono hm hα)).trans (ih α hα)
  -- Each `Z n` is nonempty, since its tail image contains a basic set.
  have hZne : ∀ n, (Z n).Nonempty := by
    intro n
    obtain ⟨y, hy, -⟩ := (hinv n).2.2.2 (mem_box_self _ _)
    exact ⟨y, hy⟩
  let pt : ℕ → X := fun n ↦ (hZne n).some
  -- The cylinder.
  let D : Set OmegaOne := Iio δ ∪ ⋃ n, (S n : Set OmegaOne)
  have hD : D.Countable :=
    (OmegaOne.countable_Iio δ).union (countable_iUnion fun n ↦ (S n).countable_toSet)
  let r : OmegaOne → Bool := fun γ ↦
    if h : γ < δ then φ (pt ((he γ h).choose + 1)) (e (he γ h).choose)
    else if h' : ∃ n, γ ∈ S n then w (Nat.find h') γ else false
  refine ⟨D, hD, r, fun x hx ↦ ?_⟩
  -- The point `x` agrees with each `w n` on `S n`.
  have hxS : ∀ n, x ∈ box (S n) (w n) := by
    intro n α hα
    have hαδ : ¬ α < δ := not_lt.2 ((hinv n).2.2.1 α hα)
    have hex : ∃ n, α ∈ S n := ⟨n, hα⟩
    rw [hx α (Or.inr (mem_iUnion.2 ⟨n, hα⟩))]
    have hr : r α = w (Nat.find hex) α := by simp only [r, hαδ, hex, ↓reduceDIte]
    have h1 := hwstab (Nat.find hex) (max n (Nat.find hex)) (le_max_right _ _) α
      (Nat.find_spec hex)
    have h2 := hwstab n (max n (Nat.find hex)) (le_max_left _ _) α hα
    exact hr.trans (h1.symm.trans h2)
  choose y hyZ hyx using fun n ↦ (hinv n).2.2.2 (hxS n)
  have hlim : Tendsto (fun n ↦ φ (y n)) atTop (𝓝 x) := by
    refine tendsto_pi_nhds.2 fun γ ↦ ?_
    by_cases hγ : δ ≤ γ
    · exact tendsto_const_nhds.congr fun n ↦ (hyx n γ hγ).symm
    · have hγ' : γ < δ := not_le.1 hγ
      set j := (he γ hγ').choose with hj
      have hej : e j = γ := (he γ hγ').choose_spec
      refine tendsto_const_nhds.congr' (eventually_atTop.2 ⟨j + 1, fun n hn ↦ ?_⟩)
      rw [hx γ (Or.inl hγ')]
      simp only [r, hγ', ↓reduceDIte]
      rw [← hj, ← hej]
      exact (hrel j).2.1 _ (hZne (j + 1)).some_mem _ (hZanti hn (hyZ n))
  have hcl : IsClosed (φ '' Y) := (hYc.isCompact.image hφ).isClosed
  exact hcl.mem_of_tendsto hlim (Eventually.of_forall fun n ↦
    ⟨y n, (hinv n).2.1 (hyZ n), rfl⟩)

end BigIsBig

end TopologyByExample.OpenProblems.Solutions.TbeOp1090
