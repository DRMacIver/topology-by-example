/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Model

/-!
# Exactly the pairs over a seam point are identified

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

theorem pair_ext {p q : Pair} (hb : base p = base q) (hx : point p = point q) :
    p = q := Subtype.ext (Prod.ext hb hx)

theorem eq_height {p q : Pair} (hb : base p = base q) (hne : charAt 0 (base p) ≠ 1) :
    ht p = ht q := by
  rw [compatible] at hne
  exact angle_unique hne (by rw [← compatible, ← compatible, hb])

theorem identify {p q : Pair} (hb : base p = base q) (hs : charAt 0 (base p) = 1) :
    collapse p = collapse q := by
  have hs' : charAt 0 (base q) = 1 := hb ▸ hs
  refine Subtype.ext (Prod.ext hb (funext fun n ↦ ?_))
  change scale (ht p) * _ = scale (ht q) * _
  rw [(scale_eq p).mpr hs, (scale_eq q).mpr hs', zero_mul, zero_mul]

theorem unique_pair {p q : Pair} (he : collapse p = collapse q)
    (hne : charAt 0 (base p) ≠ 1) : p = q := by
  have hb : base p = base q := congrArg proj he
  refine pair_ext hb (ArcFibres.ext_tail (Eventually.of_forall fun n ↦ ?_))
  have h := congrArg (fun x : Space ↦ x.val.2 n) he
  change scale (ht p) * (ArcFibres.coord n (point p)).val =
    scale (ht q) * (ArcFibres.coord n (point q)).val at h
  rw [← eq_height hb hne] at h
  exact Subtype.ext (mul_left_cancel₀ (mt (scale_eq p).mp hne) h)

theorem quotient_collapse : IsQuotientMap collapse :=
  continuous_collapse.isClosedMap.isQuotientMap continuous_collapse collapse_onto

theorem descend {Y : Type*} [TopologicalSpace Y] (f : Pair → Y) (hf : Continuous f)
    (hs : ∀ p q, base p = base q → charAt 0 (base p) = 1 → f p = f q) :
    ∃ g : C(Space, Y), ∀ p, g (collapse p) = f p := by
  obtain ⟨r, hr⟩ := collapse_onto.hasRightInverse
  have hg (p) : (f ∘ r) (collapse p) = f p := by
    have he := hr (collapse p)
    by_cases h : charAt 0 (base p) = 1
    · exact (hs p _ (congrArg proj he.symm) h).symm
    · exact congrArg f (unique_pair he.symm h).symm
  refine ⟨⟨f ∘ r, quotient_collapse.continuous_iff.mpr ?_⟩, hg⟩
  rw [show (f ∘ r) ∘ collapse = f from funext hg]
  exact hf

end TopologyByExample.HalfSolenoid
