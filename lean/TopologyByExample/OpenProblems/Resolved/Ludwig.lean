/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.LudwigSeparation

/-!
# A normal right-separated space of small hereditary density

Lew Ludwig, Question 2, Oxford 2000, in E. Pearl (ed.),
*Problems from Topology Proceedings* (2003), p. 157.

Take the initial ordinal of the third successor of the continuum.
Every point has a clopen marker containing no later point. The
finite tests defining the topology have a matching property, using
the block colouring in the solution of TBE-OP-0838. This property
has two consequences.

* In each subspace a bounded initial part is dense. Otherwise,
  at every stage pick a point with tests excluding all earlier
  members of the subspace. A matched pair gives a contradiction.
* Two disjoint closed sets cannot both be unbounded. Thus we may
  separate them by inserting a clopen set between a bounded closed
  set and a bounded open neighbourhood. The asymmetric tests are
  designed precisely to allow such interpolation.

The witnessing well-order has the initial ordinal type itself.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.Ludwig

open TopologyByExample.OpenProblems.Solutions.TbeOp0838 Set PearlTopologyProceedings2
open Cardinal hiding univ

private theorem Data.dense_initial (D : Data) (A : Set Index) :
    ∃ b : Index, ∀ U : Set Index, D.Allowed U → ∀ x ∈ A, x ∈ U →
      ∃ y ∈ A, y ∈ U ∧ y < b := by
  by_contra! h
  choose U hu x hx hx' he using h
  have hge : ∀ i, i ≤ x i := fun i ↦ he i _ (hx i) (hx' i)
  choose F hf using fun i ↦ hu i (x i) (hx' i)
  obtain ⟨i, j, hij, hm⟩ := D.match_later x x hge hge F
  exact hij.not_ge (he j (x i) (hx i) (hf j _ hm))

private theorem Data.density (D : Data) : @topHereditaryDensity Index D.topology ≤ M := by
  let := D.topology
  refine ciSup_le' fun A ↦ ?_
  obtain ⟨b, hb⟩ := D.dense_initial A
  let T : Set A := {x | x.val < b}
  have hd : Dense T := by
    refine dense_iff_inter_open.mpr ?_
    rintro W ho ⟨x, hx⟩
    obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ho
    obtain ⟨y, hy, hy', hyb⟩ := hb U hu x.val x.property hx
    exact ⟨⟨y, hy⟩, hy', hyb⟩
  let e : T ↪ Iio b := ⟨fun x ↦ ⟨x.val.val, x.property⟩,
    fun _ _ h ↦ Subtype.ext (Subtype.ext (congrArg (fun a : Iio b ↦ a.val) h))⟩
  exact (csInf_le' (s := {κ | ∃ T : Set A, Dense T ∧ #T = κ}) ⟨T, hd, rfl⟩).trans
    ((mk_le_of_injective e.injective).trans (mk_Iio_succ_le b))

/-- TBE-OP-3724. The space has order type L and hereditary density at most M. -/
public theorem op3724 : OxfordLudwigQ2NormalRightSeparatedLargerThanHereditaryDensity := by
  obtain ⟨D⟩ := data_exists
  exact ⟨Index, D.topology, L, D.normal, D.t1,
    ⟨mk_ix L, inferInstance, inferInstance, D.initial⟩, D.density.trans_lt (Order.lt_succ M)⟩

end TopologyByExample.OpenProblems.Resolved.Ludwig
