/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Shani.Reflection

/-!
# Oscillation along a chain of tuples

The columnwise count is the single-column argument in Lucas Wiman's
`MooreLSpace.Oscillation`. The simultaneous extension lemmas allow one sequence
of tuple witnesses to work for every column.

The original single-column formalization was written by Claude (Anthropic) under
the direction of Lucas Wiman. Codex (OpenAI) adapted that proof for tuples and
wrote this file under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace
namespace TopologyByExample.OpenProblems.Solutions.Shani

variable {k l : ℕ} (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (A : Set (Tup k)) (B : Set (Tup l))

/-- At the top of each current trace the right function is strictly smaller. -/
def Good (δ : Ω) (a : Tup k) (b : Tup l) : Prop :=
  a ∈ A ∧ Above δ a ∧ b ∈ B ∧ Above δ b ∧ ∀ j i, ∃ x ∈ L δ (b j),
    (∀ y ∈ L δ (b j), y ≤ x) ∧ e (b j) x < e (a i) x

/-- Oscillation in the portion of the trace below the reflection ordinal. -/
noncomputable def count (δ : Ω) (a : Tup k) (b : Tup l) (i : Fin k) (j : Fin l) : ℕ :=
  oscList (e (a i)) (e (b j)) ((L δ (b j)).sort (· ≤ ·))

/-- An initial stage with suitable terminal inequalities. -/
theorem base {δ : Ω} (hGt : Step e L A B (· > ·) δ)
    {a₀ : Tup k} (ha : a₀ ∈ A) (haa : Above δ a₀) {b₀ : Tup l} (hb : b₀ ∈ B)
    (hbb : Above δ b₀) : ∃ a b, Good e L A B δ a b := by
  obtain ⟨a',ha',haa',b',hb',hbb',P,hP,h⟩ := hGt a₀ ha haa b₀ hb hbb
  refine ⟨a',b',ha',haa',hb',hbb',fun j ↦ ?_⟩
  obtain ⟨_,_,hsep,ht,hgt⟩ := h j
  exact exists_max_of_gt e L hP hsep ht hgt

/-- Two synchronized extensions raise every one of the counts by one. -/
theorem advance {δ : Ω} (hEq : Step e L A B Eq δ) (hGt : Step e L A B (· > ·) δ)
    {a : Tup k} {b : Tup l} (h : Good e L A B δ a b) :
    ∃ a' b', Good e L A B δ a' b' ∧
      (∀ j, ChainRel e L δ a (b j) a' (b' j)) ∧
      ∀ i j, count e L δ a' b' i j = count e L δ a b i j + 1 := by
  obtain ⟨ha,haa,hb,hbb,hmax⟩ := h
  obtain ⟨a₁,ha₁,haa₁,b₁,hb₁,hbb₁,L₁,hL₁ne,E⟩ := hEq a ha haa b hb hbb
  obtain ⟨a₂,ha₂,haa₂,b₂,hb₂,hbb₂,L₂,hL₂ne,G⟩ := hGt a₁ ha₁ haa₁ b₁ hb₁ hbb₁
  have col (j : Fin l) : ChainRel e L δ a (b j) a₂ (b₂ j) ∧
      ∀ i, count e L δ a₂ b₂ i j = count e L δ a b i j + 1 := by
    obtain ⟨hag₁,hbg₁,hsep₁,hcat₁,heq₁⟩ := E j
    obtain ⟨hag₂,hbg₂,hsep₂,hcat₂,hgt₂⟩ := G j
    unfold count
    have hsub₁ : L δ (b j) ⊆ L δ (b₁ j) := hcat₁ ▸ Finset.subset_union_left
    have hsub₂ : L δ (b₁ j) ⊆ L δ (b₂ j) := hcat₂ ▸ Finset.subset_union_left
    have hagA : ∀ i, AgreeUpTo e L δ (b j) (a i) (a₂ i) :=
      fun i ↦ (hag₁ i).trans ((hag₂ i).mono hsub₁)
    have hagB : AgreeUpTo e L δ (b j) (b j) (b₂ j) := hbg₁.trans (hbg₂.mono hsub₁)
    have hL₁sub : L₁ ⊆ L δ (b₁ j) := hcat₁ ▸ Finset.subset_union_right
    have hL₁eq : ∀ i, ∀ x ∈ L₁, e (a₂ i) x = e (b₂ j) x := fun i x hx ↦ by
      rw [(hag₂ i).of_mem (hL₁sub hx), hbg₂.of_mem (hL₁sub hx), heq₁ x hx i]
    refine ⟨⟨hsub₁.trans hsub₂, fun x hx y hy ↦ ?_, hagA, hagB⟩, fun i ↦ ?_⟩
    · obtain ⟨hy, hyn⟩ := Finset.mem_sdiff.1 hy
      rw [hcat₂, hcat₁] at hy
      rcases Finset.mem_union.1 hy with hy | hy
      · rcases Finset.mem_union.1 hy with hy | hy
        · exact absurd hy hyn
        · exact hsep₁ x hx y hy
      · exact hsep₂ x (hsub₁ hx) y hy
    have hs₂ : ∀ x ∈ L δ (b j) ∪ L₁, ∀ y ∈ L₂, x < y := hcat₁ ▸ hsep₂
    rw [hcat₂, hcat₁, sort_union_of_lt _ _ hs₂, sort_union_of_lt _ _ hsep₁]
    obtain ⟨y₂, r₂, hr₂⟩ := List.exists_cons_of_ne_nil (sort_ne_nil hL₂ne)
    cases hx₁ : (L₁.sort (· ≤ ·)).getLast? with
    | none => exact absurd (List.getLast?_eq_none_iff.1 hx₁) (sort_ne_nil hL₁ne)
    | some x₁ =>
    have hx₁L : x₁ ∈ L₁ := by simpa using List.mem_of_getLast? hx₁
    have hy₂L : y₂ ∈ L₂ := by
      rw [← Finset.mem_sort (· ≤ ·), hr₂]
      exact List.mem_cons_self
    rw [hr₂, oscList_append_of_last_le r₂ (x := x₁) (by simp [hx₁]) (hL₁eq i x₁ hx₁L).le
        (hgt₂ y₂ hy₂L i),
      oscList_eq_zero_of_lt (l := y₂ :: r₂) (fun x hx ↦ hgt₂ x
        (by rw [← hr₂] at hx; simpa using hx) i),
      oscList_append_of_last_gt _ (fun x hx ↦ ?_),
      oscList_eq_zero_of_le (l := L₁.sort (· ≤ ·)) (fun x hx ↦ (hL₁eq i x (by simpa using hx)).le),
      oscList_congr (s := e (a i)) (t := e (b j)) (fun x hx ↦ (hagA i).of_mem (by simpa using hx))
        (fun x hx ↦ hagB.of_mem (by simpa using hx))]
    obtain ⟨hxL, hxmax⟩ := getLast?_sort hx
    obtain ⟨x', hx'L, hx'max, hx'gt⟩ := hmax j i
    have hxx' : x = x' := le_antisymm (hx'max x hxL) (hxmax x' hx'L)
    subst hxx'
    rw [(hagA i).of_mem hxL, hagB.of_mem hxL]
    exact hx'gt
  refine ⟨a₂,b₂,⟨ha₂,haa₂,hb₂,hbb₂,fun j ↦ ?_⟩,fun j ↦ (col j).1,fun i j ↦ (col j).2 i⟩
  obtain ⟨_,_,hsep,ht,hgt⟩ := G j
  exact exists_max_of_gt e L hL₂ne hsep ht hgt

/-- Iterate from the prescribed good pair, preserving its initial count matrix. -/
theorem chain {δ : Ω} (hEq : Step e L A B Eq δ) (hGt : Step e L A B (· > ·) δ)
    {a₀ : Tup k} {b₀ : Tup l} (hg : Good e L A B δ a₀ b₀) :
    ∃ (a : ℕ → Tup k) (b : ℕ → Tup l),
      (∀ m, Good e L A B δ (a m) (b m)) ∧
      (∀ m n, m ≤ n → ∀ j, ChainRel e L δ (a m) (b m j) (a n) (b n j)) ∧
      ∀ m i j, count e L δ (a m) (b m) i j = count e L δ a₀ b₀ i j + m := by
  classical
  let W := {p : Tup k × Tup l // Good e L A B δ p.1 p.2}
  have hs (p : W) : ∃ q : W, (∀ j, ChainRel e L δ p.val.1 (p.val.2 j) q.val.1 (q.val.2 j)) ∧
      ∀ i j, count e L δ q.val.1 q.val.2 i j = count e L δ p.val.1 p.val.2 i j + 1 := by
    obtain ⟨a,b,h,h',h''⟩ := advance e L A B hEq hGt p.property
    exact ⟨⟨(a,b),h⟩,h',h''⟩
  choose f hf using hs
  let seq (m : ℕ) : W := f^[m] ⟨(a₀,b₀),hg⟩
  have hsucc (m : ℕ) : seq (m + 1) = f (seq m) := Function.iterate_succ_apply' f m _
  refine ⟨fun m ↦ (seq m).val.1,fun m ↦ (seq m).val.2,fun m ↦ (seq m).property,?_,?_⟩
  · intro m n h j
    change ChainRel e L δ (seq m).val.1 ((seq m).val.2 j) (seq n).val.1 ((seq n).val.2 j)
    induction n,h using Nat.le_induction with
    | base => exact chainRel_refl e L δ _ _
    | succ n _ ih => rw [hsucc]; exact ih.trans e L ((hf (seq n)).1 j)
  · intro m i j
    change count e L δ (seq m).val.1 (seq m).val.2 i j = _
    induction m with
    | zero => rfl
    | succ n ih => rw [hsucc,(hf (seq n)).2 i j,ih]; omega

end TopologyByExample.OpenProblems.Solutions.Shani
