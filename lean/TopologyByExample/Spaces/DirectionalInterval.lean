/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.UnitInterval

/-!
# An interval with one-sided and ordinary points

Each coordinate has left and right points as in the double arrow,
together with an ordinary point approached from both sides. We define
the topology on the full line first. The unit interval takes just the
two inward points at its ends.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

/-- Three kinds of points over each coordinate. -/
inductive Point
  /-- Approached only from the left. -/
  | left : ℝ → Point
  /-- Approached from either side. -/
  | ordinary : ℝ → Point
  /-- Approached only from the right. -/
  | right : ℝ → Point

open Point

/-- The real coordinate. -/
def coord : Point → ℝ
  | left x | ordinary x | right x => x

/-- The directions from which nearby coordinates may approach the given point. -/
def approach : Point → Set ℝ
  | left x => Iio x
  | ordinary x => {x}ᶜ
  | right x => Ioi x

/-- The open set containing the point and all coordinates on admissible sides. -/
def sector (p : Point) := insert p (coord ⁻¹' approach p)

/-- Each point is in its own sector. -/
theorem mem_sector (p : Point) : p ∈ sector p := Or.inl rfl

/-- The approach directions exclude the central coordinate. -/
theorem coord_notMem_approach (p : Point) : coord p ∉ approach p := by
  cases p <;> simp [coord, approach]

/-- The directions of approach form an open subset of the real line. -/
theorem isOpen_approach (p : Point) : IsOpen (approach p) := by
  cases p
  · exact isOpen_Iio
  · exact isOpen_compl_singleton
  exact isOpen_Ioi

instance : TopologicalSpace Point where
  IsOpen S := ∀ p ∈ S, ∃ V ∈ 𝓝 (coord p), coord ⁻¹' V ∩ sector p ⊆ S
  isOpen_univ p _ := ⟨univ, univ_mem, subset_univ _⟩
  isOpen_inter S T hs ht p h := by
    obtain ⟨V, hv, hvs⟩ := hs p h.1
    obtain ⟨W, hw, hwt⟩ := ht p h.2
    exact ⟨V ∩ W, inter_mem hv hw,
      fun _ hx ↦ ⟨hvs ⟨hx.1.1, hx.2⟩, hwt ⟨hx.1.2, hx.2⟩⟩⟩
  isOpen_sUnion F hf p h := by
    obtain ⟨U, hu, hp⟩ := h
    obtain ⟨V, hv, hs⟩ := hf _ hu p hp
    exact ⟨V, hv, hs.trans (subset_sUnion_of_mem hu)⟩

/-- The open-set test in terms of real neighbourhoods. -/
theorem isOpen_iff {S : Set Point} :
    IsOpen S ↔ ∀ p ∈ S, ∃ V ∈ 𝓝 (coord p), coord ⁻¹' V ∩ sector p ⊆ S := Iff.rfl

/-- The coordinate projection is continuous. -/
theorem continuous_coord : Continuous coord := by
  apply continuous_def.mpr
  intro V hv
  exact isOpen_iff.mpr fun _ h ↦ ⟨V, hv.mem_nhds h, inter_subset_left⟩

/-- Each sector is open, including at its distinguished point. -/
theorem isOpen_sector (p : Point) : IsOpen (sector p) := by
  apply isOpen_iff.mpr
  rintro q (rfl | h)
  · exact ⟨univ, univ_mem, inter_subset_right⟩
  exact ⟨_, (isOpen_approach p).mem_nhds h, fun _ hx ↦ Or.inr hx.1⟩

/-- The neighbourhood filter is the real one pulled back and restricted to the sector. -/
theorem nhds_point (p : Point) :
    𝓝 p = comap coord (𝓝 (coord p)) ⊓ 𝓟 (sector p) := by
  refine le_antisymm (le_inf (map_le_iff_le_comap.mp (continuous_coord.tendsto _))
    (le_principal_iff.mpr ((isOpen_sector p).mem_nhds (mem_sector p)))) ?_
  intro U hu
  obtain ⟨W, hw, ho, hp⟩ := mem_nhds_iff.mp hu
  obtain ⟨V, hv, hs⟩ := isOpen_iff.mp ho p hp
  exact mem_of_superset (inter_mem_inf (preimage_mem_comap hv)
    (mem_principal_self _)) (hs.trans hw)

/-- Convergence requires real convergence and eventual membership in the target sector. -/
theorem tendsto_point {α : Type*} {l : Filter α} {u : α → Point} {p : Point} :
    Tendsto u l (𝓝 p) ↔ Tendsto (coord ∘ u) l (𝓝 (coord p)) ∧
      ∀ᶠ i in l, u i ∈ sector p := by
  rw [nhds_point, tendsto_inf, tendsto_comap_iff, tendsto_principal]

instance : FirstCountableTopology Point where
  nhds_generated_countable p := by rw [nhds_point]; infer_instance

instance : T1Space Point where
  t1 p := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff.mpr
    intro q hq
    by_cases he : coord q = coord p
    · refine ⟨univ, univ_mem, ?_⟩
      rintro x ⟨_, hx⟩ rfl
      exact hx.elim (fun e ↦ hq e.symm)
        (fun h ↦ coord_notMem_approach q (he.symm ▸ (show coord x ∈ approach q from h)))
    exact ⟨{coord p}ᶜ, isOpen_compl_singleton.mem_nhds he, fun x hx e ↦
      hx.1 (congrArg coord (show x = p from e))⟩

/-- The ordinary line is embedded with its usual topology. -/
theorem embedding_ordinary : IsEmbedding ordinary := by
  apply Function.LeftInverse.isEmbedding (f := coord) (fun _ ↦ rfl) continuous_coord
  apply continuous_iff_continuousAt.mpr
  intro x
  refine tendsto_point.mpr ⟨tendsto_id, Eventually.of_forall fun z ↦ ?_⟩
  by_cases e : z = x
  · subst z
    exact mem_sector _
  exact Or.inr e

/-- The interval with all labels in the interior and just the two inward labels at the ends. -/
def segment (a b : ℝ) : Set Point :=
  {p | coord p ∈ Ioo a b ∨ p = right a ∨ p = left b}

/-- The directional unit interval. -/
abbrev Space := ↥(segment 0 1)

end TopologyByExample.DirectionalInterval
