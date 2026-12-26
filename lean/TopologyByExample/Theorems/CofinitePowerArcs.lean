/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteArcCoordinates
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# Arcs in infinite powers of cofinite spaces

One coordinate distinguishes the two endpoints of an arc. Countably many
other coordinates detect the interval topology with the endpoints identified.
Together these coordinates give an embedding into a product of cofinite
neighbourhoods even if the proposed endpoints agree in every other coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal
open scoped unitInterval

namespace TopologyByExample.CofinitePower

variable {X ι : Type*}

open Classical in
private def enlarge (u v : I) (B : Set I) : Set I :=
  if 0 ∈ B then B ∪ Ioi v else if 1 ∈ B then B ∪ Iio u else B

private theorem enlarge_spec {u v : I} (hu : 0 < u) (hv : v < 1)
    (B : countableBasis I) :
    IsOpen (enlarge u v B) ∧ (enlarge u v B).Nonempty ∧
      (0 ∈ enlarge u v B ↔ 1 ∈ enlarge u v B) := by
  have ho := isOpen_of_mem_countableBasis B.property
  have hn := nonempty_of_mem_countableBasis B.property
  unfold enlarge
  split_ifs with h₀ h₁
  · exact ⟨ho.union isOpen_Ioi, hn.mono subset_union_left, iff_of_true (.inl h₀) (.inr hv)⟩
  · exact ⟨ho.union isOpen_Iio, hn.mono subset_union_left, iff_of_true (.inr hu) (.inl h₁)⟩
  · exact ⟨ho, hn, iff_of_false h₀ h₁⟩

private theorem embedding_of_traces {Z : Type*} [TopologicalSpace Z] {f : I → Z}
    (hf : Continuous f) {u v : I} (hu : u < 1) (hv : 0 < v)
    (hL : ∃ U, IsOpen U ∧ f ⁻¹' U = Iio v) (hR : ∃ U, IsOpen U ∧ f ⁻¹' U = Ioi u)
    (hB : ∀ B : countableBasis I, ∃ U, IsOpen U ∧ f ⁻¹' U = enlarge u v B) :
    IsEmbedding f := by
  classical
  have ht {S : Set I} (h : ∃ U, IsOpen U ∧ f ⁻¹' U = S) {x : I} (hx : x ∈ S) :
      S ∈ comap f (𝓝 (f x)) := by
    obtain ⟨U, ho, rfl⟩ := h
    exact mem_comap.mpr ⟨U, ho.mem_nhds hx, Subset.rfl⟩
  apply IsInducing.isEmbedding
  refine isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (tendsto_iff_comap.mp (hf.tendsto x)) (fun U hU ↦ ?_)
  obtain ⟨B, h, hx, hs⟩ := (isBasis_countableBasis I).mem_nhds_iff.mp hU
  by_cases hx₀ : x = 0
  · subst x
    have hb := hB ⟨B, h⟩
    simp only [enlarge, hx, ite_true] at hb
    filter_upwards [ht hb (.inl hx), ht hL hv] with t h₁ h₂
    exact hs (h₁.resolve_right (not_lt.mpr h₂.le))
  by_cases hx₁ : x = 1
  · subst x
    obtain ⟨B', h', hx', hs'⟩ := (isBasis_countableBasis I).mem_nhds_iff.mp
      (inter_mem hU (isClosed_singleton.isOpen_compl.mem_nhds hx₀))
    have h₀ : 0 ∉ B' := fun h ↦ (hs' h).2 rfl
    have hb := hB ⟨B', h'⟩
    simp only [enlarge, h₀, hx', ite_true, ite_false] at hb
    filter_upwards [ht hb (.inl hx'), ht hR hu] with t h₁ h₂
    exact (hs' (h₁.resolve_right (not_lt.mpr h₂.le))).1
  obtain ⟨C, hC, hm, hsub⟩ := (isBasis_countableBasis I).mem_nhds_iff.mp
    (inter_mem hU ((toFinite ({0, 1} : Set I)).isClosed.isOpen_compl.mem_nhds
      (by simp [hx₀, hx₁])))
  have h₀ : 0 ∉ C := fun h ↦ (hsub h).2 (.inl rfl)
  have h₁ : 1 ∉ C := fun h ↦ (hsub h).2 (.inr rfl)
  have hb := hB ⟨C, hC⟩
  simp only [enlarge, h₀, h₁, ite_false] at hb
  exact mem_of_superset (ht hb hm) (hsub.trans inter_subset_left)

/-- Any two different points of a box of cofinite subsets in an infinite
power are the endpoints of an embedded interval inside the box. -/
theorem exists_arc_in_box [Infinite ι] (hX : 𝔠 ≤ #X)
    {U : ι → Set (CofiniteTopology X)} (hU : ∀ i, (U i)ᶜ.Finite)
    {a b : ι → CofiniteTopology X} (ha : ∀ i, a i ∈ U i) (hb : ∀ i, b i ∈ U i)
    (hne : a ≠ b) :
    ∃ f : I → ι → CofiniteTopology X, IsEmbedding f ∧ f 0 = a ∧ f 1 = b ∧
      ∀ t i, f t i ∈ U i := by
  classical
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hne
  obtain ⟨u, hu, hu'⟩ := exists_between (zero_lt_one : (0 : I) < 1)
  obtain ⟨v, huv, hv⟩ := exists_between hu'
  let e : countableBasis I ↪ ({j}ᶜ : Set ι) :=
    (⟨Encodable.encode, Encodable.encode_injective⟩ : countableBasis I ↪ ℕ).trans
      ((finite_singleton j).infinite_compl.natEmbedding _)
  have he (B) : (e B).val ≠ j := (e B).property
  have hj' (i : ι) :
      ∃ f : I → CofiniteTopology X, Continuous f ∧ f 0 = a i ∧ f 1 = b i ∧
        (∀ t, f t ∈ U i) ∧ (i = j → f ⁻¹' {a i} = Iic u ∧ f ⁻¹' {b i} = Ici v) ∧
        ∀ B, i = (e B).val → ∃ V, IsOpen V ∧ f ⁻¹' V = enlarge u v B := by
    by_cases hi : ∃ B, i = (e B).val
    · obtain ⟨B, rfl⟩ := hi
      obtain ⟨ho, hn, hs⟩ := enlarge_spec hu hv B
      obtain ⟨f, hc, h₀, h₁, hm, ht⟩ :=
        exists_open_trace hX (hU _) (ha _) (hb _) ho hn hs
      refine ⟨f, hc, h₀, h₁, hm, fun h ↦ (he B h).elim, fun C h ↦ ?_⟩
      exact e.injective (Subtype.ext h) ▸ ht
    have hd : Disjoint (Iic u) (Ici v) := by
      rw [Set.disjoint_left]
      exact fun t ht ht' ↦ huv.not_ge (le_trans ht' ht)
    obtain ⟨f, hc, h₀, h₁, hm, -, hp, -⟩ := exists_coordinate hX (hU i) (ha i) (hb i)
      isClosed_Iic isClosed_Ici isClosed_empty hd (by simp) (by simp) hu.le hv.le
    exact ⟨f, hc, h₀, h₁, hm, fun h ↦ hp (h.symm ▸ hj), fun B h ↦ (hi ⟨B, h⟩).elim⟩
  choose f hc h₀ h₁ hm hp ht using hj'
  refine ⟨fun t i ↦ f i t, ?_, funext h₀, funext h₁, fun t i ↦ hm i t⟩
  apply embedding_of_traces (continuous_pi hc) hu' (hu.trans huv)
  · refine ⟨(fun z ↦ z j) ⁻¹' {b j}ᶜ, isClosed_singleton.isOpen_compl.preimage
      (continuous_apply j), ?_⟩
    change f j ⁻¹' {b j}ᶜ = Iio v
    rw [preimage_compl, (hp j rfl).2, compl_Ici]
  · refine ⟨(fun z ↦ z j) ⁻¹' {a j}ᶜ, isClosed_singleton.isOpen_compl.preimage
      (continuous_apply j), ?_⟩
    change f j ⁻¹' {a j}ᶜ = Ioi u
    rw [preimage_compl, (hp j rfl).1, compl_Iic]
  intro B
  obtain ⟨V, ho, hV⟩ := ht _ B rfl
  exact ⟨_, ho.preimage (continuous_apply (e B).val), hV⟩

/-- Infinite powers of cofinite spaces of size at least the continuum are arc connected. -/
theorem arcConnected [Infinite ι] (hX : 𝔠 ≤ #X) :
    ArcConnectedSpace (ι → CofiniteTopology X) := by
  refine ⟨fun a b h ↦ ?_⟩
  obtain ⟨f, hf, ha, hb, -⟩ := exists_arc_in_box hX (U := fun _ ↦ univ)
    (by simp) (fun _ ↦ mem_univ _) (fun _ ↦ mem_univ _) h
  exact ⟨⟨⟨f, hf.continuous⟩, ha, hb⟩, hf⟩

/-- Each box of cofinite sets in an infinite power is arc connected. -/
theorem arcConnected_box [Infinite ι] (hX : 𝔠 ≤ #X)
    {U : ι → Set (CofiniteTopology X)} (hU : ∀ i, (U i)ᶜ.Finite) :
    ArcConnectedSpace (univ.pi U) := by
  refine ⟨fun a b h ↦ ?_⟩
  obtain ⟨f, hf, ha, hb, hm⟩ := exists_arc_in_box hX hU
    (fun i ↦ a.property i (mem_univ _)) (fun i ↦ b.property i (mem_univ _))
    (fun he ↦ h (Subtype.ext he))
  let g (t : I) : univ.pi U := ⟨f t, fun i _ ↦ hm t i⟩
  have hg : IsEmbedding g := hf.codRestrict (univ.pi U) (fun t i _ ↦ hm t i)
  exact ⟨⟨⟨g, hg.continuous⟩, Subtype.ext ha, Subtype.ext hb⟩, hg⟩

/-- Infinite powers of cofinite spaces of size at least the continuum are locally
arc connected, even though a single factor contains no arcs. -/
theorem locallyArcConnected [Infinite ι] (hX : 𝔠 ≤ #X) :
    LocallyArcConnectedSpace (ι → CofiniteTopology X) := by
  classical
  refine ⟨fun p U ho hp ↦ ?_⟩
  obtain ⟨s, V, hV, hs⟩ := isOpen_pi_iff.mp ho p hp
  refine ⟨_, isOpen_set_pi s.finite_toSet (fun i hi ↦ (hV i hi).1),
    fun i hi ↦ (hV i hi).2, hs, ?_⟩
  rw [← Set.univ_pi_ite]
  apply arcConnected_box hX
  intro i
  split
  · exact CofiniteTopology.isOpen_iff.mp (hV i ‹_›).1 ⟨_, (hV i ‹_›).2⟩
  · simp

end TopologyByExample.CofinitePower
