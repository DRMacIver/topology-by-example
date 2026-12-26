/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Route

/-!
# From the insertion table to actual neighbourhoods

Read a test at a strictly higher selected label on the branch.
Its pair of opens separates the centre from later points, and
its test agrees with membership on all earlier points.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

namespace Selection

variable {D E} (P₀ : D.Selection) (P₁ : E.Selection)
  {H₀ : Set ZFSet.{u}} {u₀ l₀ : ZFSet.{u}}

/-- Selected labels are typed. -/
theorem typed (hl : l ∈ P₀.chosen G) : l ∈ D.cards := (ZFSet.mem_sep.mp hl).1

/-- At a selected label the height is countable. -/
theorem small (hl : l ∈ P₀.chosen G) : left l ∈ aleph1In V := (D.unpack (P₀.typed hl)).1

/-- The node of a chosen label reaches its stated height. -/
theorem long (hg : IsGeneric P₀.poset G) (ha : a ∈ P₀.chosen G) :
    left a ⊆ dom (point a) := ((D.mem_allowed _).mp (P₀.allowed hg ha)).2.1.1

/-- The two neighbourhoods at the centre. -/
theorem at_pair (hg : IsGeneric P₀.poset G) (hh : IsGeneric D.poset H₀)
    (ha : a ∈ P₀.chosen G) (he : e ∈ P₀.chosen G) (hea : left e ∈ left a)
    (haH : point a ∈ H₀) :
    P₀.choices.focus a e ∈ apply P₀.widths.f e ∧
    P₀.choices.cover a e ∈ apply P₀.widths.f e ∧
    D.Hit (D.seen H₀ e) (point a) (P₀.choices.focus a e) ∧
    D.Shrinks (point a) (P₀.choices.focus a e) (P₀.choices.cover a e) := by
  have ho := isOrdinal_aleph1In.mem (P₀.small ha)
  have hl := P₀.long hg ha
  have hle := ho.isTransitive _ (P₀.beyond hg he ha hea)
  rw [D.seen_eq hh haH (fun _ h ↦ hl (ho.isTransitive _ hea h))]
  exact P₀.choices.pick _ (P₀.typed ha) _ (P₀.typed he) (fun _ h ↦ hl (hle h))

/-- On earlier entries the formal insertion test agrees with
membership of the selected name in the prescribed open. -/
theorem actual (hg : IsGeneric P₀.poset G) (hh : IsGeneric D.poset H₀)
    (ha : a ∈ P₀.chosen G) (he : e ∈ P₀.chosen G) (hea : left e ∈ left a)
    (haH : point a ∈ H₀) (hi : i ∈ P₀.chosen G) (hie : left i ⊆ left e) :
    ZFSet.pair a (ZFSet.pair e i) ∈ P₀.deck.W ↔
      D.Member H₀ (D.seen H₀ i) (P₀.choices.focus a e) := by
  have hia := (isOrdinal_aleph1In.mem (P₀.small hi)).mem_of_subset_of_mem
    (isOrdinal_aleph1In.mem (P₀.small ha)) hie hea
  have ho := isOrdinal_aleph1In.mem (P₀.small ha)
  have hs := ho.isTransitive _ (P₀.beyond hg hi ha hia)
  have hx := P₀.index.mono hs (P₀.widths.wide _ (P₀.typed hi)).2.1
  have hk := (P₀.choices.indices (P₀.typed ha) (P₀.typed he)).1
  have hka := ho.isTransitive _ (P₀.beyond hg he ha hea) (P₀.at_pair hg hh ha he hea haH).1
  have hset := ((D.mem_allowed _).mp (P₀.allowed hg ha)).2.1.2 _ hx
    _ (D.seen_range hh (P₀.typed hi)) _ hka hk
  have hle : left i ⊆ dom (point a) :=
    fun _ h ↦ P₀.long hg ha (ho.isTransitive _ hia h)
  refine (P₀.choices.mem_tests (P₀.typed ha) (P₀.typed he) (P₀.typed hi)).trans ?_
  rw [← D.seen_eq hh haH hle]
  exact ⟨fun h ↦ ⟨_, haH, hset.resolve_right h⟩,
    fun h hn ↦ D.negative hh haH (D.seen_mem hh (P₀.typed hi)) hk hn h⟩

/-- Every later point has an open neighbourhood disjoint from the centre's open. -/
theorem later (hg : IsGeneric P₁.poset G) (hh : IsGeneric E.poset H₀)
    (ha : a ∈ P₁.chosen G) (he : e ∈ P₁.chosen G) (hea : left e ∈ left a)
    (haH : point a ∈ H₀) (hy : y ∈ P₁.chosen G) (hey : left e ∈ left y) :
    ∃ k ∈ E.I, E.Member H₀ (E.seen H₀ y) k ∧ E.Separate H₀ (P₁.choices.focus a e) k := by
  obtain ⟨_, hj, _, hs⟩ := P₁.at_pair hg hh ha he hea haH
  obtain ⟨hi, hj'⟩ := P₁.choices.indices (P₁.typed ha) (P₁.typed he)
  have h := (E.shrinks_iff hh hi hj').mpr ⟨_, haH, hs⟩
  have hyj := (isOrdinal_aleph1In.mem (P₁.small hy)).isTransitive _ (P₁.beyond hg he hy hey) hj
  exact (h _ (E.seen_mem hh (P₁.typed hy))).resolve_left
    (E.avoids_index hh (P₁.allowed hg hy) hj' hyj)

end Selection

end Chart

end TopologyByExample.Forcing.LevelSelection
