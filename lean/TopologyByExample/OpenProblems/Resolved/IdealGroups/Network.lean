/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Scattered
public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Compact
import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Baire.Lemmas

/-!
# From scattered remainders to escaping sequences

Take a nonempty perfect subset of the closure of every positive set.
Discarding a set of scattered closure never loses any of its points from
the closure. Translating each perfect subset to contain the identity
therefore gives a network. Its members cannot have local compact bounds
in a countable Hausdorff group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

open AnalyticGroups
open scoped Pointwise

/-- A nonempty perfect set in a countable Hausdorff space is not compact.
Otherwise its singleton cover would contradict the Baire property. -/
theorem noncompact_perfect {X : Type} [TopologicalSpace X] [T2Space X] [Countable X]
    {Y : Set X} (h : Perfect Y) (hne : Y.Nonempty) : ¬ IsCompact Y := by
  intro hc
  have : Nonempty Y := hne.to_subtype
  have : CompactSpace Y := isCompact_iff_compactSpace.mp hc
  have hh : (⋃ y : Y, ({y} : Set Y)) = univ :=
    eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, rfl⟩
  obtain ⟨a, b, hb⟩ := nonempty_interior_of_iUnion_of_closed
    (fun _ ↦ isClosed_singleton) hh
  have hba : b = a := interior_subset hb
  subst a
  have hv := mem_interior_iff_mem_nhds.mp hb
  rw [nhds_subtype_eq_comap] at hv
  obtain ⟨V, hV, hs⟩ := mem_comap.mp hv
  obtain ⟨z, ⟨hz, hz'⟩, hne⟩ := preperfect_iff_nhds.mp h.preperfect b.val b.property V hV
  have he : (⟨z, hz'⟩ : Y) = b := hs (show (⟨z, hz'⟩ : Y) ∈ Subtype.val ⁻¹' V from hz)
  exact hne (congrArg Subtype.val he)

variable {G : Type} [Group G] [TopologicalSpace G] [Countable G]
  [T2Space G]

/-- Any preperfect subset accumulating on itself at the identity
fails every compact bound there. -/
theorem no_bound {A : Set G} (ha : (1 : G) ∈ A) (hp : Preperfect A) :
    ¬ BoundedNear A := by
  rintro ⟨U, hu, hc⟩
  have hne : (interior U ∩ A).Nonempty := ⟨1, mem_interior_iff_mem_nhds.mpr hu, ha⟩
  have h := (hp.open_inter (U := interior U) isOpen_interior).perfect_closure
  apply noncompact_perfect h hne.closure
  exact hc.of_isClosed_subset isClosed_closure (closure_mono fun _ hy ↦
    ⟨hy.2, interior_subset hy.1⟩)

/-- Countable refinement modulo sets of scattered closure yields a network
with escaping sequences inside every neighborhood. -/
theorem scattered_escapes [IsTopologicalGroup G]
    (h : AlmostNetwork (ScatteredClosure (X := G))) :
    ∃ H : ℕ → Set G, (∀ i, 1 ∈ H i) ∧ (∀ V ∈ 𝓝 (1 : G), ∃ i, H i ⊆ V) ∧
      ∀ i, ∀ V ∈ 𝓝 (1 : G), ∃ d : ℕ → G, (∀ n, d n ∈ H i ∩ V) ∧
        ∀ x (p : ℕ → ℕ), StrictMono p → ¬ Tendsto (d ∘ p) atTop (𝓝 x) := by
  obtain ⟨A, ha, hn⟩ := h
  choose Y hy he hp using fun i ↦ positive_perfect (ha i)
  choose y hY using he
  let e (i : ℕ) := Homeomorph.mulRight (y i)⁻¹
  let H (i : ℕ) := e i '' Y i
  apply network_escapes
  refine ⟨H, fun i ↦ ?_, fun V hv ↦ ?_⟩
  · apply no_bound (show 1 ∈ H i from ⟨y i, hY i, mul_inv_cancel _⟩)
    rw [preperfect_iff_nhds]
    rintro _ ⟨z, hz, rfl⟩ U hu
    obtain ⟨w, ⟨hw, hw'⟩, hne⟩ := preperfect_iff_nhds.mp (hp i).preperfect
      z hz _ ((e i).continuous.continuousAt hu)
    exact ⟨e i w, ⟨hw, mem_image_of_mem _ hw'⟩, (e i).injective.ne hne⟩
  · obtain ⟨W, hw, hc, hinv, hwv⟩ := exists_closed_nhds_one_inv_eq_mul_subset hv
    obtain ⟨i, hi⟩ := hn W hw
    have hs : Y i ⊆ W :=
      (still_dense (hy i) (hp i).preperfect hi).trans (closure_minimal
        (fun _ hz ↦ by_contra fun hn ↦ hz.2 ⟨hz.1, hn⟩) hc)
    have h1 : (y i)⁻¹ ∈ W := hinv ▸ inv_mem_inv.mpr (hs (hY i))
    refine ⟨i, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    exact hwv (mul_mem_mul (hs hz) h1)

end TopologyByExample.OpenProblems.Resolved.IdealGroups
