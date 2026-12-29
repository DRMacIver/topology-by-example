/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DSeven.Cellular
import all TopologyByExample.Cardinals.Inequalities

/-!
# A region of high local density

If some tail has no large cellular family, the union of a maximal disjoint
family of small open sets is small. Its closure is small as well. Beyond
that closure all open subsets are large. Using larger and larger thresholds
in the layers of an exhaustion gives a remainder region where no nonempty
open set is small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.DSeven

open Set Filter Topology Cardinal Function

variable {X : Type} [TopologicalSpace X] {κ μ : Cardinal.{0}} {K : CompactExhaustion X}

/-- Every nonempty open subregion exceeds the prescribed size. -/
def Rich (U : Set X) (μ : Cardinal.{0}) : Prop :=
  IsOpen U ∧ U.Nonempty ∧ ∀ V ⊆ U, IsOpen V → V.Nonempty → μ < #V

theorem region [T2Space X] (s : Scale κ) (hx : κ ≤ #(Rem X))
    (h : ¬ Spacious True K univ κ) (hl : μ < κ) (m : ℕ) :
    ∃ k, ∃ W ⊆ layer K m k, Rich W μ := by
  unfold Spacious at h
  push Not at h
  obtain ⟨A, ha, n, hn⟩ := h
  let cand := {U : Set X | U ⊆ (K n)ᶜ ∧ IsOpen U ∧ U.Nonempty ∧ #U ≤ μ}
  obtain ⟨B, hb, hd, hmax⟩ := Cardinals.exists_maximal_pairwiseDisjoint_subset cand
  have hB : #B < #A := by
    by_contra! hle
    obtain ⟨e⟩ := hle
    let T (a : A) : Set X := (e a).val
    have ht (a) : T a ∈ cand := hb (e a).property
    choose x hx using fun a => (ht a).2.2.1
    have dis : Pairwise (Disjoint on T) := by
      intro a b hab
      exact hd (e a).property (e b).property (mt Subtype.ext (e.injective.ne hab))
    let p : Pack True X A := ⟨x, T, fun _ => (ht _).2.1, hx,
      fun _ _ hne => disjoint_left.mp (dis hne) (hx _), fun _ => dis⟩
    obtain ⟨a, hnot⟩ := hn p
    exact hnot fun _ hy => ⟨trivial, (ht a).1 hy⟩
  have hsmall : #(closure (⋃₀ B)) < κ := by
    apply small_closure s
    refine (mk_sUnion_le B).trans_lt (mul_lt_of_lt s.infinite (hB.trans ha) ?_)
    exact (ciSup_le' fun b => (hb b.property).2.2.2).trans_lt hl
  let F := closure (⋃₀ B)
  obtain ⟨z, hz, hf⟩ : ∃ z ∉ K (max n m), z ∉ F := by
    by_contra! h
    exact hsmall.not_ge ((tail_large K s hx _).trans (mk_le_mk_of_subset
      (show (K (max n m))ᶜ ⊆ F from h)))
  let k := K.find z + 1
  let W := layer K (max n m) k \ F
  have hw : W ⊆ layer K m k := fun _ hy => ⟨fun h' =>
    hy.1.1 (K.subset (le_max_right _ _) h'), hy.1.2⟩
  refine ⟨k, W, hw, (layer_open _ _).sdiff isClosed_closure,
    ⟨z, ⟨hz, K.subset_interior_succ _ (K.mem_find z)⟩, hf⟩, ?_⟩
  intro V hv ho hne
  by_contra! hle
  have hdis (U : Set X) (hu : U ∈ B) : Disjoint V U := disjoint_left.mpr fun _ hy hy' =>
    (hv hy).2 (subset_closure (mem_sUnion_of_mem hy' hu))
  have hc : V ∈ cand := ⟨fun _ hy h' => (hv hy).1.1 (K.subset (le_max_left _ _) h'),
    ho, hne, hle⟩
  obtain ⟨x, hx⟩ := hne
  exact disjoint_left.mp (hdis V (hmax V hc hdis)) hx hx

theorem region_trace [T35Space X] [SigmaCompactSpace X] (s : Scale κ) (hκ : ℵ₀ < κ)
    (hx : κ ≤ #(Rem X)) (h : ¬ Spacious True K univ κ) :
    ∃ W : Set (Rem X), Rich W κ := by
  let P (n : ℕ) (L : Set X) := ∃ U ⊆ L, Rich U #(Iic (s.level n))
  obtain ⟨L, hp, he, hb, -⟩ := select_layers (K := K) (P := P)
    fun n m => region s hx h (s.bound n) m
  choose U hu hr using hp
  let T := ⋃ n, U n
  have ht : IsOpen T := isOpen_iUnion fun n => (hr n).1
  have ht' : (ext T).Nonempty := by
    apply ext_of_escapes K ht
    intro n
    obtain ⟨x, hx⟩ := (hr n).2.1
    exact ⟨x, mem_iUnion.mpr ⟨n, hx⟩, he n (hu n hx)⟩
  refine ⟨ext T, ext_open _, ht', ?_⟩
  rintro O hO ho ⟨p, hpo⟩
  obtain ⟨V, hv, hpv, hvs⟩ := ext_basis ho hpo
  have hvn : (ext (V ∩ T)).Nonempty := by
    rw [ext_inter]
    exact ⟨p, hpv, hO hpo⟩
  refine (lt_size s (large_open s hκ K (hv.inter ht) ?_)).trans_le
    (mk_le_mk_of_subset ((ext_mono inter_subset_left).trans hvs))
  intro m
  by_contra! hl
  obtain ⟨n, hn⟩ := eventually_atTop.mp (s.cofinal hl)
  choose k hk using hb
  let j := (Finset.range (max m n)).sup k
  obtain ⟨x, ⟨hxv, hxt⟩, hxj⟩ := escapes_of_ext K hvn j
  obtain ⟨i, hi⟩ := mem_iUnion.mp hxt
  have hmi : max m n ≤ i := by
    by_contra! hlt
    exact hxj (K.subset (Finset.le_sup (f := k) (Finset.mem_range.mpr hlt)) (hk i (hu i hi)))
  have hs : V ∩ U i ⊆ (V ∩ T) \ K m :=
    fun _ hy => ⟨⟨hy.1, mem_iUnion.mpr ⟨i, hy.2⟩⟩, fun hm =>
      he i (hu i hy.2) (K.subset (le_trans (le_max_left _ _) hmi) hm)⟩
  have hlarge := (hr i).2.2 _ inter_subset_right (hv.inter (hr i).1) ⟨x, hxv, hi⟩
  exact hlarge.not_ge ((mk_le_mk_of_subset hs).trans (hn i ((le_max_right _ _).trans hmi)))

end TopologyByExample.OpenProblems.Resolved.DSeven
