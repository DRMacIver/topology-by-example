/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiDoubleMatch
public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.PsiDoubleCode
import Mathlib.Tactic.Choose

/-!
# Failure of ψ-separability in every positive even iterate of Cₚ

Take the rows of a transposed strong coloring with diagonal markers. Column `i`
vanishes on all rows before `i`, but differs from zero on the diagonal. Density
supplies a member `fᵢ` of the proposed family distinguishing this column from zero.

Code each `fᵢ` by a real and a list of rows. If the family had countable
pseudocharacter, there would be countably many continuous test functions
recognizing each `fᵢ`. Countably many columns determine their values at all the
listed rows. The matching theorem gives a later list with the same code and the
same values on all those tests. Thus `fⱼ = fᵢ` for some `i < j`, even though all
the rows used by `fᵢ` precede `j`. This contradicts our choice of `fⱼ`.

The matching property passes to the double function space, so we can
repeat the argument for every positive even iterate on the same space.

This file was written by Codex (OpenAI’s GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology
open TopologyByExample.OpenProblems.Solutions.TbeOp0838
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.PsiDouble

/-- A dense family of functions separates any two arguments already distinguished
by a point evaluation. -/
public theorem separate {X : Type} [TopologicalSpace X] {D : Set (CpSpace (CpSpace X))}
    (hd : Dense D) (g z : CpSpace X) (x : X) (hx : g.val x ≠ z.val x) :
    ∃ f : D, f.val.val g ≠ f.val.val z := by
  let e : CpSpace (CpSpace X) := ⟨fun u ↦ u.val x,
    (continuous_apply _).comp continuous_subtypeVal⟩
  let U := {f : CpSpace (CpSpace X) | f.val g ≠ f.val z}
  have heval (p : CpSpace X) : Continuous (fun f : CpSpace (CpSpace X) ↦ f.val p) :=
    (continuous_apply _).comp continuous_subtypeVal
  have ho : IsOpen U := isOpen_ne_fun (heval g) (heval z)
  obtain ⟨f, hf, hfD⟩ := mem_closure_iff.mp (hd e) U ho hx
  exact ⟨⟨f, hfD⟩, hf⟩

/-- No dense subspace of the double function space can have countable
pseudocharacter if the original space has the matching property. -/
public theorem Matches.not_psi {X : Type} [TopologicalSpace X] [T35Space X]
    (h : Matches X) : ¬ IsPsiSeparable (CpSpace (CpSpace X)) := by
  classical
  obtain ⟨g, z, hne, hm⟩ := h
  have : Nonempty X := ⟨(hne (Classical.arbitrary Index)).choose⟩
  have : Nonempty (CpSpace X) := ⟨z⟩
  rintro ⟨D, hd, hψ⟩
  have aux (i : Index) : ∃ f : D, f.val.val (g i) ≠ f.val.val z := by
    obtain ⟨x, hx⟩ := hne i
    exact separate hd _ _ x hx
  choose f hf using aux
  obtain ⟨s, c, hc⟩ := codes (X := X)
  choose t ht using fun i ↦ tests hψ (f i)
  obtain ⟨i, j, -, he, hmatch, hzero⟩ := hm (fun i ↦ s (f i).val) t fun i ↦ c (f i).val
  have hij : f j = f i := ht i (f j) fun m ↦ hc _ _ _ _ he.symm fun n ↦ hmatch n m
  apply hf j
  rw [hij]
  exact hc _ _ _ _ rfl hzero

/-- TBE-OP-0830. There is a Tychonoff X for which Cₚ(Cₚ(X)) has no dense
subspace of countable pseudocharacter. -/
public theorem op0830 : ¬ TkachukCpCpPsiSeparableGeneral := by
  obtain ⟨X, t, hX, hm⟩ := initial
  exact fun h ↦ hm.not_psi (h X hX)

/-- TBE-OP-0305. Taking Cₚ(X) as the starting space gives a counterexample
to the assertion for all first pointwise function spaces. -/
public theorem op0305 : ¬ TkachukCpPsiSeparableGeneral :=
  fun h ↦ op0830 fun X _ _ ↦ h (CpSpace X) (by unfold CpSpace; infer_instance)

open TopologyByExample.OpenProblems.QagtPartQ2 (IteratedCpPair)

private def Good (P : Σ Y : Type, TopologicalSpace Y) : Prop :=
  @T35Space P.1 P.2 ∧ @Matches P.1 P.2

private theorem good_step (P : Σ Y : Type, TopologicalSpace Y) (h : Good P) :
    Good (@IteratedCpPair P.1 P.2 2) := by
  obtain ⟨Y, t⟩ := P
  let : TopologicalSpace Y := t
  have : T35Space Y := h.1
  exact ⟨show T35Space (CpSpace (CpSpace Y)) by unfold CpSpace; infer_instance,
    Matches.step (X := Y) h.2⟩

private theorem iter {X : Type} [TopologicalSpace X] [T35Space X] (hm : Matches X)
    (n : ℕ) : Good (IteratedCpPair X (n + n)) := by
  induction n with
  | zero => exact ⟨inferInstanceAs (T35Space X), hm⟩
  | succ n ih =>
    rw [show n.succ + n.succ = n + n + 2 by omega]
    exact good_step (IteratedCpPair X (n + n)) ih

/-- Every positive even iterate admits a counterexample, using the same
initial space and the canonical tower of pointwise function spaces. -/
public theorem fails (n : ℕ) :
    ¬ (∀ (F : Fin (n + n + 2 + 1) → Type) [∀ i, TopologicalSpace (F i)],
      T35Space (F 0) →
      (∀ i : Fin (n + n + 2), Nonempty (F i.succ ≃ₜ CpSpace (F i.castSucc))) →
      IsPsiSeparable (F (Fin.last (n + n + 2)))) := by
  obtain ⟨X, t, hX, hm⟩ := initial
  intro h
  let F (i : Fin (n + n + 2 + 1)) := (IteratedCpPair X i.val).1
  let T (i : Fin (n + n + 2 + 1)) : TopologicalSpace (F i) := (IteratedCpPair X i.val).2
  have hi := iter hm n
  exact @Matches.not_psi (IteratedCpPair X (n + n)).1 (IteratedCpPair X (n + n)).2
    hi.1 hi.2 (@h F T hX fun _ ↦ ⟨Homeomorph.refl _⟩)

/-- TBE-OP-3143. Take the positive even iterate 2022. -/
public theorem op3143 : ¬ TkachukCp2022PsiSeparable := fails 1010

end TopologyByExample.OpenProblems.Resolved.PsiDouble
