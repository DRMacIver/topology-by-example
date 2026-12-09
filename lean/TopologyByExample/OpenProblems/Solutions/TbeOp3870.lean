/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.StrongD.Space

/-!
# A `T₀` space with no strong `d`-reflection

Problem TBE-OP-3870 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 8.12) asks whether the category of strong `d`-spaces is reflective in the category of
`T₀` spaces. Jin, Miao and Li (arXiv:2109.11299, preprint, Theorem 3.7 and Theorem 3.8) answered
no: the `T₀` space `Q` of their Example 3.5 has no strong `d`-reflection. This file formalizes
that theorem with the spaces `Q = Pt false Empty`, `P = Pt false Unit` and `M = Pt false Bool` of
`StrongD.Space`, where `P` and `M` are shown to be strong `d`-spaces. The negative answer is also
stated, with a different argument, by C. Shen, X. Xi and D. Zhao, *The reflectivity of some
categories of `T₀` spaces in domain theory*, Rocky Mountain J. Math. 54 (2024), Corollary 3.5
(numbering of the arXiv version arXiv:2110.01138, whose statement was read).

Suppose `μ : Q → R` is a reflection into a strong `d`-space `R`. The points `μ(n)` increase with
supremum `μ(ω)`, because `ω` lies in the closure of the chain. Applying the strong `d` property of
`R` to the directed set of the `μ(n)`, the point `μ(a)` and the empty open set gives a point `b`
above `μ(ω)` and `μ(a)`, since each `↑μ(n) ∩ ↑μ(a)` contains `μ(aₙ)`. The map `f* : R → P`
extending the inclusion `f : Q → P` is monotone, so `f*(b)` lies above `ω` and `a`, hence is the
top point `β` of `P`. Composing `f*` with the two maps `i, h : P → M` that send `β` to `β` and to
`α` and fix `Q` gives two continuous extensions of the inclusion `Q → M`. By uniqueness they
agree, so `β = i(f*(b)) = h(f*(b)) = α`, a contradiction.

The proof departs from the paper in two ways. The paper finds `b` in the closure of the image of
`μ`, using the complement of that closure as the open set, and then shows (its Claim 3) that `P`
is homeomorphic to the reflection; neither is needed for the contradiction, so here the open set
is empty and the homeomorphism is not constructed. The paper checks continuity of `h` in four
cases; here `i` and `h` are both instances of the relabelling map `Pt.map`, whose continuity is
proved once.

The arXiv version of the paper of Jin, Miao and Li was read directly in writing this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3870

open TopologyByExample.OpenProblems.SpmAndArxivSurveys
open TopologyByExample.OpenProblems.Solutions.StrongD
open Pt

/-- The space `Q` of Jin–Miao–Li's Example 3.5. -/
abbrev Q : Type := Pt false Empty

/-- The space `P` of Jin–Miao–Li's Example 3.4. -/
abbrev P : Type := Pt false Unit

/-- The space `M` of Jin–Miao–Li's Example 3.6; `top true` is `β` and `top false` is `α`. -/
abbrev M : Type := Pt false Bool

/-- Continuous maps preserve the specialization order. -/
theorem specLe_map {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {g : X → Y}
    (hg : Continuous g) {x y : X} (h : SpecLe x y) : SpecLe (g x) (g y) := by
  rw [SpecLe, ← specializes_iff_mem_closure] at h ⊢
  exact h.map hg

/-- The space `Q` has no strong `d`-reflection. -/
theorem not_isReflectionIn {R : Type} [TopologicalSpace R] (μ : Q → R) :
    ¬ IsReflectionIn (fun Y t ↦ @IsStrongDSpace Y t) Q R μ := by
  rintro ⟨hR, hμ, huniv⟩
  have hmono {x y : Q} (h : x ≤ y) : SpecLe (μ x) (μ y) := specLe_map hμ (Pt.specLe_iff.2 h)
  -- `μ(ω)` is the least upper bound of the `μ(n)`
  have hlub (z : R) (hz : ∀ i, SpecLe (μ (nat i)) z) : SpecLe (μ omega) z := by
    have hcl : IsClosed (μ ⁻¹' closure {z}) := isClosed_closure.preimage hμ
    have hsub : range nat ⊆ μ ⁻¹' closure {z} := range_subset_iff.2 hz
    exact closure_minimal hsub hcl omega_mem_closure
  -- a common upper bound `b` of `μ(ω)` and `μ(a)`
  obtain ⟨b, hb₁, hb₂⟩ : ∃ b, SpecLe (μ omega) b ∧ SpecLe (μ a) b := by
    by_contra hno
    push Not at hno
    have hdir : DirectedOn SpecLe (range (fun i ↦ μ (nat i))) := by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
      exact ⟨_, ⟨max i j, rfl⟩, hmono (nat_le_nat (le_max_left i j)),
        hmono (nat_le_nat (le_max_right i j))⟩
    have hsub : {z : R | (∀ e ∈ range (fun i ↦ μ (nat i)), SpecLe e z) ∧ SpecLe (μ a) z} ⊆
        ∅ := by
      rintro z ⟨hz, hza⟩
      exact hno z (hlub z fun i ↦ hz _ ⟨i, rfl⟩) hza
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ :=
      hR.2 (range fun i ↦ μ (nat i)) (μ a) ∅ ⟨μ (nat 0), 0, rfl⟩ hdir isOpen_empty hsub
    exact hn ⟨hmono (show (nat n : Q) ≤ an n from Nat.le_refl n),
      hmono (show a ≤ an n from trivial)⟩
  -- the extension `f*` of the inclusion `f : Q → P`
  have hP : IsStrongDSpace P := Pt.isStrongDSpace
  have hM : IsStrongDSpace M := Pt.isStrongDSpace
  obtain ⟨fs, ⟨hfs, hfsμ⟩, -⟩ := huniv P hP (map Empty.elim) (continuous_map _)
  have hfb : fs b = top () := by
    have h₁ := Pt.specLe_iff.1 (specLe_map hfs hb₁)
    have h₂ := Pt.specLe_iff.1 (specLe_map hfs hb₂)
    have e₁ : fs (μ omega) = omega := congrFun hfsμ omega
    have e₂ : fs (μ a) = a := congrFun hfsμ a
    rw [e₁] at h₁
    rw [e₂] at h₂
    generalize fs b = y at h₁ h₂
    cases y <;> simp_all [le_def, Le]
  -- two extensions of the inclusion `Q → M`
  have hg : Continuous (map (fine := false) (Empty.elim : Empty → Bool)) := continuous_map _
  obtain ⟨g₀, -, huniq⟩ := huniv M hM _ hg
  have hext (φ : Unit → Bool) : map φ ∘ fs = g₀ := by
    refine huniq _ ⟨(continuous_map φ).comp hfs, ?_⟩
    rw [Function.comp_assoc, hfsμ]
    funext x
    cases x with
    | top e => exact e.elim
    | _ => rfl
  have := congrFun ((hext fun _ ↦ true).trans (hext fun _ ↦ false).symm) b
  simp [hfb, map] at this

/-- **TBE-OP-3870** fails: the strong `d`-spaces are not reflective in `T₀` spaces, since the
`T₀` space `Q` of Jin–Miao–Li's Example 3.5 has no strong `d`-reflection. -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoStrongDSpacesReflectiveInTop0 := fun h ↦ by
  obtain ⟨R, _, μ, hμ⟩ := h Q
  exact not_isReflectionIn μ hμ

end TopologyByExample.OpenProblems.Solutions.TbeOp3870
