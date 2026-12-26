/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Steps
public import TopologyByExample.Forcing.HechlerIteration.Poset
public import TopologyByExample.Forcing.HittingRows.AvoidRows
public import TopologyByExample.Forcing.HitSystems.StemPosets

/-!
# Hechler forcing and avoiding posets keep systems which are hit by single points

Hechler forcing and the posets of finite sequences which avoid small sets are posets with stems. So
generic extensions by them keep the dense systems of neighbourhoods on `ω₁` which are hit by single
points. Here a set of natural numbers is small if each of its infinite subsets has infinite
intersection with a member of a given family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit IndependentSplitting

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {T B S e : ZFSet.{u}}

/-- Generic extensions by a ccc poset with stems keep systems which are hit by single points. -/
theorem isHitIn_of_isStemCopy {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {F : ZFSet.{u}} (hC : IsStemCopy M.carrier L F Q.le Q.P e) (hQ : HasCCC M.carrier Q)
    (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T) (hf : IsHitIn 1 M.carrier T)
    (hG : IsGeneric Q G) : IsHitIn 1 (M.extend _ hG).carrier T :=
  isHitIn_one_iff_hitsPoints.mpr ((isHitIn_one_iff_hitsPoints.mp hf).of_isStemCopy
    (.of_isGeneric hG (ccc_aleph1In_eq M _ hQ hG)) hC hT h)

/-- Hechler forcing keeps systems which are hit by single points. -/
theorem isHitIn_hechler (he : e ∈ M.carrier) (hC : Hechler.IsCopy M.carrier Q.le Q.P e)
    (hQ : HasCCC M.carrier Q) (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T)
    (hf : IsHitIn 1 M.carrier T) (hG : IsGeneric Q G) : IsHitIn 1 (M.extend _ hG).carrier T :=
  isHitIn_of_isStemCopy (hC.isStemCopy he) hQ hT h hf hG

/-- A copy of an avoiding poset keeps systems which are hit by single points. -/
theorem isHitIn_avoid (hB : B ∈ M.carrier) (hS : S ∈ M.carrier) (he : e ∈ M.carrier)
    (hC : Avoid.IsCopy (Avoid.small M.carrier B S) Q.le Q.P e) (hQ : HasCCC M.carrier Q)
    (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T) (hf : IsHitIn 1 M.carrier T)
    (hG : IsGeneric Q G) : IsHitIn 1 (M.extend _ hG).carrier T :=
  isHitIn_of_isStemCopy (hC.isStemCopy hB hS he) hQ hT h hf hG

/-- The avoiding iterands keep systems which are hit by single points. -/
theorem supplies_avoid_keepsHit {b : ZFSet.{u}} (hB : B ∈ M.carrier) (hb : b ∈ M.carrier) :
    ProperIteration.Supplies (AvoidCoding.avoidSpec hB hb) (KeepsHit 1) :=
  (AvoidCoding.avoidData hB).supplies_spec hb fun N hN _ _ hc hg T hT hd hf H hH ↦ by
    have hW := hN (aleph1In_mem (M := M.carrier))
    obtain ⟨e, he, h⟩ := AvoidCoding.exists_isCopy (hW := hW) (hB := hN hB) (hc := hc) (hg := hg)
    exact isHitIn_avoid (hN hB) (AvoidCoding.rel_mem hW hc hg) he h
      (AvoidCoding.hasCCC_poset hW (hN hB) hc hg) hT hd hf hH

end TopologyByExample.Forcing.SubOstaszewski
