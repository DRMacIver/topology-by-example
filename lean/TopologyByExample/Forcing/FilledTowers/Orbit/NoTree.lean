/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Stages
import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Identity
import TopologyByExample.Forcing.FilledTowers.Orbit.Transport
import TopologyByExample.Forcing.HechlerSplitting.Shift
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.PnRows.SouslinCode
import TopologyByExample.Forcing.Preservation.CCC

/-!
# Specialising every candidate Souslin order

A Souslin tree in the final extension would give a Souslin order on
the first uncountable ordinal. The assertion that a relation is either
full or a Souslin order is downward absolute. Thus one can use a name
that satisfies this assertion in every sufficiently late intermediate
extension, including those obtained by translating the generic filter.
A stage specialising the forest of all these translates then destroys
the original Souslin order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Book PnRows

namespace Follows

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {β R X : ZFSet.{u}}
  {G : Set ZFSet.{u}} (h : Follows c B)
include h

theorem active (hβ : β ∈ aleph2In M.carrier)
    (hg : IsGeneric (B.poset (B.index_lt hβ)) G)
    (hr : c.Tables (B.ext β G) (aleph1In M.carrier) β (B.gset β G) R X)
    (hf : c.proposal β ∈ fsNicePreorders M.carrier)
    (ha : ∀ H, IsGeneric (B.poset (B.index_lt hβ)) H →
      Forest.Admissible (B.ext β H) (aleph1In M.carrier)
        (fsEvalRel M.carrier (c.proposal β) (B.gset β H))) :
    Forest.Active (B.ext β G) (aleph1In M.carrier) c.C R := by
  intro g h0
  have hi := B.index_lt hβ
  have ht := h.carries β g h0
  obtain ⟨H, hh, hp⟩ := h.exists_image h0 ht hi hg
  have he := (h.recover ht hi hg hh hp h0).1
  have := ext_model hi hh
  refine ⟨fsEvalRel M.carrier (c.proposal β) (B.gset β H), ?_, ?_,
    fun z hz ↦ (h.evaluated hβ hg hr h0 hh hp hz).symm⟩
  · rw [he]
    exact fsEvalRel_mem_ext (subset_ext hi hh) hf (gset_mem_ext hi hh)
  rw [he]
  exact ha H hh

/-- With specialisation enabled the iteration leaves no Souslin tree. -/
theorem noTree (hlists : c.Lists M) (hs : c.switch ≠ ∅) (hg : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hg).carrier := by
  rintro ⟨T, ht, hT⟩
  have := ext_model B.index_top hg
  have h₁ := ccc_aleph1In_eq M _ (B.hasCCC B.index_top) hg
  obtain ⟨D, hd, hD⟩ := exists_souslinOrder ht hT
  rw [h₁] at hD
  let O := aleph1In M.carrier
  have ho : O ∈ M.carrier := aleph1In_mem
  have hs' : D ⊆ ZFSet.prod O O := by
    intro z hz
    obtain ⟨x, hx, y, hy, rfl, -⟩ := hD.lt z hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  let σ (n : ℕ) := if n = 0 then O else ZFSet.prod O O
  have hm (n) : σ n ∈ M.carrier := by
    unfold σ
    split
    exacts [ho, prod_mem ho ho]
  have hφ := (PureDelta0.eq 0 2).toPureFormula.or (pureFormula_isSouslinOrder.{u} 1 0)
  obtain ⟨F, hf, γ, hγ, hl⟩ := FilteredBook.exists_name B.mem B.func hφ hm
    (fun _ _ h _ _ h' ↦ h'.imp_right fun h'' ↦ IsSouslinOrder.anti h'' h)
    (fun _ _ _ _ ↦ .inl rfl) hg hd hs' (.inr hD)
  obtain ⟨β, hβ, hγβ, hu, hu', he, htag⟩ := hlists _ hf _ (zfNat_mem_omega 2) _ hγ
  have hq : c.Task β := fun h ↦ (by decide : 2 ≠ 1)
    (zfNat_injective (show zfNat 2 = zfNat 1 from htag.symm.trans h))
  have hsp : c.Special β := ⟨hs, .inl fun h ↦ (by decide : 2 ≠ 0)
    (zfNat_injective (show zfNat 2 = zfNat 0 from htag.symm.trans h))⟩
  have hi := B.index_lt hβ
  have hsub := B.subset_of_mem B.index_top hβ
  have hk := res_generic B.index_top hi hsub hg
  have := ext_model hi hk
  have hbase := subset_ext hi hk
  obtain ⟨R, hr, X, -, ht, hw⟩ := h.coding _ hβ ⟨hu, hu', hq⟩ _ hk
  obtain ⟨ha, hv⟩ := hl β hβ hγβ
  have hact := h.active hβ hk ht (he.symm ▸ hf) (by
    rw [he]
    intro H hh
    rcases ha H hh with hfull | hs
    · exact .inl hfull
    right
    have := ext_model hi hh
    change IsSouslinOrder (B.ext β H) (aleph1In M.carrier) _ at hs
    have e : aleph1In (B.ext β H) = aleph1In M.carrier :=
      ccc_aleph1In_eq M _ (B.hasCCC hi) hh
    rw [← e] at hs ⊢
    exact hs.indexTree)
  apply (hw.special hsp).destroys h.table h.layout.stage hact (hbase ho)
    (hbase h.group) (hbase h.inside.stage) (hbase h.codes) hr
    (coord_generic B.index_top hg hβ (h.good hβ)) (ext_res_subset B.index_top hi hsub hg)
    (coord_mem_ext B.index_top hg hβ) h₁.symm _ hD
  intro z hz
  rw [h.identity hβ hk ht hz, he, ← hv]
  rfl

end Follows

end TopologyByExample.Forcing.MixedTower.Orbit
