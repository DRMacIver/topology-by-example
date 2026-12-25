/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.IdealDefs

/-!
# Tests on an internal quotient of Baire space

Push the internal graph forward along the surjection giving the points.
When the original tests are constant on the fibres, the new tests agree
with them at every representative.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Internal

open ZFSet

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X p K : ZFSet.{u}}
variable {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop} (h : Internal N r)

/-- One internal graph realizing the relation on Baire functions. -/
def graph : ZFSet.{u} := h.choose

theorem graph_mem : h.graph ∈ N := h.choose_spec.1

theorem graph_iff {f g : ZFSet.{u}} {a b : ℕ → ℕ} (hf : f ∈ omegaFunsIn N)
    (hg : g ∈ omegaFunsIn N) (ha : ReadsReal f a) (hb : ReadsReal g b) :
    pair f g ∈ h.graph ↔ r a b :=
  h.choose_spec.2 f hf g hg a b ha hb

/-- The membership test on the images of points under p. -/
def projected (p c y : ZFSet.{u}) : Prop :=
  ∃ f ∈ omegaFunsIn N, pair f y ∈ p ∧ pair c f ∈ h.graph

theorem projected_definable (hp : p ∈ N) : Definable2 N (h.projected p) := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  exact (Delta0Pred.bex_const ht omegaFunsIn_mem ((Delta0Pred.pair_mem_const ht hn hp 0 2).and
    (Delta0Pred.pair_mem_const ht hn h.graph_mem 1 0))).toDefinable

/-- The reading of a section depends only on the image of its point. -/
def OnFibres (N : Set ZFSet.{u}) [TransitiveModel N] (r : (ℕ → ℕ) → (ℕ → ℕ) → Prop)
    (p : ZFSet.{u}) : Prop :=
  ∀ c, Inside N c → ∀ f ∈ omegaFunsIn N, ∀ g ∈ omegaFunsIn N, apply p f = apply p g →
    ∀ x y, ReadsReal f x → ReadsReal g y → (r c x ↔ r c y)

theorem projected_iff (hs : IsSurjection (omegaFunsIn N) X p) (hf : OnFibres N r p)
    {c g : ZFSet.{u}} {a x : ℕ → ℕ} (hc : c ∈ omegaFunsIn N) (hg : g ∈ omegaFunsIn N)
    (ha : ReadsReal c a) (hx : ReadsReal g x) : h.projected p c (apply p g) ↔ r a x := by
  have hfn := isFunction_of_isFunc hs.1
  constructor
  · rintro ⟨f, hfw, hfg, he⟩
    obtain ⟨y, _, hy⟩ := readsReal_inside hfw
    have hi : Inside N a := inside_iff.mpr ⟨c, hc, ha⟩
    exact (hf a hi f hfw g hg (apply_eq_of_mem hfn hfg) y x hy hx).mp
      ((h.graph_iff hc hfw ha hy).mp he)
  · intro he
    exact ⟨g, hg, pair_apply_mem hfn ((dom_eq_of_isFunc hs.1).symm ▸ hg),
      (h.graph_iff hc hg ha hx).mpr he⟩

end TopologyByExample.Forcing.Reflection.Internal
