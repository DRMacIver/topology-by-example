/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.Panel

/-!
# Slaloms for departures from a level ultrafilter

The list requirement works for principal and free ultrafilters alike.
Changing a slalom on finitely many relevant pairs leaves the conclusion
unchanged, by taking finite intersections in the ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ η k l a b n B C D E X Y U R S T p q r e H L m t : ZFSet.{u}}

open CaptureVertices CaptureTraces CaptureFrame PartitionForcing CaptureLists
open Capture.Trace (Alphabet Budget Large)
open Filter (atTop)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {c : ℕ → ℕ}
  {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- On a filter member depending on the tuple, departures from all
filter limits are listed. -/
def Catches (T H : ZFSet.{u}) (F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (U L : ZFSet.{u}) :=
  ∀ t ∈ T, Large U fun l ↦ ∀ a ∈ H, F l a t → a ∈ L ∨ Large U (fun k ↦ F k a t)

/-- Coverage is first-order in the filter and the list. -/
theorem def_catches (ht : T ∈ V) (hh : H ∈ V) (hf : Definable3 V F) :
    Definable2 V (Catches T H F) := by
  unfold Catches Large
  zfdef [hf]

/-- A principal filter has no departures at its selected point. -/
theorem catches_principal (hu : ({k} : ZFSet.{u}) ∈ U) : Catches T H F U L := by
  intro t _
  refine ⟨_, hu, ?_⟩
  intro l hl a _ h
  rw [ZFSet.mem_singleton.mp hl] at h
  exact .inr ⟨_, hu, fun n hn ↦ by rwa [ZFSet.mem_singleton.mp hn]⟩

/-- On a level, lists for configuration matrices apply to Borel arrays. -/
theorem catches_exists (hr : Rows V X m H F) (hmv : M ⊆ V)
    (h : Base V X S) (hs : Sections V X) (hm : m ∈ ZFSet.omega)
    (hu : Ultra V U) (hl : Capture.Trace.Lists M V S (tests V X S) U)
    (hc : Budget M c) (ha : Alphabet M Y H) :
    ∃ L, Slim V Y c L ∧ Catches (tuples V X m) H F U L := by
  obtain ⟨b, hb, hsize⟩ := ha.bound
  obtain ⟨β, hβ⟩ := hb.1
  obtain ⟨G, hn⟩ := Capture.Trace.numbering (hmv ha.values) (hmv ha.mem) ha.sub
    (hβ.mono hmv) hsize
  obtain ⟨e, he, he'⟩ := hr.matrix h hs hm (hmv ha.values) (hmv ha.mem) hn
  obtain ⟨L, hL, hfits⟩ := hl c hc b hb e he
  obtain ⟨D, hd, hp⟩ := hn.pull (hmv ha.values) hL
  refine ⟨_, hd, ?_⟩
  intro t ht
  have hts := h.tuples_sub hm ht
  obtain ⟨A, hA, hh⟩ := hfits _ hts
  refine ⟨_, hA, ?_⟩
  intro l hl p hy hyl
  obtain ⟨j, hj, y, hyv, rfl⟩ := ZFSet.mem_prod.mp (ha.sub hy)
  obtain ⟨a, ha', hga⟩ := hn.total j hj _ hyv hy
  have hen := (he' _ hts l (hu.nat hA hl) _ hj _ ha').mpr
    ⟨ht, y, hyv, hy, hga, hyl⟩
  rcases hh l hl j hj a ha' hen with hL | ⟨T, ht, ht'⟩
  · exact .inl (hp _ hj _ hyv _ ha' hga hL)
  refine .inr ⟨T, ht, fun k hk ↦ ?_⟩
  obtain ⟨-, x, -, -, hg, h⟩ := (he' _ hts k (hu.nat ht hk) _ hj _ ha').mp
    (ht' _ hk)
  exact hn.inj _ hj _ _ _ hg hga ▸ h

/-- Finite omissions can be corrected separately at each tuple. -/
theorem Catches.replace (h : Catches T H F U L) (hu : Ultra V U)
    (ht : T ∈ V) (hh : H ∈ V) (hf : Definable3 V F) (hd : ((L ∩ H) \ D).toSet.Finite) :
    Catches T H F U D := by
  intro t ht'
  have htv := trans ht ht'
  have h' : Large U (fun k ↦ ∀ a ∈ ((L ∩ H) \ D).toSet,
      F k a t → Large U (fun l ↦ F l a t)) := by
    refine hu.finite hd ?_
    intro a ha
    have hav := trans hh (ZFSet.mem_inter.mp (ZFSet.mem_sdiff.mp ha).1).2
    let Y := ZFSet.sep (fun k ↦ F k a t) ZFSet.omega
    have hy : Y ∈ V := sep_mem_of_definable (by zfdef [hf]) omega_mem
    rcases hu.ultra Y ((mem_powersetIn omega_mem).mpr ⟨hy, ZFSet.sep_subset⟩) with hy | hy
    · exact ⟨_, hy, fun _ _ _ ↦ ⟨_, hy, fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩⟩
    exact ⟨_, hy, fun _ hk h ↦ ((ZFSet.mem_sdiff.mp hk).2
      (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hk).1, h⟩)).elim⟩
  obtain ⟨A, ha, ha'⟩ := h _ ht'
  obtain ⟨B, hb, hb'⟩ := h'
  refine ⟨_, hu.inter _ ha _ hb, ?_⟩
  intro l hl a hh' he
  obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hl
  rcases ha' _ h₁ _ hh' he with h | h
  · by_cases h' : a ∈ D
    · exact .inl h'
    exact .inr (hb' _ h₂ _ (ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_inter.mpr ⟨h, hh'⟩, h'⟩) he)
  exact .inr h

/-- Eventual coverage misses only finitely many relevant pairs. -/
theorem finite_missing (ha : Alphabet M Y H)
    (he : ∀ᶠ n in atTop, slice D n ⊆ slice L n) :
    ((D ∩ H) \ L).toSet.Finite := by
  obtain ⟨l, hl⟩ := Filter.eventually_atTop.mp he
  have hfin := (Finset.range l).finite_toSet.biUnion fun n _ ↦
    (ha.finite n).image (ZFSet.pair (zfNat n))
  refine hfin.subset fun a h ↦ ?_
  obtain ⟨h, hn⟩ := ZFSet.mem_sdiff.mp h
  obtain ⟨hd, hh⟩ := ZFSet.mem_inter.mp h
  obtain ⟨n, hn', y, -, rfl⟩ := ZFSet.mem_prod.mp (ha.sub hh)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'
  have hk : k < l := lt_of_not_ge fun h ↦ hn (hl k h hd)
  exact Set.mem_biUnion (Finset.mem_range.mpr hk) ⟨y, hh, rfl⟩


end TopologyByExample.Forcing.CaptureBranch
