/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Language
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Nice

/-!
# The maximum principle for uniform requirements

Collection bounds the names needed for witnesses in the individual
generic extensions. We mix those names over a maximal antichain to
obtain one witness for all extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {p a b c d : ZFSet.{u}}

/-- Mix any definable dense relation between conditions and internal names. -/
theorem mix {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R)
    (h : ∀ p ∈ P.P, ∃ q, P.Le q p ∧ ∃ a, Name P a ∧ R q a) :
    ∃ b, Name P b ∧ ∀ G, IsGeneric P G →
      ∃ q ∈ G, ∃ a, Name P a ∧ R q a ∧ val G b = val G a := by
  let D := ZFSet.sep (fun q ↦ ∃ a ∈ M.carrier, IsName P.P a ∧ R q a) P.P
  have hN := definable1_isName P.P_mem
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef [hN, hR]) P.P_mem
  have hS : Definable2 M.carrier (fun q a ↦ IsName P.P a ∧ R q a) := by zfdef [hN, hR]
  obtain ⟨B, hB, hb⟩ := collection_of_definable hS hD (fun _ hq ↦ (ZFSet.mem_sep.mp hq).2)
  let X := ZFSet.sep (IsName P.P) B
  have hX : X ∈ M.carrier := sep_mem_of_definable hN hB
  have hn : ∀ a ∈ X, IsName P.P a := fun _ ha ↦ (ZFSet.mem_sep.mp ha).2
  obtain ⟨A, b, hA, ha, hgood, hpred, hbm, hbn⟩ := mixName_exists M P P.one_mem_P hX hn hR
    (fun p hp _ ↦ by
      obtain ⟨q, hq, a, han, hra⟩ := h p hp
      obtain ⟨a', ha', hn', hr'⟩ := hb q
        (ZFSet.mem_sep.mpr ⟨hq.mem_left, a, han.mem, han.isName, hra⟩)
      exact ⟨q, hq.mem_left, hq, a', ZFSet.mem_sep.mpr ⟨ha', hn'⟩, hr'⟩)
  refine ⟨b, ⟨hbm, hbn⟩, fun G hG ↦ ?_⟩
  have hd : Definable1 M.carrier (fun u ↦ ∃ q ∈ A, P.Le u q) := by zfdef [definable_le P]
  obtain ⟨u, hu, ⟨q, hq, hl⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd
    (fun p _ hp ↦ by
      obtain ⟨q, hq, u, hu, hup, huq⟩ := hpred p hp
      exact ⟨u, hu, hup, q, hq, huq⟩)
  have hqg := hG.upward hu (ha.1 hq) hl
  obtain ⟨-, a, hax, hr, he⟩ := hgood q hq
  have ham := trans hX hax
  exact ⟨q, hqg, a, ⟨ham, hn _ hax⟩, hr, (truth_eq hG hbm ham hbn (hn _ hax)).mpr
    ⟨q, hqg, he⟩⟩

namespace Requirement

variable (R : Requirement.{u})

/-- One name meets a four-place requirement with three named parameters. -/
theorem witness (β γ δ : P.Name)
    (h : ∀ G (hg : IsGeneric P G), ∃ x ∈ (M.extend _ hg).carrier,
      R.test (M.extend _ hg).carrier x (β.eval hg) (γ.eval hg) (δ.eval hg)) :
    ∃ σ : P.Name, ∀ G (hg : IsGeneric P G),
      R.test (M.extend _ hg).carrier (σ.eval hg) (β.eval hg) (γ.eval hg) (δ.eval hg) :=
  P.witness (ForcingPoset.Name.env [β, γ, δ])
    (fun V _ x ρ ↦ R.test V x (ρ 0) (ρ 1) (ρ 2)) R.uniform h

variable (hb : Name P b) (hc : Name P c) (hd : Name P d)
include hb hc hd

/-- If the first argument can be supplied in every extension, one name works uniformly. -/
theorem maximum (h : ∀ G, ∀ hG : IsGeneric P G, ∃ x ∈ (M.extend _ hG).carrier,
    R.test (M.extend _ hG).carrier x (val G b) (val G c) (val G d)) :
    ∃ a, Name P a ∧ ∀ G, ∀ hG : IsGeneric P G,
      R.test (M.extend _ hG).carrier (val G a) (val G b) (val G c) (val G d) := by
  obtain ⟨σ, hσ⟩ := R.witness (P := P) ⟨b, hb.mem, hb.isName⟩ ⟨c, hc.mem, hc.isName⟩
    ⟨d, hd.mem, hd.isName⟩ h
  exact ⟨σ.code, ⟨σ.mem, σ.isName⟩, hσ⟩

end Requirement

end TopologyByExample.Forcing.CaptureIteration
