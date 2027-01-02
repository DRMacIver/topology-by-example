/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Requirements
public import TopologyByExample.Theorems.AlphaTriple.Tails
public import TopologyByExample.Theorems.AlphaTriple.Hits
import all TopologyByExample.Theorems.AlphaTriple.Tails
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Restricted cofinite selection in the matrix model

Every row-finite union is allowed. For the half property only the
ultrafilter-large sections need to be coordinated. Use an infinite
subunion of their labels and the P-point envelope in each remaining
section.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.RowSpectrum

open TopologyByExample.Alpha.Matrix Triple PowerMatrices Timing

variable {m : Data} {p : Ultrafilter ℕ} {B H : Set (Set ℕ)} {L : Set ℕ}

/-- Projection of a subset of a union of standard rows. -/
theorem used_subset {A : Set D} (h : A ⊆ block row L) : used A ⊆ L := by
  rintro _ ⟨a, ha, rfl⟩
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (h ha)
  exact (show a.1 = i from he).symm ▸ hi

/-- For a full hit bound, row-finite sets have cofinite amalgamation. -/
theorem base (h : Built m p B H univ) : BaseOne (corner m) row := by
  intro t ht hf
  obtain ⟨U, hu, he⟩ := trim hf
  have hs : m.plan.small U := by
    apply (h.bound _).mpr
    exact of_finite_many h.point h.nested
      (finite_empty.subset fun i hi ↦ (mem_many.mp hi (hu i)).elim) (mem_univ _)
  obtain ⟨A, ha, hm⟩ := h.merge.approximate ht hs
  refine ⟨A, ha, fun n ↦ ((he n).union (hm n)).subset ?_⟩
  exact fun a hx ↦ or_iff_not_imp_left.mpr fun he' ↦
    ⟨⟨hx.1, by_contra fun h' ↦ he' ⟨hx.1, h'⟩⟩, hx.2⟩

/-- Sufficiency of the subunion condition on a single support. -/
theorem half (h : Built m p B H univ) (hl : L ∈ H) (hu : SubunionsOn B L) :
    L ∈ success (corner m) row .half := by
  intro s hs he hd
  have sub (i) := (large_subset h.point (s i)).trans
    ((many_subset (s i)).trans (used_subset (he i)))
  obtain ⟨E, hi, hm⟩ := hu (fun n ↦ large p (s n)) sub
    (fun n ↦ (h.allowed (hs n).2.2).cofinite)
    (fun _ _ hij ↦ large_disjoint p (hd rfl hij))
  have hb : Nested B univ univ :=
    ⟨h.nested.cofinite, full, full, subset_univ _, Subset.rfl⟩
  obtain ⟨A, ha, ht⟩ := Triple.cover h.point hb rfl hm
  let U := block row L ∩ A
  have hw : Allowed p B H univ U := by
    have hc := (ha.mono hb (show U ⊆ A from inter_subset_right)).cofinite
    exact ⟨hc, h.nested.infinite.lower ((many_subset U).trans
      (used_subset inter_subset_left)) hl, mem_univ _⟩
  have he' : E ∈ rowIdeal .cofinite (corner m) s := by
    refine (h.merge.row_iff hs (by simp)).mpr ⟨U, (h.bound _).mpr hw, fun n hn ↦ ?_⟩
    exact (ht n hn).subset fun a hz ↦ ⟨hz.1, fun h' ↦ hz.2 ⟨he n hz.1, h'⟩⟩
  obtain ⟨Y, hy, hf⟩ := he'
  exact hs.solution hy (hi.mono hf)

end TopologyByExample.Alpha.RowSpectrum
