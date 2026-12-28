/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.OrdinalColors
public import TopologyByExample.Theorems.WeakPPoints.HatPoint

/-!
# A hat function for all pair constraints

For a finite set of labels use all the colours of the pairs drawn from
that set. This is a derived hat function in the terminology of Baker and
Kunen. The resulting ultrafilter satisfies their mediocrity condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter

variable {κ : Cardinal.{0}} {X : Type}

/-- The finite colours forced by the pairs of labels in a finite set. -/
def pairHat (κ : Cardinal.{0}) : Hat (Label κ) (Index κ) := by
  classical
  exact fun p ↦ p.biUnion fun b ↦ p.biUnion fun a ↦
    if h : a < b then {colors b ⟨a, h⟩} else ∅

theorem color_mem {a b : Label κ} (h : a < b) :
    colors b ⟨a, h⟩ ∈ pairHat κ {a, b} := by
  classical
  unfold pairHat
  apply Finset.mem_biUnion.mpr
  refine ⟨b, by simp, Finset.mem_biUnion.mpr ⟨a, by simp, ?_⟩⟩
  simp [h]

/-- The pair-refinement condition, stated directly in terms of sets in
the ultrafilter. -/
def PairConstraints (p : Uniform X κ) : Prop :=
  ∀ B : Index κ → Set X, (∀ i, B i ∈ p.val) →
    ∃ D : Label κ → Set X, (∀ a, D a ∈ p.val) ∧
      ∀ a b, ∀ h : a < b, Below κ ((D a ∩ D b) \ B (colors b ⟨a, h⟩))

theorem HatPoint.pairConstraints {p : Uniform X κ} (h : HatPoint (pairHat κ) p) :
    PairConstraints p := by
  intro B hb
  let V (s : Finset (Index κ)) := ⋂ i ∈ s, B i
  have hv (s) : V s ∈ p.val :=
    (biInter_finset_mem (f := (p.val : Filter X)) s).mpr fun i _ ↦ hb i
  obtain ⟨D, hd, he⟩ := h V hv
  refine ⟨D, hd, fun a b hab ↦ ?_⟩
  apply (he {a, b} (by simp)).mono
  rintro x ⟨⟨ha, hb⟩, hn⟩
  constructor
  · exact mem_iInter₂.mpr fun i hi ↦ by
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact ha
      · exact (Finset.mem_singleton.mp hi).symm ▸ hb
  · exact fun hx ↦ hn (mem_iInter₂.mp hx _ (color_mem hab))

/-- A uniform ultrafilter with pair constraints at the successor of any
infinite regular cardinal. -/
theorem exists_pairConstraints (hr : κ.IsRegular) (hx : #X = κ) :
    ∃ p : Uniform X κ, PairConstraints p := by
  obtain ⟨p, hp⟩ := exists_hatPoint hr hx (mk_index (succ κ)).le
    (mk_index κ).le (pairHat κ)
  exact ⟨p, hp.pairConstraints⟩

end TopologyByExample.WeakPPoints
