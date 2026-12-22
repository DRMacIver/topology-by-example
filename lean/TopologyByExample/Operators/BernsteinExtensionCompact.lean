/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.BernsteinExtension
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Operators.ExtensionGames
import TopologyByExample.Theorems.CoherentTotallyDisconnected

/-!
# Compact sets in the Bernstein extension

Let `X` be a space with at most continuum many points, and let `N` be nonempty. The compact subsets
of the Bernstein extension of `X` by `N` meet the copies of `N` in a controlled way, and this gives
criteria for the extension to be a KC space, well-filtered, coherent, compactly coherent, compactly
generated, or a space in which all retracts are closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open LadderTree (I)

universe u v

namespace BernsteinExtension

open CoherentTotallyDisconnected (isSaturated_of_t1)

variable {X : Type u} {N : Type v} [TopologicalSpace X] [TopologicalSpace N]

/-! ### Compact sets -/

/-- If the codes of infinitely many countable ordinals converge and a compact set meets the
corresponding copies, then it contains a point of `X` to whose Bernstein set the limit belongs. -/
theorem exists_base_mem [T1Space X] (ht : Function.Injective (tag : X → Cantor))
    {K : Set (BernsteinExtension X N)} (hK : IsCompact K) {a : ℕ → I} {y : Cantor}
    (ha : Tendsto (code ∘ a) atTop (𝓝 y)) (hi : (range a).Infinite)
    (haK : ∀ n, .inr (a n) ∈ met K) : ∃ x, base x ∈ K ∧ y ∈ piece (some (tag x)) := by
  by_contra! h
  have hE : {x : X | y ∈ piece (some (tag x))}.Subsingleton := fun x hx z hz ↦
    ht (Option.some.inj (piece_inj hx hz))
  have hfin := finite_of_isClosed hK
    (isClosed_of_tendsto (X := X) (N := N) ha hE.finite.isClosed) (fun x hx hK ↦ h x hK hx)
    (image_subset_iff.mpr (range_subset_iff.mpr haK))
  exact hi (hfin.of_finite_image Sum.inr_injective.injOn)

theorem infinite_range {a : ℕ → I} {y : Cantor} {t : Option Cantor}
    (ha : Tendsto (code ∘ a) atTop (𝓝 y)) (hy : y ∈ piece t) : (range a).Infinite := fun h ↦
  infinite_univ ((h.biUnion fun b _ ↦ finite_fibre ha hy b).subset fun n _ ↦
    mem_biUnion (mem_range_self n) (rfl : a n = a n))

/-- A compact set omitting a point of `X` meets the copies in a set that is small for the point. -/
theorem small_met [T1Space X] (ht : Function.Injective (tag : X → Cantor))
    {K : Set (BernsteinExtension X N)} (hK : IsCompact K) {x : X} (hx : base x ∉ K) :
    Small (some (tag x)) {a | .inr a ∈ met K} := by
  by_contra h
  obtain ⟨y, hy, hyt⟩ := not_disjoint_iff.mp h
  obtain ⟨a, haK, ha⟩ := exists_seq_of_mem_closure hy
  obtain ⟨z, hz, hyz⟩ := exists_base_mem ht hK ha (infinite_range ha hyt) haK
  exact hx (ht (Option.some.inj (piece_inj hyt hyz)) ▸ hz)

/-- A compact set omitting a point of a `T₁` space `X` meets only finitely many of the private
copies of this point. -/
theorem finite_private [T1Space X] {K : Set (BernsteinExtension X N)} (hK : IsCompact K) {x : X}
    (hx : base x ∉ K) : {n : ℕ | .inl (x, n) ∈ met K}.Finite := by
  have hf : (Function.Injective fun n : ℕ ↦ (.inl (x, n) : Index X)) := fun m n h ↦ by
    cases h
    rfl
  refine Finite.of_finite_image (f := fun n : ℕ ↦ (.inl (x, n) : Index X)) ?_ hf.injOn
  refine finite_of_isClosed hK (E := {x}) (isOpen_compl_iff.mp ⟨?_, fun j ↦ ?_, fun z hz ↦ ?_⟩)
    (by rintro _ rfl; exact hx) (by rintro _ ⟨n, hn, rfl⟩; exact hn)
  · convert (isClosed_singleton (x := x)).isOpen_compl using 1
    ext z
    simp
  · by_cases hj : j ∈ (fun n : ℕ ↦ (.inl (x, n) : Index X)) '' {n | .inl (x, n) ∈ met K}
    · convert isOpen_empty (X := N)
      ext n
      simpa using hj
    · convert isOpen_univ (X := N)
      ext n
      simpa using hj
  · have hzx : z ≠ x := fun h ↦ hz (Or.inl ⟨x, rfl, congrArg base h.symm⟩)
    refine ⟨⟨{x}ᶜ, isOpen_compl_singleton, hzx, finite_empty.subset ?_⟩,
      (small_of_finite _ finite_empty).mono ?_⟩
    · rintro q ⟨hq, n, hn⟩
      rcases not_not.mp hn with ⟨_, -, h⟩ | h
      · cases h
      · obtain ⟨m, -, h⟩ := copy_mem_copies.mp h
        cases h
        exact hq rfl
    · rintro a ⟨n, hn⟩
      rcases not_not.mp hn with ⟨_, -, h⟩ | h
      · cases h
      · obtain ⟨m, -, h⟩ := copy_mem_copies.mp h
        cases h

theorem isCompact_trace {K : Set (BernsteinExtension X N)} (hK : IsCompact K) :
    IsCompact (base ⁻¹' K : Set X) := isClosedEmbedding_base.isCompact_preimage hK

/-- The trace of a compact set on `X` stays compact when points are added whose private copies it
meets. -/
theorem isCompact_shadow {K : Set (BernsteinExtension X N)} (hK : IsCompact K) {A : Set X}
    (hA : ∀ x ∈ A, ∃ n, .inl (x, n) ∈ met K) : IsCompact (base ⁻¹' K ∪ A) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_
  obtain ⟨T, hT⟩ := hK.elim_finite_subcover (fun i : Option ι ↦ i.elim
    (copies ({j | ∀ q, j = .inl q → q.1 ∉ A})) fun i ↦ lift (U i))
    (by rintro (_ | i); exacts [isOpen_copies _, isOpen_lift (ho i)]) (by
      rintro (x | ⟨q | a, n⟩) hp
      · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (Or.inl hp))
        exact mem_iUnion.mpr ⟨some i, base_mem_lift.mpr hi⟩
      · by_cases h : q.1 ∈ A
        · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (Or.inr h))
          exact mem_iUnion.mpr ⟨some i, near_mem_lift.mpr hi⟩
        · refine mem_iUnion.mpr ⟨none, copy_mem_copies.mpr ?_⟩
          rintro _ ⟨⟩
          exact h
      · refine mem_iUnion.mpr ⟨none, copy_mem_copies.mpr ?_⟩
        rintro _ ⟨⟩)
  refine ⟨T.eraseNone, ?_⟩
  rintro x (hx | hx)
  · obtain ⟨_ | i, hi, h⟩ := mem_iUnion₂.mp (hT hx)
    · exact (base_notMem_copies h).elim
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_eraseNone.mpr hi, base_mem_lift.mp h⟩
  · obtain ⟨n, m, hm⟩ := hA x hx
    obtain ⟨_ | i, hi, h⟩ := mem_iUnion₂.mp (hT hm)
    · exact (copy_mem_copies.mp h _ rfl hx).elim
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_eraseNone.mpr hi, near_mem_lift.mp h⟩

/-- If `X` is a KC space, a compact set omitting a point of `X` meets few copies near it. -/
theorem thin_met [T1Space X] [KCSpace X] (ht : Function.Injective (tag : X → Cantor))
    {K : Set (BernsteinExtension X N)} (hK : IsCompact K) {x : X} (hx : base x ∉ K) :
    Thin x (met K) := by
  let A : Set X := {z | z ≠ x ∧ ∃ n, .inl (z, n) ∈ met K}
  have hA := KCSpace.isClosed_of_isCompact _ (isCompact_shadow hK (A := A) fun z hz ↦ hz.2)
  refine ⟨⟨_, hA.isOpen_compl, ?_, ?_⟩, small_met ht hK hx⟩
  · rintro (h | h)
    · exact hx h
    · exact h.1 rfl
  · refine ((finite_private hK hx).image (Prod.mk x)).subset ?_
    rintro ⟨z, n⟩ ⟨hz, hn⟩
    obtain rfl : z = x := by_contra fun h ↦ hz (Or.inr ⟨h, n, hn⟩)
    exact ⟨n, hn, rfl⟩

/-- If `X` is a KC space, then a point of `X` has a neighbourhood disjoint from a given compact set
that omits it. -/
theorem exists_isOpen_disjoint [T1Space X] [KCSpace X]
    (ht : Function.Injective (tag : X → Cantor)) {K : Set (BernsteinExtension X N)}
    (hK : IsCompact K) {x : X} (hx : base x ∉ K) :
    ∃ O : Set (BernsteinExtension X N), IsOpen O ∧ base x ∈ O ∧ Disjoint O K := by
  refine ⟨base '' (base ⁻¹' K)ᶜ ∪ copies (met K)ᶜ, ⟨?_, fun j ↦ ?_, fun z hz ↦ ?_⟩,
    Or.inl ⟨x, hx, rfl⟩, disjoint_left.mpr ?_⟩
  · convert (KCSpace.isClosed_of_isCompact _ (isCompact_trace hK)).isOpen_compl using 1
    ext z
    simp
  · by_cases hj : j ∈ met K
    · convert isOpen_empty (X := N)
      ext n
      simpa using hj
    · convert isOpen_univ (X := N)
      ext n
      simpa using hj
  · refine (thin_met ht hK (x := z) ?_).mono fun j ⟨n, hn⟩ ↦ ?_
    · rcases hz with ⟨w, hw, h⟩ | h
      · cases h
        exact hw
      · exact (base_notMem_copies h).elim
    · by_contra h
      exact hn (Or.inr (copy_mem_copies.mpr h))
  · rintro _ (⟨z, hz, rfl⟩ | ⟨j, hj, n, rfl⟩) h
    · exact hz h
    · exact hj ⟨n, h⟩

/-- A subspace of a KC space is a KC space. -/
private theorem kcSpace_of_isEmbedding {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [h : KCSpace B] {i : A → B} (hi : IsEmbedding i) : KCSpace A :=
  ⟨fun K hK ↦ by
    simpa only [preimage_image_eq _ hi.injective] using
      (h.isClosed_of_isCompact _ (hK.image hi.continuous)).preimage hi.continuous⟩

/-- If `X` has at most continuum many points, the extension is a KC space if and
only if `X` and `N` are. -/
theorem kcSpace_iff (hX : Cardinal.mk X ≤ Cardinal.continuum) :
    KCSpace (BernsteinExtension X N) ↔ KCSpace X ∧ KCSpace N := by
  refine ⟨fun h ↦ ⟨kcSpace_of_isEmbedding (isClosedEmbedding_base (N := N)).isEmbedding,
    kcSpace_of_isEmbedding (isOpenEmbedding_copy (X := X)
      (.inr (Classical.arbitrary I))).isEmbedding⟩, fun ⟨_, _⟩ ↦ ⟨fun K hK ↦ ?_⟩⟩
  have : T1Space X := ⟨fun x ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  refine isOpen_compl_iff.mp ⟨?_, fun j ↦ ?_, fun x hx ↦ ?_⟩
  · exact (KCSpace.isClosed_of_isCompact _ (isCompact_trace hK)).isOpen_compl
  · exact (KCSpace.isClosed_of_isCompact _
      ((isClosedEmbedding_copy j).isCompact_preimage hK)).isOpen_compl
  · rw [missed_compl]
    exact thin_met (tag_injective hX) hK hx

/-! ### Well-filtered spaces -/

private theorem isSaturated_preimage {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f : A → B} (hf : Continuous f) {S : Set B} (hS : IsSaturated S) : IsSaturated (f ⁻¹' S) :=
  isSaturated_iff_forall_specLE.mpr fun _ hx _ hz ↦
    isSaturated_iff_forall_specLE.mp hS _ hx _ (hz.map hf)

private theorem isSaturated_image {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {i : A → B} (hi : IsEmbedding i) (hup : ∀ a b, SpecLE (i a) b → b ∈ range i) {S : Set A}
    (hS : IsSaturated S) : IsSaturated (i '' S) := by
  refine isSaturated_iff_forall_specLE.mpr ?_
  rintro _ ⟨a, ha, rfl⟩ b hb
  obtain ⟨c, rfl⟩ := hup a b hb
  refine mem_image_of_mem _ (isSaturated_iff_forall_specLE.mp hS _ ha _ ?_)
  refine specLE_iff_forall_isOpen.mpr fun W hW h ↦ ?_
  obtain ⟨V, hV, rfl⟩ := hi.isOpen_iff.mp hW
  exact specLE_iff_forall_isOpen.mp hb V hV h

private theorem wellFilteredSpace_of_isEmbedding {A : Type u} {B : Type v} [TopologicalSpace A]
    [TopologicalSpace B] {i : A → B} (hi : IsEmbedding i)
    (hup : ∀ a b, SpecLE (i a) b → b ∈ range i) [WellFilteredSpace B] : WellFilteredSpace A where
  exists_subset_of_sInter_subset 𝒦 hne hd hK U hU hs := by
    obtain ⟨V, hV, rfl⟩ := hi.isOpen_iff.mp hU
    obtain ⟨_, ⟨K, hKm, rfl⟩, hKV⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
      (image i '' 𝒦) (hne.image _) (by
        rintro _ ⟨K, hK, rfl⟩ _ ⟨L, hL, rfl⟩
        obtain ⟨M, hM, h1, h2⟩ := hd K hK L hL
        exact ⟨_, mem_image_of_mem _ hM, image_mono h1, image_mono h2⟩) (by
        rintro _ ⟨K, hKm, rfl⟩
        exact ⟨(hK K hKm).1.image hi.continuous, isSaturated_image hi hup (hK K hKm).2⟩)
        V hV fun p hp ↦ by
        obtain ⟨K₀, hK₀⟩ := hne
        obtain ⟨a, -, rfl⟩ := hp _ (mem_image_of_mem _ hK₀)
        exact hs fun K hK ↦ (hi.injective.mem_set_image).mp (hp _ (mem_image_of_mem _ hK))
    exact ⟨K, hKm, image_subset_iff.mp hKV⟩

/-- A compact set without points of `X` meets only finitely many copies. -/
theorem finite_met {K : Set (BernsteinExtension X N)} (hK : IsCompact K) (h : ∀ x, base x ∉ K) :
    (met K).Finite := by
  refine finite_of_isClosed hK (E := univ) (isOpen_compl_iff.mp ?_) (fun x _ ↦ h x) Subset.rfl
  convert isOpen_copies (X := X) (N := N) (met K)ᶜ
  ext (x | ⟨j, n⟩) <;> simp

private theorem mem_range_base_of_specLE (x : X) (p : BernsteinExtension X N)
    (h : SpecLE (base x) p) : p ∈ range (base : X → BernsteinExtension X N) := by
  cases p with
  | base y => exact mem_range_self y
  | copy j n =>
    exact (specLE_iff_forall_isOpen.mp h _ (isClopen_copy j).1.isOpen_compl
      base_notMem_copies (by simp)).elim

private theorem mem_range_copy_of_specLE {j : Index X} (n : N) (p : BernsteinExtension X N)
    (h : SpecLE (copy j n) p) : p ∈ range (copy j : N → BernsteinExtension X N) := by
  rw [range_copy]
  exact specLE_iff_forall_isOpen.mp h _ (isOpen_copies _) (by simp)

private theorem exists_trace_subset {A : Type*} [TopologicalSpace A] [WellFilteredSpace A]
    {i : A → BernsteinExtension X N} (hi : IsClosedEmbedding i)
    {𝒦 : Set (Set (BernsteinExtension X N))} (hne : 𝒦.Nonempty) (hd : DirectedOn (· ⊇ ·) 𝒦)
    (hK : ∀ K ∈ 𝒦, IsCompact K ∧ IsSaturated K) {U : Set (BernsteinExtension X N)}
    (hU : IsOpen U) (hs : ⋂₀ 𝒦 ⊆ U) : ∃ K ∈ 𝒦, i ⁻¹' K ⊆ i ⁻¹' U := by
  obtain ⟨_, ⟨K, hKm, rfl⟩, h⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
    (preimage i '' 𝒦) (hne.image _) (by
      rintro _ ⟨K, hK, rfl⟩ _ ⟨L, hL, rfl⟩
      obtain ⟨M, hM, h1, h2⟩ := hd K hK L hL
      exact ⟨_, mem_image_of_mem _ hM, preimage_mono h1, preimage_mono h2⟩) (by
      rintro _ ⟨K, hKm, rfl⟩
      exact ⟨hi.isCompact_preimage (hK K hKm).1,
        isSaturated_preimage hi.continuous (hK K hKm).2⟩) _ (hU.preimage hi.continuous)
    fun a ha ↦ hs fun K hK ↦ ha _ (mem_image_of_mem _ hK)
  exact ⟨K, hKm, h⟩

/-- The extension is well-filtered if and only if `X` and `N` are. -/
theorem wellFilteredSpace_iff : WellFilteredSpace (BernsteinExtension X N) ↔
    WellFilteredSpace X ∧ WellFilteredSpace N := by
  classical
  refine ⟨fun _ ↦ ⟨wellFilteredSpace_of_isEmbedding (isClosedEmbedding_base (N := N)).isEmbedding
    mem_range_base_of_specLE, wellFilteredSpace_of_isEmbedding
      (isOpenEmbedding_copy (X := X) (.inr (Classical.arbitrary I))).isEmbedding
        mem_range_copy_of_specLE⟩, fun ⟨_, _⟩ ↦ ⟨fun 𝒦 hne hd hK U hU hs ↦ ?_⟩⟩
  obtain ⟨K, hKm, hKU⟩ := exists_trace_subset isClosedEmbedding_base hne hd hK hU hs
  have hfin := finite_met ((hK K hKm).1.diff hU) fun x hx ↦ hx.2 (hKU hx.1)
  choose L hL hLU using fun j ↦
    exists_trace_subset (isClosedEmbedding_copy j) hne hd hK hU hs
  obtain ⟨M, hM, hMK, hML⟩ : ∃ M ∈ 𝒦, M ⊆ K ∧ ∀ j ∈ met (K \ U), M ⊆ L j := by
    refine hfin.induction_on (motive := fun s _ ↦ ∃ M ∈ 𝒦, M ⊆ K ∧ ∀ j ∈ s, M ⊆ L j) _
      ⟨K, hKm, Subset.rfl, by simp⟩ ?_
    rintro j s - - ⟨M, hM, h1, h2⟩
    obtain ⟨P, hP, h3, h4⟩ := hd M hM (L j) (hL j)
    refine ⟨P, hP, h3.trans h1, ?_⟩
    rintro i (rfl | hi)
    · exact h4
    · exact h3.trans (h2 i hi)
  refine ⟨M, hM, ?_⟩
  rintro (x | ⟨j, n⟩) hp
  · exact hKU (hMK hp)
  · by_contra h
    exact h (hLU j (hML j ⟨n, hMK hp, h⟩ hp))

/-! ### Compactly coherent and compactly generated spaces -/

/-- Replace the private sequence of each point of `X` by points in its private copies of `N`. -/
private def section_ (s : X × ℕ → N) : FiniteLeafExtension X → BernsteinExtension X N
  | .base x => base x
  | .leaf q => copy (.inl q) (s q)

private theorem continuous_section_ (s : X × ℕ → N) : Continuous (section_ s) := by
  refine continuous_def.mpr fun U hU x hx ↦ ?_
  obtain ⟨⟨W, hW, hxW, hf⟩, -⟩ := hU.2.2 x hx
  refine ⟨W ∩ base ⁻¹' U, _, hW.inter hU.1, ⟨hxW, hx⟩, hf, ?_⟩
  rintro (z | q) hz
  · exact (FiniteLeafExtension.base_mem.mp hz).2
  · obtain ⟨h1, h2⟩ := FiniteLeafExtension.leaf_mem.mp hz
    by_contra h
    exact h2 ⟨h1.1, s q, h⟩

private theorem isOpen_of_tests [Nonempty N] {B : Set (BernsteinExtension X N)}
    (hs : ∀ s : X × ℕ → N, IsOpen (section_ s ⁻¹' B))
    (hq : ∀ x, base x ∈ B → ∀ p : ℕ → BernsteinExtension X N, Tendsto p atTop (𝓝 (base x)) →
      ∀ᶠ n in atTop, p n ∈ B) :
    IsOpen (base ⁻¹' B : Set X) ∧ ∀ x, base x ∈ B → Thin x (missed B) := by
  classical
  refine ⟨(hs fun _ ↦ Classical.arbitrary N).preimage
    (f := FiniteLeafExtension.base) FiniteLeafExtension.embedding.continuous, fun x hx ↦ ⟨?_, ?_⟩⟩
  · have h (q : X × ℕ) : ∃ n, .inl q ∈ missed B → copy (.inl q) n ∉ B := by
      by_cases h : .inl q ∈ missed B
      · exact h.imp fun n hn _ ↦ hn
      · exact ⟨Classical.arbitrary N, fun h' ↦ (h h').elim⟩
    choose s hs' using h
    obtain ⟨W, F, hW, hxW, hF, hsub⟩ := hs s x hx
    refine ⟨W, hW, hxW, hF.subset fun q hq ↦ ?_⟩
    by_contra h
    exact hs' q hq.2 (hsub (FiniteLeafExtension.leaf_mem.mpr ⟨hq.1, h⟩))
  · by_contra h
    obtain ⟨y, hy, hyt⟩ := not_disjoint_iff.mp h
    obtain ⟨a, haB, ha⟩ := exists_seq_of_mem_closure hy
    choose s hsB using haB
    have hlim : Tendsto (fun n ↦ copy (.inr (a n)) (s n)) atTop
        (𝓝 (base x : BernsteinExtension X N)) := by
      refine tendsto_nhds.mpr fun U hU hxU ↦ ?_
      filter_upwards [(hU.2.2 x hxU).2.eventually_notMem hyt ha] with n hn
      by_contra h
      exact hn ⟨s n, h⟩
    obtain ⟨n, hn⟩ := (hq x hx _ hlim).exists
    exact hsB n hn

/-- A set that is a relative neighbourhood of its points of `X` in every compact set containing
them has an open trace on `X` and contains almost all copies near these points. -/
theorem isOpen_trace_of_compact [Nonempty N] [T1Space X] [CompactlyCoherentSpace X]
    {B : Set (BernsteinExtension X N)}
    (h : ∀ C : Set (BernsteinExtension X N), IsCompact C → ∀ x, base x ∈ C → base x ∈ B →
      B ∈ 𝓝[C] base x) :
    IsOpen (base ⁻¹' B : Set X) ∧ ∀ x, base x ∈ B → Thin x (missed B) := by
  have := FiniteLeafExtension.compactlyCoherentSpace_lift (X := X)
  refine isOpen_of_tests (fun s ↦ CompactlyCoherentSpace.isOpen_iff.mpr fun K hK ↦ ?_)
    fun x hx p hp ↦ ?_
  · refine isOpen_iff_mem_nhds.mpr ?_
    rintro ⟨x | q, hy⟩ hyB
    · refine preimage_coe_mem_nhds_subtype.mpr ?_
      have := h _ (hK.image (continuous_section_ s)) x ⟨_, hy, rfl⟩ hyB
      exact ((continuous_section_ s).continuousWithinAt (x := .base x)).tendsto_nhdsWithin
        (mapsTo_image _ _) this
    · exact mem_of_superset (((FiniteLeafExtension.clopen_leaf q).isOpen.preimage
        continuous_subtypeVal).mem_nhds rfl) fun z hz ↦ by
          change section_ s z.val ∈ B
          rw [show z.val = _ from hz]
          exact hyB
  · have := h _ hp.isCompact_insert_range x (mem_insert _ _) hx
    exact (tendsto_nhdsWithin_iff.mpr ⟨hp, .of_forall fun n ↦
      mem_insert_of_mem _ (mem_range_self n)⟩).eventually this

/-- A closed subspace of a compactly coherent space is compactly coherent. -/
private theorem compactlyCoherent_closed {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {i : A → B} (hi : IsClosedEmbedding i) [CompactlyCoherentSpace B] :
    CompactlyCoherentSpace A := by
  refine .of_isClosed fun S hS ↦ ?_
  rw [hi.isClosed_iff_image_isClosed]
  refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hK ↦ ?_
  obtain ⟨F, hF, he⟩ := isClosed_induced_iff.mp (hS _ (hi.isCompact_preimage hK))
  refine isClosed_induced_iff.mpr ⟨i '' F, hi.isClosedMap _ hF, ?_⟩
  ext ⟨y, hy⟩
  refine exists_congr fun a ↦ and_congr_left ?_
  rintro rfl
  exact Set.ext_iff.mp he ⟨a, hy⟩

/-- If `N` is nonempty and `X` is a `T₁` space, the extension is compactly coherent if and only if
`X` and `N` are. -/
theorem compactlyCoherentSpace_iff [Nonempty N] [T1Space X] :
    CompactlyCoherentSpace (BernsteinExtension X N) ↔
      CompactlyCoherentSpace X ∧ CompactlyCoherentSpace N := by
  refine ⟨fun _ ↦ ⟨compactlyCoherent_closed (isClosedEmbedding_base (N := N)),
    compactlyCoherent_closed
      (isClosedEmbedding_copy (X := X) (.inr (Classical.arbitrary I)))⟩,
    fun ⟨_, _⟩ ↦ .of_isOpen fun B hB ↦ ?_⟩
  obtain ⟨h1, h2⟩ := isOpen_trace_of_compact (B := B) fun C hC x hxC hx ↦
    preimage_coe_mem_nhds_subtype.mp ((hB C hC).mem_nhds (x := ⟨base x, hxC⟩) hx)
  refine ⟨h1, fun j ↦ CompactlyCoherentSpace.isOpen_iff.mpr fun K hK ↦ ?_, h2⟩
  exact (hB _ (hK.image (continuous_copy j))).preimage
    (f := fun y : K ↦ (⟨copy j y, mem_image_of_mem _ y.property⟩ : copy j '' K))
    ((continuous_copy j).comp continuous_subtypeVal |>.subtype_mk _)

/-- A closed subspace of a compactly generated space is compactly generated. -/
private theorem compactlyGenerated_closed {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    {i : A → B} (hi : IsClosedEmbedding i) [CompactlyGeneratedSpace B] :
    CompactlyGeneratedSpace A := by
  refine compactlyGeneratedSpace_of_isClosed fun S hS ↦ ?_
  rw [hi.isClosed_iff_image_isClosed]
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ ?_
  let L : Set K := f ⁻¹' range i
  have hL : IsClosed L := hi.isClosed_range.preimage hf
  have : CompactSpace L := isCompact_iff_compactSpace.mp hL.isCompact
  choose g hg using fun y : L ↦ y.property
  have hgc : Continuous g := hi.isInducing.continuous_iff.mpr (by
    rw [show i ∘ g = f ∘ Subtype.val from funext hg]
    exact hf.comp continuous_subtypeVal)
  convert hL.isClosedMap_subtypeVal _ (hS L g hgc)
  ext y
  constructor
  · rintro ⟨a, ha, he⟩
    refine ⟨⟨y, a, he⟩, ?_, rfl⟩
    have := hi.injective (he.trans (hg ⟨y, a, he⟩).symm)
    exact (this ▸ ha : g _ ∈ S)
  · rintro ⟨z, hz, rfl⟩
    exact ⟨g z, hz, hg z⟩

/-- If `N` is nonempty and `X` is a `T₁` space, the extension is compactly generated if and only if
`X` and `N` are. -/
theorem compactlyGeneratedSpace_iff {N : Type u} [TopologicalSpace N] [Nonempty N] [T1Space X] :
    CompactlyGeneratedSpace (BernsteinExtension X N) ↔
      CompactlyGeneratedSpace X ∧ CompactlyGeneratedSpace N := by
  refine ⟨fun _ ↦ ⟨compactlyGenerated_closed (isClosedEmbedding_base (N := N)),
    compactlyGenerated_closed (isClosedEmbedding_copy (X := X) (.inr (Classical.arbitrary I)))⟩,
    fun ⟨_, _⟩ ↦ compactlyGeneratedSpace_of_isOpen fun B hB ↦ ?_⟩
  have := FiniteLeafExtension.compactlyGeneratedSpace_lift (X := X)
  have pull {A : Type u} [TopologicalSpace A] [CompactlyGeneratedSpace A]
      {f : A → BernsteinExtension X N} (hf : Continuous f) : IsOpen (f ⁻¹' B) := by
    refine isClosed_compl_iff.mp (CompactlyGeneratedSpace.isClosed' fun K _ _ _ g hg ↦ ?_)
    exact (hB K _ (hf.comp hg)).isClosed_compl
  obtain ⟨h1, h2⟩ := isOpen_of_tests (B := B) (fun s ↦ pull (continuous_section_ s))
    fun x hx p hp ↦ by
      let g : C(OnePoint ℕ, BernsteinExtension X N) := OnePoint.continuousMapMkNat p (base x) hp
      have ho := (hB (ULift (OnePoint ℕ)) _ (g.continuous.comp continuous_uliftDown)).preimage
        continuous_uliftUp
      have : g ⁻¹' B ∈ 𝓝 (OnePoint.infty : OnePoint ℕ) := ho.mem_nhds hx
      have hlim := OnePoint.tendsto_coe_infty (X := ℕ)
      rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at hlim
      exact hlim.eventually this
  exact ⟨h1, fun j ↦ pull (continuous_copy j), h2⟩

/-! ### Closed retracts -/

/-- If all retracts of the extension are closed, then so are all retracts of `N`. -/
theorem closedRetracts_right [Nonempty N] (h : ClosedRetracts (BernsteinExtension X N)) :
    ClosedRetracts N :=
  h.of_retract (continuous_copy (.inr (Classical.arbitrary I)))
    (continuous_toCopy _ (Classical.arbitrary N)) (toCopy_copy _ _)

/-- Let `X` be a compactly coherent KC space with at most continuum many points. If all retracts of
`N` are closed, then so are all retracts of the extension. -/
theorem closedRetracts [Nonempty N] [KCSpace X] [CompactlyCoherentSpace X]
    (hX : Cardinal.mk X ≤ Cardinal.continuum) [ClosedRetracts N] :
    ClosedRetracts (BernsteinExtension X N) := by
  classical
  have : T1Space X := ⟨fun x ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  refine ⟨fun A f hf hA hfA ↦ isOpen_compl_iff.mp ?_⟩
  have hcopy (j : Index X) : IsOpen (copy j ⁻¹' Aᶜ : Set N) := by
    refine isOpen_compl_iff.mpr (?_ : IsClosed (copy j ⁻¹' A))
    rcases (copy j ⁻¹' A : Set N).eq_empty_or_nonempty with h | ⟨n₀, hn₀⟩
    · exact h ▸ isClosed_empty
    refine ClosedRetracts.out _ (toCopy j n₀ ∘ f ∘ copy j)
      ((continuous_toCopy j n₀).comp (hf.comp (continuous_copy j))) (fun n ↦ ?_) fun n hn ↦ ?_
    · have := hA (copy j n)
      change copy j (toCopy j n₀ (f (copy j n))) ∈ A
      generalize f (copy j n) = p at this
      cases p with
      | base x => exact hn₀
      | copy i m =>
        by_cases hi : i = j
        · subst hi
          rwa [toCopy_copy]
        · simpa [toCopy, hi] using hn₀
    · change toCopy j n₀ (f (copy j n)) = n
      rw [hfA hn]
      exact toCopy_copy j n₀ n
  obtain ⟨h1, h2⟩ := isOpen_trace_of_compact (B := Aᶜ) fun C hC x hxC hx ↦ by
    obtain ⟨O, hO, hxO, hd⟩ := exists_isOpen_disjoint (tag_injective hX) (hC.image hf)
      (x := x) (by rintro ⟨p, -, h⟩; exact hx (h ▸ hA p))
    refine mem_nhdsWithin.mpr ⟨O, hO, hxO, fun p hp hpA ↦ ?_⟩
    exact disjoint_left.mp hd hp.1 ⟨p, hp.2, hfA hpA⟩
  exact ⟨h1, hcopy, h2⟩

/-! ### Coherent spaces -/

private theorem coherentSpace_of_isEmbedding {A : Type u} {B : Type v} [TopologicalSpace A]
    [TopologicalSpace B] {i : A → B} (hi : IsEmbedding i)
    (hup : ∀ a b, SpecLE (i a) b → b ∈ range i) [CoherentSpace B] : CoherentSpace A where
  isCompact_inter K L hK hKs hL hLs := by
    refine hi.isCompact_iff.mpr ?_
    rw [image_inter hi.injective]
    exact CoherentSpace.isCompact_inter _ _ (hK.image hi.continuous) (isSaturated_image hi hup hKs)
      (hL.image hi.continuous) (isSaturated_image hi hup hLs)

/-- If the extension is coherent, then so are `X` and `N`. -/
theorem coherentSpace_reflect [CoherentSpace (BernsteinExtension X N)] :
    CoherentSpace X ∧ CoherentSpace N :=
  ⟨coherentSpace_of_isEmbedding (isClosedEmbedding_base (N := N)).isEmbedding
    mem_range_base_of_specLE, coherentSpace_of_isEmbedding
      (isOpenEmbedding_copy (X := X) (.inr (Classical.arbitrary I))).isEmbedding
        mem_range_copy_of_specLE⟩

/-- Every infinite set in a well-filtered `T₁` space has a subset that is not compact. -/
private theorem exists_not_isCompact [T1Space X] [WellFilteredSpace X] {S : Set X}
    (hS : S.Infinite) : ∃ A ⊆ S, ¬IsCompact A := by
  by_contra! h
  obtain ⟨_, ⟨F, hF, rfl⟩, he⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
    ((fun F ↦ S \ F) '' {F | F.Finite}) ⟨_, mem_image_of_mem _ finite_empty⟩ (by
      rintro _ ⟨F, hF, rfl⟩ _ ⟨G, hG, rfl⟩
      exact ⟨_, mem_image_of_mem _ (hF.union hG), sdiff_subset_sdiff_right subset_union_left,
        sdiff_subset_sdiff_right subset_union_right⟩) (by
      rintro _ ⟨F, -, rfl⟩
      exact ⟨h _ sdiff_subset, isSaturated_of_t1 _⟩) ∅ isOpen_empty fun x hx ↦
        (hx _ (mem_image_of_mem _ (finite_singleton x))).2 rfl
  exact hS.sdiff hF (finite_empty.subset he)

/-- Let `X` be a coherent, well-filtered `T₁` space with at most continuum many points. If `N` is
coherent, then so is the extension. -/
theorem coherentSpace [T1Space X] [WellFilteredSpace X] [CoherentSpace X] [CoherentSpace N]
    (hX : Cardinal.mk X ≤ Cardinal.continuum) : CoherentSpace (BernsteinExtension X N) := by
  classical
  have ht := tag_injective hX
  refine ⟨fun K L hK hKs hL hLs ↦ ?_⟩
  have hXc : IsCompact (base ⁻¹' (K ∩ L) : Set X) := CoherentSpace.isCompact_inter _ _
    (isCompact_trace hK) (isSaturated_of_t1 _) (isCompact_trace hL) (isSaturated_of_t1 _)
  have hNc (j) : IsCompact (copy j ⁻¹' (K ∩ L) : Set N) := CoherentSpace.isCompact_inter _ _
    ((isClosedEmbedding_copy j).isCompact_preimage hK)
    (isSaturated_preimage (continuous_copy j) hKs)
    ((isClosedEmbedding_copy j).isCompact_preimage hL)
    (isSaturated_preimage (continuous_copy j) hLs)
  -- an open set containing the points of `X` contains almost all relevant copies
  have key (O : Set (BernsteinExtension X N)) (hO : IsOpen O)
      (hKO : ∀ x, base x ∈ K → base x ∈ L → base x ∈ O) :
      (missed O ∩ (met K ∩ met L)).Finite := by
    have hfar : {a | .inr a ∈ missed O ∩ (met K ∩ met L)}.Finite := by
      by_contra hinf
      let e := Set.Infinite.natEmbedding _ hinf
      obtain ⟨y, -, φ, hφ, hy⟩ := isCompact_univ.tendsto_subseq
        (x := fun n ↦ code (e n).val) fun _ ↦ mem_univ _
      let a : ℕ → I := fun n ↦ (e (φ n)).val
      have hi : (range a).Infinite := infinite_range_of_injective
        (Subtype.val_injective.comp (e.injective.comp hφ.injective))
      have ha : Tendsto (code ∘ a) atTop (𝓝 y) := hy
      obtain ⟨x, hx, hyx⟩ := exists_base_mem ht hK ha hi fun n ↦ (e (φ n)).property.2.1
      obtain ⟨z, hz, hyz⟩ := exists_base_mem ht hL ha hi fun n ↦ (e (φ n)).property.2.2
      obtain rfl := ht (Option.some.inj (piece_inj hyx hyz))
      obtain ⟨n, hn⟩ := ((hO.2.2 x (hKO x hx hz)).2.eventually_notMem hyx ha).exists
      exact hn (e (φ n)).property.1
    have hnear : {q | .inl q ∈ missed O ∩ (met K ∩ met L)}.Finite := by
      -- over each point only finitely many private copies matter
      have hfib (x : X) : {n : ℕ | .inl (x, n) ∈ missed O ∩ (met K ∩ met L)}.Finite := by
        by_cases hxK : base x ∈ K
        · by_cases hxL : base x ∈ L
          · obtain ⟨⟨W, -, hxW, hf⟩, -⟩ := hO.2.2 x (hKO x hxK hxL)
            exact (hf.preimage (Prod.mk_right_injective x).injOn).subset fun n hn ↦
              ⟨hxW, hn.1⟩
          · exact (finite_private hL hxL).subset fun n hn ↦ hn.2.2
        · exact (finite_private hK hxK).subset fun n hn ↦ hn.2.1
      let S : Set X := {x | ∃ n : ℕ, .inl (x, n) ∈ missed O ∩ (met K ∩ met L)}
      suffices hS : S.Finite by
        refine (hS.biUnion fun x _ ↦ (hfib x).image (Prod.mk x)).subset ?_
        rintro ⟨x, n⟩ hn
        exact mem_biUnion (⟨n, hn⟩ : x ∈ S) ⟨n, hn, rfl⟩
      -- a neighbourhood of the common trace with only finitely many relevant copies
      choose W hW hxW hWf using fun x : (base ⁻¹' (K ∩ L) : Set X) ↦
        (hO.2.2 x (hKO x x.property.1 x.property.2)).1
      obtain ⟨T, hT⟩ := hXc.elim_finite_subcover W hW fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxW _⟩
      by_contra hS
      have hS' : (S \ ⋃ x ∈ T, W x).Infinite := by
        refine fun hf ↦ hS ((hf.union ((T.finite_toSet.biUnion fun x _ ↦ hWf x).image
          Prod.fst)).subset fun x hx ↦ ?_)
        by_cases h : x ∈ ⋃ x ∈ T, W x
        · obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp h
          obtain ⟨n, hn⟩ := hx
          exact Or.inr ⟨(x, n), mem_biUnion hz ⟨hxz, hn.1⟩, rfl⟩
        · exact Or.inl ⟨hx, h⟩
      obtain ⟨A, hA, hAc⟩ := exists_not_isCompact hS'
      refine hAc ?_
      have h1 := CoherentSpace.isCompact_inter _ _
        (isCompact_shadow hK (A := A) fun x hx ↦ (hA hx).1.imp fun n hn ↦ hn.2.1)
        (isSaturated_of_t1 _)
        (isCompact_shadow hL (A := A) fun x hx ↦ (hA hx).1.imp fun n hn ↦ hn.2.2)
        (isSaturated_of_t1 _)
      convert h1.diff (isOpen_biUnion fun x (_ : x ∈ T) ↦ hW x) using 1
      ext x
      constructor
      · exact fun hx ↦ ⟨⟨Or.inr hx, Or.inr hx⟩, (hA hx).2⟩
      · rintro ⟨⟨hx | hx, hx' | hx'⟩, hn⟩ <;> try assumption
        exact (hn (hT ⟨hx, hx'⟩)).elim
    refine ((hnear.image Sum.inl).union (hfar.image Sum.inr)).subset ?_
    rintro (q | a) h
    · exact Or.inl ⟨q, h, rfl⟩
    · exact Or.inr ⟨a, h, rfl⟩
  refine isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_
  obtain ⟨T, hT⟩ := hXc.elim_finite_subcover (fun i ↦ base ⁻¹' U i) (fun i ↦ (ho i).1)
    fun x hx ↦ by simpa using hc hx
  have hfin := key (⋃ i ∈ T, U i) (isOpen_biUnion fun i _ ↦ ho i) fun x h1 h2 ↦ by
    simpa using hT ⟨h1, h2⟩
  obtain ⟨T', hT'⟩ := (hfin.isCompact_biUnion fun j _ ↦
    (hNc j).image (continuous_copy j)).elim_finite_subcover U ho (by
      refine iUnion₂_subset fun j _ ↦ ?_
      rintro _ ⟨n, hn, rfl⟩
      exact hc hn)
  refine ⟨T ∪ T', fun p hp ↦ ?_⟩
  by_cases h : p ∈ ⋃ i ∈ T, U i
  · obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hpi⟩
  · cases p with
    | base x => exact (h (by simpa using hT hp)).elim
    | copy j n =>
      obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.mp (hT' (mem_biUnion
        (⟨⟨n, h⟩, ⟨n, hp.1⟩, ⟨n, hp.2⟩⟩ :
          j ∈ missed (⋃ i ∈ T, U i) ∩ (met K ∩ met L)) (mem_image_of_mem _ hp)))
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hpi⟩

end BernsteinExtension

end TopologyByExample
