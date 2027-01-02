/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectTransfer
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Book
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Completeness of a smaller product on codes

The iterands of a finite support iteration are given as relations on a fixed set of codes, with a
decoding map onto the conditions of a product. Let the codes of the small product be codes of the
large one with the same values. Then the small relation is the restriction of the large one, two
small codes have a common extension in one relation exactly if they have one in the other, and every
predense set of small codes in the small model is predense among all codes.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Book

variable {V₀ V : Set ZFSet.{u}} [TransitiveModel V₀] [TransitiveModel V]
  {X C I₀ T₀ Y₀ I T Y W₀ R₀ W R B x y : ZFSet.{u}}

/-- Two codes have a common extension. -/
def Joined (W R x y : ZFSet.{u}) : Prop :=
  ∃ z ∈ W, ZFSet.pair z x ∈ R ∧ ZFSet.pair z y ∈ R

/-- Codes have a common extension exactly if their values are compatible. -/
theorem joined_iff (D : Presentation V W R) (hx : x ∈ W) (hy : y ∈ W) :
    Joined W R x y ↔ D.Q.Compat (apply D.π x) (apply D.π y) := by
  constructor
  · rintro ⟨z, hz, h1, h2⟩
    exact ⟨_, apply_mem_codomain D.func hz, (D.order z hz x hx).1 h1, (D.order z hz y hy).1 h2⟩
  rintro ⟨r, hr, h1, h2⟩
  obtain ⟨z, hz, rfl⟩ := D.onto r hr
  exact ⟨z, hz, (D.order z hz x hx).2 h1, (D.order z hz y hy).2 h2⟩

/-- The two relations present the products of the factors, and small codes keep their values. -/
structure Coded (D₀ : Presentation V₀ W₀ R₀) (D : Presentation V W R) (hI₀ : I₀ ∈ V₀)
    (hT₀ : T₀ ∈ V₀) (hf₀ : ZFSet.IsFunc I₀ Y₀ T₀) (hI : I ∈ V) (hT : T ∈ V)
    (hf : ZFSet.IsFunc I Y T) : Prop where
  small : D₀.Q = (Factor.array hI₀ hT₀ hf₀).product
  large : D.Q = (Factor.array hI hT hf).product
  codes : W₀ ⊆ W
  value : ∀ x ∈ W₀, apply D.π x = apply D₀.π x

namespace Coded

variable {D₀ : Presentation V₀ W₀ R₀} {D : Presentation V W R} {hI₀ : I₀ ∈ V₀} {hT₀ : T₀ ∈ V₀}
  {hf₀ : ZFSet.IsFunc I₀ Y₀ T₀} {hI : I ∈ V} {hT : T ∈ V} {hf : ZFSet.IsFunc I Y T}
  (c : Coded D₀ D hI₀ hT₀ hf₀ hI hT hf) (h : Inside V₀ V X C I₀ T₀ I T)

include c

theorem value_mem (hx : x ∈ W₀) : apply D₀.π x ∈ (Factor.array hI₀ hT₀ hf₀).product.P :=
  c.small ▸ apply_mem_codomain D₀.func hx

include h

/-- The small relation is the restriction of the large one. -/
theorem order_iff (hx : x ∈ W₀) (hy : y ∈ W₀) : ZFSet.pair x y ∈ R ↔ ZFSet.pair x y ∈ R₀ := by
  rw [D.order x (c.codes hx) y (c.codes hy), D₀.order x hx y hy, c.value x hx, c.value y hy,
    c.small, c.large]
  exact h.le_product_iff (c.value_mem hx) (c.value_mem hy)

/-- Common extensions may be found among the small codes. -/
theorem joined (hx : x ∈ W₀) (hy : y ∈ W₀) : Joined W R x y ↔ Joined W₀ R₀ x y := by
  rw [joined_iff D (c.codes hx) (c.codes hy), joined_iff D₀ hx hy, c.value x hx, c.value y hy,
    c.small, c.large]
  exact h.compat_product (c.value_mem hx) (c.value_mem hy)

/-- **Transfer of predense sets of codes.** -/
theorem predense (hO : ∀ α ∈ V, ZFSet.IsOrdinal α → α ∈ V₀) (hS : Supply V₀ X C I₀) (hB : B ∈ V₀)
    (hBW : B ⊆ W₀) (hpre : ∀ y ∈ W₀, ∃ b ∈ B, Joined W₀ R₀ b y) :
    ∀ y ∈ W, ∃ b ∈ B, Joined W R b y := by
  intro y hy
  have h1 := D₀.mem
  let 𝒟 := ZFSet.sep (fun q ↦ ∃ b ∈ B, apply D₀.π b = q) D₀.Q.P
  have h𝒟 : 𝒟 ∈ V₀ := sep_mem_of_definable (by zfdef) D₀.Q.P_mem
  obtain ⟨d, hd, hdy⟩ := h.predense (hI₀ := hI₀) (hT₀ := hT₀) (hf₀ := hf₀) (hI := hI) (hT := hT)
    (hf := hf) (q := apply D.π y) hO hS h𝒟 (c.small ▸ ZFSet.sep_subset) (fun p hp ↦ by
      obtain ⟨z, hz, rfl⟩ := D₀.onto p (c.small ▸ hp)
      obtain ⟨b, hb, hbz⟩ := hpre z hz
      exact ⟨_, ZFSet.mem_sep.2 ⟨apply_mem_codomain D₀.func (hBW hb), b, hb, rfl⟩,
        c.small ▸ (joined_iff D₀ (hBW hb) hz).1 hbz⟩) (c.large ▸ apply_mem_codomain D.func hy)
  obtain ⟨-, b, hb, rfl⟩ := ZFSet.mem_sep.1 hd
  refine ⟨b, hb, (joined_iff D (c.codes (hBW hb)) hy).2 ?_⟩
  rw [c.value b (hBW hb), c.large]
  exact hdy

assert_standard_axioms order_iff
assert_standard_axioms joined
assert_standard_axioms predense

end Coded

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project
