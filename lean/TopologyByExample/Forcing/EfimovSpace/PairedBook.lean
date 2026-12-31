/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.PairStage
public import TopologyByExample.Forcing.EfimovSpace.SortedStages

/-!
# A sorted iteration with pairs of Cohen and Laver-Prikry stages

The independent splitting rule at every limit and its successor ensures
that the splitting number is large. At the remaining stages the same rule
uses an avoiding order. We interleave these orders with the slim sorted
orders and additional avoiding orders for every name.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Book Hechler Sorted IndependentSplitting

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {G : Set ZFSet.{u}} {sh : Bool}
  {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {p β : ZFSet.{u}}

/-- The independent splitting rule and the additional avoiding requests. -/
def paired (S : Setup M) : Book.Rule M := fun B F₀ F α hα ↦
  stageRule S B F₀ F α hα ∨ avoiding S B F₀ F α hα

/-- A sorted schedule with a Laver-Prikry stage after every limit. -/
structure PairedSteps (S : Setup M) (sh : Bool) (B : Book M)
    (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (p : ZFSet.{u}) : Prop
    extends SortedSteps S sh B (paired S) Φ p where
  next : ∀ b, ∀ hb : b ∈ aleph2In M.carrier, IsLim b →
    stageRule S B (apply S.raw b) (apply B.f (insert b b)) _ (succ_mem_aleph2In hb)

/-- Reserve the pairs and retain the two cofinal bookkeeping requirements. -/
theorem exists_pairedSteps (hCH : CHIn M.carrier) (hpow : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) (S : Setup M) (sh : Bool)
    (hΦ : PureFormula Φ) (hp : p ∈ M.carrier) :
    ∃ B : Book M, PairedSteps S sh B Φ p ∧ (sh → B.SchedulesNames Φ p) ∧
      B.Visits (avoiding S) := by
  have h := followable_stageRule hCH S
  obtain ⟨B, -, hv, hu, hl, hn, hs⟩ := exists_keeping_reserved_pair hpow h S.raw_mem S.raw_func
    h (Avoid.followable_alwaysCopy M hCH S.codes.B_mem) (isRule_has hΦ hp) sh
  have hlim {α : ZFSet.{u}} (ha : IsLim α) : ∀ γ ∈ α, α ≠ insert γ γ :=
    fun γ _ he ↦ not_isLim_succ (a := γ) (he ▸ ha)
  refine ⟨B, ⟨⟨fun α hα ha K hK ↦ (hl α hα (hlim ha) K hK).of_lim ha,
    fun α hα ha ↦ ?_⟩, fun α hα ha ↦ hn α hα (hlim ha)⟩, fun h ↦ .of_keep (hu h), hv⟩
  obtain ⟨a, hm, he⟩ := (isLim_or_succ (isOrdinal_aleph2In.mem hα)).resolve_left ha
  obtain ⟨F, hF, h⟩ := hs α hα fun h ↦ h a hm he
  exact h.imp_right fun h ↦ ⟨F, hF, h⟩

namespace PairedSteps

theorem sort_or_centring (hB : PairedSteps S sh B Φ p)
    (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
    (sh ∧ FSBook.Always M B.mem B.func Φ p (apply B.f β) hβ) ∨ ∃ I W,
      IsCentring (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) I W := by
  refine hB.sort_or_centring_of hβ hK fun F hF hc ↦ ?_
  rcases hc with h | h
  · exact (h K hK).exists_centring (subset_genericExtension _ hK.one_mem)
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  exact SortedSteps.centring_avoiding hβ hK hF h

variable (hB : PairedSteps S sh B (SomeSet WithSort) ZFSet.omega)
include hB

theorem good (hβ : β ∈ aleph2In M.carrier) : B.Good β := by
  refine hB.good_of hβ fun F hF hc ↦ ?_
  rcases hc with h | h
  · exact (good_of_isStage hβ h).choose
  exact (Avoid.AlwaysCopy.stageGood M B.mem B.func S.codes.B_mem hF (name_mem hβ) h).choose

theorem limitPairs : LimitPairs S B :=
  fun b hb hl ↦ ⟨hB.good hb, hB.cohenAt hb hl, hB.good (succ_mem_aleph2In hb),
    fun K hK ↦ (hB.next b hb hl K hK).of_succ_lim hl⟩

/-- Apart from the reserved successors of limits, the orders have countable traces
or are copies of avoiding orders, whichever bookkeeping request supplied the name. -/
theorem pair_or_traces_or_avoiding (hβ : β ∈ aleph2In M.carrier) (hn : ¬ IsLim β)
    {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
    (∃ b ∈ aleph2In M.carrier, IsLim b ∧ β = insert b b) ∨
      TracesOrAvoiding (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) S.fam := by
  obtain ⟨b, hb, rfl⟩ := (isLim_or_succ (isOrdinal_aleph2In.mem hβ)).resolve_left hn
  have hb' := isOrdinal_aleph2In.isTransitive _ hβ hb
  rcases isLim_or_succ (isOrdinal_aleph2In.mem hb') with hl | ⟨a, -, rfl⟩
  · exact .inl ⟨b, hb', hl, rfl⟩
  right
  rcases hB.traces_or_rule hβ hK with ht | ⟨F, hF, h | h⟩
  · exact .inl ht
  · obtain ⟨X, -, hX, hcp⟩ := (h _ hK).of_succ_succ
    exact .inr ⟨_, B.listed_mem _ (ZFSet.pair_mem_prod.mp (S.raw_func.1 hX)).2 hK, hcp⟩
  exact .inr ⟨_, B.listed_mem _ hF hK, h _ hK⟩

variable (hG : IsGeneric (B.poset B.index_top) G)
include hG

theorem sortedAt (hβ : β ∈ aleph2In M.carrier) : SortedAt hG hβ := by
  refine SortedSteps.sortedAt_of hG hβ (hB.good hβ) ?_
  rcases hB.sort_or_centring hβ (res_gen hG _) with ⟨-, hs⟩ | ⟨_, _, hc⟩
  · exact .inl hs
  exact .inr (hc.exists_map (ground_subset hG _ aleph1In_mem))

/-- Both kinds of successors preserve covering of the separation matrices. -/
theorem preservesGenerated (hCH : CHIn M.carrier) (hdia : DiamondIn M.carrier)
    (hβ : β ∈ aleph2In M.carrier) (hn : ¬ IsLim β) : PreservesGenerated S hG hβ := by
  rcases hB.pair_or_traces_or_avoiding hβ hn (res_gen hG _) with ⟨b, hb, hl, rfl⟩ | ht
  · exact hB.limitPairs.preservesGenerated hG hCH hdia hb hl
  exact fun _ _ _ _ _ W _ ↦ SortedSteps.preservesColumns_of hG hβ (hB.good hβ)
    S.codes.B_mem ht W

end PairedSteps

end TopologyByExample.Forcing.EfimovSpace
