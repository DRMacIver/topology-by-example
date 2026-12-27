/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TotallyCountablyCompact
import Mathlib.Tactic.TypeStar

/-!
# Products with totally countably compact factors

Given a cluster point of a projected sequence, restrict its index
filter by the neighbourhoods of that point. A compact set in the
other factor supplies a simultaneous cluster point. Repeated thinning
also gives total countable compactness for countable products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.TotallyCountablyCompactSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A cluster point in one coordinate lifts across a compact set in the other. -/
theorem lift_cluster {u : ℕ → X} {v : ℕ → Y} {x : X} (hx : MapClusterPt x atTop u)
    {K : Set Y} (hk : IsCompact K) (hv : ∀ n, v n ∈ K) :
    ∃ y, MapClusterPt (x, y) atTop (fun n ↦ (u n, v n)) := by
  let L := comap u (𝓝 x) ⊓ (atTop : Filter ℕ)
  have : L.NeBot := neBot_inf_comap_iff_map'.mpr hx
  have ht : Tendsto u L (𝓝 x) := tendsto_iff_comap.mpr inf_le_left
  obtain ⟨y, -, hy⟩ := hk.exists_mapClusterPt_of_frequently (l := L) (f := v)
    (Eventually.of_forall hv).frequently
  refine ⟨y, mapClusterPt_iff_frequently.mpr fun W hw ↦ ?_⟩
  obtain ⟨A, B, ha, hxa, hb, hyb, hsub⟩ := mem_nhds_prod_iff'.mp hw
  have h := (mapClusterPt_iff_frequently.mp hy B (hb.mem_nhds hyb)).and_eventually
    (ht.eventually (ha.mem_nhds hxa))
  exact (h.filter_mono inf_le_right).mono fun n hn ↦ hsub ⟨hn.2, hn.1⟩

/-- A countably compact space times a totally countably compact space is countably compact. -/
theorem prod_countablyCompact (hx : CountablyCompactSpace X) (hy : TotallyCountablyCompactSpace Y) :
    CountablyCompactSpace (X × Y) := by
  refine ⟨IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_⟩
  obtain ⟨K, hk, φ, hφ, hv⟩ := iff_subseq.mp hy (Prod.snd ∘ u)
  have hc := isCountablyCompact_univ_iff.mpr hx
  obtain ⟨x, -, h⟩ := hc.seq_clusterPt (Prod.fst ∘ u ∘ φ) (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨y, hy⟩ := lift_cluster (v := Prod.snd ∘ u ∘ φ) h hk hv
  exact ⟨(x, y), mem_univ _, .of_comp hφ.tendsto_atTop hy⟩

/-- Total countable compactness of a binary product. -/
theorem prod (hx : TotallyCountablyCompactSpace X) (hy : TotallyCountablyCompactSpace Y) :
    TotallyCountablyCompactSpace (X × Y) := by
  intro u
  obtain ⟨K, hk, φ, hφ, hv⟩ := iff_subseq.mp hy (Prod.snd ∘ u)
  obtain ⟨L, hl, hi⟩ := hx (Prod.fst ∘ u ∘ φ)
  exact ⟨_, hl.prod hk, hφ.tendsto_atTop.frequently
    (hi.mono fun n hn ↦ ⟨hn, hv n⟩)⟩

/-- Projecting onto the factors gives the converse for nonempty spaces. -/
theorem prod_iff [Nonempty X] [Nonempty Y] : TotallyCountablyCompactSpace (X × Y) ↔
    TotallyCountablyCompactSpace X ∧ TotallyCountablyCompactSpace Y :=
  ⟨fun h ↦ ⟨h.image continuous_fst Prod.fst_surjective, h.image continuous_snd Prod.snd_surjective⟩,
    fun ⟨hx, hy⟩ ↦ hx.prod hy⟩

/-- A disjoint sum of two spaces is totally countably compact exactly when both are. -/
theorem sum_iff : TotallyCountablyCompactSpace (X ⊕ Y) ↔
    TotallyCountablyCompactSpace X ∧ TotallyCountablyCompactSpace Y := by
  refine ⟨fun h ↦ ⟨h.preimage IsClosedEmbedding.inl.isProperMap,
    h.preimage IsClosedEmbedding.inr.isProperMap⟩, fun ⟨hx, hy⟩ u ↦ ?_⟩
  have hi : ∃ᶠ n in atTop, (∃ x, Sum.inl x = u n) ∨ (∃ y, Sum.inr y = u n) := by
    refine (Eventually.of_forall fun n ↦ ?_).frequently
    cases u n <;> simp
  rcases frequently_or_distrib.mp hi with hi | hi
  · obtain ⟨φ, hφ, hm⟩ := extraction_of_frequently_atTop hi
    choose v hv using hm
    obtain ⟨K, hk, hv'⟩ := hx v
    exact ⟨_, hk.image continuous_inl, hφ.tendsto_atTop.frequently
      (hv'.mono fun n hn ↦ ⟨_, hn, hv n⟩)⟩
  obtain ⟨φ, hφ, hm⟩ := extraction_of_frequently_atTop hi
  choose v hv using hm
  obtain ⟨K, hk, hv'⟩ := hy v
  exact ⟨_, hk.image continuous_inr, hφ.tendsto_atTop.frequently
    (hv'.mono fun n hn ↦ ⟨_, hn, hv n⟩)⟩

/-- Thin the indices of a sequence while retaining infinitely many visits to a compact set. -/
theorem thin (h : TotallyCountablyCompactSpace X) (u : ℕ → X)
    {S : Set ℕ} (hs : S.Infinite) :
    ∃ K : Set X, IsCompact K ∧ {n ∈ S | u n ∈ K}.Infinite := by
  let e := hs.natEmbedding S
  obtain ⟨K, hk, hi⟩ := h (fun n ↦ u (e n))
  have h' := Nat.frequently_atTop_iff_infinite.mp hi
  refine ⟨K, hk, (h'.image (Subtype.val_injective.comp e.injective).injOn).mono ?_⟩
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨(e n).property, hn⟩

/-- Total countable compactness is preserved under countable products. -/
theorem pi {A : ℕ → Type*} [∀ i, TopologicalSpace (A i)]
    (h : ∀ i, TotallyCountablyCompactSpace (A i)) : TotallyCountablyCompactSpace (∀ i, A i) := by
  intro u
  let P := {S : Set ℕ // S.Infinite}
  choose C hc hi using fun (i : ℕ) (S : P) ↦ (h i).thin (fun n ↦ u n i) S.property
  let S (n : ℕ) : P := Nat.rec ⟨univ, infinite_univ⟩ (fun i T ↦ ⟨_, hi i T⟩) n
  have ha : Antitone (fun n ↦ (S n).val) := antitone_nat_of_succ_le fun _ _ hx ↦ hx.1
  choose g hg hgt using fun n ↦ (S (n + 1)).property.exists_gt n
  let K (i : ℕ) := C i (S i) ∪ (fun n ↦ u (g n) i) '' Iio i
  have hk (i) : IsCompact (K i) :=
    (hc i (S i)).union (((finite_Iio i).image _).isCompact)
  have ht : Tendsto g atTop atTop := tendsto_atTop_mono (fun n ↦ (hgt n).le) tendsto_id
  refine ⟨_, isCompact_univ_pi hk, ht.frequently (Eventually.of_forall ?_).frequently⟩
  intro n i _
  rcases le_or_gt i n with hle | hlt
  · have hm : g n ∈ (S (i + 1)).val := ha (Nat.succ_le_succ hle) (hg n)
    exact .inl hm.2
  exact .inr ⟨n, hlt, rfl⟩

/-- Countable powers preserve and reflect total countable compactness. -/
theorem power_iff : TotallyCountablyCompactSpace (ℕ → X) ↔ TotallyCountablyCompactSpace X :=
  ⟨fun h ↦ h.image (continuous_apply 0) (fun x ↦ ⟨fun _ ↦ x, rfl⟩), fun h ↦ pi fun _ ↦ h⟩

end TopologyByExample.TotallyCountablyCompactSpace
