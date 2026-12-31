/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Schedule
import Mathlib.Data.Finset.Max

/-!
# Forcing finitely many bits on extensions of a node

Each node has its original binary letters below its height.
Beyond this height its bits indicate the places at which the
node is marked. Any finite list of bits can be preserved on an
entire cone extending the node.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

open Order

namespace Data

variable {Y : Type} (D : Data Y)

open Classical in
/-- Before a node's height use its own letters. After that use
its private markers. -/
def bit (x : D.tree.Node) (a : OmegaOne) : Bool :=
  if a < D.tree.height x then decide (x.val a = 1)
  else decide (D.mark a = x)

/-- Extensions agree on all coordinates before the prefix ends. -/
theorem bit_prefix {x z : D.tree.Node} (h : D.tree.Prefix x z) {a : OmegaOne}
    (ha : a < D.tree.height x) : D.bit z a = D.bit x a := by
  simp only [bit,ha,ha.trans_le h.1,ite_true,h.2 a ha]

/-- Extend a node through a later coordinate with the desired bit there. -/
theorem set_bit (x : D.tree.Node) (a : OmegaOne) (ha : D.tree.height x ≤ a)
    (b : Bool) : ∃ z, D.tree.Prefix x z ∧ D.tree.height z = succ a ∧ D.bit z a = b := by
  obtain ⟨y,rfl,hxy⟩ := D.tree.normal x a ha
  cases b
  · refine ⟨_,D.tree.prefix_trans hxy (D.tree.prefix_left y),D.tree.height_left y,?_⟩
    simp [bit,D.tree.height_left,D.tree.left_value]
  refine ⟨_,D.tree.prefix_trans hxy (D.tree.prefix_right y),D.tree.height_right y,?_⟩
  simp [bit,D.tree.height_right,D.tree.right_value]

/-- An arbitrary finite requirement compatible with the letters below
the current height can be forced throughout a higher cone. -/
theorem force_bits (F : Finset OmegaOne) (b : OmegaOne → Bool) (x : D.tree.Node)
    (hb : ∀ a ∈ F, a < D.tree.height x → D.bit x a = b a) :
    ∃ y, D.tree.Prefix x y ∧ ∀ z, D.tree.Prefix y z → ∀ a ∈ F, D.bit z a = b a := by
  induction F using Finset.induction_on_min generalizing x with
  | empty => exact ⟨x,D.tree.prefix_refl _,fun _ _ _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | insert i F hi ih =>
    have ex : ∃ u, D.tree.Prefix x u ∧ i < D.tree.height u ∧ D.bit u i = b i ∧
        ∀ a ∈ F, a < D.tree.height u → D.bit u a = b a := by
      rcases lt_or_ge i (D.tree.height x) with h | h
      · exact ⟨x,D.tree.prefix_refl _,h,hb i (Finset.mem_insert_self _ _) h,
          fun a ha ↦ hb a (Finset.mem_insert_of_mem ha)⟩
      obtain ⟨u,hu,he,hm⟩ := D.set_bit x i h (b i)
      refine ⟨u,hu,he.symm ▸ lt_succ _,hm,fun a ha ht ↦ ?_⟩
      exact ((succ_le_of_lt (hi a ha)).not_gt (he ▸ ht)).elim
    obtain ⟨u,hu,hu',hm,h⟩ := ex
    obtain ⟨y,hy,hz⟩ := ih u h
    refine ⟨y,D.tree.prefix_trans hu hy,fun z hzy a ha ↦ ?_⟩
    rcases Finset.mem_insert.mp ha with rfl | h'
    · exact (D.bit_prefix (D.tree.prefix_trans hy hzy) hu').trans hm
    exact hz z hzy a h'

end Data

end TopologyByExample.ProjectiveTree
