/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArcFoldRelation
public import TopologyByExample.Theorems.ContinuousLogarithmExtension
import TopologyByExample.Theorems.ProductWinding

/-!
# Winding on the diagonal component of a local fold

A logarithm of the folded field on this component would extend over
the whole near-pair relation. The relation contains a diamond boundary
on which a logarithm gives a nonvanishing filling. The four-sided
winding obstruction on a product of continua rules out this filling.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.PseudoArcConstruction.LocalFold

variable {B : Set Space} {δ η : ℝ} (L : LocalFold B δ η)

/-- The folded field centred on the two turning levels. -/
def W (x y : Space) : ℂ := ⟨L.v x - (1 - L.a), L.v y - (2 - 3 * L.a)⟩

/-- The field is continuous in the two inputs. -/
theorem continuous_W {X : Type*} [TopologicalSpace X] {x y : X → Space}
    (hx : Continuous x) (hy : Continuous y) : Continuous (fun z => L.W (x z) (y z)) :=
  Complex.equivRealProdCLM.symm.continuous.comp
    (((L.hv.comp hx).sub continuous_const).prodMk ((L.hv.comp hy).sub continuous_const))

/-- The field cannot vanish on close pairs. -/
theorem W_ne (hle : δ ≤ η) {x y : Space} (h : dist x y < η) : L.W x y ≠ 0 := by
  intro he
  exact h.not_ge (L.separate hle (sub_eq_zero.mp (congrArg Complex.re he))
    (sub_eq_zero.mp (congrArg Complex.im he))).le

/-- The field avoids the branch cut if the second input stays away
from the left end of the fold. -/
theorem W_slit (x y : Space) (h : δ ≤ dist y L.p.val) : L.W x y ∈ Complex.slitPlane :=
  Or.inr (sub_ne_zero.mpr fun he => h.not_gt (L.near_left he))

private theorem not_log_M :
    ¬ HasContinuousLog (fun z : L.M => L.W z.val.1 z.val.2) := by
  intro h
  let f (z : L.K × L.K) := L.W z.1 z.2
  let ρ (z : L.K × L.K) := |(f z).re| + |(f z).im|
  let r := 1 - 2 * L.a
  have hf : Continuous f := L.continuous_W (continuous_subtypeVal.comp continuous_fst)
    (continuous_subtypeVal.comp continuous_snd)
  have hρ : Continuous ρ := hf.re.abs.add hf.im.abs
  let j (z : {z | ρ z = r}) : L.M := ⟨z.val, L.diamond_mem_M _ _ z.property⟩
  have hj : Continuous j := continuous_subtypeVal.subtype_mk _
  have hr : 0 < r := by unfold r; linarith [L.ha']
  have hn (z) (hz : r < ρ z) : f z ≠ 0 := by
    intro he
    unfold ρ at hz
    simp only [he, Complex.zero_re, Complex.zero_im, abs_zero, add_zero] at hz
    exact hr.not_gt hz
  obtain ⟨g, hg, hg', he⟩ := HasContinuousLog.fill hf hρ (r := r) (h.comp hj) hn
  have hleft (z) (hz : (f z).re < -r) : (g z).re < 0 := by
    rw [he z (by unfold ρ; linarith [neg_le_abs (f z).re, abs_nonneg (f z).im])]
    linarith
  have hright (z) (hz : r < (f z).re) : 0 < (g z).re := by
    rw [he z (by unfold ρ; linarith [le_abs_self (f z).re, abs_nonneg (f z).im])]
    linarith
  have hbottom (z) (hz : (f z).im < -r) : (g z).im < 0 := by
    rw [he z (by unfold ρ; linarith [neg_le_abs (f z).im, abs_nonneg (f z).re])]
    linarith
  have htop (z) (hz : r < (f z).im) : 0 < (g z).im := by
    rw [he z (by unfold ρ; linarith [le_abs_self (f z).im, abs_nonneg (f z).re])]
    linarith
  refine (not_exists.mpr hg') (ProductWinding.square hg L.p L.q L.p L.q
    (fun y => hleft _ ?_) (fun y => hright _ ?_) (fun x => hbottom _ ?_) (fun x => htop _ ?_))
  all_goals
    dsimp only [f, W, r]
    linarith [L.ha, L.ha', L.vp, L.vq]

/-- First entry of a pair in the diagonal component. -/
def left (z : L.D) : Space := z.val.val.1

/-- Second entry of a pair in the diagonal component. -/
def right (z : L.D) : Space := z.val.val.2

/-- The folded field already has nontrivial winding on the component
of the near-pair relation containing the diagonal. -/
theorem not_log_D : ¬ HasContinuousLog (fun z : L.D => L.W (L.left z) (L.right z)) := by
  intro h
  refine L.not_log_M (HasContinuousLog.of_component
    (L.continuous_W (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal))
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)))
    (L.diag L.p) h ?_)
  intro z hz
  exact Or.inr (sub_ne_zero.mpr fun he => hz (L.mem_D_of_level z he))

end TopologyByExample.PseudoArcConstruction.LocalFold
