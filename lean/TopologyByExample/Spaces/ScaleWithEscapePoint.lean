/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KAnalyticBounding

/-!
# A bounding scale with one extra point

The isolated points index an unbounded increasing scale in Baire space. At the extra point
one can omit a set of indices exactly when every subset has closed image under the scale.
This makes the inverse fibres, augmented by the extra point, upper semicontinuous. Compact
sets containing the extra point correspond precisely to pointwise bounded sets of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.ScaleEscape

open CardinalCharacteristics

/-- An unbounded scale strictly increasing in the eventual order. -/
def scale : BoundingIndex → ℕ → ℕ := exists_bounding_scale.choose

private theorem step {a b : BoundingIndex} (hab : a < b) :
    ∀ᶠ n in atTop, scale a n < scale b n :=
  exists_bounding_scale.choose_spec.2.1 a b hab

private theorem scale_injective : Function.Injective scale := by
  have ne {a b : BoundingIndex} (h : a < b) : scale a ≠ scale b := by
    obtain ⟨n, hn⟩ := (step h).exists
    exact fun e ↦ hn.ne (congrFun e n)
  intro a b e
  exact le_antisymm (le_of_not_gt fun h ↦ ne h e.symm) (le_of_not_gt fun h ↦ ne h e)

/-- Sets of indices which may be omitted at the added point. -/
def Escapes (S : Set BoundingIndex) : Prop :=
  ∀ D ⊆ S, IsClosed (scale '' D)

private theorem Escapes.mono {S T : Set BoundingIndex} (h : Escapes S) (ht : T ⊆ S) :
    Escapes T := fun D hd ↦ h D (hd.trans ht)

private theorem Escapes.union {S T : Set BoundingIndex} (h : Escapes S) (k : Escapes T) :
    Escapes (S ∪ T) := by
  intro D hd
  have he : D ∩ S ∪ D ∩ T = D := by rw [← inter_union_distrib_left, inter_eq_self_of_subset_left hd]
  rw [← he, image_union]
  exact (h _ inter_subset_right).union (k _ inter_subset_right)

/-- Isolated scale indices and one extra point. -/
inductive Space
  | idx (a : BoundingIndex)
  | tip

open Space

private theorem idx_injective : Function.Injective idx := fun _ _ h ↦ Space.idx.inj h

/-- The neighbourhoods of the extra point are controlled by closed scale images. -/
instance : TopologicalSpace Space where
  IsOpen U := tip ∈ U → Escapes (idx ⁻¹' U)ᶜ
  isOpen_univ _ := by simp [Escapes]
  isOpen_inter U V h k ht := by
    rw [preimage_inter, compl_inter]
    exact (h ht.1).union (k ht.2)
  isOpen_sUnion S h ht := by
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp ht
    exact (h U hU hu).mono (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hU)))

/-- The isolated points alone already have cardinality the bounding number. -/
theorem not_countable : ¬Countable Space := by
  intro h
  exact aleph0_lt_boundingNumber.not_ge
    (cardinal_boundingIndex.ge.trans ((mk_le_of_injective idx_injective).trans
      (mk_le_aleph0_iff.mpr h)))

/-- The space is nontrivial. -/
theorem nontrivial : Nontrivial Space := by
  have : Uncountable Space := not_countable_iff.mp not_countable
  infer_instance

private theorem idx_open (a : BoundingIndex) : IsOpen ({idx a} : Set Space) := by
  intro ht
  cases (show tip = idx a from ht)

private theorem Escapes.closed {S : Set BoundingIndex} (h : Escapes S) :
    IsClosed (idx '' S) := by
  apply isOpen_compl_iff.mp
  intro _
  rwa [preimage_compl, preimage_image_eq _ idx_injective, compl_compl]

private theorem idx_closed (a : BoundingIndex) : IsClosed ({idx a} : Set Space) := by
  have h : Escapes {a} :=
    fun _ hd ↦ (((finite_singleton a).subset hd).image scale).isClosed
  simpa using h.closed

/-- The extra point can be separated from each isolated point. -/
theorem t2 : T2Space Space where
  t2 x y h := by
    cases x with
    | idx a =>
      exact ⟨_, _, idx_open a, (idx_closed a).isOpen_compl, rfl, Ne.symm h, disjoint_compl_right⟩
    | tip =>
      cases y with
      | idx b =>
        exact ⟨_, _, (idx_closed b).isOpen_compl, idx_open b, h, rfl, disjoint_compl_left⟩
      | tip => exact (h rfl).elim

/-- Augment each inverse fibre of the scale by the extra point. -/
def fibre (f : ℕ → ℕ) : Set Space := insert tip (idx '' (scale ⁻¹' {f}))

private theorem fibre_compact (f : ℕ → ℕ) : IsCompact (fibre f) :=
  ((((finite_singleton f).preimage scale_injective.injOn).image idx).insert tip).isCompact

private theorem fibre_upper (f : ℕ → ℕ) (U : Set Space) (ho : IsOpen U) (h : fibre f ⊆ U) :
    ∀ᶠ g in 𝓝 f, fibre g ⊆ U := by
  have ht : tip ∈ U := h (mem_insert _ _)
  have hc : IsClosed (scale '' (idx ⁻¹' U)ᶜ) := ho ht _ (Subset.rfl)
  have hf : f ∈ (scale '' (idx ⁻¹' U)ᶜ)ᶜ := by
    rintro ⟨a, ha, rfl⟩
    exact ha (h (mem_insert_of_mem _ ⟨a, rfl, rfl⟩))
  filter_upwards [hc.isOpen_compl.mem_nhds hf] with g hg
  rintro _ (rfl | ⟨a, ha, rfl⟩)
  · exact ht
  · by_contra hn
    exact hg ⟨a, hn, ha⟩

/-- A K-analytic presentation with values of size at most two. -/
theorem compactlyAnalytic : CompactlyAnalytic Space := by
  refine ⟨fibre, fibre_compact, fibre_upper, ?_⟩
  rintro (a | _)
  · exact ⟨scale a, mem_insert_of_mem _ ⟨a, rfl, rfl⟩⟩
  · exact ⟨0, mem_insert _ _⟩

/-- In a cylinder where the given coordinate is fixed there is at most one point to avoid. -/
private theorem escapes_of_injOn {S : Set BoundingIndex} {n : ℕ}
    (h : S.InjOn (fun a ↦ scale a n)) : Escapes S := by
  intro D hd
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun f hf ↦ ?_)
  let V := {g : ℕ → ℕ | g n = f n}
  have hn : Continuous (fun g : ℕ → ℕ ↦ g n) := continuous_apply n
  have hv : IsOpen V := (isOpen_discrete {f n}).preimage hn
  have hs : (V ∩ scale '' D).Subsingleton := by
    rintro _ ⟨hu, a, ha, rfl⟩ _ ⟨hw, b, hb, rfl⟩
    exact congrArg scale (h (hd ha) (hd hb) (Eq.trans hu (Eq.symm hw)))
  refine mem_of_superset ((hv.sdiff hs.isClosed).mem_nhds ⟨rfl, fun h ↦ hf h.2⟩) ?_
  exact fun _ hx hm ↦ hx.2 ⟨hx.1, hm⟩

/-- Choose a representative of each attained value at coordinate n. Their set is closed
and discrete inside the compact set, so only finitely many values occur. -/
private theorem finite_values {C : Set Space} (hc : IsCompact C) (n : ℕ) :
    ((fun a ↦ scale a n) '' (idx ⁻¹' C)).Finite := by
  obtain ⟨S, hs, hi, he⟩ :=
    (surjOn_image (fun a ↦ scale a n) (idx ⁻¹' C)).exists_subset_injOn_image_eq
  have hk : IsCompact (idx '' S) :=
    hc.of_isClosed_subset (escapes_of_injOn hi).closed (image_subset_iff.mpr hs)
  have hd : IsDiscrete (idx '' S) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨a, ha, rfl⟩
    exact ⟨_, idx_open a, singleton_inter_of_mem (mem_image_of_mem _ ha)⟩
  rw [← he]
  exact ((hk.finite hd).of_finite_image idx_injective.injOn).image _

/-- Compact sets have a common pointwise bound on their scale functions. -/
theorem bounded_of_compact {C : Set Space} (hc : IsCompact C) :
    ∃ g : ℕ → ℕ, ∀ a, idx a ∈ C → scale a ≤ g := by
  choose g hg using fun n ↦ (finite_values hc n).bddAbove
  exact ⟨g, fun a ha n ↦ hg n (mem_image_of_mem _ ha)⟩

/-- For sets containing the extra point a pointwise bound also suffices for compactness. -/
theorem compact_iff {C : Set Space} (ht : tip ∈ C) :
    IsCompact C ↔ ∃ g : ℕ → ℕ, ∀ a, idx a ∈ C → scale a ≤ g := by
  refine ⟨bounded_of_compact, ?_⟩
  rintro ⟨g, hg⟩
  have hb : IsCompact {f : ℕ → ℕ | f ≤ g} := by
    simpa [Set.pi, Pi.le_def] using isCompact_univ_pi fun n ↦ (finite_Iic (g n)).isCompact
  have hcl : IsClosed C := isOpen_compl_iff.mp fun h ↦ (h ht).elim
  refine (CompactlyAnalytic.isCompact_biUnion fibre_compact fibre_upper hb).of_isClosed_subset
    hcl ?_
  rintro (a | _) hx
  · exact mem_iUnion₂.mpr ⟨scale a, hg a hx, mem_insert_of_mem _ ⟨a, rfl, rfl⟩⟩
  · exact mem_iUnion₂.mpr ⟨g, show g ≤ g from le_rfl, mem_insert _ _⟩

/-- An eventual bound on the scale cannot reach a cofinal set of indices. -/
private theorem initial_segment (g : ℕ → ℕ) :
    ∃ b : BoundingIndex, ∀ a, scale a ≤ g → a < b := by
  have hu : IsUnbounded (range scale) := exists_bounding_scale.choose_spec.2.2
  obtain ⟨b, hb⟩ : ∃ b, ¬scale b ≤ᶠ[atTop] g := by
    by_contra! hn
    apply hu
    refine ⟨g, ?_⟩
    rintro _ ⟨a, rfl⟩
    exact hn a
  refine ⟨b, fun a ha ↦ lt_of_not_ge fun h ↦ hb ?_⟩
  rcases h.eq_or_lt with rfl | h
  · exact Eventually.of_forall ha
  · exact (step h).mono fun n hn ↦ hn.le.trans (ha n)

/-- When the bounding number is aleph one, all compact sets are countable. -/
theorem compactSetsCountable (hb : boundingNumber = aleph 1) : CompactSetsCountable Space := by
  intro C hc
  obtain ⟨g, hg⟩ := bounded_of_compact hc
  obtain ⟨b, h⟩ := initial_segment g
  have hi : (Iio b).Countable := le_aleph0_iff_set_countable.mp
    (lt_aleph_one_iff.mp ((cardinal_initial_boundingIndex b).trans_eq hb))
  refine ((hi.image idx).insert tip).mono ?_
  rintro (a | _) hx
  · exact mem_insert_of_mem _ (mem_image_of_mem _ (h a (hg a hx)))
  · exact mem_insert _ _

/-- The compact subsets of this space are countable exactly when the bounding number
is aleph one. -/
theorem compactSetsCountable_iff : CompactSetsCountable Space ↔ boundingNumber = aleph 1 :=
  ⟨fun h ↦ compactlyAnalytic.boundingNumber_eq_aleph_one h not_countable, compactSetsCountable⟩

/-- When the bounding number exceeds aleph one, some compact set is uncountable. -/
theorem not_compactSetsCountable (hb : boundingNumber ≠ aleph 1) :
    ¬CompactSetsCountable Space :=
  mt compactSetsCountable_iff.mp hb

/-- Existence of an uncountable K-analytic space whose compact subsets are all countable
is equivalent to the bounding number being aleph one. -/
theorem exists_iff :
    (∃ (X : Type) (t : TopologicalSpace X),
      @CompactSetsCountable X t ∧ @CompactlyAnalytic X t ∧ ¬Countable X) ↔
    boundingNumber = aleph 1 := by
  constructor
  · rintro ⟨X, t, hc, h, hn⟩
    exact h.boundingNumber_eq_aleph_one hc hn
  · exact fun hb ↦ ⟨Space, inferInstance, compactSetsCountable hb, compactlyAnalytic, not_countable⟩

end TopologyByExample.ScaleEscape
