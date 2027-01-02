/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Adaptive
public import TopologyByExample.Theorems.ScottGames.ScottGame.Split
import all TopologyByExample.Theorems.FirstCountableScottAnchors

/-!
# Four possible replacements for the countable bases of PR 3098

We state the selection and preparation lemmas, a relaxation of one step
of tree refinement, and the game version of the final passage to the
intersection. The winning strategy in the last statement can depend
on the space and on the point at which the comparison is being made.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.WAnchors

open FirstCountableScott CoherentScott ScottGame SetTheory Forcing CardinalCharacteristics

/-- Strong selection with one compact compatibility requirement. -/
def StrongSelection : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
    [LocallyCompactSpace X] [WSpace X] (W V : Window X) (p : Piece W) (K U : Set X) (d : X),
    IsCompact K → IsOpen U → K ⊆ U → p.Persists (compatible K d) →
      ∃ x ∈ compatible U d, p.Strong V x

/-- Preparing an arbitrary request, even after prescribing an open neighbourhood. -/
def Preparation : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
    [LocallyCompactSpace X] [WSpace X] (W V : Window X) (p : Piece W) (a : X) (D U : Set X),
    p.Strong V a → Request V a D → IsOpen U → a ∈ U →
      ∃ q : Piece W, q.Refines p ∧ q.carrier ⊆ U ∧
        ∀ r : Piece W, r.Refines q → ∃ y ∈ D, r.Strong V y

/-- A weak form of refinement, dropping all neighbourhood precision. -/
def Refinement : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
    [LocallyCompactSpace X] [WSpace X] (G : ℕ → Set X) (J : Set (Set X)) (V : Window X)
    (s : FCTree X), (∀ n, IsOpen (G n) ∧ Dense (G n)) → Maximal (Avoidable univ) J →
    Tree.Seeds J G (fun _ _ ↦ True) → Tree.Valid J G 0 V s →
      ∃ t, Tree.Valid J G 0 V t ∧ Step s t

/-- A point strategy taking the place of a base in the comparison at infinity.
Even the *whole* next compact set has to fit inside its prescribed move. -/
def MarkPassage : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
    [LocallyCompactSpace X] [WSpace X] (d : X),
    ∃ u : Moves X, (∀ n h, u n h ∈ 𝓝 d) ∧
      (∀ z : ℕ → X, (∀ n, z n ∈ u n (fun i ↦ z i)) → Tendsto z atTop (𝓝 d)) ∧
      ∀ (K : ℕ → Set X) (m : ℕ → X), IsCompact (K 0) →
        (∀ n, Restricts (K (n + 1)) (K n)) →
        (∀ n, m n ∈ K n ∧ SpecLE d (m n) ∧ K n ⊆ u n (fun i ↦ m i)) →
          ∃ z, SpecLE d z ∧ ∀ n, z ∈ K n

theorem strong_of_sobriety (so : Sobriety) : StrongSelection := by
  intro X _ _ _ _ _ W V p K U d hk hu hku hp
  have : FirstCountableTopology X := equivalences.2.2.1.mp so X
  obtain ⟨B⟩ := Bases.exists_bases (X := X)
  exact Piece.select_strong B V hk hu hku hp

theorem prepare_of_sobriety (so : Sobriety) : Preparation := by
  intro X _ _ _ _ _ W V p a D U hs hd hu ha
  have : FirstCountableTopology X := equivalences.2.2.1.mp so X
  obtain ⟨B⟩ := Bases.exists_bases (X := X)
  exact hs.prepare B hd hu ha

theorem refine_of_sobriety (so : Sobriety) : Refinement := by
  intro X _ _ _ _ _ G J V s _ _ seed hs
  have : FirstCountableTopology X := equivalences.2.2.1.mp so X
  obtain ⟨B⟩ := Bases.exists_bases (X := X)
  obtain ⟨t, ht, hn, _⟩ := hs.refine seed B 0 univ (Or.inl rfl)
  exact ⟨t, ht, step_of_next hn⟩

theorem passage_of_sobriety (so : Sobriety) : MarkPassage := by
  intro X _ _ _ _ _ d
  have : FirstCountableTopology X := equivalences.2.2.1.mp so X
  obtain ⟨B⟩ := Bases.exists_bases (X := X)
  refine ⟨fun i _ ↦ B.nbhd d i, fun i _ ↦ (B.isOpen d i).mem_nhds (B.mem d i), ?_, ?_⟩
  · intro z hz
    refine tendsto_nhds.mpr fun U ho hd ↦ ?_
    obtain ⟨n, hn⟩ := B.small d U ho hd
    exact eventually_atTop.2 ⟨n, fun i hi ↦ hn (B.anti d hi (hz i))⟩
  intro K m hk hr hm
  obtain ⟨z, hz⟩ := Restricts.intersection K hk (fun i ↦ ⟨m i, (hm i).1⟩) hr
  exact ⟨z, B.spec fun i ↦ (hm i).2.2 (hz i), hz⟩

theorem no_strong (hn : ¬Sobriety) : ¬StrongSelection := by
  let := ofFailure hn
  obtain ⟨_, _, _, _, _, W', V', p, d, hp, hn⟩ := failure
  have := win_Y
  exact fun h ↦ hn (h Y W' V' p {d} univ d isCompact_singleton isOpen_univ (subset_univ _) hp)

theorem no_prepare (hn : ¬Sobriety) : ¬Preparation := by
  let := ofFailure hn
  obtain ⟨_, _, _, _, _, hs, _, _, he, hn⟩ := Prep.failure
  have := win_Z
  intro h
  obtain ⟨q, hq, _, hw⟩ := h Prep.Z _ _ _ _ _ univ hs he isOpen_univ (mem_univ _)
  exact hn ⟨q, hq, hw⟩

theorem no_refine (hn : ¬Sobriety) : ¬Refinement := by
  let := ofFailure hn
  obtain ⟨_, _, _, _, _, _, hg, J, hj, seed, hs, hn⟩ := Prep.tree_failure
  exact fun h ↦ hn (h Prep.Z Prep.G J Prep.VV Prep.root hg hj seed hs)

theorem no_passage (hn : ¬Sobriety) : ¬MarkPassage := by
  let := ofFailure hn
  have := Passage.lc
  have := Passage.win
  intro h
  obtain ⟨u, hu, hw, hp⟩ := h Passage.Space Passage.d
  obtain ⟨_, start, rfl⟩ := Passage.inhabited
  obtain ⟨v, hv, _, _, _, he⟩ := Passage.plays start (fun _ _ _ ↦ univ)
    (fun _ _ _ ↦ univ_mem) (fun _ _ w ↦ w.tree.point) (fun _ _ w ↦ (Passage.marked w).1) u hu hw
  obtain ⟨x, hx, hx'⟩ := hp (fun n ↦ (v n).tree.carrier) (fun n ↦ (v n).tree.point)
    (Passage.push (v 0).p).compact (fun n ↦ (hv (n + 1)).1.step.restricts)
    (fun n ↦ ⟨(Passage.marked _).1, (Passage.marked _).2, (hv n).2⟩)
  exact he x hx' hx

end TopologyByExample.WAnchors
