/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.CompleteMetrizable
public import TopologyByExample.Spaces.VerticalBernsteinUnique

/-!
# Regions for fresh assignments

Allow either all motions of a point or motions in a single fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

/-- An absent parameter imposes no restriction. -/
abbrev Region := Option ℂ

namespace Region

/-- The set in which motion is allowed. -/
def carrier : Region → Set V
  | none => univ
  | some a => {x | x.1 = a}

/-- The standard projection onto the given region. -/
def proj : Region → V → V
  | none => id
  | some a => fun x ↦ (a, x.2)

variable {r : Region}

theorem proj_mem (r : Region) (x : V) : proj r x ∈ carrier r := by
  cases r
  · trivial
  · rfl

theorem proj_eq {x : V} (h : x ∈ carrier r) : proj r x = x := by
  cases r
  · rfl
  · exact Prod.ext (Eq.symm h) rfl

theorem continuous_proj (r : Region) : Continuous (proj r) := by
  cases r
  · exact continuous_id
  · exact continuous_const.prodMk continuous_snd

theorem proj_curve (r : Region) : Curves (proj r) := by
  intro γ hγ
  cases r
  · exact hγ
  · exact (differentiable_const _).prodMk hγ.snd

/-- Comeagreness relative to the present region. -/
noncomputable def generic (r : Region) : Filter V := Filter.map (proj r) (residual V)

instance (r : Region) : CountableInterFilter (generic r) := by
  unfold generic
  infer_instance

theorem realize {p : V → Prop} {x : V} {U : Set V}
    (hp : ∀ᶠ y in generic r, p y) (hx : x ∈ carrier r) (hu : U ∈ 𝓝 x) :
    ∃ y ∈ U, y ∈ carrier r ∧ p y := by
  have hd : Dense {y | p (proj r y)} := dense_of_mem_residual hp
  have h : proj r ⁻¹' U ∈ 𝓝 x :=
    (continuous_proj r).continuousAt.preimage_mem_nhds (by rwa [proj_eq hx])
  obtain ⟨y, hy, hp⟩ := mem_closure_iff_nhds.mp (hd x) _ h
  exact ⟨proj r y, hy, proj_mem _ _, hp⟩

theorem generic_ne {E : Type} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]
    {f g : V → E} (hf : Continuous f) (hg : Continuous g)
    (hfd : ∀ γ : ℂ → V, Differentiable ℂ γ → Differentiable ℂ (f ∘ γ))
    (hgd : ∀ γ : ℂ → V, Differentiable ℂ γ → Differentiable ℂ (g ∘ γ))
    {y : V} (hy : y ∈ carrier r) (hne : f y ≠ g y) :
    ∀ᶠ x in generic r, f x ≠ g x := by
  have h := continuous_proj r
  have hd := dense_ne (f := f ∘ proj r) (g := g ∘ proj r)
    (fun x y ↦ hfd _ (proj_curve r _ (diff_line x y)))
    (fun x y ↦ hgd _ (proj_curve r _ (diff_line x y)))
    (y := y) (by simpa [proj_eq hy] using hne)
  exact residual_of_dense_open (isOpen_ne_fun (hf.comp h) (hg.comp h)) hd

end Region

end TopologyByExample.VerticalBernstein
