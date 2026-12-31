/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Tower
public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Combine
public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Advance

/-!
# Processing all models assigned to one cell

The accepted paths give precisely the lifting and contraction hypotheses
for advancing across the attachment. After the move the old charges are
retained except at the current cell, and the outgoing charges are added.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [TopologicalSpace X] {n : ℕ}

theorem Plan.sum_retain {ι Y : Type} [Fintype ι] [DecidableEq ι] [TopologicalSpace Y]
    {j : C(Y, X)} {A : ι → C(I, X) → Prop} (P : Plan j A) (i : ι) :
    (∑ a, ((P.retain i).model a).weight) = (∑ l, P.charge l) - P.charge i := by
  rw [← (P.retain i).sum_charge]
  have h (l : ι) : (P.retain i).charge l =
      P.charge l - if l = i then P.charge l else 0 := by
    rw [P.charge_retain]
    split <;> simp
  simp_rw [h]
  rw [Finset.sum_sub_distrib]
  simp

namespace Tower

variable (T : Tower X n) (i : Fin n)

theorem current {p : C(I, (T.stage i.val).carrier)}
    (h : T.accepts i ((T.stage i.val).incl.comp p)) :
    (∃ b : C(I, T.boundary i), ∀ t, (T.step i).wall (b t) = p t) ∧
      ∃ U : Set (T.stage i.val).carrier, IsOpen U ∧ range p ⊆ U ∧ ContractibleSpace U := by
  obtain ⟨⟨b, hb⟩, U, ho, hu, hc⟩ := h
  refine ⟨⟨b, fun t ↦ (T.stage _).inj (hb t)⟩, U, ho, ?_, hc⟩
  rintro _ ⟨t, rfl⟩
  obtain ⟨x, hx, he⟩ := hu (mem_range_self t)
  exact (show x = p t from (T.stage _).inj he) ▸ hx

theorem process (P : Plan (T.stage i.val).incl T.accepts) (hP : P.Realized)
    (ht : ∀ a, i ≤ P.target a) (Q : Plan (T.stage (i.val + 1)).incl T.accepts)
    (hq : ∀ a, i < Q.target a)
    (B : ∀ a, (Q.model a).Placement (T.dim i))
    (hd : Pairwise fun a b ↦ Disjoint (B a).outer (B b).outer)
    (hs : ∀ a, (B a).outer ⊆ range (T.step i).chart)
    (hp : ∀ a, range (Q.model a).path ⊆ range (T.step i).chart)
    (hχ : (T.stage i.val).χ - P.charge i + (∑ l, Q.charge l) = (T.stage (i.val + 1)).χ) :
    ∃ R : Plan (T.stage (i.val + 1)).incl T.accepts,
      R.Realized ∧ (∀ a, i < R.target a) ∧
      ∀ l, R.charge l = (if l = i then 0 else P.charge l) + Q.charge l := by
  let D := T.step i
  let M := P.retain i
  let A := {a : P.Key // P.target a = i}
  let N : A → IntervalModel (T.stage i.val).carrier := fun a ↦ P.model a.val
  have ha (a : A) : T.accepts i ((T.stage i.val).incl.comp (N a).path) := by
    have h := P.accept a.val
    rw [a.property] at h
    exact h
  have hx : (∑ a, ((M.model a).weight : ℚ)) + ∑ a, ((Q.model a).weight : ℚ) =
      Lefschetz.number (ContinuousMap.id (T.stage (i.val + 1)).carrier) := by
    rw [← Int.cast_sum, ← Int.cast_sum, ← Int.cast_add, ← (T.stage _).cast_χ]
    apply congrArg Int.cast
    rw [← Q.sum_charge, show (∑ a, (M.model a).weight) = _ from P.sum_retain i,
      (T.stage _).sum_charge hP]
    exact hχ
  obtain ⟨f, H, hf, hc⟩ := hP
  obtain ⟨g, hg, hM, hQ, hcov⟩ := D.advance (T.high i) H M.model N M.separate
    (fun _ _ h ↦ P.separate (Subtype.val_injective.ne h))
    (fun a b ↦ P.separate (show a.val ≠ b.val from fun h ↦
      b.property ((congrArg P.target h).symm.trans a.property)))
    (fun a ↦ hf a.val) (fun a ↦ hf a.val) (fun y h ↦ by
      obtain ⟨a, ha⟩ := hc y h
      by_cases he : P.target a = i
      · exact Or.inr ⟨⟨a, he⟩, ha⟩
      exact Or.inl ⟨⟨a, he⟩, ha⟩)
    (fun a ↦ (T.current i (ha a)).1) (fun a ↦ (T.current i (ha a)).2)
    B hd hs hp hx
  let U := M.map D.incl D.inj (T.comm i)
  have hd' (a : U.Key) (b : Q.Key) : Disjoint (U.model a).locus (Q.model b).locus := by
    change Disjoint ((M.model a).map D.incl).locus _
    rw [IntervalModel.locus_map]
    apply disjoint_left.mpr
    rintro _ ⟨y, -, rfl⟩ h
    have he := hs b ((B b).core_subset ((B b).locus_subset h))
    rw [(T.step i).range_chart, (T.step i).cover] at he
    exact he (mem_range_self _)
  refine ⟨U.combine Q hd', ⟨g, hg, ?_, ?_⟩, ?_, ?_⟩
  · rintro (a | b)
    · exact hM a
    exact hQ b
  · intro y h
    rcases hcov y h with ⟨a, ha⟩ | ⟨b, hb⟩
    · exact ⟨.inl a, ha⟩
    exact ⟨.inr b, hb⟩
  · rintro (a | b)
    · exact (ht a.val).lt_of_ne (Ne.symm a.property)
    exact hq b
  intro l
  rw [Plan.charge_combine]
  exact congrArg (· + Q.charge l) (P.charge_retain i l)

end Tower

end TopologyByExample.FixedPointIndex
