/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.UnitInterval

/-!
# A locally arc connected Noetherian space that is not radial

Fix an infinite maximal almost disjoint family `𝒜` of infinite subsets of `ℕ`. On the disjoint
union `ℕ ⊕ ℝ` declare the proper closed sets to be the sets `A₁ ∪ ⋯ ∪ Aₙ ∪ G` with `Aᵢ ∈ 𝒜` and
`G` finite. (An intersection of such sets is again one: a member of `𝒜` not contained in the
intersection meets it in a finite set, by almost disjointness.)

* Every subset is compact, so the space is Noetherian: a free ultrafilter contains at most one
  member of `𝒜`, and converges to every point of it, or to every point if it contains none.
* Every open set is arc connected: two of its points are joined by an injective path running
  through real points in between, and a closed set meets such a path in finitely many points.
* A real point lies in the closure of `ℕ`, since `ℕ` is not covered by finitely many members of
  `𝒜` and a finite set. A well-ordered subset of `ℕ` converging to it has no largest element (the
  space is T₁), so it has a cofinal increasing sequence; by maximality that sequence meets some
  `A ∈ 𝒜` in an infinite set, and the closed set `A` misses the real point. So the space is not
  radial.

The space is `TopologyByExample.MadNoetherian.Space`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MadNoetherian

/-- A family of infinite subsets of `ℕ` with pairwise finite intersections. -/
def IsAD (𝒜 : Set (Set ℕ)) : Prop :=
  (∀ A ∈ 𝒜, A.Infinite) ∧ ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A ≠ B → (A ∩ B).Finite

/-- The rows `{⟪n, k⟫ | k ∈ ℕ}` of the pairing function. -/
def row (n : ℕ) : Set ℕ := range (Nat.pair n)

/-- Distinct indices give distinct rows. -/
theorem row_injective : Function.Injective row := by
  intro n m h
  have : Nat.pair n 0 ∈ row m := h ▸ ⟨0, rfl⟩
  obtain ⟨k, hk⟩ := this
  exact (Nat.pair_eq_pair.1 hk).1.symm

/-- The rows form an almost disjoint family. -/
theorem isAD_rows : IsAD (range row) := by
  refine ⟨?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact infinite_range_of_injective fun a b h ↦ (Nat.pair_eq_pair.1 h).2
  · rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩ hnm
    have hne : n ≠ m := fun h ↦ hnm (h ▸ rfl)
    refine finite_empty.subset ?_
    rintro z ⟨⟨k, rfl⟩, ⟨l, hl⟩⟩
    exact hne (Nat.pair_eq_pair.1 hl).1.symm

/-- There is a maximal almost disjoint family containing the rows. -/
theorem exists_mad : ∃ 𝒜 : Set (Set ℕ), range row ⊆ 𝒜 ∧ IsAD 𝒜 ∧
    ∀ B : Set ℕ, B.Infinite → ∃ A ∈ 𝒜, (B ∩ A).Infinite := by
  obtain ⟨𝒜, hsub, hmax⟩ := zorn_subset_nonempty {𝒜 | IsAD 𝒜} (fun c hc hch _ ↦ by
    refine ⟨⋃₀ c, ⟨fun A ⟨𝒜, h𝒜, hA⟩ ↦ (hc h𝒜).1 A hA, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    rintro A ⟨𝒜, h𝒜, hA⟩ B ⟨ℬ, hℬ, hB⟩ hAB
    rcases hch.total h𝒜 hℬ with h | h
    · exact (hc hℬ).2 A (h hA) B hB hAB
    · exact (hc h𝒜).2 A hA B (h hB) hAB) (range row) isAD_rows
  refine ⟨𝒜, hsub, hmax.prop, fun B hB ↦ ?_⟩
  by_contra! h
  have hins : IsAD (insert B 𝒜) := by
    refine ⟨fun A hA ↦ ?_, fun A hA C hC hAC ↦ ?_⟩
    · rcases hA with rfl | hA
      exacts [hB, hmax.prop.1 A hA]
    · rcases hA with rfl | hA <;> rcases hC with rfl | hC
      · exact absurd rfl hAC
      · exact h C hC
      · rw [inter_comm]
        exact h A hA
      · exact hmax.prop.2 A hA C hC hAC
  have hB𝒜 : B ∈ 𝒜 := hmax.2 hins (subset_insert _ _) (mem_insert _ _)
  have := h B hB𝒜
  rw [inter_self] at this
  exact hB this

/-- A fixed maximal almost disjoint family containing the rows. -/
noncomputable def mad : Set (Set ℕ) := exists_mad.choose

/-- The family `mad` contains the rows. -/
theorem rows_subset_mad : range row ⊆ mad := exists_mad.choose_spec.1

/-- The family `mad` is almost disjoint. -/
theorem isAD_mad : IsAD mad := exists_mad.choose_spec.2.1

/-- Every infinite set meets some member of `mad` in an infinite set. -/
theorem exists_mem_mad_infinite {B : Set ℕ} (hB : B.Infinite) : ∃ A ∈ mad, (B ∩ A).Infinite :=
  exists_mad.choose_spec.2.2 B hB

/-- The points: the natural numbers and the reals. -/
def Space : Type := ℕ ⊕ ℝ

/-- A natural-number point. -/
def L (n : ℕ) : Space := Sum.inl n

/-- A real point. -/
def R (r : ℝ) : Space := Sum.inr r

/-- The natural-number points are distinct. -/
theorem L_injective : Function.Injective L := Sum.inl_injective

/-- The real points are distinct. -/
theorem R_injective : Function.Injective R := Sum.inr_injective

/-- Natural-number points differ from real points. -/
theorem L_ne_R (n : ℕ) (r : ℝ) : L n ≠ R r := Sum.inl_ne_inr

/-- Every point is a natural-number point or a real point. -/
theorem L_or_R (z : Space) : (∃ n, z = L n) ∨ ∃ r, z = R r := by
  rcases z with n | r
  exacts [Or.inl ⟨n, rfl⟩, Or.inr ⟨r, rfl⟩]

/-- The proper closed sets: finite unions of members of `mad` together with finite sets. -/
def Small (C : Set Space) : Prop :=
  ∃ F : Set (Set ℕ), F.Finite ∧ F ⊆ mad ∧ ∃ G : Set Space, G.Finite ∧
    C = (⋃ A ∈ F, L '' A) ∪ G

/-- A member of `mad` outside `F` meets a small set built from `F` in a finite set. -/
theorem finite_inter_of_notMem {A : Set ℕ} (hA : A ∈ mad) {F : Set (Set ℕ)} (hF : F.Finite)
    (hFm : F ⊆ mad) (hAF : A ∉ F) {G : Set Space} (hG : G.Finite) :
    (L '' A ∩ ((⋃ B ∈ F, L '' B) ∪ G)).Finite := by
  refine ((hF.biUnion fun B hB ↦ ((isAD_mad.2 A hA B (hFm hB)
    fun h ↦ hAF (h ▸ hB)).image L)).union hG).subset ?_
  rintro _ ⟨⟨a, ha, rfl⟩, hz⟩
  rcases hz with hz | hz
  · obtain ⟨B, hB, b, hb, hab⟩ := mem_iUnion₂.1 hz
    obtain rfl := L_injective hab
    exact Or.inl (mem_iUnion₂.2 ⟨B, hB, b, ⟨ha, hb⟩, rfl⟩)
  · exact Or.inr hz

/-- The closed sets of the topology. -/
def closedSets : Set (Set Space) := {C | C = univ ∨ Small C}

/-- The empty set is closed. -/
theorem empty_mem_closedSets : ∅ ∈ closedSets :=
  Or.inr ⟨∅, finite_empty, empty_subset _, ∅, finite_empty, by simp⟩

/-- Closed sets are closed under binary unions. -/
theorem union_mem_closedSets {C D : Set Space} (hC : C ∈ closedSets) (hD : D ∈ closedSets) :
    C ∪ D ∈ closedSets := by
  rcases hC with rfl | ⟨F, hF, hFm, G, hG, rfl⟩
  · exact Or.inl (univ_union _)
  rcases hD with rfl | ⟨F', hF', hFm', G', hG', rfl⟩
  · exact Or.inl (union_univ _)
  refine Or.inr ⟨F ∪ F', hF.union hF', union_subset hFm hFm', G ∪ G', hG.union hG', ?_⟩
  rw [biUnion_union]
  ext z
  simp only [mem_union]
  tauto

/-- Closed sets are closed under arbitrary intersections: a member of `mad` not contained in
the intersection meets it in a finite set. -/
theorem sInter_mem_closedSets (𝒞 : Set (Set Space)) (h𝒞 : 𝒞 ⊆ closedSets) :
    ⋂₀ 𝒞 ∈ closedSets := by
  classical
  by_cases hall : ∀ C ∈ 𝒞, C = univ
  · exact Or.inl (sInter_eq_univ.2 hall)
  push Not at hall
  obtain ⟨C₀, hC₀, hC₀u⟩ := hall
  obtain ⟨F₀, hF₀, hF₀m, G₀, hG₀, hC₀eq⟩ := (h𝒞 hC₀).resolve_left hC₀u
  let F' : Set (Set ℕ) := {A ∈ F₀ | L '' A ⊆ ⋂₀ 𝒞}
  have hsub : (⋃ A ∈ F', L '' A) ⊆ ⋂₀ 𝒞 := iUnion₂_subset fun A hA ↦ hA.2
  refine Or.inr ⟨F', hF₀.subset (sep_subset _ _), (sep_subset _ _).trans hF₀m,
    ⋂₀ 𝒞 \ ⋃ A ∈ F', L '' A, ?_, (union_sdiff_cancel hsub).symm⟩
  have hbad : ∀ A ∈ F₀ \ F', (L '' A ∩ ⋂₀ 𝒞).Finite := by
    rintro A ⟨hAF₀, hAF'⟩
    have hns : ¬L '' A ⊆ ⋂₀ 𝒞 := fun h ↦ hAF' ⟨hAF₀, h⟩
    obtain ⟨C, hC, hAC⟩ : ∃ C ∈ 𝒞, ¬L '' A ⊆ C := by
      by_contra! h
      exact hns (subset_sInter h)
    rcases h𝒞 hC with rfl | ⟨F, hF, hFm, G, hG, rfl⟩
    · exact absurd (subset_univ _) hAC
    have hAF : A ∉ F := fun h ↦ hAC (subset_union_of_subset_left (subset_biUnion_of_mem h) _)
    exact (finite_inter_of_notMem (hF₀m hAF₀) hF hFm hAF hG).subset
      (inter_subset_inter_right _ (sInter_subset_of_mem hC))
  refine (hG₀.union ((hF₀.sdiff).biUnion hbad)).subset ?_
  rintro z ⟨hz, hzF'⟩
  have hzC₀ : z ∈ C₀ := hz C₀ hC₀
  rw [hC₀eq] at hzC₀
  rcases hzC₀ with hzA | hzG
  · obtain ⟨A, hA, hzA⟩ := mem_iUnion₂.1 hzA
    have hAF' : A ∉ F' := fun h ↦ hzF' (mem_iUnion₂.2 ⟨A, h, hzA⟩)
    exact Or.inr (mem_iUnion₂.2 ⟨A, ⟨hA, hAF'⟩, hzA, hz⟩)
  · exact Or.inl hzG

/-- The topology whose proper closed sets are the small sets. -/
instance : TopologicalSpace Space :=
  TopologicalSpace.ofClosed closedSets empty_mem_closedSets sInter_mem_closedSets
    fun _ hC _ hD ↦ union_mem_closedSets hC hD

/-- The closed sets are the whole space and the small sets. -/
theorem isClosed_iff {C : Set Space} : IsClosed C ↔ C = univ ∨ Small C := by
  rw [← isOpen_compl_iff]
  change Cᶜᶜ ∈ closedSets ↔ _
  rw [compl_compl]
  rfl

/-- Small sets are closed. -/
theorem isClosed_of_small {C : Set Space} (h : Small C) : IsClosed C := isClosed_iff.2 (Or.inr h)

/-- Members of `mad` are closed. -/
theorem isClosed_image_L {A : Set ℕ} (hA : A ∈ mad) : IsClosed (L '' A) :=
  isClosed_of_small ⟨{A}, finite_singleton A, singleton_subset_iff.2 hA, ∅, finite_empty,
    by simp⟩

/-- Finite sets are closed. -/
theorem isClosed_of_finite {G : Set Space} (hG : G.Finite) : IsClosed G :=
  isClosed_of_small ⟨∅, finite_empty, empty_subset _, G, hG, by simp⟩

/-- Every open set is the complement of the whole space or of a small set. -/
theorem compl_small_of_isOpen {U : Set Space} (hU : IsOpen U) (hne : U.Nonempty) :
    Small Uᶜ := by
  rcases isClosed_iff.1 hU.isClosed_compl with h | h
  · obtain ⟨x, hx⟩ := hne
    exact absurd (h ▸ mem_univ x : x ∈ Uᶜ) (not_not.2 hx)
  · exact h

/-- Every subset of the space is compact. -/
theorem isCompact (S : Set Space) : IsCompact S := by
  classical
  rw [isCompact_iff_ultrafilter_le_nhds]
  intro f hf
  have hS : S ∈ f := le_principal_iff.1 hf
  by_cases hfin : ∃ G : Set Space, G.Finite ∧ G ∈ f
  · obtain ⟨G, hG, hGf⟩ := hfin
    obtain ⟨x, -, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem hG hGf
    exact ⟨x, hS, pure_le_nhds x⟩
  push Not at hfin
  -- A small set lies in `f` only through a member of `mad` in `f`.
  have hsmall : ∀ C, Small C → C ∈ f → ∃ A ∈ mad, L '' A ⊆ C ∧ L '' A ∈ f := by
    rintro _ ⟨F, hF, hFm, G, hG, rfl⟩ hC
    rcases Ultrafilter.union_mem_iff.1 hC with h | h
    · rw [← sUnion_image] at h
      obtain ⟨_, ⟨A, hA, rfl⟩, hAf⟩ := (Ultrafilter.finite_sUnion_mem_iff (hF.image _)).1 h
      exact ⟨A, hFm hA, subset_union_of_subset_left (subset_biUnion_of_mem hA) _, hAf⟩
    · exact absurd h (hfin G hG)
  have hconv : ∀ x : Space, (∀ A ∈ mad, L '' A ∈ f → x ∈ L '' A) → ↑f ≤ 𝓝 x := by
    intro x hx
    rw [(nhds_basis_opens x).ge_iff]
    rintro U ⟨hxU, hUo⟩
    by_contra hUf
    have hc : Uᶜ ∈ f := Ultrafilter.compl_mem_iff_notMem.2 hUf
    obtain ⟨A, hA, hAU, hAf⟩ := hsmall _ (compl_small_of_isOpen hUo ⟨x, hxU⟩) hc
    exact hAU (hx A hA hAf) hxU
  by_cases hA : ∃ A ∈ mad, L '' A ∈ f
  · obtain ⟨A, hA, hAf⟩ := hA
    obtain ⟨x, hxS, hxA⟩ := Ultrafilter.nonempty_of_mem (inter_mem hS hAf)
    refine ⟨x, hxS, hconv x fun B hB hBf ↦ ?_⟩
    by_contra hxB
    have hAB : A ≠ B := fun h ↦ hxB (h ▸ hxA)
    have hfin' := (isAD_mad.2 A hA B hB hAB).image L
    refine hfin _ hfin' (mem_of_superset (inter_mem hAf hBf) ?_)
    rintro _ ⟨⟨a, ha, rfl⟩, ⟨b, hb, hab⟩⟩
    obtain rfl := L_injective hab
    exact ⟨_, ⟨ha, hb⟩, rfl⟩
  · push Not at hA
    obtain ⟨x, hxS⟩ := Ultrafilter.nonempty_of_mem hS
    exact ⟨x, hxS, hconv x fun B hB hBf ↦ absurd hBf (hA B hB)⟩

/-- The space is Noetherian. -/
theorem noetherianSpace : NoetherianSpace Space :=
  noetherianSpace_iff_isCompact.2 isCompact

/-- Every open set is injectively path connected: two of its points are joined by an injective path
through real points. -/
theorem injectivelyPathConnectedSpace_of_isOpen {U : Set Space}
    (hU : IsOpen U) : InjectivelyPathConnectedSpace U := by
  classical
  refine ⟨fun a b hab ↦ ?_⟩
  have hne : U.Nonempty := ⟨a, a.property⟩
  obtain ⟨F, hF, hFm, G, hG, hUc⟩ := compl_small_of_isOpen hU hne
  -- The reals to avoid.
  let Rs : Set ℝ := R ⁻¹' (G ∪ {(a : Space), (b : Space)})
  have hRs : Rs.Finite := ((hG.union (toFinite _)).preimage R_injective.injOn)
  obtain ⟨M, hM⟩ := hRs.bddAbove
  let f : unitInterval → Space := fun t ↦
    if t = 0 then a else if t = 1 then b else R (M + 1 + t)
  have hRU : ∀ t : unitInterval, R (M + 1 + t) ∈ U := by
    intro t
    by_contra ht
    have : R (M + 1 + t) ∈ (⋃ A ∈ F, L '' A) ∪ G := hUc ▸ ht
    rcases this with h | h
    · obtain ⟨A, -, n, -, hn⟩ := mem_iUnion₂.1 h
      exact L_ne_R _ _ hn
    · have := hM (show M + 1 + (t : ℝ) ∈ Rs from Or.inl h)
      linarith [unitInterval.nonneg t]
  have hRab : ∀ t : unitInterval, R (M + 1 + t) ≠ a ∧ R (M + 1 + t) ≠ b := by
    intro t
    constructor
    · intro h
      have := hM (show M + 1 + (t : ℝ) ∈ Rs from Or.inr (Or.inl h))
      linarith [unitInterval.nonneg t]
    · intro h
      have := hM (show M + 1 + (t : ℝ) ∈ Rs from Or.inr (Or.inr h))
      linarith [unitInterval.nonneg t]
  have hfU : ∀ t, f t ∈ U := by
    intro t
    simp only [f]
    split_ifs
    exacts [a.property, b.property, hRU t]
  have hf0 : f 0 = a := by simp [f]
  have hf1 : f 1 = b := by simp [f]
  have hfo : ∀ t, t ≠ 0 → t ≠ 1 → f t = R (M + 1 + t) := fun t h0 h1 ↦ by simp [f, h0, h1]
  have hab' : (a : Space) ≠ b := fun h ↦ hab (Subtype.ext h)
  have hfa : ∀ t, f t = a → t = 0 := by
    intro t ht
    by_contra h0
    by_cases h1 : t = 1
    · rw [h1, hf1] at ht
      exact hab' ht.symm
    · rw [hfo t h0 h1] at ht
      exact (hRab t).1 ht
  have hfb : ∀ t, f t = b → t = 1 := by
    intro t ht
    by_contra h1
    by_cases h0 : t = 0
    · rw [h0, hf0] at ht
      exact hab' ht
    · rw [hfo t h0 h1] at ht
      exact (hRab t).2 ht
  have hfinj : Function.Injective f := by
    intro s t hst
    by_cases hs0 : s = 0
    · rw [hs0, hf0] at hst
      rw [hs0, hfa t hst.symm]
    by_cases hs1 : s = 1
    · rw [hs1, hf1] at hst
      rw [hs1, hfb t hst.symm]
    rw [hfo s hs0 hs1] at hst
    have ht0 : t ≠ 0 := fun h ↦ (hRab s).1 (hst.trans (h ▸ hf0))
    have ht1 : t ≠ 1 := fun h ↦ (hRab s).2 (hst.trans (h ▸ hf1))
    rw [hfo t ht0 ht1] at hst
    exact Subtype.ext (by linarith [R_injective hst])
  have hfc : Continuous f := by
    rw [continuous_iff_isClosed]
    intro C hC
    rcases isClosed_iff.1 hC with rfl | ⟨F', hF', hF'm, G', hG', rfl⟩
    · exact isClosed_univ
    refine Set.Finite.isClosed ?_
    refine (((toFinite ({0, 1} : Set unitInterval))).union
      ((hG'.preimage (f := fun t : unitInterval ↦ R (M + 1 + t)) fun s _ t _ h ↦
        Subtype.ext (by linarith [R_injective h])))).subset ?_
    intro t ht
    by_cases h0 : t = 0
    · exact Or.inl (Or.inl h0)
    by_cases h1 : t = 1
    · exact Or.inl (Or.inr h1)
    right
    have ht' : R (M + 1 + t) ∈ (⋃ A ∈ F', L '' A) ∪ G' := by
      simpa only [mem_preimage, f, h0, h1, ↓reduceIte] using ht
    rcases ht' with h | h
    · obtain ⟨A, -, n, -, hn⟩ := mem_iUnion₂.1 h
      exact absurd hn (L_ne_R _ _)
    · exact h
  refine ⟨⟨⟨fun t ↦ ⟨f t, hfU t⟩, hfc.subtype_mk _⟩, ?_, ?_⟩, ?_⟩
  · simp [f]
  · simp [f]
  · intro s t h
    exact hfinj (congrArg Subtype.val h)

/-- The space is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, subset_rfl, injectivelyPathConnectedSpace_of_isOpen hU⟩⟩

/-- A real point lies in the closure of the natural-number points. -/
theorem mem_closure_range_L (r : ℝ) : R r ∈ closure (range L) := by
  rcases isClosed_iff.1 (isClosed_closure (s := range L)) with h | ⟨F, hF, hFm, G, hG, h⟩
  · rw [h]
    exact mem_univ _
  exfalso
  -- A row outside `F` would be almost contained in `G`.
  obtain ⟨n, hn⟩ : ∃ n, row n ∉ F := by
    by_contra! h'
    exact infinite_range_of_injective row_injective (hF.subset (range_subset_iff.2 h'))
  have hrow := rows_subset_mad ⟨n, rfl⟩
  have hfin := finite_inter_of_notMem hrow hF hFm hn hG
  rw [← h] at hfin
  refine (isAD_rows.1 _ ⟨n, rfl⟩) ((hfin.preimage L_injective.injOn).subset ?_)
  intro k hk
  exact ⟨⟨k, hk, rfl⟩, subset_closure ⟨k, rfl⟩⟩

/-- The natural-number coordinate of a point (zero at real points). -/
def getL : Space → ℕ := Sum.elim id fun _ ↦ 0

/-- The natural-number coordinate of a natural-number point. -/
theorem getL_L (n : ℕ) : getL (L n) = n := rfl

/-- The space is not radial. -/
theorem not_radialSpace : ¬RadialSpace Space := by
  classical
  intro hrad
  obtain ⟨S, hS0, hlo, hwf, hSA, hS⟩ := hrad.out (range L) (R 0) (mem_closure_range_L 0)
  have hSL : ∀ s : S, L (getL s) = s := by
    intro s
    obtain ⟨n, hn⟩ := hSA s.property
    rw [← hn, getL_L]
  by_cases hmax : ∃ m : S, ∀ s : S, s ≤ m
  · obtain ⟨m, hm⟩ := hmax
    have hU : ({(m : Space)}ᶜ : Set Space) ∈ 𝓝 (R 0) := by
      refine (isClosed_of_finite (finite_singleton _)).isOpen_compl.mem_nhds ?_
      rw [mem_compl_singleton_iff, ← hSL m]
      exact (L_ne_R _ _).symm
    obtain ⟨s₀, hs₀⟩ := eventually_atTop.1 (hS hU)
    exact hs₀ m (hm s₀) rfl
  push Not at hmax
  -- A cofinal strictly increasing sequence.
  have hcount : Countable S := by
    have : (range L).Countable := countable_range L
    exact (this.mono hSA).to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat S
  let next : S → S := fun s ↦ (hmax s).choose
  have hnext : ∀ s, s < next s := fun s ↦ (hmax s).choose_spec
  let t : ℕ → S := fun k ↦ Nat.rec (e 0) (fun k tk ↦ next (max tk (e (k + 1)))) k
  have ht_succ : ∀ k, t (k + 1) = next (max (t k) (e (k + 1))) := fun k ↦ rfl
  have hmono : StrictMono t := strictMono_nat_of_lt_succ fun k ↦ by
    rw [ht_succ]
    exact (le_max_left _ _).trans_lt (hnext _)
  have hge : ∀ k, e k ≤ t k := by
    intro k
    cases k with
    | zero => exact le_rfl
    | succ k =>
      rw [ht_succ]
      exact ((le_max_right _ _).trans_lt (hnext _)).le
  let g : ℕ → ℕ := fun k ↦ getL (Subtype.val (t k))
  have hg : Function.Injective g := by
    intro k l h
    apply hmono.injective
    apply Subtype.ext
    rw [← hSL (t k), ← hSL (t l)]
    exact congrArg L h
  obtain ⟨A, hA, hBA⟩ := exists_mem_mad_infinite (infinite_range_of_injective hg)
  have hU : (L '' A)ᶜ ∈ 𝓝 (R 0) := by
    refine (isClosed_image_L hA).isOpen_compl.mem_nhds ?_
    rintro ⟨n, -, hn⟩
    exact L_ne_R _ _ hn
  obtain ⟨s₀, hs₀⟩ := eventually_atTop.1 (hS hU)
  obtain ⟨j, rfl⟩ := he s₀
  refine hBA ((finite_lt_nat j).image g |>.subset ?_)
  rintro _ ⟨⟨k, rfl⟩, hkA⟩
  refine ⟨k, ?_, rfl⟩
  by_contra hk
  have hjk : e j ≤ t k := (hge j).trans (hmono.monotone (not_lt.1 hk))
  apply hs₀ (t k) hjk
  rw [← hSL (t k)]
  exact ⟨g k, hkA, rfl⟩

end MadNoetherian

end TopologyByExample
