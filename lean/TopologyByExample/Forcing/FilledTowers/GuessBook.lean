/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.GenericBook
public import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.IndependentSplitting.GenericBook
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerQSet.Book
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# An iteration with guessed names and a default property

Let `raw` be a set of pairs of an ordinal and a name. There is a finite support iteration of length
`ω₂` which uses at the stage `α` a name `F` such that `(α, F)` is in `raw` and `F` satisfies a given
definable condition, if there is one. At all other stages it uses a relation with a given
first-order property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel IndependentSplitting

/-- Suppose that in every iteration each stage has a relation on `ω₁` with a first-order property of
the generic filter, the ordinal of the stage and a parameter. Then some iteration uses at each stage
a relation with this property, except where `raw` proposes a name which satisfies the definable
condition `A`; there it uses such a name. -/
theorem exists_guess_book (M : CTM.{u})
    {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ) {c raw : ZFSet.{u}}
    (hc : c ∈ M.carrier) (hr : raw ∈ M.carrier)
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hA : Definable3 M.carrier fun α l F ↦
      α ∈ aleph2In M.carrier ∧ F ∈ fsNicePreorders M.carrier ∧ A α l F)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Φ (M.extend _ hK).carrier (stageEnv R (genericSet (B.poset (B.index_lt hα)) K)
          (aleph1In M.carrier) (ZFSet.pair α c))) :
    ∃ B : Book M, ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      (ZFSet.pair α (apply B.f α) ∈ raw ∧ A α (fsIterLe M.carrier B.f α) (apply B.f α)) ∨
      (∀ F ∈ fsNicePreorders M.carrier, ZFSet.pair α F ∈ raw →
          ¬ A α (fsIterLe M.carrier B.f α) F) ∧
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hα)) K),
          Φ (M.extend _ hK).carrier (stageEnv (B.rel hα K)
            (genericSet (B.poset (B.index_lt hα)) K) (aleph1In M.carrier) (ZFSet.pair α c)) := by
  obtain ⟨φ, hφ⟩ := exists_formula_filter hΦ
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  let G (α l F : ZFSet.{u}) : Prop := ZFSet.pair α F ∈ raw ∧
    α ∈ aleph2In M.carrier ∧ F ∈ fsNicePreorders M.carrier ∧ A α l F
  have hG : Definable3 M.carrier G := by
    have h : Definable2 M.carrier fun α F : ZFSet.{u} ↦ ZFSet.pair α F ∈ raw := by zfdef
    exact ((h.reindex (fun | 0 => 0 | _ => 2)).and hA).of_iff fun _ _ ↦ Iff.rfl
  have hE : DefinablePred M.carrier (fun ρ ↦ ∃ F ∈ M.carrier, G (ρ 0) (ρ 1) F) :=
    (DefinablePred.reindex hG (fun | 0 => 1 | 1 => 2 | _ => 0)).ex
  let P (α l F : ZFSet.{u}) : Prop := G α l F ∨ ((¬ ∃ F' ∈ M.carrier, G α l F') ∧
    FSBook.Loc M.carrier φ (ZFSet.pair α c) α l ∅ F)
  have hP : Definable3 M.carrier P := (DefinablePred.or hG (hE.not.and
    (FSBook.definable_loc_pair (M := M.carrier) φ hc 0 1 2 0))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) hNM FSBook.empty_nice hP
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  let B : Book M := ⟨book, hb, hbf⟩
  refine ⟨B, fun α hα ↦ ?_⟩
  have hpM := pair_mem (trans aleph2In_mem hα) hc
  have hreal (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hα)) K) (F : ZFSet.{u})
      (hF : F ∈ fsNicePreorders M.carrier) : Realize (M.extend _ hK).carrier φ
        (FSBook.env' F (genericSet (B.poset (B.index_lt hα)) K) (aleph1In M.carrier)
          (ZFSet.pair α c)) ↔ Φ (M.extend _ hK).carrier (stageEnv (fsEvalRel M.carrier F
            (genericSet (B.poset (B.index_lt hα)) K)) (genericSet (B.poset (B.index_lt hα)) K)
              (aleph1In M.carrier) (ZFSet.pair α c)) := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (B.poset (B.index_lt hα)) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    exact hφ M.carrier _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans hNM hF)) hF _ hG
      (hs aleph1In_mem) _ (hs hpM) (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG)
  have hF := apply_mem_codomain hbf hα
  by_cases h : ∃ F' ∈ M.carrier, G α (fsIterLe M.carrier book α) F'
  · refine .inl ?_
    obtain ⟨F, -, hF'⟩ := h
    have h' := (hs _ _ _ (hbC α hα) ⟨F, hF'.2.2.1, .inl hF'⟩).resolve_right fun h' ↦
      h'.1 ⟨F, trans hNM hF'.2.2.1, hF'⟩
    exact ⟨h'.1, h'.2.2.2⟩
  · refine .inr ⟨fun F hF hr hA ↦ h ⟨F, trans hNM hF, hr, hα, hF, hA⟩, ?_⟩
    obtain ⟨F, hFN, hFl⟩ := FSBook.exists_loc_of_realize M φ hpM hb hbf hα
      (Q := fun K hK R ↦ Φ (M.extend _ hK).carrier (stageEnv R
        (genericSet (B.poset (B.index_lt hα)) K) (aleph1In M.carrier) (ZFSet.pair α c)))
          hreal (hex B α hα)
    have hl := ((hs _ _ _ (hbC α hα) ⟨F, hFN, .inr ⟨h, hFl⟩⟩).resolve_left fun h' ↦
      h ⟨_, trans hNM hF, h'⟩).2
    exact fun K hK ↦ (hreal K hK _ hF).mp
      ((FSBook.loc_iff_realize M hb hbf hpM hF hα).mp hl K hK)

end TopologyByExample.Forcing.MixedTower
