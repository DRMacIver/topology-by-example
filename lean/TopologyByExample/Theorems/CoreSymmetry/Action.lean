/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreSymmetry.Rigidity
public import TopologyByExample.Theorems.CoreSymmetry.Translations
public import Mathlib.GroupTheory.OrderOfElement

/-!
# Homeomorphisms of the labelled space

For dense labels, translation identifies the compact-open
homeomorphism space with the group. The action is free on the base
level. Continuity of inversion is the only additional requirement for
the compact-open topology to be a group topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.CoreSymmetry

namespace Space

variable {G : Type*} [Group G] [TopologicalSpace G] [ContinuousMul G] [T2Space G]
  {w : ℕ → G}

/-- Read the translating element at the identity. -/
def parameter (h : Space w ≃ₜ Space w) : G := onBase h 1

omit [T2Space G] in
theorem parameter_translate (w : ℕ → G) (x : G) : parameter (translate w x) = x :=
  mul_one x

theorem translate_parameter (hw : DenseRange w) (h : Space w ≃ₜ Space w) :
    translate w (parameter h) = h := by
  ext p
  cases p with
  | base x =>
    rw [map_base h, onBase_eq h hw]
    rfl
  | arm x k i =>
    rw [map_arm h, onBase_eq h hw]
    rfl

theorem continuous_parameter (w : ℕ → G) :
    let _ := compactOpenHomeoTopology (Space w)
    Continuous (parameter (w := w)) := by
  let _ := compactOpenHomeoTopology (Space w)
  apply (embedding w none).isInducing.continuous_iff.mpr
  have he : Continuous (fun h : Space w ≃ₜ Space w ↦ h.toContinuousMap) :=
    continuous_induced_dom
  have ev : Continuous (fun h : Space w ≃ₜ Space w ↦ h (base 1)) :=
    (show Continuous (fun f : C(Space w, Space w) ↦ f (base 1)) from
      continuous_eval_const _).comp he
  exact ev.congr fun h ↦ map_base h _

/-- The compact-open homeomorphisms are parametrized by the group with
its original topology. -/
def parametrization (hw : DenseRange w) :
    let _ := compactOpenHomeoTopology (Space w)
    G ≃ₜ (Space w ≃ₜ Space w) := by
  let _ := compactOpenHomeoTopology (Space w)
  exact {
    toFun := translate w
    invFun := parameter
    left_inv := parameter_translate w
    right_inv := translate_parameter hw
    continuous_toFun := continuous_translate w
    continuous_invFun := continuous_parameter w
  }

theorem abelian_iff (hw : DenseRange w) :
    AbelianHomeomorphismGroup (Space w) ↔ ∀ a b : G, a * b = b * a := by
  constructor
  · intro h a b
    have he := h.out (translate w b) (translate w a)
    rw [trans_translate, trans_translate] at he
    exact translate_injective w he
  · intro h
    refine ⟨fun f g ↦ ?_⟩
    rw [← translate_parameter hw f, ← translate_parameter hw g,
      trans_translate, trans_translate, h]

theorem countable_iff (hw : DenseRange w) :
    CountableHomeomorphismGroup (Space w) ↔ Countable G := by
  let _ := compactOpenHomeoTopology (Space w)
  have he := (parametrization hw).toEquiv
  exact ⟨fun h ↦ by have := h.out; exact Countable.of_equiv _ he.symm,
    fun _ ↦ ⟨Countable.of_equiv _ he⟩⟩

theorem torsion_iff (hw : DenseRange w) :
    TorsionHomeomorphismGroup (Space w) ↔ ∀ a : G, IsOfFinOrder a := by
  constructor
  · intro h a
    obtain ⟨n, hn, he⟩ := h.out (translate w a)
    refine isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, ?_⟩
    change (move a : Space w → Space w)^[n] = id at he
    rw [move_pow] at he
    have hb := congrFun he (base 1)
    simpa [move] using hb
  · intro h
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨n, hn, he⟩ := isOfFinOrder_iff_pow_eq_one.mp (h (parameter f))
    refine ⟨n, hn, ?_⟩
    rw [← translate_parameter hw f]
    exact (move_pow _ _).trans (by rw [he]; exact funext move_one)

theorem compactOpen_iff (hw : DenseRange w) :
    CompactOpenHomeoGroup (Space w) ↔ Continuous (Inv.inv : G → G) := by
  let _ := compactOpenHomeoTopology (Space w)
  have hu : Continuous (translate w) := continuous_translate _
  have hv : Continuous (parameter (w := w)) := continuous_parameter _
  constructor
  · intro h
    refine ((hv.comp h.continuous_symm).comp hu).congr fun a ↦ ?_
    change parameter (translate w a).symm = a⁻¹
    rw [symm_translate, parameter_translate]
  · intro h
    constructor
    · refine (hu.comp ((hv.comp continuous_snd).mul (hv.comp continuous_fst))).congr ?_
      rintro ⟨f, g⟩
      change translate w (parameter g * parameter f) = f.trans g
      rw [← trans_translate, translate_parameter hw, translate_parameter hw]
    · refine (hu.comp (h.comp hv)).congr fun f ↦ ?_
      change translate w (parameter f)⁻¹ = f.symm
      rw [← symm_translate, translate_parameter hw]

theorem free_point (hw : DenseRange w) :
    ¬∀ x : Space w, ∃ e : Space w ≃ₜ Space w, e x = x ∧ e ≠ Homeomorph.refl _ := by
  intro h
  obtain ⟨f, hf, hn⟩ := h (base 1)
  have he : parameter f = 1 := congrArg coord hf
  apply hn
  rw [← translate_parameter hw f, he, translate_one]

end Space

end TopologyByExample.CoreSymmetry
