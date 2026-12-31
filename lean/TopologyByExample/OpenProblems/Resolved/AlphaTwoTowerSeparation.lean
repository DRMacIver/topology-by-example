/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpExtraDensity
import all TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
import Mathlib.Topology.Order.Lattice

/-!
# Separating a family of real functions from its pairwise maxima

Disjoint open sets of the full real product are separated by countably
many coordinates. On those coordinates the countable base makes it
impossible to separate an uncountable family from all its pairwise maxima.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LargeTower


variable {X : Type} {U V : Set (X → ℝ)}

private theorem separate_coordinates (hu : IsOpen U) (hv : IsOpen V) (hd : Disjoint U V) :
    ∃ S : Set X, S.Countable ∧ ∀ f ∈ U, ∀ g ∈ V, ¬EqOn f g S := by
  classical
  let C := {W : Set (X → ℝ) | IsOpen W ∧ W ⊆ U ∧
    ∃ s : Finset X, ∀ f ∈ W, ∀ g : X → ℝ, EqOn f g s → g ∈ W}
  have hc : U ⊆ ⋃₀ C := by
    intro f hf
    obtain ⟨s, A, ha, hs⟩ := isOpen_pi_iff.mp hu f hf
    let W := {g : X → ℝ | ∀ x ∈ s, g x ∈ A x}
    have hw : IsOpen W := isOpen_iff_mem_nhds.mpr fun g hg ↦
      (eventually_all_finset s).mpr fun x h ↦
        (continuous_apply x).continuousAt ((ha x h).1.mem_nhds (hg x h))
    refine mem_sUnion.mpr ⟨W, ⟨hw, fun _ h ↦ hs h, s, ?_⟩, fun x h ↦ (ha x h).2⟩
    intro u h v he x hx
    rw [← he hx]
    exact h x hx
  obtain ⟨B, hb, hcount, hdense⟩ :=
    CompactHausdorff.ccc_exists_countable_dense_subfamily
      (ccc_pi_of_separable (Y := fun _ : X ↦ ℝ)) (𝒰 := C) (fun _ h ↦ h.1)
  have := hcount.to_subtype
  choose s hs using fun W : B ↦ (hb W.property).2.2
  let S := ⋃ W : B, (s W : Set X)
  have hS : S.Countable := countable_iUnion fun W ↦ (s W).countable_toSet
  refine ⟨S, hS, ?_⟩
  intro f hf g hg he
  let r (v : X → ℝ) (x : X) := if x ∈ S then v x else g x
  have hr : Continuous r := by
    apply continuous_pi
    intro x
    by_cases hx : x ∈ S
    · simpa only [r, hx, ↓reduceIte] using (continuous_apply (A := fun _ : X ↦ ℝ) x)
    simpa only [r, hx, ↓reduceIte] using (continuous_const (X := X → ℝ) (y := g x))
  have hr' : r f = g := funext fun x ↦ by
    by_cases hx : x ∈ S
    · simp [r, hx, he hx]
    simp [r, hx]
  obtain ⟨v, hv', W, hw, hvW⟩ := mem_closure_iff.mp (hdense (hc hf)) _
    (hv.preimage hr) (show r f ∈ V from hr' ▸ hg)
  have hw' : r v ∈ W := hs ⟨W, hw⟩ v hvW _ fun x hx ↦
    (ite_eq_left (show x ∈ S from mem_iUnion.mpr ⟨⟨W, hw⟩, hx⟩)).symm
  exact disjoint_left.mp hd ((hb hw).2.1 hw') hv'

/-- In disjoint open sets of a real product an uncountable family on
one side cannot have all its pairwise maxima on the other. -/
theorem maxima_obstruction {I : Type} [Uncountable I] (p : I → X → ℝ)
    (hu : IsOpen U) (hv : IsOpen V) (hd : Disjoint U V) (hp : ∀ i, p i ∈ U)
    (hm : ∀ i j, i ≠ j → (fun x ↦ max (p i x) (p j x)) ∈ V) : False := by
  classical
  obtain ⟨S, hc, hs⟩ := separate_coordinates hu hv hd
  have := hc.to_subtype
  let Y := S → ℝ
  let q (i : I) (x : S) := p i x
  let r (i : I) (y z : Y) (x : X) := if h : x ∈ S then max (y ⟨x, h⟩) (z ⟨x, h⟩) else p i x
  have boxes (i : I) : ∃ B ∈ countableBasis Y, q i ∈ B ∧
      ∀ v ∈ B, ∀ w ∈ B, r i v w ∈ U := by
    have hr : Continuous (fun y : Y × Y ↦ r i y.1 y.2) := by
      refine continuous_pi fun x ↦ ?_
      by_cases hx : x ∈ S
      · simp only [r, hx, ↓reduceDIte]
        exact ((continuous_apply _).comp continuous_fst).max
          ((continuous_apply _).comp continuous_snd)
      simp only [r, hx, ↓reduceDIte]
      exact continuous_const
    have he : r i (q i) (q i) = p i := funext fun x ↦ by
      unfold r q
      split <;> simp
    have h : r i (q i) (q i) ∈ U := he ▸ hp i
    obtain ⟨A, ha, B, hb, ht⟩ := mem_nhds_prod_iff.mp
      ((hr.tendsto (q i, q i)) (hu.mem_nhds h))
    obtain ⟨W, hw, hi, hh⟩ := (isBasis_countableBasis _).mem_nhds_iff.mp (inter_mem ha hb)
    exact ⟨W, hw, hi, fun v hv w h ↦ ht (show (v, w) ∈ A ×ˢ B from ⟨(hh hv).1, (hh h).2⟩)⟩
  choose B hb hi hh using boxes
  have hn : ¬Injective B := fun h ↦ not_countable_univ (α := I)
    ((countable_countableBasis Y).preimage h |>.mono fun i _ ↦ hb i)
  obtain ⟨i, j, he, hn⟩ := not_injective_iff.mp hn
  refine hs _ (hh i _ (hi i) _ (he.symm ▸ hi j)) _ (hm i j hn) ?_
  intro x hx
  simp [r, q, hx]

end TopologyByExample.OpenProblems.Resolved.LargeTower
