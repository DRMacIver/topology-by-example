/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PaddedMartin.Book
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Tall.Transfer
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Martin's axiom at ℵ₁ in the mixed iteration

The family of dense requirements appears before a bounded stage. At a later
stage treating the order, the generic filter meets every one of these
requirements using elements of the original domain. Its restriction to this
domain remains directed since each extra element is equivalent to the top.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PaddedMartin

open TransitiveModel Frame HechlerSouslin

variable {M : CTM.{u}} {I : Frame M.carrier} {book raw : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}

private theorem directed {N : Set ZFSet.{u}} {H c W S : ZFSet.{u}} (h0 : ∅ ∈ c)
    (hA : Tall.Accept N c c S)
    (h : ∀ x ∈ H, ∀ y ∈ H, ∃ z ∈ H,
      ZFSet.pair z x ∈ pad c S W ∧ ZFSet.pair z y ∈ pad c S W) :
    ∀ x ∈ H ∩ c, ∀ y ∈ H ∩ c, ∃ z ∈ H ∩ c,
      ZFSet.pair z x ∈ S ∧ ZFSet.pair z y ∈ S := by
  intro x hx y hy
  obtain ⟨z, hz, h1, h2⟩ := h x (ZFSet.mem_inter.mp hx).1 y (ZFSet.mem_inter.mp hy).1
  have hxc := (ZFSet.mem_inter.mp hx).2
  have hyc := (ZFSet.mem_inter.mp hy).2
  rw [pair_mem_pad h0, ret_of_mem hxc] at h1
  rw [pair_mem_pad h0, ret_of_mem hyc] at h2
  by_cases hzc : z ∈ c
  · rw [ret_of_mem hzc] at h1 h2
    exact ⟨z, ZFSet.mem_inter.mpr ⟨hz, hzc⟩, h1.2.2, h2.2.2⟩
  rw [show ret c z = ∅ from by rw [ret, ite_eq_right hzc]] at h2
  exact ⟨x, hx, hA.1 _ hxc, hA.2.2.1 x hxc ∅ h0 y hyc (hA.2.1 _ hxc _ h0 rfl) h2.2.2⟩

/-- If all orders on ω₁ are proposed cofinally often, the final extension satisfies
Martin's axiom for ℵ₁ dense sets. -/
theorem Book.martin (h : Book I hb hbf raw) (hw : I.W = aleph3In M.carrier)
    (hlim : IsLimitOrdinal I.L)
    (hbound : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K (aleph1In M.carrier) →
      K ⊆ I.L → ∃ γ ∈ I.L, K ⊆ γ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    (hhit : ∀ S ∈ (M.extend _ hG).carrier,
      S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
      ∀ β ∈ I.L, ∃ α, ∃ hα : α ∈ I.L, β ∈ α ∧
        I.eval (apply raw α) (genericSet (I.before hb hbf hα) (I.res G α)) = S) :
    MartinAxiomAleph1In (M.extend _ hG).carrier := by
  apply Tall.Rows.martin
  rw [ccc_aleph1In_eq M _ (h.ccc hw) hG]
  intro R hR hRs hr E hE hEs hd
  let c := aleph1In M.carrier
  have hc : c ∈ M.carrier := aleph1In_mem
  have h0 : ∅ ∈ c := omega_subset_aleph1In ZFSet.omega_zero
  have hCW : c ⊆ I.W := by
    rw [hw]
    exact (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In).trans
      (isOrdinal_aleph3In.isTransitive _
        (mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In))
  obtain ⟨β, hβ, hKβ, hEβ⟩ := I.no_new_limit (hb := hb) (hbf := hbf) (ZFSet.mem_insert _ _)
    (h.ccc hw) hlim.2.1 hlim.2.2 hc omega_subset_aleph1In hbound hG (prod_mem hc hc)
    (hasInjectionIn_card_prod_self hc isCardinalIn_aleph1In omega_subset_aleph1In) hE hEs
  obtain ⟨α, hα, hβα, he⟩ := hhit R hR hRs β hβ
  have hK := I.isGeneric_stage hb hbf hα hG
  have hKN := I.stage_subset_final hb hbf hα hG
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hs := (I.L_ord.mem hα).isTransitive _ hβα
  have hEK : E ∈ (M.extend _ hK).carrier := I.extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert_of_mem _ hβ) hs hKβ hK (by
      ext p
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hβ)
        (trans I.L_mem hα) hs h.2⟩, h.2⟩⟩) hEβ
  have hu := (h α hα).2 _ hK
  rw [he] at hu
  have hused := (hu.resolve_right fun hn ↦ hn.1 (hr.restrict hKN)).2
  obtain ⟨H, hH, -, hdir, hmeet⟩ := I.exists_stage_filter hb hbf hlim.2.2 hα
    (h.good hα) hG hused.symm
  refine ⟨H ∩ c, inter_mem hH (hKN (hsub hc)), fun _ hx ↦ (ZFSet.mem_inter.mp hx).2,
    directed h0 hr hdir, fun i hi ↦ ?_⟩
  have hiK := trans (hsub hc) hi
  have hD : ZFSet.sep (fun x ↦ ZFSet.pair i x ∈ E) c ∈ (M.extend _ hK).carrier :=
    sep_mem_of_definable (by zfdef) (hsub hc)
  obtain ⟨x, hx, hmem⟩ := hmeet _ hD fun y hy ↦ by
    obtain ⟨z, hz, h1, h2⟩ := hd i hi _ (ret_mem (a := y) h0)
    refine ⟨z, ZFSet.mem_sep.mpr ⟨hz, h1⟩, hCW hz, ?_⟩
    rw [pair_mem_pad h0, ret_of_mem hz]
    exact ⟨hCW hz, hy, h2⟩
  exact ⟨x, ZFSet.mem_inter.mpr ⟨hx, (ZFSet.mem_sep.mp hmem).1⟩, (ZFSet.mem_sep.mp hmem).2⟩

assert_standard_axioms Book.martin

end TopologyByExample.Forcing.PaddedMartin
