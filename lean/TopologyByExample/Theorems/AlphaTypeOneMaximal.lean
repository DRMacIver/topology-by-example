/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmetaUltrafilter
import all TopologyByExample.Theorems.SubmetaUltrafilter

/-!
# Passing an obstruction to a maximal family of closed sets

Start with an ultrafilter for which the space admits no countable cover
by open sets outside the ultrafilter. Countable paracompactness preserves
this obstruction on extending the family of closed members maximally.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SubmetaCover

variable {X : Type*} [TopologicalSpace X]

/-- Extend the family of closed members. The resulting ultrafilter contains
each closed set all of whose open supersets belong to the ultrafilter. -/
private theorem maximal_extension (p : Ultrafilter X) :
    ∃ q : Ultrafilter X, (∀ U, IsOpen U → U ∈ q → U ∈ p) ∧
      ∀ F, IsClosed F → (∀ U, IsOpen U → F ⊆ U → U ∈ q) → F ∈ q := by
  classical
  let P : Set (Set (Set X)) := {M | (∀ F ∈ M, IsClosed F) ∧
    ∀ T : Finset (Set X), (T : Set (Set X)) ⊆ M → (⋂₀ (T : Set (Set X))).Nonempty}
  let B := {F : Set X | IsClosed F ∧ F ∈ p}
  have hb : B ∈ P := by
    refine ⟨fun _ h ↦ h.1, fun T ht ↦ ?_⟩
    rw [sInter_eq_biInter]
    exact Filter.nonempty_of_mem ((biInter_mem T.finite_toSet).mpr fun _ hu ↦ (ht hu).2)
  obtain ⟨M, hm, hmax⟩ := zorn_subset_nonempty P (fun c hc hch hne ↦ by
    have := hne.to_subtype
    refine ⟨⋃₀ c, ⟨fun F ⟨m, h, hf⟩ ↦ (hc h).1 F hf, fun T ht ↦ ?_⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
    rw [sUnion_eq_iUnion] at ht
    obtain ⟨I, hi, hI⟩ := finite_subset_iUnion T.finite_toSet ht
    obtain ⟨m, hle⟩ := hch.directedOn.directed_val.finset_le hi.toFinset
    refine (hc m.property).2 T (hI.trans (iUnion₂_subset fun i hi' ↦ ?_))
    exact hle i (hi.mem_toFinset.mpr hi')) B hb
  obtain ⟨q, hq⟩ := Ultrafilter.exists_ultrafilter_of_finite_inter_nonempty M hmax.prop.2
  refine ⟨q, fun U ho hu ↦ ?_, fun F hf hnear ↦ ?_⟩
  · by_contra h
    exact Ultrafilter.compl_mem_iff_notMem.mp (hq (hm
      (show Uᶜ ∈ B from ⟨ho.isClosed_compl, Ultrafilter.compl_mem_iff_notMem.mpr h⟩))) hu
  suffices insert F M ∈ P from hq (hmax.2 this (subset_insert F M) (mem_insert _ _))
  refine ⟨fun G hg ↦ ?_, fun T ht ↦ ?_⟩
  · rcases hg with rfl | h
    · exact hf
    exact hmax.prop.1 G h
  let S := (↑(T.erase F) : Set (Set X))
  have hs : S ⊆ M := fun G hG ↦ (ht (Finset.mem_erase.mp hG).2).resolve_left
    (Finset.mem_erase.mp hG).1
  have hc := isClosed_sInter (s := S) fun G hg ↦ hmax.prop.1 G (hs hg)
  have hsq : ⋂₀ S ∈ q := by
    rw [sInter_eq_biInter]
    exact (biInter_mem (T.erase F).finite_toSet).mpr fun _ h ↦ hq (hs h)
  by_contra h
  refine Ultrafilter.compl_mem_iff_notMem.mp (hnear _ hc.isOpen_compl ?_) hsq
  intro x hx hxs
  refine h ⟨x, mem_sInter.mpr fun G hg ↦ ?_⟩
  by_cases he : G = F
  · exact he.symm ▸ hx
  exact mem_sInter.mp hxs G (Finset.mem_erase.mpr ⟨he, hg⟩)

/-- Passing to fewer open members preserves the failure of a countable
cover. Countable paracompactness is used to enlarge the finite intersections
of their complements. -/
private theorem extension_obstruction [CountablyParacompactSpace X] {p q : Ultrafilter X}
    (h : ∀ U, IsOpen U → U ∈ q → U ∈ p) (hp : ¬Avoids p univ) :
    ¬ ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ U n ∉ q) ∧ (⋃ n, U n) = univ := by
  rintro ⟨U, hu, hc⟩
  let E (n : ℕ) := ⋂ i ∈ Iic n, (U i)ᶜ
  have he (n : ℕ) : IsClosed (E n) :=
    isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ (hu i).1.isClosed_compl
  have hm : Antitone E := fun _ _ hle ↦ biInter_subset_biInter_left (Iic_subset_Iic.mpr hle)
  have hem : (⋂ n, E n) = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ n, U n)
    exact mem_iInter₂.mp (mem_iInter.mp hx n) n self_mem_Iic hn
  obtain ⟨G, ho, hs, hi⟩ :=
    countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.mp
      (inferInstance : CountablyParacompactSpace X) E he hm hem
  have hg (n : ℕ) : G n ∈ p := h _ (ho n) (mem_of_superset
    ((biInter_mem (finite_Iic n)).mpr fun i _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hu i).2)
    (hs n))
  apply hp
  have hz : Avoids p (⋃ n, (closure (G n))ᶜ) := by
    refine Covered.iUnion fun n ↦ Covered.single isClosed_closure.isOpen_compl ?_
    exact fun hn ↦ Ultrafilter.compl_mem_iff_notMem.mp hn (mem_of_superset (hg n) subset_closure)
  rwa [← compl_iInter, hi, compl_empty] at hz

/-- An obstruction can be taken maximal on closed sets, while preserving
the inclusion of its open members in the original ultrafilter. -/
theorem maximal_obstruction [CountablyParacompactSpace X] {p : Ultrafilter X}
    (hp : ¬Avoids p univ) :
    ∃ q : Ultrafilter X, (∀ U, IsOpen U → U ∈ q → U ∈ p) ∧
      (∀ F, IsClosed F → (∀ U, IsOpen U → F ⊆ U → U ∈ q) → F ∈ q) ∧
      ¬ ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ U n ∉ q) ∧ (⋃ n, U n) = univ := by
  obtain ⟨q, hq, hc⟩ := maximal_extension p
  exact ⟨q, hq, hc, extension_obstruction hq hp⟩

end TopologyByExample.SubmetaCover
