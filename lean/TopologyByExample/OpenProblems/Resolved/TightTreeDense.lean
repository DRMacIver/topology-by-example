/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightTree
import Mathlib.Analysis.Real.Cardinality

/-!
# No dense subspace of the tree has countable tightness

At a point with label b look for branches whose labels agree with b
at only finitely many coordinates. Every neighbourhood contains such a
branch, so it meets the dense subspace there. Countably many such points
can agree with b at only countably many coordinates in total.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TightTree

private theorem many : Uncountable J :=
  aleph0_lt_mk_iff.mp (by simp [J, aleph0_lt_continuum])

private theorem opposite {b : B} {V : Set B} (ho : IsOpen V) (hb : b ∈ V)
    {S : Set B} (hs : S.Finite) : ∃ a ∈ V, a ∉ S ∧ {j | a j = b j}.Finite := by
  classical
  have : Uncountable J := many
  have h : b ∈ V \ (S \ {b}) := ⟨hb, fun h ↦ h.2 rfl⟩
  obtain ⟨F, u, hu, hf⟩ := isOpen_pi_iff.mp (ho.sdiff hs.sdiff.isClosed) b h
  let a (j : J) := if j ∈ F then b j else !(b j)
  have he : {j | a j = b j} ⊆ (F : Set J) := by
    intro j hj
    change a j = b j at hj
    simpa [a] using hj
  have ha : a ∈ V \ (S \ {b}) := hf (mem_pi.mpr fun j hj ↦ by
    rw [show a j = b j from ite_eq_left hj]
    exact (hu _ hj).2)
  have ha' : a ≠ b := by
    intro hab
    obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset F
    exact hj (he (show j ∈ {j | a j = b j} from congrFun hab j))
  exact ⟨a, ha.1, fun h' ↦ ha.2 ⟨h', ha'⟩, F.finite_toSet.subset he⟩

/-- No dense subspace is countably tight. The argument applies at any point of
the subspace; the statement records only the global failure. -/
public theorem no_tight {D : Set X} (hd : Dense D) : ¬CountablyTightSpace D := by
  intro ht
  have : Uncountable J := many
  have : Nonempty X := ⟨base [] (fun _ ↦ false)⟩
  obtain ⟨⟨t, b⟩, hp⟩ := hd.nonempty
  let p : D := ⟨base t b, hp⟩
  let u (d : D) := (view d.val t).2
  let H (d : D) := {j | u d j = b j}
  let A := {d | (H d).Finite}
  have hc : p ∈ closure A := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨W, hw, hW⟩ := isOpen_induced_iff.mp ho
    rw [← hW] at hu ⊢
    obtain ⟨V, hv, hb, S, hs, hS⟩ := large hw (show base t b ∈ W from hu)
    obtain ⟨a, ha, hn, hh⟩ := opposite hv hb hs
    have hne : (branch t a).Nonempty :=
      ⟨base (t ++ [a]) a, List.prefix_refl _⟩
    obtain ⟨y, hy, hy'⟩ := hd.exists_mem_open (clopen (t ++ [a])).isOpen hne
    refine ⟨⟨y, hy⟩, hS a ha hn hy', ?_⟩
    have he : u ⟨y, hy⟩ = a := congrArg Prod.snd (view_branch (show y ∈ branch t a from hy'))
    change {j | u ⟨y, hy⟩ j = b j}.Finite
    rwa [he]
  obtain ⟨C, hC, hc', hy⟩ := ht.out A p hc
  have hg : (⋃ d ∈ C, H d).Countable :=
    hc'.biUnion fun d hd ↦ (show (H d).Finite from hC hd).countable
  apply not_countable_univ (α := J)
  refine hg.mono fun j _ ↦ ?_
  have hj : Continuous (fun d : D ↦ u d j) :=
    (continuous_apply j).comp ((continuous_view t).snd.comp continuous_subtypeVal)
  have hp' : u p j = b j := congrFun (congrArg Prod.snd (view_base t b)) j
  obtain ⟨d, hd', hd''⟩ := mem_closure_iff.mp hy _
    ((isOpen_discrete ({b j} : Set Bool)).preimage hj) hp'
  exact mem_iUnion₂.mpr ⟨d, hd'', hd'⟩

end TopologyByExample.OpenProblems.Resolved.TightTree
