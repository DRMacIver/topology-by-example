/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.Hull
public import TopologyByExample.Theorems.CompleteProperties
public import Mathlib.Topology.Compactification.StoneCech

/-!
# Identifying the Stone–Čech compactification of a small subspace

If every nonempty intersection of two ambient closures is witnessed in
the subspace, disjoint closed sets have disjoint ambient closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X] {H : Set X}

private theorem disjoint_closures
    (h : ∀ A ⊆ H, ∀ B ⊆ H, (closure A ∩ closure B).Nonempty →
      (H ∩ (closure A ∩ closure B)).Nonempty)
    {A B : Set H} (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) :
    Disjoint (closure (Subtype.val '' A)) (closure (Subtype.val '' B)) := by
  refine disjoint_left.mpr fun x hxa hxb ↦ ?_
  obtain ⟨y, hy, hya, hyb⟩ := h _ (Subtype.coe_image_subset H A) _
    (Subtype.coe_image_subset H B) ⟨x, hxa, hxb⟩
  have hyA : (⟨y, hy⟩ : H) ∈ A := ha.closure_subset (closure_subtype.mpr hya)
  exact disjoint_left.mp hd hyA (hb.closure_subset (closure_subtype.mpr hyb))

variable [CompactSpace X]

/-- A compact zero-dimensional ambient space supplies clopen separators for
a subspace witnessing intersections of closures. -/
theorem ultranormal_of_meets_closures [ZeroDimensionalSpace X]
    (h : ∀ A ⊆ H, ∀ B ⊆ H, (closure A ∩ closure B).Nonempty →
      (H ∩ (closure A ∩ closure B)).Nonempty) : UltranormalSpace H := by
  constructor
  intro A B ha hb hd
  have hs := disjoint_closures h ha hb hd
  obtain ⟨U, hu, hA, hB⟩ := exists_clopen_of_closed_subset_open isClosed_closure
    isClosed_closure.isOpen_compl (disjoint_left.mp hs)
  exact ⟨Subtype.val ⁻¹' U, hu.preimage continuous_subtypeVal,
    fun _ hy ↦ hA (subset_closure (mem_image_of_mem _ hy)),
    fun _ hy hU ↦ hB hU (subset_closure (mem_image_of_mem _ hy))⟩

variable [T2Space X]

/-- The ambient closure of a subspace witnessing intersections of closures is
its Stone–Čech compactification. -/
theorem stoneCech_of_meets_closures
    (h : ∀ A ⊆ H, ∀ B ⊆ H, (closure A ∩ closure B).Nonempty →
      (H ∩ (closure A ∩ closure B)).Nonempty) :
    ∃ e : StoneCech H ≃ₜ closure H, ∀ x : H, (e (stoneCechUnit x)).val = x.val := by
  let f : StoneCech H → X := stoneCechExtend continuous_subtypeVal
  have hf : Continuous f := continuous_stoneCechExtend _
  have hu (a : H) : f (stoneCechUnit a) = a.val := stoneCechExtend_stoneCechUnit _ _
  have trace {x : StoneCech H} {C : Set (StoneCech H)} (hc : C ∈ 𝓝 x) :
      f x ∈ closure (Subtype.val '' (stoneCechUnit ⁻¹' C : Set H)) := by
    refine mem_closure_iff.mpr fun V hv hx ↦ ?_
    obtain ⟨a, ha, hav⟩ := denseRange_stoneCechUnit.mem_nhds
      (inter_mem hc (hf.continuousAt (hv.mem_nhds hx)))
    exact ⟨a.val, hu a ▸ (show f (stoneCechUnit a) ∈ V from hav), a, ha, rfl⟩
  have hi : Injective f := by
    intro x y he
    by_contra hn
    obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation hn
    obtain ⟨C, hc, hC, hcu⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
    obtain ⟨D, hd', hD, hdv⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hy)
    have hdis := disjoint_closures h (hC.preimage continuous_stoneCechUnit)
      (hD.preimage continuous_stoneCechUnit) ((hd.mono hcu hdv).preimage _)
    exact disjoint_left.mp hdis (trace hc) (he.symm ▸ trace hd')
  have he := hf.isClosedEmbedding hi
  have hr : range f = closure H := by
    refine Subset.antisymm (range_subset_iff.mpr fun x ↦ ?_)
      (closure_minimal (fun x hx ↦ ⟨stoneCechUnit ⟨x, hx⟩, hu _⟩) he.isClosed_range)
    exact closure_mono (Subtype.coe_image_subset _ _) (trace (univ_mem : univ ∈ 𝓝 x))
  exact ⟨he.isEmbedding.toHomeomorph.trans (Homeomorph.setCongr hr), hu⟩

/-- Every small nonempty subset of a compact Hausdorff space of countable
tightness is contained in a countably compact subspace of the same size
bound whose Stone–Čech compactification is the closure of the given subset. -/
theorem exists_small_stoneCech [CountablyTightSpace X] {D : Set X}
    (hne : D.Nonempty) (hc : #D ≤ 𝔠) :
    ∃ S : Set X, D ⊆ S ∧ S ⊆ closure D ∧ #S ≤ 𝔠 ∧ CountablyCompactSpace S ∧
      (ZeroDimensionalSpace X → UltranormalSpace S) ∧
      ∃ e : StoneCech S ≃ₜ closure D, ∀ x : S, (e (stoneCechUnit x)).val = x.val := by
  obtain ⟨S, hs, hsd, hsc, hcc, hm⟩ := exists_closure_hull hne hc
  obtain ⟨e, he⟩ := stoneCech_of_meets_closures hm
  have hc : closure S = closure D :=
    Subset.antisymm (closure_minimal hsd isClosed_closure) (closure_mono hs)
  exact ⟨S, hs, hsd, hsc, hcc, fun _ ↦ ultranormal_of_meets_closures hm,
    e.trans (Homeomorph.setCongr hc), he⟩

end TopologyByExample.Independence
