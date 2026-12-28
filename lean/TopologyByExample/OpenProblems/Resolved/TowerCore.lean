/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.TowerCauchy
public import Mathlib.Topology.UniformSpace.Basic

/-!
# The compact uniform space of a Cauchy tower

Give the tower hull a coarser uniformity. A pair of ultrafilters (p,q)
is close at scale W if x⁻¹y belongs to W for p-almost every x and then
q-almost every y, where W ranges over neighbourhoods of the compact
subgroup. The Cauchy condition lets us reverse the order of these two
quantifiers at the expense of enlarging W. It also makes the identity
from the original compact hull continuous.

We do not need to take a Hausdorff quotient or a completion.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public section

open Set Filter Topology
attribute [local instance] Ultrafilter.mul Ultrafilter.semigroup

namespace TopologyByExample.OpenProblems.Resolved.TightCosets

variable {G : Type} [Group G] [TopologicalSpace G]

/-- A compact subgroup and a tower of left Cauchy ultrafilters. -/
structure Frame (G : Type) [Group G] [TopologicalSpace G] where
  /-- The subgroup defining the coset space. -/
  H : Subgroup G
  compact : IsCompact (H : Set G)
  /-- The chosen tower of identity neighbourhoods. -/
  T : Tower G
  small : T.Small

namespace Frame

variable (A : Frame G)

/-- Use a separate type to carry the coarser uniformity. -/
structure Point where
  /-- An ultrafilter containing every level of the tower. -/
  p : Ultrafilter G
  captured : p ∈ A.T.hull

variable {A}

/-- The ultrafilter of left differences. -/
def delta (a b : A.Point) : Ultrafilter G := (a.p.map Inv.inv) * b.p

theorem event {a b : A.Point} {W : Set G} :
    W ∈ delta a b ↔ ∀ᶠ x in a.p, ∀ᶠ y in b.p, x⁻¹ * y ∈ W :=
  Iff.rfl

private theorem piece (a : A.Point) {W : Set G} (hw : W ∈ 𝓝ˢ (A.H : Set G)) :
    ∃ D ∈ a.p, ∀ x ∈ D, ∀ y ∈ D, x⁻¹ * y ∈ W :=
  A.small a.p a.captured W (mem_nhdsSet_iff_forall.mp hw 1 A.H.one_mem)

theorem diagonal (a : A.Point) {W : Set G} (hw : W ∈ 𝓝ˢ (A.H : Set G)) :
    W ∈ delta a a := by
  obtain ⟨D, hd, h⟩ := piece a hw
  rw [event]
  filter_upwards [hd] with x hx
  filter_upwards [hd] with y hy
  exact h x hx y hy

theorem reverse [IsTopologicalGroup G] (A : Frame G) {W : Set G}
    (hw : W ∈ 𝓝ˢ (A.H : Set G)) :
    ∃ V ∈ 𝓝ˢ (A.H : Set G), ∀ a b : A.Point, V ∈ delta a b → W ∈ delta b a := by
  obtain ⟨U, hu, -, hm⟩ := shrink A.compact hw
  obtain ⟨V, hv, hi, hn⟩ := shrink A.compact hu
  refine ⟨V, hv, fun a b hab ↦ ?_⟩
  obtain ⟨D, hd, hD⟩ := piece a hv
  obtain ⟨S, hs, hS⟩ := piece b hu
  obtain ⟨x₀, hx₀, hx⟩ := ((show ∀ᶠ x in a.p, x ∈ D from hd).and (event.mp hab)).exists
  obtain ⟨y₀, hy₀, hy⟩ := ((show ∀ᶠ y in b.p, y ∈ S from hs).and hx).exists
  rw [event]
  filter_upwards [hs] with y hy'
  filter_upwards [hd] with x hx'
  simpa [mul_assoc] using hm _ (hS y hy' y₀ hy₀)
    _ (hn _ (hi _ hy) _ (hD x₀ hx₀ x hx'))

theorem chain {U W : Set G} (hm : ∀ a ∈ U, ∀ b ∈ U, a * b ∈ W)
    {a b c : A.Point} (hab : U ∈ delta a b) (hbc : U ∈ delta b c) : W ∈ delta a c := by
  rw [event]
  filter_upwards [event.mp hab] with x hx
  obtain ⟨y, hy, h⟩ := (hx.and (event.mp hbc)).exists
  filter_upwards [h] with z hz
  simpa [mul_assoc] using hm _ hy _ hz

variable (A)

/-- Entourages indexed by neighbourhoods of H. -/
def rel (W : Set G) : Set (A.Point × A.Point) :=
  {z | W ∈ delta z.1 z.2}

theorem mono : Monotone A.rel :=
  fun _ _ h z hz ↦ Filter.mem_of_superset (f := (delta z.1 z.2 : Filter G)) hz h

variable [IsTopologicalGroup G]

noncomputable instance instUniformSpace : UniformSpace A.Point := by
  refine UniformSpace.ofCore (UniformSpace.Core.mk' ((𝓝ˢ (A.H : Set G)).lift' A.rel)
    ?_ ?_ ?_)
  · intro r hr a
    obtain ⟨W, hw, h⟩ := (mem_lift'_sets A.mono).mp hr
    exact h (show (a, a) ∈ A.rel W from diagonal a hw)
  · intro r hr
    obtain ⟨W, hw, h⟩ := (mem_lift'_sets A.mono).mp hr
    obtain ⟨V, hv, hs⟩ := A.reverse hw
    refine (mem_lift'_sets A.mono).mpr ⟨V, hv, ?_⟩
    rintro ⟨a, b⟩ hab
    exact h (show (b, a) ∈ A.rel W from hs a b hab)
  intro r hr
  obtain ⟨W, hw, h⟩ := (mem_lift'_sets A.mono).mp hr
  obtain ⟨V, hv, -, hm⟩ := shrink A.compact hw
  refine ⟨A.rel V, mem_lift' hv, ?_⟩
  rintro ⟨a, c⟩ ⟨b, hab, hbc⟩
  exact h (show (a, c) ∈ A.rel W from chain (b := b) hm hab hbc)

variable {A}

theorem mem_nhds {a : A.Point} {S : Set A.Point} :
    S ∈ 𝓝 a ↔ ∃ W ∈ 𝓝ˢ (A.H : Set G), ∀ b : A.Point, W ∈ delta a b → b ∈ S := by
  rw [nhds_eq_comap_uniformity, mem_comap]
  change (∃ r ∈ (𝓝ˢ (A.H : Set G)).lift' A.rel, Prod.mk a ⁻¹' r ⊆ S) ↔ _
  constructor
  · rintro ⟨r, hr, h⟩
    obtain ⟨W, hw, hW⟩ := (mem_lift'_sets A.mono).mp hr
    exact ⟨W, hw, fun b hb ↦ h (hW (show (a, b) ∈ A.rel W from hb))⟩
  rintro ⟨W, hw, h⟩
  exact ⟨A.rel W, mem_lift' hw, fun b hb ↦ h b hb⟩

instance instCompactSpace (A : Frame G) : CompactSpace A.Point := by
  let : CompactSpace A.T.hull := isCompact_iff_compactSpace.mp A.T.closed.isCompact
  let g : A.T.hull → A.Point := fun p ↦ ⟨p.val, p.property⟩
  have hg : Continuous g := by
    refine continuous_iff_continuousAt.mpr fun p S hs ↦ ?_
    obtain ⟨W, hw, h⟩ := mem_nhds.mp hs
    obtain ⟨D, hd, hD⟩ := piece (g p) hw
    apply mem_of_superset (((ultrafilter_isOpen_basic D).preimage
      (continuous_subtypeVal (p := fun u ↦ u ∈ A.T.hull))).mem_nhds (x := p) hd)
    intro q hq
    apply h (g q)
    rw [event]
    filter_upwards [hd] with x hx
    filter_upwards [show D ∈ (g q).p from hq] with y hy
    exact hD x hx y hy
  exact Function.Surjective.compactSpace hg (fun a ↦ ⟨⟨a.p, a.captured⟩, rfl⟩)

end Frame

end TopologyByExample.OpenProblems.Resolved.TightCosets
