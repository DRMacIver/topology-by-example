/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Iwasawa
public import TopologyByExample.Theorems.HereditaryNss.Detection
public import TopologyByExample.Theorems.CompactCharacterArc

/-!
# One-parameter subgroups in centralizers

The centralizer maps onto the connected image. If its identity component
were killed, its kernel would be open, making the identity isolated in
the image. A detected one-parameter subgroup of the centralizer therefore
survives the representation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

open Matrix
open scoped ComplexOrder Matrix.Norms.L2Operator

variable {n : Type} [Fintype n] [DecidableEq n]

local notation "M" => Matrix n n ℂ
local notation "U" => unitaryGroup n ℂ

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [T2Space G] [CompactSpace G]

open CompactGroup

/-- A representation with connected image on a compact subgroup has
nontrivial restriction to its identity component unless it is trivial. -/
theorem nontrivial_on_component [ConnectedSpace G] (ρ : G →* U)
    (hc : Continuous ρ) {b : G} (hb : ρ b ≠ 1) (C : Subgroup G)
    (hC : IsClosed (C : Set G)) (hs : ∀ g, ∃ c : C, ρ c = ρ g) :
    ∃ c ∈ connectedComponent (1 : C), ρ c ≠ 1 := by
  have : CompactSpace C := isCompact_iff_compactSpace.mp hC.isCompact
  by_contra! hn
  let f := ρ.comp C.subtype
  have hf : Continuous f := hc.comp continuous_subtypeVal
  have ho := open_of_component
    (show UnitaryKernel f.ker from ⟨n, inferInstance, inferInstance, f, hf, rfl⟩)
    (fun _ hy ↦ hn _ hy)
  have hclosed := (ho.isClosed_compl.isCompact.image hf).isClosed
  have he : (ρ.ker : Set G)ᶜ = ρ ⁻¹' (f '' (f.ker : Set C)ᶜ) := by
    ext g
    constructor
    · intro hg
      obtain ⟨c, h⟩ := hs g
      exact ⟨c, fun he ↦ hg (h.symm.trans he), h⟩
    · rintro ⟨c, hc', he⟩ hg
      exact hc' (he.trans hg)
  have hopen : IsOpen (ρ.ker : Set G) :=
    isClosed_compl_iff.mp (he.symm ▸ hclosed.preimage hc)
  have ht : (ρ.ker : Set G) = univ :=
    IsClopen.eq_univ ⟨isClosed_eq hc continuous_const, hopen⟩ ⟨1, map_one ρ⟩
  exact hb (show b ∈ (ρ.ker : Set G) by rw [ht]; exact mem_univ b)

/-- A nontrivial unitary representation detects a one-parameter subgroup
commuting with its whole kernel. -/
theorem central_arc [ConnectedSpace G] (ρ : G →* U) (hc : Continuous ρ)
    {b : G} (hb : ρ b ≠ 1) : ∃ γ : ℝ → G, Continuous γ ∧
      (∀ s t, γ (s + t) = γ s * γ t) ∧ (∃ t, ρ (γ t) ≠ 1) ∧
      ∀ t y, ρ y = 1 → y * γ t = γ t * y := by
  let C := Subgroup.centralizer (ρ.ker : Set G)
  have hC : IsClosed (C : Set G) := Set.isClosed_centralizer _
  have : CompactSpace C := isCompact_iff_compactSpace.mp hC.isCompact
  have hs (g : G) : ∃ c : C, ρ c = ρ g := by
    obtain ⟨k, hk, he⟩ := centralizer_lift ρ.ker (isClosed_eq hc continuous_const) g
    refine ⟨⟨g * k, Subgroup.mem_centralizer_iff.mpr he⟩, ?_⟩
    change ρ (g * k) = ρ g
    rw [map_mul, MonoidHom.mem_ker.mp hk, mul_one]
  obtain ⟨c, hmem, he⟩ := nontrivial_on_component ρ hc hb C hC hs
  obtain ⟨γ, hγ, hm, hi⟩ := exists_detected_parameter (ρ.comp C.subtype)
    (hc.comp continuous_subtypeVal) hmem he
  refine ⟨fun t ↦ γ t, hγ.subtypeVal, fun s t ↦ congrArg Subtype.val (hm s t),
    ?_, fun t ↦ Subgroup.mem_centralizer_iff.mp (γ t).property⟩
  by_contra! ht
  exact zero_ne_one (hi (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one)
    ((ht 0).trans (ht 1).symm))

end TopologyByExample.HereditaryNss
