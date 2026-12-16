/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Logic.Equiv.List

/-!
# Selecting from ω-covers using an ordinary winning strategy

For each history of an ordinary strategy, the intersections of the possible responses to
subcovers of an ω-cover form another ω-cover, possibly including the whole space. Select
from these to catch all sets of size at most n, and use a fresh block of innings for each
of the countably many resulting histories. Along a branch that keeps catching n prescribed
points the ordinary strategy must eventually catch the last point too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] {r : Size}

private abbrev Move (X : Type*) [TopologicalSpace X] :=
  {A : Set (Set X) // Legal .point A}

private def Large (A : Set (Set X)) : Prop := (∀ u ∈ A, IsOpen u) ∧ Covers .omega A

private def Selects (r : Size) (X : Type*) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∀ U : ℕ → Set (Set X), (∀ j, Large (U j)) →
    ∃ W : ℕ → Set (Set X), (∀ j, W j ⊆ U j ∧ r.allows (W j)) ∧
      ∀ s : Finset X, s.card ≤ n → ∃ j, ∃ u ∈ W j, ↑s ⊆ u

private theorem finiteResponse {α : Type*} {s : Set α} (h : r.allows s) : s.Finite := by
  cases r with
  | fin => exact h
  | one =>
    obtain ⟨a, rfl⟩ := h
    exact finite_singleton _

private theorem block {k : ℕ} (ih : Selects r X k)
    (F : Move X → Set (Set X)) (hf : ∀ A, F A ⊆ A.val ∧ r.allows (F A))
    (U : ℕ → Set (Set X)) (hU : ∀ j, Large (U j)) :
    ∃ (W : ℕ → Set (Set X)) (g : ℕ → Move X),
      (∀ j, W j ⊆ U j ∧ r.allows (W j)) ∧
      ∀ s : Finset X, s.card ≤ k → ∃ i j, F (g i) ⊆ W j ∧ ↑s ⊆ ⋂₀ F (g i) := by
  classical
  let B (j : ℕ) := {v | ∃ A : Move X, A.val ⊆ U j ∧ ⋂₀ F A = v}
  have hb (j : ℕ) : Large (B j) := by
    constructor
    · rintro _ ⟨A, hA, rfl⟩
      exact (finiteResponse (hf A).2).isOpen_sInter fun u hu ↦
        (hU j).1 _ (hA ((hf A).1 hu))
    intro s hs
    let V := {u ∈ U j | s ⊆ u}
    obtain ⟨a, ha, hsa⟩ := (hU j).2 s hs
    have hv : Legal .point V := by
      refine ⟨⟨a, ha, hsa⟩, fun u hu ↦ (hU j).1 u hu.1, fun h ↦ (h rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨b, hb, hsb⟩ := (hU j).2 _ (Set.Finite.insert x hs)
      exact ⟨b, ⟨hb, (subset_insert _ _).trans hsb⟩, singleton_subset_iff.mpr (hsb (by simp))⟩
    let A : Move X := ⟨V, hv⟩
    exact ⟨_, ⟨A, fun _ h ↦ h.1, rfl⟩, subset_sInter fun _ hu ↦ ((hf A).1 hu).2⟩
  obtain ⟨T, ht, hc⟩ := ih _ hb
  have pick (j : ℕ) (v : T j) : ∃ A : Move X, A.val ⊆ U j ∧ ⋂₀ F A = v.val :=
    (ht j).1 v.property
  choose a ha he using pick
  let W (j : ℕ) := ⋃ v : T j, F (a j v)
  have hfT (j : ℕ) := finiteResponse (ht j).2
  have hW (j : ℕ) : W j ⊆ U j ∧ r.allows (W j) := by
    refine ⟨iUnion_subset fun v ↦ (hf _).1.trans (ha j v), ?_⟩
    have hall := (ht j).2
    have hr (v : T j) := (hf (a j v)).2
    cases r with
    | fin =>
      have := (hfT j).to_subtype
      exact finite_iUnion fun v ↦ hr v
    | one =>
      obtain ⟨u, hu⟩ := hall
      let v : T j := ⟨u, hu.symm ▸ mem_singleton _⟩
      have eq : W j = F (a j v) := by
        refine Subset.antisymm (iUnion_subset fun w ↦ ?_) (subset_iUnion (fun z ↦ F (a j z)) v)
        have hw : w = v := Subtype.ext (show w.val ∈ ({u} : Set (Set X)) from hu ▸ w.property)
        exact hw ▸ Subset.rfl
      rw [eq]
      exact hr v
  let D := ⋃ j, range (a j)
  have hd : D.Countable := countable_iUnion fun j ↦ by
    have := (hfT j).to_subtype
    exact countable_range _
  obtain ⟨j, u, hu, -⟩ := hc ∅ (by simp)
  obtain ⟨g, hg⟩ := hd.exists_eq_range
    ⟨_, mem_iUnion.mpr ⟨j, mem_range_self (f := a j) ⟨u, hu⟩⟩⟩
  refine ⟨W, g, hW, fun s hs ↦ ?_⟩
  obtain ⟨l, w, hw, hsw⟩ := hc s hs
  let v : T l := ⟨w, hw⟩
  have hmem : a l v ∈ D := mem_iUnion.mpr ⟨l, mem_range_self v⟩
  obtain ⟨i, hi⟩ := show a l v ∈ range g from hg ▸ hmem
  exact ⟨i, l, hi.symm ▸ subset_iUnion (fun z ↦ F (a l z)) v, by rw [hi, he]; exact hsw⟩

private def node (g : List ℕ → (ℕ → Move X) → ℕ → Move X)
    (initial : ℕ → Move X) : List ℕ → ℕ → Move X
  | [] => initial
  | i :: a => Function.update (node g initial a) a.length (g a (node g initial a) i)

private def branch (next : List ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => next (branch next n) :: branch next n

private theorem along (g : List ℕ → (ℕ → Move X) → ℕ → Move X)
    (initial : ℕ → Move X) (next : List ℕ → ℕ) :
    ∃ P : ℕ → Move X, ∀ n, (branch next n).length = n ∧
      ∀ i, i ≤ n → P i = node g initial (branch next (n + 1)) i := by
  refine ⟨fun i ↦ node g initial (branch next (i + 1)) i, ?_⟩
  intro n
  induction n with
  | zero => exact ⟨rfl, fun i hi ↦ by rw [Nat.eq_zero_of_le_zero hi]⟩
  | succ n ih =>
    have hl : (branch next (n + 1)).length = n + 1 := by
      rw [branch, List.length_cons, ih.1]
    refine ⟨hl, fun i hi ↦ ?_⟩
    rcases hi.eq_or_lt with rfl | hlt
    · rfl
    rw [ih.2 i (Nat.le_of_lt_succ hlt), show branch next (n + 2) =
      next (branch next (n+1)) :: branch next (n+1) from by rw [branch], node, hl,
      Function.update_of_ne hlt.ne]

private theorem selects [Nonempty X] (h : Wins .point r .history X) (n : ℕ) : Selects r X n := by
  classical
  induction n with
  | zero =>
    intro U hU
    choose v hv _ using fun j ↦ (hU j).2 ∅ (finite_empty)
    refine ⟨fun j ↦ {v j}, fun j ↦ ⟨singleton_subset_iff.mpr (hv j), ?_⟩, fun s hs ↦ ?_⟩
    · cases r
      · exact ⟨_, rfl⟩
      · exact finite_singleton _
    · rw [Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hs)]
      exact ⟨0, _, mem_singleton _, by simp⟩
  | succ n ih =>
    intro U hU
    obtain ⟨F, agree, wins⟩ := h.out
    let e := Denumerable.eqv (List ℕ × ℕ)
    let response (a : List ℕ) (H : ℕ → Move X) (A : Move X) :=
      F (fun i ↦ (Function.update H a.length A i).val) a.length
    have valid (a : List ℕ) (H : ℕ → Move X) (A : Move X) :
        response a H A ⊆ A.val ∧ r.allows (response a H A) := by
      have hv := (wins (fun i ↦ (Function.update H a.length A i).val)
        (fun i ↦ (Function.update H a.length A i).property)).1 a.length
      exact ⟨by simpa only [Function.update_self] using hv.1, hv.2⟩
    choose W g hw catchSet using fun (a : List ℕ) (H : ℕ → Move X) ↦
      block ih _ (valid a H) (fun j ↦ U (e (a, j))) (fun j ↦ hU _)
    let initial (i : ℕ) : Move X :=
      ⟨{univ}, ⟨⟨_, mem_singleton _⟩, by simp, fun h ↦ (h rfl).elim,
        fun _ _ ↦ ⟨_, mem_singleton _, subset_univ _⟩⟩⟩
    let R (a : List ℕ) := W a (node g initial a)
    refine ⟨fun j ↦ R (e.symm j).1 (e.symm j).2, fun j ↦ ?_, fun s hs ↦ ?_⟩
    · simpa only [Prod.mk.eta, Equiv.apply_symm_apply, R] using
        hw (e.symm j).1 (node g initial (e.symm j).1) (e.symm j).2
    have hex : ∃ x : X, (s.erase x).card ≤ n := by
      by_cases he : s = ∅
      · exact ⟨Classical.arbitrary X, by simp [he]⟩
      obtain ⟨x, hx⟩ := Finset.ne_empty_iff_nonempty.mp he
      exact ⟨x, by rw [Finset.card_erase_of_mem hx]; omega⟩
    obtain ⟨x, hcard⟩ := hex
    choose next j sub hit using fun a ↦ catchSet a (node g initial a) (s.erase x) hcard
    obtain ⟨P, hp⟩ := along g initial next
    obtain ⟨u, hu, hxu⟩ := (wins (fun i ↦ (P i).val) (fun i ↦ (P i).property)).2
      {x} ⟨x, rfl⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hu
    let a := branch next m
    have hresp : u ∈ response a (node g initial a) (g a (node g initial a) (next a)) := by
      have eq := agree (fun i ↦ (P i).val)
        (fun i ↦ (node g initial (branch next (m + 1)) i).val) m
        (fun i hi ↦ congrArg Subtype.val ((hp m).2 i hi))
      rw [eq] at hm
      unfold response
      rw [show a.length = m from (hp m).1]
      simpa only [branch, node, (hp m).1, a] using hm
    refine ⟨e (a, j a), u, by simp only [Equiv.symm_apply_apply]; exact sub a hresp, ?_⟩
    intro y hy
    by_cases hxy : y = x
    · exact hxu (by simp [hxy])
    exact mem_sInter.mp (hit a (Finset.mem_erase.mpr ⟨hxy, hy⟩)) u hresp

/-- An ordinary winning strategy gives selections capturing all finite sets. -/
theorem Wins.omegaSelection (h : Wins .point r .history X) : Wins .omega r .sequence X := by
  classical
  have pick (U : ℕ → Set (Set X)) (hU : ∀ j, Legal .omega (U j)) :
      ∃ W : ℕ → Set (Set X), (∀ j, W j ⊆ U j ∧ r.allows (W j)) ∧ Covers .omega (⋃ j, W j) := by
    have : Nonempty X := by
      by_contra! he
      obtain ⟨u, hu⟩ := (hU 0).1
      have heq : u = univ := eq_univ_of_forall fun x ↦ isEmptyElim x
      exact (hU 0).2.2.1 (by simp) (heq ▸ hu)
    let e := Denumerable.eqv (ℕ × ℕ)
    choose W hw cover using fun n ↦ selects h n (fun j ↦ U (e (n, j)))
      (fun _ ↦ ⟨(hU _).2.1, (hU _).2.2.2⟩)
    refine ⟨fun j ↦ W (e.symm j).1 (e.symm j).2, fun j ↦ ?_, fun s hs ↦ ?_⟩
    · simpa only [Prod.mk.eta, Equiv.apply_symm_apply] using hw (e.symm j).1 (e.symm j).2
    change s.Finite at hs
    obtain ⟨j, u, hu, hsu⟩ := cover hs.toFinset.card hs.toFinset le_rfl
    exact ⟨u, mem_iUnion.mpr ⟨e (hs.toFinset.card, j),
      by simp only [Equiv.symm_apply_apply]; exact hu⟩,
      by simpa using hsu⟩
  choose! W hw using pick
  refine ⟨W, fun U V n he ↦ ?_, hw⟩
  exact congrArg (fun Z ↦ W Z n) (funext fun i ↦ he i trivial)

end TopologyByExample.CoverGames
