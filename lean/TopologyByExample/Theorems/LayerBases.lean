/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LayerSelection
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.SparseTwin024
public import TopologyByExample.Operators.SeparableProduct
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Subspaces with a spread labelling

Let `K` be an extremally disconnected compact Hausdorff space without isolated points and of weight
at most the continuum. We find a labelling of `K` by the integers for which every infinite set has
an accumulation point with every label, and a dense set of cardinality `𝔠` on which it keeps this
property.

Let `T` be a separable locally compact Hausdorff space of weight at most the continuum without
nonempty compact open sets, in which every sequence has infinitely many terms in some compact set.
We find a function `f : K → T` for which the graph of `f`, together with the point at infinity
of `K × T`, is connected and carries such a labelling. The point at infinity is a dispersion point
of this space, because the graph has a continuous injection into the totally disconnected space `K`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.LayerBases

/-! ### Dense subspaces -/

section Dense

variable {M : Type*} [TopologicalSpace M] {Y : Set M}

theorem perfectSpace_of_dense [T1Space M] [PerfectSpace M] (hY : Dense Y) : PerfectSpace Y := by
  refine perfectSpace_iff_forall_not_isolated.2 fun y ↦ ?_
  rw [← mem_closure_iff_nhdsWithin_neBot, mem_closure_iff]
  intro O hO hy
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hO
  obtain ⟨z, hz, hzY⟩ := hY.inter_open_nonempty (V \ {y.val}) (hV.sdiff isClosed_singleton) (by
    exact ((infinite_of_mem_nhds y.val (hV.mem_nhds hy)).sdiff (finite_singleton _)).nonempty)
  exact ⟨⟨z, hzY⟩, hz.1, fun h ↦ hz.2 (congrArg Subtype.val h)⟩

theorem countablePiWeight_of_dense (hY : Dense Y) [h : CountablePiWeight M] :
    CountablePiWeight Y := by
  obtain ⟨B, hB, hc⟩ := h.out
  refine ⟨⟨(fun s ↦ Subtype.val ⁻¹' s) '' B, ⟨?_, fun V hV hn ↦ ?_⟩, hc.image _⟩⟩
  · rintro _ ⟨s, hs, rfl⟩
    refine ⟨(hB.1 s hs).1.preimage continuous_subtypeVal, ?_⟩
    obtain ⟨y, hy, hyY⟩ := hY.inter_open_nonempty s (hB.1 s hs).1 (hB.1 s hs).2
    exact ⟨⟨y, hyY⟩, hy⟩
  · obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hV
    obtain ⟨y, hy⟩ := hn
    obtain ⟨U, hU, hUO⟩ := hB.2 O hO ⟨_, hy⟩
    exact ⟨_, mem_image_of_mem _ hU, preimage_mono hUO⟩

theorem ccc_of_dense (hY : Dense Y)
    (hM : ∀ S : Set (Set M), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S hS hd
  choose O hO hOs using fun s : S ↦ isOpen_induced_iff.1 (hS s s.property).1
  have hinj {s t : S} (hn : (O s ∩ O t).Nonempty) : s = t := by
    obtain ⟨y, hy, hyY⟩ := hY.inter_open_nonempty _ ((hO s).inter (hO t)) hn
    refine Subtype.ext (hd.elim_set s.property t.property ⟨y, hyY⟩ ?_ ?_)
    · rw [← hOs s]; exact hy.1
    · rw [← hOs t]; exact hy.2
  have hne (s : S) : (O s).Nonempty := by
    obtain ⟨y, hy⟩ := (hS s s.property).2
    rw [← hOs s] at hy
    exact ⟨_, hy⟩
  have hc : (range O).Countable := by
    refine hM _ ?_ ?_
    · rintro _ ⟨s, rfl⟩
      exact ⟨hO s, hne s⟩
    · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hst
      refine disjoint_iff_inter_eq_empty.2 (not_nonempty_iff_eq_empty.1 fun hn ↦ hst ?_)
      exact congrArg O (hinj hn)
  have := hc.to_subtype
  refine countable_coe_iff.1 (Injective.countable (f := fun s : S ↦ (⟨O s, s, rfl⟩ : range O)) ?_)
  intro s t hst
  have he : O s = O t := congrArg Subtype.val hst
  exact hinj (by rw [← he, inter_self]; exact hne s)

theorem not_separable_of_dense (hY : Dense Y) (hM : ¬ SeparableSpace M) : ¬ SeparableSpace Y :=
  fun _ ↦ hM ((show DenseRange (Subtype.val : Y → M) from
    hY.denseRange_subtypeVal).separableSpace continuous_subtypeVal)

end Dense

/-- In a space with the countable chain condition, every open set has the same closure as the union
of a sequence of members of a base. -/
theorem exists_seq_closure_eq {X : Type*} [TopologicalSpace X] {B : Set (Set X)}
    (hB : IsTopologicalBasis B)
    (hX : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) {O : Set X} (hO : IsOpen O) :
    ∃ u : ℕ → ↥(insert ∅ B), closure (⋃ n, (u n : Set X)) = closure O := by
  obtain ⟨M, ⟨hMB, hMd⟩, hMm⟩ :=
    zorn_subset {M : Set (Set X) | M ⊆ {V ∈ B | V.Nonempty ∧ V ⊆ O} ∧ M.PairwiseDisjoint id}
      fun c hc hch ↦ by
        refine ⟨⋃₀ c, ⟨sUnion_subset fun M hM ↦ (hc hM).1, ?_⟩, fun M ↦ subset_sUnion_of_mem⟩
        exact (pairwiseDisjoint_sUnion hch.directedOn).2 fun M hM ↦ (hc hM).2
  have hMc : M.Countable :=
    hX M (fun V hV ↦ ⟨hB.isOpen (hMB hV).1, (hMB hV).2.1⟩) hMd
  obtain ⟨f, hf⟩ := (hMc.insert ∅).exists_eq_range (insert_nonempty _ _)
  have hfB (n : ℕ) : f n ∈ insert ∅ B := by
    have : f n ∈ insert ∅ M := hf ▸ mem_range_self n
    exact this.imp id fun h ↦ (hMB h).1
  refine ⟨fun n ↦ ⟨f n, hfB n⟩, Subset.antisymm (closure_mono (iUnion_subset fun n ↦ ?_)) ?_⟩
  · have : f n ∈ insert ∅ M := hf ▸ mem_range_self n
    obtain h | h := this
    · exact h.subset.trans (empty_subset O)
    · exact (hMB h).2.2
  refine closure_minimal (fun x hx ↦ ?_) isClosed_closure
  by_contra hn
  obtain ⟨V, hV, hxV, hVs⟩ := hB.exists_subset_of_mem_open (a := x)
    (u := O \ closure (⋃ n, f n)) ⟨hx, hn⟩ (hO.sdiff isClosed_closure)
  have hd : ∀ W ∈ M, Disjoint V W := fun W hW ↦ by
    obtain ⟨n, rfl⟩ : W ∈ range f := hf ▸ mem_insert_of_mem _ hW
    exact disjoint_left.2 fun y hy hy' ↦ (hVs hy).2 (subset_closure (mem_iUnion.2 ⟨n, hy'⟩))
  have hVM : V ∈ M := hMm (y := insert V M)
    ⟨insert_subset ⟨hV, ⟨x, hxV⟩, hVs.trans sdiff_subset⟩ hMB,
      (pairwiseDisjoint_insert).2 ⟨hMd, fun W hW _ ↦ hd W hW⟩⟩
    (subset_insert _ _) (mem_insert _ _)
  exact disjoint_left.1 (hd V hVM) hxV hxV

/-! ### The compact space -/

section Compact

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K] [ExtremallyDisconnected K]

theorem two_pow_le_of_infinite_subset {S E : Set K} (hS : S.Infinite)
    (h : ∀ x, AccPt x (𝓟 S) → x ∈ E) : 2 ^ 𝔠 ≤ #E :=
  (LayerSelection.two_pow_le_accPt hS).trans (mk_le_mk_of_subset h)

theorem card_eq [Infinite K] (hw : WeightAtMostContinuum K) : #K = 2 ^ 𝔠 :=
  le_antisymm hw.mk_le_two_power ((LayerSelection.two_pow_le_accPt infinite_univ).trans
    (mk_set_le _))

theorem not_countablyTight [Infinite K] : ¬ CountablyTightSpace K := by
  have := CompactHausdorff.extremallyDisconnected_fSpace (X := K)
  have := CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat (X := K)
    (not_finite_iff_infinite.2 inferInstance)
  exact CompactHausdorff.containsBetaNat_not_countablyTight

/-- A nonempty open set has the largest possible cardinality. -/
theorem two_pow_le_of_isOpen [PerfectSpace K] {U : Set K} (hU : IsOpen U) (hn : U.Nonempty) :
    2 ^ 𝔠 ≤ #U := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨N, hN, hNc, hNU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
  exact two_pow_le_of_infinite_subset (infinite_of_mem_nhds x hN) fun y hy ↦
    hNU (hNc.closure_eq ▸ hy.clusterPt.mem_closure)

/-- If `H` contains the closures of its countable subsets, then every open set containing a
point of the closure of `H` outside `H` meets `H` in a set of the largest possible cardinality. -/
theorem two_pow_le_inter {H U : Set K} (hH : ∀ C ⊆ H, C.Countable → closure C ⊆ H) {p : K}
    (hp : p ∈ closure H) (hpH : p ∉ H) (hU : IsOpen U) (hpU : p ∈ U) :
    2 ^ 𝔠 ≤ #↥(U ∩ H) := by
  obtain ⟨N, hN, hNc, hNU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hpU)
  have hac : AccPt p (𝓟 H) := by
    refine accPt_iff_nhds.2 fun V hV ↦ ?_
    obtain ⟨y, hyV, hyH⟩ := mem_closure_iff_nhds.1 hp V hV
    exact ⟨y, ⟨hyV, hyH⟩, fun h ↦ hpH (h ▸ hyH)⟩
  have hi : (N ∩ H).Infinite := Set.Infinite.of_accPt (hac.nhds_inter hN)
  let u : ℕ → K := fun n ↦ hi.natEmbedding _ n
  have hu (n : ℕ) : u n ∈ N ∩ H := (hi.natEmbedding _ n).property
  refine two_pow_le_of_infinite_subset (S := range u) (infinite_range_of_injective
    (Subtype.val_injective.comp (hi.natEmbedding _).injective)) fun y hy ↦ ?_
  have hyc := hy.clusterPt.mem_closure
  refine ⟨hNU (closure_minimal ?_ hNc hyc), hH _ ?_ (countable_range u) hyc⟩
  · rintro _ ⟨n, rfl⟩; exact (hu n).1
  · rintro _ ⟨n, rfl⟩; exact (hu n).2

theorem exists_labelling [Infinite K] (hw : WeightAtMostContinuum K) :
    ∃ ℓ : K → ℤ, SpreadOn ℓ univ := by
  have hK := card_eq hw
  have hK₀ : ℵ₀ ≤ #K := infinite_iff.1 inferInstance
  obtain ⟨_, Z, hZ⟩ := LayerSelection.exists_selection (T := Unit) hK₀
    (range fun s : ℕ → K ↦ {q : K × Unit | AccPt q.1 (𝓟 (range s))}) (mk_range_le.trans (by
      rw [mk_arrow, hK, mk_nat, lift_id, lift_id, ← power_mul, continuum_mul_aleph0]))
  refine ⟨Z, fun S _ hS z ↦ ?_⟩
  let u : ℕ → K := fun n ↦ hS.natEmbedding _ n
  have hu : (range u).Infinite := infinite_range_of_injective
    (Subtype.val_injective.comp (hS.natEmbedding _).injective)
  obtain ⟨k, hk, hac⟩ := hZ _ ⟨u, rfl⟩ (hK.le.trans (two_pow_le_of_infinite_subset hu
    fun x hx ↦ ⟨(x, ()), hx, rfl⟩)) z
  refine ⟨k, mem_univ _, hk, AccPt.mono hac (principal_mono.2 ?_)⟩
  rintro _ ⟨n, rfl⟩
  exact (hS.natEmbedding _ n).property

/-- A dense subspace of cardinality `𝔠` with a spread labelling which is not countably tight. -/
theorem exists_small_labelling [Infinite K] (hw : WeightAtMostContinuum K) :
    ∃ (ℓ : K → ℤ) (Y : Set K), SpreadOn ℓ Y ∧ Dense Y ∧ #Y = 𝔠 ∧ ¬ CountablyTightSpace Y := by
  obtain ⟨ℓ, hℓ⟩ := exists_labelling hw
  obtain ⟨B, hB, hBc⟩ := hw.out
  obtain ⟨H, p, hp, hpH, hH⟩ := Layered.exists_countably_closed (not_countablyTight (K := K))
  have hK := card_eq hw
  have hne : Nonempty K := inferInstance
  have hrep (E : Set K) : ∃ x, E.Nonempty → x ∈ E := by
    by_cases h : E.Nonempty
    · exact ⟨h.some, fun _ ↦ h.some_mem⟩
    · exact ⟨Classical.arbitrary K, fun h' ↦ (h h').elim⟩
  choose r hr using hrep
  have hc : #↥(insert p ((range fun b : B ↦ r b) ∪ range fun b : B ↦ r (b ∩ H))) ≤ 𝔠 := by
    refine (mk_insert_le).trans (add_le_of_le aleph0_le_continuum ((mk_union_le _ _).trans
      (add_le_of_le aleph0_le_continuum (mk_range_le.trans hBc) (mk_range_le.trans hBc))) ?_)
    exact one_le_aleph0.trans aleph0_le_continuum
  obtain ⟨Y, -, hAY, hYc, hY⟩ := LayerSelection.exists_small hℓ
    (by rw [mk_univ, hK]; exact (cantor _).le) (subset_univ _) hc
  refine ⟨ℓ, Y, hY, fun x ↦ mem_closure_iff.2 fun O hO hx ↦ ?_, hYc, fun hT ↦ ?_⟩
  · obtain ⟨b, hb, hxb, hbO⟩ := hB.exists_subset_of_mem_open hx hO
    exact ⟨r b, hbO (hr b ⟨x, hxb⟩), hAY (.inr (.inl ⟨⟨b, hb⟩, rfl⟩))⟩
  · have hpY : p ∈ Y := hAY (mem_insert _ _)
    have hcl : (⟨p, hpY⟩ : Y) ∈ closure (Subtype.val ⁻¹' H) := by
      refine mem_closure_iff.2 fun O hO hx ↦ ?_
      obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hO
      obtain ⟨b, hb, hpb, hbV⟩ := hB.exists_subset_of_mem_open hx hV
      have hn : (b ∩ H).Nonempty := mem_closure_iff.1 hp b (hB.isOpen hb) hpb
      exact ⟨⟨r (b ∩ H), hAY (.inr (.inr ⟨⟨b, hb⟩, rfl⟩))⟩, hbV (hr _ hn).1, (hr _ hn).2⟩
    obtain ⟨C, hCH, hCc, hCp⟩ := hT.out _ _ hcl
    refine hpH (hH (Subtype.val '' C) (image_subset_iff.2 hCH) (hCc.image _) ?_)
    exact image_closure_subset_closure_image continuous_subtypeVal ⟨_, hCp, rfl⟩

end Compact

/-! ### Graphs with a dispersion point -/

section Graph

variable {K T : Type} [TopologicalSpace K] [TopologicalSpace T]

/-- The sets which the graph has to meet: the sets `closure (⋃ u n) ∩ closure (⋃ v n)`, for
sequences `u` and `v` of members of the base `B`, and the sets `b` and `b ∩ (H × T)` for `b` in
`B`. -/
@[expose]
def tests (B : Set (Set (K × T))) (H : Set K) : Set (Set (K × T)) :=
  (range fun u : (ℕ → ↥(insert ∅ B)) × (ℕ → ↥(insert ∅ B)) ↦
    closure (⋃ n, (u.1 n : Set (K × T))) ∩ closure (⋃ n, (u.2 n : Set (K × T)))) ∪
  (B ∪ (fun b ↦ b ∩ Prod.fst ⁻¹' H) '' B)

theorem mk_tests_le {B : Set (Set (K × T))} (hB : #B ≤ 𝔠) (H : Set K) : #(tests B H) ≤ 𝔠 := by
  have hB' : #↥(insert ∅ B) ≤ 𝔠 := mk_insert_le.trans
    (add_le_of_le aleph0_le_continuum hB (one_le_aleph0.trans aleph0_le_continuum))
  have hs : #(ℕ → ↥(insert ∅ B)) ≤ 𝔠 := by
    rw [mk_arrow, mk_nat, lift_id, lift_id, ← continuum_power_aleph0]
    exact power_le_power_right hB'
  refine (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum (mk_range_le.trans ?_)
    ((mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum hB (mk_image_le.trans hB))))
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' hs hs).trans continuum_mul_self.le

/-- A set consisting of the point at infinity and part of the graph of a function, which meets
all tests with large projections. -/
structure IsFan (B : Set (Set (K × T))) (H : Set K) (Y : Set (OnePoint (K × T))) : Prop where
  /-- The point at infinity belongs to the set. -/
  infty_mem : OnePoint.infty ∈ Y
  /-- The other points form part of a graph. -/
  graph : ∀ k t t', (((k, t) : K × T) : OnePoint (K × T)) ∈ Y →
    (((k, t') : K × T) : OnePoint (K × T)) ∈ Y → t = t'
  /-- The tests with large projections are met. -/
  meets : ∀ A ∈ tests B H, 2 ^ 𝔠 ≤ #(Prod.fst '' A) →
    ∃ q ∈ A, (q : OnePoint (K × T)) ∈ Y

namespace IsFan

variable [CompactSpace K] [T2Space K] [ExtremallyDisconnected K] [PerfectSpace K]
  {B : Set (Set (K × T))} {H : Set K} {Y : Set (OnePoint (K × T))}

theorem exists_mem (h : IsFan B H Y) (hB : IsTopologicalBasis B) {O : Set (K × T)}
    (hO : IsOpen O) (hn : O.Nonempty) : ∃ q ∈ O, (q : OnePoint (K × T)) ∈ Y := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨b, hb, hxb, hbO⟩ := hB.exists_subset_of_mem_open hx hO
  obtain ⟨q, hq, hqY⟩ := h.meets b (.inr (.inl hb))
    (two_pow_le_of_isOpen (isOpenMap_fst b (hB.isOpen hb)) ⟨_, mem_image_of_mem _ hxb⟩)
  exact ⟨q, hbO hq, hqY⟩

theorem dense [NoncompactSpace (K × T)] (h : IsFan B H Y) (hB : IsTopologicalBasis B) :
    Dense Y := by
  refine dense_iff_inter_open.2 fun O hO hn ↦ ?_
  obtain ⟨_, hx, q, rfl⟩ := OnePoint.denseRange_coe.inter_open_nonempty O hO hn
  obtain ⟨q, hq, hqY⟩ := h.exists_mem hB (hO.preimage OnePoint.continuous_coe) ⟨q, hx⟩
  exact ⟨q, hq, hqY⟩

omit [PerfectSpace K] in
theorem not_countablyTight (h : IsFan B H Y) (hB : IsTopologicalBasis B) {p : K}
    (hH : ∀ C ⊆ H, C.Countable → closure C ⊆ H) (hp : p ∈ closure H) (hpH : p ∉ H) {t : T}
    (hpY : (((p, t) : K × T) : OnePoint (K × T)) ∈ Y) : ¬ CountablyTightSpace Y := by
  intro hT
  let E : Set (OnePoint (K × T)) := (↑) '' (Prod.fst ⁻¹' H : Set (K × T))
  have hcl : (⟨_, hpY⟩ : Y) ∈ closure (Subtype.val ⁻¹' E) := by
    refine mem_closure_iff.2 fun O hO hx ↦ ?_
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hO
    obtain ⟨b, hb, hpb, hbV⟩ := hB.exists_subset_of_mem_open (a := (p, t)) hx
      (hV.preimage OnePoint.continuous_coe)
    obtain ⟨U, W, hU, hW, hpU, htW, hUW⟩ := isOpen_prod_iff.1 (hB.isOpen hb) p t hpb
    have hbig := (two_pow_le_inter hH hp hpH hU hpU).trans (mk_le_mk_of_subset
      (show U ∩ H ⊆ Prod.fst '' (b ∩ Prod.fst ⁻¹' H) from
        fun k hk ↦ ⟨(k, t), ⟨hUW ⟨hk.1, htW⟩, hk.2⟩, rfl⟩))
    obtain ⟨q, hq, hqY⟩ := h.meets _ (.inr (.inr ⟨b, hb, rfl⟩)) hbig
    exact ⟨⟨q, hqY⟩, hbV hq.1, mem_image_of_mem _ hq.2⟩
  obtain ⟨C, hCE, hCc, hCp⟩ := hT.out _ _ hcl
  let D : Set (K × T) := (↑) ⁻¹' (Subtype.val '' C : Set (OnePoint (K × T)))
  have hDc : D.Countable := (hCc.image _).preimage OnePoint.coe_injective
  have hD : (p, t) ∈ closure D := by
    refine mem_closure_iff.2 fun O hO hx ↦ ?_
    obtain ⟨y, hy, hyC⟩ := mem_closure_iff.1 hCp (Subtype.val ⁻¹' ((↑) '' O))
      ((OnePoint.isOpen_image_coe.2 hO).preimage continuous_subtypeVal) ⟨_, hx, rfl⟩
    obtain ⟨q, hq, hqy⟩ := hy
    exact ⟨q, hq, y, hyC, hqy.symm⟩
  refine hpH (hH (Prod.fst '' D) ?_ (hDc.image _)
    (image_closure_subset_closure_image continuous_fst ⟨_, hD, rfl⟩))
  rintro _ ⟨q, ⟨y, hy, hyq⟩, rfl⟩
  obtain ⟨q', hq', he⟩ := hCE hy
  rwa [← OnePoint.coe_injective (he.trans hyq)]

omit [CompactSpace K] [PerfectSpace K] in
theorem hasDispersionPoint [PreconnectedSpace Y] (h : IsFan B H Y) : HasDispersionPoint Y := by
  refine ⟨⟨⟨_, h.infty_mem⟩, fun s hs hc ↦ ?_⟩⟩
  -- The first coordinate, defined on the graph.
  have hq (y : s) : ∃ q : K × T, (q : OnePoint (K × T)) = y.val.val :=
    OnePoint.ne_infty_iff_exists.1 fun he ↦ hs y.property (Subtype.ext he)
  choose q hq using hq
  have hqc : Continuous q := by
    refine OnePoint.isOpenEmbedding_coe.isInducing.continuous_iff.2 ?_
    exact (continuous_subtypeVal.comp continuous_subtypeVal).congr fun y ↦ (hq y).symm
  have : PreconnectedSpace s := isPreconnected_iff_preconnectedSpace.1 hc
  intro x hx y hy
  have he : (q ⟨x, hx⟩).1 = (q ⟨y, hy⟩).1 :=
    (isPreconnected_range (continuous_fst.comp hqc)).subsingleton ⟨_, rfl⟩ ⟨_, rfl⟩
  have hx' : ((q ⟨x, hx⟩ : K × T) : OnePoint (K × T)) ∈ Y := hq ⟨x, hx⟩ ▸ x.property
  have hy' : ((q ⟨y, hy⟩ : K × T) : OnePoint (K × T)) ∈ Y := hq ⟨y, hy⟩ ▸ y.property
  have ht := h.graph (q ⟨x, hx⟩).1 (q ⟨x, hx⟩).2 (q ⟨y, hy⟩).2 hx' (he ▸ hy')
  exact Subtype.ext ((hq ⟨x, hx⟩).symm.trans ((congrArg _ (Prod.ext he ht)).trans (hq ⟨y, hy⟩)))

private theorem inter_nonempty [NoncompactSpace (K × T)] (h : IsFan B H Y)
    (hB : IsTopologicalBasis B)
    (hc : ∀ S : Set (Set (K × T)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hT : ∀ P : Set T, IsCompact P → IsOpen P → P = ∅) {U V : Set (OnePoint (K × T))}
    (hU : IsOpen U) (hV : IsOpen V) (hYUV : Y ⊆ U ∪ V) (hYU : (Y ∩ U).Nonempty)
    (hVi : OnePoint.infty ∈ V) : (Y ∩ (U ∩ V)).Nonempty := by
  by_contra hn
  have hUV : U ∩ V = ∅ := by
    by_contra hne
    obtain ⟨y, hy, hyY⟩ := (h.dense hB).inter_open_nonempty _ (hU.inter hV)
      (ne_empty_iff_nonempty.1 hne)
    exact hn ⟨y, hyY, hy⟩
  let O : Set (K × T) := (↑) ⁻¹' U
  let O' : Set (K × T) := (↑) ⁻¹' V
  have hO : IsOpen O := hU.preimage OnePoint.continuous_coe
  have hO' : IsOpen O' := hV.preimage OnePoint.continuous_coe
  have hd : Disjoint O O' := disjoint_left.2 fun q hq hq' ↦ by
    have : (q : OnePoint (K × T)) ∈ U ∩ V := ⟨hq, hq'⟩
    rwa [hUV] at this
  have hcov : closure O ∪ closure O' = Set.univ := by
    rw [← closure_union]
    refine eq_univ_of_forall fun q ↦ mem_closure_iff.2 fun W hW hq ↦ ?_
    obtain ⟨r, hr, hrY⟩ := h.exists_mem hB hW ⟨q, hq⟩
    exact ⟨r, hr, hYUV hrY⟩
  have hO'c : IsCompact O'ᶜ := ((OnePoint.isOpen_iff_of_mem hVi).1 hV).2
  obtain ⟨y, hyY, hyU⟩ := hYU
  obtain ⟨⟨k₀, t₀⟩, rfl⟩ : ∃ q : K × T, (q : OnePoint (K × T)) = y :=
    OnePoint.ne_infty_iff_exists.1 fun he ↦ by
      have : OnePoint.infty ∈ U ∩ V := ⟨he ▸ hyU, hVi⟩
      rwa [hUV] at this
  obtain ⟨u, hu⟩ := exists_seq_closure_eq hB hc hO
  obtain ⟨v, hv⟩ := exists_seq_closure_eq hB hc hO'
  have hsec : IsOpen {k : K | (k, t₀) ∈ O} := hO.preimage (by fun_prop)
  have hbig : 2 ^ 𝔠 ≤ #(Prod.fst '' (closure O ∩ closure O')) := by
    refine (two_pow_le_of_isOpen hsec ⟨k₀, hyU⟩).trans (mk_le_mk_of_subset fun k hk ↦ ?_)
    by_contra hno
    have hdis (t : T) (h₁ : (k, t) ∈ closure O) (h₂ : (k, t) ∈ closure O') : False :=
      hno ⟨(k, t), ⟨h₁, h₂⟩, rfl⟩
    have hsc : Continuous fun t : T ↦ (k, t) := by fun_prop
    have hPc : IsClosed {t : T | (k, t) ∈ closure O} := isClosed_closure.preimage hsc
    have hPo : IsOpen {t : T | (k, t) ∈ closure O} := by
      have he : {t : T | (k, t) ∈ closure O} = {t : T | (k, t) ∈ closure O'}ᶜ := by
        ext t
        refine ⟨fun h₁ h₂ ↦ hdis t h₁ h₂, fun h₂ ↦ ?_⟩
        exact ((eq_univ_iff_forall.1 hcov (k, t)).resolve_right h₂)
      rw [he]
      exact (isClosed_closure.preimage hsc).isOpen_compl
    have hPk : IsCompact {t : T | (k, t) ∈ closure O} :=
      (hO'c.image continuous_snd).of_isClosed_subset hPc fun t ht ↦
        ⟨(k, t), fun h' ↦ disjoint_left.1 (hd.closure_left hO') ht h', rfl⟩
    have : t₀ ∈ {t : T | (k, t) ∈ closure O} := subset_closure hk
    rw [hT _ hPk hPo] at this
    exact this
  obtain ⟨q, ⟨hq, hq'⟩, hqY⟩ := h.meets (closure O ∩ closure O')
    (.inl ⟨(u, v), by simp only [hu, hv]⟩) hbig
  obtain hqU | hqV := hYUV hqY
  · exact disjoint_left.1 (hd.closure_right hO) hqU hq'
  · exact disjoint_left.1 (hd.closure_left hO') hq hqV

theorem preconnectedSpace [NoncompactSpace (K × T)] (h : IsFan B H Y)
    (hB : IsTopologicalBasis B)
    (hc : ∀ S : Set (Set (K × T)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hT : ∀ P : Set T, IsCompact P → IsOpen P → P = ∅) : PreconnectedSpace Y := by
  refine isPreconnected_iff_preconnectedSpace.1 fun U V hU hV hY hYU hYV ↦ ?_
  obtain hi | hi := hY h.infty_mem
  · rw [inter_comm U V]
    exact h.inter_nonempty hB hc hT hV hU (union_comm U V ▸ hY) hYV hi
  · exact h.inter_nonempty hB hc hT hU hV hY hYU hi

end IsFan

/-! ### Existence -/

section Existence

variable [CompactSpace K] [T2Space K] [ExtremallyDisconnected K] [Infinite K]

omit [Infinite K] in
/-- The set of accumulation points of a sequence in `K × T` with distinct first coordinates and
with second coordinates in a compact set has a large projection. -/
private theorem two_pow_le_fst_accPt {s : ℕ → K × T} (hs : Injective (Prod.fst ∘ s)) {C : Set T}
    (hC : IsCompact C) (hsC : ∀ n, (s n).2 ∈ C) :
    2 ^ 𝔠 ≤ #(Prod.fst '' {q | AccPt q (𝓟 (range s))}) := by
  refine two_pow_le_of_infinite_subset (infinite_range_of_injective hs) fun x hx ↦ ?_
  let F : Filter ℕ := comap (Prod.fst ∘ s) (𝓝[≠] x)
  have hF : F.NeBot := by
    refine comap_neBot_iff.2 fun W hW ↦ ?_
    obtain ⟨V, hV, hVW⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.1 hW
    obtain ⟨_, ⟨hy, n, rfl⟩, hne⟩ := accPt_iff_nhds.1 hx V hV
    exact ⟨n, hVW ⟨hy, hne⟩⟩
  let u : Ultrafilter ℕ := Ultrafilter.of F
  have hu : Tendsto (Prod.fst ∘ s) u (𝓝[≠] x) := tendsto_comap.mono_left (Ultrafilter.of_le F)
  obtain ⟨t, -, ht⟩ := hC.ultrafilter_le_nhds (u.map (Prod.snd ∘ s))
    (le_principal_iff.2 (Filter.mem_map.2 (univ_mem' hsC)))
  refine ⟨(x, t), accPt_iff_nhds.2 fun W hW ↦ ?_, rfl⟩
  have hlim : Tendsto s u (𝓝 (x, t)) :=
    (hu.mono_right nhdsWithin_le_nhds).prodMk_nhds ht
  obtain ⟨n, hn, hne⟩ := ((hlim.eventually hW).and
    (hu.eventually self_mem_nhdsWithin)).exists
  exact ⟨s n, ⟨hn, n, rfl⟩, fun h ↦ hne (congrArg Prod.fst h)⟩

omit [Infinite K] in
/-- An infinite subset of one of our graphs has at least `2 ^ 𝔠` accumulation points. -/
theorem IsFan.two_pow_le_accPt {B : Set (Set (K × T))} {H : Set K} {Y : Set (OnePoint (K × T))}
    (h : IsFan B H Y) (hT : ∀ t : ℕ → T, ∃ C, IsCompact C ∧ {n | t n ∈ C}.Infinite)
    {S : Set (OnePoint (K × T))} (hSY : S ⊆ Y) (hS : S.Infinite) :
    2 ^ 𝔠 ≤ #{x | AccPt x (𝓟 S)} := by
  have hi : ((↑) ⁻¹' S : Set (K × T)).Infinite := by
    refine fun hf ↦ hS (((hf.image (↑)).insert OnePoint.infty).subset fun x hx ↦ ?_)
    obtain rfl | hne := eq_or_ne x OnePoint.infty
    · exact mem_insert _ _
    · obtain ⟨q, rfl⟩ := OnePoint.ne_infty_iff_exists.1 hne
      exact .inr ⟨q, hx, rfl⟩
  let u : ℕ → K × T := fun n ↦ hi.natEmbedding _ n
  have huS (n : ℕ) : (u n : OnePoint (K × T)) ∈ S := (hi.natEmbedding _ n).property
  have hu : Injective u := Subtype.val_injective.comp (hi.natEmbedding _).injective
  have hu' : Injective (Prod.fst ∘ u) := fun m n hmn ↦ by
    refine hu (Prod.ext hmn (h.graph (u m).1 (u m).2 (u n).2 (hSY (huS m)) ?_))
    have he : (u m).1 = (u n).1 := hmn
    rw [he]
    exact hSY (huS n)
  obtain ⟨C, hC, hCi⟩ := hT (Prod.snd ∘ u)
  let v : ℕ → ℕ := fun n ↦ hCi.natEmbedding _ n
  have hv : Injective v := Subtype.val_injective.comp (hCi.natEmbedding _).injective
  refine (two_pow_le_fst_accPt (s := u ∘ v) (hu'.comp hv) hC
    fun n ↦ (hCi.natEmbedding _ n).property).trans (mk_image_le.trans ?_)
  rw [← mk_image_eq (f := ((↑) : K × T → OnePoint (K × T))) OnePoint.coe_injective]
  refine mk_le_mk_of_subset ?_
  rintro _ ⟨q, hq, rfl⟩
  refine accPt_iff_nhds.2 fun W hW ↦ ?_
  obtain ⟨_, ⟨hy, n, rfl⟩, hne⟩ := accPt_iff_nhds.1 hq ((↑) ⁻¹' W)
    (OnePoint.continuous_coe.continuousAt.preimage_mem_nhds hW)
  exact ⟨u (v n), ⟨hy, huS _⟩, fun he ↦ hne (OnePoint.coe_injective he)⟩

variable [Nonempty T]

theorem exists_fan (hK : WeightAtMostContinuum K) {B : Set (Set (K × T))} (hBc : #B ≤ 𝔠)
    (hTc : #T ≤ 2 ^ 𝔠) (hT : ∀ t : ℕ → T, ∃ C, IsCompact C ∧ {n | t n ∈ C}.Infinite) (H : Set K)
    (p : K) :
    ∃ (ℓ : OnePoint (K × T) → ℤ) (Y : Set (OnePoint (K × T))), SpreadOn ℓ Y ∧ IsFan B H Y ∧
      (∃ t : T, (((p, t) : K × T) : OnePoint (K × T)) ∈ Y) ∧ #Y = 2 ^ 𝔠 := by
  have hKc := card_eq hK
  have hpc : #(K × T) = 2 ^ 𝔠 := by
    refine le_antisymm ?_ (hKc.ge.trans (mk_le_of_surjective Prod.fst_surjective))
    rw [mk_prod, lift_id, lift_id, hKc]
    exact (mul_le_mul' le_rfl hTc).trans
      (mul_eq_self (aleph0_le_continuum.trans (cantor _).le)).le
  obtain ⟨f, Z, hfZ⟩ := LayerSelection.exists_selection (T := T) (infinite_iff.1 ‹Infinite K›)
    (tests B H ∪ range fun s : ℕ → K × T ↦ {q | AccPt q (𝓟 (range s))}) (by
      rw [hKc]
      have h2 : ℵ₀ ≤ 2 ^ 𝔠 := aleph0_le_continuum.trans (cantor _).le
      refine (mk_union_le _ _).trans (add_le_of_le h2
        ((mk_tests_le hBc H).trans (cantor _).le) (mk_range_le.trans ?_))
      rw [mk_arrow, hpc, mk_nat, lift_id, lift_id, ← power_mul, continuum_mul_aleph0])
  rw [hKc] at hfZ
  let ℓ : OnePoint (K × T) → ℤ := fun x ↦ x.elim 0 fun q ↦ Z q.1
  let g : K → OnePoint (K × T) := fun k ↦ ((k, f k) : K × T)
  have hg : Injective g := fun k k' h ↦ congrArg Prod.fst (OnePoint.coe_injective h)
  refine ⟨ℓ, insert OnePoint.infty (range g), fun S hSY hS z ↦ ?_, ⟨mem_insert _ _, ?_, ?_⟩,
    ⟨f p, .inr ⟨p, rfl⟩⟩, le_antisymm ?_ ?_⟩
  · have hi : (g ⁻¹' S).Infinite := by
      refine fun hf ↦ hS (((hf.image g).insert OnePoint.infty).subset fun x hx ↦ ?_)
      obtain rfl | ⟨k, rfl⟩ := hSY hx
      · exact mem_insert _ _
      · exact .inr ⟨k, hx, rfl⟩
    let u : ℕ → K := fun n ↦ hi.natEmbedding _ n
    have huS (n : ℕ) : g (u n) ∈ S := (hi.natEmbedding _ n).property
    have hu : Injective u := Subtype.val_injective.comp (hi.natEmbedding _).injective
    obtain ⟨C, hC, hCi⟩ := hT (f ∘ u)
    let v : ℕ → ℕ := fun n ↦ hCi.natEmbedding _ n
    have hv : Injective v := Subtype.val_injective.comp (hCi.natEmbedding _).injective
    let s : ℕ → K × T := fun n ↦ (u (v n), f (u (v n)))
    obtain ⟨k, hk, hac⟩ := hfZ _ (.inr ⟨s, rfl⟩) (two_pow_le_fst_accPt (s := s) (hu.comp hv) hC
      fun n ↦ (hCi.natEmbedding _ n).property) z
    refine ⟨g k, .inr ⟨k, rfl⟩, hk, accPt_iff_nhds.2 fun W hW ↦ ?_⟩
    obtain ⟨_, ⟨hy, n, rfl⟩, hne⟩ := accPt_iff_nhds.1 hac ((↑) ⁻¹' W)
      (OnePoint.continuous_coe.continuousAt.preimage_mem_nhds hW)
    exact ⟨g (u (v n)), ⟨hy, huS _⟩, fun he ↦ hne (OnePoint.coe_injective he)⟩
  · rintro k t t' (h | ⟨k₁, h₁⟩) (h' | ⟨k₂, h₂⟩)
    · exact (OnePoint.coe_ne_infty _ h).elim
    · exact (OnePoint.coe_ne_infty _ h).elim
    · exact (OnePoint.coe_ne_infty _ h').elim
    · have e₁ := Prod.ext_iff.1 (OnePoint.coe_injective h₁)
      have e₂ := Prod.ext_iff.1 (OnePoint.coe_injective h₂)
      obtain rfl : k₁ = k := e₁.1
      obtain rfl : k₂ = k₁ := e₂.1
      exact e₁.2.symm.trans e₂.2
  · intro A hA hb
    obtain ⟨k, -, hk⟩ := hfZ A (.inl hA) hb 0
    exact ⟨_, hk, .inr ⟨k, rfl⟩⟩
  · refine mk_insert_le.trans (add_le_of_le (aleph0_le_continuum.trans (cantor _).le)
      (mk_range_le.trans hKc.le) (one_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le)))
  · rw [← hKc, ← mk_range_eq g hg]
    exact mk_le_mk_of_subset (subset_insert _ _)

theorem exists_small_fan (hK : WeightAtMostContinuum K) {B : Set (Set (K × T))} (hBc : #B ≤ 𝔠)
    (hTc : #T ≤ 2 ^ 𝔠) (hT : ∀ t : ℕ → T, ∃ C, IsCompact C ∧ {n | t n ∈ C}.Infinite) (H : Set K)
    (p : K) :
    ∃ (ℓ : OnePoint (K × T) → ℤ) (Y : Set (OnePoint (K × T))), SpreadOn ℓ Y ∧ IsFan B H Y ∧
      (∃ t : T, (((p, t) : K × T) : OnePoint (K × T)) ∈ Y) ∧ #Y = 𝔠 := by
  obtain ⟨ℓ, Y, hY, hF, ⟨t, ht⟩, hc⟩ := exists_fan hK hBc hTc hT H p
  have hrep (A : tests B H) : ∃ y ∈ Y, 2 ^ 𝔠 ≤ #(Prod.fst '' A.val) →
      ∃ q ∈ A.val, (q : OnePoint (K × T)) = y := by
    by_cases hb : 2 ^ 𝔠 ≤ #(Prod.fst '' A.val)
    · obtain ⟨q, hq, hqY⟩ := hF.meets A A.property hb
      exact ⟨q, hqY, fun _ ↦ ⟨q, hq, rfl⟩⟩
    · exact ⟨_, ht, fun h ↦ (hb h).elim⟩
  choose r hrY hr using hrep
  have h1 : (1 : Cardinal) ≤ 𝔠 := one_le_aleph0.trans aleph0_le_continuum
  obtain ⟨Y', hY'Y, hA, hY'c, hY'⟩ := LayerSelection.exists_small hY
    (hc ▸ (cantor _).le) (A := insert OnePoint.infty (insert _ (range r)))
    (insert_subset hF.infty_mem (insert_subset ht (range_subset_iff.2 hrY)))
    (mk_insert_le.trans (add_le_of_le aleph0_le_continuum (mk_insert_le.trans
      (add_le_of_le aleph0_le_continuum (mk_range_le.trans (mk_tests_le hBc H)) h1)) h1))
  refine ⟨ℓ, Y', hY', ⟨hA (mem_insert _ _), fun k t t' h h' ↦
    hF.graph k t t' (hY'Y h) (hY'Y h'), fun A hAt hb ↦ ?_⟩, ⟨t, hA (.inr (.inl rfl))⟩, hY'c⟩
  obtain ⟨q, hq, hqr⟩ := hr ⟨A, hAt⟩ hb
  exact ⟨q, hq, hqr ▸ hA (.inr (.inr ⟨_, rfl⟩))⟩

end Existence

end Graph

end TopologyByExample.LayerBases
