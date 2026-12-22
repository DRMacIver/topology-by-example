/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TightSigma.Base
public import TopologyByExample.Theorems.PiBases
import Mathlib.Analysis.Real.Cardinality

/-!
# Free coordinates in open sets of the sigma product

Every nonempty open set allows any prescribed value outside the cuts
on each coordinate outside a finite set. A countable family of such
open sets still leaves a common free coordinate, so cannot refine all
neighbourhoods of the zero function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.TightSigma

private noncomputable def origin : Space :=
  ⟨fun _ ↦ 0, countable_empty.mono fun _ h ↦ (h rfl).elim,
    fun {_} h ↦ (zero_notMem_cuts h).elim⟩

/-- The constant zero function lies in the space. -/
theorem inhabited : Nonempty Space := ⟨origin⟩

private theorem outside {S : Set ℝ} (h : S.Countable) : ∃ i, i ∉ S := by
  by_contra! hall
  exact not_countable_univ (h.mono fun i _ ↦ hall i)

private theorem free {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ I : Set ℝ, I.Finite ∧ ∀ i ∉ I, ∀ t ∉ cuts, ∃ y ∈ U, y.val i = t := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨I, A, ha, hs⟩ := isOpen_pi_iff.mp hv x.val hx
  refine ⟨I, I.finite_toSet, fun i hi t ht ↦ ?_⟩
  let g := update x.val i t
  have eq (j : ℝ) (h : j ≠ i) : g j = x.val j := update_of_ne h _ _
  have hc : (support g).Countable := by
    refine (x.property.1.insert i).mono fun j hj ↦ ?_
    by_cases e : j = i
    · exact Or.inl e
    · exact Or.inr (fun hz ↦ hj ((eq j e).trans hz))
  have hcut : {j | g j ∈ cuts}.Subsingleton := by
    refine x.property.2.anti fun j (hj : g j ∈ cuts) ↦ ?_
    rcases eq_or_ne j i with rfl | h
    · have h : g j = t := update_self _ _ _
      exact (ht (h ▸ hj)).elim
    · change x.val j ∈ cuts
      exact (eq j h) ▸ hj
  refine ⟨⟨g, hc, hcut⟩, hs ?_, update_self _ _ _⟩
  intro j hj
  change g j ∈ A j
  rw [eq j (fun e ↦ hi (e ▸ hj))]
  exact (ha j hj).2

/-- No singleton is open, since a fresh coordinate can always be changed. -/
theorem noIsolated : ¬ HasIsolatedPoint Space := by
  rintro ⟨x, ho⟩
  obtain ⟨I, hI, hv⟩ := free ho (singleton_nonempty x)
  obtain ⟨i, hi⟩ := hI.exists_notMem
  obtain ⟨t, ht⟩ := outside (countable_cuts.insert (x.val i))
  obtain ⟨y, hy, he⟩ := hv i hi t (fun h ↦ ht (.inr h))
  obtain rfl : y = x := hy
  exact ht (.inl he.symm)

/-- Any space containing this sigma product as an open subspace fails
to have countable π-character at the image of the origin. -/
theorem noPi {Y : Type} [TopologicalSpace Y] {f : Space → Y}
    (hf : IsOpenEmbedding f) : ¬ CountablePiCharacter Y := by
  intro h
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out (f origin)
  let C := {b ∈ B | (f ⁻¹' b).Nonempty}
  have : Countable C := (hc.mono (show C ⊆ B from fun _ h ↦ h.1)).to_subtype
  choose I hi hfree using fun b : C ↦ free
    ((ho b.val b.property.1).1.preimage hf.continuous) b.property.2
  obtain ⟨i, hi'⟩ := outside (countable_iUnion fun b ↦ (hi b).countable)
  obtain ⟨t, ht⟩ := outside (countable_cuts.insert 0)
  let U := {x : Space | x.val i ≠ t}
  have hu : IsOpen U := isOpen_ne_fun
    ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  have hx : origin ∈ U := fun e ↦ ht (.inl e.symm)
  obtain ⟨b, hb, hs⟩ := hr _ (hf.isOpenMap _ hu) (mem_image_of_mem f hx)
  obtain ⟨z, hz⟩ := (ho b hb).2
  obtain ⟨x, _, rfl⟩ := hs hz
  let c : C := ⟨b, hb, x, hz⟩
  obtain ⟨y, hy, he⟩ := hfree c i (fun hm ↦ hi' (mem_iUnion.mpr ⟨c, hm⟩)) t
    (fun hm ↦ ht (.inr hm))
  obtain ⟨w, hw, heq⟩ := hs hy
  exact hw ((hf.injective heq).symm ▸ he)

end TopologyByExample.TightSigma
