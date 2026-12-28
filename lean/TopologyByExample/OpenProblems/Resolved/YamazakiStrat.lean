/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Definitions
import Mathlib.SetTheory.Cardinal.Order

/-!
# Open sets with nearby labels in a stratifiable space

Use the stratification twice. First, take the complement of the closure
of the stratification of the punctured space at each point. A point
deep enough inside an open set can belong only to neighbourhoods
labelled in that open set.

To make the neighbourhoods disjoint at a given level, well-order the
labels and subtract the closure of all earlier pieces at that level.
For each point the first label whose neighbourhood contains it survives
at some level, since all earlier neighbourhoods miss the point.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.Yamazaki

/-- The open-set operator supplied by a stratification. -/
structure Strat (Y : Type) [TopologicalSpace Y] where
  /-- The piece at level n inside an open set. -/
  G : ℕ → Set Y → Set Y
  /-- The pieces are open and have closure inside the given open set. -/
  shrink : ∀ n U, IsOpen U → IsOpen (G n U) ∧ closure (G n U) ⊆ U
  /-- The pieces cover the open set. -/
  cover : ∀ U, IsOpen U → ⋃ n, G n U = U
  /-- Enlarging the open set enlarges each piece. -/
  mono : ∀ n U V, IsOpen U → IsOpen V → U ⊆ V → G n U ⊆ G n V

namespace Strat

variable {Y : Type} [TopologicalSpace Y] (S : Strat Y)

theorem hit {y : Y} {U : Set Y} (ho : IsOpen U) (hy : y ∈ U) :
    ∃ n, y ∈ S.G n U :=
  mem_iUnion.mp (show y ∈ ⋃ n, S.G n U by rw [S.cover U ho]; exact hy)

/-- The open neighbourhood of a label obtained by puncturing there. -/
def R (n : ℕ) (t : Y) : Set Y := (closure (S.G n {t}ᶜ))ᶜ

theorem open_R (n : ℕ) (t : Y) : IsOpen (S.R n t) := isClosed_closure.isOpen_compl

variable [T1Space Y]

theorem self_R (n : ℕ) (t : Y) : t ∈ S.R n t :=
  fun h ↦ (S.shrink n {t}ᶜ isOpen_compl_singleton).2 h rfl

/-- At a point in a piece, every label that can see it lies in the original open set. -/
theorem near {n : ℕ} {U : Set Y} {y t : Y} (ho : IsOpen U) (hy : y ∈ S.G n U)
    (hr : y ∈ S.R n t) : t ∈ U := by
  by_contra ht
  have h : U ⊆ {t}ᶜ := fun z hz he ↦ ht ((show z = t from he) ▸ hz)
  exact hr (subset_closure (S.mono n U {t}ᶜ ho isOpen_compl_singleton h hy))

/-- Countably many disjoint families with a label in every prescribed neighbourhood. -/
theorem cells (S : Strat Y) :
    ∃ V : ℕ × ℕ → Y → Set Y, (∀ p t, IsOpen (V p t)) ∧
      (∀ p, Pairwise (fun s t ↦ Disjoint (V p s) (V p t))) ∧
      ∀ y : Y, ∀ U, IsOpen U → y ∈ U → ∃ p t, t ∈ U ∧ y ∈ V p t := by
  let B (p : ℕ × ℕ) (t : Y) := S.G p.2 (S.R p.1 t)
  let earlier (p : ℕ × ℕ) (t : Y) := ⋃ s, ⋃ _ : WellOrderingRel s t, B p s
  refine ⟨fun p t ↦ B p t \ closure (earlier p t), fun p t ↦ ?_, ?_, ?_⟩
  · exact (S.shrink _ _ (S.open_R _ _)).1.sdiff isClosed_closure
  · intro p s t hst
    refine Set.disjoint_left.mpr fun y hs ht ↦ hst ?_
    exact Std.Trichotomous.trichotomous (r := WellOrderingRel) s t
      (fun h ↦ ht.2 (subset_closure (mem_iUnion₂.mpr ⟨s, h, hs.1⟩)))
      (fun h ↦ hs.2 (subset_closure (mem_iUnion₂.mpr ⟨t, h, ht.1⟩)))
  · intro y U ho hy
    obtain ⟨m, hm⟩ := S.hit ho hy
    let P := {t | y ∈ S.R m t}
    have hp : P.Nonempty := ⟨y, S.self_R m y⟩
    have wf : WellFounded (WellOrderingRel : Y → Y → Prop) := WellOrderingRel.isWellOrder.wf
    let t := wf.min P hp
    have ht : y ∈ S.R m t := wf.min_mem P hp
    obtain ⟨l, hl⟩ := S.hit (S.open_R m t) ht
    refine ⟨(m, l), t, S.near ho hm ht, hl, ?_⟩
    have hs : earlier (m, l) t ⊆ S.G l {y}ᶜ := by
      intro z hz
      obtain ⟨s, hst, hzs⟩ := mem_iUnion₂.mp hz
      have hsy : S.R m s ⊆ {y}ᶜ := by
        intro w hw hwy
        have hw' : y ∈ S.R m s := (show w = y from hwy) ▸ hw
        exact wf.not_lt_min P (show s ∈ P from hw') hst
      exact S.mono l _ _ (S.open_R m s) isOpen_compl_singleton hsy hzs
    exact fun h ↦ S.self_R l y (closure_mono hs h)

end Strat

end TopologyByExample.OpenProblems.Resolved.Yamazaki
