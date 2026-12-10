/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Shani.Chain

/-!
# Shani's strengthening of Moore's oscillation theorem

This is the countably tagged form of Theorem 13 of Assaf Shani,
*On Moore's partition*. Two tuples and their matrix of initial counts are fixed
before the desired tag and chain length are specified. The dependence on a column
is recorded by natural counts in the matrix, so differences between columns do
not require a sign convention.

The original single-column formalization was written by Claude (Anthropic) under
the direction of Lucas Wiman. Codex (OpenAI) adapted that proof for tuples and
wrote this file under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace
namespace TopologyByExample.OpenProblems.Solutions.Shani

variable {k l : ℕ} (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (A : Set (Tup k)) (B : Set (Tup l))

/-- The three closure properties used with the two families. -/
private def Ready (δ : Ω) : Prop :=
  Step e L A B Eq δ ∧ Step e L A B (· > ·) δ ∧ PickBelow e A δ

private theorem operation (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧ ∀ δ, IsSuccLimit δ → ClosedUnder F δ →
      (∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ') →
      Ready e L A B δ := by
  obtain ⟨F₁,hF₁,h₁⟩ := exists_step_eq e L A B he hL
  obtain ⟨F₂,hF₂,h₂⟩ := exists_step_gt e L A B he hL
  obtain ⟨F₃,hF₃,h₃⟩ := exists_pickBelow e A he
  refine ⟨F₁ ⊔ F₂ ⊔ F₃,fun ν ↦ ((hF₁ ν).union (hF₂ ν)).union (hF₃ ν),fun δ hδ hcl hcof ↦ ?_⟩
  have hcl' := (closedUnder_union.1 hcl).1
  refine ⟨h₁ δ hδ (closedUnder_union.1 hcl').1,h₂ δ hδ (closedUnder_union.1 hcl').2 ?_,
    h₃ δ (closedUnder_union.1 hcl).2⟩
  intro β hβ
  obtain ⟨δ',h1,h2,h3,h4⟩ := hcof β hβ
  exact ⟨δ',h1,h2,h3,(closedUnder_union.1 (closedUnder_union.1 h4).1).2⟩

private theorem realize (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    {δ : Ω} (hδ : IsSuccLimit δ) (hr : Ready e L A B δ) {a₀ : Tup k} {b₀ : Tup l}
    (hg : Good e L A B δ a₀ b₀) (n : ℕ) :
    ∃ a ∈ A, ∃ b : Fin (n + 1) → Tup l, (∀ m, b m ∈ B) ∧
      (∀ i m j, a i < b m j) ∧ ∃ t : Fin k → ℕ, ∀ i m j,
        osc e L (a i) (b m j) = t i + count e L δ a₀ b₀ i j + (m : ℕ) := by
  obtain ⟨a,b,hgood,hrel,hcount⟩ := chain e L A B hr.1 hr.2.1 hg
  let obs (m : Fin (n + 1)) (j : Fin l) : Set Ω := {ξ | ξ < δ ∧ e (b m j) ξ ≠ e δ ξ}
  obtain ⟨θ,hθ,hθ'⟩ := exists_gt_of_finite hδ
    (S := (⋃ m, ⋃ j, obs m j) ∪ ⋃ j, ↑(L δ (b n j)))
    ((finite_iUnion fun m : Fin (n+1) ↦
      finite_iUnion fun j ↦ he.finite_ne' ((hgood m).2.2.2.1 j)).union
      (finite_iUnion fun j ↦ (L δ (b n j)).finite_toSet))
    (by
      rintro ξ (h | h)
      · obtain ⟨m,hm⟩ := mem_iUnion.1 h
        obtain ⟨j,hj⟩ := mem_iUnion.1 hm
        exact hj.1
      · obtain ⟨j,hj⟩ := mem_iUnion.1 h
        exact hL.lt_of_mem hδ.bot_lt hj)
  obtain ⟨γ,hγ,hlim⟩ := hL.limit δ hδ θ hθ
  obtain ⟨a',ha',ha'δ,ha'eq⟩ :=
    hr.2.2 (a n) (hgood n).1 (hgood n).2.1 γ hγ θ hθ
  have hLb (m : Fin (n+1)) (j) (x) (hx : x ∈ L δ (b m j)) : x < θ :=
    hθ' x (.inr (mem_iUnion.2 ⟨j,(hrel m n (Nat.lt_succ_iff.mp m.isLt) j).1 hx⟩))
  have hb' (m : Fin (n+1)) (j) (ξ) (hlo : θ < ξ) (hhi : ξ < δ) : e (b m j) ξ = e δ ξ := by
    by_contra hne
    exact lt_asymm hlo (hθ' ξ (.inl (mem_iUnion.2 ⟨m,mem_iUnion.2 ⟨j,hhi,hne⟩⟩)))
  refine ⟨a',ha',fun m ↦ b m,fun m ↦ (hgood m).2.2.1,
    fun i m j ↦ (ha'δ i).2.trans_le ((hgood m).2.2.2.1 j),
    fun i ↦ oscList (e (a' i)) (e δ) ((L (a' i) δ).sort (· ≤ ·)),?_⟩
  intro i m j
  have ha'0 : ⊥ < a' i := bot_le.trans_lt (ha'δ i).1
  have hLa (y) (hy : y ∈ L (a' i) δ) : θ < y ∧ y < δ :=
    ⟨hlim (a' i) (ha'δ i).1 (ha'δ i).2 y hy, (hL.lt_of_mem ha'0 hy).trans (ha'δ i).2⟩
  have hsep : ∀ x ∈ L δ (b m j), ∀ y ∈ L (a' i) δ, x < y :=
    fun x hx y hy ↦ (hLb m j x hx).trans (hLa y hy).1
  have hcat : L (a' i) (b m j) = L δ (b m j) ∪ L (a' i) δ := by
    rw [hL.concat (a' i) δ _ (ha'δ i).2.le ((hgood m).2.2.2.1 j) hsep, Finset.union_comm]
  have hagm (x) (hx : x ∈ L δ (b m j)) : e (a' i) x = e (a m i) x := by
    rw [ha'eq i x (hLb m j x hx)]
    exact ((hrel m n (Nat.lt_succ_iff.mp m.isLt) j).2.2.1 i).of_mem hx
  have key : osc e L (a' i) (b m j) = count e L δ (a m) (b m) i j +
      oscList (e (a' i)) (e δ) ((L (a' i) δ).sort (· ≤ ·)) := by
    unfold osc count
    rw [hcat, sort_union_of_lt _ _ hsep, oscList_append_of_last_gt _ (fun x hx ↦ ?_),
      oscList_congr (s := e (a m i)) (t := e (b m j)) (fun x hx ↦ hagm x (by simpa using hx))
        (fun _ _ ↦ rfl),
      oscList_congr (l := (L (a' i) δ).sort (· ≤ ·)) (s := e (a' i)) (t := e δ)
        (fun _ _ ↦ rfl)
        (fun y hy ↦ hb' m j y (hLa y (by simpa using hy)).1 (hLa y (by simpa using hy)).2)]
    obtain ⟨hxL,hxmax⟩ := getLast?_sort hx
    obtain ⟨x',hx'L,hx'max,hx'gt⟩ := (hgood m).2.2.2.2 j i
    have hxx' : x = x' := le_antisymm (hx'max x hxL) (hxmax x' hx'L)
    subst hxx'
    rw [hagm x hxL]
    exact hx'gt
  rw [key,hcount (m : ℕ) i j]
  exact Nat.add_comm _ _ |>.trans (Nat.add_assoc _ _ _).symm

/-- Shani's simultaneous, countably tagged oscillation theorem. -/
theorem tagged (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (hA : ∀ δ, ∃ a ∈ A, Above δ a) (hB : ∀ δ, ∃ b ∈ B, Above δ b)
    (u : ℕ → Tup k → ℕ) (v : ℕ → Tup l → ℕ) :
    ∃ a₀ ∈ A, ∃ b₀ ∈ B, ∃ D : Fin k → Fin l → ℕ, ∀ s n : ℕ,
      ∃ a ∈ A, ∃ b : Fin (n + 1) → Tup l, (∀ m, b m ∈ B) ∧
        u s a = u s a₀ ∧ (∀ m, v s (b m) = v s b₀) ∧
        (∀ i m j, a i < b m j) ∧ ∃ t : Fin k → ℕ,
          ∀ i m j, osc e L (a i) (b m j) = t i + D i j + (m : ℕ) := by
  classical
  let U (p : Option (ℕ × ℕ × ℕ)) := A ∩ {a | ∀ q, p = some q → u q.1 a = q.2.1}
  let V (p : Option (ℕ × ℕ × ℕ)) := B ∩ {b | ∀ q, p = some q → v q.1 b = q.2.2}
  choose F hF hr using fun p ↦ operation e L (U p) (V p) he hL
  let G (ν : Ω) := ⋃ p, F p ν
  obtain ⟨δ,_,hδ,hcl,hcof⟩ := exists_closedUnder G (fun ν ↦ countable_iUnion (hF · ν)) ⊥
  have hsub (p) {γ} (h : ClosedUnder G γ) : ClosedUnder (F p) γ :=
    fun ν hν x hx ↦ h ν hν x (mem_iUnion.2 ⟨p,hx⟩)
  have ready (p) : Ready e L (U p) (V p) δ := hr p δ hδ (hsub p hcl) fun ξ hξ ↦ by
    obtain ⟨γ,h1,h2,h3,h4⟩ := hcof ξ hξ
    exact ⟨γ,h1,h2,h3,hsub p h4⟩
  obtain ⟨aa,haa,hAA⟩ := hA δ
  obtain ⟨bb,hbb,hBB⟩ := hB δ
  obtain ⟨a₀,b₀,ha₀,ha₀δ,hb₀,hb₀δ,hm⟩ :=
    base e L (U none) (V none) (ready none).2.1 (show aa ∈ U none from ⟨haa,by simp⟩) hAA
      (show bb ∈ V none from ⟨hbb,by simp⟩) hBB
  refine ⟨a₀,ha₀.1,b₀,hb₀.1,count e L δ a₀ b₀,fun s n ↦ ?_⟩
  let p := some (s,u s a₀,v s b₀)
  have hgu : a₀ ∈ U p := ⟨ha₀.1,by rintro q hq; cases Option.some.inj hq; rfl⟩
  have hgv : b₀ ∈ V p := ⟨hb₀.1,by rintro q hq; cases Option.some.inj hq; rfl⟩
  obtain ⟨a,ha,b,hb,hab,t,ht⟩ := realize e L (U p) (V p) he hL hδ (ready p)
    ⟨hgu,ha₀δ,hgv,hb₀δ,hm⟩ n
  exact ⟨a,ha.1,b,fun m ↦ (hb m).1,ha.2 _ rfl,fun m ↦ (hb m).2 _ rfl,hab,t,ht⟩

end TopologyByExample.OpenProblems.Solutions.Shani
