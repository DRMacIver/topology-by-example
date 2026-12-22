/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteDimensionLabels
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.PartialLocal

/-!
# Open covers of partial and finite labellings

Every orbit specialises to the orbit of a one-coordinate restriction.
These orbits are indexed by the natural numbers even when the group
is uncountable. For the finite labellings their least neighbourhoods
give a point-finite refinement of every open cover. For arbitrary
partial labellings they give a countable cover with no such refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

private theorem lindelof_of_specializes {X : Type*} [TopologicalSpace X]
    (f : ℕ → X) (h : ∀ x, ∃ n, x ⤳ f n) : LindelofSpace X := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun U ho hc ↦ ?_⟩
  choose g hg using fun n ↦ mem_iUnion.mp (hc (mem_univ (f n)))
  refine ⟨range g, countable_range _, fun x _ ↦ ?_⟩
  obtain ⟨n, hs⟩ := h x
  exact mem_iUnion₂.mpr ⟨g n, mem_range_self n, hs.mem_open (ho _) (hg n)⟩

variable {G : Type*} [Group G]

private def singleLabel (n : ℕ) : FiniteLabels.Total G :=
  ⟨⟨fun i ↦ if i = n then some 1 else none, n, 1, by simp⟩, by
    refine (finite_singleton n).subset fun i hi ↦ ?_
    exact by_contra fun h ↦ hi (ite_eq_right h)⟩

private theorem specializes_singleLabel (x : PartialLabels.Total G) :
    ∃ (n : ℕ) (g : G), (g • x) ⤳ (singleLabel n).val := by
  obtain ⟨n, a, hn⟩ := x.nonblank
  refine ⟨n, a⁻¹, PartialLabels.specializes_iff.mpr ?_⟩
  intro i b hb
  change (if i = n then some 1 else none) = some b at hb
  split at hb
  · subst i
    rw [PartialLabels.smul_val, hn]
    simpa only [Option.map_some, inv_mul_cancel] using hb
  · cases hb

namespace PartialLabels

private theorem specializes_single (x : Space G) : ∃ n, x ⤳ project (singleLabel n).val := by
  obtain ⟨y, rfl⟩ := quotient_covering.surjective x
  obtain ⟨n, g, hs⟩ := specializes_singleLabel y
  have h := hs.map quotient_covering.continuous
  rw [quotient_covering.map_smul] at h
  exact ⟨n, h⟩

/-- The one-coordinate orbits suffice to choose a countable subcover. -/
theorem lindelof : LindelofSpace (Space G) :=
  lindelof_of_specializes (fun n ↦ project (singleLabel n).val) specializes_single

private theorem single_mem {n m : ℕ}
    (h : project (singleLabel (G := G) n).val ∈ nhdsKer {project (singleLabel m).val}) :
    n = m := by
  rw [← project_nhdsKer (open_nhdsKer_of_finite (singleLabel m).property)] at h
  obtain ⟨x, hx, he⟩ := h
  obtain ⟨g, rfl⟩ := quotient_covering.apply_eq_iff_mem_orbit.mp he
  have hval := specializes_iff.mp (mem_nhdsKer_singleton.mp hx) m 1 (by simp [singleLabel])
  by_contra hn
  simp [smul_val, singleLabel, Ne.symm hn] at hval

/-- Each one-coordinate neighbourhood is forced into every refinement of their cover.
The orbit of the constant identity sequence belongs to all of them. -/
theorem not_countablyMetacompact : ¬CountablyMetacompactSpace (Space G) := by
  intro h
  let p (n : ℕ) : Space G := project (singleLabel n).val
  let U (n : ℕ) := nhdsKer {p n}
  have hop : ∀ u ∈ range U, IsOpen u := by
    rintro _ ⟨n, rfl⟩
    exact open_project_nhdsKer (open_nhdsKer_of_finite (singleLabel n).property)
  have hcov : ⋃₀ range U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hs⟩ := specializes_single x
    exact ⟨U n, mem_range_self n, mem_nhdsKer_singleton.mpr hs⟩
  have hinj : Function.Injective U := by
    intro n m he
    apply single_mem (G := G)
    change p n ∈ U m
    rw [← he]
    exact mem_nhdsKer_singleton.mpr specializes_rfl
  obtain ⟨V, hv, hvc, hvf, hsub⟩ := h.pointFinite_refinement _ (countable_range _) hop hcov
  let a : Total G := ⟨fun _ ↦ some 1, 0, 1, rfl⟩
  apply infinite_range_of_injective hinj
  refine ((hvf (project a)).image Subtype.val).subset ?_
  rintro _ ⟨n, rfl⟩
  obtain ⟨v, hv', hnv⟩ := (show p n ∈ ⋃₀ V by rw [hvc]; trivial)
  obtain ⟨_, ⟨m, rfl⟩, hvm⟩ := hsub v hv'
  obtain rfl := single_mem (hvm hnv)
  have he : v = U n := hvm.antisymm ((hv v hv').nhdsKer_subset.mpr (singleton_subset_iff.mpr hnv))
  have hs : a ⤳ (singleLabel n).val := by
    apply specializes_iff.mpr
    intro i b hb
    change (if i = n then some 1 else none) = some b at hb
    split at hb
    · exact hb
    · cases hb
  refine ⟨⟨v, hv'⟩, ?_, he⟩
  change project a ∈ v
  rw [he]
  exact mem_nhdsKer_singleton.mpr (hs.map quotient_covering.continuous)

end PartialLabels

namespace FiniteLabels

private theorem specializes_single (x : Space G) : ∃ n, x ⤳ project (singleLabel n) := by
  obtain ⟨y, rfl⟩ := quotient_covering.surjective x
  obtain ⟨n, g, hs⟩ := specializes_singleLabel y.val
  have h := ((subtype_specializes_iff (g • y) (singleLabel n)).mpr hs).map
    quotient_covering.continuous
  rw [quotient_covering.map_smul] at h
  exact ⟨n, h⟩

/-- The one-coordinate restrictions also suffice for the finite label space. -/
theorem lindelof : LindelofSpace (Space G) :=
  lindelof_of_specializes (fun n ↦ project (singleLabel n)) specializes_single

/-- The least neighbourhoods of one-coordinate orbits form a point-finite open refinement. -/
theorem metacompact : MetacompactSpace (Space G) where
  pointFinite_refinement U ho hc := by
    have : AlexandrovDiscrete (Space G) := alexandrov
    let V (n : ℕ) : Set (Space G) := nhdsKer {project (singleLabel n)}
    refine ⟨range V, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact isOpen_nhdsKer
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨n, hs⟩ := specializes_single x
      exact ⟨V n, mem_range_self n, mem_nhdsKer_singleton.mpr hs⟩
    · intro x
      refine ((finite_closure x).image (fun y ↦ nhdsKer {y})).of_injOn
        (f := Subtype.val) ?_ Subtype.val_injective.injOn
      rintro ⟨_, n, rfl⟩ hx
      exact ⟨project (singleLabel n),
        specializes_iff_mem_closure.mp (mem_nhdsKer_singleton.mp hx), rfl⟩
    · rintro _ ⟨n, rfl⟩
      obtain ⟨u, hu, hx⟩ := (show project (singleLabel (G := G) n) ∈ ⋃₀ U by rw [hc]; trivial)
      exact ⟨u, hu, (ho u hu).nhdsKer_subset.mpr (singleton_subset_iff.mpr hx)⟩

end FiniteLabels

end TopologyByExample
