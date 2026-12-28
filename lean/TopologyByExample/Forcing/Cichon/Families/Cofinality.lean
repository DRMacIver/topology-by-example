/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Comparison
public import TopologyByExample.Forcing.Cichon.Families.Covers

/-!
# Internal cofinality and additivity

The coded sections are cofinal among internal members of the ideal.
Replacing a family by larger sets preserves cofinality and unboundedness.
Internal choice ensures that this replacement can be made in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Presentation

open ZFSet

variable {N : Set ZFSet.{u}} [TransitiveModel N]
variable {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop} {X p K D F : ZFSet.{u}}
variable {R : ZFSet.{u} → ZFSet.{u} → Prop} {J : ZFSet.{u} → Prop}
variable (h : Presentation N r X p R J)

include h

theorem covers_cof_iff (hK : K ∈ N) :
    CoversIn N (InclusionIn N r) K ↔
      ∃ F ∈ N, HasInjectionIn N F K ∧ CofinalIn N J F := by
  have hp (c) (hc : c ∈ omegaFunsIn N) (d) (hd : d ∈ omegaFunsIn N) (a b)
      (ha : ReadsReal c a) (hb : ReadsReal d b) :
      region X R c ⊆ region X R d ↔ InclusionIn N r a b := h.inclusion hc hd ha hb
  rw [covers_graph_iff hK (P := fun c d => region X R c ⊆ region X R d) hp]
  constructor
  · rintro ⟨D, hd, hi, hs, he⟩
    obtain ⟨F, hf, hj, hto, _⟩ := h.sets hK ⟨hd, hi⟩ hs
    refine ⟨F, hf.1, hf.2, hj, fun A _ hA => ?_⟩
    obtain ⟨c, hc, ha⟩ := (h.basis_region _).mp hA
    obtain ⟨d, hD, hh⟩ := he c hc
    obtain ⟨S, hS, rfl⟩ := hto d hD
    exact ⟨_, hS, fun _ hx => hh (ha hx)⟩
  · rintro ⟨F, hf, hi, hj, he⟩
    obtain ⟨D, hd, hs, hto, _⟩ := h.codes hK ⟨hf, hi⟩ hj
    refine ⟨D, hd.1, hd.2, hs, fun c hc => ?_⟩
    obtain ⟨S, hS, hh⟩ := he _ (h.region_mem hc) (h.region_ideal hc)
    obtain ⟨d, hD, hsub⟩ := hto S hS
    exact ⟨d, hD, fun _ hx => hsub (hh hx)⟩

theorem cof_iff :
    MinimumIn N (InclusionIn N r) K ↔ LeastSizeIn N (CofinalIn N J) K :=
  minimum_iff_leastSize fun _ ha => h.covers_cof_iff ha

theorem covers_add_iff (hK : K ∈ N) :
    CoversIn N (fun c d => ¬ InclusionIn N r d c) K ↔
      ∃ F ∈ N, HasInjectionIn N F K ∧ AdditiveIn N J F := by
  have hp (c) (hc : c ∈ omegaFunsIn N) (d) (hd : d ∈ omegaFunsIn N) (a b)
      (ha : ReadsReal c a) (hb : ReadsReal d b) :
      ¬ region X R d ⊆ region X R c ↔ ¬ InclusionIn N r b a := not_congr (h.inclusion hd hc hb ha)
  rw [covers_graph_iff hK (P := fun c d => ¬ region X R d ⊆ region X R c) hp]
  constructor
  · rintro ⟨D, hd, hi, hs, he⟩
    obtain ⟨F, hf, hj, hto, _⟩ := h.sets hK ⟨hd, hi⟩ hs
    refine ⟨F, hf.1, hf.2, hj, fun A _ hA => ?_⟩
    obtain ⟨c, hc, ha⟩ := (h.basis_region _).mp hA
    obtain ⟨d, hD, hh⟩ := he c hc
    obtain ⟨S, hS, rfl⟩ := hto d hD
    exact ⟨_, hS, fun hsub => hh fun _ hx => ha (hsub hx)⟩
  · rintro ⟨F, hf, hi, hj, he⟩
    obtain ⟨D, hd, hs, hto, _⟩ := h.codes hK ⟨hf, hi⟩ hj
    refine ⟨D, hd.1, hd.2, hs, fun c hc => ?_⟩
    obtain ⟨S, hS, hh⟩ := he _ (h.region_mem hc) (h.region_ideal hc)
    obtain ⟨d, hD, hsub⟩ := hto S hS
    exact ⟨d, hD, fun ha => hh fun _ hx => ha (hsub hx)⟩

theorem add_iff :
    MinimumIn N (fun c d => ¬ InclusionIn N r d c) K ↔ LeastSizeIn N (AdditiveIn N J) K :=
  minimum_iff_leastSize fun _ ha => h.covers_add_iff ha

end TopologyByExample.Forcing.Reflection.Presentation
