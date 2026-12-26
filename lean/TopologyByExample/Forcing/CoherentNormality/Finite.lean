/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Internal
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Finite sets in transitive models

A member of a transitive model injects into a natural number in the model if and only if it is
finite.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A member of a transitive model injects into a natural number in the model if and only if it is
finite. -/
theorem smallIn_iff {H : ZFSet.{u}} (hH : H ∈ M) :
    SmallIn M ZFSet.omega H ↔ Set.Finite {x | x ∈ H} := by
  constructor
  · rintro ⟨n, hn, f, -, hf⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine Set.Finite.of_finite_image (((Set.finite_lt_nat n).image zfNat.{u}).subset ?_)
      (f := apply f) fun x hx y hy hxy ↦ hf.apply_inj hx hy hxy
    rintro _ ⟨x, hx, rfl⟩
    have hy := apply_mem_codomain hf.1 hx
    obtain ⟨k, hk⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hy)
    exact ⟨k, zfNat_mem_iff.mp (hk ▸ hy), hk.symm⟩
  · intro h
    obtain ⟨n, hb⟩ := CohenSymmetry.finite_in hH h
    obtain ⟨f, hf, hi, -⟩ := hasBijectionIn_symm (trans omega_mem (zfNat_mem_omega n)) hH hb
    exact ⟨_, zfNat_mem_omega n, f, hf, hi⟩

end TopologyByExample.Forcing.CoherentNormality
