/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGBundleCells
import all TopologyByExample.Spaces.CWGBundleCells
import all TopologyByExample.Spaces.CWDihedralCells
import TopologyByExample.Spaces.CWGCellular
import Mathlib.Analysis.Normed.Module.Normalize

/-!
# A CW decomposition for successive bundles over the five- and six-spheres

The fibre of the last bundle has cells in dimensions zero, three, five and eight.
Only the attaching map of the six-cell needs adjustment. Deform its boundary map
in the fibre into the five-skeleton. The quotient of the new and old values extends
over a collar by the homotopy, so multiplying the lift by this correction leaves
the projection unchanged and gives the desired attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWGBundle

open Set Metric Topology Function NormedSpace
open scoped unitInterval

private abbrev Rim := sphere (0 : Box 6) 1

private theorem difference {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    {f g : C(Rim, H)} (h : ContinuousMap.Homotopic f g) :
    ∃ k : Box 6 → H, ContinuousOn k (closedBall 0 1) ∧ ∀ x : Rim, k x.val = (f x)⁻¹ * g x := by
  classical
  obtain ⟨F⟩ := h
  let t : Box 6 → I := fun x ↦ projIcc 0 1 zero_le_one (2 * ‖x‖ - 1)
  have ht : Continuous t :=
    continuous_projIcc.comp ((continuous_const.mul continuous_norm).sub continuous_const)
  let u : Box 6 → Rim := fun x ↦ if hx : x = 0 then
    ⟨1, mem_sphere_zero_iff_norm.mpr norm_one⟩
    else ⟨normalize x, mem_sphere_zero_iff_norm.mpr (norm_normalize hx)⟩
  let B : Set (Box 6) := {x | 1 / 2 ≤ ‖x‖ ∧ ‖x‖ ≤ 1}
  have hn (x : Box 6) (hx : x ∈ B) : ‖x‖ ≠ 0 := by linarith [hx.1]
  have hu : ContinuousOn u B := by
    apply IsInducing.subtypeVal.continuousOn_iff.mpr
    have ha := continuous_norm.continuousOn.inv₀ (s := B) hn
    refine (ha.smul continuous_id.continuousOn).congr fun x hx ↦ ?_
    simp only [u, (norm_ne_zero_iff.mp (hn x hx)), ↓reduceDIte, comp_apply]
    rfl
  let k : Box 6 → H := fun x ↦ (f (u x))⁻¹ * F (t x, u x)
  refine ⟨fun x ↦ if ‖x‖ ≤ 1 / 2 then 1 else k x, ?_, fun x ↦ ?_⟩
  · refine radial_glue continuousOn_const
      ((f.continuous.comp_continuousOn hu).inv.mul
        (F.continuous.comp_continuousOn (ht.continuousOn.prodMk hu))) ?_
    intro x hx
    have he : t x = 0 := by
      unfold t
      rw [show 2 * ‖x‖ - 1 = 0 by linarith, projIcc_left]
      rfl
    simp only [k, he]
    rw [show F (0, u x) = f (u x) from F.map_zero_left _, inv_mul_cancel]
  · have hx := mem_sphere_zero_iff_norm.mp x.property
    have he : t x.val = 1 := by
      unfold t
      rw [show 2 * ‖x.val‖ - 1 = 1 by linarith, projIcc_right]
      rfl
    have hx' : x.val ≠ 0 := norm_ne_zero_iff.mp (hx.symm ▸ one_ne_zero)
    have hu' : u x.val = x := by
      apply Subtype.ext
      simp only [u, hx', ↓reduceDIte, NormedSpace.normalize, hx, inv_one, one_smul]
    simp only [ite_eq_right (by linarith : ¬‖x.val‖ ≤ 1 / 2), k, he, hu']
    rw [show F (1, x) = g x from F.map_one_left _]

/-- Dimensions of the four cells of the first bundle. -/
private def four : Bool × Bool → ℕ
  | (false, false) => 0
  | (false, true) => 3
  | (true, false) => 5
  | (true, true) => 8

private theorem deform {X : Type} [TopologicalSpace X] [T2Space X]
    (c : Cells X (Bool × Bool)) (hd : ∀ i, c.dim i = four i) (f : C(Rim, X)) :
    ∃ g, ContinuousMap.Homotopic f g ∧ ∀ x, ∃ j, c.dim j ≤ 5 ∧
      ∃ v, v ∈ ball 0 1 ∧ c.chart j v = g x := by
  let top : c.cw.cell 8 := ⟨(true, true), hd _⟩
  have hh : ∀ (n : ℕ) (i : c.cw.cell n), n ≤ 5 ∨
      (⟨n, i⟩ : Σ m, c.cw.cell m) = ⟨8, top⟩ := by
    rintro n ⟨i, hi⟩
    rcases i with ⟨a, b⟩
    have he := hi.symm.trans (hd (a, b))
    cases a <;> cases b
    · exact .inl (he.le.trans (by decide))
    · exact .inl (he.le.trans (by decide))
    · exact .inl (he.le.trans (by decide))
    · change n = 8 at he
      cases he
      exact .inr rfl
  obtain ⟨g, h, hg⟩ := CWGCellular.cellular c.cw top hh f
  refine ⟨g, h, fun x ↦ ?_⟩
  obtain ⟨n, hn, ⟨i, hi⟩, v, hv, he⟩ := hg x
  subst n
  exact ⟨i, hn, v, hv, he⟩

namespace Data

variable {G E : Type} [Group G] [TopologicalSpace G] [NormedAddCommGroup E]
  [InnerProductSpace ℝ E] [MulAction G (S E)] [IsTopologicalGroup G]
  {d : Data G E}

private def Lift.clutch (l : d.Lift 6) : C(Rim, d.H) := by
  have mem (x : Rim) : d.anchor⁻¹ * l.map x.val ∈ d.H := by
    rw [MulAction.mem_stabilizer_iff, mul_smul, inv_smul_eq_iff]
    exact (l.boundary _ x.property).trans d.proj_anchor.symm
  have hc : Continuous (fun x : Rim ↦ l.map x.val) :=
    l.cont.comp_continuous continuous_subtypeVal (fun x ↦ sphere_subset_closedBall x.property)
  exact ⟨fun x ↦ ⟨_, mem x⟩, (continuous_const.mul hc).subtype_mk mem⟩

private def Lift.change (l : d.Lift 6) (k : Box 6 → d.H) (hk : ContinuousOn k (closedBall 0 1)) :
    d.Lift 6 where
  map x := l.map x * (k x).val
  cont := l.cont.mul (continuous_subtypeVal.comp_continuousOn hk)
  interior := l.interior.congr fun x _ ↦ (d.proj_mul (l.map x) (k x)).symm
  boundary x hx := (d.proj_mul (l.map x) (k x)).trans (l.boundary x hx)

private theorem Lift.correct (l : d.Lift 6) (h₀ : d.H) (g : C(Rim, d.H))
    (h : ContinuousMap.Homotopic l.clutch g) :
    ∃ l' : d.Lift 6, ∀ x : Rim, l'.map x.val * h₀.val = d.anchor * (g x).val := by
  obtain ⟨k, hk, he⟩ := difference h
  refine ⟨l.change (fun x ↦ k x * h₀⁻¹) (hk.mul continuousOn_const), fun x ↦ ?_⟩
  change l.map x.val * ((k x.val).val * h₀.val⁻¹) * h₀.val = _
  rw [he]
  change l.map x.val * (((d.anchor⁻¹ * l.map x.val)⁻¹ * (g x).val) * h₀.val⁻¹) * h₀.val = _
  group

private theorem Lift.adjust [T2Space G] (l : d.Lift 6)
    (c : Cells (↥d.H) (Bool × Bool)) (hd : ∀ i, c.dim i = four i) :
    ∃ l' : d.Lift 6, l'.Attaches c := by
  obtain ⟨g, h, hg⟩ := deform c hd l.clutch
  let u := (false, false)
  obtain ⟨l', hl⟩ := l.correct (c.chart u 0) g h
  refine ⟨l', ?_⟩
  intro i x hx z _ j w hw he
  have small (i : Bool × Bool) : c.dim i ≤ 8 := by
    rw [hd]
    rcases i with ⟨_ | _, _ | _⟩ <;> decide
  have hi : i = u ∨ 3 ≤ c.dim i := by
    rw [hd]
    rcases i with ⟨_ | _, _ | _⟩ <;> decide
  rcases hi with rfl | hi
  · have : Subsingleton (Box (c.dim u)) := by
      rw [hd]
      exact inferInstanceAs (Subsingleton (Box 0))
    rw [Subsingleton.elim z 0] at he
    obtain ⟨k, hk, v, hv, hv'⟩ := hg ⟨x, hx⟩
    have hj : c.chart j w = g ⟨x, hx⟩ :=
      Subtype.ext (mul_left_cancel (he.symm.trans (hl ⟨x, hx⟩)))
    obtain rfl := c.same j k w v hw hv (hj.trans hv'.symm)
    omega
  · have := small j
    omega

variable [T2Space G] [ContinuousSMul G (S E)] [FiniteDimensional ℝ E]

/-- A sphere orbit bundle over the six-sphere whose stabilizer is itself
an orbit bundle over the five-sphere with three-sphere fibre has a finite CW
decomposition. The cell dimensions are zero, three, five, six, eight, nine,
eleven and fourteen. -/
public theorem cw_six (d : Data G E) (h : Module.finrank ℝ E = 6 + 1)
    {F : Type} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
    [MulAction (↥d.H) (S F)] [ContinuousSMul (↥d.H) (S F)]
    (b : Data (↥d.H) F) (k : Module.finrank ℝ F = 5 + 1) (e : b.H ≃ₜ EuclSphere 3) :
    CWComplexSpace G := by
  obtain ⟨l⟩ := d.lift_exists h
  let c := b.fiveCells k e
  have hd (i : Bool × Bool) : c.dim i = four i := by
    rcases i with ⟨_ | _, _ | _⟩ <;> rfl
  obtain ⟨l', ok⟩ := l.adjust c hd
  exact ⟨inferInstance, ⟨(l'.cells c ok).cw⟩⟩

end Data

end TopologyByExample.CWGBundle
