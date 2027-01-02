/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Colours
import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Countably many common lower bounds under Martin's axiom

For K way below U open, every small family in K is covered by countably
many principal upper sets based in U. We use interpolation to leave
room for taking intersections of principal ideals after forcing.
This strengthens the uncountable-subfamily argument for countable
upper cones. The window construction adapts
TopologyByExample.Theorems.FirstCountableScottWindows from PR 3098.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal
open TopologyByExample.SetTheory TopologyByExample.FirstCountableScott

namespace TopologyByExample.ScottGame

variable {X : Type*} [TopologicalSpace X] {ι : Type} {κ : Cardinal.{0}}

private theorem interpolate [CoreCompactSpace X] {K U : Set X}
    (hu : IsOpen U) (hk : WayBelowOpen K U) :
    ∃ W : Exhaustion X, K ⊆ W.region ∧ WayBelowOpen W.region U := by
  obtain ⟨L, hl, hkl, hlu⟩ := CoreCompactSpace.interpolate hu hk
  obtain ⟨A, ha, hka, hal⟩ := CoreCompactSpace.interpolate hl hkl
  let T := {B : Set X // IsOpen B ∧ WayBelowOpen B L}
  have step (B : T) : ∃ C : T, WayBelowOpen B.val C.val := by
    obtain ⟨C, hc, hbc, hcl⟩ := CoreCompactSpace.interpolate hl B.property.2
    exact ⟨⟨C, hc, hcl⟩, hbc⟩
  choose f hf using step
  let M : ℕ → T := Nat.rec ⟨A, ha, hal⟩ fun _ ↦ f
  let V := ⋃ n, (M n).val
  have hV (n : ℕ) : (M n).val ⊆ V := subset_iUnion (fun i ↦ (M i).val) n
  let W : Exhaustion X :=
    { region := V, isOpen := isOpen_iUnion fun n ↦ (M n).property.1, level := fun n ↦ (M n).val
      increasing := monotone_nat_of_le_succ fun n ↦ (hf (M n)).1
      below := fun n ↦ WayBelowOpen.mono Subset.rfl (hf (M n)) (hV (n + 1))
      exhausts := fun _ h ↦ mem_iUnion.mp h }
  exact ⟨W, hka.1.trans (hV 0), WayBelowOpen.mono
    (iUnion_subset fun n ↦ (M n).property.2.1) hlu Subset.rfl⟩

/-- Closed sets having the finite intersection property inside V
have a common point in any U with V way below U. -/
theorem closed_inter {I : Type*} {V U : Set X} (h : WayBelowOpen V U) (A : I → Set X)
    (hc : ∀ i, IsClosed (A i)) (hf : ∀ F : Finset I, (V ∩ ⋂ i ∈ F, A i).Nonempty) :
    (U ∩ ⋂ i, A i).Nonempty := by
  classical
  by_contra hn
  let B i := (A i)ᶜ
  have hs : U ⊆ ⋃₀ (B '' univ) := by
    intro x hx
    by_contra ht
    exact hn ⟨x, hx, mem_iInter.mpr fun i ↦ by_contra fun he ↦
      ht (mem_sUnion.mpr ⟨B i, mem_image_of_mem _ (mem_univ _), he⟩)⟩
  obtain ⟨F, hF, hfin, hcov⟩ := h.2 _ (by rintro _ ⟨i, _, rfl⟩; exact (hc i).isOpen_compl) hs
  obtain ⟨J, _, hj, rfl⟩ := hfin.exists_subset_finite_image_eq hF
  obtain ⟨x, hx, hx'⟩ := hf hj.toFinset
  obtain ⟨_, ⟨i, hi, rfl⟩, hi'⟩ := mem_sUnion.mp (hcov hx)
  exact hi' (mem_iInter₂.mp hx' i (hj.mem_toFinset.mpr hi))

/-- The filter can add arbitrarily many points to a colour. We can
take a single predecessor of all of them in the larger set L. -/
theorem lower_of_filter {W : Exhaustion X} {f : ι → X} {L : Set X}
    (hw : WayBelowOpen W.region L) {G : Set (Colouring W f)} (hg : IsPosetFilter G) (n : ℕ) :
    ∃ z ∈ L, ∀ p ∈ G, ∀ i, (n, i) ∈ p.val → SpecLE z (f i) := by
  let I := {i | ∃ p ∈ G, (n, i) ∈ p.val}
  choose p hp hi using fun i : I ↦ i.property
  have : Nonempty G := hg.1.to_subtype
  have hfin (F : Finset I) : (W.region ∩ ⋂ i ∈ F, closure {f i.val}).Nonempty := by
    obtain ⟨q, hq⟩ := hg.2.1.directed_val.finite_le (fun i : F ↦
      (⟨p i.val, hp i.val⟩ : G))
    obtain ⟨d, hd, h⟩ := q.val.property n
    exact ⟨d, hd, mem_iInter₂.mpr fun i hF ↦ h i.val (hq ⟨i, hF⟩ (hi i))⟩
  obtain ⟨z, hz, he⟩ := closed_inter hw _ (fun _ ↦ isClosed_closure) hfin
  exact ⟨z, hz, fun q hq i hi ↦ mem_iInter.mp he ⟨i, q, hq, hi⟩⟩

variable [ScottTopologySpace X] [CoreCompactSpace X]

/-- Under MA(κ), any family of at most κ points of a nonempty set K
way below an open U lies above countably many representatives in U. -/
theorem countable_lower_cover (ma : MartinsAxiomKappa κ) (hc : #ι ≤ κ)
    {K U : Set X} (hk : WayBelowOpen K U) (hne : K.Nonempty) (hu : IsOpen U)
    (f : ι → X) (hf : ∀ i, f i ∈ K) :
    ∃ z : ℕ → X, (∀ n, z n ∈ U) ∧ ∀ i, ∃ n, SpecLE (z n) (f i) := by
  obtain ⟨W, hK, hw⟩ := interpolate hu hk
  obtain ⟨x, hx⟩ := hne
  have : Nonempty (Colouring W f) :=
    ⟨⟨∅, fun _ ↦ ⟨x, hK hx, fun _ he ↦ (Finset.notMem_empty _ he).elim⟩⟩⟩
  let D (i : ι) := {p : Colouring W f | ∃ n, (n, i) ∈ p.val}
  obtain ⟨G, hg, hd⟩ := ma _ (Colouring.ccc W f) (range D) (by
    rintro _ ⟨i, rfl⟩
    exact Colouring.dense (fun j ↦ hK (hf j)) i) (mk_range_le.trans hc)
  choose z hz he using lower_of_filter hw hg
  refine ⟨z, hz, fun i ↦ ?_⟩
  obtain ⟨p, hp, n, hn⟩ := hd _ (mem_range_self i)
  exact ⟨n, he n p hp i hn⟩

/-- Near a point we can first shrink the neighbourhood and then use a countable
list of replies inside the original neighbourhood. The list need not lie in
the range of the given family. -/
theorem cover_at (ma : MartinsAxiomKappa κ) (hc : #ι ≤ κ) (f : ι → X) (x : X)
    (U : Set X) (hu : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, ∃ z : ℕ → X, (∀ n, z n ∈ U) ∧ ∀ y ∈ V ∩ range f, ∃ n, SpecLE (z n) y := by
  classical
  obtain ⟨K, hK, hx, hk⟩ := CoreCompactSpace.exists_wayBelowOpen _ isOpen_interior x
    (mem_interior_iff_mem_nhds.mpr hu)
  let g (i : ι) := if f i ∈ K then f i else x
  obtain ⟨z, hz, he⟩ := countable_lower_cover ma hc hk ⟨x, hx⟩ isOpen_interior g
    (fun i ↦ by unfold g; split <;> assumption)
  refine ⟨K, hK.mem_nhds hx, z, fun n ↦ interior_subset (hz n), ?_⟩
  rintro _ ⟨hy, i, rfl⟩
  simpa only [g, ite_eq_left hy] using he i

end TopologyByExample.ScottGame
