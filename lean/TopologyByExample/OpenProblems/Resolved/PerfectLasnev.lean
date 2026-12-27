/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.DefinitionsExt
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Closed images of perfect preimages of normal semi-stratifiable spaces

Let `Z` be a normal Hausdorff semi-stratifiable space, let `p : X → Z` be a perfect map, where `X`
is a Hausdorff space, and let `f : X → Y` be a closed continuous map onto a Hausdorff space. Then
the fibres `f⁻¹(y)` are compact for all `y` outside a `σ`-closed discrete subset of `Y`. This
answers Question 7 of Chapter 68 (S. Lin) of *Open Problems in Topology II*.

The proof uses the following fact, a form of a theorem of Creede: on a closed noncompact subset of
`Z` some continuous real-valued function on `Z` is unbounded, with values `0, 1, 2, …` at points
`ζ 0, ζ 1, …` of the set. We choose such a sequence `ζ y` in `p(f⁻¹(y))` for every `y` with a
noncompact fibre, and apply to these points of `Z^ω`, and then to the points `ζ y 0`, the lemma
that a subset without nontrivial convergent sequences is a countable union of closed discrete sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.PerfectPreimageLasnev

open Opit2Ch57To70

/-! ### Closed discrete sets and sequences -/

/-- A set is closed discrete: every point has a neighbourhood containing no other point of it. -/
private def CD {S : Type} [TopologicalSpace S] (A : Set S) : Prop :=
  ∀ z, ∃ O, IsOpen O ∧ z ∈ O ∧ O ∩ A ⊆ {z}

private theorem CD.of_finite {S : Type} [TopologicalSpace S] [T1Space S] {A : Set S}
    (h : ∀ z, ∃ O, IsOpen O ∧ z ∈ O ∧ (O ∩ A).Finite) : CD A := by
  intro z
  obtain ⟨O, hO, hz, hfin⟩ := h z
  refine ⟨O \ ((O ∩ A) \ {z}), hO.sdiff (hfin.subset sdiff_subset).isClosed,
    ⟨hz, fun h ↦ h.2 rfl⟩, ?_⟩
  rintro y ⟨⟨hy, hyn⟩, hyA⟩
  exact by_contra fun h ↦ hyn ⟨⟨hy, hyA⟩, h⟩

private theorem CD.isClosed {S : Type} [TopologicalSpace S] {A : Set S} (h : CD A) :
    IsClosed A := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro z hz
  obtain ⟨O, hO, hzO, hOA⟩ := h z
  refine ⟨O, fun y hy hyA ↦ hz ?_, hO, hzO⟩
  rw [← (show y = z from hOA ⟨hy, hyA⟩)]
  exact hyA

private theorem CD.discrete {S : Type} [TopologicalSpace S] {A : Set S} (h : CD A) :
    DiscreteTopology A := by
  rw [discreteTopology_subtype_iff']
  intro z hz
  obtain ⟨O, hO, hzO, hOA⟩ := h z
  exact ⟨O, hO, hOA.antisymm (singleton_subset_iff.mpr ⟨hzO, hz⟩)⟩

private theorem exists_injective_subseq {α : Type} (u : ℕ → α) (h : ∀ v, ∀ᶠ n in atTop, u n ≠ v) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Injective (u ∘ φ) := by
  obtain ⟨φ, -, hφ⟩ := exists_seq_of_forall_finset_exists (fun _ : ℕ ↦ True)
    (fun m n ↦ m < n ∧ u m ≠ u n) fun s _ ↦ by
      have h1 : ∀ᶠ n in atTop, ∀ m ∈ s, m < n ∧ u m ≠ u n :=
        (eventually_all_finset s).mpr fun m _ ↦
          (eventually_gt_atTop m).and ((h (u m)).mono fun n hn ↦ hn.symm)
      obtain ⟨n, hn⟩ := h1.exists
      exact ⟨n, trivial, hn⟩
  refine ⟨φ, fun m n hmn ↦ (hφ m n hmn).1, fun m n hmn ↦ ?_⟩
  rcases lt_trichotomy m n with hl | hl | hl
  · exact absurd hmn (hφ m n hl).2
  · exact hl
  · exact absurd hmn.symm (hφ n m hl).2

private theorem exists_injective_subseq_of_tendsto {S : Type} [TopologicalSpace S] [T2Space S]
    {u : ℕ → S} {z : S} (hu : Tendsto u atTop (𝓝 z)) (hne : ∀ n, u n ≠ z) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Injective (u ∘ φ) := by
  refine exists_injective_subseq u fun v ↦ ?_
  by_cases hv : v = z
  · subst hv
    exact Eventually.of_forall hne
  · exact hu.eventually_ne (Ne.symm hv)

/-! ### Closed noncompact sets in normal semi-stratifiable spaces -/

section Noncompact

variable {Z : Type} [TopologicalSpace Z] [T2Space Z] [NormalSpace Z]

omit [T2Space Z] in
private theorem exists_function {a : ℕ → Z} (ha : Injective a) (hcd : CD (range a)) :
    ∃ h : Z → ℝ, Continuous h ∧ ∀ k, h (a k) = k := by
  have := hcd.discrete
  let e := Equiv.ofInjective a ha
  obtain ⟨h, hh⟩ := ContinuousMap.exists_restrict_eq hcd.isClosed
    (⟨fun z ↦ (e.symm z : ℝ), continuous_of_discreteTopology⟩ : C(range a, ℝ))
  refine ⟨h, h.continuous, fun k ↦ ?_⟩
  have h1 := DFunLike.congr_fun hh (e k)
  have h2 : (e.symm (e k) : ℝ) = k := by rw [e.symm_apply_apply]
  exact h1.trans h2

omit [NormalSpace Z] in
/-- An open cover of a closed set without infinite closed discrete subsets has a countable
subcover. -/
private theorem exists_countable_subcover (hZ : IsSemiStratifiable Z) {B : Set Z}
    (hB : IsClosed B) (hno : ∀ a : ℕ → Z, Injective a → (∀ k, a k ∈ B) → ¬ CD (range a))
    {ι : Type} (U : ι → Set Z) (hU : ∀ i, IsOpen (U i)) (hBU : B ⊆ ⋃ i, U i) :
    ∃ S : Set ι, S.Countable ∧ B ⊆ ⋃ i ∈ S, U i := by
  classical
  obtain ⟨F, hF, hFU, hFm⟩ := hZ
  let : LinearOrder ι := WellOrderingRel.isWellOrder.linearOrder
  have hwf : WellFounded (fun i j : ι ↦ i < j) := WellOrderingRel.isWellOrder.wf
  have hleast (z : Z) (hz : z ∈ B) : ∃ i, z ∈ U i ∧ ∀ j, z ∈ U j → i ≤ j := by
    have hne : {i | z ∈ U i}.Nonempty := mem_iUnion.mp (hBU hz)
    exact ⟨hwf.min _ hne, hwf.min_mem _ hne, fun j hj ↦ not_lt.mp (hwf.not_lt_min _ hj)⟩
  let S (n : ℕ) : Set ι := {i | ∃ z ∈ B, (z ∈ U i ∧ ∀ j, z ∈ U j → i ≤ j) ∧ z ∈ F n (U i)}
  have hS (n : ℕ) : (S n).Finite := by
    by_contra hinf
    let e := Set.Infinite.natEmbedding (S n) hinf
    have hx (k : ℕ) := (e k).property
    choose x hxB hx hxF using hx
    have hinj : Injective x := by
      intro k l hkl
      refine e.injective (Subtype.ext (le_antisymm ((hx k).2 _ ?_) ((hx l).2 _ ?_)))
      · exact hkl ▸ (hx l).1
      · exact hkl ▸ (hx k).1
    refine hno x hinj hxB (CD.of_finite fun z ↦ ?_)
    by_cases hz : z ∈ B
    · obtain ⟨i, hi, hil⟩ := hleast z hz
      have hopen : IsOpen (⋃ j ∈ Iio i, U j) := isOpen_biUnion fun j _ ↦ hU j
      refine ⟨U i \ F n (⋃ j ∈ Iio i, U j), (hU i).sdiff (hF n _ hopen), ⟨hi, fun h ↦ ?_⟩, ?_⟩
      · have h1 : z ∈ ⋃ j ∈ Iio i, U j := hFU _ hopen ▸ mem_iUnion.mpr ⟨n, h⟩
        obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp h1
        exact absurd (hil j hzj) (not_le.mpr hj)
      · refine Set.Subsingleton.finite ?_
        have key (k : ℕ) (hk : x k ∈ U i \ F n (⋃ j ∈ Iio i, U j)) : (e k).val = i := by
          refine le_antisymm ((hx k).2 i hk.1) (not_lt.mp fun hlt ↦ hk.2 ?_)
          exact hFm n _ _ (hU _) hopen
            (subset_biUnion_of_mem (u := fun j ↦ U j) (show (e k).val ∈ Iio i from hlt)) (hxF k)
        rintro _ ⟨h1, k, rfl⟩ _ ⟨h2, l, rfl⟩
        rw [e.injective (Subtype.ext ((key k h1).trans (key l h2).symm))]
    · exact ⟨Bᶜ, hB.isOpen_compl, hz, by
        convert Set.finite_empty
        refine eq_empty_of_forall_notMem ?_
        rintro _ ⟨h, k, rfl⟩
        exact h (hxB k)⟩
  refine ⟨⋃ n, S n, countable_iUnion fun n ↦ (hS n).countable, fun z hz ↦ ?_⟩
  obtain ⟨i, hi, hil⟩ := hleast z hz
  obtain ⟨n, hn⟩ := mem_iUnion.mp ((hFU _ (hU i)).symm ▸ hi : z ∈ ⋃ n, F n (U i))
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨n, z, hz, ⟨hi, hil⟩, hn⟩, hi⟩

omit [NormalSpace Z] in
private theorem isCompact_of_forall (hZ : IsSemiStratifiable Z) {B : Set Z}
    (hB : IsClosed B) (hno : ∀ a : ℕ → Z, Injective a → (∀ k, a k ∈ B) → ¬ CD (range a)) :
    IsCompact B := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hBU ↦ ?_
  obtain ⟨S, hS, hBS⟩ := exists_countable_subcover hZ hB hno U hU hBU
  rcases B.eq_empty_or_nonempty with rfl | ⟨z₀, hz₀⟩
  · exact ⟨∅, empty_subset _⟩
  have hSne : S.Nonempty := by
    obtain ⟨i, hi, -⟩ := mem_iUnion₂.mp (hBS hz₀)
    exact ⟨i, hi⟩
  obtain ⟨e, rfl⟩ := hS.exists_eq_range hSne
  by_contra! hcon
  have hx (n : ℕ) : ∃ z ∈ B, ∀ k < n, z ∉ U (e k) := by
    obtain ⟨z, hz, hzn⟩ := not_subset.mp (hcon ((Finset.range n).image e))
    refine ⟨z, hz, fun k hk h ↦ hzn (mem_iUnion₂.mpr ⟨e k, ?_, h⟩)⟩
    exact Finset.mem_image_of_mem e (Finset.mem_range.mpr hk)
  choose x hxB hx using hx
  have hfin (z : Z) : ∃ O, IsOpen O ∧ z ∈ O ∧ {n | x n ∈ O}.Finite := by
    by_cases hz : z ∈ B
    · obtain ⟨_, ⟨k, rfl⟩, hk⟩ := mem_iUnion₂.mp (hBS hz)
      exact ⟨U (e k), hU _, hk, (finite_Iic k).subset fun n hn ↦
        not_lt.mp fun hlt ↦ hx n k hlt hn⟩
    · refine ⟨Bᶜ, hB.isOpen_compl, hz, ?_⟩
      exact Set.finite_empty.subset fun n (hn : x n ∈ Bᶜ) ↦ hn (hxB n)
  obtain ⟨φ, hφ, hinj⟩ := exists_injective_subseq x fun v ↦ by
    obtain ⟨O, -, hv, hO⟩ := hfin v
    obtain ⟨N, hN⟩ := hO.bddAbove
    filter_upwards [eventually_gt_atTop N] with n hn h
    exact absurd (hN (show x n ∈ O from h ▸ hv)) (not_le.mpr hn)
  refine hno _ hinj (fun k ↦ hxB _) (CD.of_finite fun z ↦ ?_)
  obtain ⟨O, hO, hzO, hOf⟩ := hfin z
  refine ⟨O, hO, hzO, (hOf.image x).subset ?_⟩
  rintro _ ⟨h, k, rfl⟩
  exact ⟨φ k, h, rfl⟩

private theorem exists_unbounded (hZ : IsSemiStratifiable Z) {B : Set Z} (hB : IsClosed B)
    (hBc : ¬ IsCompact B) :
    ∃ (a : ℕ → Z) (h : Z → ℝ), (∀ k, a k ∈ B) ∧ Continuous h ∧ ∀ k, h (a k) = k := by
  by_contra! hcon
  refine hBc (isCompact_of_forall hZ hB fun a ha haB hcd ↦ ?_)
  obtain ⟨h, hh, hha⟩ := exists_function ha hcd
  obtain ⟨k, hk⟩ := hcon a h haB hh
  exact hk (hha k)

end Noncompact

/-! ### Subsets without nontrivial convergent sequences -/

/-- The space has open neighbourhoods `g n s` such that `z ∈ g n (s n)` for almost all `n` implies
that `s n` converges to `z`. -/
private def HasG (S : Type) [TopologicalSpace S] : Prop :=
  ∃ g : ℕ → S → Set S, (∀ n s, IsOpen (g n s) ∧ s ∈ g n s) ∧
    ∀ (s : ℕ → S) (z : S), (∀ᶠ n in atTop, z ∈ g n (s n)) → Tendsto s atTop (𝓝 z)

private theorem hasG_of_isSemiStratifiable {Z : Type} [TopologicalSpace Z] [T1Space Z]
    (hZ : IsSemiStratifiable Z) : HasG Z := by
  obtain ⟨F, hF, hFU, hFm⟩ := hZ
  refine ⟨fun n s ↦ (⋃ j ∈ Iic n, F j {s}ᶜ)ᶜ, fun n s ↦ ⟨?_, fun h ↦ ?_⟩, fun s z hs ↦ ?_⟩
  · exact ((finite_Iic n).isClosed_biUnion fun j _ ↦ hF j _ isOpen_compl_singleton).isOpen_compl
  · obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp h
    have h1 : s ∈ ({s}ᶜ : Set Z) := hFU _ isOpen_compl_singleton ▸ mem_iUnion.mpr ⟨j, hj⟩
    exact h1 rfl
  · rw [tendsto_nhds]
    intro V hV hz
    obtain ⟨m, hm⟩ := mem_iUnion.mp ((hFU V hV).symm ▸ hz : z ∈ ⋃ n, F n V)
    filter_upwards [hs, eventually_ge_atTop m] with n hn hmn
    refine by_contra fun h ↦ hn (mem_iUnion₂.mpr ⟨m, hmn, ?_⟩)
    exact hFm m V _ hV isOpen_compl_singleton (subset_compl_singleton_iff.mpr h) hm

private theorem HasG.pi {S : Type} [TopologicalSpace S] (hS : HasG S) : HasG (ℕ → S) := by
  obtain ⟨g, hg, hgs⟩ := hS
  refine ⟨fun n ζ ↦ ⋂ i ∈ Iio n, (fun η : ℕ → S ↦ η i) ⁻¹' g n (ζ i), fun n ζ ↦ ⟨?_, ?_⟩,
    fun s z hs ↦ tendsto_pi_nhds.mpr fun i ↦ hgs _ _ ?_⟩
  · exact (finite_Iio n).isOpen_biInter fun i _ ↦ (hg n _).1.preimage (continuous_apply i)
  · exact mem_iInter₂.mpr fun i _ ↦ (hg n _).2
  · filter_upwards [hs, eventually_gt_atTop i] with n hn hin
    exact mem_iInter₂.mp hn i hin

private theorem exists_split {S : Type} [TopologicalSpace S] [T1Space S] (hS : HasG S) {Y : Type}
    (T : Set Y) (a : Y → S)
    (hT : ∀ t ∈ T, ∀ s : ℕ → Y, (∀ n, s n ∈ T ∧ a (s n) ≠ a t) →
      ¬ Tendsto (a ∘ s) atTop (𝓝 (a t))) :
    ∃ T' : ℕ → Set Y, T ⊆ ⋃ n, T' n ∧ ∀ n, T' n ⊆ T ∧ CD (a '' T' n) := by
  obtain ⟨g, hg, hgs⟩ := hS
  let R (n : ℕ) : Set Y := {t ∈ T | ∀ s ∈ T, a s ≠ a t → a t ∉ g n (a s)}
  let O (n : ℕ) : Set S := ⋃ t ∈ R n, g n (a t)
  let C (n j : ℕ) : Set S := (⋃ z ∈ (O n)ᶜ, g j z)ᶜ
  have hO (n : ℕ) : IsOpen (O n) := isOpen_biUnion fun t _ ↦ (hg n _).1
  refine ⟨fun m ↦ {t ∈ R m.unpair.1 | a t ∈ C m.unpair.1 m.unpair.2}, fun t ht ↦ ?_,
    fun m ↦ ⟨fun t ht ↦ ht.1.1, ?_⟩⟩
  · obtain ⟨n, hn⟩ : ∃ n, t ∈ R n := by
      by_contra! hcon
      have h1 (n : ℕ) : ∃ s ∈ T, a s ≠ a t ∧ a t ∈ g n (a s) := by
        by_contra! h
        exact hcon n ⟨ht, h⟩
      choose s hs hst hsg using h1
      exact hT t ht s (fun n ↦ ⟨hs n, hst n⟩) (hgs _ _ (Eventually.of_forall hsg))
    obtain ⟨j, hj⟩ : ∃ j, a t ∈ C n j := by
      by_contra! hcon
      have h1 (j : ℕ) : ∃ z ∈ (O n)ᶜ, a t ∈ g j z := by
        obtain ⟨z, hz, h⟩ := mem_iUnion₂.mp (not_not.mp (hcon j))
        exact ⟨z, hz, h⟩
      choose z hz hzg using h1
      exact (hO n).isClosed_compl.mem_of_tendsto (hgs z _ (Eventually.of_forall hzg))
        (Eventually.of_forall hz) (mem_iUnion₂.mpr ⟨t, hn, (hg n _).2⟩)
    refine mem_iUnion.mpr ⟨Nat.pair n j, ?_⟩
    simp only [Nat.unpair_pair, mem_ofPred_eq]
    exact ⟨hn, hj⟩
  · refine CD.of_finite fun z ↦ ?_
    by_cases hz : z ∈ O m.unpair.1
    · obtain ⟨t, ht, hzt⟩ := mem_iUnion₂.mp hz
      refine ⟨_, (hg _ _).1, hzt, (finite_singleton (a t)).subset ?_⟩
      rintro _ ⟨h, s, hs, rfl⟩
      exact by_contra fun hne ↦ hs.1.2 t ht.1 (Ne.symm hne) h
    · refine ⟨⋃ z ∈ (O m.unpair.1)ᶜ, g m.unpair.2 z, isOpen_biUnion fun z _ ↦ (hg _ _).1,
        mem_iUnion₂.mpr ⟨z, hz, (hg _ _).2⟩, ?_⟩
      convert Set.finite_empty
      refine eq_empty_of_forall_notMem ?_
      rintro _ ⟨h, s, hs, rfl⟩
      exact hs.2 h

/-! ### The images of the fibres -/

section Fibres

variable {X Z Y : Type} [TopologicalSpace X] [TopologicalSpace Z] [TopologicalSpace Y]
  {p : X → Z} {f : X → Y}

/-- Points of a locally finite family of points in the sets `p(f⁻¹(t i))`. -/
private theorem isClosed_of_locallyFinite [T1Space X] (hp : Continuous p) (hf : IsClosedMap f)
    {ι : Type} {t : ι → Y} {b : ι → Z} (hb : ∀ i, b i ∈ p '' (f ⁻¹' {t i}))
    (hfin : ∀ z, ∃ O, IsOpen O ∧ z ∈ O ∧ {i | b i ∈ O}.Finite) :
    ∀ T ⊆ range t, IsClosed T := by
  intro T hT
  choose x hx hxb using hb
  have hlf : LocallyFinite fun i : {i // t i ∈ T} ↦ ({x i} : Set X) := by
    intro y
    obtain ⟨O, hO, hy, hOf⟩ := hfin (p y)
    refine ⟨p ⁻¹' O, (hO.preimage hp).mem_nhds hy,
      (hOf.preimage Subtype.val_injective.injOn).subset ?_⟩
    rintro i ⟨_, h, h'⟩
    cases (show _ = x i from h)
    have h2 : p (x i) ∈ O := h'
    rw [hxb i] at h2
    exact h2
  convert hf _ (hlf.isClosed_iUnion fun i ↦ isClosed_singleton) using 1
  ext y
  constructor
  · intro hy
    obtain ⟨i, rfl⟩ := hT hy
    exact ⟨x i, mem_iUnion.mpr ⟨⟨i, hy⟩, rfl⟩, hx i⟩
  · rintro ⟨_, h, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    cases (show _ = x i from hi)
    exact (show f (x i) = t i from hx i) ▸ i.property

private theorem not_forall_isClosed [T2Space X] (hp : IsPerfectMap p)
    (hf : Continuous f) {t : ℕ → Y} (ht : Injective t) {b : ℕ → Z}
    (hb : ∀ i, b i ∈ p '' (f ⁻¹' {t i})) {z : Z} (hz : Tendsto b atTop (𝓝 z)) :
    ¬ ∀ T ⊆ range t, IsClosed T := by
  intro hcl
  choose x hx hxb using hb
  have hprop : IsProperMap p :=
    isProperMap_iff_isClosedMap_and_compact_fibers.mpr ⟨hp.1, hp.2.1, hp.2.2.2⟩
  have hK : IsCompact (p ⁻¹' insert z (range b)) :=
    hprop.isCompact_preimage hz.isCompact_insert_range
  have hV (n : ℕ) : IsClosed (p ⁻¹' insert z (range b) ∩ f ⁻¹' (t '' Ici n)) :=
    hK.isClosed.inter ((hcl _ (image_subset_range _ _)).preimage hf)
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ p ⁻¹' insert z (range b) ∩ f ⁻¹' (t '' Ici n))
    (fun n ↦ inter_subset_inter_right _
      (preimage_mono (image_mono (Ici_subset_Ici.mpr n.le_succ))))
    (fun n ↦ ⟨x n, Or.inr ⟨n, (hxb n).symm⟩, n, self_mem_Ici, (hx n).symm⟩)
    (hK.inter_right ((hcl _ (image_subset_range _ _)).preimage hf)) hV
  rw [mem_iInter] at hy
  obtain ⟨m, -, hm⟩ := (hy 0).2
  obtain ⟨k, hk, hkm⟩ := (hy (m + 1)).2
  have := ht (hkm.trans hm.symm)
  have hk' : m + 1 ≤ k := hk
  omega

/-- The points `ζ y k` lie in `p(f⁻¹(y))`, and the function `h y` has the value `k` at `ζ y k`. -/
private def Good (p : X → Z) (f : X → Y) (N : Set Y) (ζ : Y → ℕ → Z) (h : Y → Z → ℝ) : Prop :=
  ∀ y ∈ N, (∀ k, ζ y k ∈ p '' (f ⁻¹' {y})) ∧ Continuous (h y) ∧ ∀ k, h y (ζ y k) = k

private theorem finite_of_lt {h : Z → ℝ} (hh : Continuous h) {c : ℕ → Z}
    (hc : ∀ k : ℕ, (k : ℝ) - 1 < h (c k)) (z : Z) :
    ∃ O, IsOpen O ∧ z ∈ O ∧ {i | c i ∈ O}.Finite := by
  refine ⟨h ⁻¹' Iio (h z + 1), isOpen_Iio.preimage hh, lt_add_one (h z),
    (finite_Iic ⌈h z + 2⌉₊).subset fun i (hi : h (c i) < h z + 1) ↦ ?_⟩
  have h1 : (i : ℝ) ≤ ⌈h z + 2⌉₊ := by linarith [hc i, Nat.le_ceil (h z + 2)]
  exact_mod_cast h1

variable [T2Space X] [T2Space Z] {N : Set Y} {ζ : Y → ℕ → Z} {h : Y → Z → ℝ}

omit [T2Space Z] in
private theorem not_tendsto_of_injective (hp : IsPerfectMap p) (hf : Continuous f)
    (hfc : IsClosedMap f) (hG : Good p f N ζ h) {t : Y} (ht : t ∈ N) {s : ℕ → Y}
    (hs : Injective s) (hsN : ∀ j, s j ∈ N) : ¬ Tendsto (ζ ∘ s) atTop (𝓝 (ζ t)) := by
  intro hlim
  obtain ⟨-, hh, hhζ⟩ := hG t ht
  obtain ⟨φ, hφ, hφh⟩ := extraction_forall_of_eventually
    (P := fun i j ↦ (i : ℝ) - 1 < h t (ζ (s j) i)) fun i ↦ by
      have h1 := (hh.tendsto (ζ t i)).comp ((tendsto_pi_nhds.mp hlim) i)
      rw [hhζ] at h1
      exact h1.eventually_const_lt (by linarith)
  exact not_forall_isClosed hp hf (hs.comp hφ.injective) (b := fun i ↦ ζ (s (φ i)) 0)
    (fun i ↦ (hG _ (hsN _)).1 0) (((tendsto_pi_nhds.mp hlim) 0).comp hφ.tendsto_atTop)
    (isClosed_of_locallyFinite hp.1 hfc (b := fun i ↦ ζ (s (φ i)) i)
      (fun i ↦ (hG _ (hsN _)).1 i) (finite_of_lt hh hφh))

private theorem not_tendsto_fibres [NormalSpace Z] (hZ : IsSemiStratifiable Z)
    (hp : IsPerfectMap p) (hf : Continuous f) (hfc : IsClosedMap f) (hG : Good p f N ζ h)
    {T : Set Y} (hTN : T ⊆ N) (hT : CD (ζ '' T)) {s : ℕ → Y} (hs : Injective s)
    (hsT : ∀ j, s j ∈ T) {b : ℕ → Z} (hb : ∀ j, b j ∈ p '' (f ⁻¹' {s j})) (z : Z) :
    ¬ Tendsto b atTop (𝓝 z) := by
  intro hlim
  by_cases hcomp : ∀ i, IsCompact (closure (range fun j ↦ ζ (s j) i))
  · obtain ⟨η, -, hη⟩ := (isCompact_univ_pi hcomp).exists_mapClusterPt (f := atTop) (u := ζ ∘ s)
      (tendsto_principal.mpr
        (Eventually.of_forall fun j i _ ↦ subset_closure (mem_range_self j)))
    obtain ⟨O, hO, hηO, hOT⟩ := hT η
    obtain ⟨φ, hφ, hφη⟩ := extraction_of_frequently_atTop
      ((hη.frequently (hO.mem_nhds hηO)).mono fun j hj ↦
        (show ζ (s j) = η from hOT ⟨hj, mem_image_of_mem ζ (hsT j)⟩))
    refine not_tendsto_of_injective hp hf hfc hG (hTN (hsT (φ 0))) (hs.comp hφ.injective)
      (fun j ↦ hTN (hsT _)) ?_
    rw [hφη 0]
    exact tendsto_const_nhds.congr fun j ↦ (hφη j).symm
  · obtain ⟨i, hi⟩ := not_forall.mp hcomp
    obtain ⟨a, g, ha, hg, hga⟩ := exists_unbounded hZ isClosed_closure hi
    have h1 (k : ℕ) : ∃ j, (k : ℝ) - 1 < g (ζ (s j) i) := by
      obtain ⟨_, h2, j, rfl⟩ := mem_closure_iff.mp (ha k) (g ⁻¹' Ioi ((k : ℝ) - 1))
        (isOpen_Ioi.preimage hg) (by
          rw [mem_preimage, hga]
          exact sub_one_lt _)
      exact ⟨j, h2⟩
    choose j hj using h1
    obtain ⟨φ, hφ, hinj⟩ := exists_injective_subseq j fun v ↦ by
      filter_upwards [eventually_ge_atTop ⌈g (ζ (s v) i) + 1⌉₊] with n hn hv
      have h3 := hj n
      rw [hv] at h3
      have h4 : (⌈g (ζ (s v) i) + 1⌉₊ : ℝ) ≤ n := by exact_mod_cast hn
      linarith [Nat.le_ceil (g (ζ (s v) i) + 1)]
    refine not_forall_isClosed hp hf (hs.comp hinj) (b := b ∘ (j ∘ φ)) (fun k ↦ hb _)
      (hlim.comp hinj.nat_tendsto_atTop) (isClosed_of_locallyFinite hp.1 hfc
        (b := fun k ↦ ζ (s (j (φ k))) i) (fun k ↦ (hG _ (hTN (hsT _))).1 i)
        (finite_of_lt hg fun k ↦ lt_of_le_of_lt ?_ (hj (φ k))))
    have h5 : (k : ℝ) ≤ φ k := by exact_mod_cast hφ.le_apply
    linarith

private theorem exists_decomposition [NormalSpace Z] (hZ : IsSemiStratifiable Z)
    (hp : IsPerfectMap p) (hf : Continuous f) (hfc : IsClosedMap f) (hG : Good p f N ζ h)
    {T : Set Y} (hTN : T ⊆ N) (hT : CD (ζ '' T)) :
    ∃ D : ℕ → Set Y, T ⊆ ⋃ n, D n ∧ ∀ n, IsClosed (D n) ∧ IsDiscrete (D n) := by
  obtain ⟨D, hTD, hD⟩ := exists_split (hasG_of_isSemiStratifiable hZ) T (fun t ↦ ζ t 0) (by
    intro t ht s hs hlim
    obtain ⟨φ, hφ, hinj⟩ := exists_injective_subseq_of_tendsto hlim fun n ↦ (hs n).2
    exact not_tendsto_fibres hZ hp hf hfc hG hTN hT (s := s ∘ φ) (Injective.of_comp
      (f := fun t ↦ ζ t 0) hinj) (fun j ↦ (hs _).1) (b := fun j ↦ ζ (s (φ j)) 0)
      (fun j ↦ (hG _ (hTN (hs _).1)).1 0) _ (hlim.comp hφ.tendsto_atTop))
  refine ⟨D, hTD, fun n ↦ ?_⟩
  have hcl := isClosed_of_locallyFinite hp.1 hfc (t := fun t : D n ↦ t.val)
    (b := fun t ↦ ζ t.val 0) (fun t ↦ (hG _ (hTN ((hD n).1 t.property))).1 0) (by
      intro z
      obtain ⟨O, hO, hzO, hOD⟩ := (hD n).2 z
      refine ⟨O, hO, hzO, by_contra fun hinf ↦ ?_⟩
      let e := Set.Infinite.natEmbedding _ hinf
      have he (j : ℕ) : ζ (e j).val.val 0 = z :=
        hOD ⟨(e j).property, _, (e j).val.property, rfl⟩
      refine not_tendsto_fibres hZ hp hf hfc hG hTN hT (s := fun j ↦ (e j).val.val)
        (Subtype.val_injective.comp (Subtype.val_injective.comp e.injective))
        (fun j ↦ (hD n).1 (e j).val.property) (b := fun j ↦ ζ (e j).val.val 0)
        (fun j ↦ (hG _ (hTN ((hD n).1 (e j).val.property))).1 0) z ?_
      exact tendsto_const_nhds.congr fun j ↦ (he j).symm)
  rw [Subtype.range_coe] at hcl
  refine ⟨hcl _ Subset.rfl, ⟨discreteTopology_iff_forall_isClosed.mpr fun E ↦ ?_⟩⟩
  have h1 := (hcl (Subtype.val '' E) (Subtype.coe_image_subset _ _)).preimage
    (continuous_subtypeVal (p := (· ∈ D n)))
  rwa [preimage_image_eq _ Subtype.val_injective] at h1

end Fibres

/-- If `f` is a closed continuous map of a Hausdorff perfect preimage of a normal Hausdorff
semi-stratifiable space onto a Hausdorff space `Y`, then the fibres of `f` are compact outside a
`σ`-closed discrete subset of `Y` (catalogue problem TBE-OP-3831). -/
public theorem op3831 : LinPerfectPreimageNormalSemiStratifiableLasnev := by
  intro X Z Y _ _ _ _ _ _ hZ _ ⟨p, hp⟩ f hf hfc hfs
  let N : Set Y := {y | ¬ IsCompact (f ⁻¹' {y})}
  have h1 (y : Y) : ∃ (a : ℕ → Z) (h : Z → ℝ), y ∈ N →
      (∀ k, a k ∈ p '' (f ⁻¹' {y})) ∧ Continuous h ∧ ∀ k, h (a k) = k := by
    have hcl : IsClosed (f ⁻¹' {y}) := isClosed_singleton.preimage hf
    by_cases hy : IsCompact (p '' (f ⁻¹' {y}))
    · have hprop : IsProperMap p :=
        isProperMap_iff_isClosedMap_and_compact_fibers.mpr ⟨hp.1, hp.2.1, hp.2.2.2⟩
      obtain ⟨x, -⟩ := hfs y
      exact ⟨fun _ ↦ p x, fun _ ↦ 0, fun hyN ↦ absurd
        ((hprop.isCompact_preimage hy).of_isClosed_subset hcl (subset_preimage_image _ _)) hyN⟩
    · obtain ⟨a, h, h2⟩ := exists_unbounded hZ (hp.2.1 _ hcl) hy
      exact ⟨a, h, fun _ ↦ h2⟩
  choose ζ h hG using h1
  obtain ⟨T, hNT, hT⟩ := exists_split (hasG_of_isSemiStratifiable hZ).pi N ζ (by
    intro t ht s hs hlim
    obtain ⟨φ, hφ, hinj⟩ := exists_injective_subseq_of_tendsto hlim fun n ↦ (hs n).2
    exact not_tendsto_of_injective hp hf hfc hG ht (s := s ∘ φ) (Injective.of_comp hinj)
      (fun j ↦ (hs _).1) (hlim.comp hφ.tendsto_atTop))
  choose D hTD hD using fun n ↦ exists_decomposition hZ hp hf hfc hG (hT n).1 (hT n).2
  refine ⟨fun m ↦ D m.unpair.1 m.unpair.2, fun m ↦ hD _ _, fun y hy ↦ by_contra fun hyN ↦ hy ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hNT hyN)
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hTD n hn)
  refine mem_iUnion.mpr ⟨Nat.pair n j, ?_⟩
  rw [Nat.unpair_pair]
  exact hj

end TopologyByExample.OpenProblems.Resolved.PerfectPreimageLasnev
