/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NetworkPointClosures
public import TopologyByExample.Theorems.Refinements
import Mathlib.Topology.Compactness.LocallyFinite

/-!
# Submetacompactness from locally finite families of compact closed sets

In a locally finite family of compact closed sets, each member meets only finitely
many others. This permits a single open refinement of finite order at every point
of the union. Apply this to closures of isolated traces of network elements on
discrete layers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A cover by countably many locally finite families of closed compact sets
gives submetacompactness. -/
theorem submetacompact_of_closed_compact_cover {ι : ℕ → Type*} (K : ∀ n, ι n → Set X)
    (hl : ∀ n, LocallyFinite (K n)) (hc : ∀ n i, IsClosed (K n i))
    (hk : ∀ n i, IsCompact (K n i)) (hd : ∀ x, ∃ n i, x ∈ K n i) :
    SubmetacompactSpace X := by
  classical
  constructor
  intro U ho hu
  let W : U → Set X := Subtype.val
  have hw : ⋃ u, W u = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, hs, hx⟩ := Refinements.member hu x
    exact mem_iUnion.mpr ⟨⟨s, hs⟩, hx⟩
  choose F hF using fun n i ↦ (hk n i).elim_finite_subcover W
    (fun u ↦ ho u u.property) (hw ▸ subset_univ _)
  -- At points of a given layer use a label from one of the finite subcovers there.
  have label (n : ℕ) (y : X) : ∃ u : U, y ∈ W u ∧
      ((∃ i, y ∈ K n i) → ∃ j, y ∈ K n j ∧ u ∈ F n j) := by
    by_cases h : ∃ i, y ∈ K n i
    · obtain ⟨i, hi⟩ := h
      obtain ⟨u, hu, hy⟩ := mem_iUnion₂.mp (hF n i hi)
      exact ⟨u, hy, fun _ ↦ ⟨i, hi, hu⟩⟩
    obtain ⟨u, hy⟩ := iUnion_eq_univ_iff.mp hw y
    exact ⟨u, hy, fun hi ↦ (h hi).elim⟩
  choose f hf hlabel using label
  let N (n : ℕ) (y : X) := ⋂ (i : ι n) (_ : y ∉ K n i), (K n i)ᶜ
  let G (n : ℕ) (u : U) := W u ∩ ⋃ y : {z // f n z = u}, interior (N n y.val)
  refine ⟨fun n ↦ range (G n), fun n ↦ ?_, fun x ↦ ?_⟩
  · refine ⟨forall_mem_range.mpr fun u ↦ (ho u u.property).inter
      (isOpen_iUnion fun _ ↦ isOpen_interior), eq_univ_of_forall fun y ↦ ?_,
      forall_mem_range.mpr fun u ↦ ⟨u, u.property, inter_subset_left⟩⟩
    have hy : N n y ∈ 𝓝 y := (hl n).iInter_compl_mem_nhds (hc n) y
    exact mem_sUnion.mpr ⟨_, mem_range_self (f n y), hf n y,
      mem_iUnion.mpr ⟨⟨y, rfl⟩, mem_interior_iff_mem_nhds.mpr hy⟩⟩
  obtain ⟨n, i, hi⟩ := hd x
  have hfin := (hl n).finite_nonempty_inter_compact (hk n i)
  refine ⟨n, ((hfin.biUnion fun j _ ↦ (F n j).finite_toSet).image (G n)).subset ?_⟩
  rintro _ ⟨⟨u, rfl⟩, _, hx⟩
  obtain ⟨y, hy⟩ := mem_iUnion.mp hx
  have hyi : y.val ∈ K n i := by
    by_contra h
    exact mem_iInter₂.mp (interior_subset hy) i h hi
  obtain ⟨j, hj, hu⟩ := hlabel n y.val ⟨i, hyi⟩
  exact ⟨u, mem_iUnion₂.mpr ⟨j, ⟨y.val, hj, hyi⟩, y.property ▸ hu⟩, rfl⟩

namespace SigmaDiscreteSpace

variable [SigmaDiscreteSpace X] [SigmaLocallyFiniteNetwork X]

/-- On a σ-discrete space with a σ-locally finite network, countable metacompactness
suffices for submetacompactness. -/
theorem submetacompact_of_countablyMetacompact [CountablyMetacompactSpace X] :
    SubmetacompactSpace X := by
  classical
  obtain ⟨B, hb, hl⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  obtain ⟨D, hd, hi⟩ := SigmaDiscreteSpace.out (X := X)
  let K (n : ℕ) (s : B n.unpair.1) :=
    if ∃ x, s.val ∩ D n.unpair.2 = {x} then closure (s.val ∩ D n.unpair.2) else ∅
  refine submetacompact_of_closed_compact_cover K (fun n ↦ ?_) (fun n s ↦ ?_)
    (fun n s ↦ ?_) (fun x ↦ ?_)
  · refine (hl n.unpair.1).closure.subset fun s ↦ ?_
    unfold K
    split
    · exact closure_mono inter_subset_left
    exact empty_subset _
  · unfold K
    split
    · exact isClosed_closure
    exact isClosed_empty
  · unfold K
    split
    · next h =>
        obtain ⟨x, hx⟩ := h
        rw [hx]
        exact compact_point_closures x
    exact isCompact_empty
  · obtain ⟨i, hx⟩ := mem_iUnion.mp (hd ▸ mem_univ x)
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hi i) x hx
    obtain ⟨V, hv, hxv, hs⟩ := hb x U hu (show x ∈ U ∩ D i by rw [he]; exact rfl).1
    obtain ⟨k, hk⟩ := mem_iUnion.mp hv
    have he' : V ∩ D i = {x} :=
      Subset.antisymm ((inter_subset_inter_left _ hs).trans he.subset)
        (singleton_subset_iff.mpr ⟨hxv, hx⟩)
    refine ⟨Nat.pair k i, ⟨V, by simpa using hk⟩, ?_⟩
    simp only [K, Nat.unpair_pair, he']
    rw [ite_eq_left (show ∃ y, ({x} : Set X) = {y} from ⟨x, rfl⟩)]
    exact subset_closure (mem_singleton x)

end SigmaDiscreteSpace

end TopologyByExample
