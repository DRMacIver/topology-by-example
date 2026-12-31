/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanNetworkDiagonal
public import TopologyByExample.Theorems.Paracompactness

/-!
# Countable paracompactness and shrinking traces

Open expansions of decreasing closed sets replace compact neighbourhood
closures in the network test. The underlying argument shows that
taking closures preserves convergence of decreasing families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FanTightness.ClosedSequences

variable {X : Type*} [TopologicalSpace X] [CountablyParacompactSpace X]


/-- A decreasing sequence of closed sets inside the closures of a
shrinking family must have a common point unless some set is empty. -/
theorem vanishes {x : X} {D E : ℕ → Set X}
    (ht : ∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, D n ⊆ U)
    (hd : Antitone E) (hc : ∀ n, IsClosed (E n)) (he : ⋂ n, E n = ∅)
    (hs : ∀ n, E n ⊆ closure (D n)) : ∃ n, E n = ∅ := by
  obtain ⟨G, ho, hg, _, hi⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hc hd he
  have hn : ∃ j, x ∉ closure (G j) := by
    by_contra! h
    exact (hi ▸ mem_iInter.mpr h : x ∈ (∅ : Set X))
  obtain ⟨j, hj⟩ := hn
  obtain ⟨n, hn, hu⟩ :=
    ((eventually_ge_atTop j).and (ht _ (isClosed_closure.isOpen_compl.mem_nhds hj))).exists
  refine ⟨n, eq_empty_of_forall_notMem fun y hy ↦ ?_⟩
  have hy' : y ∈ (G j)ᶜ := closure_minimal
    (hu.trans (compl_subset_compl.mpr subset_closure)) (ho j).isClosed_compl (hs n hy)
  exact hy' (hg j (hd hn hy))

variable [FanTightness .fin X]

/-- The closures refine the same neighbourhoods. -/
theorem shrinking (h : ClosedSequences X) {x : X} {D : ℕ → Set X} (hd : Antitone D)
    (ht : ∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, D n ⊆ U) :
    ∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, closure (D n) ⊆ U := by
  intro U hu
  let E n := closure (D n) ∩ (interior U)ᶜ
  have he : ⋂ n, E n = ∅ := by
    refine eq_empty_of_forall_notMem fun y hy ↦ ?_
    have hyx := h.mem_closures ht (fun n ↦ (mem_iInter.mp hy n).1)
    exact (mem_iInter.mp hy 0).2 (hyx.symm ▸ mem_interior_iff_mem_nhds.mpr hu)
  obtain ⟨j, hj⟩ := vanishes ht (fun _ _ h ↦ inter_subset_inter (closure_mono (hd h))
    Subset.rfl) (fun _ ↦ isClosed_closure.inter isOpen_interior.isClosed_compl)
    he (fun _ ↦ inter_subset_left)
  filter_upwards [eventually_ge_atTop j] with n hn y hy
  exact interior_subset (Classical.byContradiction fun h ↦
    (show y ∈ (∅ : Set X) from hj ▸ (show y ∈ E j from ⟨closure_mono (hd hn) hy, h⟩)).elim)

variable [SigmaLocallyFiniteNetwork X]

theorem closed_gdelta (h : ClosedSequences X) : GDeltaSpace X := by
  constructor
  intro S hs
  apply gdelta_network
  intro x hx D hd ht
  obtain ⟨n, hn⟩ := (h.shrinking hd ht _ (hs.isOpen_compl.mem_nhds hx)).exists
  exact ⟨n, disjoint_left.mpr fun _ hy hz ↦ hn hy hz⟩

theorem diagonal_cp (h : ClosedSequences X) : IsGδ (Set.diagonal X) := by
  have : SigmaLocallyFiniteNetwork (X × X) := NetworkPairs.prod
  apply gdelta_network
  rintro ⟨x, y⟩ hne D hd ht
  let E n := {z : X | (z, z) ∈ closure (D n)}
  have hc (n) : IsClosed (E n) :=
    isClosed_closure.preimage (continuous_id.prodMk continuous_id)
  have he : Antitone E := fun _ _ h _ hz ↦ closure_mono (hd h) hz
  have ht' (f : X × X → X) (hf : Continuous f) :
      ∀ U ∈ 𝓝 (f (x, y)), ∀ᶠ n in atTop, f '' D n ⊆ U :=
    fun _ hu ↦ (ht _ (hf.continuousAt.preimage_mem_nhds hu)).mono
      fun _ hd' ↦ image_subset_iff.mpr hd'
  have hs (f : X × X → X) (hf : Continuous f) (hf' : ∀ z, f (z, z) = z)
      (n) : E n ⊆ closure (f '' D n) := by
    intro z hz
    have hp := image_closure_subset_closure_image hf (mem_image_of_mem f
      (show (z, z) ∈ closure (D n) from hz))
    rwa [hf'] at hp
  have hl := hs Prod.fst continuous_fst (fun _ ↦ rfl)
  have hi : ⋂ n, E n = ∅ := by
    refine eq_empty_of_forall_notMem fun z hz ↦ ?_
    have hx := h.mem_closures (ht' _ continuous_fst) (fun n ↦ hl n (mem_iInter.mp hz n))
    have hy := h.mem_closures (ht' _ continuous_snd)
      (fun n ↦ hs _ continuous_snd (fun _ ↦ rfl) n (mem_iInter.mp hz n))
    exact hne (hx.symm.trans hy)
  obtain ⟨n, hn⟩ := vanishes (ht' _ continuous_fst) he hc hi hl
  refine ⟨n, disjoint_left.mpr ?_⟩
  rintro ⟨z, w⟩ hz hw
  obtain rfl := (show z = w from hw)
  exact (show z ∈ (∅ : Set X) from hn ▸ (show z ∈ E n from hz))

end TopologyByExample.FanTightness.ClosedSequences
