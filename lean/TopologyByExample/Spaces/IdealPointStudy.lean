/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointRelabel
public import TopologyByExample.Spaces.IdealPointMad
public import TopologyByExample.Spaces.IdealPointTraces
public import TopologyByExample.Spaces.IdealPointRankedProperties
public import TopologyByExample.Spaces.IdealPointRankedFan
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Specializations of the ideal point construction

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

open Cardinal hiding univ

namespace System

variable {D : Type} (I : System D)

instance [Nonempty D] : Nontrivial I.Domain :=
  ⟨_, _, I.point_ne (Classical.arbitrary D)⟩

theorem continuum_domain [Infinite D] (h : #D = 𝔠) : #I.Domain = 𝔠 :=
  I.cardinality.trans h

theorem uncountable_of_continuum (h : #D = 𝔠) : Uncountable D := by
  constructor
  exact fun hc ↦ aleph0_lt_continuum.not_ge (h.symm.trans_le (mk_le_aleph0_iff.mpr hc))

namespace Relabel

variable {I}

theorem harmonic_finite (h : I.Relabel harmonic) : FanTightness .fin I.Domain :=
  FanTightness.of_isEmbedding h.homeo.some.isEmbedding harmonic_fan

theorem harmonic_single (h : I.Relabel harmonic) : ¬FanTightness .one I.Domain :=
  fun hf ↦ harmonic_not_strong (FanTightness.of_isEmbedding h.homeo.some.symm.isEmbedding hf)

theorem harmonic_rez (h : I.Relabel harmonic) : ReznichenkoSpace I.Domain :=
  ReznichenkoSpace.of_isEmbedding h.homeo.some.isEmbedding harmonic_reznichenko

theorem harmonic_no_network (h : I.Relabel harmonic) : ¬PytkeevSpace I.Domain :=
  fun hp ↦ harmonic_not_pytkeev (hp.of_embedding h.homeo.some.symm.isEmbedding)

theorem rational_network (h : I.Relabel rational) : PytkeevSpace I.Domain :=
  rational_pytkeev.of_embedding h.homeo.some.isEmbedding

theorem rational_no_fan (h : I.Relabel rational) : ¬FanTightness .fin I.Domain :=
  fun hf ↦ rational_not_fan (FanTightness.of_isEmbedding h.homeo.some.symm.isEmbedding hf)

theorem ranked_no_fan (h : I.Relabel Ranked.family) : ¬FanTightness .fin I.Domain :=
  fun hf ↦ Ranked.not_fan (FanTightness.of_isEmbedding h.homeo.some.symm.isEmbedding hf)

theorem ranked_tight (h : I.Relabel Ranked.family) : CountablyTightSpace I.Domain :=
  (Homeomorph.countablyTightSpace_iff h.homeo.some).mpr Ranked.tight

theorem ranked_sequence (h : I.Relabel Ranked.family) : ¬AnticompactSpace I.Domain :=
  fun ha ↦ Ranked.not_anticompact ((Homeomorph.anticompactSpace_iff h.homeo.some).mp ha)

theorem ranked_not_frechet (h : I.Relabel Ranked.family) : ¬FrechetUrysohnSpace I.Domain :=
  fun hf ↦ Ranked.not_frechet ((Homeomorph.frechetUrysohnSpace_iff h.homeo.some).mp hf)

end Relabel

end System

end TopologyByExample.IdealPoint
