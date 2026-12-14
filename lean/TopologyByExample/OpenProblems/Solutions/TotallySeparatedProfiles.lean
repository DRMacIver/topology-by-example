/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.Theorems.TotallySeparatedInversion

/-!
# Disconnected strongly 2-homogeneous spaces with continuous group operations

The action separates every pair of points by a clopen set. Continuity of the group
operations forces local compactness, which then gives strong local homogeneity
(`HomeoGroups.slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected`).

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles

open HomeoGroups HomeomorphismProfiles

/-- TBE-OP-6312. The compact-open group and action force strong local homogeneity. -/
theorem op6312 : ¬ HomeomorphismProfile00001111101100001100000 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6313. The compact-open group and action force strong local homogeneity. -/
theorem op6313 : ¬ HomeomorphismProfile00001111101100001100100 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6316. The compact-open group and action force strong local homogeneity. -/
theorem op6316 : ¬ HomeomorphismProfile00001111101100011100000 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6317. The compact-open group and action force strong local homogeneity. -/
theorem op6317 : ¬ HomeomorphismProfile00001111101100011100100 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6321. The compact-open group and action force strong local homogeneity. -/
theorem op6321 : ¬ HomeomorphismProfile00001111101100101100000 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6322. The compact-open group and action force strong local homogeneity. -/
theorem op6322 : ¬ HomeomorphismProfile00001111101100101100100 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6325. The compact-open group and action force strong local homogeneity. -/
theorem op6325 : ¬ HomeomorphismProfile00001111101100111100000 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6326. The compact-open group and action force strong local homogeneity. -/
theorem op6326 : ¬ HomeomorphismProfile00001111101100111100100 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6340. The compact-open group and action force strong local homogeneity. -/
theorem op6340 : ¬ HomeomorphismProfile00001111101110001100000 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6341. The compact-open group and action force strong local homogeneity. -/
theorem op6341 : ¬ HomeomorphismProfile00001111101110001100100 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6345. The compact-open group and action force strong local homogeneity. -/
theorem op6345 : ¬ HomeomorphismProfile00001111101110101100000 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

/-- TBE-OP-6346. The compact-open group and action force strong local homogeneity. -/
theorem op6346 : ¬ HomeomorphismProfile00001111101110101100100 := by
  rintro ⟨X, _, htwo, _, _, _, hd, _, _, hc, _, hn, _⟩
  exact hn (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd)

end TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles
