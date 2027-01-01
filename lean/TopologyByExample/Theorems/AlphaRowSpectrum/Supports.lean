/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSupports
public import TopologyByExample.Theorems.AlphaRigidity.Pieces
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The ideal of supports on which selection is possible

For every point and each of the five levels, admissible supports
are closed under finite unions. Their membership depends only on
which subsets of the support converge at the specified point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} {k : Kind} {x p : X} {D E : Set X}

/-- Selection needs just the convergence data on the support. -/
theorem SelectsOn.congr {t u : TopologicalSpace X} (h : @SelectsOn X t k x D)
    (he : ∀ A ⊆ D, @Converges X t x A ↔ @Converges X u p A) :
    @SelectsOn X u k p D := by
  intro s hs hd hh
  obtain ⟨A, ha, hc, hi, ht, hp⟩ := h s
    (fun n ↦ ⟨(hs n).1, (hs n).2.1, (he _ (hd n)).mpr (hs n).2.2⟩) hd hh
  exact ⟨A, ha, hc, hi, (he _ (ha.trans (iUnion_subset hd))).mp ht, hp⟩

variable [TopologicalSpace X]

/-- Every level holds on a support that is itself convergent. -/
theorem Converges.selectsOn (h : Converges x D) (k : Kind) : SelectsOn k x D := by
  refine SelectsOn.weaken (k := .one) ?_ (by cases k <;> decide)
  intro s hs hd _
  exact hs.solution h (show ∀ i, (s i \ D).Finite from fun i ↦
    finite_empty.subset (sdiff_eq_empty.mpr (hd i)).subset)

/-- No topological assumption on either support is required. -/
theorem SelectsOn.union (h : SelectsOn k x D) (h' : SelectsOn k x E) :
    SelectsOn k x (D ∪ E) := by
  let U := insert x (D ∪ E)
  let y : U := ⟨x, .inl rfl⟩
  let F (b : Bool) := if b then D else E
  let G (b : Bool) : Set U := Subtype.val ⁻¹' insert x (F b)
  have hm (b) : y ∈ G b := mem_insert _ _
  refine selectsOn_iff_subspace.mpr
    (Selects.of_finite_cover (x := y) hm (mem_of_superset univ_mem ?_) ?_)
  · intro p _
    rcases p.property with he | he | he
    · exact mem_iUnion.mpr ⟨true, .inl he⟩
    · exact mem_iUnion.mpr ⟨true, .inr he⟩
    exact mem_iUnion.mpr ⟨false, .inr he⟩
  intro b
  have hf : SelectsOn k x (F b) := by
    cases b
    · exact h'
    exact h
  have hs : SelectsOn k x (insert x (F b)) :=
    hf.enlarge ((finite_singleton x).subset fun _ hz ↦ hz.1.resolve_right hz.2)
  exact hs.of_embedding (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal) rfl
    (range_subset_iff.mpr fun p ↦ p.property)

/-- Selecting on the entire space is the original point property. -/
theorem selectsOn_univ : SelectsOn k x univ ↔ Selects k x :=
  ⟨fun h s hs ↦ h s hs (fun _ ↦ subset_univ _), fun h ↦ h.on _⟩

end TopologyByExample.Alpha
