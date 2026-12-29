/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Decide
public import TopologyByExample.Forcing.FreeQSet.Coordinate
public import TopologyByExample.Forcing.FreeQSet.Low
public import TopologyByExample.Forcing.FreeQSet.NoBlockers
public import TopologyByExample.Forcing.FreeQSet.ZeroTable
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Reading the coordinate orders in the prefix extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u v

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type v} {G : ι → Set ZFSet.{u}}

/-- The fixed parameters of the iteration, including the names for the presentations. -/
structure Setup (B : Book M) (R e T A : ZFSet.{u}) : Prop where
  cohen : CohenCopy M R e
  start : Start M R T
  links : Links M e ∅ T
  stages : Stages B R T
  names : Names B T A

/-- The high rows of each side are absent from the other models. -/
@[expose] def Fresh (B : Book M) (T K α : ZFSet.{u}) (G : ι → Set ZFSet.{u}) : Prop :=
  ∀ i j, i ≠ j → ∀ ξ ∈ aleph1In M.carrier, ξ ∉ K → ∀ x, ZFSet.IsFunc ZFSet.omega (zfNat 2) x →
    Reads T (B.gset α (G i)) ξ x → x ∉ B.ext α (G j)

/-- Agreement on all conditions in the elementary submodel. -/
@[expose] def Agrees (K : ZFSet.{u}) (G : ι → Set ZFSet.{u}) : Prop :=
  ∀ i j, ∀ p ∈ K, p ∈ G i → p ∈ G j

variable {hβ : β ∈ aleph2In M.carrier} {H : Set ZFSet.{u}}

/-- At a separation stage the first family of Cohen reals contains the whole
exceptional set. Reflection now follows from the paired-filter property at this prefix. -/
theorem Setup.reflects (h : Setup B R e T A) (hpos : ∅ ∈ β)
    (hg : IsGeneric (B.poset (B.index_lt hβ)) H)
    (hp : PairsForRows (B.poset (B.index_lt hβ)) T)
    (d : Presentation (M.extend _ hg).carrier (aleph1In M.carrier)
      (B.rel hβ H) (val H (name B T A β)))
    (ht : d.table = T) (hf : d.filter = B.gset β H) : d.Reflects := by
  intro hq
  obtain ⟨U, hu⟩ := h.start.exists_family h.stages _ hpos hg
  have hccc := fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)
  refine ⟨_, ran_mem hu.1, hu.noBlockers h.start.table hccc hp, fun x hx ↦ ?_⟩
  obtain ⟨hx, hnot⟩ := ZFSet.mem_sdiff.mp hx
  by_contra hn
  obtain ⟨ξ, hξ, hr⟩ := (d.separate hq).1.2 _ hx hn
  rw [ht, hf] at hr
  rw [d.ordinal] at hξ
  have eq := hr.unique (hu.2.2 ξ hξ) (mem_cantorRealsIn.mp hx).2
    (mem_cantorRealsIn.mp (apply_mem_codomain hu.2.1.1 hξ)).2
  exact hnot (eq.symm ▸ apply_mem_ran_of_isFunc hu.2.1.1 hξ)

/-- Agreement on the prefix and omission of high rows give all the comparisons
needed for the next coordinate. -/
theorem Setup.compare (h : Setup B R e T A) (hk : Inside B T A θ K)
    (hb : β ∈ K) (hpos : ∅ ∈ β)
    (hg : ∀ i, IsGeneric (B.poset (B.index_lt hβ)) (G i))
    (ha : Agrees K G) (hf : Fresh B T K β G)
    (d : ∀ i, Presentation (M.extend _ (hg i)).carrier (aleph1In M.carrier)
      (B.rel hβ (G i)) (val (G i) (name B T A β)))
    (ht : ∀ i, (d i).table = T) (hg' : ∀ i, (d i).filter = B.gset β (G i))
    (i j : ι) : Compares (d i) (d j) (K ∩ aleph1In M.carrier) := by
  let P := B.poset (B.index_lt hβ)
  have hc := fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)
  have k := hk.stage β hb (B.index_lt hβ)
  obtain ⟨b, he, hfix⟩ := k.exists_bridge hc (hg i) (hg j) (ha i j)
  have hn := (h.names.entry β hβ hpos).2.1
  have hz := hk.name_mem hβ hb
  have hm := (mem_genericSubmodel_iff P (hg i).one_mem).mpr ⟨_, hz, hn, rfl⟩
  refine compares b (k.lift_countable hc (hg i) hk.countable) (hfix _ hk.first)
    (k.height_eq hc (hg i)).symm (fun _ hx ↦ hfix _ (ZFSet.mem_inter.mp hx).1)
    (fun _ hx ↦ hfix _ (hk.countable_sub hk.words isCountableIn_finSeqs_omega hx)) hm
    (he _ hz hn) ?_
  by_cases hij : i = j
  · exact .inl (by rw [hij])
  refine .inr fun hq x hx hn hx' ↦ ?_
  obtain ⟨ξ, hξ, hr⟩ := ((d i).separate hq).1.2 _ hx hn
  rw [ht, hg'] at hr
  rw [(d i).ordinal] at hξ
  have hreal := (mem_cantorRealsIn.mp hx).2
  have hξk : ξ ∈ K := by
    by_contra hξk
    exact hf i j hij _ hξ hξk _ hreal hr hx'
  exact Reads.low (P := P) hr hreal (hg i) k hk.table hξk

end TopologyByExample.Forcing.FreeQSet
