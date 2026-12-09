/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# TBE-OP-4794: A `T₀` `θ`-topology is necessarily `T₁`

We disprove `QagtPartQ3.GansterJafariThetaTopologyT0NotT1` (Ganster–Jafari, QAGT 39(2),
Question 2.2, p. 2): there is no topological space `(X, τ)` whose `θ`-topology `(X, τ_θ)` is `T₀`
yet fails to be `T₁`.

## Proof

For any topological space `(X, τ)` and points `x, y : X`, the relation `x ∈ thetaClosure {y}` is
symmetric: if `x ∉ closure V` for an open neighborhood `V` of `y`, then `U = (closure V)ᶜ` is an
open neighborhood of `x` disjoint from `V`, whence `y ∉ closure U`. By monotonicity of
`thetaClosure`, any two points with `x ∈ thetaClosure {y}` belong to the exact same `θ`-open sets,
and therefore (by induction on `TopologicalSpace.GenerateOpen`) to the exact same open sets of
`thetaTop X`. If `(X, thetaTop X)` is `T₀`, this forces `x = y`. Hence `thetaClosure {y} = {y}`
for every `y : X`, so `{y}ᶜ` is `θ`-open and `(X, thetaTop X)` is `T₁`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4794

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Set

/-- Membership in `thetaClosure {y}` is symmetric. -/
lemma mem_thetaClosure_singleton_symm {X : Type} [TopologicalSpace X] {x y : X}
    (hxy : x ∈ thetaClosure ({y} : Set X)) : y ∈ thetaClosure ({x} : Set X) := by
  intro V hVo hyV
  by_contra h
  have hxcl : x ∉ closure V := fun hx ↦ h ⟨x, rfl, hx⟩
  have hUo : IsOpen (closure V)ᶜ := isClosed_closure.isOpen_compl
  obtain ⟨z, hz1, hz2⟩ := hxy (closure V)ᶜ hUo hxcl
  rw [mem_singleton_iff] at hz1
  subst hz1
  obtain ⟨w, hwV, hwU⟩ := mem_closure_iff.mp hz2 V hVo hyV
  exact hwU (subset_closure hwV)

/-- If `x ∈ thetaClosure {y}`, then `x` and `y` belong to the same `θ`-open sets. -/
lemma mem_iff_of_mem_thetaClosure_singleton {X : Type} [TopologicalSpace X] {x y : X}
    (hxy : x ∈ thetaClosure ({y} : Set X)) {W : Set X}
    (hWo : @IsOpen X (thetaTop X) W) : x ∈ W ↔ y ∈ W := by
  have hyx : y ∈ thetaClosure ({x} : Set X) := mem_thetaClosure_singleton_symm hxy
  induction hWo with
  | basic U hU =>
    constructor
    · intro hxU
      by_contra hyU
      have hsub : thetaClosure ({y} : Set X) ⊆ thetaClosure Uᶜ := by
        intro z hz V hVo hzV
        obtain ⟨w, hw1, hw2⟩ := hz V hVo hzV
        rw [mem_singleton_iff] at hw1
        exact ⟨w, hw1 ▸ hyU, hw2⟩
      have hxUc : x ∈ Uᶜ := hU ▸ hsub hxy
      exact hxUc hxU
    · intro hyU
      by_contra hxU
      have hsub : thetaClosure ({x} : Set X) ⊆ thetaClosure Uᶜ := by
        intro z hz V hVo hzV
        obtain ⟨w, hw1, hw2⟩ := hz V hVo hzV
        rw [mem_singleton_iff] at hw1
        exact ⟨w, hw1 ▸ hxU, hw2⟩
      have hyUc : y ∈ Uᶜ := hU ▸ hsub hyx
      exact hyUc hyU
  | univ => exact Iff.rfl
  | inter _ _ _ _ ih1 ih2 => exact ih1.and ih2
  | sUnion S _ ih =>
    simp only [mem_sUnion]
    exact exists_congr fun s ↦ and_congr_right fun hs ↦ ih s hs

/-- **TBE-OP-4794** fails: if `(X, τ_θ)` is `T₀`, then `(X, τ_θ)` is necessarily `T₁`. -/
theorem disproved : ¬ QagtPartQ3.GansterJafariThetaTopologyT0NotT1 := by
  rintro ⟨X, t, hT0, hnotT1⟩
  apply hnotT1
  have hopen : ∀ y : X, @IsOpen X (thetaTop X) ({y} : Set X)ᶜ := by
    intro y
    apply TopologicalSpace.GenerateOpen.basic
    change @thetaClosure X t ({y}ᶜᶜ : Set X) = ({y}ᶜᶜ : Set X)
    rw [compl_compl]
    ext x
    constructor
    · intro hxy
      have hsep : @Inseparable X (thetaTop X) x y :=
        (@inseparable_iff_forall_isOpen X (thetaTop X) x y).mpr fun W hWo ↦
          mem_iff_of_mem_thetaClosure_singleton hxy hWo
      exact @Inseparable.eq X (thetaTop X) hT0 x y hsep
    · rintro rfl U _ hxU
      exact ⟨x, rfl, @subset_closure X t U x hxU⟩
  let _ : TopologicalSpace X := thetaTop X
  exact ⟨fun y ↦ isOpen_compl_iff.mp (hopen y)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4794
