/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Shapes
public import TopologyByExample.Theorems.PL.Surface.Degree
public import TopologyByExample.Theorems.PL.Surface.Glue
public import TopologyByExample.Theorems.PL.Surface.Boundary

/-!
# Reducing a shelled disk to a cone by bistellar moves

An induction over the shelling keeps every face attached along the
boundary in place. The last step is a diagonal flip for an edge
attachment or the removal of an interior vertex for a corner attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Bistellar

namespace Surface

variable {V : Type*} [Finite V] [DecidableEq V] {A : Finset (Finset V)}
  {t : Finset V} {a b c w : V}

omit [Finite V] in
private theorem fresh_split (hw : {w} ∉ spanned (insert t A)) :
    w ∉ t ∧ {w} ∉ spanned A := by
  rw [spanned_insert, Bistellar.mem_sup, mem_simplex, singleton_subset_iff,
    and_iff_right (singleton_nonempty _), not_or] at hw
  exact hw

private theorem edge_replacement (h : Triple a b c) (he : Exposed A {a, b})
    (hc : {c} ∉ spanned A) (hw : w ∉ ({a, b, c} : Finset V))
    (ih : ConeReplacement w (spanned A) (spanned (rim A))) :
    ConeReplacement w (spanned (insert {a, b, c} A))
      (spanned (rim (insert {a, b, c} A))) := by
  have hab : ({a, b} : Finset V) ⊆ {a, b, c} :=
    insert_subset_insert _ (singleton_subset_iff.mpr (mem_insert_self _ _))
  have hc' : c ∈ ({a, b, c} : Finset V) :=
    mem_insert_of_mem (mem_insert_of_mem (mem_singleton_self _))
  have hwc : w ∉ ({c} : Finset V) := fun g ↦ hw (mem_singleton.mp g ▸ hc')
  have ht : ({a, b, c} : Finset V) ∉ A :=
    notMem_family_of_subset hc (singleton_subset_iff.mpr hc') (singleton_nonempty _)
  have hd : Disjoint ({a, b} : Finset V) {w, c} := by
    rw [disjoint_insert_right, disjoint_singleton_right]
    exact ⟨fun g ↦ hw (hab g), fun g ↦ (mem_insert.mp g).elim h.ac.symm
      (fun q ↦ h.bc.symm (mem_singleton.mp q))⟩
  rw [spanned_insert]
  exact ih.attach hw (edge_inter_le he hc) (new_boundary_le ht) ⟨insert_nonempty _ _, hab⟩
    (edge_notMem_boundary h he hc) (mem_insert_self _ _)
    (notMem_cone_boundary hc (singleton_nonempty _) hwc) hd
    (edge_source h he hw) (edge_target h he hc hw)


private theorem corner_replacement (h : Triple a b c) (hs : Shelling A)
    (hx : Exposed A {a, c}) (hy : Exposed A {b, c}) (he : {a, b} ∉ spanned A)
    (hw : w ∉ ({a, b, c} : Finset V))
    (ih : ConeReplacement w (spanned A) (spanned (rim A))) :
    ConeReplacement w (spanned (insert {a, b, c} A))
      (spanned (rim (insert {a, b, c} A))) := by
  have hab : ({a, b} : Finset V) ⊆ {a, b, c} :=
    insert_subset_insert _ (singleton_subset_iff.mpr (mem_insert_self _ _))
  have hc : c ∈ ({a, b, c} : Finset V) :=
    mem_insert_of_mem (mem_insert_of_mem (mem_singleton_self _))
  have hwab : w ∉ ({a, b} : Finset V) := fun g ↦ hw (hab g)
  have ht := notMem_family_of_subset he hab (insert_nonempty _ _)
  have hd : Disjoint ({c} : Finset V) {w, a, b} := by
    rw [disjoint_singleton_left, mem_insert, mem_insert, mem_singleton]
    exact not_or.mpr ⟨fun g ↦ hw (g ▸ hc), not_or.mpr ⟨h.ac.symm, h.bc.symm⟩⟩
  rw [spanned_insert]
  exact ih.attach hw (corner_inter_le hx hy he) (new_boundary_le ht)
    ⟨singleton_nonempty _, singleton_subset_iff.mpr hc⟩ (hs.corner_notMem_boundary h hx hy he)
    (mem_insert_self _ _) (notMem_cone_boundary he (insert_nonempty _ _) hwab) hd
    (corner_source h hx hy hw) (corner_target h hx hy he hw)

/-- A shelled disk may be replaced by a cone in any ambient complex
attached only along its boundary, using an unused apex. -/
theorem Shelling.coneReplacement (hs : Shelling A) (hw : {w} ∉ spanned A) :
    ConeReplacement w (spanned A) (spanned (rim A)) := by
  induction hs with
  | triangle h =>
    rw [spanned_singleton, mem_simplex, and_iff_right (singleton_nonempty _),
      singleton_subset_iff] at hw
    rw [spanned_singleton]
    exact ConeReplacement.initial (insert_nonempty _ _) hw (cone_triangle h hw)
  | edge h _ he hc ih =>
    obtain ⟨hw', hwA⟩ := fresh_split hw
    exact edge_replacement h he hc hw' (ih hwA)
  | corner h old hx hy he ih =>
    obtain ⟨hw', hwA⟩ := fresh_split hw
    exact corner_replacement h old hx hy he hw' (ih hwA)

/-- A shelled disk is bistellarly equivalent to the cone on its exposed
boundary by moves fixing that boundary. -/
theorem Shelling.bistellar (hs : Shelling A) (hw : {w} ∉ spanned A) :
    Bistellar.Equivalent (spanned (rim A)) (spanned A) (cone (spanned (rim A)) w) :=
  (hs.coneReplacement hw).relative (boundary_le A) hw

end Surface

end TopologyByExample.PL
