/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpTagBase
import Mathlib.Topology.UrysohnsLemma

/-!
# Testing pseudocharacter by discrete sets of functions

An uncountable cellular family supplies pointwise disjoint nonzero
functions. A countable set of evaluations misses one of them, so zero
lies in their closure but is not a Gδ point there. The same test with
functions in the closure suffices in the countable chain condition case.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.CpTag

variable {X : Type} [TopologicalSpace X]

private theorem finite_test {U : Set (CpSpace X)} (ho : IsOpen U)
    (hz : (⟨fun _ ↦ 0, continuous_const⟩ : CpSpace X) ∈ U) :
    ∃ F : Finset X, ∀ g : CpSpace X, (∀ x ∈ F, g.val x = 0) → g ∈ U := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, u, hu, h⟩ := isOpen_pi_iff.mp hw (fun _ ↦ 0) hz
  refine ⟨F, fun g hg ↦ h fun x hx ↦ ?_⟩
  rw [hg x hx]
  exact (hu x hx).2

private theorem cellular [CompactSpace X] [T2Space X] (S : Set (Set X))
    (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) (hn : ¬ S.Countable) :
    ∃ D : Set (CpSpace X), IsDiscrete D ∧
      (⟨fun _ ↦ 0, continuous_const⟩ : CpSpace X) ∈ closure D ∧
      ∀ s : Set X, s.Countable → ∃ g ∈ closure D, (∀ x ∈ s, g.val x = 0) ∧ ∃ x, g.val x ≠ 0 := by
  classical
  have hb (i : S) : ∃ g : CpSpace X,
      (∀ x ∉ i.val, g.val x = 0) ∧ ∃ x ∈ i.val, g.val x ≠ 0 := by
    obtain ⟨hi, p, hp⟩ := ho _ i.property
    obtain ⟨g, hg, hg', -⟩ := exists_continuous_zero_one_of_isClosed hi.isClosed_compl
      isClosed_singleton (disjoint_singleton_right.mpr (not_not.mpr hp))
    exact ⟨⟨g, g.continuous⟩, fun _ h ↦ hg h, p, hp,
      (show g p = 1 from hg' rfl).trans_ne one_ne_zero⟩
  choose g hzero hhit using hb
  have miss (s : Set X) (hs : s.Countable) : ∃ i : S, ∀ x ∈ s, (g i).val x = 0 := by
    by_contra! h
    choose p hps hp using h
    have hm (i : S) : p i ∈ i.val := Classical.byContradiction fun hn ↦ hp i (hzero i _ hn)
    have hi : Function.Injective p := by
      intro i j he
      by_contra hn'
      have hne : i.val ≠ j.val := fun e ↦ hn' (Subtype.ext e)
      exact Set.disjoint_left.mp (hd i.property j.property hne) (hm i) (he.symm ▸ hm j)
    have : Countable s := hs.to_subtype
    exact hn (Set.countable_coe_iff.mp (Function.Injective.countable
      (show Function.Injective (fun i ↦ (⟨p i, hps i⟩ : s)) from
        fun _ _ h ↦ hi (congrArg Subtype.val h))))
  refine ⟨range g, isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    obtain ⟨p, hp, he⟩ := hhit i
    have hc : Continuous (fun f : CpSpace X ↦ f.val p) :=
      (continuous_apply p).comp continuous_subtypeVal
    refine ⟨{f | f.val p ≠ 0}, isOpen_ne_fun hc continuous_const,
      subset_antisymm ?_ (singleton_subset_iff.mpr ⟨he, i, rfl⟩)⟩
    rintro _ ⟨h, j, rfl⟩
    by_cases hij : i = j
    · exact hij ▸ rfl
    have hne : i.val ≠ j.val := fun e ↦ hij (Subtype.ext e)
    exact (h (hzero j p fun h' ↦ Set.disjoint_left.mp (hd i.property j.property hne) hp h')).elim
  · apply mem_closure_iff.mpr
    intro U hu hz
    obtain ⟨F, hF⟩ := finite_test hu hz
    obtain ⟨i, hi⟩ := miss F F.countable_toSet
    exact ⟨g i, hF _ hi, i, rfl⟩
  · intro s hs
    obtain ⟨i, hi⟩ := miss s hs
    obtain ⟨x, -, hx⟩ := hhit i
    exact ⟨g i, subset_closure (mem_range_self i), hi, x, hx⟩

private theorem small {Y : Type} [TopologicalSpace Y] (h : ∀ y : Y, IsGδ ({y} : Set Y)) :
    topPseudocharacter Y ≤ ℵ₀ := by
  refine ciSup_le' fun y ↦ ?_
  obtain ⟨s, ho, hc, he⟩ := h y
  refine le_trans ?_ hc.le_aleph0
  exact csInf_le' ⟨s, ho, he.symm, rfl⟩

private theorem point {Y : Type} [TopologicalSpace Y] [T1Space Y] (h : topPseudocharacter Y ≤ ℵ₀)
    (y : Y) : IsGδ ({y} : Set Y) := by
  let A := {c : Cardinal | ∃ s : Set (Set Y), (∀ V ∈ s, IsOpen V) ∧ ⋂₀ s = {y} ∧ #s = c}
  have hn : A.Nonempty := by
    let s : Set (Set Y) := (fun z : Y ↦ {z}ᶜ) '' {y}ᶜ
    refine ⟨#s, s, ?_, ?_, rfl⟩
    · rintro _ ⟨z, -, rfl⟩
      exact isOpen_compl_singleton
    · ext z
      constructor
      · intro hz
        by_contra he
        exact mem_sInter.mp hz _ (mem_image_of_mem _ he) rfl
      · rintro rfl
        apply mem_sInter.mpr
        rintro _ ⟨z, hz, rfl⟩
        exact fun h' ↦ hz (Eq.symm h')
  have ha : sInf A ≤ ℵ₀ := (le_ciSup Cardinal.bddAbove_of_small y).trans h
  obtain ⟨s, ho, hs, hc⟩ := csInf_mem hn
  exact ⟨s, ho, le_aleph0_iff_set_countable.mp (hc.trans_le ha), hs.symm⟩

private theorem detects {D : Set (CpSpace X)} (h : topPseudocharacter (closure D) ≤ ℵ₀)
    (hz : (⟨fun _ ↦ 0, continuous_const⟩ : CpSpace X) ∈ closure D) :
    ∃ s : Set X, s.Countable ∧ ∀ g ∈ closure D, (∀ x ∈ s, g.val x = 0) → ∀ x, g.val x = 0 := by
  have : T1Space (CpSpace X) := by unfold CpSpace; infer_instance
  let z : closure D := ⟨_, hz⟩
  obtain ⟨s, ho, hc, he⟩ := point h z
  have hF (U : s) : ∃ F : Finset X,
      ∀ g : closure D, (∀ x ∈ F, g.val.val x = 0) → g ∈ U.val := by
    have hmem : z ∈ U.val := mem_sInter.mp (he ▸ mem_singleton z) _ U.property
    obtain ⟨V, hv, hV⟩ := isOpen_induced_iff.mp (ho _ U.property)
    rw [← hV] at hmem ⊢
    obtain ⟨F, hf⟩ := finite_test hv hmem
    exact ⟨F, fun g h ↦ hf g.val h⟩
  choose F hF using hF
  have : Countable s := hc.to_subtype
  refine ⟨⋃ U, (F U : Set X), countable_iUnion fun U ↦ (F U).countable_toSet,
    fun g hg hg0 x ↦ ?_⟩
  have heq : (⟨g, hg⟩ : closure D) ∈ ({z} : Set (closure D)) := by
    rw [he]
    exact mem_sInter.mpr fun V hV ↦ hF ⟨V, hV⟩ _ fun y hy ↦
      hg0 y (mem_iUnion.mpr ⟨⟨V, hV⟩, hy⟩)
  exact congrArg (fun t : closure D ↦ t.val.val x) (mem_singleton_iff.mp heq)

/-- Evaluations on a countable dense set distinguish functions and isolate them by Gδ sets. -/
public theorem of_separable (hs : SeparableSpace X) : topPseudocharacter (CpSpace X) ≤ ℵ₀ := by
  obtain ⟨s, hc, hd⟩ := hs
  apply small
  intro f
  have he : ({f} : Set (CpSpace X)) = ⋂ x ∈ s, {g | g.val x = f.val x} := by
    ext g
    rw [mem_iInter₂, mem_singleton_iff]
    refine ⟨by rintro rfl; exact fun _ _ ↦ rfl, fun h ↦ ?_⟩
    exact Subtype.ext (Continuous.ext_on hd g.property f.property h)
  rw [he]
  refine IsGδ.biInter hc fun x _ ↦ ?_
  exact (isClosed_singleton (x := f.val x)).isGδ.preimage
    (show Continuous (fun g : CpSpace X ↦ g.val x) from
      (continuous_apply x).comp continuous_subtypeVal)


/-- The only remaining case is a nonseparable compact space satisfying the ccc. -/
public theorem from_ccc (bad : ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X],
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) →
    ¬ SeparableSpace X → ∃ D : Set (CpSpace X), IsDiscrete D ∧
      (⟨fun _ ↦ 0, continuous_const⟩ : CpSpace X) ∈ closure D ∧
      ∀ s : Set X, s.Countable → ∃ g ∈ closure D, (∀ x ∈ s, g.val x = 0) ∧ ∃ x, g.val x ≠ 0) :
    QagtPartQ3.TkachukCpCompactDiscretelyCountablePseudocharImpliesCountablePseudochar := by
  intro X _ hK ht h
  apply of_separable
  by_contra hn
  have hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
    intro S ho hd
    by_contra hu
    obtain ⟨D, hD, hz, hm⟩ := cellular S ho hd hu
    obtain ⟨s, hc, hs⟩ := detects (h D hD) hz
    obtain ⟨g, hg, hg0, x, hx⟩ := hm s hc
    exact hx (hs g hg hg0 x)
  obtain ⟨D, hD, hz, hm⟩ := bad X hccc hn
  obtain ⟨s, hc, hs⟩ := detects (h D hD) hz
  obtain ⟨g, hg, hg0, x, hx⟩ := hm s hc
  exact hx (hs g hg hg0 x)

/-- The diagonal condition implies the singleton condition on each discrete closure. -/
public theorem diagonal
    (h : QagtPartQ3.TkachukCpCompactDiscretelyCountablePseudocharImpliesCountablePseudochar) :
    QagtPartQ3.TkachukCpCompactDiscretelyGDeltaDiagCountablePseudochar := by
  intro X _ hk ht hd
  refine h X hk ht fun D hD ↦ small fun y ↦ ?_
  have hg : IsGδ {p : closure D × closure D | p.1 = p.2} := hd D hD
  exact hg.preimage (continuous_id.prodMk (continuous_const (y := y)))

end TopologyByExample.OpenProblems.Resolved.CpTag
