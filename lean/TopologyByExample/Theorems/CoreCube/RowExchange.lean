/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Rows

/-!
# Exchanging a row with an attached copy

An attached copy of a single row at the same site can be exchanged with
the row by a homeomorphism. Increasing the cutoff by a finite amount
preserves the tail condition for both kinds of neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]
  {r : A.Index} {g : Option ℕ → Space A S T}

private theorem exists_exchange {X Y : Type} {p q : X → Y} (hp : Injective p)
    (hq : Injective q) (hd : ∀ i j, p i ≠ q j) :
    ∃ f : Y → Y, (∀ i, f (p i) = q i) ∧ (∀ i, f (q i) = p i) ∧
      ∀ y, y ∉ range p → y ∉ range q → f y = y := by
  classical
  let f (y : Y) := if h : y ∈ range p then q h.choose
    else if k : y ∈ range q then p k.choose else y
  refine ⟨f, fun i ↦ ?_, fun i ↦ ?_, fun y h k ↦ ?_⟩
  · have h : p i ∈ range p := mem_range_self i
    rw [show f (p i) = q h.choose from dite_eq_left h, hp h.choose_spec]
  · have h : q i ∉ range p := fun ⟨j, hj⟩ ↦ hd _ _ hj
    have k : q i ∈ range q := mem_range_self i
    simp only [f, dite_eq_right h, dite_eq_left k, hq k.choose_spec]
  · simp only [f, dite_eq_right h, dite_eq_right k]

private theorem exchange_trace {X : Type} [TopologicalSpace X] {i : X → Space A S T}
    (hi : Continuous i) (hd : ∀ x, i x ∉ range (row r)) (hc : IsClosed (range g))
    (ho : ∀ U : Set (Option ℕ), (∀ j k, Below (A.code r) j k → k ∈ U → j ∈ U) →
      IsOpen (i ⁻¹' (g '' U)))
    {f : Space A S T → Space A S T} (hg : ∀ j, f (g j) = row r j)
    (hf : ∀ y, y ∉ range (row r) → y ∉ range g → f y = y)
    {V : Set (Space A S T)} (hv : IsOpen V) : IsOpen (i ⁻¹' (f ⁻¹' V)) := by
  have he : i ⁻¹' (f ⁻¹' V) =
      i ⁻¹' (V \ range g) ∪ i ⁻¹' (g '' (row r ⁻¹' V)) := by
    ext x
    constructor
    · intro hx
      change f (i x) ∈ V at hx
      by_cases hm : i x ∈ range g
      · obtain ⟨j, hj⟩ := hm
        rw [← hj, hg] at hx
        exact Or.inr ⟨j, hx, hj⟩
      · rw [hf _ (hd x) hm] at hx
        exact Or.inl ⟨hx, hm⟩
    · rintro (⟨hx, hm⟩ | ⟨j, hj, he⟩) <;> change f (i x) ∈ V
      · rwa [hf _ (hd x) hm]
      · rw [← he, hg]
        exact hj
  rw [he]
  exact ((hv.sdiff hc).preimage hi).union (ho _ ((open_iff.mp hv).lower r))

/-- A closed copy at the specified foot, with open lower sets in the
two attachment traces, can be exchanged with the indicated row. -/
theorem exists_row_exchange (r : A.Index) (hg : Injective g)
    (hb : ∀ b, base b ∉ range g) (hr : ∀ s j, row s j ∉ range g)
    (hc : IsClosed (range g)) (hp : ∀ i, foot (g i) = r.1.val)
    (hs : ∀ i j, Below (A.code r) i j → g i ⤳ g j)
    (ho : ∀ U : Set (Option ℕ), (∀ i j, Below (A.code r) i j → j ∈ U → i ∈ U) →
      IsOpen (left ⁻¹' (g '' U)) ∧ IsOpen (right ⁻¹' (g '' U))) :
    ∃ e : Space A S T ≃ₜ Space A S T, Involutive e ∧
      (∀ i, e (row r i) = g i) ∧ (∀ i, e (g i) = row r i) ∧
      ∀ y, y ∉ range (row r) → y ∉ range g → e y = y := by
  have hi : Injective (row r : Option ℕ → Space A S T) := fun _ _ h ↦ (row.inj h).2
  obtain ⟨f, hf, hk, h⟩ := exists_exchange hi hg (fun i j he ↦ hr _ _ ⟨j, he.symm⟩)
  have hff : Involutive f := by
    intro x
    by_cases hx : x ∈ range (row r)
    · obtain ⟨i, rfl⟩ := hx
      rw [hf, hk]
    by_cases hy : x ∈ range g
    · obtain ⟨i, rfl⟩ := hy
      rw [hk, hf]
    rw [h x hx hy, h x hx hy]
  have hbase (b : A.B) : f (base b) = base b := h _ (by simp) (hb b)
  have hrow (s : A.Index) (hn : s ≠ r) (i : Option ℕ) : f (row s i) = row s i :=
    h _ (fun ⟨_, he⟩ ↦ hn (row.inj he).1.symm) (hr s i)
  have hfoot (x : Space A S T) : foot (f x) = foot x := by
    by_cases hx : x ∈ range (row r)
    · obtain ⟨i, rfl⟩ := hx
      rw [hf]
      exact hp i
    by_cases hy : x ∈ range g
    · obtain ⟨i, rfl⟩ := hy
      rw [hk]
      exact (hp i).symm
    rw [h x hx hy]
  have hf' : Continuous f := by
    refine continuous_def.mpr fun V hv ↦ ?_
    have op := open_iff.mp hv
    refine open_iff.mpr ⟨?_, exchange_trace continuous_left (by simp) hc
      (fun U hu ↦ (ho U hu).1) hk h hv, exchange_trace continuous_right (by simp) hc
      (fun U hu ↦ (ho U hu).2) hk h hv, ?_, ?_, ?_⟩
    · rw [← preimage_comp, show f ∘ base = base from funext hbase]
      exact op.trace
    · intro x hx
      change f (base (foot x)) ∈ V
      rw [hbase, ← hfoot x]
      exact op.site _ hx
    · intro s i j hij hj
      change f (row s j) ∈ V at hj
      change f (row s i) ∈ V
      by_cases he : s = r
      · subst s
        rw [hf] at hj ⊢
        exact (hs i j hij).mem_open hv hj
      rw [hrow s he] at hj ⊢
      exact op.lower _ _ _ hij hj
    · intro b hx
      change f (base b) ∈ V at hx
      rw [hbase] at hx
      obtain ⟨W, hw, hm, n, hn⟩ := op.tails b hx
      refine ⟨W, hw, hm, max n (r.2 + 1), fun d hd h₁ h₂ j hj i ↦ ?_⟩
      have hne : (d, j) ≠ r := fun he ↦
        (Nat.ne_of_gt (le_of_max_le_right hj)) (congrArg Prod.snd he)
      change f (row (d, j) i) ∈ V
      rw [hrow _ hne]
      exact hn d hd h₁ h₂ j (le_of_max_le_left hj) i
  exact ⟨⟨⟨f, f, hff, hff⟩, hf', hf'⟩, hff, hf, hk, h⟩

end TopologyByExample.CoreCube.Space
