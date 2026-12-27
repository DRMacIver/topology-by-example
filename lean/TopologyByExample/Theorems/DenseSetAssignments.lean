/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecCompactSets
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.SparseTwin062
import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Order.Zorn
import Mathlib.Tactic.TypeStar

/-!
# Two D-space conditions and the cofinite topology

T₁⁄₂ gives a largest element in every nonempty directed set. For the unrelated
neighbourhood assignment property, a maximal system of isolating neighbourhoods
on nonisolated points suffices under the T_D and nodec hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A T₁⁄₂ space is a monotone convergence space. -/
theorem THalfSpace.dSpace (h : THalfSpace X) : DSpace X := by
  have : TDSpace X := h.td
  refine ⟨t0Space_of_tdSpace, fun D hd hdir ↦ ?_⟩
  have hm : ∃ x ∈ D, ∀ y ∈ D, SpecLE y x := by
    by_cases hi : ∃ x ∈ D, IsOpen ({x} : Set X)
    · obtain ⟨x, hx, ho⟩ := hi
      refine ⟨x, hx, fun y hy ↦ ?_⟩
      obtain ⟨z, _, hxz, hyz⟩ := hdir x hx y hy
      have he : z = x := specLE_iff_forall_isOpen.mp hxz _ ho rfl
      exact he ▸ hyz
    obtain ⟨x, hx⟩ := hd
    refine ⟨x, hx, fun y hy ↦ ?_⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
    have hc := (h z).resolve_left fun ho ↦ hi ⟨z, hz, ho⟩
    have he : x = z := hc.closure_subset hxz
    exact he.symm ▸ hyz
  obtain ⟨x, hx, hmax⟩ := hm
  exact ⟨x, ⟨hmax, fun _ hu ↦ hu x hx⟩, subset_closure hx⟩

/-- In a cofinite topology the closure of a nowhere dense set is finite. -/
theorem NodecSpace.of_cofinite [HasCofiniteTopology X] : NodecSpace X := by
  have : T1Space X := HasCofiniteTopology.t1
  intro A ha
  rcases eq_empty_or_nonempty A with he | ⟨x, hx⟩
  · rw [he]
    exact isClosed_empty
  have hn : (closure A)ᶜ.Nonempty := by
    rw [nonempty_compl]
    intro he
    exact isNowhereDense_iff_forall_notMem_nhds.mp ha x hx (he.symm ▸ Filter.univ_mem)
  have hf := (HasCofiniteTopology.out _).mp isClosed_closure.isOpen_compl hn
  rw [compl_compl] at hf
  exact (hf.subset subset_closure).isClosed

/-- An infinite cofinite space is resolvable. -/
theorem ResolvableSpace.of_cofinite [HasCofiniteTopology X] (h : ¬ Finite X) :
    ResolvableSpace X := by
  have : Infinite X := not_finite_iff_infinite.mp h
  let e := Infinite.natEmbedding X
  have hd (f : ℕ → ℕ) (hf : Function.Injective f) : Dense (range (e ∘ f)) := by
    refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
    obtain ⟨x, hx, hu⟩ := (infinite_range_of_injective (e.injective.comp hf)).exists_notMem_finite
      ((HasCofiniteTopology.out _).mp ho hn)
    exact ⟨x, not_not.mp hu, hx⟩
  refine ⟨_, _, hd (fun n ↦ 2 * n) (fun _ _ h ↦ by dsimp at h; omega),
    hd (fun n ↦ 2 * n + 1) (fun _ _ h ↦ by dsimp at h; omega), disjoint_left.mpr ?_⟩
  rintro _ ⟨i, rfl⟩ ⟨j, he⟩
  have : 2 * j + 1 = 2 * i := e.injective he
  omega

private def adapted (N : X → Set X) (S : Set (X × Set X)) : Prop :=
  (∀ p ∈ S, ¬ IsOpen ({p.1} : Set X) ∧ p.1 ∈ p.2 ∧ IsOpen p.2 ∧ p.2 ⊆ N p.1) ∧
    ∀ p ∈ S, ∀ q ∈ S, q.1 ∈ p.2 → q.1 = p.1

private theorem maximal_adapted (N : X → Set X) : ∃ S, Maximal (adapted N) S := by
  refine zorn_subset {S | adapted N S} fun c hc hchain ↦ ?_
  refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ hs ↦ subset_sUnion_of_mem hs⟩
  · rintro p ⟨S, hs, hp⟩
    exact (hc hs).1 p hp
  rintro p ⟨S, hs, hp⟩ q ⟨T, ht, hq⟩
  rcases hchain.total hs ht with h | h
  · exact (hc ht).2 p (h hp) q hq
  exact (hc hs).2 p hp q (h hq)

/-- In a T_D nodec space every open neighbourhood assignment has a closed discrete kernel. -/
theorem NodecSpace.vanDouwenD [TDSpace X] (h : NodecSpace X) : VanDouwenDSpace X := by
  intro N hn
  obtain ⟨S, ⟨hs, hi⟩, hm⟩ := maximal_adapted N
  let D := Prod.fst '' S
  have hd : IsDiscrete D := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨p, hp, rfl⟩
    refine ⟨p.2, (hs p hp).2.2.1, Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨(hs p hp).2.1, mem_image_of_mem _ hp⟩)⟩
    rintro _ ⟨hx, q, hq, rfl⟩
    exact hi p hp q hq hx
  have hc : IsClosed D := h.closed_of_discrete hd (by
    rintro _ ⟨p, hp, rfl⟩
    exact (hs p hp).1)
  let R := (⋃ x ∈ D, N x)ᶜ
  have hr : IsClosed R := (isOpen_biUnion fun x _ ↦ (hn x).2).isClosed_compl
  have hir : IsDiscrete R := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
      ⟨{y}, ?_, inter_eq_left.mpr (singleton_subset_iff.mpr hy)⟩
    by_contra hno
    let a := (y, N y ∩ Dᶜ)
    have hyd : y ∉ D := fun h ↦ hy (mem_biUnion h (hn y).1)
    have ht : adapted N (insert a S) := by
      constructor
      · rintro p (rfl | hp)
        · exact ⟨hno, ⟨(hn y).1, hyd⟩, (hn y).2.inter hc.isOpen_compl, inter_subset_left⟩
        exact hs p hp
      rintro p (rfl | hp) q (rfl | hq) hq'
      · rfl
      · exact (hq'.2 (mem_image_of_mem _ hq)).elim
      · exact (hy (mem_biUnion (mem_image_of_mem _ hp) ((hs p hp).2.2.2 hq'))).elim
      exact hi p hp q hq hq'
    exact hyd (mem_image_of_mem Prod.fst
      ((hm ht (subset_insert a S)) (mem_insert a S)))
  refine ⟨D ∪ R, hc.union hr, hd.union hir hc hr, eq_univ_of_forall fun x ↦ ?_⟩
  by_cases hx : x ∈ R
  · exact mem_biUnion (Or.inr hx) (hn x).1
  obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.mp (not_not.mp hx)
  exact mem_biUnion (Or.inl hd) hxd

/-- A cut point in a preconnected space is isolated or closed. -/
theorem open_or_closed_of_cut_point [PreconnectedSpace X] {x : X}
    (h : ¬ IsPreconnected ({x} : Set X)ᶜ) : IsOpen ({x} : Set X) ∨ IsClosed ({x} : Set X) := by
  unfold IsPreconnected at h
  push Not at h
  obtain ⟨U, V, hu, hv, hcov, ⟨y, _, hy⟩, ⟨z, _, hz⟩, hd⟩ := h
  by_cases hx : x ∈ U ∪ V
  · have hh : univ ⊆ U ∪ V := fun w _ ↦ by
      by_cases hw : w = x
      · exact hw.symm ▸ hx
      exact hcov hw
    obtain ⟨w, _, hw⟩ := isPreconnected_univ U V hu hv hh
      ⟨y, mem_univ _, hy⟩ ⟨z, mem_univ _, hz⟩
    have hs : U ∩ V ⊆ {x} := by
      intro a ha
      by_contra he
      exact Set.notMem_empty a (hd ▸ (show a ∈ ({x} : Set X)ᶜ ∩ (U ∩ V) from ⟨he, ha⟩))
    have he : w = x := hs hw
    exact Or.inl (by rw [show ({x} : Set X) = U ∩ V from
      Subset.antisymm (singleton_subset_iff.mpr (he ▸ hw)) hs]; exact hu.inter hv)
  right
  apply isOpen_compl_iff.mp
  have hs : U ∪ V ⊆ ({x} : Set X)ᶜ := fun _ hy he ↦ hx (mem_singleton_iff.mp he ▸ hy)
  rw [Subset.antisymm hcov hs]
  exact hu.union hv

/-- A cut-point space is T₁⁄₂. -/
theorem THalfSpace.of_cutPointSpace [CutPointSpace X] : THalfSpace X :=
  fun x ↦ open_or_closed_of_cut_point (CutPointSpace.cut x)

end TopologyByExample
