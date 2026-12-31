/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Traces
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FreeBook.Hulls
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.SplittingCompacta.Extension
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Splitting with supports in iterations with presentations

Use the rows of stage bits indexed by ω₂. Simultaneously changing bits off three submodels
gives the splitting property. A family of hulls provides the required supports of initial
restrictions, including supports of entire countable relations. The only cardinal bound
needed for the final principle is that the extension have continuum at most ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel Book
open TopologyByExample.Forcing.SplittingCompacta

variable {M : CTM.{u}} {B : Book M} {A : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "κ" => aleph2In M.carrier
local notation "W" => aleph1In M.carrier
local notation "P" => B.poset B.index_top

/-- Without any hypothesis on the continuum, the rows indexed by ω₂ admit supports. -/
theorem hasSupports (h : B.HasPresentations A) (good : ∀ β ∈ κ, B.Good β)
    (hg : IsGeneric P G) :
    ∃ r ∈ (M.extend P hg).carrier, ∃ N ∈ (M.extend P hg).carrier,
      HasSupportsIn (M.extend P hg).carrier ZFSet.omega W κ r N := by
  let V := (M.extend P hg).carrier
  have hsub : M.carrier ⊆ V := subset_genericExtension P hg.one_mem
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  have he : aleph1In V = W := ccc_aleph1In_eq M P hccc hg
  have hw : W ∈ M.carrier := aleph1In_mem
  have hκ : κ ∈ M.carrier := aleph2In_mem
  obtain ⟨f, hf, hi⟩ := hasInjectionIn_infinite_ord_prod_omega hκ isOrdinal_aleph2In
    (omega_subset_alephNatIn 2)
  obtain ⟨H, hH, hm, hc⟩ := exists_hulls B h.mem hf
    (funsIn_mem (prod_mem hw hw) (antichainsIn_mem P))
  obtain ⟨N, hN, hn⟩ := exists_relation hg hH
  refine ⟨_, rows_mem hg hf, N, hN, ?_, hn.splitting hH hm h good hf hi, ?_⟩
  · intro E hE hEr hEc
    obtain ⟨d, hd, hb⟩ := SplittingCompacta.exists_bound (V := V)
      (R := fun z η ↦ ∃ x ∈ η, ∃ y ∈ η, z = ZFSet.pair x y) (by zfdef) hE hEc (by
        intro z hz
        obtain ⟨x, hx, y, hy, rfl⟩ := hEr z hz
        rw [he]
        obtain ⟨γ, hγ, hxγ, hyγ⟩ := exists_mem_aleph1In_above hx hy
        exact ⟨γ, hγ, x, hxγ, y, hyγ, rfl⟩)
    rw [he] at hd
    obtain ⟨a, _, _, ht⟩ := hn.stages (fun K hk ↦ (hm K hk).2) hc hE
    obtain ⟨δ, hδ, hdδ, _, C, hC, hs, hc, hm, _⟩ := ht _ (hsub (idFunc_mem hw))
      (isBijection_idFunc _).2.1 d hd
    have ho := (isOrdinal_aleph1In.mem hδ).isTransitive
    have eq : E ∩ ZFSet.prod δ δ = E := by
      ext z
      refine ZFSet.mem_inter.trans (and_iff_left_of_imp fun hz ↦ ?_)
      obtain ⟨η, hη, x, hx, y, hy, rfl⟩ := hb z hz
      have hηδ := ho _ hdδ hη
      exact ZFSet.pair_mem_prod.mpr ⟨ho _ hηδ hx, ho _ hηδ hy⟩
    exact ⟨C, hC, hs, hc, eq ▸ hm⟩
  intro Z hZ hr
  obtain ⟨a, ha, haf, ht⟩ := hn.stages (fun K hk ↦ (hm K hk).2) hc hZ
  refine ⟨a, ha, haf, fun g hg hgf ↦ ?_⟩
  obtain ⟨δ, hδ, h0, hcl, C, hC, _, _, hm, hb⟩ := ht g hg hgf _
    (omega_subset_aleph1In ZFSet.omega_zero)
  have hδv := hsub (trans hw hδ)
  refine ⟨δ, hδ, ⟨_, h0⟩, fun ξ hξ η _ hη ↦ ?_, C, hC, _,
    inter_mem hZ (prod_mem hδv hδv), hm, fun z hz ↦ hr z (ZFSet.mem_inter.mp hz).1, hb,
    fun u hu v hv ↦ ?_⟩
  · exact (pair_mem_iff_apply_eq hgf (isOrdinal_aleph1In.isTransitive _ hδ hξ)).mp hη ▸ hcl ξ hξ
  rw [ZFSet.mem_inter]
  exact and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩)

/-- Good iterations with presentations force splitting with supports as soon as the
extension has continuum at most ℵ₂. -/
theorem supportedSplittingIn (h : B.HasPresentations A) (good : ∀ β ∈ κ, B.Good β)
    (hg : IsGeneric P G)
    (hc : HasInjectionIn (M.extend P hg).carrier (powersetIn (M.extend P hg).carrier ZFSet.omega)
      (aleph2In (M.extend P hg).carrier)) :
    SupportedSplittingIn (M.extend P hg).carrier := by
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨r, hr, N, hN, hs⟩ := hasSupports h good hg
  rw [ccc_aleph2In_eq M P hccc hg] at hc
  refine ⟨κ, subset_genericExtension P hg.one_mem aleph2In_mem, r, hr, N, hN, hc, ?_⟩
  rwa [ccc_aleph1In_eq M P hccc hg]

assert_standard_axioms supportedSplittingIn

end TopologyByExample.Forcing.FreeBook
