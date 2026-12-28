/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerIdeal
public import TopologyByExample.OpenProblems.Resolved.TowerPins
import Mathlib.Tactic.Group

/-!
# A countable tower of Cauchy ultrafilters

For each neighbourhood of the identity choose a tower inside it and a
return-set ultrafilter from `TowerIdeal`. Countable selection retains
enough of these ultrafilters to meet every neighbourhood of the compact
subgroup H. Refine the selected towers simultaneously.

For an ultrafilter q in the resulting hull, and any desired scale, cover
H by finitely many small open sets. Some selected ultrafilter contains a
neighbourhood W whose differences WW⁻¹ lie in this cover. A left translate
of q therefore concentrates on one of its members. This proves that q
is Cauchy for the left uniformity.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.TightCosets

variable {G : Type} [Group G] [TopologicalSpace G]

/-- A tower whose ultrafilters are all Cauchy in the left uniformity. -/
def Tower.Small (T : Tower G) : Prop :=
  ∀ p ∈ T.hull, ∀ S ∈ 𝓝 (1 : G), ∃ A ∈ p, ∀ x ∈ A, ∀ y ∈ A, x⁻¹ * y ∈ S

variable [IsTopologicalGroup G] {H : Subgroup G}

private theorem finite_scale (hH : IsCompact (H : Set G)) {S : Set G} (hs : S ∈ 𝓝 (1 : G)) :
    ∃ U : G → Set G, ∃ F : Finset G, ∃ W ∈ 𝓝ˢ (H : Set G),
      (∀ i, ∀ x ∈ U i, ∀ y ∈ U i, x⁻¹ * y ∈ S) ∧
      ∀ x ∈ W, ∀ y ∈ W, ∃ i ∈ (F : Set G), x * y⁻¹ ∈ U i := by
  have around (z : G) : ∃ D : Set G, IsOpen D ∧ z ∈ D ∧
      ∀ x ∈ D, ∀ y ∈ D, x⁻¹ * y ∈ S := by
    have h : {p : G × G | p.1⁻¹ * p.2 ∈ S} ∈ 𝓝 (z, z) :=
      (continuous_fst.inv.mul continuous_snd).continuousAt.preimage_mem_nhds (by simpa using hs)
    obtain ⟨D, hd, hz, hsub⟩ := exists_nhds_square h
    exact ⟨D, hd, hz, fun x hx y hy ↦ hsub (show (x, y) ∈ D ×ˢ D from ⟨hx, hy⟩)⟩
  choose U ho hu hd using around
  obtain ⟨F, hf⟩ := hH.elim_finite_subcover U ho (fun x _ ↦ mem_iUnion.mpr ⟨x, hu x⟩)
  have hcov := (isOpen_biUnion (s := (F : Set G)) fun i _ ↦ ho i).mem_nhdsSet.mpr hf
  obtain ⟨W, hw, hi, hm⟩ := shrink hH hcov
  refine ⟨U, F, W, hw, hd, fun x hx y hy ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hm x hx _ (hi y hy))
  exact ⟨i, hi, h⟩

/-- Countable selection near H yields a tower of Cauchy ultrafilters. -/
theorem exists_small_tower (hH : IsCompact (H : Set G)) (hsel : Selection H) :
    ∃ T : Tower G, T.Small := by
  let I := {U : Set G // U ∈ 𝓝 (1 : G)}
  choose A hA using fun i : I ↦ Tower.refining (fun _ ↦ i.val) (fun _ ↦ i.property)
  choose p hp hret using fun i ↦ (A i).returns
  have hit (W : Set G) (hw : W ∈ 𝓝ˢ (H : Set G)) : ∃ i, W ∈ p i := by
    let i : I := ⟨W, mem_nhdsSet_iff_forall.mp hw 1 H.one_mem⟩
    exact ⟨i, Filter.mem_of_superset (hp i 0) (hA i 0)⟩
  obtain ⟨t, ht⟩ := hsel p hit
  obtain ⟨d, hd⟩ := exists_surjective_nat (ℕ × ℕ)
  obtain ⟨T, hT⟩ := Tower.refining (fun n ↦ (A (t (d n).1)).V (d n).2)
    (fun n ↦ (A (t (d n).1)).near (d n).2)
  refine ⟨T, fun q hq S hs ↦ ?_⟩
  obtain ⟨U, F, W, hw, hu, hcov⟩ := finite_scale hH hs
  obtain ⟨n, hn⟩ := ht W hw
  have hqa : q ∈ (A (t n)).hull := by
    intro k
    obtain ⟨j, hj⟩ := hd (n, k)
    have h := hT j
    rw [hj] at h
    exact Filter.mem_of_superset (hq j) h
  obtain ⟨g, hg⟩ := hret (t n) W hn q hqa
  have h : ∀ᶠ x in q, ∃ i ∈ (F : Set G), g * x ∈ U i := by
    filter_upwards [hg] with x hx
    obtain ⟨a, ha, b, hb, e⟩ := hx
    rw [e]
    exact hcov a ha b hb
  obtain ⟨i, -, hi⟩ := (Ultrafilter.eventually_exists_mem_iff F.finite_toSet).mp h
  refine ⟨{x | g * x ∈ U i}, hi, ?_⟩
  intro x hx y hy
  convert hu i (g * x) hx (g * y) hy using 1
  group

end TopologyByExample.OpenProblems.Resolved.TightCosets
