/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointStar
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Baire.Lemmas
import all TopologyByExample.Spaces.PointStar

/-!
# Neighbourhoods and category in a star of pointed copies

Pulling neighbourhoods back to their own spoke gives a local basis. Open sets
missing the hub have open traces in the branches, each of which embeds openly
in the star. This gives the Baire property without separation assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.PointStar

variable {X : Type*}

/-- Points are encoded by a triple consisting of a natural number and two points,
with one extra value for the hub. -/
theorem cardinality (h : #X ≤ 𝔠) : #(PointStar X) ≤ 𝔠 := by
  let f : Option ((ℕ × X) × X) → PointStar X
    | none => hub
    | some (i, x) => branch i x
  have hs : Function.Surjective f := by
    rintro (_ | ⟨i, x⟩)
    · exact ⟨none, rfl⟩
    · exact ⟨some (i, x), rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  simp only [mk_option, mk_prod, mk_nat, lift_aleph0, lift_uzero, lift_id]
  have hp := (mul_le_mul' aleph0_le_continuum h).trans_eq continuum_mul_self
  exact (add_le_add_left ((mul_le_mul' hp h).trans_eq continuum_mul_self) 1).trans_eq
    (by simpa using continuum_add_nat 1)

variable [TopologicalSpace X]

private theorem open_centre : IsOpen ({hub} : Set (PointStar X)) := by
  refine ⟨fun i ↦ ?_, fun _ _ ↦ rfl⟩
  simp [preimage]

/-- A countable basis at a branch point pulls back to a countable basis on its spoke. -/
theorem firstCountable [FirstCountableTopology X] : FirstCountableTopology (PointStar X) := by
  constructor
  rintro (_ | ⟨i, x⟩)
  · rw [(isOpen_singleton_iff_nhds_eq_pure _).mp open_centre]
    infer_instance
  obtain ⟨s, hs⟩ := (𝓝 x).exists_antitone_basis
  have h : (𝓝 (branch i x)).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ spoke i ∩ (retract i ⁻¹' s n)) := by
    apply hasBasis_iff.mpr
    intro W
    constructor
    · intro hW
      obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hW
      obtain ⟨n, _, hn⟩ := hs.toHasBasis.mem_iff.mp ((ho.1 i).mem_nhds hm)
      refine ⟨n, trivial, fun z hz ↦ hv ?_⟩
      have hz' := hn hz.2
      rcases hz.1 with rfl | ⟨y, rfl⟩
      · exact ho.2 i hz'
      · change branch i (project i (branch i y)) ∈ V at hz'
        rwa [project_self] at hz'
    · rintro ⟨n, _, hn⟩
      apply mem_of_superset _ hn
      refine inter_mem ((open_spoke i).mem_nhds ((mem_spoke i i x).mpr rfl)) ?_
      apply (retract i).continuous.continuousAt.preimage_mem_nhds
      change s n ∈ 𝓝 (project i (branch i x))
      rw [project_self]
      exact hs.mem n
  exact h.isCountablyGenerated

/-- Compact branches give compact open spokes. The singleton hub handles the empty input. -/
theorem weaklyLocallyCompact [CompactSpace X] : WeaklyLocallyCompactSpace (PointStar X) := by
  constructor
  rintro (_ | ⟨i, x⟩)
  · exact ⟨_, isCompact_singleton, open_centre.mem_nhds rfl⟩
  · exact ⟨spoke i, (isCompact_range (inc i).continuous).insert hub,
      (open_spoke i).mem_nhds ((mem_spoke i i x).mpr rfl)⟩

private theorem open_unmarked (i : ℕ × X) {V : Set X} (ho : IsOpen V) (hn : i.2 ∉ V) :
    IsOpen (branch i '' V) := by
  refine ⟨fun j ↦ ?_, fun j hj ↦ ?_⟩
  · by_cases h : i = j
    · subst j
      simpa [preimage] using ho
    · simp [preimage, h]
  · obtain ⟨y, hy, he⟩ := hj
    cases he
    exact (hn hy).elim

/-- A nonempty open set meets the hub or contains a nonempty open part of a branch
which is Baire and open in the star. -/
theorem baire [BaireSpace X] : BaireSpace (PointStar X) := by
  constructor
  intro U hu hd
  apply dense_iff_inter_open.mpr
  intro V hv hV
  by_cases hh : hub ∈ V
  · refine ⟨hub, hh, mem_iInter.mpr fun n ↦ ?_⟩
    obtain ⟨y, hy, he⟩ :=
      dense_iff_inter_open.mp (hd n) _ open_centre (singleton_nonempty _)
    exact (show y = hub from hy) ▸ he
  obtain ⟨(_ | ⟨i, x⟩), hx⟩ := hV
  · exact (hh hx).elim
  let A := branch i ⁻¹' V
  have ha : IsOpen A := hv.1 i
  have : Nonempty A := ⟨⟨x, hx⟩⟩
  have : BaireSpace A := ha.baireSpace
  let f : A → PointStar X := fun y ↦ branch i y
  have hc : Continuous f := (inc i).continuous.comp continuous_subtypeVal
  have hf : IsOpenMap f := by
    intro O ho
    rw [show f = branch i ∘ Subtype.val from rfl, image_comp]
    apply open_unmarked i (ha.isOpenMap_subtypeVal _ ho)
    rintro ⟨y, _, he⟩
    exact hh (hv.2 i (he ▸ (show branch i y.val ∈ V from y.property)))
  have h := dense_iInter_of_isOpen (fun n ↦ (hu n).preimage hc)
    (fun n ↦ (hd n).preimage hf)
  obtain ⟨y, hy⟩ := h.nonempty
  exact ⟨f y, y.property, mem_iInter.mpr fun n ↦ mem_iInter.mp hy n⟩

end TopologyByExample.PointStar
