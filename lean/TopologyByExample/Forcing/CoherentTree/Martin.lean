/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Iteration
public import TopologyByExample.Forcing.CoherentTree.Poset
public import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedPreorder
public import TopologyByExample.Forcing.Iteration.FiniteSupport.LateNames
import TopologyByExample.Forcing.Iteration.FiniteSupport.Bookkeeping
import TopologyByExample.Forcing.Iteration.FiniteSupport.ForcingAxiom
import TopologyByExample.Forcing.Iteration.FiniteSupport.Transfer
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Martin's axiom for the posets whose product with a fixed poset is ccc

Let `T` be a ccc poset of size at most ℵ₁. We consider a finite support iteration whose products
with `T` are ccc, such that every name which is forced to be a poset on ω₁ with a ccc product with
`T` is used at some late stage. In the extension by the iteration, Martin's axiom at ℵ₁ holds for
the posets whose product with `T` is ccc.

* `cccPreorders_martinAxiomFor`: the theorem for iterations of an arbitrary length which is not the
  supremum of ℵ₁ smaller ordinals.
* `exists_martinAxiomFor`: under the generalized continuum hypothesis, there is such an iteration of
  length ω₂.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

variable {M : CTM.{u}} {T : ForcingPoset M.carrier} {θ Λ : ZFSet.{u}} {f g : ZFSet.{u} → ZFSet.{u}}

/-- The twist of a preorder on `ω₁` is a preorder with bounded antichains if it has no uncountable
antichain. -/
theorem boundedPreorder_twistRel (hC : IsCode T θ Λ f g) {N : Set ZFSet.{u}}
    [TransitiveModel N] (hN : aleph1In N = aleph1In M.carrier) {R : ZFSet.{u}}
    (hr : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ R)
    (h0 : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ R)
    (ht : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (h : RelThin N (aleph1In M.carrier) (twistRel (aleph1In M.carrier) Λ R)) :
    BoundedPreorder N (aleph1In M.carrier) (twistRel (aleph1In M.carrier) Λ R) := by
  obtain ⟨h1, h2, h3⟩ := hC.twistRel_preorder hr h0 ht
  refine ⟨h1, h2, fun ξ _ η _ ζ _ ↦ h3 ξ η ζ, fun A hA ha ↦ ?_⟩
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hA (fun ξ hξ ↦ hN ▸ (ha ξ hξ).1)
    (h A hA (fun ξ hξ ↦ (ha ξ hξ).1) fun ξ hξ η hη hne ζ hζ h' ↦ (ha ξ hξ).2 η hη hne ⟨ζ, hζ, h'⟩)
  exact ⟨β, hN ▸ hβ, fun ξ hξ hβξ ↦ ZFSet.mem_irrefl β
    ((isOrdinal_aleph1In.mem hβ).isTransitive _ (hb ξ hξ) hβξ)⟩

/-- A preorder with bounded antichains which is contained in the square of `W` is transitive. -/
private theorem trans_of_subset {N : Set ZFSet.{u}} {W R : ZFSet.{u}} (hR : BoundedPreorder N W R)
    (hRs : R ⊆ ZFSet.prod W W) (ξ η ζ : ZFSet.{u}) (h : ZFSet.pair ξ η ∈ R)
    (h' : ZFSet.pair η ζ ∈ R) : ZFSet.pair ξ ζ ∈ R :=
  have h1 := ZFSet.pair_mem_prod.mp (hRs h)
  hR.trans ξ h1.1 η h1.2 ζ (ZFSet.pair_mem_prod.mp (hRs h')).2 h h'

/-- **Martin's axiom in the extension.** Let `T` be a ccc poset with a code. Suppose that the
products with `T` of the nontrivial iterands are ccc, and that every name which is used together
with its twist at all late stages is used by the book at some late stage. Then Martin's axiom at ℵ₁
holds in the extension for the posets whose product with `T` is ccc. -/
theorem cccPreorders_martinAxiomFor {L book : ZFSet.{u}} (hLM : L ∈ M.carrier)
    (ho : ZFSet.IsOrdinal L) (hB : book ∈ M.carrier)
    (hf : ZFSet.IsFunc L (FSFrame.cccPreorders hLM ho).names book)
    (hL : (FSFrame.cccPreorders hLM ho).Long (aleph1In M.carrier)) (hC : IsCode T θ Λ f g)
    (hT : HasCCC M.carrier T)
    (hst : ∀ (β : ZFSet.{u}) (hβ : β ∈ L), (FSFrame.cccPreorders hLM ho).StageCCC hB hf T hβ)
    (hhit : ∀ F ∈ (FSFrame.cccPreorders hLM ho).names, ∀ α₀ ∈ L, (∀ α ∈ L, α₀ ∈ α →
      TwistGood (.cccPreorders hLM ho) Λ α ((FSFrame.cccPreorders hLM ho).le book α) F) →
        ∃ α ∈ L, α₀ ∈ α ∧ apply book α = F) {G : Set ZFSet.{u}}
    (hG : IsGeneric ((FSFrame.cccPreorders hLM ho).poset book hB hf L (ZFSet.mem_insert _ _)) G) :
    MartinAxiomFor (M.extend _ hG).carrier (T.lift (subset_genericExtension _ hG.one_mem)) := by
  let I : FSFrame M.carrier := .cccPreorders hLM ho
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hWW := prod_mem hW hW
  have hPc := FSFrame.cccPreorders_hasCCC hB hLM ho hf
  have h1 := ccc_aleph1In_eq M _ (hPc L (ZFSet.mem_insert _ _)) hG
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have htwM {N : Set ZFSet.{u}} [TransitiveModel N] (hN : M.carrier ⊆ N) {R : ZFSet.{u}}
      (hR : R ∈ N) : twistRel W Λ R ∈ N :=
    have := hN hC.mem'
    sep_mem_of_definable (by zfdef) (hN hWW)
  intro Q hQ hQi 𝒟 h𝒟 h𝒟i h𝒟d
  rw [h1] at hQi h𝒟i
  let σ : ℕ → ZFSet.{u} := envCons W (envCons (ZFSet.prod W W) (envCons Λ fun _ ↦ ∅))
  have hσ : ∀ i, σ i ∈ M.carrier
    | 0 => hW
    | 1 => hWW
    | 2 => hC.mem'
    | _ + 3 => empty_mem _
  have htw (R : ZFSet.{u}) : (∀ z ∈ twistRel W Λ R, z ∈ ZFSet.prod W W) ∧ ∀ z ∈ ZFSet.prod W W,
      z ∈ twistRel W Λ R ↔ ∃ w ∈ R, ZFSet.pair z w ∈ Λ :=
    ⟨fun z hz ↦ (ZFSet.mem_sep.mp hz).1, fun z hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩
  -- the witness for a relation is its twist
  refine FSFrame.cccPreorders_exists_filter hB hLM ho hf hL (Y₁ := ZFSet.prod W W)
    (Ψ := fun N ρ ↦ (ρ 5 = ∅ → BoundedPreorder N (ρ 2) (ρ 1)) ∧
      (ρ 5 = ∅ → BoundedPreorder N (ρ 2) (ρ 0)) ∧ (∀ z ∈ ρ 0, z ∈ ρ 3) ∧
        ∀ z ∈ ρ 3, z ∈ ρ 0 ↔ ∃ w ∈ ρ 1, ZFSet.pair z w ∈ ρ 4)
    ((pureFormula_boundedPreorder 1 2 5).and ((pureFormula_boundedPreorder 0 2 5).and
      ((PureDelta0.ball 0 (PureDelta0.mem 0 4)).and (PureDelta0.ball 3 ((PureDelta0.mem 0 1).iff
        (PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 6))))).toPureFormula)) hσ hWW
    (hasInjectionIn_card_prod_self hW isCardinalIn_aleph1In omega_subset_aleph1In)
    (fun N R Z _ h ↦ h.1 rfl) (fun N N' hN R _ Z _ ⟨h1, h2, h3⟩ ↦ ⟨fun _ ↦ ?_, fun _ ↦ ?_, h3⟩)
    (fun α hα K hK ↦ ?_) (fun F hF α₀ hα₀ h ↦ hhit F hF α₀ hα₀ fun α hα hα₀α ↦ ?_) hG Q hQi
    (fun π hπ hπf hπ0 hπs ↦ ?_) h𝒟 h𝒟i h𝒟d
  · have h := h1 rfl
    exact ⟨h.refl, h.top, h.trans, fun A hA ↦ h.bounded A (hN hA)⟩
  · have h := h2 rfl
    exact ⟨h.refl, h.top, h.trans, fun A hA ↦ h.bounded A (hN hA)⟩
  · -- the full relation
    have hα' := ZFSet.mem_insert_of_mem L hα
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hb := boundedPreorder_prod (N := (M.extend _ hK).carrier) I.zero
    exact ⟨_, htwM hMK (hMK hWW), fun _ ↦ hb, fun _ ↦ boundedPreorder_twistRel hC
      (ccc_aleph1In_eq M _ (hPc α hα') hK) hb.refl hb.top (trans_of_subset hb fun _ h ↦ h)
      (hC.relThin_twistRel_prod hMK
        (thinIn_of_prod_hasCCC (hPc α hα') (prod_hasCCC_comm (I.prod_ccc hB hf T hT α hα'
          fun β hβ _ ↦ hst β hβ)) hK)), htw _⟩
  · -- a name whose values have witnesses is used together with its twist
    have h := h α hα hα₀α
    obtain ⟨F₂, hF₂, ht⟩ := exists_isTwistName hC (I.conds_mem hLM) hF
    refine ⟨FSFrame.cccPreorders_good hB hLM ho hf hα hF fun K hK ↦ ?_, F₂, hF₂, ht,
      FSFrame.cccPreorders_good hB hLM ho hf hα hF₂ fun K hK ↦ ?_⟩ <;>
      obtain ⟨Z, -, h1, h2, h3, h4⟩ := h K hK
    · exact h1 rfl
    · have : Z = I.eval F₂ (genericSet (I.before hB hf hα) K) := by
        refine Eq.trans (ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩)
          (nameValue_isTwistName ht).symm
        · exact ZFSet.mem_sep.mpr ⟨h3 z hz, (h4 z (h3 z hz)).mp hz⟩
        · obtain ⟨hz, h⟩ := ZFSet.mem_sep.mp hz
          exact (h4 z hz).mpr h
      exact this ▸ h2 rfl
  · -- a poset whose product with `T` is ccc
    have hb := boundedPreorder_pullback Q (hasCCC_of_prod hQ) hπ (h1.symm ▸ hπf) hπ0
      (h1.symm ▸ hπs)
    rw [h1] at hb
    have hRs : ZFSet.pairSep (fun ξ η ↦ Q.Le (apply π ξ) (apply π η)) W W ⊆ ZFSet.prod W W :=
      fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    refine ⟨_, htwM hMG (pullback_le_mem Q (hMG hW) hπ), ZFSet.sep_subset, fun _ ↦ hb, fun _ ↦
      boundedPreorder_twistRel hC h1 hb.refl hb.top (trans_of_subset hb hRs)
      (hC.relThin_twistRel hMG hπ hπf hπs
        (fun ξ hξ η hη ↦ ?_) hQ), htw _⟩
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, _, b, _, he, h⟩ ↦ by obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact h,
      fun h ↦ ⟨ξ, hξ, η, hη, rfl, h⟩⟩

/-- **Martin's axiom for a ccc poset.** Let `T` be a ccc poset of size at most `ℵ₁` in a model of
the generalized continuum hypothesis. Some ccc poset of size at most `ℵ₂` has a ccc product with `T`
and forces Martin's axiom at `ℵ₁` for the posets whose product with `T` is ccc. -/
theorem exists_martinAxiomFor (hGCH : GCHIn M.carrier) (hT : HasCCC M.carrier T)
    (hTi : HasInjectionIn M.carrier T.P (aleph1In M.carrier)) :
    ∃ P : ForcingPoset M.carrier, HasCCC M.carrier P ∧
      HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧ HasCCC M.carrier (b3ProdPoset P T) ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), MartinAxiomFor (M.extend P hG).carrier
        (T.lift (subset_genericExtension _ hG.one_mem)) := by
  obtain ⟨θ, Λ, f, g, hC⟩ := exists_isCode T hTi
  obtain ⟨b, hb, hbf, hgood, hhit⟩ :=
    FSFrame.cccPreorders_exists_restricted_book aleph2In_mem isOrdinal_aleph2In
      isCardinalIn_aleph2In (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
      (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)
      (definable3_twistGood (fsFrame M.carrier) hC.mem')
  have hst (β) (hβ : β ∈ aleph2In M.carrier) : (fsFrame M.carrier).StageCCC hb hbf T hβ :=
    stageCCC_of_twistGood hb aleph2In_mem isOrdinal_aleph2In hbf hβ hC (hgood β hβ)
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  exact ⟨fsIterPoset M.carrier b hb hbf _ hκ, fsIter_hasCCC M hb hbf _ hκ,
    hasInjectionIn_fsDomain_aleph2, (fsFrame M.carrier).prod_ccc hb hbf T hT _ hκ
      fun β hβ _ ↦ hst β hβ, fun _ hG ↦ cccPreorders_martinAxiomFor aleph2In_mem
        isOrdinal_aleph2In hb hbf (fun _ hK hi hs ↦ exists_bound_of_hasInjectionIn_aleph1_aleph2 hK
          hs hi) hC hT hst hhit hG⟩

end TopologyByExample.Forcing.CoherentTree
