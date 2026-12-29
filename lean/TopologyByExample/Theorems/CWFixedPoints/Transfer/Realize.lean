/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Total
public import TopologyByExample.Theorems.CWFixedPoints.Local.Arrange

/-!
# Realization preserving a stationary homotopy

The exterior fixed sets already have prescribed interval models. Install
the new models in an open region, continuing the deformation of the
identity. Every terminal fixed point is stationary throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.FixedPointIndex

open Lefschetz

variable {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X] [CWComplexSpace X]
  {m : ℕ} {ι κ : Type} [Fintype ι] [Fintype κ] {e : (Fin m → ℝ) → X}

theorem realize (hm : 2 ≤ m) (he : IsOpenEmbedding e)
    {M : ι → IntervalModel X} {N : κ → IntervalModel X} (P : ∀ i, (N i).Placement m)
    (hM : Pairwise fun i j ↦ Disjoint (M i).locus (M j).locus)
    (hP : Pairwise fun i j ↦ Disjoint (P i).outer (P j).outer)
    (hp : ∀ i, range (N i).path ⊆ range e)
    {W S : Set X} (ho : IsOpen W) (hc : IsConnected W) (hW : W ⊆ range e)
    (hi : ∀ i, (M i).locus ⊆ Wᶜ) (hu : ∀ i, (P i).outer ⊆ W)
    (h₁ : ∀ i, (M i).locus ⊆ S) (h₂ : ∀ i, (N i).locus ⊆ S)
    {f : C(X, X)} (H : (ContinuousMap.id X).HomotopicRel f S)
    (hf : MapsTo f W (range e)) (hk : IsCompact {x | x ∈ W ∧ f x = x})
    (hr : ∀ i, (M i).Realized f) (hx : ∀ x ∉ W, f x = x → ∃ i, x ∈ (M i).locus)
    (hχ : (∑ i, ((M i).weight : ℚ)) + ∑ i, ((N i).weight : ℚ) =
      number (ContinuousMap.id X)) :
    ∃ g : C(X, X), (ContinuousMap.id X).HomotopicRel g {x | g x = x} ∧
      (∀ i, (M i).Realized g) ∧ (∀ i, (N i).Realized g) ∧
      ∀ x, g x = x → (∃ i, x ∈ (M i).locus) ∨ (∃ i, x ∈ (N i).locus) := by
  have hL (J : Index X) :
      J.eval Wᶜ f + ∑ i, ((N i).weight : ℚ) = number f := by
    rw [index_sum J Finset.univ hM hr (fun i _ ↦ hi i) (fun x hu hf ↦ by
      obtain ⟨i, h⟩ := hx x hu hf
      exact ⟨i, Finset.mem_univ _, h⟩), hχ]
    exact number_homotopic H.homotopic
  obtain ⟨g, hg, hg', hr', hx'⟩ := arrange hm he Finset.univ P hP hp ho hc hW
    (fun i _ ↦ hu i) f hf hk hL
  have hgfix (x : X) (h : g x = x) :
      (∃ i, x ∈ (M i).locus) ∨ (∃ i, x ∈ (N i).locus) := by
    by_cases h' : x ∈ W
    · obtain ⟨i, -, hi⟩ := hx' x h' h
      exact Or.inr ⟨i, hi⟩
    exact Or.inl (hx x h' ((hg' x h').eq_of_nhds.symm.trans h))
  have hs {x : X} (h : g x = x) : x ∈ S := by
    rcases hgfix x h with ⟨i, hi⟩ | ⟨i, hi⟩
    · exact h₁ i hi
    exact h₂ i hi
  refine ⟨g, ?_, fun i ↦ (hr i).congr fun x h ↦ hg' x (hi i h),
    fun i ↦ hr' i (Finset.mem_univ _), hgfix⟩
  obtain ⟨G, hG⟩ := region_homotopy he ho hf hg hg'
  have hfg : f.HomotopicRel g {x | g x = x} :=
    ⟨⟨G, fun t x h ↦ hG x ((H.fst_eq_snd (hs h)).symm.trans (Eq.symm h)) t⟩⟩
  obtain ⟨F⟩ := H
  exact (show (ContinuousMap.id X).HomotopicRel f {x | g x = x} from
    ⟨⟨F.toHomotopy, fun t _ h ↦ F.eq_fst t (hs h)⟩⟩).trans hfg

end TopologyByExample.FixedPointIndex
