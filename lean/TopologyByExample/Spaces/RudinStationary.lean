/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinOrdinalIndex
public import Mathlib.SetTheory.Cardinal.Cofinality.Club

/-!
# The stationary cofinality-`ω₁` part of `ω₂`

Every club subset of `ω₂` contains the supremum of a strictly increasing chain
of length `ω₁`. That supremum lies below `ω₂` and has cofinality `ω₁`. This is
the stationary set used by the non-hereditary-normality argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

instance (n : ℕ) : IsRegularCardinalOrder (Index n) where
  type_lt_le_ord_cof := by
    simp only [Index, Ordinal.type_toType, Ordinal.cof_toType,
      Cardinal.cof_omega_add_one, Cardinal.ord_aleph, le_refl]

/-- The natural inclusion of the first uncountable initial segment into the second. -/
def liftIndex (a : Index 0) : Index 1 := Ordinal.ToType.mk
  ⟨a.toOrd, a.toOrd.property.trans (Ordinal.omega_strictMono (by norm_num))⟩

/-- This inclusion preserves strict order. -/
theorem liftIndex_strictMono : StrictMono liftIndex := by
  intro a b hab
  apply Ordinal.ToType.mk.strictMono
  exact Ordinal.ToType.mk.symm.strictMono hab

/-- Ordinals of cofinality `ℵ₁` below `ω₂`. -/
def cofinalityOne : Set (Index 1) := {a | (a.toOrd : Ordinal.{0}).cof = ℵ₁}

/-- The cofinality-`ℵ₁` ordinals are stationary in `ω₂`. -/
theorem isStationary_cofinalityOne : IsStationary cofinalityOne := by
  intro C hC
  let d : Index 0 → Index 1 := fun a ↦ (Order.enum C hC.isCofinal (liftIndex a)).val
  have hd : StrictMono d :=
    (Subtype.strictMono_coe _).comp
      ((Order.enum C hC.isCofinal).strictMono.comp liftIndex_strictMono)
  let o : Ordinal.{0} := ⨆ a, (d a).toOrd.val
  have ho : o < Ordinal.omega 2 := by
    apply Ordinal.iSup_lt_of_lt_cof (f := fun a : Index 0 ↦ (d a).toOrd.val)
    · have hcof : (Ordinal.omega 2).cof = Cardinal.aleph 2 := by
        simpa only [one_add_one_eq_two] using Cardinal.cof_omega_add_one (1 : Ordinal.{0})
      rw [hcof, cardinal_index]
      exact Cardinal.aleph.strictMono (by norm_num)
    · intro a
      exact (d a).toOrd.property
  let p : Index 1 := Ordinal.ToType.mk ⟨o, ho⟩
  have hp : (p.toOrd : Ordinal.{0}) = o := by simp only [p, Ordinal.ToType.toOrd,
    OrderIso.symm_apply_apply]
  refine ⟨p, ?_, ?_⟩
  · change (p.toOrd : Ordinal.{0}).cof = ℵ₁
    rw [hp]
    have hdo : StrictMono (fun a : Index 0 ↦ (d a).toOrd.val) :=
      fun _ _ hab ↦ Ordinal.ToType.mk.symm.strictMono (hd hab)
    simpa only [Nat.cast_zero, zero_add] using cof_iSup_index hdo
  · apply hC.isLUB_mem (t := range d)
    · rintro _ ⟨a, rfl⟩
      exact (Order.enum C hC.isCofinal (liftIndex a)).property
    · exact range_nonempty _
    · constructor
      · rintro _ ⟨a, rfl⟩
        apply Ordinal.ToType.mk.symm.le_iff_le.1
        change (d a).toOrd.val ≤ p.toOrd.val
        rw [hp]
        exact Ordinal.le_iSup _ a
      · intro q hq
        apply Ordinal.ToType.mk.symm.le_iff_le.1
        change p.toOrd.val ≤ q.toOrd.val
        rw [hp]
        exact Ordinal.iSup_le fun a ↦ Ordinal.ToType.mk.symm.monotone (hq (mem_range_self a))

end TopologyByExample.RudinDowker
