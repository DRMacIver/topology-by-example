/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import Mathlib.Data.List.Infix
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# A tree with a compact cube at each node

At each finite word t put a copy of a compact cube B. Above the point
labelled a in this copy attach the subtree starting at t followed by a.
The subtree is clopen. A neighbourhood of a point in this copy includes
nearby labels and all but finitely many of their whole subtrees.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.TightTree

/-- An uncountable index set of cardinality continuum. -/
abbrev J := ℕ → Bool

/-- The alphabet and the compact space at each node. -/
abbrev B := J → Bool

/-- Tree nodes. -/
abbrev Node := List B

/-- A point consists of a node and a label at that node. -/
@[ext] structure X where
  /-- The node. -/
  node : Node
  /-- The position in its cube. -/
  label : B

/-- Rooted subtree. -/
def cone (t : Node) : Set X := {x | t <+: x.node}

/-- The subtree attached to a given point. -/
def branch (t : Node) (a : B) := cone (t ++ [a])

/-- Points in the copy of B at t. -/
def base (t : Node) (b : B) : X := ⟨t, b⟩

/-- The node itself or one of its immediate subtrees. -/
theorem split_cone {t : Node} {x : X} (hx : x ∈ cone t) :
    x = base t x.label ∨ ∃ a, x ∈ branch t a := by
  have h : t <+: x.node := hx
  rcases h.length_le.eq_or_lt with he | hl
  · exact Or.inl (X.ext (h.eq_of_length he).symm rfl)
  exact Or.inr ⟨_, List.concat_get_prefix h hl⟩

/-- No point of the base copy belongs to an attached subtree. -/
theorem outside (t : Node) (b a : B) : base t b ∉ branch t a := by
  intro h
  have h' : (t ++ [a]).length ≤ t.length := List.IsPrefix.length_le h
  simp at h'

/-- The subtree determines its attaching label. -/
theorem unique {t : Node} {a b : B} {x : X}
    (ha : x ∈ branch t a) (hb : x ∈ branch t b) : a = b := by
  have h : t ++ [a] <+: t ++ [b] := List.prefix_of_prefix_length_le ha hb (by simp)
  simpa using h.eq_of_length (by simp)

/-- Record membership of the subtree at t together with the label visible
from t. A point in a child subtree shows its attaching label. -/
def view (x : X) (t : Node) : Bool × B := by
  classical
  exact if x ∈ cone t then
    if h : ∃ a, x ∈ branch t a then (true, h.choose) else (true, x.label)
  else (false, fun _ ↦ false)

/-- View of a point at its own node. -/
theorem view_base (t : Node) (b : B) : view (base t b) t = (true, b) := by
  have h : base t b ∈ cone t := List.prefix_refl _
  have hn : ¬∃ a, base t b ∈ branch t a := fun ⟨a, ha⟩ ↦ outside _ _ _ ha
  rw [view, ite_eq_left h, dite_eq_right hn]
  rfl

/-- All points in a given child subtree have the same view from the parent. -/
theorem view_branch {t : Node} {a : B} {x : X} (hx : x ∈ branch t a) :
    view x t = (true, a) := by
  have h : x ∈ cone t := (List.prefix_append _ _).trans hx
  have hb : ∃ d, x ∈ branch t d := ⟨a, hx⟩
  simp only [view, ite_eq_left h, dite_eq_left hb, unique hb.choose_spec hx]

/-- These coordinates define the topology. -/
instance : TopologicalSpace X := TopologicalSpace.induced view inferInstance

private theorem cone_iff (x : X) (t : Node) : (view x t).1 = true ↔ x ∈ cone t := by
  by_cases h : x ∈ cone t
  · rcases split_cone h with he | ⟨a, ha⟩
    · exact iff_of_true (by rw [he, view_base]) h
    exact iff_of_true (by rw [view_branch ha]) h
  simp [view, h]

private theorem embed : IsEmbedding view := by
  refine ⟨⟨rfl⟩, fun x y h ↦ ?_⟩
  have hx : x.node <+: y.node := (cone_iff y x.node).mp (by
    rw [← h]; exact (cone_iff _ _).mpr (List.prefix_refl _))
  have hy : y.node <+: x.node := (cone_iff x y.node).mp (by
    rw [h]; exact (cone_iff _ _).mpr (List.prefix_refl _))
  have he := hx.eq_of_length (hx.length_le.antisymm hy.length_le)
  refine X.ext he ?_
  have hs : view x x.node = (true, x.label) := view_base _ _
  have ht : view y y.node = (true, y.label) := view_base _ _
  rw [h, he, ht] at hs
  exact (congrArg Prod.snd hs).symm

instance : T35Space X := embed.t35Space

/-- Each view is continuous. -/
theorem continuous_view (t : Node) : Continuous (fun x ↦ view x t) :=
  (continuous_apply t).comp embed.continuous

/-- All cones are clopen. -/
theorem clopen (t : Node) : IsClopen (cone t) := by
  have he : cone t = (fun x ↦ (view x t).1) ⁻¹' {true} := Set.ext fun x ↦ (cone_iff x t).symm
  rw [he]
  exact (show IsClopen ({true} : Set Bool) from
    ⟨isClosed_singleton, isOpen_discrete _⟩).preimage (continuous_view t).fst

private theorem constant {t u : Node} (h : u ≠ t) (b : B) (x : X)
    (hx : x.node = t ∨ ∃ a ∉ u, x ∈ branch t a) : view x u = view (base t b) u := by
  by_cases hu : u <+: t
  · have hl := hu.length_le.lt_of_ne fun he ↦ h (hu.eq_of_length he)
    let d := t.get ⟨u.length, hl⟩
    have hd : u ++ [d] <+: t := List.concat_get_prefix hu hl
    have ht : t <+: x.node := by
      rcases hx with hx | ⟨a, _, ha⟩
      · rw [hx]
      exact (List.prefix_append _ _).trans ha
    exact (view_branch (show x ∈ branch u d from hd.trans ht)).trans
      (view_branch (show base t b ∈ branch u d from hd)).symm
  have h' : x ∉ cone u := by
    intro h'
    have hxu : u <+: x.node := h'
    rcases hx with hx | ⟨a, ha, hax⟩
    · exact hu (hx ▸ hxu)
    by_cases hl : u.length ≤ t.length
    · exact hu (List.prefix_of_prefix_length_le hxu ((List.prefix_append _ _).trans hax) hl)
    have hp : t ++ [a] <+: u :=
      List.prefix_of_prefix_length_le hax hxu (by simpa using lt_of_not_ge hl)
    exact ha (hp.sublist.subset (by simp))
  have hb : base t b ∉ cone u := hu
  simp only [view, ite_eq_right h', ite_eq_right hb]

/-- The copy of the alphabet at a fixed node is continuously parametrized. -/
theorem continuous_base (t : Node) : Continuous (base t) := by
  apply embed.isInducing.continuous_iff.mpr
  apply continuous_pi
  intro u
  by_cases h : u = t
  · subst u
    exact (continuous_const.prodMk continuous_id).congr fun a ↦ (view_base t a).symm
  exact continuous_const.congr fun a ↦
    (constant h (fun _ ↦ false) (base t a) (Or.inl rfl)).symm

/-- An open neighbourhood contains all branches over a neighbourhood in the
alphabet, apart from finitely many exceptional branches. -/
theorem large {t : Node} {b : B} {U : Set X} (hu : IsOpen U) (ht : base t b ∈ U) :
    ∃ V : Set B, IsOpen V ∧ b ∈ V ∧ ∃ S : Set B, S.Finite ∧
      ∀ a ∈ V, a ∉ S → branch t a ⊆ U := by
  classical
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, v, hv, hw'⟩ := isOpen_pi_iff.mp hw (view (base t b)) ht
  have hh : ∃ V : Set B, IsOpen V ∧ b ∈ V ∧ ∀ a ∈ V, t ∈ F → (true, a) ∈ v t := by
    by_cases h : t ∈ F
    · refine ⟨(fun a : B ↦ (true, a)) ⁻¹' v t,
        (hv t h).1.preimage (continuous_const.prodMk continuous_id), ?_, fun _ ha _ ↦ ha⟩
      change (true, b) ∈ v t
      rw [← view_base t b]
      exact (hv t h).2
    exact ⟨univ, isOpen_univ, mem_univ _, fun _ _ ht ↦ (h ht).elim⟩
  obtain ⟨V, ho, hb, hm⟩ := hh
  let S := ⋃ u ∈ (F : Set Node), {a | a ∈ u}
  refine ⟨V, ho, hb, S, F.finite_toSet.biUnion fun u _ ↦ u.finite_toSet, ?_⟩
  intro a ha ha' x hx
  apply hw'
  refine mem_pi.mpr fun u hu ↦ ?_
  by_cases he : u = t
  · subst u
    rw [view_branch hx]
    exact hm a ha hu
  have hau : a ∉ u := fun h ↦ ha' (mem_iUnion₂.mpr ⟨u, hu, h⟩)
  rw [constant he b x (Or.inr ⟨a, hau, hx⟩)]
  exact (hv u hu).2

end TopologyByExample.OpenProblems.Resolved.TightTree
