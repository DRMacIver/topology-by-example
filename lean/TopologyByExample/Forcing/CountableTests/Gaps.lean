/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTests.Fill
public import TopologyByExample.Forcing.CountableTests.Targets
public import TopologyByExample.Forcing.CountableTests.Array

/-!
# Gaps in every nonempty target set

Root compatibility is necessary for a pattern to occur at a twin.
Conversely it suffices for an occurrence together with any prescribed
gap above the positions mentioned in the pattern.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PropertyDCohen

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D F J R S a p q X : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A set of rows with gaps has a member. -/
theorem GapsAt.nonempty {B : ZFSet.{u}} (h : GapsAt ZFSet.omega X B) : B ≠ ∅ := by
  obtain ⟨_, _, hn⟩ := h
  obtain ⟨i, hi, _⟩ := hn _ (zfNat_mem_omega 0)
  exact fun he ↦ ZFSet.notMem_empty i (he ▸ hi)

/-- Every pattern whose root bits occur in the filter gives arbitrarily
long gaps starting above the pattern. -/
theorem gaps_of_root (h : Twins M D F J R S) (hG : IsGeneric (Add M) G)
    (hx : Records (aleph2In M) X G) (ha : a ∈ J) (hp : p ∈ (CohenSymmetry.Add M).P)
    (hq : q ∈ G) (hr : RootBits R p q) :
    GapsAt ZFSet.omega X (targets (aleph2In M) S J (genericSet (Add M) G) a p) := by
  have hκ : aleph2In M ∈ M := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨k, hk, hb⟩ := bound hκ hp
  refine ⟨k, hk, fun n hn ↦ ?_⟩
  have hc : Definable2 M (fun i r ↦ CopiesAt (aleph2In M) S a p i r) :=
    (copies_def hκ h.numbers (trans h.large.mem ha)).spec
      (trans (CohenSymmetry.Add M).P_mem hp)
  let Q (r : ZFSet.{u}) := ∃ i ∈ J, CopiesAt (aleph2In M) S a p i r ∧
    ∀ m ∈ n, m ∉ k → Bit r i m (zfNat 0)
  have hd : Definable1 M Q := DefinablePred.bex_const trans h.large.mem
    (hc.and (DefinablePred.ball_const trans (trans hw hn)
      ((DefinablePred.mem_const (trans hw hk) 0).not.imp
        ((bit_def 3 2 1 0).spec (trans hw (zfNat_mem_omega 0))))))
  obtain ⟨r, hr', ⟨i, hi, hcp, hz⟩, _⟩ := hG.meets_definable_denseBelow hq hd (by
    intro s hs hsq
    have hroot : RootBits R p s := fun x hxr m b h' ↦
      ((cohenPoset_le_iff hκ).mp hsq).2.2 (hr _ hxr _ _ h')
    obtain ⟨r, hr, hrs, i, hi, hc', hz⟩ := fill h ha hp hs hroot hb hn
    exact ⟨r, hr, hrs, i, hi, (copies_iff h ha hi hp).mpr hc', hz⟩)
  exact ⟨i, (mem_targets h hG ha hp).mpr ⟨hi, r, hr', (copies_iff h ha hi hp).mp hcp⟩,
    hx.gap hG (h.large.sub hi) hn hr' hz⟩

/-- A nonempty target set has gaps, since the witness to nonemptiness
provides all prescribed root bits. -/
theorem gaps_of_target (h : Twins M D F J R S) (hG : IsGeneric (Add M) G)
    (hx : Records (aleph2In M) X G) (ha : a ∈ J) (hp : p ∈ (CohenSymmetry.Add M).P)
    (hne : targets (aleph2In M) S J (genericSet (Add M) G) a p ≠ ∅) :
    GapsAt ZFSet.omega X (targets (aleph2In M) S J (genericSet (Add M) G) a p) := by
  obtain ⟨i, hi⟩ : ∃ i, i ∈ targets (aleph2In M) S J (genericSet (Add M) G) a p := by
    by_contra hn
    exact hne (ZFSet.ext fun i ↦ iff_of_false (fun hi ↦ hn ⟨i, hi⟩) (ZFSet.notMem_empty i))
  obtain ⟨hi, q, hq, hc⟩ := (mem_targets h hG ha hp).mp hi
  exact gaps_of_root h hG hx ha hp hq (fun x hxr ↦ hc x x (h.fixed _ ha _ hi x hxr))

end TopologyByExample.Forcing.PropertyDCohen
