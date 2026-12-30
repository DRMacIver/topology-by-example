/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.BinaryCodes

/-!
# Reflection after binary projection

Pull back the prescribed family of pairs to integer rows. If two
projected nodes already differ below the reflecting level, so do
any integer rows representing them. This allows us to push the lower
witnesses back down to the binary tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveFree

open SuslinLine

open OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {f : Ω → Row} {E : Encoding}

/-- Every relation on binary nodes reflects below some level for
pairs differing at a specified earlier coordinate. -/
def ReflectsPairs (T : BinarySouslinTree) : Prop :=
  ∀ (R : T.Node → T.Node → Prop) (i : OmegaOne), ∃ a > i,
    ∀ x y, a ≤ T.height x → a ≤ T.height y → x.val i ≠ y.val i → R x y →
      ∃ u v, T.height u < a ∧ T.height v < a ∧ T.Prefix u x ∧ T.Prefix v y ∧ R u v

variable (hf : Free f)

include hf

/-- A projected antichain lives below some countable ordinal. -/
theorem antichains (A : Set (nodes E f))
    (ha : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ IsPrefix height s t) : A.Countable := by
  obtain ⟨a,-,h⟩ := hf.reflect_one (node E f ⁻¹' A) (levels.symm ⊥)
  have hc : {u : Node | u.1 < a}.Countable := by
    refine ((to_countable (Iio a)).prod (countable_univ (α := ℕ))).mono ?_
    exact fun u hu ↦ ⟨hu,mem_univ _⟩
  refine (hc.image (node E f)).mono fun x hx ↦ ?_
  obtain ⟨u,rfl⟩ := onto E f x
  rcases lt_or_ge u.1 a with hu | hu
  · exact ⟨_,hu,rfl⟩
  obtain ⟨v,hv,hv',hp⟩ := h _ (hf.mono (inTree_row u.1 u.2) hu) u hx (fun _ _ ↦ rfl)
  exact ⟨v,hv',by_contra fun hn ↦ ha _ hv _ hx hn
    (node_prefix ⟨hv'.le.trans hu,hp⟩)⟩

/-- The lower witnesses to pair reflection still work after projection. -/
theorem reflect (R : nodes E f → nodes E f → Prop) (i : OmegaOne) : ∃ a > i,
    ∀ x y, a ≤ height x → a ≤ height y → x.val i ≠ y.val i → R x y →
      ∃ u v, height u < a ∧ height v < a ∧ IsPrefix height u x ∧
        IsPrefix height v y ∧ R u v := by
  let S : Set (Node × Node) := {p | R (node E f p.1) (node E f p.2)}
  obtain ⟨a,ha,h⟩ := hf.reflect S (levels.symm i)
  have hi := levels.symm_apply_lt.mp ha
  refine ⟨levels a,hi,fun x y hx hy hne hr ↦ ?_⟩
  obtain ⟨u,rfl⟩ := onto E f x
  obtain ⟨v,rfl⟩ := onto E f y
  rw [height_node] at hx hy
  have hu := levels.le_iff_le.mp hx
  have hv := levels.le_iff_le.mp hy
  have hs : ¬ Agree a (f u.1 u.2) (f v.1 v.2) := by
    intro he
    apply hne
    change project E f u i = project E f v i
    rw [entry (hi.trans_le hx),entry (hi.trans_le hy),he _ ha]
  obtain ⟨⟨r,s⟩,hm,⟨hr',hs'⟩,hu',hv'⟩ := h _ _
    (hf.mono (inTree_row u.1 u.2) hu) (hf.mono (inTree_row v.1 v.2) hv) hs
    (u,v) hr (fun _ _ ↦ rfl) (fun _ _ ↦ rfl)
  exact ⟨node E f r,node E f s,(height_node E _ _).trans_lt (levels.strictMono hr'),
    (height_node E _ _).trans_lt (levels.strictMono hs'),
    node_prefix ⟨hr'.le.trans hu,hu'⟩,node_prefix ⟨hs'.le.trans hv,hv'⟩,hm⟩

end TopologyByExample.ProjectiveFree
