/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealLetters
public import TopologyByExample.OpenProblems.Resolved.TightModel.IndexedTests

/-!
# Three closure tests for ideal readings

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open TreeTrace IdealRead StationaryIdeal
namespace IdealCase
variable {J v s F Z : ZFSet.{u}} {K : Set ZFSet.{u}}

namespace Numbers

variable (n : Numbers W) (E : Data W)

/-- Determine the number of a set listed by a sequence. Ignore entries
equal to the first uncountable ordinal, so the empty set can be listed. -/
def indexTest (f _t a : ZFSet.{u}) :=
  ∃ A ∈ pool W, n.num A = a ∧ ∀ i ∈ aleph1In W, i ∈ A ↔ i ∈ ran f

/-- At t there is an ideal member coded by a, almost containing
every set whose number occurs in f. -/
def upperTest (f t a : ZFSet.{u}) :=
  ∃ A ∈ pool W, n.num A = a ∧ ZFSet.pair t A ∈ E.Y ∧
    ∀ B ∈ pool W, n.num B ∈ ran f → AlmostSub B A

/-- At t there is an infinite ideal member coded by a, contained
in the set listed by f. -/
def infiniteTest (f t a : ZFSet.{u}) :=
  ∃ A ∈ pool W, n.num A = a ∧ ZFSet.pair t A ∈ E.Y ∧
    A ⊆ ran f ∧ ¬ IsFiniteIn W A

/-- The enumeration test is first order. -/
theorem index_def : Definable3 W n.indexTest := by
  have hf := n.mem
  have hp : pool W ∈ W := pool_mem
  have ho : aleph1In W ∈ W := aleph1In_mem
  unfold indexTest num
  zfdef [Deck.def_apply (V := W), Chart.def_range (V := W)]
  all_goals first | exact fun _ ha _ hb ↦ apply_mem ha hb | exact fun _ h ↦ ran_mem h

/-- The almost containment test is first order. -/
theorem upper_def : Definable3 W (n.upperTest E) := by
  have hf := n.mem
  have hp : pool W ∈ W := pool_mem
  have hy := E.sets
  unfold upperTest num
  zfdef [Deck.def_apply (V := W), Chart.def_range (V := W), almost_def (V := W)]
  all_goals first | exact fun _ ha _ hb ↦ apply_mem ha hb | exact fun _ h ↦ ran_mem h

/-- The infinite subset test is first order. -/
theorem infinite_def : Definable3 W (n.infiniteTest E) := by
  have hf := n.mem
  have hp : pool W ∈ W := pool_mem
  have hy := E.sets
  unfold infiniteTest num
  zfdef [Deck.def_apply (V := W), Chart.def_range (V := W), definable1_isFiniteIn (M := W)]
  all_goals first | exact fun _ ha _ hb ↦ apply_mem ha hb | exact fun _ h ↦ ran_mem h

/-- The simultaneous closure property at the cut. -/
def ClosedAt (hg : FinalGeneric I G) (δ : ZFSet.{u}) :=
  OrdAnswers hg E.T n.indexTest δ ∧ OrdAnswers hg E.T (n.upperTest E) δ ∧
    OrdAnswers hg E.T (n.infiniteTest E) δ

/-- All three requirements can be met at the diamond stage. -/
theorem closed (c : Campaign hg T) (n : Numbers (M.extend _ hg).carrier)
    (E : Data (M.extend _ hg).carrier) (he : E.T = T) : Reflectable hg (n.ClosedAt E hg) := by
  have hs : Sized (M.extend _ hg).carrier 1 E.T := he.symm ▸ c.small
  exact (c.ord_answers hs n.index_def).and
    ((c.ord_answers hs (n.upper_def E)).and (c.ord_answers hs (n.infinite_def E)))

/-- Countable sets remain countable in larger models with the same ω₁. -/
theorem incl (l : Lift V W) : pool V ⊆ pool W := by
  intro A ha
  obtain ⟨hm, hs, hc⟩ := (mem_cntSubsetsIn aleph1In_mem).mp ha
  exact (mem_cntSubsetsIn aleph1In_mem).mpr
    ⟨l.sub hm, l.one.symm ▸ hs, HasInjectionIn.in_larger_model hc l.sub⟩

/-- Every set in the stage pool has its number before the cut. -/
theorem before {n : Numbers (M.extend _ hg).carrier} {E : Data (M.extend _ hg).carrier}
    (h : n.ClosedAt E hg δ) (hd : δ ∈ aleph2In M.carrier) (ho : aleph1In M.carrier ∈ δ)
    (h1 : aleph1In (M.extend _ hg).carrier = aleph1In M.carrier)
    (h2 : aleph2In (M.extend _ hg).carrier = aleph2In M.carrier)
    (l : Lift (stage hg hd).carrier (M.extend _ hg).carrier) (ha : A ∈ pool (stage hg hd).carrier) :
    n.num A ∈ δ := by
  have ha' := incl l ha
  obtain ⟨hm, hs, hc⟩ := (mem_cntSubsetsIn aleph1In_mem).mp ha
  have he := l.one.symm.trans h1
  rw [he] at hs
  have ho' := ground_subset hg hd aleph1In_mem
  have hm' := insert_mem ho' hm
  have hc' := isCountableIn_insert ho' hm hc
  obtain ⟨f, hf, hl⟩ := Columns.lists_of_countable hm' hc' (ZFSet.mem_insert _ _)
  have hs' : insert (aleph1In M.carrier) A ⊆ δ := by
    intro i hi
    rcases ZFSet.mem_insert_iff.mp hi with rfl | h
    · exact ho
    exact (isOrdinal_aleph2In.mem hd).isTransitive _ ho (hs h)
  have ht : AtStage hg δ f := ⟨hd, hf, widen hl.1 hs'⟩
  have hu (i) (hi : i ∈ aleph1In (M.extend _ hg).carrier) : i ∈ A ↔ i ∈ ran f := by
    rw [h1] at hi
    rw [hl.range_eq, ZFSet.mem_insert_iff]
    exact ⟨Or.inr, fun h ↦ h.resolve_left fun he ↦ ZFSet.mem_irrefl _ (he ▸ hi)⟩
  have hn := n.lt ha'
  rw [h2] at hn
  obtain ⟨a, had, B, hb, he', hb'⟩ := h.1 _ ht _ (b2_empty_mem_souslinTree E.souslin)
    ⟨n.num A, hn, _, ha', rfl, hu⟩
  have hab : A = B := ZFSet.ext fun i ↦ ⟨fun hi ↦ by
      have ht := ((mem_cntSubsetsIn aleph1In_mem).mp ha').2.1 hi
      exact (hb' i ht).mpr ((hu i ht).mp hi), fun hi ↦ by
      have ht := ((mem_cntSubsetsIn aleph1In_mem).mp hb).2.1 hi
      exact (hu i ht).mpr ((hb' i ht).mp hi)⟩
  rwa [hab, he']

end Numbers

end IdealCase

end TopologyByExample.Forcing.TightIteration
