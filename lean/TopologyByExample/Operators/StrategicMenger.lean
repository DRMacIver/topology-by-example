/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Menger strategies on disjoint sums

Run the two strategies simultaneously on the traces of each cover. The response
on each side is lifted back to the original cover using only the current move.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set TopologyByExample.CoverGames

namespace TopologyByExample.SumMenger

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {m : Memory}

private theorem points {U : Set (Set X)} :
    Covers .point U ↔ ∀ x, ∃ u ∈ U, x ∈ u := by
  constructor
  · intro h x
    obtain ⟨u, hu, hx⟩ := h {x} ⟨x, rfl⟩
    exact ⟨u, hu, hx rfl⟩
  rintro h _ ⟨x, rfl⟩
  simpa only [singleton_subset_iff] using h x

private theorem closed {f : X → Y} (hf : Topology.IsClosedEmbedding f)
    (h : Wins .point .fin m Y) : Wins .point .fin m X := by
  obtain ⟨F, hg, hw⟩ := h.out
  let E (s : Set X) := (f '' sᶜ)ᶜ
  let V (U : ℕ → Set (Set X)) := fun n ↦ E '' U n
  refine ⟨fun U n ↦ (fun u ↦ f ⁻¹' u) '' F (V U) n, ?_, ?_⟩
  · intro U W n hUW
    simp only [hg (V U) (V W) n fun i hi ↦ congrArg (Set.image E) (hUW i hi)]
  intro U hU
  have hV (n : ℕ) : Legal .point (V U n) := by
    refine ⟨(hU n).1.image _, ?_, fun h ↦ (h rfl).elim, points.mpr fun y ↦ ?_⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact (hf.isClosedMap _ ((hU n).2.1 u hu).isClosed_compl).isOpen_compl
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      obtain ⟨u, hu, hx⟩ := points.mp (hU n).2.2.2 x
      refine ⟨E u, ⟨u, hu, rfl⟩, ?_⟩
      simpa [E, hf.injective.mem_set_image] using hx
    obtain ⟨u, hu⟩ := (hU n).1
    exact ⟨E u, ⟨u, hu, rfl⟩, fun ⟨x, _, e⟩ ↦ hy ⟨x, e⟩⟩
  obtain ⟨hs, hc⟩ := hw (V U) hV
  refine ⟨fun n ↦ ⟨?_, Set.Finite.image _ (hs n).2⟩, points.mpr fun x ↦ ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨u, hu, rfl⟩ := (hs n).1 hv
    simpa [E, preimage_compl, preimage_image_eq _ hf.injective] using hu
  obtain ⟨v, hv, hx⟩ := points.mp hc (f x)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact ⟨_, mem_iUnion.mpr ⟨n, v, hn, rfl⟩, hx⟩

/-- A continuous image admits responses that cover all points of that image. -/
private theorem playAlong {f : X → Y} (hf : Continuous f) (h : Wins .point .fin m X) :
    ∃ F : (ℕ → Set (Set Y)) → ℕ → Set (Set Y),
      (∀ U V n, (∀ i, m.sees n i → U i = V i) → F U n = F V n) ∧
      ∀ U, (∀ n, Legal .point (U n)) →
        (∀ n, F U n ⊆ U n ∧ (F U n).Finite) ∧
        ∀ x, ∃ u ∈ ⋃ n, F U n, f x ∈ u := by
  classical
  obtain ⟨F, hg, hw⟩ := h.out
  let pull (U : ℕ → Set (Set Y)) := fun n ↦ (fun u ↦ f ⁻¹' u) '' U n
  choose! L hL he using fun (A : Set (Set Y)) w (hw : w ∈ (fun u ↦ f ⁻¹' u) '' A) ↦
    (show ∃ u ∈ A, f ⁻¹' u = w from hw)
  refine ⟨fun U n ↦ L (U n) '' F (pull U) n, ?_, ?_⟩
  · intro U V n huv
    have heq := hg (pull U) (pull V) n fun i hi ↦ congrArg (Set.image (fun u ↦ f ⁻¹' u)) (huv i hi)
    simp only [heq, huv n (by cases m <;> simp [Memory.sees])]
  intro U hU
  have hp (n : ℕ) : Legal .point (pull U n) := by
    obtain ⟨hne, hop, _, hcov⟩ := hU n
    refine ⟨hne.image _, ?_, fun h ↦ (h rfl).elim, points.mpr fun x ↦ ?_⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact (hop u hu).preimage hf
    obtain ⟨u, hu, hx⟩ := points.mp hcov (f x)
    exact ⟨_, ⟨u, hu, rfl⟩, hx⟩
  obtain ⟨hs, hc⟩ := hw (pull U) hp
  refine ⟨fun n ↦ ⟨?_, Set.Finite.image _ (hs n).2⟩, fun x ↦ ?_⟩
  · rintro _ ⟨w, hw, rfl⟩
    exact hL _ w ((hs n).1 hw)
  obtain ⟨w, hw, hx⟩ := points.mp hc x
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  refine ⟨L (U n) w, mem_iUnion.mpr ⟨n, w, hn, rfl⟩, ?_⟩
  change x ∈ f ⁻¹' L (U n) w
  rwa [he _ w ((hs n).1 hn)]

/-- Finite point-cover selections on a disjoint sum with any supported memory. -/
theorem wins_sum_iff :
    Wins .point .fin m (X ⊕ Y) ↔ Wins .point .fin m X ∧ Wins .point .fin m Y := by
  constructor
  · exact fun h ↦ ⟨closed .inl h, closed .inr h⟩
  rintro ⟨hx, hy⟩
  obtain ⟨F, hF, hwF⟩ := playAlong (continuous_inl (Y := Y)) hx
  obtain ⟨G, hG, hwG⟩ := playAlong (continuous_inr (X := X)) hy
  refine ⟨fun U n ↦ F U n ∪ G U n, ?_, ?_⟩
  · intro U V n he
    simp only [hF U V n he, hG U V n he]
  intro U hU
  obtain ⟨hf, cf⟩ := hwF U hU
  obtain ⟨hg, cg⟩ := hwG U hU
  refine ⟨fun n ↦ ⟨union_subset (hf n).1 (hg n).1, (hf n).2.union (hg n).2⟩,
    points.mpr ?_⟩
  rintro (x | y)
  · obtain ⟨u, hu, hx⟩ := cf x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact ⟨u, mem_iUnion.mpr ⟨n, Or.inl hn⟩, hx⟩
  obtain ⟨u, hu, hy⟩ := cg y
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  exact ⟨u, mem_iUnion.mpr ⟨n, Or.inr hn⟩, hy⟩

/-- A disjoint sum is strategically Menger exactly when both summands are. -/
theorem strategically_menger_sum_iff :
    Wins .point .fin .history (X ⊕ Y) ↔
      Wins .point .fin .history X ∧ Wins .point .fin .history Y :=
  wins_sum_iff

end TopologyByExample.SumMenger

namespace TopologyByExample.FortissimoSierpinski

/-- A first move covering the glued point leaves only countably many points. -/
theorem strategicallyRothberger : Wins .point .one .history FortissimoSierpinski := by
  apply strategic_of_cocountable p
  intro U hU hp
  obtain ⟨hq, hc⟩ := isOpen_iff.mp hU hp
  refine (hc.image pt).mono fun z hz ↦ ?_
  cases z with
  | pt a => exact ⟨a, hz, rfl⟩
  | p => exact absurd hp hz
  | q => exact absurd hq hz

end TopologyByExample.FortissimoSierpinski
