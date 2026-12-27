/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceDecoder
import TopologyByExample.Forcing.Constructible.Axioms

/-!
# A finite-support model and diagonalization for bounded exit sets

We construct the iteration in the list variant of A. Dow's *Compact C-closed spaces
need not be sequential*. At each branch in the extension, every bounded family
of exits meeting the finite tests has an infinite subset eventually passing
each test. This theorem addresses the bounded case only.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow

open TopologyByExample.Forcing TransitiveModel Iteration Vote

/-- The data of a generic extension by the split and promise orders. -/
structure Run where
  /-- Ground model. -/
  M : CTM.{u}
  /-- Ground bookkeeping. -/
  D : Plan M
  /-- Book of actual orders. -/
  B : Book M
  /-- The final generic filter. -/
  G : Set ZFSet.{u}
  decoder : Decoder (aleph1In M.carrier) D.A
  runs : D.Runs test B
  generic : IsGeneric (B.poset B.index_top) G

/-- Such iterations and generic filters exist. -/
theorem exists_run : Nonempty Run.{u} := by
  obtain ⟨M, -, h, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨A, hm, ha⟩ := exists_decoder M.carrier
  obtain ⟨D, rfl⟩ := exists_plan h hm
  obtain ⟨B, hb⟩ := D.exists_run h uniform
  obtain ⟨G, hg, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  exact ⟨⟨M, D, B, G, ha, hb, hg⟩⟩

namespace Run

variable (W : Run.{u}) {r d Y : ZFSet.{u}}

/-- The final model. -/
abbrev N := W.M.extend _ W.generic

/-- Ground first uncountable ordinal. -/
abbrev O := aleph1In W.M.carrier

/-- The filter as a set in the extension. -/
abbrev g := genericSet (W.B.poset W.B.index_top) W.G

/-- The exit relation on the branch r. -/
def R (r : ZFSet.{u}) := relation W.D W.N.carrier W.g r

/-- The first uncountable ordinal is unchanged. -/
theorem omega_one : aleph1In W.N.carrier = W.O :=
  ccc_aleph1In_eq W.M _ (fsIter_hasCCC W.M W.B.mem W.B.func _ W.B.index_top) W.generic

/-- The relation on a branch lies in the extension. -/
theorem relation_mem (hr : r ∈ W.N.carrier) : W.R r ∈ W.N.carrier :=
  Vote.relation_mem W.D (subset_genericExtension _ W.generic.one_mem)
    (genericSet_mem_genericExtension _ W.generic.toIsFilter) hr

/-- A single iteration handles all bounded positive exit families in the
extension, for all branches of length ω₁. -/
theorem diagonalizes (hr : r ∈ W.N.carrier) (hrs : r ⊆ W.O) (hd : d ∈ W.O)
    (hy : Y ∈ W.N.carrier) (hys : Y ⊆ d) (hp : Promise.Positive W.N.carrier W.O (W.R r) Y) :
    ∃ Z ∈ W.N.carrier, Z ⊆ Y ∧ ¬IsFiniteIn W.N.carrier Z ∧
      ∀ j ∈ W.O, ∃ s ∈ b3FinSubsetsIn W.N.carrier d,
        ∀ i ∈ Z, i ∉ s → ZFSet.pair i j ∈ W.R r := by
  apply W.runs.diagonalizes uniform W.generic hr hrs hd hy hys (agrees W.D W.generic) _ hp
  intro i hi
  have h := isOrdinal_aleph1In.isTransitive _ hd hi
  exact mt (relation_iff W.D h h).mp (fails_self h)

end Run

end TopologyByExample.OpenProblems.Resolved.Dow
