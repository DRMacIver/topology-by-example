/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ShortWordBoxes
public import TopologyByExample.Theorems.EventualFiniteCovers
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.SmallClasses
import all TopologyByExample.Theorems.CoverGames

/-!
# Covering games on short words

In round n, play on open alphabets whose words up to length n lie in a
single member of the given cover. A strategy that eventually catches each
finite alphabet therefore gives one that eventually catches each finite set
of words. In the reverse direction use open alphabets without a length bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample

open CoverGames

variable {X : Type*} [TopologicalSpace X] {single : Bool}

/-- For an anticompact space, eventual success on finite sets wins the compact
cover game. Supply an arbitrary member whenever the response would be empty. -/
theorem EventualCovers.wins (h : EventualCovers X single) (hf : AnticompactSpace X) :
    Wins .compact (if single then .one else .fin) .history X := by
  classical
  obtain ⟨σ, hr, hs⟩ := h
  choose! u hu using fun U : Set (Set X) ↦ fun h : U.Nonempty ↦ h
  let fill (U S : Set (Set X)) := if S.Nonempty then S else {u U}
  refine ⟨fun U n ↦ fill (U n) (σ U n), fun U V n hUV ↦ ?_, fun U hU ↦ ?_⟩
  · dsimp only
    rw [hUV n le_rfl, hr U V n hUV]
  obtain ⟨hσ, hc⟩ := hs U fun n ↦ ⟨(hU n).2.1, fun F hF ↦ (hU n).2.2.2 F hF.isCompact⟩
  refine ⟨fun n ↦ ?_, fun K hK ↦ ?_⟩
  · change fill _ _ ⊆ _ ∧ Size.allows _ (fill _ _)
    unfold fill
    split
    · next hne =>
        refine ⟨(hσ n).1, ?_⟩
        split
        · next e => exact ⟨_, ((hσ n).2.2 e).eq_singleton_of_mem hne.choose_spec⟩
        · exact (hσ n).2.1
    · refine ⟨singleton_subset_iff.mpr (hu _ (hU n).1), ?_⟩
      split
      · exact ⟨_, rfl⟩
      · exact finite_singleton _
  · obtain ⟨n, v, hv, hKv⟩ := (hc K (hf.finite_of_isCompact K hK)).exists
    refine ⟨v, mem_iUnion.mpr ⟨n, ?_⟩, hKv⟩
    change v ∈ fill (U n) (σ U n)
    simp [fill, show (σ U n).Nonempty from ⟨v, hv⟩, hv]

namespace ShortWord

omit [TopologicalSpace X] in
/-- The lengths and the alphabet of a finite set of words have simultaneous bounds. -/
theorem finite_test {K : Set (ShortWord X)} (hK : K.Finite) :
    ∃ n, ∃ E : Set X, E.Finite ∧ K ⊆ bounded n E := by
  obtain ⟨n, hn⟩ := (hK.image len).bddAbove
  exact ⟨n, ⋃ w ∈ K, range w.letters, hK.biUnion fun w _ ↦ finite_range _,
    fun w hw ↦ ⟨hn (mem_image_of_mem _ hw), fun _ h ↦ mem_biUnion hw h⟩⟩

/-- A strategy on finite alphabets transfers to all finite sets of words. -/
theorem eventualCovers (h : EventualCovers X single) : EventualCovers (ShortWord X) single := by
  classical
  obtain ⟨σ, hr, hs⟩ := h
  let fam (U : ℕ → Set (Set (ShortWord X))) (n : ℕ) : Set (Set X) :=
    {V | IsOpen V ∧ ∃ u ∈ U n, bounded n V ⊆ u}
  choose! pick hp hu using fun (U : Set (Set (ShortWord X))) (n : ℕ) (V : Set X)
      (h : ∃ u ∈ U, bounded n V ⊆ u) ↦ h
  refine ⟨fun U n ↦ pick (U n) n '' σ (fam U) n, fun U V n hUV ↦ ?_, fun U hU ↦ ?_⟩
  · dsimp only
    rw [hUV n le_rfl, hr (fam U) (fam V) n fun i hi ↦ by simp only [fam, hUV i hi]]
  obtain ⟨hσ, hc⟩ := hs (fam U) fun n ↦ ⟨fun _ hv ↦ hv.1, fun E hE ↦ by
    obtain ⟨u, hm, he⟩ := (hU n).2 _ (finite_bounded n hE)
    obtain ⟨V, ho, hV, hv⟩ := thicken hE ((hU n).1 _ hm) he
    exact ⟨V, ⟨ho, u, hm, hv⟩, hV⟩⟩
  refine ⟨fun n ↦ ⟨image_subset_iff.mpr fun _ hv ↦ hp _ _ _ ((hσ n).1 hv).2,
    (hσ n).2.1.image _, fun e ↦ ((hσ n).2.2 e).image _⟩, fun K hK ↦ ?_⟩
  obtain ⟨m, E, hE, hm⟩ := finite_test hK
  filter_upwards [hc E hE, eventually_ge_atTop m] with n hn hmn
  obtain ⟨V, hv, he⟩ := hn
  exact ⟨_, mem_image_of_mem _ hv, fun w hw ↦ hu _ _ _ ((hσ n).1 hv).2
    ⟨(hm hw).1.trans hmn, (hm hw).2.trans he⟩⟩

/-- If words are anticompact, selecting one member from each compact cover
suffices to select one from each ω-cover of the alphabet. -/
theorem omegaRothberger (hf : AnticompactSpace (ShortWord X))
    (h : Wins .compact .one .sequence (ShortWord X)) : Wins .omega .one .sequence X := by
  let A (V : Set X) := {w : ShortWord X | range w.letters ⊆ V}
  let B (u : Set (ShortWord X)) := letter ⁻¹' u
  have hBA (V : Set X) : B (A V) = V := by
    ext x
    change range (fun _ : Fin 1 ↦ x) ⊆ V ↔ _
    simp
  obtain ⟨σ, _, hs⟩ := h.out
  refine ⟨fun U n ↦ B '' σ (fun i ↦ A '' U i) n, fun U V _ hUV ↦ ?_, fun U hU ↦ ?_⟩
  · rw [show U = V from funext fun i ↦ hUV i trivial]
  have hl (i) : Legal .compact (A '' U i) := by
    refine ⟨(hU i).1.image _, ?_, ?_, fun K hK ↦ ?_⟩
    · rintro _ ⟨V, hv, rfl⟩
      exact isOpen_alphabet ((hU i).2.1 _ hv)
    · rintro _ ⟨V, hv, he⟩
      apply (hU i).2.2.1 (by intro h; cases h)
      have : V = univ := (hBA V).symm.trans (congrArg B he)
      exact this ▸ hv
    · obtain ⟨_, E, hE, he⟩ := finite_test (hf.finite_of_isCompact K hK)
      obtain ⟨V, hv, hs⟩ := (hU i).2.2.2 E hE
      exact ⟨_, mem_image_of_mem A hv, fun w hw ↦ (he hw).2.trans hs⟩
  obtain ⟨hσ, hc⟩ := hs _ hl
  refine ⟨fun n ↦ ⟨image_subset_iff.mpr ?_, ?_⟩, fun E hE ↦ ?_⟩
  · intro u hu
    obtain ⟨V, hv, rfl⟩ := (hσ n).1 hu
    change B (A V) ∈ U n
    rwa [hBA]
  · obtain ⟨u, hu⟩ := (hσ n).2
    exact ⟨B u, by dsimp only; rw [hu, image_singleton]⟩
  · obtain ⟨u, hu, he⟩ := hc (letter '' E) ((show E.Finite from hE).image _).isCompact
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact ⟨B u, mem_iUnion.mpr ⟨n, mem_image_of_mem B hn⟩, image_subset_iff.mp he⟩

end ShortWord

end TopologyByExample
