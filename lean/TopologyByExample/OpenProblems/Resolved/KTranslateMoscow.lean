/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.KTranslate

/-!
# The Moscow property from a dense countable union of compact sets

Choose a continuous bump at each point of an open set U in a fixed
compact piece. Match each such point u with a limit w of countably many
sample points so that the translates of the sample bumps agree on w and u.
A point y satisfying all the same tests as x has the following property.
For every sample point j, the bump at j takes the same value at j and at
j w⁻¹ u x⁻¹ y. Thus u x⁻¹ y belongs to the closure of U. Taking all compact
pieces and then letting u approach x shows that y itself is in the closure.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.KTranslate

variable {G : Type} [Group G] [TopologicalSpace G] [ContinuousMul G] [T35Space G]

omit [Group G] [ContinuousMul G] in
private theorem bump {U : Set G} (hu : IsOpen U) (x : G) (hx : x ∈ U) :
    ∃ f : C(G, ℝ), ∀ y, f y = f x → y ∈ U := by
  obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular_isOpen x U hu hx
  refine ⟨⟨fun y ↦ (f y : ℝ), continuous_subtypeVal.comp hf⟩, fun y he ↦ ?_⟩
  have h : f y = f x := Subtype.ext he
  by_contra hn
  have hy : f y = 1 := h1 hn
  exact zero_ne_one (h0.symm.trans (h.symm.trans hy))

private theorem piece (K : ℕ → Set G) (hc : ∀ n, IsCompact (K n))
    (hd : Dense (⋃ n, K n)) {U : Set G} (hu : IsOpen U) (x : G) (n : ℕ) :
    ∃ P : Set G, IsGδ P ∧ x ∈ P ∧ ∀ y ∈ P, ∀ u ∈ U ∩ K n, u * x⁻¹ * y ∈ closure U := by
  classical
  have (m : ℕ) : CompactSpace (K m) := isCompact_iff_compactSpace.mp (hc m)
  let I := ↥(U ∩ K n)
  choose f hf using fun i : I ↦ bump hu i.val i.property.1
  let p (i : I) := test K (f i)
  obtain ⟨J, hJ, hmatch⟩ := match_tests (Subtype.val : I → G) (hc n)
    (fun i ↦ i.property.2) p (fun i ↦ continuous_test K (f i))
  refine ⟨⋂ j ∈ J, p j ⁻¹' {p j x}, ?_, mem_iInter₂.mpr (fun _ _ ↦ rfl), ?_⟩
  · exact IsGδ.biInter hJ fun j _ ↦
      isClosed_singleton.isGδ.preimage (continuous_test K (f j))
  intro y hy u hu'
  obtain ⟨w, hw, he⟩ := hmatch ⟨u, hu'⟩
  let T := fun z : G ↦ z * w⁻¹ * u * x⁻¹ * y
  have ht : MapsTo T ((Subtype.val : I → G) '' J) U := by
    rintro _ ⟨j, hj, rfl⟩
    have hxy : p j y = p j x := mem_iInter₂.mp hy j hj
    apply hf j
    have h₁ := test_eq hd hxy (j.val * w⁻¹ * u * x⁻¹)
    have h₂ := test_eq hd (he j hj) (j.val * w⁻¹)
    change f j (j.val * w⁻¹ * u * x⁻¹ * y) = f j j.val
    change f j (j.val * w⁻¹ * w) = f j (j.val * w⁻¹ * u) at h₂
    rw [h₁, inv_mul_cancel_right, ← h₂, inv_mul_cancel_right]
  have ht' : Continuous T :=
    (((continuous_id.mul continuous_const).mul continuous_const).mul continuous_const).mul
      continuous_const
  have h := ht.closure ht' hw
  simpa only [T, mul_inv_cancel, one_mul] using h

/-- Any Tychonoff paratopological group with a dense countable union of compact
sets is Moscow. -/
public theorem moscow (K : ℕ → Set G) (hc : ∀ n, IsCompact (K n))
    (hd : Dense (⋃ n, K n)) : IsMoscowSpace G := by
  intro U hu x hx
  choose P hp hx' hs using piece K hc hd hu x
  refine ⟨⋂ n, P n, IsGδ.iInter hp, mem_iInter.mpr hx', ?_⟩
  intro y hy
  have ht : MapsTo (fun u ↦ u * x⁻¹ * y) (U ∩ ⋃ n, K n) (closure U) := by
    rintro u ⟨hu', hm⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hm
    exact hs n y (mem_iInter.mp hy n) u ⟨hu', hn⟩
  have hx'' : x ∈ closure (U ∩ ⋃ n, K n) :=
    closure_minimal (hd.open_subset_closure_inter hu) isClosed_closure hx
  have h := ht.closure_left ((continuous_id.mul continuous_const).mul continuous_const)
    isClosed_closure hx''
  simpa only [mul_inv_cancel, one_mul] using h

end TopologyByExample.OpenProblems.Resolved.KTranslate
