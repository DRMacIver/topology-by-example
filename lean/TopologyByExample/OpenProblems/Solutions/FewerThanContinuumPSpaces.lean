/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.LocallyPathConnected
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.ClubFan
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.FewerThanContinuum

/-!
# P-spaces with fewer than continuum many points: eleven catalogue rows equivalent to `¬ CH`

Each of TBE-OP-7968, 8126, 9118, 9149, 9324, 9384, 9679, 9841, 9842, 9843 and 10566 asks for a
P-space with fewer than continuum many points that fails a local or countability property. Each
is equivalent to the negation of the continuum hypothesis.

Under the continuum hypothesis such a space is countable, and a countable P-space is
Alexandrov-discrete, hence first and second countable, locally compact, Fréchet–Urysohn, locally
path connected, core-compact, radial and σ-compact. If the continuum hypothesis fails, the club
fan with one apex is a P-space with `ℵ₁ < 𝔠` points that has none of these properties.

Each equivalence is proved in Lean with both directions, and the independence certificate is
transported along it from the library's certificate for the continuum hypothesis.

The arguments are standard; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined Cardinal

/-- TBE-OP-7968 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not first countable. -/
theorem iff7968 :
    Curated100Frontier7968 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_firstCountableTopology⟩

/-- Independence certificate for TBE-OP-7968, transported from the certificate for the continuum
hypothesis. -/
def independent7968 : Forcing.IndependentOfZFC Curated100Frontier7968 :=
  Forcing.chIndependentOfZFC.neg.congr iff7968.symm

/-- TBE-OP-8126 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not second countable. -/
theorem iff8126 :
    Curated100Frontier8126 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_secondCountableTopology⟩

/-- Independence certificate for TBE-OP-8126, transported from the certificate for the continuum
hypothesis. -/
def independent8126 : Forcing.IndependentOfZFC Curated100Frontier8126 :=
  Forcing.chIndependentOfZFC.neg.congr iff8126.symm

/-- TBE-OP-9118 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not radial. -/
theorem iff9118 :
    Curated100Frontier9118 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn CompactHausdorff.frechetUrysohn_radial
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_radialSpace⟩

/-- Independence certificate for TBE-OP-9118, transported from the certificate for the continuum
hypothesis. -/
def independent9118 : Forcing.IndependentOfZFC Curated100Frontier9118 :=
  Forcing.chIndependentOfZFC.neg.congr iff9118.symm

/-- TBE-OP-9149 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not locally compact. -/
theorem iff9149 :
    Curated100Frontier9149 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_locallyCompactSpace⟩

/-- Independence certificate for TBE-OP-9149, transported from the certificate for the continuum
hypothesis. -/
def independent9149 : Forcing.IndependentOfZFC Curated100Frontier9149 :=
  Forcing.chIndependentOfZFC.neg.congr iff9149.symm

/-- TBE-OP-9324 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not weakly locally compact. -/
theorem iff9324 :
    Curated100Frontier9324 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_weaklyLocallyCompactSpace⟩

/-- Independence certificate for TBE-OP-9324, transported from the certificate for the continuum
hypothesis. -/
def independent9324 : Forcing.IndependentOfZFC Curated100Frontier9324 :=
  Forcing.chIndependentOfZFC.neg.congr iff9324.symm

/-- TBE-OP-9384 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not Fréchet–Urysohn. -/
theorem iff9384 :
    Curated100Frontier9384 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_frechetUrysohnSpace⟩

/-- Independence certificate for TBE-OP-9384, transported from the certificate for the continuum
hypothesis. -/
def independent9384 : Forcing.IndependentOfZFC Curated100Frontier9384 :=
  Forcing.chIndependentOfZFC.neg.congr iff9384.symm

/-- TBE-OP-9679 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not locally path connected. -/
theorem iff9679 :
    Curated100Frontier9679 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_locallyPathConnectedSpace⟩

/-- Independence certificate for TBE-OP-9679, transported from the certificate for the continuum
hypothesis. -/
def independent9679 : Forcing.IndependentOfZFC Curated100Frontier9679 :=
  Forcing.chIndependentOfZFC.neg.congr iff9679.symm

/-- TBE-OP-9841 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not sequential. -/
theorem iff9841 :
    Curated100Frontier9841 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_sequentialSpace⟩

/-- Independence certificate for TBE-OP-9841, transported from the certificate for the continuum
hypothesis. -/
def independent9841 : Forcing.IndependentOfZFC Curated100Frontier9841 :=
  Forcing.chIndependentOfZFC.neg.congr iff9841.symm

/-- TBE-OP-9842 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not core-compact. -/
theorem iff9842 :
    Curated100Frontier9842 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn coreCompactSpace_of_locallyCompactSpace
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_coreCompactSpace⟩

/-- Independence certificate for TBE-OP-9842, transported from the certificate for the continuum
hypothesis. -/
def independent9842 : Forcing.IndependentOfZFC Curated100Frontier9842 :=
  Forcing.chIndependentOfZFC.neg.congr iff9842.symm

/-- TBE-OP-9843 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not locally connected. -/
theorem iff9843 :
    Curated100Frontier9843 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_locallyConnectedSpace⟩

/-- Independence certificate for TBE-OP-9843, transported from the certificate for the continuum
hypothesis. -/
def independent9843 : Forcing.IndependentOfZFC Curated100Frontier9843 :=
  Forcing.chIndependentOfZFC.neg.congr iff9843.symm

/-- TBE-OP-10566 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not σ-locally compact, which the catalogue states as
not both σ-compact and weakly locally compact. -/
theorem iff10566 :
    Curated100Frontier10566 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn ⟨sigmaCompactSpace_of_countable, inferInstance⟩
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      fun h ↦ ClubFan.not_weaklyLocallyCompactSpace h.2⟩

/-- Independence certificate for TBE-OP-10566, transported from the certificate for the continuum
hypothesis. -/
def independent10566 : Forcing.IndependentOfZFC Curated100Frontier10566 :=
  Forcing.chIndependentOfZFC.neg.congr iff10566.symm

end TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces
