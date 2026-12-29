/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MadMarkerTests
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.Networks
public import Mathlib.Topology.Spectral.Prespectral

/-!
# Compact open sets and networks for the two marker spaces

An open set covering all rows of a given set automatically covers almost
all its natural-number points, provided each omitted row accounts for
only finitely many of these points. This gives compactness and a compact
open basis for each space.

In the flat version a countable network for the rows and markers comes
from an injection into the real line. In the layered version there is
a discrete subspace for each level of markers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MadMarkers

open Arrangement Space MadSequentialNoetherian

variable {a : Arrangement}

/-- Covering the rows and almost all markers leaves only finitely many points. -/
private theorem finite_remainder {K U : Set (Space a)} (hu : IsOpen U) (hb : hub ∈ U)
    (hm : (marks K \ marks U).Finite) (hr : rows K ⊆ rows U)
    (hc : ∀ A ∉ rows K, (cells K ∩ A.val).Finite) : (K \ U).Finite := by
  have hf : (cells K \ cells U).Finite := by
    by_contra hi
    obtain ⟨A, ha, h⟩ := mad_max hi
    let B : mad := ⟨A, ha⟩
    apply h
    by_cases he : B ∈ rows K
    · exact (hu.2.1 B (hr he)).1.subset fun _ hn ↦ ⟨hn.2, hn.1.2⟩
    exact (hc B he).subset fun _ hn ↦ ⟨hn.1.1, hn.2⟩
  refine ((hf.image cell).union (hm.image mark)).subset ?_
  rintro (x | n | A | p) h
  · exact (h.2 hb).elim
  · exact Or.inl ⟨n, h, rfl⟩
  · exact (h.2 (hr h.1)).elim
  exact Or.inr ⟨p, h, rfl⟩

/-- A single point that accounts for almost all markers and rows
reduces compactness to the condition on omitted rows. -/
private theorem compact_of_rows {K : Set (Space a)} {x : Space a} (hx : x ∈ K)
    (hm : ∀ U : Set (Space a), IsOpen U → x ∈ U →
      (marks K \ marks U).Finite ∧ (rows K \ rows U).Finite)
    (hc : ∀ A ∉ rows K, (cells K ∩ A.val).Finite) : IsCompact K := by
  classical
  refine isCompact_of_finite_subcover fun U ho hs ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs hx)
  obtain ⟨hm', hf⟩ := hm _ (ho i) hi
  have hh : row '' (rows K \ rows (U i)) ⊆ K := image_subset_iff.mpr fun _ h ↦ h.1
  obtain ⟨F, hF⟩ := (hf.image row).isCompact.elim_finite_subcover U ho (hh.trans hs)
  let V := ⋃ j ∈ insert i F, U j
  have hv : IsOpen V := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ho j
  have hi' : U i ⊆ V := subset_iUnion₂ (s := fun j _ ↦ U j) i (Finset.mem_insert_self _ _)
  have hr : rows K ⊆ rows V := by
    intro A ha
    by_cases he : A ∈ rows (U i)
    · exact hi' he
    obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hF ⟨A, ⟨ha, he⟩, rfl⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hj'⟩
  have hrem := finite_remainder hv (hi' ((ho i).1 x hi))
    (hm'.subset fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (hi' h')⟩) hr hc
  obtain ⟨G, hG⟩ := hrem.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hs)
  refine ⟨insert i F ∪ G, fun y hy ↦ ?_⟩
  by_cases he : y ∈ V
  · obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp he
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_union.mpr (Or.inl hj), hj'⟩
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hG ⟨hy, he⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_union.mpr (Or.inr hj), hj'⟩

private theorem finite_outside_marker {K U : Set (Space a)} {p : Marker}
    (hk : marks K ⊆ above a p) (ho : IsOpen U) (hp : mark p ∈ U) :
    (marks K \ marks U).Finite ∧ (rows K \ rows U).Finite := by
  obtain ⟨hr, hf, hl⟩ := ho.2.2 p hp
  refine ⟨?_, hr.subset fun _ ha ↦ ha.2⟩
  cases a with
  | flat => exact (hf rfl).subset fun _ h ↦ h.2
  | layered => exact finite_empty.subset fun _ h ↦ h.2 (hl rfl (hk h.1))

instance : CompactSpace (Space a) where
  isCompact_univ := by
    apply compact_of_rows (mem_univ (mark .root))
    · exact fun _ hu hx ↦ finite_outside_marker (fun p _ ↦ above_root a p) hu hx
    exact fun _ ha ↦ (ha trivial).elim

/-- Restrict the markers in the layered version to the chosen point and higher levels. -/
def truncate (a : Arrangement) (p : Marker) : Set (Space a) :=
  {x | match x with
    | mark q => q ∈ above a p
    | _ => True}

theorem isOpen_truncate (a : Arrangement) (p : Marker) : IsOpen (truncate a p) := by
  have hf : a = flat → (marks (truncate a p))ᶜ.Finite :=
    fun ha ↦ finite_empty.subset fun _ h ↦ h (Or.inr (Or.inl ha))
  refine ⟨fun _ _ ↦ trivial, fun _ _ ↦ ⟨?_, hf⟩,
    fun q hq ↦ ⟨?_, hf, fun _ _ h ↦ above_trans hq h⟩⟩
  · exact finite_empty.subset fun _ hn ↦ hn.2 trivial
  exact finite_empty.subset fun _ h ↦ h trivial

/-- Shrink a neighbourhood of a marker without removing any rows. -/
private theorem refine_marker {U : Set (Space a)} (ho : IsOpen U)
    {p : Marker} (hp : mark p ∈ U) :
    ∃ K : Set (Space a), IsOpen K ∧ IsCompact K ∧ K ⊆ U ∧ mark p ∈ K ∧ rows U ⊆ rows K := by
  let V : Set (Space a) := ⋂ A ∈ (rows U)ᶜ, omitRow A ∅
  have hv : IsOpen V := (ho.2.2 p hp).1.isOpen_biInter fun A _ ↦ isOpen_omitRow A finite_empty
  let K := (U ∩ truncate a p) ∩ V
  have hk : mark p ∈ K :=
    ⟨⟨hp, mem_above _ _⟩, mem_iInter₂.mpr fun _ _ ↦ trivial⟩
  have hr : rows U ⊆ rows K := by
    intro A ha
    exact ⟨⟨ha, trivial⟩, mem_iInter₂.mpr fun _ hb he ↦ hb (he ▸ ha)⟩
  refine ⟨K, (ho.inter (isOpen_truncate a p)).inter hv, compact_of_rows hk ?_ ?_,
    fun _ hx ↦ hx.1.1, hk, hr⟩
  · exact fun _ hw hx ↦ finite_outside_marker (fun _ h ↦ h.1.2) hw hx
  intro A ha
  refine finite_empty.subset fun n hn ↦ ?_
  have h : cell n ∈ omitRow (a := a) A ∅ :=
    mem_iInter₂.mp hn.1.2 A (fun h ↦ ha (hr h))
  exact h (Or.inl hn.2)

/-- The private sequence about a row in the layered version, including the hub. -/
def branch (A : mad) : Set (Space layered) :=
  {x | match x with
    | hub => True
    | cell n => n ∈ A.val
    | row B => B = A
    | mark _ => False}

theorem isOpen_branch (A : mad) : IsOpen (branch A) := by
  refine ⟨fun _ _ ↦ trivial, fun B hb ↦ ⟨?_, fun he ↦ by cases he⟩,
    fun _ h ↦ False.elim h⟩
  obtain rfl : B = A := hb
  exact finite_empty.subset fun _ h ↦ h.2 h.1

theorem isCompact_branch {U : Set (Space layered)} (A : mad) (ha : row A ∈ U) :
    IsCompact (U ∩ branch A) := by
  refine compact_of_rows (x := row A) ⟨ha, rfl⟩ (fun _ _ _ ↦
    ⟨finite_empty.subset fun _ h ↦ False.elim h.1.2, (finite_singleton A).subset
      fun _ h ↦ h.1.2⟩) ?_
  intro B hb
  have h : A ≠ B := by
    rintro rfl
    exact hb ⟨ha, rfl⟩
  exact (finite_inter h).subset fun _ hn ↦ ⟨hn.1.2, hn.2⟩

theorem isOpen_cell (n : ℕ) : IsOpen ({hub, cell n} : Set (Space a)) := by
  refine ⟨fun _ _ ↦ Or.inl rfl, ?_, ?_⟩
  · rintro _ (h | h) <;> cases h
  rintro _ (h | h) <;> cases h

instance : PrespectralSpace (Space a) where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx ho ↦ ?_
    cases x with
    | hub => exact ⟨_, ⟨isOpen_hub, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hx⟩
    | cell n =>
      exact ⟨_, ⟨isOpen_cell n, (finite_singleton _).insert _ |>.isCompact⟩, Or.inr rfl,
        insert_subset (ho.1 _ hx) (singleton_subset_iff.mpr hx)⟩
    | row A =>
      cases a with
      | flat =>
        obtain ⟨p, hp⟩ := ((ho.2.1 A hx).2 rfl).exists_notMem
        obtain ⟨K, hk, hc, hs, _, hr⟩ := refine_marker ho (p := p) (not_not.mp hp)
        exact ⟨K, ⟨hk, hc⟩, hr hx, hs⟩
      | layered =>
        exact ⟨_, ⟨ho.inter (isOpen_branch A), isCompact_branch A hx⟩, ⟨hx, rfl⟩,
          inter_subset_left⟩
    | mark p =>
      obtain ⟨K, hk, hc, hs, hm, _⟩ := refine_marker ho hx
      exact ⟨K, ⟨hk, hc⟩, hm, hs⟩

/-- The real line provides a countable family refining any cofinite trace. -/
private theorem trace_network {Y : Type} (hy : #Y ≤ 𝔠) (i : Y → Space flat) :
    ∃ B : Set (Set (Space flat)), B.Countable ∧ ∀ y, ∀ U : Set (Space flat),
      (i ⁻¹' U)ᶜ.Finite → i y ∈ U → ∃ V ∈ B, i y ∈ V ∧ V ⊆ U := by
  obtain ⟨f⟩ : Nonempty (Y ↪ ℝ) := show #Y ≤ #ℝ from hy.trans_eq mk_real.symm
  let g (W : Set ℝ) := i '' (f ⁻¹' W)
  refine ⟨_, (countable_countableBasis ℝ).image g, fun y U hf hy ↦ ?_⟩
  have he : f y ∈ (f '' (i ⁻¹' U)ᶜ)ᶜ := by
    rintro ⟨z, hz, h⟩
    exact hz (f.injective h ▸ hy)
  obtain ⟨V, hv, ha, hs⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open he
    (hf.image f).isClosed.isOpen_compl
  refine ⟨g V, mem_image_of_mem _ hv, ⟨y, ha, rfl⟩, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  exact by_contra fun h ↦ hs hz ⟨z, h, rfl⟩

/-- In the flat space every nonempty row or marker trace is cofinite. -/
theorem countableNetwork : CountableNetwork (Space flat) := by
  obtain ⟨R, hc, hr⟩ := trace_network mk_rows row
  obtain ⟨M, hd, hm⟩ := trace_network mk_marker mark
  let D (n : ℕ) : Set (Space flat) := {cell n}
  refine ⟨_, ((countable_range D).union (hc.union hd)).insert {hub}, ?_⟩
  intro x U ho hx
  cases x with
  | hub => exact ⟨_, Or.inl rfl, rfl, singleton_subset_iff.mpr hx⟩
  | cell n =>
    exact ⟨D n, Or.inr (Or.inl (mem_range_self _)), rfl, singleton_subset_iff.mpr hx⟩
  | mark p =>
    obtain ⟨W, hw, h⟩ := hm p U ((ho.2.2 p hx).2.1 rfl) hx
    exact ⟨W, Or.inr (Or.inr (Or.inr hw)), h⟩
  | row A =>
    obtain ⟨p, hp⟩ := ((ho.2.1 A hx).2 rfl).exists_notMem
    obtain ⟨W, hw, h⟩ := hr A U (ho.2.2 p (not_not.mp hp)).1 hx
    exact ⟨W, Or.inr (Or.inr (Or.inl hw)), h⟩

instance : T0Space (Space layered) := by
  refine (t0Space_iff_inseparable _).mpr fun x y he ↦ ?_
  by_cases hx : x = hub
  · subst x
    exact (show y = hub from he.specializes'.mem_open isOpen_hub rfl).symm
  by_cases hy : y = hub
  · subst y
    exact he.specializes.mem_open isOpen_hub rfl
  by_cases hp : x ∈ range mark
  · by_cases hq : y ∈ range mark
    · obtain ⟨p, rfl⟩ := hp
      obtain ⟨q, rfl⟩ := hq
      have h₁ : q ∈ above layered p :=
        he.specializes'.mem_open (isOpen_truncate layered p) (mem_above _ _)
      have h₂ : p ∈ above layered q :=
        he.specializes.mem_open (isOpen_truncate layered q) (mem_above _ _)
      rcases h₁ with rfl | h | h
      · rfl
      · cases h
      rcases h₂ with rfl | h' | h'
      · rfl
      · cases h'
      exact (h.not_ge h'.le).elim
    exact he.specializes'.mem_closed (isClosed_point hy fun _ ↦ hq) rfl
  exact (show y = x from he.specializes.mem_closed (isClosed_point hx fun _ ↦ hp) rfl).symm

/-- Each level of markers in the layered space is discrete. -/
private theorem discrete_level (k : ℕ) :
    IsDiscrete ((mark : Marker → Space layered) '' (Marker.level ⁻¹' {k})) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨p, hp, rfl⟩
  refine ⟨_, isOpen_truncate layered p, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_above _ _, mem_image_of_mem _ hp⟩)⟩
  rintro _ ⟨h, q, hq, rfl⟩
  rcases (show q ∈ above layered p from h) with rfl | he | he
  · exact rfl
  · cases he
  exact (he.ne ((show p.level = k from hp).trans (Eq.symm hq))).elim

/-- The other three layers consist of the hub, the cells and the rows. -/
theorem sigmaDiscrete : SigmaDiscreteSpace (Space layered) := by
  let D : ℕ → Set (Space layered)
    | 0 => {hub}
    | 1 => range cell
    | 2 => range row
    | k + 3 => mark '' (Marker.level ⁻¹' {k})
  refine ⟨D, eq_univ_of_forall ?_, ?_⟩
  · rintro (_ | n | A | p)
    · exact mem_iUnion.mpr ⟨0, rfl⟩
    · exact mem_iUnion.mpr ⟨1, mem_range_self n⟩
    · exact mem_iUnion.mpr ⟨2, mem_range_self A⟩
    exact mem_iUnion.mpr ⟨p.level + 3, p, rfl, rfl⟩
  rintro (_ | _ | _ | k)
  · exact subsingleton_singleton.isDiscrete
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨n, rfl⟩
    refine ⟨_, isOpen_cell n, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨Or.inr rfl, mem_range_self n⟩)⟩
    rintro _ ⟨h, m, rfl⟩
    exact h.resolve_left fun he ↦ by cases he
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨A, rfl⟩
    refine ⟨_, isOpen_branch A, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨rfl, mem_range_self _⟩)⟩
    rintro _ ⟨h, B, rfl⟩
    exact congrArg row (show B = A from h)
  exact discrete_level k

/-- The space with the cofinite topology on the combined set of rows and markers. -/
abbrev FlatSpace := Space flat

/-- The space with the markers arranged in discrete levels. -/
abbrev LayeredSpace := Space layered

end TopologyByExample.MadMarkers
