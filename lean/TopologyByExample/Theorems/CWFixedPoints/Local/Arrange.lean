/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Install
public import TopologyByExample.Theorems.CWFixedPoints.Local.OpenRemoval
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Replacing a compact fixed set by prescribed interval models

Work through finitely many disjoint coordinate balls, removing each from
the working region after inserting its prescribed fixed set. The complement
remains connected. When the signed contributions add to the desired number,
all unintended fixed points there can be deleted.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex

open Lefschetz

variable {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X] [CWComplexSpace X]
  {m : ℕ} {ι : Type} {e : (Fin m → ℝ) → X}

/-- Replace the compact fixed set in an open region by the given local models,
preserving the map near each exterior point. -/
theorem arrange (hm : 2 ≤ m) (he : IsOpenEmbedding e) (s : Finset ι)
    {M : ι → IntervalModel X} (P : ∀ i, (M i).Placement m)
    (hd : Pairwise fun i j ↦ Disjoint (P i).outer (P j).outer)
    (hp : ∀ i, range (M i).path ⊆ range e)
    {W : Set X} (ho : IsOpen W) (hc : IsConnected W) (hW : W ⊆ range e)
    (hs : ∀ i ∈ s, (P i).outer ⊆ W)
    (f : C(X, X)) (hf : MapsTo f W (range e))
    (hk : IsCompact {x | x ∈ W ∧ f x = x})
    (hL : ∀ J : Index X, J.eval Wᶜ f + ∑ i ∈ s, ((M i).weight : ℚ) = number f) :
    ∃ g : C(X, X), MapsTo g W (range e) ∧ (∀ y ∉ W, g =ᶠ[𝓝 y] f) ∧
      (∀ i ∈ s, (M i).Realized g) ∧
      ∀ y ∈ W, g y = y → ∃ i ∈ s, y ∈ (M i).locus := by
  classical
  induction s using Finset.induction_on generalizing W f with
  | empty =>
    simp only [Finset.sum_empty, add_zero] at hL
    obtain ⟨g, hg, hgf, hg'⟩ := remove_in_open hm he ho hc hW f hf hk hL
    exact ⟨g, hg, hgf, fun i hi ↦ (Finset.notMem_empty _ hi).elim,
      fun y hy h ↦ (hg' _ hy h).elim⟩
  | @insert i t hi ih =>
    have hpi := hs i (Finset.mem_insert_self _ _)
    obtain ⟨p, hpm, hp', hpi', hloc, hkp, hn, hind⟩ :=
      (P i).install he ho hpi (hp i) hf hk
    have hs' (j : ι) (hj : j ∈ t) : (P j).outer ⊆ W \ (P i).core := by
      intro x hx
      have hne : j ≠ i := fun h ↦ hi (h ▸ hj)
      exact ⟨hs _ (Finset.mem_insert_of_mem hj) hx,
        fun h ↦ disjoint_left.mp (hd hne) hx ((P i).core_subset h)⟩
    have hL' (J : Index X) :
        J.eval (W \ (P i).core)ᶜ p + ∑ j ∈ t, ((M j).weight : ℚ) = number p := by
      rw [hind J, hn, add_assoc]
      simpa only [Finset.sum_insert hi] using hL J
    obtain ⟨g, hgm, hg', hg, hgfix⟩ := ih
      (ho.sdiff (P i).compact_core.isClosed) ((P i).connected_sdiff hm hc hpi)
      (sdiff_subset.trans hW) hs' p (hpm.mono_left sdiff_subset) hkp hL'
    have hgp (x : X) (hx : x ∈ (P i).core) : g =ᶠ[𝓝 x] p :=
      hg' x fun h ↦ h.2 hx
    refine ⟨g, ?_, fun y hy ↦ (hg' y (fun h ↦ hy h.1)).trans (hp' y hy), ?_, ?_⟩
    · intro x hx
      by_cases h : x ∈ (P i).core
      · exact (hgp x h).self_of_nhds.symm ▸ hpm hx
      exact hgm ⟨hx, h⟩
    · intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact hpi'.congr fun x hx ↦ hgp x ((P j).locus_subset hx)
      exact hg j hj
    · intro x hx h
      by_cases h' : x ∈ (P i).core
      · exact ⟨i, Finset.mem_insert_self _ _,
          hloc x h' ((hgp x h').self_of_nhds.symm.trans h)⟩
      obtain ⟨j, hj, hj'⟩ := hgfix x ⟨hx, h'⟩ h
      exact ⟨j, Finset.mem_insert_of_mem hj, hj'⟩

assert_standard_axioms arrange

end TopologyByExample.FixedPointIndex
