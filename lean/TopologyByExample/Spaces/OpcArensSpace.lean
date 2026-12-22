/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.DiscreteSubset
public import TopologyByExample.Spaces.SparseTwin006
public import TopologyByExample.Theorems.GridProperties

/-!
# One-point compactification of Arens space

A compact subset of Arens space contains isolated points from only finitely many columns. So the
closure of every neighbourhood of the point at infinity is a neighbourhood of the last limit, and
the one-point compactification is not semiregular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OpcArensSpace

open ArensSpace

private theorem isOpen_pt (m n : ℕ) : IsOpen {pt m n} := by
  rw [ArensSpace.isOpen_iff]
  simp

/-- A compact subset of Arens space contains isolated points from only finitely many columns. -/
theorem exists_column_bound {K : Set ArensSpace} (hK : IsCompact K) :
    ∃ N, ∀ m n, N ≤ m → pt m n ∉ K := by
  classical
  by_contra! h
  have hs : {m | ∃ n, pt m n ∈ K}.Infinite := infinite_of_not_bddAbove fun ⟨B, hB⟩ ↦ by
    obtain ⟨m, n, hm, hk⟩ := h (B + 1)
    exact absurd (hB ⟨n, hk⟩) (by omega)
  choose f hf using fun m : {m | ∃ n, pt m n ∈ K} ↦ m.property
  let E : Set ArensSpace := range fun m : {m | ∃ n, pt m n ∈ K} ↦ pt m (f m)
  have := hs.to_subtype
  have hE : E.Infinite := infinite_range_of_injective fun a b hab ↦
    Subtype.ext (ArensSpace.pt.inj hab).1
  let g (m : ℕ) : ℕ := if h : ∃ n, pt m n ∈ K then f ⟨m, h⟩ else 0
  have hg (m : {m | ∃ n, pt m n ∈ K}) : f m = g m := by
    have h : ∃ n, pt m.val n ∈ K := m.property
    simp [g, h]
  have hc : IsClosed E := by
    rw [← isOpen_compl_iff, ArensSpace.isOpen_iff]
    refine ⟨fun m _ ↦ ?_, fun _ ↦ ?_⟩
    · refine (finite_singleton (g m)).subset ?_
      intro n hn
      obtain ⟨k, he⟩ := not_not.mp hn
      obtain ⟨rfl, rfl⟩ := ArensSpace.pt.inj he
      exact hg k
    · refine finite_empty.subset fun m hm ↦ ?_
      obtain ⟨_, he⟩ := not_not.mp hm
      exact ArensSpace.noConfusion he
  refine hE ((hK.of_isClosed_subset hc (range_subset_iff.mpr hf)).finite
    (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_))
  rintro _ ⟨m, rfl⟩
  exact ⟨_, isOpen_pt _ _, inter_eq_self_of_subset_left (singleton_subset_iff.mpr ⟨m, rfl⟩)⟩

/-- The closure of a neighbourhood of the point at infinity is a neighbourhood of `top`. -/
theorem top_mem_interior_closure {W : Set (OnePoint ArensSpace)} (hW : IsOpen W)
    (h : ∞ ∈ W) : ((top : ArensSpace) : OnePoint ArensSpace) ∈ interior (closure W) := by
  obtain ⟨N, hN⟩ := exists_column_bound ((isOpen_def.mp hW).1 h)
  let G : Set ArensSpace := {x | ∀ m, x.column = Option.some m → N ≤ m}
  have hG : IsOpen G := by
    rw [ArensSpace.isOpen_iff]
    refine ⟨fun m hm ↦ Eventually.of_forall fun n ↦ hm, fun _ ↦ ?_⟩
    refine (finite_lt_nat N).subset fun m hm ↦ ?_
    by_contra hn
    exact hm fun k hk ↦ Option.some.inj hk ▸ not_lt.mp hn
  have hp {m : ℕ} (n : ℕ) (hm : N ≤ m) : pt m n ∈ ((↑) ⁻¹' W : Set ArensSpace) :=
    not_not.mp (hN m n hm)
  have hl {m : ℕ} (hm : N ≤ m) : ArensSpace.lim m ∈ closure ((↑) ⁻¹' W : Set ArensSpace) := by
    refine mem_closure_iff.mpr fun O hO hmO ↦ ?_
    obtain ⟨n, hn⟩ := (((ArensSpace.isOpen_iff.mp hO).1 m hmO).infinite_compl).nonempty
    exact ⟨pt m n, not_not.mp hn, hp n hm⟩
  have ht : top ∈ closure ((↑) ⁻¹' W : Set ArensSpace) := by
    rw [← closure_closure]
    refine mem_closure_iff.mpr fun O hO hO' ↦ ?_
    obtain ⟨m, hm⟩ := (Set.Finite.union ((ArensSpace.isOpen_iff.mp hO).2 hO')
      (finite_lt_nat N)).infinite_compl.nonempty
    exact ⟨ArensSpace.lim m, not_not.mp fun h ↦ hm (Or.inl h), hl (not_lt.mp fun h ↦ hm (Or.inr h))⟩
  have hs : G ⊆ closure ((↑) ⁻¹' W) := by
    rintro (⟨m, n⟩ | m | _) hx
    · exact subset_closure (hp n (hx m rfl))
    · exact hl (hx m rfl)
    · exact ht
  refine mem_interior.mpr ⟨(↑) '' G, ?_, isOpen_image_coe.mpr hG,
    mem_image_of_mem _ (show top ∈ G by simp [G, column])⟩
  rintro _ ⟨x, hx, rfl⟩
  exact closure_mono (image_preimage_subset _ _)
    (image_closure_subset_closure_image continuous_coe (mem_image_of_mem _ (hs hx)))

/-- The one-point compactification of Arens space is not semiregular. -/
theorem not_semiregularSpace : ¬ SemiregularSpace (OnePoint ArensSpace) := by
  intro h
  have ho : IsOpen {((top : ArensSpace) : OnePoint ArensSpace)}ᶜ := by
    rw [isOpen_compl_iff, ← image_singleton, isClosed_image_coe]
    refine ⟨?_, isCompact_singleton⟩
    rw [← isOpen_compl_iff, ArensSpace.isOpen_iff]
    simp
  obtain ⟨W, hW, hi, hs⟩ := h.isTopologicalBasis.mem_nhds_iff.mp
    (ho.mem_nhds (infty_ne_coe top))
  have hW' : interior (closure W) = W := hW
  exact hs (hW'.subset (top_mem_interior_closure (hW' ▸ isOpen_interior) hi)) rfl

end TopologyByExample.OpcArensSpace
