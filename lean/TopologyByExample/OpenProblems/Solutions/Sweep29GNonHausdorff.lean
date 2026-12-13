/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Spaces.Rationals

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
    have hEq : a = b := by simpa [SpecLE] using hab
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
    simp [hyU, hy]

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
