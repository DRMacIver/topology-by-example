/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.RowBook
public import TopologyByExample.Forcing.PnRows.RowMartin
public import TopologyByExample.Forcing.PnRows.SouslinCode
public import TopologyByExample.Forcing.CoveredNodes.CentredBook
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.MixedIteration.Book

/-!
# An iteration with Martin's axiom for σ-centred posets and without Souslin trees

Consider a finite support iteration of length `ω₂` in which each name for a relation is listed at
arbitrarily late stages. If each listed Souslin order is destroyed by the iterand of its stage, then
there are no Souslin trees in the last model. Together with the σ-centred orders this gives models
of Martin's axiom for σ-centred posets without Souslin trees, in which the principle of finite
covers for compact L-spaces holds. It is a hypothesis that the iterations can be continued by
iterands which destroy a given Souslin order.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs SubOstaszewski
open TopologyByExample.Forcing.CompactLSpaces

variable {M : CTM.{u}}

/-- The poset on `O` given by a preorder with greatest element `∅`. -/
noncomputable def preorderPoset {N : Set ZFSet.{u}} [TransitiveModel N] {O R : ZFSet.{u}}
    (hO : O ∈ N) (h0 : ∅ ∈ O) (hR : R ∈ N) (hs : R ⊆ ZFSet.prod O O)
    (hr : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R) (ht : ∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) :
    ForcingPoset N where
  P := O
  le := R
  one := ∅
  P_mem := hO
  le_mem := hR
  one_mem := empty_mem N
  one_mem_P := h0
  le_subset := hs
  le_refl := hr
  le_trans := fun x y z h1 h2 ↦ htr x y z h1 h2
  le_one := ht

/-- **No Souslin trees.** If an iteration destroys each listed relation which is a Souslin order,
and if each name is listed at arbitrarily late stages, then there are no Souslin trees in the last
model. -/
theorem not_existsBinarySouslinTreeIn_of_destroys (B : Book M) {c : ZFSet.{u}}
    (hgood : ∀ α ∈ aleph2In M.carrier, B.Good α)
    (hlate : ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
      ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        IsSouslinOrder (M.extend _ hK).carrier (aleph1In M.carrier) (B.listed (B.index_lt hα) F K) →
          Destroys (M.extend _ hK).carrier (Avoid.env (B.rel hα K)
            (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c))
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  rintro ⟨T, hT, hTS⟩
  have h2o := isOrdinal_aleph2In (M := M.carrier)
  have h1 := aleph1In_mem (M := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  let N := (M.extend _ hG).carrier
  have hNT : TransitiveModel N := (M.extend _ hG).model
  have h1N : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨S, ⟨σ, hσ, hσn, rfl⟩, hS⟩ := exists_souslinOrder hT hTS
  change IsSouslinOrder N (aleph1In N) _ at hS
  rw [h1N] at hS
  have hSs : val G σ ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := fun z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := hS.lt z hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  obtain ⟨F, hF, hFσ⟩ := FilteredBook.exists_nice B.mem B.func hσ hσn
  obtain ⟨α₀, hα₀, hFs⟩ := fsNicePreorder_support_bound hF
  obtain ⟨α, hα, hα₀α, htask⟩ := hlate F hF α₀ hα₀
  have hK := FilteredBook.isGeneric_stage M B.mem B.func hα hG
  have ht := htask _ hK
  have hval : B.listed (B.index_lt hα) F {p | p ∈ G ∧ p ∈ fsDomain M.carrier α} = val G σ :=
    (FilteredBook.evalRel_eq B.mem B.func hα hα₀ ((h2o.mem hα).isTransitive _ hα₀α) hFs hG hK
      rfl).trans (hFσ G hG hSs)
  rw [hval] at ht
  let N' : CTM := M.extend _ hK
  have hN'T : TransitiveModel N'.carrier := N'.model
  have h1K : aleph1In N'.carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK
  have hsK : M.carrier ⊆ N'.carrier := subset_genericExtension _ hK.one_mem
  have hKN : N'.carrier ⊆ N :=
    Book.extend_mono B.index_top (B.index_lt hα) (h2o.isTransitive _ hα) hG hK
  have hSK : IsSouslinOrder N'.carrier (aleph1In M.carrier) (val G σ) := hS.anti hKN
  have hadd := (ht hSK).2 hSK
  have hRs : B.rel hα {p | p ∈ G ∧ p ∈ fsDomain M.carrier α} ⊆
      ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := by
    unfold Book.rel fsEvalRel
    exact ZFSet.sep_subset
  have hcc := (B.good_iff hα).mp (hgood α hα) _ hK
  -- the iterand as a poset, and its generic filter
  have hRK : B.rel hα {p | p ∈ G ∧ p ∈ fsDomain M.carrier α} ∈ N'.carrier :=
    fsEvalRel_mem_ext (N := N'.carrier) hsK (Book.name_mem (B := B) hα)
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  let Q : ForcingPoset N'.carrier := preorderPoset (hsK h1) h0 hRK hRs hcc.refl hcc.top hcc.trans
  have hQc : HasCCC N'.carrier Q := fun A hA h ↦ hcc.ccc A hA h.1 h.2
  obtain ⟨H, hH, hHs, hH0, hHu, hHd, hHm⟩ :=
    b3_fsIter_stage_generic_filter M B.mem B.func hα (hgood α hα) hG
  have hHg : IsGeneric Q {x | x ∈ H} :=
    { subset := fun x hx ↦ hHs hx
      one_mem := hH0
      upward := fun p q hp hq hpq ↦ hHu p hp q hq hpq
      directed := fun p q hp hq ↦ hHd p hp q hq
      meets_dense := fun D hD hDd ↦ hHm D hD fun ξ hξ ↦ by
        obtain ⟨η, hη, h⟩ := hDd ξ hξ
        exact ⟨η, hη, (ZFSet.pair_mem_prod.mp (hRs h)).1, h⟩ }
  have hgs : genericSet Q {x | x ∈ H} = H := ZFSet.ext fun x ↦ mem_genericSet hHg.subset
  have hLN : (N'.extend Q hHg).carrier ⊆ N :=
    genericExtension_subset_of_mem Q hHg.subset hKN (hgs.symm ▸ hH)
  refine not_isSouslinOrder_of_adds (N := N') (Q := Q) (S := val G σ) h1K.symm hQc ?_ hHg ?_
  · rw [h1K]
    exact hadd
  · rw [ccc_aleph1In_eq N' Q hQc hHg, h1K]
    exact hS.anti hLN

/-- **The iteration of the row.** Let `S` be a set of nodes in a model of the generalised continuum
hypothesis. Suppose that below each condition of a stage the iteration can be continued by an
iterand which destroys the listed relation if it is a Souslin order, such that the next stage has
the property of centred families. Then there is an iteration in whose last model Martin's axiom for
σ-centred posets holds, `2 ^ ω = 2 ^ ω₁ = ω₂`, there are no Souslin trees, and the principle of
finite covers holds. -/
theorem exists_row_iteration {S : ZFSet.{u}} (hS : IsGroundNodes M.carrier S)
    (hGCH : GCHIn M.carrier) {c : ZFSet.{u}} (hc : c ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
      HasCentred M (NodeClass M S) (B.poset (B.index_lt hα)) → ∀ F₀ ∈ fsNicePreorders M.carrier,
        ∀ p ∈ (B.poset (B.index_lt hα)).P, ∃ p', (B.poset (B.index_lt hα)).Le p' p ∧
          ∃ B' : Book M, (∀ β ∈ α, apply B'.f β = apply B.f β) ∧ B'.Good α ∧
            (∀ K, ∀ hK : IsGeneric (B'.poset (B'.index_lt hα)) K, p' ∈ K →
              Destroys (M.extend _ hK).carrier (Avoid.env (B'.rel hα K)
                (B'.listed (B'.index_lt hα) F₀ K) (aleph1In M.carrier) c)) ∧
            HasCentred M (NodeClass M S) (B'.poset (B'.index_succ hα))) :
    ∃ B : Book M, ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
      MartinAxiomSigmaCentredIn (M.extend _ hG).carrier ∧
        ContinuumEqAleph2In (M.extend _ hG).carrier ∧
          PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
            ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier ∧
              CoveredNodesIn (M.extend _ hG).carrier := by
  obtain ⟨B, h1, h2, h3⟩ := exists_row_book hS hGCH pureFormula_destroys hc hex
  refine ⟨B, fun G hG ↦ ?_⟩
  obtain ⟨h4, h5, h6⟩ := martinAxiom_of_centred_book hGCH B h2 (fun F hF γ hγ ↦ by
    obtain ⟨α, hα, hγα, h⟩ := h3 F hF γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (h K hK).centred⟩) hG
  exact ⟨h4, h5, h6, not_existsBinarySouslinTreeIn_of_destroys (c := c) B h2 (fun F hF γ hγ ↦ by
      obtain ⟨α, hα, hγα, h⟩ := h3 F hF γ hγ
      refine ⟨α, hα, hγα, fun K hK hs ↦ (h K hK).other fun h' ↦ ?_⟩
      obtain ⟨_, -, _, -, he, h''⟩ := hs.lt _ (h'.refl ∅ (omega_subset_aleph1In ZFSet.omega_zero))
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ZFSet.mem_irrefl _ h'') hG,
    B.coveredNodesIn B.index_top (h1 _ B.index_top) hS hG⟩

assert_standard_axioms not_existsBinarySouslinTreeIn_of_destroys
assert_standard_axioms exists_row_iteration

end TopologyByExample.Forcing.PnRows
