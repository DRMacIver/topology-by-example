/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.FirstCountableNormalCwhSingular
import all TopologyByExample.OpenProblems.Resolved.MooreSquare
import TopologyByExample.Theorems.LindelofCharacterBound
import TopologyByExample.OpenProblems.Resolved.CharacterCwh

/-!
# Discrete families of compact sets under diamond for stationary systems

Assume Fleissner's diamond for stationary systems and the generalized continuum hypothesis, both of
which hold in the constructible universe. Then every discrete family of compact sets in a normal
first countable `T₁` space can be separated by pairwise disjoint open sets.

Collapse each member of the family to a point. The quotient map is closed, so the quotient is a
normal `T₁` space. A compact first countable Hausdorff space has at most `𝔠 = ℵ₁` points, and
finite unions of basic neighbourhoods of its points form a base at a compact set. So the points of
the quotient have neighbourhood bases of size at most `ℵ₁`, and Fleissner's theorem separates the
points that come from the compact sets.

## References

* W. G. Fleissner, *Normal Moore spaces in the constructible universe*, Proc. Amer. Math. Soc. 46
  (1974), 294–298.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CompactCwh

open MooreSquare

/-- Neighbourhoods of the points of a closed quotient with compact fibres of size at most the
continuum, indexed by finite sets of pairs. -/
private theorem exists_base {X Q : Type} [TopologicalSpace X] [TopologicalSpace Q]
    [FirstCountableTopology X] [T2Space X] {q : X → Q} (hq : Continuous q)
    (hs : Function.Surjective q) (hmap : IsClosedMap q) (hk : ∀ y, IsCompact (q ⁻¹' {y})) :
    ∃ N : Q → Finset (ℝ × ℕ) → Set Q, (∀ y w, IsOpen (N y w)) ∧ (∀ y w, y ∈ N y w) ∧
      ∀ y O, IsOpen O → y ∈ O → ∃ w, N y w ⊆ O := by
  classical
  have hinj (y : Q) : Nonempty (q ⁻¹' {y} ↪ ℝ) := by
    have := isCompact_iff_compactSpace.mp (hk y)
    rw [← Cardinal.le_def, Cardinal.mk_real]
    exact CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof
  let i y := (hinj y).some
  choose B hB using fun x : X ↦ (𝓝 x).exists_antitone_basis
  let U (y : Q) (w : Finset (ℝ × ℕ)) : Set X :=
    ⋃ (x : q ⁻¹' {y}) (n : ℕ) (_ : (i y x, n) ∈ w), interior (B x n)
  have hU y w : IsOpen (U y w) :=
    isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_interior
  let N (y : Q) (w : Finset (ℝ × ℕ)) : Set Q :=
    if q ⁻¹' {y} ⊆ U y w then (q '' (U y w)ᶜ)ᶜ else univ
  refine ⟨N, fun y w ↦ ?_, fun y w ↦ ?_, fun y O hO hy ↦ ?_⟩
  · dsimp only [N]
    split_ifs
    · exact (hmap _ (hU y w).isClosed_compl).isOpen_compl
    · exact isOpen_univ
  · dsimp only [N]
    split_ifs with h
    · rintro ⟨x, hx, he⟩
      exact hx (h he)
    · trivial
  · have hex (x : q ⁻¹' {y}) : ∃ n, B x n ⊆ q ⁻¹' O := by
      obtain ⟨n, hn⟩ := (hB x).mem_iff.1 ((hO.preimage hq).mem_nhds
        (show q x ∈ O by rw [show q x = y from x.property]; exact hy))
      exact ⟨n, hn⟩
    choose n hn using hex
    obtain ⟨t, ht⟩ := (hk y).elim_finite_subcover (fun x : q ⁻¹' {y} ↦ interior (B x (n x)))
      (fun _ ↦ isOpen_interior) fun x hx ↦ mem_iUnion.mpr
        ⟨⟨x, hx⟩, mem_interior_iff_mem_nhds.mpr ((hB x).mem _)⟩
    let w := t.image fun x ↦ (i y x, n x)
    have hsub : q ⁻¹' {y} ⊆ U y w := by
      intro x hx
      obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (ht hx)
      exact mem_iUnion.mpr ⟨z, mem_iUnion₂.mpr
        ⟨n z, Finset.mem_image.mpr ⟨z, hz, rfl⟩, hxz⟩⟩
    have hUO : U y w ⊆ q ⁻¹' O := by
      intro x hx
      obtain ⟨z, hx⟩ := mem_iUnion.mp hx
      obtain ⟨m, hm, hx⟩ := mem_iUnion₂.mp hx
      obtain ⟨z', -, he⟩ := Finset.mem_image.mp hm
      obtain rfl : z' = z := (i y).injective (congrArg Prod.fst he)
      obtain rfl : n z' = m := congrArg Prod.snd he
      exact hn z' (interior_subset hx)
    refine ⟨w, ?_⟩
    intro z hz
    simp only [N, hsub, ite_true, mem_compl_iff, mem_image, not_exists, not_and] at hz
    obtain ⟨x, rfl⟩ := hs z
    by_contra hx
    exact hz x (fun hx' ↦ hx (hUO hx')) rfl

/-- Under diamond for stationary systems and the generalized continuum hypothesis, a discrete
family of compact sets in a normal first countable `T₁` space can be separated by pairwise disjoint
open sets. -/
public theorem exists_separation {X ι : Type} [TopologicalSpace X] {K : ι → Set X}
    [T1Space X] [NormalSpace X] [FirstCountableTopology X]
    (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0})
    (hc : ∀ i, IsCompact (K i)) (hK : ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧
      ∀ i j, (U ∩ K i).Nonempty → (U ∩ K j).Nonempty → i = j) :
    ∃ O : ι → Set X, (∀ i, IsOpen (O i)) ∧ (∀ i, K i ⊆ O i) ∧
      Pairwise fun i j ↦ Disjoint (O i) (O j) := by
  classical
  have hd := pairwise_disjoint hK
  have hcl i := (hc i).isClosed
  let Q := Quotient (glue hd)
  let q : X → Q := Quotient.mk (glue hd)
  have hq : Continuous q := continuous_quot_mk
  have hs : Function.Surjective q := Quotient.mk_surjective
  have heq {x y : X} : q x = q y ↔ x = y ∨ ∃ i, x ∈ K i ∧ y ∈ K i := Quotient.eq (r := glue hd)
  have hmap : IsClosedMap q := by
    intro C hC
    refine isQuotientMap_quot_mk.isClosed_preimage.mp ?_
    have : q ⁻¹' (q '' C) = C ∪ ⋃ i : {i | (K i ∩ C).Nonempty}, K i := by
      ext x
      simp only [mem_preimage, mem_image, mem_union, mem_iUnion]
      constructor
      · rintro ⟨y, hy, he⟩
        obtain rfl | ⟨i, hi, hx⟩ := heq.mp he
        · exact .inl hy
        · exact .inr ⟨⟨i, y, hi, hy⟩, hx⟩
      · rintro (hx | ⟨⟨i, y, hi, hy⟩, hx⟩)
        · exact ⟨x, hx, rfl⟩
        · exact ⟨y, hy, heq.mpr (.inr ⟨i, hi, hx⟩)⟩
    change IsClosed (q ⁻¹' (q '' C))
    rw [this]
    exact hC.union (isClosed_iUnion_sub hcl hK _)
  have hT1 : T1Space Q := ⟨hs.forall.mpr fun x ↦ by
    simpa using hmap _ (isClosed_singleton (x := x))⟩
  have hN : NormalSpace Q := by
    refine ⟨fun s t hs' ht hst ↦ separatedNhds_iff_disjoint.mpr ?_⟩
    rw [← disjoint_comap_iff hs, hmap.comap_nhdsSet_eq hq, hmap.comap_nhdsSet_eq hq]
    exact separatedNhds_iff_disjoint.mp
      (normal_separation (hs'.preimage hq) (ht.preimage hq) (hst.preimage q))
  have hk : ∀ y, IsCompact (q ⁻¹' {y}) := by
    refine hs.forall.mpr fun x ↦ ?_
    by_cases hx : ∃ i, x ∈ K i
    · obtain ⟨i, hi⟩ := hx
      convert hc i
      ext y
      rw [mem_preimage, mem_singleton_iff, heq]
      constructor
      · rintro (rfl | ⟨j, hy, hx⟩)
        · exact hi
        · obtain rfl : i = j := by
            by_contra hne
            exact disjoint_left.mp (hd hne) hi hx
          exact hy
      · exact fun hy ↦ .inr ⟨i, hy, hi⟩
    · convert isCompact_singleton (x := x)
      ext y
      rw [mem_preimage, mem_singleton_iff, heq, mem_singleton_iff, or_iff_left_iff_imp]
      rintro ⟨i, -, hi⟩
      exact (hx ⟨i, hi⟩).elim
  obtain ⟨N, hNo, hNx, hN⟩ := exists_base hq hs hmap hk
  have hcard : #(Finset (ℝ × ℕ)) ≤ ℵ₁ := by
    have h1 : #(ℝ × ℕ) = 𝔠 := by simp [Cardinal.mk_real]
    rw [Cardinal.mk_finset_of_infinite, h1, ← two_power_aleph0, h.2 _ le_rfl, succ_aleph0]
  have hD J := hmap _ (isClosed_iUnion_sub hcl hK J)
  obtain ⟨U, hU, hsep⟩ := CharacterCwh.isPointSeparated h.1 h.2
    hcard hNo hNx hN (hD univ) (isDiscrete_iff_forall_mem_exists_isOpen.mpr <| by
      rintro _ ⟨x, hx, rfl⟩
      obtain ⟨⟨i, _⟩, hi⟩ := mem_iUnion.mp hx
      refine ⟨_, (hD {i}ᶜ).isOpen_compl, ?_⟩
      ext y
      simp only [mem_inter_iff, mem_compl_iff, mem_image, mem_iUnion, mem_singleton_iff]
      constructor
      · rintro ⟨hy, z, ⟨⟨j, _⟩, hz⟩, rfl⟩
        obtain rfl | hne := eq_or_ne j i
        · exact heq.mpr (.inr ⟨j, hz, hi⟩)
        · exact (hy ⟨z, ⟨⟨j, hne⟩, hz⟩, rfl⟩).elim
      · rintro rfl
        refine ⟨?_, x, ⟨⟨i, trivial⟩, hi⟩, rfl⟩
        rintro ⟨z, ⟨⟨j, hne⟩, hz⟩, he⟩
        obtain rfl | ⟨k, hk, hk'⟩ := heq.mp he
        · exact disjoint_left.mp (hd hne) hz hi
        · obtain rfl : j = k := by
            by_contra hn
            exact disjoint_left.mp (hd hn) hz hk
          exact disjoint_left.mp (hd hne) hk' hi)
  refine ⟨fun i ↦ ⋃ x ∈ K i, q ⁻¹' U (q x), fun i ↦ isOpen_biUnion fun x hx ↦
    (hU _ ⟨x, mem_iUnion.mpr ⟨⟨i, trivial⟩, hx⟩, rfl⟩).1.preimage hq,
    fun i x hx ↦ mem_biUnion hx
      (hU _ ⟨x, mem_iUnion.mpr ⟨⟨i, trivial⟩, hx⟩, rfl⟩).2, fun i j hij ↦ ?_⟩
  refine disjoint_left.mpr fun z hz hw ↦ ?_
  obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp hz
  obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp hw
  refine disjoint_left.mp (hsep ⟨x, mem_iUnion.mpr ⟨⟨i, trivial⟩, hx⟩, rfl⟩
    ⟨y, mem_iUnion.mpr ⟨⟨j, trivial⟩, hy⟩, rfl⟩ fun he ↦ ?_) hzx hzy
  obtain rfl | ⟨k, hk, hk'⟩ := heq.mp he
  · exact disjoint_left.mp (hd hij) hx hy
  · obtain rfl : i = k := by
      by_contra hn
      exact disjoint_left.mp (hd hn) hx hk
    exact disjoint_left.mp (hd hij) hk' hy

/-- Under diamond for stationary systems and the generalized continuum hypothesis, there is no
normal first countable `T₁` space with a discrete family of compact sets that cannot be separated
by pairwise disjoint open sets. -/
public theorem op2972_not_of_diamond
    (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0}) :
    ¬ Opit1SetTheoretic.WatsonNormalFcCwhNotCwnCompact := by
  rintro ⟨X, _, _, _, _, -, ι, K, hc, hK, hn⟩
  obtain ⟨O, hO, hKO, hd⟩ := exists_separation h hc hK
  exact hn ⟨O, fun i ↦ ⟨hO i, hKO i⟩, hd⟩

end TopologyByExample.OpenProblems.Resolved.CompactCwh
