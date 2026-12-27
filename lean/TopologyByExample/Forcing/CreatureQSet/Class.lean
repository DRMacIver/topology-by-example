/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Covering.Sizes
public import TopologyByExample.Forcing.ProperPreservation.Localize
import Mathlib.Data.Set.Finite.Powerset

/-!
# Localization for a class of widths

An extension has the Laver property if all functions below a given bound are captured by slaloms
of each width tending to infinity. Forcings with finitely branching trees often have this property
only for bounds which grow slowly in comparison with the widths. So we consider a class of bounds,
closed under exponentiation, and a class of widths, closed under fourth roots.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PPointLimit PartitionForcing ProperPreservation

variable {M V W : Set ZFSet.{u}} [TransitiveModel M] {X F U : ZFSet.{u}}

/-- A class of widths, closed under fourth roots. -/
structure WidthClass (M : Set ZFSet.{u}) [TransitiveModel M] where
  /-- The function is a width. -/
  Wide : (ℕ → ℕ) → Prop
  root : ∀ {e : ℕ → ℕ} {γ : ZFSet.{u}}, Width M e γ → Grows e → (∀ n, 1 ≤ e n) → Wide e →
    ∃ r ρ, Width M r ρ ∧ Grows r ∧ (∀ n, 1 ≤ r n) ∧ Wide r ∧ ∀ n, r n ^ 4 ≤ e n

variable {𝒲 : WidthClass M} {𝓑 : (ℕ → ℕ) → Prop}

/-- The numbers of elements of the sections of `F` are bounded by a function in the class. -/
@[expose] def BoundedIn (𝓑 : (ℕ → ℕ) → Prop) (F : ZFSet.{u}) : Prop :=
  ∃ b, 𝓑 b ∧ ∀ n, (slice F n).encard ≤ b n

/-- Functions of `W` with values in the sections of a relation of `V` bounded in the class `𝓑` are
captured by slaloms of `V` of every width of `M` in the class `𝒲`. -/
@[expose] def LocalizesIn (𝒲 : WidthClass M) (𝓑 : (ℕ → ℕ) → Prop) (V W : Set ZFSet.{u}) : Prop :=
  ∀ (c : ℕ → ℕ) (γ : ZFSet.{u}), Width M c γ → Grows c → (∀ n, 1 ≤ c n) → 𝒲.Wide c →
    ∀ X ∈ M, ∀ F ∈ V, F ⊆ ZFSet.prod ZFSet.omega X → BoundedIn 𝓑 F →
      ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → f ⊆ F → ∃ S, Slim V X c S ∧ f ⊆ S

/-- The Laver property gives localization for all classes. -/
theorem _root_.TopologyByExample.Forcing.ProperPreservation.Localizes.localizesIn
    (h : Localizes M V W) (𝒲 : WidthClass M) (𝓑 : (ℕ → ℕ) → Prop) : LocalizesIn 𝒲 𝓑 V W := by
  intro c γ hc hg h1 _ X hX F hF hFX hFb f hf hfun hfF
  obtain ⟨b, -, hb⟩ := hFb
  exact h c γ hc hg h1 X hX F hF hFX (fun n ↦ Set.encard_ne_top_iff.mp
    (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hb n))) f hf hfun hfF

/-- A model localizes its own functions. -/
theorem LocalizesIn.refl : LocalizesIn 𝒲 𝓑 V V := Localizes.refl.localizesIn 𝒲 𝓑

/-- Localization for a class of bounds gives it for every smaller class. -/
theorem LocalizesIn.mono {𝓑' : (ℕ → ℕ) → Prop} (h : LocalizesIn 𝒲 𝓑 V W) (hb : ∀ b, 𝓑' b → 𝓑 b) :
    LocalizesIn 𝒲 𝓑' V W := fun c γ hc hg h1 hw X hX F hF hFX ⟨b, hb', hFb⟩ ↦
  h c γ hc hg h1 hw X hX F hF hFX ⟨b, hb b hb', hFb⟩

/-- Slaloms whose widths belong to the class, as a size system. -/
@[expose] def WidthClass.sizes (𝒲 : WidthClass M) : Covering.SizeSystem M := .ofWidths 𝒲.Wide 𝒲.root

/-- Localization says that functions with values in bounded sets are caught by slaloms of the
widths in the class. -/
theorem catches_boundedIn {𝓑 : (ℕ → ℕ) → Prop} :
    Covering.Catches 𝒲.sizes (BoundedIn 𝓑) V W ↔ LocalizesIn 𝒲 𝓑 V W :=
  Covering.catches_ofWidths

/-- The subsets of the sections of a relation bounded in the class form such a relation. -/
theorem boundedIn_subsections {𝓑 : (ℕ → ℕ) → Prop} (hpow : ∀ b, 𝓑 b → 𝓑 fun n ↦ 2 ^ b n)
    {F : ZFSet.{u}} (h : BoundedIn 𝓑 F) : BoundedIn 𝓑 (Covering.subsections M X F) := by
  obtain ⟨b, hb, hF⟩ := h
  refine ⟨_, hpow b hb, fun n ↦ ?_⟩
  obtain ⟨hi, hs⟩ := Covering.slice_subsections (M := M) (X := X) F n
  have hfin : (slice F n).Finite := Set.finite_of_encard_le_coe (hF n)
  have hle := hF n
  rw [← hfin.cast_ncard_eq] at hle
  rw [← hi.encard_image]
  refine (Set.encard_le_encard hs).trans ?_
  rw [← hfin.powerset.cast_ncard_eq, Set.ncard_powerset _ hfin]
  exact_mod_cast Nat.pow_le_pow_right (by decide) (Nat.cast_le.mp hle)

/-- A sequence of small sets below a bounded relation of `V` is covered by a slalom of `V`. -/
theorem LocalizesIn.cover [TransitiveModel V] [TransitiveModel W] (hMV : M ⊆ V) (hVW : V ⊆ W)
    (hs : LocalizesIn 𝒲 𝓑 V W) {d e : ℕ → ℕ} {δ ε : ZFSet.{u}} (hd : Width M d δ)
    (he : Width M e ε) (heg : Grows e) (he1 : ∀ n, 1 ≤ e n)
    (hpow : ∀ b, 𝓑 b → 𝓑 fun n ↦ 2 ^ b n) (hew : 𝒲.Wide e) (hX : X ∈ M) (hF : F ∈ V)
    (hFb : BoundedIn 𝓑 F) (hU : Slim W X d U) (hUF : U ⊆ F) :
    ∃ T, Slim V X (fun n ↦ d n * e n) T ∧ U ⊆ T := by
  obtain ⟨σ, hσ⟩ := hd.mul he
  obtain ⟨T, hT, h⟩ := (catches_boundedIn.mpr hs).cover hMV hVW ⟨e, he, heg, he1, hew⟩ hd.mem
    (fun n a b ha hb ↦ hσ.allows.mpr <| (Nat.mul_comm a b).trans_le <|
      Nat.mul_le_mul (hd.allows.mp hb) (he.allows.mp ha))
    hX hF (boundedIn_subsections hpow hFb) (hd.sized.mpr hU) hUF
  exact ⟨T, hσ.sized.mp hT, h⟩

end TopologyByExample.Forcing.CreatureQSet
