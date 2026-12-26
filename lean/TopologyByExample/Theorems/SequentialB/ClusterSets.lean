/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.Theorems.Compactness

/-!
# Cluster sets of a sequence along sets of integers

Let `d` be a sequence in a compact Hausdorff space `X`. The cluster set of `d` along a set `b` of
integers consists of the points each of whose neighbourhoods contains `d k` for infinitely many `k`
in `b`. If `d` has no convergent subsequence and `b` is infinite, no countable family of continuous
real functions separates the points of the cluster set along `b`. A recursion gives `ω₁` continuous
functions and `ω₁` pairs of points in the cluster set, such that each function separates its own
pair and no later pair. For such a system in a compact set `C`, no countable family of open sets
separates all the pairs of points of `C` which some of the functions separate.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {d : ℕ → X} {b c : Set ℕ}

/-- The cluster set of a sequence along a set `b` of integers: the points each of whose open
neighbourhoods contains `d k` for infinitely many `k ∈ b`. -/
@[expose] def clusterSet (d : ℕ → X) (b : Set ℕ) : Set X :=
  {z | ∀ O, IsOpen O → z ∈ O → {k ∈ b | d k ∈ O}.Infinite}

/-- The sequence `d` has no convergent subsequence. -/
@[expose] def NoConvergentSubsequence (d : ℕ → X) : Prop :=
  ∀ (z : X) (φ : ℕ → ℕ), StrictMono φ → ¬Tendsto (d ∘ φ) atTop (𝓝 z)

/-- Cluster sets are closed. -/
theorem isClosed_clusterSet (d : ℕ → X) (b : Set ℕ) : IsClosed (clusterSet d b) := by
  refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_)
  simp only [clusterSet, mem_compl_iff, mem_ofPred_eq, not_forall, not_infinite] at hz
  obtain ⟨O, hO, hzO, hf⟩ := hz
  exact ⟨O, fun w hw h ↦ h O hO hw hf, hO, hzO⟩

/-- The cluster set grows with the set of integers, up to finite sets. -/
theorem clusterSet_subset_of_finite_diff (h : (b \ c).Finite) :
    clusterSet d b ⊆ clusterSet d c := by
  refine fun _ hz O hO hzO ↦ ((hz O hO hzO).sdiff h).mono ?_
  rintro k ⟨⟨hb, hk⟩, hn⟩
  exact ⟨by_contra fun hc ↦ hn ⟨hb, hc⟩, hk⟩

/-- The cluster set grows with the set of integers. -/
theorem clusterSet_mono (h : b ⊆ c) : clusterSet d b ⊆ clusterSet d c :=
  clusterSet_subset_of_finite_diff (by simp [sdiff_eq_empty.mpr h])

/-- A closed set which contains almost all `d k`, `k ∈ b`, contains the cluster set along `b`. -/
theorem clusterSet_subset_of_isClosed {F : Set X} (hF : IsClosed F)
    (h : {k ∈ b | d k ∉ F}.Finite) : clusterSet d b ⊆ F :=
  fun _ hz ↦ by_contra fun hzF ↦ hz Fᶜ hF.isOpen_compl hzF h

/-- In a compact space the cluster set along an infinite set is not empty. -/
theorem clusterSet_nonempty [CompactSpace X] (hb : b.Infinite) : (clusterSet d b).Nonempty := by
  by_contra hn
  have h (z : X) : ∃ O, IsOpen O ∧ z ∈ O ∧ {k ∈ b | d k ∈ O}.Finite := by
    have hz : z ∉ clusterSet d b := fun hz ↦ hn ⟨z, hz⟩
    simpa only [clusterSet, mem_ofPred_eq, not_forall, not_infinite, exists_prop] using hz
  choose O hO hzO hf using h
  obtain ⟨t, -, ht⟩ := isCompact_univ.elim_nhds_subcover O fun z _ ↦ (hO z).mem_nhds (hzO z)
  refine hb ((t.finite_toSet.biUnion fun z _ ↦ hf z).subset fun k hk ↦ ?_)
  obtain ⟨z, hz, hkz⟩ := mem_iUnion₂.mp (ht (mem_univ (d k)))
  exact mem_iUnion₂.mpr ⟨z, hz, hk, hkz⟩

/-- A subsequence converges if the cluster set along an infinite set has at most one point. -/
theorem NoConvergentSubsequence.not_clusterSet_subset [CompactSpace X]
    (hd : NoConvergentSubsequence d) (hb : b.Infinite) (z : X) : ¬clusterSet d b ⊆ {z} := by
  intro h
  obtain ⟨φ, hφ, hz⟩ := exists_strictMono_tendsto_of_finite (x := d) (a := z) hb fun U hU hzU ↦ by
    by_contra hc
    obtain ⟨w, hw⟩ := clusterSet_nonempty (d := d) hc
    have hwU : w ∈ Uᶜ := clusterSet_subset_of_isClosed hU.isClosed_compl
      (finite_empty.subset (by rintro k ⟨⟨_, hk⟩, hk'⟩; exact hk' hk)) hw
    exact hwU ((h (clusterSet_mono (sep_subset _ _) hw) : w = z) ▸ hzU)
  exact hd z φ hφ hz

/-- Along an infinite set of integers, countably many continuous functions do not separate the
points of the cluster set of a sequence without convergent subsequence. -/
theorem NoConvergentSubsequence.exists_not_determined [CompactSpace X] [T2Space X]
    (hd : NoConvergentSubsequence d) (hb : b.Infinite) {G : Set C(X, ℝ)} (hG : G.Countable) :
    ∃ h : C(X, ℝ), ∃ s ∈ clusterSet d b, ∃ t ∈ clusterSet d b,
      (∀ g ∈ G, g s = g t) ∧ h s ≠ h t := by
  have := hG.to_subtype
  let P : X → G → ℝ := fun x g ↦ g.val x
  have hP : Continuous P := continuous_pi fun g ↦ g.val.continuous
  obtain ⟨φ, hφ, hφb⟩ :=
    extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.mpr hb)
  obtain ⟨w, -, ψ, hψ, hw⟩ := (isCompact_range hP).isSeqCompact
    (x := fun n ↦ P (d (φ n))) fun n ↦ mem_range_self _
  let e : ℕ → ℕ := φ ∘ ψ
  have he : StrictMono e := hφ.comp hψ
  have hcb : range e ⊆ b := range_subset_iff.mpr fun n ↦ hφb _
  have key : ∀ z ∈ clusterSet d (range e), P z = w := by
    intro z hz
    by_contra hne
    obtain ⟨U, V, hU, hV, hzU, hwV, hUV⟩ := t2_separation hne
    have hev : ∀ᶠ n in cofinite, P (d (e n)) ∈ V :=
      Nat.cofinite_eq_atTop ▸ hw.eventually (hV.mem_nhds hwV)
    refine hz (P ⁻¹' U) (hU.preimage hP) hzU ((Finite.image e hev).subset ?_)
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, fun hnV ↦ disjoint_left.mp hUV hn hnV, rfl⟩
  have hci : (range e).Infinite := infinite_range_of_injective he.injective
  obtain ⟨s, hs⟩ := clusterSet_nonempty (d := d) hci
  obtain ⟨t, ht, hts⟩ := not_subset.mp (hd.not_clusterSet_subset hci s)
  obtain ⟨h, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := s)) (isClosed_singleton (x := t))
    (disjoint_singleton.mpr fun h ↦ hts h.symm)
  refine ⟨h, s, clusterSet_mono hcb hs, t, clusterSet_mono hcb ht, fun g hg ↦ ?_, ?_⟩
  · exact congrFun ((key s hs).trans (key t ht).symm) ⟨g, hg⟩
  · rw [h0 rfl, h1 rfl]
    simp

/-- If each countable subset of `T` is in relation to some element of `T`, there is an
`ω₁`-sequence each member of which is in this relation to the set of its predecessors. -/
theorem exists_omegaOne_sequence {T : Type*} (Q : Set T → T → Prop)
    (h : ∀ S : Set T, S.Countable → ∃ t, Q S t) :
    ∃ g : OmegaOne → T, ∀ v, Q (g '' Iio v) (g v) := by
  classical
  obtain ⟨t₀, -⟩ := h ∅ countable_empty
  have h' (S : Set T) : ∃ t, S.Countable → Q S t := by
    by_cases hS : S.Countable
    · exact (h S hS).imp fun _ ht _ ↦ ht
    · exact ⟨t₀, fun hc ↦ (hS hc).elim⟩
  choose F hF using h'
  let step (v : OmegaOne) (f : ∀ u < v, T) : T := F (range fun u : Iio v ↦ f u.val u.property)
  let g : OmegaOne → T := wellFounded_lt.fix step
  refine ⟨g, fun v ↦ ?_⟩
  have hg : g v = F (g '' Iio v) := by
    rw [image_eq_range]
    exact wellFounded_lt.fix_eq step v
  rw [hg]
  exact hF _ ((OmegaOne.countable_Iio v).image g)

/-- Along an infinite set of integers, a sequence without convergent subsequence has `ω₁`
continuous functions and `ω₁` pairs of points of the cluster set, such that each function separates
its own pair and no later pair. -/
theorem NoConvergentSubsequence.exists_functions [CompactSpace X] [T2Space X]
    (hd : NoConvergentSubsequence d) (hb : b.Infinite) :
    ∃ (f : OmegaOne → C(X, ℝ)) (s t : OmegaOne → X), (∀ v, s v ∈ clusterSet d b) ∧
      (∀ v, t v ∈ clusterSet d b) ∧ (∀ u v, u < v → f u (s v) = f u (t v)) ∧
      ∀ v, f v (s v) ≠ f v (t v) := by
  obtain ⟨g, hg⟩ := exists_omegaOne_sequence
    (T := C(X, ℝ) × clusterSet d b × clusterSet d b)
    (fun S r ↦ (∀ q ∈ S, q.1 r.2.1 = q.1 r.2.2) ∧ r.1 r.2.1 ≠ r.1 r.2.2) fun S hS ↦ by
      obtain ⟨h, s, hs, t, ht, hst, hne⟩ := hd.exists_not_determined hb (hS.image Prod.fst)
      exact ⟨⟨h, ⟨s, hs⟩, ⟨t, ht⟩⟩, fun q hq ↦ hst _ (mem_image_of_mem _ hq), hne⟩
  exact ⟨fun v ↦ (g v).1, fun v ↦ (g v).2.1, fun v ↦ (g v).2.2, fun v ↦ (g v).2.1.property,
    fun v ↦ (g v).2.2.property, fun u v huv ↦ (hg v).1 _ (mem_image_of_mem g huv),
    fun v ↦ (hg v).2⟩

/-- Finitely many of the open sets `W n` cover the part of the compact set `C` in the closed set
`F` and miss the point `p`, if each point of this part is separated from `p` by some `W n`. -/
private theorem exists_finset_cover {C F : Set X} (hC : IsCompact C) (hF : IsClosed F)
    {W : ℕ → Set X} (hW : ∀ n, IsOpen (W n)) {p : X} (h : ∀ w ∈ C ∩ F, ∃ n, w ∈ W n ∧ p ∉ W n) :
    ∃ S : Finset ℕ, p ∉ ⋃ n ∈ S, W n ∧ C ∩ F ⊆ ⋃ n ∈ S, W n := by
  obtain ⟨S, hSp, hS⟩ := (hC.inter_right hF).elim_finite_subcover_image
    (b := {n | p ∉ W n}) (c := W) (fun n _ ↦ hW n) fun w hw ↦ by
      obtain ⟨n, hn, hp⟩ := h w hw
      exact mem_iUnion₂.mpr ⟨n, hp, hn⟩
  refine ⟨hS.1.toFinset, ?_, by simpa using hS.2⟩
  simp only [Finite.mem_toFinset, mem_iUnion, not_exists]
  exact fun n hn ↦ hSp hn

/-- Let `f v`, for `v < ω₁`, be continuous functions and let `s v`, `t v` be points of a compact set
`C` such that `f v` separates `s v` from `t v` and from no later pair. No sequence of open sets
separates all the pairs of points of `C` which are separated by some `f v`. -/
theorem not_countably_separated {C : Set X} (hC : IsCompact C) (f : OmegaOne → C(X, ℝ))
    (s t : OmegaOne → X) (hs : ∀ v, s v ∈ C) (ht : ∀ v, t v ∈ C)
    (h : ∀ u v, u < v → f u (s v) = f u (t v)) (hne : ∀ v, f v (s v) ≠ f v (t v))
    (W : ℕ → Set X) (hW : ∀ n, IsOpen (W n)) :
    ¬∀ x ∈ C, ∀ y ∈ C, (∃ v, f v x ≠ f v y) → ∃ n, x ∈ W n ∧ y ∉ W n := by
  intro hsep
  let D : Set (X × X) := {q | q.1 ∈ C ∧ q.2 ∈ C ∧ ∃ v, f v q.1 ≠ f v q.2}
  let E (S : Finset ℕ × Finset ℕ) : Set (X × X) :=
    (C \ ⋃ n ∈ S.1, W n) ×ˢ (C \ ⋃ n ∈ S.2, W n)
  have hE (S) : IsCompact (E S) :=
    (hC.diff (isOpen_biUnion fun n _ ↦ hW n)).prod (hC.diff (isOpen_biUnion fun n _ ↦ hW n))
  have hD : D = ⋃ S ∈ {S | E S ⊆ D}, E S := by
    refine Subset.antisymm ?_ (iUnion₂_subset fun S hS ↦ hS)
    rintro ⟨x, y⟩ ⟨hx, hy, v, hv⟩
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hv
    obtain ⟨S, hxS, hS⟩ := exists_finset_cover hC (hU.preimage (f v).continuous).isClosed_compl hW
      (p := x) fun w hw ↦ hsep w hw.1 x hx ⟨v, fun he ↦ hw.2 (he ▸ hxU : f v w ∈ U)⟩
    obtain ⟨S', hyS, hS'⟩ := exists_finset_cover hC (hV.preimage (f v).continuous).isClosed_compl
      hW (p := y) fun w hw ↦ hsep w hw.1 y hy ⟨v, fun he ↦ hw.2 (he ▸ hyV : f v w ∈ V)⟩
    refine mem_iUnion₂.mpr ⟨(S, S'), ?_, ⟨hx, hxS⟩, hy, hyS⟩
    rintro ⟨x', y'⟩ ⟨⟨hx', hxS'⟩, hy', hyS'⟩
    have h1 : f v x' ∈ U := by_contra fun hn ↦ hxS' (hS ⟨hx', hn⟩)
    have h2 : f v y' ∈ V := by_contra fun hn ↦ hyS' (hS' ⟨hy', hn⟩)
    exact ⟨hx', hy', v, fun he ↦ disjoint_left.mp hUV h1 (he ▸ h2)⟩
  have hL : IsLindelof D := hD ▸
    (to_countable {S | E S ⊆ D}).isLindelof_biUnion fun S _ ↦ (hE S).isLindelof
  obtain ⟨r, hr, hrD⟩ := hL.elim_countable_subcover
    (fun v ↦ {q : X × X | f v q.1 ≠ f v q.2})
    (fun v ↦ isOpen_ne_fun ((f v).continuous.comp continuous_fst)
      ((f v).continuous.comp continuous_snd)) fun q hq ↦ mem_iUnion.mpr hq.2.2
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hr
  obtain ⟨v, hv⟩ := exists_gt a
  obtain ⟨u, hu, huv⟩ := mem_iUnion₂.mp (hrD (show (s v, t v) ∈ D from ⟨hs v, ht v, v, hne v⟩))
  exact huv (h u v ((ha hu).trans_lt hv))

end TopologyByExample
