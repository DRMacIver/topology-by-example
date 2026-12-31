/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Order
import TopologyByExample.Forcing.Boolean.Trace
import TopologyByExample.Forcing.Iteration.SmallFamilies

/-!
# Reading families with bounded support

A ground relation between conditions and pairs `(i, x)` describes a family
by its sections. A common bound on the supports occurring in the relation
gives one reading stage for every generic, even at countable cofinality.
The support bound is an input. For countable supports even a single
condition could have unbounded domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageCapture

open TransitiveModel

variable {V : CTM.{u}} {I B R β : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- The family of subsets of `B` whose section indices run through `I`. -/
def readFamily (I B R : ZFSet.{u}) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f ↦ ∃ i ∈ I, ∀ x ∈ B, x ∈ f ↔ ∃ p ∈ G, ZFSet.pair p (ZFSet.pair i x) ∈ R)
    (ZFSet.powerset B)

/-- A subfilter which retains the witnesses of the relation reads exactly the same family. -/
theorem readFamily_eq (hHG : H ⊆ G)
    (h : ∀ p ∈ G, ∀ z ∈ ZFSet.prod I B, ZFSet.pair p z ∈ R → p ∈ H) :
    readFamily I B R G = readFamily I B R H := by
  ext f
  rw [readFamily, readFamily, ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ exists_congr fun i ↦ and_congr_right fun hi ↦
    forall_congr' fun x ↦ forall_congr' fun hx ↦ iff_congr Iff.rfl ?_
  exact ⟨fun ⟨p, hp, hr⟩ ↦ ⟨p, h p hp _ (ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩) hr, hr⟩,
    fun ⟨p, hp, hr⟩ ↦ ⟨p, hHG hp, hr⟩⟩

/-- All sections of a ground relation form a set in the extension. -/
theorem readFamily_mem {P : ForcingPoset V.carrier} (hI : I ∈ V.carrier) (hB : B ∈ V.carrier)
    (hR : R ∈ V.carrier) (hG : IsGeneric P G) :
    readFamily I B R G ∈ (V.extend P hG).carrier := by
  have hs : V.carrier ⊆ (V.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  refine family_mem_of_sections (hs hI) (hs hB)
    (ForcingPoset.readRelation_mem hG (prod_mem hI hB) hR) fun f ↦ ?_
  rw [readFamily, ZFSet.mem_sep, ZFSet.mem_powerset]
  refine and_congr_right fun _ ↦ exists_congr fun i ↦ and_congr_right fun hi ↦
    forall_congr' fun x ↦ forall_congr' fun hx ↦ iff_congr Iff.rfl ?_
  rw [ForcingPoset.mem_readRelation hG.subset, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩)]

/-- Countable support, at arbitrary length. The same relation works on the restricted generic
whenever the domains of its supporting conditions lie below the chosen cut. -/
theorem countableSupport_family_of_bounded {δ : ZFSet.{u}} (S : CSIterSpec V δ) (hβ : β ∈ δ)
    (hI : I ∈ V.carrier) (hB : B ∈ V.carrier) (hR : R ∈ V.carrier)
    (hdom : ∀ p ∈ csIterP V S δ, ∀ z ∈ ZFSet.prod I B, ZFSet.pair p z ∈ R → dom p ⊆ β)
    (hG : IsGeneric (csIterPoset V S (ZFSet.mem_insert _ _)) G) :
    readFamily I B R G = readFamily I B R {p | p ∈ csIterP V S β ∧ p ∈ G} ∧
    readFamily I B R G ∈ (V.extend _ (csIter_generic_restrict S (ZFSet.mem_insert_of_mem _ hβ)
      (ZFSet.mem_insert _ _) (S.κ_ord.isTransitive _ hβ) hG)).carrier := by
  have he : readFamily I B R G = readFamily I B R {p | p ∈ csIterP V S β ∧ p ∈ G} := by
    refine readFamily_eq (fun _ hp ↦ hp.2) fun p hp z hz hr ↦ ⟨?_, hp⟩
    obtain ⟨hm, hf, -, hc, hall⟩ := (mem_csIterP_raw S S.κ_mem).mp (hG.subset hp)
    exact (mem_csIterP_raw S (trans S.κ_mem hβ)).mpr
      ⟨hm, hf, hdom p (hG.subset hp) z hz hr, hc, hall⟩
  refine ⟨he, ?_⟩
  rw [he]
  exact readFamily_mem hI hB hR (csIter_generic_restrict S (ZFSet.mem_insert_of_mem _ hβ)
    (ZFSet.mem_insert _ _) (S.κ_ord.isTransitive _ hβ) hG)

/-- The finite support version for an arbitrary frame and a bounded relation. -/
theorem finiteSupport_family_of_bounded (J : FSFrame V.carrier) {book : ZFSet.{u}}
    (hb : book ∈ V.carrier) (hbf : ZFSet.IsFunc J.L J.names book) (hβ : β ∈ J.L)
    (hI : I ∈ V.carrier) (hB : B ∈ V.carrier) (hR : R ∈ V.carrier)
    (hdom : ∀ p ∈ J.conds J.L, ∀ z ∈ ZFSet.prod I B, ZFSet.pair p z ∈ R → dom p ⊆ β)
    (hG : IsGeneric (J.poset book hb hbf J.L (ZFSet.mem_insert _ _)) G) :
    readFamily I B R G = readFamily I B R {p | p ∈ G ∧ p ∈ J.conds β} ∧
    readFamily I B R G ∈ (V.extend _ (J.iter_generic_restrict hb hbf (ZFSet.mem_insert _ _)
      (ZFSet.mem_insert_of_mem _ hβ) (J.L_ord.isTransitive _ hβ) hG)).carrier := by
  have hs := J.L_ord.isTransitive _ hβ
  have he : readFamily I B R G = readFamily I B R {p | p ∈ G ∧ p ∈ J.conds β} := by
    refine readFamily_eq (fun _ hp ↦ hp.1) fun p hp z hz hr ↦ ⟨hp, ?_⟩
    exact (J.mem_conds_iff (trans J.L_mem hβ) J.L_mem hs).mpr
      ⟨hG.subset hp, hdom p (hG.subset hp) z hz hr⟩
  refine ⟨he, ?_⟩
  rw [he]
  exact readFamily_mem hI hB hR (J.iter_generic_restrict hb hbf (ZFSet.mem_insert _ _)
    (ZFSet.mem_insert_of_mem _ hβ) hs hG)

end TopologyByExample.Forcing.StageCapture
