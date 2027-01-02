/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Rows
public import TopologyByExample.Theorems.ScottGames.ScottGame.Profile
public import TopologyByExample.Theorems.ScottGames.SequentialScott.TokenSpace
public import TopologyByExample.Theorems.ScottGames.ScottGame.Results

/-!
# A counterexample from any Luzin set

Use the countable ordinals as ranks. A token in a row requires the
whole word for its rank in the mask for that row. Each point thus has
a countable profile, even though it may have uncountably many successors.
The construction does not require a Luzin set of size continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ
open TopologyByExample.SetTheory

namespace TopologyByExample.ScottGame.Luzin

open SequentialScott.Tokens

-- This concrete class expresses a set-theoretic hypothesis. We cannot
-- give it an unconditional instance, as the MA result in Results shows.
set_option linter.concreteInstances false

variable [Sparse OmegaOne]

/-- Only one mask is needed in each row. -/
def demand (a : OmegaOne) : PacketScott.Masks :=
  fun _ k ↦ {Sparse.word a k}

theorem thin : Rows.Thin demand := by
  rintro s c D ⟨g, hg, he⟩
  apply (Sparse.support (A := OmegaOne) hg).mono
  exact fun a ha k ↦ he a ha 2 k (Finset.mem_singleton_self _)

omit [Sparse OmegaOne] in
theorem later (D : Set OmegaOne) (h : D.Countable) : ∃ b, ∀ a ∈ D, a < b := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable h
  obtain ⟨c, hc⟩ := exists_gt b
  exact ⟨c, fun _ ha ↦ (hb ha).trans_lt hc⟩

/-- The single-token grid based on the sparse family of words. -/
def grid : Grid OmegaOne where
  wf := wellFounded_lt
  later f := by
    obtain ⟨b, hb⟩ := later _ (countable_range f)
    exact ⟨b, fun n ↦ hb _ (mem_range_self n)⟩
  wide s := Rows.Fits demand (He.u s)
  narrow s := Rows.Fits demand (He.p s)
  few := Rows.few (by simpa [OmegaOne] using (aleph_one_le_iff.mpr aleph0_lt_continuum)) thin
  bound h := later _ (thin h)
  one _ _ a := by
    refine ⟨demand a, ?_, fun b hb _ _ ↦ ?_⟩
    · intro j k
      rw [demand, Finset.card_singleton]
      exact Nat.one_le_two_pow
    rw [mem_singleton_iff.mp hb]
  zero _ _ := Rows.empty _ _ _
  widen := fun {s _ _} h ↦ Rows.Fits.mono h (He.p_lt s).le
  lower h ha := Rows.Fits.mono ha (He.gap h).le
  limit f E h := Rows.limit f E h
  select := Rows.select thin

/-- The locally compact W Scott dcpo obtained from that grid. -/
abbrev Space := X grid

theorem countable (x : Space) : x.E.Countable := Rows.countable_board thin x.bounds.1

theorem win : WSpace Space := by
  refine (tests (X := Space) X.ht X.E open_height open_miss countable ?_).wSpace
  intro V ho x hx
  obtain ⟨s, F, hw, hs⟩ := basis ho hx
  exact ⟨s, F, hw.1, hw.2, fun _ hy he ↦ hs ⟨hy, he⟩⟩

theorem isScott : IsScott Space univ := by
  have he : specializationPreorder Space = (inferInstance : Preorder Space) :=
    Preorder.ext fun _ _ ↦ specializes_iff_mem_closure.trans spec_iff
  have h := scottTopologySpace_iff_isScott.mp (inferInstance : ScottTopologySpace Space)
  rw [he] at h
  exact h

theorem dcpo (D : Set Space) (hn : D.Nonempty) (hd : DirectedOn (· ≤ ·) D) :
    ∃ s, IsLUB D s := by
  obtain ⟨s, hs⟩ := complete hn hd
  exact ⟨s, hs.lub⟩

theorem failed : FailedChoices Space := by
  let G (n : ℕ) := {x : Space | (n : ℚ) < x.ht}
  have hm (n) : peaks grid (n + 1) ∈ G n := by
    change (n : ℚ) < ↑(n + 1 : ℕ)
    exact_mod_cast Nat.lt_succ_self n
  refine ⟨G, fun i j h y hy ↦ (show (i : ℚ) ≤ j from Nat.cast_le.mpr h).trans_lt
    (show (j : ℚ) < y.ht from hy), fun n ↦ ⟨open_height _, (open_height _).dense ⟨_, hm n⟩⟩,
    ?_, ?_, fun n ↦ peaks grid (n + 1), hm, fun x ↦
    (all_limits x).comp (tendsto_add_atTop_nat 1)⟩
  · apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨n, hn⟩ := exists_nat_gt x.ht
    exact hn.not_ge (show (n : ℚ) < x.ht from mem_iInter.mp hx n).le
  intro D hd
  rcases D.eq_empty_or_nonempty with rfl | hn
  · exact ⟨0, Set.disjoint_left.mpr fun _ h ↦ h.elim⟩
  obtain ⟨x, hx⟩ := dcpo D hn (hd.mono fun _ _ h ↦ spec_iff.mp h)
  obtain ⟨n, hn⟩ := exists_nat_gt x.ht
  exact ⟨n, Set.disjoint_left.mpr fun y hy h ↦
    hn.not_ge ((show (n : ℚ) < y.ht from h).le.trans (X.hmono (hx.1 hy)))⟩

omit [Sparse OmegaOne] in
/-- All five assertions fail from the existence of a Luzin set of any
uncountable size, independently of the size of the continuum. -/
theorem negative_of_luzin (hl : ExistsLuzinSet) :
    ¬Sobriety ∧ ¬OrderSobriety ∧ ¬IncreasingChoice ∧ ¬Baire ∧ ¬CountableCharacter := by
  let := sparseOmega hl
  have := win
  have := isScott
  refine ⟨fun h ↦ not_sober grid (h Space), fun h ↦ not_sober grid (h Space dcpo),
    ?_, fun h ↦ not_baire grid (h Space), fun h ↦ ?_⟩
  · intro h
    obtain ⟨G, _, ho, _, hd, _⟩ := failed
    obtain ⟨x, _, hx, he⟩ := h Space G (fun i ↦ (ho i).1) (fun i ↦ (ho i).2)
      univ isOpen_univ univ_nonempty
    have hm : Monotone x := monotone_nat_of_le_succ fun n ↦ spec_iff.mp (he n)
    have hdir := (directedOn_range.mpr hm.directed_le).mono fun _ _ h ↦ spec_iff.mpr h
    obtain ⟨i, hi⟩ := hd _ hdir
    exact Set.disjoint_left.mp hi (mem_range_self i) (hx i)
  have : CoreCompactSpace Space := coreCompactSpace_of_locallyCompactSpace
  have := h Space
  exact not_sober grid FirstCountableScott.soberSpace

end TopologyByExample.ScottGame.Luzin
