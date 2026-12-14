/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.Submetrizable

/-!
# Small functionally Hausdorff spaces are totally separated: nine catalogue rows

A functionally Hausdorff space with fewer than continuum many points is totally separated, hence
totally disconnected and totally path disconnected, and a Hausdorff space with fewer than
continuum many points is totally path disconnected. This refutes

* TBE-OP-8620, TBE-OP-8949, TBE-OP-8473 (fewer than continuum many points, functionally
  Hausdorff, not totally separated / totally disconnected / totally path disconnected);
* TBE-OP-9185, TBE-OP-8670 (countable, functionally Hausdorff, not totally separated / totally
  disconnected);
* TBE-OP-9607, TBE-OP-10074, TBE-OP-9233 (fewer than continuum many points, submetrizable, not
  totally separated / totally disconnected / totally path disconnected);
* TBE-OP-8680 (fewer than continuum many points, Urysohn, not totally path disconnected).

The arguments are standard counting arguments; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-8620 fails: a functionally Hausdorff space with fewer than continuum many points is
totally separated. -/
theorem disproved8620 : ¬ Curated100Frontier8620 := by
  rintro ⟨X, _, hlt, _, hn⟩
  exact hn (totallySeparatedSpace_of_mk_lt_continuum hlt)

/-- TBE-OP-8949 fails: a functionally Hausdorff space with fewer than continuum many points is
totally disconnected. -/
theorem disproved8949 : ¬ Curated100Frontier8949 := by
  rintro ⟨X, _, hlt, _, hn⟩
  have := totallySeparatedSpace_of_mk_lt_continuum hlt
  exact hn inferInstance

/-- TBE-OP-8473 fails: a functionally Hausdorff space with fewer than continuum many points is
totally path disconnected. -/
theorem disproved8473 : ¬ Curated100Frontier8473 := by
  rintro ⟨X, _, hlt, _, hn⟩
  have := totallySeparatedSpace_of_mk_lt_continuum hlt
  exact hn inferInstance

/-- TBE-OP-8670 fails: a countable functionally Hausdorff space is totally disconnected. -/
theorem disproved8670 : ¬ Curated100Frontier8670 := by
  rintro ⟨X, _, _, _, hn⟩
  have : TotallySeparatedSpace X := totallySeparatedSpace_of_countable
  exact hn inferInstance

/-- TBE-OP-9185 fails: a countable functionally Hausdorff space is totally separated. -/
theorem disproved9185 : ¬ Curated100Frontier9185 := by
  rintro ⟨X, _, _, _, hn⟩
  exact hn totallySeparatedSpace_of_countable

/-- TBE-OP-9607 fails: a submetrizable space with fewer than continuum many points is totally
separated. -/
theorem disproved9607 : ¬ Curated100Frontier9607 := by
  rintro ⟨X, _, hlt, _, hn⟩
  exact hn (totallySeparatedSpace_of_mk_lt_continuum hlt)

/-- TBE-OP-10074 fails: a submetrizable space with fewer than continuum many points is totally
disconnected. -/
theorem disproved10074 : ¬ Curated100Frontier10074 := by
  rintro ⟨X, _, hlt, _, hn⟩
  have := totallySeparatedSpace_of_mk_lt_continuum hlt
  exact hn inferInstance

/-- TBE-OP-9233 fails: a submetrizable space with fewer than continuum many points is totally
path disconnected. -/
theorem disproved9233 : ¬ Curated100Frontier9233 := by
  rintro ⟨X, _, hlt, _, hn⟩
  have := totallySeparatedSpace_of_mk_lt_continuum hlt
  exact hn inferInstance

/-- TBE-OP-8680 fails: a Urysohn space with fewer than continuum many points is totally path
disconnected. -/
theorem disproved8680 : ¬ Curated100Frontier8680 := by
  rintro ⟨X, _, hlt, _, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_mk_lt_continuum hlt)

end TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected
