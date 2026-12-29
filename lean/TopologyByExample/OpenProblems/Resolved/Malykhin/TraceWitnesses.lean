/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Internal
public import TopologyByExample.OpenProblems.Resolved.Malykhin.TraceFamilies

/-!
# Reflection of splitting and covering witnesses

Splitting and covering use only the pairs or triples of natural numbers in
their input. Restrict to these coordinates to reflect the relations and their
witnesses to intermediate stages. The positivity predicates in these statements
still refer to the ideal in the final extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel OCAZFC MillerReflect PartitionForcing Book IndependentSplitting
  TrivialAutomorphisms

/-- Positive predicates remain positive on enlarging the predicate and shrinking
the family of small sets. -/
public theorem Positive.transfer {I J : ZFSet.{u}} {P Q : ZFSet.{u} → Prop} (hp : Positive I P)
    (hs : J ⊆ I) (h : ∀ k ∈ ZFSet.omega, P k → Q k) : Positive J Q := by
  rintro ⟨Y, hy, hY⟩
  exact hp ⟨Y, hs hy, fun k hk hpk ↦ hY k hk (h k hk hpk)⟩

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {I D C f : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G) (hGCH : GCHIn M.carrier)

include hGCH

/-- A single subset of a countable ground set belongs to every sufficiently
closed stage. -/
public theorem onClosed_mem {W : ZFSet.{u}} (hW : W ∈ M.carrier) (hw : IsCountableIn M.carrier W)
    (hf : f ∈ St hG B.index_top) (hs : f ⊆ W) : OnClosed hG fun V ↦ f ∈ V := by
  obtain ⟨P, hp, he⟩ := FilterLaver.exists_closureTest hG hGCH omega_mem isCountableIn_omega hW hw
    (R := fun _ y ↦ y = f) (by zfdef) fun _ _ _ ↦ ⟨f, hf, hs, rfl⟩
  refine ⟨P, hp, fun α hα hb hc ↦ ?_⟩
  obtain ⟨_, hy, -, rfl⟩ := he α hα hb hc ∅ (empty_mem _) (ZFSet.empty_subset _)
  exact hy

/-- Splitting witnesses for lists in an earlier stage can be chosen in that stage. -/
public theorem onClosed_splitting (hI : I ∈ St hG B.index_top) (hD : D ∈ St hG B.index_top)
    (hs : D ⊆ powersetIn (St hG B.index_top) ZFSet.omega)
    (h : SplitsIn (St hG B.index_top) I D) :
    OnClosed hG fun V ↦ ∀ X ∈ V, ∃ d ∈ V, d ∈ D ∧ ∀ i ∈ ZFSet.omega,
      (Positive I fun k ↦ ZFSet.pair i k ∈ X) →
        Positive I fun k ↦ ZFSet.pair i k ∈ X ∧ k ∈ d := by
  have hw := omega_mem (M := M.carrier)
  have hwN := omega_mem (M := St hG B.index_top)
  have hw2 := prod_mem hw hw
  have hc2 := isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega
  let R (X d : ZFSet.{u}) := d ∈ D ∧ ∀ i ∈ ZFSet.omega,
    (Positive I fun k ↦ ZFSet.pair i k ∈ X) →
      Positive I fun k ↦ ZFSet.pair i k ∈ X ∧ k ∈ d
  have hd : Definable2 (St hG B.index_top) R := by unfold R Positive; zfdef
  obtain ⟨P, hp, he⟩ := FilterLaver.exists_closureTest hG hGCH hw2 hc2 hw isCountableIn_omega hd
    fun X hx _ ↦ by
      obtain ⟨d, hd, hsplit⟩ := h X hx
      exact ⟨d, trans hD hd, ((mem_powersetIn hwN).mp (hs hd)).2, hd, hsplit⟩
  refine ⟨P, hp, fun α hα hb hc X hx ↦ ?_⟩
  obtain ⟨d, hd, -, hD', hrow⟩ := he α hα hb hc _ (inter_mem hx (ground_subset hG _ hw2))
    fun _ h ↦ (ZFSet.mem_inter.mp h).2
  refine ⟨d, hd, hD', fun i hi hpos ↦ ?_⟩
  have hpos' := hrow i hi (hpos.transfer (fun _ h ↦ h) fun k hk h ↦
    ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩⟩)
  exact hpos'.transfer (fun _ h ↦ h) fun _ _ h ↦ ⟨(ZFSet.mem_inter.mp h.1).1, h.2⟩

/-- Common witnesses for countable lists of large relations can be chosen in
the earlier stage. -/
public theorem onClosed_covering (hI : I ∈ St hG B.index_top) (hC : C ∈ St hG B.index_top)
    (hf : f ∈ St hG B.index_top) (hs : C ⊆ powersetIn (St hG B.index_top) ZFSet.omega)
    (h : CoversIn (St hG B.index_top) I C f) :
    OnClosed hG fun V ↦ ∀ X ∈ V,
      (∀ i ∈ ZFSet.omega, Large f fun a b ↦ ZFSet.pair i (ZFSet.pair a b) ∈ X) →
      ∃ c ∈ V, c ∈ C ∧ ∀ i ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
        Positive I fun a ↦ ∃ b ∈ c, m ∈ b ∧ ZFSet.pair i (ZFSet.pair a b) ∈ X := by
  have hw := omega_mem (M := M.carrier)
  have hwN := omega_mem (M := St hG B.index_top)
  have hw3 := prod_mem hw (prod_mem hw hw)
  have hc3 := isCountableIn_prod hw (prod_mem hw hw) isCountableIn_omega
    (isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega)
  let R (X c : ZFSet.{u}) :=
    (∀ i ∈ ZFSet.omega, Large f fun a b ↦ ZFSet.pair i (ZFSet.pair a b) ∈ X) →
    c ∈ C ∧ ∀ i ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      Positive I fun a ↦ ∃ b ∈ c, m ∈ b ∧ ZFSet.pair i (ZFSet.pair a b) ∈ X
  have hd : Definable2 (St hG B.index_top) R := by unfold R Large Positive; zfdef
  obtain ⟨P, hp, he⟩ := FilterLaver.exists_closureTest hG hGCH hw3 hc3 hw isCountableIn_omega hd
    fun X hx _ ↦ by
      by_cases hX : ∀ i ∈ ZFSet.omega, Large f fun a b ↦ ZFSet.pair i (ZFSet.pair a b) ∈ X
      · obtain ⟨c, hc, hcov⟩ := h X hx hX
        exact ⟨c, trans hC hc, ((mem_powersetIn hwN).mp (hs hc)).2, fun _ ↦ ⟨hc, hcov⟩⟩
      · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, fun h' ↦ (hX h').elim⟩
  refine ⟨P, hp, fun α hα hb hc X hx hX ↦ ?_⟩
  obtain ⟨c, hc', -, hrow⟩ := he α hα hb hc _ (inter_mem hx (ground_subset hG _ hw3))
    fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨hC', hpos⟩ := hrow fun i hi a ha b hb z hz hf' ↦
    (hX i hi a ha b hb z hz hf').imp
      (fun h ↦ ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr
        ⟨hi, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩⟩)
      (fun h ↦ ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr
        ⟨hi, ZFSet.pair_mem_prod.mpr ⟨ha, hz⟩⟩⟩)
  refine ⟨c, hc', hC', fun i hi m hm ↦ (hpos i hi m hm).transfer (fun _ h ↦ h) ?_⟩
  rintro a _ ⟨b, hb, hmb, h⟩
  exact ⟨b, hb, hmb, (ZFSet.mem_inter.mp h).1⟩

end TopologyByExample.Forcing.Malykhin
