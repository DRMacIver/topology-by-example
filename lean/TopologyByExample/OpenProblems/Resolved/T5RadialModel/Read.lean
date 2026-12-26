/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Clubs
public import TopologyByExample.Forcing.ProperIteration.Stages
import TopologyByExample.Forcing.Iteration.SmallFamilies

/-!
# Recognising intermediate subsets in the last extension

One ground set of codes suffices for all stages. Read a code at a stage
by testing it against the part of the final generic with support there.
Thus a formula in the last extension can quantify over the actual subsets
at earlier stages, even if there are many more names than values.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflection

open TransitiveModel ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- A generic filter at the last stage. -/
abbrev FinalGeneric (S : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u}) :=
  IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G

variable (hG : FinalGeneric S G) {α β : ZFSet.{u}}

/-- The intermediate model determined by the last generic. -/
noncomputable abbrev stage (hG : FinalGeneric S G) (hα : α ∈ aleph2In M.carrier) : CTM.{u} :=
  M.extend _ (generic_upTo hG hα)

/-- The ground model lies inside every intermediate model. -/
theorem ground_subset (hα : α ∈ aleph2In M.carrier) : M.carrier ⊆ (stage hG hα).carrier :=
  subset_genericExtension _ (generic_upTo hG hα).one_mem

/-- Reading a ground code on an intermediate generic recovers a subset in that model. -/
private theorem read_iff {a x : ZFSet.{u}} (ha : a ∈ M.carrier)
    (hα : α ∈ aleph2In M.carrier) (hx : x ⊆ a) :
    let P := csIterPoset M S (ZFSet.mem_insert _ _)
    let C := powersetIn M.carrier P.P
    x ∈ (stage hG hα).carrier ↔ ∃ F ∈ funsIn M.carrier a C,
      ∀ z ∈ a, (z ∈ x ↔ ∃ A ∈ C, ZFSet.pair z A ∈ F ∧ ∃ p ∈ genericSet P G,
        p ∈ A ∧ ∀ i ∈ dom p, i ∈ α) := by
  intro P C
  let K := upTo (S := S) α G
  let Q := csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)
  have hK : IsGeneric Q K := generic_upTo hG hα
  have hαM := trans (aleph2In_mem (M := M.carrier)) hα
  have hC : C ∈ M.carrier := powersetIn_mem P.P_mem
  have hQ : Q.P ⊆ P.P :=
    csIterP_mono S hαM aleph2In_mem (isOrdinal_aleph2In.isTransitive _ hα)
  have hp {p : ZFSet.{u}} : p ∈ K ↔ p ∈ genericSet P G ∧ ∀ i ∈ dom p, i ∈ α := by
    rw [mem_genericSet hG.subset]
    refine ⟨fun h ↦ ⟨h.2, fun _ hi ↦ ((mem_csIterP_raw S hαM).mp h.1).2.2.1 hi⟩, ?_⟩
    rintro ⟨hg, hd⟩
    obtain ⟨hm, hf, -, hc, hs⟩ := (mem_csIterP_raw S aleph2In_mem).mp (hG.subset hg)
    exact ⟨(mem_csIterP_raw S hαM).mpr ⟨hm, hf, fun _ hi ↦ hd _ hi, hc, hs⟩, hg⟩
  constructor
  · rintro ⟨σ, hσ, hn, rfl⟩
    obtain ⟨F, hF, -, hv⟩ := ccc_nice_antichain_map M Q ha hσ hn
    obtain ⟨hm, hf⟩ := (mem_funsIn ha (antichainsIn_mem Q)).mp hF
    have hsub : antichainsIn M.carrier Q ⊆ C := by
      intro A hA
      obtain ⟨ha', hq, -⟩ := (mem_antichainsIn Q).mp hA
      exact (mem_powersetIn P.P_mem).mpr ⟨ha', fun _ h ↦ hQ (hq h)⟩
    refine ⟨_, (mem_funsIn ha hC).mpr ⟨hm, fun z hz ↦ ?_, hf.2⟩, fun z hz ↦ ?_⟩
    · obtain ⟨i, hi, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hsub hA⟩
    rw [hv z hz K hK]
    constructor
    · rintro ⟨p, ha', hk⟩
      exact ⟨_, hsub (apply_mem_codomain hf hz), edge hf hz, p, (hp.mp hk).1, ha', (hp.mp hk).2⟩
    rintro ⟨A, -, hA, p, hg, hpa, hd⟩
    exact ⟨p, (apply_eq_of_mem (isFunction_of_isFunc hf) hA).symm ▸ hpa, hp.mpr ⟨hg, hd⟩⟩
  rintro ⟨F, hF, hv⟩
  let T := (stage hG hα).carrier
  have hMT : M.carrier ⊆ T := ground_subset hG hα
  have hCT := hMT hC
  have hFT := hMT ((mem_funsIn ha hC).mp hF).1
  have hgT : genericSet Q K ∈ T := genericSet_mem_genericExtension Q hK.toIsFilter
  let R (z : ZFSet.{u}) := ∃ A ∈ C, ZFSet.pair z A ∈ F ∧ ∃ p ∈ genericSet Q K, p ∈ A
  have he : x = ZFSet.sep R a := by
    ext z
    rw [ZFSet.mem_sep]
    constructor
    · intro hz
      obtain ⟨A, hA, hF', p, hg, hpa, hd⟩ := (hv _ (hx hz)).mp hz
      exact ⟨hx hz, A, hA, hF', p, (mem_genericSet hK.subset).mpr (hp.mpr ⟨hg, hd⟩), hpa⟩
    rintro ⟨ha', A, hA, hF', p, hg, hpa⟩
    obtain ⟨hg', hd⟩ := hp.mp ((mem_genericSet hK.subset).mp hg)
    exact (hv _ ha').mpr ⟨A, hA, hF', p, hg', hpa, hd⟩
  rw [he]
  exact sep_mem_of_definable (by unfold R; zfdef) (hMT ha)

/-- Uniform definability of membership in the intermediate power sets. -/
theorem definable_subsets {a : ZFSet.{u}} (ha : a ∈ M.carrier) :
    Definable2 (M.extend _ hG).carrier fun α x ↦
      ∃ hα : α ∈ aleph2In M.carrier, x ⊆ a ∧ x ∈ (stage hG hα).carrier := by
  let P := csIterPoset M S (ZFSet.mem_insert _ _)
  let C := powersetIn M.carrier P.P
  let W := (M.extend _ hG).carrier
  have hs : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have h2 := hs (aleph2In_mem (M := M.carrier))
  have haW := hs ha
  have hC : C ∈ M.carrier := powersetIn_mem P.P_mem
  have hCW := hs hC
  have hF := hs (funsIn_mem ha hC)
  have hg : genericSet P G ∈ W := genericSet_mem_genericExtension P hG.toIsFilter
  have hd : Definable2 W fun α x ↦ α ∈ aleph2In M.carrier ∧ (∀ z ∈ x, z ∈ a) ∧
      ∃ F ∈ funsIn M.carrier a C, ∀ z ∈ a, (z ∈ x ↔
        ∃ A ∈ C, ZFSet.pair z A ∈ F ∧ ∃ p ∈ genericSet P G, p ∈ A ∧ ∀ i ∈ dom p, i ∈ α) := by
    zfdef
  refine hd.of_iff fun ρ _ ↦ ⟨?_, ?_⟩
  · rintro ⟨hα, hx, hf⟩
    exact ⟨hα, fun _ h ↦ hx _ h, (read_iff hG ha hα (fun _ h ↦ hx _ h)).mpr hf⟩
  rintro ⟨hα, hx, hm⟩
  exact ⟨hα, fun _ h ↦ hx h, (read_iff hG ha hα hx).mp hm⟩

end TopologyByExample.Forcing.StageReflection
