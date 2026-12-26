/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Generated

/-!
# Comparing label derivations with different cuts

Induct on the first derivation. When it uses a name at a later cut,
induct on the second derivation allowing the comparison point to move
up to that cut. At each step project the two premises to the earlier
of their two cuts. One of the two induction hypotheses applies there.
This allows all proper cuts as steps, without a chosen cofinal sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.ForcingPoset.GermDiagram.Generated

open Filter

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {S : ZFSet.{u}} {ι : Type v}
  {D : GermDiagram Q S ι} {i j : ι} {a b : Q.ElementName S}
  (A : D.Generated a) (B : D.Generated b)

private def Accurate (a : Q.ElementName S) (i : ι) (x : D.Point i) (r : ZFSet.{u}) :=
  ∀ t, B.entry i x t → D.Compares a b i x r t

private theorem after_step (c : D.Variable j) :
    ∀ i (x : D.Point i) t, B.entry i x t → ∀ h : D.before i j,
      (∀ᶠ y in germFilter (D.route h) x, Accurate B a j y (c.eval y)) →
      D.Compares a b i x (D.project h c x) t := by
  let R (i : ι) (x : D.Point i) (t : ZFSet.{u}) := ∀ h : D.before i j,
    (∀ᶠ y in germFilter (D.route h) x, Accurate B a j y (c.eval y)) →
    D.Compares a b i x (D.project h c x) t
  refine B.ind R ?_ ?_
  · intro i x t ht h hc
    obtain ⟨z, hz⟩ := ht.exists
    have hts : t ∈ S := hz ▸ b.mem z
    let d := ElementName.const (D.poset j) (D.mem j) (D.sub j hts)
    have hd : D.project h d x = t := (D.labels h).label_const x (D.mem j) (D.sub j hts)
    rw [← hd]
    apply D.descend h
    refine (hc.and (D.through h ht)).mono fun y hy ↦ ?_
    rw [show d.eval y = t from ElementName.eval_const _ _ y]
    exact hy.1 _ (B.terminal j y t hy.2)
  intro i k g x d hd h hc
  rcases D.total k j with hkj | hjk
  · rw [← show D.project g ((D.labels hkj).label c) x = D.project h c x from
      D.coherent g hkj c x]
    apply D.descend g
    exact (hd.and (D.between g hkj hc)).mono fun _ hy ↦ hy.1.2 hkj hy.2
  rw [← show D.project h ((D.labels hjk).label d) x = D.project g d x from
    D.coherent h hjk d x]
  apply D.descend h
  exact (hc.and (D.between h hjk hd)).mono fun y hy ↦
    hy.1 _ (B.step hjk y d (hy.2.mono fun _ hz ↦ hz.1))

/-- Two derivations yield equal labels exactly on the projected equality event. -/
theorem compare : ∀ i x r, A.entry i x r → ∀ t, B.entry i x t → D.Compares a b i x r t := by
  refine A.ind (Accurate B a) ?_ ?_
  · exact fun i x r hr t ht ↦ from_terminal B i x r t hr ht
  intro i j h x c hc t ht
  exact after_step B c i x t ht h (hc.mono fun _ hy ↦ hy.2)

/-- In particular every generated graph is single-valued. -/
theorem unique {x : D.Point i} {r t : ZFSet.{u}} (hr : A.entry i x r) (ht : A.entry i x t) :
    r = t :=
  (A.compare A i x r hr t ht).mpr (.of_forall fun _ ↦ rfl)

end TopologyByExample.Forcing.ForcingPoset.GermDiagram.Generated
