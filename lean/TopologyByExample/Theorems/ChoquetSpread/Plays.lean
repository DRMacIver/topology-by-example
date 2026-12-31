/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Countable trees of strong Choquet plays

Inside an open set start with a winning strategy for the second player. From
each position permit continuations inside any member of a prescribed countable
family that meets the current reply. Every branch has a point in all its replies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ChoquetSpread

variable {X : Type*} [TopologicalSpace X]

/-- A tree of open sets in which increasing chains of unbounded length have
nonempty intersection. -/
structure Tree (X : Type*) [TopologicalSpace X] where
  /-- The region available for the next move. -/
  box : List ℕ → Set X
  /-- Every region is open. -/
  isOpen : ∀ p, IsOpen (box p)
  /-- Every region is nonempty. -/
  nonempty : ∀ p, (box p).Nonempty
  /-- Regions shrink as a play continues. -/
  shrink : ∀ {p q}, p <+: q → box q ⊆ box p
  /-- A countable branch determines a point. -/
  wins : ∀ f : ℕ → List ℕ, (∀ i j, i ≤ j → f i <+: f j) →
    (∀ i, i ≤ (f i).length) → ∃ x, ∀ i, x ∈ box (f i)

private abbrev Reply (X : Type*) :=
  (n : ℕ) → (Fin n → X × Set X) → X × Set X → Set X

private structure State (σ : Reply X) where
  n : ℕ
  p : ℕ → X × Set X
  W : Set X
  ho : IsOpen W
  hn : W.Nonempty
  play : ∀ i < n, (p i).2 ∈ 𝓝 (p i).1
  move : ∀ i, i + 1 < n → (p (i + 1)).2 ⊆ σ i (past p i) (p i)
  last : ∀ i, i + 1 = n → W ⊆ σ i (past p i) (p i)

private structure Follows {σ : Reply X} (a b : State σ) : Prop where
  step : a.n ≤ b.n
  shrink : b.W ⊆ a.W
  same : ∀ i < a.n, b.p i = a.p i
  later : ∀ i, a.n ≤ i → i < b.n → (b.p i).2 ⊆ a.W

private theorem Follows.trans {σ : Reply X} {a b c : State σ} (h : Follows a b) (h' : Follows b c) :
    Follows a c := by
  refine ⟨h.step.trans h'.step, h'.shrink.trans h.shrink,
    fun i hi ↦ (h'.same i (hi.trans_le h.step)).trans (h.same i hi), ?_⟩
  intro i hl hr
  rcases lt_or_ge i b.n with hi | hi
  · rw [h'.same _ hi]
    exact h.later i hl hi
  exact (h'.later i hi hr).trans h.shrink

private theorem State.advance {σ : Reply X} (a : State σ) (M : Set X)
    (hv : ∀ n t (p : X × Set X), p.2 ∈ 𝓝 p.1 → σ n t p ∈ 𝓝 p.1 ∧ σ n t p ⊆ p.2) :
    ∃ b : State σ, Follows a b ∧ b.n = a.n + 1 ∧
      (IsOpen M → (a.W ∩ M).Nonempty → b.W ⊆ M) := by
  obtain ⟨U, hU, hu, hs, hm⟩ : ∃ U, IsOpen U ∧ U.Nonempty ∧ U ⊆ a.W ∧
      (IsOpen M → (a.W ∩ M).Nonempty → U ⊆ M) := by
    by_cases h : IsOpen M ∧ (a.W ∩ M).Nonempty
    · exact ⟨_, a.ho.inter h.1, h.2, inter_subset_left, fun _ _ ↦ inter_subset_right⟩
    exact ⟨_, a.ho, a.hn, Subset.rfl, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩
  obtain ⟨x, hx⟩ := hu
  let p (i : ℕ) := if i = a.n then (x, U) else a.p i
  have he : p a.n = (x, U) := ite_eq_left rfl
  have hp : (p a.n).2 ∈ 𝓝 (p a.n).1 := by rw [he]; exact hU.mem_nhds hx
  have hold (i : ℕ) (hi : i < a.n) : p i = a.p i := ite_eq_right hi.ne
  have past_eq (i : ℕ) (hi : i ≤ a.n) : past p i = past a.p i :=
    funext fun j ↦ hold _ (j.isLt.trans_le hi)
  obtain ⟨hw, hwu⟩ := hv _ (past p a.n) _ hp
  have him : interior (σ a.n (past p a.n) (p a.n)) ⊆ U := by
    apply interior_subset.trans
    simpa only [he] using hwu
  refine ⟨⟨a.n + 1, p, _, isOpen_interior,
    ⟨_, mem_interior_iff_mem_nhds.mpr hw⟩, ?_, ?_, ?_⟩,
    ⟨Nat.le_succ _, him.trans hs, hold, ?_⟩, rfl, fun h k ↦ him.trans (hm h k)⟩
  · intro i hi
    rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hl
    · exact hp
    rw [hold _ hl]
    exact a.play i hl
  · intro i hi
    have hle : i + 1 ≤ a.n := Nat.le_of_lt_succ hi
    rw [past_eq i (by omega), hold i hle]
    rcases hle.eq_or_lt with heq | hl
    · rw [heq, he]
      exact hs.trans (a.last i heq)
    rw [hold _ hl]
    exact a.move i hl
  · intro i hi
    rw [Nat.succ.inj hi]
    exact interior_subset
  · intro i hi hi'
    change i < a.n + 1 at hi'
    change (p i).2 ⊆ _
    rw [show i = a.n by omega, he]
    exact hs

private theorem State.limit {σ : Reply X}
    (hw : ∀ p : ℕ → X × Set X, (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
      (∀ n, (p (n + 1)).2 ⊆ σ n (past p n) (p n)) → ∃ x, ∀ n, x ∈ (p n).2)
    (a : ℕ → State σ) (ha : ∀ i j, i ≤ j → Follows (a i) (a j))
    (hb : ∀ i, i ≤ (a i).n) : ∃ x, ∀ i, x ∈ (a i).W := by
  let p (n : ℕ) := (a (n + 1)).p n
  have hp (n j : ℕ) (hj : n < j) : (a j).p n = p n :=
    (ha (n + 1) j hj).same n ((Nat.lt_succ_self _).trans_le (hb _))
  obtain ⟨x, hx⟩ := hw p (fun n ↦
    (a (n + 1)).play n ((Nat.lt_succ_self _).trans_le (hb _))) fun n ↦ by
      have hm := (a (n + 2)).move n ((Nat.lt_succ_self _).trans_le (hb _))
      have he : past (a (n + 2)).p n = past p n :=
        funext fun i ↦ hp _ _ (by omega)
      rw [he, hp n _ (by omega)] at hm
      exact hm
  exact ⟨x, fun i ↦ (ha i ((a i).n + 1) ((hb i).trans (Nat.le_succ _))).later
    (a i).n le_rfl ((Nat.lt_succ_self _).trans_le (hb _)) (hx _)⟩

/-- Restrict the possible requests to a prescribed countable family. -/
theorem exists_tree [StronglyChoquetSpace X] {U : Set X} (ho : IsOpen U)
    (hn : U.Nonempty) {D : Set (Set X)} (hd : D.Countable) :
    ∃ T : Tree X, T.box [] = U ∧ ∀ p A, A ∈ D → IsOpen A → (T.box p ∩ A).Nonempty →
      ∃ n, T.box (p ++ [n]) ⊆ A := by
  classical
  obtain ⟨x, hx⟩ := hn
  obtain ⟨σ, hv, hw⟩ := StronglyChoquetSpace.out (X := X)
  choose step hs hl hd' using fun (a : State σ) (A : Set X) ↦ a.advance A hv
  obtain ⟨r, hr⟩ := (hd.insert U).exists_eq_range (by exact ⟨U, mem_insert _ _⟩)
  let a : State σ := ⟨0, fun _ ↦ (x, U), U, ho, ⟨x, hx⟩, by simp, by simp, by simp⟩
  let b (l : List ℕ) := l.foldl (fun s n ↦ step s (r n)) a
  have hstep (p : List ℕ) (n : ℕ) : b (p ++ [n]) = step (b p) (r n) := by
    simp [b, List.foldl_append]
  have hm (p q : List ℕ) (hp : p <+: q) : Follows (b p) (b q) := by
    obtain ⟨l, rfl⟩ := hp
    induction l using List.reverseRecOn with
    | nil =>
      simp only [List.append_nil]
      exact ⟨le_rfl, Subset.rfl, fun _ _ ↦ rfl, fun _ h k ↦ (k.not_ge h).elim⟩
    | append_singleton l n ih =>
      rw [← List.append_assoc, hstep]
      exact ih.trans (hs _ _)
  have hlen (l) : (b l).n = l.length := by
    induction l using List.reverseRecOn with
    | nil => rfl
    | append_singleton l n ih => rw [hstep, hl, ih]; simp
  refine ⟨⟨fun p ↦ (b p).W, fun p ↦ (b p).ho, fun p ↦ (b p).hn,
    fun {_ _} hp ↦ (hm _ _ hp).shrink, fun f hf hg ↦ State.limit hw (b ∘ f)
      (fun i j hij ↦ hm _ _ (hf i j hij)) (fun i ↦ by
        change i ≤ (b (f i)).n
        rw [hlen]
        exact hg i)⟩, rfl, ?_⟩
  intro p A hA hA' hne
  obtain ⟨n, rfl⟩ := show A ∈ range r by rw [← hr]; exact mem_insert_of_mem _ hA
  exact ⟨n, by change (b _).W ⊆ _; rw [hstep]; exact hd' _ _ hA' hne⟩

end TopologyByExample.ChoquetSpread
