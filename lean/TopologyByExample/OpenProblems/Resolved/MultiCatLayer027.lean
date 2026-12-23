/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.MetricSpace.Gluing
public import Mathlib.Topology.Algebra.Nonarchimedean.Basic
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Resolved.Helpers.Dimension

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer027`

DAG-level domain-clustered bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AverageTransfer.lean
section _Consolidated_001

/-!
# Trading an extension operator for a linear homeomorphism

Let Z be a subspace of W with complement L. Assume a pointwise continuous
linear extension operator exists, and continuous functions on W vanishing on
Z correspond to continuous functions on L vanishing at infinity. One scalar
then turns this correspondence into a linear homeomorphism between the
function spaces on Z ⊕ L⁺ and W ⊕ {⋆}, where L⁺ is the one-point compactification.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology OnePoint
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.AverageTransfer

variable {Z W L : Type} [TopologicalSpace Z] [TopologicalSpace W] [TopologicalSpace L]

/-- Information used about the extension and the remainder. -/
public structure Data (Z W L : Type) [TopologicalSpace Z] [TopologicalSpace W]
    [TopologicalSpace L] where
  /-- Inclusion of the original space. -/
  old : Z → W
  /-- Parametrization of the added points. -/
  extra : L → W
  /-- A linear rule extending functions from the original space. -/
  extFn : (Z → ℝ) → W → ℝ
  old_cont : Continuous old
  extra_cont : Continuous extra
  cover : ∀ w, (∃ z, w = old z) ∨ (∃ x, w = extra x)
  extend : ∀ f, Continuous f → Continuous (extFn f)
  agree : ∀ f z, extFn f (old z) = f z
  add : ∀ f g w, extFn (fun z ↦ f z + g z) w = extFn f w + extFn g w
  mul : ∀ (c : ℝ) f w, extFn (fun z ↦ c * f z) w = c * extFn f w
  eval : ∀ w, Continuous (fun f : Z → ℝ ↦ extFn f w)
  bound : ∀ f M, (∀ z, |f z| ≤ M) → ∀ w, |extFn f w| ≤ M
  vanish : ∀ h : W → ℝ, Continuous h → (∀ z, h (old z) = 0) →
    Tendsto (h ∘ extra) (coclosedCompact L) (𝓝 0)
  lift : ∀ h : L → ℝ, Continuous h → Tendsto h (coclosedCompact L) (𝓝 0) →
    ∃ g : W → ℝ, Continuous g ∧ (∀ z, g (old z) = 0) ∧ ∀ x, g (extra x) = h x

namespace Data

variable (d : Data Z W L)

private abbrev X (Z L : Type) := Z ⊕ OnePoint L
private abbrev Y (W : Type) := W ⊕ Unit

private def rest (f : CpSpace (X Z L)) : Z → ℝ := fun z ↦ f.val (.inl z)

private def base (f : CpSpace (X Z L)) : ℝ := f.val (.inr ∞)

private def diff (f : CpSpace (X Z L)) : L → ℝ := fun x ↦ f.val (.inr x) - base f

private theorem diff_spec (f : CpSpace (X Z L)) :
    Continuous (diff f) ∧ Tendsto (diff f) (coclosedCompact L) (𝓝 0) := by
  have h := (OnePoint.continuous_iff _).mp (f.property.comp continuous_inr)
  exact ⟨h.right.sub continuous_const, sub_self (base f) ▸
    (show Tendsto (diff f) _ (𝓝 (base f - base f)) from h.left.sub tendsto_const_nhds)⟩

private def corr (f : CpSpace (X Z L)) : W → ℝ :=
  (d.lift _ (diff_spec f).left (diff_spec f).right).choose

private theorem corr_spec (f : CpSpace (X Z L)) :
    Continuous (d.corr f) ∧ (∀ z, d.corr f (d.old z) = 0) ∧
      ∀ x, d.corr f (d.extra x) = diff f x :=
  (d.lift _ (diff_spec f).left (diff_spec f).right).choose_spec

private def forward (f : CpSpace (X Z L)) : CpSpace (Y W) :=
  ⟨Sum.elim (fun w ↦ d.extFn (rest f) w + d.corr f w) (fun _ ↦ base f),
    continuous_sum_dom.mpr ⟨(d.extend _ (f.property.comp continuous_inl)).add
      (d.corr_spec f).left, continuous_const⟩⟩

private theorem on_old (f : CpSpace (X Z L)) (z : Z) :
    (d.forward f).val (.inl (d.old z)) = f.val (.inl z) := by
  change d.extFn (rest f) (d.old z) + d.corr f (d.old z) = _
  rw [d.agree, (d.corr_spec f).right.left, add_zero]
  rfl

private theorem on_extra (f : CpSpace (X Z L)) (x : L) :
    (d.forward f).val (.inl (d.extra x)) =
      d.extFn (rest f) (d.extra x) + (f.val (.inr x) - base f) := by
  change d.extFn (rest f) (d.extra x) + d.corr f (d.extra x) = _
  rw [(d.corr_spec f).right.right]
  rfl

private def pull (g : CpSpace (Y W)) (z : Z) := g.val (.inl (d.old z))

private def errorFn (g : CpSpace (Y W)) (w : W) :=
  g.val (.inl w) - d.extFn (d.pull g) w

private def fill (g : CpSpace (Y W)) (p : OnePoint L) :=
  p.elim (g.val (.inr ())) fun x ↦ d.errorFn g (d.extra x) + g.val (.inr ())

private theorem continuous_fill (g : CpSpace (Y W)) : Continuous (d.fill g) := by
  have hc : Continuous (d.errorFn g) := (g.property.comp continuous_inl).sub
    (d.extend _ (g.property.comp (continuous_inl.comp d.old_cont)))
  have hv := d.vanish _ hc fun z ↦ by rw [errorFn, d.agree, pull, sub_self]
  apply (OnePoint.continuous_iff _).mpr
  refine ⟨?_, (hc.comp d.extra_cont).add continuous_const⟩
  have hh := hv.add (tendsto_const_nhds (x := g.val (.inr ())))
  rw [zero_add] at hh
  exact hh

private def back (g : CpSpace (Y W)) : CpSpace (X Z L) :=
  ⟨Sum.elim (d.pull g) (d.fill g), continuous_sum_dom.mpr
    ⟨g.property.comp (continuous_inl.comp d.old_cont), d.continuous_fill g⟩⟩

private theorem left (f : CpSpace (X Z L)) : d.back (d.forward f) = f := by
  apply Subtype.ext
  funext p
  rcases p with z | a
  · exact d.on_old f z
  induction a using OnePoint.rec with
  | infty => rfl
  | coe x =>
    have h : d.pull (d.forward f) = rest f := funext (d.on_old f)
    change (d.forward f).val (.inl (d.extra x)) -
      d.extFn (d.pull (d.forward f)) (d.extra x) + base f = _
    rw [d.on_extra, h]
    ring

private theorem right (g : CpSpace (Y W)) : d.forward (d.back g) = g := by
  apply Subtype.ext
  funext p
  rcases p with w | ⟨⟩
  · rcases d.cover w with ⟨z, rfl⟩ | ⟨x, rfl⟩
    · rw [d.on_old]
      rfl
    rw [d.on_extra]
    change d.extFn (d.pull g) (d.extra x) +
      (g.val (.inl (d.extra x)) - d.extFn (d.pull g) (d.extra x) +
        g.val (.inr ()) - g.val (.inr ())) = _
    ring
  · rfl

private theorem ev {A : Type} [TopologicalSpace A] (a : A) :
    Continuous (fun f : CpSpace A ↦ f.val a) :=
  (continuous_apply a).comp (show Continuous (fun f : CpSpace A ↦ f.val)
    from continuous_subtypeVal)

private theorem fwd_cont : Continuous d.forward := by
  suffices h : Continuous (fun f ↦ (d.forward f).val) from h.subtype_mk _
  apply continuous_pi
  rintro (w | ⟨⟩)
  · rcases d.cover w with ⟨z, rfl⟩ | ⟨x, rfl⟩
    · simp only [d.on_old]
      exact ev (A := X Z L) _
    simp only [d.on_extra]
    exact ((d.eval _).comp (show Continuous (rest (Z := Z) (L := L)) from
      continuous_pi fun z ↦ ev (A := X Z L) (.inl z))).add
        ((ev (A := X Z L) _).sub (ev (A := X Z L) _))
  · exact ev (A := X Z L) (.inr ∞)

private theorem back_cont : Continuous d.back := by
  suffices h : Continuous (fun g ↦ (d.back g).val) from h.subtype_mk _
  apply continuous_pi
  rintro (z | p)
  · exact ev (A := Y W) (.inl (d.old z))
  induction p using OnePoint.rec with
  | infty => exact ev (A := Y W) (.inr ())
  | coe x =>
    have hc : Continuous d.pull := continuous_pi fun z ↦ ev (A := Y W) (.inl (d.old z))
    exact ((ev (A := Y W) (.inl (d.extra x))).sub ((d.eval (d.extra x)).comp hc)).add
      (ev (A := Y W) (.inr ()))

private def homeo : CpSpace (X Z L) ≃ₜ CpSpace (Y W) where
  toFun := d.forward
  invFun := d.back
  left_inv := d.left
  right_inv := d.right
  continuous_toFun := d.fwd_cont
  continuous_invFun := d.back_cont

private theorem linear_add (f g : CpSpace (X Z L)) (y : Y W) :
    (d.forward ⟨fun t ↦ f.val t + g.val t, f.property.add g.property⟩).val y =
      (d.forward f).val y + (d.forward g).val y := by
  rcases y with w | ⟨⟩
  · rcases d.cover w with ⟨z, rfl⟩ | ⟨x, rfl⟩
    · erw [d.on_old, d.on_old, d.on_old]
    erw [d.on_extra, d.on_extra, d.on_extra]
    change d.extFn (fun z ↦ rest f z + rest g z) (d.extra x) +
      (f.val (.inr x) + g.val (.inr x) - (base f + base g)) = _
    rw [d.add]
    ring
  · rfl

private theorem linear_mul (c : ℝ) (f : CpSpace (X Z L)) (y : Y W) :
    (d.forward ⟨fun t ↦ c * f.val t, continuous_const.mul f.property⟩).val y =
      c * (d.forward f).val y := by
  rcases y with w | ⟨⟩
  · rcases d.cover w with ⟨z, rfl⟩ | ⟨x, rfl⟩
    · erw [d.on_old, d.on_old]
    erw [d.on_extra, d.on_extra]
    change d.extFn (fun z ↦ c * rest f z) (d.extra x) +
      (c * f.val (.inr x) - c * base f) = _
    rw [d.mul]
    ring
  · rfl

private theorem fwd_bound (f : CpBounded (X Z L)) : ∃ M, ∀ y, |(d.forward f.val).val y| ≤ M := by
  obtain ⟨M, h⟩ := f.property
  have hm := (abs_nonneg _).trans (h (.inr ∞))
  refine ⟨M + (M + M), ?_⟩
  rintro (w | ⟨⟩)
  · rcases d.cover w with ⟨z, rfl⟩ | ⟨x, rfl⟩
    · rw [d.on_old]
      exact (h _).trans (le_add_of_nonneg_right (add_nonneg hm hm))
    rw [d.on_extra]
    exact (abs_add_le _ _).trans (add_le_add
      (d.bound (rest f.val) M (fun z ↦ h (.inl z)) _)
      ((abs_sub _ _).trans (add_le_add (h _) (h _))))
  · exact (h (.inr ∞)).trans (le_add_of_nonneg_right (add_nonneg hm hm))

private theorem back_bound (g : CpBounded (Y W)) : ∃ M, ∀ x, |(d.back g.val).val x| ≤ M := by
  obtain ⟨M, h⟩ := g.property
  have hm := (abs_nonneg _).trans (h (.inr ()))
  have hl : M ≤ M + M + M := le_add_of_nonneg_left (add_nonneg hm hm)
  refine ⟨M + M + M, ?_⟩
  rintro (z | p)
  · exact (h (.inl (d.old z))).trans hl
  induction p using OnePoint.rec with
  | infty => exact (h (.inr ())).trans hl
  | coe x =>
    change |g.val.val (.inl (d.extra x)) - d.extFn (d.pull g.val) (d.extra x) +
      g.val.val (.inr ())| ≤ _
    exact (abs_add_le _ _).trans (add_le_add ((abs_sub _ _).trans (add_le_add
      (h _) (d.bound (d.pull g.val) M (fun z ↦ h (.inl (d.old z))) _))) (h _))

private def bounded : CpBounded (X Z L) ≃ₜ CpBounded (Y W) where
  toFun f := ⟨d.forward f.val, d.fwd_bound f⟩
  invFun g := ⟨d.back g.val, d.back_bound g⟩
  left_inv f := Subtype.ext (d.left f.val)
  right_inv g := Subtype.ext (d.right g.val)
  continuous_toFun := (d.fwd_cont.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (d.back_cont.comp continuous_subtypeVal).subtype_mk _

include d

/-- The extension and remainder data induce a linear homeomorphism of Cₚ spaces. -/
public theorem equivalent : AreLEquivalent (Z ⊕ OnePoint L) (W ⊕ Unit) :=
  ⟨d.homeo, d.linear_add, d.linear_mul⟩

/-- The same example refutes both preservation assertions. -/
public theorem counterexample [T35Space Z] [T35Space W] [LocallyCompactSpace L] [T2Space L]
    [CountablyCompactSpace Z] (hw : ¬ CountablyCompactSpace W) :
    ¬ TkachukCpVol4.LEquivPreservesCountablyCompact ∧
    ¬ TkachukCpBoundedLinHomeoPreservesCountablyCompact := by
  have : T35Space (X Z L) :=
    { toCompletelyRegularSpace := completelyRegularSpace_sum_iff.mpr
        ⟨inferInstance, inferInstance⟩ }
  have : T35Space (Y W) :=
    { toCompletelyRegularSpace := completelyRegularSpace_sum_iff.mpr
        ⟨inferInstance, inferInstance⟩ }
  have hc : CountablyCompactSpace (X Z L) :=
    countablyCompactSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  have hn : ¬ CountablyCompactSpace (Y W) :=
    fun h ↦ hw (countablyCompactSpace_sum_iff.mp h).left
  constructor
  · intro h
    exact hn (h (X Z L) (Y W) inferInstance inferInstance hc
      d.equivalent)
  · intro h
    exact hn (h (X Z L) (Y W) inferInstance inferInstance
      ⟨d.bounded, fun f g y _ ↦ d.linear_add f.val g.val y,
        fun c f y _ ↦ d.linear_mul c f.val y⟩ hc)

end Data

end TopologyByExample.OpenProblems.Solutions.AverageTransfer

end

end _Consolidated_001

-- Source: Dimension/TargetReductions.lean
section _Consolidated_002

/-!
# Reductions of four catalogue problems to a Sipacheva-type pair of groups

Sipacheva (arXiv:2303.08878) constructs a Lindelöf nonarchimedean Hausdorff group `G₁` and a
subgroup `H` of a σ-compact, second-countable, nonarchimedean Hausdorff group `K` such that
`G₁ × H` retracts onto a space `Z` that is not strongly zero-dimensional. This file shows that any
such data settles the following catalogue problems:

* TBE-OP-2815 (negatively): `G₁` is `ℝ`-factorizable and `H` is a subgroup of a σ-compact group,
  but `G₁ × H` is not `ℝ`-factorizable (`not_productRFactorizableAndSubgroupSigmaCompact`);
* TBE-OP-0901 (negatively) and TBE-OP-0676 (positively): `G₁` and `H` are Lindelöf with cozero
  covering dimension `0`, but `G₁ × H` has positive cozero covering dimension
  (`not_moscowLindelofGroupProductDimFormula`, `moscowTopologicalGroupProductDimExceedsSum`);
* TBE-OP-0243 (negatively): `G₁ × K` has cozero covering dimension `0` (it is Lindelöf), but its
  subgroup `G₁ × H` does not (`not_dikranjanShakhmatovSubgroupDimMonotonicity`).

For TBE-OP-0243 the ambient group differs from Sipacheva's (arXiv:2507.14889, Theorem 3), who
embeds free Boolean groups into products of second-countable groups, uses Morita's product
theorem, and shows that her subgroup is closed. Here the ambient group is `G₁ × K`, which is
Lindelöf, so of cozero dimension `0` by `cozeroCoveringDimLe_zero_of_lindelofSpace`; the subgroup
`G₁ × H` is not shown to be closed (the catalogue statement asks about arbitrary subgroups).

The concrete pair is assembled in `SipachevaPair` and `Wage.sipachevaSpaces_wage`; these
reductions only need the hypotheses listed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension.SipachevaReduction

variable (G₁ K Z : Type) [Group G₁] [TopologicalSpace G₁] [NonarchimedeanGroup G₁] [T2Space G₁]
  [LindelofSpace G₁] [Group K] [TopologicalSpace K] [NonarchimedeanGroup K] [T2Space K]
  [SigmaCompactSpace K] [SecondCountableTopology K] (H : Subgroup K) [TopologicalSpace Z]

omit [SecondCountableTopology K] in
/-- TBE-OP-2815 fails for a Sipacheva-type pair. -/
theorem not_productRFactorizableAndSubgroupSigmaCompact (hZ : ¬ StronglyZeroDimensional Z)
    (s : Z → G₁ × H) (r : G₁ × H → Z) (hs : Continuous s) (hr : Continuous r)
    (hrs : ∀ z, r (s z) = z) :
    ¬ ArhangelskiiTkachenkoGroups2.ProductRFactorizableAndSubgroupSigmaCompactRFactorizable := by
  intro h
  have := nonarchimedeanGroup_subgroup H
  exact not_isRFactorizableGroup_of_retract hZ hs hr hrs
    (h G₁ K H inferInstance inferInstance FreeBoolean.isRFactorizableGroup_of_lindelofSpace
      inferInstance inferInstance inferInstance)

omit [SigmaCompactSpace K] in
/-- TBE-OP-0901 fails for a Sipacheva-type pair. -/
theorem not_moscowLindelofGroupProductDimFormula (hZ : ¬ StronglyZeroDimensional Z)
    (s : Z → G₁ × H) (r : G₁ × H → Z) (hs : Continuous s) (hr : Continuous r)
    (hrs : ∀ z, r (s z) = z) :
    ¬ TopologicalGroups.MoscowLindelofGroupProductDimFormula := by
  intro h
  have := nonarchimedeanGroup_subgroup H
  have := h G₁ H inferInstance inferInstance inferInstance inferInstance inferInstance
    inferInstance 0 0 cozeroCoveringDimLe_zero_of_lindelofSpace
    cozeroCoveringDimLe_zero_of_lindelofSpace
  exact not_stronglyZeroDimensional_of_retract hZ hs hr hrs
    (cozeroCoveringDimLe_zero_iff.1 this)

omit [SigmaCompactSpace K] in
/-- TBE-OP-0676 holds for a Sipacheva-type pair. -/
theorem moscowTopologicalGroupProductDimExceedsSum (hZ : ¬ StronglyZeroDimensional Z)
    (s : Z → G₁ × H) (r : G₁ × H → Z) (hs : Continuous s) (hr : Continuous r)
    (hrs : ∀ z, r (s z) = z) :
    Opit2Ch57To70.MoscowTopologicalGroupProductDimExceedsSum := by
  have := nonarchimedeanGroup_subgroup H
  refine ⟨G₁, H, inferInstance, inferInstance, inferInstance, inferInstance, 0, 0,
    inferInstance, inferInstance, inferInstance, inferInstance,
    cozeroCoveringDimLe_zero_of_lindelofSpace, cozeroCoveringDimLe_zero_of_lindelofSpace,
    fun h => ?_⟩
  exact not_stronglyZeroDimensional_of_retract hZ hs hr hrs
    (cozeroCoveringDimLe_zero_iff.1 h)

omit [SecondCountableTopology K] in
/-- TBE-OP-0243 fails for a Sipacheva-type pair. -/
theorem not_dikranjanShakhmatovSubgroupDimMonotonicity (hZ : ¬ StronglyZeroDimensional Z)
    (s : Z → G₁ × H) (r : G₁ × H → Z) (hs : Continuous s) (hr : Continuous r)
    (hrs : ∀ z, r (s z) = z) :
    ¬ TopologicalGroups.DikranjanShakhmatovSubgroupDimMonotonicity := by
  intro h
  have : LindelofSpace (G₁ × K) := lindelofSpace_prod_of_sigmaCompactSpace
  let S : Subgroup (G₁ × K) := (⊤ : Subgroup G₁).prod H
  have hS := h (G₁ × K) inferInstance inferInstance S 0 cozeroCoveringDimLe_zero_of_lindelofSpace
  rw [cozeroCoveringDimLe_zero_iff] at hS
  -- `S` is homeomorphic to `G₁ × H`
  let e : ↥(S : Set (G₁ × K)) → G₁ × H := fun p =>
    (p.val.fst, ⟨p.val.snd, (Subgroup.mem_prod.1 p.property).2⟩)
  let e' : G₁ × H → ↥(S : Set (G₁ × K)) := fun q =>
    ⟨(q.fst, q.snd.val), Subgroup.mem_prod.2 ⟨Subgroup.mem_top _, q.snd.property⟩⟩
  have he : Continuous e := by fun_prop
  have he' : Continuous e' := by fun_prop
  exact not_stronglyZeroDimensional_of_retract hZ hs hr hrs
    (StronglyZeroDimensional.of_retract hS he' he fun q => rfl)

end TopologyByExample.Dimension.SipachevaReduction

end

end _Consolidated_002

-- Source: TbeOp0419.lean
section _Consolidated_003

/-!
# A negative answer to the Michael–Nagami question (TBE-OP-0419)

H. Chen gave a negative answer to the Hausdorff question in
*Weak Neighborhoods and Michael-Nagami's Question*,
Houston Journal of Mathematics 25 (1999), 297–309. The proof below adapts a separate
informal argument developed for this formalization. We have not compared the construction
with Chen's.

Take a tree of finite words and infinite branches. Give each branch and each word a
separate metric fan, then glue the centre to the corresponding tree point. A leaf
belongs to both a branch fan and the fan at a prefix of that branch. Every fibre of
the resulting quotient has two points.

A compact lift for each branch and its rows of leaves would give an uncountable
discrete subspace of the closure of the fibres over the finite words. In a metrizable
domain with separable fibres this closure is separable, a contradiction.

The quotient is regular, and its two-point fibres are compact. This gives negative
answers to both parts of Lin's Question 2 on regular spaces (TBE-OP-3078 and TBE-OP-3079).

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.Op0419

open GeneralAndOrdered

/-! ## Metric fans -/

/-- A fan has one centre and a copy of the label set at each positive distance
`1 / (n + 1)` from it. -/
inductive Fan (α : Type) where
  | centre
  | point (n : ℕ) (label : α)

namespace Fan

variable {α : Type}

/-- Distance to the centre. -/
def radius : Fan α → ℝ
  | centre => 0
  | point n _ => 1 / (n + 1 : ℝ)

/-- The radius is nonnegative. -/
theorem radius_nonneg (x : Fan α) : 0 ≤ x.radius := by
  cases x with
  | centre => exact le_rfl
  | point n _ => unfold radius; positivity

/-- Only the centre has radius zero. -/
theorem eq_centre {x : Fan α} (hx : x.radius = 0) : x = centre := by
  cases x with
  | centre => rfl
  | point n a =>
    have h : 0 < (point n a).radius := by unfold radius; positivity
    exact (h.ne' hx).elim

open Classical in
/-- The distance between distinct points is the length of the path through the centre. -/
instance : MetricSpace (Fan α) where
  dist x y := if x = y then 0 else x.radius + y.radius
  dist_self _ := ite_eq_left rfl
  dist_comm x y := by simp only [eq_comm, add_comm]
  dist_triangle x y z := by
    by_cases hxy : x = y
    · subst y; simp only [↓reduceIte, zero_add, Std.le_refl]
    by_cases hyz : y = z
    · subst z; simp only [↓reduceIte, add_zero, Std.le_refl]
    rw [ite_eq_right hxy, ite_eq_right hyz]
    split <;> linarith [radius_nonneg x, radius_nonneg y, radius_nonneg z]
  eq_of_dist_eq_zero := by
    intro x y h
    split at h
    · assumption
    have hx := radius_nonneg x
    have hy := radius_nonneg y
    exact (eq_centre (x := x) (by linarith)).trans (eq_centre (x := y) (by linarith)).symm

/-- The open sets are unrestricted off the centre. At the centre they contain
every sufficiently high level in its entirety. -/
theorem isOpen_iff {U : Set (Fan α)} :
    IsOpen U ↔ (centre ∈ U → ∀ᶠ n in atTop, ∀ a, point n a ∈ U) := by
  classical
  rw [Metric.isOpen_iff]
  constructor
  · intro h hc
    obtain ⟨ε, hε, hsub⟩ := h centre hc
    filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually
      (gt_mem_nhds hε)] with n hn
    intro a
    apply hsub
    rw [Metric.mem_ball]
    change (if point n a = centre then 0 else (point n a).radius + radius centre) < ε
    simpa only [reduceCtorEq, ↓reduceIte, radius, one_div, add_zero] using hn
  · rintro h (_ | ⟨n, a⟩) hx
    · obtain ⟨N, hN⟩ := eventually_atTop.1 (h hx)
      refine ⟨1 / (N + 1 : ℝ), by positivity, ?_⟩
      rintro (_ | ⟨m, a⟩) hm
      · exact hx
      · apply hN m _ a
        by_contra! hlt
        rw [Metric.mem_ball] at hm
        change (if point m a = centre then 0 else (point m a).radius + radius centre) <
          1 / (N + 1 : ℝ) at hm
        simp only [reduceCtorEq, ↓reduceIte, radius, add_zero] at hm
        exact hm.not_ge (one_div_le_one_div_of_le (by positivity)
          (add_le_add_left (Nat.cast_le.mpr hlt.le) 1))
    · refine ⟨(point n a).radius, by unfold radius; positivity, ?_⟩
      intro y hy
      rw [Metric.mem_ball] at hy
      change (if y = point n a then 0 else y.radius + (point n a).radius) <
        (point n a).radius at hy
      split at hy
      · rwa [‹y = point n a›]
      · exact (hy.not_ge (le_add_of_nonneg_left (radius_nonneg y))).elim

end Fan

/-! ## The tree of finite and infinite words -/

/-- Infinite sequences label the branches. -/
abbrev Branch := ℕ → ℕ

/-- Finite words form a countable set. -/
abbrev Word := Σ n : ℕ, Fin n → ℕ

/-- The initial word of length `n`. -/
def initial (a : Branch) (n : ℕ) : Word := ⟨n, fun i ↦ a i⟩

/-- The underlying tree, including its ends. -/
inductive Tree where
  | branch (a : Branch)
  | node (s : Word)

namespace Tree

/-- Use positive numbers to encode letters and zero as padding after the end. -/
def code : Tree → ℕ → ℕ
  | branch a, i => a i + 1
  | node ⟨n, w⟩, i => if h : i < n then w ⟨i, h⟩ + 1 else 0

/-- The padding determines the length and the other coordinates recover the letters. -/
theorem code_injective : Injective code := by
  rintro (a | ⟨n, w⟩) (b | ⟨m, v⟩) h
  · exact congrArg branch (funext fun i ↦ Nat.succ.inj (congrFun h i))
  · simpa only [reduceCtorEq, code, lt_self_iff_false, ↓reduceDIte, Nat.add_eq_zero_iff,
      one_ne_zero, and_false] using congrFun h m
  · simpa only [reduceCtorEq, code, lt_self_iff_false, ↓reduceDIte, Nat.right_eq_add,
      Nat.add_eq_zero_iff, one_ne_zero, and_false] using congrFun h n
  · obtain hlt | rfl | hgt := lt_trichotomy n m
    · simpa only [node.injEq, Sigma.mk.injEq, code, lt_self_iff_false, ↓reduceDIte, hlt,
        Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero, and_false] using congrFun h n
    · have hw : w = v := by
        funext i
        simpa only [code, i.isLt, ↓reduceDIte, Fin.eta, Nat.add_right_cancel_iff] using congrFun h i
      rw [hw]
    · simpa only [node.injEq, Sigma.mk.injEq, code, hgt, ↓reduceDIte, lt_self_iff_false,
        Nat.add_eq_zero_iff, one_ne_zero, and_false] using congrFun h m

/-- Give the tree the topology of coordinatewise convergence of its codes. -/
instance : TopologicalSpace Tree := induced code inferInstance

/-- The code map is an embedding. -/
theorem embedding_code : IsEmbedding code := ⟨⟨rfl⟩, code_injective⟩

instance : MetrizableSpace Tree := embedding_code.metrizableSpace

/-- The successive prefixes of a branch converge to it. -/
theorem tendsto_initial (a : Branch) :
    Tendsto (fun n ↦ node (initial a n)) atTop (𝓝 (branch a)) := by
  rw [embedding_code.toIsInducing.tendsto_nhds_iff, tendsto_pi_nhds]
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop i] with n hn
  simp [code, initial, hn]

end Tree

open Op0419.Tree

/-! ## The quotient -/

/-- A word fan has as labels the branches extending that word. -/
abbrev Extensions (s : Word) := {a : Branch // initial a s.1 = s}

/-- The disjoint sum of the tree, the branch fans and the word fans. -/
abbrev Source := Tree ⊕ (Σ _a : Branch, Fan ℕ) ⊕ (Σ s : Word, Fan (Extensions s))

/-- The sum is metrizable even though its family of components is uncountable. -/
theorem source_metrizable : MetrizableSpace Source := by
  let : MetricSpace Tree := metrizableSpaceMetric Tree
  let : MetricSpace (Σ _a : Branch, Fan ℕ) := Metric.Sigma.metricSpace
  let : MetricSpace (Σ s : Word, Fan (Extensions s)) := Metric.Sigma.metricSpace
  let : MetricSpace ((Σ _a : Branch, Fan ℕ) ⊕ (Σ s : Word, Fan (Extensions s))) :=
    Metric.metricSpaceSum
  let : MetricSpace Source := Metric.metricSpaceSum
  infer_instance

/-- A tree point is shared with one fan centre. A leaf is shared by two fans. -/
inductive Target where
  | base (t : Tree)
  | leaf (a : Branch) (n k : ℕ)

open Target

/-- Glue the leaf at level `n` with label `k` of branch `a` to the leaf at level
`k` with label `a` of its prefix of length `n`. -/
def glue : Source → Target
  | .inl t => base t
  | .inr (.inl ⟨a, .centre⟩) => base (branch a)
  | .inr (.inl ⟨a, .point n k⟩) => leaf a n k
  | .inr (.inr ⟨s, .centre⟩) => base (node s)
  | .inr (.inr ⟨s, .point k a⟩) => leaf a.val s.1 k

/-- First representative of each point. -/
def firstCopy : Target → Source
  | base t => .inl t
  | leaf a n k => .inr (.inl ⟨a, .point n k⟩)

/-- Second representative of each point. -/
def secondCopy : Target → Source
  | base (branch a) => .inr (.inl ⟨a, .centre⟩)
  | base (node s) => .inr (.inr ⟨s, .centre⟩)
  | leaf a n k => .inr (.inr ⟨initial a n, .point k ⟨a, rfl⟩⟩)

/-- Both copies represent the given point. -/
theorem copies_glue (y : Target) : glue (firstCopy y) = y ∧ glue (secondCopy y) = y := by
  rcases y with (a | s) | ⟨a, n, k⟩ <;> exact ⟨rfl, rfl⟩

/-- Each fibre consists of the two representatives. -/
theorem fibre (y : Target) : glue ⁻¹' {y} = {firstCopy y, secondCopy y} := by
  ext x
  change glue x = y ↔ x = firstCopy y ∨ x = secondCopy y
  constructor
  · rintro rfl
    rcases x with t | (⟨a, _ | ⟨n, k⟩⟩ | ⟨s, _ | ⟨k, ⟨a, ha⟩⟩⟩)
    · exact Or.inl rfl
    · exact Or.inr rfl
    · exact Or.inl rfl
    · exact Or.inr rfl
    · right
      obtain ⟨n, w⟩ := s
      change (⟨n, fun i ↦ a i⟩ : Word) = ⟨n, w⟩ at ha
      have hw : (fun i : Fin n ↦ a i) = w := by simpa only [Sigma.mk.injEq, heq_eq_eq,
          true_and] using ha
      subst w
      rfl
  · rintro (rfl | rfl)
    · exact (copies_glue y).1
    · exact (copies_glue y).2

/-- The two representatives lie in distinct summands. -/
theorem ncard_fibre (y : Target) : (glue ⁻¹' {y}).ncard = 2 := by
  rw [fibre]
  apply ncard_pair
  rcases y with (a | s) | ⟨a, n, k⟩ <;> simp [firstCopy, secondCopy]

/-- The quotient topology. -/
instance : TopologicalSpace Target := coinduced glue inferInstance

/-- The quotient has separable fibres. -/
theorem fibre_separable (y : Target) : SeparableSpace (glue ⁻¹' {y}) := by
  rw [fibre]
  infer_instance

/-- The natural map is a quotient map. -/
theorem quotient_glue : IsQuotientMap glue :=
  ⟨⟨rfl⟩, fun y ↦ ⟨firstCopy y, (copies_glue y).1⟩⟩

/-- Open sets are open on the tree and contain the tails required by both kinds of fan. -/
theorem isOpen_target {U : Set Target} :
    IsOpen U ↔ IsOpen (base ⁻¹' U) ∧
      (∀ a, base (branch a) ∈ U → ∀ᶠ n in atTop, ∀ k, leaf a n k ∈ U) ∧
      (∀ s : Word, base (node s) ∈ U →
        ∀ᶠ k in atTop, ∀ a : Extensions s, leaf a.val s.1 k ∈ U) := by
  change IsOpen (glue ⁻¹' U) ↔ _
  simp only [isOpen_sum_iff, isOpen_sigma_iff, Fan.isOpen_iff, mem_preimage, glue]
  rfl

/-- The inclusion of the tree into the quotient is continuous. -/
theorem continuous_base : Continuous base :=
  continuous_def.mpr fun _ hU ↦ (isOpen_target.mp hU).1

/-- Sending a leaf to the corresponding word gives a retraction to the tree. -/
def project : Target → Tree
  | base t => t
  | leaf a n _ => node (initial a n)

/-- The projection is continuous since the words along a branch converge to it. -/
theorem continuous_project : Continuous project := by
  refine continuous_def.mpr fun U hU ↦ isOpen_target.mpr ⟨hU, ?_, ?_⟩
  · intro a ha
    filter_upwards [(tendsto_initial a).eventually (hU.mem_nhds ha)] with n hn
    exact fun _ ↦ hn
  · intro s hs
    refine Eventually.of_forall fun k a ↦ ?_
    change node (initial a.val s.1) ∈ U
    rwa [a.property]

/-- Each leaf is isolated, and its preimage is a closed pair in the metric domain. -/
theorem clopen_leaf (a : Branch) (n k : ℕ) : IsClopen ({leaf a n k} : Set Target) := by
  constructor
  · have := source_metrizable
    apply (isClosed_coinduced (f := glue)).mpr
    rw [fibre]
    exact (Set.finite_singleton _).insert _ |>.isClosed
  · refine isOpen_target.mpr ⟨?_, ?_, ?_⟩
    · convert isOpen_empty (X := Tree)
      ext
      simp only [mem_preimage, mem_singleton_iff, reduceCtorEq, mem_empty_iff_false]
    · simp only [mem_singleton_iff, reduceCtorEq, leaf.injEq, eventually_atTop, IsEmpty.forall_iff,
        implies_true]
    · simp only [mem_singleton_iff, reduceCtorEq, leaf.injEq, Subtype.forall, eventually_atTop,
        IsEmpty.forall_iff, implies_true]

/-- Distinct tree points can be separated using the projection, and leaves are clopen. -/
instance : T2Space Target where
  t2 := by
    rintro (x | ⟨a, n, k⟩) y h
    · rcases y with y | ⟨b, m, l⟩
      · obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation
          (show x ≠ y from fun he ↦ h (congrArg base he))
        exact ⟨_, _, hU.preimage continuous_project, hV.preimage continuous_project,
          hx, hy, hd.preimage project⟩
      · have hc := clopen_leaf b m l
        exact ⟨_, _, hc.isClosed.isOpen_compl, hc.isOpen, h, rfl, disjoint_compl_left⟩
    · have hc := clopen_leaf a n k
      exact ⟨_, _, hc.isOpen, hc.isClosed.isOpen_compl, rfl, h.symm, disjoint_compl_right⟩

/-! ## The compact subsets that must lift -/

/-- The `n`th row converges to the word of length `n`. -/
theorem tendsto_row (a : Branch) (n : ℕ) :
    Tendsto (leaf a n) atTop (𝓝 (base (node (initial a n)))) := by
  refine tendsto_nhds.mpr fun U hU hs ↦ ?_
  filter_upwards [(isOpen_target.mp hU).2.2 (initial a n) hs] with k hk
  exact hk ⟨a, rfl⟩

/-- One row with its limit. -/
def row (a : Branch) (n : ℕ) : Set Target :=
  insert (base (node (initial a n))) (range (leaf a n))

/-- A branch together with all its rows and their limits. -/
def branchSet (a : Branch) : Set Target := insert (base (branch a)) (⋃ n, row a n)

/-- Each branch and all its rows together form a countable set. -/
theorem countable_branchSet (a : Branch) : (branchSet a).Countable :=
  (countable_iUnion fun n ↦ (countable_range (leaf a n)).insert _).insert _

/-- Every neighbourhood of a branch contains all but finitely many whole rows. -/
theorem eventually_row_subset {U : Set Target} (hU : IsOpen U)
    {a : Branch} (ha : base (branch a) ∈ U) : ∀ᶠ n in atTop, row a n ⊆ U := by
  obtain ⟨ht, hb, _⟩ := isOpen_target.mp hU
  filter_upwards [(tendsto_initial a).eventually (ht.mem_nhds ha), hb a ha] with n hn hk
  exact insert_subset hn (range_subset_iff.mpr hk)

/-- A single member of an open cover takes care of the tail of the rows, and
each of the finitely many remaining rows is a convergent sequence with its limit. -/
theorem isCompact_branchSet (a : Branch) : IsCompact (branchSet a) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hU hcover ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (mem_insert _ _))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_row_subset (hU i) hi)
  have hc : IsCompact (⋃ n ∈ Iio N, row a n) :=
    (finite_Iio N).isCompact_biUnion fun n _ ↦ (tendsto_row a n).isCompact_insert_range
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hU (by
    intro x hx
    obtain ⟨n, _, hn⟩ := mem_iUnion₂.mp hx
    exact hcover (mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, hn⟩)))
  refine ⟨insert i t, ?_⟩
  rintro x (rfl | hx)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  rcases lt_or_ge n N with h | h
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht (mem_iUnion₂.mpr ⟨n, h, hn⟩))
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hxj⟩
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hN n h hn⟩

/-! ## What a compact lift implies -/

variable {Z : Type*} [TopologicalSpace Z]

/-- The part of the domain over the finite words. -/
def overWords (g : Z → Target) : Set Z := ⋃ s : Word, g ⁻¹' {base (node s)}

/-- Only the fibres over the finite words are needed for separability. -/
theorem separable_overWords {g : Z → Target}
    (hs : ∀ s, SeparableSpace (g ⁻¹' {base (node s)})) : IsSeparable (overWords g) :=
  IsSeparable.iUnion fun _ ↦ IsSeparable.of_subtype _

/-- A lift point over `a` sees leaves of `a` at arbitrarily high levels in
the image of every open neighbourhood. -/
def SeesLeaves (g : Z → Target) (a : Branch) (v : Z) : Prop :=
  ∀ U : Set Z, IsOpen U → v ∈ U → ∀ N : ℕ,
    ∃ n ≥ N, ∃ k, leaf a n k ∈ g '' U

/-- First take a subsequential limit in each row, then take a subsequential limit
of those limits. The first limits are over finite words and the last is over the branch. -/
theorem lift_point [FirstCountableTopology Z] {g : Z → Target} (hg : Continuous g)
    {a : Branch} {L : Set Z} (hL : IsCompact L) (he : g '' L = branchSet a) :
    ∃ v ∈ closure (overWords g), g v = base (branch a) ∧ SeesLeaves g a v := by
  have hleaf (n k : ℕ) : leaf a n k ∈ g '' L := by
    rw [he]
    exact mem_insert_of_mem _ (mem_iUnion.mpr
      ⟨n, mem_insert_of_mem _ (mem_range_self k)⟩)
  choose u hu hgu using hleaf
  choose w hw φ hφ ht using fun n ↦ hL.tendsto_subseq (hu n)
  have hgw (n : ℕ) : g (w n) = base (node (initial a n)) := by
    apply tendsto_nhds_unique (hg.continuousAt.tendsto.comp (ht n))
    apply ((tendsto_row a n).comp (hφ n).tendsto_atTop).congr'
    exact Eventually.of_forall fun k ↦ (hgu n (φ n k)).symm
  obtain ⟨v, _, ψ, hψ, hv⟩ := hL.tendsto_subseq hw
  refine ⟨v, mem_closure_of_tendsto hv ?_, ?_, ?_⟩
  · exact Eventually.of_forall fun j ↦ mem_iUnion.mpr ⟨initial a (ψ j), hgw (ψ j)⟩
  · apply tendsto_nhds_unique (hg.continuousAt.tendsto.comp hv)
    apply ((continuous_base.continuousAt.tendsto.comp (tendsto_initial a)).comp
      hψ.tendsto_atTop).congr'
    exact Eventually.of_forall fun j ↦ (hgw (ψ j)).symm
  · intro U hU hvU N
    obtain ⟨j, hj, hwj⟩ := ((hψ.tendsto_atTop.eventually (eventually_ge_atTop N)).and
      (hv.eventually (hU.mem_nhds hvU))).exists
    obtain ⟨k, hk⟩ := ((ht (ψ j)).eventually (hU.mem_nhds hwj)).exists
    exact ⟨ψ j, hj, φ (ψ j) k, _, hk, hgu _ _⟩

/-! ## An obstruction to convergence in the quotient -/

/-- If a sequence eventually avoids a given value, the corresponding subsequence
of levels is bounded. -/
theorem eventually_avoid {α : Type} {b : ℕ → α} {a : α}
    (hb : ∀ᶠ j in atTop, b j ≠ a) (n : ℕ → ℕ) :
    ∀ᶠ r in atTop, ∀ j, b j = a → n j ≠ r := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp hb
  obtain ⟨M, hM⟩ := ((finite_Iio N).image n).bddAbove
  filter_upwards [eventually_gt_atTop M] with r hr
  intro j hj
  have hjN : j < N := lt_of_not_ge fun h ↦ hN j h hj
  exact (lt_of_le_of_lt (hM (mem_image_of_mem n hjN)) hr).ne

/-- A sequence of leaves eventually avoiding each branch and each level has
closed range. Its preimage meets each fan in only finitely many points. -/
theorem closed_leaves {b : ℕ → Branch} {n : ℕ → ℕ}
    (hb : ∀ a, ∀ᶠ j in atTop, b j ≠ a) (hn : Tendsto n atTop atTop) (k : ℕ → ℕ) :
    IsClosed (range fun j ↦ leaf (b j) (n j) (k j)) := by
  rw [← isOpen_compl_iff, isOpen_target]
  refine ⟨?_, ?_, ?_⟩
  · convert isOpen_univ (X := Tree)
    ext
    simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_range, reduceCtorEq, exists_const,
        not_false_eq_true, mem_univ]
  · intro a _
    filter_upwards [eventually_avoid (hb a) n] with r hr
    rintro l ⟨j, hj⟩
    obtain ⟨hja, hjr, _⟩ := leaf.inj hj
    exact hr j hja hjr
  · intro s _
    filter_upwards [eventually_avoid (hn.eventually (eventually_ne_atTop s.1)) k] with r hr
    rintro a ⟨j, hj⟩
    obtain ⟨_, hjs, hjr⟩ := leaf.inj hj
    exact hr j hjs hjr

/-- Any family of points over the branches that see the corresponding leaves
is discrete. Otherwise one point would be the limit of a sequence of other points
in the family. Moving the terms by a vanishing distance would give a sequence
mapping to a closed set of leaves with its limit over a branch. -/
theorem discrete_lifts [MetrizableSpace Z] {g : Z → Target} (hg : Continuous g)
    (v : Branch → Z) (hv : ∀ a, g (v a) = base (branch a))
    (hsee : ∀ a, SeesLeaves g a (v a)) : DiscreteTopology (range v) := by
  let : MetricSpace Z := metrizableSpaceMetric Z
  apply discreteTopology_subtype_iff'.mpr
  rintro _ ⟨a, rfl⟩
  refine ⟨(closure (range v \ {v a}))ᶜ, isClosed_closure.isOpen_compl,
    eq_singleton_iff_unique_mem.mpr ⟨⟨?_, mem_range_self a⟩, ?_⟩⟩
  · intro h
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
    choose b hb using fun j ↦ (hu j).1
    have havoid (c : Branch) : ∀ᶠ j in atTop, b j ≠ c := by
      by_cases hc : v a = v c
      · exact Eventually.of_forall fun j hj ↦ (hu j).2
          ((hb j).symm.trans ((congrArg v hj).trans hc.symm))
      filter_upwards [ht.eventually_ne hc] with j hj
      exact fun he ↦ hj ((hb j).symm.trans (congrArg v he))
    have hnear (j : ℕ) : ∃ n ≥ j, ∃ k,
        leaf (b j) n k ∈ g '' Metric.ball (u j) (1 / (j + 1 : ℝ)) :=
      hsee (b j) _ Metric.isOpen_ball ((hb j).symm ▸ Metric.mem_ball_self (by positivity)) j
    choose n hn k z hz he using hnear
    have hzt : Tendsto z atTop (𝓝 (v a)) := by
      refine ht.congr_dist (tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        tendsto_one_div_add_atTop_nhds_zero_nat (fun _ ↦ dist_nonneg) ?_)
      exact fun j ↦ (Metric.mem_ball'.mp (hz j)).le
    have hclosed := closed_leaves havoid (tendsto_atTop_mono hn tendsto_id) k
    obtain ⟨j, hj⟩ := hclosed.mem_of_tendsto (hg.continuousAt.tendsto.comp hzt)
      (Eventually.of_forall fun j ↦ ⟨j, (he j).symm⟩)
    rw [hv a] at hj
    contradiction
  · rintro x ⟨hx, hxr⟩
    by_contra hne
    exact hx (subset_closure ⟨hxr, hne⟩)

/-- Cantor's diagonal argument for the set of branches. -/
theorem uncountable_branches : ¬ Countable Branch := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat Branch
  obtain ⟨n, hn⟩ := hf fun i ↦ f i i + 1
  exact (Nat.ne_of_lt (Nat.lt_succ_self (f n n))) (congrFun hn n)

/-- No continuous map from a metrizable space with separable fibres over the
words can lift all the compact branch sets. -/
theorem not_all_lifts [MetrizableSpace Z] {g : Z → Target} (hg : Continuous g)
    (hs : ∀ s, SeparableSpace (g ⁻¹' {base (node s)})) :
    ¬ ∀ a, ∃ L : Set Z, IsCompact L ∧ g '' L = branchSet a := by
  intro hlift
  choose L hL he using hlift
  choose v hmem hv hsee using fun a ↦ lift_point hg (hL a) (he a)
  have hsep : IsSeparable (range v) :=
    (separable_overWords hs).closure.mono (range_subset_iff.mpr hmem)
  have := discrete_lifts hg v hv hsee
  have : Countable (range v) := separableSpace_iff_countable.mp hsep.separableSpace
  have hinj : Injective v := by
    intro a b h
    exact branch.inj (base.inj ((hv a).symm.trans ((congrArg g h).trans (hv b))))
  exact uncountable_branches (rangeFactorization_injective.mpr hinj).countable

/-- In fact, even countable compact sets cannot all be lifted by such a map. -/
theorem not_countableCompactCovering [MetrizableSpace Z] (g : Z → Target)
    (hs : ∀ y, SeparableSpace (g ⁻¹' {y})) : ¬ IsCountableCompactCovering g := by
  intro h
  exact not_all_lifts h.1 (fun _ ↦ hs _) fun a ↦
    h.2.2 _ (isCompact_branchSet a) (countable_branchSet a)

/-- The Michael–Nagami question on compact-covering quotient s-images has a
negative answer. -/
theorem not_michaelNagamiQuotientSImageCompactCovering :
    ¬ MichaelNagamiQuotientSImageCompactCovering := by
  intro h
  obtain ⟨Z, t, g, hm, _, hc, hs⟩ := h Target inferInstance
    ⟨Source, inferInstance, glue, source_metrizable, quotient_glue, fibre_separable⟩
  exact not_countableCompactCovering g hs ⟨hc.1, hc.2.1, fun K hK _ ↦ hc.2.2 K hK⟩

/-! ## The regular version of the problem -/

/-- At a tree point, shrink the trace of the neighbourhood to a closed neighbourhood
in the tree and intersect the original set with its inverse image. All omitted points
of that inverse image are isolated leaves, so the intersection is closed. -/
instance : RegularSpace Target := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  rintro (x | ⟨a, n, k⟩) U hU
  · obtain ⟨C, hC, hCc, hCU⟩ := exists_mem_nhds_isClosed_subset
      (continuous_base.continuousAt.preimage_mem_nhds hU)
    have hp : project ⁻¹' C ∈ 𝓝 (base x) :=
      continuous_project.continuousAt.preimage_mem_nhds hC
    refine ⟨_, inter_mem hU hp, ?_, inter_subset_left⟩
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    rintro (y | ⟨b, m, l⟩) hy
    · have hyC : base y ∈ project ⁻¹' Cᶜ := fun hc ↦ hy ⟨hCU hc, hc⟩
      exact mem_of_superset ((hCc.isOpen_compl.preimage continuous_project).mem_nhds hyC)
        (fun _ hz hz' ↦ hz hz'.2)
    · exact mem_of_superset ((clopen_leaf b m l).isOpen.mem_nhds rfl) (singleton_subset_iff.mpr hy)
  · have hc := clopen_leaf a n k
    exact ⟨_, hc.isOpen.mem_nhds rfl, hc.isClosed, singleton_subset_iff.mpr (mem_of_mem_nhds hU)⟩

/-- Each two-point fibre is compact. -/
theorem compact_fibre (y : Target) : IsCompact (glue ⁻¹' {y}) := by
  rw [fibre]
  exact isCompact_singleton.insert _

open Opit2Ch57To70

/-- Lin's Question 2(b) (TBE-OP-3079) has a negative answer even for two-point fibres. -/
theorem not_linRegularQuotientCompactImageIsCompactCoveringSImage :
    ¬ LinRegularQuotientCompactImageIsCompactCoveringSImage := by
  intro h
  obtain ⟨Z, t, g, hm, hc, hs⟩ := h Target inferInstance inferInstance
    ⟨Source, inferInstance, glue, source_metrizable, quotient_glue, compact_fibre⟩
  exact not_all_lifts hc.1 (fun _ ↦ hs _) fun a ↦ hc.2.2 _ (isCompact_branchSet a)

/-- Lin's Question 2(a) (TBE-OP-3078) also fails since compact metrizable fibres are separable. -/
theorem not_linRegularQuotientCompactImageIsCompactCoveringCompact :
    ¬ LinRegularQuotientCompactImageIsCompactCoveringCompact := by
  intro h
  apply not_linRegularQuotientCompactImageIsCompactCoveringSImage
  intro Y t hr h₂ hq
  obtain ⟨Z, tz, g, hm, hc, hf⟩ := h Y hr h₂ hq
  exact ⟨Z, tz, g, hm, hc, fun y ↦ (hf y).isSeparable.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.Op0419

end
end

end _Consolidated_003

-- Source: TbeOp3505.lean
section _Consolidated_004

/-!
# A Tychonoff real-harmonic space which fails Michael's q-space condition

We use the one-point Lindelöfization constructed for Problem 2722.
Countably many neighborhoods of the exceptional point still contain an infinite sequence
of distinct isolated points. This sequence has no cluster point.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
The supporting harmonic-space construction was written by Gemini under his direction.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3505

open Set Filter Topology Opit2Ch01To17 OnePointLindelof

private theorem not_q : ¬ IsMichaelQSpace OnePointLindelof.LindelofSpace := by
  classical
  intro h
  obtain ⟨U, hU, hcl⟩ := h ⟨none⟩
  let bad := ⋃ n, {a : Idx | (⟨some a⟩ : OnePointLindelof.LindelofSpace) ∉ U n}
  have hb : bad.Countable := countable_iUnion fun n ↦ (hU n).1 (hU n).2
  have hinf : badᶜ.Infinite := by
    intro hfin
    have hc := hb.union hfin.countable
    rw [union_compl_self] at hc
    exact not_countable_idx (countable_univ_iff.mp hc)
  let e := hinf.natEmbedding
  let s : ℕ → OnePointLindelof.LindelofSpace := fun n ↦ ⟨some (e n).val⟩
  have hs : ∀ n, s n ∈ U n := by
    intro n
    by_contra hn
    exact (e n).property (mem_iUnion.mpr ⟨n, hn⟩)
  obtain ⟨⟨y⟩, hy⟩ := hcl s hs
  cases y with
  | none =>
    let V := (range s)ᶜ
    have ho : IsOpen V := by
      apply isOpen_iff_lindelof.mpr
      intro _
      apply (countable_range fun n ↦ (e n).val).mono
      intro a ha
      obtain ⟨n, hn⟩ : (⟨some a⟩ : OnePointLindelof.LindelofSpace) ∈ range s := not_not.mp ha
      exact ⟨n, Option.some.inj (congrArg OnePointLindelof.LindelofSpace.val hn)⟩
    have hm : (⟨none⟩ : OnePointLindelof.LindelofSpace) ∈ V := by rintro ⟨n, hn⟩; cases hn
    obtain ⟨n, _, hn⟩ := frequently_atTop.mp
      (mapClusterPt_iff_frequently.mp hy V (ho.mem_nhds hm)) 0
    exact hn (mem_range_self n)
  | some a =>
    have hf := frequently_atTop'.mp (mapClusterPt_iff_frequently.mp hy _ <|
      (isOpen_singleton_some a).mem_nhds (mem_singleton _))
    obtain ⟨n, _, hn⟩ := hf 0
    obtain ⟨m, hm, he⟩ := hf n
    have hnm : s n = s m := (mem_singleton_iff.mp hn).trans (mem_singleton_iff.mp he).symm
    have heq : (e n).val = (e m).val :=
      Option.some.inj (congrArg OnePointLindelof.LindelofSpace.val hnm)
    exact hm.ne (e.injective (Subtype.ext heq))

private theorem isbell_eq : isbellTopology OnePointLindelof.LindelofSpace ℝ = tIsbell := by
  unfold isbellTopology tIsbell
  congr 1
  ext S
  simp only [mem_ofPred_eq, sUnion_eq_biUnion]
  rfl

/-- The same real-harmonic witness that is not locally compact also fails the q-space condition. -/
theorem proved : GeorgiouIliadisMynardTychonoffRHarmonicNotQSpace := by
  refine ⟨OnePointLindelof.LindelofSpace, inferInstance, inferInstance, ?_, ?_, not_q⟩
  · unfold IsZConsonant
    rw [isbell_eq]
    exact le_antisymm
      (compactOpen_le_tPointwise.trans (tPointwise_le_tSplit.trans tSplit_le_tIsbell))
      tIsbell_le_compactOpen
  · unfold IsZConcordant
    rw [isbell_eq]
    exact le_antisymm
      ((tIsbell_le_compactOpen.trans compactOpen_le_tPointwise).trans tPointwise_le_tSplit)
      tSplit_le_tIsbell

end TopologyByExample.OpenProblems.Solutions.TbeOp3505

end

end _Consolidated_004
