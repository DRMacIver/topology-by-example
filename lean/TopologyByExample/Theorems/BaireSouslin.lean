/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Logic.Equiv.List
import Mathlib.Tactic.Choose
import TopologyByExample.Theorems.LocalMeagre

/-!
# Baire sets and the Souslin operation

In any space, every set has a hull with the Baire property, minimal modulo meagre sets.
This proves closure of the Baire sets under the Souslin operation, by discarding a meagre
exception at each of countably many nodes. In particular continuous preimages of analytic
sets in Hausdorff spaces have the Baire property. The domain need not have a countable base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter MeasureTheory

namespace TopologyByExample

/-- The union, over branches, of the intersections along each branch. The root counts
as a node, and the most recent member of each finite sequence comes first. -/
def souslinOperation {ι X : Type*} (A : List ι → Set X) : Set X :=
  {x | ∃ z : ℕ → ι, ∀ n, x ∈ A (PiNat.res z n)}

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every set has a hull with the Baire property, minimal up to meagre differences
among all supersets with the Baire property. -/
theorem exists_baireMeasurableSet_hull (S : Set X) :
    ∃ H : Set X, S ⊆ H ∧ BaireMeasurableSet H ∧
      ∀ T : Set X, S ⊆ T → BaireMeasurableSet T → IsMeagre (H \ T) := by
  let U := ⋃₀ {V : Set X | IsOpen V ∧ IsMeagre (V ∩ S)}
  have ho : IsOpen U := isOpen_sUnion fun _ hV ↦ hV.1
  have hm : IsMeagre (U ∩ S) := by
    apply isMeagre_of_locally
    intro O hO hne
    by_cases h : (O ∩ U).Nonempty
    · obtain ⟨x, hxO, V, hV, hxV⟩ := h
      refine ⟨O ∩ V, inter_subset_left, hO.inter hV.1, ⟨x, hxO, hxV⟩, hV.2.mono ?_⟩
      exact fun _ hx ↦ ⟨hx.1.2, hx.2.2⟩
    · exact ⟨O, subset_rfl, hO, hne, IsMeagre.empty.mono fun x hx ↦
        (h ⟨x, hx.1, hx.2.1⟩).elim⟩
  refine ⟨Uᶜ ∪ (U ∩ S), fun x hx ↦ ?_, ho.baireMeasurableSet.compl.union hm.baireMeasurableSet,
    fun T hST hT ↦ ?_⟩
  · exact (em (x ∈ U)).symm.imp_right fun hxU ↦ ⟨hxU, hx⟩
  obtain ⟨V, hV, he⟩ := hT.residualEq_isOpen
  have hsub : (closure V)ᶜ ⊆ U := by
    refine subset_sUnion_of_mem ⟨isClosed_closure.isOpen_compl, ?_⟩
    rw [IsMeagre]
    filter_upwards [eventuallyEqSet_iff.mp he] with x hx
    exact fun h ↦ h.1 (subset_closure (hx.mp (hST h.2)))
  rw [IsMeagre]
  filter_upwards [eventuallyEqSet_iff.mp (he.trans
    (closure_residualEq hV.isLocallyClosed).symm)] with x hx
  rintro ⟨hxU | hxS, hxt⟩
  · exact hxU (hsub (mt hx.mpr hxt))
  · exact hxt (hST hxS.2)

/-- Sets with the Baire property in an arbitrary space are closed under the
Souslin operation with countable branching. -/
theorem baireMeasurableSet_souslinOperation {ι : Type*} [Countable ι] {A : List ι → Set X}
    (hA : ∀ s, BaireMeasurableSet (A s)) : BaireMeasurableSet (souslinOperation A) := by
  classical
  let D (s : List ι) : Set X :=
    {x | ∃ z : ℕ → ι, PiNat.res z s.length = s ∧ ∀ n, x ∈ A (PiNat.res z n)}
  choose H hDH hH hmin using fun s ↦ exists_baireMeasurableSet_hull (D s)
  let E (s : List ι) := H s \ (A s ∩ ⋃ i, H (i :: s))
  have hm (s : List ι) : IsMeagre (E s) := by
    refine hmin s _ ?_ ((hA s).inter (BaireMeasurableSet.iUnion fun i ↦ hH (i :: s)))
    rintro x ⟨z, hz, hx⟩
    refine ⟨hz ▸ hx s.length, mem_iUnion.mpr ⟨z s.length, hDH _ ⟨z, ?_, hx⟩⟩⟩
    rw [List.length_cons, PiNat.res_succ, hz]
  refine (hH []).congr (eventuallyEqSet_iff.mpr ?_)
  filter_upwards [show (⋃ s, E s)ᶜ ∈ residual X from isMeagre_iUnion hm] with x hx
  constructor
  · intro hxH
    have good (s : List ι) (hs : x ∈ H s) : x ∈ A s ∧ ∃ i, x ∈ H (i :: s) := by
      have h : x ∈ A s ∩ ⋃ i, H (i :: s) := by
        by_contra hn
        exact hx (mem_iUnion.mpr ⟨s, hs, hn⟩)
      exact ⟨h.1, mem_iUnion.mp h.2⟩
    have : Nonempty ι := (good [] hxH).2.nonempty
    choose! next hn using fun s hs ↦ (good s hs).2
    let q : ℕ → List ι := Nat.rec [] (fun _ s ↦ next s :: s)
    let z (n : ℕ) := next (q n)
    have hq (n : ℕ) : PiNat.res z n = q n ∧ x ∈ H (q n) := by
      induction n with
      | zero => exact ⟨rfl, hxH⟩
      | succ n ih =>
        refine ⟨?_, hn (q n) ih.2⟩
        rw [PiNat.res_succ, ih.1]
    exact ⟨z, fun n ↦ (hq n).1.symm ▸ (good _ (hq n).2).1⟩
  · rintro ⟨z, hz⟩
    exact hDH [] ⟨z, rfl, hz⟩

variable [T2Space Y]

/-- The continuous preimage of an analytic set in a Hausdorff space has the Baire
property. Use the closed scheme obtained from images of Baire-space cylinders. -/
theorem baireMeasurableSet_preimage_analytic {f : X → Y} (hf : Continuous f)
    {S : Set Y} (hS : AnalyticSet S) : BaireMeasurableSet (f ⁻¹' S) := by
  obtain ⟨P, _, _, g, hg, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hS
  rcases isEmpty_or_nonempty P with h | h
  · rw [range_eq_empty, preimage_empty]
    exact isOpen_empty.baireMeasurableSet
  obtain ⟨p, hp, hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective P
  rw [← hs.range_comp]
  let h := g ∘ p
  have hh : Continuous h := hg.comp hp
  let A (s : List ℕ) := f ⁻¹' closure (h '' {z | PiNat.res z s.length = s})
  have he : f ⁻¹' range h = souslinOperation A := by
    ext x
    constructor
    · rintro ⟨z, hz⟩
      refine ⟨z, fun n ↦ subset_closure ⟨z, ?_, hz⟩⟩
      exact congrArg (PiNat.res z) (PiNat.res_length z n)
    · rintro ⟨z, hz⟩
      refine ⟨z, ?_⟩
      by_contra hne
      obtain ⟨U, V, hU, hV, hzU, hxV, hd⟩ := t2_separation hne
      obtain ⟨_, ⟨y, n, rfl⟩, hzy, hy⟩ :=
        (PiNat.isTopologicalBasis_cylinders fun _ ↦ ℕ).exists_subset_of_mem_open
          (show z ∈ h ⁻¹' U from hzU) (hU.preimage hh)
      rw [← PiNat.mem_cylinder_iff_eq.mp hzy, PiNat.cylinder_eq_res] at hy
      have hc : f x ∈ closure (h '' {w | PiNat.res w n = PiNat.res z n}) := by
        simpa only [A, mem_preimage, PiNat.res_length] using hz n
      obtain ⟨_, hwV, w, hw, rfl⟩ := mem_closure_iff.mp hc V hV hxV
      exact disjoint_left.mp hd (hy hw) hwV
  rw [he]
  exact baireMeasurableSet_souslinOperation fun s ↦
    (isClosed_closure.preimage hf).isOpen_compl.baireMeasurableSet.of_compl

/-- Every analytic subset of a Hausdorff space has the Baire property. -/
theorem baireMeasurableSet_of_analytic {S : Set Y} (hS : AnalyticSet S) :
    BaireMeasurableSet S :=
  baireMeasurableSet_preimage_analytic continuous_id hS

end TopologyByExample
