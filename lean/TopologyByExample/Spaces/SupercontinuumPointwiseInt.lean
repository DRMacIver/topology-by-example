/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The upper-set Alexandrov space on `Set ℝ → ℤ`

We construct a homogeneous, hyperconnected, ultraconnected space whose weight exceeds the
continuum `𝔠`.

Let `Idx := Set ℝ` (so `#Idx = 2 ^ 𝔠`) and `Space := Idx → ℤ` equipped with the upper-set
(Alexandrov) topology of the pointwise partial order `f ≤ g ↔ ∀ i, f i ≤ g i`:
* **Homogeneous:** pointwise translation `f ↦ f + c` is an order-automorphism for every `c : Space`.
* **Hyperconnected (`PreirreducibleSpace`):** any two nonempty upper sets `U, V` meet at
  `max f g` for `f ∈ U, g ∈ V`.
* **Ultraconnected:** for any `f, g : Space`, `min f g` lies in `closure {f} ∩ closure {g}` since
  every upper set containing `min f g` contains both `f` and `g`.
* **Weight `> 𝔠`:** since `≤` is antisymmetric, `Space` is `T₀`, so any topological basis `B`
  injectively separates points via `x ↦ {U ∈ B | x ∈ U}`, forcing `#Space ≤ 2 ^ #B`. Since
  `#Space ≥ 2 ^ #Idx = 2 ^ (2 ^ 𝔠) > 2 ^ 𝔠`, no basis can have `#B ≤ 𝔠`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. It was factored out of
`OpenProblems.Solutions.TbeOp11118And11119` by Antigravity working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.SupercontinuumPointwiseInt

/-- The index set `Set ℝ` of cardinality `2 ^ 𝔠`. -/
abbrev Idx : Type := Set ℝ

/-- The carrier `Set ℝ → ℤ`. -/
abbrev Space : Type := Idx → ℤ

/-- The upper-set (Alexandrov) topology on `Set ℝ → ℤ` for the pointwise order. -/
@[instance_reducible]
def topology : TopologicalSpace Space where
  IsOpen U := ∀ ⦃f g : Space⦄, f ∈ U → f ≤ g → g ∈ U
  isOpen_univ := fun _ _ _ _ ↦ trivial
  isOpen_inter := fun _ _ hs ht _ _ ⟨h1, h2⟩ hle ↦ ⟨hs h1 hle, ht h2 hle⟩
  isOpen_sUnion := fun _ hS _ _ ⟨U, hUS, hfU⟩ hle ↦ ⟨U, hUS, hS U hUS hfU hle⟩

/-- The upper-set Alexandrov space on `Set ℝ → ℤ` is homogeneous. -/
theorem homogeneousSpace : @HomogeneousSpace Space topology := by
  let _ : TopologicalSpace Space := topology
  refine ⟨fun f₀ g₀ ↦ ?_⟩
  let c : Space := g₀ - f₀
  refine ⟨
    { toFun := fun f ↦ f + c
      invFun := fun f ↦ f - c
      left_inv := fun f ↦ by ext i; dsimp; ring
      right_inv := fun f ↦ by ext i; dsimp; ring
      continuous_toFun := continuous_def.2 fun U hU f g hf hle ↦
        hU hf (fun i ↦ Int.add_le_add_right (hle i) (c i))
      continuous_invFun := continuous_def.2 fun U hU f g hf hle ↦
        hU hf (fun i ↦ sub_le_sub_right (hle i) (c i)) }, ?_⟩
  ext i
  change f₀ i + (g₀ i - f₀ i) = g₀ i
  ring

/-- The upper-set Alexandrov space on `Set ℝ → ℤ` is hyperconnected. -/
theorem preirreducibleSpace : @PreirreducibleSpace Space topology := by
  let _ : TopologicalSpace Space := topology
  refine ⟨fun U V hU hV ⟨f, _, hf⟩ ⟨g, _, hg⟩ ↦ ?_⟩
  exact ⟨fun i ↦ max (f i) (g i), trivial,
    hU hf (fun i ↦ le_max_left _ _), hV hg (fun i ↦ le_max_right _ _)⟩

/-- The upper-set Alexandrov space on `Set ℝ → ℤ` is ultraconnected. -/
theorem ultraconnectedSpace : @UltraconnectedSpace Space topology := by
  let _ : TopologicalSpace Space := topology
  refine ⟨fun f g ↦ ⟨fun i ↦ min (f i) (g i), ?_, ?_⟩⟩
  · rw [mem_closure_iff]
    intro U hU hmin
    exact ⟨f, hU hmin (fun i ↦ min_le_left _ _), rfl⟩
  · rw [mem_closure_iff]
    intro U hU hmin
    exact ⟨g, hU hmin (fun i ↦ min_le_right _ _), rfl⟩

/-- The upper-set Alexandrov space on `Set ℝ → ℤ` has weight strictly exceeding `𝔠`. -/
theorem not_weightAtMostContinuum : ¬ @WeightAtMostContinuum Space topology := by
  let _ : TopologicalSpace Space := topology
  rintro ⟨B, hB, hBcard⟩
  -- `x ↦ {U ∈ B | x ∈ U}` is injective on `Space` because `≤` is antisymmetric.
  have hinj : Function.Injective (fun f : Space ↦ ({U : B | f ∈ U.val} : Set B)) := by
    intro f g hfg
    have hle : ∀ x y : Space, ({U : B | x ∈ U.val} : Set B) = {U : B | y ∈ U.val} → x ≤ y := by
      intro x y hxy
      let U : Set Space := {z | x ≤ z}
      have hU_open : IsOpen U := fun _ _ h1 h2 ↦ le_trans h1 h2
      have hxU : x ∈ U := show x ≤ x from le_rfl
      obtain ⟨V, hVB, hxV, hVU⟩ := hB.isOpen_iff.1 hU_open x hxU
      have hyV : y ∈ V := by
        have hmem : (⟨V, hVB⟩ : B) ∈ ({W : B | x ∈ W.val} : Set B) := hxV
        rw [hxy] at hmem
        exact hmem
      exact hVU hyV
    exact le_antisymm (hle f g hfg) (hle g f hfg.symm)
  have hX_le : #Space ≤ 2 ^ #B := by
    have h1 : #Space ≤ #(Set B) := Cardinal.mk_le_of_injective hinj
    rwa [Cardinal.mk_set] at h1
  have hB_pow : (2 : Cardinal) ^ #B ≤ 2 ^ 𝔠 :=
    Cardinal.power_le_power_left (by norm_num) hBcard
  have hIdx_eq : #Idx = 2 ^ 𝔠 := by
    rw [Cardinal.mk_set, Cardinal.mk_real]
  have hX_ge : (2 : Cardinal) ^ #Idx ≤ #Space := by
    classical
    have hinj2 : Function.Injective
        (fun S : Set Idx ↦ (fun i : Idx ↦ if i ∈ S then (1 : ℤ) else 0)) := by
      intro S T hST
      ext i
      have hi := congrFun hST i
      by_cases hS : i ∈ S <;> by_cases hT : i ∈ T <;> simp [hS, hT] at hi ⊢
    have h := Cardinal.mk_le_of_injective hinj2
    rwa [Cardinal.mk_set] at h
  have hlt : (2 : Cardinal) ^ 𝔠 < 2 ^ #Idx := by
    rw [hIdx_eq]
    exact Cardinal.cantor (2 ^ 𝔠)
  exact not_lt_of_ge (hX_ge.trans (hX_le.trans hB_pow)) hlt

end TopologyByExample.SupercontinuumPointwiseInt
