/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FreeLindelofReflection
import all TopologyByExample.Theorems.FreeLindelofReflection
import all TopologyByExample.Theorems.CoverGames

/-!
# From open covers of a group to ω-covers of its generators

Real homomorphisms give an open cover of the group for each ω-cover of the
generators. Replacing each chosen open set by one corresponding member
of the ω-cover preserves the size of the response and the allowed memory.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Multiplicative

namespace TopologyByExample.MarkovFree

open CoverGames

variable {X G : Type*} [Group G] [TopologicalSpace X] [TopologicalSpace G] {ι : X → G}

private def testSet {U : Set (Set X)} (t : Test ι U) : Set G :=
  {g | (t.hom g).toAdd < 1}

private def testCover (ι : X → G) (U : Set (Set X)) : Set (Set G) :=
  range (testSet (ι := ι) (U := U))

variable [CompletelyRegularSpace X]
  (hgen : Subgroup.closure (range ι) = ⊤)
  (hl : ∀ f : X → ℝ, Continuous f → ∃ φ : G →* Multiplicative ℝ,
    Continuous φ ∧ ∀ x, (φ (ι x)).toAdd = f x)

include hgen hl in
private theorem legal_testCover {U : Set (Set X)} (hu : Legal .omega U) :
    Legal .point (testCover ι U) := by
  obtain ⟨t, -⟩ := exists_test hgen hl hu 1
  refine ⟨⟨_, mem_range_self t⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact isOpen_lt (continuous_toAdd.comp s.cont) continuous_const
  rintro _ ⟨g, rfl⟩
  obtain ⟨s, hs⟩ := exists_test hgen hl hu g
  refine ⟨_, mem_range_self s, singleton_subset_iff.mpr ?_⟩
  change (s.hom g).toAdd < 1
  rw [hs, toAdd_one]
  exact zero_lt_one

include hgen hl in
/-- A winning open-cover strategy on a group gives an ω-cover strategy
with the same size and memory on a completely regular generating space
whose continuous real functions extend to continuous homomorphisms. -/
theorem omega_wins_of_wins {r : Size} {m : Memory} (h : Wins .point r m G) :
    Wins .omega r m X := by
  classical
  have hex (U : Set (Set X)) (W : Set G) (hw : W ∈ testCover ι U) :
      ∃ V : Set X, ∃ t : Test ι U, t.member = V ∧ testSet t = W := by
    obtain ⟨t, rfl⟩ := hw
    exact ⟨_, t, rfl, rfl⟩
  choose! back hb using hex
  obtain ⟨F, hg, hf⟩ := h.out
  let play (U : ℕ → Set (Set X)) := testCover ι ∘ U
  refine ⟨fun U n ↦ back (U n) '' F (play U) n, ?_, ?_⟩
  · intro U V n he
    have hn : m.sees n n := by cases m <;> simp [Memory.sees]
    change back (U n) '' F (play U) n = back (V n) '' F (play V) n
    rw [he n hn, hg (play U) (play V) n (fun i hi ↦ congrArg (testCover ι) (he i hi))]
  intro U hu
  obtain ⟨hsize, hcov⟩ := hf (play U) fun n ↦ legal_testCover hgen hl (hu n)
  refine ⟨fun n ↦ ⟨?_, push_size _ (hsize n).2⟩, ?_⟩
  · rintro _ ⟨W, hw, rfl⟩
    obtain ⟨t, ht, -⟩ := hb (U n) W ((hsize n).1 hw)
    exact ht ▸ t.mem
  intro s hs
  obtain ⟨g, hg⟩ := exists_positive_word ι (s := s) hs
  obtain ⟨W, hW, hgw⟩ := hcov {g} ⟨g, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hW
  obtain ⟨t, ht, rfl⟩ := hb (U n) W ((hsize n).1 hn)
  refine ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩, ?_⟩
  rw [← ht]
  intro x hx
  by_contra he
  have hle := (hg t.hom t.nonneg).2 x hx
  rw [t.outside x he] at hle
  exact hle.not_gt (hgw rfl)

end TopologyByExample.MarkovFree
