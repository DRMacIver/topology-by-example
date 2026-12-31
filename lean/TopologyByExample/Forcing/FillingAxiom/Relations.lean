/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FillingAxiom.Model

/-!
# The first-order test for a filling relation

The syntax for the axiom quantifies over arbitrary tables. The preservation property
only tests tables of pairs in the appropriate product. Intersecting with this product
shows that the two versions have the same meaning.

The formula for the axiom was written by Claude (Anthropic's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Filling

open TransitiveModel

open PureDelta0 in
theorem fillsRel_def (o w f X : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ FillsRelAt T (ρ o) (ρ w) (ρ f) (ρ X)) :=
  PureFormula.all ((ball (w + 1) (bex (w + 2) (bex (w + 3) ((mem 2 1).and
    (pair_mem 1 0 3))))).imp
    (ball (o + 1) (bex (o + 2) ((mem 1 0).and (bex (w + 3) (ball 1 (bex (w + 5) (bex (w + 6)
      ((pair_mem 1 0 6).and ((pureDelta0_val (f + 7) 1 4 2).and
        (pair_mem 3 0 (X + 7)))))))))))).toPureFormula

/-- Test a relation for filling using only the given parameter and the width. -/
@[expose] def RelTest (f w : ZFSet.{u}) (N : Set ZFSet.{u}) (R : ZFSet.{u}) : Prop :=
  ∀ o ∈ N, o = ZFSet.omega → FillsRelAt N o w f R

theorem relTest_formula : PureFormula.{u} (fun N ρ ↦ RelTest (ρ 2) (ρ 1) N (ρ 0)) :=
  ((PureDelta0.isOmega 0).toPureFormula.imp (fillsRel_def 0 2 3 1)).all

theorem RelTest.anti {N M : Set ZFSet.{u}} {f w R : ZFSet.{u}} (h : RelTest f w N R)
    (hs : M ⊆ N) : RelTest f w M R := fun o ho he U hu ↦ h o (hs ho) he U (hs hu)

theorem relTest_iff {N : Set ZFSet.{u}} [TransitiveModel N] {f w R : ZFSet.{u}}
    (hw : w ∈ N) : RelTest f w N R ↔ FillsRel N w f w R := by
  refine ⟨fun h W hW _ ↦ h _ omega_mem rfl W hW, ?_⟩
  rintro h _ _ rfl W hW hu k hk
  obtain ⟨n, hn, hl, r, hr, hh⟩ := h _ (inter_mem hW (prod_mem hw hw))
    (fun _ hi ↦ (ZFSet.mem_inter.mp hi).2) (fun γ hγ ↦ by
      obtain ⟨ξ, hξ, p, hp, hγξ, hi⟩ := hu γ hγ
      exact ⟨ξ, hξ, p, hp, hγξ, ZFSet.mem_inter.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hξ, hp⟩⟩⟩)
    k hk
  refine ⟨n, hn, hl, r, hr, fun v hv ↦ ?_⟩
  obtain ⟨ξ, hξ, p, hp, hi, hx⟩ := hh v hv
  exact ⟨ξ, hξ, p, hp, (ZFSet.mem_inter.mp hi).1, hx⟩

end TopologyByExample.Forcing.Filling
