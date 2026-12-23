/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.CpDefinitions
import Mathlib.Tactic.Ring
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.Compactness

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
open TopologyByExample

namespace TopologyByExample.AverageExtensionTransfer

/-- The space `C_p^*(X)` of bounded continuous real-valued functions with the pointwise
topology. -/
public abbrev CpBounded (X : Type) [TopologicalSpace X] : Type :=
  {f : CpSpace X // ∃ M : ℝ, ∀ x : X, |f.val x| ≤ M}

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

/-- The same extension data produces a Tychonoff countably compact space `X` and a Tychonoff
non-countably-compact space `Y` with linearly homeomorphic `C_p` and `C_p^*`. -/
public theorem exists_pair [T35Space Z] [T35Space W] [LocallyCompactSpace L] [T2Space L]
    [CountablyCompactSpace Z] (hw : ¬ CountablyCompactSpace W) :
    ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      T35Space X ∧ T35Space Y ∧ CountablyCompactSpace X ∧ ¬ CountablyCompactSpace Y ∧
      LEquivalent X Y ∧
      ∃ h : CpBounded X ≃ₜ CpBounded Y,
        (∀ f g : CpBounded X, ∀ y : Y,
          ∀ hsum : ∃ M : ℝ, ∀ x : X, |f.val.val x + g.val.val x| ≤ M,
          (h ⟨⟨fun x ↦ f.val.val x + g.val.val x,
              f.val.property.add g.val.property⟩, hsum⟩).val.val y
            = (h f).val.val y + (h g).val.val y) ∧
        (∀ (c : ℝ) (f : CpBounded X) (y : Y),
          ∀ hmul : ∃ M : ℝ, ∀ x : X, |c * f.val.val x| ≤ M,
          (h ⟨⟨fun x ↦ c * f.val.val x,
            (continuous_const : Continuous fun _ : X ↦ c).mul f.val.property⟩, hmul⟩).val.val y
            = c * (h f).val.val y) := by
  have hTX : T35Space (X Z L) :=
    { toCompletelyRegularSpace := completelyRegularSpace_sum_iff.mpr
        ⟨inferInstance, inferInstance⟩ }
  have hTY : T35Space (Y W) :=
    { toCompletelyRegularSpace := completelyRegularSpace_sum_iff.mpr
        ⟨inferInstance, inferInstance⟩ }
  have hc : CountablyCompactSpace (X Z L) :=
    countablyCompactSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  have hn : ¬ CountablyCompactSpace (Y W) :=
    fun h ↦ hw (countablyCompactSpace_sum_iff.mp h).left
  exact ⟨X Z L, Y W, inferInstance, inferInstance, hTX, hTY, hc, hn,
    ⟨d.homeo, d.linear_add, d.linear_mul⟩,
    ⟨d.bounded, fun f g y _ ↦ d.linear_add f.val g.val y,
      fun c f y _ ↦ d.linear_mul c f.val y⟩⟩

end Data

end TopologyByExample.AverageExtensionTransfer
