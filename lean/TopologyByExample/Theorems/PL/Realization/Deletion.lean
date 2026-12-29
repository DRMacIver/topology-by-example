/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Truncation

/-!
# Vertex truncations and vertex deletions

Truncating a vertex in a finite complex attaches a collar along the link
in the deletion. Hence if the deletion is a cone on the link, the
truncation is also a cone on its new boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set
open scoped unitInterval

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V} {v : V}

/-- The part of a realization where the specified vertex is not the unique maximum. -/
abbrev Truncation (K : PreAbstractSimplicialComplex V) (v : V) :=
  {z : Realization K // ∃ i ≠ v, z.val v ≤ z.val i}

namespace Truncation

/-- The cut where the specified vertex ties another one for maximal weight. -/
def cut (K : PreAbstractSimplicialComplex V) (v : V) : Set (Truncation K v) :=
  {z | ∀ i, z.val.val i ≤ z.val.val v}

/-- Include the original deletion in the truncation. -/
def inclusion (K : PreAbstractSimplicialComplex V) (v : V) (x : Realization (deletion K v)) :
    Truncation K v := by
  refine ⟨incl (deletion_le K v) x, ?_⟩
  obtain ⟨i, hi⟩ := x.support_nonempty
  exact ⟨i, fun h ↦ x.support_mem.2 (h ▸ hi),
    (deletion_coord_zero x).trans_le (x.nonneg i)⟩

theorem inclusion_val (x : Realization (deletion K v)) :
    (inclusion K v x).val = incl (deletion_le K v) x := rfl

theorem continuous_inclusion (K : PreAbstractSimplicialComplex V) (v : V) :
    Continuous (inclusion K v) :=
  (continuous_incl (deletion_le K v)).subtype_mk (fun x ↦ (inclusion K v x).property)

theorem inclusion_injective (K : PreAbstractSimplicialComplex V) (v : V) :
    Function.Injective (inclusion K v) := by
  intro x y h
  exact incl_injective (deletion_le K v)
    (congrArg (fun z : Truncation K v ↦ z.val) h)

theorem mem_range_inclusion (z : Truncation K v) :
    z ∈ range (inclusion K v) ↔ z.val.val v = 0 := by
  constructor
  · rintro ⟨x, rfl⟩
    exact deletion_coord_zero x
  · intro h
    obtain ⟨x, hx⟩ := (mem_range_incl_deletion z.val).mpr h
    exact ⟨x, Subtype.ext hx⟩

end Truncation

variable [DecidableEq V]

omit [Fintype V] in
theorem link_omits_vertex (K : PreAbstractSimplicialComplex V) (v : V) :
    {v} ∉ link K {v} :=
  fun h ↦ (mem_link_singleton.mp h).2.1 (Finset.mem_singleton_self _)

omit [Fintype V] in
theorem cone_link_le (hv : {v} ∈ K) : cone (link K {v}) v ≤ K :=
  (closedStar_eq_cone_link hv) ▸ closedStar_le K v

namespace Truncation

/-- The collar running from the original link to the new cut. -/
def collar (hv : {v} ∈ K) (p : I × Realization (link K {v})) : Truncation K v :=
  ⟨incl (cone_link_le hv) (coneCollar (link K {v}) v p),
    (mem_range_coneCollar_iff (link_omits_vertex K v) _).mp (mem_range_self p)⟩

theorem collar_val (hv : {v} ∈ K) (p : I × Realization (link K {v})) :
    (collar hv p).val = incl (cone_link_le hv) (coneCollar (link K {v}) v p) := rfl

theorem continuous_collar (hv : {v} ∈ K) : Continuous (collar hv) :=
  ((continuous_incl (cone_link_le hv)).comp (continuous_coneCollar _ _)).subtype_mk _

theorem collar_injective (hv : {v} ∈ K) : Function.Injective (collar hv) := by
  intro p q h
  exact coneCollar_injective (link_omits_vertex K v)
    (incl_injective (cone_link_le hv) (congrArg (fun z : Truncation K v ↦ z.val) h))

theorem collar_zero (hv : {v} ∈ K) (x : Realization (link K {v})) :
    collar hv (0, x) = inclusion K v (incl (link_singleton_le_deletion K v) x) := by
  apply Subtype.ext
  rw [collar_val, coneCollar_zero, inclusion_val]
  rfl

theorem collar_disjoint (hv : {v} ∈ K) (t : I) (x : Realization (link K {v})) (ht : t ≠ 0) :
    collar hv (t, x) ∉ range (inclusion K v) :=
  fun h ↦ (coneCollar_val_pos (link_omits_vertex K v) ht x).ne'
    ((mem_range_inclusion _).mp h)

/-- The truncation is the union of the deletion and the product collar. -/
theorem cover (hv : {v} ∈ K) (z : Truncation K v) :
    z ∈ range (inclusion K v) ∨ z ∈ range (collar hv) := by
  rcases (z.val.nonneg v).eq_or_lt with h | h
  · exact Or.inl ((mem_range_inclusion z).mpr h.symm)
  have hs : z.val.support ∈ cone (link K {v}) v := by
    rw [← closedStar_eq_cone_link hv, mem_closedStar,
      Finset.insert_eq_of_mem ((z.val.mem_support v).mpr h)]
    exact ⟨z.val.support_nonempty, z.val.support_mem⟩
  let x : Realization (cone (link K {v}) v) :=
    ⟨z.val.val, z.val.nonneg, z.val.sum_eq_one, z.val.support, hs,
      fun i hi ↦ (z.val.mem_support i).mpr hi⟩
  obtain ⟨p, hp⟩ := (mem_range_coneCollar_iff (link_omits_vertex K v) x).mpr z.property
  exact Or.inr ⟨p, Subtype.ext (congrArg (incl (cone_link_le hv)) hp)⟩

/-- The new cut coincides with the outer edge of the collar. -/
theorem range_collar_one (hv : {v} ∈ K) :
    range (fun x ↦ collar hv (1, x)) = cut K v := by
  ext z
  constructor
  · rintro ⟨x, rfl⟩
    exact (coneCollar_max_iff (link_omits_vertex K v) 1 x).mpr rfl
  · intro hz
    rcases cover hv z with h | ⟨⟨t, x⟩, rfl⟩
    · obtain ⟨i, hi⟩ := z.val.support_nonempty
      have hp := (z.val.mem_support i).mp hi
      exact (hp.not_ge ((hz i).trans_eq ((mem_range_inclusion z).mp h))).elim
    · have ht := (coneCollar_max_iff (link_omits_vertex K v) t x).mp hz
      exact ⟨x, ht ▸ rfl⟩

/-- A conical deletion gives a conical truncation, with the new cut as base. -/
theorem isCone_cut (hv : {v} ∈ K) (h : IsCone (range (incl (link_singleton_le_deletion K v)))) :
    IsCone (cut K v) := by
  rw [← range_collar_one hv]
  exact h.attach_collar (continuous_incl _) _ (continuous_inclusion K v) (inclusion_injective K v)
    (collar hv) (continuous_collar hv) (collar_injective hv) (collar_zero hv)
    (collar_disjoint hv) (cover hv)

end Truncation

/-- A homeomorphism of a vertex deletion to the cone on its link that fixes
the link supplies the conical structure used in vertex truncation. -/
theorem isCone_deletion_of_homeomorph
    (f : Realization (deletion K v) ≃ₜ Realization (cone (link K {v}) v))
    (hf : ∀ x : Realization (link K {v}), (f (incl (link_singleton_le_deletion K v) x)).val =
      x.val) : IsCone (range (incl (link_singleton_le_deletion K v))) := by
  have he (x : Realization (link K {v})) :
      f (incl (link_singleton_le_deletion K v) x) = incl (le_cone (link K {v}) v) x :=
    Subtype.ext (hf x)
  refine (isCone_realization (link_omits_vertex K v)).congr f.symm fun x ↦ ?_
  constructor
  · rintro ⟨y, hy⟩
    exact ⟨y, (he y).symm.trans (f.eq_symm_apply.mp hy)⟩
  · rintro ⟨y, rfl⟩
    exact ⟨y, f.eq_symm_apply.mpr (he y)⟩

end TopologyByExample.PL
