/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentLimits
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.LeafBundle008

/-!
# Simultaneous convergence away from a limit set

Use a Fréchet–Urysohn cube to extract a sequence from a member of an
ultrafilter disjoint from its limits. It converges to two specified limits and
none of its terms clusters. In a coherent space this forces directedness of
the limit set whenever it does not itself belong to the ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Simultaneous convergence along a diagonal of a double sequence. A term
above both limits is excluded to ensure the existence of a moving index. -/
@[expose] def SimultaneousDiagonal (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (x y : X) (b : ℕ → ℕ → X),
    (∀ n, Tendsto (b n) atTop (𝓝 x)) → (∀ n, Tendsto (b n) atTop (𝓝 y)) →
    (∀ i j, ¬ (SpecLE x (b i j) ∧ SpecLE y (b i j))) →
    ∃ r c : ℕ → ℕ, Tendsto r atTop atTop ∧
      Tendsto (fun n ↦ b (r n) (c n)) atTop (𝓝 x) ∧
      Tendsto (fun n ↦ b (r n) (c n)) atTop (𝓝 y)

/-- A Fréchet product with a factor admitting a sequence outside the principal
upper set of its limit supplies a diagonal with row numbers tending to infinity. -/
theorem simultaneousDiagonal_of_frechet_prod
    [FrechetUrysohnSpace ((X × X) × Y)] {w : Y} {v : ℕ → Y}
    (hv : Tendsto v atTop (𝓝 w)) (hn : ∀ i, ¬SpecLE w (v i)) :
    SimultaneousDiagonal X := by
  intro x y b hx hy _
  let A := {p : (X × X) × Y | ∃ i j, ((b i j, b i j), v i) = p}
  have hm : ((x, y), w) ∈ closure A := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨V, hv', W, hw, hs⟩ := mem_nhds_prod_iff.mp hu
    obtain ⟨i, hi⟩ := (hv.eventually hw).exists
    obtain ⟨j, hj⟩ := (((hx i).prodMk_nhds (hy i)).eventually hv').exists
    exact ⟨_, hs ⟨hj, hi⟩, i, j, rfl⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hm
  choose r c he using hu
  rw [← show (fun i ↦ ((b (r i) (c i), b (r i) (c i)), v (r i))) = u from funext he] at ht
  refine ⟨r, c, tendsto_atTop.mpr fun N ↦ ?_, ht.fst_nhds.fst_nhds, ht.fst_nhds.snd_nhds⟩
  have ha : ∀ᶠ n in atTop, ∀ i ∈ Iio N, v (r n) ∉ closure ({v i} : Set Y) :=
    (eventually_all_finite (finite_Iio N)).mpr fun i _ ↦
      ht.snd_nhds.eventually (isClosed_closure.isOpen_compl.mem_nhds (hn i))
  exact ha.mono fun n h ↦ le_of_not_gt fun hlt ↦
    h (r n) hlt (subset_closure (mem_singleton _))

/-- One of the two limits supplies a sequence avoiding its principal upper set.
This saves a coordinate over using the square as a second factor. -/
theorem simultaneousDiagonal_of_frechet_cube [FrechetUrysohnSpace ((X × X) × X)] :
    SimultaneousDiagonal X := by
  intro x y b hx hy hn
  have hor : ∃ᶠ n in atTop, ¬SpecLE x (b 0 n) ∨ ¬SpecLE y (b 0 n) :=
    (Eventually.of_forall fun n ↦ not_and_or.mp (hn 0 n)).frequently
  rcases frequently_or_distrib.mp hor with h | h
  · obtain ⟨s, ht, hs⟩ := subseq_forall_of_frequently (hx 0) (p := fun z ↦ ¬SpecLE x z) h
    exact simultaneousDiagonal_of_frechet_prod ht hs x y b hx hy hn
  · obtain ⟨s, ht, hs⟩ := subseq_forall_of_frequently (hy 0) (p := fun z ↦ ¬SpecLE y z) h
    exact simultaneousDiagonal_of_frechet_prod ht hs x y b hx hy hn

private theorem simultaneous_seq [FrechetUrysohnSpace (X × X)] {f : Ultrafilter X}
    {x y : X} (hx : f.toFilter ≤ 𝓝 x) (hy : f.toFilter ≤ 𝓝 y) {A : Set X} (ha : A ∈ f) :
    ∃ s : ℕ → X, (∀ j, s j ∈ A) ∧ Tendsto s atTop (𝓝 x) ∧ Tendsto s atTop (𝓝 y) := by
  let d := fun z : X ↦ (z, z)
  have hm : (x, y) ∈ closure (d '' A) := mem_closure_iff_ultrafilter.mpr
    ⟨f.map d, Ultrafilter.mem_map.mpr (mem_of_superset ha (subset_preimage_image d A)),
      Tendsto.prodMk_nhds (tendsto_id'.mpr hx) (tendsto_id'.mpr hy)⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hm
  choose s hs he using hu
  rw [← show (fun i ↦ (s i, s i)) = u from funext he] at ht
  exact ⟨s, hs, ht.fst_nhds, ht.snd_nhds⟩

/-- Inside a filter member disjoint from the limit set choose simultaneous
approximants with no cluster point among the terms themselves. -/
theorem SimultaneousDiagonal.escape [FrechetUrysohnSpace (X × X)]
    (h : SimultaneousDiagonal X) {f : Ultrafilter X} {K : Set X} (hk : K ∈ f)
    (hmiss : ∀ z ∈ K, ¬ClusterPt z f.toFilter) {x y : X}
    (hx : f.toFilter ≤ 𝓝 x) (hy : f.toFilter ≤ 𝓝 y)
    (hn : ∀ z ∈ K, ¬ (SpecLE x z ∧ SpecLE y z)) :
    ∃ s : ℕ → X, (∀ i, s i ∈ K) ∧ Tendsto s atTop (𝓝 x) ∧ Tendsto s atTop (𝓝 y) ∧
      ∀ i, ¬MapClusterPt (s i) atTop s := by
  have avoid (t : X) : ∃ C ∈ f, IsClosed C ∧ (t ∈ K → t ∉ C) := by
    by_cases ht : t ∈ K
    · obtain ⟨C, hc, ho, hd⟩ := exists_closed_mem_disjoint_of_no_clusterPt
        isCompact_singleton f.toFilter (show ∀ z ∈ ({t} : Set X), ¬ ClusterPt z f.toFilter by
          rintro _ rfl
          exact hmiss _ ht)
      exact ⟨C, hc, ho, fun _ h ↦ disjoint_left.mp hd h (mem_singleton _)⟩
    · exact ⟨univ, univ_mem, isClosed_univ, fun h ↦ (ht h).elim⟩
  choose E he hc he' using avoid
  let A (n : ℕ) (t : Fin n → ℕ → X) := {z ∈ K | ∀ i j : Fin n, z ∈ E (t i j)}
  have mem (n : ℕ) (t : Fin n → ℕ → X) : A n t ∈ f :=
    inter_mem hk (eventually_all.mpr fun i ↦ eventually_all.mpr fun j : Fin n ↦ he (t i j))
  obtain ⟨b, hb⟩ := WSpace.play
    (fun n t ↦ {u : ℕ → X | (∀ j, u j ∈ A n t) ∧
      Tendsto u atTop (𝓝 x) ∧ Tendsto u atTop (𝓝 y)})
    (fun n t ↦ simultaneous_seq hx hy (mem n t))
  obtain ⟨r, c, hr, htx, hty⟩ := h x y b (fun i ↦ (hb i).2.1) (fun i ↦ (hb i).2.2)
    (fun i j ↦ hn _ (((hb i).1 j).1))
  let s := fun n ↦ b (r n) (c n)
  have hs (i : ℕ) : s i ∈ K := ((hb (r i)).1 (c i)).1
  refine ⟨s, hs, htx, hty, fun i hi ↦ ?_⟩
  have hu := (hc (s i)).isOpen_compl.mem_nhds (he' (s i) (hs i))
  obtain ⟨j, hj, hri, hci⟩ := ((mapClusterPt_iff_frequently.mp hi _ hu).and_eventually
    ((hr.eventually (eventually_gt_atTop (r i))).and
      (hr.eventually (eventually_gt_atTop (c i))))).exists
  exact hj (((hb (r j)).1 (c j)).2 ⟨r i, hri⟩ ⟨c i, hci⟩)

/-- The limits are directed when the limit set does not itself belong to the
ultrafilter. Coherence is used on the saturated compact sets supplied by a
single simultaneous sequence. -/
theorem SimultaneousDiagonal.directed_limits [CoherentSpace X]
    [FrechetUrysohnSpace (X × X)] (h : SimultaneousDiagonal X) (f : Ultrafilter X)
    (hf : {p | ClusterPt p f.toFilter} ∉ f) :
    DirectedOn SpecLE {p | ClusterPt p f.toFilter} := by
  intro x hx y hy
  by_contra! hbad
  have hk : IsCompact (saturation {x} ∩ saturation {y}) := CoherentSpace.isCompact_inter _ _
    (isCompact_saturation_singleton x) (isSaturated_saturation _)
    (isCompact_saturation_singleton y) (isSaturated_saturation _)
  rw [saturation_singleton_eq, saturation_singleton_eq] at hk
  obtain ⟨C, hc, hcl, hd⟩ := exists_closed_mem_disjoint_of_no_clusterPt hk f.toFilter
    (fun z hz h ↦ hbad z h hz.1 hz.2)
  obtain ⟨s, hs, htx, hty, hmiss⟩ := h.escape (f := f)
    (inter_mem hc (Ultrafilter.compl_mem_iff_notMem.mpr hf))
    (fun _ h ↦ h.2) (Ultrafilter.clusterPt_iff.mp hx) (Ultrafilter.clusterPt_iff.mp hy)
    (fun _ h ↦ disjoint_left.mp hd h.1)
  let A := fun p ↦ saturation (insert p (range s))
  have hcomp : IsCompact (A x ∩ A y) := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation htx.isCompact_insert_range) (isSaturated_saturation _)
    (IsCompact.saturation hty.isCompact_insert_range) (isSaturated_saturation _)
  have hall (p : X) (i : ℕ) : s i ∈ A p := subset_saturation _ (Or.inr (mem_range_self i))
  obtain ⟨z, hz, hcz⟩ := (hcomp.inter_right hcl).exists_mapClusterPt (f := atTop) (u := s)
    (tendsto_principal.mpr (Eventually.of_forall fun i ↦ ⟨⟨hall x i, hall y i⟩, (hs i).1⟩))
  have above (p : X) (hp : z ∈ A p) : SpecLE p z := by
    obtain ⟨_, (rfl | ⟨i, rfl⟩), he⟩ := mem_saturation_iff.mp hp
    · exact he
    · exact (hmiss i (mapClusterPt_iff_frequently.mpr fun _ hu ↦
        mapClusterPt_iff_frequently.mp hcz _ ((specLE_iff_specializes.mp he) hu))).elim
  exact disjoint_left.mp hd hz.2 ⟨above x hz.1.1, above y hz.1.2⟩

/-- Limit sets of ultrafilters are preirreducible under the diagonal hypothesis,
including when they belong to their ultrafilters. -/
theorem SimultaneousDiagonal.isPreirreducible_limits [CoherentSpace X]
    [FrechetUrysohnSpace (X × X)] (h : SimultaneousDiagonal X) (f : Ultrafilter X) :
    IsPreirreducible {p | ClusterPt p f.toFilter} := by
  rintro U V hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  by_cases hd : {p | ClusterPt p f.toFilter} ∈ f
  · exact nonempty_of_mem (inter_mem hd (inter_mem
      (Ultrafilter.clusterPt_iff.mp hx (hu.mem_nhds hxu))
      (Ultrafilter.clusterPt_iff.mp hy (hv.mem_nhds hyv))))
  obtain ⟨z, hz, hxz, hyz⟩ := h.directed_limits f hd x hx y hy
  exact ⟨z, hz, specLE_iff_forall_isOpen.mp hxz U hu hxu,
    specLE_iff_forall_isOpen.mp hyz V hv hyv⟩

/-- For a quasi-sober coherent space the preirreducibility conclusion gives a
common upper limit for every pair, with no exception. -/
theorem SimultaneousDiagonal.directedUltrafilterLimits [CoherentSpace X] [QuasiSober X]
    [FrechetUrysohnSpace (X × X)] (h : SimultaneousDiagonal X) :
    DirectedUltrafilterLimits X := by
  intro f x y hx hy
  obtain ⟨z, hz⟩ := QuasiSober.sober
    ⟨⟨x, Ultrafilter.clusterPt_iff.mpr hx⟩, h.isPreirreducible_limits f⟩
    isClosed_setOfPred_clusterPt
  refine ⟨z, Ultrafilter.clusterPt_iff.mp hz.mem, ?_, ?_⟩
  · rw [SpecLE, hz.def]
    exact Ultrafilter.clusterPt_iff.mpr hx
  · rw [SpecLE, hz.def]
    exact Ultrafilter.clusterPt_iff.mpr hy

/-- Passing from a Fréchet cube to the square by a graph embedding. -/
theorem frechet_sq_of_frechet_cube [FrechetUrysohnSpace ((X × X) × X)] :
    FrechetUrysohnSpace (X × X) :=
  (isEmbedding_graph (continuous_fst (X := X) (Y := X))).isInducing.frechetUrysohnSpace

/-- Finite products of W-spaces are W-spaces, hence Fréchet–Urysohn. -/
theorem WSpace.frechet_cube [h : WSpace X] : FrechetUrysohnSpace ((X × X) × X) := by
  have : WSpace ((X × X) × X) := (h.prod h).prod h
  exact WSpace.frechet

/-- A core-compact space has compact neighborhoods whenever every convergent
ultrafilter missing its limit set has a greatest limit. -/
theorem locallyCompactSpace_of_greatest_external_limit [CoreCompactSpace X]
    (h : ∀ (f : Ultrafilter X) (D : Set X), D = {p | ClusterPt p f.toFilter} →
      D ∉ f → D.Nonempty → ∃ z ∈ D, ∀ y ∈ D, SpecLE y z) : LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho x hx
    let B := {O : Set X | IsOpen O ∧ WayBelowOpen V O}
    let K := ⋂₀ B
    have hvk : V ⊆ K := fun _ hy _ h ↦ h.2.1 hy
    have hku : K ⊆ U := fun _ hy ↦ hy U ⟨ho, hw⟩
    have way (O : Set X) (h : O ∈ B) : WayBelowOpen K O := by
      obtain ⟨W, hwopen, hvw, hwo⟩ := CoreCompactSpace.interpolate h.1 h.2
      exact WayBelowOpen.mono (fun _ hy ↦ hy W ⟨hwopen, hvw⟩) hwo subset_rfl
    refine ⟨K, mem_of_superset (hv.mem_nhds hxv) hvk, hku.trans hu,
      isCompact_iff_ultrafilter_le_nhds'.mpr ?_⟩
    intro f hf
    let D := {p | ClusterPt p f.toFilter}
    have meet (O : Set X) (h : O ∈ B) : ∃ p ∈ O, p ∈ D := by
      by_contra! hmiss
      obtain ⟨C, hc, _, hd⟩ := CoherentFirstLocal.avoid (way O h) f hmiss
      obtain ⟨_, hzc, hzk⟩ := Filter.nonempty_of_mem
        (inter_mem hc hf : C ∩ K ∈ f.toFilter)
      exact disjoint_left.mp hd hzc hzk
    by_cases hd : D ∈ f
    · obtain ⟨z, hzk, hzd⟩ := Filter.nonempty_of_mem
        (inter_mem hf hd : K ∩ D ∈ f.toFilter)
      exact ⟨z, hzk, Ultrafilter.clusterPt_iff.mp hzd⟩
    obtain ⟨p, _, hp⟩ := meet U ⟨ho, hw⟩
    obtain ⟨q, hq, hle⟩ := h f D rfl hd ⟨p, hp⟩
    refine ⟨q, ?_, Ultrafilter.clusterPt_iff.mp hq⟩
    intro O hO
    obtain ⟨z, hz, hzd⟩ := meet O hO
    exact specLE_iff_forall_isOpen.mp (hle z hzd) O hO.1 hz

/-- A simultaneous diagonal gives the greatest external limit in a coherent d-space. -/
theorem SimultaneousDiagonal.locallyCompactSpace [CoherentSpace X] [CoreCompactSpace X]
    [DSpace X] [FrechetUrysohnSpace (X × X)] (h : SimultaneousDiagonal X) :
    LocallyCompactSpace X := by
  apply locallyCompactSpace_of_greatest_external_limit
  rintro f _ rfl hf hn
  obtain ⟨z, hz, hm⟩ := DSpace.exists_lub_and_mem_closure _ hn (h.directed_limits f hf)
  exact ⟨z, isClosed_setOfPred_clusterPt.closure_subset hm, hz.1⟩

/-- A coherent core-compact d-space with Fréchet–Urysohn cube is locally compact. -/
theorem locallyCompactSpace_of_frechet_cube [CoherentSpace X] [CoreCompactSpace X]
    [DSpace X] [FrechetUrysohnSpace ((X × X) × X)] : LocallyCompactSpace X := by
  have : FrechetUrysohnSpace (X × X) := frechet_sq_of_frechet_cube
  exact simultaneousDiagonal_of_frechet_cube.locallyCompactSpace

/-- A coherent core-compact d-space that is a W-space is locally compact. -/
theorem locallyCompactSpace_of_coherent_coreCompact_dSpace_wSpace
    [CoherentSpace X] [CoreCompactSpace X] [DSpace X] [WSpace X] :
    LocallyCompactSpace X := by
  have : FrechetUrysohnSpace ((X × X) × X) := WSpace.frechet_cube
  exact locallyCompactSpace_of_frechet_cube

end TopologyByExample
