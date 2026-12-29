/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.WideGroups.Leading
public import Mathlib.LinearAlgebra.LinearIndependent.Defs

/-!
# Groups whose multiples lie in a free subgroup

We obtain independent cyclic generators for any subgroup of an abelian
group whose image under multiplication by a positive integer lies in a
free subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.WideGroups

open Submodule

variable {G I : Type} [AddCommGroup G]

theorem cyclic_of_map (f : G →ₗ[ℤ] (I →₀ ℤ))
    {m : ℕ} (hm : 0 < m) (hk : ∀ x ∈ LinearMap.ker f, m • x = 0) :
    ∃ S : Set G, Direct S ∧ span ℤ S = ⊤ := by
  classical
  let : LinearOrder I := IsWellOrder.linearOrder (WellOrderingRel : I → I → Prop)
  have : WellFoundedLT I := ⟨(IsWellOrder.wf (r := (WellOrderingRel : I → I → Prop))).apply⟩
  let K := LinearMap.ker f
  obtain ⟨U, hd, he⟩ := cyclic_of_bounded hm fun x : K ↦ Subtype.ext (hk _ x.property)
  obtain ⟨T, ht, heq⟩ := generators_of_submodule K hd he
  let A := {S : Set G | Direct S ∧ Covered f (span ℤ S)}
  have h0 : T ∈ A := by
    refine ⟨ht, ?_⟩
    rw [heq]
    refine ⟨le_rfl, fun x hx j hj ↦ ?_⟩
    have hfx : f x = 0 := hx
    exact (hj (by rw [hfx]; rfl)).elim
  obtain ⟨S, -, hS⟩ := zorn_subset_nonempty A (by
    intro C hC hc hn
    have : Nonempty C := hn.to_subtype
    let D (c : C) := c.val
    refine ⟨⋃ i, D i, ⟨chain_direct hc.directedOn.directed_val
      (fun c ↦ (hC c.property).1), ?_, ?_⟩, fun c hc ↦ subset_iUnion D ⟨c, hc⟩⟩
    · obtain ⟨c, hc⟩ := hn
      exact (hC hc).2.1.trans (span_mono (subset_iUnion D ⟨c, hc⟩))
    intro x hx j hj
    obtain ⟨i, hi⟩ := mem_span_chain hc.directedOn.directed_val hx
    exact ((hC i.property).2.2 x hi j hj).trans (span_mono (subset_iUnion D i))) T h0
  refine ⟨S, hS.prop.1, ?_⟩
  by_contra hne
  obtain ⟨z, hz, hi, hp⟩ := add_segment f hS.prop.2 hne
  have hmem : insert z S ∈ A := by
    refine ⟨hS.prop.1.adjoin hz hi, ?_⟩
    rw [span_insert, sup_comm]
    exact hp
  exact hz (subset_span (hS.le_of_ge hmem (subset_insert _ _) (mem_insert _ _)))

theorem cyclic_multiples {b : I → G} (hb : LinearIndependent ℤ b)
    {m : ℕ} (hm : 0 < m) :
    ∃ S : Set G, Direct S ∧ ∀ x : G, m • x ∈ span ℤ (range b) → x ∈ span ℤ S := by
  let f : G →ₗ[ℤ] G := (m : ℤ) • LinearMap.id
  let K := (span ℤ (range b)).comap f
  let g : K →ₗ[ℤ] span ℤ (range b) :=
    (f.comp K.subtype).codRestrict _ fun x ↦ x.property
  have hk (x) (hx : x ∈ LinearMap.ker (hb.repr.comp g)) : m • x = 0 := by
    have hg : g x ∈ LinearMap.ker hb.repr := hx
    rw [hb.repr_ker, Submodule.mem_bot] at hg
    have hex : (m : ℤ) • (x : K).val = 0 := congrArg Subtype.val hg
    rw [natCast_zsmul] at hex
    exact Subtype.ext hex
  obtain ⟨U, hd, he⟩ := cyclic_of_map (hb.repr.comp g) hm hk
  obtain ⟨S, hs, heq⟩ := generators_of_submodule K hd he
  refine ⟨S, hs, fun x hx ↦ ?_⟩
  rw [heq]
  change (m : ℤ) • x ∈ span ℤ (range b)
  rwa [natCast_zsmul]

end TopologyByExample.OpenProblems.Resolved.WideGroups
