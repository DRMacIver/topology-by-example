/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Rim
public import TopologyByExample.Theorems.PL.Surface.Spanned

/-!
# Bistellar regions in the cone on a disk boundary

The three shelling configurations use a stellar subdivision of a triangle,
the change of diagonal in a quadrilateral, and the inverse of a stellar
subdivision. Each identity leaves the same cone on the untouched edges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Bistellar

namespace Surface

variable {V : Type*} [Finite V] [DecidableEq V] {A : Finset (Finset V)} {a b c w : V}

/-- The first triangle is replaced by the cone from a fresh interior point. -/
theorem cone_triangle (h : Triple a b c) (hw : w ∉ ({a, b, c} : Finset V)) :
    cone (spanned (rim ({{a, b, c}} : Finset (Finset V)))) w = region {w} {a, b, c} := by
  rw [mem_insert, mem_insert, mem_singleton, not_or, not_or] at hw
  have ha : a ∉ ({w} : Finset V) := fun g ↦ hw.1 (mem_singleton.mp g).symm
  have hb : b ∉ ({w} : Finset V) := fun g ↦ hw.2.1 (mem_singleton.mp g).symm
  have hc : c ∉ ({w} : Finset V) := fun g ↦ hw.2.2 (mem_singleton.mp g).symm
  rw [rim_triangle h, cone_spanned_insert, cone_spanned_insert, cone_spanned_singleton,
    region_triple ha hb hc h.ab h.ac h.bc, sup_assoc, pair_comm b w, pair_comm c w,
    insert_comm a w, insert_comm a w, insert_comm b w]

/-- In an edge attachment the old cone and the new triangle share a diagonal. -/
theorem edge_source (h : Triple a b c) (he : Exposed A {a, b})
    (hw : w ∉ ({a, b, c} : Finset V)) :
    cone (spanned (rim A)) w ⊔ simplex {a, b, c} =
      region {a, b} {w, c} ⊔ cone (spanned ((rim A).erase {a, b})) w := by
  rw [mem_insert, mem_insert, mem_singleton, not_or, not_or] at hw
  have hw' : w ∉ ({a, b} : Finset V) := by
    rw [mem_insert, mem_singleton]; exact not_or.mpr ⟨hw.1, hw.2.1⟩
  have hc : c ∉ ({a, b} : Finset V) := by
    rw [mem_insert, mem_singleton]; exact not_or.mpr ⟨h.ac.symm, h.bc.symm⟩
  have heq := cone_spanned_insert w {a, b} ((rim A).erase {a, b})
  rw [insert_erase (mem_rim.mpr he)] at heq
  rw [heq, region_pair hw' hc hw.2.2, insert_comm c a, pair_comm c b]
  ac_rfl

/-- The cone on the modified boundary uses the opposite diagonal. -/
theorem edge_target (h : Triple a b c) (he : Exposed A {a, b})
    (hc : {c} ∉ spanned A) (hw : w ∉ ({a, b, c} : Finset V)) :
    cone (spanned (rim (insert {a, b, c} A))) w =
      region {w, c} {a, b} ⊔ cone (spanned ((rim A).erase {a, b})) w := by
  rw [mem_insert, mem_insert, mem_singleton, not_or, not_or] at hw
  have ha : a ∉ ({w, c} : Finset V) := by
    rw [mem_insert, mem_singleton]; exact not_or.mpr ⟨Ne.symm hw.1, h.ac⟩
  have hb : b ∉ ({w, c} : Finset V) := by
    rw [mem_insert, mem_singleton]; exact not_or.mpr ⟨Ne.symm hw.2.1, h.bc⟩
  rw [rim_edge h he hc, cone_spanned_insert, cone_spanned_insert, region_pair ha hb h.ab,
    insert_comm a w, insert_comm b w, sup_assoc]


/-- At a corner the two old cone faces and the new triangle meet in a single vertex. -/
theorem corner_source (h : Triple a b c) (hx : Exposed A {a, c}) (hy : Exposed A {b, c})
    (hw : w ∉ ({a, b, c} : Finset V)) :
    cone (spanned (rim A)) w ⊔ simplex {a, b, c} =
      region {c} {w, a, b} ⊔ cone (spanned (((rim A).erase {a, c}).erase {b, c})) w := by
  rw [mem_insert, mem_insert, mem_singleton, not_or, not_or] at hw
  have hw' : w ∉ ({c} : Finset V) := fun g ↦ hw.2.2 (mem_singleton.mp g)
  have ha : a ∉ ({c} : Finset V) := fun g ↦ h.ac (mem_singleton.mp g)
  have hb : b ∉ ({c} : Finset V) := fun g ↦ h.bc (mem_singleton.mp g)
  have h₁ := cone_spanned_insert w {a, c} ((rim A).erase {a, c})
  have h₂ := cone_spanned_insert w {b, c} (((rim A).erase {a, c}).erase {b, c})
  rw [insert_erase (mem_rim.mpr hx)] at h₁
  rw [insert_erase (mem_erase.mpr ⟨h.ac_bc.symm, mem_rim.mpr hy⟩)] at h₂
  rw [h₁, h₂, region_triple hw' ha hb hw.1 hw.2.1 h.ab]
  ac_rfl

/-- Filling the corner removes the interior vertex in the cone picture. -/
theorem corner_target (h : Triple a b c) (hx : Exposed A {a, c}) (hy : Exposed A {b, c})
    (he : {a, b} ∉ spanned A) (hw : w ∉ ({a, b, c} : Finset V)) :
    cone (spanned (rim (insert {a, b, c} A))) w =
      region {w, a, b} {c} ⊔ cone (spanned (((rim A).erase {a, c}).erase {b, c})) w := by
  have hc : c ∉ ({w, a, b} : Finset V) := by
    rw [mem_insert, mem_insert, mem_singleton]
    rw [mem_insert, mem_insert, mem_singleton, not_or, not_or] at hw
    exact not_or.mpr ⟨Ne.symm hw.2.2, not_or.mpr ⟨h.ac.symm, h.bc.symm⟩⟩
  rw [rim_corner h hx hy he, cone_spanned_insert, region_singleton hc]

end Surface

end TopologyByExample.PL
