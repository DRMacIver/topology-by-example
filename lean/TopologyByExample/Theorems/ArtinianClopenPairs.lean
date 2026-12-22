/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitComponents
public import TopologyByExample.Theorems.ArtinianAttachmentProduct
import TopologyByExample.Theorems.StabilizerEvaluation
import all TopologyByExample.Theorems.ArtinianAttachmentProduct

/-!
# A compact clopen piece in dimension at most one

In an extremally disconnected Alexandrov space, an obstacle to separating
two closed points determines a clopen piece. In dimension at most one the
two points already control all open covers of this piece.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PointStabilizers

variable {X : Type*} [TopologicalSpace X]

/-- A compact clopen set and one translate suffice to cover the space if
a point has trivial stabilizer and a homeomorphism moves every point. -/
theorem compact_of_clopen_pair {K : Set X} (hk : IsClopen K) (hn : K.Nonempty) (hc : IsCompact K)
    (hs : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
    (hf : ¬ HomeomorphismFixedPointProperty X) : CompactSpace X := by
  obtain ⟨p, hp⟩ := exists_injective_eval hs
  have ht : ¬ ∀ f : X ≃ₜ X, ∃ x : X, f x = x := fun h ↦ hf ⟨h⟩
  push Not at ht
  obtain ⟨f, hm⟩ := ht
  obtain ⟨U, hu, hv, hx⟩ : ∃ U : Set X, IsClopen U ∧ IsCompact U ∧ p ∈ U := by
    by_cases he : p ∈ K
    · exact ⟨K, hk, hc, he⟩
    exact ⟨f '' K, ⟨f.isClosedMap _ hk.1, f.isOpenMap _ hk.2⟩, hc.image f.continuous,
      f.symm p, clopen_preimage hp hm hk hn he, f.apply_symm_apply p⟩
  have hw : IsClopen (U ∪ f.symm '' U) :=
    hu.union ⟨f.symm.isClosedMap _ hu.1, f.symm.isOpenMap _ hu.2⟩
  have he : U ∪ f.symm '' U = univ := by
    apply eq_univ_of_forall
    intro x
    by_contra hx'
    have ha := clopen_preimage hp hm hw.compl ⟨x, hx'⟩ (fun h ↦ h (Or.inl hx))
    exact ha (Or.inr (mem_image_of_mem _ hx))
  exact ⟨he ▸ hv.union (hv.image f.symm.continuous)⟩

variable [AlexandrovDiscrete X] [DimAtMostOneSpace X]

/-- In dimension at most one, two inseparable closed points ensure that
the closure of any common principal neighbourhood below them is compact. -/
private theorem compact_of_conflict {x b c : X} (hb : IsClosed ({b} : Set X))
    (hc : IsClosed ({c} : Set X)) (hbc : b ≠ c) (hxb : x ⤳ b) (hxc : x ⤳ c) :
    IsCompact (closure (nhdsKer {x})) := by
  classical
  have hx : x ∈ closure (nhdsKer {x}) := subset_closure (subset_nhdsKer (mem_singleton x))
  refine isCompact_iff_finite_subcover.mpr fun U ho hu ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu (hxb.mem_closed isClosed_closure hx))
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hu (hxc.mem_closed isClosed_closure hx))
  refine ⟨{i, j}, fun y hy ↦ ?_⟩
  by_cases h : y ⤳ b
  · exact mem_iUnion₂.mpr ⟨i, by simp, h.mem_open (ho i) hi⟩
  by_cases k : y ⤳ c
  · exact mem_iUnion₂.mpr ⟨j, by simp, k.mem_open (ho j) hj⟩
  obtain ⟨z, hzy, hzx⟩ := mem_closure_iff.mp hy _ isOpen_nhdsKer
    (subset_nhdsKer (mem_singleton y))
  have hz := mem_nhdsKer_singleton.mp hzx
  exact (ChainAttachment.three hb hc (isClosed_closure (s := {y}))
    (disjoint_singleton.mpr hbc)
    (disjoint_singleton_left.mpr (mt specializes_iff_mem_closure.mpr h))
    (disjoint_singleton_left.mpr (mt specializes_iff_mem_closure.mpr k))
    z ⟨b, rfl, hz.trans hxb⟩ ⟨c, rfl, hz.trans hxc⟩
    ⟨y, subset_closure (mem_singleton y), mem_nhdsKer_singleton.mp hzy⟩ inferInstance).elim

/-- A fixed-point-free homeomorphism and a trivial point stabilizer force
compactness if closed discrete sets cannot be separated. -/
theorem compact_of_conflict_pair [ExtremallyDisconnected X]
    (hh : ¬ CollectionwiseHausdorffSpace X)
    (hs : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
    (hf : ¬ HomeomorphismFixedPointProperty X) : CompactSpace X := by
  by_contra hn
  apply hh
  constructor
  intro D hc hd
  refine ⟨fun i ↦ nhdsKer {i.val}, fun _ ↦ isOpen_nhdsKer,
    fun _ ↦ subset_nhdsKer (mem_singleton _), fun i j hij ↦ disjoint_left.mpr ?_⟩
  intro x hxi hxj
  have hcl (a : D) : IsClosed ({a.val} : Set X) :=
    isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr a.property) hd hc
  exact hn (compact_of_clopen_pair
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ isOpen_nhdsKer⟩
    ⟨x, subset_closure (subset_nhdsKer (mem_singleton x))⟩
    (compact_of_conflict (hcl i) (hcl j) (fun e ↦ hij (Subtype.ext e))
      (mem_nhdsKer_singleton.mp hxi) (mem_nhdsKer_singleton.mp hxj)) hs hf)

end TopologyByExample.PointStabilizers
