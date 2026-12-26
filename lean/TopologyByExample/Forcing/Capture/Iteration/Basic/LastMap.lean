/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Evaluation
public import TopologyByExample.Forcing.Capture.Iteration.Basic.EntryNames
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Last
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Tail

/-!
# Reading a single successor over a fixed generic

Suppose that at the last coordinate comparisons are forced inclusions
between entries in a table of names. In any one prefix extension we
can read the coordinate as a condition in an inclusion order Q if
the entries enumerate Q. There is no restriction on how Q was chosen
in other extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G : Set ZFSet.{u}}
  {j f X p q t n e a b : ZFSet.{u}} {I : C.Iter f (insert j j)}
  {hg : IsGeneric I.prev.poset G} {Q : ForcingPoset (M.extend _ hg).carrier}

/-- Realize the final coordinate as an inclusion order in this extension. -/
structure LastMap (I : C.Iter f (insert j j)) (X : ZFSet.{u}) (hg : IsGeneric I.prev.poset G)
    (Q : ForcingPoset (M.extend _ hg).carrier) : Prop where
  names : EntryNames I.prev.poset X wide
  eq : apply f j = row M.carrier I.prev.poset.P I.prev.poset.le X wide
  le : ∀ ⦃p q⦄, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q
  condition : ∀ ⦃e⦄, e ∈ entries M.carrier wide → val G (apply X e) ∈ Q.P
  entry : ∀ ⦃t⦄, t ∈ Q.P → ∃ e ∈ entries M.carrier wide, val G (apply X e) = t

namespace LastMap

variable (B : LastMap I X hg Q)

open Classical in
/-- The reading of a condition, with top as default off its support. -/
def read (_ : LastMap I X hg Q) (p : ZFSet.{u}) :=
  if j ∈ dom p then val G (apply X (apply p j)) else Q.one

theorem read_of_mem (h : j ∈ dom p) : B.read p = val G (apply X (apply p j)) :=
  ite_eq_left h

theorem read_of_notMem (h : j ∉ dom p) : B.read p = Q.one :=
  ite_eq_right h

theorem read_push (hp : C.Valid j p) (he : e ∈ entries M.carrier wide) :
    B.read (push j p e) = val G (apply X e) := by
  rw [B.read_of_mem push_dom, push_apply hp I.last_mem he]

theorem mem (hp : C.Valid (insert j j) p) : B.read p ∈ Q.P := by
  by_cases h : j ∈ dom p
  · rw [B.read_of_mem h]
    exact B.condition (hp.entry h)
  rw [B.read_of_notMem h]
  exact Q.one_mem_P

include B in
theorem test (ha : a ∈ entries M.carrier wide) (hb : b ∈ entries M.carrier wide) :
    val G (apply X a) ⊆ val G (apply X b) ↔ ∃ p ∈ G, Test f j p a b := by
  simp only [Test, B.eq]
  exact B.names.row_truth hg ha hb

theorem mono (h : (I.quotient I.prev hg).Le p q) : Q.Le (B.read p) (B.read q) := by
  obtain ⟨hp, hq, hl⟩ := (I.quotient_le I.prev hg).mp h
  obtain ⟨hp, hp'⟩ := (I.mem_quotient I.prev hg).mp hp
  have hq := ((I.mem_quotient I.prev hg).mp hq).1
  by_cases hj : j ∈ dom q
  · obtain ⟨hj', ht⟩ := ((I.last_iff hp hq).mp hl).2 hj
    refine B.le.mpr ⟨B.mem hp, B.mem hq, ?_⟩
    rw [B.read_of_mem hj', B.read_of_mem hj]
    exact (B.test (hp.entry hj') (hq.entry hj)).mpr ⟨_, hp', ht⟩
  rw [B.read_of_notMem hj]
  exact Q.le_one _ (B.mem hp)

/-- The graph is definable even for unrestricted names. -/
theorem graph : Definable2 (M.extend _ hg).carrier
    (fun p t ↦ p ∈ (I.quotient I.prev hg).P ∧ t = B.read p) := by
  let V := (M.extend _ hg).carrier
  have h : M.carrier ⊆ V := subset_genericExtension _ hg.one_mem
  have hP := (I.quotient I.prev hg).P_mem
  have hj := h I.prev.mem
  have hX := h B.names.mem
  have ho := Q.one_mem
  let F := I.prev.poset.tableReader B.names.mem
  have hF : F.eval hg ∈ V := F.eval_mem hg
  have hd : Definable2 V (fun p t ↦ p ∈ (I.quotient I.prev hg).P ∧
      (j ∉ dom p → t = Q.one) ∧
      (j ∈ dom p → t = apply (F.eval hg) (apply X (apply p j)))) := by
    zfdef [apply_def (V := V), apply_internal (V := V)]
  refine hd.of_iff fun ρ _ ↦ and_congr_right fun hp ↦ ?_
  by_cases hm : j ∈ dom (ρ 0)
  · have he := ((I.mem_quotient I.prev hg).mp hp).1.entry hm
    have hv := I.prev.poset.read_table B.names.mem hg (trans (entries_mem wide) he)
      (B.names.name he).isName
    simp only [hm, not_true_eq_false, false_implies, true_implies, true_and, F, hv,
      B.read_of_mem hm]
  simp only [hm, not_false_eq_true, true_implies, false_implies, and_true, B.read_of_notMem hm]

end LastMap

end TopologyByExample.Forcing.CaptureIteration.Plan
