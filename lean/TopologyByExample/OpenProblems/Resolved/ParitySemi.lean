/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.ParityLuzin

/-!
# A Lindelöf semi-stratifiable space with uncountable network weight

The counterexample to TBE-OP-2540 has symmetric neighbourhood bases.
The union of the interiors of the balls centred on a closed set defines a
semi-stratification. This gives the consistency direction of TBE-OP-2689.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ParitySemi

open PearlTopologyProceedings2

theorem semi {X : Type} [TopologicalSpace X] (b : X → ℕ → Set X)
    (hs : ∀ x y n, y ∈ b x n ↔ x ∈ b y n) (hi : ∀ x n, x ∈ interior (b x n))
    (hb : ∀ x U, IsOpen U → x ∈ U → ∃ n, b x n ⊆ U) :
    IsSemiStratifiable X := by
  refine ⟨fun n F ↦ ⋃ x ∈ F, interior (b x n), fun _ _ _ ↦
    isOpen_biUnion fun _ _ ↦ isOpen_interior, fun F hf ↦ ?_, fun _ _ _ _ _ h ↦
    iUnion₂_subset fun x hx _ hy ↦ mem_iUnion₂.mpr ⟨x, h hx, hy⟩⟩
  refine Subset.antisymm (fun y hy ↦ ?_) (fun y hy ↦
    mem_iInter.mpr fun n ↦ mem_iUnion₂.mpr ⟨y, hy, hi y n⟩)
  by_contra h
  obtain ⟨n, hn⟩ := hb y _ hf.isOpen_compl h
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (mem_iInter.mp hy n)
  exact hn ((hs x y n).mp (interior_subset hyx)) hx

/-- CH supplies the example in TBE-OP-2689. -/
theorem op2689_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ArhangelskiiP20RegularSemiStratifiableLindelofUncountableNetweightZfc := by
  by_contra h
  apply ParityLuzin.of_ch hCH
  rintro X t hr ht hl ⟨b, hs, hi, hb⟩
  have hw : topNetWeight X ≤ ℵ₀ := le_of_not_gt fun hw ↦
    h ⟨X, t, hr, ht, semi b hs hi hb, hl, hw⟩
  have hne : {κ : Cardinal | ∃ N : Set (Set X), IsNetwork N ∧ #N = κ}.Nonempty :=
    ⟨_, univ, fun U _ _ hx ↦ ⟨U, mem_univ U, hx, Subset.rfl⟩, rfl⟩
  obtain ⟨N, hN, he⟩ := csInf_mem hne
  exact ⟨hr, ht, N, le_aleph0_iff_set_countable.mp (he.le.trans hw), hN⟩

end TopologyByExample.OpenProblems.Resolved.ParitySemi
