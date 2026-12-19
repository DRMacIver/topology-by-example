/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.NetworkMultiplicity
public import TopologyByExample.Cardinals.Basic
import all TopologyByExample.Theorems.LeafBundle027
import all TopologyByExample.Theorems.NetworkMultiplicity
import Mathlib.Tactic.TypeStar

/-!
# Generic points and small covers

In a hereditarily Lindelöf quasi-sober space one can cover by at most
continuum many point closures, even after cutting each down by a
prescribed neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.GenericCovers

variable {X : Type*} [TopologicalSpace X] [QuasiSober X]

private theorem split (U : X → Set X) (ho : ∀ x, IsOpen (U x)) (hx : ∀ x, x ∈ U x)
    (F : Set X) (hc : IsClosed F) (hn : F.Nonempty) :
    ∃ (p : X) (L R : Set X), IsClosed L ∧ IsClosed R ∧ L ⊂ F ∧ R ⊂ F ∧
      F ⊆ L ∪ R ∪ (U p ∩ closure {p}) := by
  by_cases hi : IsPreirreducible F
  · obtain ⟨p, hp⟩ := QuasiSober.sober ⟨hn, hi⟩ hc
    have hs : F ∩ (U p)ᶜ ⊂ F := ⟨inter_subset_left, fun h ↦ (h hp.mem).2 (hx p)⟩
    have h := hc.inter (ho p).isClosed_compl
    refine ⟨p, _, _, h, h, hs, hs, fun x hF ↦ ?_⟩
    by_cases hu : x ∈ U p
    · exact Or.inr ⟨hu, hp.def.symm ▸ hF⟩
    · exact Or.inl (Or.inl ⟨hF, hu⟩)
  rw [isPreirreducible_iff_isClosed_union_isClosed] at hi
  push Not at hi
  obtain ⟨A, B, ha, hb, hs, hA, hB⟩ := hi
  refine ⟨hn.some, _, _, hc.inter ha, hc.inter hb,
    ⟨inter_subset_left, fun h ↦ hA (h.trans inter_subset_right)⟩,
    ⟨inter_subset_left, fun h ↦ hB (h.trans inter_subset_right)⟩, fun x hF ↦ Or.inl ?_⟩
  exact (hs hF).imp (fun h ↦ ⟨hF, h⟩) (fun h ↦ ⟨hF, h⟩)

variable [HereditarilyLindelofSpace X]

/-- At most continuum many point closures suffice, even after intersecting
each one with a prescribed open neighbourhood of its point. -/
theorem cover (U : X → Set X) (ho : ∀ x, IsOpen (U x)) (hx : ∀ x, x ∈ U x) :
    ∃ A : Set X, #A ≤ 𝔠 ∧ ∀ y : X, ∃ x ∈ A, y ∈ U x ∩ closure {x} := by
  classical
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨∅, by simp, fun y ↦ isEmptyElim y⟩
  choose! p L R hs using split U ho hx
  let f (s : ℕ → Set X) (k : ℕ → ℕ × ℕ) : Set X :=
    if (k 0).1 = 0 then ⋂ n, s n else if (k 0).2 = 0 then L (s 0) else R (s 0)
  obtain ⟨C, hu, hc, hf⟩ := PiBounds.close_countable {univ}
    ((mk_singleton _).trans_le (one_le_aleph0.trans aleph0_le_continuum)) f
  refine ⟨p '' C, mk_image_le.trans hc, fun y ↦ ?_⟩
  let I := {S : Set X // S ∈ C ∧ IsClosed S ∧ y ∈ S}
  have : Nonempty I := ⟨⟨univ, hu rfl, isClosed_univ, mem_univ y⟩⟩
  let F := ⋂ i : I, i.val
  have hy : y ∈ F := mem_iInter.mpr fun i ↦ i.property.2.2
  have hF : IsClosed F := isClosed_iInter fun i ↦ i.property.2.1
  have hm : F ∈ C := by
    have hcov : Fᶜ ⊆ ⋃ i : I, i.valᶜ := by simp [F]
    obtain ⟨g, hg⟩ := (HereditarilyLindelofSpace.isLindelof Fᶜ).indexed_countable_subcover
      (fun i : I ↦ i.valᶜ) (fun i ↦ i.property.2.1.isOpen_compl) hcov
    have heq : F = ⋂ n, (g n).val := by
      refine Subset.antisymm (subset_iInter fun n ↦ iInter_subset _ (g n)) fun z hz ↦ ?_
      by_contra hn
      obtain ⟨n, h⟩ := mem_iUnion.mp (hg hn)
      exact h (mem_iInter.mp hz n)
    rw [heq]
    exact hf (fun n ↦ (g n).val) (fun n ↦ (g n).property.1) (fun _ ↦ (0, 0))
  have hl : L F ∈ C := hf (fun _ ↦ F) (fun _ ↦ hm) (fun _ ↦ (1, 0))
  have hr : R F ∈ C := hf (fun _ ↦ F) (fun _ ↦ hm) (fun _ ↦ (1, 1))
  obtain ⟨hL, hR, hls, hrs, hcov⟩ := hs F hF ⟨y, hy⟩
  refine ⟨p F, mem_image_of_mem p hm, (hcov hy).resolve_left ?_⟩
  rintro (h | h)
  · exact hls.2 (iInter_subset (fun i : I ↦ i.val) ⟨_, hl, hL, h⟩)
  · exact hrs.2 (iInter_subset (fun i : I ↦ i.val) ⟨_, hr, hR, h⟩)

/-- Hereditarily Lindelöf quasi-sober spaces have density at most continuum. -/
theorem density : Cardinals.density X ≤ 𝔠 := by
  obtain ⟨A, ha, hc⟩ := cover (fun _ : X ↦ univ) (fun _ ↦ isOpen_univ) (fun x ↦ mem_univ x)
  refine (Cardinals.density_le_iff aleph0_le_continuum).mpr ⟨A, fun y ↦ ?_, ha⟩
  obtain ⟨x, hx, -, hy⟩ := hc y
  exact closure_mono (singleton_subset_iff.mpr hx) hy

/-- Locally closed points give a bound on cardinality itself. -/
theorem cardinality [TDSpace X] : #X ≤ 𝔠 := by
  choose U Z ho hc he using TDSpace.isLocallyClosed_singleton (X := X)
  have hx (x : X) : x ∈ U x ∩ Z x := he x ▸ mem_singleton x
  obtain ⟨A, ha, h⟩ := cover U ho (fun x ↦ (hx x).1)
  have hall : A = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨x, hA, hU, hF⟩ := h y
    have hZ := closure_minimal (singleton_subset_iff.mpr (hx x).2) (hc x) hF
    have hy : y ∈ ({x} : Set X) := (he x).symm ▸ (show y ∈ U x ∩ Z x from ⟨hU, hZ⟩)
    exact mem_singleton_iff.mp hy ▸ hA
  rwa [hall, mk_univ] at ha

variable [R0Space X]

/-- In an R₀ space it suffices to bound the size of each class of
topologically indistinguishable points. -/
theorem of_small_classes (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : #X ≤ 𝔠 := by
  obtain ⟨A, ha, hc⟩ := cover (fun _ : X ↦ univ) (fun _ ↦ isOpen_univ) (fun x ↦ mem_univ x)
  let B (x : A) := {y : X | Inseparable y x.val}
  have hall : (⋃ x, B x) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨x, hx, -, hy⟩ := hc y
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, (specializes_iff_mem_closure.mpr hy).inseparable.symm⟩
  have hb := PiBounds.union_size ha B fun x ↦
    (le_aleph0_iff_set_countable.mpr (hf x.val)).trans aleph0_le_continuum
  rwa [hall, mk_univ] at hb

/-- The R₀ bound with an abelian homeomorphism group. -/
theorem abelian [AbelianHomeomorphismGroup X] : #X ≤ 𝔠 :=
  of_small_classes NetworkMultiplicity.abelian

/-- The R₀ bound with countably many homeomorphisms. -/
theorem countable [CountableHomeomorphismGroup X] : #X ≤ 𝔠 :=
  of_small_classes NetworkMultiplicity.countable

/-- The R₀ bound with a torsion homeomorphism group. -/
theorem torsion [TorsionHomeomorphismGroup X] : #X ≤ 𝔠 :=
  of_small_classes NetworkMultiplicity.torsion

end TopologyByExample.GenericCovers
