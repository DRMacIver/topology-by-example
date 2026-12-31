/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitChoice.Basic
public import TopologyByExample.Forcing.OrbitProduct.Product
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# Admissibility of the four orders in the orbit product

For a separation order the conditions with any fixed first coordinate form
a directed set. The first three kinds are therefore σ-centred, and the last is
the free set forcing for which the product has a separate compatibility argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {k x e R : ZFSet.{u}}

/-- A presentation of the separation order on the first uncountable ordinal
is σ-centred, even when the enumeration has repetitions. -/
theorem FreeQSet.Copy.isSigmaCentredIn (hc : FreeQSet.Copy V x R e) (hx : x ∈ V)
    (he : e ∈ V) {P : ForcingPoset V} (hp : P.P = aleph1In V) (hr : P.le = R) :
    IsSigmaCentredIn V P := by
  have hb := sepB_mem hx
  have ha : IsCountableIn V (sepA V) :=
    isCountableIn_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem)
      (isCountableIn_prod omega_mem rndBinSeqs_mem isCountableIn_omega isCountableIn_rndBinSeqs)
  refine isSigmaCentredIn_of_directed_stems sepA_mem ha
    (R := fun a i ↦ ∃ E ∈ sepB V x, apply e i = ZFSet.pair a E) (by zfdef) ?_ ?_
  · rw [hp]
    intro i hi
    obtain ⟨a, hA, D, hd, ht, -⟩ := exists_of_mem_sepP (hc.mem hi)
    exact ⟨a, hA, D, hd, ht⟩
  unfold ForcingPoset.Le
  rw [hp, hr]
  rintro a hA i hi j hj ⟨D, hd, hi'⟩ ⟨E, hf, hj'⟩
  have hd' := (mem_sepP.mp (hi' ▸ hc.mem hi : ZFSet.pair a D ∈ sepP V x)).2.2
  have hf' := (mem_sepP.mp (hj' ▸ hc.mem hj : ZFSet.pair a E ∈ sepP V x)).2.2
  have hu := union_mem_finSubsetsIn (prod_mem omega_mem hx) hd hf
  have hc' : NoConflict a (D ∪ E) := fun n hn s hs hns z hz ↦
    (ZFSet.mem_union.mp hz).elim (hd' n hn s hs hns z) (hf' n hn s hs hns z)
  obtain ⟨l, hl, hl'⟩ := hc.onto _ (mem_sepP.mpr ⟨hA, hu, hc'⟩)
  exact ⟨l, hl, ⟨_, hu, hl'⟩,
    (hc.le l hl i hi).mpr ⟨_, hA, _, hu, _, hA, _, hd, hl', hi', fun _ t ↦ t,
      fun _ t ↦ ZFSet.mem_union.mpr (.inl t)⟩,
    (hc.le l hl j hj).mpr ⟨_, hA, _, hu, _, hA, _, hf, hl', hj', fun _ t ↦ t,
      fun _ t ↦ ZFSet.mem_union.mpr (.inr t)⟩⟩

namespace OrbitChoice

/-- Only the free set forcing needs information about its parameter in an extension. -/
theorem Kind.classify (h : Kind V k x R) :
    (∀ P : ForcingPoset V, P.P = aleph1In V → P.le = R → IsSigmaCentredIn V P) ∨
      (k = zfNat 3 ∧ FreePoset.Thin V x ∧
        ∃ e ∈ V, FreePoset.IsCopy (FreePoset.freeParts V x) (FreePoset.promises V x)
          R (aleph1In V) e) := by
  rcases h.2.2 with ⟨-, _, he, hc⟩ | ⟨-, hp⟩ | ⟨-, hx, -, _, he, hc⟩ | hlast
  · exact .inl fun _ hP hR ↦ hc.isSigmaCentredIn hP hR he
  · exact .inl fun _ hP hR ↦ hp.tower.isSigmaCentredIn hP hR
  · exact .inl fun _ hP hR ↦ hc.isSigmaCentredIn hx he hP hR
  exact .inr hlast

/-- Every factor has the property used to prove the product chain condition. -/
theorem Kind.good (h : Kind V k x R) : OrbitProduct.Good V R :=
  h.classify.elim (OrbitProduct.good_of_centred h.1 h.pre) fun h ↦ .inr ⟨x, h.2⟩

end OrbitChoice

end TopologyByExample.Forcing
