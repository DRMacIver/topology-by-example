/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailCofinality
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Spaces.RankedPUltra

/-!
# The Lindelöf degree is determined by cofinality

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals

/-- A cofinal family of cuts of a prescribed maximum size. -/
def CofinalBound (I : Type) [LinearOrder I] (κ : Cardinal.{0}) : Prop :=
  ∃ S : Set I, #S ≤ κ ∧ ∀ i : I, ∃ a ∈ S, i ≤ a

variable {I : Type} [LinearOrder I] [Nonempty I] {κ : Cardinal.{0}}

theorem cofinal_of_cover (h : CoverBound (Space I) κ) : CofinalBound I κ := by
  let U (i : I) := {x : Space I | ⊤ ∈ x.val}ᶜ ∪ {x | (i : WithTop I) ∈ x.val}
  have ho (i : I) : IsOpen (U i) :=
    (test_clopen _).isClosed.isOpen_compl.union (test_clopen _).isOpen
  have hc (x : Space I) : ∃ i, x ∈ U i := by
    obtain ⟨b, hb⟩ := settled x
    by_cases hx : ⊤ ∈ x.val
    · exact ⟨b, Or.inr ((hb b le_rfl).mpr hx)⟩
    exact ⟨b, Or.inl hx⟩
  obtain ⟨S, hs, he⟩ := h U ho hc
  refine ⟨S, hs, fun b ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := he (point b)
  exact ⟨i, hi, mem_tail.mp (hx.resolve_left (fun h ↦ h (top_mem_tail _)))⟩

variable [WellFoundedLT I]

theorem CofinalBound.cover (h : CofinalBound I κ) (hk : ℵ₀ ≤ κ) :
    CoverBound (Space I) κ := by
  intro J U ho hc
  obtain ⟨S, hs, hS⟩ := h
  choose C ht hu using fun a : S ↦ (level_lindelof a.val).elim_countable_subcover
    U ho (fun x _ ↦ mem_iUnion.mpr (hc x))
  have he : #(⋃ a, C a : Set J) ≤ κ :=
    (mk_iUnion_le C).trans (mul_le_of_le hk hs (ciSup_le' fun a ↦ (ht a).le_aleph0.trans hk))
  refine ⟨_, he, fun x ↦ ?_⟩
  obtain ⟨b, hb⟩ := settled x
  obtain ⟨a, ha, hba⟩ := hS b
  obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp
    (hu ⟨a, ha⟩ (show x ∈ level a from (hb.mono hba).bounded))
  exact ⟨j, mem_iUnion.mpr ⟨_, hj⟩, hx⟩

theorem degree (hk : ℵ₀ ≤ κ) : lindelofDegree (Space I) ≤ κ ↔ CofinalBound I κ :=
  ⟨fun h ↦ cofinal_of_cover (coverBound_iff.mpr ((le_max_right _ _).trans h)),
    fun h ↦ max_le hk (coverBound_iff.mp (h.cover hk))⟩

omit [Nonempty I] [WellFoundedLT I] in
theorem not_long (h : ¬ Long I) : CofinalBound I ℵ₁ := by
  unfold Long at h
  push Not at h
  exact h

theorem ultra (h : ¬ Long I) : UltraparacompactSpace (Space I) :=
  ultra_of_degree (coverBound_iff.mp ((not_long h).cover aleph0_lt_aleph_one.le))

end TopologyByExample.OrdinalTail
