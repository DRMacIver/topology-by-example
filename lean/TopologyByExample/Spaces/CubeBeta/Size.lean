/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Connected
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.CompactOpenBases
public import TopologyByExample.Theorems.PiBases

/-!
# Density, size and local π-bases

The hub and leaves witness density. Every point has a local π-base
consisting of just one isolated singleton. The labels distinguish the
points of the core and give a size bound for the enlarged space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal TopologicalSpace

namespace TopologyByExample.CubeBeta

/-! ## Regular open sets and isolated points

A missing point of a wing forces a particular missing leaf into every
neighbourhood. At a core point or the tip every neighbourhood contains
cofinitely many leaves. Together these observations give regular openness
of the basic sets.
-/

section

open Space

variable {K L : Type} [TopologicalSpace K] {D : Diagram K L}

/-- The isolated hub and leaves. -/
def discretePart (D : Diagram K L) : Set (Space D) :=
  insert hub (range leaf)

theorem open_singleton_iff {z : Space D} :
    IsOpen {z} ↔ z ∈ discretePart D := by
  constructor
  · intro h
    cases z with
    | hub => exact Or.inl rfl
    | leaf l => exact Or.inr (mem_range_self l)
    | joint l => exact False.elim (by cases mem_singleton_iff.mp ((hub_joint D l).mem_open h rfl))
    | tip => exact False.elim (by cases mem_singleton_iff.mp ((hub_tip D).mem_open h rfl))
    | core x => exact False.elim (by cases mem_singleton_iff.mp ((tip_core D x).mem_open h rfl))
  rintro (rfl | ⟨l, rfl⟩)
  · exact open_hub _
  exact open_leaf _ _

theorem sees (z : Space D) : ∃ w ∈ discretePart D, w ⤳ z := by
  have h : hub ∈ discretePart D := Or.inl rfl
  cases z with
  | hub => exact ⟨_, h, specializes_rfl⟩
  | leaf l => exact ⟨_, Or.inr (mem_range_self _), specializes_rfl⟩
  | joint l => exact ⟨_, h, hub_joint _ _⟩
  | tip => exact ⟨_, h, hub_tip _⟩
  | core x => exact ⟨_, h, (hub_tip _).trans (tip_core _ _)⟩

theorem dense (D : Diagram K L) : Dense (discretePart D) := by
  intro z
  obtain ⟨w, hw, he⟩ := sees z
  exact closure_mono (singleton_subset_iff.mpr hw) (specializes_iff_mem_closure.mp he)

theorem leaf_blocks {l : L} {z : Space D} (h : blocks l z) : leaf l ⤳ z := by
  cases z with
  | hub | tip => exact h.elim
  | leaf m =>
    change m = l at h
    exact h ▸ specializes_rfl
  | joint m =>
    change m = l at h
    exact h ▸ leaf_joint D m
  | core x =>
    apply specializes_iff_forall_open.mpr
    intro U ho hz
    obtain ⟨G, hg, hs⟩ := open_iff.mp ho _ hz
    exact hs (leaf_mem.mpr (fun hl ↦ core_mem.mp hg l hl h))

private theorem reg_of_witness {U : Set (Space D)} (ho : IsOpen U)
    (h : ∀ z ∉ U, ∀ G, z ∈ basic z G → ∃ w ∈ basic z G, IsOpen {w} ∧ w ∉ U) :
    interior (closure U) = U := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure ho)
  intro z hz
  by_contra hn
  obtain ⟨G, hg, hs⟩ := nhds_basis (mem_interior_iff_mem_nhds.mp hz)
  obtain ⟨w, hw, hw', hwu⟩ := h z hn G hg
  obtain ⟨_, rfl, he⟩ := mem_closure_iff.mp (hs hw) _ hw' rfl
  exact hwu he

theorem wing_regular (D : Diagram K L) (G : Finset L) :
    interior (closure (wing D G)) = wing D G := by
  apply reg_of_witness (open_wing D G)
  intro z hz H hh
  change ¬∀ l ∈ G, ¬blocks l z at hz
  push Not at hz
  obtain ⟨l, hl, hb⟩ := hz
  exact ⟨leaf l, (leaf_blocks hb).mem_open (open_basic _ _) hh,
    open_leaf _ _, fun h ↦ leaf_mem.mp h hl⟩

private theorem fresh [Infinite L] {U : Set (Space D)} (h : U.Finite) (G : Finset L) :
    ∃ w ∈ wing D G, IsOpen {w} ∧ w ∉ U := by
  have f : Injective (leaf : L → Space D) := fun _ _ he ↦ Space.leaf.inj he
  obtain ⟨l, hl⟩ := (G.finite_toSet.union (h.preimage f.injOn)).exists_notMem
  exact ⟨leaf l, leaf_mem.mpr (fun hx ↦ hl (Or.inl hx)), open_leaf _ _,
    fun hx ↦ hl (Or.inr hx)⟩

private theorem small_regular [Infinite L] {U : Set (Space D)} (ho : IsOpen U)
    (h : U.Finite) (hf : ∀ l, hub ∈ U → leaf l ∈ U → joint l ∈ U) :
    interior (closure U) = U := by
  apply reg_of_witness ho
  intro z hz G hg
  cases z with
  | hub => exact ⟨hub, hg, open_hub _, hz⟩
  | leaf l => exact ⟨leaf l, hg, open_leaf _ _, hz⟩
  | tip | core _ => exact fresh h G
  | joint l =>
    by_cases he : hub ∈ U
    · exact ⟨leaf l, (leaf_joint _ _).mem_open (open_basic _ _) hg, open_leaf _ _,
        fun h ↦ hz (hf l he h)⟩
    exact ⟨hub, (hub_joint _ _).mem_open (open_basic _ _) hg, open_hub _, he⟩

theorem basic_regular [Infinite L] (z : Space D) (G : Finset L) :
    interior (closure (basic z G)) = basic z G := by
  cases z with
  | hub => exact small_regular (open_hub D) (finite_singleton _) (by simp [basic])
  | leaf l => exact small_regular (open_leaf D l) (finite_singleton _) (by simp [basic])
  | joint l =>
    refine small_regular (open_fork D l) (by simp [basic, fork]) ?_
    simp [basic, fork]
  | tip | core _ => exact wing_regular _ _

instance [Infinite L] : SemiregularSpace (Space D) where
  isTopologicalBasis := by
    apply (basis D).of_isOpen_of_subset
    · intro U hu
      exact (show interior (closure U) = U from hu) ▸ isOpen_interior
    rintro _ ⟨p, rfl⟩
    exact basic_regular _ _

theorem finite_trace (z : Space D) (G : Finset L) :
    (discretePart D ∩ basic z G).Finite ∨ (discretePart D \ basic z G).Finite := by
  rcases basic_cases z G with h | h
  · exact Or.inl (h.subset inter_subset_right)
  rw [h]
  refine Or.inr ((G.finite_toSet.image leaf).subset ?_)
  rintro _ ⟨rfl | ⟨l, rfl⟩, hx⟩
  · exact (hx (hub_mem _ _)).elim
  exact ⟨l, not_not.mp (mt leaf_mem.mpr hx), rfl⟩

end

/-! ## A finite cover by zero-dimensional subspaces

The isolated part, the joints, and the singleton tip are discrete separately.
The remaining core has a clopen basis.
-/

section

open Space

variable {K L : Type} [TopologicalSpace K] {D : Diagram K L}

private theorem core_zero [CompactSpace K] (D : Diagram K L) : ZeroDimensionalSpace K := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  refine ⟨fun V ↦ ⟨?_, ?_⟩⟩
  · intro hv
    obtain ⟨G, hg, hs⟩ := trace_basis D x hv
    exact ⟨_, ⟨clopen_trace D G, hg⟩, hs⟩
  rintro ⟨U, ⟨hu, hx⟩, hs⟩
  exact mem_of_superset (hu.isOpen.mem_nhds hx) hs

private theorem hub_leaves (D : Diagram K L) : DiscreteTopology (discretePart D) := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  refine ⟨{x.val}, open_singleton_iff.mpr x.property, ?_⟩
  ext y
  exact ⟨fun he ↦ Subtype.ext he, fun he ↦ congrArg Subtype.val (mem_singleton_iff.mp he)⟩

private theorem joints (D : Diagram K L) : DiscreteTopology (range (joint : L → Space D)) := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  rintro ⟨_, l, rfl⟩
  refine ⟨fork D l, open_fork _ _, ?_⟩
  ext ⟨_, m, rfl⟩
  simp only [mem_preimage, mem_singleton_iff, fork, mem_insert_iff, Space.joint.injEq,
    or_false, reduceCtorEq]
  exact ⟨fun h ↦ Subtype.ext (congrArg joint h), fun h ↦ Space.joint.inj (congrArg Subtype.val h)⟩

/-- The four zero-dimensional pieces. -/
def part (D : Diagram K L) : ℕ → Set (Space D)
  | 0 => discretePart D
  | 1 => range joint
  | 2 => {tip}
  | _ + 3 => range (inside D)

theorem countable_dimensional [CompactSpace K] (D : Diagram K L) :
    CountableDimensionalSpace (Space D) := by
  refine ⟨part D, eq_univ_of_forall ?_, ?_⟩
  · rintro (⟨⟩ | ⟨⟩ | l | l | x)
    · exact mem_iUnion.mpr ⟨0, Or.inl rfl⟩
    · exact mem_iUnion.mpr ⟨2, rfl⟩
    · exact mem_iUnion.mpr ⟨0, Or.inr (mem_range_self _)⟩
    · exact mem_iUnion.mpr ⟨1, mem_range_self _⟩
    exact mem_iUnion.mpr ⟨3, mem_range_self _⟩
  intro n
  match n with
  | 0 =>
    have := hub_leaves D
    exact inferInstanceAs (ZeroDimensionalSpace (discretePart D))
  | 1 =>
    have := joints D
    exact inferInstanceAs (ZeroDimensionalSpace (range (joint : L → Space D)))
  | 2 => exact inferInstanceAs (ZeroDimensionalSpace ({tip} : Set (Space D)))
  | _ + 3 =>
    exact (Homeomorph.zeroDimensionalSpace_iff (embedding D).toHomeomorph).mp (core_zero D)

end

/-! ## The compact-open group property for the space of clopen tests

A basic set contains only finitely many isolated points, or misses
only finitely many. A homeomorphism fixing those finitely many points
preserves the isolated trace of the basic set, and hence preserves
the whole set by regular openness.
-/

section

open Space

variable {K L : Type} [TopologicalSpace K] {D : Diagram K L}

private theorem preserve [Infinite L] (z : Space D) (G : Finset L)
    (f : Space D ≃ₜ Space D)
    (hf : ∀ x ∈ discretePart D ∩ basic z G, f x ∈ basic z G) :
    ∀ x ∈ basic z G, f x ∈ basic z G := by
  have h : f '' basic z G ⊆ closure (basic z G) := by
    rintro _ ⟨x, hx, rfl⟩
    refine mem_closure_iff.mpr ?_
    intro U hu hu'
    obtain ⟨y, ⟨hy, hy'⟩, he⟩ := (dense D).inter_open_nonempty _
      ((hu.preimage f.continuous).inter (open_basic z G)) ⟨x, hu', hx⟩
    exact ⟨f y, hy, hf y ⟨he, hy'⟩⟩
  have hs := interior_maximal h (f.isOpenMap _ (open_basic z G))
  rw [basic_regular] at hs
  exact fun _ hx ↦ hs (mem_image_of_mem _ hx)

private theorem stabilizer [Infinite L] (D : Diagram K L) :
    ∀ z : Space D, ∀ U : Set (Space D), IsOpen U → z ∈ U →
      ∃ B : Set (Space D), IsOpen B ∧ z ∈ B ∧ B ⊆ U ∧
      ∃ F : Set (Space D), F.Finite ∧ (∀ y ∈ F, IsOpen {y}) ∧
        ∀ f : Space D ≃ₜ Space D, (∀ y ∈ F, f y = y) → ∀ y ∈ B, f y ∈ B := by
  intro z U ho hz
  obtain ⟨G, hg, hs⟩ := open_iff.mp ho _ hz
  refine ⟨_, open_basic z G, hg, hs, ?_⟩
  rcases finite_trace z G with h | h
  · refine ⟨_, h, fun _ hx ↦ open_singleton_iff.mpr hx.1, fun f hf ↦ preserve z G f ?_⟩
    intro x hx
    exact (hf x hx).symm ▸ hx.2
  refine ⟨_, h, fun _ hx ↦ open_singleton_iff.mpr hx.1, fun f hf ↦ preserve z G f ?_⟩
  intro x hx
  have hi : f x ∈ discretePart D := open_singleton_iff.mp (by
    simpa only [image_singleton] using f.isOpenMap _ (open_singleton_iff.mpr hx.1))
  by_contra hn
  exact hn ((f.injective (hf (f x) ⟨hi, hn⟩)).symm ▸ hx.2)

theorem compact_open [Infinite L] (D : Diagram K L) : CompactOpenHomeoGroup (Space D) :=
  .of_isolated (stabilizer D)

/-- Compact-open convergence is precisely pointwise convergence on the
discrete set of isolated points. -/
theorem pointwise_iff [Infinite L] {ι : Type*} {l : Filter ι}
    {f : ι → Space D ≃ₜ Space D} {g : Space D ≃ₜ Space D} :
    let := compactOpenHomeoTopology (Space D)
    Tendsto f l (𝓝 g) ↔ ∀ x ∈ discretePart D, ∀ᶠ i in l, f i x = g x := by
  dsimp only [compactOpenHomeoTopology]
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  constructor
  · intro h x hx
    have ho : IsOpen {g x} := by simpa using g.isOpenMap _ (open_singleton_iff.mpr hx)
    exact (h {x} isCompact_singleton _ ho (by simp [MapsTo])).mono fun _ hi ↦ hi rfl
  intro h C hc U ho he
  have key (x : Space D) (hx : x ∈ C) :
      ∃ V : Set (Space D), IsOpen V ∧ x ∈ V ∧ ∀ᶠ i in l, MapsTo (f i) V U := by
    obtain ⟨V, hv, hxv, hs, F, hf, hi, hk⟩ :=
      stabilizer D x _ (ho.preimage g.continuous) (he hx)
    refine ⟨V, hv, hxv, ?_⟩
    have ht := (eventually_all_finite hf).mpr fun y hy ↦ h y (open_singleton_iff.mp (hi y hy))
    filter_upwards [ht] with i hi y hy
    have := hs (hk ((f i).trans g.symm) (fun z hz ↦ by simp [hi z hz]) y hy)
    simpa using this
  choose! V hv hxv hk using key
  obtain ⟨F, hf, hs⟩ := hc.elim_nhds_subcover V fun x hx ↦ (hv x hx).mem_nhds (hxv x hx)
  filter_upwards [(eventually_all_finset F).mpr fun x hx ↦ hk x (hf x hx)] with i hi x hx
  obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp (hs hx)
  exact hi y hy he

/-- Removing the isolated points still leaves nontrivial specializations. -/
theorem not_t1_nonisolated (D : Diagram K L) [Nonempty K] :
    ¬T1Space ↥((discretePart D)ᶜ) := by
  obtain ⟨x⟩ := ‹Nonempty K›
  intro h
  let a : ↥((discretePart D)ᶜ) := ⟨tip, by simp [discretePart]⟩
  let b : ↥((discretePart D)ᶜ) := ⟨core x, by simp [discretePart]⟩
  have he : a ⤳ b := IsEmbedding.subtypeVal.isInducing.specializes_iff.mp (tip_core D x)
  have : (tip : Space D) = core x := congrArg Subtype.val he.eq
  cases this

end

open Space Cardinals

variable {K L : Type} [TopologicalSpace K] {D : Diagram K L}

instance : CountablePiCharacter (Space D) where
  out z := by
    obtain ⟨w, hw, he⟩ := sees z
    refine ⟨{{w}}, ⟨?_, ?_⟩, countable_singleton _⟩
    · rintro _ rfl
      exact ⟨open_singleton_iff.mpr hw, singleton_nonempty _⟩
    exact fun U ho hz ↦ ⟨_, rfl, singleton_subset_iff.mpr (he.mem_open ho hz)⟩

instance : BaireSpace (Space D) where
  baire_property A _ hd := by
    refine (dense D).mono ?_
    intro z hz
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨_, rfl, h⟩ := (hd n).inter_open_nonempty _
      (open_singleton_iff.mpr hz) (singleton_nonempty _)
    exact h

theorem density_le (D : Diagram K L) (h : #L ≤ 𝔠) : density (Space D) ≤ 𝔠 := by
  refine (density_le_iff aleph0_le_continuum).mpr ⟨_, dense D, ?_⟩
  exact mk_insert_le.trans ((add_le_add (mk_range_le.trans h)
    (one_le_aleph0.trans aleph0_le_continuum)).trans_eq continuum_add_self)

theorem card_core (D : Diagram K L) : #K ≤ 2 ^ #L := by
  let j (x : K) := {l | x ∈ D.test l}
  have hi : Injective j := by
    intro x y he
    by_contra hn
    obtain ⟨l, hl, hl'⟩ := D.separates x y hn
    exact hl' (show l ∈ j y from he ▸ (show l ∈ j x from hl))
  rw [← mk_set]
  exact mk_le_of_injective hi

private def cover (D : Diagram K L) : K ⊕ L ⊕ L ⊕ Bool → Space D
  | .inl x => core x
  | .inr (.inl l) => leaf l
  | .inr (.inr (.inl l)) => joint l
  | .inr (.inr (.inr true)) => tip
  | .inr (.inr (.inr false)) => hub

private theorem onto (D : Diagram K L) : Surjective (cover D) := by
  rintro (⟨⟩ | ⟨⟩ | l | l | x)
  · exact ⟨.inr (.inr (.inr false)), rfl⟩
  · exact ⟨.inr (.inr (.inr true)), rfl⟩
  · exact ⟨.inr (.inl l), rfl⟩
  · exact ⟨.inr (.inr (.inl l)), rfl⟩
  exact ⟨.inl x, rfl⟩

theorem card_le (D : Diagram K L) (h : #L ≤ 𝔠) : #(Space D) ≤ 2 ^ 𝔠 := by
  have hc : 𝔠 ≤ 2 ^ 𝔠 := (cantor _).le
  have he := add_eq_self (aleph0_le_continuum.trans hc)
  have hl := h.trans hc
  have hk := (card_core D).trans (power_le_power_left two_ne_zero h)
  have hb : (2 : Cardinal.{0}) ≤ 2 ^ 𝔠 := by simpa using (nat_lt_continuum 2).le.trans hc
  refine (mk_le_of_surjective (onto D)).trans ?_
  simp only [mk_sum, lift_id, mk_bool]
  exact (add_le_add hk ((add_le_add hl ((add_le_add hl hb).trans_eq he)).trans_eq he)).trans_eq he

end TopologyByExample.CubeBeta
