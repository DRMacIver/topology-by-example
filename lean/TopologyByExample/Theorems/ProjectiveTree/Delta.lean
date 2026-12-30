/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Space
public import TopologyByExample.Theorems.ProjectiveTree.Factor
public import TopologyByExample.Theorems.DeltaSetSpace

/-!
# No coloured tree with marker tails is a Δ-space

Use the unbounded set of levels of a single colour. Partition a
cofinal subset of these levels into countably many unbounded pieces.
Open expansions of their successive tails all contain a common
point by the vertical descriptions above a single level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

open Cardinal hiding univ

namespace Data

variable {Y : Type} (D : Data Y)

/-- In one prescribed colour choose strictly increasing heights
with the index as a lower bound. -/
theorem increasing_levels (t : Y) :
    ∃ f : OmegaOne → OmegaOne, StrictMono f ∧ ∀ a, a ≤ f a ∧ D.paint (f a) = t := by
  have ex (a : OmegaOne) (g : ∀ b, b < a → OmegaOne) :
      ∃ c, (a ≤ c ∧ D.paint c = t) ∧ ∀ b hb, g b hb < c := by
    have := (OmegaOne.countable_Iio a).to_subtype
    let u (b : Iio a) := g b.val b.property
    obtain ⟨m,hm⟩ := OmegaOne.bddAbove_of_countable (countable_range u)
    obtain ⟨c,hc,he⟩ := D.colours t (max a (Order.succ m))
    refine ⟨c,⟨(le_max_left _ _).trans hc,he⟩,fun b hb ↦ ?_⟩
    exact (hm (mem_range_self (f := u) ⟨b,hb⟩)).trans_lt
      ((Order.lt_succ m).trans_le ((le_max_right _ _).trans hc))
  let f := wellFounded_lt.fix (C := fun _ : OmegaOne ↦ OmegaOne)
    fun a g ↦ (ex a g).choose
  have hf (a) : (a ≤ f a ∧ D.paint (f a) = t) ∧ ∀ b < a, f b < f a := by
    have he : f a = (ex a (fun b _ ↦ f b)).choose := WellFounded.fix_eq _ _ _
    rw [he]
    exact (ex a _).choose_spec
  exact ⟨f,fun _ b h ↦ (hf b).2 _ h,fun a ↦ (hf a).1⟩

variable [TopologicalSpace Y] [SecondCountableTopology Y]

/-- A decreasing sequence of sets with empty intersection whose
open expansions always have a common point. -/
theorem not_delta : ¬ DeltaSetSpace D.Space := by
  let t := D.paint ⊥
  obtain ⟨f,hf,hc⟩ := D.increasing_levels t
  obtain ⟨r,hr⟩ := recurring (A := ℕ) (mk_nat.trans_le aleph0_lt_aleph_one.le)
  let H (n : ℕ) := {x : D.Space | ∃ a, D.tree.height x = f a ∧ n ≤ r a}
  have hd : Antitone H := by
    rintro i j hij x ⟨a,ha,hn⟩
    exact ⟨a,ha,hij.trans hn⟩
  have he : (⋂ n, H n) = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨a,ha,-⟩ := mem_iInter.mp hx 0
    obtain ⟨b,hb,hb'⟩ := mem_iInter.mp hx (r a + 1)
    obtain rfl := hf.injective (ha.symm.trans hb)
    exact (Nat.not_succ_le_self _) hb'
  intro h
  obtain ⟨V,hv,hV⟩ := h H hd he
  choose a ha using fun n ↦ D.presentation.open_on_cones (hv n).1
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  obtain ⟨s,hs⟩ := D.presentation.tree.onto b
  obtain ⟨x,hx,hxt⟩ := D.presentation.full s t
  suffices D.presentation.point x ∈ ⋂ n, V n by rwa [hV] at this
  refine mem_iInter.mpr fun n ↦ ?_
  obtain ⟨W,-,hW⟩ := ha n s ((hb (mem_range_self n)).trans_eq hs.symm)
  obtain ⟨i,hi,hir⟩ := hr n b
  obtain ⟨z,hz,hz'⟩ := D.presentation.tree.normal s (f i)
    (hs.trans_le (hi.trans (hc i).1))
  have hm : D.presentation.point z ∈ H n := ⟨i,hz,hir.ge⟩
  have hy := (hW z hz').mp ((hv n).2 hm)
  have hzt : D.presentation.colour (D.presentation.point z) = t :=
    (congrArg D.paint hz).trans (hc i).2
  exact (hW x hx).mpr (by rwa [hxt,← hzt])

end Data

end TopologyByExample.ProjectiveTree
