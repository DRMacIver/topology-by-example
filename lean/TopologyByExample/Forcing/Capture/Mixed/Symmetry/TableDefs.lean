/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Horizontal.Guided
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.DefinedNames
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.IterFormula
import TopologyByExample.Forcing.Capture.Frame.Formula.Operations

/-!
# Names for the tables of orders

Suppose that every generic extension by `P` contains the iterations and the tokens of a `ChainData`,
all of the same length `κ`, and that the system of assignments, the book and the enumeration of the
tokens have names. The conditions of the horizontal order at a cut `i ≤ κ`, and those of the
pattern order, are then given by formulas. So one name denotes the table of the horizontal orders
in every extension (`exists_E_table_name`), and another one the table of the pattern orders
(`exists_T_table_name`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CaptureFormula FormulaMeta CapturePatterns CaptureHorizontal
open CaptureStages CaptureIteration CaptureIteration.Plan CaptureJoint

variable {M : CTM.{u}} {κ i s z : ZFSet.{u}}

/-- The graph of `α ↦ oddIdx α` on `κ`. -/
def oddBijGraph (κ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun α y ↦ y = oddIdx α) κ (oddSet κ)

/-- The graph of the odd indices belongs to the model. -/
theorem oddBijGraph_mem (hκ : κ ∈ M.carrier) : oddBijGraph κ ∈ M.carrier :=
  pairSep_mem definable_oddIdx hκ (oddSet_mem hκ)

/-- The even indices given by a subset of `κ`. -/
theorem ran_evenBijGraph (hi : i ⊆ κ) : ran (restrict (evenBijGraph κ) i) = evenSet i := by
  ext y
  simp only [mem_ran, pair_mem_restrict, evenBijGraph, Filling.pair_mem_pairSep, mem_evenSet]
  exact exists_congr fun α ↦ ⟨fun h ↦ ⟨h.2, h.1.2.2.symm⟩,
    fun ⟨h, e⟩ ↦ ⟨⟨hi h, ⟨α, hi h, e⟩, e.symm⟩, h⟩⟩

/-- The odd indices given by a subset of `κ`. -/
theorem ran_oddBijGraph (hi : i ⊆ κ) : ran (restrict (oddBijGraph κ) i) = oddSet i := by
  ext y
  simp only [mem_ran, pair_mem_restrict, oddBijGraph, Filling.pair_mem_pairSep, mem_oddSet]
  exact exists_congr fun α ↦ ⟨fun h ↦ ⟨h.2, h.1.2.2.symm⟩,
    fun ⟨h, e⟩ ↦ ⟨⟨hi h, ⟨α, hi h, e⟩, e.symm⟩, h⟩⟩

variable {D B E t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- The code of a pair of conditions is a uniform term. -/
theorem term_pack (hD : Term D) (hB : Term B) :
    Term fun V _ ρ ↦ CaptureJoint.pack (D V ρ) (B V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ (ρ 1 = ∅ ∧ ρ 2 = ∅ ∧ ρ 0 = ∅) ∨
      ¬(ρ 1 = ∅ ∧ ρ 2 = ∅) ∧ ρ 0 = ZFSet.pair (ρ 1) (ρ 2) := by uform
  exact ⟨fun V _ ρ hρ ↦ CaptureJoint.pack_mem (hD.mem V ρ hρ) (hB.mem V ρ hρ),
    app₃ (R := fun _ _ y x z ↦ y = CaptureJoint.pack x z)
      (h.of_iff fun _ _ _ _ ↦ by unfold CaptureJoint.pack; split <;> grind)
      (.var 0) hD.shift hB.shift⟩

/-- The assignments with domain in `E` that are allowed by the system `B` on `D`. -/
def PatternAt (V : Set ZFSet.{u}) [TransitiveModel V] (D B E s : ZFSet.{u}) : Prop :=
  s ∈ patterns V D B false ∧ dom s ⊆ E

/-- The allowed assignments are uniformly definable, with terms for the parameters. -/
theorem uniform_pattern (hD : Term D) (hB : Term B) (hE : Term E) (ht : Term t) :
    Uniform fun V _ ρ ↦ PatternAt V (D V ρ) (B V ρ) (E V ρ) (t V ρ) :=
  .and (app₃ (R := fun V _ s D B ↦ s ∈ patterns V D B false) (uniform_patterns false) ht hD hB)
    (sub (.domain ht) hE)

/-- The members of a table of codes. -/
theorem mem_table_iff {V : Set ZFSet.{u}} [TransitiveModel V] {δ : ZFSet.{u}}
    (Q : ∀ {i}, i ∈ δ → ForcingPoset V) :
    z ∈ ZFSet.pairSep (fun i r ↦ ∃ hi : i ∈ δ, r = record (Q hi)) δ
      (ZFSet.range fun i : δ ↦ record (Q i.property)) ↔
    ∃ i, ∃ hi : i ∈ δ, z = ZFSet.pair i (record (Q hi)) := by
  rw [ZFSet.mem_pairSep]
  exact ⟨fun ⟨i, _, _, _, h, hi, e⟩ ↦ ⟨i, hi, e ▸ h⟩, fun ⟨i, hi, h⟩ ↦
    ⟨i, hi, _, ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩, h, hi, rfl⟩⟩

/-- The conditions of the horizontal order at the cut `i`: pairs of a condition of the iteration
and an assignment on the odd indices, coded by one set. -/
def HorAt (V : Set ZFSet.{u}) [TransitiveModel V] (κ o C B i z : ZFSet.{u}) : Prop :=
  ∃ p ∈ V, ValidAt V κ C i p ∧ ∃ q ∈ V, PatternAt V κ B (ran (restrict o i)) q ∧
    z = CaptureJoint.pack p q

/-- The order relation of the horizontal order at the cut `i`. -/
def HorLeAt (V : Set ZFSet.{u}) [TransitiveModel V] (κ o C B f i z : ZFSet.{u}) : Prop :=
  ∃ p ∈ V, ValidAt V κ C i p ∧ ∃ q ∈ V, PatternAt V κ B (ran (restrict o i)) q ∧
    ∃ r ∈ V, ValidAt V κ C i r ∧ ∃ t ∈ V, PatternAt V κ B (ran (restrict o i)) t ∧
      Extends f p r ∧ t ⊆ q ∧ z = ZFSet.pair (CaptureJoint.pack p q) (CaptureJoint.pack r t)

/-- The conditions of the horizontal orders. -/
theorem mem_horPoset_iff (d : ChainData M) (hi : i ∈ d.δ) :
    z ∈ (d.horPoset hi).P ↔ HorAt M.carrier d.κ (oddBijGraph d.κ) d.C.B d.B i z := by
  rw [HorAt, ran_oddBijGraph (d.sub_κ hi)]
  refine mem_points.trans ⟨fun ⟨p, hp, q, hq, h⟩ ↦ ?_, fun ⟨p, hp, h₁, q, hq, h₂, h⟩ ↦ ?_⟩
  · have hp' := TransitiveModel.trans (d.realIter hi).poset.P_mem hp
    exact ⟨p, hp', d.C_len ▸ (mem_iter_iff _ hp').mp hp, q,
      TransitiveModel.trans (d.discPoset hi).P_mem hq, System.mem_poset.mp hq, h⟩
  · exact ⟨p, (mem_iter_iff _ hp).mpr (d.C_len.symm ▸ h₁), q, System.mem_poset.mpr h₂, h⟩

/-- The order relations of the horizontal orders. -/
theorem mem_horPoset_le_iff (d : ChainData M) (hi : i ∈ d.δ) :
    z ∈ (d.horPoset hi).le ↔ HorLeAt M.carrier d.κ (oddBijGraph d.κ) d.C.B d.B d.f i z := by
  have hv {p} (hp : p ∈ M.carrier) : p ∈ (d.realIter hi).poset.P ↔
      ValidAt M.carrier d.κ d.C.B i p := d.C_len ▸ mem_iter_iff (d.realIter hi) hp
  rw [HorLeAt, ran_oddBijGraph (d.sub_κ hi)]
  constructor
  · intro h
    obtain ⟨x, hx, y, hy, rfl, p, hp, q, hq, r, hr, t, ht, rfl, rfl, h₁, h₂⟩ :=
      ZFSet.mem_pairSep.mp h
    have hm {x} := TransitiveModel.trans (y := x) (d.realIter hi).poset.P_mem
    have hm' {x} := TransitiveModel.trans (y := x) (d.discPoset hi).P_mem
    exact ⟨p, hm hp, (hv (hm hp)).mp hp, q, hm' hq, System.mem_poset.mp hq, r, hm hr,
      (hv (hm hr)).mp hr, t, hm' ht, System.mem_poset.mp ht, ((d.realIter hi).le_iff.mp h₁).2.2,
      (System.le_iff.mp h₂).2.2, rfl⟩
  · rintro ⟨p, hp, h₁, q, hq, h₂, r, hr, h₃, t, ht, h₄, hx, hs, rfl⟩
    rw [← hv hp] at h₁
    rw [← hv hr] at h₃
    exact product_le.mpr ⟨(d.realIter hi).le_iff.mpr ⟨(d.realIter hi).mem_iff.mp h₁,
      (d.realIter hi).mem_iff.mp h₃, hx⟩, System.le_iff.mpr ⟨System.mem_poset.mpr h₂,
      System.mem_poset.mpr h₄, hs⟩⟩

variable {P : ForcingPoset M.carrier}

/-- The table of the horizontal orders has a name. -/
theorem exists_E_table_name (hκ : κ ∈ M.carrier) (B C f : P.Name)
    (d : ∀ G (hG : IsGeneric P G), ChainData (M.extend P hG)) (hd : ∀ G hG, (d G hG).κ = κ)
    (hB : ∀ G hG, (d G hG).B = B.eval hG) (hC : ∀ G hG, (d G hG).C.B = C.eval hG)
    (hf : ∀ G hG, (d G hG).f = f.eval hG) :
    ∃ τ : P.Name, ∀ G (hG : IsGeneric P G), τ.eval hG = (d G hG).E_table := by
  refine exists_table_name (insert_mem hκ hκ) (fun
      | 0 => P.checkName hκ | 1 => P.checkName (oddBijGraph_mem hκ) | 2 => C | 3 => B | _ => f)
    (Φ := fun V _ i z ρ ↦ HorAt V (ρ 0) (ρ 1) (ρ 2) (ρ 3) i z)
    (Ψ := fun V _ i z ρ ↦ HorLeAt V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) i z)
    ?_ ?_ _ (fun G hG ↦ (d G hG).E_table_mem) fun G hG ↦ ?_
  · unfold HorAt
    uform_auto [uniform_valid, uniform_pattern, term_pack]
  · unfold HorLeAt
    uform_auto [uniform_valid, uniform_pattern, term_pack, uniform_extends]
  · obtain rfl := hd G hG
    refine ⟨fun i hi ↦ (d G hG).horPoset hi, fun z ↦ mem_table_iff _, fun i hi ↦
      ⟨(d G hG).hor_top _, fun p _ ↦ ?_, fun z _ ↦ ?_⟩⟩
    · rw [mem_horPoset_iff, hB, hC]
      simp only [ForcingPoset.Name.eval_checkName]
    · rw [mem_horPoset_le_iff, hB, hC, hf]
      simp only [ForcingPoset.Name.eval_checkName]

/-- The conditions of the pattern order at the cut `i`. -/
def TailAt (V : Set ZFSet.{u}) [TransitiveModel V] (κ e o tok B i s : ZFSet.{u}) : Prop :=
  PatternAt V (ran tok) B
    (ran (restrict tok (κ \ (ran (restrict e i) ∪ ran (restrict o i))))) s

/-- The conditions of the pattern orders. -/
theorem mem_patPoset_iff (d : ChainData M) (hi : i ∈ d.δ) :
    s ∈ (d.patPoset hi).P ↔ TailAt M.carrier d.κ (evenBijGraph d.κ) (oddBijGraph d.κ) d.tok
      (Bij.relabelSet d.tok d.B) i s := by
  have h : ran (restrict d.tok (tailSet d.κ i)) = Bij.img d.tok (tailSet d.κ i) := by
    ext y
    simp only [mem_ran, pair_mem_restrict, d.tok_bij.mem_img, and_comm]
  rw [TailAt, ran_evenBijGraph (d.sub_κ hi), ran_oddBijGraph (d.sub_κ hi), d.tok_bij.ran_eq,
    show d.κ \ (evenSet i ∪ oddSet i) = tailSet d.κ i from rfl, h]
  exact System.mem_poset

/-- The table of the pattern orders has a name. -/
theorem exists_T_table_name (hκ : κ ∈ M.carrier) (ho : κ.IsOrdinal) (tok tokB : P.Name)
    (d : ∀ G (hG : IsGeneric P G), ChainData (M.extend P hG)) (hd : ∀ G hG, (d G hG).κ = κ)
    (ht : ∀ G hG, (d G hG).tok = tok.eval hG)
    (hB : ∀ G hG, Bij.relabelSet (d G hG).tok (d G hG).B = tokB.eval hG) :
    ∃ τ : P.Name, ∀ G (hG : IsGeneric P G), τ.eval hG = (d G hG).T_table := by
  refine exists_table_name (insert_mem hκ hκ) (fun
      | 0 => P.checkName hκ | 1 => P.checkName (evenBij hκ ho).mem
      | 2 => P.checkName (oddBijGraph_mem hκ) | 3 => tok | _ => tokB)
    (Φ := fun V _ i z ρ ↦ TailAt V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) i z)
    (Ψ := fun V _ i z ρ ↦ ∃ s ∈ V, TailAt V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) i s ∧
      ∃ t ∈ V, TailAt V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) i t ∧ z = ZFSet.pair s t ∧ t ⊆ s)
    ?_ ?_ _ (fun G hG ↦ (d G hG).T_table_mem) fun G hG ↦ ?_
  · unfold TailAt
    uform_auto [uniform_pattern]
  · unfold TailAt
    uform_auto [uniform_pattern]
  · obtain rfl := hd G hG
    have hP {i p} (hi : i ∈ (d G hG).δ) := mem_patPoset_iff (s := p) (d G hG) hi
    rw [hB, ht] at hP
    refine ⟨fun i hi ↦ (d G hG).patPoset hi, fun z ↦ mem_table_iff _, fun i hi ↦
      ⟨rfl, fun p _ ↦ ?_, fun z _ ↦ ?_⟩⟩
    · simp only [ForcingPoset.Name.eval_checkName]
      exact hP hi
    · simp only [ForcingPoset.Name.eval_checkName, ← hP hi]
      refine ZFSet.mem_pairSep.trans ?_
      have hm {x} := TransitiveModel.trans (y := x) ((d G hG).patPoset hi).P_mem
      exact ⟨fun ⟨s, hs, t, ht, h⟩ ↦ ⟨s, hm hs, hs, t, hm ht, ht, h⟩,
        fun ⟨s, _, hs, t, _, ht, h⟩ ↦ ⟨s, hs, t, ht, h⟩⟩

end TopologyByExample.Forcing.CaptureSymmetry
