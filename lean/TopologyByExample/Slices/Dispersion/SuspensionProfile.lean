/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Suspension
import TopologyByExample.Slices.Dispersion.Closed
import TopologyByExample.Theorems.CompactHausdorffCore
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The double suspension as a countable-dispersion factor

The countable antichain is open, discrete and dense. Each open cover has
a two-member subcover, but every refinement of the cover by the two caps
is double on the antichain. Interchanging the new points at each stage
and shifting the antichain gives a fixed-point-free self-map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.PilotSuspension

open Pilot FinitePoset.Suspension CWComplexes LocalHomotopy

/-- Countability passes through each suspension. -/
private theorem countable_pair {V : Type} [Countable V] : Countable (PairBelow V) :=
  Countable.of_equiv _ equivSum.symm

/-- The two successive suspensions add only four points. -/
theorem countable : Countable Space := by
  have := countable_pair (V := Atom)
  exact countable_pair

/-- Each of the two bottom points is closed. -/
theorem closed_bot (b : Bool) : IsClosed ({bot b} : Set Space) := by
  apply Topology.IsUpperSet.isClosed_iff_isLower.mpr
  rintro x _ h rfl
  exact (isMin_iff.mpr ⟨b, rfl⟩).eq_of_le h

/-- A cap is compact because a neighbourhood of its least point contains it. -/
private theorem compact_cap (b : Bool) : IsCompact (cap (PairBelow Atom) b) := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun f h ↦ ⟨bot b, le_refl (bot b : Space), ?_⟩
  rw [Topology.IsUpperSet.nhds_eq_principal_Ici]
  exact h

/-- The two compact caps cover the whole space. -/
theorem compact : CompactSpace Space := by
  apply isCompact_univ_iff.mp
  rw [← cover (V := PairBelow Atom)]
  exact (compact_cap false).union (compact_cap true)

/-- The countably many principal upper sets form an open basis. -/
theorem second : SecondCountableTopology Space := by
  have := countable
  refine IsTopologicalBasis.secondCountableTopology (b := range (Ici : Space → Set Space))
    (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_) (countable_range _)
  · rintro _ ⟨x, rfl⟩
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
  intro x U hx hu
  exact ⟨_, mem_range_self x, le_refl x,
    fun _ h ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu h hx⟩

/-- Every point has a contractible open neighbourhood. -/
theorem semi : SemiContractible Space := by
  apply semi_of_weak
  intro x
  have ho : IsOpen (Ici x) :=
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
  exact ⟨_, ho.mem_nhds (le_refl x), FinitePoset.contractibleSpace_Ici x⟩

/-- The old points of the second suspension include a point above every given point. -/
private theorem exists_atom (x : Space) : ∃ a : Atom, x ≤ of (of a) := by
  rcases x with b | (b | a)
  · exact ⟨⟨0⟩, bot_le_of _ _⟩
  · exact ⟨⟨0⟩, of_le_of.mpr (bot_le_of _ _)⟩
  · exact ⟨a, le_rfl⟩

/-- Every dense set contains the original antichain, which is itself dense. -/
theorem baire : BaireSpace Space := by
  constructor
  intro D _ hd
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨x, hx⟩
  obtain ⟨a, ha⟩ := exists_atom x
  refine ⟨of (of a), Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu ha hx,
    mem_iInter.mpr fun i ↦ ?_⟩
  have ho : IsOpen ({of (of a)} : Set Space) := by
    have := embedding_of.isOpenMap _ (embedding_of.isOpenMap _ (isOpen_discrete {a}))
    simpa only [image_singleton] using this
  obtain ⟨_, h, hz⟩ := (hd i).inter_open_nonempty _ ho (singleton_nonempty _)
  exact (show _ = of (of a) from h) ▸ hz

/-- Any open refinement of the two caps covers a common upper bound twice. -/
theorem not_subparacompact : ¬SubparacompactSpace Space := by
  let V := PairBelow Atom
  let U : Set (Set Space) := {cap V false, cap V true}
  have ho : ∀ u ∈ U, IsOpen u := by
    rintro _ (rfl | rfl) <;> exact isOpen_cap _
  have hc : ⋃₀ U = univ := by
    simp only [U, sUnion_insert, sUnion_singleton, cover]
  intro h
  obtain ⟨R, hr, hs⟩ := h.refineCover U ho hc
  let p : Space := of (bot false)
  obtain ⟨n, hn⟩ := hs p
  obtain ⟨A, ha, hx⟩ := Refinements.member (hr n).cover (bot false)
  obtain ⟨B, hb, hy⟩ := Refinements.member (hr n).cover (bot true)
  have hp (b : Bool) : p ⤳ bot b :=
    Topology.IsUpperSet.specializes_iff_le.mpr (bot_le_of _ _)
  have he : A = B := hn ⟨ha, (hp false).mem_open ((hr n).isOpen _ ha) hx⟩
    ⟨hb, (hp true).mem_open ((hr n).isOpen _ hb) hy⟩
  subst B
  obtain ⟨_, rfl | rfl, hsub⟩ := (hr n).refines A ha
  · exact Bool.false_ne_true (hsub hy)
  · exact (by decide : true ≠ false) (hsub hx)

section SelfMap

variable {V : Type} [PartialOrder V]

/-- Extend a self-map by swapping the two new points. -/
def swap (f : V → V) : PairBelow V → PairBelow V
  | bot b => bot (!b)
  | of v => of (f v)

/-- The extension preserves monotonicity. -/
theorem monotone_swap {f : V → V} (hf : Monotone f) : Monotone (swap f) := by
  rintro (b | v) (c | w) h
  · exact bot_le_bot.mpr (congrArg Bool.not (bot_le_bot.mp h))
  · exact bot_le_of _ _
  · exact (not_of_le_bot _ _ h).elim
  · exact of_le_of.mpr (hf (of_le_of.mp h))

omit [PartialOrder V] in
/-- The extension creates no new fixed points. -/
theorem swap_ne {f : V → V} (hf : ∀ v, f v ≠ v) : ∀ y, swap f y ≠ y := by
  rintro (b | v)
  · cases b <;> simp [swap]
  · exact fun h ↦ hf v (of.inj h)

end SelfMap

/-- Swapping both pairs and shifting the antichain moves every point. -/
theorem not_fixed : ¬FixedPointProperty Space := by
  let f : Atom → Atom := fun a ↦ ⟨a.index + 1⟩
  have hm : Monotone f := fun _ _ h ↦ congrArg f h
  have hn (a : Atom) : f a ≠ a := fun h ↦ Nat.succ_ne_self a.index (congrArg Atom.index h)
  intro h
  obtain ⟨x, hx⟩ := h.out (swap (swap f))
    (Topology.IsUpperSet.monotone_iff_continuous.mp (monotone_swap (monotone_swap hm)))
  exact swap_ne (swap_ne hn) x hx

/-- The thirteen coordinates retained in a bridge assembly. -/
theorem part : Part Space True True True True False True True True False True True True False := by
  have := countable
  have := second
  have := compact
  have := simply
  exact ⟨inferInstance, ⟨_, closed_bot false⟩, iff_true_intro alphaOne_of_firstCountable,
    iff_true_intro baire, iff_true_intro PilotClosed.countableDimensional_of_countable,
    iff_true_intro CountablePiWeight.of_second, iff_false_intro not_finitelyGeneratedHomology,
    iff_true_intro HasCountableDispersionSet.of_countable, iff_true_intro semi,
    iff_true_intro strong_of_paracompact, iff_false_intro not_subparacompact,
    iff_true_intro simplyConnected_torsionFreeFundamentalGroup,
    iff_true_intro simplyConnected_trivialFirstHomology,
    iff_true_intro CompactHausdorff.secondCountable_weightAtMostContinuum,
    iff_false_intro not_fixed⟩

/-- The double suspension supplies the negative finite generation, subparacompactness
and fixed-point signs while preserving the positive dispersion and semilocal signs. -/
theorem mix : Mix True True True True False True True True False True True True False :=
  ⟨Space, inferInstance, part⟩

assert_standard_axioms mix

end TopologyByExample.PilotSuspension
