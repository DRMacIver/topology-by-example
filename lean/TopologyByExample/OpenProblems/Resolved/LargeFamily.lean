/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargePoly
public import TopologyByExample.OpenProblems.Resolved.LargeGuess

/-!
# A ladder family constructed from guesses

Let a ladder η(α) and a sequence c(α) of codes be given for every index α. A code consists of two
polynomials p and q and of a sign. We construct a ladder family by recursion: if the
polynomials of the codes c(α, n) describe pairwise disjoint functions fₙ and nonempty sets Uₙ on
which all these functions vanish, then the member with index α is the sum of the
products of fₙ with a coordinate function over n ∈ M, where the set M is chosen in such a way that
the union of the sets Uₙ for n ∈ M and the union for n ∉ M are not separated by the family.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set unitInterval

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

/-- A code: a polynomial for a function, a polynomial for an open set, and a sign. -/
abbrev Code (Ω : Type) : Type :=
  MvPolynomial (Ω × Bool) ℝ × MvPolynomial (Ω × Bool) ℝ × Bool

variable {Ω : Type} [LinearOrder Ω] {η : Ω → ℕ → Ω} {c : Ω → ℕ → Code Ω}
  {g g' : Ω → (Ω → I) → ℝ} {α β : Ω}

/-- The function with a given code. -/
noncomputable def bump (g : Ω → (Ω → I) → ℝ) (c : Code Ω) (x : Ω → I) : ℝ := cut (val g c.1 x)

/-- The codes with the ladder η describe disjoint functions and sets on which these vanish. -/
structure Cond (g : Ω → (Ω → I) → ℝ) (α : Ω) (η : ℕ → Ω) (c : ℕ → Code Ω) : Prop where
  ladder : Ladder α η
  bound : ∃ β < α, ∀ n, Within (Iio β) (c n).1.vars
  disj : ∀ n m, n ≠ m → ∀ x, bump g (c n) x = 0 ∨ bump g (c m) x = 0
  within : ∀ n, Within (Iio α) (c n).2.1.vars
  nonempty : ∀ n, (Pos g (c n).2.1).Nonempty
  zero : ∀ n m, ∀ x ∈ Pos g (c n).2.1, bump g (c m) x = 0

/-- The member with index α is built from the codes and the set M. -/
structure Built (g : Ω → (Ω → I) → ℝ) (α : Ω) (η : ℕ → Ω) (c : ℕ → Code Ω) (M : Set ℕ) :
    Prop where
  value : ∀ n ∈ M, ∀ x, bump g (c n) x ≠ 0 → g α x = bump g (c n) x * dir (c n).2.2 (x (η n))
  zero : ∀ x, (∀ n ∈ M, bump g (c n) x = 0) → g α x = 0

/-- The two unions of open sets which are not to be separated. -/
def Part (g : Ω → (Ω → I) → ℝ) (c : ℕ → Code Ω) (M : Set ℕ) : Set (Ω → I) :=
  ⋃ n ∈ M, Pos g (c n).2.1

omit [LinearOrder Ω] in
theorem val_eq {B : Set Ω} (h : ∀ b ∈ B, g b = g' b) {p : MvPolynomial (Ω × Bool) ℝ}
    (hp : Within B p.vars) : val g p = val g' p :=
  funext fun _ => val_congr fun i hi => congrFun (fam_congr (h i.1 (hp i hi))) _

theorem Cond.bump_eq {η : ℕ → Ω} {c : ℕ → Code Ω} (hc : Cond g α η c) (h : ∀ b < α, g b = g' b)
    (n : ℕ) : bump g (c n) = bump g' (c n) := by
  obtain ⟨β, hβ, h1⟩ := hc.bound
  unfold bump
  rw [val_eq (B := Iio α) h ((h1 n).mono (Iio_subset_Iio hβ.le))]

theorem Cond.pos_eq {η : ℕ → Ω} {c : ℕ → Code Ω} (hc : Cond g α η c) (h : ∀ b < α, g b = g' b)
    (n : ℕ) : Pos g (c n).2.1 = Pos g' (c n).2.1 := by
  unfold Pos
  rw [val_eq (B := Iio α) h (hc.within n)]

theorem Cond.congr {η : ℕ → Ω} {c : ℕ → Code Ω} (hc : Cond g α η c) (h : ∀ b < α, g b = g' b) :
    Cond g' α η c where
  ladder := hc.ladder
  bound := hc.bound
  disj n m hnm x := by
    rw [← hc.bump_eq h, ← hc.bump_eq h]
    exact hc.disj n m hnm x
  within := hc.within
  nonempty n := hc.pos_eq h n ▸ hc.nonempty n
  zero n m x hx := by
    rw [← hc.bump_eq h]
    exact hc.zero n m x (hc.pos_eq h n ▸ hx)

theorem Rung.congr {f : ℕ → (Ω → I) → ℝ} {η : ℕ → Ω} {ν : ℕ → Bool} {M : Set ℕ}
    (hr : Rung g α f η ν M β) (h : ∀ b ≤ α, g b = g' b) : Rung g' α f η ν M β where
  lt := hr.lt
  ladder := hr.ladder
  nonneg := hr.nonneg
  le_one := hr.le_one
  disj := hr.disj
  ucont n := (hr.ucont n).congr fun b hb => h b (lt_trans hb hr.lt).le
  dep := hr.dep
  value n hn x hx := h α le_rfl ▸ hr.value n hn x hx
  zero x hx := h α le_rfl ▸ hr.zero x hx

theorem Cond.rung (hg : LadderFam η g') (h : ∀ b < α, g' b = g b) {c : ℕ → Code Ω}
    (hc : Cond g' α (η α) c) {M : Set ℕ}
    (h1 : ∀ n ∈ M, ∀ x, bump g' (c n) x ≠ 0 →
      g α x = bump g' (c n) x * dir (c n).2.2 (x (η α n)))
    (h2 : ∀ x, (∀ n ∈ M, bump g' (c n) x = 0) → g α x = 0) :
    ∃ f ν M β, Rung g α f (η α) ν M β := by
  obtain ⟨β, hβ, h3⟩ := hc.bound
  exact ⟨fun n => bump g' (c n), fun n => (c n).2.2, M, β, {
    lt := hβ
    ladder := hc.ladder
    nonneg := fun n x => cut_nonneg _
    le_one := fun n x => cut_le_one _
    disj := hc.disj
    ucont := fun n => (uCont_val hg.fam_mem_Icc (h3 n)).cut.congr fun b hb => h b (lt_trans hb hβ)
    dep := fun n x y hxy => congrArg cut (dependsOn_val (hg.dep_Iio β) (h3 n) hxy)
    value := h1
    zero := h2 }⟩

section

variable [WellFoundedLT Ω]

/-- There is a suitable set M and a suitable function for the next member of the family. -/
theorem Cond.exists_built (hg : LadderFam η g) {c : ℕ → Code Ω} (hc : Cond g α (η α) c) :
    ∃ (y : (Ω → I) → ℝ) (M : Set ℕ), Near g univ (Part g c M) (Part g c Mᶜ) ∧
      (∀ n ∈ M, ∀ x, bump g (c n) x ≠ 0 → y x = bump g (c n) x * dir (c n).2.2 (x (η α n))) ∧
      ∀ x, (∀ n ∈ M, bump g (c n) x = 0) → y x = 0 := by
  classical
  obtain ⟨M, hM⟩ := hg.exists_near (U := fun n => Pos g (c n).2.1) hc.nonempty fun n => by
    obtain ⟨B, h1, h2, h3⟩ := exists_dep_countable hg.exists_countable
      (C := ((c n).2.1.vars.image Prod.fst : Finset Ω)) (Finset.countable_toSet _)
    exact ⟨B, h1, setDep_pos h3 fun i hi => h2 (Finset.mem_coe.mpr (Finset.mem_image_of_mem _ hi))⟩
  refine ⟨fun x => if h : ∃ n ∈ M, bump g (c n) x ≠ 0 then
    bump g (c h.choose) x * dir (c h.choose).2.2 (x (η α h.choose)) else 0, M, hM, ?_, ?_⟩
  · intro n hn x hx
    have h1 : ∃ n ∈ M, bump g (c n) x ≠ 0 := ⟨n, hn, hx⟩
    have h2 : h1.choose = n := by
      by_contra h
      exact (hc.disj _ _ h x).elim h1.choose_spec.2 hx
    simp only [dite_eq_left h1]
    rw [h2]
  · intro x hx
    refine dite_eq_right ?_
    push Not
    exact hx

omit [WellFoundedLT Ω] in
theorem LadderFam.tower_Iic (hg : LadderFam η g) (α : Ω) : Tower η g fun _ => Iic α := by
  refine ⟨fun _ _ _ => subset_rfl, fun _ => hg.dep_Iic α, fun _ γ hγ hinf => ?_⟩
  by_contra hαγ
  obtain ⟨m, hm⟩ := hγ.cofinal α (not_le.mp hαγ)
  refine hinf ((finite_Iio m).subset fun n hn => ?_)
  by_contra hnm
  exact absurd (hm.trans_le (hγ.strictMono.monotone (not_lt.mp hnm))) (not_lt.mpr hn)

/-- Two sets which are near with respect to the members before α and on which the member with
index α vanishes have near slices at every value of the coordinate with index α. -/
theorem LadderFam.near_slice (hg : LadderFam η g) {P Q : Set (Ω → I)} (hP : SetDep (Iio α) P)
    (hQ : SetDep (Iio α) Q) (hP0 : ∀ x ∈ P, g α x = 0) (hQ0 : ∀ x ∈ Q, g α x = 0)
    (h : Near g (Iio α) P Q) (t : I) : Near g univ (P ∩ {x | x α = t}) (Q ∩ {x | x α = t}) := by
  classical
  have hdep {P : Set (Ω → I)} (hP : SetDep (Iio α) P) : SetDep (Iic α) (P ∩ {x | x α = t}) :=
    fun x y hxy hx => ⟨hP x y (fun b hb => hxy b (le_of_lt hb)) hx.1,
      (hxy α self_mem_Iic).symm.trans hx.2⟩
  refine hg.near (hg.tower_Iic α) (hdep hP) (hdep hQ) ?_
  rw [iUnion_const]
  intro H hH ε hε
  obtain ⟨x, hx, y, hy, hxy⟩ := h (H.filter fun i => i.1 < α)
    (fun i hi => (Finset.mem_filter.mp hi).2) ε hε
  have hup (z : Ω → I) (b : Ω) (hb : b ∈ Iio α) : z b = Function.update z α t b :=
    (Function.update_of_ne (ne_of_lt hb) _ _).symm
  have hx' := hP x _ (hup x) hx
  have hy' := hQ y _ (hup y) hy
  refine ⟨_, ⟨hx', Function.update_self _ _ _⟩, _, ⟨hy', Function.update_self _ _ _⟩,
    fun i hi => ?_⟩
  rcases (hH i hi).lt_or_eq with h1 | h1
  · rw [← hg.dep_Iio α i h1 (hup x), ← hg.dep_Iio α i h1 (hup y)]
    exact hxy i (Finset.mem_filter.mpr ⟨hi, h1⟩)
  · obtain ⟨b, u⟩ := i
    obtain rfl : b = α := h1
    cases u
    · change |g b _ - g b _| < ε
      rwa [hP0 _ hx', hQ0 _ hy', sub_self, abs_zero]
    · change |((Function.update x b t b : I) : ℝ) - (Function.update y b t b : I)| < ε
      rwa [Function.update_self, Function.update_self, sub_self, abs_zero]

omit [LinearOrder Ω] [WellFoundedLT Ω] in
theorem Near.mono {A : Set Ω} {P P' Q Q' : Set (Ω → I)} (h : Near g A P Q) (hP : P ⊆ P')
    (hQ : Q ⊆ Q') : Near g A P' Q' := fun H hH ε hε =>
  let ⟨x, hx, y, hy, hxy⟩ := h H hH ε hε
  ⟨x, hP hx, y, hQ hy, hxy⟩

/-- If the open sets are near with respect to the previous members, then they are near. -/
theorem Cond.near (hg : LadderFam η g) {c : ℕ → Code Ω} (hc : Cond g α (η α) c) {M : Set ℕ}
    (hM : Built g α (η α) c M) (h : Near g (Iio α) (Part g c M) (Part g c Mᶜ)) :
    Near g univ (Part g c M) (Part g c Mᶜ) := by
  have hdep (N : Set ℕ) : SetDep (Iio α) (Part g c N) :=
    setDep_biUnion fun n _ => setDep_pos (hg.dep_Iio α) (hc.within n)
  have hzero (N : Set ℕ) (x : Ω → I) (hx : x ∈ Part g c N) : g α x = 0 := by
    simp only [Part, mem_iUnion] at hx
    obtain ⟨n, _, hx⟩ := hx
    exact hM.zero x fun m _ => hc.zero n m x hx
  exact (hg.near_slice (hdep M) (hdep Mᶜ) (hzero M) (hzero Mᶜ) h 0).mono inter_subset_left
    inter_subset_left

/-- The construction of the family: at every index at which the codes satisfy the conditions, the
member is built from the codes and does not separate the two unions of open sets. -/
theorem exists_family (η : Ω → ℕ → Ω) (c : Ω → ℕ → Code Ω) :
    ∃ g : Ω → (Ω → I) → ℝ, LadderFam η g ∧ ∀ α, Cond g α (η α) (c α) →
      ∃ M, Built g α (η α) (c α) M ∧ Near g univ (Part g (c α) M) (Part g (c α) Mᶜ) := by
  classical
  let below (α : Ω) (f : ∀ β, β < α → (Ω → I) → ℝ) (β : Ω) : (Ω → I) → ℝ :=
    if h : β < α then f β h else fun _ => 0
  let R (α : Ω) (f : ∀ β, β < α → (Ω → I) → ℝ) (y : (Ω → I) → ℝ) : Prop :=
    LadderFam η (below α f) → (¬ Cond (below α f) α (η α) (c α) → ∀ x, y x = 0) ∧
      (Cond (below α f) α (η α) (c α) → ∃ M : Set ℕ,
        Near (below α f) univ (Part (below α f) (c α) M) (Part (below α f) (c α) Mᶜ) ∧
        (∀ n ∈ M, ∀ x, bump (below α f) (c α n) x ≠ 0 →
          y x = bump (below α f) (c α n) x * dir (c α n).2.2 (x (η α n))) ∧
        ∀ x, (∀ n ∈ M, bump (below α f) (c α n) x = 0) → y x = 0)
  obtain ⟨g, hg⟩ := exists_rec (r := ((· < ·) : Ω → Ω → Prop)) wellFounded_lt R fun α f => by
    by_cases h1 : LadderFam η (below α f)
    · by_cases h2 : Cond (below α f) α (η α) (c α)
      · obtain ⟨y, M, h3⟩ := h2.exists_built h1
        exact ⟨y, fun _ => ⟨fun h => (h h2).elim, fun _ => ⟨M, h3⟩⟩⟩
      · exact ⟨fun _ => 0, fun _ => ⟨fun _ _ => rfl, fun h => (h2 h).elim⟩⟩
    · exact ⟨fun _ => 0, fun h => (h1 h).elim⟩
  let g' (α : Ω) := below α fun β _ => g β
  have hg' (α β : Ω) (h : β < α) : g' α β = g β := dite_eq_left h
  have hg0 (α β : Ω) (h : ¬ β < α) : g' α β = fun _ => 0 := dite_eq_right h
  have hbuilt (α : Ω) {M : Set ℕ} (hc : Cond (g' α) α (η α) (c α))
      (h1 : ∀ n ∈ M, ∀ x, bump (g' α) (c α n) x ≠ 0 →
        g α x = bump (g' α) (c α n) x * dir (c α n).2.2 (x (η α n)))
      (h2 : ∀ x, (∀ n ∈ M, bump (g' α) (c α n) x = 0) → g α x = 0) :
      Built g α (η α) (c α) M := by
    refine ⟨fun n hn x hx => ?_, fun x hx => h2 x fun n hn => ?_⟩
    · rw [← hc.bump_eq (hg' α)] at hx ⊢
      exact h1 n hn x hx
    · rw [hc.bump_eq (hg' α)]
      exact hx n hn
  have key (α : Ω) : LadderFam η (g' α) ∧
      ((∀ x, g α x = 0) ∨ ∃ f ν M β, Rung g α f (η α) ν M β) := by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have h1 : LadderFam η (g' α) := by
        intro β
        by_cases hβ : β < α
        · rcases (ih β hβ).2 with h | ⟨f, ν, M, γ, h⟩
          · exact .inl fun x => by rw [hg' α β hβ, h]
          · exact .inr ⟨f, ν, M, γ, h.congr fun b hb => (hg' α b (hb.trans_lt hβ)).symm⟩
        · exact .inl fun x => by rw [hg0 α β hβ]
      refine ⟨h1, ?_⟩
      by_cases h2 : Cond (g' α) α (η α) (c α)
      · obtain ⟨M, _, h3, h4⟩ := (hg α h1).2 h2
        exact .inr (h2.rung h1 (hg' α) h3 h4)
      · exact .inl ((hg α h1).1 h2)
  have hfam : LadderFam η g := fun α => (key α).2
  refine ⟨g, hfam, fun α hc => ?_⟩
  have hc' : Cond (g' α) α (η α) (c α) := hc.congr fun b hb => (hg' α b hb).symm
  obtain ⟨M, h2, h3, h4⟩ := (hg α (key α).1).2 hc'
  have h5 := hbuilt α hc' h3 h4
  refine ⟨M, h5, hc.near hfam h5 ?_⟩
  have hpart (N : Set ℕ) : Part (g' α) (c α) N = Part g (c α) N := by
    unfold Part
    simp only [hc'.pos_eq (hg' α)]
  intro H hH ε hε
  obtain ⟨x, hx, y, hy, hxy⟩ := h2 H (fun _ _ => mem_univ _) ε hε
  refine ⟨x, hpart M ▸ hx, y, hpart Mᶜ ▸ hy, fun i hi => ?_⟩
  rw [← fam_congr (hg' α i.1 (hH i hi))]
  exact hxy i hi

end

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
