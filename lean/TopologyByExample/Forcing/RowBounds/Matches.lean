/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Density
public import TopologyByExample.Forcing.RowBounds.Tables

/-!
# The test row meets a function from the extension

An arbitrary function in the extension is read through antichains
for membership in its graph. Its totality excludes the second
alternative in the dense requirement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

/-- F represents the graph of H at all arguments. -/
def Reads (V : Set ZFSet.{u}) [TransitiveModel V] (G : Set ZFSet.{u}) (F H : ZFSet.{u}) :=
  ∀ t ∈ inputs V, ∀ a ∈ ZFSet.omega,
    ZFSet.pair t a ∈ H ↔ ∃ p ∈ apply F (ZFSet.pair t a), p ∈ G

namespace System

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : System V} {G : Set ZFSet.{u}}
  {H F i M n A p : ZFSet.{u}}

theorem Settled.hit (h : S.Settled F i n A p) (hG : IsGeneric S.poset G)
    (hp : p ∈ G) (hf : S.Codes F) (hr : Reads V G F H)
    (ht : ZFSet.IsFunc (inputs V) ZFSet.omega H)
    (hn : n ∈ ZFSet.omega) (ha : A ∈ finSubsetsIn V (aleph2In V)) :
    Seen G i n (zfNat 0) (apply H (ZFSet.pair n A)) := by
  have hx : ZFSet.pair n A ∈ inputs V := ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩
  have hh := isFunction_of_isFunc ht
  rcases h with ⟨a, ha', v, hv, hvp, he⟩ | hno
  · have hv' := (hf.chain hx ha').2.1 hv
    have hvg := hG.upward hp hv' (S.le_iff.mpr ⟨hG.subset hp, hv', hvp⟩)
    rw [apply_eq_of_mem hh ((hr _ hx _ ha').mpr ⟨v, hv, hvg⟩)]
    exact ⟨p, hp, he⟩
  have hb := apply_mem_codomain ht hx
  obtain ⟨v, hv, hvg⟩ := (hr _ hx _ hb).mp (pair_apply_mem hh ((dom_eq_of_isFunc ht).symm ▸ hx))
  obtain ⟨q, hq, hqp, hqv⟩ := hG.directed hp hvg
  exact (hno _ hb v hv q (hG.subset hq) (S.le_iff.mp hqp).2.2 (S.le_iff.mp hqv).2.2).elim

theorem ClosedRow.hits (h : S.ClosedRow F i M) (hf : S.Codes F)
    (hG : IsGeneric S.poset G) (hr : Reads V G F H) (ht : ZFSet.IsFunc (inputs V) ZFSet.omega H)
    {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∃ A ∈ finSubsetsIn V (aleph2In V), Initial S.e i n A ∧
      Seen G i n (zfNat 0) (apply H (ZFSet.pair n A)) := by
  obtain ⟨p, hp, ⟨n, hn, hmn, A, ha, hA, hs⟩, -⟩ :=
    hG.meets_definable_denseBelow hG.one_mem (matched_definable hf h.index hm)
      fun _ hp _ ↦ h.dense hf hm hp
  exact ⟨n, hn, hmn, A, ha, hA, hs.hit hG hp hf hr ht hn ha⟩

/-- Read an arbitrary member of the extension as a subset of the set of
input-value pairs, retaining only membership at those pairs. -/
theorem codes_of_extension (N : CTM.{u}) (S : System N.carrier)
    (hG : IsGeneric S.poset G) (hH : H ∈ (N.extend S.poset hG).carrier) :
    ∃ F, S.Codes F ∧ Reads N.carrier G F H := by
  obtain ⟨τ, hτ, hτn, rfl⟩ := hH
  obtain ⟨F, hf, -, h⟩ := ccc_nice_antichain_map N S.poset
    (prod_mem inputs_mem omega_mem) hτ hτn
  exact ⟨F, hf, fun _ ht _ ha ↦ h _ (ZFSet.pair_mem_prod.mpr ⟨ht, ha⟩) G hG⟩

end System

end TopologyByExample.Forcing.RowBounds

end
