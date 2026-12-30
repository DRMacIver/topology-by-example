/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteTorus.Invariant
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.CofiniteTopology
import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# The open set of unmarked heights

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

universe u v

variable {X : Type u} [TopologicalSpace X] (g : X ≃ₜ X) (ι : Type v)

/-- The unmarked heights over a set of labels. -/
def strip (U : Set X) : Set (Space g ι) := {p | match p with
  | .vertex _ => False
  | .edge x _ => x ∈ U}

/-- A strip over an open set of labels is open. -/
theorem open_strip {U : Set X} (hu : IsOpen U) : IsOpen (strip g ι U) := by
  have he : fold g ι ⁻¹' strip g ι U = U ×ˢ ({start, stop} : Set (Height ι))ᶜ := by
    ext ⟨x, t⟩
    rcases height_cases t with rfl | rfl | ⟨i, rfl⟩ <;>
      simp only [mem_preimage, fold_start, fold_stop, fold_middle] <;>
      simp [strip, start, stop, middle]
  rw [← (quotient_fold g ι).isOpen_preimage, he]
  exact hu.prod (isClosed_singleton.union isClosed_singleton).isOpen_compl

/-- Away from the vertices one may read the label continuously. -/
theorem continuousOn_label : ContinuousOn (induced g ι id) (strip g ι univ) := by
  apply (continuousOn_open_iff (open_strip g ι isOpen_univ)).mpr
  intro U hu
  have he : strip g ι univ ∩ induced g ι id ⁻¹' U = strip g ι U := by
    ext p
    cases p <;> simp [strip, induced]
  rw [he]
  exact open_strip g ι hu

variable {g ι} {S : Set (Space g ι)}

/-- Over a totally disconnected base without isolated points, a subspace
containing the entire strip cannot be locally connected. -/
theorem not_locallyConnected_strip [Nonempty X] [Nonempty ι] [TotallyDisconnectedSpace X]
    (hx : ∀ x : X, ¬IsOpen {x}) (hs : strip g ι univ ⊆ S) : ¬LocallyConnectedSpace S := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨i⟩ := ‹Nonempty ι›
  let e (z : X) : S := ⟨.edge z i, hs (show Space.edge z i ∈ strip g ι univ from trivial)⟩
  have hc : Continuous e := (section_closed g ι (middle i)).continuous.subtype_mk _
  let T := (Subtype.val ⁻¹' strip g ι univ : Set S)
  have ho : IsOpen T := (open_strip g ι isOpen_univ).preimage continuous_subtypeVal
  obtain ⟨V, hv, hvx, hv'⟩ := locallyConnectedSpace_iff_connected_subsets.mp h (e x) T
    (ho.mem_nhds (show e x ∈ T from trivial))
  have hu := (hvx.image (induced g ι id ∘ Subtype.val)
    ((continuousOn_label g ι).comp continuous_subtypeVal.continuousOn hv')).subsingleton
  apply hx x
  have he : e ⁻¹' interior V = {x} := by
    apply subset_antisymm
    · intro y hy
      exact hu (mem_image_of_mem _ (interior_subset hy)) (mem_image_of_mem _ (mem_of_mem_nhds hv))
    · exact singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr hv)
  rw [← he]
  exact isOpen_interior.preimage hc

private theorem strip_closure [Infinite ι] (hs : strip g ι univ ⊆ S) {x : X} {i : ι}
    {V : Set S} (hv : IsOpen V)
    (hi : (⟨.edge x i, hs (show Space.edge x i ∈ strip g ι univ from trivial)⟩ : S) ∈ V)
    (j : ι) :
    (⟨.edge x j, hs (show Space.edge x j ∈ strip g ι univ from trivial)⟩ : S) ∈ closure V := by
  rw [mem_closure_iff]
  intro W hw hj
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
  obtain ⟨O, ho, rfl⟩ := isOpen_induced_iff.mp hw
  let f (t : Height ι) := fold g ι (x, t)
  have hc : Continuous f :=
    (proper_fold g ι).continuous.comp (continuous_const.prodMk continuous_id)
  have hm : Injective (middle (ι := ι)) := by
    intro i j h
    simpa [middle] using h
  have hd : Dense (range (middle (ι := ι))) :=
    CofiniteTopology.dense_of_infinite (infinite_range_of_injective hm)
  obtain ⟨_, ⟨k, rfl⟩, hk, hu'⟩ := hd.exists_mem_open
    ((ho.preimage hc).inter (hu.preimage hc))
    (nonempty_preirreducible_inter (ho.preimage hc) (hu.preimage hc)
      ⟨middle j, hj⟩ ⟨middle i, hi⟩)
  exact ⟨⟨.edge x k, hs (show Space.edge x k ∈ strip g ι univ from trivial)⟩, hk, hu'⟩

/-- Two unmarked heights on the same section cannot be distinguished by
regular open sets, even if vertices have been deleted. -/
theorem not_semiregular_strip [Nonempty X] [T1Space X] [Infinite ι]
    (hs : strip g ι univ ⊆ S) : ¬SemiregularSpace S := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨i, j, hij⟩ := exists_pair_ne ι
  let e (k : ι) (z : X) : S := ⟨.edge z k, hs (show Space.edge z k ∈ strip g ι univ from trivial)⟩
  have hc : Continuous (e i) := (section_closed g ι (middle i)).continuous.subtype_mk _
  have hn : e i x ∈ ({e j x}ᶜ : Set S) := by simp [e, hij]
  obtain ⟨V, hv, hi, hm⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hn
    isClosed_singleton.isOpen_compl
  have ho := h.isTopologicalBasis.isOpen hv
  let W := (Subtype.val ⁻¹' strip g ι (e i ⁻¹' V) : Set S)
  have hw : IsOpen W := (open_strip g ι (ho.preimage hc)).preimage continuous_subtypeVal
  have hs' : W ⊆ closure V := by
    rintro ⟨p, hp⟩ hy
    cases p with
    | vertex => exact False.elim hy
    | edge z k => exact strip_closure hs (x := z) (i := i) ho hy k
  have he : interior (closure V) = V := hv
  exact hm (he ▸ interior_maximal hs' hw (show e j x ∈ W from hi)) rfl

end TopologyByExample.CofiniteTorus
