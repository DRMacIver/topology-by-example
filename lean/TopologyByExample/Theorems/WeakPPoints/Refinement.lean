/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Active
public import TopologyByExample.Theorems.SparseTwin023

/-!
# Producing refinements from an independent row

On a single row, keep the points satisfying all tests required by the
subsets of their tag. This enforces the hat constraints modulo small errors
and is compatible with independence of all remaining rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter
open LinkedFilters

variable {κ : Cardinal.{0}} {C L I X : Type}
  {A : Matrix I X L C} {H : Hat L C} {F : Filter X} {K : Set I}

/-- An almost refinement of finite requirements by a family indexed by labels. -/
def Refines (κ : Cardinal.{0}) (H : Hat L C) (B : Finset C → Set X) (D : L → Set X) : Prop :=
  ∀ p : Finset L, p.Nonempty → Below κ (finiteIntersection D p \ B (H p))

namespace Matrix

/-- The refinement obtained from row `i`. -/
def refined (A : Matrix I X L C) (i : I) (B : Finset C → Set X) (a : L) :=
  {x ∈ A.entry i a | ∀ t ⊆ A.tag i x, x ∈ B t}

theorem Independent.refines (ha : A.Independent κ H) (i : I) (B : Finset C → Set X) :
    Refines κ H B (A.refined i B) := by
  intro p hp
  apply (ha.small i p hp).mono
  rintro x ⟨hx, hn⟩
  have hx' : ∀ a ∈ p, x ∈ A.refined i B a := mem_iInter₂.mp hx
  obtain ⟨a, hac⟩ := hp
  exact ⟨fun b hb ↦ (hx' b hb).1, fun hs ↦ hn ((hx' a hac).2 _ hs)⟩

theorem Active.refined_finite (h : A.Active H F K) {i : I} (hi : i ∈ K)
    {B : Finset C → Set X} (hb : ∀ t, B t ∈ F) (p : Finset L) :
    A.Active H (F ⊓ 𝓟 (finiteIntersection (A.refined i B) p)) (K \ ({i} : Finset I)) := by
  classical
  let t := Test.forLabels H p
  let D := A.box {i} (fun _ ↦ t)
  have hs : (({i} : Finset I) : Set I) ⊆ K := by simpa
  have he : A.Active H (F ⊓ 𝓟 D) (K \ ({i} : Finset I)) :=
    h.add_box {i} hs fun _ ↦ t
  apply he.weaken
  refine le_inf inf_le_left (le_principal_iff.mpr ?_)
  have hu : (⋂ s ∈ t.tag.powerset, B s) ∈ F :=
    (biInter_finset_mem _).mpr fun s _ ↦ hb s
  apply mem_of_superset (inter_mem (mem_inf_of_right (mem_principal_self D))
    (mem_inf_of_left hu))
  rintro x ⟨hx, hx'⟩
  have hxt := hx i (Finset.mem_singleton_self _)
  apply mem_iInter₂.mpr
  intro a ha
  refine ⟨hxt.2 a ha, fun s hst ↦ mem_iInter₂.mp hx' s (Finset.mem_powerset.mpr ?_)⟩
  exact hst.trans hxt.1.subset

theorem Active.add_refined (h : A.Active H F K) {i : I} (hi : i ∈ K)
    {B : Finset C → Set X} (hb : ∀ t, B t ∈ F) :
    A.Active H (adjoinFamily F (A.refined i B)) (K \ ({i} : Finset I)) :=
  Active.directed (fun p ↦ h.refined_finite hi hb p)
    (finiteIntersection_directed _ _)

end Matrix

end TopologyByExample.WeakPPoints
