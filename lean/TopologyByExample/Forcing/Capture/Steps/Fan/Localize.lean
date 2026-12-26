/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Fan.Slalom
import TopologyByExample.Forcing.ProperPreservation.HitName

/-!
# Localization in ultrafilter Laver extensions

The lists hypothesis for the given classes of widths and bounds implies the
corresponding localization property of the generic extension. The pure form for
decision tables preserves the stem of the initial condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel PartitionForcing CreatureQSet

variable {M V G : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {𝒲 : WidthClass M} {𝓑 : (ℕ → ℕ) → Prop} {U : ZFSet.{u}}

namespace System

variable {F : System V} {s T X D B γ : ZFSet.{u}} {c : ℕ → ℕ}

/-- The lists requirement on the node filters gives a pure refinement hitting a slalom
of each requested width in all coordinates. -/
theorem pure_localize (hMV : M ⊆ V)
    (h : ∀ t ∈ finSeqs ZFSet.omega.{u}, HasLists 𝒲 𝓑 V (F.fan t))
    (hc : Width M c γ) (hg : Grows c) (h₁ : ∀ n, 1 ≤ c n) (hw : 𝒲.Wide c)
    (hx : X ∈ M) (hb : B ∈ V) (hb' : B ⊆ ZFSet.prod ZFSet.omega X) (hbound : BoundedIn 𝓑 B)
    (hT : T ∈ F.poset.P) (hs : F.Stem T s) (hd : Table F.poset T X D)
    (hv : ∀ S n x, ZFSet.pair S (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ B) :
    ∃ S, F.poset.Le S T ∧ F.Stem S s ∧
      ∃ L, Slim V X c L ∧ ∀ j ∈ ZFSet.omega.{u}, Hit F.poset D S L j := by
  obtain ⟨r, ρ, hr, hg', h₁', hw', hcr⟩ := 𝒲.root hc hg h₁ hw
  have hfin (n) : (slice B n).Finite := by
    obtain ⟨b, -, h⟩ := hbound
    exact Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (h n))
  have H : F.FiniteTable s T X D B := ⟨hT, hs, hd, hb, hb', hfin, hv⟩
  exact H.pure_hit (hr.mono hMV) hg' h₁'
    (fun n ↦ le_trans (Nat.pow_le_pow_right (h₁' n) (by decide : 2 ≤ 4)) (hcr n))
    fun t ht _ ↦ h _ ((F.mem_poset.mp hT).1.2.1 ht) r ρ hr hg' h₁' hw' X hx B hb hb' hbound

private theorem table_below {f : ZFSet.{u}} (hG : IsGeneric F.poset G) (hx : X ∈ V)
    (hb : B ∈ V) (hf : f ∈ genericExtension V F.poset.P G) (hfun : ZFSet.IsFunc ZFSet.omega X f)
    (hfB : f ⊆ B) :
    ∃ p ∈ G, ∃ D, Table F.poset p X D ∧
      (∀ S n x, ZFSet.pair S (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ B) ∧
      ∀ S ∈ G, ∀ a, ZFSet.pair S a ∈ D → a ∈ f := by
  let Q := F.poset
  let C := ZFSet.pairSep (fun j z ↦ ∃ x ∈ X, z = ZFSet.pair Q.one x ∧ ZFSet.pair j x ∈ B)
    ZFSet.omega (ZFSet.prod Q.P X)
  have h1 := Q.one_mem
  have hC : C ∈ V := pairSep_mem (by zfdef) omega_mem (prod_mem Q.P_mem hx)
  obtain ⟨p, hp, D, hd, hc, h⟩ := ProperPreservation.exists_boundedTable hG hx hC hf hfun
    fun n x hnx ↦ by
      obtain ⟨hn, hx⟩ := ZFSet.pair_mem_prod.mp (hfun.1 hnx)
      exact ⟨_, hG.one_mem, Filling.pair_mem_pairSep.mpr
        ⟨hn, ZFSet.pair_mem_prod.mpr ⟨Q.one_mem_P, hx⟩, x, hx, rfl, hfB hnx⟩⟩
  refine ⟨p, hp, D, hd, fun S n x hnx ↦ ?_, h⟩
  obtain ⟨v, -, hv, -⟩ := hc S n x hnx
  obtain ⟨-, -, y, -, he, hy⟩ := Filling.pair_mem_pairSep.mp hv
  exact (ZFSet.pair_inj.mp he).2.symm ▸ hy

/-- All generic extensions localize at the specified widths and bounds. -/
theorem localizesIn (hMV : M ⊆ V)
    (h : ∀ t ∈ finSeqs ZFSet.omega.{u}, HasLists 𝒲 𝓑 V (F.fan t))
    (hG : IsGeneric F.poset G) : LocalizesIn 𝒲 𝓑 V (genericExtension V F.poset.P G) := by
  intro c γ hc hg h₁ hw X hx B hb hb' hbound f hf hfun hfB
  obtain ⟨p, hp, D, hd, hv, hsound⟩ := table_below hG (hMV hx) hb hf hfun hfB
  have hsl := definable_slim (hc.mono hMV) (hMV hx)
  obtain ⟨q, hq, ⟨L, -, hl, hhit⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ L ∈ V, Slim V X c L ∧ ∀ j ∈ ZFSet.omega.{u}, Hit F.poset D q L j)
    (by zfdef [hsl, hd.definable_hit]) fun T hT htp ↦ by
      obtain ⟨s, hs⟩ := (F.mem_poset.mp hT).2
      obtain ⟨S, hle, -, L, hl, hhit⟩ := pure_localize hMV h hc hg h₁ hw hx hb hb' hbound hT hs
        (hd.below htp) hv
      exact ⟨_, hle.mem_left, hle, _, hl.mem, hl, hhit⟩
  refine ⟨L, hl, fun z hz ↦ ?_⟩
  obtain ⟨j, hj, x, _, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
  exact hd.captured hl.mem hG hfun hsound hq (hhit j hj) hz

end System

/-- Localization for the forcing that uses one ultrafilter throughout. -/
theorem localizesIn (hu : U ∈ V) (h : Narrow.IsUltra V U) (hMV : M ⊆ V)
    (hl : HasLists 𝒲 𝓑 V U) (hG : IsGeneric (poset hu h) G) :
    LocalizesIn 𝒲 𝓑 V (genericExtension V (poset hu h).P G) :=
  System.localizesIn (F := const hu h) hMV (fun _ _ ↦ hl) hG

end TopologyByExample.Forcing.CaptureFan
