/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Tactic
import Mathlib.Topology.Sets.OpenCover
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
public import TopologyByExample.Spaces.TinyBundle004
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242Part02

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer013`

DAG-level domain-clustered bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Sweep29CHelly.lean
section _Consolidated_001

/-!
# Helly space modulo the double arrow is locally path connected

Helly space (the nondecreasing maps `[0, 1] → [0, 1]` with the pointwise topology) is locally arc
connected, since it is a convex subset of a locally convex space. The quotient collapsing the
embedded double arrow to a point is a quotient map, and quotients of locally path connected spaces
are locally path connected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CHelly

open TopologyByExample TopologyByExample.CompactHausdorff

/-- Helly space modulo the double arrow is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace HellyModDoubleArrow.Space := by
  have : LocallyInjectivelyPathConnectedSpace Helly.Space
      := Helly.locallyInjectivelyPathConnectedSpace
  have hq : Topology.IsQuotientMap
      (ClosedQuotient.quot (F := HellyModDoubleArrow.doubleArrow)) :=
    ⟨⟨rfl⟩, ClosedQuotient.quot_surjective HellyModDoubleArrow.nonempty_doubleArrow⟩
  exact hq.locallyPathConnectedSpace

end TopologyByExample.OpenProblems.Solutions.Sweep29CHelly

end

end _Consolidated_001

-- Source: Sweep29CRigidPolish.lean
section _Consolidated_002

/-!
# Connectedness of the rigid nowhere locally compact Polish space

The space is the product of Baire space `ℕ → ℕ` with the rigid dendrite, with one point deleted
above each member of a countable set of base points. Since Baire space is uncountable (indeed
every neighbourhood in it is), some base point `b` carries no deleted point, and the whole fibre
`{b} × D` lies in the space; it is a connected set with more than one point, so the space is not
totally disconnected. If the space were locally connected, the component of a point of a full
fibre would be open; but the first-coordinate projection maps it to a connected subset of the
totally disconnected Baire space, so it lies in one fibre, while every neighbourhood of the point
meets another full fibre. Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CRigidPolish

open TopologyByExample Set Topology Filter
open TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish

/-- Baire space `ℕ → ℕ` is uncountable (diagonal argument). -/
theorem not_countable_nat_fun : ¬ Countable (ℕ → ℕ) := by
  intro h
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → ℕ)
  obtain ⟨m, hm⟩ := he fun n ↦ e n n + 1
  have := congrFun hm m
  omega

/-- Every neighbourhood in Baire space contains a point outside a given countable set. -/
theorem exists_mem_notMem {S : Set (ℕ → ℕ)} (hS : S.Countable) {b : ℕ → ℕ} {W : Set (ℕ → ℕ)}
    (hW : W ∈ 𝓝 b) : ∃ c ∈ W, c ∉ S := by
  rw [nhds_pi, Filter.mem_pi] at hW
  obtain ⟨I, hI, t, ht, hsub⟩ := hW
  obtain ⟨N, hN⟩ := hI.bddAbove
  let g : (ℕ → ℕ) → (ℕ → ℕ) := fun f n ↦ if n ≤ N then b n else f (n - (N + 1))
  have hg : Function.Injective g := by
    intro f f' h
    funext m
    have := congrFun h (m + (N + 1))
    simpa [g, show ¬ m + (N + 1) ≤ N by omega] using this
  have hgW : ∀ f, g f ∈ W := fun f ↦ hsub fun i hi ↦ by
    have : i ≤ N := hN hi
    simp only [g, this, ite_true]
    exact mem_of_mem_nhds (ht i)
  by_contra hcon
  push Not at hcon
  have hrange : (range g).Countable := hS.mono (by rintro _ ⟨f, rfl⟩; exact hcon _ (hgW f))
  have : Countable (ℕ → ℕ) := by
    have := hrange.to_subtype
    exact Function.Injective.countable (f := Set.rangeFactorization g)
      (Set.rangeFactorization_injective.mpr hg)
  exact not_countable_nat_fun this


/-- The full fibre over a base point outside the deleted base points. -/
noncomputable def fiberIncl (b : B) (hb : b ∉ range baseSeq) (d : RigidDendrite) : Space :=
  ⟨(b, d), by rintro ⟨n, hn⟩; exact hb ⟨n, congrArg Prod.fst hn⟩⟩

/-- The inclusion of a full fibre is continuous. -/
theorem continuous_fiberIncl (b : B) (hb : b ∉ range baseSeq) : Continuous (fiberIncl b hb) :=
  Continuous.subtype_mk (continuous_const.prodMk continuous_id) _

/-- Some base point carries no deleted point. -/
theorem exists_notMem_range : ∃ b : B, b ∉ range baseSeq := by
  obtain ⟨c, -, hc⟩ := exists_mem_notMem (countable_range baseSeq) (b := 0) univ_mem
  exact ⟨c, hc⟩

/-- The space is not totally disconnected: it contains a full fibre, a copy of the rigid
dendrite. -/
theorem not_totallyDisconnectedSpace : ¬ TotallyDisconnectedSpace Space := by
  intro h
  obtain ⟨b, hb⟩ := exists_notMem_range
  have := RigidDendrite.connectedSpace
  obtain ⟨d, d', hdd'⟩ := RigidDendrite.nontrivial.exists_pair_ne
  have hpc : IsPreconnected (range (fiberIncl b hb)) :=
    isPreconnected_range (continuous_fiberIncl b hb)
  have := h.isTotallyDisconnected_univ _ (subset_univ _) hpc ⟨d, rfl⟩ ⟨d', rfl⟩
  exact hdd' (congrArg (fun z : Space ↦ z.val.2) this)

/-- The space is not locally connected: components lie in single fibres (Baire space is totally
disconnected), and no fibre contains a nonempty open set. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace Space := by
  intro h
  obtain ⟨b, hb⟩ := exists_notMem_range
  obtain ⟨d⟩ := RigidDendrite.nontrivial.to_nonempty
  set x := fiberIncl b hb d
  have hC : connectedComponent x ∈ 𝓝 x :=
    isOpen_connectedComponent.mem_nhds mem_connectedComponent
  obtain ⟨u, hu, hsub⟩ := (mem_nhds_subtype _ _ _).1 hC
  have hu' : (fun c : B ↦ (c, d)) ⁻¹' u ∈ 𝓝 b :=
    (continuous_id.prodMk continuous_const).continuousAt.preimage_mem_nhds hu
  obtain ⟨c, hcu, hc⟩ := exists_mem_notMem ((countable_range baseSeq).insert b) hu'
  have hcb : c ≠ b := fun h ↦ hc (Or.inl h)
  have hcr : c ∉ range baseSeq := fun h ↦ hc (Or.inr h)
  have hy : fiberIncl c hcr d ∈ connectedComponent x := hsub hcu
  have hpc : IsPreconnected ((fun z : Space ↦ z.val.1) '' connectedComponent x) :=
    isPreconnected_connectedComponent.image _ (by fun_prop)
  exact hcb (isTotallyDisconnected_of_totallyDisconnectedSpace _ _ (subset_univ _) hpc
    ⟨_, hy, rfl⟩ ⟨x, mem_connectedComponent, rfl⟩)

end TopologyByExample.OpenProblems.Solutions.Sweep29CRigidPolish

end

end _Consolidated_002

-- Source: Sweep29GNonHausdorff.lean
section _Consolidated_003

/-!
# Small non-Hausdorff $T_1$ witnesses

This file builds four small $T_1$ spaces used to answer frontier rows of the non-Hausdorff
topology and domain theory study.

* `DenseIsolatedCofinite`: two copies of `ℕ`, where a set is open when it lies in the first copy
  or is cofinite. The first copy is a dense set of isolated points, so the space is Baire; it is
  countable and second countable; the second copy is a closed set carrying the cofinite topology,
  and its tails form a filtered family of compact sets with empty intersection, so the space is
  not well-filtered.
* `UltraDenseIsolated`: two copies of `ℕ`, where a nonempty set meeting the second copy is open
  when its traces on both copies belong to a fixed free ultrafilter. It is countable and Baire,
  its compact sets are finite (so it is a KC-space), and the second copy is an irreducible closed
  set with no generic point, so it is not sober.
* `RatCofinitePoint`: the rationals with one extra point whose neighbourhoods are the cofinite
  sets containing it. It is compact and second countable but not core-compact, since its open
  subspace `ℚ` is not locally compact.
* `RealCocountableCofinitePoint`: the reals with the co-countable topology and one extra point
  whose neighbourhoods are the cofinite sets containing it. It is compact and well-filtered but
  not sober: the whole space is irreducible without a generic point.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

open TopologyByExample

/-! ### General lemmas -/

/-- In a $T_1$ space every set is saturated. -/
theorem isSaturated_of_t1Space {X : Type*} [TopologicalSpace X] [T1Space X] (S : Set X) :
    IsSaturated S :=
  isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
    have hEq : a = b := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
        IsClosed.closure_eq, mem_singleton_iff] using hab
    exact hEq ▸ ha

/-- A set containing a point all of whose open neighbourhoods are cofinite is compact. -/
theorem isCompact_of_mem_of_cofinite {X : Type*} [TopologicalSpace X] {p : X} {s : Set X}
    (hp : p ∈ s) (h : ∀ U : Set X, IsOpen U → p ∈ U → Uᶜ.Finite) : IsCompact s := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hs
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hs hp)
  have hF : ((U i₀)ᶜ ∩ s).Finite := (h _ (hU i₀) hi₀).inter_of_left s
  have : Nonempty ι := ⟨i₀⟩
  choose! j hj using fun y (hy : y ∈ s) ↦ mem_iUnion.1 (hs hy)
  classical
  refine ⟨insert i₀ (hF.toFinset.image j), fun y hy ↦ ?_⟩
  by_cases hyU : y ∈ U i₀
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hyU⟩
  · refine mem_iUnion₂.2 ⟨j y, Finset.mem_insert_of_mem (Finset.mem_image_of_mem j ?_), hj y hy⟩
    simp only [Finite.mem_toFinset, mem_inter_iff, mem_compl_iff, hyU, not_false_eq_true, hy,
        and_self]

/-! ### `DenseIsolatedCofinite` -/

/-- Two copies of `ℕ`: a set is open when it lies in the first copy or is cofinite. -/
def DenseIsolatedCofinite : Type := ℕ ⊕ ℕ

namespace DenseIsolatedCofinite

/-- The isolated points (first copy). -/
def a (n : ℕ) : DenseIsolatedCofinite := Sum.inl n

/-- The points of the second copy. -/
def b (n : ℕ) : DenseIsolatedCofinite := Sum.inr n

theorem a_injective : Function.Injective a := Sum.inl_injective

theorem b_injective : Function.Injective b := Sum.inr_injective

theorem b_notMem_range_a (n : ℕ) : b n ∉ range a := by
  rintro ⟨m, h⟩
  exact Sum.inl_ne_inr h

instance : Countable DenseIsolatedCofinite := inferInstanceAs (Countable (ℕ ⊕ ℕ))

instance : TopologicalSpace DenseIsolatedCofinite where
  IsOpen U := U ⊆ range a ∨ Uᶜ.Finite
  isOpen_univ := Or.inr (by simp)
  isOpen_inter U V hU hV := by
    rcases hU with hU | hU
    · exact Or.inl (inter_subset_left.trans hU)
    rcases hV with hV | hV
    · exact Or.inl (inter_subset_right.trans hV)
    · exact Or.inr (by rw [compl_inter]; exact hU.union hV)
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, Uᶜ.Finite
    · obtain ⟨U, hUS, hU⟩ := h
      exact Or.inr (hU.subset (compl_subset_compl.2 (subset_sUnion_of_mem hUS)))
    · push Not at h
      exact Or.inl (sUnion_subset fun U hU ↦ (hS U hU).resolve_right (h U hU))

theorem isOpen_iff {U : Set DenseIsolatedCofinite} : IsOpen U ↔ U ⊆ range a ∨ Uᶜ.Finite :=
  Iff.rfl

theorem isOpen_singleton_a (n : ℕ) : IsOpen ({a n} : Set DenseIsolatedCofinite) :=
  Or.inl (singleton_subset_iff.2 ⟨n, rfl⟩)

theorem compl_finite_of_b_mem {U : Set DenseIsolatedCofinite} (hU : IsOpen U) {n : ℕ}
    (hn : b n ∈ U) : Uᶜ.Finite :=
  hU.resolve_left fun hs ↦ b_notMem_range_a n (hs hn)

instance : T1Space DenseIsolatedCofinite :=
  ⟨fun x ↦ ⟨Or.inr (by rw [compl_compl]; exact finite_singleton x)⟩⟩

instance : SecondCountableTopology DenseIsolatedCofinite := by
  let B : Set (Set DenseIsolatedCofinite) := range (fun n ↦ {a n}) ∪ {U | Uᶜ.Finite}
  have hB : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro U (⟨n, rfl⟩ | hU)
      · exact isOpen_singleton_a n
      · exact Or.inr hU
    · intro x U hx hU
      rcases hU with hU | hU
      · obtain ⟨n, rfl⟩ := hU hx
        exact ⟨{a n}, Or.inl ⟨n, rfl⟩, rfl, singleton_subset_iff.2 hx⟩
      · exact ⟨U, Or.inr hU, hx, subset_rfl⟩
  refine hB.secondCountableTopology ((countable_range _).union ?_)
  refine ((countable_ofPred_finite_subset countable_univ).image compl).mono ?_
  intro U hU
  exact ⟨Uᶜ, ⟨hU, subset_univ _⟩, compl_compl U⟩

theorem dense_range_a : Dense (range a) := by
  refine dense_iff_inter_open.2 fun U hU hne ↦ ?_
  rcases hU with hU | hU
  · obtain ⟨x, hx⟩ := hne
    exact ⟨x, hx, hU hx⟩
  · obtain ⟨x, hxa, hxU⟩ := ((infinite_range_of_injective a_injective).sdiff hU).nonempty
    exact ⟨x, not_not.1 hxU, hxa⟩

instance : BaireSpace DenseIsolatedCofinite := by
  refine ⟨fun f hfo hfd ↦ dense_range_a.mono ?_⟩
  rintro _ ⟨k, rfl⟩
  refine mem_iInter.2 fun n ↦ ?_
  obtain ⟨y, hy, hyf⟩ := (hfd n).inter_open_nonempty {a k} (isOpen_singleton_a k)
    (singleton_nonempty _)
  rw [mem_singleton_iff] at hy
  exact hy ▸ hyf

/-- `DenseIsolatedCofinite` is not well-filtered: the tails of the second copy are compact,
filtered, and have empty intersection. -/
theorem not_wellFilteredSpace : ¬WellFilteredSpace DenseIsolatedCofinite := by
  intro hwf
  let L : ℕ → Set DenseIsolatedCofinite := fun N ↦ b '' Ici N
  have hLc : ∀ N, IsCompact (L N) := fun N ↦
    isCompact_of_mem_of_cofinite ⟨N, mem_Ici.2 le_rfl, rfl⟩ fun _ hU hb ↦
      compl_finite_of_b_mem hU hb
  have hdir : DirectedOn (· ⊇ ·) (range L) := by
    rintro _ ⟨M, rfl⟩ _ ⟨N, rfl⟩
    exact ⟨L (max M N), ⟨_, rfl⟩, image_mono (Ici_subset_Ici.2 (le_max_left M N)),
      image_mono (Ici_subset_Ici.2 (le_max_right M N))⟩
  have hinter : ⋂₀ range L ⊆ ∅ := by
    intro y hy
    simp only [mem_sInter, mem_range, forall_exists_index, forall_apply_eq_imp_iff] at hy
    obtain ⟨k, -, rfl⟩ := hy 0
    obtain ⟨m, hm, hmk⟩ := hy (k + 1)
    have := b_injective hmk
    rw [mem_Ici] at hm
    omega
  obtain ⟨K, ⟨N, rfl⟩, hK⟩ := hwf.exists_subset_of_sInter_subset (range L) (range_nonempty L)
    hdir (by rintro _ ⟨N, rfl⟩; exact ⟨hLc N, isSaturated_of_t1Space _⟩) ∅ isOpen_empty hinter
  exact hK ⟨N, mem_Ici.2 le_rfl, rfl⟩

/-- `DenseIsolatedCofinite` is not sober. -/
theorem not_soberSpace : ¬SoberSpace DenseIsolatedCofinite := fun _ ↦
  not_wellFilteredSpace wellFilteredSpace_of_soberSpace

end DenseIsolatedCofinite

/-! ### `UltraDenseIsolated` -/

/-- The fixed free ultrafilter on `ℕ`. -/
noncomputable abbrev 𝓤 : Filter ℕ := ↑(hyperfilter ℕ)

/-- Two copies of `ℕ`: a set is open when it misses the second copy, or when its traces on both
copies belong to the free ultrafilter `𝓤`. -/
def UltraDenseIsolated : Type := ℕ ⊕ ℕ

namespace UltraDenseIsolated

/-- The isolated points (first copy). -/
def a (n : ℕ) : UltraDenseIsolated := Sum.inl n

/-- The points of the second copy. -/
def b (n : ℕ) : UltraDenseIsolated := Sum.inr n

theorem a_injective : Function.Injective a := Sum.inl_injective

theorem b_injective : Function.Injective b := Sum.inr_injective

theorem a_ne_b (m n : ℕ) : a m ≠ b n := Sum.inl_ne_inr

theorem a_or_b (x : UltraDenseIsolated) : (∃ k, x = a k) ∨ ∃ m, x = b m := by
  change ℕ ⊕ ℕ at x
  rcases x with k | m
  exacts [Or.inl ⟨k, rfl⟩, Or.inr ⟨m, rfl⟩]

instance : Countable UltraDenseIsolated := inferInstanceAs (Countable (ℕ ⊕ ℕ))

instance : TopologicalSpace UltraDenseIsolated where
  IsOpen U := b ⁻¹' U = ∅ ∨ (b ⁻¹' U ∈ 𝓤 ∧ a ⁻¹' U ∈ 𝓤)
  isOpen_univ := Or.inr ⟨univ_mem, univ_mem⟩
  isOpen_inter U V hU hV := by
    rcases hU with hU | hU
    · exact Or.inl (by rw [preimage_inter, hU, empty_inter])
    rcases hV with hV | hV
    · exact Or.inl (by rw [preimage_inter, hV, inter_empty])
    · exact Or.inr ⟨inter_mem hU.1 hV.1, inter_mem hU.2 hV.2⟩
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, b ⁻¹' U ≠ ∅
    · obtain ⟨U, hUS, hU⟩ := h
      have hU' := (hS U hUS).resolve_left hU
      exact Or.inr ⟨mem_of_superset hU'.1 (preimage_mono (subset_sUnion_of_mem hUS)),
        mem_of_superset hU'.2 (preimage_mono (subset_sUnion_of_mem hUS))⟩
    · push Not at h
      refine Or.inl (eq_empty_iff_forall_notMem.2 fun n hn ↦ ?_)
      obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 hn
      exact (eq_empty_iff_forall_notMem.1 (h U hUS) n) hU

theorem isOpen_iff {U : Set UltraDenseIsolated} :
    IsOpen U ↔ b ⁻¹' U = ∅ ∨ (b ⁻¹' U ∈ 𝓤 ∧ a ⁻¹' U ∈ 𝓤) :=
  Iff.rfl

theorem preimage_b_singleton_a (k : ℕ) : b ⁻¹' ({a k} : Set UltraDenseIsolated) = ∅ :=
  eq_empty_iff_forall_notMem.2 fun n hn ↦ a_ne_b k n (mem_singleton_iff.1 hn).symm

theorem isOpen_singleton_a (k : ℕ) : IsOpen ({a k} : Set UltraDenseIsolated) :=
  Or.inl (preimage_b_singleton_a k)

instance : T1Space UltraDenseIsolated := by
  refine ⟨fun x ↦ ⟨Or.inr ⟨?_, ?_⟩⟩⟩
  · rw [preimage_compl]
    exact compl_mem_hyperfilter_of_finite ((finite_singleton x).preimage b_injective.injOn)
  · rw [preimage_compl]
    exact compl_mem_hyperfilter_of_finite ((finite_singleton x).preimage a_injective.injOn)

theorem dense_range_a : Dense (range a) := by
  refine dense_iff_inter_open.2 fun U hU hne ↦ ?_
  rcases hU with hU | hU
  · obtain ⟨x, hx⟩ := hne
    rcases a_or_b x with ⟨k, rfl⟩ | ⟨m, rfl⟩
    · exact ⟨a k, hx, k, rfl⟩
    · exact absurd (show m ∈ b ⁻¹' U from hx) (by rw [hU]; exact notMem_empty m)
  · obtain ⟨k, hk⟩ := Filter.nonempty_of_mem hU.2
    exact ⟨a k, hk, k, rfl⟩

instance : BaireSpace UltraDenseIsolated := by
  refine ⟨fun f hfo hfd ↦ dense_range_a.mono ?_⟩
  rintro _ ⟨k, rfl⟩
  refine mem_iInter.2 fun n ↦ ?_
  obtain ⟨y, hy, hyf⟩ := (hfd n).inter_open_nonempty {a k} (isOpen_singleton_a k)
    (singleton_nonempty _)
  rw [mem_singleton_iff] at hy
  exact hy ▸ hyf

/-- An infinite set of naturals contains an infinite subset outside the free ultrafilter. -/
theorem exists_infinite_subset_notMem {S : Set ℕ} (hS : S.Infinite) :
    ∃ T ⊆ S, T.Infinite ∧ T ∉ 𝓤 := by
  let e := hS.natEmbedding
  let E : Set ℕ := (fun n ↦ (e (2 * n) : ℕ)) '' univ
  let O : Set ℕ := (fun n ↦ (e (2 * n + 1) : ℕ)) '' univ
  have hEinj : Function.Injective fun n ↦ (e (2 * n) : ℕ) := fun m n h ↦ by
    have := e.injective (Subtype.ext h)
    omega
  have hOinj : Function.Injective fun n ↦ (e (2 * n + 1) : ℕ) := fun m n h ↦ by
    have := e.injective (Subtype.ext h)
    omega
  have hEsub : E ⊆ S := by rintro _ ⟨n, -, rfl⟩; exact (e _).property
  have hOsub : O ⊆ S := by rintro _ ⟨n, -, rfl⟩; exact (e _).property
  have hdisj : E ∩ O = ∅ := by
    refine eq_empty_iff_forall_notMem.2 ?_
    rintro _ ⟨⟨m, -, rfl⟩, ⟨n, -, h⟩⟩
    have := e.injective (Subtype.ext h)
    omega
  by_cases hE : E ∈ 𝓤
  · refine ⟨O, hOsub, infinite_univ.image hOinj.injOn, fun hO ↦ ?_⟩
    have := inter_mem hE hO
    rw [hdisj] at this
    exact Filter.empty_mem_iff_bot.1 this |> (NeBot.ne inferInstance)
  · exact ⟨E, hEsub, infinite_univ.image hEinj.injOn, hE⟩

/-- If an injective `f` sends the complement of each ultrafilter set to a closed set, a set
whose `f`-trace is infinite is not compact. -/
theorem not_isCompact_aux (f : ℕ → UltraDenseIsolated) (hf : Function.Injective f)
    (hopen : ∀ S ∈ 𝓤, IsOpen (f '' Sᶜ)ᶜ) {K : Set UltraDenseIsolated} (hK : IsCompact K)
    (hinf : (f ⁻¹' K).Infinite) : False := by
  obtain ⟨T, hTK, hTinf, hTU⟩ := exists_infinite_subset_notMem hinf
  let U : T → Set UltraDenseIsolated := fun k ↦ (f '' (T \ {(k : ℕ)}))ᶜ
  have hUo : ∀ k, IsOpen (U k) := fun k ↦ by
    have := hopen (T \ {(k : ℕ)})ᶜ (mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 hTU)
      (compl_subset_compl.2 sdiff_subset))
    rwa [compl_compl] at this
  have hT0 : T.Nonempty := hTinf.nonempty
  have hcov : K ⊆ ⋃ k, U k := by
    intro y hy
    by_cases hyT : ∃ k ∈ T, f k = y
    · obtain ⟨k, hk, rfl⟩ := hyT
      refine mem_iUnion.2 ⟨⟨k, hk⟩, ?_⟩
      rintro ⟨n, ⟨-, hn⟩, hnk⟩
      exact hn (hf hnk)
    · obtain ⟨k₀, hk₀⟩ := hT0
      refine mem_iUnion.2 ⟨⟨k₀, hk₀⟩, ?_⟩
      rintro ⟨n, ⟨hn, -⟩, rfl⟩
      exact hyT ⟨n, hn, rfl⟩
  obtain ⟨t, ht⟩ := isCompact_iff_finite_subcover.1 hK U hUo hcov
  obtain ⟨k, hkT, hkt⟩ := (hTinf.sdiff (t.finite_toSet.image Subtype.val)).nonempty
  obtain ⟨j, hj, hkj⟩ := mem_iUnion₂.1 (ht (hTK hkT))
  refine hkj ⟨k, ⟨hkT, fun hk ↦ hkt ⟨j, hj, ?_⟩⟩, rfl⟩
  exact (mem_singleton_iff.1 hk).symm

/-- Compact subsets of `UltraDenseIsolated` are finite. -/
theorem finite_of_isCompact {K : Set UltraDenseIsolated} (hK : IsCompact K) : K.Finite := by
  have ha : (a ⁻¹' K).Finite := by
    by_contra h
    refine not_isCompact_aux a a_injective (fun S hS ↦ Or.inr ⟨?_, ?_⟩) hK h
    · rw [preimage_compl]
      refine mem_of_superset univ_mem fun n _ ⟨m, _, hm⟩ ↦ a_ne_b m n hm
    · rw [preimage_compl, preimage_image_eq _ a_injective, compl_compl]
      exact hS
  have hb : (b ⁻¹' K).Finite := by
    by_contra h
    refine not_isCompact_aux b b_injective (fun S hS ↦ Or.inr ⟨?_, ?_⟩) hK h
    · rw [preimage_compl, preimage_image_eq _ b_injective, compl_compl]
      exact hS
    · rw [preimage_compl]
      refine mem_of_superset univ_mem fun n _ ⟨m, _, hm⟩ ↦ a_ne_b n m hm.symm
  refine ((ha.image a).union (hb.image b)).subset fun x hx ↦ ?_
  rcases a_or_b x with ⟨k, rfl⟩ | ⟨m, rfl⟩
  · exact Or.inl ⟨k, hx, rfl⟩
  · exact Or.inr ⟨m, hx, rfl⟩

instance : KCSpace UltraDenseIsolated :=
  ⟨fun _ hK ↦ (finite_of_isCompact hK).isClosed⟩

/-- `UltraDenseIsolated` is not sober: the second copy is an irreducible closed set with no
generic point. -/
theorem not_soberSpace : ¬SoberSpace UltraDenseIsolated := by
  intro hs
  have hcl : IsClosed (range b) := by
    refine ⟨Or.inl (eq_empty_iff_forall_notMem.2 fun n hn ↦ hn ⟨n, rfl⟩)⟩
  have hirr : IsIrreducible (range b) := by
    refine ⟨range_nonempty b, fun U V hU hV ⟨_, ⟨m, rfl⟩, hmU⟩ ⟨_, ⟨n, rfl⟩, hnV⟩ ↦ ?_⟩
    have hU' := hU.resolve_left (Set.ne_empty_iff_nonempty.2 ⟨m, hmU⟩)
    have hV' := hV.resolve_left (Set.ne_empty_iff_nonempty.2 ⟨n, hnV⟩)
    obtain ⟨k, hkU, hkV⟩ := Filter.nonempty_of_mem (inter_mem hU'.1 hV'.1)
    exact ⟨b k, ⟨k, rfl⟩, hkU, hkV⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr hcl
  have h1 : range b = {x} := by rw [← hx.def, closure_singleton]
  have h0 : b 0 = b 1 := by
    have e0 : b 0 ∈ ({x} : Set UltraDenseIsolated) := h1 ▸ ⟨0, rfl⟩
    have e1 : b 1 ∈ ({x} : Set UltraDenseIsolated) := h1 ▸ ⟨1, rfl⟩
    rw [mem_singleton_iff] at e0 e1
    rw [e0, e1]
  exact absurd (b_injective h0) (by norm_num)

end UltraDenseIsolated

/-! ### `RatCofinitePoint` -/

/-- The rationals with one extra point whose open neighbourhoods are the cofinite sets containing
it; the rationals form an open subspace. -/
def RatCofinitePoint : Type := Option ℚ

namespace RatCofinitePoint

/-- The embedding of the rationals. -/
def q (t : ℚ) : RatCofinitePoint := some t

/-- The extra point. -/
def pt : RatCofinitePoint := none

instance : Countable RatCofinitePoint := inferInstanceAs (Countable (Option ℚ))

theorem q_injective : Function.Injective q := Option.some_injective ℚ

theorem q_ne_pt (t : ℚ) : q t ≠ pt := Option.some_ne_none t

theorem q_or_pt (x : RatCofinitePoint) : (∃ t, x = q t) ∨ x = pt := by
  change Option ℚ at x
  rcases x with _ | t
  exacts [Or.inr rfl, Or.inl ⟨t, rfl⟩]

instance : TopologicalSpace RatCofinitePoint where
  IsOpen U := IsOpen (q ⁻¹' U) ∧ (pt ∈ U → Uᶜ.Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter U V hU hV :=
    ⟨hU.1.inter hV.1, fun h ↦ by rw [compl_inter]; exact (hU.2 h.1).union (hV.2 h.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      exact ((hS U hUS).2 hU).subset (compl_subset_compl.2 (subset_sUnion_of_mem hUS))

theorem isOpen_iff {U : Set RatCofinitePoint} :
    IsOpen U ↔ IsOpen (q ⁻¹' U) ∧ (pt ∈ U → Uᶜ.Finite) :=
  Iff.rfl

instance : T1Space RatCofinitePoint := by
  refine ⟨fun x ↦ ⟨⟨?_, fun _ ↦ by rw [compl_compl]; exact finite_singleton x⟩⟩⟩
  rw [preimage_compl]
  exact ((finite_singleton x).preimage q_injective.injOn).isClosed.isOpen_compl

instance : CompactSpace RatCofinitePoint :=
  ⟨isCompact_of_mem_of_cofinite (mem_univ pt) fun _ hU h ↦ hU.2 h⟩

theorem isOpen_image_q {V : Set ℚ} (hV : IsOpen V) : IsOpen (q '' V) := by
  refine ⟨by rwa [preimage_image_eq _ q_injective], ?_⟩
  rintro ⟨t, -, ht⟩
  exact absurd ht (q_ne_pt t)

instance : SecondCountableTopology RatCofinitePoint := by
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis ℚ
  let C : Set (Set RatCofinitePoint) := image q '' B ∪ {U | pt ∈ U ∧ Uᶜ.Finite}
  have hC : IsTopologicalBasis C := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro U (⟨V, hV, rfl⟩ | ⟨-, hfin⟩)
      · exact isOpen_image_q (hB.isOpen hV)
      · refine ⟨?_, fun _ ↦ hfin⟩
        rw [← compl_compl U, preimage_compl]
        exact (hfin.preimage q_injective.injOn).isClosed.isOpen_compl
    · intro x U hx hU
      rcases q_or_pt x with ⟨t, rfl⟩ | rfl
      · obtain ⟨V, hV, htV, hVU⟩ :=
          hB.exists_subset_of_mem_open (show t ∈ q ⁻¹' U from hx) hU.1
        exact ⟨q '' V, Or.inl ⟨V, hV, rfl⟩, ⟨t, htV, rfl⟩, image_subset_iff.2 hVU⟩
      · exact ⟨U, Or.inr ⟨hx, hU.2 hx⟩, hx, subset_rfl⟩
  refine hC.secondCountableTopology ((hBc.image _).union ?_)
  refine ((countable_ofPred_finite_subset countable_univ).image compl).mono ?_
  rintro U ⟨-, hU⟩
  exact ⟨Uᶜ, ⟨hU, subset_univ _⟩, compl_compl U⟩

/-- `RatCofinitePoint` is not core-compact: core-compactness would pass to the open subspace `ℚ`,
which is Hausdorff and hence would be locally compact. -/
theorem not_coreCompactSpace : ¬CoreCompactSpace RatCofinitePoint := by
  intro hcc
  have hccQ : CoreCompactSpace ℚ := by
    refine ⟨fun U hU t ht ↦ ?_⟩
    obtain ⟨V, hVo, htV, hVU, hway⟩ :=
      hcc.exists_wayBelowOpen (q '' U) (isOpen_image_q hU) (q t) ⟨t, ht, rfl⟩
    refine ⟨q ⁻¹' V, hVo.1, htV, fun v hv ↦ ?_, fun 𝒰 h𝒰 hU𝒰 ↦ ?_⟩
    · obtain ⟨w, hw, hwv⟩ := hVU hv
      exact q_injective hwv ▸ hw
    · obtain ⟨ℱ, hℱ𝒰, hℱfin, hVℱ⟩ := hway (image q '' 𝒰)
        (by rintro _ ⟨W, hW, rfl⟩; exact isOpen_image_q (h𝒰 W hW)) (by
          rintro _ ⟨u, hu, rfl⟩
          obtain ⟨W, hW, huW⟩ := mem_sUnion.1 (hU𝒰 hu)
          exact mem_sUnion.2 ⟨q '' W, ⟨W, hW, rfl⟩, u, huW, rfl⟩)
      refine ⟨𝒰 ∩ image q ⁻¹' ℱ, inter_subset_left,
        (hℱfin.preimage (image_injective.2 q_injective).injOn).inter_of_right 𝒰,
        fun v hv ↦ ?_⟩
      obtain ⟨W', hW'ℱ, hvW'⟩ := mem_sUnion.1 (hVℱ hv)
      obtain ⟨W, hW, rfl⟩ := hℱ𝒰 hW'ℱ
      obtain ⟨w, hw, hwv⟩ := hvW'
      exact mem_sUnion.2 ⟨W, ⟨hW, hW'ℱ⟩, q_injective hwv ▸ hw⟩
  have : SoberSpace ℚ := soberSpace_of_t2Space
  have : LocallyCompactSpace ℚ := locallyCompactSpace_of_sober_of_coreCompact
  exact Rationals.not_weaklyLocallyCompactSpace inferInstance

/-- `RatCofinitePoint` is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace RatCofinitePoint := fun _ ↦
  not_coreCompactSpace coreCompactSpace_of_locallyCompactSpace

end RatCofinitePoint

/-! ### `RealCocountableCofinitePoint` -/

/-- The reals with the co-countable topology and one extra point whose open neighbourhoods are
the cofinite sets containing it. -/
def RealCocountableCofinitePoint : Type := Option ℝ

namespace RealCocountableCofinitePoint

/-- The embedding of the reals. -/
def r (t : ℝ) : RealCocountableCofinitePoint := some t

/-- The extra point. -/
def pt : RealCocountableCofinitePoint := none

instance : Nonempty RealCocountableCofinitePoint := ⟨pt⟩

theorem r_injective : Function.Injective r := Option.some_injective ℝ

theorem r_ne_pt (t : ℝ) : r t ≠ pt := Option.some_ne_none t

theorem r_or_pt (x : RealCocountableCofinitePoint) : (∃ t, x = r t) ∨ x = pt := by
  change Option ℝ at x
  rcases x with _ | t
  exacts [Or.inr rfl, Or.inl ⟨t, rfl⟩]

instance : TopologicalSpace RealCocountableCofinitePoint where
  IsOpen U := (r ⁻¹' U = ∅ ∨ (r ⁻¹' U)ᶜ.Countable) ∧ (pt ∈ U → Uᶜ.Finite)
  isOpen_univ := ⟨Or.inr (by simp), fun _ ↦ by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨?_, fun h ↦ by rw [compl_inter]; exact (hU.2 h.1).union (hV.2 h.2)⟩
    rcases hU.1 with h | h
    · exact Or.inl (by rw [preimage_inter, h, empty_inter])
    rcases hV.1 with h' | h'
    · exact Or.inl (by rw [preimage_inter, h', inter_empty])
    · exact Or.inr (by rw [preimage_inter, compl_inter]; exact h.union h')
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h ↦ ?_⟩
    · by_cases h : ∃ U ∈ S, r ⁻¹' U ≠ ∅
      · obtain ⟨U, hUS, hU⟩ := h
        exact Or.inr (((hS U hUS).1.resolve_left hU).mono
          (compl_subset_compl.2 (preimage_mono (subset_sUnion_of_mem hUS))))
      · push Not at h
        refine Or.inl (eq_empty_iff_forall_notMem.2 fun n hn ↦ ?_)
        obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 hn
        exact (eq_empty_iff_forall_notMem.1 (h U hUS) n) hU
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      exact ((hS U hUS).2 hU).subset (compl_subset_compl.2 (subset_sUnion_of_mem hUS))

theorem isOpen_iff {U : Set RealCocountableCofinitePoint} :
    IsOpen U ↔ (r ⁻¹' U = ∅ ∨ (r ⁻¹' U)ᶜ.Countable) ∧ (pt ∈ U → Uᶜ.Finite) :=
  Iff.rfl

instance : T1Space RealCocountableCofinitePoint := by
  refine ⟨fun x ↦ ⟨⟨Or.inr ?_, fun _ ↦ by rw [compl_compl]; exact finite_singleton x⟩⟩⟩
  rw [preimage_compl, compl_compl]
  exact ((finite_singleton x).preimage r_injective.injOn).countable

instance : CompactSpace RealCocountableCofinitePoint :=
  ⟨isCompact_of_mem_of_cofinite (mem_univ pt) fun _ hU h ↦ hU.2 h⟩

/-- A compact set missing the extra point is finite. -/
theorem finite_of_isCompact {K : Set RealCocountableCofinitePoint} (hK : IsCompact K)
    (hinf : pt ∉ K) : K.Finite := by
  have hKr : K = r '' (r ⁻¹' K) := by
    refine (image_preimage_subset r K).antisymm' fun x hx ↦ ?_
    rcases r_or_pt x with ⟨t, rfl⟩ | rfl
    · exact ⟨t, hx, rfl⟩
    · exact absurd hx hinf
  rw [hKr]
  refine Finite.image r (not_not.1 fun hS ↦ ?_)
  let e := Set.Infinite.natEmbedding _ hS
  let T : Set ℝ := range fun n ↦ (e n : ℝ)
  have hTinf : T.Infinite :=
    infinite_range_of_injective fun m n h ↦ e.injective (Subtype.ext h)
  have hTK : T ⊆ r ⁻¹' K := by rintro _ ⟨n, rfl⟩; exact (e n).property
  let U : T → Set RealCocountableCofinitePoint := fun k ↦ r '' (T \ {(k : ℝ)})ᶜ
  have hUo : ∀ k, IsOpen (U k) := fun k ↦ by
    refine ⟨Or.inr ?_, fun ⟨t, _, ht⟩ ↦ absurd ht (r_ne_pt t)⟩
    rw [preimage_image_eq _ r_injective, compl_compl]
    exact (countable_range _).mono sdiff_subset
  have hcov : K ⊆ ⋃ k, U k := by
    intro y hy
    rcases r_or_pt y with ⟨t, rfl⟩ | rfl
    · by_cases htT : t ∈ T
      · exact mem_iUnion.2 ⟨⟨t, htT⟩, t, (fun h ↦ h.2 rfl), rfl⟩
      · obtain ⟨k₀, hk₀⟩ := hTinf.nonempty
        exact mem_iUnion.2 ⟨⟨k₀, hk₀⟩, t, (fun h ↦ htT h.1), rfl⟩
    · exact absurd hy hinf
  obtain ⟨t, ht⟩ := isCompact_iff_finite_subcover.1 hK U hUo hcov
  obtain ⟨k, hkT, hkt⟩ := (hTinf.sdiff (t.finite_toSet.image Subtype.val)).nonempty
  obtain ⟨j, hj, hkj⟩ := mem_iUnion₂.1 (ht (hTK hkT))
  obtain ⟨k', hk', hk'k⟩ := hkj
  have hkk' := r_injective hk'k
  subst hkk'
  refine hk' ⟨hkT, fun hk ↦ hkt ⟨j, hj, ?_⟩⟩
  exact (mem_singleton_iff.1 hk).symm

instance : WellFilteredSpace RealCocountableCofinitePoint := by
  refine ⟨fun 𝒦 hne hdir h𝒦 U hU hsub ↦ ?_⟩
  have key : ∃ K₀ ∈ 𝒦, (K₀ \ U).Finite := by
    by_cases h : ∃ K₀ ∈ 𝒦, pt ∉ K₀
    · obtain ⟨K₀, hK₀, hinf⟩ := h
      exact ⟨K₀, hK₀, (finite_of_isCompact (h𝒦 K₀ hK₀).1 hinf).subset sdiff_subset⟩
    · push Not at h
      obtain ⟨K₀, hK₀⟩ := hne
      have hinfU : pt ∈ U := hsub (mem_sInter.2 h)
      exact ⟨K₀, hK₀, (hU.2 hinfU).subset fun y hy ↦ hy.2⟩
  obtain ⟨K₀, hK₀, hfin⟩ := key
  suffices H : ∀ F : Set RealCocountableCofinitePoint, F.Finite →
      ∀ K ∈ 𝒦, K \ U ⊆ F → ∃ K' ∈ 𝒦, K' ⊆ U from H _ hfin K₀ hK₀ subset_rfl
  intro F hF
  induction F, hF using Set.Finite.induction_on with
  | empty =>
    intro K hK hKU
    exact ⟨K, hK, fun y hy ↦ by_contra fun h ↦ hKU ⟨hy, h⟩⟩
  | @insert y F hyF hF ih =>
    intro K hK hKU
    by_cases hyU : y ∈ U
    · exact ih K hK fun z hz ↦ (hKU hz).resolve_left fun h ↦ hz.2 (h ▸ hyU)
    · have hy : y ∉ ⋂₀ 𝒦 := fun h ↦ hyU (hsub h)
      obtain ⟨Ky, hKy, hyKy⟩ : ∃ Ky ∈ 𝒦, y ∉ Ky := by simpa [mem_sInter] using hy
      obtain ⟨K', hK', hKK', hKyK'⟩ := hdir K hK Ky hKy
      refine ih K' hK' fun z hz ↦ (hKU ⟨hKK' hz.1, hz.2⟩).resolve_left ?_
      rintro rfl
      exact hyKy (hKyK' hz.1)

/-- `RealCocountableCofinitePoint` is not sober: it is irreducible, but by $T_1$ the closure of
a point is that point. -/
theorem not_soberSpace : ¬SoberSpace RealCocountableCofinitePoint := by
  intro hs
  have hcount : ∀ U : Set RealCocountableCofinitePoint, IsOpen U → U.Nonempty →
      (r ⁻¹' U)ᶜ.Countable := by
    intro U hU ⟨x, hx⟩
    refine hU.1.resolve_left fun h ↦ ?_
    have hxinf : x = pt := by
      rcases r_or_pt x with ⟨t, rfl⟩ | rfl
      · exact absurd (show t ∈ r ⁻¹' U from hx) (by rw [h]; exact notMem_empty t)
      · rfl
    subst hxinf
    refine infinite_range_of_injective r_injective ((hU.2 hx).subset ?_)
    rintro _ ⟨t, rfl⟩ ht
    exact (show t ∉ r ⁻¹' U by rw [h]; exact notMem_empty t) ht
  have hirr : IsIrreducible (univ : Set RealCocountableCofinitePoint) := by
    refine ⟨univ_nonempty, fun U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
    have hc := (hcount U hU ⟨x, hx⟩).union (hcount V hV ⟨y, hy⟩)
    rw [← compl_inter, ← preimage_inter] at hc
    obtain ⟨t, ht⟩ : (r ⁻¹' (U ∩ V)).Nonempty := by
      by_contra hA
      rw [not_nonempty_iff_eq_empty] at hA
      rw [hA, compl_empty] at hc
      exact Cardinal.not_countable_real hc
    exact ⟨r t, mem_univ _, ht⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_univ
  have h1 : (univ : Set RealCocountableCofinitePoint) = {x} := by
    rw [← hx.def, closure_singleton]
  have e0 : r 0 ∈ ({x} : Set RealCocountableCofinitePoint) := h1 ▸ mem_univ _
  have e1 : pt ∈ ({x} : Set RealCocountableCofinitePoint) := h1 ▸ mem_univ _
  rw [mem_singleton_iff] at e0 e1
  exact r_ne_pt 0 (e0.trans e1.symm)

end RealCocountableCofinitePoint

end TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

end

end _Consolidated_003

-- Source: TbeOp0692/Cube.lean
section _Consolidated_004

/-!
# A dimension obstruction from a continuous image of a cube

We give a covering-dimension argument for the cube obstruction used by Banakh and
Zdomskyy in *Closed locally path-connected subspaces of finite-dimensional groups are
locally compact*, Dimension Lemma 2.1. If the images of opposite faces are disjoint,
a particular open cover of the target has no refinement of multiplicity smaller than
the number of its members. We construct the separating partitions one at a time and
apply Alexandroff’s essentiality theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0692

open Set

private abbrev Cube (d : ℕ) := Fin d → unitInterval

/-- Given the face restrictions, we can choose the first k partitions so that their
intersection lies in all the first k open sets and in at least one remaining open set. -/
private theorem partitions {d : ℕ} (A : Fin (d + 1) → Set (Cube d))
    (ho : ∀ i, IsOpen (A i)) (hv : ∀ x, ∃ i, x ∈ A i)
    (h₀ : ∀ (i : Fin d) (x : Cube d), x i = 0 → x ∉ A i.castSucc)
    (h₁ : ∀ (i : Fin d) (x : Cube d), x i = 1 → ∀ j, i.val < j.val → x ∉ A j)
    (k : ℕ) (hk : k ≤ d) :
    ∃ L : Fin d → Set (Cube d),
      (∀ i, i.val < k → IsPartitionBetween (L i) {x | x i = 0} {x | x i = 1}) ∧
      ∀ x, (∀ i, i.val < k → x ∈ L i) →
        (∀ j, j.val < k → x ∈ A j) ∧ ∃ j, k ≤ j.val ∧ x ∈ A j := by
  induction k with
  | zero =>
    refine ⟨fun _ ↦ ∅, fun _ h ↦ False.elim (Nat.not_lt_zero _ h), fun x _ ↦ ?_⟩
    obtain ⟨j, hj⟩ := hv x
    exact ⟨fun _ h ↦ False.elim (Nat.not_lt_zero _ h), j, Nat.zero_le _, hj⟩
  | succ k ih =>
    obtain ⟨L, hL, hs⟩ := ih (by omega)
    let i : Fin d := ⟨k, hk⟩
    let E := ⋂ j : {j : Fin d // j.val < k}, L j.val
    have he : IsClosed E := isClosed_iInter fun j ↦ (hL j.val j.property).1
    let B := ⋃ j : {j : Fin (d + 1) // k < j.val}, A j.val
    have hb : IsOpen B := isOpen_iUnion fun j ↦ ho j.val
    let D := {x : Cube d | x i = 0}
    let T := {x : Cube d | x i = 1}
    have hd : IsClosed D := isClosed_eq (continuous_apply _) continuous_const
    have ht : IsClosed T := isClosed_eq (continuous_apply _) continuous_const
    have hmem (x) (hx : x ∈ E) : x ∈ A i.castSucc ∨ x ∈ B := by
      obtain ⟨j, hj, hxj⟩ := (hs x fun j hj ↦ mem_iInter.mp hx ⟨j, hj⟩).2
      rcases hj.eq_or_lt with h | h
      · left
        have heq : j = i.castSucc := Fin.ext h.symm
        exact heq ▸ hxj
      · exact .inr (mem_iUnion.mpr ⟨⟨j, h⟩, hxj⟩)
    have hdis : Disjoint (D ∪ (E ∩ (A i.castSucc)ᶜ)) (T ∪ (E ∩ Bᶜ)) := by
      refine disjoint_left.mpr fun x hx hy ↦ ?_
      rcases hx with (hx | ⟨hxe, hxa⟩) <;> rcases hy with (hy | ⟨hye, hyb⟩)
      · exact zero_ne_one ((show x i = 0 from hx).symm.trans hy)
      · exact hyb ((hmem x hye).resolve_left (h₀ i x hx))
      · obtain ⟨j, hj⟩ := mem_iUnion.mp ((hmem x hxe).resolve_left hxa)
        exact h₁ i x hy j.val j.property hj
      · exact hyb ((hmem x hxe).resolve_left hxa)
    obtain ⟨U, V, hU, hV, hDU, hTV, hUV⟩ :=
      normal_separation (hd.union (he.inter (ho _).isClosed_compl))
        (ht.union (he.inter hb.isClosed_compl)) hdis
    let L' (j : Fin d) := if j.val = k then (U ∪ V)ᶜ else L j
    refine ⟨L', ?_, ?_⟩
    · intro j hj
      by_cases hjk : j.val = k
      · have hji : j = i := Fin.ext hjk
        subst j
        rw [show L' i = (U ∪ V)ᶜ by simp [L', i]]
        exact ⟨(hU.union hV).isClosed_compl, U, V, hU, hV, hUV, fun _ hx ↦ hDU (.inl hx),
          fun _ hx ↦ hTV (.inl hx), (compl_compl (U ∪ V)).symm⟩
      · simpa only [L', ite_eq_right hjk] using hL j (by omega)
    · intro x hx
      have hold (j : Fin d) (hj : j.val < k) : x ∈ L j := by
        simpa only [L', ite_eq_right hj.ne] using hx j (by omega)
      have hxe : x ∈ E := mem_iInter.mpr fun j ↦ hold j.val j.property
      have hm : x ∉ U ∪ V := by simpa [L', i] using hx i (Nat.lt_succ_self k)
      constructor
      · intro j hj
        by_cases hjk : j.val = k
        · have heq : j = i.castSucc := Fin.ext hjk
          rw [heq]
          by_contra hn
          exact hm (.inl (hDU (.inr ⟨hxe, hn⟩)))
        · exact (hs x hold).1 j (by omega)
      · have hxb : x ∈ B := by
          by_contra hn
          exact hm (.inr (hTV (.inr ⟨hxe, hn⟩)))
        obtain ⟨j, hj⟩ := mem_iUnion.mp hxb
        exact ⟨j.val, j.property, hj⟩

/-- A cover with these restrictions on the faces must have a common point. -/
private theorem meet {d : ℕ} (A : Fin (d + 1) → Set (Cube d))
    (ho : ∀ i, IsOpen (A i)) (hv : ∀ x, ∃ i, x ∈ A i)
    (h₀ : ∀ (i : Fin d) (x : Cube d), x i = 0 → x ∉ A i.castSucc)
    (h₁ : ∀ (i : Fin d) (x : Cube d), x i = 1 → ∀ j, i.val < j.val → x ∉ A j) :
    ∃ x, ∀ i, x ∈ A i := by
  obtain ⟨L, hL, hs⟩ := partitions A ho hv h₀ h₁ d le_rfl
  obtain ⟨x, hx⟩ :=
    PolishSpaces.cube_partition_nonempty_iInter d L (fun i ↦ hL i i.isLt)
  obtain ⟨hall, j, hj, hxj⟩ := hs x fun i _ ↦ mem_iInter.mp hx i
  refine ⟨x, fun i ↦ ?_⟩
  by_cases h : i.val < d
  · exact hall i h
  · rwa [show i = j by omega]

private theorem small_cover {G : Type} [TopologicalSpace G] {n : ℕ} (hG : CoveringDimLe n G)
    (U : Fin (n + 2) → Set G) (ho : ∀ i, IsOpen (U i)) (hcov : ⋃ i, U i = univ) :
    ∃ V : Fin (n + 2) → Set G, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (∀ x, ∃ i, x ∈ V i) ∧ ∀ x, ¬∀ i, x ∈ V i := by
  classical
  obtain ⟨m, W, hw, hc, hord⟩ := hG (n + 2) U ho hcov
  choose k hk using fun j ↦ (hw j).2
  let V i := ⋃ j, ⋃ (_ : k j = i), W j
  refine ⟨V, fun _ ↦ isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (hw j).1, ?_, ?_, ?_⟩
  · intro i x hx
    obtain ⟨j, h⟩ := mem_iUnion.mp hx
    obtain ⟨rfl, hj⟩ := mem_iUnion.mp h
    exact hk j hj
  · intro x
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ j, W j)
    exact ⟨k j, mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨rfl, hj⟩⟩⟩
  · intro x h
    have he : (univ : Set (Fin (n + 2))) ⊆ k '' {j | x ∈ W j} := by
      intro i _
      obtain ⟨j, hj⟩ := mem_iUnion.mp (h i)
      obtain ⟨hi, hy⟩ := mem_iUnion.mp hj
      exact ⟨j, hy, hi⟩
    have hle := (ncard_le_ncard he).trans ((ncard_image_le).trans (hord x))
    simp only [ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin, add_le_add_iff_left,
        Nat.not_ofNat_le_one] at hle

/-- The image of a cube in a space of strictly lower covering dimension identifies
two points on opposite faces. -/
theorem no_cube {n : ℕ} {G : Type} [TopologicalSpace G] [T2Space G]
    (hG : CoveringDimLe n G) (F : (Fin (n + 1) → unitInterval) → G) (hf : Continuous F)
    (hsep : ∀ (i : Fin (n + 1)) (x y : Fin (n + 1) → unitInterval),
      x i = 0 → y i = 1 → F x ≠ F y) : False := by
  classical
  let d := n + 1
  let face (i : Fin d) (t : unitInterval) := F '' {x | x i = t}
  have hface (i t) : IsClosed (face i t) :=
    ((isClosed_eq (continuous_apply i) continuous_const).isCompact.image hf).isClosed
  have hdis (i) : Disjoint (face i 0) (face i 1) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact hsep i x y hx hy he.symm
  let U (j : Fin (d + 1)) :=
    (⋂ i : {i : Fin d // i.val = j.val}, (face i.val 0)ᶜ) ∩
    (⋂ i : {i : Fin d // i.val < j.val}, (face i.val 1)ᶜ)
  have ho (j : Fin (d + 1)) : IsOpen (U j) :=
    (isOpen_iInter_of_finite fun i : {i : Fin d // i.val = j.val} ↦
      (hface i.val 0).isOpen_compl).inter
      (isOpen_iInter_of_finite fun i : {i : Fin d // i.val < j.val} ↦
        (hface i.val 1).isOpen_compl)
  have hcov : (⋃ j, U j) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    let S := Finset.univ.filter fun i : Fin d ↦ x ∈ face i 1
    by_cases hs : S.Nonempty
    · let j := S.min' hs
      have hx : x ∈ face j 1 := (Finset.mem_filter.mp (S.min'_mem hs)).2
      refine ⟨j.castSucc, mem_iInter.mpr fun i ↦ ?_, mem_iInter.mpr fun i ↦ ?_⟩
      · rw [show i.val = j from Fin.ext i.property]
        exact fun h ↦ disjoint_left.mp (hdis j) h hx
      · intro hi
        exact (not_le.mpr (show i.val < j from i.property))
          (S.min'_le i.val (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩))
    · refine ⟨Fin.last d, mem_iInter.mpr fun i ↦ ?_, mem_iInter.mpr fun i ↦ ?_⟩
      · exact False.elim (i.val.isLt.ne i.property)
      · exact fun h ↦ hs ⟨i.val, Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩⟩
  obtain ⟨V, hVo, hVU, hVc, hV⟩ := small_cover hG U ho hcov
  have h₀ (i : Fin d) (x : Cube d) (hx : x i = 0) (h : F x ∈ V i.castSucc) : False :=
    mem_iInter.mp (hVU _ h).1 ⟨i, rfl⟩ ⟨x, hx, rfl⟩
  have h₁ (i : Fin d) (x : Cube d) (hx : x i = 1) (j : Fin (d + 1)) (hj : i.val < j.val)
      (h : F x ∈ V j) : False :=
    mem_iInter.mp (hVU _ h).2 ⟨i, hj⟩ ⟨x, hx, rfl⟩
  obtain ⟨x, hx⟩ := meet (fun j ↦ F ⁻¹' V j) (fun j ↦ (hVo j).preimage hf)
    (fun x ↦ hVc (F x)) h₀ h₁
  exact hV (F x) hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0692

end

end _Consolidated_004

-- Source: TbeOp0692/Hedgehog.lean
section _Consolidated_005

/-!
# A completely metrizable hedgehog of covering dimension at most one

Use positive coordinate segments in ℓ¹, as in the countable hedgehog of
`Spaces.CountableMetricHedgehog`, with an arbitrary nonempty index type. Away from
zero each point of the ambient space has a neighbourhood meeting at most one spine,
so the union of the compact spines is closed. To refine a finite cover we shrink
it separately on each spine, forcing a common choice of label on a uniform ball
about the vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0692

noncomputable section

/-- Ambient space for a hedgehog with spines indexed by `ι`. -/
abbrev Ambient (ι : Type) := lp (fun _ : ι ↦ ℝ) 1

variable {ι : Type} [DecidableEq ι]

/-- Parametrization of the unit coordinate segment at index `i`. -/
def segment (i : ι) (t : I) : Ambient ι := lp.single 1 i (t : ℝ)

/-- The union of the positive unit coordinate segments, in the norm metric. -/
abbrev Hedgehog (ι : Type) [DecidableEq ι] := ↥(⋃ i : ι, range (segment i))

private theorem continuous_segment (i : ι) : Continuous (segment i) :=
  (lp.isometry_single (E := fun _ : ι ↦ ℝ) (p := 1) i).continuous.comp continuous_subtypeVal

omit [DecidableEq ι] in
private theorem continuous_coord (i : ι) : Continuous fun x : Ambient ι ↦ x i :=
  (lp.evalCLM ℝ (fun _ : ι ↦ ℝ) 1 i).continuous

private theorem segment_coord (i : ι) (t : I) : segment i t i = t :=
  lp.single_apply_self (E := fun _ : ι ↦ ℝ) 1 i _

private theorem index_eq {i j : ι} {t : I} (h : segment i t j ≠ 0) : j = i :=
  by_contra fun hji ↦ h (lp.single_apply_ne (E := fun _ : ι ↦ ℝ) 1 i _ hji)

/-- The metric hedgehog is closed in its ambient Banach space. -/
theorem closed_hedgehog [Zero ι] : IsClosed (⋃ i : ι, range (segment i)) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have hx' : ∃ i, x i ≠ 0 := by
    by_contra! h
    apply hx
    refine mem_iUnion.mpr ⟨0, 0, ?_⟩
    change lp.single (E := fun _ : ι ↦ ℝ) 1 0 0 = x
    rw [lp.single_zero]
    ext i
    exact (h i).symm
  obtain ⟨i, hi⟩ := hx'
  have hxi : x ∈ (range (segment i))ᶜ := fun h ↦ hx (mem_iUnion.mpr ⟨i, h⟩)
  have ho : IsOpen {y : Ambient ι | y i ≠ 0} := isOpen_ne_fun (continuous_coord i) continuous_const
  have hc : IsClosed (range (segment i)) := (isCompact_range (continuous_segment i)).isClosed
  refine mem_of_superset (inter_mem (ho.mem_nhds hi) (hc.isOpen_compl.mem_nhds hxi)) ?_
  rintro y ⟨hy, hy'⟩ hyu
  obtain ⟨j, t, rfl⟩ := mem_iUnion.mp hyu
  obtain rfl := index_eq hy
  exact hy' (mem_range_self t)

/-- Completeness of the metric induced from ℓ¹. -/
theorem complete_hedgehog [Zero ι] : CompleteSpace (Hedgehog ι) :=
  closed_hedgehog.isComplete.completeSpace_coe

/-- A spine including the vertex. -/
def spine (i : ι) (t : I) : Hedgehog ι :=
  ⟨segment i t, mem_iUnion.mpr ⟨i, mem_range_self t⟩⟩

/-- The common endpoint. -/
def vertex [Zero ι] : Hedgehog ι := spine 0 0

/-- All spines start at zero. -/
theorem spine_zero [Zero ι] (i : ι) : spine i 0 = vertex := by
  apply Subtype.ext
  change lp.single (E := fun _ : ι ↦ ℝ) 1 i 0 = lp.single 1 0 0
  rw [lp.single_zero, lp.single_zero]

/-- Each spine is continuously parametrized by the unit interval. -/
theorem continuous_spine (i : ι) : Continuous (spine i) :=
  (continuous_segment i).subtype_mk _

/-- Height on a spine is distance from the common endpoint. -/
theorem height [Zero ι] (i : ι) (t : I) : dist (spine i t) vertex = t := by
  rw [← spine_zero i]
  change dist (segment i t) (segment i 0) = _
  unfold segment
  rw [(lp.isometry_single (E := fun _ : ι ↦ ℝ) (p := 1) i).dist_eq]
  simp only [Icc.coe_zero, dist_zero_right, Real.norm_eq_abs, abs_of_nonneg t.property.1]

private theorem on_spine (x : Hedgehog ι) : ∃ i t, x = spine i t := by
  obtain ⟨i, t, ht⟩ := mem_iUnion.mp x.property
  exact ⟨i, t, Subtype.ext ht.symm⟩

private theorem spine_injective (i : ι) : Function.Injective (spine i) := by
  intro s t h
  have he : (spine i s).val i = (spine i t).val i := congrArg (fun x ↦ x.val i) h
  exact Subtype.ext ((segment_coord i s).symm.trans (he.trans (segment_coord i t)))

private theorem open_on_spine {i : ι} {s : Set I} (hs : IsOpen s) {t : I}
    (ht : t ∈ s) (ht' : t ≠ 0) : spine i '' s ∈ 𝓝 (spine i t) := by
  have he := ((continuous_spine i).isClosedEmbedding (spine_injective i)).isEmbedding
  obtain ⟨U, hU, hsU⟩ := he.isInducing.isOpen_iff.mp hs
  have ho : IsOpen {x : Hedgehog ι | x.val i ≠ 0} :=
    isOpen_ne_fun ((continuous_coord i).comp continuous_subtypeVal) continuous_const
  have hti : (spine i t).val i ≠ 0 := by
    change segment i t i ≠ 0
    rw [segment_coord, unitInterval.coe_ne_zero]
    exact ht'
  have htU : spine i t ∈ U := by simpa only [← mem_preimage, hsU] using ht
  refine mem_of_superset (inter_mem (ho.mem_nhds hti) (hU.mem_nhds htU)) ?_
  rintro x ⟨hx, hxU⟩
  obtain ⟨j, u, rfl⟩ := on_spine x
  obtain rfl := index_eq hx
  exact ⟨u, hsU ▸ (show u ∈ spine i ⁻¹' U from hxU), rfl⟩

private theorem same_index {i j : ι} {t u : I} (ht : t ≠ 0)
    (h : spine i t = spine j u) : i = j := by
  apply index_eq (t := u)
  change (spine j u).val i ≠ 0
  rw [← h]
  exact (segment_coord i t).trans_ne (unitInterval.coe_ne_zero.mpr ht)

private theorem shrink_spine [Zero ι] {k : ℕ} (U : Fin k → Set (Hedgehog ι))
    (ho : ∀ a, IsOpen (U a)) (hc : (⋃ a, U a) = univ)
    (b : Fin k) (r : ℝ) (hr : 0 < r) (hball : ball vertex (2 * r) ⊆ U b) (i : ι) :
    ∃ V : Fin k → Set I, (∀ a, IsOpen (V a)) ∧ (∀ a, V a ⊆ spine i ⁻¹' U a) ∧
      (∀ t, ∃ a, t ∈ V a) ∧ (∀ t : I, (t : ℝ) < r → ∀ a, t ∈ V a ↔ a = b) ∧
      ∀ t, {a | t ∈ V a}.ncard ≤ 1 + 1 := by
  let W (a : Fin k) := (spine i ⁻¹' U a) ∩ {t : I | a = b ∨ r < (t : ℝ)}
  have hWo (a) : IsOpen (W a) := by
    apply ((ho a).preimage (continuous_spine i)).inter
    by_cases hab : a = b
    · simp only [hab, true_or, ofPred_true, isOpen_univ]
    · simp only [hab, false_or]
      exact isOpen_lt continuous_const continuous_subtypeVal
  have hWc : (⋃ a, W a) = univ := by
    refine eq_univ_of_forall fun t ↦ mem_iUnion.mpr ?_
    rcases lt_or_ge r (t : ℝ) with ht | ht
    · obtain ⟨a, ha⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (spine i t) : spine i t ∈ ⋃ a, U a)
      exact ⟨a, ha, Or.inr ht⟩
    · refine ⟨b, hball ?_, Or.inl rfl⟩
      rw [mem_ball, height]
      linarith
  obtain ⟨V, hVo, hVW, hVc, hord⟩ := PolishSpaces.unitInterval_dimAtMostOne.out k W hWo hWc
  have hcover (t) : ∃ a, t ∈ V a := mem_iUnion.mp (hVc.symm ▸ mem_univ t : t ∈ ⋃ a, V a)
  refine ⟨V, hVo, fun a _ ht ↦ (hVW a ht).1, hcover, ?_, hord⟩
  intro t ht a
  have key (j) (hj : t ∈ V j) : j = b := (hVW j hj).2.resolve_right ht.not_gt
  refine ⟨key a, fun ha ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcover t
  rwa [ha, ← key j hj]

/-- Each finite open cover admits a finite open refinement of multiplicity at most two. -/
theorem dim_hedgehog [Zero ι] : CoveringDimLe 1 (Hedgehog ι) := by
  intro k U ho hc
  obtain ⟨b, hb⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ vertex : vertex ∈ ⋃ a, U a)
  obtain ⟨ε, hε, hball⟩ := isOpen_iff.mp (ho b) _ hb
  let r := ε / 2
  have hr : 0 < r := half_pos hε
  have hsub : ball vertex (2 * r) ⊆ U b := by
    rwa [show 2 * r = ε from mul_div_cancel₀ _ two_ne_zero]
  choose V hVo hVU hVc hnear horder using shrink_spine U ho hc b r hr hsub
  let A (a : Fin k) := ⋃ i, spine i '' V i a
  have ha (i a t) (ht : t ∈ V i a) : spine i t ∈ A a := mem_iUnion.mpr ⟨i, t, ht, rfl⟩
  have hAo (a) : IsOpen (A a) := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨i, t, ht, rfl⟩ := mem_iUnion.mp hx
    by_cases ht0 : t = 0
    · subst t
      rw [spine_zero]
      have hab := (hnear i 0 hr a).mp ht
      refine mem_of_superset (ball_mem_nhds vertex hr) ?_
      intro y hy
      obtain ⟨j, u, rfl⟩ := on_spine y
      rw [mem_ball, height] at hy
      exact ha j a u ((hnear j u hy a).mpr hab)
    · exact mem_of_superset (open_on_spine (hVo i a) ht ht0)
        (subset_iUnion (fun j ↦ spine j '' V j a) i)
  refine ⟨k, A, fun a ↦ ⟨hAo a, a, ?_⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, t, ht, rfl⟩ := mem_iUnion.mp hx
    exact hVU i a ht
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    obtain ⟨i, t, rfl⟩ := on_spine x
    obtain ⟨a, ha'⟩ := hVc i t
    exact ⟨a, ha i a t ha'⟩
  · intro x
    obtain ⟨i, t, rfl⟩ := on_spine x
    refine le_trans (ncard_le_ncard ?_) (horder i t)
    intro a hx
    obtain ⟨j, u, hu, h⟩ := mem_iUnion.mp hx
    have hut : u = t := Subtype.ext ((height j u).symm.trans (by rw [h, height]))
    subst u
    by_cases ht0 : t = 0
    · subst t
      exact (hnear i 0 hr a).mpr ((hnear j 0 hr a).mp hu)
    · obtain rfl := same_index ht0 h
      exact hu

/-- A continuous map from a separable space to the hedgehog must miss
one entire spine except possibly at its initial point. -/
theorem misses_spine [Uncountable ι] {X : Type} [TopologicalSpace X] [SeparableSpace X]
    (g : X → Hedgehog ι) (hg : Continuous g) :
    ∃ i, ∀ t : I, t ≠ 0 → spine i t ∉ range g := by
  by_contra! h
  let U (i : ι) := {x : X | (g x).val i ≠ 0}
  have ho (i) : IsOpen (U i) :=
    isOpen_ne_fun ((continuous_coord i).comp (continuous_subtypeVal.comp hg)) continuous_const
  have hn (i) : (U i).Nonempty := by
    obtain ⟨t, ht, x, hx⟩ := h i
    refine ⟨x, ?_⟩
    change (g x).val i ≠ 0
    rw [hx]
    exact (segment_coord i t).trans_ne (unitInterval.coe_ne_zero.mpr ht)
  have hd : Pairwise (Function.onFun Disjoint U) := by
    intro i j hij
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    change (g x).val i ≠ 0 at hx
    change (g x).val j ≠ 0 at hy
    obtain ⟨k, t, he⟩ := on_spine (g x)
    rw [he] at hx hy
    exact hij ((index_eq hx).trans (index_eq hy).symm)
  exact not_countable (hd.countable_of_isOpen_disjoint ho hn)

/-- A countable family of spines gives a separable hedgehog. -/
theorem separable_hedgehog [Countable ι] : SeparableSpace (Hedgehog ι) := by
  apply isSeparable_univ_iff.mp
  have hc : (⋃ i : ι, range (spine i)) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    obtain ⟨i, t, rfl⟩ := on_spine x
    exact ⟨i, mem_range_self t⟩
  rw [← hc]
  exact IsSeparable.iUnion fun i ↦ isSeparable_range (continuous_spine i)

/-- With infinitely many spines no compact subset can contain a full positive level. -/
theorem misses_level [Zero ι] [Infinite ι] {K : Set (Hedgehog ι)} (hK : IsCompact K)
    (u : I) (hu : u ≠ 0) : ∃ i, spine i u ∉ K := by
  let U (i : ι) := ball vertex (u : ℝ) ∪ {x : Hedgehog ι | x.val i ≠ 0}
  have ho (i) : IsOpen (U i) := isOpen_ball.union
    (isOpen_ne_fun ((continuous_coord i).comp continuous_subtypeVal) continuous_const)
  have hc : K ⊆ ⋃ i, U i := by
    intro x _
    obtain ⟨i, t, rfl⟩ := on_spine x
    refine mem_iUnion.mpr ⟨i, ?_⟩
    by_cases ht : t = 0
    · left
      rw [mem_ball, height, ht]
      exact unitInterval.coe_pos.mpr (bot_lt_iff_ne_bot.mpr hu)
    · exact .inr ((segment_coord i t).trans_ne (unitInterval.coe_ne_zero.mpr ht))
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U ho hc
  obtain ⟨i, hi⟩ := s.finite_toSet.exists_notMem
  refine ⟨i, fun hx ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hs hx)
  obtain ⟨hjs, hjU⟩ := mem_iUnion.mp hj
  rcases hjU with h | h
  · rw [mem_ball, height] at h
    exact (lt_irrefl _ h)
  · exact hi (index_eq h ▸ hjs)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0692

end

end _Consolidated_005

-- Source: TbeOp2212/Refinement.lean
section _Consolidated_006

/-!
# Pulling a covering-dimension refinement through partitioned fibers

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2212

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space X]
  [T2Space Y] {k : ℕ} {U : Fin k → Set X} {f : X → Y}

private theorem partition_neighborhood (hf : Continuous f) (hU : ∀ i, IsOpen (U i)) (y : Y)
    {m : ℕ} (K : Fin m → Set X) (hK : ∀ j, IsClosed (K j) ∧ ∃ i, K j ⊆ U i)
    (hdis : Pairwise (Disjoint on K)) (hcov : f ⁻¹' {y} ⊆ ⋃ j, K j) :
    ∃ (O : Set Y) (W : Fin m → Set X), IsOpen O ∧ y ∈ O ∧
      (∀ j, IsOpen (W j) ∧ ∃ i, W j ⊆ U i) ∧ Pairwise (Disjoint on W) ∧
      f ⁻¹' O ⊆ ⋃ j, W j := by
  classical
  obtain ⟨V, hV, hKV, hd⟩ := TbeOp1242.exists_pairwise_disjoint_open_nhds
    K (fun j ↦ (hK j).1) hdis
  choose b hb using fun j ↦ (hK j).2
  let W (j) := V j ∩ U (b j)
  have hW (j) : IsOpen (W j) := (hV j).inter (hU _)
  let O := (f '' (⋃ j, W j)ᶜ)ᶜ
  refine ⟨O, W, (hf.isClosedMap _ (isOpen_iUnion hW).isClosed_compl).isOpen_compl, ?_,
    fun j ↦ ⟨hW j, b j, inter_subset_right⟩,
    fun i j hij ↦ (hd hij).mono inter_subset_left inter_subset_left, ?_⟩
  · rintro ⟨x, hx, hxy⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov hxy)
    exact hx (mem_iUnion.mpr ⟨j, hKV j hj, hb j hj⟩)
  · intro x hx
    by_contra hn
    exact hx ⟨x, hn, rfl⟩

/-- Finite closed disjoint partitions refining a given cover on each fiber give an ambient
refinement of order bounded by the covering dimension of the compact Hausdorff base. -/
theorem refine_of_fiber_partitions [CompactSpace Y] {n : ℕ} (hf : Continuous f)
    (hdim : CoveringDimLe n Y) (hU : ∀ i, IsOpen (U i))
    (hpart : ∀ y, ∃ (m : ℕ) (K : Fin m → Set X),
      (∀ j, IsClosed (K j) ∧ ∃ i, K j ⊆ U i) ∧ Pairwise (Disjoint on K) ∧
        f ⁻¹' {y} ⊆ ⋃ j, K j) :
    ∃ (κ : Type) (_ : Finite κ) (V : κ → Set X),
      (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j) = univ ∧
        ∀ x : X, {j : κ | x ∈ V j}.ncard ≤ n + 1 := by
  classical
  choose m K hK hd hc using hpart
  choose O W hO hyO hW hdW hcov using
    fun y ↦ partition_neighborhood hf hU y (K y) (hK y) (hd y) (hc y)
  have hu : (⋃ y, O y) = univ := eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, hyO y⟩
  obtain ⟨s, hs⟩ := (IsOpenCover.of_sets hO hu).exists_finite_of_compactSpace
  obtain ⟨l, P, hP, hPc, ho⟩ := TbeOp1242.coveringDimLe_exists_refinement hdim
    (fun b : s ↦ O b.val) (fun _ ↦ hO _) hs.iSup_set_eq_univ
  choose b hb using fun j ↦ (hP j).2
  let κ := (j : Fin l) × Fin (m (b j).val)
  let V (a : κ) := f ⁻¹' P a.1 ∩ W (b a.1).val a.2
  refine ⟨κ, inferInstance, V, fun a ↦ ⟨((hP _).1.preimage hf).inter (hW _ _).1, ?_⟩,
    eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨i, hi⟩ := (hW (b a.1).val a.2).2
    exact ⟨i, inter_subset_right.trans hi⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (hPc ▸ mem_univ (f x))
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (b j).val (hb j hj))
    exact mem_iUnion.mpr ⟨⟨j, i⟩, hj, hi⟩
  · apply le_trans _ (ho (f x))
    apply ncard_le_ncard_of_injOn (s := {a : κ | x ∈ V a}) (t := {j | f x ∈ P j})
      (fun a : κ ↦ a.1) (fun _ ha ↦ ha.1)
    rintro ⟨j, i⟩ hi ⟨j', i'⟩ hi' he
    change j = j' at he
    subst j'
    have h : i = i' := by
      by_contra hn
      exact disjoint_left.1 (hdW (b j).val hn) hi.2 hi'.2
    cases h
    rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp2212

end

end _Consolidated_006

-- Source: TbeOp4484/Knaster.lean
section _Consolidated_007

/-!
# The three-branch Knaster continuum and its involution

Reflection of the interval commutes with its three-branch sawtooth map. The induced
involution of the inverse limit interchanges the constant endpoint sequences.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Set Topology unitInterval
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4484

/-- The piecewise linear fold with slopes three, minus three and three. -/
def fold (t : ℝ) := max (3 * t - 2) (min (3 * t) (2 - 3 * t))

/-- The fold preserves the unit interval. -/
theorem fold_mem (t : I) : fold t ∈ Icc (0 : ℝ) 1 := by
  have ht₀ := t.property.1
  have ht₁ := t.property.2
  simp only [mem_Icc, fold, max_def, min_def]
  split_ifs <;> constructor <;> linarith

/-- The three-branch sawtooth bonding map. -/
def bond : C(I, I) where
  toFun x := ⟨fold x, fold_mem x⟩
  continuous_toFun := by unfold fold; fun_prop

/-- The bonding map commutes with reflection. -/
theorem bond_symm (x : I) : bond (σ x) = σ (bond x) := by
  apply Subtype.ext
  change fold (1 - (x : ℝ)) = 1 - fold x
  simp only [fold, max_def, min_def]
  split_ifs <;> linarith

private def a : I := ⟨1 / 3, by constructor <;> norm_num⟩
private def b : I := ⟨2 / 3, by constructor <;> norm_num⟩

private theorem bond_zero : bond 0 = 0 := Subtype.ext (by norm_num [bond, fold])
private theorem bond_one : bond 1 = 1 := Subtype.ext (by norm_num [bond, fold])
private theorem bond_a : bond a = 1 := Subtype.ext (by norm_num [bond, fold, a])
private theorem bond_b : bond b = 0 := Subtype.ext (by norm_num [bond, fold, b])

private theorem full {K : Set I} (hK : IsPreconnected K) {x y : I}
    (hx : x ∈ K) (hy : y ∈ K) (hx' : bond x = 0) (hy' : bond y = 1) :
    bond '' K = univ := by
  have h := hK.image bond bond.continuous.continuousOn
  exact eq_univ_of_forall fun z ↦ h.Icc_subset ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩ ⟨bot_le, le_top⟩

private theorem surjective_bond : Function.Surjective bond := by
  simpa only [image_univ, range_eq_univ] using
    full isPreconnected_univ (mem_univ 0) (mem_univ 1) bond_zero bond_one

private theorem fold_cover {K L : Set I} (hK : IsPreconnected K) (hL : IsPreconnected L)
    (hcov : K ∪ L = univ) : bond '' K = univ ∨ bond '' L = univ := by
  have h₀ : (0 : I) ∈ K ∪ L := hcov ▸ mem_univ 0
  have ha : a ∈ K ∪ L := hcov ▸ mem_univ a
  have hb : b ∈ K ∪ L := hcov ▸ mem_univ b
  have hab : a ∈ Icc (0 : I) b := ⟨bot_le, by change (1 : ℝ) / 3 ≤ 2 / 3; norm_num⟩
  rcases ha with ha | ha
  · by_cases h : (0 : I) ∈ K
    · exact Or.inl (full hK h ha bond_zero bond_a)
    · by_cases h' : b ∈ K
      · exact Or.inl (full hK h' ha bond_b bond_a)
      · have hm := hL.Icc_subset (h₀.resolve_left h) (hb.resolve_left h') hab
        exact Or.inr (full hL (h₀.resolve_left h) hm bond_zero bond_a)
  · by_cases h : (0 : I) ∈ L
    · exact Or.inr (full hL h ha bond_zero bond_a)
    · by_cases h' : b ∈ L
      · exact Or.inr (full hL h' ha bond_b bond_a)
      · have hm := hK.Icc_subset (h₀.resolve_right h) (hb.resolve_right h') hab
        exact Or.inl (full hK (h₀.resolve_right h) hm bond_zero bond_a)

/-- The inverse limit of the interval under the three-branch sawtooth map. -/
abbrev Knaster := Limit (X := fun _ ↦ I) (fun _ ↦ bond)

/-- A compatible metric for the inverse-limit topology. -/
@[instance_reducible] def knasterMetric : MetricSpace Knaster :=
  TopologicalSpace.metrizableSpaceMetric Knaster

attribute [local instance] knasterMetric

private def endpoint (i : I) (h : bond i = i) : Knaster := ⟨fun _ ↦ i, fun _ ↦ h⟩

private theorem endpoints_ne : endpoint 0 bond_zero ≠ endpoint 1 bond_one :=
  fun h ↦ zero_ne_one (congrArg (fun x : Knaster ↦ x.val 0) h)

/-- The constant endpoint threads give distinct points. -/
instance : Nontrivial Knaster := ⟨⟨_, _, endpoints_ne⟩⟩

/-- The three-branch Knaster continuum is chainable. -/
theorem knaster_chainable : IsChainableContinuum Knaster := by
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩, ?_⟩
  have h := ArcLike.hasIntervalMaps_of_inverse_limit_homeomorph (fun _ ↦ bond)
    (fun _ ↦ surjective_bond) (Homeomorph.refl Knaster)
  intro ε hε
  obtain ⟨f, hf, hsmall⟩ := h ε hε
  exact ⟨f, f.continuous, hf, fun _ x y hx hy ↦ hsmall x y (hx.trans hy.symm)⟩

/-- The three-branch Knaster continuum is indecomposable. -/
theorem knaster_indecomposable : IndecomposableSpace Knaster :=
  indecomposableSpace (X := fun _ ↦ I) (fun _ ↦ bond) (fun _ ↦ surjective_bond)
    (fun _ _ _ _ hK _ hL hcov ↦ fold_cover hK hL hcov)

/-- Coordinatewise reflection through the midpoint of the interval. -/
def reflection : C(Knaster, Knaster) :=
  lift (X := fun _ ↦ I) (fun _ ↦ bond)
    (fun n ↦ unitInterval.symmHomeomorph.toContinuousMap.comp (projection _ n))
    (fun n x ↦ (bond_symm _).trans (congrArg _ (x.property n)))

/-- Applying the coordinate reflection twice fixes each point. -/
theorem reflection_involutive : Function.Involutive reflection := fun x ↦
  Subtype.ext (funext fun n ↦ unitInterval.symm_symm (x.val n))

/-- Reflection interchanges the two distinct constant endpoint sequences. -/
theorem exists_reflection_ne : ∃ x : Knaster, reflection x ≠ x := by
  refine ⟨endpoint 0 bond_zero, ?_⟩
  have h : reflection (endpoint 0 bond_zero) = endpoint 1 bond_one :=
    Subtype.ext (funext fun _ ↦ unitInterval.symm_zero)
  exact fun he ↦ endpoints_ne (he.symm.trans h)

end TopologyByExample.OpenProblems.Solutions.TbeOp4484

end

end _Consolidated_007
