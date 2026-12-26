/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalFactor
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# An obstruction to contracting neighbourhood inclusions

At any level where all three labels occur, the two directional labels
cannot move under a homotopy of the inclusion. The result passes to
nonempty powers by using the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point ContinuousMap

/-- Every neighbourhood of a label meets every neighbourhood of the ordinary
point at its level. -/
theorem meet_ordinary {U V : Set Point} (hu : IsOpen U) (hv : IsOpen V) {p : Point}
    (hp : p ∈ U) (ho : ordinary (coord p) ∈ V) : (U ∩ V).Nonempty := by
  obtain ⟨W, hw, hs⟩ := isOpen_iff.mp hv _ ho
  obtain ⟨T, ht, hto, hpt⟩ := mem_nhds_iff.mp hw
  obtain ⟨a, b, hab, h⟩ := contains_interval (hu.inter (hto.preimage continuous_coord))
    ⟨p, hp, hpt⟩
  obtain ⟨t, hat, htb⟩ := exists_between hab
  obtain ⟨h₁, h₂⟩ := h (show ordinary t ∈ coord ⁻¹' Ioo a b from ⟨hat, htb⟩)
  exact ⟨ordinary t, h₁,
    hs ⟨ht h₂, (eq_or_ne t (coord p)).imp (congrArg ordinary) id⟩⟩

variable {Y : Type*} [TopologicalSpace Y] {f : Y → Point}

/-- Continuous real maps on an open subspace identify the labels in each fibre. -/
theorem agree (hf : IsOpenEmbedding f) {x y : Y} (he : f y = ordinary (coord (f x)))
    {g : Y → ℝ} (hg : Continuous g) : g x = g y := by
  by_contra hn
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hn
  obtain ⟨z, ⟨u, hun, huz⟩, ⟨v, hvn, hvz⟩⟩ := meet_ordinary
    (hf.isOpenMap _ (hu.preimage hg)) (hf.isOpenMap _ (hv.preimage hg))
    (p := f x) ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
  obtain rfl := hf.injective (huz.trans hvz.symm)
  exact disjoint_left.mp hd hun hvn

/-- Opposite sectors admit just one pair of labels at the same level. -/
theorem same_level {p q : Point} {t : ℝ} (hp : p ∈ sector (left t))
    (hq : q ∈ sector (right t)) (he : coord p = coord q) :
    p = left t ∧ q = right t := by
  rcases hp with rfl | hp <;> rcases hq with rfl | hq
  · exact ⟨rfl, rfl⟩
  · exact (ne_of_lt (show coord (left t) < coord q from hq) he).elim
  · exact (ne_of_lt (show coord p < coord (right t) from hp) he).elim
  exact (ne_of_lt ((show coord p < t from hp).trans hq) he).elim

/-- No nonempty open subspace has nullhomotopic inclusion in the full line. -/
theorem not_null [Nonempty Y] (hf : IsOpenEmbedding f) :
    ¬(⟨f, hf.continuous⟩ : C(Y, Point)).Nullhomotopic := by
  obtain ⟨a, b, hab, hs⟩ := contains_interval hf.isOpen_range (range_nonempty f)
  obtain ⟨t, hat, htb⟩ := exists_between hab
  obtain ⟨x, hx⟩ := hs (show left t ∈ coord ⁻¹' Ioo a b from ⟨hat, htb⟩)
  obtain ⟨y, hy⟩ := hs (show right t ∈ coord ⁻¹' Ioo a b from ⟨hat, htb⟩)
  obtain ⟨z, hz⟩ := hs (show ordinary t ∈ coord ⁻¹' Ioo a b from ⟨hat, htb⟩)
  rintro ⟨w, ⟨H⟩⟩
  have hc (u : Y) : Continuous (fun s ↦ H (s, u)) :=
    H.continuous.comp (continuous_id.prodMk continuous_const)
  have he (s : I) : coord (H (s, x)) = coord (H (s, y)) := by
    have hg : Continuous (fun u ↦ coord (H (s, u))) :=
      continuous_coord.comp (H.continuous.comp (continuous_const.prodMk continuous_id))
    exact (agree hf (x := x) (y := z) (by rw [hz, hx]; rfl) hg).trans
      (agree hf (x := y) (y := z) (by rw [hz, hy]; rfl) hg).symm
  let S := {s : I | H (s, x) = left t ∧ H (s, y) = right t}
  have hs : IsClopen S := by
    refine ⟨(isClosed_singleton.preimage (hc x)).inter
      (isClosed_singleton.preimage (hc y)), ?_⟩
    rw [show S = (fun s ↦ H (s, x)) ⁻¹' sector (left t) ∩
        (fun s ↦ H (s, y)) ⁻¹' sector (right t) from ?_]
    · exact ((isOpen_sector _).preimage (hc x)).inter ((isOpen_sector _).preimage (hc y))
    ext s
    exact ⟨fun h ↦ ⟨Or.inl h.1, Or.inl h.2⟩, fun h ↦ same_level h.1 h.2 (he s)⟩
  have hs₀ : (0 : I) ∈ S := ⟨(H.apply_zero x).trans hx, (H.apply_zero y).trans hy⟩
  have hs₁ : (1 : I) ∈ S := (hs.eq_univ ⟨0, hs₀⟩).symm ▸ mem_univ _
  have hl : w = left t := (H.apply_one x).symm.trans hs₁.1
  have hr : w = right t := (H.apply_one y).symm.trans hs₁.2
  cases hl.symm.trans hr

/-- No nonempty power has a neighbourhood inclusion contracting in the whole space. -/
theorem not_semiContractible (ι : Type*) [Nonempty ι] :
    ¬LocalHomotopy.SemiContractible (ι → Space) := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  let d : Space → (ι → Space) := fun p _ ↦ p
  have hd : Continuous d := continuous_pi fun _ ↦ continuous_id
  intro h
  let a : Space := ⟨right 0, Or.inr (Or.inl rfl)⟩
  obtain ⟨V, hv, hn⟩ := h (d a)
  let U := interior (d ⁻¹' V)
  have ha : a ∈ U := mem_interior_iff_mem_nhds.mpr (hd.continuousAt.preimage_mem_nhds hv)
  have : Nonempty U := ⟨a, ha⟩
  let u : C(U, V) := ⟨fun p ↦ ⟨d p.val, show p.val ∈ d ⁻¹' V from interior_subset p.property⟩,
    (hd.comp continuous_subtypeVal).subtype_mk _⟩
  let v : C((ι → Space), Point) := ⟨fun x ↦ x i, continuous_subtypeVal.comp
    (continuous_apply i)⟩
  exact not_null ((isOpen_segment zero_lt_one).isOpenEmbedding_subtypeVal.comp
    (show IsOpen U from isOpen_interior).isOpenEmbedding_subtypeVal)
    ((hn.comp_left u).comp_right v)

end TopologyByExample.DirectionalInterval
