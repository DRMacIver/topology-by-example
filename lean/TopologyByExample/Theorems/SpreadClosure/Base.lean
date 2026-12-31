/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.Small
public import TopologyByExample.Theorems.SpreadClosure.Seed
public import TopologyByExample.Spaces.LayeredSpaces
public import Mathlib.Analysis.Real.Cardinality

/-!
# A crowded subspace of the absolute with continuum many labels

Retain both a countable dense set and the points witnessing
a common adherence obstruction while closing under accumulation
witnesses in each layer. The resulting subspace still has a
countable π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

open LayerBases

/-- Dense subspaces of cardinality continuum in which every infinite
set accumulates in each of continuum many layers. The subspace
also retains disjoint countably closed sets with a common adherent point. -/
theorem dense_marked (K : Type) [TopologicalSpace K] [Ground K] [CountablePiWeight K]
    (P : Type) [Nonempty P] (hp : #P = 𝔠) :
    ∃ Y : Set K, Dense Y ∧ #Y = 𝔠 ∧ (∃ ℓ : Y → P, Spread ℓ) ∧ HasRows Y := by
  have hk := LayerBases.card_eq (K := K) Ground.weight
  obtain ⟨ℓ,hs⟩ := spread_labels hk (hp.trans_le ((cantor 𝔠).le.trans_eq hk.symm))
  have := CountablePiWeight.separable (X := K)
  obtain ⟨A,hc,hd⟩ := exists_countable_dense K
  have := CompactHausdorff.extremallyDisconnected_fSpace (X := K)
  have := CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat (X := K)
    (not_finite_iff_infinite.mpr inferInstance)
  obtain ⟨B,hb,he⟩ := seed (X := K) Ground.weight rows_of_beta
  have hu : #(A ∪ B : Set K) ≤ 𝔠 := (mk_union_le _ _).trans (add_le_of_le
    aleph0_le_continuum ((mk_le_aleph0_iff.mpr hc).trans aleph0_le_continuum) hb)
  obtain ⟨Y,ha,hy,hl⟩ := small_spread (ℓ := ℓ) aleph0_le_continuum
    continuum_power_aleph0 hp.le hu
  have hd' := hd.mono (subset_union_left.trans ha)
  have : Infinite Y := by
    rw [Set.infinite_coe_iff]
    intro hf
    exact infinite_univ (α := K) ((hf.isClosed.closure_eq.symm.trans hd'.closure_eq) ▸ hf)
  let f (y : Y) := ℓ y
  have hf : Spread f := LayerSelection.spread_of_spreadOn hl surjective_id
  exact ⟨Y,hd',le_antisymm hy (hp.symm.trans_le
    (mk_le_of_surjective (spread_surjective (ℓ := f)))),⟨f,hf⟩,he Y (subset_union_right.trans ha)⟩

/-- Labels ordered by inclusion. Any two have a common upper bound. -/
abbrev Mark := Finset ℝ

/-- There are continuum many finite labels. -/
theorem card_mark : #Mark = 𝔠 := (mk_finset_of_infinite ℝ).trans mk_real

/-- The labelling before passing to a type synonym. -/
theorem witness :
    ∃ Y : Set CantorAbsolute, Dense Y ∧ #Y = 𝔠 ∧ (∃ ℓ : Y → Mark, Spread ℓ) ∧ HasRows Y :=
  dense_marked CantorAbsolute Mark card_mark

/-- A dense subspace of the absolute of the Cantor space. -/
def Base := ↥witness.choose

/-- The chosen labelling. -/
def mark : Base → Mark := witness.choose_spec.2.2.1.choose

instance : TopologicalSpace Base := inferInstanceAs (TopologicalSpace ↥witness.choose)

instance : T35Space Base := inferInstanceAs (T35Space ↥witness.choose)

instance : TotallySeparatedSpace Base :=
  inferInstanceAs (TotallySeparatedSpace ↥witness.choose)

instance : PerfectSpace Base := perfectSpace_of_dense witness.choose_spec.1

instance : ExtremallyDisconnected Base :=
  TopologyByExample.ExtremallyDisconnected.of_dense witness.choose_spec.1

instance : CountablePiWeight Base := countablePiWeight_of_dense witness.choose_spec.1

instance : Spread mark := witness.choose_spec.2.2.1.choose_spec

/-- The disjoint countably closed sets in the chosen subspace. -/
theorem base_rows : HasRows Base := witness.choose_spec.2.2.2

/-- The chosen space has size continuum. -/
theorem card_base : #Base = 𝔠 := witness.choose_spec.2.1

instance : Infinite Base := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans_eq card_base.symm)

instance : AnticompactSpace Base := small_anticompact witness.choose_spec.2.1.le

end TopologyByExample.SpreadClosure
