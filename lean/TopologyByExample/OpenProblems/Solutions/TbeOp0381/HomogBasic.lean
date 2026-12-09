/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Spec
public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Complete
public import Mathlib.Data.Nat.Nth
public import Mathlib.Order.Zorn

/-!
# Homogeneous columns: definitions and general lemmas

Fix choice data `D` and models `Mo` for Balogh's reflection argument. The set `Mo.R` consists of
the binary stages of the small model used by some neighbourhood at a column of `Mo.A`. A column
`γ` is *homogeneous* at a binary stage `ξ` if all the points of the column lie on the same side
of `ξ`, and two columns *agree* at `ξ` if their points of equal height lie on the same side.
`Mo.Θ γ` is the least stage of `Mo.R` at which `γ` is not homogeneous (`⊤` if there is none).
A column is *good* if it lies above `Mo.A` and its control pair has set of columns `Mo.A`.

We also record the reflection property of `Models` as a predicate `Models.IsRefl`, stable under
passing to subsequences, a pigeonhole lemma for subsequences, and an abstract form of the
transfinite construction (`exists_eq_top_of_extend`): a strict order on a nonempty type along
which a function into `R ∪ {⊤}`, `R` countable, strictly increases, and in which every element
off `⊤` has a successor and every increasing sequence an upper bound, reaches `⊤`. (This
replaces the recursion along countable ordinals by Zorn's lemma.)

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.ScreenableDowker

section general

variable {C I : Type}

/-- Taking traces is idempotent. -/
theorem trace_trace (A : Set C) (r : Request C) : trace A (trace A r) = trace A r := by
  classical
  cases r with
  | pair S₀ S₁ => simp [trace]
  | seq n S =>
    simp only [trace]
    congr 1
    funext ρ
    split_ifs <;> simp

/-- The side of a point at a stage serving `(S₀, S₁)`. -/
theorem Frame.side_iff_of_req (F : Frame C I) {ξ : I} {S₀ S₁ : Set (C × ℕ)}
    (h : F.req ξ = .pair S₀ S₁) (x : C × ℕ) : F.side ξ x ↔ x ∈ F.pairPiece ξ S₀ S₁ := by
  simp only [Frame.side, h]

/-- The column `γ` is homogeneous at the stage `ξ`: all its points lie on the same side. -/
def Frame.Hom (F : Frame C I) (ξ : I) (γ : C) : Prop :=
  ∀ k k', F.side ξ (γ, k) ↔ F.side ξ (γ, k')

/-- The columns `γ` and `γ'` agree at the stage `ξ`: points of equal height lie on the same
side. -/
def Frame.Agree (F : Frame C I) (ξ : I) (γ γ' : C) : Prop :=
  ∀ k, F.side ξ (γ, k) ↔ F.side ξ (γ', k)

/-- Agreement at a stage is transitive. -/
theorem Frame.Agree.trans {F : Frame C I} {ξ : I} {a b c : C} (h₁ : F.Agree ξ a b)
    (h₂ : F.Agree ξ b c) : F.Agree ξ a c := fun k ↦ (h₁ k).trans (h₂ k)

variable [LinearOrder C] [WellFoundedLT C]

/-- At a binary stage, `y` lies in the piece of `x` iff `x` and `y` lie on the same side. -/
theorem Frame.mem_piece_iff_side (F : Frame C I) {ξ : I} (h : F.IsPair ξ) (x y : C × ℕ) :
    y ∈ F.piece ξ x ↔ (F.side ξ y ↔ F.side ξ x) := by
  obtain ⟨S₀, S₁, hr⟩ := h
  simp only [Frame.piece, Frame.side, hr]
  by_cases hx : x ∈ F.pairPiece ξ S₀ S₁
  · simp [hx]
  · simp only [hx, ite_false, iff_false]
    rfl

/-- At a binary stage, points on the same side have the same index. -/
theorem Frame.index_eq_of_side_iff (F : Frame C I) {ξ : I} (h : F.IsPair ξ) {x y : C × ℕ}
    (hxy : F.side ξ x ↔ F.side ξ y) : F.index ξ x = F.index ξ y := by
  obtain ⟨S₀, S₁, hr⟩ := h
  simp only [Frame.side, hr] at hxy
  simp only [Frame.index, hr]
  rw [show (x ∈ F.pairPiece ξ S₀ S₁) = (y ∈ F.pairPiece ξ S₀ S₁) from propext hxy]

end general

/-- **Pigeonhole for subsequences.** For every property of natural numbers there is a strictly
increasing sequence above `k₀` along which the property is constant. -/
theorem exists_strictMono_iff (P : ℕ → Prop) (k₀ : ℕ) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ (∀ n, k₀ ≤ φ n) ∧ ∀ m n, (P (φ m) ↔ P (φ n)) := by
  classical
  have key : ∀ Q : ℕ → Prop, {n | k₀ ≤ n ∧ Q n}.Infinite →
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, k₀ ≤ φ n ∧ Q (φ n) := by
    intro Q hQ
    exact ⟨Nat.nth (fun n ↦ k₀ ≤ n ∧ Q n), Nat.nth_strictMono hQ,
      fun n ↦ Nat.nth_mem_of_infinite hQ n⟩
  by_cases h : {n | k₀ ≤ n ∧ P n}.Infinite
  · obtain ⟨φ, hφ, h⟩ := key P h
    exact ⟨φ, hφ, fun n ↦ (h n).1, fun m n ↦ iff_of_true (h m).2 (h n).2⟩
  · have h' : {n | k₀ ≤ n ∧ ¬ P n}.Infinite := by
      have hI : (Ici k₀).Infinite := Set.Ici_infinite k₀
      have hsub : Ici k₀ ⊆ {n | k₀ ≤ n ∧ P n} ∪ {n | k₀ ≤ n ∧ ¬ P n} := by
        intro n hn
        by_cases hp : P n
        · exact Or.inl ⟨hn, hp⟩
        · exact Or.inr ⟨hn, hp⟩
      have := hI.mono hsub
      rw [Set.infinite_union] at this
      exact this.resolve_left h
    obtain ⟨φ, hφ, h⟩ := key (fun n ↦ ¬ P n) h'
    exact ⟨φ, hφ, fun n ↦ (h n).1, fun m n ↦ iff_of_false (h m).2 (h n).2⟩

/-- **Abstract form of the transfinite construction.** Let `r` be a transitive relation on a
nonempty type along which `θ` strictly increases, `θ` taking values in `R ∪ {⊤}` for a countable
set `R`. If every element with `θ ≠ ⊤` has an `r`-successor and every `r`-increasing sequence
has an `r`-upper bound, some element has `θ = ⊤`. -/
theorem exists_eq_top_of_extend {X I : Type*} [Nonempty X] [LinearOrder I] (r : X → X → Prop)
    (htrans : ∀ {a b c}, r a b → r b c → r a c) (θ : X → WithTop I)
    (hθ : ∀ {a b}, r a b → θ a < θ b) (R : Set I) (hR : R.Countable)
    (hθR : ∀ a, θ a ≠ ⊤ → ∃ ξ ∈ R, θ a = ξ) (hsucc : ∀ a, θ a ≠ ⊤ → ∃ b, r a b)
    (hlim : ∀ s : ℕ → X, (∀ n, r (s n) (s (n + 1))) → ∃ b, ∀ n, r (s n) b) :
    ∃ a, θ a = ⊤ := by
  classical
  by_contra hno
  push Not at hno
  have hirr : ∀ a, ¬ r a a := fun a h ↦ lt_irrefl _ (hθ h)
  let le : X → X → Prop := fun a b ↦ r a b ∨ a = b
  have hle_trans : ∀ {a b c}, le a b → le b c → le a c := by
    rintro a b c (hab | rfl) (hbc | rfl)
    · exact Or.inl (htrans hab hbc)
    · exact Or.inl hab
    · exact Or.inl hbc
    · exact Or.inr rfl
  have hchain : ∀ c, IsChain le c → ∃ ub, ∀ a ∈ c, le a ub := by
    intro c hc
    rcases c.eq_empty_or_nonempty with hce | hne
    · exact ⟨Classical.arbitrary X, fun a ha ↦ by simp [hce] at ha⟩
    -- two distinct elements of the chain are related
    have hrel : ∀ a ∈ c, ∀ b ∈ c, a ≠ b → r a b ∨ r b a := by
      intro a ha b hb hab
      rcases hc ha hb hab with h | h
      · exact Or.inl (h.resolve_right hab)
      · exact Or.inr (h.resolve_right (Ne.symm hab))
    have hcount : c.Countable := by
      choose g hgR hg using hθR
      refine MapsTo.countable_of_injOn (f := fun a ↦ θ a) (t := ((↑) : I → WithTop I) '' R)
        (fun a _ ↦ ⟨g a (hno a), hgR a (hno a), (hg a (hno a)).symm⟩) ?_ (hR.image _)
      intro a ha b hb hab
      by_contra hne
      rcases hrel a ha b hb hne with h | h
      · exact (hθ h).ne hab
      · exact (hθ h).ne hab.symm
    by_cases hmax : ∃ m ∈ c, ∀ a ∈ c, le a m
    · obtain ⟨m, -, hm⟩ := hmax
      exact ⟨m, hm⟩
    push Not at hmax
    have hup : ∀ m ∈ c, ∃ a ∈ c, r m a := by
      intro m hm
      obtain ⟨a, ha, hnot⟩ := hmax m hm
      have hne : a ≠ m := fun h ↦ hnot (Or.inr h)
      rcases hrel a ha m hm hne with h | h
      · exact absurd (Or.inl h) hnot
      · exact ⟨a, ha, h⟩
    have step : ∀ a ∈ c, ∀ b ∈ c, ∃ u ∈ c, r a u ∧ r b u := by
      intro a ha b hb
      by_cases hab : a = b
      · subst hab
        obtain ⟨u, hu, h⟩ := hup a ha
        exact ⟨u, hu, h, h⟩
      · rcases hrel a ha b hb hab with h | h
        · obtain ⟨u, hu, h'⟩ := hup b hb
          exact ⟨u, hu, htrans h h', h'⟩
        · obtain ⟨u, hu, h'⟩ := hup a ha
          exact ⟨u, hu, h', htrans h h'⟩
    obtain ⟨e, he⟩ := hcount.exists_eq_range hne
    have hec : ∀ n, e n ∈ c := fun n ↦ he ▸ mem_range_self n
    choose u hu hu₁ hu₂ using step
    let x : ℕ → c := fun n ↦ Nat.rec ⟨e 0, hec 0⟩
      (fun n (y : c) ↦ ⟨u y.val y.prop (e (n + 1)) (hec (n + 1)),
        hu y.val y.prop (e (n + 1)) (hec (n + 1))⟩) n
    have hx0 : (x 0).val = e 0 := rfl
    have hxs : ∀ n, r (x n).val (x (n + 1)).val := fun n ↦ hu₁ _ _ _ _
    have hes : ∀ n, r (e (n + 1)) (x (n + 1)).val := fun n ↦ hu₂ _ _ _ _
    obtain ⟨b, hb⟩ := hlim (fun n ↦ (x n).val) hxs
    refine ⟨b, fun a ha ↦ ?_⟩
    rw [he] at ha
    obtain ⟨n, rfl⟩ := ha
    cases n with
    | zero => exact Or.inl (hx0 ▸ hb 0)
    | succ n => exact Or.inl (htrans (hes n) (hb (n + 1)))
  obtain ⟨m, hm⟩ := exists_maximal_of_chains_bounded hchain hle_trans
  obtain ⟨b, hb⟩ := hsucc m (hno m)
  rcases hm b (Or.inl hb) with h | h
  · exact hirr m (htrans hb h)
  · rw [h] at hb
    exact hirr m hb

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]
variable {req : I → Request C} {ctrl : C → Ctrl C} {G : ℕ → Set (C × ℕ)}

namespace Models

variable {D : ChoiceData req ctrl G} (Mo : Models D)

/-- The binary stages of the small model used by a chosen neighbourhood at a column of `A`. -/
def R : Set I :=
  {ξ | ξ ∈ Mo.MI ∧ (baloghFrame req ctrl).IsPair ξ ∧ ∃ γ ∈ Mo.A, ∃ k', ξ ∈ D.t (γ, k')}

/-- The set `R` is countable. -/
theorem countable_R : Mo.R.Countable := Mo.countable_MI.mono fun _ h ↦ h.1

/-- A good column lies above `A` and its control pair has set of columns `A`. -/
def Good (γ : C) : Prop := (ctrl γ).A = Mo.A ∧ ∀ α ∈ Mo.A, α < γ

open Classical in
/-- The least stage of `R` at which `γ` is not homogeneous, or `⊤` if there is none. -/
def Θ (γ : C) : WithTop I :=
  if h : {ξ | ξ ∈ Mo.R ∧ ¬ (baloghFrame req ctrl).Hom ξ γ}.Nonempty then
    ((wellFounded_lt.min {ξ | ξ ∈ Mo.R ∧ ¬ (baloghFrame req ctrl).Hom ξ γ} h : I) : WithTop I)
  else ⊤

/-- A column is homogeneous at the stages of `R` below `Θ γ`. -/
theorem hom_of_lt_Θ {γ : C} {ξ : I} (hξ : ξ ∈ Mo.R) (hlt : (ξ : WithTop I) < Mo.Θ γ) :
    (baloghFrame req ctrl).Hom ξ γ := by
  classical
  by_contra hn
  have h : {ξ | ξ ∈ Mo.R ∧ ¬ (baloghFrame req ctrl).Hom ξ γ}.Nonempty := ⟨ξ, hξ, hn⟩
  unfold Θ at hlt
  simp only [h, dite_true] at hlt
  exact wellFounded_lt.not_lt_min {ξ | ξ ∈ Mo.R ∧ ¬ (baloghFrame req ctrl).Hom ξ γ}
    (x := ξ) ⟨hξ, hn⟩ (WithTop.coe_lt_coe.1 hlt)

/-- If `Θ γ ≠ ⊤`, it is a stage of `R` at which `γ` is not homogeneous. -/
theorem Θ_mem {γ : C} (h : Mo.Θ γ ≠ ⊤) :
    ∃ ξ : I, Mo.Θ γ = ξ ∧ ξ ∈ Mo.R ∧ ¬ (baloghFrame req ctrl).Hom ξ γ := by
  classical
  unfold Θ at h ⊢
  split_ifs at h ⊢ with h'
  · exact ⟨_, rfl, wellFounded_lt.min_mem _ h'⟩
  · exact absurd rfl h

/-- If `Θ γ = ⊤`, the column `γ` is homogeneous at every stage of `R`. -/
theorem hom_of_Θ_eq_top {γ : C} (h : Mo.Θ γ = ⊤) {ξ : I} (hξ : ξ ∈ Mo.R) :
    (baloghFrame req ctrl).Hom ξ γ :=
  Mo.hom_of_lt_Θ hξ (h ▸ WithTop.coe_lt_top ξ)

/-- If `γ` is homogeneous at all stages of `R` below `b`, then `b ≤ Θ γ`. -/
theorem le_Θ {γ : C} {b : WithTop I}
    (h : ∀ ξ ∈ Mo.R, (ξ : WithTop I) < b → (baloghFrame req ctrl).Hom ξ γ) : b ≤ Mo.Θ γ := by
  by_contra hlt
  push Not at hlt
  obtain ⟨ξ, hξ, hR, hn⟩ := Mo.Θ_mem (ne_top_of_lt hlt)
  exact hn (h ξ hR (hξ ▸ hlt))

/-- If `γ` is homogeneous at all stages of `R` up to `θ`, then `θ < Θ γ`. -/
theorem lt_Θ {γ : C} {θ : I}
    (h : ∀ ξ ∈ Mo.R, ξ ≤ θ → (baloghFrame req ctrl).Hom ξ γ) : (θ : WithTop I) < Mo.Θ γ := by
  by_contra hle
  push Not at hle
  obtain ⟨ξ, hξ, hR, hn⟩ := Mo.Θ_mem (ne_top_of_le_ne_top WithTop.coe_ne_top hle)
  exact hn (h ξ hR (WithTop.coe_le_coe.1 (hξ ▸ hle)))

/-- The reflection property of `Models` (Balogh's Lemma 4.2) for given sequences. -/
structure IsRefl (β α : ℕ → C) (k : ℕ → ℕ) : Prop where
  /-- The reflected columns lie in `A`. -/
  mem : ∀ n, α n ∈ Mo.A
  /-- The heights increase strictly. -/
  mono : StrictMono k
  /-- The binary stages of the small model used at `(β n, k n)` and `(α n, k n)` agree. -/
  t_iff : ∀ n ξ, ξ ∈ Mo.MI → (baloghFrame req ctrl).IsPair ξ →
    (ξ ∈ D.t (β n, k n) ↔ ξ ∈ D.t (α n, k n))
  /-- At these stages the two points lie on the same side. -/
  side_iff : ∀ n ξ, ξ ∈ Mo.MI → (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (β n, k n) →
    ((baloghFrame req ctrl).side ξ (α n, k n) ↔ (baloghFrame req ctrl).side ξ (β n, k n))
  /-- Binary stages used at two different terms lie in the small model. -/
  shared : ∀ m n, m ≠ n → ∀ ξ, (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (α m, k m) →
    ξ ∈ D.t (α n, k n) → ξ ∈ Mo.MI
  /-- Family stages used at a term have height below the later heights. -/
  height : ∀ m n, m < n → ∀ ξ ∈ D.t (α m, k m), (baloghFrame req ctrl).height ξ < k n

/-- Every sequence of columns above `A` has a reflection into `A`. -/
theorem exists_isRefl (β : ℕ → C) (hβ : ∀ n, ∀ γ ∈ Mo.A, γ < β n) :
    ∃ α k, Mo.IsRefl β α k := by
  obtain ⟨α, k, h₁, h₂, h₃, h₄, h₅, h₆⟩ := Mo.reflect β hβ
  exact ⟨α, k, h₁, h₂, h₃, h₄, h₅, h₆⟩

variable {Mo}

/-- Reflections pass to subsequences. -/
theorem IsRefl.comp {β α : ℕ → C} {k : ℕ → ℕ} (h : Mo.IsRefl β α k) {φ : ℕ → ℕ}
    (hφ : StrictMono φ) : Mo.IsRefl (β ∘ φ) (α ∘ φ) (k ∘ φ) where
  mem n := h.mem (φ n)
  mono := h.mono.comp hφ
  t_iff n := h.t_iff (φ n)
  side_iff n := h.side_iff (φ n)
  shared m n hmn := h.shared (φ m) (φ n) (hφ.injective.ne hmn)
  height m n hmn := h.height (φ m) (φ n) (hφ hmn)

end Models

end TopologyByExample.ScreenableDowker
