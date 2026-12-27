/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Exclusion.Gdelta
public import TopologyByExample.Spaces.TodorcevicPairs.TowerPower
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The small-orbit argument at the tower number

When the tower number equals the continuum, the union of small orbits
in a compact Hausdorff space of weight at most the continuum with no
copy of βℕ is Gδ-dense. In particular a homogeneous space of this kind
is sequentially compact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta

open CdhLocallyCompact Sapirovskii CompactHausdorff
open scoped Ordinal TopologyByExample

theorem tower_regular_index : IsRegularIndex towerLength.ToType := by
  refine ⟨aleph0_lt_towerNumber.trans_eq mk_toType_towerLength.symm, fun i ↦ ?_, fun s hs ↦ ?_⟩
  · exact mk_Iio_lt i (by rw [mk_toType_towerLength, ord_towerNumber, Ordinal.type_toType])
  refine not_isCofinal_iff.mp fun h ↦ hs.not_ge ?_
  rw [mk_toType_towerLength, towerNumber_eq_cof, ← Ordinal.cof_toType]
  exact Order.cof_le h

theorem continuum_power_le_of_lt_tower {κ : Cardinal} (hκ : κ < 𝔱) : 𝔠 ^ κ ≤ 𝔠 := by
  rw [← two_power_aleph0, ← power_mul, two_power_aleph0]
  apply TodorcevicPairs.two_pow_le_continuum_of_lt_towerNumber
  by_cases hk : ℵ₀ ≤ κ
  · exact (mul_eq_right hk hk aleph0_pos.ne').trans_lt hκ
  exact (mul_le_mul' le_rfl (not_le.mp hk).le).trans_lt
    ((mul_eq_self le_rfl).trans_lt aleph0_lt_towerNumber)

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

theorem small_pi_tower [Nonempty X] (ht : 𝔱 = 𝔠) (hb : ¬ContainsBetaNat X) :
    ∃ x : X, OpenProblems.topPiCharacterAt X x < 𝔱 := by
  by_contra! hn
  obtain ⟨_, _, h⟩ := exists_isDyadicSystem_of_le_topPiCharacterAt tower_regular_index
    (fun x ↦ mk_toType_towerLength.trans_le (hn x))
  obtain ⟨f, hf⟩ := h.exists_isClosedEmbedding_ultrafilter_of_continuum_le
    (ht.ge.trans mk_toType_towerLength.ge)
  exact hb ⟨f, hf.isEmbedding⟩

theorem many_small_orbits_tower [WeightAtMostContinuum X] (ht : 𝔱 = 𝔠)
    (hb : ¬ContainsBetaNat X) {F : Set X} (hg : IsGδ F) (hn : F.Nonempty) :
    (F ∩ smallOrbits X).Nonempty := by
  obtain ⟨H, hs, hc, he, hx⟩ := refine_gdelta hg hn
  have : Nonempty H := hx.to_subtype
  have : CompactSpace H := isCompact_iff_compactSpace.mp hc.isCompact
  obtain ⟨x, h⟩ := small_pi_tower ht (X := H)
    (fun h ↦ hb (by
      obtain ⟨e, he⟩ := h.out
      exact ⟨_, IsEmbedding.subtypeVal.comp he⟩))
  have hl := lift_pi_bound hc he (le_max_left _ _) (x := x) (le_max_right ℵ₀ _)
  exact ⟨x.val, hs x.property, (orbit_le_power x.val).trans
    (continuum_power_le_of_lt_tower (hl.trans_lt (max_lt aleph0_lt_towerNumber h)))⟩

theorem homogeneous_card_tower [WeightAtMostContinuum X] [h : HomogeneousSpace X]
    (ht : 𝔱 = 𝔠) (hb : ¬ContainsBetaNat X) : #X ≤ 𝔠 := by
  cases isEmpty_or_nonempty X with
  | inl h => simp
  | inr hne =>
    obtain ⟨x, _, hx⟩ := many_small_orbits_tower ht hb isOpen_univ.isGδ univ_nonempty
    have he : orbit x = Set.univ := eq_univ_of_forall (h.out x)
    change #(orbit x) ≤ 𝔠 at hx
    rwa [he, mk_univ] at hx

theorem homogeneous_sequentially_compact_tower [WeightAtMostContinuum X] [HomogeneousSpace X]
    (ht : 𝔱 = 𝔠) (hb : ¬ContainsBetaNat X) : SeqCompactSpace X :=
  towerNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact ht
    (homogeneous_card_tower ht hb)

/-- Every countable subset of the union of small orbits has sequentially
compact closure. -/
theorem seq_compact_closure (ht : 𝔱 = 𝔠) (hc : #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠)
    {D : Set X} (hd : D.Countable) (hs : D ⊆ smallOrbits X) : IsSeqCompact (closure D) := by
  have : CompactSpace (closure D) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  exact isSeqCompact_iff_seqCompactSpace.mpr
    (towerNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact ht
      (card_closure_of_small_orbits hc hd hs))

theorem subseq_small_orbits (ht : 𝔱 = 𝔠) (hc : #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠)
    {u : ℕ → X} (hu : ∃ᶠ n in atTop, u n ∈ smallOrbits X) :
    ∃ (x : X) (φ : ℕ → ℕ), StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  let D := range u ∩ smallOrbits X
  have hs : IsSeqCompact (closure D) := seq_compact_closure ht hc
    ((countable_range u).mono inter_subset_left) inter_subset_right
  obtain ⟨x, _, h⟩ := hs.subseq_of_frequently_in (x := u)
    (hu.mono fun n hn ↦ subset_closure ⟨mem_range_self n, hn⟩)
  exact ⟨x, h⟩

end TopologyByExample.CubeBeta
