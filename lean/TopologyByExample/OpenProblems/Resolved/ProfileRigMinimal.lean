/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigFinite
import Mathlib.Tactic

/-!
# A minimal group from the affine action

As in Deklan Webster's minimal semidirect product construction, a compact
normal group of Boolean functions forces the point stabilizers to be
open in the quotient. Here the quotient is not discrete. Its recovered
topology and the continuous splitting together give minimality.

The argument for open stabilizers is adapted from `SemiMinimal`, written
by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section


open SemiBoolean

namespace Family

variable {F : Family}

/-- Compact Boolean kernel. -/
abbrev Bits (F : Family) := J.Places F → ZMod 2

/-- The minimal group associated to a good family. -/
abbrev Bundle (F : Family) := Semi (J.Places F) F.J

instance topBundle : IsTopologicalGroup F.Bundle := SemiBoolean.isTopologicalGroup J.open_stab

open J

/-- Include a Boolean function. -/
def toggle (b : F.Bits) : F.Bundle := ⟨b, 1⟩

/-- Include an affine transformation. -/
def shift : F.J →* F.Bundle where
  toFun g := ⟨0, g⟩
  map_one' := rfl
  map_mul' _ _ := Semi.ext (by ext; simp) rfl

theorem contToggle : Continuous (toggle : F.Bits → F.Bundle) :=
  homeo.symm.continuous.comp (Continuous.prodMk_left 1)

theorem contShift : Continuous (shift : F.J → F.Bundle) :=
  homeo.symm.continuous.comp (Continuous.prodMk_right 0)

theorem factor (g : F.Bundle) : g = toggle g.a * shift g.h := by
  apply Semi.ext
  · ext i; simp [toggle, shift]
  simp [toggle, shift]

theorem conjugateToggle (g : F.Bundle) (b : F.Bits) :
    g * toggle b * g⁻¹ = toggle (fun x ↦ b (g.h⁻¹ • x)) := by
  apply Semi.ext
  · ext x
    simp [toggle, add_comm, add_left_comm, show ∀ a : ZMod 2, a + a = 0 by decide]
  simp [toggle]

theorem proj_shift (g : F.J) : proj (shift g : F.Bundle) = g := rfl

variable {Y : Type} [Group Y] [TopologicalSpace Y] [IsTopologicalGroup Y] [T2Space Y]
  {ψ : Y ≃* F.Bundle}

omit [IsTopologicalGroup Y] in
private theorem kernel_emb (hc : Continuous ψ.symm) :
    IsClosedEmbedding (ψ.symm ∘ toggle : F.Bits → Y) := by
  refine (hc.comp contToggle).isClosedEmbedding ?_
  exact fun a b h ↦ congrArg Semi.a (ψ.symm.injective h)

private theorem fixed (hc : Continuous ψ.symm) (x : Places F) :
    ∀ᶠ y in 𝓝 (1 : Y), (ψ y).h • x = x := by
  classical
  let b : F.Bits := Pi.single x 1
  let rotate (y : Y) : F.Bits := fun t ↦ b ((ψ y).h⁻¹ • t)
  have hr : Continuous rotate := by
    apply (kernel_emb hc).isInducing.continuous_iff.mpr
    have he : (ψ.symm ∘ toggle) ∘ rotate = fun y ↦ y * ψ.symm (toggle b) * y⁻¹ := by
      funext y
      change ψ.symm (toggle _) = _
      rw [← conjugateToggle (ψ y) b, map_mul, map_mul, map_inv, ψ.symm_apply_apply]
    rw [he]
    fun_prop
  have he : rotate 1 x = 1 := by simp [rotate, b]
  have hv : ∀ᶠ y in 𝓝 (1 : Y), rotate y x = 1 := ((continuous_apply x).comp hr).continuousAt
    |>.eventually ((isOpen_discrete {1}).mem_nhds he)
  filter_upwards [hv] with y hy
  have he' : (ψ y).h⁻¹ • x = x := by
    by_contra hn
    exact zero_ne_one (show (0 : ZMod 2) = 1 from
      (Pi.single_eq_of_ne hn 1).symm.trans hy)
  exact (inv_smul_eq_iff.mp he').symm

private theorem continuous_proj (good : F.Good) (hc : Continuous ψ.symm) :
    Continuous fun y ↦ (ψ y).h := by
  let p : Y →* F.J := proj.comp ψ.toMonoidHom
  have he : (p.ker : Set Y) = range (ψ.symm ∘ toggle) := by
    ext y
    constructor
    · intro hy
      refine ⟨(ψ y).a, ?_⟩
      have h : toggle (ψ y).a = ψ y := Semi.ext rfl (show (ψ y).h = 1 from hy).symm
      simp [h]
    rintro ⟨b, rfl⟩
    change (ψ (ψ.symm (toggle _))).h = _
    rw [ψ.apply_symm_apply]
    rfl
  have hclosed : IsClosed (p.ker : Set Y) := he.symm ▸ (kernel_emb hc).isClosed_range
  let l (g : F.J) := ψ.symm (shift g)
  have hl (g : F.J) : p (l g) = g := by
    change (ψ (ψ.symm (shift g))).h = g
    rw [ψ.apply_symm_apply]
    rfl
  let e := QuotientGroup.quotientKerEquivOfSurjective p (fun g ↦ ⟨_, hl g⟩)
  have ha : Admissible e := by
    constructor
    · have h : ⇑e.symm = fun g ↦ (l g : Y ⧸ p.ker) :=
        funext fun g ↦ e.injective ((e.apply_symm_apply g).trans (hl g).symm)
      rw [h]
      exact QuotientGroup.continuous_mk.comp (hc.comp contShift)
    intro x
    have hm := QuotientGroup.isOpenMap_coe (N := p.ker) |>.image_mem_nhds (fixed hc x)
    exact mem_of_superset hm (by rintro _ ⟨y, hy, rfl⟩; exact hy)
  exact (ha.inverse good).comp (QuotientGroup.continuous_mk (N := p.ker))

private theorem continuous_all (good : F.Good) (hc : Continuous ψ.symm) : Continuous ψ := by
  have hh := continuous_proj good hc
  have ha : Continuous fun y ↦ (ψ y).a := by
    apply (kernel_emb hc).isInducing.continuous_iff.mpr
    have he (y : Y) : ψ.symm (toggle (ψ y).a) = y * (ψ.symm (shift (ψ y).h))⁻¹ := by
      rw [eq_mul_inv_iff_mul_eq, ← map_mul, ← factor, ψ.symm_apply_apply]
    simp only [comp_def, he]
    exact continuous_id.mul (hc.comp (contShift.comp hh)).inv
  exact homeo.isInducing.continuous_iff.mpr (ha.prodMk hh)

/-- Minimality of the full semidirect product. -/
theorem minimal (good : F.Good) : IsMinimalGroup F.Bundle := by
  refine ⟨inferInstance, inferInstance, fun t hle hg ht ↦ le_antisymm ?_ hle⟩
  exact continuous_id_iff_le.mp
    (@continuous_all F F.Bundle _ t hg ht (MulEquiv.refl _) good (continuous_id_iff_le.mpr hle))

end Family

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
