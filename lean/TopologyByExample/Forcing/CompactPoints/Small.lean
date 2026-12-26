/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Hereditary
public import TopologyByExample.Forcing.CompactPoints.Poset

/-!
# The conditions are small

Under the continuum hypothesis each condition of the poset for a sequence of closed sets of points
is hereditarily of size at most `ℵ₁`. The set of all conditions is not.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open FarRelationRows TransitiveModel TreePoset PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I : ZFSet.{u}}

private theorem regular_aleph2 : IsRegularCardinalIn V (aleph2In V) :=
  (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In).1

/-- Under the continuum hypothesis the set of all sets of natural numbers is small. -/
theorem reals_small (hCH : CHIn V) : reals V ∈ PartitionForcing.Small V :=
  small_of_subset reals_mem (fun _ h ↦ subset_mem_heredCardLtIn_of_mem aleph2In_mem
    regular_aleph2.1 (mem_reals.mp h).1 omega_small (mem_reals.mp h).2) hCH

/-- **Each condition is hereditarily of size at most `ℵ₁`.** -/
theorem PointSetting.conds_subset_small (S : PointSetting V R k I) (hCH : CHIn V)
    (hR : R ⊆ ZFSet.prod (reals V) (reals V)) : conds V R k I ⊆ PartitionForcing.Small V := by
  have h1 := aleph1In_mem (M := V)
  have h2 := aleph2In_mem (M := V)
  have hr := regular_aleph2 (V := V)
  have hω : ZFSet.omega ∈ aleph2In V :=
    hr.1.1.isTransitive.mem_trans omega_mem_aleph1In aleph1In_mem_aleph2In
  have hs := reals_small hCH
  have h1s : aleph1In V ∈ PartitionForcing.Small V :=
    aleph1In_mem_heredCardLtIn h2 hr.1 aleph1In_mem_aleph2In
  have hprod {a b : ZFSet.{u}} (ha : a ∈ PartitionForcing.Small V)
      (hb : b ∈ PartitionForcing.Small V) : ZFSet.prod a b ∈ PartitionForcing.Small V :=
    prod_mem_heredCardLtIn h2 hr hω ha hb
  have hsub {a b : ZFSet.{u}} (ha : a ∈ V) (hb : b ∈ PartitionForcing.Small V) (h : a ⊆ b) :
      a ∈ PartitionForcing.Small V :=
    subset_mem_heredCardLtIn_of_mem h2 hr.1 ha hb h
  have hc {a : ZFSet.{u}} (ha : a ∈ V) (hc : IsCountableIn V a) :
      HasInjectionIn V a (aleph1In V) :=
    hasInjectionIn_trans ha omega_mem h1 hc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  intro p hp
  obtain ⟨hsu, hβ, hΦ, -⟩ := mem_conds hp
  obtain ⟨h3, h4, h5⟩ := (mem_ctbl h1).mp hsu
  obtain ⟨h6, h7, h8⟩ := (mem_ctbl S.proms_mem).mp hΦ
  rw [eq_mk hp]
  refine small_pair (small_pair (hsub h3 h1s h4) (small_pair (small_trans h1s hβ)
    (small_of_subset h6 (fun f hf ↦ ?_) (hc h6 h8)))) (small_pair (small_pair
      (hsub S.rel_mem (hprod hs hs) hR) (hsub S.filt_mem (hprod h1s hs) S.filt_sub))
      (small_pair (hsub S.seq_mem (hprod h1s h1s) S.seq_sub) hs))
  obtain ⟨hf, hfs, -⟩ := mem_proms.mp (h7 hf)
  exact hsub hf (hprod h1s hs) hfs

end TopologyByExample.Forcing.CompactPoints
