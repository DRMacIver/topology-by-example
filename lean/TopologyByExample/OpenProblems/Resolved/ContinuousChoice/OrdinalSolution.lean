/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Resolved.ContinuousChoice.Assemble

/-!
# Compact spaces with continuous zero multiselections

Order clopen subspaces by induction on a bound on their ranks. Their
highest level is finite, so clopen separation reduces the argument to the
case of a single top point. The marked pieces then give the required order
at limit ranks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ContinuousChoice

open RecentProgress3Part2


variable {X I : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [LinearOrder I] [WellFoundedLT I] {p : Choice X}

private theorem finite_step (a : Run p I) (i : I)
    (ih : ∀ j < i, ∀ W, IsClopen W → W ⊆ a.L j → Good W)
    (s : Finset X) (V : Set X) (hv : IsClopen V) (hle : V ⊆ a.L i)
    (hs : V ∩ a.F i ⊆ s) : Good V := by
  classical
  have : TotallyDisconnectedSpace X := p.disconnected
  induction s using Finset.induction_on generalizing V with
  | empty =>
    exact a.single_step hv hle (fun _ hx => (Finset.notMem_empty _ (hs hx)).elim) ih
  | @insert x s hx rec =>
    obtain ⟨U, hu, hux, hdis⟩ := exists_isClopen_mem_of_isOpen
      s.finite_toSet.isClosed.isOpen_compl (show x ∉ (s : Set X) from hx)
    let A := V ∩ U
    have hc : IsClopen A := hv.inter hu
    have hxonly (y : X) (hy : y ∈ A ∩ a.F i) : y = x :=
      (Finset.mem_insert.mp (hs ⟨hy.1.1, hy.2⟩)).resolve_right (hdis hy.1.2)
    have hA : Good A := a.single_step hc (inter_subset_left.trans hle)
      (fun y hy z hz => (hxonly y hy).trans (hxonly z hz).symm) ih
    have hB : Good (V \ A) := by
      apply rec _ (hv.diff hc) (sdiff_subset.trans hle)
      intro y hy
      exact (Finset.mem_insert.mp (hs ⟨hy.1.1, hy.2⟩)).resolve_left
        (fun he => hy.1.2 ⟨hy.1.1, he.symm ▸ hux⟩)
    have eq : A ∪ (V \ A) = V := union_sdiff_cancel inter_subset_left
    exact eq ▸ hA.concat hB disjoint_sdiff_right hc

private theorem all_good [Nonempty I] (a : Run p I) : Good (univ : Set X) := by
  have step (i : I) : ∀ V, IsClopen V → V ⊆ a.L i → Good V := by
    refine wellFounded_lt.induction (C := fun i => ∀ V, IsClopen V → V ⊆ a.L i → Good V) i ?_
    intro i ih V hv hle
    apply finite_step a i ih (a.finite_B i).toFinset V hv hle
    intro x hx
    exact (a.finite_B i).mem_toFinset.mpr (le_antisymm (hle hx.1) hx.2)
  have hc : (univ : Set X) ⊆ ⋃ i, a.L i := fun x _ =>
    mem_iUnion.mpr ⟨a.rank x, le_rfl⟩
  obtain ⟨i, hi⟩ := isCompact_univ.elim_directed_cover a.L a.open_L hc a.mono_L.directed_le
  exact step i _ isClopen_univ hi

/-- A compact Hausdorff space with a continuous zero multiselection on
its Vietoris hyperspace is homeomorphic to an ordinal. -/
public theorem op4514 : GutevCompactContZeroMultiSelectionOrdinal := by
  rintro Y _ _ _ ⟨Φ, hup, hlo, hs⟩
  let p : Choice Y := ⟨Φ, hup, hlo, hs⟩
  let J := (Order.succ #Y).ord.ToType
  have hl : #Y < #J := by
    rw [show #J = Order.succ #Y from mk_ord_toType _]
    exact Order.lt_succ _
  have : Nonempty J := mk_ne_zero_iff.mp (ne_of_gt (zero_le.trans_lt hl))
  obtain ⟨a⟩ := run_exists p hl
  exact ordinal_of_good (all_good a)

end TopologyByExample.OpenProblems.Resolved.ContinuousChoice
