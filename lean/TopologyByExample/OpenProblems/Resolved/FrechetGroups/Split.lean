/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Avoid
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Metric
public import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Topology.Algebra.IsUniformGroup.Defs
import Mathlib.Topology.Metrizable.Uniformity

/-!
# Splitting somewhere dense sets in a countable group

As in Hrušák and Shibakov, *Invariant Ideal Axiom*, Theorem 7,
a countable family refining the neighbourhoods modulo nowhere dense
sets gives a countable local base. We also verify the extraction property
for the group operation with its exceptional row at the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

open Set Filter Topology TopologicalSpace Function

namespace Nowhere

open scoped Pointwise

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]

theorem singleton (hm : ¬ MetrizableSpace G) (x : G) : IsNowhereDense {x} := by
  apply isClosed_singleton.isNowhereDense_iff.mpr
  by_contra hn
  obtain ⟨y, hy⟩ := ne_empty_iff_nonempty.mp hn
  have h : interior ({x} : Set G) = {x} :=
    Subset.antisymm interior_subset (singleton_subset_iff.mpr
      ((show y = x from interior_subset hy) ▸ hy))
  have : DiscreteTopology G := (MulAction.IsPretransitive.discreteTopology_iff G x).mpr
    (h ▸ isOpen_interior)
  exact hm inferInstance

theorem finite (hm : ¬ MetrizableSpace G) {X : Set G} (hx : X.Finite) :
    IsNowhereDense X := by
  have : Finite X := hx.to_subtype
  simpa using IsNowhereDense.iUnion fun x : X ↦ singleton hm x.val

/-- A countable family of somewhere dense sets can be split outside
one neighbourhood of the identity unless the group is metrizable. -/
theorem split (hm : ¬ MetrizableSpace G) (X : ℕ → Set G) :
    ∃ d : Set G, dᶜ ∈ 𝓝 (1 : G) ∧ ∀ i, ¬ IsNowhereDense (X i) →
      ¬ IsNowhereDense (X i ∩ d) := by
  by_contra! h
  let U := fun i ↦ interior (closure (X i))
  have hb : (𝓝 (1 : G)).HasBasis (fun i ↦ ¬ IsNowhereDense (X i))
      (fun i ↦ U i * (U i)⁻¹) := by
    refine ⟨fun V ↦ ⟨fun hv ↦ ?_, ?_⟩⟩
    · obtain ⟨W, hw, hwc, hinv, hmul⟩ := exists_closed_nhds_one_inv_eq_mul_subset hv
      obtain ⟨i, hi, hi'⟩ := h Wᶜ (by simpa)
      have hs : U i ⊆ W :=
        (interior_closure_subset (X := X i) (Y := W) (by grind) hi').trans hwc.closure_subset
      exact ⟨i, hi, (mul_subset_mul hs ((inv_subset_inv.mpr hs).trans_eq hinv)).trans hmul⟩
    · rintro ⟨i, hi, hi'⟩
      obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp hi
      refine mem_of_superset ((isOpen_interior.mul_right).mem_nhds ?_) hi'
      simpa using mul_mem_mul hx (inv_mem_inv.mpr hx)
  have := hb.isCountablyGenerated
  let : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have : (uniformity G).IsCountablyGenerated := by
    change (comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 (1 : G))).IsCountablyGenerated
    infer_instance
  exact hm UniformSpace.metrizableSpace

open Classical in
/-- At the identity avoid the unavoidable fixed pair by choosing a
single nonidentity value instead. -/
def twist (g a b : G) := if a = 1 then g else a * b⁻¹

omit [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] in
theorem twist_of_ne (g : G) {a : G} (b : G) (h : a ≠ 1) : twist g a b = a * b⁻¹ := by
  simp [twist, h]

theorem extract [FrechetUrysohnSpace G] {g : G} (hg : g ≠ 1) (A : Set G) :
    (∃ d : Set G, dᶜ ∈ 𝓝 (1 : G) ∧ ∀ a ∈ A, ∀ b, b ∈ d ∨ twist g a b ∈ d) ∨
    ∃ c : Set G, Converges 1 c ∧ (c ∩ A).Infinite := by
  by_cases h : 1 ∈ closure (A \ {1})
  · obtain ⟨c, hi, hs, hc⟩ := infinite_converges h fun h ↦ h.2 rfl
    exact .inr ⟨c, hc, hi.mono fun _ hx ↦ ⟨hx, (hs hx).1⟩⟩
  have hu : (closure (A \ {1}))ᶜ ∈ 𝓝 (1 : G) := isClosed_closure.isOpen_compl.mem_nhds h
  obtain ⟨W, hw, -, -, hww⟩ := exists_closed_nhds_one_inv_eq_mul_subset hu
  have hw' : W \ {g} ∈ 𝓝 (1 : G) :=
    inter_mem hw (isClosed_singleton.isOpen_compl.mem_nhds hg.symm)
  refine .inl ⟨(W \ {g})ᶜ, by simpa, fun a ha b ↦ ?_⟩
  by_cases hb : b ∈ W \ {g}
  swap
  · exact .inl hb
  right
  by_cases ha' : a = 1
  · simp [twist, ha']
  rw [twist_of_ne g b ha']
  intro h'
  have hmem : a ∈ W * W := by simpa using mul_mem_mul h'.1 hb.1
  exact hww hmem (subset_closure ⟨ha, ha'⟩)

end Nowhere

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
