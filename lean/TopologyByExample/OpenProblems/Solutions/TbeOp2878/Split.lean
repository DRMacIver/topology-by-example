/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Tactic.Group

/-!
# Splitting a neighbourhood by a reflection

Let `G` be a countable Hausdorff topological group with no elements of order `2`. For `x : G`
the reflection `y ↦ x y⁻¹ x` is a continuous involution of `G` whose only fixed point is `x`.
This file proves that every open set `P ∋ x` contains a clopen set `U ∋ x`, invariant under the
reflection `t`, together with an open set `D` such that `U \ {x}` is the disjoint union of `D`
and `t '' D`.

The space `G` is completely regular and countable, hence zero-dimensional, so it has a sequence
of clopen sets separating its points. For a point `y ≠ x` of `U`, let `n` be the first index at
which the clopen sets of the sequence distinguish `y` from `t y`; the set `D` consists of those
`y` lying in the `n`-th clopen set.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ResolvableSplit

/-- The data of a split of an open set `P` at `x`: a clopen set `U ∋ x` inside `P`, invariant
under the continuous involution `t` fixing `x`, and an open set `D` with
`U \ {x} = D ∪ t '' D`, the two pieces being disjoint. -/
structure IsSplit {X : Type*} [TopologicalSpace X] (P : Set X) (x : X) (t : C(X, X))
    (U D : Set X) : Prop where
  /-- `U` is clopen. -/
  isClopen_U : IsClopen U
  /-- `x ∈ U`. -/
  mem_U : x ∈ U
  /-- `U ⊆ P`. -/
  U_subset : U ⊆ P
  /-- `D` is open. -/
  isOpen_D : IsOpen D
  /-- `t` fixes `x`. -/
  t_x : t x = x
  /-- `t` is an involution. -/
  t_t : ∀ y, t (t y) = y
  /-- `U` is `t`-invariant. -/
  t_U : ∀ y ∈ U, t y ∈ U
  /-- `D ⊆ U \ {x}`. -/
  D_subset : ∀ d ∈ D, d ∈ U ∧ d ≠ x
  /-- `D` and `t '' D` are disjoint. -/
  t_D : ∀ d ∈ D, t d ∉ D
  /-- `U \ {x} ⊆ D ∪ t '' D`. -/
  cover : ∀ y ∈ U, y ≠ x → y ∈ D ∨ t y ∈ D

section Separating

variable {X : Type*} [TopologicalSpace X]

/-- A countable zero-dimensional `T₁` space has a sequence of clopen sets separating points. -/
theorem exists_clopen_separating [T1Space X] [ZeroDimensionalSpace X] [Countable X]
    [Nonempty X] :
    ∃ C : ℕ → Set X, (∀ n, IsClopen (C n)) ∧ ∀ a b, a ≠ b → ∃ n, a ∈ C n ∧ b ∉ C n := by
  classical
  have hsep : ∀ p : X × X, ∃ V : Set X, IsClopen V ∧ (p.1 ≠ p.2 → p.1 ∈ V ∧ p.2 ∉ V) := by
    intro p
    by_cases h : p.1 = p.2
    · exact ⟨univ, isClopen_univ, fun h' => (h' h).elim⟩
    · obtain ⟨V, hV, hpV, hVs⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
        (show p.1 ∈ ({p.2}ᶜ : Set X) from h) isOpen_compl_singleton
      exact ⟨V, hV, fun _ => ⟨hpV, fun h2 => hVs h2 rfl⟩⟩
  choose V hV hVsep using hsep
  obtain ⟨e, he⟩ := exists_surjective_nat (X × X)
  refine ⟨fun n => V (e n), fun n => hV _, fun a b hab => ?_⟩
  obtain ⟨n, hn⟩ := he (a, b)
  refine ⟨n, ?_⟩
  simpa [hn] using hVsep (a, b) hab

/-- Given clopen sets separating points and a continuous involution `t` without fixed points
on a `t`-invariant open set `O`, there is an open `D ⊆ O` containing exactly one point of each
pair `{y, t y}` with `y ∈ O`. -/
theorem exists_half {C : ℕ → Set X} (hC : ∀ n, IsClopen (C n))
    (hsep : ∀ a b, a ≠ b → ∃ n, a ∈ C n ∧ b ∉ C n) (t : C(X, X)) (htt : ∀ y, t (t y) = y)
    {O : Set X} (hO : IsOpen O) (htO : ∀ y ∈ O, t y ∈ O) (hfix : ∀ y ∈ O, t y ≠ y) :
    ∃ D : Set X, IsOpen D ∧ D ⊆ O ∧ ∀ y ∈ O, (y ∈ D ↔ t y ∉ D) := by
  classical
  -- `dif j y`: the `j`-th clopen set distinguishes `y` from `t y`.
  let dif : ℕ → X → Prop := fun j y => (y ∈ C j ↔ t y ∉ C j)
  have hdif_t : ∀ j y, dif j (t y) ↔ dif j y := by
    intro j y
    simp only [dif, htt]
    tauto
  have hdif_clopen : ∀ j, IsClopen {y | dif j y} := by
    intro j
    have : {y | dif j y} = (C j ∩ (t ⁻¹' C j)ᶜ) ∪ ((C j)ᶜ ∩ t ⁻¹' C j) := by
      ext y
      simp only [dif, mem_ofPred_eq, mem_union, mem_inter_iff, mem_compl_iff, mem_preimage]
      tauto
    rw [this]
    exact ((hC j).inter ((hC j).preimage t.continuous).compl).union
      ((hC j).compl.inter ((hC j).preimage t.continuous))
  have hex : ∀ y ∈ O, ∃ n, dif n y := by
    intro y hy
    obtain ⟨n, h1, h2⟩ := hsep y (t y) (hfix y hy).symm
    exact ⟨n, by simp only [dif]; tauto⟩
  -- least indices are unique
  have huniq : ∀ y k k', (∀ j < k, ¬ dif j y) → dif k y → (∀ j < k', ¬ dif j y) →
      dif k' y → k = k' := by
    intro y k k' h1 h2 h3 h4
    rcases lt_trichotomy k k' with h | h | h
    · exact (h3 k h h2).elim
    · exact h
    · exact (h1 k' h h4).elim
  let D : Set X := {y | y ∈ O ∧ ∃ k, (∀ j < k, ¬ dif j y) ∧ dif k y ∧ y ∈ C k}
  refine ⟨D, ?_, fun y hy => hy.1, ?_⟩
  · have hD : D = ⋃ k, O ∩ ((⋂ j ∈ Iio k, {y | ¬ dif j y}) ∩ ({y | dif k y} ∩ C k)) := by
      ext y
      simp [D]
    rw [hD]
    refine isOpen_iUnion fun k => hO.inter (IsOpen.inter ?_ ((hdif_clopen k).isOpen.inter
      (hC k).isOpen))
    exact (finite_Iio k).isOpen_biInter fun j _ => (hdif_clopen j).compl.isOpen
  · intro y hy
    have hty := htO y hy
    let k := Nat.find (hex y hy)
    have hk : dif k y := Nat.find_spec (hex y hy)
    have hkmin : ∀ j < k, ¬ dif j y := fun j hj => Nat.find_min (hex y hy) hj
    constructor
    · rintro ⟨-, k₁, hk₁min, hk₁, hyk₁⟩ ⟨-, k₂, hk₂min, hk₂, hyk₂⟩
      have e₁ := huniq y k₁ k hk₁min hk₁ hkmin hk
      have e₂ := huniq y k₂ k (fun j hj => (hdif_t j y).not.1 (hk₂min j hj))
        ((hdif_t k₂ y).1 hk₂) hkmin hk
      subst e₁
      rw [e₂] at hyk₂
      exact hk₁.1 hyk₁ hyk₂
    · intro hnot
      by_cases hyk : y ∈ C k
      · exact ⟨hy, k, hkmin, hk, hyk⟩
      · refine (hnot ⟨hty, k, fun j hj => (hdif_t j y).not.2 (hkmin j hj),
          (hdif_t k y).2 hk, ?_⟩).elim
        by_contra h
        exact hyk (hk.2 h)

end Separating

section Group

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The reflection `y ↦ x y⁻¹ x` of a topological group through `x`. -/
def reflection (x : G) : C(G, G) :=
  ⟨fun y => x * y⁻¹ * x, by fun_prop⟩

/-- The formula for the reflection. -/
@[simp] theorem reflection_apply (x y : G) : reflection x y = x * y⁻¹ * x := rfl

/-- The reflection is an involution. -/
theorem reflection_reflection (x y : G) : reflection x (reflection x y) = y := by
  simp [mul_assoc]

/-- The reflection through `x` fixes `x`. -/
theorem reflection_self (x : G) : reflection x x = x := by
  simp

/-- In a group without elements of order `2`, the reflection through `x` fixes only `x`. -/
theorem eq_of_reflection_eq (hG : ∀ g : G, g * g = 1 → g = 1) {x y : G}
    (h : reflection x y = y) : y = x := by
  have h' : x * y⁻¹ * x = y := h
  have h2 : x⁻¹ * y = y⁻¹ * x :=
    calc x⁻¹ * y = x⁻¹ * (x * y⁻¹ * x) := by rw [h']
      _ = y⁻¹ * x := by group
  have h1 : (x⁻¹ * y) * (x⁻¹ * y) = 1 := by
    nth_rewrite 2 [h2]
    group
  have := hG _ h1
  rw [inv_mul_eq_one] at this
  exact this.symm

/-- The split lemma: in a countable Hausdorff topological group with no elements of order `2`,
every open set `P ∋ x` has a split at `x` along the reflection through `x`. -/
theorem exists_isSplit [T2Space G] [Countable G] (hG : ∀ g : G, g * g = 1 → g = 1)
    {P : Set G} (hP : IsOpen P) {x : G} (hx : x ∈ P) :
    ∃ U D : Set G, IsSplit P x (reflection x) U D := by
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  obtain ⟨C, hC, hsep⟩ := exists_clopen_separating (X := G)
  set t := reflection x with ht_def
  have htt : ∀ y, t (t y) = y := reflection_reflection x
  have htx : t x = x := reflection_self x
  obtain ⟨B, hB, hxB, hBP⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx hP
  let U := B ∩ t ⁻¹' B
  have hU : IsClopen U := hB.inter (hB.preimage t.continuous)
  have htU : ∀ y ∈ U, t y ∈ U := fun y hy => ⟨hy.2, by simpa [htt] using hy.1⟩
  obtain ⟨D, hD, hDO, hDiff⟩ := exists_half hC hsep t htt (hU.isOpen.sdiff isClosed_singleton)
    (fun y hy => ⟨htU y hy.1, fun h => hy.2 (by
      rw [mem_singleton_iff] at h ⊢
      rw [← htt y, h, htx])⟩)
    (fun y hy h => hy.2 (eq_of_reflection_eq hG h))
  refine ⟨U, D, ⟨hU, ⟨hxB, by simpa [htx] using hxB⟩, fun y hy => hBP hy.1, hD, htx, htt, htU,
    fun d hd => ⟨(hDO hd).1, (hDO hd).2⟩, fun d hd => (hDiff d (hDO hd)).1 hd, ?_⟩⟩
  intro y hy hyx
  by_cases h : y ∈ D
  · exact Or.inl h
  · exact Or.inr (by
      by_contra h'
      exact h ((hDiff y ⟨hy, hyx⟩).2 h'))

end Group

end TopologyByExample.ResolvableSplit
