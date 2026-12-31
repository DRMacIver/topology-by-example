/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Covered
import TopologyByExample.Forcing.FreeHechler.HullTests
import TopologyByExample.Forcing.FreeHechler.Opposite
import TopologyByExample.Forcing.Sequence.BinaryAll
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Changing a bit outside two countable models

For an injectively indexed uncountable set of reals, test point `i`
by a bit at the height of a model containing the index and the name
for the sequence. If a relative Fσ code reads all tests, take a second
model containing the name for this code and a condition forcing the
representation. For `i` the height of the second model the test block
is outside both models. A change on this block preserving both models
fixes the point and its membership in the coded set, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel ForcingPoset

variable {M : CTM.{u}} {B : Book M} {A f : ZFSet.{u}} {xs : List ZFSet.{u}}
  {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier

/-- A change to the first bit in a block preserves agreement on every elementary
submodel containing the parameters but omitting this block. -/
@[expose] def FlipsOutside (B : Book M) (A f : ZFSet.{u}) (xs : List ZFSet.{u}) : Prop :=
  ∀ G, IsGeneric (B.poset B.index_top) G → ∀ δ ∈ W,
    ∃ H, IsGeneric (B.poset B.index_top) H ∧
      ¬ (B.StageBit G (apply f (ZFSet.pair δ ∅)) ↔ B.StageBit H (apply f (ZFSet.pair δ ∅))) ∧
      ∀ θ K, B.Submodel A θ K → (∀ x ∈ xs, x ∈ K) → δ ∉ K → ∀ p ∈ K, p ∈ G ↔ p ∈ H

/-- A book with these changes adds no uncountable `Q`-set, and destroys any
uncountable `Q`-set in the ground model. -/
theorem FlipsOutside.noQ (h : B.FlipsOutside A f xs) (ha : A ∈ M.carrier)
    (hxs : ∀ x ∈ xs, x ∈ M.carrier) (hf : f ∈ M.carrier)
    (hs : ZFSet.IsFunc (ZFSet.prod W ZFSet.omega) W f)
    (hg : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsQSetIn (M.extend _ hg).carrier := by
  let P := B.poset B.index_top
  have ho : W ∈ M.carrier := aleph1In_mem
  have hd : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_ext B.index_top hg
  rintro ⟨X, hX, hu, hQ⟩
  obtain ⟨x, hx, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hu
  rw [B.aleph1_stage _ hg] at hi
  have hsm := segments_mem (hsub ho) hx
  obtain ⟨σ, hσ⟩ := (Name.mem_extension_iff hg).mp hsm
  obtain ⟨e, he, ht⟩ := B.exists_height_tests ha (σ.code :: rndBinSeqs :: xs)
    (by simpa only [List.forall_mem_cons, σ.mem, hd, true_and] using hxs) hf hs
  obtain ⟨τ, p, hp, hcode⟩ := exists_forced_cover hg hX hQ hx hi hσ he
  have hp' : p ∈ M.carrier := trans P.P_mem (hg.subset hp)
  obtain ⟨θ, K, k, hk⟩ := B.exists_submodel ha (p :: τ.code :: rndBinSeqs :: xs)
    (by simpa only [List.forall_mem_cons, hp', τ.mem, hd, true_and] using hxs)
  simp only [List.forall_mem_cons] at hk
  obtain ⟨hpk, hτk, hdk, hxk⟩ := hk
  let i := K ∩ W
  have hi : i ∈ W := k.inter_aleph1_isOrdinal.2
  obtain ⟨θ', L, l, hl, hiL, heq⟩ := ht i hi
  simp only [List.forall_mem_cons] at hl
  obtain ⟨hσl, hdl, hxl⟩ := hl
  let δ := L ∩ W
  have hδ : δ ∈ W := l.inter_aleph1_isOrdinal.2
  have hδL : δ ∉ L := fun he ↦ ZFSet.mem_irrefl δ (ZFSet.mem_inter.mpr ⟨he, hδ⟩)
  have hδK : δ ∉ K := fun he ↦ ZFSet.mem_asymm (show δ ∈ i from ZFSet.mem_inter.mpr ⟨he, hδ⟩)
    (ZFSet.mem_inter.mpr ⟨hiL, hi⟩)
  obtain ⟨H, hh, hne, hfix⟩ := h G hg δ hδ
  have hk := hfix θ K k hxk hδK
  have hl := hfix θ' L l hxl hδL
  obtain ⟨hc, hc'⟩ := hcode G hg hp
  obtain ⟨hd, hd'⟩ := hcode H hh ((hk p hpk).mp hp)
  have hβ := apply_mem_codomain hs (ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.omega_zero⟩)
  have hβ' := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hβ
  apply hne
  rw [← B.mem_bitName hg hβ', ← B.mem_bitName hh hβ', ← heq, hc' i hi, hd' i hi]
  refine k.covered_iff hdk hg hh hk hτk hc hd fun t ht ↦ ?_
  exact (l.stage _ l.last B.index_top).mem_eval_iff (B.hasCCC B.index_top) hg hh
    (fun p hp ↦ (hl p hp).mp) hσl (l.pair hiL (l.countable_sub hdl isCountableIn_rndBinSeqs ht))

end TopologyByExample.Forcing.Book
