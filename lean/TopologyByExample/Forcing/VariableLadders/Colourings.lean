/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Generic

/-!
# Separation of every binary colouring

Choose a strip indexed by a positive table for the given subset of ω₁.
A condition filling the strip below a ladder height certifies either a
sufficiently high value or colour agreement at all but finitely many
positions on the ladder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

namespace Edges

open PartitionForcing

variable {M : CTM.{u}} {D : Edges.{u}} {G : Set ZFSet.{u}}
variable {B A c x : ZFSet.{u}}

theorem Valid.colour_table (h : D.Valid M.carrier) (ht : D.Book M.carrier B)
    (hc : CHIn M.carrier) (hG : IsGeneric (h.order ht.mem aleph2In_mem) G)
    (ha : A ∈ (M.extend _ hG).carrier) :
    ∃ c ∈ aleph2In M.carrier, ∀ x ∈ aleph1In M.carrier,
      x ∈ A ↔ ∃ t ∈ G, ZFSet.pair x t ∈ apply B c := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hs := hasInjectionIn_refl h1
  obtain ⟨b, hb, F, hF, he⟩ := h.labels ht.mem hc hG h1 hs ha
  have hsmall := ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In
    (aleph1In_mem_aleph2In (M := M.carrier))
  obtain ⟨R, hr, hh⟩ := hF.relation h1 hs (fun _ hx ↦ small_trans hsmall hx) hb
  obtain ⟨c, hcc, hbc, htab⟩ := ht.lists R hr b hb
  refine ⟨c, hcc, fun x hx ↦ (he x hx).trans ⟨?_, ?_⟩⟩
  · rintro ⟨t, ht', hg⟩
    exact ⟨t, hg, (htab x hx t ((hF.legal x hx _ ht').larger hbc)).mpr ((hh x hx t).mpr ht')⟩
  · rintro ⟨t, hg, ht'⟩
    have hl := ht.earlier c hcc t (mem_ran.mpr ⟨x, ht'⟩)
    exact ⟨t, (hh x hx t).mp ((htab x hx t hl).mp ht'), hg⟩

theorem Valid.separate (h : D.Valid M.carrier) (ht : D.Book M.carrier B)
    (hc : CHIn M.carrier) (hG : IsGeneric (h.order ht.mem aleph2In_mem) G)
    (ha : A ∈ (M.extend _ hG).carrier) :
    ∃ g ∈ (M.extend _ hG).carrier,
      ZFSet.IsFunc (aleph1In M.carrier) ZFSet.omega g ∧ D.Separates A g := by
  obtain ⟨c, hcc, hh⟩ := h.colour_table ht hc hG ha
  obtain ⟨g, hg, hgf, hv⟩ := h.values ht.mem aleph2In_mem hG hcc
  refine ⟨g, hg, hgf, fun e he ↦ ?_⟩
  have he1 := h.sub he
  obtain ⟨p, hp, hf⟩ := h.generic_fill ht.mem aleph2In_mem hG hcc he1
  have hl := (h.mem_order ht.mem aleph2In_mem).mp (hG.subset hp)
  obtain ⟨k, hk, hd⟩ := hl.obeys c hcc e he
  have hr (x) := h.reads (x := x) ht.toTables aleph2In_mem isOrdinal_aleph2In hG hcc hp
  refine ⟨k, hk, fun i hi hki ↦ ?_⟩
  have hy := h.tip_lt he hi
  have hy1 := isOrdinal_aleph1In.subset_of_mem he1 hy
  obtain ⟨v, hv', hm⟩ := hf _ hy
  rcases hd _ hi hki _ hv' hm with hlt | hyes | hno
  · left
    rwa [hv p hp _ _ hm]
  · exact .inr (iff_of_true ((hh _ he1).mpr ((hr e).1 hyes.1))
      ((hh _ hy1).mpr ((hr _).1 hyes.2)))
  · exact .inr (iff_of_false (fun ha ↦ (hr e).2 hno.1 ((hh _ he1).mp ha))
      (fun ha ↦ (hr _).2 hno.2 ((hh _ hy1).mp ha)))

end Edges

end TopologyByExample.Forcing.VariableLadders
