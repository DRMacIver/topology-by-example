/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs.Linear
public import TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs.Cuts

/-!
# Realizing the boundary tests

It suffices to prescribe continuum many values, even when each test
has to be met after several different projections. A single assigned
value may witness the test for all projections with a given common
right inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace
open Cardinal hiding univ

variable {Z : Type} [TopologicalSpace Z] {Y : Type} [AddCommGroup Y] [Module ℚ Y]
  {L I : Type}

/-- The pairs of traces on the dense set whose region can be met over an open set. -/
def Tests (D : Set (G × Z)) (ρ : L → Z) :=
  {b : Set D × Set D // Available ρ (region D b)}

theorem many_hits (D : Set (G × Z)) (ρ : L → Z) (hd : 2 ^ #D ≤ 𝔠)
    (hi : #I ≤ 𝔠) (w : I → L → Y) :
    ∃ f : G →ₗ[ℚ] Y, ∀ i : I, ∀ b : Tests D ρ,
      ∃ x z, (x,ρ z) ∈ region D b.val ∧ f x = w i z := by
  have hs : #(Set D) ≤ 𝔠 := by rwa [mk_set]
  have ht : #(Tests D ρ) ≤ 𝔠 := by
    refine mk_subtype_le _ |>.trans ?_
    rw [mk_prod,lift_id]
    exact (mul_le_mul' hs hs).trans_eq continuum_mul_self
  have hb : #(I × Tests D ρ) ≤ 𝔠 := by
    rw [mk_prod,lift_id,lift_id]
    exact (mul_le_mul' hi ht).trans_eq continuum_mul_self
  let R (p : I × Tests D ρ) (x : G) (y : Y) :=
    ∃ z, (x,ρ z) ∈ region D p.2.val ∧ y = w p.1 z
  have hR (p : I × Tests D ρ) : 𝔠 ≤ #{x | ∃ y, R p x y} := by
    obtain ⟨U,ho,hn,hU⟩ := p.2.property
    refine (large ho hn).trans (mk_le_mk_of_subset ?_)
    intro x hx
    obtain ⟨z,hz⟩ := hU x hx
    exact ⟨w p.1 z,z,hz,rfl⟩
  obtain ⟨f,hf⟩ := prescribe hb R hR
  exact ⟨f,fun i b ↦ hf (i,b)⟩

omit [TopologicalSpace Z] in
theorem graph_surj [AddCommGroup Z] [Module ℚ Z] (f : G →ₗ[ℚ] Z) :
    SurjOn Prod.fst (f.graph : Set (G × Z)) univ :=
  fun x _ ↦ ⟨(x,f x),rfl,rfl⟩

theorem build [RegularSpace Z] [AddCommGroup Z] [Module ℚ Z]
    (D : Set (G × Z)) (hd : Dense D) (hb : 2 ^ #D ≤ 𝔠)
    (ρ : Y →ₗ[ℚ] Z) (hr : DenseRange ρ) (hc : IsPreconnected (range ρ)) :
    ∃ f : G →ₗ[ℚ] Z, Dense (f.graph : Set (G × Z)) ∧ BiconnectedSpace f.graph ∧
      ∀ x, f x ∈ range ρ := by
  have hi : #Unit ≤ 𝔠 := mk_le_aleph0.trans aleph0_lt_continuum.le
  obtain ⟨g,hg⟩ := many_hits D ρ hb hi (fun _ ↦ (@id Y))
  let f := ρ.comp g
  have h : Hits D ρ (f.graph : Set (G × Z)) := by
    intro b hA
    obtain ⟨x,z,hz,he⟩ := hg () ⟨b,hA⟩
    exact ⟨(x,ρ z),congrArg ρ he.symm,hz⟩
  exact ⟨f,h.dense hd hr,graph_biconnected f (h.connected hd hr hc (graph_surj f)),
    fun x ↦ ⟨g x,rfl⟩⟩

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
