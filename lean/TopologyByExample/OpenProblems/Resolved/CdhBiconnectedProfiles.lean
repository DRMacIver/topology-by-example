/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PolishProfiles
import TopologyByExample.Theorems.CdhPairs
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Bihomogeneity in ten biconnected Polish profiles

A cut point of a biconnected space would give a dispersion point. With all punctures
connected, the point stabiliser theorem for separable CDH spaces lets us interchange
any two points. This rules out both fixed point alternatives in all five dimension classes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CdhBiconnectedProfiles

open PolishProfiles

private theorem swap {X : Type} [TopologicalSpace X] [SeparableSpace X]
    [BiconnectedSpace X] [CountableDenseHomogeneousSpace X] (hd : ¬HasDispersionPoint X) :
    BihomogeneousSpace X := by
  have : StronglyTwoHomogeneousSpace X :=
    PolishSpaces.connected_separable_cdh_stronglyTwoHomogeneous fun h ↦ by
      have : HasCutPoint X := CutPointSpace.hasCutPoint
      exact hd BiconnectedSpace.hasDispersionPoint_of_hasCutPoint
  exact HomeoGroups.stronglyTwoHomogeneous_bihomogeneous

/-- TBE-OP-6492 requires a pair that cannot be interchanged. -/
public theorem op6492 : ¬PolishProfile1001010000011000001010100000000 := by
  rintro ⟨X, t, _, hs, _, hb, hd, _, _, _, _, hn, hcdh, _⟩
  exact hn (swap hd)

/-- TBE-OP-6493 requires a pair that cannot be interchanged. -/
public theorem op6493 : ¬PolishProfile1001010000011000001010100000001 := by
  rintro ⟨X, t, _, hs, _, hb, hd, _, _, _, _, hn, hcdh, _⟩
  exact hn (swap hd)

/-- TBE-OP-6494 requires a pair that cannot be interchanged. -/
public theorem op6494 : ¬PolishProfile1001010000011000001010100000011 := by
  rintro ⟨X, t, _, hs, _, hb, hd, _, _, _, _, hn, hcdh, _⟩
  exact hn (swap hd)

/-- TBE-OP-6495 requires a pair that cannot be interchanged. -/
public theorem op6495 : ¬PolishProfile1001010000011000001010100000111 := by
  rintro ⟨X, t, _, hs, _, hb, hd, _, _, _, _, hn, hcdh, _⟩
  exact hn (swap hd)

/-- TBE-OP-6496 requires a pair that cannot be interchanged. -/
public theorem op6496 : ¬PolishProfile1001010000011000001010100001111 := by
  rintro ⟨X, t, _, hs, _, hb, hd, _, _, _, _, hn, hcdh, _⟩
  exact hn (swap hd)

/-- TBE-OP-6532 requires a pair that cannot be interchanged. -/
public theorem op6532 : ¬PolishProfile1001010000011010001010100000000 := by
  rintro ⟨X, t, _, hs, _, hb, hd, _, _, _, _, hn, hcdh, _⟩
  exact hn (swap hd)

/-- TBE-OP-6533 requires a pair that cannot be interchanged. -/
public theorem op6533 : ¬PolishProfile1001010000011010001010100000001 := by
  rintro ⟨X, t, _, hs, _, hb, hd, _, _, _, _, hn, hcdh, _⟩
  exact hn (swap hd)

/-- TBE-OP-6534 requires a pair that cannot be interchanged. -/
public theorem op6534 : ¬PolishProfile1001010000011010001010100000011 := by
  rintro ⟨X, t, _, hs, _, hb, hd, _, _, _, _, hn, hcdh, _⟩
  exact hn (swap hd)

/-- TBE-OP-6535 requires a pair that cannot be interchanged. -/
public theorem op6535 : ¬PolishProfile1001010000011010001010100000111 := by
  rintro ⟨X, t, _, hs, _, hb, hd, _, _, _, _, hn, hcdh, _⟩
  exact hn (swap hd)

/-- TBE-OP-6536 requires a pair that cannot be interchanged. -/
public theorem op6536 : ¬PolishProfile1001010000011010001010100001111 := by
  rintro ⟨X, t, _, hs, _, hb, hd, _, _, _, _, hn, hcdh, _⟩
  exact hn (swap hd)

end TopologyByExample.OpenProblems.Solutions.CdhBiconnectedProfiles
