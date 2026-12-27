/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import Mathlib.Order.Prod.Lex.Basic

/-!
# The point-open game on well-ordered sets of innings

In inning `β` of the point-open game the first player picks a point of a set `A` or passes, and the
second player answers with an open set which contains the point. The first player wins if the
answers cover `A`. By a theorem of F. Galvin this game is equivalent to the game in which ONE plays
open covers and TWO picks a member of each. We prove this for well-ordered sets of innings, and we
show how strategies on many sets are played in parallel.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.PointGame

/-- The first player of the point-open game with innings in `L` can cover the set `A`. -/
@[expose] def Points (L : Type) [LinearOrder L] {X : Type} [TopologicalSpace X] (A : Set X) :
    Prop :=
  ∃ p : L → (L → Set X) → Option X,
    (∀ β W W', (∀ γ < β, W γ = W' γ) → p β W = p β W') ∧ (∀ β W, ∀ x ∈ p β W, x ∈ A) ∧
      ∀ W : L → Set X, (∀ β, IsOpen (W β) ∧ ∀ x ∈ p β W, x ∈ W β) → A ⊆ ⋃ β, W β

/-- TWO wins the game with innings in `L` in which ONE plays open covers. -/
@[expose] def TwoWins (L : Type) [LinearOrder L] (X : Type) [TopologicalSpace X] : Prop :=
  ∃ τ : ∀ i : L, ({j : L // j ≤ i} → Set (Set X)) → Set X,
    ∀ A : L → Set (Set X), (∀ i, A i ∈ Opit2Ch01To17.rothbergerGameCovers X) →
      (∀ i : L, τ i (fun j ↦ A j.val) ∈ A i) ∧
        range (fun i ↦ τ i (fun j ↦ A j.val)) ∈ Opit2Ch01To17.rothbergerGameCovers X

section Play

variable {L X : Type} [LinearOrder L] [WellFoundedLT L]

open Classical in
/-- The answers in a play in which the answer in inning `β` is `R β` applied to the pick. -/
noncomputable def play (p : L → (L → Set X) → Option X) (R : L → Option X → Set X) : L → Set X :=
  WellFoundedLT.fix fun β W ↦ R β (p β fun γ ↦ if h : γ < β then W γ h else ∅)

theorem play_eq {p : L → (L → Set X) → Option X}
    (hp : ∀ β W W', (∀ γ < β, W γ = W' γ) → p β W = p β W') (R : L → Option X → Set X) (β : L) :
    play p R β = R β (p β (play p R)) := by
  classical
  refine (WellFoundedLT.fix_eq _ _).trans (congrArg (R β) (hp β _ _ fun γ hγ ↦ ?_))
  exact dite_eq_left hγ

theorem play_congr {p : L → (L → Set X) → Option X}
    (hp : ∀ β W W', (∀ γ < β, W γ = W' γ) → p β W = p β W') {R R' : L → Option X → Set X} {β : L}
    (h : ∀ γ ≤ β, R γ = R' γ) : play p R β = play p R' β := by
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    rw [play_eq hp, play_eq hp, h β le_rfl]
    exact congrArg (R' β) (hp β _ _ fun γ hγ ↦ ih γ hγ fun δ hδ ↦ h δ (hδ.trans hγ.le))

end Play

section Transfer

variable {L X : Type} [LinearOrder L] [TopologicalSpace X] {A : Set X}

theorem Points.map {Y : Type} [TopologicalSpace Y] (h : Points L A) {φ : X → Y}
    (hφ : Continuous φ) : Points L (φ '' A) := by
  obtain ⟨p, hp, hpA, hcov⟩ := h
  refine ⟨fun β W ↦ (p β fun γ ↦ φ ⁻¹' W γ).map φ, fun β W W' hW ↦ ?_, fun β W y hy ↦ ?_,
    fun W hW ↦ ?_⟩
  · exact congrArg (Option.map φ) (hp β _ _ fun γ hγ ↦ congrArg (φ ⁻¹' ·) (hW γ hγ))
  · obtain ⟨x, hx, rfl⟩ := Option.mem_map.1 hy
    exact mem_image_of_mem φ (hpA β _ x hx)
  · rw [image_subset_iff]
    intro x hx
    have h1 := hcov (fun γ ↦ φ ⁻¹' W γ) (fun β ↦ ⟨(hW β).1.preimage hφ, fun x hx ↦
      (hW β).2 (φ x) (Option.mem_map_of_mem φ hx)⟩) hx
    simpa using h1

theorem Points.of_subtype (h : Points L (univ : Set A)) : Points L A := by
  have h1 := h.map continuous_subtypeVal
  rwa [image_univ, Subtype.range_val] at h1

theorem Points.subtype (h : Points L A) : Points L (univ : Set A) := by
  classical
  obtain ⟨p, hp, hpA, hcov⟩ := h
  have hV (W : Set A) : ∃ V : Set X, (IsOpen W → IsOpen V) ∧ Subtype.val ⁻¹' V = W := by
    by_cases hW : IsOpen W
    · obtain ⟨V, hV, h⟩ := isOpen_induced_iff.1 hW
      exact ⟨V, fun _ ↦ hV, h⟩
    · exact ⟨Subtype.val '' W, fun h ↦ (hW h).elim,
        preimage_image_eq _ Subtype.val_injective⟩
  choose V hVo hV using hV
  let T (o : Option X) : Option A := o.bind fun x ↦ if h : x ∈ A then some ⟨x, h⟩ else none
  have hT {o : Option X} {x : A} (h : x.val ∈ o) : x ∈ T o := by
    obtain rfl := Option.mem_def.1 h
    exact (dite_eq_left x.property).trans rfl
  refine ⟨fun β W ↦ T (p β fun γ ↦ V (W γ)), fun β W W' hW ↦ ?_, fun _ _ _ _ ↦ mem_univ _,
    fun W hW x _ ↦ ?_⟩
  · exact congrArg T (hp β _ _ fun γ hγ ↦ congrArg V (hW γ hγ))
  · have h1 := hcov (fun γ ↦ V (W γ)) (fun β ↦ ⟨hVo _ (hW β).1, fun y hy ↦ ?_⟩) x.property
    · obtain ⟨β, hβ⟩ := mem_iUnion.1 h1
      refine mem_iUnion.2 ⟨β, ?_⟩
      rw [← hV (W β)]
      exact hβ
    · have h2 := (hW β).2 ⟨y, hpA _ _ _ hy⟩ (hT hy)
      rwa [← hV (W β)] at h2

/-- Strategies for a family of sets are played in parallel. -/
theorem Points.iUnion {ι : Type} {K : ι → Type} [∀ n, LinearOrder (K n)] {B : ι → Set X}
    (h : ∀ n, Points (K n) (B n)) (g : (Σ n, K n) → L) (hg : Function.Injective g)
    (hmono : ∀ n, StrictMono fun a : K n ↦ g ⟨n, a⟩) : Points L (⋃ n, B n) := by
  classical
  choose p hp hpA hcov using h
  let q (s : Σ n, K n) (W : L → Set X) : Option X := p s.1 s.2 fun a ↦ W (g ⟨s.1, a⟩)
  let P (β : L) (W : L → Set X) : Option X := if h : ∃ s, g s = β then q h.choose W else none
  have hP (s W) : P (g s) W = q s W := by
    have h : ∃ s', g s' = g s := ⟨s, rfl⟩
    refine (dite_eq_left h).trans ?_
    rw [hg h.choose_spec]
  refine ⟨P, fun β W W' hW ↦ ?_, fun β W x hx ↦ ?_, fun W hW ↦ iUnion_subset fun n x hx ↦ ?_⟩
  · by_cases h : ∃ s, g s = β
    · obtain ⟨⟨n, a⟩, rfl⟩ := h
      rw [hP, hP]
      exact hp n a _ _ fun b hb ↦ hW _ (hmono n hb)
    · have h1 (W) : P β W = none := dite_eq_right h
      rw [h1, h1]
  · by_cases h : ∃ s, g s = β
    · obtain ⟨⟨n, a⟩, rfl⟩ := h
      rw [hP] at hx
      exact mem_iUnion.2 ⟨n, hpA n a _ x hx⟩
    · have h1 : P β W = none := dite_eq_right h
      rw [h1] at hx
      cases hx
  · obtain ⟨a, ha⟩ := mem_iUnion.1 (hcov n (fun a ↦ W (g ⟨n, a⟩)) (fun a ↦ ⟨(hW _).1,
      fun x hx ↦ (hW _).2 x (by rwa [hP])⟩) hx)
    exact mem_iUnion.2 ⟨_, ha⟩

theorem Points.mono {K : Type} [LinearOrder K] (h : Points K A) {f : K → L} (hf : StrictMono f) :
    Points L A := by
  have h1 := Points.iUnion (ι := Unit) (K := fun _ ↦ K) (B := fun _ ↦ A) (fun _ ↦ h)
    (fun s ↦ f s.2) (fun s t h ↦ by
      obtain ⟨⟨⟩, a⟩ := s
      obtain ⟨⟨⟩, b⟩ := t
      have h2 : a = b := hf.injective h
      rw [h2]) fun _ ↦ hf
  rwa [iUnion_const] at h1

variable [WellFoundedLT L]

theorem Points.inter_closed (h : Points L A) {C : Set X} (hC : IsClosed C) :
    Points L (A ∩ C) := by
  classical
  obtain ⟨p, hp, hpA, hcov⟩ := h
  let R (W : L → Set X) (β : L) (o : Option X) : Set X := if ∃ x ∈ o, x ∈ C then W β else Cᶜ
  let q (β : L) (W : L → Set X) : Option X := (p β (play p (R W))).filter (· ∈ C)
  refine ⟨q, fun β W W' hW ↦ ?_, fun β W x hx ↦ ?_, fun W hW ↦ ?_⟩
  · refine congrArg (Option.filter (· ∈ C)) (hp β _ _ fun γ hγ ↦ play_congr hp fun δ hδ ↦ ?_)
    funext o
    dsimp only [R]
    rw [hW δ (hδ.trans_lt hγ)]
  · obtain ⟨h1, h2⟩ := Option.mem_filter_iff.1 hx
    exact ⟨hpA β _ x h1, by simpa using h2⟩
  · rintro x ⟨hxA, hxC⟩
    have h1 := hcov (play p (R W)) (fun β ↦ ?_) hxA
    · obtain ⟨β, hβ⟩ := mem_iUnion.1 h1
      refine mem_iUnion.2 ⟨β, ?_⟩
      rw [play_eq hp] at hβ
      dsimp only [R] at hβ
      split_ifs at hβ with h2
      · exact hβ
      · exact (hβ hxC).elim
    · rw [play_eq hp]
      dsimp only [R]
      split_ifs with h2
      · obtain ⟨y, hy, hyC⟩ := h2
        refine ⟨(hW β).1, fun z hz ↦ ?_⟩
        have h3 : z = y := Option.mem_unique hz hy
        rw [h3]
        exact (hW β).2 y (Option.mem_filter_iff.2 ⟨hy, by simpa using hyC⟩)
      · exact ⟨hC.isOpen_compl, fun z hz hzC ↦ h2 ⟨z, hz, hzC⟩⟩

end Transfer

section Galvin

variable {L X : Type} [LinearOrder L] [WellFoundedLT L] [TopologicalSpace X]

theorem Points.twoWins [Nonempty X] (h : Points L (univ : Set X)) : TwoWins L X := by
  classical
  obtain ⟨p, hp, -, hcov⟩ := h
  have hpick (U : Set (Set X)) (o : Option X) : ∃ V, U ∈ Opit2Ch01To17.rothbergerGameCovers X →
      V ∈ U ∧ ∀ x ∈ o, x ∈ V := by
    by_cases hU : U ∈ Opit2Ch01To17.rothbergerGameCovers X
    · obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
      obtain ⟨V, hV, hxV⟩ := mem_sUnion.1 (hU.2.ge (mem_univ (o.getD x₀)))
      refine ⟨V, fun _ ↦ ⟨hV, fun x hx ↦ ?_⟩⟩
      rwa [Option.mem_def.1 hx] at hxV
    · exact ⟨∅, fun h ↦ (hU h).elim⟩
  choose pick hpick using hpick
  let R (A : L → Set (Set X)) (γ : L) (o : Option X) : Set X := pick (A γ) o
  refine ⟨fun i A ↦ play p (R fun j ↦ if h : j ≤ i then A ⟨j, h⟩ else ∅) i, fun A hA ↦ ?_⟩
  have h1 (i : L) : play p (R fun j ↦ if j ≤ i then A j else ∅) i = play p (R A) i :=
    play_congr hp fun γ hγ ↦ by
      funext o
      exact congrArg (fun U ↦ pick U o) (ite_eq_left hγ)
  have h2 (i : L) : play p (R A) i ∈ A i ∧ ∀ x ∈ p i (play p (R A)), x ∈ play p (R A) i := by
    have h3 := hpick (A i) (p i (play p (R A))) (hA i)
    rw [play_eq hp]
    exact h3
  have h3 (i : L) : play p (R fun j ↦ if j ≤ i then A j else ∅) i ∈ A i := by
    rw [h1]
    exact (h2 i).1
  refine ⟨h3, ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (hA i).1 _ (h3 i)
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (play p (R A)) (fun β ↦
      ⟨(hA β).1 _ (h2 β).1, (h2 β).2⟩) (mem_univ x))
    exact ⟨_, ⟨i, rfl⟩, (h1 i).ge hi⟩

theorem TwoWins.points (h : TwoWins L X) : Points L (univ : Set X) := by
  classical
  obtain ⟨τ, hτ⟩ := h
  let GC := Opit2Ch01To17.rothbergerGameCovers X
  have huniv : ({univ} : Set (Set X)) ∈ GC := ⟨by simp, by simp⟩
  let ans (i : L) (c : L → Set (Set X)) (U : Set (Set X)) : Set X :=
    τ i fun j ↦ if j.val = i then U else c j.val
  have hans {i c c' U} (h : ∀ j < i, c j = c' j) : ans i c U = ans i c' U := by
    refine congrArg (τ i) (funext fun j ↦ ?_)
    by_cases hj : j.val = i
    · rw [ite_eq_left hj, ite_eq_left hj]
    · rw [ite_eq_right hj, ite_eq_right hj, h j.val (j.property.lt_of_ne hj)]
  have hans' {i c U} (hc : ∀ j, c j ∈ GC) (hU : U ∈ GC) : ans i c U ∈ U := by
    have h := (hτ (fun j ↦ if j = i then U else c j) fun j ↦ by split_ifs; exacts [hU, hc j]).1 i
    rwa [ite_eq_left rfl] at h
  let step (W : L → Set X) (i : L) (c : L → Set (Set X)) : Set (Set X) :=
    if h : ∃ U ∈ GC, ans i c U = W i then h.choose else {univ}
  let cov (W : L → Set X) : L → Set (Set X) := WellFoundedLT.fix fun i c ↦
    step W i fun j ↦ if h : j < i then c j h else {univ}
  have hstep {W W' : L → Set X} {i c c'} (h : ∀ j < i, c j = c' j) (hW : W i = W' i) :
      step W i c = step W' i c' := by
    dsimp only [step]
    simp only [hans h, hW]
  have hcov (W i) : cov W i = step W i (cov W) := by
    refine (WellFoundedLT.fix_eq _ _).trans ?_
    refine hstep (c := fun j ↦ if h : j < i then cov W j else {univ}) (fun j hj ↦ ?_) rfl
    exact dite_eq_left hj
  have hcovc {W W' : L → Set X} {i} (h : ∀ j ≤ i, W j = W' j) : cov W i = cov W' i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      rw [hcov, hcov]
      exact hstep (fun j hj ↦ ih j hj fun k hk ↦ h k (hk.trans hj.le)) (h i le_rfl)
  have hcovG (W i) : cov W i ∈ GC := by
    rw [hcov]
    dsimp only [step]
    split_ifs with h
    · exact h.choose_spec.1
    · exact huniv
  have hex (i : L) (W : L → Set X) :
      ∃ x, ∀ V, IsOpen V → x ∈ V → ∃ U ∈ GC, ans i (cov W) U = V := by
    by_contra hcon
    push Not at hcon
    choose V hVo hxV hV using hcon
    have h1 : range V ∈ GC := ⟨by rintro _ ⟨x, rfl⟩; exact hVo x,
      eq_univ_of_forall fun x ↦ ⟨V x, mem_range_self x, hxV x⟩⟩
    obtain ⟨x, hx⟩ := hans' (i := i) (hcovG W) h1
    exact hV x _ h1 hx.symm
  let P (i : L) (W : L → Set X) (x : X) : Prop :=
    ∀ V, IsOpen V → x ∈ V → ∃ U ∈ GC, ans i (cov W) U = V
  have hP {i : L} {W W' : L → Set X} (h : ∀ j < i, W j = W' j) : P i W = P i W' := by
    funext x
    have h1 (U) : ans i (cov W) U = ans i (cov W') U :=
      hans fun j hj ↦ hcovc fun k hk ↦ h k (hk.trans_lt hj)
    dsimp only [P]
    simp only [h1]
  refine ⟨fun i W ↦ if h : ∃ x, P i W x then some h.choose else none, fun i W W' h ↦ ?_,
    fun _ _ _ _ ↦ mem_univ _, fun W hW x _ ↦ ?_⟩
  · dsimp only
    simp only [hP h]
  · have h1 (i : L) : ans i (cov W) (cov W i) = W i := by
      have h2 : ∃ x, P i W x := hex i W
      have h3 : ∃ U ∈ GC, ans i (cov W) U = W i := by
        refine h2.choose_spec (W i) (hW i).1 ((hW i).2 _ ?_)
        exact Option.mem_def.2 (dite_eq_left h2)
      have h4 : cov W i = h3.choose := (hcov W i).trans (dite_eq_left h3)
      rw [h4]
      exact h3.choose_spec.2
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_sUnion.1 ((hτ (cov W) (hcovG W)).2.2.ge (mem_univ x))
    refine mem_iUnion.2 ⟨i, ?_⟩
    rw [← h1 i]
    have h5 : (fun j : {j : L // j ≤ i} ↦ if j.val = i then cov W i else cov W j.val) =
        fun j ↦ cov W j.val := by
      funext j
      split_ifs with h
      · rw [h]
      · rfl
    change x ∈ τ i fun j ↦ if j.val = i then cov W i else cov W j.val
    rw [h5]
    exact hi

end Galvin

section Bookkeeping

variable {M X : Type} [LinearOrder M] [WellFoundedLT M]

private theorem exists_enum {S : Set X} (hS : S.Countable) :
    ∃ e : ℕ → Option X, (∀ n, ∀ x ∈ e n, x ∈ S) ∧ ∀ x ∈ S, ∃ n, e n = some x := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ none, by simp, by simp⟩
  · obtain ⟨e, rfl⟩ := hS.exists_eq_range hne
    refine ⟨fun n ↦ some (e n), fun n x hx ↦ ?_, ?_⟩
    · exact ⟨n, Option.some.inj hx⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨n, rfl⟩

/-- In a block of innings all points of a countable set can be picked which is determined during the
block. -/
theorem exists_bookkeeping (D : M ×ₗ ℕ → (M ×ₗ ℕ → Option X) → (M ×ₗ ℕ → Set X) → Set X)
    (hD : ∀ t P W, (D t P W).Countable)
    (hloc : ∀ t P P' W W', (∀ s < t, P s = P' s) → (∀ s < t, W s = W' s) → D t P W = D t P' W') :
    ∃ p : M ×ₗ ℕ → (M ×ₗ ℕ → Set X) → Option X,
      (∀ β W W', (∀ γ < β, W γ = W' γ) → p β W = p β W') ∧
      (∀ β W, ∀ x ∈ p β W, ∃ t, x ∈ D t (fun s ↦ p s W) W) ∧
      ∀ W j m, ∀ x ∈ D (toLex (j, m)) (fun s ↦ p s W) W, ∃ k, p (toLex (j, k)) W = some x := by
  classical
  have hE (S : Set X) : ∃ e : ℕ → Option X, S.Countable →
      (∀ n, ∀ x ∈ e n, x ∈ S) ∧ ∀ x ∈ S, ∃ n, e n = some x := by
    by_cases hS : S.Countable
    · obtain ⟨e, he⟩ := exists_enum hS
      exact ⟨e, fun _ ↦ he⟩
    · exact ⟨fun _ ↦ none, fun h ↦ (hS h).elim⟩
  choose e he using hE
  let time (β : M ×ₗ ℕ) : M ×ₗ ℕ := toLex ((ofLex β).1, (ofLex β).2.unpair.1)
  have htime (β) : time β ≤ β := by
    refine Prod.Lex.le_iff.2 (Or.inr ⟨rfl, Nat.unpair_left_le _⟩)
  let G (β : M ×ₗ ℕ) (P : M ×ₗ ℕ → Option X) (W : M ×ₗ ℕ → Set X) : Option X :=
    e (D (time β) P W) (ofLex β).2.unpair.2
  have hG {β P P' W W'} (h : ∀ s < β, P s = P' s) (h' : ∀ s < β, W s = W' s) :
      G β P W = G β P' W' := by
    dsimp only [G]
    rw [hloc (time β) P P' W W' (fun s hs ↦ h s (hs.trans_le (htime β)))
      fun s hs ↦ h' s (hs.trans_le (htime β))]
  let P (W : M ×ₗ ℕ → Set X) : M ×ₗ ℕ → Option X := WellFoundedLT.fix fun β Q ↦
    G β (fun γ ↦ if h : γ < β then Q γ h else none) W
  have hP (W β) : P W β = G β (P W) W :=
    (WellFoundedLT.fix_eq _ _).trans (hG (fun s hs ↦ dite_eq_left hs) fun _ _ ↦ rfl)
  refine ⟨fun β W ↦ P W β, fun β W W' h ↦ ?_, fun β W x hx ↦ ?_, fun W j m x hx ↦ ?_⟩
  · induction β using WellFoundedLT.induction with
    | ind β ih =>
      dsimp only
      rw [hP, hP]
      exact hG (fun s hs ↦ ih s hs fun γ hγ ↦ h γ (hγ.trans hs)) h
  · dsimp only at hx
    rw [hP] at hx
    exact ⟨time β, (he _ (hD _ _ _)).1 _ x hx⟩
  · obtain ⟨n, hn⟩ := (he _ (hD _ _ _)).2 x hx
    refine ⟨Nat.pair m n, ?_⟩
    dsimp only
    rw [hP]
    have h1 : time (toLex (j, Nat.pair m n)) = toLex (j, m) := by simp [time]
    dsimp only [G]
    rw [h1]
    simpa using hn

end Bookkeeping

end TopologyByExample.OpenProblems.Resolved.PointGame
