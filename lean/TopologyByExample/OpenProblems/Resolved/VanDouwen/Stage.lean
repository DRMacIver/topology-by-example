/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Filter
public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Select

/-!
# Requirements for the transfinite recursion

Each stage either separates the next set from zero or preserves a
sequence inside it converging to zero. We only need to decide sets
whose intersection with each compact expression is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

/-- The selected sequences and the filter of neighbourhoods of zero. -/
structure Stage where
  /-- Sequences required to converge to zero. -/
  S : Seqs
  /-- The current filter at zero. -/
  l : Filter G
  deriving Inhabited

namespace Stage

/-- The requirements preserved even at the end of the recursion. -/
structure Good (p : Stage) : Prop where
  rows : range u ⊆ p.S
  bd : Bounded p.S
  adm : Admissible p.l
  conv : ∀ z ∈ p.S, Tendsto z atTop p.l

/-- Countability of the sequence family and of a filter base. -/
def Small (p : Stage) : Prop := p.S.Countable ∧ p.l.IsCountablyGenerated

/-- Keep the selected sequences and refine the filter. -/
def Extends (p q : Stage) : Prop := q.S ⊆ p.S ∧ p.l ≤ q.l

/-- Separate zero from a set closed on each test set, or approach zero within it. -/
def Decides (p : Stage) (A : Set G) : Prop :=
  0 ∉ A → OpenOn p.S Aᶜ → Aᶜ ∈ p.l ∨
    ∃ z ∈ p.S, ∀ i, z i ∈ A ∧ (z i).val.2 ≠ 0

variable {p q t : Stage} {A : Set G}

theorem Extends.refl (p : Stage) : p.Extends p := ⟨subset_rfl,le_rfl⟩

theorem Extends.trans (h : p.Extends q) (h' : q.Extends t) : p.Extends t :=
  ⟨h'.1.trans h.1,h.2.trans h'.2⟩

theorem Decides.mono (h : p.Decides A) (he : q.Extends p) : q.Decides A := by
  intro h₀ ho
  have hp : OpenOn p.S Aᶜ := by
    intro b
    obtain ⟨c,hc⟩ := b.mono he.1
    rw [hc]
    exact ho c
  rcases h h₀ hp with h' | ⟨z,hz,hz'⟩
  · exact Or.inl (he.2 h')
  exact Or.inr ⟨z,he.1 hz,hz'⟩

theorem Good.step (h : p.Good) (hc : p.Small) (A : Set G) :
    ∃ q : Stage, q.Good ∧ q.Small ∧ q.Extends p ∧ q.Decides A := by
  classical
  by_cases hA : p.Decides A
  · exact ⟨p,h,hc,.refl p,hA⟩
  unfold Decides at hA
  push Not at hA
  obtain ⟨h₀,ho,-⟩ := hA
  have := hc.2
  obtain ⟨f,hf⟩ := diagonal hc.1 fun z hz ↦ (h.conv z hz).mono_right h.adm.finer
  by_cases ha : ∃ᶠ x in p.l, x ∈ A ∧ ¬ Short f x
  · obtain ⟨z,hz,ht,⟨m⟩⟩ := choose_marks h.adm.finer ha
    let q : Stage := ⟨insert z p.S,p.l⟩
    refine ⟨q,⟨h.rows.trans (subset_insert ..),m.preserve h.bd hf,h.adm,?_⟩,
      ⟨hc.1.insert z,hc.2⟩,⟨subset_insert ..,le_rfl⟩,fun _ _ ↦ Or.inr
        ⟨z,mem_insert _ _,fun i ↦ ⟨hz i,?_⟩⟩⟩
    · rintro w (rfl|hw)
      · exact ht
      exact h.conv w hw
    intro he
    exact (m.hits i i).mpr rfl (by rw [he]; rfl)
  obtain ⟨l,hl,hle,hl',hs,hv⟩ := separate h.adm hc.1 h.conv hf ho h₀ ha
  exact ⟨⟨p.S,l⟩,⟨h.rows,h.bd,hl',hs⟩,⟨hc.1,hl⟩,⟨subset_rfl,hle⟩,fun _ _ ↦ Or.inl hv⟩

/-- Combine the sequences and filter requirements from a family of stages. -/
def glue {J : Type} (p : J → Stage) : Stage := ⟨⋃ i, (p i).S, ⨅ i, (p i).l⟩

theorem glue_extends {J : Type} (p : J → Stage) (i : J) : (glue p).Extends (p i) :=
  ⟨subset_iUnion (fun j ↦ (p j).S) i,iInf_le _ i⟩

theorem glue_good {J : Type} [Nonempty J] (p : J → Stage) (h : ∀ j, (p j).Good)
    (hd : Directed (fun a b ↦ b.Extends a) p) : (glue p).Good := by
  have hdir (i j : J) : ∃ k, (p k).Extends (p i) ∧ (p k).Extends (p j) := hd i j
  refine ⟨(h (Classical.arbitrary J)).rows.trans (glue_extends p _).1,
    Bounded.union (fun j ↦ (p j).S) ?_ (fun j ↦ (h j).bd),
    Admissible.iInf (fun j ↦ (h j).adm),?_⟩
  · intro i j
    obtain ⟨k,hi,hj⟩ := hdir i j
    exact ⟨k,hi.1,hj.1⟩
  · intro z hz
    obtain ⟨i,hi⟩ := mem_iUnion.mp hz
    refine tendsto_iInf.mpr fun j ↦ ?_
    obtain ⟨k,hk,hj⟩ := hdir i j
    exact ((h k).conv z (hk.1 hi)).mono_right hj.2

theorem glue_small {J : Type} [Countable J] (p : J → Stage) (h : ∀ j, (p j).Small) :
    (glue p).Small := by
  have (j : J) := (h j).2
  exact ⟨countable_iUnion fun j ↦ (h j).1,Filter.iInf.isCountablyGenerated _⟩

end Stage

end TopologyByExample.OpenProblems.Resolved.VanDouwen
