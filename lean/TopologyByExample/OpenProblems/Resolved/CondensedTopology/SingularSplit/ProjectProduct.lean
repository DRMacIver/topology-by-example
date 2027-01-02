/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectTransfer
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectStep
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ColoredStep
import TopologyByExample.Forcing.Extension.Model
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Completeness of a smaller product step

The iterands of two iterations are products of compact-promise factors. The smaller one has fewer
labels, and its promises are those of the smaller extension. If the colors of old reals agree and
if the smaller extension has enough new reals of a single color, then the smaller iteration is
completely embedded in the larger one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project

open Forcing Forcing.TransitiveModel SplitModel SplitModel.TraceFamily

section Tables

variable {V₀ V : Set ZFSet.{u}} [TransitiveModel V₀] [TransitiveModel V]
  {X X' C C' I₀ T₀ I T a K : ZFSet.{u}}

/-- The color test on fewer points. -/
theorem colors_mono (h : Colors X' C' a K) (hX : ∀ x ∈ K, x ∈ X → x ∈ X')
    (hC : ∀ x ∈ K, x ∈ X → apply C x = apply C' x) : Colors X C a K := by
  constructor
  · refine h.1.subset ?_
    rintro - ⟨x, ⟨hx, hxX⟩, rfl⟩
    exact ⟨x, ⟨hx, hX x hx hxX⟩, (hC x hx hxX).symm⟩
  exact h.2.subset fun x hx ↦ ⟨hx.1, hX x hx.1 hx.2.1, hC x hx.1 hx.2.1 ▸ hx.2.2⟩

/-- **The hypotheses of the transfer from tables of colors.** The large table tests the points of
a set `X'`, and the small one tests those points of it which belong to the small model. On these
points the colors agree. -/
theorem Inside.of_colors (hV : V₀ ⊆ V) (hX : X ∈ V₀) (hC : C ∈ V₀) (hI₀ : I₀ ∈ V₀) (hI : I₀ ⊆ I)
    (hXX : X ⊆ X') (hXV : ∀ x ∈ cantorRealsIn V₀, x ∈ X' → x ∈ X)
    (hCC : ∀ x ∈ X, apply C x = apply C' x)
    (hsmall : ∀ a ∈ I₀, ∀ K, K ∈ apply T₀ a ↔ (K ∈ V₀ ∧ K ⊆ cantorRealsIn V₀) ∧
      IsCountableIn V₀ K ∧ Closed V₀ K ∧ Colors X C a K)
    (hlarge : ∀ a ∈ I₀, ∀ K, K ∈ apply T a ↔ (K ∈ V ∧ K ⊆ cantorRealsIn V) ∧
      IsCountableIn V K ∧ Closed V K ∧ Colors X' C' a K)
    (hprom : ∀ a ∈ I₀, Factor.Promises V (apply T a)) : Inside V₀ V X C I₀ T₀ I T where
  model := hV
  test := hX
  color := hC
  labels := hI
  small a ha := ZFSet.ext fun K ↦ (hsmall a ha K).trans (family_iff hX hC (trans hI₀ ha)).symm
  up a ha K hK := by
    obtain ⟨⟨h1, h2⟩, h3, h4, h5⟩ := (hsmall a ha K).1 hK
    refine (hlarge a ha K).2 ⟨⟨hV h1, fun x hx ↦ ?_⟩, h3.mono hV, closed_up hV h1 h2 h3 h4,
      colors_mono h5 (fun x hx hx' ↦ hXV x (h2 hx) hx') fun x hx hx' ↦
        (hCC x (hXV x (h2 hx) hx')).symm⟩
    exact mem_cantorRealsIn.2 ⟨hV (mem_cantorRealsIn.1 (h2 hx)).1, (mem_cantorRealsIn.1 (h2 hx)).2⟩
  large a ha K hK :=
    let ⟨h1, h2, h3, _⟩ := (hlarge a ha K).1 hK
    ⟨h1, h2, h3⟩
  promises := hprom
  trace a ha K hK := (colors_iff hX hC (trans hI₀ ha)).1
    (colors_mono ((hlarge a ha K).1 hK).2.2.2 (fun _ _ h ↦ hXX h) fun x _ ↦ hCC x)

assert_standard_axioms Inside.of_colors

end Tables

section Iterands

variable {M : CTM.{u}} {R P : ForcingPoset M.carrier} {i : CompleteEmbedding R P}
  {I₀ I : ZFSet.{u}} {T₀ : R.Name} {T : P.Name} {Q₀ : ForcedPosetData M R} {Q : ForcedPosetData M P}

/-- What has to be known in the extension by `G`. The iterands are the products of the factors given
by the two tables, the small table is a part of the large one, and there are enough new reals of a
single color in the small extension. -/
def Admits (i : CompleteEmbedding R P) (hI₀ : I₀ ∈ M.carrier) (hI : I ∈ M.carrier) (T₀ : R.Name)
    (T : P.Name) (Q₀ : ForcedPosetData M R) (Q : ForcedPosetData M P) : Prop :=
  ∀ G, ∀ hG : IsGeneric P G,
    let hr := i.preimage_isGeneric hG
    ∃ hf₀ : ZFSet.IsFunc I₀ (ran (T₀.eval hr)) (T₀.eval hr),
    ∃ hf : ZFSet.IsFunc I (ran (T.eval hG)) (T.eval hG),
      Q₀.eval hr = (Factor.inExtension hr hI₀ T₀ hf₀).product ∧
      Q.eval hG = (Factor.inExtension hG hI T hf).product ∧
      ∃ X C, Inside (M.extend R hr).carrier (M.extend P hG).carrier X C I₀ (T₀.eval hr) I
        (T.eval hG) ∧ Supply (M.extend R hr).carrier X C I₀

/-- **The smaller product is nested in the larger one.** -/
theorem Nested.of_admits {hI₀ : I₀ ∈ M.carrier} {hI : I ∈ M.carrier}
    (h : Admits i hI₀ hI T₀ T Q₀ Q) : Nested i Q₀ Q where
  one G hG := by
    obtain ⟨hf₀, hf, h₀, h₁, -⟩ := h G hG
    rw [h₀, h₁]
    rfl
  le G hG p q hpq := by
    obtain ⟨hf₀, hf, h₀, h₁, X, C, hi, -⟩ := h G hG
    rw [h₀] at hpq
    rw [h₁]
    exact hi.le_product hpq
  compat G hG p hp q hq hpq := by
    obtain ⟨hf₀, hf, h₀, h₁, X, C, hi, -⟩ := h G hG
    rw [h₀] at hp hq ⊢
    rw [h₁] at hpq
    exact (hi.compat_product hp hq).1 hpq
  predense G hG D hD hsub hpre q hq := by
    obtain ⟨hf₀, hf, h₀, h₁, X, C, hi, hs⟩ := h G hG
    rw [h₀] at hsub hpre
    rw [h₁] at hq ⊢
    refine hi.predense (fun α hα ho ↦ ?_) hs hD hsub hpre hq
    exact (isOrdinal_mem_genericExtension_iff (i.preimage_isGeneric hG) ho).2
      ((isOrdinal_mem_genericExtension_iff hG ho).1 hα)

assert_standard_axioms Nested.of_admits

/-- **Completeness of a smaller stage.** If the first steps are completely embedded and the iterands
are products as above, then the two-step orders are completely embedded. The embedding extends the
given one, and it keeps the value of the second coordinate. -/
theorem Admits.exists_embedding {hI₀ : I₀ ∈ M.carrier} {hI : I ∈ M.carrier}
    (h : Admits i hI₀ hI T₀ T Q₀ Q) :
    ∃ j : CompleteEmbedding (twoStepPoset M R Q₀) (twoStepPoset M P Q),
      (∀ r ∈ R.P, apply j.fn (apply (twoStepFstEmbedding M R Q₀).fn r) =
        apply (twoStepFstEmbedding M P Q).fn (apply i.fn r)) ∧
      ∀ r σ, ZFSet.pair r σ ∈ twoStepP M R Q₀ → ∃ τ ∈ Q.B,
        apply j.fn (ZFSet.pair r σ) = ZFSet.pair (apply i.fn r) τ ∧
        ∀ G, IsGeneric P G → apply i.fn r ∈ G → val G τ = val (i.preimage G) σ :=
  (Nested.of_admits h).exists_embedding

assert_standard_axioms Admits.exists_embedding

end Iterands

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project
