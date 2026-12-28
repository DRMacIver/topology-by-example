/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Order.Filter.Finite

/-!
# Discontinuous inversion on an open dense subspace of βℕ

Take one infinite column of the pairing grid, all ultrafilters supported
on that column, and all other principal ultrafilters. Use integer shifts
moving one isolated point into the compact column. The positive half of
the shift stays inside a shrinking clopen neighbourhood of a column point.
The negative half eventually avoids each compact subset of the space.
Thus the shifts converge to the identity but their inverses do not.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SubspaceExperiment.BetaShifts

open StoneCechRemainder

private abbrev hat (S : Set ℕ) := {p : Ultrafilter ℕ | S ∈ p}

private abbrev A := natPairColumn 0

/-- A compact clopen column together with all principal ultrafilters. -/
def space : Set (Ultrafilter ℕ) := hat A ∪ range pure

private theorem column_mem (n : ℕ) : natPairColumn n ∈ (columnPoint n).val := by
  apply Ultrafilter.mem_map.mpr
  rw [natPairColumn, preimage_range]
  exact univ_mem

private theorem off_column : (columnPoint 1).val ∉ space := by
  rintro (h | h)
  · obtain ⟨_, hx, hy⟩ := Filter.nonempty_of_mem (inter_mem h (column_mem 1))
    exact disjoint_left.mp (disjoint_natPairColumn (show 0 ≠ 1 by decide)) hx hy
  exact (columnPoint 1).property h

/-- The subspace is proper, open and dense. -/
theorem inclusion : space ≠ univ ∧ IsOpen space ∧ Dense space :=
  ⟨(ne_univ_iff_exists_notMem _).mpr ⟨_, off_column⟩,
    (ultrafilter_isOpen_basic _).union isOpen_range_pure, denseRange_pure.mono subset_union_right⟩

private theorem shift {S T : Set ℕ} (hs : S.Infinite) (ht : T.Infinite)
    (hsa : S ⊆ A) (hta : T ⊆ Aᶜ) :
    ∃ (σ : Equiv.Perm ℕ) (b : ℕ), b ∉ A ∧ σ ⁻¹' A = insert b A ∧
      MapsTo σ S S ∧ ∀ k ∉ S ∪ T, σ k = k := by
  classical
  let u := Set.Infinite.natEmbedding S hs
  let v := Set.Infinite.natEmbedding T ht
  let a (n : ℤ) : ℕ := Int.casesOn n (fun k ↦ (u k).val) fun k ↦ (v k).val
  have hpos (m : ℕ) : a (.ofNat m) ∈ S := (u m).property
  have hneg (n : ℕ) : a (.negSucc n) ∈ T := (v n).property
  have hne (m n : ℕ) : a (.ofNat m) ≠ a (.negSucc n) :=
    fun h ↦ hta (hneg n) (h ▸ hsa (hpos m))
  have ha : Function.Injective a := by
    rintro (m | m) (n | n) he
    · exact congrArg Int.ofNat (u.injective (Subtype.ext he))
    · exact (hne m n he).elim
    · exact (hne n m he.symm).elim
    exact congrArg Int.negSucc (v.injective (Subtype.ext he))
  let e := Equiv.ofInjective a ha
  let t : Equiv.Perm ℤ := Equiv.addRight 1
  let σ := t.extendDomain e
  have move (n : ℤ) : σ (a n) = a (n + 1) := t.extendDomain_apply_image e n
  have fixed (k : ℕ) (hk : k ∉ range a) : σ k = k := t.extendDomain_apply_not_subtype e hk
  refine ⟨σ, a (.negSucc 0), hta (hneg _), ?_, ?_, ?_⟩
  · ext k
    rw [mem_preimage, mem_insert_iff]
    by_cases hk : k ∈ range a
    · obtain ⟨m | m, rfl⟩ := hk
      · rw [move (.ofNat m)]
        exact iff_of_true (hsa (hpos (m + 1))) (.inr (hsa (hpos m)))
      cases m with
      | zero =>
        rw [move (.negSucc 0)]
        exact iff_of_true (hsa (hpos 0)) (.inl rfl)
      | succ n =>
        rw [move (.negSucc (n + 1))]
        exact iff_of_false (hta (hneg n)) (fun h ↦ h.elim
          (fun he ↦ by cases @ha (.negSucc (n + 1)) (.negSucc 0) he) (hta (hneg _)))
    · rw [fixed k hk,
        or_iff_right (show k ≠ a (.negSucc 0) from fun h ↦ hk ⟨.negSucc 0, h.symm⟩)]
  · intro k hk
    by_cases h : k ∈ range a
    · obtain ⟨n | n, rfl⟩ := h
      · rw [move (.ofNat n)]
        exact hpos (n + 1)
      exact (hta (hneg n) (hsa hk)).elim
    rwa [fixed k h]
  · intro k hk
    apply fixed
    rintro ⟨n | n, rfl⟩
    · exact hk (.inl (hpos n))
    exact hk (.inr (hneg n))

private theorem continuous_map (σ : ℕ → ℕ) :
    Continuous (fun p : Ultrafilter ℕ ↦ p.map σ) := by
  apply ultrafilterBasis_is_basis.continuous_iff.mpr
  rintro _ ⟨W, rfl⟩
  exact ultrafilter_isOpen_basic (σ ⁻¹' W)

private def push (σ : Equiv.Perm ℕ) : Ultrafilter ℕ ≃ₜ Ultrafilter ℕ where
  toFun p := p.map σ
  invFun p := p.map σ.symm
  left_inv p := by simp [Ultrafilter.map_map, Function.comp_def]
  right_inv p := by simp [Ultrafilter.map_map, Function.comp_def]
  continuous_toFun := continuous_map _
  continuous_invFun := continuous_map _

private theorem preserves {σ : Equiv.Perm ℕ} {b : ℕ} (h : σ ⁻¹' A = insert b A) :
    ∀ p, p ∈ space ↔ push σ p ∈ space := by
  intro p
  constructor
  · rintro (hp | ⟨n, rfl⟩)
    · left
      exact Ultrafilter.mem_map.mpr (by rw [h]; exact mem_of_superset hp (subset_insert _ _))
    exact Or.inr ⟨σ n, rfl⟩
  · rintro (hp | ⟨n, hn⟩)
    · have ha : σ ⁻¹' A ∈ p := Ultrafilter.mem_map.mp hp
      rw [h, ← singleton_union, Ultrafilter.union_mem_iff] at ha
      rcases ha with hb | ha
      · exact Or.inr ⟨b, (Ultrafilter.eq_of_le (le_pure_iff.mpr hb)).symm⟩
      exact Or.inl ha
    exact Or.inr ⟨σ.symm n, (push σ).symm_apply_eq.mpr hn⟩

private def K : Set space := Subtype.val ⁻¹' hat A

private theorem compact_K : IsCompact K := by
  rw [IsEmbedding.subtypeVal.isCompact_iff, K, image_preimage_eq_of_subset]
  · exact (ultrafilter_isClosed_basic A).isCompact
  rw [Subtype.range_val]
  exact subset_union_left

private theorem exists_shift {S T : Set ℕ} (hs : S.Infinite) (ht : T.Infinite)
    (hsa : S ⊆ A) (hta : T ⊆ Aᶜ) :
    ∃ f : space ≃ₜ space, (∀ x, x.val ∈ hat S → (f x).val ∈ hat S) ∧
      (∀ x, x.val ∉ hat S → x.val ∉ hat T → f x = x) ∧ ¬MapsTo f.symm K K := by
  obtain ⟨σ, b, hb, h, hmap, hfix⟩ := shift hs ht hsa hta
  let f : space ≃ₜ space := (push σ).subtype (preserves h)
  refine ⟨f, ?_, ?_, ?_⟩
  · intro x hx
    change S ∈ x.val.map σ
    exact Ultrafilter.mem_map.mpr (mem_of_superset (show S ∈ x.val from hx) hmap)
  · intro x hx hy
    have he : (σ : ℕ → ℕ) =ᶠ[x.val.toFilter] id := by
      filter_upwards [Ultrafilter.compl_mem_iff_notMem.mpr hx,
        Ultrafilter.compl_mem_iff_notMem.mpr hy] with k hk hk'
      exact hfix k (fun hm ↦ hm.elim hk hk')
    exact Subtype.ext (Ultrafilter.coe_injective ((Filter.map_congr he).trans Filter.map_id))
  · intro hf
    let z : space := ⟨pure b, Or.inr (mem_range_self _)⟩
    have hz : f z ∈ K := by
      change σ b ∈ A
      exact show b ∈ σ ⁻¹' A by rw [h]; exact Or.inl rfl
    exact hb (show z ∈ K by simpa using hf hz)

private abbrev Tests := Finset (Set ℕ)

private def cell (n : ℕ) (P : Tests) : Set ℕ :=
  natPairColumn n ∩ ⋂ W ∈ {W ∈ (P : Set _) | W ∈ (columnPoint n).val}, W

private theorem cell_infinite (n : ℕ) (P : Tests) : (cell n P).Infinite := by
  intro hf
  refine notMem_of_finite (columnPoint n) hf (inter_mem (column_mem n) ?_)
  exact (biInter_mem (P.finite_toSet.sep _)).mpr fun _ h ↦ h.2

private theorem shrink (n : ℕ) {V : Set (Ultrafilter ℕ)} (hv : V ∈ 𝓝 (columnPoint n).val) :
    ∀ᶠ P in (atTop : Filter Tests), hat (cell n P) ⊆ V := by
  obtain ⟨_, ⟨W, rfl⟩, hw, hsub⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hv
  filter_upwards [eventually_ge_atTop ({W} : Tests)] with P hp
  refine fun u hu ↦ hsub (mem_of_superset hu fun k hk ↦ ?_)
  exact mem_iInter₂.mp hk.2 W ⟨hp (by simp), hw⟩

/-- The shifts converge to the identity, while their inverses always send
some point of the compact open column outside that column. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup space := by
  intro h
  have hdis : natPairColumn 1 ⊆ Aᶜ :=
    (disjoint_natPairColumn (show 1 ≠ 0 by decide)).subset_compl_right
  choose f hpos hfix hbad using fun P : Tests ↦
    exists_shift (cell_infinite 0 P) (cell_infinite 1 P) inter_subset_left
      (inter_subset_left.trans hdis)
  let : TopologicalSpace (space ≃ₜ space) := compactOpenHomeoTopology space
  have ht : Tendsto f atTop (𝓝 (Homeomorph.refl space)) := by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro L hl U hu hlu
    have hc := (hl.image continuous_subtypeVal).isClosed
    obtain ⟨V, hv, rfl⟩ := IsEmbedding.subtypeVal.isOpen_iff.mp hu
    have h0 : ∀ᶠ P in (atTop : Filter Tests),
        hat (cell 0 P) ⊆ V ∨ hat (cell 0 P) ⊆ (Subtype.val '' L)ᶜ := by
      by_cases hp : (columnPoint 0).val ∈ Subtype.val '' L
      · obtain ⟨x, hx, he⟩ := hp
        have hm : (columnPoint 0).val ∈ V := by rw [← he]; exact hlu hx
        exact (shrink 0 (hv.mem_nhds hm)).mono fun _ hs ↦ Or.inl hs
      exact (shrink 0 (hc.isOpen_compl.mem_nhds hp)).mono fun _ hs ↦ Or.inr hs
    have h1 : (columnPoint 1).val ∉ Subtype.val '' L := by
      rintro ⟨x, _, hx⟩
      exact off_column (hx ▸ x.property)
    filter_upwards [h0, shrink 1 (hc.isOpen_compl.mem_nhds h1)] with P hp hq x hx
    change (f P x).val ∈ V
    have hxl : x.val ∈ Subtype.val '' L := mem_image_of_mem _ hx
    by_cases hs : x.val ∈ hat (cell 0 P)
    · exact (hp.resolve_right fun h ↦ h hs hxl) (hpos P x hs)
    rw [hfix P x hs (fun h ↦ hq h hxl)]
    exact hlu hx
  have hi := (h.continuous_symm.tendsto (Homeomorph.refl space)).comp ht
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at hi
  obtain ⟨P, hp⟩ := (hi K compact_K K ((ultrafilter_isOpen_basic _).preimage continuous_subtypeVal)
    (fun _ hx ↦ hx)).exists
  exact hbad P hp

end TopologyByExample.SubspaceExperiment.BetaShifts
