/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecRegularOpens
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Theorems.PointGames

/-!
# Nodec spaces with no infinite discrete subsets

At each point there is a neighbourhood almost contained in every other
neighbourhood. Avoiding earlier replies whenever possible therefore gives
a winning strategy in the point selection game. Choosing countable sets
in the finitely many regular opens also gives hereditary separability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

private theorem winning {x : X} {W : Set X} (hw : W ∈ 𝓝 x)
    (h : ∀ V ∈ 𝓝 x, (W \ V).Finite) :
    ∃ U : (n : ℕ) → (Fin n → X) → Set X, (∀ n t, U n t ∈ 𝓝 x) ∧
      ∀ s : ℕ → X, (∀ n, s n ∈ U n (past s n)) → Tendsto s atTop (𝓝 x) := by
  let E := {y : X | ({y} : Set X)ᶜ ∈ 𝓝 x}
  refine ⟨fun _ t ↦ W ∩ ⋂ y ∈ range t ∩ E, {y}ᶜ, fun _ t ↦ inter_mem hw
    ((biInter_mem ((finite_range t).inter_of_left E)).mpr fun _ hy ↦ hy.2), ?_⟩
  intro s hs V hv
  rw [← Nat.cofinite_eq_atTop]
  change (s ⁻¹' V) ∈ cofinite
  apply mem_cofinite.mpr
  have hm : MapsTo s (s ⁻¹' V)ᶜ (W \ V) := fun i hi ↦ ⟨(hs i).1, hi⟩
  refine (h V hv).of_injOn hm ?_
  have hne (i j : ℕ) (hj : s j ∉ V) (hij : i < j) (he : s i = s j) : False := by
    have hm : s j ∈ E := mem_of_superset hv fun y hy h ↦ hj ((mem_singleton_iff.mp h) ▸ hy)
    exact mem_iInter₂.mp (hs j).2 (s j) ⟨⟨⟨i, hij⟩, he⟩, hm⟩ rfl
  exact fun i hi j hj he ↦ le_antisymm (le_of_not_gt fun h ↦ hne _ _ hi h he.symm)
    (le_of_not_gt fun h ↦ hne _ _ hj h he)

variable [hf : NoInfiniteDiscreteSubspace X]

private theorem finite_difference (h : NodecSpace X) {U : Set X} (hu : IsOpen U) :
    (interior (closure U) \ U).Finite :=
  hf.out _ (iff_discrete.mp h _ (regular_difference hu))

/-- The first player can force convergence at every point of a nodec
space with only finite discrete subspaces. -/
theorem wSpace (h : NodecSpace X) : WSpace X := by
  have : CountablyManyRegularOpenSets X := NoInfiniteDiscreteSubspace.regularOpens
  constructor
  intro x
  let R := {V : Set X | IsRegularOpen V ∧ x ∈ V}
  have hr : R.Finite := CountablyManyRegularOpenSets.finite.subset fun _ h ↦ h.1
  have ho : IsOpen (⋂₀ R) := hr.isOpen_sInter fun _ h ↦ h.1.isOpen
  refine winning (ho.mem_nhds (mem_sInter.mpr fun _ h ↦ h.2)) fun V hv ↦ ?_
  obtain ⟨U, hs, hu, hx⟩ := mem_nhds_iff.mp hv
  have hm : interior (closure U) ∈ R :=
    ⟨isRegularOpen_interior_closure _, interior_maximal subset_closure hu hx⟩
  exact (h.finite_difference hu).subset fun _ hy ↦
    ⟨mem_sInter.mp hy.1 _ hm, fun h ↦ hy.2 (hs h)⟩

private theorem separable (h : NodecSpace X) : SeparableSpace X := by
  have : CountablyManyRegularOpenSets X := NoInfiniteDiscreteSubspace.regularOpens
  let R := {V : Set X | IsRegularOpen V}
  have : Finite R := CountablyManyRegularOpenSets.finite.to_subtype
  have select (V : R) : ∃ D ⊆ V.val, D.Countable ∧ (D = V.val ∨ D.Infinite) := by
    rcases V.val.finite_or_infinite with h | h
    · exact ⟨V.val, Subset.rfl, h.countable, .inl rfl⟩
    obtain ⟨D, hs, hc, hi⟩ := h.exists_subset_countable_infinite
    exact ⟨D, hs, hc, .inr hi⟩
  choose D hd hc hi using select
  refine ⟨⟨⋃ V, D V, countable_iUnion hc, dense_iff_inter_open.mpr fun U hu hne ↦ ?_⟩⟩
  let V : R := ⟨interior (closure U), isRegularOpen_interior_closure _⟩
  rcases hi V with he | he
  · obtain ⟨x, hx⟩ := hne
    exact ⟨x, hx, mem_iUnion.mpr ⟨V, he.symm ▸ (interior_maximal subset_closure hu hx)⟩⟩
  by_contra hn
  exact he ((h.finite_difference hu).subset fun x hx ↦
    ⟨hd V hx, fun hu ↦ hn ⟨x, hu, mem_iUnion.mpr ⟨V, hx⟩⟩⟩)

/-- Every subspace is separable if the ambient space is nodec and
has no infinite discrete subspace. -/
theorem hereditarilySeparable (h : NodecSpace X) : HereditarilySeparableSpace X := by
  constructor
  intro S
  have : NoInfiniteDiscreteSubspace S := NoInfiniteDiscreteSubspace.of_embedding
    IsEmbedding.subtypeVal
  exact (h.of_isEmbedding IsEmbedding.subtypeVal).separable

end TopologyByExample.NodecSpace
