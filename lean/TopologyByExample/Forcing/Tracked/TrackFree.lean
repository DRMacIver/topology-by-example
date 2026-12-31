/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.TrackFilter
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# The free sequence produced by the track

Thin the sequence of pairs so that all subsequent indices are above the
chosen cut. At each cut the associated filter contains the inner sets so
far and the complements of the remaining outer sets. This is precisely
the criterion for a free sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {E F H A B b z p t r d c : ZFSet.{u}}

namespace Track

private theorem thin (hd : d ∈ V) (hdf : ZFSet.IsFunc (aleph1In V) (aleph1In V) d) :
    ∃ r ∈ V, ZFSet.IsFunc (aleph1In V) (aleph1In V) r ∧
      ∀ ξ ∈ aleph1In V, ∀ η ∈ ξ, apply d (apply r η) ∈ apply r ξ := by
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have h0 : ∅ ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨r, hr, hs⟩ := exists_ord_seq_of_step h1 ho h1 h0
    (Step := fun ξ f y ↦ ∀ η ∈ ξ, apply d (apply f η) ∈ y)
    (by zfdef) fun ξ hξ f hf hff _ ↦ by
      obtain ⟨γ, hγ, hb⟩ := exists_countable_bound (trans h1 hξ)
        (isCountableIn_of_mem_aleph1In hξ) (R := fun η c ↦ c = apply d (apply f η))
        (by zfdef) fun η hη ↦ ⟨_, apply_mem_codomain hdf (apply_mem_codomain hff hη), rfl⟩
      refine ⟨γ, hγ, fun η hη ↦ ?_⟩
      obtain ⟨_, h, rfl⟩ := hb η hη
      exact h
  obtain ⟨hr, hrf⟩ := (mem_funsIn h1 h1).mp hr
  refine ⟨r, hr, hrf, fun ξ hξ η hη ↦ ?_⟩
  have hh := hs ξ hξ η hη
  rwa [apply_restrict (isFunction_of_isFunc hrf)
    ((dom_eq_of_isFunc hrf).symm ▸ ho.isTransitive.mem_trans hη hξ) hη] at hh

/-- A section in the remainder would generate a free sequence. -/
theorem Walk.not_noFree (ht : Walk V T R k z E t) (hT : T.Good V)
    (S : PointList V R k) (hz : z ∈ V) (hzu : IsUltra V (· ∈ z)) (hE : E ∈ V) :
    ¬ NoFree V R := by
  intro hF
  obtain ⟨W, H, h⟩ := ht.exists_pairs hT.toInternal S hz hE
  obtain ⟨d, hd, hdf, hds⟩ := ht.exists_cuts hT.toInternal S hzu hE h
  obtain ⟨r, hr, hrf, hrh⟩ := thin hd hdf
  have h1 := aleph1In_mem (M := V)
  have hp := realsIn_mem (V := V)
  have hW := h.outer
  have hH := h.inner
  have hm {ξ} (hξ : ξ ∈ aleph1In V) := apply_mem_codomain hrf hξ
  obtain ⟨A, hA, hAf, hAs⟩ := exists_selector_of_definable h1 hp
    (P := fun ξ a ↦ a = co (apply W (apply r ξ)))
    (.eq' (.var 1) (defTerm_co (.apply (.const hW) (.apply (.const hr) (.var 0)))))
    fun _ hξ ↦ ⟨_, co_mem (h.outer_real _ (hm hξ)), rfl⟩
  obtain ⟨B, hB, hBf, hBs⟩ := exists_selector_of_definable h1 hp
    (P := fun ξ b ↦ b = apply H (apply r ξ)) (by zfdef)
    fun _ hξ ↦ ⟨_, h.inner_real _ (hm hξ), rfl⟩
  refine hF A hA B hB (isFreeSequenceOn_of_filters hAf hBf (fun ξ hξ ↦ ?_) fun η hη ↦ ?_)
  · rw [hAs ξ hξ, hBs ξ hξ]
    exact h.far _ (hm hξ)
  have ho := isOrdinal_aleph1In (M := V)
  have hx : apply t (apply d (apply r η)) ∈ T.K :=
    (ZFSet.mem_sdiff.mp (hT.rem ▸ apply_mem_codomain ht.func
      (apply_mem_codomain hdf (hm hη)))).1
  refine ⟨Test V T k E H (apply r η) _, Test.whole hT S hx, Test.inter hT S,
    Test.nonempty S h (hds _ (hm hη)).2, fun ξ hξ ↦ ?_⟩
  rw [hAs ξ hξ, hBs ξ hξ]
  refine ⟨fun hle ↦ Test.inner hT hx (hm hη) ?_,
    fun hi ↦ Test.outer S (h.outer_real _ (hm hξ)) (h.miss _ (hm hξ) _ (hrh ξ hξ η hi))⟩
  rcases (ho.mem hξ).mem_trichotomous (ho.mem hη) with hi | rfl | hi
  · exact ZFSet.mem_insert_of_mem _ ((ho.mem (hm hη)).isTransitive.mem_trans
      (hds _ (hm hξ)).1 (hrh η hη ξ hi))
  · exact ZFSet.mem_insert _ _
  · exact (ZFSet.mem_irrefl η (hle hi)).elim

end Track

/-- At an omitted ultrafilter every section of the product closure in the
remainder is witnessed throughout a late fibre by a countable relation. -/
theorem reachesUltra (hT : T.WithTracks V) (hc : T.Close V) (S : PointList V R k)
    (hF : NoFree V R) (hz : z ∈ V) (hzu : IsUltra V (· ∈ z)) :
    ReachesUltra V T R k z := by
  intro E hE _ p hp hh
  by_cases ha : T.Adh (Track.sectionAt V T R k z E ∩ T.X) p
  · exact Track.reached hT.toGood hc S hF hz hzu hE hp ha
  obtain ⟨F, hFv, hs, hpF⟩ := Track.supported hT.toGood S hzu hE hp hh ha
  obtain ⟨t, ht⟩ := Track.exists_walk hT hc S hz hzu hFv hs hpF
  exact (ht.not_noFree hT.toGood S hz hzu hFv hF).elim

end TopologyByExample.Forcing.Tracked
