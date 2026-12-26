/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.PointNames

/-!
# Evaluating membership labels on point names

Positive information from the point and open names is read
together on a common extension.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises CoherentTree CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Reading

variable (D : Reading V) {M : CTM.{u}} (E : Reading M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The basic open with index i contains x on the given branch. -/
def InOpen (G : Set ZFSet.{u}) (x i : ZFSet.{u}) :=
  ∃ s ∈ G, ZFSet.pair s (ZFSet.pair i x) ∈ D.R

/-- Ground witnesses under a single node for membership of an evaluated name. -/
def Positive (y i t : ZFSet.{u}) := ∃ x ∈ D.X, ∃ s ∈ D.T, s ⊆ t ∧ ZFSet.pair s x ∈ y ∧
  ∃ r ∈ D.T, r ⊆ t ∧ ZFSet.pair r (ZFSet.pair i x) ∈ D.R

/-- The membership relation for point names. -/
def labels := ZFSet.sep (fun z ↦ ∃ t ∈ D.T, ∃ i ∈ D.I, ∃ y ∈ D.codes,
    z = ZFSet.pair t (ZFSet.pair i y) ∧ D.Positive y i t)
  (ZFSet.prod D.T (ZFSet.prod D.I D.codes))

/-- Read one entry of the table for point names. -/
theorem mem_labels (ht : t ∈ D.T) (hi : i ∈ D.I) (hy : y ∈ D.codes) :
    ZFSet.pair t (ZFSet.pair i y) ∈ D.labels ↔ D.Positive y i t := by
  constructor
  · intro h
    obtain ⟨-, _, _, _, _, _, _, he, hp⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact hp
  exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr
    ⟨hi, hy⟩⟩, _, ht, _, hi, _, hy, rfl, h⟩

/-- This relation is internal. -/
theorem labels_mem : D.labels ∈ V := by
  have ht := D.tree
  have hi := D.opens
  have hy := D.codes_mem
  have hx := D.points
  have hr := D.table
  exact sep_mem_of_definable (by unfold Positive; zfdef) (prod_mem ht (prod_mem hi hy))

/-- The chart for the space name. -/
def chart : Chart V where
  T := D.T
  Y := D.codes
  I := D.I
  R := D.labels
  tree := D.tree
  names := D.codes_mem
  opens := D.opens
  incidences := D.labels_mem
  souslin := D.souslin
  up := by
    intro t ht u hu htu i hi y hy h
    obtain ⟨x, hx, s, hs, hst, hsy, r, hr, hrt, hri⟩ := (D.mem_labels ht hi hy).mp h
    exact (D.mem_labels hu hi hy).mpr ⟨x, hx, s, hs, fun _ h ↦ htu (hst h), hsy,
      r, hr, fun _ h ↦ htu (hrt h), hri⟩

/-- Evaluation of membership labels agrees with membership after evaluation. -/
theorem member (hg : IsGeneric D.poset G) (hy : y ∈ D.codes)
    (hx : x ∈ D.X) (hv : Value G y x) (hi : i ∈ D.I) :
    D.chart.Member G y i ↔ D.InOpen G x i := by
  have hb := isBranch_of_isGeneric D.tree D.souslin hg
  constructor
  · rintro ⟨t, ht, hh⟩
    obtain ⟨z, _, s, hs, hst, hsz, r, hr, hrt, hri⟩ := (D.mem_labels (hg.subset ht) hi hy).mp hh
    obtain rfl := D.unique hg hy hv (x := x) (z := z) ⟨s, hb.down _ ht _ hs hst, hsz⟩
    exact ⟨r, hb.down _ ht _ hr hrt, hri⟩
  rintro ⟨r, hr, hri⟩
  obtain ⟨s, hs, hsy⟩ := hv
  obtain ⟨t, ht, hst, hrt⟩ : ∃ t ∈ G, s ⊆ t ∧ r ⊆ t := by
    rcases hb.chain s hs r hr with h | h
    · exact ⟨r, hr, h, fun _ h ↦ h⟩
    exact ⟨s, hs, fun _ h ↦ h, h⟩
  exact ⟨t, ht, (D.mem_labels (hg.subset ht) hi hy).mpr
    ⟨x, hx, s, hg.subset hs, hst, hsy, r, hg.subset hr, hrt, hri⟩⟩

end Reading

end TopologyByExample.Forcing.LevelSelection
