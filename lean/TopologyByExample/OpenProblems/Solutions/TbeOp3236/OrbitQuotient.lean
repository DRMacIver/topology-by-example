/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3236.MetricBase
public import TopologyByExample.OpenProblems.Solutions.TbeOp3236.Stabilizer
public import Mathlib.Topology.Maps.OpenQuotient

/-!
# Quotients by compact groups preserving a subset on the right

The orbit space of a compact set under right translation by a compact subgroup that maps it into
itself is compact Hausdorff, and the orbit map is open.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

variable {G : Type} [Group G] {K : Set G}

/-- Equality modulo right multiplication by a subgroup, restricted to a subset. -/
@[expose] def rightRelation (K : Set G) (N : Subgroup G) : Setoid K where
  r x y := ∃ h ∈ N, (x : G) * h = (y : G)
  iseqv := {
    refl := fun x => ⟨1, N.one_mem, mul_one _⟩
    symm := by
      rintro x y ⟨g, hg, he⟩
      exact ⟨g⁻¹, N.inv_mem hg, by rw [← he, mul_inv_cancel_right]⟩
    trans := by
      rintro x y z ⟨g, hg, he⟩ ⟨h, hh, he'⟩
      exact ⟨g*h, N.mul_mem hg hh, by rwa [← mul_assoc, he]⟩ }

/-- The space of right cosets of a subgroup meeting the specified set. -/
abbrev OrbitSpace (K : Set G) (N : Subgroup G) := Quotient (rightRelation K N)

/-- The projection to the space of right cosets meeting the set. -/
@[expose] def orbitMap (N : Subgroup G) : K → OrbitSpace K N := Quotient.mk _

/-- Two elements have the same image precisely when they differ by a subgroup element. -/
theorem orbitMap_eq (N : Subgroup G) (x y : K) :
    orbitMap N x = orbitMap N y ↔ ∃ h ∈ N, (x : G) * h = (y : G) := Quotient.eq

variable [TopologicalSpace G] [ContinuousMul G]

/-- Restrictions of translations to an invariant subset are homeomorphisms. -/
@[expose] def rightTranslate (N : Subgroup G) (hN : ∀ h ∈ N, ∀ k ∈ K, k * h ∈ K) (g : N) :
    K ≃ₜ K where
  toFun x := ⟨x.val * g.val, hN _ g.property _ x.property⟩
  invFun y := ⟨y.val * g.val⁻¹, hN _ (N.inv_mem g.property) _ y.property⟩
  left_inv _ :=  Subtype.ext (mul_inv_cancel_right _ _)
  right_inv _ :=  Subtype.ext (inv_mul_cancel_right _ _)
  continuous_toFun := (continuous_subtypeVal.mul continuous_const).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.mul continuous_const).subtype_mk _

/-- The orbit projection from an invariant subset is open, continuous and surjective. -/
theorem orbitMap_openQuotient (N : Subgroup G) (hN : ∀ h ∈ N, ∀ k ∈ K, k * h ∈ K) :
    IsOpenQuotientMap (orbitMap (K := K) N) := by
  have hq : IsQuotientMap (orbitMap (K := K) N) := isQuotientMap_quotient_mk'
  apply IsOpenQuotientMap.of_isOpenMap_isQuotientMap _ hq
  intro V hV
  apply hq.isOpen_preimage.mp
  have eq : orbitMap N ⁻¹' (orbitMap N '' V) = ⋃ g : N, (rightTranslate N hN g) '' V := by
    ext x
    constructor
    · rintro ⟨y, hy, he⟩
      obtain ⟨g, hg, hyx⟩ := (orbitMap_eq N y x).mp he
      exact mem_iUnion.mpr ⟨⟨g, hg⟩, y, hy, Subtype.ext hyx⟩
    · intro h
      obtain ⟨g, y, hy, rfl⟩ := mem_iUnion.mp h
      exact ⟨y, hy, (orbitMap_eq N _ _).mpr ⟨g.val, g.property, rfl⟩⟩
  rw [eq]
  exact isOpen_iUnion fun g => (rightTranslate N hN g).isOpenMap V hV

/-- A compact group acting on a compact Hausdorff subset has Hausdorff orbit space. -/
theorem orbitSpace_t2 [T2Space G] (hK : IsCompact K) (N : Subgroup G)
    (hc : IsCompact (N : Set G)) (hN : ∀ h ∈ N, ∀ k ∈ K, k * h ∈ K) :
    T2Space (OrbitSpace K N) := by
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let _ : CompactSpace N := isCompact_iff_compactSpace.mp hc
  let F : K × N → K × K := fun p => (p.1, rightTranslate N hN p.2 p.1)
  have hF : Continuous F := continuous_fst.prodMk
    (((continuous_subtypeVal.comp continuous_fst).mul
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _)
  apply (t2Space_iff_of_isOpenQuotientMap (orbitMap_openQuotient N hN)).mpr
  convert (isCompact_range hF).isClosed using 1
  ext ⟨x,y⟩
  change orbitMap N x = orbitMap N y ↔ _
  rw [orbitMap_eq]
  constructor
  · rintro ⟨h, hh, he⟩
    exact ⟨(x, ⟨h,hh⟩), Prod.ext rfl (Subtype.ext he)⟩
  · rintro ⟨⟨z,h⟩, he⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    exact ⟨h.val, h.property, rfl⟩

/-- The right stabilizer of a compact Gδ in a Hausdorff paratopological group has metrizable
orbit space on the given set. -/
theorem stabilizer_orbit_metrizable [T2Space G] (hK : IsCompact K) (hg : IsGδ K)
    (H : Subgroup G) (hc : IsCompact (H : Set G))
    (hH : ∀ h : G, h ∈ H ↔ ∀ k ∈ K, k * h ∈ K) : MetrizableSpace (OrbitSpace K H) := by
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let _ := orbitSpace_t2 hK H hc fun h => (hH h).mp
  have hq := orbitMap_openQuotient H fun h => (hH h).mp
  exact metrizable_orbit_base hK hg H hc hH _ hq.isOpenMap hq.surjective (orbitMap_eq H)

end TopologyByExample.OpenProblems.Solutions.TbeOp3236
