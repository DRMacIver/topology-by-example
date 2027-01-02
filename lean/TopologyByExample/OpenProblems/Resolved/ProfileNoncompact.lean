/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.AlmostDisjointMotion.Spaces

/-!
# Noncompact spaces with a countable periodic group of homeomorphisms

Four almost disjoint motion spaces whose homeomorphisms are the elements of a countable group. The
group is constructed from one point or from two points; in the second case it contains an involution
without fixed points.
Either all subsets of the reserved set are closed or a free ultrafilter decides which ones are.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

Reorganised as a thin adapter to the library by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.Motion

open TopologyByExample.AlmostDisjointMotion MotionSpace

namespace Reserve

open HomeomorphismProfiles

/-- **TBE-OP-6366.** Making all subsets of the reserved set closed gives a noncompact
example whose periodic homeomorphisms form a topological group. -/
public theorem op6366 : HomeomorphismProfile00101111101111001001000 :=
  ⟨MotionSpace false false .all, inferInstance, inferInstance, inferInstance,
    not_compactSpace ReserveFilter.noConfusion, not_t2Space, inferInstance,
    countableHomeomorphismGroup rfl, compactOpenHomeoGroup ReserveFilter.noConfusion,
    homeomorphismFixedPointProperty rfl, inferInstance, not_countableDenseHomogeneousSpace⟩

assert_standard_axioms op6366

/-- **TBE-OP-6360.** Using a free ultrafilter makes inversion discontinuous while
preserving strong local homogeneity and the same homeomorphism group. -/
public theorem op6360 : HomeomorphismProfile00101011101111001001000 :=
  ⟨MotionSpace false false .ultrafilter, inferInstance, inferInstance, inferInstance,
    not_compactSpace ReserveFilter.noConfusion, not_t2Space, inferInstance,
    countableHomeomorphismGroup rfl, not_compactOpenHomeoGroup rfl,
    homeomorphismFixedPointProperty rfl, inferInstance, not_countableDenseHomogeneousSpace⟩

assert_standard_axioms op6360

/-- **TBE-OP-6363.** The transposition of the initial stage gives a fixed-point-free
homeomorphism, with the group operations continuous. -/
public theorem op6363 : HomeomorphismProfile00101111101101001001000 :=
  ⟨MotionSpace true false .all, inferInstance, inferInstance, inferInstance,
    not_compactSpace ReserveFilter.noConfusion, not_t2Space, inferInstance,
    countableHomeomorphismGroup rfl, compactOpenHomeoGroup ReserveFilter.noConfusion,
    not_homeomorphismFixedPointProperty rfl, inferInstance, not_countableDenseHomogeneousSpace⟩

assert_standard_axioms op6363

/-- **TBE-OP-6357.** The same free permutation works when the choice of filter makes
inversion discontinuous. -/
public theorem op6357 : HomeomorphismProfile00101011101101001001000 :=
  ⟨MotionSpace true false .ultrafilter, inferInstance, inferInstance, inferInstance,
    not_compactSpace ReserveFilter.noConfusion, not_t2Space, inferInstance,
    countableHomeomorphismGroup rfl, not_compactOpenHomeoGroup rfl,
    not_homeomorphismFixedPointProperty rfl, inferInstance, not_countableDenseHomogeneousSpace⟩

assert_standard_axioms op6357

end Reserve

end TopologyByExample.OpenProblems.Resolved.Motion
