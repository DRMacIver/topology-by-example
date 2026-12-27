/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Early
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Schedule
import TopologyByExample.Forcing.CreatureTower.Selective

/-!
# Domination below a reflection stage

Mathias stages occur after any countable set of coordinates below a
limit of uncountable cofinality. The parity argument adapts the scheduling
proof in `ProperModels.LimitStages` written by Claude under the direction
of David R. MacIver.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflection

open TransitiveModel ProperIteration

variable {M : CTM.{u}} {S I X : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}} {α δ a x : ZFSet.{u}}

/-- A subset of a countable ground set at a high limit belongs to an earlier stage. -/
theorem earlier_subset (hG : FinalGeneric S G) (hp : CSIterAllProper M S)
    (hd : δ ∈ aleph2In M.carrier) (hl : HighLimit M.carrier δ)
    (ha : a ∈ M.carrier) (hc : IsCountableIn M.carrier a)
    (hx : x ∈ (stage hG hd).carrier) (hs : x ⊆ a) :
    ∃ β ∈ δ, ∃ hb : β ∈ aleph2In M.carrier, x ∈ (stage hG hb).carrier := by
  obtain ⟨C, hC, hcc, hcd, hread⟩ :=
    CreatureTower.exists_countable_support hp (generic_upTo hG hd) ha hc hx hs
  obtain ⟨β, hb, hsub⟩ := hl.2 C hC hcd hcc
  have hβ := isOrdinal_aleph2In.isTransitive _ hd hb
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  have h := hread β hi (hl.1.1.isTransitive _ hb) hsub
  have he : upTo (S := S) β (upTo (S := S) δ G) = upTo (S := S) β G := by
    have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
    have hle := csIterP_mono S (trans h2 hβ) (trans h2 hd) (hl.1.1.isTransitive _ hb)
    exact Set.ext fun _ ↦ ⟨fun p ↦ ⟨p.1, p.2.2⟩, fun p ↦ ⟨p.1, hle p.1, p.2⟩⟩
  change x ∈ genericExtension M.carrier (csIterP M S β)
    (upTo (S := S) β (upTo (S := S) δ G)) at h
  rw [he] at h
  exact ⟨_, hb, hβ, h⟩

private theorem even_successor (hd : δ ∈ aleph2In M.carrier) (hl : IsLimitOrdinal δ)
    (ha : α ∈ δ) :
    ∃ β ∈ δ, α ⊆ β ∧ β ∈ evens (aleph2In M.carrier) ∧ β ∉ limits (aleph2In M.carrier) := by
  have hs := hl.2.2 _ ha
  have ht := hl.2.2 _ hs
  have hs' := isOrdinal_aleph2In.isTransitive _ hd hs
  have ht' := isOrdinal_aleph2In.isTransitive _ hd ht
  by_cases h : insert α α ∈ evens (aleph2In M.carrier)
  · exact ⟨_, hs, fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz, h, fun hm ↦
      ZFSet.mem_irrefl _ ((ZFSet.mem_sep.mp hm).2.2.2 _ (ZFSet.mem_insert _ _))⟩
  exact ⟨_, ht, fun _ hz ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz),
    (succ_mem_evens hs' ht').mpr h, fun hm ↦
      ZFSet.mem_irrefl _ ((ZFSet.mem_sep.mp hm).2.2.2 _ (ZFSet.mem_insert _ _))⟩

/-- Domination over any earlier stage inside a limit model. -/
theorem dominates_below (hG : FinalGeneric (schedule I X) G)
    (hd : δ ∈ aleph2In M.carrier) (hl : IsLimitOrdinal δ)
    (ha : α ∈ aleph2In M.carrier) (had : α ∈ δ) :
    ∃ g ∈ omegaFunsIn (stage hG hd).carrier,
      ∀ f ∈ omegaFunsIn (stage hG ha).carrier, EventuallyLe f g := by
  obtain ⟨β, hb, hab, he, hs⟩ := even_successor hd hl had
  have hβ := isOrdinal_aleph2In.isTransitive _ hd hb
  have ht := hl.2.2 _ hb
  have ht' := isOrdinal_aleph2In.isTransitive _ hd ht
  have hadd : AddsDominating (stage hG hβ) (step hG hβ) := by
    refine supplies_mathias_addsDominating (M := M) β hβ _ rfl _ ?_ ?_ ?_ _ (generic_upTo hG hβ)
    · exact (csIterStageQ_QP _ hβ).trans
        (by simp only [schedule, alternate, limitMix, mix, ite_eq_right hs, ite_eq_left he]; rfl)
    · exact (csIterStageQ_Qle _ hβ).trans
        (by simp only [schedule, alternate, limitMix, mix, ite_eq_right hs, ite_eq_left he]; rfl)
    · exact (csIterStageQ_Qone _ hβ).trans
        (by simp only [schedule, alternate, limitMix, mix, ite_eq_right hs, ite_eq_left he]; rfl)
  obtain ⟨H, hH, hh⟩ := successor hG hβ ht'
  obtain ⟨g, hg, hdom⟩ := hadd H hH
  obtain ⟨hgm, hgf⟩ := mem_omegaFunsIn.mp hg
  have hbt := stage_mono hG ht' hd (hl.1.isTransitive _ ht)
  refine ⟨g, mem_omegaFunsIn.mpr ⟨hbt (hh.symm.subset hgm), hgf⟩, fun f hf ↦ ?_⟩
  obtain ⟨hm, hfn⟩ := mem_omegaFunsIn.mp hf
  exact hdom f (mem_omegaFunsIn.mpr ⟨stage_mono hG ha hβ hab hm, hfn⟩)

end TopologyByExample.Forcing.StageReflection
