/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Solutions.TbeOp2456.NoRetraction
import Mathlib.Tactic

/-!
# A compactum with a separately continuous Mal'tsev operation but no continuous one

Problem TBE-OP-2456 (Moscow Question 2.12, Open Problems in Topology II, attributed to
E. A. Reznichenko and V. V. Uspenskij) asks whether a compact Hausdorff space admitting a separately
continuous Mal'tsev operation must admit a jointly continuous one. The answer is no: the figure
eight, the union `W` of the two coordinate circles in the torus, is a counterexample.

There is a retraction of the torus onto `W` that is continuous on every horizontal and every
vertical circle (`exists_pinch`): one coordinate of the image runs once around the circle along an
interval whose position depends on the other coordinate, and the interval shrinks to a point from
one side. Composing it with `(x, y, z) ↦ x - y + z` gives a separately continuous Mal'tsev
operation on `W`. A jointly continuous Mal'tsev operation `M` would give the continuous retraction
`(s, t) ↦ M((s, 0), (0, 0), (0, t))` of the torus onto `W`, which does not exist
(`noRetraction`, proved by lifting to the square and Brouwer's fixed point theorem).

The witness is compact and metrizable. The printed wording of the source question was not read;
the statement follows the catalogue's description.

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean. No published source recording this answer was found. Not
claimed as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2456

private theorem continuous_axes {Z : Type*} [TopologicalSpace Z] (f : C₁ × C₁ → Z)
    (h : Continuous (fun t ↦ f (t, 0))) (v : Continuous (fun t ↦ f (0, t))) :
    Continuous (fun p : W ↦ f p.val) := by
  let A := {p : W | p.val.1 = 0}
  let B := {p : W | p.val.2 = 0}
  have ha : IsClosed A := isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
  have hb : IsClosed B := isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const
  have hu : A ∪ B = univ := eq_univ_iff_forall.mpr fun p ↦ p.property
  rw [← continuousOn_univ, ← hu]
  apply ContinuousOn.union_of_isClosed _ _ ha hb
  · apply (v.comp (continuous_snd.comp continuous_subtypeVal)).continuousOn.congr
    rintro ⟨⟨x,y⟩, he⟩ hx
    change x = 0 at hx
    subst x
    rfl
  · apply (h.comp (continuous_fst.comp continuous_subtypeVal)).continuousOn.congr
    rintro ⟨⟨x,y⟩, he⟩ hy
    change y = 0 at hy
    subst y
    rfl

private def hor (x : C₁) : W := ⟨(x,0), Or.inr rfl⟩
private def ver (x : C₁) : W := ⟨(0,x), Or.inl rfl⟩

private theorem continuous_hor : Continuous hor :=
  (continuous_id.prodMk continuous_const).subtype_mk _
private theorem continuous_ver : Continuous ver :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- The figure eight admits a separately continuous Mal'tsev operation and no jointly
continuous Mal'tsev operation. -/
theorem disproved : ¬ TopologicalGroups.MoscowCompactSeparatelyContinuousMaltsevIsMaltsev := by
  intro claim
  have closed : IsClosed {p : C₁ × C₁ | p.1 = 0 ∨ p.2 = 0} :=
    (isClosed_eq continuous_fst continuous_const).union
      (isClosed_eq continuous_snd continuous_const)
  have cmp : CompactSpace W := isCompact_iff_compactSpace.mp closed.isCompact
  obtain ⟨r, hr, hs, hfix⟩ := exists_pinch
  let R (p : C₁ × C₁) := r p.1 p.2
  let m (x y z : W) := R (x.val - y.val + z.val)
  have left (x y : W) : m x y y = x := by simpa [m] using hfix x
  have right (x y : W) : m x x y = y := by simpa [m] using hfix y
  have addR (b : C₁ × C₁) : Continuous (fun x : W ↦ R (x.val + b)) := by
    apply continuous_axes (fun p ↦ R (p + b))
    · simpa [R, Function.comp_def] using (hr b.2).comp (continuous_id.add_const b.1)
    · simpa [R, Function.comp_def] using (hs b.1).comp (continuous_id.add_const b.2)
  have subR (b : C₁ × C₁) : Continuous (fun x : W ↦ R (b - x.val)) := by
    apply continuous_axes (fun p ↦ R (b - p))
    · simpa [R, Function.comp_def] using (hr b.2).comp
        (continuous_const.sub continuous_id (f := fun _ ↦ b.1))
    · simpa [R, Function.comp_def] using (hs b.1).comp
        (continuous_const.sub continuous_id (f := fun _ ↦ b.2))
  have hfirst (y z : W) : Continuous (fun x ↦ m x y z) := by
    apply (addR (z.val - y.val)).congr
    intro x
    exact congrArg R (by abel)
  have hmiddle (x z : W) : Continuous (fun y ↦ m x y z) := by
    apply (subR (x.val + z.val)).congr
    intro y
    exact congrArg R (by abel)
  have hlast (x y : W) : Continuous (m x y) := by
    apply (addR (x.val - y.val)).congr
    intro z
    exact congrArg R (add_comm _ _)
  obtain ⟨M, hl, hk, hM⟩ := claim W cmp inferInstance ⟨m, left, right, hfirst, hmiddle, hlast⟩
  let F (p : C₁ × C₁) := M (hor p.1) (hor 0) (ver p.2)
  apply noRetraction F (hM.comp ((continuous_hor.comp continuous_fst).prodMk
    (continuous_const.prodMk (continuous_ver.comp continuous_snd))))
  rintro ⟨⟨x,y⟩, hx | hy⟩
  · change x = 0 at hx
    subst x
    exact hk _ _
  · change y = 0 at hy
    subst y
    exact hl _ _

end TopologyByExample.OpenProblems.Solutions.TbeOp2456
