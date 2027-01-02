/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferLabels
public import TopologyByExample.Forcing.HechlerSplitting.Coupling
public import TopologyByExample.Forcing.HechlerSplitting.Twin
import TopologyByExample.Forcing.HechlerSplitting.Matched
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Reading a generic filter from the stems of its coordinates

A generic filter for an iteration of coded copies of Hechler forcing can be computed in every
transitive model that contains an initial part of the filter and the stems of the later
coordinates. The computation is a recursion on the stages. The recursion generalises
`Book.ext_subset_of_read` to arbitrary models.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel Hechler

variable {M : CTM.{u}} {B : Book M} {C α β γ : ZFSet.{u}} {G : Set ZFSet.{u}}
  {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A generic filter belongs to a transitive model if the later coordinates can be computed there
from the earlier parts of the filter. -/
theorem gset_mem_of_read (hMV : M.carrier ⊆ V) (hγ : B.Index γ)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable3 V R) (α : ZFSet.{u})
    (hα : B.Index α) (hs : γ ⊆ α) (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset hα) G)
    (hk : B.gset γ (B.res G γ) ∈ V)
    (hr : ∀ β ∈ α, γ ⊆ β → ∀ ζ ∈ aleph1In M.carrier, ∀ S ∈ V,
      (∀ t ∈ fsDomain M.carrier β, t ∈ S ↔ t ∈ G) → (R S β ζ ↔ ζ ∈ B.coord G β)) :
    B.gset α G ∈ V := by
  induction α using ZFSet.inductionOn generalizing G with
  | h α ih =>
  have hO1 := B.index_ordinal hα
  have hOγ := B.index_ordinal hγ
  obtain ⟨O, hOd⟩ : ∃ O, O = aleph1In M.carrier := ⟨_, rfl⟩
  have hO : O ∈ V := hOd ▸ hMV aleph1In_mem
  obtain ⟨P, hP⟩ : ∃ P, P = fsDomain M.carrier α := ⟨_, rfl⟩
  have hPV : P ∈ V := hP ▸ hMV (fsDomain_mem (B.index_mem hα))
  have hαV := hMV (B.index_mem hα)
  have hγV := hMV (B.index_mem hγ)
  have hKγ := res_generic hα hγ hs hG
  have h0 {p} : restrict p γ ∈ B.gset γ (B.res G γ) ↔ restrict p γ ∈ B.res G γ := mem_gset hγ hKγ
  obtain ⟨k, hkd⟩ : ∃ k, k = B.gset γ (B.res G γ) := ⟨_, rfl⟩
  rw [← hkd] at hk h0
  have hdom {ε p : ZFSet.{u}} (hε : ε ∈ α) :
      p ∈ fsDomain M.carrier ε ↔ p ∈ fsDomain M.carrier α ∧ dom p ⊆ ε :=
    mem_fsDomain_iff_dom_subset (B.index_mem (B.index_of_mem hα hε)) (B.index_mem hα)
      (B.subset_of_mem hα hε)
  let E (S p : ZFSet.{u}) := restrict p γ ∈ k ∧ ∀ β ∈ α, γ ⊆ β → ∀ ζ ∈ O,
    ZFSet.pair β ζ ∈ p → R S β ζ
  have hE {S p : ZFSet.{u}} (hSV : S ∈ V) (hp : p ∈ fsDomain M.carrier α)
      (hS : ∀ β ∈ dom p, ∀ t ∈ fsDomain M.carrier β, t ∈ S ↔ t ∈ G) : E S p ↔ p ∈ G := by
    constructor
    · rintro ⟨hr', hall⟩
      refine (mem_iff_coord hα hG hp).mpr fun β ζ hβζ ↦ ?_
      have he := pair_mem_condition hα hp hβζ
      by_cases hβγ : β ∈ γ
      · exact mem_coord.mpr ⟨he.2.1, _, (h0.mp hr').1, pair_mem_restrict.mpr ⟨hβζ, hβγ⟩⟩
      have hγβ := ((hO1.mem he.1).notMem_iff_subset hOγ).mp hβγ
      exact (hr β he.1 hγβ ζ he.2.1 S hSV (hS β he.2.2.1)).mp
        (hall β he.1 hγβ ζ (hOd ▸ he.2.1) hβζ)
    · intro hpG
      exact ⟨h0.mpr (restrict_mem_res hα hγ hs hG hpG), fun β hβ hs ζ hζ hβζ ↦
        (hr β hβ hs ζ (hOd ▸ hζ) S hSV (hS β (mem_dom.mpr ⟨ζ, hβζ⟩))).mpr
          (mem_coord.mpr ⟨hOd ▸ hζ, p, hpG, hβζ⟩)⟩
  let Good (S ε : ZFSet.{u}) := ∀ p ∈ P, dom p ⊆ ε → (p ∈ S ↔ E S p)
  have hgood {S ε : ZFSet.{u}} (hSV : S ∈ V) (hε : ε ∈ α) (hS : Good S ε) :
      ∀ β, β ∈ insert ε ε → ∀ t ∈ fsDomain M.carrier β, t ∈ S ↔ t ∈ G := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
    intro hβ t ht
    have hβα : β ∈ α := by
      rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
      exacts [hε, hO1.isTransitive _ hε h]
    have hβε : β ⊆ ε := by
      rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
      exacts [fun _ h ↦ h, (hO1.mem hε).isTransitive _ h]
    obtain ⟨htα, htβ⟩ := (hdom hβα).mp ht
    rw [hS t (hP ▸ htα) (htβ.trans hβε)]
    exact hE hSV htα fun δ hδ ↦ ih δ (htβ hδ) (ZFSet.mem_insert_of_mem _ (hβε (htβ hδ)))
  -- the earlier parts of the filter belong to the model
  have hex (β : ZFSet.{u}) (hβ : β ∈ α) (hγβ : γ ⊆ β) : ∃ S ∈ V, Good S β := by
    have hi := B.index_of_mem hα hβ
    have hsub := B.subset_of_mem hα hβ
    have hK := res_generic hα hi hsub hG
    have hS := ih β hβ hi hγβ _ hK (by rw [res_res hi hγ hγβ, ← hkd]; exact hk)
      fun β' hβ' hγβ' ζ hζ S hSV hS ↦ by
        have hi' := B.index_of_mem hi hβ'
        rw [coord_res hα hi hsub hG hβ']
        exact hr β' (hsub hβ') hγβ' ζ hζ S hSV fun t ht ↦ (hS t ht).trans
          ⟨And.left, fun h ↦ ⟨h, domain_mono hi hi' (B.subset_of_mem hi hβ') ht⟩⟩
    refine ⟨_, hS, fun p hp hpβ ↦ ?_⟩
    have hpα : p ∈ fsDomain M.carrier α := hP ▸ hp
    have hpd := (hdom hβ).mpr ⟨hpα, hpβ⟩
    have hag (t) (ht : t ∈ fsDomain M.carrier β) : t ∈ B.gset β (B.res G β) ↔ t ∈ G :=
      (mem_gset hi hK).trans ⟨And.left, fun h ↦ ⟨h, ht⟩⟩
    rw [hag p hpd, hE hS hpα fun β' hβ' t ht ↦ hag t
      (domain_mono hi (B.index_of_mem hi (hpβ hβ')) (B.subset_of_mem hi (hpβ hβ')) ht)]
  have he : B.gset α G = ZFSet.sep (fun p ↦ restrict p γ ∈ k ∧ ∀ β ∈ α, γ ⊆ β → ∀ ζ ∈ O,
      ZFSet.pair β ζ ∈ p → ∃ S ∈ V, Good S β ∧ R S β ζ) P := by
    ext p
    rw [mem_gset hα hG, ZFSet.mem_sep, hP]
    constructor
    · intro hp
      refine ⟨hG.subset hp, h0.mpr (restrict_mem_res hα hγ hs hG hp), fun β hβ hγβ ζ hζ hβζ ↦ ?_⟩
      obtain ⟨S, hSV, hS⟩ := hex β hβ hγβ
      exact ⟨S, hSV, hS, (hr β hβ hγβ ζ (hOd ▸ hζ) S hSV
        (hgood hSV hβ hS β (ZFSet.mem_insert _ _))).mpr
          (mem_coord.mpr ⟨hOd ▸ hζ, p, hp, hβζ⟩)⟩
    · rintro ⟨hp, hr', hall⟩
      refine (mem_iff_coord hα hG hp).mpr fun β ζ hβζ ↦ ?_
      have he := pair_mem_condition hα hp hβζ
      by_cases hβγ : β ∈ γ
      · exact mem_coord.mpr ⟨he.2.1, _, (h0.mp hr').1, pair_mem_restrict.mpr ⟨hβζ, hβγ⟩⟩
      have hγβ := ((hO1.mem he.1).notMem_iff_subset hOγ).mp hβγ
      obtain ⟨S, hSV, hS, hR⟩ := hall β he.1 hγβ ζ (hOd ▸ he.2.1) hβζ
      exact (hr β he.1 hγβ ζ he.2.1 S hSV (hgood hSV he.1 hS β (ZFSet.mem_insert _ _))).mp hR
  rw [he]
  exact sep_mem_of_definable (by zfdef [hd]) hPV

/-- **Reading a filter.** Let `T` contain the stems of the coordinates from the stage `γ` on. A
transitive model with `T` and the part of the generic filter below `γ` contains the filter. -/
theorem gset_mem_of_stems (h : B.IsCoded C) (hα : B.Index α) (hγ : B.Index γ) (hs : γ ⊆ α)
    (hG : IsGeneric (B.poset hα) G) (hMV : M.carrier ⊆ V) (hk : B.gset γ (B.res G γ) ∈ V)
    {T : ZFSet.{u}} (hT : T ∈ V) (hST : ∀ β ∈ α, γ ⊆ β → ∀ s ∈ natSeqs.{u},
      ZFSet.pair β s ∈ T ↔ s ∈ codedStems C (B.coord G β)) : B.gset α G ∈ V := by
  obtain ⟨F, hFM, hF⟩ := exists_flat B hα
  have hFV := hMV hFM
  have hCV := hMV h.mem
  obtain ⟨O, hOd⟩ : ∃ O, O = aleph1In M.carrier := ⟨_, rfl⟩
  have hO : O ∈ V := hOd ▸ hMV aleph1In_mem
  have hFS : natSeqs.{u} ∈ V := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  refine gset_mem_of_read hMV hγ (R := fun S β ζ ↦ Respects O C
    (fun ξ n ↦ ∃ t ∈ S, ZFSet.pair (ZFSet.pair (ZFSet.pair β ξ) n) t ∈ F)
      (fun s ↦ ZFSet.pair β s ∈ T) ζ) (by unfold Respects Below snoc; zfdef) α hα hs G hG hk
    fun β hβ hγβ ζ hζ S _ hS ↦ ?_
  subst hOd
  have hi := B.index_of_mem hα hβ
  have hsub := B.subset_of_mem hα hβ
  have hK := res_generic hα hi hsub hG
  have := ext_model hi hK
  obtain ⟨e, he, hc⟩ := h.copy' (B.index_subset hα hβ) hK rfl
  refine mem_iff_respects hc (coord_generic hα hG hβ (h.good _ (B.index_subset hα hβ)))
    (subset_ext hi hK aleph1In_mem) he hζ (fun n hn ↦ ?_) (hST β hβ hγβ)
  rw [rel_eq_relAt, relAt, mem_fsEvalRel]
  constructor
  · rintro ⟨t, htS, ht⟩
    obtain ⟨h1, h2⟩ := (hF β hβ ζ hζ n hn t).mp ht
    exact ⟨hζ, hn, t, h2, (mem_gset hi hK).mpr ⟨(hS t h1).mp htS, h1⟩⟩
  · rintro ⟨-, -, t, h2, htK⟩
    obtain ⟨h3, h1⟩ := (mem_gset hi hK).mp htK
    exact ⟨t, (hS t h1).mpr h3, (hF β hβ ζ hζ n hn t).mpr ⟨h1, h2⟩⟩

assert_standard_axioms gset_mem_of_stems

end TopologyByExample.Forcing.Book
