/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.LocalHomotopy
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import all TopologyByExample.Theorems.AbelianClopens
import all TopologyByExample.Theorems.CozeroComplements
import Mathlib.Tactic.TypeStar

/-!
# Open components from closed cozero sets

If every cozero set is closed, countable unions of clopen sets are closed.
Compactness then forces each increasing sequence of clopen sets to stabilize
on every compact subset. In compactly coherent spaces this makes components
open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.FSpace

open AbelianClopens

variable {X : Type*} [TopologicalSpace X]

/-- On any compact set the complement of the quasicomponent of a point
is cut out by a single clopen set missing the point. -/
private theorem clopen_trace (h : ∀ U : Set X, IsCozero U → IsClosed U)
    (x : X) {K : Set X} (hk : IsCompact K) :
    ∃ C : Set X, IsClopen C ∧ x ∉ C ∧ K ∩ (quasi x)ᶜ ⊆ C := by
  by_contra! hn
  let S := {C : Set X // IsClopen C ∧ x ∉ C}
  have step (C : S) : ∃ D : S, C.val ⊆ D.val ∧ ¬ K ∩ D.val ⊆ C.val := by
    obtain ⟨y, ⟨hy, hyx⟩, hyc⟩ := not_subset.mp (hn _ C.property.1 C.property.2)
    obtain ⟨U, hu, hx, hyu⟩ : ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ y ∉ U := by
      simpa [quasi] using hyx
    exact ⟨⟨C.val ∪ Uᶜ, C.property.1.union hu.compl,
      fun h ↦ h.elim C.property.2 (fun hn ↦ hn hx)⟩,
      subset_union_left, fun hs ↦ hyc (hs ⟨hy, .inr hyu⟩)⟩
  choose next hle hn using step
  let D : ℕ → S := Nat.rec ⟨∅, isClopen_empty, notMem_empty x⟩ fun _ ↦ next
  let A (n : ℕ) := (D n).val
  have hm : Monotone A := monotone_nat_of_le_succ fun n ↦ hle (D n)
  have hc : IsClosed (⋃ n, A n) := by
    rw [← sUnion_range]
    exact h _ (isCozero_sUnion (countable_range _)
      (forall_mem_range.mpr fun n ↦ clopen_zero (D n).property.1.compl))
  obtain ⟨n, hsub⟩ := (hk.inter_right hc).elim_directed_cover A
    (fun n ↦ (D n).property.1.isOpen) inter_subset_right hm.directed_le
  exact hn (D n) ((inter_subset_inter_right K (subset_iUnion A (n + 1))).trans hsub)

/-- If all cozero sets in a compactly coherent space are closed, the
components are open. -/
theorem openComponents_of_closed_cozero [CompactlyCoherentSpace X]
    (h : ∀ U : Set X, IsCozero U → IsClosed U) : LocalHomotopy.OpenComponents X := by
  refine LocalHomotopy.components_iff.mpr fun x ↦ open_component ?_
  rw [← isClosed_compl_iff, CompactlyCoherentSpace.isClosed_iff]
  intro K hk
  obtain ⟨C, hc, hx, hsub⟩ := clopen_trace h x hk
  have he : (Subtype.val : K → X) ⁻¹' (quasi x)ᶜ = Subtype.val ⁻¹' C := by
    ext y
    exact ⟨fun hy ↦ hsub ⟨y.property, hy⟩, fun hy h ↦ h Cᶜ hc.compl hx hy⟩
  rw [he]
  exact hc.isClosed.preimage continuous_subtypeVal

end TopologyByExample.FSpace
