/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.ReadDecisions
public import TopologyByExample.Forcing.FreeBranches.RealiseDecisions
public import TopologyByExample.Forcing.FreeBranches.ReflectDecisions
public import TopologyByExample.Forcing.Boolean.Product.Extension
import TopologyByExample.Forcing.Preservation.ClosedCCC
import TopologyByExample.Forcing.FreeBranches.Order

/-!
# Preserving a thin relation when adding a closed factor

Let a ccc forcing add a thin relation. A countably closed forcing over
the original ground model can be run first without spoiling thinness
in the product extension. We use countable closure only before the ccc
forcing, where it reflects the finite tests on tables of decisions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G K : Set ZFSet.{u}}
  {S : ZFSet.{u}}

/-- A thin relation in a ccc extension stays thin after taking a product
with a countably closed forcing. -/
theorem thin_ccc_preserved (hc : IsCountablyClosedIn M.carrier Q) (hg : IsGeneric Q G)
    (hp : HasCCC M.carrier P) (hk : IsGeneric (P.after hg) K)
    (hs : FreePoset.Thin (M.extend _ hk.of_lift).carrier S) :
    FreePoset.Thin ((M.extend Q hg).extend _ hk).carrier S := by
  have sub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hs' : (M.extend P hk.of_lift).carrier ⊆ ((M.extend Q hg).extend _ hk).carrier := by
    obtain ⟨hk₀, hg', he⟩ := Product.commute hg hk
    rw [he]
    exact subset_genericExtension _ hg'.one_mem
  have hpc := ((isCountablyClosedIn_iff_isSigmaClosed Q).mp hc).lift_hasCCC hp hg
  have hw := aleph1In_mem (M := M.carrier)
  have h₀ := ccc_aleph1In_eq M P hp hk.of_lift
  have h₁ := (ccc_aleph1In_eq _ _ hpc hk).trans (countablyClosed_aleph1In_eq M Q hc hg)
  have he := h₁.trans h₀.symm
  refine ⟨hs' hs.mem, he.symm ▸ hs.sub, ?_, fun c hm hf ↦ ?above⟩
  case above =>
    rw [he] at hf ⊢
    obtain ⟨hsu, hfi⟩ := (finitePartIn_iff hm).mp hf
    have hcm := mem_of_mem_finSubsetsIn aleph1In_mem
      (mem_finSubsetsIn_of_finite aleph1In_mem hfi hsu)
    exact hs.above c hcm ((finitePartIn_iff hcm).mpr ⟨hsu, hfi⟩)
  intro A hA hAw hb
  by_contra hnc
  have hu := unbounded_of_uncountable_aleph1 hA hAw hnc
  rw [h₁] at hu hAw hb
  obtain ⟨E, hE, hm, hd⟩ := exists_decisions M P hk.of_lift hs.mem (prod_mem hw hw)
  have hread (x) (hx : x ∈ aleph1In M.carrier) (b) (hb : b ∈ aleph1In M.carrier) :=
    hd _ (ZFSet.pair_mem_prod.mpr ⟨hx, hb⟩)
  obtain ⟨D, hD, p, hpk, hr, hl⟩ := read_decisions hk (sub hw) (sub hE) hm hread hA
    (fun α ha ↦ by
      obtain ⟨x, hx, hax⟩ := hu α ha
      exact ⟨x, hAw hx, hax, hx⟩) hb
  obtain ⟨Y, hY, hys, hr, hl⟩ := reflect_decisions hc hg hpc hE (hk.subset hpk) hD hr
    (fun c hc ↦ hl c (by
      rw [← finSubsetsIn_eq_of_subset sub (prod_mem P.P_mem hw)] at hc
      exact hc))
  obtain ⟨B, hB, hbw, hbu, hbd⟩ := realise_decisions hk.of_lift hw hE hread hpk hY hys hr hl
  rw [← h₀] at hbw hbu hbd
  obtain ⟨δ, hδ, h⟩ := exists_bound_of_isCountableIn_aleph1 hB hbw (hs.bounded B hB hbw hbd)
  obtain ⟨a, ha, hδa⟩ := hbu δ hδ
  exact ZFSet.mem_asymm hδa (h a ha)

end TopologyByExample.Forcing.FreeBranches
