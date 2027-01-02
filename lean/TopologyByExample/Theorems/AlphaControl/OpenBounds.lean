/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Rank
public import TopologyByExample.Theorems.AlphaFilterTraces
import all TopologyByExample.Theorems.AlphaFanFilter
import all TopologyByExample.Theorems.AlphaOpenCodes

/-!
# Open codes from local strategies

If the second player wins the finite fan game by a Markov strategy
at every point, each neighbourhood condition is Fσ. Intersecting these
conditions gives Fσδ for the open sets of a countable space. If only
finitely many points are nonisolated, the same argument gives Fσ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TallIdeal

namespace TopologyByExample.Alpha

namespace Control

variable {Y : Type*} [TopologicalSpace Y] {A B : Set Y}

/-- In a compact Hausdorff cube the two formulations coincide. -/
theorem fSigma_iff_sigmaCompact [CompactSpace Y] [T2Space Y] :
    FSigma A ↔ IsSigmaCompact A := by
  constructor
  · rintro ⟨C, hc, he⟩
    exact ⟨C, fun n ↦ (hc n).isCompact, he.symm⟩
  rintro ⟨C, hc, he⟩
  exact ⟨C, fun n ↦ (hc n).isClosed, he.symm⟩

/-- The class Fσ is closed under intersections. -/
theorem FSigma.inter (ha : FSigma A) (hb : FSigma B) : FSigma (A ∩ B) := by
  obtain ⟨C, hc, rfl⟩ := ha
  obtain ⟨D, hd, rfl⟩ := hb
  refine ⟨fun n ↦ C (Nat.pairEquiv.symm n).1 ∩ D (Nat.pairEquiv.symm n).2,
    fun _ ↦ (hc _).inter (hd _), ?_⟩
  ext y
  constructor
  · rintro ⟨hy, hz⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    obtain ⟨j, hj⟩ := mem_iUnion.mp hz
    exact mem_iUnion.mpr ⟨Nat.pairEquiv (i, j), by simpa using And.intro hi hj⟩
  intro hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  exact ⟨mem_iUnion.mpr ⟨_, hn.1⟩, mem_iUnion.mpr ⟨_, hn.2⟩⟩

/-- Finite intersections of Fσ sets. -/
theorem FSigma.biInter {ι : Type*} {S : Set ι} {C : ι → Set Y} (hs : S.Finite)
    (hc : ∀ i, FSigma (C i)) : FSigma (⋂ i ∈ S, C i) := by
  induction S, hs using Set.Finite.induction_on with
  | empty => simpa using (FSigma.of_closed (isClosed_univ : IsClosed (univ : Set Y)))
  | @insert i S _ _ ih =>
    rw [biInter_insert]
    exact (hc i).inter ih

/-- A union with a closed set remains Fσ. -/
theorem FSigma.union_closed (ha : FSigma A) (hb : IsClosed B) : FSigma (A ∪ B) := by
  obtain ⟨C, hc, rfl⟩ := ha
  exact ⟨fun i ↦ C i ∪ B, fun i ↦ (hc i).union hb, iUnion_union _ _⟩

end Control

open Control Games

variable {X : Type*} [TopologicalSpace X] {f : ℕ → X}

private def coherent (f : ℕ → X) : Set (ℕ → Bool) :=
  ⋂ i, ⋂ j, ⋂ (_ : f i = f j), {z | z i = z j}

omit [TopologicalSpace X] in
private theorem closed_coherent (f : ℕ → X) : IsClosed (coherent f) :=
  isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) (continuous_apply j)

private def pointCheck (x : X) : Set (X → Bool) :=
  neighbourhoodCodes x ∪ {z | z x = false}

private theorem preimage_fSigma (g : X → ℕ) {x : X} (h : FanMarkov .fin x) :
    FSigma ((fun z : ℕ → Bool ↦ z ∘ g) ⁻¹' pointCheck x) := by
  refine Reduces.fSigma ⟨_, continuous_pi (fun _ ↦ continuous_apply _), rfl⟩ ?_
  exact (fSigma_iff_sigmaCompact.mpr (fanMarkov_fin_iff.mp h)).union_closed
    (isClosed_eq (continuous_apply x) continuous_const)

private theorem openCodes_eq_checks {g : X → ℕ} (hg : RightInverse g f) {S : Set X}
    (hs : ∀ x, ¬IsOpen ({x} : Set X) → x ∈ S) :
    openCodes f = coherent f ∩ ⋂ x ∈ S, (fun z : ℕ → Bool ↦ z ∘ g) ⁻¹' pointCheck x := by
  ext z
  constructor
  · rintro ⟨U, hu, he⟩
    have hm (i) : z i = true ↔ f i ∈ U := Set.ext_iff.mp he i
    refine ⟨mem_iInter.mpr fun i ↦ mem_iInter.mpr fun j ↦ mem_iInter.mpr fun h ↦
      Bool.eq_iff_iff.mpr (by rw [hm, hm, h]), mem_iInter₂.mpr fun x _ ↦ ?_⟩
    by_cases hx : x ∈ U
    · exact .inl (mem_of_superset (hu.mem_nhds hx) fun y hy ↦ (hm _).mpr ((hg y).symm ▸ hy))
    exact .inr (Bool.eq_false_iff.mpr fun h ↦ hx (hg x ▸ (hm _).mp h))
  rintro ⟨he, ho⟩
  let U := {x | z (g x) = true}
  refine ⟨U, isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_, ?_⟩
  · by_cases h : IsOpen ({x} : Set X)
    · exact mem_of_superset (h.mem_nhds rfl) (singleton_subset_iff.mpr hx)
    exact (mem_iInter₂.mp ho x (hs x h)).resolve_right fun hn ↦
      Bool.noConfusion ((show z (g x) = true from hx).symm.trans hn)
  ext i
  change z i = true ↔ z (g (f i)) = true
  rw [show z (g (f i)) = z i from mem_iInter.mp (mem_iInter₂.mp he _ _) (hg _)]

/-- The finite fan strategies give an Fσ bound when there are only
finitely many nonisolated points. -/
theorem openCodes_fSigma_of_finite (hf : Surjective f)
    (hs : {x : X | ¬IsOpen ({x} : Set X)}.Finite) (h : ∀ x : X, FanMarkov .fin x) :
    FSigma (openCodes f) := by
  rw [openCodes_eq_checks hf.hasRightInverse.choose_spec (S := {x | ¬IsOpen ({x} : Set X)})
    (fun _ hx ↦ hx)]
  exact (FSigma.of_closed (closed_coherent f)).inter
    (FSigma.biInter hs fun x ↦ preimage_fSigma _ (h x))

/-- With strategies at all points the open codes are Fσδ. -/
theorem openCodes_fSigmaDelta (hf : Surjective f) (h : ∀ x : X, FanMarkov .fin x) :
    FSigmaDelta (openCodes f) := by
  obtain ⟨g, hg⟩ := hf.hasRightInverse
  rw [openCodes_eq_checks hg (S := univ) (fun _ _ ↦ mem_univ _)]
  let C (x : X) := (fun z : ℕ → Bool ↦ z ∘ g) ⁻¹' pointCheck x
  refine ⟨fun n ↦ coherent f ∩ C (f n), fun _ ↦ (FSigma.of_closed (closed_coherent f)).inter
    (preimage_fSigma _ (h _)), ?_⟩
  ext z
  constructor
  · exact fun hz ↦ mem_iInter.mpr fun n ↦ ⟨hz.1, mem_iInter₂.mp hz.2 (f n) (mem_univ _)⟩
  intro hz
  refine ⟨(mem_iInter.mp hz 0).1, mem_iInter₂.mpr fun x _ ↦ ?_⟩
  obtain ⟨n, rfl⟩ := hf x
  exact (mem_iInter.mp hz n).2

end TopologyByExample.Alpha
