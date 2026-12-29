/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Profiles from the size and covering number of the meagre ideal

The witnesses below match the patterns in `Universe.Pattern`. In particular, in the presence
of a large covering number, it suffices to give the bounding and splitting numbers if either
is large. Only when both are small is a separate uniformity calculation needed.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.InvariantValues

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s b n : Bool}

/-- Large covering number settles domination, Borel's conjecture and compact partition. -/
theorem of_large_covering (hs : s ↔ SplittingNumberEqAleph1In N)
    (hb : b ↔ ¬ BoundingNumberEqAleph1In N) (hc : ¬ MeagreCoveringEqAleph1In N)
    (hn : n ↔ ¬ MeagreUniformityEqAleph1In N) : InvariantValues N s b true true n false false :=
  .of_large hs hb (iff_of_true rfl hc) hn
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hc)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hc)

private theorem of_large_bounding (hs : s ↔ SplittingNumberEqAleph1In N)
    (hb : ¬ BoundingNumberEqAleph1In N) (hc : ¬ MeagreCoveringEqAleph1In N) :
    InvariantValues N s true true true true false false :=
  .of_large_covering hs (iff_of_true rfl hb) hc
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))

/-- A small splitting family with large bounding and covering numbers. -/
theorem of_hechler (hs : SplittingNumberEqAleph1In N) (hb : ¬ BoundingNumberEqAleph1In N)
    (hc : ¬ MeagreCoveringEqAleph1In N) :
    InvariantValues N true true true true true false false :=
  of_large_bounding (iff_of_true rfl hs) hb hc

/-- Large splitting, bounding and covering numbers make all five invariants large. -/
theorem of_allLarge (hs : ¬ SplittingNumberEqAleph1In N) (hb : ¬ BoundingNumberEqAleph1In N)
    (hc : ¬ MeagreCoveringEqAleph1In N) :
    InvariantValues N false true true true true false false :=
  of_large_bounding (iff_of_false Bool.false_ne_true hs) hb hc

/-- The two characteristics of category determine the profile when `non(ℳ) < cov(ℳ)`
and the former is `ℵ₁`. -/
theorem of_small_uniformity (hn : MeagreUniformityEqAleph1In N)
    (hc : ¬ MeagreCoveringEqAleph1In N) :
    InvariantValues N true false true true false false false :=
  .of_large_covering
    (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
    (iff_of_false Bool.false_ne_true (not_not_intro
      (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn))) hc
    (iff_of_false Bool.false_ne_true (not_not_intro hn))

/-- Small splitting and bounding numbers with both characteristics of category large. -/
theorem of_iteratedRandom (hs : SplittingNumberEqAleph1In N) (hb : BoundingNumberEqAleph1In N)
    (hc : ¬ MeagreCoveringEqAleph1In N) (hn : ¬ MeagreUniformityEqAleph1In N) :
    InvariantValues N true false true true true false false :=
  .of_large_covering (iff_of_true rfl hs) (iff_of_false Bool.false_ne_true (not_not_intro hb))
    hc (iff_of_true rfl hn)

/-- The invariants of a model with `𝔟 = ℵ₁ < 𝔰`. -/
theorem of_bounding {c : Bool}
    (hs : ¬ SplittingNumberEqAleph1In N) (hb : BoundingNumberEqAleph1In N)
    (hc : c ↔ ¬ MeagreCoveringEqAleph1In N) :
    InvariantValues N false false true c true false false :=
  .of_large (iff_of_false Bool.false_ne_true hs)
    (iff_of_false Bool.false_ne_true (not_not_intro hb)) hc
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))
    (mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs)
    (not_borelIn_of_boundingNumberEqAleph1In hb)

/-- Large splitting and covering numbers with a small unbounded family. -/
theorem of_canjar (hs : ¬ SplittingNumberEqAleph1In N) (hb : BoundingNumberEqAleph1In N)
    (hc : ¬ MeagreCoveringEqAleph1In N) :
    InvariantValues N false false true true true false false :=
  .of_bounding hs hb (iff_of_true rfl hc)

end TopologyByExample.Forcing.InvariantValues
