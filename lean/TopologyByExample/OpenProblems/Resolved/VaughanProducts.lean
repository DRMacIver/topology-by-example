/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.Theorems.CompactUltrafilterSelection
import TopologyByExample.Theorems.TowerUltrafilterPoints

/-!
# Two applications of free ultrafilters under CH

For each coordinate, use the dense family of infinite sets of indices along which the
coordinate sequence converges. A single free ultrafilter can meet all these families
when there are at most 𝔱 coordinates. The weak Novák number of the remainder is at most
the continuum by choosing one point from each nonempty basic clopen set.

In the remainder itself, a tower gives a point distinguished by a chain of clopen
sets. These sets define an operation continuous wherever one input is this point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.VaughanProducts

open Opit1SetTheoretic TowerUltrafilter CardinalCharacteristics

private theorem no_isolated (p : BetaNatRemainder) : IsNowhereDense {p} := by
  rw [IsNowhereDense, isClosed_singleton.closure_eq]
  refine eq_empty_iff_forall_notMem.mpr fun q hq ↦ ?_
  obtain ⟨A, ha, hs⟩ := exists_basicClopen_subset isOpen_interior hq
  obtain ⟨B, hb, hi, hk⟩ := exists_infinite_subset_infinite_sdiff
    ((ultrafilter_le_cofinite_iff _).mp q.property _ ha)
  have uniq (r : BetaNatRemainder) (hr : A ∈ r.val) : r = p := interior_subset (hs hr)
  obtain ⟨r, hr⟩ := BetaNatPerm.exists_mem_of_infinite hi
  obtain ⟨s, ht⟩ := BetaNatPerm.exists_mem_of_infinite hk
  have he : r = s := (uniq r (mem_of_superset hr hb)).trans
    (uniq s (mem_of_superset ht sdiff_subset)).symm
  subst r
  exact s.val.compl_mem_iff_notMem.mp (mem_of_superset ht (sdiff_subset_compl _ _)) hr

private theorem small :
    sInf {κ : Cardinal.{0} | ∃ F : Set (Set BetaNatRemainder),
      (∀ A ∈ F, IsNowhereDense A) ∧ Dense (⋃₀ F) ∧ #F = κ} ≤ 𝔠 := by
  let I := {A : Set ℕ // A.Infinite}
  choose p hp using fun A : I ↦ BetaNatPerm.exists_mem_of_infinite A.property
  let U (A : I) : Set BetaNatRemainder := {p A}
  refine le_trans (b := #(range U)) (csInf_le' ⟨range U, ?_, ?_, rfl⟩)
    (mk_range_le.trans ((mk_le_of_injective (Subtype.val_injective (p := Set.Infinite))).trans_eq
      mk_set_nat))
  · rintro _ ⟨A, rfl⟩
    exact no_isolated _
  refine dense_iff_inter_open.mpr fun V hv ⟨q, hq⟩ ↦ ?_
  obtain ⟨A, ha, hs⟩ := exists_basicClopen_subset hv hq
  let i : I := ⟨A, (ultrafilter_le_cofinite_iff _).mp q.property _ ha⟩
  exact ⟨p i, hs (hp i), mem_sUnion_of_mem (show p i ∈ U i from rfl) (mem_range_self i)⟩

private theorem product {ι : Type} (X : ι → Type) [∀ i, TopologicalSpace (X i)]
    (hsize : #ι ≤ towerNumber) (hk : ∀ i, SeqCompactSpace (X i)) :
    CountablyCompactSpace (∀ i, X i) := by
  refine ⟨isCountablyCompact_iff_seq_clusterPt.mpr fun u _ ↦ ?_⟩
  let D (i : ι) : Set (Set ℕ) :=
    {B | ∃ x : X i, ∀ V ∈ 𝓝 x, B ⊆* {n | u n i ∈ V}}
  have hd (i : ι) (A : Set ℕ) (ha : A.Infinite) :
      ∃ B ⊆ A, B.Infinite ∧ B ∈ D i := by
    let f := Nat.nth (· ∈ A)
    have hf : StrictMono f := Nat.nth_strictMono ha
    have := hk i
    obtain ⟨x, g, hg, ht⟩ := SeqCompactSpace.tendsto_subseq (fun n ↦ u (f n) i)
    refine ⟨range (f ∘ g), range_subset_iff.mpr fun n ↦ Nat.nth_mem_of_infinite ha (g n),
      infinite_range_of_injective (hf.comp hg).injective, x, fun V hv ↦ ?_⟩
    obtain ⟨N, hn⟩ := eventually_atTop.1 (ht.eventually (show ∀ᶠ y in 𝓝 x, y ∈ V from hv))
    apply almostSubset_iff.mpr
    refine ((finite_Iio N).image (f ∘ g)).subset ?_
    rintro _ ⟨⟨n, rfl⟩, h⟩
    exact ⟨n, lt_of_not_ge fun hle ↦ h (hn n hle), rfl⟩
  obtain ⟨p, hp, hm⟩ := meetsDenseFamilies_towerNumber ι hsize D hd
  have lim (i : ι) : ∃ x : X i, Tendsto (fun n ↦ u n i) (p : Filter ℕ) (𝓝 x) := by
    obtain ⟨B, hb, x, hx⟩ := hm i
    exact ⟨x, fun V hv ↦ mem_of_almostSubset (V := ⟨p, hp⟩) hb (hx V hv)⟩
  choose x hx using lim
  have ht : Tendsto u (p : Filter ℕ) (𝓝 x) := tendsto_pi_nhds.mpr hx
  exact ⟨x, mem_univ _, ht.mapClusterPt.mono (Nat.cofinite_eq_atTop ▸ hp)⟩

/-- TBE-OP-1702 holds under CH. -/
public theorem op1702 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    VaughanProductOfDistributivityManySeqCompactCountablyCompact := by
  intro ι X _ h hs
  exact product X ((h.trans_le small).trans (ch.trans_le aleph_one_le_towerNumber))
    (fun i ↦ (hs i).2)


open RecentProgress3Part1

private theorem twist {X I : Type} [TopologicalSpace X] [LinearOrder I] (p : X)
    (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ∀ i, IsOpen (U i)ᶜ)
    (hd : ∀ i j, i < j → U j ⊂ U i) (he : ⋂ i, U i = {p}) :
    IsPointContinuouslyTwistableAt p := by
  classical
  let m (z : X × X) := if ∃ i, z.1 ∉ U i ∧ z.2 ∈ U i then z.1 else z.2
  have left {i} {x y : X} (hx : x ∉ U i) (hy : y ∈ U i) : m (x, y) = x :=
    ite_eq_left ⟨i, hx, hy⟩
  have right {i} {x y : X} (hx : x ∈ U i) (hy : y ∉ U i) : m (x, y) = y := by
    apply ite_eq_right
    rintro ⟨j, hx', hy'⟩
    rcases lt_trichotomy j i with h | rfl | h
    · exact hx' ((hd j i h).1 hx)
    · exact hx' hx
    exact hy ((hd i j h).1 hy')
  have hp (i) : p ∈ U i := mem_iInter.mp (he.symm ▸ mem_singleton p) i
  have index (x : X) (h : x ≠ p) : ∃ i, x ∉ U i := by
    by_contra! hm
    exact h (show x ∈ ({p} : Set X) by rw [← he]; exact mem_iInter.mpr hm)
  have pp : m (p, p) = p := by simp [m]
  refine ⟨m, fun x ↦ ?_, fun x ↦ ?_⟩
  · by_cases h : x = p
    · subst x
      exact ⟨pp, pp⟩
    obtain ⟨i, hi⟩ := index x h
    exact ⟨right (hp i) hi, left hi (hp i)⟩
  by_cases h : x = p
  · subst x
    suffices hh : ContinuousAt m (p, p) from ⟨hh, hh⟩
    rw [ContinuousAt, pp]
    intro V hv
    rw [Filter.mem_map]
    refine mem_of_superset (prod_mem_nhds hv hv) fun z hz ↦ ?_
    change m z ∈ V
    unfold m
    split
    · exact hz.1
    exact hz.2
  obtain ⟨i, hi⟩ := index x h
  have hpi := (ho i).mem_nhds (hp i)
  have hxi := (hc i).mem_nhds hi
  exact ⟨continuousAt_snd.congr_of_eventuallyEq
    (Filter.eventually_of_mem (prod_mem_nhds hpi hxi) fun _ hz ↦ right hz.1 hz.2),
    continuousAt_fst.congr_of_eventuallyEq
    (Filter.eventually_of_mem (prod_mem_nhds hxi hpi) fun _ hz ↦ left hz.1 hz.2)⟩

/-- TBE-OP-3451 under CH, using a chain point in the remainder. -/
public theorem op3451 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatRemainderPointContinuouslyTwistableZfc := by
  have ht : towerNumber = 𝔠 := le_antisymm towerNumber_le_continuum
    (ch.trans_le aleph_one_le_towerNumber)
  obtain ⟨_, _, A, _, h, -⟩ := TowerUltrafilter.exists_pair ht
  obtain ⟨ho, hd, he⟩ := h.chain
  refine ⟨h.point, twist _ _ ho (fun i ↦ ?_) hd he⟩
  have eq : (basicClopen (A i))ᶜ = basicClopen (A i)ᶜ := by
    ext p
    exact p.val.compl_mem_iff_notMem.symm
  rw [eq]
  exact isOpen_basicClopen _

end TopologyByExample.OpenProblems.Resolved.VaughanProducts
