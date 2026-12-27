/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Comparison
public import TopologyByExample.Forcing.Cichon.Families.Covers

/-!
# Internal covering and uniformity

The covering number counts families of actual ideal members in the
model. The uniformity counts actual subsets of the point space that
do not belong to the ideal.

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

theorem covers_cov_iff (hK : K ∈ N) :
    CoversIn N (fun x c => r c x) K ↔
      ∃ F ∈ N, HasInjectionIn N F K ∧ CoveringIn X J F := by
  have hp (f) (hf : f ∈ omegaFunsIn N) (c) (hc : c ∈ omegaFunsIn N) (x a)
      (hx : ReadsReal f x) (ha : ReadsReal c a) :
      apply p f ∈ region X R c ↔ r a x := h.membership hc hf ha hx
  rw [covers_graph_iff hK (P := fun f c => apply p f ∈ region X R c) hp]
  constructor
  · rintro ⟨D, hd, hi, hs, he⟩
    obtain ⟨F, hf, hj, hto, _⟩ := h.sets hK ⟨hd, hi⟩ hs
    refine ⟨F, hf.1, hf.2, hj, fun y hy => ?_⟩
    obtain ⟨f, hff, rfl⟩ := h.lift_point hy
    obtain ⟨c, hc, hh⟩ := he f hff
    obtain ⟨S, hS, rfl⟩ := hto c hc
    exact ⟨_, hS, hh⟩
  · rintro ⟨F, hf, hi, hj, he⟩
    obtain ⟨D, hd, hs, hto, _⟩ := h.codes hK ⟨hf, hi⟩ hj
    refine ⟨D, hd.1, hd.2, hs, fun f hff => ?_⟩
    obtain ⟨S, hS, hh⟩ := he _ (h.point hff)
    obtain ⟨c, hc, hsub⟩ := hto S hS
    exact ⟨c, hc, hsub hh⟩

theorem cov_iff :
    MinimumIn N (fun x c => r c x) K ↔ LeastSizeIn N (CoveringIn X J) K :=
  minimum_iff_leastSize fun _ ha => h.covers_cov_iff ha

theorem covers_non_iff (hK : K ∈ N) :
    CoversIn N (fun c x => ¬ r c x) K ↔
      ∃ S ∈ N, HasInjectionIn N S K ∧ NonIn X J S := by
  have hp (c) (hc : c ∈ omegaFunsIn N) (f) (hf : f ∈ omegaFunsIn N) (a x)
      (ha : ReadsReal c a) (hx : ReadsReal f x) :
      apply p f ∉ region X R c ↔ ¬ r a x := not_congr (h.membership hc hf ha hx)
  rw [covers_graph_iff hK (P := fun c f => apply p f ∉ region X R c) hp]
  have hfn := isFunction_of_isFunc h.onto.1
  constructor
  · rintro ⟨D, hd, hi, hs, he⟩
    obtain ⟨S, hS, hsub, hto, _⟩ := h.point_image hK ⟨hd, hi⟩ hs
    refine ⟨S, hS.1, hS.2, hsub, fun hj => ?_⟩
    obtain ⟨c, hc, hh⟩ := (h.basis_region _).mp hj
    obtain ⟨f, hf, hout⟩ := he c hc
    obtain ⟨y, hy, hy'⟩ := hto f hf
    exact hout ((apply_eq_of_mem hfn hy').symm ▸ hh hy)
  · rintro ⟨S, hS, hi, hs, hj⟩
    obtain ⟨D, hd, hsub, hto, _⟩ := h.point_lifts hK ⟨hS, hi⟩ hs
    refine ⟨D, hd.1, hd.2, hsub, fun c hc => ?_⟩
    by_contra! he
    refine hj ((h.basis_region _).mpr ⟨c, hc, fun y hy => ?_⟩)
    obtain ⟨f, hf, hy'⟩ := hto y hy
    exact (apply_eq_of_mem hfn hy') ▸ he f hf

theorem non_iff :
    MinimumIn N (fun c x => ¬ r c x) K ↔ LeastSizeIn N (NonIn X J) K :=
  minimum_iff_leastSize fun _ ha => h.covers_non_iff ha

end TopologyByExample.Forcing.Reflection.Presentation
