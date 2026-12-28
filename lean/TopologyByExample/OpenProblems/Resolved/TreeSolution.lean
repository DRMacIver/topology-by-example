/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LuzinTree
public import TopologyByExample.OpenProblems.Resolved.TreeSentence
public import TopologyByExample.OpenProblems.Resolved.KurepaPairs
import TopologyByExample.Forcing.Poset.Automorphism

/-!
# A compactum larger than the closures of its discrete subsets

It is consistent that there is a compact Hausdorff space with more than `ℵ₁` points in which the
closure of every discrete subset has at most `ℵ₁` points. The space consists of the branches of a
generic Kurepa tree, as limits of sets of nodes.

The questions are due to A. V. Arhangel'skii. The example is due to A. Dow, *Closures of discrete
sets in compact spaces*, Studia Sci. Math. Hungar. 42 (2005), 227–234.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.LuzinTree

open Forcing KurepaPairs

private theorem agree_iff {I : Type} {E : ZFSet.{0}} (f : I → ZFSet.{0}) (δ : OmegaOne) (α β : I) :
    Agr E (ord δ) (f α) (f β) ↔ Agree (fun i a ↦ ZFSet.pair (f i) (ord a) ∈ E) δ α β := by
  constructor
  · exact fun h ξ hξ ↦ h _ (ord_mem_iff.mpr hξ)
  · intro h ξ hξ
    obtain ⟨b, hb, rfl⟩ := exists_ord_of_mem hξ
    exact h b hb

/-- The internal tree decodes to a family of subsets of `ω₁`. -/
theorem exists_family (h : TreeIn (Set.univ : Set ZFSet.{0})) :
    𝔠 = (ℵ₁ : Cardinal.{0}) ∧
      ∃ (I : Type) (x : I → OmegaOne → Prop) (e : OmegaOne → I), Family x e := by
  obtain ⟨hCH, K, -, hK, hsub, E, -, hinj, hrep, hguess, hdense⟩ := h
  refine ⟨chIn_univ_iff.mp hCH, ?_⟩
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ, not_le] at hK
  obtain ⟨f⟩ : Nonempty (K.card.out ≃ K) := by
    refine lift_mk_eq'.1 ?_
    rw [mk_out, ZFSet.cardinalMk_coe_sort, lift_id'.{0, 1}]
  let g (i : K.card.out) : ZFSet.{0} := f i
  have hg (i) : g i ∈ K := (f i).property
  have hgs (a) (ha : a ∈ K) : ∃ i, g i = a :=
    ⟨f.symm ⟨a, ha⟩, congrArg Subtype.val (f.apply_symm_apply ⟨a, ha⟩)⟩
  let e (a : OmegaOne) : K.card.out := f.symm ⟨ord a, hsub (ord_mem_aleph a)⟩
  have he (a) : g (e a) = ord a := congrArg Subtype.val (f.apply_symm_apply _)
  have hgi : Function.Injective g := Subtype.val_injective.comp f.injective
  refine ⟨K.card.out, fun i a ↦ ZFSet.pair (g i) (ord a) ∈ E, e, by rwa [mk_out],
    fun i j hij ↦ ?_, fun d ↦ ?_, fun β δ ↦ ?_, fun D hD ↦ ?_⟩
  · by_contra hne
    obtain ⟨ξ, hξ, h⟩ := hinj _ (hg i) _ (hg j) fun h ↦ hne (hgi h)
    obtain ⟨a, rfl⟩ := exists_ord hξ
    exact h (iff_of_eq (congrFun hij a))
  · obtain ⟨δ, hδ, h⟩ := hguess (ZFSet.sep (fun z ↦ ∃ i, z = ZFSet.pair (g i) (ord (d i)))
      (ZFSet.prod K (aleph1In univ))) (mem_univ _) fun a ha ↦ by
        obtain ⟨i, rfl⟩ := hgs a ha
        exact ⟨_, ord_mem_aleph (d i), ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ord_mem_aleph _⟩, i, rfl⟩⟩
    obtain ⟨δ, rfl⟩ := exists_ord hδ
    refine ⟨δ, fun β ↦ ?_⟩
    obtain ⟨a, ha, ξ, hξ, hz, hag⟩ := h _ (hg β)
    obtain ⟨-, i, hi⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi
    exact ⟨i, ord_mem_iff.mp hξ, (agree_iff g δ i β).mp hag⟩
  · obtain ⟨a, ha, hag⟩ := hrep _ (hg β) _ (ord_mem_aleph δ)
    obtain ⟨a, rfl⟩ := exists_ord ha
    exact ⟨a, (agree_iff g δ (e a) β).mp (he a ▸ hag)⟩
  · obtain ⟨C, -, hC, h⟩ := hdense (ZFSet.sep (fun z ↦ ∃ p ∈ D, z = ZFSet.pair (ord p.1) (ord p.2))
      (ZFSet.prod (aleph1In univ) (aleph1In univ))) (mem_univ _) fun a ha δ hδ ↦ by
        obtain ⟨a, rfl⟩ := exists_ord ha
        obtain ⟨δ, rfl⟩ := exists_ord hδ
        obtain ⟨p, hp, hle, hag⟩ := hD a δ
        refine ⟨_, ord_mem_aleph p.1, _, ord_mem_aleph p.2, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ord_mem_aleph _, ord_mem_aleph _⟩, p, hp, rfl⟩,
          fun z hz ↦ ?_, ?_⟩
        · obtain ⟨b, hb, rfl⟩ := exists_ord_of_mem hz
          exact ord_mem_iff.mpr (hb.trans_le hle)
        · have := (agree_iff (E := E) g δ (e a) (e p.1)).mpr hag
          rwa [he, he] at this
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hC
    have hsubset : {β | ∀ p ∈ D, ¬ Agree (fun i a ↦ ZFSet.pair (g i) (ord a) ∈ E) p.2 (e p.1) β} ⊆
        {β | g β ∈ C} := fun β hβ ↦ by
      refine (h _ (hg β)).resolve_right ?_
      rintro ⟨c, -, η, -, hz, hag⟩
      obtain ⟨-, p, hp, hpe⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      exact hβ p hp ((agree_iff g p.2 (e p.1) β).mp (he p.1 ▸ hag))
    refine (mk_le_mk_of_subset hsubset).trans ?_
    have hle : lift.{1} #{β | g β ∈ C} ≤ lift.{0} #C :=
      lift_mk_le_lift_mk_of_injective (f := fun β : {β | g β ∈ C} ↦ (⟨g β.val, β.property⟩ : C))
        fun i j hij ↦ Subtype.ext (hgi (Subtype.mk.inj hij))
    rw [ZFSet.cardinalMk_coe_sort, lift_id'.{0, 1}] at hle
    exact (lift_le.mp hle).trans hC

/-- Consistently there is a compactum in which no closure of a discrete subset has the cardinality
of the space. This refutes the statement of TBE-OP-2639 in a model. -/
theorem op2639_of_tree (h : TreeIn (Set.univ : Set ZFSet.{0})) :
    ¬ CompactaAndHomogeneity.HartDiscreteSubsetClosureFullCardinality := by
  obtain ⟨hCH, I, x, e, hF⟩ := exists_family h
  exact not_attained hF hCH

/-- Consistently there is a compactum whose cardinality is larger than the supremum of the
cardinalities of the closures of its discrete subsets. This refutes the statement of TBE-OP-0776 in
a model. -/
theorem op0776_of_tree (h : TreeIn (Set.univ : Set ZFSet.{0})) :
    ¬ CompactaAndHomogeneity.ArhangelskiiDiscreteClosureCardinalityGx := by
  obtain ⟨hCH, I, x, e, hF⟩ := exists_family h
  exact not_sup hF hCH

end TopologyByExample.OpenProblems.Resolved.LuzinTree
