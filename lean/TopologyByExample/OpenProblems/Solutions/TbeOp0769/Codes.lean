/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0769.Obstruction
public import TopologyByExample.OpenProblems.Solutions.TbeOp1286.Basic
public import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# TBE-OP-0769. Inseparable supports and countable ranks

The closed universal relation from TbeOp1286 codes both a proposed Borel
separator and its complement. Evaluating both codes at their interleaving
defeats every separator. Repeatedly prune nodes with no remaining immediate
successor in the tree for the first code. Once pruning stabilizes, the
survival of the root detects an infinite branch.

The diagonal argument is related to the inseparability construction in
D. Marker, *Descriptive Set Theory*, §5, Proposition 5.23.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0769

open Set Function Filter Topology
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.OrdinalCombinatorics

open TopologyByExample.OpenProblems.Solutions.TbeOp1286
open TopologicalSpace Encodable MeasureTheory

/-- Space carrying both codes. -/
abbrev Base := ℕ → Bool

/-- Index for the pruning stages. -/
abbrev Stage := TopologyByExample.OrdinalCombinatorics.OmegaOne

/-- Code stored in the even bits. -/
def evenBits (z : Base) : Base := fun n => z (2 * n)

/-- Code stored in the odd bits. -/
def oddBits (z : Base) : Base := fun n => z (2 * n + 1)

/-- Membership in the projection of the coded closed set. -/
def accepts (c z : Base) : Prop := ∃ w, (c, w, z) ∈ D

/-- Points rejected by the first code but accepted by the second. -/
def left : Set Base := {z | ¬accepts (evenBits z) z ∧ accepts (oddBits z) z}

/-- Points accepted by the first code but rejected by the second. -/
def right : Set Base := {z | accepts (evenBits z) z ∧ ¬accepts (oddBits z) z}

private theorem code_of_borel {C : Set Base} (hc : MeasurableSet C) :
    ∃ c, ∀ z, accepts c z ↔ z ∈ C := by
  have : SeparableSpace Base := inferInstance
  have : IsCompletelyMetrizableSpace Base := inferInstance
  have : PolishSpace Base := inferInstance
  obtain ⟨Y, _, _, f, hf, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hc.analyticSet
  rcases isEmpty_or_nonempty Y with h | h
  · refine ⟨fun _ => false, fun z => iff_of_false ?_ (by simp)⟩
    rintro ⟨w, hw⟩
    exact Bool.false_ne_true (hw 0)
  · obtain ⟨g, hg, hsurj⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
    exact ⟨code (f ∘ g), fun z => (section_code (hf.comp hg) z).trans (by
      rw [hsurj.range_comp])⟩

/-- A Borel separator would disagree with itself at the combined code. -/
theorem inseparable (C : Set Base) (hc : MeasurableSet C)
    (hs : left ⊆ C) (ht : Disjoint right C) : False := by
  obtain ⟨a, ha⟩ := code_of_borel hc
  obtain ⟨b, hb⟩ := code_of_borel hc.compl
  let z := fun i : ℕ => if i % 2 = 0 then a (i / 2) else b (i / 2)
  have he : evenBits z = a := by
    funext n
    simp [evenBits, z]
  have ho : oddBits z = b := by
    funext n
    simp only [oddBits, z, ite_eq_right (show (2 * n + 1) % 2 ≠ 0 by omega)]
    congr 1
    omega
  by_cases h : z ∈ C
  · apply Set.disjoint_left.mp ht _ h
    exact ⟨he.symm ▸ (ha z).mpr h, ho.symm ▸ fun h' => (hb z).mp h' h⟩
  · apply h
    exact hs ⟨he.symm ▸ fun h' => h ((ha z).mp h'), ho.symm ▸ (hb z).mpr h⟩

/-- The first support is nonempty by inseparability. -/
theorem left_nonempty : left.Nonempty := by
  by_contra h
  exact inseparable ∅ MeasurableSet.empty (fun _ hx => (h ⟨_, hx⟩).elim) (disjoint_empty _)

/-- The second support is nonempty by inseparability. -/
theorem right_nonempty : right.Nonempty := by
  by_contra h
  exact inseparable univ MeasurableSet.univ (subset_univ _)
    (Set.disjoint_left.mpr fun _ hx _ => h ⟨_, hx⟩)

/-- Index of the pair of prefixes to be tested at a node. -/
def test (s : List ℕ) (z : Base) : ℕ := encode (s, pre z s.length)

/-- Points whose first code accepts the finite test at the given node. -/
def nodes (s : List ℕ) : Set Base := {z | evenBits z (test s z) = true}

private theorem nodes_borel (s : List ℕ) : MeasurableSet (nodes s) := by
  have ht : Continuous (test s) := by
    exact (continuous_of_discreteTopology
      (f := fun v : Fin s.length → Bool => encode (s, List.ofFn v))).comp
      (show Continuous fun z : Base => fun i : Fin s.length => z i from by fun_prop)
  have he : nodes s = ⋃ k : ℕ, (test s ⁻¹' {k}) ∩ {z : Base | z (2 * k) = true} := by
    ext z
    simp [nodes, evenBits]
  rw [he]
  exact MeasurableSet.iUnion fun k => ((measurableSet_singleton k).preimage ht.measurable).inter
    ((measurableSet_singleton true).preimage (continuous_apply (2 * k)).measurable)

private theorem pre_succ (w : ℕ → ℕ) (n : ℕ) :
    pre w (n + 1) = (pre w n).concat (w n) :=
  List.ofFn_succ' (fun i : Fin (n + 1) => w i)

private theorem branch_iff (z : Base) (w : ℕ → ℕ) :
    (evenBits z, w, z) ∈ D ↔ ∀ n, z ∈ nodes (pre w n) := by
  simp [D, idx, nodes, test]

/-- Points for which an immediate successor remains. -/
def child (A : List ℕ → Set Base) (s : List ℕ) : Set Base := ⋃ k, A (s.concat k)

/-- Points where the node passes its test and has a successor at each earlier level. -/
def survives (a : Stage) (s : List ℕ) : Set Base :=
  nodes s ∩ ⋂ b : Iio a, child (survives b.val) s
termination_by a
decreasing_by exact b.property

private theorem survives_borel (a : Stage) (s : List ℕ) : MeasurableSet (survives a s) := by
  induction a using (wellFounded_lt (α := Stage)).induction generalizing s with
  | h a ih =>
    rw [survives]
    exact (nodes_borel s).inter <| MeasurableSet.iInter fun b =>
      MeasurableSet.iUnion fun _ => ih b.val (mem_Iio.mp b.property) _

/-- The event that node s is removed at stage a. -/
def event (s : List ℕ) (a : Stage) : Set Base :=
  survives a s \ child (survives a) s

/-- Removal at a fixed stage is a Borel event. -/
theorem event_borel (s : List ℕ) (a : Stage) : MeasurableSet (event s a) :=
  (survives_borel a s).diff (MeasurableSet.iUnion fun _ => survives_borel a _)

private theorem survives_child {s : List ℕ} {a b : Stage} {z : Base}
    (h : a < b) (hz : z ∈ survives b s) : z ∈ child (survives a) s := by
  rw [survives] at hz
  exact mem_iInter.mp hz.2 ⟨a, mem_Iio.mpr h⟩

/-- For each node the stages of removal are mutually exclusive. -/
theorem event_unique (s : List ℕ) (a b : Stage) (z : Base)
    (ha : z ∈ event s a) (hb : z ∈ event s b) : a = b := by
  rcases lt_trichotomy a b with h | h | h
  · exact (ha.2 (survives_child h hb.1)).elim
  · exact h
  · exact (hb.2 (survives_child h ha.1)).elim

private theorem survives_branch {w : ℕ → ℕ} {z : Base} (hw : (evenBits z, w, z) ∈ D)
    (a : Stage) (n : ℕ) : z ∈ survives a (pre w n) := by
  induction a using (wellFounded_lt (α := Stage)).induction generalizing n with
  | h a ih =>
    rw [survives]
    refine ⟨(branch_iff z w).mp hw n, mem_iInter.mpr fun b => ?_⟩
    exact mem_iUnion.mpr ⟨w n, pre_succ w n ▸ ih b.val (mem_Iio.mp b.property) (n + 1)⟩

private theorem branch_of_stability {z : Base} {a : Stage} (hz : z ∈ (⋃ s, event s a)ᶜ)
    (hroot : z ∈ survives a []) : accepts (evenBits z) z := by
  let A := {s : List ℕ | z ∈ survives a s}
  have step (s : A) : ∃ k, s.val.concat k ∈ A := by
    by_contra h
    have hn : z ∉ child (survives a) s.val := fun hc => h (mem_iUnion.mp hc)
    exact hz (mem_iUnion.mpr ⟨s.val, s.property, hn⟩)
  choose pick hn using step
  let path := Nat.rec (motive := fun _ => A) ⟨[], hroot⟩
    (fun _ s => ⟨s.val.concat (pick s), hn s⟩)
  let w := fun n => pick (path n)
  have hp (n) : pre w n = (path n).val := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [pre_succ, ih]
  refine ⟨w, (branch_iff z w).mpr ?_⟩
  intro n
  rw [hp]
  have h : z ∈ survives a (path n).val := (path n).property
  rw [survives] at h
  exact h.1

/-- Wherever no node is removed at stage a, a Borel set separates the two supports.
Use the points where the root has already disappeared. -/
theorem separator (a : Stage) :
    ∃ C : Set Base, MeasurableSet C ∧ left ∩ (⋃ s, event s a)ᶜ ⊆ C ∧ Disjoint right C := by
  refine ⟨(survives a [])ᶜ, (survives_borel a []).compl, ?_, ?_⟩
  · exact fun _ h hroot => h.1.1 (branch_of_stability h.2 hroot)
  · refine Set.disjoint_left.mpr ?_
    rintro z ⟨⟨w, hw⟩, _⟩ hz
    exact hz (survives_branch hw a 0)

end TopologyByExample.OpenProblems.Solutions.TbeOp0769
