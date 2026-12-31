/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveParity.Family

/-!
# The three different projections have non-Lindelöf product

Parity holds below the height of any common row. On the
other hand, every given triple violates parity at arbitrarily
high marker coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

namespace Family

variable (P : Family)

/-- The three-fold mixed product. -/
abbrev Triple := ∀ i, P.X i

/-- Bits of a triple of points at a given level. -/
def read (x : P.Triple) (i : Fin 3) (a : OmegaOne) := (P.part i).code (x i) a

/-- A triple always violates parity somewhere, by a marker which
matches the first point and neither of the other two. -/
theorem violates (x : P.Triple) :
    ∃ a, P.read x 2 a ≠ (P.read x 0 a ^^ P.read x 1 a) := by
  have ex (i : Fin 3) : ∃ u, P.pt i u = x i ↔ i = 0 := by
    by_cases hi : i = 0
    · obtain ⟨u,hu⟩ := P.pt_onto i (x i)
      exact ⟨u,iff_of_true hu hi⟩
    obtain ⟨z,hz⟩ := exists_ne (x i)
    obtain ⟨u,rfl⟩ := P.pt_onto i z
    exact ⟨u,iff_of_false hz hi⟩
  choose v hv using ex
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable
    (countable_range (fun i ↦ (P.part i).tree.height (x i)))
  obtain ⟨a,ha,hm⟩ := P.fresh v b
  have he (i : Fin 3) : P.read x i a = decide (i = 0) := by
    have hi : (P.part i).tree.height (x i) ≤ a := (hb (mem_range_self i)).trans ha
    unfold read Data.code Data.bit
    rw [ite_eq_right hi.not_gt]
    have ht : (P.part i).mark a = P.pt i (v i) := by
      change P.pt i (P.marks a i) = _
      rw [hm]
    exact decide_eq_decide.mpr ⟨fun e ↦ (hv i).mp (ht.symm.trans e),
      fun e ↦ ht.trans ((hv i).mpr e)⟩
  exact ⟨a,by rw [he,he,he]; decide⟩

/-- Every countable list of tests can be passed simultaneously by a
triple obtained from one sufficiently high row. -/
theorem passes {S : Set OmegaOne} (hs : S.Countable) :
    ∃ x : P.Triple, ∀ a ∈ S, P.read x 2 a = (P.read x 0 a ^^ P.read x 1 a) := by
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable hs
  let u : Node := (levels.symm (Order.succ b),0)
  refine ⟨fun i ↦ P.pt i u,fun a ha ↦ ?_⟩
  have hi : a < levels u.1 :=
    (hb ha).trans_lt ((Order.lt_succ _).trans_eq (levels.apply_symm_apply _).symm)
  unfold read
  rw [P.pt_bit _ _ hi,P.pt_bit _ _ hi,P.pt_bit _ _ hi,parity]

/-- Despite the hereditary Lindelöf property of all mixed pairs, the
three-fold mixed product is not Lindelöf. -/
theorem not_lindelof_triple : ¬ LindelofSpace P.Triple := by
  intro h
  let U (a : OmegaOne) := {x : P.Triple | P.read x 2 a ≠ (P.read x 0 a ^^ P.read x 1 a)}
  have hc (a) (i : Fin 3) : Continuous (fun x : P.Triple ↦ P.read x i a) :=
    (continuous_apply a).comp ((P.part i).continuous_code.comp (continuous_apply i))
  have ho (a) : IsOpen (U a) :=
    isOpen_ne_fun (hc a 2)
      ((continuous_of_discreteTopology (f := fun p : Bool × Bool ↦ p.1 ^^ p.2)).comp
        ((hc a 0).prodMk (hc a 1)))
  obtain ⟨S,hs,hcov⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr (P.violates x))
  obtain ⟨x,hx⟩ := P.passes hs
  obtain ⟨a,ha,hn⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  exact hn (hx a ha)

end Family

end TopologyByExample.ProjectiveParity
