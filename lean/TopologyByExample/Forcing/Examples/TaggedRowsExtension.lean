/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsRepresented
public import TopologyByExample.Forcing.Cardinals.Injection

/-!
# The matrix extension has the row principle

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

variable {M : CTM.{0}} {p : ForcingPoset M.carrier} {G : Set ZFSet.{0}}
  {I D C U K B W : ZFSet.{0}}

theorem base (hG : IsGeneric p G) (hc : C ∈ M.carrier)
    (hcl : Closed p.P p.le M.carrier ZFSet.omega)
    (h : Next M.carrier ZFSet.omega C) : Next (M.extend p hG).carrier ZFSet.omega C :=
  ⟨⟨h.1.1, fun i hi ↦ lift_inj hG (h.1.2 i hi)⟩,
    fun hn ↦ h.2 (old (sigma_closed hcl) hG hc (subset_genericExtension p hG.one_mem hc)
      (fun _ hx ↦ hx) hn).2⟩

theorem successor (hG : IsGeneric p G) (hc : C ∈ M.carrier) (hu : U ∈ M.carrier)
    (hi : I ∈ M.carrier) (hk : K ∈ M.carrier)
    (hb : Below M.carrier U I) (h : Collapse M.carrier C U p.P p.le K)
    (hl : Blocks M.carrier C I p.P p.le) : Next (M.extend p hG).carrier C I := by
  have sub : M.carrier ⊆ (M.extend p hG).carrier := subset_genericExtension p hG.one_mem
  exact ⟨⟨hb.1, fun i hh ↦ hasInjectionIn_trans (sub (TransitiveModel.trans hi hh))
    (sub hu) (sub hc) (lift_inj hG (hb.2 i hh)) (onto hG hc hu hk h)⟩, large hG hc hi hl⟩

theorem extension (h : Frame M.carrier ZFSet.omega) :
    ∃ N : CTM.{0}, Statement N.carrier ZFSet.omega := by
  obtain ⟨C, hc, U, hu, I, hi, D, hd, P, hp, L, hl, t, ht, B, hb, K, hk,
    h₁, h₂, ho, hcl, h₃, h₄, hco, hh, hca⟩ := h
  obtain ⟨p, rfl, rfl⟩ := poset_of_ordered hp hl ht ho
  obtain ⟨G, hG, -⟩ := exists_generic M p p.one_mem_P
  have sub := subset_genericExtension p hG.one_mem
  obtain ⟨W, hw, hs⟩ := selected_in hG (prod_mem hd hi) hb
  obtain ⟨hh', ha⟩ := rows hG hh hs
  exact ⟨M.extend p hG, C, sub hc, I, sub hi, D, sub hd, W, hw, base hG hc hcl h₁,
    successor hG hc hu hi hk h₂ hco h₃, large hG hi hd h₄, hh', ha,
    capture hG hi hd hcl hh.1 hs hca⟩

end TopologyByExample.Forcing.TaggedRows
