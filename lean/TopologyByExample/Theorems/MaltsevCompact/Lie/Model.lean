/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.TracePath
public import TopologyByExample.Theorems.MaltsevCompact.Winding

/-!
# Lifting a zero-winding path to a balanced logarithm

A faithful finite-dimensional unitary representation of a compact
group realizes it as a closed matrix group. A path with zero winding
for all continuous characters in particular lifts each determinant
on an invariant block with zero final logarithm.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

open scoped unitInterval

variable {H : Type} [TopologicalSpace H] [Group H]

/-- A faithful continuous unitary model. -/
structure Model (H : Type) [TopologicalSpace H] [Group H] (ι : Type)
    [Fintype ι] [DecidableEq ι] where
  /-- The matrix homomorphism. -/
  ρ : H →* Mat ι
  cont : Continuous ρ
  inj : Injective ρ
  unitary : ∀ h, ρ h ∈ unitaryGroup ι ℂ

namespace Model

/-- Forget the subtype in the target of a faithful unitary representation. -/
def ofUnitary (f : H →* unitaryGroup ι ℂ) (hf : Continuous f) (hi : Injective f) :
    Model H ι where
  ρ := ⟨⟨fun h ↦ (f h).val, congrArg Subtype.val (map_one f)⟩,
    fun g h ↦ congrArg Subtype.val (map_mul f g h)⟩
  cont := continuous_subtypeVal.comp hf
  inj := fun _ _ e ↦ hi (Subtype.ext e)
  unitary h := (f h).property

variable (R : Model H ι)

theorem inverse (g : H) : R.ρ g⁻¹ = (R.ρ g)ᴴ := by
  have e : R.ρ g * (R.ρ g)ᴴ = 1 := (R.unitary g).2
  calc
    _ = R.ρ g⁻¹ * (R.ρ g * (R.ρ g)ᴴ) := by rw [e, mul_one]
    _ = _ := by rw [← mul_assoc,← map_mul, inv_mul_cancel, map_one, one_mul]

variable [CompactSpace H]

/-- The closed matrix group given by the representation. -/
def group : Closed ι where
  carrier := Set.range R.ρ
  isClosed := (isCompact_range R.cont).isClosed
  one := ⟨1, map_one _⟩
  mul := by
    rintro _ _ ⟨g, rfl⟩ ⟨h, rfl⟩
    exact ⟨_, map_mul R.ρ g h⟩
  adj := by
    rintro _ ⟨g, rfl⟩
    exact ⟨_, R.inverse g⟩
  left := by
    rintro _ ⟨g, rfl⟩
    exact (R.unitary g).1
  right := by
    rintro _ ⟨g, rfl⟩
    exact (R.unitary g).2

theorem mem (g : H) : R.ρ g ∈ R.group := Set.mem_range_self g

theorem connected [ConnectedSpace H] : IsPreconnected R.group.carrier :=
  isPreconnected_range R.cont

theorem commutes {c : H} (h : ∀ g, c * g = g * c) :
    ∀ A ∈ R.group, Commute (R.ρ c) A := by
  rintro _ ⟨g, rfl⟩
  rw [Commute, SemiconjBy,← map_mul, h,← map_mul]

/-- The circle-valued determinant character on an invariant block. -/
def character (B : Block R.group) : H →* Circle where
  toFun g := ⟨B.χ (R.ρ g), mem_sphere_zero_iff_norm.mpr (B.cut_det_norm (R.mem g))⟩
  map_one' := Subtype.ext (show B.χ (R.ρ 1) = 1 by rw [map_one, B.char_one])
  map_mul' g h := Subtype.ext (show B.χ (R.ρ (g * h)) = B.χ (R.ρ g) * B.χ (R.ρ h)
    by rw [map_mul, B.char_mul (R.mem g)])

theorem character_cont (B : Block R.group) : Continuous (R.character B) :=
  (B.continuous_char.comp R.cont).subtype_mk _

theorem tracePath {c : H} (h : NoWinding c) : Nonempty (TracePath R.group (R.ρ c)) := by
  obtain ⟨p, hp, u, v, k⟩ := h
  choose L hl h₀ h₁ he using fun B ↦ k (R.character B) (R.character_cont B)
  refine ⟨⟨R.ρ ∘ p, R.cont.comp hp, fun t ↦ R.mem _, by rw [Function.comp_apply, u, map_one],
    congrArg R.ρ v, fun B t ↦ (L B t : ℂ) * Complex.I,
    fun B ↦ (Complex.continuous_ofReal.comp (hl B)).mul continuous_const,
    fun B ↦ by rw [h₀]; simp, fun B ↦ by rw [h₁]; simp, fun B t ↦ ?_⟩⟩
  exact congrArg Subtype.val (he B t)

theorem logarithm {c : H} (h : NoWinding c) :
    ∃ X ∈ R.group.alg, exp X = R.ρ c ∧ ∀ B : Block R.group, B.tr X = 0 :=
  (R.tracePath h).some.logarithm

theorem lift {A : Type} [TopologicalSpace A] {f : A → Mat ι}
    (hf : Continuous f) (hm : ∀ x, f x ∈ R.group) :
    ∃ g : A → H, Continuous g ∧ ∀ x, R.ρ (g x) = f x := by
  choose g hg using (show ∀ x, ∃ y, R.ρ y = f x from hm)
  refine ⟨g, (R.cont.isClosedEmbedding R.inj).isEmbedding.continuous_iff.mpr ?_, hg⟩
  exact hf.congr fun x ↦ (hg x).symm

end Model

end TopologyByExample.MaltsevCompact.Lie
