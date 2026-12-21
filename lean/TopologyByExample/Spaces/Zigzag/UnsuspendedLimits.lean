/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Base
public import TopologyByExample.Theorems.StableCompacts
public import TopologyByExample.Theorems.PrivateLimits
import TopologyByExample.Spaces.Zigzag.Cover
import TopologyByExample.Spaces.Zigzag.Local
import TopologyByExample.Theorems.LimitSober

/-!
# Ultrafilter limits and the compact-open group on the chain of circles

A convergent ultrafilter contains a vertex or edge circle. A limit there
specialises to every other limit. Each circle is a connected component
of the closed points or of their complement and is preserved setwise by
all homeomorphisms sufficiently close to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.Zigzag

local notation "Z" => Zigzag sq

private def CircleMap (j : Circle → Z) : Prop := ∃ i : ℤ, j = v i ∨ j = e i

private theorem CircleMap.embedding {j : Circle → Z} (h : CircleMap j) : IsEmbedding j := by
  obtain ⟨i, rfl | rfl⟩ := h
  · exact (closedEmbedding_v sq i).isEmbedding
  · exact (openEmbedding_e sq i).isEmbedding

private def starAt (i : ℤ) (K : Set Circle) : Set Z := {p | match p with
  | v j z => j = i ∧ z ∈ K
  | e j z => j = i ∧ z ∈ K ∨ j + 1 = i ∧ sq z ∈ K}

private theorem starAt_open (i : ℤ) {K : Set Circle} (ho : IsOpen K) :
    IsOpen (starAt i K) := by
  convert vertex_set_open sq i ho using 1
  ext p
  cases p <;> rfl

private theorem contains_circle (u : Ultrafilter Z) (x : Z) (hx : ↑u ≤ 𝓝 x) :
    ∃ j, CircleMap j ∧ range j ∈ u := by
  cases x with
  | e i z => exact ⟨e i, ⟨i, Or.inr rfl⟩,
      hx ((openEmbedding_e sq i).isOpen_range.mem_nhds (mem_range_self z))⟩
  | v i z =>
    have h : range (v i) ∪ (range (e i) ∪ range (e (i - 1))) ∈ u := by
      refine mem_of_superset (hx ((starAt_open i isOpen_univ).mem_nhds ⟨rfl, trivial⟩)) ?_
      rintro (⟨k, a⟩ | ⟨k, a⟩) ha
      · obtain ⟨rfl, -⟩ := ha
        exact Or.inl (mem_range_self a)
      rcases ha with ⟨rfl, -⟩ | ⟨hk, -⟩
      · exact Or.inr (Or.inl (mem_range_self a))
      rw [show k = i - 1 by omega]
      exact Or.inr (Or.inr (mem_range_self a))
    rw [Ultrafilter.union_mem_iff, Ultrafilter.union_mem_iff] at h
    rcases h with h | h | h
    · exact ⟨_, ⟨i, Or.inl rfl⟩, h⟩
    · exact ⟨_, ⟨i, Or.inr rfl⟩, h⟩
    · exact ⟨_, ⟨i - 1, Or.inr rfl⟩, h⟩

private theorem traces {U : Set Z} (ho : IsOpen U) {x : Z} (hx : x ∈ U) :
    ∃ V ∈ 𝓝 x, V ⊆ U ∧ ∀ j, CircleMap j → IsClosed (j ⁻¹' V) := by
  cases x with
  | e i z =>
    obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset ((ho.2.1 i).mem_nhds hx)
    refine ⟨e i '' K, (openEmbedding_e sq i).isOpenMap.image_mem_nhds hk,
      image_subset_iff.mpr hs, ?_⟩
    rintro _ ⟨j, rfl | rfl⟩
    · simp [preimage]
    · by_cases h : i = j <;> simp [preimage, h, hc]
  | v i z =>
    obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset ((ho.1 i).mem_nhds hx)
    refine ⟨starAt i K, ?_, ?_, ?_⟩
    · obtain ⟨D, hd, hd', hz⟩ := mem_nhds_iff.mp hk
      refine mem_of_superset ((starAt_open i hd').mem_nhds ⟨rfl, hz⟩) ?_
      rintro (⟨k, a⟩ | ⟨k, a⟩) h
      · exact ⟨h.1, hd h.2⟩
      exact Or.imp (fun h ↦ ⟨h.1, hd h.2⟩) (fun h ↦ ⟨h.1, hd h.2⟩) h
    · rintro (⟨k, a⟩ | ⟨k, a⟩) h
      · obtain ⟨rfl, ha⟩ := h
        exact hs ha
      rcases h with ⟨rfl, ha⟩ | ⟨rfl, ha⟩
      · exact ho.2.2.1 k a (hs ha)
      · exact ho.2.2.2 k a (hs ha)
    · have cond (p : Prop) {A : Set Circle} (ha : IsClosed A) :
          IsClosed {y | p ∧ y ∈ A} := by
        by_cases hp : p <;> simp [hp, ha]
      rintro _ ⟨j, rfl | rfl⟩
      · exact cond (j = i) hc
      · exact (cond (j = i) hc).union (cond (j + 1 = i) (hc.preimage sq.continuous))

private theorem CircleMap.refines {j : Circle → Z} (hj : CircleMap j) {u : Ultrafilter Z}
    (hu : range j ∈ u) {x y : Z} (hx : ↑u ≤ 𝓝 x) (hy : ↑u ≤ 𝓝 y) (h : y ∈ range j) :
    y ⤳ x := by
  refine specializes_iff_forall_open.mpr fun U ho hxU ↦ ?_
  obtain ⟨V, hv, hs, hc⟩ := traces ho hxU
  obtain ⟨a, rfl⟩ := h
  apply hs
  apply hj.embedding.isInducing.isClosed_iff'.mp (hc j hj) a
  rw [image_preimage_eq_inter_range]
  exact mem_closure_iff_nhds.mpr fun W hw ↦
    nonempty_of_mem (inter_mem (hy hw) (inter_mem (hx hv) hu))

private theorem common_circle_limit (u : Ultrafilter Z) (x : Z) (hx : ↑u ≤ 𝓝 x) :
    ∃ y : Z, ↑u ≤ 𝓝 y ∧ ∀ z : Z, ↑u ≤ 𝓝 z → y ⤳ z := by
  obtain ⟨j, hj, hu⟩ := contains_circle u x hx
  obtain ⟨y, hy, hm⟩ :=
    (isCompact_range hj.embedding.continuous).ultrafilter_le_nhds u (le_principal_iff.mpr hu)
  exact ⟨y, hm, fun _ hz ↦ hj.refines hu hz hm hy⟩

/-- Compact saturated subsets of the circle zigzag have compact intersections. -/
theorem circle_coherent : CoherentSpace (Zigzag sq) := by
  apply coherentSpace_of_directed_limits
  intro u x y hx hy
  obtain ⟨z, hz, h⟩ := common_circle_limit u x hx
  exact ⟨z, hz, h x hx, h y hy⟩

/-- Every irreducible closed set in the circle zigzag has a generic point. -/
theorem circle_quasiSober : QuasiSober (Zigzag sq) := quasiSober_of_limit common_circle_limit

private def Stable (j : Circle → Z) : Prop :=
  ∀ᶠ g : Z ≃ₜ Z in @nhds _ (compactOpenHomeoTopology Z) (Homeomorph.refl Z),
    g '' range j = range j

private theorem stable_of_traces (j : Circle → Z) (hj : Continuous j)
    {U V : Set Z} (hu : IsOpen U) (hv : IsClosed V)
    (ho : ∀ (g : Z ≃ₜ Z) t, g (j t) ∈ range j ↔ g (j t) ∈ U)
    (hc : ∀ (g : Z ≃ₜ Z) t, g (j t) ∈ range j ↔ g (j t) ∈ V) :
    Stable j := by
  let : TopologicalSpace (Z ≃ₜ Z) := compactOpenHomeoTopology Z
  have maps (g : Z ≃ₜ Z) {x : Z} (hx : x ∈ range j) (hg : g x ∈ range j) :
      MapsTo g (range j) (range j) := by
    have h : IsClopen ((g ∘ j) ⁻¹' range j) := by
      have hf := g.continuous.comp hj
      constructor
      · rw [show (g ∘ j) ⁻¹' range j = (g ∘ j) ⁻¹' V from Set.ext (hc g)]
        exact hv.preimage hf
      · rw [show (g ∘ j) ⁻¹' range j = (g ∘ j) ⁻¹' U from Set.ext (ho g)]
        exact hu.preimage hf
    obtain ⟨a, rfl⟩ := hx
    have he := h.eq_univ ⟨a, hg⟩
    rintro _ ⟨b, rfl⟩
    exact (show b ∈ (g ∘ j) ⁻¹' range j by rw [he]; trivial)
  have hcoe : Continuous (fun g : Z ≃ₜ Z ↦ g.toContinuousMap) := continuous_induced_dom
  have heval : Continuous (fun g : Z ≃ₜ Z ↦ g (j 1)) :=
    (continuous_eval_const (F := C(Z, Z)) (j 1)).comp hcoe
  have h₁ := (ho (Homeomorph.refl Z) 1).mp (mem_range_self 1)
  change ∀ᶠ g : Z ≃ₜ Z in 𝓝 (Homeomorph.refl Z), g '' range j = range j
  filter_upwards [(heval.tendsto (Homeomorph.refl Z)) (hu.mem_nhds h₁)] with g hg
  have hp := (ho g 1).mpr hg
  refine Subset.antisymm (maps g (mem_range_self 1) hp).image_subset ?_
  exact fun z hz ↦ ⟨g.symm z, maps g.symm hp (by simp) hz, g.apply_symm_apply z⟩

private theorem closed_v (i : ℤ) (x : Circle) : IsClosed ({v i x} : Set Z) := by
  simpa using (closedEmbedding_v sq i).isClosedMap _ (isClosed_singleton (x := x))

private theorem edge_not_closed (i : ℤ) (x : Circle) : ¬IsClosed ({e i x} : Set Z) := by
  intro h
  have he : v i x ∈ ({e i x} : Set Z) := (left sq i x).mem_closed h rfl
  cases (mem_singleton_iff.mp he)

private theorem CircleMap.stable {j : Circle → Z} (hj : CircleMap j) : Stable j := by
  have closed (g : Z ≃ₜ Z) (x : Z) : IsClosed {g x} ↔ IsClosed {x} := by
    simpa using (g.isClosed_image (s := {x}))
  obtain ⟨i, rfl | rfl⟩ := hj
  · refine stable_of_traces _ (continuous_v sq i) (starAt_open i isOpen_univ)
      (closedEmbedding_v sq i).isClosed_range ?_ (fun _ _ ↦ Iff.rfl)
    intro g t
    have h := (closed g _).mpr (closed_v i t)
    cases he : g (v i t) with
    | v k y => simp [starAt, eq_comm]
    | e k y => exact (edge_not_closed k y (he ▸ h)).elim
  · let V : Set Z := {z | match z with
      | v _ _ => True
      | e k _ => k = i}
    have hv : IsClosed V := by
      apply isOpen_compl_iff.mp
      refine ⟨fun k ↦ ?_, fun k ↦ ?_, ?_, ?_⟩
      · simp [V, preimage]
      · by_cases h : k = i <;> simp [V, preimage, h]
      · simp [V]
      · simp [V]
    refine stable_of_traces _ (continuous_e sq i) (openEmbedding_e sq i).isOpen_range hv
      (fun _ _ ↦ Iff.rfl) ?_
    intro g t
    have h := mt (closed g _).mp (edge_not_closed i t)
    cases he : g (e i t) with
    | v k y => exact (h (he.symm ▸ closed_v k y)).elim
    | e k y => simp [V, eq_comm]

/-- Composition and inversion are continuous for the compact-open topology. -/
theorem circle_compactOpen : CompactOpenHomeoGroup (Zigzag sq) := by
  have := locallyCompact_of_fibre sq
  apply compactOpen_of_stable_compacts
  intro u x hx
  obtain ⟨j, hj, hu⟩ := contains_circle u x hx
  exact ⟨_, hu, isCompact_range hj.embedding.continuous, hj.stable,
    fun _ hy hm ↦ hj.refines hu hx hm hy⟩

end TopologyByExample.Zigzag
