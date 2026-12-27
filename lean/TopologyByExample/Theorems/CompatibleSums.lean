/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompatibleClosed
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Data.Nat.Pairing
import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Topology.ShrinkingLemma

/-!
# Countable closed sums for compatible indices

On each member of the cover choose compatible closed sets. At the
current index keep only finitely many members, omitting small open
neighbourhoods of the preceding members. Different members can never
give an incompatible intersection. At each point the first member
containing it contributes arbitrarily late.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.HasCompatibleIndices

variable {X : Type*} [TopologicalSpace X]

private theorem on_closed {S : Set X} (hs : IsClosed S) (h : HasCompatibleIndices S)
    {E : ℕ → ℕ → Set X} (ho : ∀ i j, IsOpen (E i j)) (hc : ∀ i x, ∃ j, x ∈ E i j)
    (hm : ∀ i, Monotone (E i)) :
    ∃ K : ℕ → Set X, (∀ i, IsClosed (K i)) ∧ (∀ i, K i ⊆ S) ∧
      (∀ x ∈ S, ∀ m, ∃ i ≥ m, x ∈ K i) ∧ ∀ i j, i < j → K i ∩ K j ⊆ E i j := by
  obtain ⟨u, hu, he, hpair⟩ := h (fun i j ↦ Subtype.val ⁻¹' E i j)
    (fun i j ↦ (ho i j).preimage continuous_subtypeVal)
    (fun i x ↦ hc i x) (fun i _ _ hle ↦ preimage_mono (hm i hle))
  let K (i : ℕ) := Subtype.val '' {x | u i x = 1}
  refine ⟨K, fun i ↦ hs.isClosedMap_subtypeVal _ (isClosed_eq (hu i) continuous_const),
    ?_, ?_, ?_⟩
  · rintro i x ⟨y, -, rfl⟩
    exact y.property
  · intro x hx m
    obtain ⟨i, hi, hxi⟩ := he ⟨x, hx⟩ m
    exact ⟨i, hi, ⟨x, hx⟩, hxi, rfl⟩
  · rintro i j hij x ⟨⟨y, hy, rfl⟩, ⟨z, hz, heq⟩⟩
    obtain rfl : z = y := Subtype.ext heq
    exact hpair _ i j hij ((show u i _ = 1 from hy) ▸ one_ne_zero)
      ((show u j _ = 1 from hz) ▸ one_ne_zero)

private theorem decreasing_opens {S : Set X} (h : IsGδ S) :
    ∃ U : ℕ → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, S ⊆ U i) ∧
      ∀ x ∉ S, ∀ᶠ i in atTop, x ∉ U i := by
  obtain ⟨V, hv, rfl⟩ := h.eq_iInter_nat
  refine ⟨fun i ↦ ⋂ j ∈ Iic i, V j,
    fun i ↦ (finite_Iic i).isOpen_biInter fun j _ ↦ hv j, ?_, ?_⟩
  · exact fun _ _ hx ↦ mem_iInter₂.mpr fun j _ ↦ mem_iInter.mp hx j
  · intro x hx
    rw [mem_iInter, not_forall] at hx
    obtain ⟨j, hj⟩ := hx
    filter_upwards [eventually_ge_atTop j] with i hi h using hj (mem_iInter₂.mp h j hi)

/-- A countable cover of a normal space by closed Gδ subspaces admitting
compatible indices gives compatible indices on the whole space. -/
theorem of_closed_gdelta_cover [NormalSpace X] (S : ℕ → Set X)
    (hs : ∀ n, IsClosed (S n)) (hg : ∀ n, IsGδ (S n))
    (he : ⋃ n, S n = univ) (h : ∀ n, HasCompatibleIndices (S n)) :
    HasCompatibleIndices X := by
  classical
  refine iff_closed.mpr ?_
  intro E ho hc hm
  choose K hk hs' he' hpair using fun n ↦ on_closed (hs n) (h n) ho hc hm
  choose U hu hsu hu' using fun n ↦ decreasing_opens (hg n)
  let D (n i : ℕ) := K n i \ ⋃ m ∈ Iio n, U m i
  have hd (n i) : IsClosed (D n i) :=
    (hk n i).sdiff (isOpen_biUnion fun m _ ↦ hu m i)
  have hle {n m i j : ℕ} {x : X} (hi : x ∈ D n i) (hj : x ∈ D m j) : n ≤ m :=
    le_of_not_gt fun hlt ↦ hi.2 (mem_iUnion₂.mpr ⟨m, hlt, hsu m i (hs' m j hj.1)⟩)
  refine ⟨fun i ↦ ⋃ n ∈ Iic i, D n i,
    fun i ↦ (finite_Iic i).isClosed_biUnion fun n _ ↦ hd n i, ?_, ?_⟩
  · intro x j
    have hex : ∃ n, x ∈ S n := mem_iUnion.mp (he.symm.subset (mem_univ x))
    let n := Nat.find hex
    have hx : x ∈ S n := Nat.find_spec hex
    have hlate : ∀ᶠ i in atTop, ∀ m ∈ Iio n, x ∉ U m i :=
      (eventually_all_finite (finite_Iio n)).mpr fun m hm ↦ hu' m x (Nat.find_min hex hm)
    obtain ⟨N, hn⟩ := eventually_atTop.mp hlate
    obtain ⟨i, hi, hxi⟩ := he' n x hx (max j (max n N))
    obtain ⟨hij, hi'⟩ := max_le_iff.mp hi
    obtain ⟨hin, hiN⟩ := max_le_iff.mp hi'
    refine ⟨i, hij, mem_iUnion₂.mpr ⟨n, hin, hxi, ?_⟩⟩
    intro hmem
    obtain ⟨m, hm, hmu⟩ := mem_iUnion₂.mp hmem
    exact hn i hiN m hm hmu
  · rintro i j hij x ⟨hi, hj⟩
    obtain ⟨n, -, hin⟩ := mem_iUnion₂.mp hi
    obtain ⟨m, -, hjm⟩ := mem_iUnion₂.mp hj
    obtain rfl := le_antisymm (hle hin hjm) (hle hjm hin)
    exact hpair _ i j hij ⟨hin.1, hjm.1⟩

/-- The compatible index condition is preserved by countable closed
covers in perfectly normal spaces. -/
theorem of_closed_cover [PerfectlyNormalSpace X] (S : ℕ → Set X)
    (hs : ∀ n, IsClosed (S n)) (he : ⋃ n, S n = univ)
    (h : ∀ n, HasCompatibleIndices (S n)) : HasCompatibleIndices X :=
  of_closed_gdelta_cover S hs (fun n ↦ (hs n).isGδ) he h

/-- A subspace that is a countable union of closed sets inherits
compatible indices in a perfectly normal space. -/
theorem of_fsigma [PerfectlyNormalSpace X] (h : HasCompatibleIndices X)
    {S : Set X} (hs : IsGδ Sᶜ) : HasCompatibleIndices S := by
  obtain ⟨U, ho, he⟩ := hs.eq_iInter_nat
  let A (n : ℕ) := (Subtype.val : S → X) ⁻¹' (U n)ᶜ
  have ha (n) : IsClosed (A n) := (ho n).isClosed_compl.preimage continuous_subtypeVal
  refine of_closed_cover A ha ?_ ?_
  · refine eq_univ_of_forall fun x ↦ ?_
    have hx : x.val ∉ Sᶜ := notMem_compl_iff.mpr x.property
    rw [he, mem_iInter, not_forall] at hx
    exact mem_iUnion.mpr hx
  · intro n
    let p (x : A n) : X := x.val.val
    have hr : range p = (U n)ᶜ := by
      ext x
      constructor
      · rintro ⟨y, rfl⟩
        exact y.property
      · intro hx
        have hxs : x ∈ S := by
          by_contra hn
          exact hx (mem_iInter.mp (he.subset hn) n)
        exact ⟨⟨⟨x, hxs⟩, hx⟩, rfl⟩
    have hp : IsClosedEmbedding p :=
      ⟨IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal, by rw [hr]; exact (ho n).isClosed_compl⟩
    exact h.of_proper hp.isProperMap

/-- A countable cover by Fσ subspaces admitting compatible indices
suffices in a perfectly normal space. -/
theorem of_fsigma_cover [PerfectlyNormalSpace X] (S : ℕ → Set X)
    (hs : ∀ n, IsGδ (S n)ᶜ) (he : ⋃ n, S n = univ)
    (h : ∀ n, HasCompatibleIndices (S n)) : HasCompatibleIndices X := by
  choose U ho hu using fun n ↦ (hs n).eq_iInter_nat
  let A (k : ℕ) := (U k.unpair.1 k.unpair.2)ᶜ
  have ha (k) : IsClosed (A k) := (ho _ _).isClosed_compl
  have hs' (k : ℕ) : A k ⊆ S k.unpair.1 := by
    intro x hx
    by_contra hn
    exact hx (mem_iInter.mp ((hu _).subset hn) k.unpair.2)
  refine of_closed_cover A ha ?_ ?_
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
    have hx : x ∉ (S n)ᶜ := notMem_compl_iff.mpr hn
    rw [hu, mem_iInter, not_forall] at hx
    obtain ⟨j, hj⟩ := hx
    exact mem_iUnion.mpr ⟨Nat.pair n j, by simpa only [A, Nat.unpair_pair, mem_compl_iff] using hj⟩
  · intro k
    have hp : IsProperMap (Set.inclusion (hs' k)) :=
      isProperMap_of_comp_of_inj (continuous_inclusion _) continuous_subtypeVal
        (ha k).isProperMap_subtypeVal Subtype.val_injective
    exact (h _).of_proper hp

/-- In a perfectly normal T₁ space, removal of a single point preserves
and reflects the existence of compatible indices. -/
theorem iff_compl_singleton [PerfectlyNormalSpace X] [T1Space X] (a : X) :
    HasCompatibleIndices X ↔ HasCompatibleIndices ({a}ᶜ : Set X) := by
  refine ⟨fun h ↦ h.of_fsigma (by rw [compl_compl]; exact isClosed_singleton.isGδ), ?_⟩
  intro h
  let S : ℕ → Set X := Nat.rec {a} (fun _ _ ↦ {a}ᶜ)
  refine of_fsigma_cover S ?_ ?_ ?_
  · rintro (_ | n)
    · exact isClosed_singleton.isOpen_compl.isGδ
    · change IsGδ ({a}ᶜᶜ : Set X)
      rw [compl_compl]
      exact isClosed_singleton.isGδ
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x = a
    · exact mem_iUnion.mpr ⟨0, hx⟩
    exact mem_iUnion.mpr ⟨1, hx⟩
  · rintro (_ | n)
    · exact of_compact (X := ↥({a} : Set X))
    exact h

/-- Adding one point to a subspace preserves compatible indices in a
perfectly normal T₁ space. -/
theorem insert_point [PerfectlyNormalSpace X] [T1Space X] {S : Set X}
    (h : HasCompatibleIndices S) (a : X) : HasCompatibleIndices (insert a S : Set X) := by
  by_cases ha : a ∈ S
  · rwa [insert_eq_of_mem ha]
  let b : ↥(insert a S) := ⟨a, mem_insert _ _⟩
  have hsub (x : ↥({b}ᶜ : Set ↥(insert a S))) : x.val.val ∈ S :=
    (mem_insert_iff.mp x.val.property).resolve_left fun he ↦ x.property (Subtype.ext he)
  have hne (x : S) : (⟨x.val, mem_insert_of_mem _ x.property⟩ : ↥(insert a S)) ≠ b := by
    intro he
    have hx : x.val = a := congrArg Subtype.val he
    exact ha (hx ▸ x.property)
  let e : ↥({b}ᶜ : Set ↥(insert a S)) ≃ₜ S :=
    ⟨⟨fun x ↦ ⟨x.val.val, hsub x⟩,
      fun x ↦ ⟨⟨x.val, mem_insert_of_mem _ x.property⟩, hne x⟩,
      fun _ ↦ rfl, fun _ ↦ rfl⟩,
      (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _,
      (continuous_subtypeVal.subtype_mk _).subtype_mk _⟩
  exact (iff_compl_singleton b).mpr (h.of_proper e.isClosedEmbedding.isProperMap)

/-- On perfectly normal paracompact spaces, compatible indices exist
whenever each point has a neighbourhood admitting them. -/
theorem of_local [PerfectlyNormalSpace X] [ParacompactSpace X]
    (h : ∀ x : X, ∃ S ∈ 𝓝 x, HasCompatibleIndices ↥S) : HasCompatibleIndices X := by
  choose S hs hs' using h
  have hc : ⋃ x, interior (S x) = univ := eq_univ_of_forall fun x ↦
    mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hs x)⟩
  obtain ⟨W, hw, hw', hf, hsW⟩ :=
    precise_refinement (fun x ↦ interior (S x)) (fun _ ↦ isOpen_interior) hc
  obtain ⟨F, hcov, hcl, hsF⟩ := exists_iUnion_eq_closed_subset hw hf.point_finite hw'
  have hF (x : X) : HasCompatibleIndices (F x) := by
    have hsub : F x ⊆ S x := (hsF x).trans ((hsW x).trans interior_subset)
    exact (hs' x).of_proper (isProperMap_of_comp_of_inj (continuous_inclusion hsub)
      continuous_subtypeVal (hcl x).isProperMap_subtypeVal Subtype.val_injective)
  refine iff_closed.mpr ?_
  intro E ho hc hm
  choose K hk hsK heK hpair using fun x ↦ on_closed (hcl x) (hF x) ho hc hm
  choose U hu hsu hu' using fun x ↦ decreasing_opens (hcl x).isGδ
  let D (y : X) (i : ℕ) :=
    K y i \ ⋃ z ∈ {z | WellOrderingRel z y}, W z ∩ U z i
  have hd (y i) : IsClosed (D y i) :=
    (hk y i).sdiff (isOpen_biUnion fun z _ ↦ (hw z).inter (hu z i))
  have hd' (i : ℕ) : LocallyFinite (fun y ↦ D y i) :=
    hf.subset fun y ↦ sdiff_subset.trans ((hsK y i).trans (hsF y))
  have hle {y z : X} {i j : ℕ} {x : X} (hi : x ∈ D y i) (hj : x ∈ D z j) :
      ¬ WellOrderingRel z y := by
    have hx := hsK z j hj.1
    exact fun hlt ↦ hi.2 (mem_iUnion₂.mpr ⟨z, hlt, hsF z hx, hsu z i hx⟩)
  refine ⟨fun i ↦ ⋃ y, D y i, fun i ↦ (hd' i).isClosed_iUnion (fun y ↦ hd y i), ?_, ?_⟩
  · intro x j
    have hex : {y | x ∈ F y}.Nonempty := mem_iUnion.mp (hcov.symm.subset (mem_univ x))
    obtain ⟨y, hy, hmin⟩ := (WellOrderingRel.isWellOrder (α := X)).wf.has_min _ hex
    have hlate : ∀ᶠ i in atTop, ∀ z ∈ {z | x ∈ W z}, WellOrderingRel z y → x ∉ U z i := by
      refine (eventually_all_finite (hf.point_finite x)).mpr fun z _ ↦ ?_
      by_cases hz : WellOrderingRel z y
      · filter_upwards [hu' z x (fun hx ↦ hmin z hx hz)] with _ h _ using h
      exact Eventually.of_forall fun _ h ↦ (hz h).elim
    obtain ⟨N, hn⟩ := eventually_atTop.mp hlate
    obtain ⟨i, hi, hxi⟩ := heK y x hy (max j N)
    obtain ⟨hij, hiN⟩ := max_le_iff.mp hi
    refine ⟨i, hij, mem_iUnion.mpr ⟨y, hxi, ?_⟩⟩
    intro hmem
    obtain ⟨z, hz, hzw, hzu⟩ := mem_iUnion₂.mp hmem
    exact hn i hiN z hzw hz hzu
  · rintro i j hij x ⟨hi, hj⟩
    obtain ⟨y, hiy⟩ := mem_iUnion.mp hi
    obtain ⟨z, hjz⟩ := mem_iUnion.mp hj
    rcases trichotomous_of WellOrderingRel y z with h | rfl | h
    · exact (hle hjz hiy h).elim
    · exact hpair _ i j hij ⟨hiy.1, hjz.1⟩
    exact (hle hiy hjz h).elim

end TopologyByExample.HasCompatibleIndices
