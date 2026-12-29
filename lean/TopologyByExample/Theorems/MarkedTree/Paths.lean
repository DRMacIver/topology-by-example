/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedTree.Labels
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Constructions.SumProd

/-!
# Compact path spaces of marked trees

Use all nonempty downward closed chains, including chains with a last node.
The coordinate clopens are point-countable. A base of neighborhoods defined
by cones and their complements gives complete normality, even when several
nodes first separate at a limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MarkedTree.Labels

open Set Topology TopologicalSpace

variable (T : Labels)

/-- The ordinal with empty domain. -/
def root : Height := (wellFounded_lt.has_min univ (univ_nonempty (α := Height))).choose

theorem root_le (a : Height) : root ≤ a :=
  le_of_not_gt ((wellFounded_lt.has_min univ (univ_nonempty (α := Height))).choose_spec.2 a
    (mem_univ _))

/-- A path is a downward closed chain containing the root. -/
def IsPath (x : Height → Bool) : Prop :=
  x root = true ∧ (∀ s t, x s = true → x t = true → T.Prefix s t ∨ T.Prefix t s) ∧
    ∀ s t, T.Prefix s t → x t = true → x s = true

/-- The space of paths, with its topology as a subspace of the Cantor cube. -/
abbrev Path := {x // T.IsPath x}

theorem closed_paths : IsClosed {x | T.IsPath x} := by
  have h (i : Height) : IsClopen {x : Height → Bool | x i = true} :=
    (isClopen_discrete ({true} : Set Bool)).preimage (continuous_apply i)
  have he : {x | T.IsPath x} = {x | x root = true} ∩
      ((⋂ s, ⋂ t, {x | x s = true}ᶜ ∪
        ({x | x t = true}ᶜ ∪ {_x | T.Prefix s t ∨ T.Prefix t s})) ∩
       ⋂ s, ⋂ t, {_x | ¬ T.Prefix s t} ∪ ({x | x t = true}ᶜ ∪ {x | x s = true})) := by
    ext x
    simp only [IsPath, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_union, mem_compl_iff,
      imp_iff_not_or]
  rw [he]
  exact (h _).isClosed.inter ((isClosed_iInter fun s ↦ isClosed_iInter fun t ↦
    (h s).compl.isClosed.union ((h t).compl.isClosed.union isClosed_const)).inter
      (isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ isClosed_const.union
        ((h t).compl.isClosed.union (h s).isClosed)))

instance : CompactSpace T.Path := isCompact_iff_compactSpace.mp T.closed_paths.isCompact

/-- The clopen cone at one node. -/
def cone (a : Height) : Set T.Path := {x | x.val a = true}

theorem clopen_cone (a : Height) : IsClopen (T.cone a) :=
  (isClopen_discrete ({true} : Set Bool)).preimage ((continuous_apply a).comp continuous_subtypeVal)

theorem cone_root : T.cone root = univ := eq_univ_of_forall fun x ↦ x.property.1

theorem cone_nonempty (a : Height) : (T.cone a).Nonempty := by
  classical
  refine ⟨⟨fun b ↦ decide (T.Prefix b a), ?_⟩, decide_eq_true (T.prefix_refl a)⟩
  simp only [IsPath, decide_eq_true_eq]
  exact ⟨⟨root_le _, fun _ hi ↦ ((root_le _).not_gt hi).elim⟩, fun _ _ h h' ↦ h.total h',
    fun _ _ h h' ↦ h.trans h'⟩

variable {T} {a b : Height} {x y z : T.Path}

theorem Prefix.cone_subset (h : T.Prefix a b) : T.cone b ⊆ T.cone a :=
  fun x hx ↦ x.property.2.2 _ _ h hx

theorem Path.total (ha : x ∈ T.cone a) (hb : x ∈ T.cone b) : T.Prefix a b ∨ T.Prefix b a :=
  x.property.2.1 _ _ ha hb

theorem countable_cones (x : T.Path) : {a | x ∈ T.cone a}.Countable :=
  countable_chain fun _ ha _ hb ↦ Path.total ha hb

theorem path_ext (h : ∀ i, x ∈ T.cone i ↔ y ∈ T.cone i) : x = y :=
  Subtype.ext (funext fun i ↦ Bool.eq_iff_iff.mpr (h i))

end TopologyByExample.MarkedTree.Labels
