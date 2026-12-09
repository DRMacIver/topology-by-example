/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# TBE-OP-0808: finite intervals in the lattice of topologies

Problem TBE-OP-0808 (`PearlTopologyProceedings1.PearlNewClassicWatsonFiniteLatticeIntervalTop`)
asks whether every finite lattice is order-isomorphic to an interval `[t₁, t₂]` in the lattice
`TopologicalSpace X` of all topologies on some set `X` (Watson's Problem 4 in Pearl 2003,
*Topology Proceedings*, p. 103). The answer is no, in ZFC.

This problem was resolved in the negative by J. Reinhold, *Finite intervals in the lattice of
topologies*, Applied Categorical Structures 8 (2000), 367–376, who showed that the 5-element
modular non-distributive diamond lattice `M₃` cannot be realized as an interval in the lattice of
topologies on any set. The proof formalized here is a self-contained direct argument for `M₃`,
not claimed as new.

## The proof

Assume `M₃` is order-isomorphic to an interval `[τ₁, τ₀]` in `TopologicalSpace X` (in Mathlib's
order where finer topologies are smaller, so `τ₀` is coarsest, `τ₁` is finest, and `τₐ, τ_b, τ_c`
are three distinct immediate extensions of `τ₀` with pairwise suprema `τ₀` and pairwise infima
`τ₁`).

1. Every immediate extension `τ < τ₀` equals the simple extension `τ₀(U) = {O₁ ∪ (O₂ ∩ U)}` for
   any `U ∈ τ \ τ₀`, and determines a canonical nonempty `τ₀`-indistinguishable boundary set
   `B(τ) = U \ int_{τ₀}(U)` independent of `U`.
2. Expressing `U_c ∈ τ₁ = τₐ ⊓ τ_b` as a union of basic sets `W, W ∩ Uₐ, W ∩ U_b, W ∩ Uₐ ∩ U_b`
   (`W ∈ τ₀`) yields a 3-way trichotomy at every `x ∈ B_c`, which forces `Bₐ ∩ B_b ∩ B_c ≠ ∅`
   and then `Bₐ = B_b = B_c =: B`.
3. With `Bₐ = B_b = B_c = B`, the third case produces `W_c ∈ τ₀` with `B ⊆ W_c` and
   `W_c ∩ Oₐ ∩ O_b ⊆ O_c`. Meanwhile `W_{bc} = O_b ∪ O_c ∪ B ∈ τ_b ⊔ τ_c = τ₀` and similarly
   `W_{ca} ∈ τ₀`, so `V := W_c ∩ W_{bc} ∩ W_{ca} ∈ τ₀` satisfies `B ⊆ V ⊆ U_c`, forcing
   `U_c = O_c ∪ V ∈ τ₀`, a contradiction.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0808

/-- The 5-element modular non-distributive diamond lattice `M₃ = {⊥, a, b, c, ⊤}`. -/
private inductive M3 : Type
  | bot | a | b | c | top
  deriving DecidableEq

private def m3ToFin : M3 → Fin 5
  | .bot => 0
  | .a => 1
  | .b => 2
  | .c => 3
  | .top => 4

private lemma m3ToFin_injective : Function.Injective m3ToFin := by
  intro x y h
  cases x <;> cases y <;> simp [m3ToFin] at h <;> rfl

private instance : Finite M3 := Finite.of_injective m3ToFin m3ToFin_injective

private def m3Le : M3 → M3 → Bool
  | .bot, _ => true
  | _, .top => true
  | .a, .a => true
  | .b, .b => true
  | .c, .c => true
  | _, _ => false

private def m3Sup : M3 → M3 → M3
  | .bot, x => x
  | x, .bot => x
  | .top, _ => .top
  | _, .top => .top
  | .a, .a => .a
  | .b, .b => .b
  | .c, .c => .c
  | _, _ => .top

private def m3Inf : M3 → M3 → M3
  | .top, x => x
  | x, .top => x
  | .bot, _ => .bot
  | _, .bot => .bot
  | .a, .a => .a
  | .b, .b => .b
  | .c, .c => .c
  | _, _ => .bot

private instance : Lattice M3 where
  le x y := m3Le x y = true
  le_refl x := by cases x <;> rfl
  le_trans x y z hxy hyz := by cases x <;> cases y <;> cases z <;> simp [m3Le] at hxy hyz ⊢
  le_antisymm x y hxy hyx := by cases x <;> cases y <;> simp [m3Le] at hxy hyx ⊢
  sup := m3Sup
  le_sup_left x y := by cases x <;> cases y <;> rfl
  le_sup_right x y := by cases x <;> cases y <;> rfl
  sup_le x y z hxz hyz := by cases x <;> cases y <;> cases z <;> simp [m3Le, m3Sup] at hxz hyz ⊢
  inf := m3Inf
  inf_le_left x y := by cases x <;> cases y <;> rfl
  inf_le_right x y := by cases x <;> cases y <;> rfl
  le_inf x y z hxy hxz := by cases x <;> cases y <;> cases z <;> simp [m3Le, m3Inf] at hxy hxz ⊢

private lemma isOpen_union_of {X : Type} (τ : TopologicalSpace X) {s t : Set X}
    (hs : τ.IsOpen s) (ht : τ.IsOpen t) : τ.IsOpen (s ∪ t) :=
  @IsOpen.union X s t τ hs ht

/-- Simple extension `τ₀(U) = {O₁ ∪ (O₂ ∩ U) | O₁, O₂ ∈ τ₀}`. -/
@[instance_reducible]
private def simpleExt {X : Type} (τ₀ : TopologicalSpace X) (U : Set X) : TopologicalSpace X where
  IsOpen S := ∃ O₁ O₂ : Set X, τ₀.IsOpen O₁ ∧ τ₀.IsOpen O₂ ∧ S = O₁ ∪ (O₂ ∩ U)
  isOpen_univ := ⟨univ, ∅, τ₀.isOpen_univ, @isOpen_empty X τ₀, by simp⟩
  isOpen_inter s t := by
    rintro ⟨O₁, O₂, hO₁, hO₂, rfl⟩ ⟨P₁, P₂, hP₁, hP₂, rfl⟩
    refine ⟨O₁ ∩ P₁, (O₁ ∩ P₂) ∪ (O₂ ∩ P₁) ∪ (O₂ ∩ P₂),
      τ₀.isOpen_inter _ _ hO₁ hP₁, ?_, ?_⟩
    · have h1 : τ₀.IsOpen (O₁ ∩ P₂) := τ₀.isOpen_inter _ _ hO₁ hP₂
      have h2 : τ₀.IsOpen (O₂ ∩ P₁) := τ₀.isOpen_inter _ _ hO₂ hP₁
      have h3 : τ₀.IsOpen (O₂ ∩ P₂) := τ₀.isOpen_inter _ _ hO₂ hP₂
      exact isOpen_union_of τ₀ (isOpen_union_of τ₀ h1 h2) h3
    · ext x; simp only [mem_inter_iff, mem_union]; tauto
  isOpen_sUnion 𝒮 h𝒮 := by
    classical
    choose O₁ O₂ hO₁ hO₂ hEq using fun s : 𝒮 => h𝒮 s.val s.prop
    refine ⟨⋃ s : 𝒮, O₁ s, ⋃ s : 𝒮, O₂ s, ?_, ?_, ?_⟩
    · exact @isOpen_iUnion X 𝒮 τ₀ O₁ hO₁
    · exact @isOpen_iUnion X 𝒮 τ₀ O₂ hO₂
    · ext x
      simp only [mem_sUnion, mem_union, mem_inter_iff, mem_iUnion]
      constructor
      · rintro ⟨s, hs, hx⟩
        have hsEq : s = O₁ ⟨s, hs⟩ ∪ O₂ ⟨s, hs⟩ ∩ U := hEq ⟨s, hs⟩
        rw [hsEq] at hx
        rcases hx with h | ⟨h1, h2⟩
        · exact Or.inl ⟨⟨s, hs⟩, h⟩
        · exact Or.inr ⟨⟨⟨s, hs⟩, h1⟩, h2⟩
      · rintro (⟨⟨s, hs⟩, h⟩ | ⟨⟨⟨s, hs⟩, h1⟩, h2⟩)
        · have hsEq : s = O₁ ⟨s, hs⟩ ∪ O₂ ⟨s, hs⟩ ∩ U := hEq ⟨s, hs⟩
          refine ⟨s, hs, ?_⟩; rw [hsEq]; exact Or.inl h
        · have hsEq : s = O₁ ⟨s, hs⟩ ∪ O₂ ⟨s, hs⟩ ∩ U := hEq ⟨s, hs⟩
          refine ⟨s, hs, ?_⟩; rw [hsEq]; exact Or.inr ⟨h1, h2⟩

private lemma simpleExt_le {X : Type} (τ₀ : TopologicalSpace X) (U : Set X) :
    simpleExt τ₀ U ≤ τ₀ := by
  intro S hS
  exact ⟨S, ∅, hS, @isOpen_empty X τ₀, by simp⟩

private lemma isOpen_self_simpleExt {X : Type} (τ₀ : TopologicalSpace X) (U : Set X) :
    (simpleExt τ₀ U).IsOpen U :=
  ⟨∅, univ, @isOpen_empty X τ₀, τ₀.isOpen_univ, by simp⟩

private lemma le_simpleExt {X : Type} {τ τ₀ : TopologicalSpace X} {U : Set X}
    (hle : τ ≤ τ₀) (hU : τ.IsOpen U) : τ ≤ simpleExt τ₀ U := by
  rintro S ⟨O₁, O₂, hO₁, hO₂, rfl⟩
  exact isOpen_union_of τ (hle O₁ hO₁) (τ.isOpen_inter _ _ (hle O₂ hO₂) hU)

/-- Explicit description of the infimum `simpleExt τ₀ Ua ⊓ simpleExt τ₀ Ub`. -/
@[instance_reducible]
private def doubleExt {X : Type} (τ₀ : TopologicalSpace X) (Ua Ub : Set X) :
    TopologicalSpace X where
  IsOpen S := ∀ x ∈ S, ∃ W : Set X, τ₀.IsOpen W ∧ x ∈ W ∧
    (W ⊆ S ∨ (x ∈ Ua ∧ W ∩ Ua ⊆ S) ∨ (x ∈ Ub ∧ W ∩ Ub ⊆ S) ∨
      (x ∈ Ua ∧ x ∈ Ub ∧ W ∩ Ua ∩ Ub ⊆ S))
  isOpen_univ x _ := ⟨univ, τ₀.isOpen_univ, mem_univ x, Or.inl (subset_refl _)⟩
  isOpen_inter s t hs ht x hx := by
    obtain ⟨W₁, hW₁, hx₁, h₁⟩ := hs x hx.1
    obtain ⟨W₂, hW₂, hx₂, h₂⟩ := ht x hx.2
    refine ⟨W₁ ∩ W₂, τ₀.isOpen_inter _ _ hW₁ hW₂, ⟨hx₁, hx₂⟩, ?_⟩
    rcases h₁ with h₁ | ⟨ha₁, h₁⟩ | ⟨hb₁, h₁⟩ | ⟨ha₁, hb₁, h₁⟩ <;>
    rcases h₂ with h₂ | ⟨ha₂, h₂⟩ | ⟨hb₂, h₂⟩ | ⟨ha₂, hb₂, h₂⟩
    · exact Or.inl fun y hy => ⟨h₁ hy.1, h₂ hy.2⟩
    · exact Or.inr <| Or.inl ⟨ha₂, fun y hy => ⟨h₁ hy.1.1, h₂ ⟨hy.1.2, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inl ⟨hb₂, fun y hy => ⟨h₁ hy.1.1, h₂ ⟨hy.1.2, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₂, hb₂, fun y hy =>
        ⟨h₁ hy.1.1.1, h₂ ⟨⟨hy.1.1.2, hy.1.2⟩, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inl ⟨ha₁, fun y hy => ⟨h₁ ⟨hy.1.1, hy.2⟩, h₂ hy.1.2⟩⟩
    · exact Or.inr <| Or.inl ⟨ha₁, fun y hy => ⟨h₁ ⟨hy.1.1, hy.2⟩, h₂ ⟨hy.1.2, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₁, hb₂, fun y hy =>
        ⟨h₁ ⟨hy.1.1.1, hy.1.2⟩, h₂ ⟨hy.1.1.2, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₁, hb₂, fun y hy =>
        ⟨h₁ ⟨hy.1.1.1, hy.1.2⟩, h₂ ⟨⟨hy.1.1.2, hy.1.2⟩, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inl ⟨hb₁, fun y hy => ⟨h₁ ⟨hy.1.1, hy.2⟩, h₂ hy.1.2⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₂, hb₁, fun y hy =>
        ⟨h₁ ⟨hy.1.1.1, hy.2⟩, h₂ ⟨hy.1.1.2, hy.1.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inl ⟨hb₁, fun y hy => ⟨h₁ ⟨hy.1.1, hy.2⟩, h₂ ⟨hy.1.2, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₂, hb₁, fun y hy =>
        ⟨h₁ ⟨hy.1.1.1, hy.2⟩, h₂ ⟨⟨hy.1.1.2, hy.1.2⟩, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₁, hb₁, fun y hy =>
        ⟨h₁ ⟨⟨hy.1.1.1, hy.1.2⟩, hy.2⟩, h₂ hy.1.1.2⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₁, hb₁, fun y hy =>
        ⟨h₁ ⟨⟨hy.1.1.1, hy.1.2⟩, hy.2⟩, h₂ ⟨hy.1.1.2, hy.1.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₁, hb₁, fun y hy =>
        ⟨h₁ ⟨⟨hy.1.1.1, hy.1.2⟩, hy.2⟩, h₂ ⟨hy.1.1.2, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₁, hb₁, fun y hy =>
        ⟨h₁ ⟨⟨hy.1.1.1, hy.1.2⟩, hy.2⟩, h₂ ⟨⟨hy.1.1.2, hy.1.2⟩, hy.2⟩⟩⟩
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    obtain ⟨S, hS, hxS⟩ := hx
    obtain ⟨W, hW, hxW, h⟩ := h𝒮 S hS x hxS
    refine ⟨W, hW, hxW, ?_⟩
    rcases h with h | ⟨ha, h⟩ | ⟨hb, h⟩ | ⟨ha, hb, h⟩
    · exact Or.inl (h.trans (subset_sUnion_of_mem hS))
    · exact Or.inr <| Or.inl ⟨ha, h.trans (subset_sUnion_of_mem hS)⟩
    · exact Or.inr <| Or.inr <| Or.inl ⟨hb, h.trans (subset_sUnion_of_mem hS)⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha, hb, h.trans (subset_sUnion_of_mem hS)⟩

private lemma doubleExt_eq_inf {X : Type} (τ₀ : TopologicalSpace X) (Ua Ub : Set X) :
    doubleExt τ₀ Ua Ub = simpleExt τ₀ Ua ⊓ simpleExt τ₀ Ub := by
  apply le_antisymm
  · apply le_inf
    · rintro S ⟨O₁, O₂, hO₁, hO₂, rfl⟩ x hx
      rcases hx with hx₁ | ⟨hx₂, hxa⟩
      · exact ⟨O₁, hO₁, hx₁, Or.inl subset_union_left⟩
      · exact ⟨O₂, hO₂, hx₂, Or.inr <| Or.inl ⟨hxa, subset_union_right⟩⟩
    · rintro S ⟨O₁, O₂, hO₁, hO₂, rfl⟩ x hx
      rcases hx with hx₁ | ⟨hx₂, hxb⟩
      · exact ⟨O₁, hO₁, hx₁, Or.inl subset_union_left⟩
      · exact ⟨O₂, hO₂, hx₂, Or.inr <| Or.inr <| Or.inl ⟨hxb, subset_union_right⟩⟩
  · intro S hS
    let τ₁ : TopologicalSpace X := simpleExt τ₀ Ua ⊓ simpleExt τ₀ Ub
    have hle₀ : τ₁ ≤ τ₀ := inf_le_left.trans (simpleExt_le τ₀ Ua)
    have hle_a : τ₁ ≤ simpleExt τ₀ Ua := inf_le_left
    have hle_b : τ₁ ≤ simpleExt τ₀ Ub := inf_le_right
    have hUa : τ₁.IsOpen Ua := hle_a Ua (isOpen_self_simpleExt τ₀ Ua)
    have hUb : τ₁.IsOpen Ub := hle_b Ub (isOpen_self_simpleExt τ₀ Ub)
    let _ : TopologicalSpace X := τ₁
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨W, hW, hxW, h⟩ := hS x hx
    rcases h with h | ⟨ha, h⟩ | ⟨hb, h⟩ | ⟨ha, hb, h⟩
    · exact ⟨W, h, hle₀ W hW, hxW⟩
    · exact ⟨W ∩ Ua, h, τ₁.isOpen_inter _ _ (hle₀ W hW) hUa, ⟨hxW, ha⟩⟩
    · exact ⟨W ∩ Ub, h, τ₁.isOpen_inter _ _ (hle₀ W hW) hUb, ⟨hxW, hb⟩⟩
    · exact ⟨W ∩ Ua ∩ Ub, h,
        τ₁.isOpen_inter _ _ (τ₁.isOpen_inter _ _ (hle₀ W hW) hUa) hUb, ⟨⟨hxW, ha⟩, hb⟩⟩

/-- Canonical boundary set `U \ int_{τ₀}(U)` of `U` relative to `τ₀`. -/
private def bdry {X : Type} (τ₀ : TopologicalSpace X) (U : Set X) : Set X :=
  U \ @interior X τ₀ U

private lemma bdry_nonempty {X : Type} {τ₀ : TopologicalSpace X} {U : Set X}
    (hU : ¬ τ₀.IsOpen U) : (bdry τ₀ U).Nonempty := by
  by_contra h
  rw [Set.not_nonempty_iff_eq_empty] at h
  have hsub : U ⊆ @interior X τ₀ U := sdiff_eq_empty.mp h
  have heq : U = @interior X τ₀ U := subset_antisymm hsub (@interior_subset X τ₀ U)
  apply hU
  rw [heq]
  exact @isOpen_interior X τ₀ U

/-- Indistinguishability of `bdry τ₀ U` under `τ₀`-open sets for an immediate extension `τ < τ₀`. -/
private lemma bdry_indist {X : Type} {τ τ₀ : TopologicalSpace X} {U W : Set X}
    (hle : τ ≤ τ₀)
    (himm : ∀ σ : TopologicalSpace X, τ ≤ σ → σ ≤ τ₀ → σ = τ ∨ σ = τ₀)
    (hU : τ.IsOpen U)
    (hW : τ₀.IsOpen W) :
    bdry τ₀ U ⊆ W ∨ Disjoint (bdry τ₀ U) W := by
  by_cases hUW : τ₀.IsOpen (U ∩ W)
  · right
    rw [Set.disjoint_left]
    intro x hxB hxW
    have hxint : x ∈ @interior X τ₀ U := by
      let _ : TopologicalSpace X := τ₀
      exact mem_interior.mpr ⟨U ∩ W, inter_subset_left, hUW, ⟨hxB.1, hxW⟩⟩
    exact hxB.2 hxint
  · left
    have hτUW : τ = simpleExt τ₀ (U ∩ W) := by
      have h1 : τ ≤ simpleExt τ₀ (U ∩ W) :=
        le_simpleExt hle (τ.isOpen_inter _ _ hU (hle W hW))
      rcases himm _ h1 (simpleExt_le τ₀ (U ∩ W)) with heq | heq
      · exact heq.symm
      · exfalso; apply hUW; rw [← heq]; exact isOpen_self_simpleExt τ₀ (U ∩ W)
    have hU' : (simpleExt τ₀ (U ∩ W)).IsOpen U := hτUW ▸ hU
    obtain ⟨O₁, O₂, hO₁, _, hEq⟩ := hU'
    intro y hy
    have hyU : y ∈ U := hy.1
    rw [hEq] at hyU
    rcases hyU with hy₁ | ⟨_, _, hyW⟩
    · exfalso
      have hyint : y ∈ @interior X τ₀ U := by
        let _ : TopologicalSpace X := τ₀
        exact mem_interior.mpr ⟨O₁, by rw [hEq]; exact subset_union_left, hO₁, hy₁⟩
      exact hy.2 hyint
    · exact hyW

/-- Step 3 trichotomy for `U_c ∈ τa ⊓ τb` at a point `x ∈ B_c`. -/
private lemma trichotomy {X : Type} {τ₀ τa τb τc : TopologicalSpace X}
    {Ua Ub Uc : Set X}
    (hle_a : τa ≤ τ₀) (hle_b : τb ≤ τ₀) (hle_c : τc ≤ τ₀)
    (himm_a : ∀ σ, τa ≤ σ → σ ≤ τ₀ → σ = τa ∨ σ = τ₀)
    (himm_b : ∀ σ, τb ≤ σ → σ ≤ τ₀ → σ = τb ∨ σ = τ₀)
    (himm_c : ∀ σ, τc ≤ σ → σ ≤ τ₀ → σ = τc ∨ σ = τ₀)
    (hUa : τa.IsOpen Ua) (hUa₀ : ¬ τ₀.IsOpen Ua)
    (hUb : τb.IsOpen Ub) (hUb₀ : ¬ τ₀.IsOpen Ub)
    (hUc : τc.IsOpen Uc) (hUc₀ : ¬ τ₀.IsOpen Uc)
    (hne_ac : τa ≠ τc) (hne_bc : τb ≠ τc)
    (hinf : τa ⊓ τb ≤ τc)
    {x : X} (hx : x ∈ bdry τ₀ Uc) :
    (x ∈ bdry τ₀ Ua ∧ bdry τ₀ Ua ⊂ bdry τ₀ Uc) ∨
    (x ∈ bdry τ₀ Ub ∧ bdry τ₀ Ub ⊂ bdry τ₀ Uc) ∨
    (x ∈ bdry τ₀ Ua ∧ x ∈ bdry τ₀ Ub ∧ bdry τ₀ Ua ∩ bdry τ₀ Ub ⊆ bdry τ₀ Uc ∧
      ∃ W : Set X, τ₀.IsOpen W ∧ bdry τ₀ Ua ⊆ W ∧ bdry τ₀ Ub ⊆ W ∧
        W ∩ @interior X τ₀ Ua ∩ @interior X τ₀ Ub ⊆ @interior X τ₀ Uc) := by
  have hτa : τa = simpleExt τ₀ Ua := by
    rcases himm_a _ (le_simpleExt hle_a hUa) (simpleExt_le τ₀ Ua) with h | h
    · exact h.symm
    · exfalso; apply hUa₀; rw [← h]; exact isOpen_self_simpleExt τ₀ Ua
  have hτb : τb = simpleExt τ₀ Ub := by
    rcases himm_b _ (le_simpleExt hle_b hUb) (simpleExt_le τ₀ Ub) with h | h
    · exact h.symm
    · exfalso; apply hUb₀; rw [← h]; exact isOpen_self_simpleExt τ₀ Ub
  have hτc : τc = simpleExt τ₀ Uc := by
    rcases himm_c _ (le_simpleExt hle_c hUc) (simpleExt_le τ₀ Uc) with h | h
    · exact h.symm
    · exfalso; apply hUc₀; rw [← h]; exact isOpen_self_simpleExt τ₀ Uc
  have hdouble : (doubleExt τ₀ Ua Ub).IsOpen Uc := by
    rw [doubleExt_eq_inf, ← hτa, ← hτb]
    exact hinf Uc hUc
  -- Helper for Case I (and symmetrically Case II)
  have caseOne : ∀ (W : Set X), τ₀.IsOpen W → x ∈ W → x ∈ Ua → W ∩ Ua ⊆ Uc →
      x ∈ bdry τ₀ Ua ∧ bdry τ₀ Ua ⊂ bdry τ₀ Uc := by
    intro W hW hxW hxUa hWsub
    have hWOa : W ∩ @interior X τ₀ Ua ⊆ @interior X τ₀ Uc := by
      have hopen : τ₀.IsOpen (W ∩ @interior X τ₀ Ua) :=
        τ₀.isOpen_inter _ _ hW (@isOpen_interior X τ₀ Ua)
      exact @interior_maximal X τ₀ _ _
        ((inter_subset_inter_right W (@interior_subset X τ₀ Ua)).trans hWsub) hopen
    have hxBa : x ∈ bdry τ₀ Ua :=
      ⟨hxUa, fun hxOa => hx.2 (hWOa ⟨hxW, hxOa⟩)⟩
    have hBaW : bdry τ₀ Ua ⊆ W := by
      rcases bdry_indist hle_a himm_a hUa hW with h | h
      · exact h
      · exact absurd hxW (Set.disjoint_left.mp h hxBa)
    have hBaDisjOc : Disjoint (bdry τ₀ Ua) (@interior X τ₀ Uc) := by
      rcases bdry_indist hle_a himm_a hUa (@isOpen_interior X τ₀ Uc) with h | h
      · exact absurd (h hxBa) hx.2
      · exact h
    have hBaSubBc : bdry τ₀ Ua ⊆ bdry τ₀ Uc := fun y hy =>
      ⟨hWsub ⟨hBaW hy, hy.1⟩, Set.disjoint_left.mp hBaDisjOc hy⟩
    have hBaNeBc : bdry τ₀ Ua ≠ bdry τ₀ Uc := by
      intro heq
      have hUc_eq : Uc = @interior X τ₀ Uc ∪ (W ∩ Ua) := by
        ext z
        constructor
        · intro hz
          by_cases hzOc : z ∈ @interior X τ₀ Uc
          · exact Or.inl hzOc
          · have hzBc : z ∈ bdry τ₀ Uc := ⟨hz, hzOc⟩
            rw [← heq] at hzBc
            exact Or.inr ⟨hBaW hzBc, hzBc.1⟩
        · rintro (hzOc | hz)
          · exact @interior_subset X τ₀ Uc z hzOc
          · exact hWsub hz
      have hUc_a : τa.IsOpen Uc := by
        rw [hUc_eq]
        exact isOpen_union_of τa (hle_a _ (@isOpen_interior X τ₀ Uc))
          (τa.isOpen_inter _ _ (hle_a _ hW) hUa)
      have hτa_le_c : τa ≤ τc := by
        rw [hτc]; exact le_simpleExt hle_a hUc_a
      rcases himm_a τc hτa_le_c hle_c with h | h
      · exact hne_ac h.symm
      · exact hUc₀ (h ▸ hUc)
    exact ⟨hxBa, ssubset_iff_subset_ne.mpr ⟨hBaSubBc, hBaNeBc⟩⟩
  have caseTwo : ∀ (W : Set X), τ₀.IsOpen W → x ∈ W → x ∈ Ub → W ∩ Ub ⊆ Uc →
      x ∈ bdry τ₀ Ub ∧ bdry τ₀ Ub ⊂ bdry τ₀ Uc := by
    intro W hW hxW hxUb hWsub
    have hWOb : W ∩ @interior X τ₀ Ub ⊆ @interior X τ₀ Uc := by
      have hopen : τ₀.IsOpen (W ∩ @interior X τ₀ Ub) :=
        τ₀.isOpen_inter _ _ hW (@isOpen_interior X τ₀ Ub)
      exact @interior_maximal X τ₀ _ _
        ((inter_subset_inter_right W (@interior_subset X τ₀ Ub)).trans hWsub) hopen
    have hxBb : x ∈ bdry τ₀ Ub :=
      ⟨hxUb, fun hxOb => hx.2 (hWOb ⟨hxW, hxOb⟩)⟩
    have hBbW : bdry τ₀ Ub ⊆ W := by
      rcases bdry_indist hle_b himm_b hUb hW with h | h
      · exact h
      · exact absurd hxW (Set.disjoint_left.mp h hxBb)
    have hBbDisjOc : Disjoint (bdry τ₀ Ub) (@interior X τ₀ Uc) := by
      rcases bdry_indist hle_b himm_b hUb (@isOpen_interior X τ₀ Uc) with h | h
      · exact absurd (h hxBb) hx.2
      · exact h
    have hBbSubBc : bdry τ₀ Ub ⊆ bdry τ₀ Uc := fun y hy =>
      ⟨hWsub ⟨hBbW hy, hy.1⟩, Set.disjoint_left.mp hBbDisjOc hy⟩
    have hBbNeBc : bdry τ₀ Ub ≠ bdry τ₀ Uc := by
      intro heq
      have hUc_eq : Uc = @interior X τ₀ Uc ∪ (W ∩ Ub) := by
        ext z
        constructor
        · intro hz
          by_cases hzOc : z ∈ @interior X τ₀ Uc
          · exact Or.inl hzOc
          · have hzBc : z ∈ bdry τ₀ Uc := ⟨hz, hzOc⟩
            rw [← heq] at hzBc
            exact Or.inr ⟨hBbW hzBc, hzBc.1⟩
        · rintro (hzOc | hz)
          · exact @interior_subset X τ₀ Uc z hzOc
          · exact hWsub hz
      have hUc_b : τb.IsOpen Uc := by
        rw [hUc_eq]
        exact isOpen_union_of τb (hle_b _ (@isOpen_interior X τ₀ Uc))
          (τb.isOpen_inter _ _ (hle_b _ hW) hUb)
      have hτb_le_c : τb ≤ τc := by
        rw [hτc]; exact le_simpleExt hle_b hUc_b
      rcases himm_b τc hτb_le_c hle_c with h | h
      · exact hne_bc h.symm
      · exact hUc₀ (h ▸ hUc)
    exact ⟨hxBb, ssubset_iff_subset_ne.mpr ⟨hBbSubBc, hBbNeBc⟩⟩
  obtain ⟨W, hW, hxW, hcase⟩ := hdouble x hx.1
  rcases hcase with hWsub | ⟨hxUa, hWsub⟩ | ⟨hxUb, hWsub⟩ | ⟨hxUa, hxUb, hWsub⟩
  · exfalso
    have hxOc : x ∈ @interior X τ₀ Uc := by
      let _ : TopologicalSpace X := τ₀
      exact mem_interior.mpr ⟨W, hWsub, hW, hxW⟩
    exact hx.2 hxOc
  · exact Or.inl (caseOne W hW hxW hxUa hWsub)
  · exact Or.inr <| Or.inl (caseTwo W hW hxW hxUb hWsub)
  · by_cases hxOa : x ∈ @interior X τ₀ Ua
    · refine Or.inr <| Or.inl (caseTwo (W ∩ @interior X τ₀ Ua) ?_ ⟨hxW, hxOa⟩ hxUb ?_)
      · exact τ₀.isOpen_inter _ _ hW (@isOpen_interior X τ₀ Ua)
      · intro y ⟨⟨hyW, hyOa⟩, hyUb⟩
        exact hWsub ⟨⟨hyW, @interior_subset X τ₀ Ua y hyOa⟩, hyUb⟩
    · by_cases hxOb : x ∈ @interior X τ₀ Ub
      · refine Or.inl (caseOne (W ∩ @interior X τ₀ Ub) ?_ ⟨hxW, hxOb⟩ hxUa ?_)
        · exact τ₀.isOpen_inter _ _ hW (@isOpen_interior X τ₀ Ub)
        · intro y ⟨⟨hyW, hyOb⟩, hyUa⟩
          exact hWsub ⟨⟨hyW, hyUa⟩, @interior_subset X τ₀ Ub y hyOb⟩
      · right; right
        have hxBa : x ∈ bdry τ₀ Ua := ⟨hxUa, hxOa⟩
        have hxBb : x ∈ bdry τ₀ Ub := ⟨hxUb, hxOb⟩
        have hBaW : bdry τ₀ Ua ⊆ W := by
          rcases bdry_indist hle_a himm_a hUa hW with h | h
          · exact h
          · exact absurd hxW (Set.disjoint_left.mp h hxBa)
        have hBbW : bdry τ₀ Ub ⊆ W := by
          rcases bdry_indist hle_b himm_b hUb hW with h | h
          · exact h
          · exact absurd hxW (Set.disjoint_left.mp h hxBb)
        have hBaDisjOc : Disjoint (bdry τ₀ Ua) (@interior X τ₀ Uc) := by
          rcases bdry_indist hle_a himm_a hUa (@isOpen_interior X τ₀ Uc) with h | h
          · exact absurd (h hxBa) hx.2
          · exact h
        have hSub : bdry τ₀ Ua ∩ bdry τ₀ Ub ⊆ bdry τ₀ Uc := fun y ⟨hya, hyb⟩ =>
          ⟨hWsub ⟨⟨hBaW hya, hya.1⟩, hyb.1⟩, Set.disjoint_left.mp hBaDisjOc hya⟩
        have hWOaOb : W ∩ @interior X τ₀ Ua ∩ @interior X τ₀ Ub ⊆ @interior X τ₀ Uc := by
          have hopen : τ₀.IsOpen (W ∩ @interior X τ₀ Ua ∩ @interior X τ₀ Ub) :=
            τ₀.isOpen_inter _ _ (τ₀.isOpen_inter _ _ hW (@isOpen_interior X τ₀ Ua))
              (@isOpen_interior X τ₀ Ub)
          refine @interior_maximal X τ₀ _ _ ?_ hopen
          intro y ⟨⟨hyW, hyOa⟩, hyOb⟩
          exact hWsub ⟨⟨hyW, @interior_subset X τ₀ Ua y hyOa⟩, @interior_subset X τ₀ Ub y hyOb⟩
        exact ⟨hxBa, hxBb, hSub, W, hW, hBaW, hBbW, hWOaOb⟩

/-- Helper: `int(U₁) ∪ int(U₂) ∪ bdry(U₂)` is `τ₀`-open when `bdry(U₁) = bdry(U₂)` and
`τ₁ ⊔ τ₂ = τ₀`. -/
private lemma isOpen_int_union_bdry {X : Type} {τ₀ τ₁ τ₂ : TopologicalSpace X} {U₁ U₂ : Set X}
    (hle₁ : τ₁ ≤ τ₀) (hle₂ : τ₂ ≤ τ₀) (hsup : τ₁ ⊔ τ₂ = τ₀)
    (hU₁ : τ₁.IsOpen U₁) (hU₂ : τ₂.IsOpen U₂) (hBeq : bdry τ₀ U₁ = bdry τ₀ U₂) :
    τ₀.IsOpen (@interior X τ₀ U₁ ∪ @interior X τ₀ U₂ ∪ bdry τ₀ U₂) := by
  let O₁ := @interior X τ₀ U₁
  let O₂ := @interior X τ₀ U₂
  let B₂ := bdry τ₀ U₂
  have h1 : τ₁.IsOpen (O₁ ∪ O₂ ∪ B₂) := by
    have heq : O₁ ∪ O₂ ∪ B₂ = O₂ ∪ U₁ := by
      ext z
      simp only [mem_union]
      constructor
      · rintro ((hz | hz) | hz)
        · exact Or.inr (@interior_subset X τ₀ U₁ z hz)
        · exact Or.inl hz
        · exact Or.inr (hBeq.symm.subset hz).1
      · rintro (hz | hz)
        · exact Or.inl (Or.inr hz)
        · by_cases hzO₁ : z ∈ O₁
          · exact Or.inl (Or.inl hzO₁)
          · exact Or.inr (hBeq.subset ⟨hz, hzO₁⟩)
    rw [heq]
    exact isOpen_union_of τ₁ (hle₁ _ (@isOpen_interior X τ₀ U₂)) hU₁
  have h2 : τ₂.IsOpen (O₁ ∪ O₂ ∪ B₂) := by
    have heq : O₁ ∪ O₂ ∪ B₂ = O₁ ∪ U₂ := by
      ext z
      simp only [mem_union]
      constructor
      · rintro ((hz | hz) | hz)
        · exact Or.inl hz
        · exact Or.inr (@interior_subset X τ₀ U₂ z hz)
        · exact Or.inr hz.1
      · rintro (hz | hz)
        · exact Or.inl (Or.inl hz)
        · by_cases hzO₂ : z ∈ O₂
          · exact Or.inl (Or.inr hzO₂)
          · exact Or.inr ⟨hz, hzO₂⟩
    rw [heq]
    exact isOpen_union_of τ₂ (hle₂ _ (@isOpen_interior X τ₀ U₁)) hU₂
  have hsup_open : (τ₁ ⊔ τ₂).IsOpen (O₁ ∪ O₂ ∪ B₂) := ⟨h1, h2⟩
  rwa [hsup] at hsup_open

/-- Core contradiction from three distinct immediate extensions `τa, τb, τc < τ₀` forming `M₃`. -/
private lemma m3_contradiction {X : Type} {τ₀ τa τb τc : TopologicalSpace X}
    {Ua Ub Uc : Set X}
    (hle_a : τa ≤ τ₀) (hle_b : τb ≤ τ₀) (hle_c : τc ≤ τ₀)
    (himm_a : ∀ σ, τa ≤ σ → σ ≤ τ₀ → σ = τa ∨ σ = τ₀)
    (himm_b : ∀ σ, τb ≤ σ → σ ≤ τ₀ → σ = τb ∨ σ = τ₀)
    (himm_c : ∀ σ, τc ≤ σ → σ ≤ τ₀ → σ = τc ∨ σ = τ₀)
    (hne_ab : τa ≠ τb) (hne_bc : τb ≠ τc) (hne_ca : τc ≠ τa)
    (hinf_ab : τa ⊓ τb ≤ τc) (hinf_bc : τb ⊓ τc ≤ τa) (hinf_ca : τc ⊓ τa ≤ τb)
    (hsup_bc : τb ⊔ τc = τ₀) (hsup_ca : τc ⊔ τa = τ₀)
    (hUa : τa.IsOpen Ua) (hUa₀ : ¬ τ₀.IsOpen Ua)
    (hUb : τb.IsOpen Ub) (hUb₀ : ¬ τ₀.IsOpen Ub)
    (hUc : τc.IsOpen Uc) (hUc₀ : ¬ τ₀.IsOpen Uc) : False := by
  let Ba := bdry τ₀ Ua
  let Bb := bdry τ₀ Ub
  let Bc := bdry τ₀ Uc
  have hBa_ne : Ba.Nonempty := bdry_nonempty hUa₀
  have hBb_ne : Bb.Nonempty := bdry_nonempty hUb₀
  have hBc_ne : Bc.Nonempty := bdry_nonempty hUc₀
  have htri_c := fun {x : X} (hx : x ∈ Bc) =>
    trichotomy hle_a hle_b hle_c himm_a himm_b himm_c
      hUa hUa₀ hUb hUb₀ hUc hUc₀ hne_ca.symm hne_bc hinf_ab hx
  have htri_a := fun {x : X} (hx : x ∈ Ba) =>
    trichotomy hle_b hle_c hle_a himm_b himm_c himm_a
      hUb hUb₀ hUc hUc₀ hUa hUa₀ hne_ab.symm hne_ca hinf_bc hx
  have htri_b := fun {x : X} (hx : x ∈ Bb) =>
    trichotomy hle_c hle_a hle_b himm_c himm_a himm_b
      hUc hUc₀ hUa hUa₀ hUb hUb₀ hne_bc.symm hne_ab hinf_ca hx
  have hBc_sub : Bc ⊆ Ba ∪ Bb := fun x hx => by
    rcases htri_c hx with ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _, _, _⟩
    · exact Or.inl h
    · exact Or.inr h
    · exact Or.inl h
  have hBa_sub : Ba ⊆ Bb ∪ Bc := fun x hx => by
    rcases htri_a hx with ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _, _, _⟩
    · exact Or.inl h
    · exact Or.inr h
    · exact Or.inl h
  have hBb_sub : Bb ⊆ Bc ∪ Ba := fun x hx => by
    rcases htri_b hx with ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _, _, _⟩
    · exact Or.inl h
    · exact Or.inr h
    · exact Or.inl h
  have hinter_ne : (Ba ∩ Bb ∩ Bc).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    have hno3 : ∀ z, z ∈ Ba → z ∈ Bb → z ∈ Bc → False := fun z ha hb hc => by
      have : z ∈ (∅ : Set X) := hemp ▸ ⟨⟨ha, hb⟩, hc⟩
      exact this
    obtain ⟨x, hx⟩ := hBc_ne
    rcases htri_c hx with ⟨_, hss⟩ | ⟨_, hss⟩ | ⟨hxa, hxb, _, _⟩
    · obtain ⟨z, hzBa⟩ := hBa_ne
      have hzBc : z ∈ Bc := hss.1 hzBa
      have hzNotBb : z ∉ Bb := fun hzBb => hno3 z hzBa hzBb hzBc
      rcases htri_a hzBa with ⟨hzBb, _⟩ | ⟨_, hss'⟩ | ⟨hzBb, _, _, _⟩
      · exact hzNotBb hzBb
      · exact (hss.trans hss').ne rfl
      · exact hzNotBb hzBb
    · obtain ⟨z, hzBb⟩ := hBb_ne
      have hzBc : z ∈ Bc := hss.1 hzBb
      have hzNotBa : z ∉ Ba := fun hzBa => hno3 z hzBa hzBb hzBc
      rcases htri_b hzBb with ⟨_, hss'⟩ | ⟨hzBa, _⟩ | ⟨_, hzBa, _, _⟩
      · exact (hss.trans hss').ne rfl
      · exact hzNotBa hzBa
      · exact hzNotBa hzBa
    · exact hno3 x hxa hxb hx
  obtain ⟨x₀, ⟨hx₀a, hx₀b⟩, hx₀c⟩ := hinter_ne
  have hAB_C : Ba ∩ Bb ⊆ Bc := by
    rcases htri_c hx₀c with ⟨_, hss⟩ | ⟨_, hss⟩ | ⟨_, _, hsub, _⟩
    · exact inter_subset_left.trans hss.1
    · exact inter_subset_right.trans hss.1
    · exact hsub
  have hBC_A : Bb ∩ Bc ⊆ Ba := by
    rcases htri_a hx₀a with ⟨_, hss⟩ | ⟨_, hss⟩ | ⟨_, _, hsub, _⟩
    · exact inter_subset_left.trans hss.1
    · exact inter_subset_right.trans hss.1
    · exact hsub
  have hCA_B : Bc ∩ Ba ⊆ Bb := by
    rcases htri_b hx₀b with ⟨_, hss⟩ | ⟨_, hss⟩ | ⟨_, _, hsub, _⟩
    · exact inter_subset_left.trans hss.1
    · exact inter_subset_right.trans hss.1
    · exact hsub
  have hBa_eq_Bb : Ba = Bb := by
    apply subset_antisymm
    · intro y hy
      rcases hBa_sub hy with hyb | hyc
      · exact hyb
      · exact hCA_B ⟨hyc, hy⟩
    · intro y hy
      rcases hBb_sub hy with hyc | hya
      · exact hBC_A ⟨hy, hyc⟩
      · exact hya
  have hBb_eq_Bc : Bb = Bc := by
    apply subset_antisymm
    · intro y hy
      exact hAB_C ⟨hBa_eq_Bb.symm ▸ hy, hy⟩
    · intro y hy
      rcases hBc_sub hy with hya | hyb
      · exact hBa_eq_Bb ▸ hya
      · exact hyb
  rcases htri_c hx₀c with ⟨_, hss⟩ | ⟨_, hss⟩ | ⟨_, _, _, Wc, hWc, _, hBbWc, hWcOaOb⟩
  · exact hss.ne (hBa_eq_Bb.trans hBb_eq_Bc)
  · exact hss.ne hBb_eq_Bc
  · let Oa := @interior X τ₀ Ua
    let Ob := @interior X τ₀ Ub
    let Oc := @interior X τ₀ Uc
    let Wbc := Ob ∪ Oc ∪ Bc
    let Wca := Oa ∪ Oc ∪ Bc
    have hWbc₀ : τ₀.IsOpen Wbc :=
      isOpen_int_union_bdry hle_b hle_c hsup_bc hUb hUc hBb_eq_Bc
    have hWca₀ : τ₀.IsOpen Wca :=
      isOpen_int_union_bdry hle_a hle_c (by rw [sup_comm]; exact hsup_ca) hUa hUc
        (hBa_eq_Bb.trans hBb_eq_Bc)
    let V := Wc ∩ Wbc ∩ Wca
    have hV₀ : τ₀.IsOpen V := τ₀.isOpen_inter _ _ (τ₀.isOpen_inter _ _ hWc hWbc₀) hWca₀
    have hUc_eq : Uc = Oc ∪ V := by
      ext z
      constructor
      · intro hz
        by_cases hzOc : z ∈ Oc
        · exact Or.inl hzOc
        · have hzBc : z ∈ Bc := ⟨hz, hzOc⟩
          have hzBb : z ∈ Bb := hBb_eq_Bc.symm ▸ hzBc
          exact Or.inr ⟨⟨hBbWc hzBb, Or.inr hzBc⟩, Or.inr hzBc⟩
      · rintro (hzOc | ⟨⟨hzWc, hzWbc⟩, hzWca⟩)
        · exact @interior_subset X τ₀ Uc z hzOc
        · by_cases hzOc : z ∈ Oc
          · exact @interior_subset X τ₀ Uc z hzOc
          · by_cases hzBc : z ∈ Bc
            · exact hzBc.1
            · have hzOb : z ∈ Ob := by
                rcases hzWbc with (h | h) | h
                · exact h
                · exact absurd h hzOc
                · exact absurd h hzBc
              have hzOa : z ∈ Oa := by
                rcases hzWca with (h | h) | h
                · exact h
                · exact absurd h hzOc
                · exact absurd h hzBc
              exact @interior_subset X τ₀ Uc z (hWcOaOb ⟨⟨hzWc, hzOa⟩, hzOb⟩)
    apply hUc₀
    rw [hUc_eq]
    exact isOpen_union_of τ₀ (@isOpen_interior X τ₀ Uc) hV₀

/-- The 5-element diamond lattice `M₃` is not order-isomorphic to any interval `[t₁, t₂]` in
`TopologicalSpace X`: the negation of
`PearlTopologyProceedings1.PearlNewClassicWatsonFiniteLatticeIntervalTop`. -/
theorem disproved : ¬ PearlTopologyProceedings1.PearlNewClassicWatsonFiniteLatticeIntervalTop := by
  intro h
  obtain ⟨X, t₁, t₂, ht₁₂, ⟨e⟩⟩ := h M3
  let τ₀ : TopologicalSpace X := (e M3.top).val
  let τ₁ : TopologicalSpace X := (e M3.bot).val
  let τa : TopologicalSpace X := (e M3.a).val
  let τb : TopologicalSpace X := (e M3.b).val
  let τc : TopologicalSpace X := (e M3.c).val
  have he_le : ∀ p q : M3, p ≤ q → (e p).val ≤ (e q).val := fun p q hpq => e.monotone hpq
  have hle_a : τa ≤ τ₀ := he_le .a .top rfl
  have hle_b : τb ≤ τ₀ := he_le .b .top rfl
  have hle_c : τc ≤ τ₀ := he_le .c .top rfl
  have hbot_a : τ₁ ≤ τa := he_le .bot .a rfl
  have hbot_b : τ₁ ≤ τb := he_le .bot .b rfl
  have hbot_c : τ₁ ≤ τc := he_le .bot .c rfl
  have hne : ∀ p q : M3, p ≠ q → (e p).val ≠ (e q).val := fun p q hpq heq =>
    hpq (e.injective (Subtype.ext heq))
  have hne_a0 : τa ≠ τ₀ := hne .a .top (by decide)
  have hne_b0 : τb ≠ τ₀ := hne .b .top (by decide)
  have hne_c0 : τc ≠ τ₀ := hne .c .top (by decide)
  have hne_ab : τa ≠ τb := hne .a .b (by decide)
  have hne_bc : τb ≠ τc := hne .b .c (by decide)
  have hne_ca : τc ≠ τa := hne .c .a (by decide)
  have himm : ∀ p : M3, (∀ q : M3, p ≤ q → q = p ∨ q = M3.top) →
      ∀ σ : TopologicalSpace X, (e p).val ≤ σ → σ ≤ τ₀ → σ = (e p).val ∨ σ = τ₀ := by
    intro p hp σ h1 h2
    have hmem : t₁ ≤ σ ∧ σ ≤ t₂ :=
      ⟨(e p).prop.1.trans h1, h2.trans (e M3.top).prop.2⟩
    let s : {t : TopologicalSpace X // t₁ ≤ t ∧ t ≤ t₂} := ⟨σ, hmem⟩
    have hle' : p ≤ e.symm s := by
      rw [← e.symm_apply_apply p]
      exact e.symm.monotone h1
    rcases hp (e.symm s) hle' with hq | hq
    · left; exact congrArg Subtype.val (e.symm_apply_eq.mp hq)
    · right; exact congrArg Subtype.val (e.symm_apply_eq.mp hq)
  have himm_a : ∀ σ, τa ≤ σ → σ ≤ τ₀ → σ = τa ∨ σ = τ₀ :=
    himm .a (fun q hq => by cases q <;> simp [LE.le, m3Le] at hq ⊢)
  have himm_b : ∀ σ, τb ≤ σ → σ ≤ τ₀ → σ = τb ∨ σ = τ₀ :=
    himm .b (fun q hq => by cases q <;> simp [LE.le, m3Le] at hq ⊢)
  have himm_c : ∀ σ, τc ≤ σ → σ ≤ τ₀ → σ = τc ∨ σ = τ₀ :=
    himm .c (fun q hq => by cases q <;> simp [LE.le, m3Le] at hq ⊢)
  have hinf_eq : ∀ p q : M3, p ⊓ q = M3.bot → (e p).val ⊓ (e q).val = τ₁ := by
    intro p q hpq
    apply le_antisymm
    · have hmem : t₁ ≤ (e p).val ⊓ (e q).val ∧ (e p).val ⊓ (e q).val ≤ t₂ :=
        ⟨le_inf (e p).prop.1 (e q).prop.1, inf_le_left.trans (e p).prop.2⟩
      let s : {t : TopologicalSpace X // t₁ ≤ t ∧ t ≤ t₂} := ⟨(e p).val ⊓ (e q).val, hmem⟩
      have hsp' : s ≤ e p := show (e p).val ⊓ (e q).val ≤ (e p).val from inf_le_left
      have hsq' : s ≤ e q := show (e p).val ⊓ (e q).val ≤ (e q).val from inf_le_right
      have hsp : e.symm s ≤ p := by
        rw [← e.symm_apply_apply p]; exact e.symm.monotone hsp'
      have hsq : e.symm s ≤ q := by
        rw [← e.symm_apply_apply q]; exact e.symm.monotone hsq'
      have hsbot : e.symm s ≤ M3.bot := hpq ▸ le_inf hsp hsq
      have hle' : s ≤ e M3.bot := by
        have := e.monotone hsbot; simpa using this
      exact hle'
    · exact le_inf (he_le .bot p (by cases p <;> rfl)) (he_le .bot q (by cases q <;> rfl))
  have hsup_eq : ∀ p q : M3, p ⊔ q = M3.top → (e p).val ⊔ (e q).val = τ₀ := by
    intro p q hpq
    apply le_antisymm
    · exact sup_le (he_le p .top (by cases p <;> rfl)) (he_le q .top (by cases q <;> rfl))
    · have hmem : t₁ ≤ (e p).val ⊔ (e q).val ∧ (e p).val ⊔ (e q).val ≤ t₂ :=
        ⟨(e p).prop.1.trans le_sup_left, sup_le (e p).prop.2 (e q).prop.2⟩
      let s : {t : TopologicalSpace X // t₁ ≤ t ∧ t ≤ t₂} := ⟨(e p).val ⊔ (e q).val, hmem⟩
      have hps' : e p ≤ s := show (e p).val ≤ (e p).val ⊔ (e q).val from le_sup_left
      have hqs' : e q ≤ s := show (e q).val ≤ (e p).val ⊔ (e q).val from le_sup_right
      have hps : p ≤ e.symm s := by
        rw [← e.symm_apply_apply p]; exact e.symm.monotone hps'
      have hqs : q ≤ e.symm s := by
        rw [← e.symm_apply_apply q]; exact e.symm.monotone hqs'
      have htop : M3.top ≤ e.symm s := hpq ▸ sup_le hps hqs
      have hle' : e M3.top ≤ s := by
        have := e.monotone htop; simpa using this
      exact hle'
  have hinf_ab : τa ⊓ τb ≤ τc := (hinf_eq .a .b rfl).symm ▸ hbot_c
  have hinf_bc : τb ⊓ τc ≤ τa := (hinf_eq .b .c rfl).symm ▸ hbot_a
  have hinf_ca : τc ⊓ τa ≤ τb := (hinf_eq .c .a rfl).symm ▸ hbot_b
  have hsup_bc : τb ⊔ τc = τ₀ := hsup_eq .b .c rfl
  have hsup_ca : τc ⊔ τa = τ₀ := hsup_eq .c .a rfl
  -- Pick witnesses Ua ∈ τa \ τ₀, Ub ∈ τb \ τ₀, Uc ∈ τc \ τ₀
  have exists_witness : ∀ τ : TopologicalSpace X, τ ≤ τ₀ → τ ≠ τ₀ →
      ∃ U : Set X, τ.IsOpen U ∧ ¬ τ₀.IsOpen U := by
    intro τ hle hne'
    by_contra hall
    push Not at hall
    exact hne' (le_antisymm hle hall)
  obtain ⟨Ua, hUa, hUa₀⟩ := exists_witness τa hle_a hne_a0
  obtain ⟨Ub, hUb, hUb₀⟩ := exists_witness τb hle_b hne_b0
  obtain ⟨Uc, hUc, hUc₀⟩ := exists_witness τc hle_c hne_c0
  exact m3_contradiction hle_a hle_b hle_c himm_a himm_b himm_c
    hne_ab hne_bc hne_ca hinf_ab hinf_bc hinf_ca hsup_bc hsup_ca
    hUa hUa₀ hUb hUb₀ hUc hUc₀

end TopologyByExample.OpenProblems.Solutions.TbeOp0808
