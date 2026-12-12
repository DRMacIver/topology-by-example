/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterCorkscrewTree
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed

/-!
# Fixed points of homeomorphisms of ultrafilter corkscrew trees

A prescribed ordinary point can be excluded by collapsing a clopen neighbourhood
of it to the lower end of its chart. This leaves the upper boundary unchanged,
so the same ultrafilter limit still gives connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology
open TopologyByExample.UltrafilterCorkscrew
open TopologyByExample.UltrafilterCorkscrew.HalfCorkscrew

namespace TopologyByExample.UltrafilterCorkscrewTree

variable {B : Type}

private def apexRoot : UltrafilterCorkscrewTree B → ℕ
  | .apex n => n
  | .base _ => 0
  | .child w _ => apexRoot w

variable [TopologicalSpace B]

private theorem reroute (w x : UltrafilterCorkscrewTree B) :
    ∃ φ : HalfCorkscrew → UltrafilterCorkscrewTree B, Continuous φ ∧ φ .neg = w ∧
      (∀ n, φ (topPt n) = apex n) ∧
      ∀ r : HalfCorkscrew.Ord, φ r.val = w ∨ (φ r.val = child w r ∧ child w r ≠ x) := by
  classical
  by_cases h : ∃ r, child w r = x
  · obtain ⟨r, rfl⟩ := h
    have hmem : r.val ∈ (topPts univ)ᶜ := by
      rintro ⟨n, _, he⟩
      exact r.property.2 n he.symm
    obtain ⟨W, hW, hr, hsub, hneg⟩ := exists_isClopen_subset_of_ne_neg r.property.1
      (isClosed_topPts univ).isOpen_compl hmem
    refine ⟨W.piecewise (fun _ ↦ w) (copy w), ?_, ?_, ?_, ?_⟩
    · exact Continuous.piecewise (by simp [hW.frontier_eq]) continuous_const (continuous_copy w)
    · rw [piecewise_eq_of_notMem _ _ _ hneg, copy_neg]
    · intro n
      have hn : topPt n ∉ W := fun h ↦ hsub h ⟨n, trivial, rfl⟩
      rw [piecewise_eq_of_notMem _ _ _ hn, copy_topPt]
    · intro q
      by_cases hq : q.val ∈ W
      · exact Or.inl (piecewise_eq_of_mem _ _ _ hq)
      · refine Or.inr ⟨?_, fun he ↦ ?_⟩
        · rw [piecewise_eq_of_notMem _ _ _ hq, copy_ord]
        · cases he
          exact hq hr
  · exact ⟨copy w, continuous_copy w, copy_neg w, copy_topPt w,
      fun r ↦ Or.inr ⟨copy_ord w r, fun he ↦ h ⟨r, he⟩⟩⟩

/-- Over a totally disconnected seed, every homeomorphism of the ultrafilter corkscrew
tree has a fixed point. -/
theorem homeomorphismFixedPointProperty [TotallyDisconnectedSpace B] :
    HomeomorphismFixedPointProperty (UltrafilterCorkscrewTree B) := by
  classical
  apply TreeFixedPoint.of_pruning apex apexRoot apex_injective
    (fun _ hD ↦ isTotallyDisconnected_compl_apex hD)
  intro D hD u hu
  let S := {w : UltrafilterCorkscrewTree B | apexRoot w ∈ D ∧ w ≠ u (apexRoot w)}
  have hmem (n : ℕ) (hn : n ∈ D) : apex n ∈ S := ⟨hn, (hu n).symm⟩
  refine ⟨S, isPreconnected_iff_preconnectedSpace.mpr ?_, hmem, fun _ h ↦ h⟩
  have hSC : StronglyConnectedSpace S := by
    refine ⟨fun f x y ↦ ?_⟩
    have hlim (w : S) :
        Tendsto (fun n : ℕ ↦ if hn : n ∈ D then f ⟨apex n, hmem n hn⟩ else 0)
          (freeU : Filter ℕ) (𝓝 (f w)) := by
      obtain ⟨g, hg, hneg, htop, hchild⟩ := reroute w.val (u (apexRoot w.val))
      let φ : {z : HalfCorkscrew // ∀ n, z = topPt n → n ∈ D} → S :=
        fun z ↦ ⟨g z.val, by
          rcases halfCorkscrew_cases z.val with hz | ⟨n, hz⟩ | ⟨q, hz⟩
          · rw [hz, hneg]
            exact w.property
          · rw [hz, htop]
            exact hmem n (z.property n hz)
          · rw [hz]
            rcases hchild q with he | ⟨he, hne⟩
            · rw [he]
              exact w.property
            · rw [he]
              exact ⟨w.property.1, hne⟩⟩
      have hφ : Continuous φ := (hg.comp continuous_subtypeVal).subtype_mk _
      have ht := tendsto_topPt_of_continuous hD (f.continuous.comp hφ)
      refine (ht.congr fun n ↦ ?_).trans (by
        have : φ ⟨.neg, fun n h ↦ (topPt_ne_neg n h.symm).elim⟩ = w := Subtype.ext hneg
        rw [Function.comp_apply, this])
      by_cases hn : n ∈ D
      · simp only [Function.comp_apply, dite_eq_left hn]
        exact congrArg f (Subtype.ext (htop n))
      · simp only [dite_eq_right hn]
    exact tendsto_nhds_unique (hlim x) (hlim y)
  infer_instance

end TopologyByExample.UltrafilterCorkscrewTree
