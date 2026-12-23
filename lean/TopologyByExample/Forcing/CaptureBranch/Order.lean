/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.Regions

/-!
# The forcing of nonempty tree regions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ k l a b n B C D E X Y U R S T p q r : ZFSet.{u}}

/-- Order by inclusion. -/
def inclusion (A : ZFSet.{u}) := ZFSet.pairSep (fun x y ↦ x ⊆ y) A A

/-- Membership in the inclusion relation. -/
theorem mem_inclusion : ZFSet.pair p q ∈ inclusion X ↔ p ∈ X ∧ q ∈ X ∧ p ⊆ q :=
  Filling.pair_mem_pairSep

/-- Inclusion is an internal relation. -/
theorem inclusion_mem (hx : X ∈ V) : inclusion X ∈ V :=
  pairSep_mem (by zfdef) hx hx

variable (L : Levels V Ω π)
include L

/-- The full tree is a region. -/
theorem top_mem : nodes Ω ∈ regions V Ω π := by
  refine (mem_regions L.indices).mpr ⟨nodes_mem L.indices, fun _ h ↦ h, _, L.zero,
    ⟨_, ZFSet.omega_zero, node_iff.mpr ⟨L.zero, ZFSet.omega_zero⟩⟩, ?_⟩
  intro β hβ l hl
  exact iff_of_true (node_iff.mpr ⟨hβ, hl⟩) ⟨ZFSet.empty_subset _, node_iff.mpr
    ⟨L.zero, L.letter hβ L.zero (ZFSet.empty_subset _) hl⟩⟩

/-- The forcing of regions of the tree. -/
def order : ForcingPoset V where
  P := regions V Ω π
  le := inclusion (regions V Ω π)
  one := nodes Ω
  P_mem := regions_mem L.indices L.mem
  le_mem := inclusion_mem (regions_mem L.indices L.mem)
  one_mem := nodes_mem L.indices
  one_mem_P := top_mem L
  le_subset := by
    intro z hz
    obtain ⟨p, hp, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl _ hp := mem_inclusion.mpr ⟨hp, hp, fun _ h ↦ h⟩
  le_trans := by
    intro p q r hpq hqr
    obtain ⟨hp, -, h⟩ := mem_inclusion.mp hpq
    obtain ⟨-, hr, h'⟩ := mem_inclusion.mp hqr
    exact mem_inclusion.mpr ⟨hp, hr, fun _ hx ↦ h' (h hx)⟩
  le_one _ hp := mem_inclusion.mpr ⟨hp, top_mem L, ((mem_regions L.indices).mp hp).2.1⟩

/-- Membership in the region forcing. -/
theorem mem_order : R ∈ (order L).P ↔ R ∈ V ∧ R ⊆ nodes Ω ∧ Region Ω π R :=
  mem_regions L.indices

/-- Inclusion is the forcing order. -/
theorem le_order : (order L).Le p q ↔ p ∈ (order L).P ∧ q ∈ (order L).P ∧ p ⊆ q :=
  mem_inclusion

/-- A section describes its entire region. -/
theorem expand (hr : R ∈ (order L).P) (ha : α ∈ Ω) (hf : From Ω π R α) :
    above Ω π α (sectionAt R α) = R := by
  apply ZFSet.ext
  intro z
  constructor
  · intro hz
    obtain ⟨β, hβ, l, hl, rfl, hab, hh⟩ := ZFSet.mem_pairSep.mp hz
    exact (hf _ hβ _ hl).mpr ⟨hab, (mem_section.mp hh).2⟩
  intro hz
  obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp (((mem_order L).mp hr).2.1 hz)
  obtain ⟨hab, hh⟩ := (hf _ hβ _ hl).mp hz
  exact mem_above.mpr ⟨hβ, hl, hab, mem_section.mpr ⟨L.letter hβ ha hab hl, hh⟩⟩

/-- A set of numbers generates a region if it contains a number. -/
theorem generated (ha : α ∈ Ω) (hb : B ∈ V) (hk : k ∈ ZFSet.omega) (h : k ∈ B) :
    above Ω π α B ∈ (order L).P := by
  have hh : ZFSet.pair α k ∈ above Ω π α B :=
    mem_above.mpr ⟨ha, hk, fun _ h ↦ h, by rwa [L.refl _ ha _ hk]⟩
  refine (mem_order L).mpr ⟨above_mem L.indices L.mem (trans L.indices ha) hb, ?_,
    _, ha, ⟨_, hk, hh⟩, ?_⟩
  · intro z hz
    obtain ⟨β, hβ, l, hl, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact node_iff.mpr ⟨hβ, hl⟩
  intro β hβ l hl
  rw [mem_above, mem_above]
  constructor
  · rintro ⟨-, -, hab, h⟩
    have ha' := L.letter hβ ha hab hl
    exact ⟨hab, ha, ha', fun _ h ↦ h, by rwa [L.refl _ ha _ ha']⟩
  rintro ⟨hab, _, ha', -, h⟩
  exact ⟨hβ, hl, hab, by rwa [L.refl _ ha _ ha'] at h⟩

/-- A single node generates a region. -/
theorem mem_cones (ha : α ∈ Ω) (hk : k ∈ ZFSet.omega) :
    cone Ω π α k ∈ (order L).P :=
  generated L ha (singleton_mem (trans omega_mem hk)) hk (ZFSet.mem_singleton.mpr rfl)

/-- A cone contains its root. -/
theorem root (ha : α ∈ Ω) (hk : k ∈ ZFSet.omega) : ZFSet.pair α k ∈ cone Ω π α k :=
  mem_cone.mpr ⟨ha, hk, fun _ h ↦ h, L.refl _ ha _ hk⟩

/-- At every sufficiently high level, membership is determined by projecting
down to this level. -/
theorem later (ha : α ∈ Ω) (hf : From Ω π R α) (hb : β ∈ Ω) (hab : α ⊆ β)
    (hg : γ ∈ Ω) (hbg : β ⊆ γ) (hl : l ∈ ZFSet.omega) :
    ZFSet.pair γ l ∈ R ↔ ZFSet.pair β (down π γ β l) ∈ R := by
  rw [hf _ hg _ hl, hf _ hb _ (L.letter hg hb hbg hl), L.comp _ hg _ hb _ ha hab hbg _ hl,
    and_iff_right hab, and_iff_right (show α ⊆ γ from fun _ h ↦ hbg (hab h))]

/-- A region contains the whole cone of each of its nodes. -/
theorem cone_sub (hr : R ∈ (order L).P) (hn : ZFSet.pair β k ∈ R) :
    cone Ω π β k ⊆ R := by
  obtain ⟨-, hs, α, ha, -, hf⟩ := (mem_order L).mp hr
  obtain ⟨hb, hk⟩ := node_iff.mp (hs hn)
  have hab := ((hf _ hb _ hk).mp hn).1
  intro z hz
  obtain ⟨γ, hg, l, hl, rfl, hbg, h⟩ := ZFSet.mem_pairSep.mp hz
  rw [later L ha hf hb hab hg hbg hl, ZFSet.mem_singleton.mp h]
  exact hn

/-- Cones are dense. -/
theorem exists_cone (hr : R ∈ (order L).P) :
    ∃ α ∈ Ω, ∃ k ∈ ZFSet.omega, (order L).Le (cone Ω π α k) R := by
  obtain ⟨-, -, α, ha, ⟨k, hk, h⟩, -⟩ := (mem_order L).mp hr
  exact ⟨_, ha, _, hk, (le_order L).mpr ⟨mem_cones L ha hk, hr, cone_sub L hr h⟩⟩


end TopologyByExample.Forcing.CaptureBranch
