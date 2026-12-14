/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# Resolution of `TBE-OP-11118` and `TBE-OP-11119`

We construct a homogeneous, hyperconnected, ultraconnected space whose weight exceeds the
continuum `𝔠`, resolving both `TBE-OP-11118` and `TBE-OP-11119` affirmatively in ZFC.

Let `I := Set (Set ℝ)` (so `#I = 2^(2^ℵ₀)`) and `X := I → ℤ` equipped with the upper-set
(Alexandrov) topology of the pointwise partial order `f ≤ g ↔ ∀ i, f i ≤ g i`:
* **Homogeneous:** pointwise translation `f ↦ f + c` is an order-automorphism for every `c : X`.
* **Hyperconnected (`PreirreducibleSpace`):** any two nonempty upper sets `U, V` meet at
  `max f g` for `f ∈ U, g ∈ V`.
* **Ultraconnected:** for any `f, g : X`, `min f g` lies in `closure {f} ∩ closure {g}` since
  every upper set containing `min f g` contains both `f` and `g`.
* **Weight `> 𝔠`:** since `≤` is antisymmetric, `X` is `T₀`, so any topological basis `B`
  injectively separates points via `x ↦ {U ∈ B | x ∈ U}`, forcing `#X ≤ 2^(#B)`. Since
  `#X ≥ #I = 2^(2^ℵ₀) > 2^𝔠`, no basis can have `#B ≤ 𝔠`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11118And11119

private abbrev Idx : Type := Set ℝ

private abbrev X : Type := Idx → ℤ

/-- The upper-set (Alexandrov) topology on `X = (Set (Set ℝ) → ℤ)` for the pointwise order. -/
private abbrev instTopX : TopologicalSpace X where
  IsOpen U := ∀ ⦃f g : X⦄, f ∈ U → f ≤ g → g ∈ U
  isOpen_univ := fun _ _ _ _ ↦ trivial
  isOpen_inter := fun _ _ hs ht _ _ ⟨h1, h2⟩ hle ↦ ⟨hs h1 hle, ht h2 hle⟩
  isOpen_sUnion := fun _ hS _ _ ⟨U, hUS, hfU⟩ hle ↦ ⟨U, hUS, hS U hUS hfU hle⟩

private theorem homogeneousSpace_X : @HomogeneousSpace X instTopX := by
  let _ : TopologicalSpace X := instTopX
  refine ⟨fun f₀ g₀ ↦ ?_⟩
  let c : X := g₀ - f₀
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

private theorem preirreducibleSpace_X : @PreirreducibleSpace X instTopX := by
  let _ : TopologicalSpace X := instTopX
  refine ⟨fun U V hU hV ⟨f, _, hf⟩ ⟨g, _, hg⟩ ↦ ?_⟩
  exact ⟨fun i ↦ max (f i) (g i), trivial,
    hU hf (fun i ↦ le_max_left _ _), hV hg (fun i ↦ le_max_right _ _)⟩

private theorem ultraconnectedSpace_X : @UltraconnectedSpace X instTopX := by
  let _ : TopologicalSpace X := instTopX
  refine ⟨fun f g ↦ ⟨fun i ↦ min (f i) (g i), ?_, ?_⟩⟩
  · rw [mem_closure_iff]
    intro U hU hmin
    exact ⟨f, hU hmin (fun i ↦ min_le_left _ _), rfl⟩
  · rw [mem_closure_iff]
    intro U hU hmin
    exact ⟨g, hU hmin (fun i ↦ min_le_right _ _), rfl⟩

private theorem not_weightAtMostContinuum_X : ¬ @WeightAtMostContinuum X instTopX := by
  let _ : TopologicalSpace X := instTopX
  rintro ⟨B, hB, hBcard⟩
  -- `x ↦ {U ∈ B | x ∈ U}` is injective on `X` because `≤` is antisymmetric.
  have hinj : Function.Injective (fun f : X ↦ ({U : B | f ∈ U.val} : Set B)) := by
    intro f g hfg
    have hle : ∀ x y : X, ({U : B | x ∈ U.val} : Set B) = {U : B | y ∈ U.val} → x ≤ y := by
      intro x y hxy
      let U : Set X := {z | x ≤ z}
      have hU_open : IsOpen U := fun _ _ h1 h2 ↦ le_trans h1 h2
      have hxU : x ∈ U := show x ≤ x from le_rfl
      obtain ⟨V, hVB, hxV, hVU⟩ := hB.isOpen_iff.1 hU_open x hxU
      have hyV : y ∈ V := by
        have hmem : (⟨V, hVB⟩ : B) ∈ ({W : B | x ∈ W.val} : Set B) := hxV
        rw [hxy] at hmem
        exact hmem
      exact hVU hyV
    exact le_antisymm (hle f g hfg) (hle g f hfg.symm)
  have hX_le : #X ≤ 2 ^ #B := by
    have h1 : #X ≤ #(Set B) := Cardinal.mk_le_of_injective hinj
    rwa [Cardinal.mk_set] at h1
  have hB_pow : (2 : Cardinal) ^ #B ≤ 2 ^ 𝔠 :=
    Cardinal.power_le_power_left (by norm_num) hBcard
  have hIdx_eq : #Idx = 2 ^ 𝔠 := by
    rw [Cardinal.mk_set, Cardinal.mk_real]
  have hX_ge : (2 : Cardinal) ^ #Idx ≤ #X := by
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

/-- Resolution of `TBE-OP-11118`: the upper-set Alexandrov space on `Set (Set ℝ) → ℤ` is
homogeneous, hyperconnected, and has weight exceeding `𝔠`. -/
theorem curated100Frontier11118 : Curated100Frontier11118 :=
  ⟨X, instTopX, homogeneousSpace_X, preirreducibleSpace_X, not_weightAtMostContinuum_X⟩

/-- Resolution of `TBE-OP-11119`: the same space is homogeneous, ultraconnected, and has weight
exceeding `𝔠`. -/
theorem curated100Frontier11119 : Curated100Frontier11119 :=
  ⟨X, instTopX, homogeneousSpace_X, ultraconnectedSpace_X, not_weightAtMostContinuum_X⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11118And11119
