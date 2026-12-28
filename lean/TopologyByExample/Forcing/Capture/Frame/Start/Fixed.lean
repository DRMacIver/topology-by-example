/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Extend
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Extensions preserving countable subsets

If the larger model has no new countable subsets of old sets, then
countability of old sets is absolute, and both models have the same
countable ordinals. Sequences and countable tables of old values also
belong to the smaller model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStart

open TransitiveModel CaptureVertices
open PartitionForcing

variable {V W N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] [TransitiveModel N]
  {I A C f : ZFSet.{u}}

/-- An extension in which countable subsets of old sets are old. -/
structure FixedCounts (V W : Set ZFSet.{u}) : Prop where
  sub : V ⊆ W
  old : ∀ A ∈ V, ∀ C ∈ W, C ⊆ A → IsCountableIn W C → C ∈ V

/-- The graph of an internal function on a countable domain is countable. -/
theorem graph_countable (hi : I ∈ V) (hc : IsCountableIn V I) (hf : f ∈ V)
    (h : ZFSet.IsFunc I A f) : IsCountableIn V f := by
  refine isCountableIn_of_subset hf (prod_mem hi (ran_mem hf)) ?_
    (isCountableIn_prod hi (ran_mem hf) hc (isCountableIn_ran hi hc hf h))
  intro p hp
  obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (h.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨_, hp⟩⟩

namespace FixedCounts

/-- No change of the underlying model. -/
theorem refl (V : Set ZFSet.{u}) : FixedCounts V V := ⟨Set.Subset.rfl, fun _ _ _ h _ _ ↦ h⟩

variable (h : FixedCounts V W)
include h

omit [TransitiveModel V] [TransitiveModel W] in
/-- Countability passes to the larger model. -/
theorem up (hc : IsCountableIn V C) : IsCountableIn W C :=
  let ⟨_, he, hi⟩ := hc
  ⟨_, h.sub he, hi⟩

/-- Any function on an old countable index set taking old values is old. -/
theorem func (hi : I ∈ V) (hc : IsCountableIn W I) (ha : A ∈ V) (hf : f ∈ W)
    (hff : ZFSet.IsFunc I A f) : f ∈ V :=
  h.old _ (prod_mem hi ha) _ hf hff.1 (graph_countable (h.sub hi) hc hf hff)

/-- Countability passes back to the smaller model on old sets. -/
theorem down (hc : C ∈ V) (hcnt : IsCountableIn W C) : IsCountableIn V C := by
  obtain ⟨f, hf, hi⟩ := hcnt
  exact ⟨_, h.func hc ⟨_, hf, hi⟩ omega_mem hf hi.1, hi⟩

/-- The countable subsets of an old set agree in the two models. -/
theorem countable_subsets (ha : A ∈ V) : cntSubsetsIn W A = cntSubsetsIn V A := by
  ext C
  rw [mem_cntSubsetsIn ha, mem_cntSubsetsIn (h.sub ha)]
  constructor
  · rintro ⟨hc, hs, hcnt⟩
    have hv := h.old _ ha _ hc hs hcnt
    exact ⟨hv, hs, h.down hv hcnt⟩
  rintro ⟨hc, hs, hcnt⟩
  exact ⟨h.sub hc, hs, h.up hcnt⟩

omit [TransitiveModel V] in
/-- Two successive such extensions also have this property. -/
theorem transitive (hw : FixedCounts W N) : FixedCounts V N := by
  refine ⟨h.sub.trans hw.sub, fun A ha C hc hs ht ↦ ?_⟩
  have hm := hw.old _ (h.sub ha) _ hc hs ht
  exact h.old _ ha _ hm hs (hw.down hm ht)

/-- The first uncountable ordinal is unchanged. -/
theorem aleph1 : aleph1In W = aleph1In V := by
  refine (eq_cardSuccIn_of_char omega_mem isOrdinal_aleph1In (fun hi ↦ ?_) fun _ hα ↦
    h.up (isCountableIn_of_mem_aleph1In hα)).symm
  exact not_isCountableIn_aleph1In (h.down aleph1In_mem hi)

/-- The subsets of the natural numbers are unchanged. -/
theorem reals : powersetIn W ZFSet.omega.{u} = powersetIn V ZFSet.omega.{u} := by
  ext A
  rw [mem_powersetIn omega_mem, mem_powersetIn omega_mem]
  exact ⟨fun he ↦ ⟨h.old _ omega_mem _ he.1 he.2
    (isCountableIn_of_subset he.1 omega_mem he.2 isCountableIn_omega), he.2⟩,
    fun he ↦ ⟨h.sub he.1, he.2⟩⟩

/-- CH persists. -/
theorem ch (hCH : CHIn V) : CHIn W := by
  unfold CHIn
  rw [h.reals, h.aleph1]
  obtain ⟨e, he, hi⟩ := hCH
  exact ⟨_, h.sub he, hi⟩

/-- The two models have the same sequences into any old set. -/
theorem sequences (ha : A ∈ V) : funsIn W ZFSet.omega A = funsIn V ZFSet.omega A := by
  ext f
  rw [mem_funsIn omega_mem ha, mem_funsIn omega_mem (h.sub ha)]
  exact ⟨fun he ↦ ⟨h.func omega_mem isCountableIn_omega ha he.1 he.2, he.2⟩,
    fun he ↦ ⟨h.sub he.1, he.2⟩⟩

/-- The two models have the same sequences of natural numbers. -/
theorem omegaFuns : omegaFunsIn W = omegaFunsIn V := by
  ext f
  rw [mem_omegaFunsIn, mem_omegaFunsIn]
  exact ⟨fun he ↦ ⟨h.func omega_mem isCountableIn_omega omega_mem he.1 he.2, he.2⟩,
    fun he ↦ ⟨h.sub he.1, he.2⟩⟩

/-- The two models have the same binary sequences. -/
theorem cantorReals : cantorRealsIn W = cantorRealsIn V := by
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  ext f
  rw [mem_cantorRealsIn, mem_cantorRealsIn]
  exact ⟨fun he ↦ ⟨h.func omega_mem isCountableIn_omega h2 he.1 he.2, he.2⟩,
    fun he ↦ ⟨h.sub he.1, he.2⟩⟩

end FixedCounts

end TopologyByExample.Forcing.CaptureStart
