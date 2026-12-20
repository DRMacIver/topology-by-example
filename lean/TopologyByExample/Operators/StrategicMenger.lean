/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.TypeStar

/-!
# Menger strategies on disjoint sums

Run the two strategies simultaneously on the traces of each cover. The response
on each side is lifted back to the original cover using only the current move.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. The countable-image and single-response arguments were added
by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologyByExample.CoverGames

namespace TopologyByExample.SumMenger

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {m : Memory}
variable {r : Size}

private theorem points {U : Set (Set X)} :
    Covers .point U ↔ ∀ x, ∃ u ∈ U, x ∈ u := by
  constructor
  · intro h x
    obtain ⟨u, hu, hx⟩ := h {x} ⟨x, rfl⟩
    exact ⟨u, hu, hx rfl⟩
  rintro h _ ⟨x, rfl⟩
  simpa only [singleton_subset_iff] using h x

/-- Point-cover strategies restrict to closed subspaces without changing their memory. -/
theorem closed {f : X → Y} (hf : Topology.IsClosedEmbedding f)
    (h : Wins .point r m Y) : Wins .point r m X := by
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
  refine ⟨fun n ↦ ⟨?_, push_size _ (hs n).2⟩, points.mpr fun x ↦ ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨u, hu, rfl⟩ := (hs n).1 hv
    simpa [E, preimage_compl, preimage_image_eq _ hf.injective] using hu
  obtain ⟨v, hv, hx⟩ := points.mp hc (f x)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact ⟨_, mem_iUnion.mpr ⟨n, v, hn, rfl⟩, hx⟩

/-- A continuous image admits responses that cover all points of that image. -/
private theorem playAlong {f : X → Y} (hf : Continuous f) (h : Wins .point r m X) :
    ∃ F : (ℕ → Set (Set Y)) → ℕ → Set (Set Y),
      (∀ U V n, (∀ i, m.sees n i → U i = V i) → F U n = F V n) ∧
      ∀ U, (∀ n, Legal .point (U n)) →
        (∀ n, F U n ⊆ U n ∧ r.allows (F U n)) ∧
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
  refine ⟨fun n ↦ ⟨?_, push_size _ (hs n).2⟩, fun x ↦ ?_⟩
  · rintro _ ⟨w, hw, rfl⟩
    exact hL _ w ((hs n).1 hw)
  obtain ⟨w, hw, hx⟩ := points.mp hc x
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  refine ⟨L (U n) w, mem_iUnion.mpr ⟨n, w, hn, rfl⟩, ?_⟩
  change x ∈ f ⁻¹' L (U n) w
  rwa [he _ w ((hs n).1 hn)]

/-- Start the strategy on the `i`th image at turn `i`. Taking the union of the active
answers preserves even the restriction to the last two covers. -/
theorem finite_countable_images {Z : ℕ → Type*} [∀ i, TopologicalSpace (Z i)]
    (f : ∀ i, Z i → X) (hf : ∀ i, Continuous (f i))
    (hc : ∀ x, ∃ i z, f i z = x) (h : ∀ i, Wins .point .fin m (Z i)) :
    Wins .point .fin m X := by
  choose F hF hw using fun i ↦ playAlong (hf i) (h i)
  let tail (U : ℕ → Set (Set X)) (i : ℕ) := fun j ↦ U (i + j)
  refine ⟨fun U n ↦ ⋃ i ∈ Iic n, F i (tail U i) (n - i), ?_, ?_⟩
  · intro U V n huv
    refine iUnion₂_congr fun i hi ↦ hF i _ _ _ fun j hj ↦ huv _ ?_
    change i ≤ n at hi
    cases m <;> simp only [Memory.sees] at hj ⊢ <;> omega
  intro U hU
  have legal (i : ℕ) := hw i (tail U i) fun j ↦ hU (i + j)
  refine ⟨fun n ↦ ⟨iUnion₂_subset fun i hi ↦ ?_, (finite_Iic n).biUnion
    fun i _ ↦ ((legal i).1 (n - i)).2⟩, points.mpr fun x ↦ ?_⟩
  · simpa only [tail, Nat.add_sub_of_le (mem_Iic.mp hi)] using ((legal i).1 (n - i)).1
  obtain ⟨i, z, rfl⟩ := hc x
  obtain ⟨u, hu, hz⟩ := (legal i).2 z
  obtain ⟨j, hj⟩ := mem_iUnion.mp hu
  refine ⟨u, mem_iUnion.mpr ⟨i + j, mem_iUnion₂.mpr ⟨i, Nat.le_add_right _ _, ?_⟩⟩, hz⟩
  simpa only [Nat.add_sub_cancel_left] using hj

/-- Single responses can be interleaved along increasing subsequences. This works
for the current cover, the history, and the whole sequence. -/
theorem one_countable_images (hm : m ≠ .two) {Z : ℕ → Type*} [∀ i, TopologicalSpace (Z i)]
    (f : ∀ i, Z i → X) (hf : ∀ i, Continuous (f i))
    (hc : ∀ x, ∃ i z, f i z = x) (h : ∀ i, Wins .point .one m (Z i)) :
    Wins .point .one m X := by
  choose F hF hw using fun i ↦ playAlong (hf i) (h i)
  let row (U : ℕ → Set (Set X)) (i : ℕ) := fun j ↦ U (Nat.pair i j)
  refine ⟨fun U n ↦ F n.unpair.1 (row U n.unpair.1) n.unpair.2, ?_, ?_⟩
  · intro U V n huv
    refine hF _ _ _ _ fun j hj ↦ huv (Nat.pair n.unpair.1 j) ?_
    cases m with
    | two => exact (hm rfl).elim
    | sequence => trivial
    | current =>
      change j = n.unpair.2 at hj
      subst j
      exact Nat.pair_unpair n
    | history =>
      have hmono : StrictMono (Nat.pair n.unpair.1) := fun _ _ hlt ↦ Nat.pair_lt_pair_right _ hlt
      exact (hmono.monotone hj).trans_eq (Nat.pair_unpair n)
  intro U hU
  have legal (i : ℕ) := hw i (row U i) fun j ↦ hU (Nat.pair i j)
  refine ⟨fun n ↦ ?_, points.mpr fun x ↦ ?_⟩
  · simpa only [row, Nat.pair_unpair] using (legal n.unpair.1).1 n.unpair.2
  obtain ⟨i, z, rfl⟩ := hc x
  obtain ⟨u, hu, hz⟩ := (legal i).2 z
  obtain ⟨j, hj⟩ := mem_iUnion.mp hu
  exact ⟨u, mem_iUnion.mpr ⟨Nat.pair i j, by simpa only [Nat.unpair_pair] using hj⟩, hz⟩

/-- Single point-cover selections on disjoint sums with subsequence-compatible memory. -/
theorem one_sum_iff (hm : m ≠ .two) :
    Wins .point .one m (X ⊕ Y) ↔ Wins .point .one m X ∧ Wins .point .one m Y := by
  constructor
  · exact fun h ↦ ⟨closed .inl h, closed .inr h⟩
  rintro ⟨hx, hy⟩
  let A : ℕ → Set (X ⊕ Y) := fun n ↦ if n = 0 then range Sum.inl else range Sum.inr
  refine one_countable_images hm (fun i (x : A i) ↦ x.val) (fun _ ↦ continuous_subtypeVal) ?_ ?_
  · rintro (x | y)
    · exact ⟨0, ⟨_, by simp [A]⟩, rfl⟩
    · exact ⟨1, ⟨_, by simp [A]⟩, rfl⟩
  rintro (_ | i)
  · exact (wins_iff (Topology.IsEmbedding.inl (Y := Y)).toHomeomorph).mp hx
  · exact (wins_iff (Topology.IsEmbedding.inr (X := X)).toHomeomorph).mp hy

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
  refine ⟨fun n ↦ ⟨union_subset (hf n).1 (hg n).1, Set.Finite.union (hf n).2 (hg n).2⟩,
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

/-- Menger selections on a disjoint sum. -/
theorem menger_sum_iff :
    Wins .point .fin .sequence (X ⊕ Y) ↔
      Wins .point .fin .sequence X ∧ Wins .point .fin .sequence Y := wins_sum_iff

/-- Markov Menger strategies on a disjoint sum. -/
theorem markov_menger_sum_iff :
    Wins .point .fin .current (X ⊕ Y) ↔
      Wins .point .fin .current X ∧ Wins .point .fin .current Y := wins_sum_iff

/-- Two-cover Menger strategies on a disjoint sum. -/
theorem two_markov_menger_sum_iff :
    Wins .point .fin .two (X ⊕ Y) ↔
      Wins .point .fin .two X ∧ Wins .point .fin .two Y := wins_sum_iff

private theorem relative : SigmaRelative X ↔ Wins .point .fin .current X :=
  ⟨fun _ ↦ markov_of_sigmaRelative, sigmaRelative_of_markov⟩

/-- Relative compact decompositions are preserved and reflected by sums. -/
theorem sigma_relative_sum_iff :
    SigmaRelative (X ⊕ Y) ↔ SigmaRelative X ∧ SigmaRelative Y := by
  simp only [relative, wins_sum_iff]

/-- Rothberger selections on a disjoint sum. -/
theorem rothberger_sum_iff :
    Wins .point .one .sequence (X ⊕ Y) ↔
      Wins .point .one .sequence X ∧ Wins .point .one .sequence Y :=
  one_sum_iff (by intro h; cases h)

/-- Strategies in the Rothberger game on a disjoint sum. -/
theorem strategically_rothberger_sum_iff :
    Wins .point .one .history (X ⊕ Y) ↔
      Wins .point .one .history X ∧ Wins .point .one .history Y :=
  one_sum_iff (by intro h; cases h)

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
