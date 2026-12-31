/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremallyDisconnectedTightness
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.DenseSets
import all TopologyByExample.Theorems.CoverGames

/-!
# Fan tightness forces dense isolated points in extremally disconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FanTightness

noncomputable section

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Select points accumulating at x but meeting each of countably
many prescribed sets, whose closures miss x, only finitely often. -/
theorem thin (h : FanTightness .fin X) {x : X} {W : ℕ → Set X}
    (hw : ∀ n, x ∉ closure (W n)) {B : Set X} (hb : x ∈ closure B) :
    ∃ C ⊆ B, x ∈ closure C ∧ ∀ i, (W i ∩ C).Finite := by
  let U (n : ℕ) := {y | ∀ i ∈ Iic n, y ∈ (closure (W i))ᶜ}
  have hu (n : ℕ) : U n ∈ 𝓝 x :=
    (eventually_all_finite (finite_Iic n)).mpr fun i _ ↦
      isClosed_closure.isOpen_compl.mem_nhds (hw i)
  obtain ⟨P, hp, hs, hx⟩ := h.out x (fun n ↦ U n ∩ B) (fun n ↦
    mem_closure_iff_nhds.mpr fun s hm ↦ by
      obtain ⟨y, ⟨hy, hz⟩, hy'⟩ := mem_closure_iff_nhds.mp hb _ (inter_mem hm (hu n))
      exact ⟨y, hy, hz, hy'⟩)
  refine ⟨_, iUnion_subset fun n ↦ (hp n).trans inter_subset_right, hx, fun i ↦ ?_⟩
  apply ((finite_Iio i).biUnion fun n _ ↦ (show (P n).Finite from hs n)).subset
  rintro y ⟨hy, hy'⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy'
  have hlt : n < i := lt_of_not_ge fun hle ↦ (hp n hn).1 i (mem_Iic.mpr hle) (subset_closure hy)
  exact mem_biUnion (mem_Iio.mpr hlt) hn

private theorem rel_closed [T1Space X] {W : ℕ → Set X} (ho : ∀ i, IsOpen (W i))
    {C : Set X} (hc : ∀ i, (W i ∩ C).Finite) {y : X}
    (hy : y ∈ ⋃ i, W i) (he : y ∈ closure C) : y ∈ C := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hy
  by_contra h
  obtain ⟨z, ⟨hz, hz'⟩, hez⟩ := mem_closure_iff.mp he _
    ((ho i).sdiff (hc i).isClosed) ⟨hi, fun hm ↦ h hm.2⟩
  exact hz' ⟨hz, hez⟩

/-- Under countable fan tightness a regular Hausdorff extremally
disconnected space has a dense set of isolated points. -/
theorem dense [RegularSpace X] [T2Space X] [ExtremallyDisconnected X]
    (h : FanTightness .fin X) : DenseIsolatedPoints X := by
  have := h.countablyTight
  apply DenseIsolatedPoints.iff.mpr
  rintro O ho ⟨x, hx⟩
  by_contra hi
  have hit (U : Set X) (hu : IsOpen U) (hne : U.Nonempty) (hs : U ⊆ O)
      (F : Set X) (hf : F.Finite) : (U \ F).Nonempty := by
    obtain ⟨y, hy⟩ := hne
    by_contra hd
    apply hi
    refine ⟨y, hs hy, ?_⟩
    have he : {y} = U \ (F \ {y}) := by
      ext z
      constructor
      · rintro rfl
        exact ⟨hy, fun h ↦ h.2 rfl⟩
      rintro ⟨hz, hn⟩
      exact of_not_not fun hne ↦ hn ⟨of_not_not fun hn' ↦ hd ⟨z, hz, hn'⟩, hne⟩
    rw [he]
    exact hu.sdiff hf.sdiff.isClosed
  obtain ⟨A, ha, hc, hx'⟩ := CountablyTightSpace.out (O \ {x}) x
    (mem_closure_iff.mpr fun U hu hm ↦ by
      obtain ⟨z, hz, hz'⟩ :=
        hit _ (hu.inter ho) ⟨x, hm, hx⟩ inter_subset_right _ (finite_singleton x)
      exact ⟨z, hz.1, hz.2, hz'⟩)
  obtain ⟨a, rfl⟩ := hc.exists_eq_range (closure_nonempty_iff.mp ⟨x, hx'⟩)
  choose V T hv ht hV hT hd using fun i ↦ t2_separation
    (show x ≠ a i from Ne.symm (ha (mem_range_self i)).2)
  let W (i : ℕ) := T i ∩ O
  have hw (i : ℕ) : IsOpen (W i) := (ht i).inter ho
  have hs (i : ℕ) : x ∉ closure (W i) := fun he ↦
    let ⟨_, hv', ht'⟩ := mem_closure_iff.mp he (V i) (hv i) (hV i)
    disjoint_left.mp (hd i) hv' ht'.1
  let G := ⋃ i, W i
  have hm : range a ⊆ G := range_subset_iff.mpr fun i ↦
    mem_iUnion.mpr ⟨i, hT i, (ha (mem_range_self i)).1⟩
  have hg := closure_mono hm hx'
  obtain ⟨D, hD, hxd, hdf⟩ := thin h hs hg
  have hxg : x ∈ closure (G \ D) := by
    refine mem_closure_iff.mpr fun U hu hy ↦ ?_
    obtain ⟨y, hy, hgy⟩ := mem_closure_iff.mp hg U hu hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hgy
    obtain ⟨z, ⟨hz, hz'⟩, hzD⟩ := hit _ (hu.inter (hw i)) ⟨y, hy, hi⟩
      (fun _ hy ↦ hy.2.2) _ (hdf i)
    exact ⟨z, hz, mem_iUnion.mpr ⟨i, hz'⟩, fun hd ↦ hzD ⟨hz', hd⟩⟩
  obtain ⟨E, hE, hxe, hef⟩ := thin h hs hxg
  exact disjoint_left.mp (disjoint_closure_of_separated_countablyTight
    (disjoint_left.mpr fun _ hc he ↦ (hE he).2 (rel_closed hw hdf (hE he).1 hc))
    (disjoint_left.mpr fun _ hd hc ↦ (hE (rel_closed hw hef (hD hd) hc)).2 hd)) hxd hxe

end

end TopologyByExample.FanTightness
