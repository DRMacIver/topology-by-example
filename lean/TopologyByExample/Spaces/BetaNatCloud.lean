/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# A strongly connected, totally path disconnected space containing `βℕ`

The points are those of `βℕ` (`Ultrafilter ℕ`) together with a "cloud" of points indexed by `ℝ`.
A set `U` is open when its trace on `βℕ` is open and, if `U` is nonempty, it contains all but
countably many cloud points.

* `βℕ` embeds: an open set `V` of `βℕ` is the trace of the open set `V ∪ cloud`.
* Strongly connected: if `f` is continuous and real-valued with `f x ≠ f y`, then the preimages of
  disjoint balls around `f x` and `f y` are nonempty open sets, hence each contains all but
  countably many cloud points, so they share a cloud point, which is absurd.
* Totally path disconnected: the space is `T₁`, and a compact set contains only finitely many
  cloud points (removing an infinite countable set of cloud points one at a time gives an open
  cover with no finite subcover). For a path `γ`, the preimage of the open set of cloud points is
  therefore also a finite union of closed fibres, hence clopen in `[0, 1]`. If it is everything,
  the fibre of `γ 0` is clopen too and `γ` is constant; if it is empty, `γ` is a path in the
  totally disconnected space `βℕ` and is constant.

The declarations are in the namespace `TopologyByExample.BetaNatCloud`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.BetaNatCloud

/-- Points of `βℕ` with a cloud of continuum many extra points. -/
inductive CP : Type
  /-- A point of `βℕ`. -/
  | beta (u : Ultrafilter ℕ) : CP
  /-- A cloud point. -/
  | cloud (r : ℝ) : CP

open CP

theorem beta_injective : Function.Injective beta := fun _ _ h ↦ by cases h; rfl

theorem cloud_injective : Function.Injective cloud := fun _ _ h ↦ by cases h; rfl

/-- Open sets: open trace on `βℕ`, and co-countable on the cloud when nonempty. -/
instance : TopologicalSpace CP where
  IsOpen U := IsOpen (beta ⁻¹' U) ∧ (U.Nonempty → {r | cloud r ∉ U}.Countable)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun h ↦ ((hU.2 (h.mono inter_subset_left)).union
    (hV.2 (h.mono inter_subset_right))).mono fun r hr ↦ by
      by_contra h'
      simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h'
      exact hr ⟨h'.1, h'.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨z, u, huS, hzu⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hS u hu).1
    · exact ((hS u huS).2 ⟨z, hzu⟩).mono
        (show {r | cloud r ∉ ⋃₀ S} ⊆ {r | cloud r ∉ u} from fun r hr hru ↦ hr ⟨u, huS, hru⟩)

theorem isOpen_iff {U : Set CP} :
    IsOpen U ↔ IsOpen (beta ⁻¹' U) ∧ (U.Nonempty → {r | cloud r ∉ U}.Countable) := Iff.rfl

/-- The complement of a countable set of cloud points is open. -/
theorem isOpen_compl_cloud_image {C : Set ℝ} (hC : C.Countable) : IsOpen (cloud '' C)ᶜ := by
  refine ⟨?_, fun _ ↦ hC.mono fun r hr ↦ ?_⟩
  · convert isOpen_univ
    ext u
    simp
  · simp only [mem_ofPred_eq, mem_compl_iff, not_not] at hr
    obtain ⟨s, hs, hsr⟩ := hr
    exact cloud_injective hsr ▸ hs

instance : T1Space CP := by
  refine ⟨fun z ↦ ?_⟩
  rw [← isOpen_compl_iff]
  cases z with
  | cloud r => simpa using isOpen_compl_cloud_image (countable_singleton r)
  | beta u =>
    refine ⟨?_, fun _ ↦ (countable_empty).mono fun r hr ↦ by simp at hr⟩
    convert (isClosed_singleton (x := u)).isOpen_compl using 1
    ext v
    simp [beta_injective.eq_iff]

theorem isEmbedding_beta : Topology.IsEmbedding beta := by
  refine ⟨⟨?_⟩, beta_injective⟩
  ext V
  rw [isOpen_induced_iff]
  constructor
  · intro hV
    refine ⟨{z | ∀ u, z = beta u → u ∈ V}, ⟨?_, fun _ ↦ ?_⟩, ?_⟩
    · convert hV using 1
      ext u
      simp [beta_injective.eq_iff]
    · exact countable_empty.mono fun r hr ↦ hr fun u h ↦ by cases h
    · ext u
      simp [beta_injective.eq_iff]
  · rintro ⟨U, hU, rfl⟩
    exact hU.1

instance : ContainsBetaNat CP := ⟨⟨beta, isEmbedding_beta⟩⟩

instance : StronglyConnectedSpace CP := by
  refine ⟨fun f x y ↦ ?_⟩
  by_contra hxy
  set ε := dist (f x) (f y) / 2 with hε
  have hpos : 0 < ε := by have := dist_pos.2 hxy; linarith
  have hx := (isOpen_iff.1 ((Metric.isOpen_ball (x := f x) (ε := ε)).preimage f.continuous)).2
    ⟨x, by simpa using hpos⟩
  have hy := (isOpen_iff.1 ((Metric.isOpen_ball (x := f y) (ε := ε)).preimage f.continuous)).2
    ⟨y, by simpa using hpos⟩
  obtain ⟨r, hr⟩ : ∃ r, r ∉ {r | cloud r ∉ f ⁻¹' Metric.ball (f x) ε} ∪
      {r | cloud r ∉ f ⁻¹' Metric.ball (f y) ε} := by
    by_contra h
    push Not at h
    exact not_countable_univ ((hx.union hy).mono fun r _ ↦ h r)
  simp only [mem_union, mem_ofPred_eq, not_or, not_not, mem_preimage, Metric.mem_ball] at hr
  rw [dist_comm (f (cloud r)) (f x), dist_comm (f (cloud r)) (f y)] at hr
  have := dist_triangle (f x) (f (cloud r)) (f y)
  rw [dist_comm (f (cloud r)) (f y)] at this
  linarith [hr.1, hr.2]

/-- A compact set contains only finitely many cloud points. -/
theorem finite_cloud_of_isCompact {K : Set CP} (hK : IsCompact K) : {r | cloud r ∈ K}.Finite := by
  by_contra hinf
  let e : ℕ ↪ {r | cloud r ∈ K} := (Set.infinite_coe_iff.2 hinf).natEmbedding _
  let c : ℕ → CP := fun n ↦ cloud (e n)
  have hc : Function.Injective c := cloud_injective.comp (Subtype.val_injective.comp e.injective)
  let O : ℕ → Set CP := fun n ↦ (range c \ {c n})ᶜ
  have hO : ∀ n, IsOpen (O n) := fun n ↦ by
    refine ⟨?_, fun _ ↦ (countable_range fun m ↦ (e m : ℝ)).mono ?_⟩
    · convert isOpen_univ
      ext u
      simp [O, c]
    · intro r hr
      simp only [O, c, mem_ofPred_eq, mem_compl_iff, not_not, Set.mem_sdiff, mem_range] at hr
      obtain ⟨⟨m, hm⟩, -⟩ := hr
      exact ⟨m, cloud_injective hm⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover O hO fun z _ ↦ by
    by_cases hz : z ∈ range c
    · obtain ⟨n, rfl⟩ := hz
      exact mem_iUnion.2 ⟨n, fun h ↦ h.2 rfl⟩
    · exact mem_iUnion.2 ⟨0, fun h ↦ hz h.1⟩
  obtain ⟨m, hm⟩ := t.exists_nat_subset_range
  have hmem : c (m + 1 + t.sup id) ∈ K := (e _).property
  obtain ⟨n, hn, hcn⟩ := mem_iUnion₂.1 (ht hmem)
  have hne : n ≠ m + 1 + t.sup id := fun h ↦ by
    have := Finset.le_sup (f := id) hn
    simp only [id] at this
    omega
  exact hcn ⟨mem_range_self _, fun h ↦ hne (hc h).symm⟩

instance : TotallyPathDisconnectedSpace CP := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  have hF := finite_cloud_of_isCompact (isCompact_range γ.continuous)
  have hcl : IsOpen (range cloud) := ⟨by convert isOpen_empty; ext; simp, fun _ ↦ by simp⟩
  let A : Set unitInterval := γ ⁻¹' range cloud
  have hAeq : A = γ ⁻¹' (cloud '' {r | cloud r ∈ range γ}) := by
    ext t
    simp only [A, mem_preimage, mem_range, mem_image, mem_ofPred_eq]
    constructor
    · rintro ⟨r, hr⟩
      exact ⟨r, ⟨t, hr.symm⟩, hr⟩
    · rintro ⟨r, -, hr⟩
      exact ⟨r, hr⟩
  have hA : IsClopen A := ⟨hAeq ▸ ((hF.image cloud).isClosed.preimage γ.continuous),
    hcl.preimage γ.continuous⟩
  rcases isClopen_iff.1 hA with hA0 | hA1
  · -- the path stays in `βℕ`
    have hsub : range γ ⊆ range beta := by
      rintro _ ⟨t, rfl⟩
      cases h : γ t with
      | beta u => exact ⟨u, rfl⟩
      | cloud r =>
        have : t ∈ A := ⟨r, h.symm⟩
        simp [hA0] at this
    have hpre : IsPreconnected (beta ⁻¹' range γ) := by
      rw [← isEmbedding_beta.isInducing.isPreconnected_image, image_preimage_eq_of_subset hsub]
      exact isPreconnected_range γ.continuous
    obtain ⟨u, hu⟩ := hsub ⟨0, γ.source⟩
    obtain ⟨v, hv⟩ := hsub ⟨1, γ.target⟩
    have huv := hpre.subsingleton
      (show u ∈ beta ⁻¹' range γ from ⟨0, γ.source.trans hu.symm⟩)
      (show v ∈ beta ⁻¹' range γ from ⟨1, γ.target.trans hv.symm⟩)
    calc x = beta u := hu.symm
      _ = beta v := by rw [huv]
      _ = y := hv
  · -- the path stays in the cloud
    let G : Set unitInterval := γ ⁻¹' {x}
    have hG : IsClopen G := by
      refine ⟨isClosed_singleton.preimage γ.continuous, ?_⟩
      have : Gᶜ = γ ⁻¹' (cloud '' {r | cloud r ∈ range γ} \ {x}) := by
        ext t
        have ht : t ∈ A := hA1 ▸ mem_univ t
        obtain ⟨r, hr⟩ := ht
        simp only [G, mem_compl_iff, mem_preimage, mem_singleton_iff, Set.mem_sdiff, mem_image,
          mem_ofPred_eq, mem_range]
        exact ⟨fun h ↦ ⟨⟨r, ⟨t, hr.symm⟩, hr⟩, h⟩, fun h ↦ h.2⟩
      rw [← isClosed_compl_iff, this]
      exact ((hF.image cloud).sdiff).isClosed.preimage γ.continuous
    rcases isClopen_iff.1 hG with hG0 | hG1
    · have : (0 : unitInterval) ∈ G := by simp [G]
      simp [hG0] at this
    · have : (1 : unitInterval) ∈ G := hG1 ▸ mem_univ _
      simpa [G] using this.symm

end TopologyByExample.BetaNatCloud
