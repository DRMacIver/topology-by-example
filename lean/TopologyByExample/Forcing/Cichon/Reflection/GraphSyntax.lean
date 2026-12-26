/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Syntax
public import TopologyByExample.Forcing.Cichon.Families.Covers

/-!
# First-order definitions of relational minima

It suffices to give a formula for the relation on graphs of internal
Baire reals. Existence of a covering family amounts to existence of a
set of such graphs admitting an internal injection into the proposed
index set. The same parameter used to interpret the relation suffices
to define its exact minimum, its dual and inclusion of its sections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet

/-- A formula for a relation on internal Baire reals. The graph predicate has
one optional chart parameter, whose interpretation is prescribed by A. -/
structure Reifies (r : Set ZFSet.{u} → (ℕ → ℕ) → (ℕ → ℕ) → Prop)
    (A : ZFSet.{u} → Prop := fun _ => True) : Prop where
  /-- Test the formula only on graphs and charts of the specified kind. -/
  graph : ∃ R : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
    (∀ c f g : ℕ, Expresses (fun N ρ => R N (ρ c) (ρ f) (ρ g))) ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N], ∀ c ∈ N, A c →
      ∀ f ∈ omegaFunsIn N, ∀ g ∈ omegaFunsIn N, ∀ x y,
        ReadsReal f x → ReadsReal g y → (R N c f g ↔ r N x y)

namespace Expresses

variable {H : (ℕ → ZFSet.{u}) → Prop}

/-- Internal graphs of Baire reals are recognized without naming ω. -/
theorem baire (i : ℕ) :
    Expresses (fun _ ρ => IsFunc omega omega (ρ i)) H := by
  have h : PureFormula (fun N (ρ : ℕ → ZFSet.{u}) =>
      ∃ w ∈ N, w = omega ∧ IsFunc w w (ρ i)) :=
    ((PureDelta0.isOmega 0).and (PureDelta0.isFunc 0 0 (i + 1))).toPureFormula.ex
  refine (of_pure (H := H) h).of_iff fun N _ ρ _ _ => ⟨?_, ?_⟩
  · rintro ⟨_, _, rfl, hf⟩
    exact hf
  · exact fun hf => ⟨_, TransitiveModel.omega_mem, rfl, hf⟩

theorem cardinal (i : ℕ) : Expresses (fun N ρ => IsCardinalIn N (ρ i)) H :=
  of_pure ((PureDelta0.isOrdinal i).toPureFormula.and
    (PureFormula.ball i (PureFormula.hasInjectionIn (i + 1) 0).not))

end Expresses

namespace Reifies

variable {r : Set ZFSet.{u} → (ℕ → ℕ) → (ℕ → ℕ) → Prop} {A : ZFSet.{u} → Prop}

theorem weaken {D : ZFSet.{u} → Prop} (h : Reifies r A) (k : ∀ c, D c → A c) : Reifies r D := by
  obtain ⟨R, hp, he⟩ := h
  exact ⟨R, hp, fun N _ c hc hd => he N c hc (k c hd)⟩

theorem neg (h : Reifies r A) : Reifies (fun N x y => ¬r N x y) A := by
  obtain ⟨R, hp, he⟩ := h
  exact ⟨fun N c f g => ¬R N c f g, fun c f g => (hp c f g).not,
    fun N _ c hc ha f hf g hg x y hx hy => not_congr (he N c hc ha f hf g hg x y hx hy)⟩

theorem swap (h : Reifies r A) : Reifies (fun N x y => r N y x) A := by
  obtain ⟨R, hp, he⟩ := h
  exact ⟨fun N c f g => R N c g f, fun c f g => hp c g f,
    fun N _ c hc ha f hf g hg x y hx hy => he N c hc ha g hg f hf y x hy hx⟩

theorem dual (h : Reifies r A) : Reifies (fun N x y => ¬ r N y x) A :=
  h.swap.neg

theorem inclusion (h : Reifies r A) :
    Reifies (fun N x z => ∀ y, Inside N y → r N x y → r N z y) A := by
  obtain ⟨R, hp, he⟩ := h
  refine ⟨fun N c f g =>
    ∀ t ∈ N, IsFunc omega omega t → R N c f t → R N c g t, ?_, ?_⟩
  · exact fun c f g => Expresses.all (H := fun _ => True) ((Expresses.baire 0).imp
      ((hp (c + 1) (f + 1) 0).imp (hp (c + 1) (g + 1) 0)))
  intro N _ c hc ha f hf g hg x z hx hz
  constructor
  · intro hr y hy hxy
    obtain ⟨t, ht, hr'⟩ := inside_iff.mp hy
    obtain ⟨htN, htF⟩ := mem_omegaFunsIn.mp ht
    exact (he N c hc ha g hg t ht z y hz hr').mp (hr t htN htF
      ((he N c hc ha f hf t ht x y hx hr').mpr hxy))
  · intro hr t htN htF hft
    have ht := mem_omegaFunsIn.mpr ⟨htN, htF⟩
    obtain ⟨y, hy, hr'⟩ := readsReal_inside ht
    exact (he N c hc ha g hg t ht z y hz hr').mpr (hr y hy
      ((he N c hc ha f hf t ht x y hx hr').mp hft))

/-- A formula for an internal cover with prescribed bound. -/
theorem covers (h : Reifies r A) (c k : ℕ) :
    Expresses (fun N ρ => CoversIn N (r N) (ρ k)) (fun ρ => A (ρ c)) := by
  obtain ⟨R, hp, he⟩ := h
  have ht : Expresses (fun N ρ => ∃ d ∈ N, HasInjectionIn N d (ρ k) ∧
      (∀ g ∈ d, IsFunc omega omega g) ∧
      ∀ f ∈ N, IsFunc omega omega f → ∃ g ∈ d, R N (ρ c) f g) :=
    Expresses.ex (H := fun _ => True)
      ((Expresses.of_pure (PureFormula.hasInjectionIn 0 (k + 1))).and
      ((Expresses.ball (H := fun _ => True) 0 (Expresses.baire 0)).and
        (Expresses.all (H := fun _ => True) ((Expresses.baire 0).imp
          (Expresses.bex (H := fun _ => True) 1 (hp (c + 3) 1 0))))))
  refine (ht.weaken (H' := fun ρ => A (ρ c)) fun _ _ => trivial).of_iff fun N _ ρ hρ ha => ?_
  rw [covers_graph_iff (hρ k) (he N (ρ c) (hρ c) ha)]
  refine exists_congr fun d => and_congr_right fun hd => and_congr_right fun _ =>
    and_congr ?_ ?_
  · exact ⟨fun h _ hg => mem_omegaFunsIn.mpr ⟨TransitiveModel.trans hd hg, h _ hg⟩,
      fun h g hg => (mem_omegaFunsIn.mp (h hg)).2⟩
  · exact ⟨fun h f hf => h f (mem_omegaFunsIn.mp hf).1 (mem_omegaFunsIn.mp hf).2,
      fun h f hf hu => h f (mem_omegaFunsIn.mpr ⟨hf, hu⟩)⟩

/-- The cardinal is least precisely when there is a cover at that size and
there are no covers indexed by any smaller ordinal. -/
theorem minimum (h : Reifies r A) (c k : ℕ) :
    Expresses (fun N ρ => MinimumIn N (r N) (ρ k)) (fun ρ => A (ρ c)) := by
  have he := (Expresses.cardinal k).and ((h.covers c k).and
    (Expresses.ball (H := fun ρ => A (ρ c)) k (h.covers (c + 1) 0).not))
  exact he.of_iff fun _ _ _ hρ _ => (and_iff_right (hρ k)).symm

end Reifies

end TopologyByExample.Forcing.Reflection
