/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Compact sets in spaces with a dense layer of isolated points

Suppose that every set of nonisolated points is compact, and that every infinite set of isolated
points has an infinite subset with a limit such that adding this limit gives a closed set. Then
the compact sets are recognised by these sequences, and the space is compact and coherent.

Two criteria for games are proved as well. The second player wins the strong Choquet game on a
locally compact well-filtered space, and a space in which a finite set has only cocountable open
neighbourhoods is ω-Rothberger.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A locally compact well-filtered space is strongly Choquet: reply inside compact saturated
neighbourhoods. -/
theorem stronglyChoquetSpace_of_locallyCompact_of_wellFiltered [LocallyCompactSpace X]
    [WellFilteredSpace X] : StronglyChoquetSpace X := by
  refine StronglyChoquetSpace.tactic
    (fun _ _ U V ↦ ∃ K, IsCompact K ∧ IsSaturated K ∧ V ⊆ K ∧ K ⊆ U) ?_ ?_
  · intro _ x U hU
    obtain ⟨K, hK, hKU, hKc⟩ := LocallyCompactSpace.local_compact_nhds x (interior U)
      (interior_mem_nhds.mpr hU)
    have hs : saturation K ⊆ interior U := by
      intro y hy
      obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.1 hy
      exact specLE_iff_forall_isOpen.1 hzy _ isOpen_interior (hKU hz)
    exact ⟨K, hK, hKU.trans interior_subset, saturation K, IsCompact.saturation hKc,
      isSaturated_saturation K, subset_saturation K, hs.trans interior_subset⟩
  · intro x U _ hU h
    choose V hV hVU hR hUV using h
    choose K hK hKs hVK hKU using hR
    have hanti : Antitone K := antitone_nat_of_succ_le fun n ↦
      (hKU (n + 1)).trans ((hUV n).trans (hVK n))
    by_contra! hn
    obtain ⟨_, ⟨n, rfl⟩, he⟩ := WellFilteredSpace.exists_subset_of_sInter_subset (range K)
      (range_nonempty K) (directedOn_range.mpr hanti.directed_ge)
      (by rintro _ ⟨n, rfl⟩; exact ⟨hK n, hKs n⟩) ∅ isOpen_empty (fun y hy ↦ by
        obtain ⟨n, hn⟩ := hn y
        exact hn (hKU n (hy _ (mem_range_self n))))
    exact he (hVK n (mem_of_mem_nhds (hV n)))

open CoverGames in
private theorem select_omega {s₀ : Set X} (hs₀ : s₀.Finite)
    (h : ∀ U : Set X, IsOpen U → s₀ ⊆ U → Uᶜ.Countable)
    (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .omega (U n)) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ s : Set X, s.Finite → ∃ n, s ⊆ f n := by
  classical
  rcases isEmpty_or_nonempty X with he | he
  · choose f hf using fun n ↦ (hu n).1
    exact ⟨f, hf, fun s _ ↦ ⟨0, fun x ↦ isEmptyElim x⟩⟩
  have aux (n : ℕ) (t : {t : Set X // t.Finite}) :
      ∃ u ∈ U n, t.val ⊆ u ∧ ∃ e : ℕ → X, uᶜ ⊆ range e := by
    obtain ⟨u, h', hs⟩ := (hu n).2.2.2 _ (t.property.union hs₀)
    have hc := h u ((hu n).2.1 u h') (subset_union_right.trans hs)
    exact ⟨u, h', subset_union_left.trans hs, countable_iff_exists_subset_range.mp hc⟩
  choose g hg hs e he' using aux
  let p (n : ℕ) (t : Finset (ℕ → X)) : {t : Set X // t.Finite} :=
    ⟨⋃ d ∈ t, d '' Iio n, t.finite_toSet.biUnion fun d _ ↦ (finite_Iio n).image d⟩
  let T : ℕ → Finset (ℕ → X) := Nat.rec ∅ fun n t ↦ insert (e n (p n t)) t
  have hm : Monotone T := monotone_nat_of_le_succ fun _ ↦ Finset.subset_insert _ _
  refine ⟨fun n ↦ g n (p n (T n)), fun n ↦ hg n _, fun s hfin ↦ ?_⟩
  have key (x : X) : ∀ᶠ n in atTop, x ∈ g n (p n (T n)) := by
    by_cases hx : ∀ n, x ∈ g n (p n (T n))
    · exact .of_forall hx
    push Not at hx
    obtain ⟨m, hx⟩ := hx
    obtain ⟨k, rfl⟩ := he' m _ hx
    filter_upwards [eventually_gt_atTop m, eventually_gt_atTop k] with n hn hk
    refine hs n _ (mem_iUnion₂.mpr ⟨_, hm (Nat.succ_le_of_lt hn) (Finset.mem_insert_self _ _),
      mem_image_of_mem _ hk⟩)
  exact ((eventually_all_finite hfin).mpr fun x _ ↦ key x).exists

open CoverGames in
/-- A space is ω-Rothberger if every open set containing a certain finite set is cocountable. -/
theorem omegaRothberger_of_countable_compl {s₀ : Set X} (hs₀ : s₀.Finite)
    (h : ∀ U : Set X, IsOpen U → s₀ ⊆ U → Uᶜ.Countable) : Wins .omega .one .sequence X := by
  classical
  choose! f hf hcov using select_omega hs₀ h
  refine ⟨fun U n ↦ {f U n}, ?_, ?_⟩
  · intro U V n h
    rw [show U = V from funext fun i ↦ h i trivial]
  · intro U h
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U h n), _, rfl⟩, fun s hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := hcov U h s hs
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

/-- A set almost contained in every open neighbourhood of `x`, which is closed when `x` is
added. -/
structure ClosedLimit (T : Set X) (x : X) : Prop where
  /-- The set together with its limit is closed. -/
  isClosed : IsClosed (insert x T)
  /-- Every open neighbourhood of the limit contains almost all points. -/
  finite_sdiff : ∀ U, IsOpen U → x ∈ U → (T \ U).Finite

/-- If `x` is a limit of a set of isolated points whose points are fixed by a continuous map, then
`x` is fixed too. -/
theorem ClosedLimit.map_eq {T : Set X} {x : X} (h : ClosedLimit T x) (hi : T.Infinite)
    (ho : ∀ y ∈ T, IsOpen ({y} : Set X)) {f : X → X} (hf : Continuous f) (he : EqOn f id T) :
    f x = x := by
  have key : ∀ U, IsOpen U → f x ∈ U → (T \ U).Finite := fun U hU hx ↦
    (h.finite_sdiff _ (hU.preimage hf) hx).subset fun y hy ↦
      ⟨hy.1, fun hn ↦ hy.2 (by simpa [he hy.1] using hn)⟩
  by_contra hne
  by_cases hT : f x ∈ T
  · refine hi (((key _ (ho _ hT) rfl).union (finite_singleton (f x))).subset fun y hy ↦ ?_)
    exact (em (y ∈ ({f x} : Set X))).elim .inr fun hn ↦ .inl ⟨hy, hn⟩
  · exact hi ((key _ h.isClosed.isOpen_compl fun hn ↦ hn.elim hne hT).subset fun y hy ↦
      ⟨hy, fun hn ↦ hn (.inr hy)⟩)

/-- All sets of points outside `D` are compact, the points of `D` are isolated, and every infinite
subset of `D` contains an infinite set with a closed limit. -/
structure IsolatedLayer (D : Set X) : Prop where
  /-- Points of the layer are isolated. -/
  isOpen_singleton : ∀ x ∈ D, IsOpen ({x} : Set X)
  /-- Sets of points outside the layer are compact. -/
  isCompact : ∀ K ⊆ Dᶜ, IsCompact K
  /-- Infinite sets in the layer have a limit. -/
  exists_limit : ∀ T ⊆ D, T.Infinite → ∃ S ⊆ T, S.Infinite ∧ ∃ x, ClosedLimit S x

namespace IsolatedLayer

variable {D : Set X}

/-- A compact set contains the closed limits of its infinite subsets of isolated points. -/
theorem mem_of_isCompact (h : IsolatedLayer D) {K T : Set X} {x : X} (hK : IsCompact K)
    (hT : T ⊆ K) (hD : T ⊆ D) (hi : T.Infinite) (hx : ClosedLimit T x) : x ∈ K := by
  by_contra hxK
  have he : K ∩ insert x T = T := by
    rw [inter_insert_of_notMem hxK, inter_eq_right.mpr hT]
  have hc : IsCompact T := he ▸ hK.inter_right hx.isClosed
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover (fun y : T ↦ {y.val})
    (fun y ↦ h.isOpen_singleton _ (hD y.property)) fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, rfl⟩
  exact hi ((t.finite_toSet.biUnion fun y _ ↦ finite_singleton y.val).subset ht)

/-- A set is compact if and only if it contains the closed limits of its infinite subsets of
isolated points. -/
theorem isCompact_iff (h : IsolatedLayer D) {K : Set X} : IsCompact K ↔
    ∀ T ⊆ K, T ⊆ D → T.Infinite → ∀ x, ClosedLimit T x → x ∈ K := by
  refine ⟨fun hK T hT hD hi x hx ↦ h.mem_of_isCompact hK hT hD hi hx, fun hK ↦ ?_⟩
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  obtain ⟨t, ht⟩ := (h.isCompact (K ∩ Dᶜ) inter_subset_right).elim_finite_subcover U hU
    (inter_subset_left.trans hcov)
  have hf : (K \ ⋃ i ∈ t, U i).Finite := by
    by_contra hi
    have hD : K \ ⋃ i ∈ t, U i ⊆ D := fun x hx ↦ by
      by_contra hxD
      exact hx.2 (ht ⟨hx.1, hxD⟩)
    obtain ⟨S, hS, hSi, x, hx⟩ := h.exists_limit _ hD hi
    have hxK := hK S (hS.trans sdiff_subset) (hS.trans hD) hSi x hx
    have hxD : x ∉ D := fun hxD ↦ hSi (((hx.finite_sdiff _ (h.isOpen_singleton x hxD) rfl).union
      (finite_singleton x)).subset fun y hy ↦ (em (y ∈ ({x} : Set X))).elim .inr fun hn ↦
        .inl ⟨hy, hn⟩)
    refine hSi ((hx.finite_sdiff _ (isOpen_biUnion fun i _ ↦ hU i) (ht ⟨hxK, hxD⟩)).subset ?_)
    exact fun y hy ↦ ⟨hy, (hS hy).2⟩
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U hU (sdiff_subset.trans hcov)
  classical
  refine ⟨t ∪ s, fun x hx ↦ ?_⟩
  rw [Finset.set_biUnion_union]
  exact (em (x ∈ ⋃ i ∈ t, U i)).elim .inl fun hn ↦ .inr (hs ⟨hx, hn⟩)

/-- The whole space is compact. -/
theorem compactSpace (h : IsolatedLayer D) : CompactSpace X :=
  ⟨h.isCompact_iff.mpr fun _ _ _ _ _ _ ↦ mem_univ _⟩

/-- Binary intersections of compact sets are compact. -/
theorem coherentSpace (h : IsolatedLayer D) : CoherentSpace X where
  isCompact_inter _ _ hK _ hL _ := h.isCompact_iff.mpr fun _ hT hD hi _ hx ↦
    ⟨h.mem_of_isCompact hK (hT.trans inter_subset_left) hD hi hx,
      h.mem_of_isCompact hL (hT.trans inter_subset_right) hD hi hx⟩

/-- The description of the compact sets, together with compactness and coherence of the space. -/
theorem compactSets (h : IsolatedLayer D) :
    (∀ K : Set X, IsCompact K ↔
      ∀ T ⊆ K, T ⊆ D → T.Infinite → ∀ x, ClosedLimit T x → x ∈ K) ∧
      CompactSpace X ∧ CoherentSpace X :=
  ⟨fun _ ↦ h.isCompact_iff, h.compactSpace, h.coherentSpace⟩

end IsolatedLayer

end TopologyByExample
