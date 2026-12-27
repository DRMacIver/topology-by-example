/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerComparison
public import TopologyByExample.Spaces.GammaTowerExamples
public import TopologyByExample.Theorems.TowerCountablyCompact

/-!
# Completely normal initial parts for suitable least towers

Martin's axiom at ℵ₁ and an NSV tower give a realisable chain
with a completely normal space. Another realisable chain has
nonnormal successors under the same hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Cardinal GammaNSpace OrdinalCombinatorics

/-- Turn the increasing family from the NSV definition into a chain. -/
def asChain (A : OmegaOne → Set ℕ) (h : IsIncreasingOmega1Tower A) : Chain where
  part := A
  infinite := h.1
  mono _ _ he := tower_almostSubset_le h he
  strict i j he := (h.2 i j he).2

theorem Chain.complete_iff (C : Chain) :
    CompletelyNormalSpace C.Space ↔ CompletelyNormalSpace (GammaN C.part) := by
  obtain ⟨e, _, _⟩ := C.nsv_homeomorph
  exact ⟨fun _ ↦ e.symm.isInducing.completelyNormalSpace,
    fun _ ↦ e.isInducing.completelyNormalSpace⟩

/-- The chain from the NSV ccc witness. -/
def nsv (h : ExistsNSVTower) :=
  asChain (NsvGammaNCompact.tower h) (NsvGammaNCompact.tower_isIncreasing h)

theorem nsv_positive (ma : SetTheory.MartinsAxiomKappa (aleph 1)) (h : ExistsNSVTower) :
    CompletelyNormalSpace (nsv h).Space :=
  (nsv h).complete_iff.mpr (completelyNormalSpace_gammaN_of_maAlephOne_ccc ma
    (nsv h).increasing (NsvGammaNCompact.tower_ccc h))

theorem nsv_separator (ma : SetTheory.MartinsAxiomKappa (aleph 1)) (h : ExistsNSVTower) :
    (nsv h).Splits :=
  (nsv h).splits_of_completelyNormal (nsv_positive ma h)

theorem nsv_realisable (ma : SetTheory.MartinsAxiomKappa (aleph 1)) (h : ExistsNSVTower) :
    (nsv h).Realisable :=
  (nsv h).realise_of_ne (towerNumber_ne_aleph_one_of_maAlephOne ma)

theorem nsv_missing (ma : SetTheory.MartinsAxiomKappa (aleph 1)) (h : ExistsNSVTower) :
    ¬(nsv h).Hits :=
  fun hh ↦ towerNumber_ne_aleph_one_of_maAlephOne ma ((nsv h).least_of_hits hh)

/-- The existential variant allows the choice of a least-length tower to vary. -/
def SomeInitial : Prop := ∃ C : Chain, C.Realisable ∧ CompletelyNormalSpace C.Space

theorem tower_choices (ma : SetTheory.MartinsAxiomKappa (aleph 1)) (h : ExistsNSVTower) :
    SomeInitial ∧ sparse.Realisable ∧ ¬CompletelyNormalSpace sparse.Space :=
  ⟨⟨_, nsv_realisable ma h, nsv_positive ma h⟩,
    sparse_realisable.mpr (towerNumber_ne_aleph_one_of_maAlephOne ma),
    sparse_not_completelyNormal⟩

theorem no_initial_oca (h : SetTheory.OCA) : ¬SomeInitial := by
  rintro ⟨C, _, he⟩
  exact CompactHausdorff.oca_not_completelyNormal_gammaN h _ C.increasing (C.complete_iff.mp he)

theorem no_initial_no_q (h : ¬LargeQ) : ¬SomeInitial := by
  rintro ⟨C, _, he⟩
  exact h (C.largeQ_of_completelyNormal he)

end TopologyByExample.GammaTowers
