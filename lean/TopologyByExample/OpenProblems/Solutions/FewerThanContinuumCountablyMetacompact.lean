/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.ClubFan
public import TopologyByExample.Spaces.StationaryStaircase
public import TopologyByExample.Theorems.CountableT1Metacompact
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.SeparationVariants

/-!
# Small spaces that are not countably metacompact: eleven catalogue rows equivalent to `¬ CH`

Each of TBE-OP-8263, 8264, 8413, 8478, 8479, 8480, 8486, 8487, 9171, 9741 and 9678 asks for a
space with fewer than continuum many points that satisfies a separation-type property implying
T₁ and is not countably metacompact. Each is equivalent to the negation of the continuum
hypothesis.

Under the continuum hypothesis such a space is countable, and a countable T₁ space is countably
metacompact. If the continuum hypothesis fails there are two witnesses with `ℵ₁ < 𝔠` points: the
stationary staircase, which is totally separated, and the club fan with countably many apexes,
which is a T₁ P-space. Neither is countably metacompact.

Each equivalence is proved in Lean with both directions, and the independence certificate is
transported along it from the library's certificate for the continuum hypothesis.

The arguments are standard; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined Cardinal

/-- TBE-OP-8263 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is totally separated and not countably metacompact. -/
theorem iff8263 :
    Curated100Frontier8263 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8263, transported from the certificate for the continuum
hypothesis. -/
def independent8263 : Forcing.IndependentOfZFC Curated100Frontier8263 :=
  Forcing.chIndependentOfZFC.neg.congr iff8263.symm

/-- TBE-OP-8264 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that has unique sequential limits and is not countably
metacompact. -/
theorem iff8264 :
    Curated100Frontier8264 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan ℕ, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8264, transported from the certificate for the continuum
hypothesis. -/
def independent8264 : Forcing.IndependentOfZFC Curated100Frontier8264 :=
  Forcing.chIndependentOfZFC.neg.congr iff8264.symm

/-- TBE-OP-8413 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is T₁ and not countably metacompact. -/
theorem iff8413 :
    Curated100Frontier8413 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan ℕ, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8413, transported from the certificate for the continuum
hypothesis. -/
def independent8413 : Forcing.IndependentOfZFC Curated100Frontier8413 :=
  Forcing.chIndependentOfZFC.neg.congr iff8413.symm

/-- TBE-OP-8478 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is KC and not countably metacompact. -/
theorem iff8478 :
    Curated100Frontier8478 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := uniqueSequentialLimitsSpace_of_kcSpace (X := X)
    have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan ℕ, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8478, transported from the certificate for the continuum
hypothesis. -/
def independent8478 : Forcing.IndependentOfZFC Curated100Frontier8478 :=
  Forcing.chIndependentOfZFC.neg.congr iff8478.symm

/-- TBE-OP-8479 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is functionally Hausdorff and not countably metacompact. -/
theorem iff8479 :
    Curated100Frontier8479 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8479, transported from the certificate for the continuum
hypothesis. -/
def independent8479 : Forcing.IndependentOfZFC Curated100Frontier8479 :=
  Forcing.chIndependentOfZFC.neg.congr iff8479.symm

/-- TBE-OP-8480 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that has KC square and is not countably metacompact. -/
theorem iff8480 :
    Curated100Frontier8480 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := kcSpace_of_kcSquare (X := X)
    have := uniqueSequentialLimitsSpace_of_kcSpace (X := X)
    have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8480, transported from the certificate for the continuum
hypothesis. -/
def independent8480 : Forcing.IndependentOfZFC Curated100Frontier8480 :=
  Forcing.chIndependentOfZFC.neg.congr iff8480.symm

/-- TBE-OP-8486 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is Hausdorff and not countably metacompact. -/
theorem iff8486 :
    Curated100Frontier8486 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8486, transported from the certificate for the continuum
hypothesis. -/
def independent8486 : Forcing.IndependentOfZFC Curated100Frontier8486 :=
  Forcing.chIndependentOfZFC.neg.congr iff8486.symm

/-- TBE-OP-8487 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is Urysohn and not countably metacompact. -/
theorem iff8487 :
    Curated100Frontier8487 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8487, transported from the certificate for the continuum
hypothesis. -/
def independent8487 : Forcing.IndependentOfZFC Curated100Frontier8487 :=
  Forcing.chIndependentOfZFC.neg.congr iff8487.symm

/-- TBE-OP-9171 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is totally path disconnected and not countably metacompact. -/
theorem iff9171 :
    Curated100Frontier9171 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := TotallyPathDisconnectedSpace.t1Space
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-9171, transported from the certificate for the continuum
hypothesis. -/
def independent9171 : Forcing.IndependentOfZFC Curated100Frontier9171 :=
  Forcing.chIndependentOfZFC.neg.congr iff9171.symm

/-- TBE-OP-9741 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is totally disconnected and not countably metacompact. -/
theorem iff9741 :
    Curated100Frontier9741 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-9741, transported from the certificate for the continuum
hypothesis. -/
def independent9741 : Forcing.IndependentOfZFC Curated100Frontier9741 :=
  Forcing.chIndependentOfZFC.neg.congr iff9741.symm

/-- TBE-OP-9678 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is sequentially discrete and not countably metacompact. -/
theorem iff9678 :
    Curated100Frontier9678 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan ℕ, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-9678, transported from the certificate for the continuum
hypothesis. -/
def independent9678 : Forcing.IndependentOfZFC Curated100Frontier9678 :=
  Forcing.chIndependentOfZFC.neg.congr iff9678.symm

end TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact
