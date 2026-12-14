/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.SmallClasses
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.GDelta.Basic

/-!
# A dispersion point with cofinite or dense open neighbourhoods

When every countable set in the base is closed and there are no isolated points,
each nonempty open set is uncountable. Thus the new point cannot be separated
from any old point by disjoint neighbourhoods. If the base is Hausdorff and has
at least two points, this property identifies the new point uniquely.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Spaces.Dispersion

/-- Properties forcing every nonempty open subset of the base to be uncountable. -/
class Base (X : Type) [TopologicalSpace X] : Prop where
  /-- Countable subsets are closed. -/
  closed : ∀ A : Set X, A.Countable → IsClosed A
  /-- No point is isolated. -/
  noIso : ¬HasIsolatedPoint X

/-- Add one point whose open neighbourhoods have nowhere dense complement if
`b = true` and finite complement otherwise. -/
inductive Y (X : Type) (b : Bool) where
  /-- The additional point. -/
  | tip
  /-- A point of the original space. -/
  | point : X → Y X b

/-- The new point. -/
def apex (X : Type) (b : Bool) : Y X b := .tip

/-- The inclusion of the original space. -/
def incl (b : Bool) {X : Type} : X → Y X b := Y.point

variable {X : Type} (b : Bool)

theorem incl_injective : Function.Injective (incl (X := X) b) :=
  fun _ _ h ↦ Y.point.inj h

theorem range_incl : range (incl b) = ({apex X b}ᶜ : Set (Y X b)) := by
  ext z
  cases z <;> simp [incl, apex]

instance [Nonempty X] : Nontrivial (Y X b) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨apex X b, incl b x, by simp [apex, incl]⟩

/-- Filter of traces required at the new point. -/
def along (X : Type) [TopologicalSpace X] (b : Bool) : Filter X :=
  if b then
    { sets := {s | IsNowhereDense sᶜ}
      univ_sets := by simp [isNowhereDense_empty]
      sets_of_superset := fun h hst ↦ IsNowhereDense.mono (compl_subset_compl.mpr hst) h
      inter_sets := fun h k ↦ by
        simp only [mem_ofPred_eq, compl_inter]
        exact IsNowhereDense.union h k }
  else cofinite

variable [TopologicalSpace X]

instance : TopologicalSpace (Y X b) where
  IsOpen U := IsOpen (incl b ⁻¹' U) ∧ (apex X b ∈ U → incl b ⁻¹' U ∈ along X b)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ univ_mem⟩
  isOpen_inter _ _ hU hV :=
    ⟨hU.1.inter hV.1, fun hx ↦ inter_mem (hU.2 hx.1) (hV.2 hx.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨U, hU, hx⟩
      exact mem_of_superset ((hS U hU).2 hx) (preimage_mono (subset_sUnion_of_mem hU))

/-- The old space embeds as an open subspace. -/
theorem embedding (X : Type) [TopologicalSpace X] (b : Bool) :
    IsOpenEmbedding (incl (X := X) b) := by
  refine .of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ h.1) (incl_injective b) ?_
  intro U hU
  refine ⟨(preimage_image_eq U (incl_injective b)).symm ▸ hU, ?_⟩
  simp [apex, incl]

private theorem tendsto_incl :
    Tendsto (incl false) cofinite (𝓝 (apex X false)) :=
  tendsto_nhds.mpr fun _ hU hx ↦ hU.2 hx

/-- Every subset containing the cofinite apex is compact. -/
theorem compact_of_apex {S : Set (Y X false)} (ha : apex X false ∈ S) : IsCompact S := by
  let A := incl false ⁻¹' S
  let f : A → Y X false := incl false ∘ Subtype.val
  have hf : Tendsto f cofinite (𝓝 (apex X false)) :=
    tendsto_incl.comp Subtype.val_injective.tendsto_cofinite
  have he : S = insert (apex X false) (range f) := by
    ext z
    constructor
    · intro hz
      cases z with
      | tip => exact .inl rfl
      | point x => exact .inr ⟨⟨x, hz⟩, rfl⟩
    · rintro (rfl | ⟨x, rfl⟩)
      · exact ha
      · exact x.property
  exact he.symm ▸ hf.isCompact_insert_range_of_cofinite

instance : CompactSpace (Y X false) where
  isCompact_univ := compact_of_apex (mem_univ _)

instance [Infinite X] : HasNontrivialConvergentSequence (Y X false) := by
  let e := Infinite.natEmbedding X
  refine ⟨incl false ∘ e, apex X false, (incl_injective false).comp e.injective, ?_⟩
  have he : Tendsto e atTop cofinite := Nat.cofinite_eq_atTop ▸ e.injective.tendsto_cofinite
  exact tendsto_incl.comp he

variable [Base X]

/-- A countable open set would give an open singleton by deleting all but one point. -/
theorem uncountable_open {U : Set X} (hU : IsOpen U) (hn : U.Nonempty) : ¬U.Countable := by
  intro hc
  obtain ⟨x, hx⟩ := hn
  have h := Base.closed (U \ {x}) (hc.mono sdiff_subset)
  have he : U \ (U \ {x}) = {x} := by grind
  exact Base.noIso (X := X) ⟨x, he ▸ hU.sdiff h⟩

private theorem empty_interior {A : Set X} (ha : A.Countable) : interior A = ∅ := by
  by_contra h
  exact uncountable_open isOpen_interior (ne_empty_iff_nonempty.mp h) (ha.mono interior_subset)

private theorem nowhere_dense {A : Set X} (ha : A.Countable) : IsNowhereDense A := by
  rw [IsNowhereDense, (Base.closed _ ha).closure_eq]
  exact empty_interior ha

instance : T1Space (Y X b) where
  t1 z := by
    have hf := (finite_singleton z).preimage (incl_injective b).injOn
    refine isOpen_compl_iff.mp ⟨(Base.closed _ hf.countable).isOpen_compl, fun _ ↦ ?_⟩
    cases b
    · exact hf.compl_mem_cofinite
    · change IsNowhereDense ((incl true ⁻¹' {z})ᶜ)ᶜ
      rw [compl_compl]
      exact nowhere_dense hf.countable

/-- Removing an old point leaves a compact set that is not closed. -/
theorem not_kc_false [Nonempty X] : ¬KCSpace (Y X false) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  intro h
  have hk : IsCompact ({incl false x}ᶜ : Set (Y X false)) :=
    compact_of_apex (by simp [apex, incl])
  have ho := isClosed_compl_iff.mp (h.isClosed_of_isCompact _ hk)
  have hpre := (embedding X false).continuous.isOpen_preimage _ ho
  have he : incl false ⁻¹' {incl false x} = {x} := by
    ext
    simp [(incl_injective false).eq_iff]
  rw [he] at hpre
  exact Base.noIso (X := X) ⟨x, hpre⟩

theorem not_anticompact_false [Nonempty X] : ¬AnticompactSpace (Y X false) :=
  fun h ↦ not_kc_false (X := X) ⟨fun S hs ↦ (h.finite_of_isCompact S hs).isClosed⟩

omit [Base X] in
/-- An old closed set of empty interior misses an open neighbourhood of the new point. -/
theorem closed_image (A : Set X) (hc : IsClosed A) (hi : interior A = ∅) :
    IsClosed (incl true '' A) := by
  refine isOpen_compl_iff.mp ⟨?_, fun _ ↦ ?_⟩
  · rw [preimage_compl, preimage_image_eq _ (incl_injective true)]
    exact hc.isOpen_compl
  · change IsNowhereDense (incl true ⁻¹' (incl true '' A)ᶜ)ᶜ
    rw [preimage_compl, compl_compl, preimage_image_eq _ (incl_injective true),
      IsNowhereDense, hc.closure_eq, hi]

theorem closed_countable (A : Set (Y X true)) (ha : A.Countable) : IsClosed A := by
  have hc := ha.preimage (incl_injective true)
  refine isOpen_compl_iff.mp ⟨(Base.closed _ hc).isOpen_compl, fun _ ↦ ?_⟩
  change IsNowhereDense (incl true ⁻¹' Aᶜ)ᶜ
  rw [preimage_compl, compl_compl]
  exact nowhere_dense hc

/-- The new point and every old point have no disjoint neighbourhoods. -/
theorem meet (x : X) : ¬Disjoint (𝓝 (apex X b)) (𝓝 (incl b x)) := by
  intro hd
  obtain ⟨U, hU, V, hV, h⟩ := Filter.disjoint_iff.mp hd
  obtain ⟨A, hA, hoA, ha⟩ := mem_nhds_iff.mp hU
  obtain ⟨B, hB, hoB, hx⟩ := mem_nhds_iff.mp hV
  have hc : IsNowhereDense (incl b ⁻¹' A)ᶜ := by
    have hh := hoA.2 ha
    cases b
    · exact nowhere_dense (mem_cofinite.mp hh).countable
    · exact hh
  have hs : incl b ⁻¹' B ⊆ (incl b ⁻¹' A)ᶜ :=
    fun _ hz hw ↦ Set.disjoint_left.mp h (hA hw) (hB hz)
  have hx' := interior_maximal (hs.trans subset_closure) hoB.1 (show x ∈ incl b ⁻¹' B from hx)
  rw [show interior (closure (incl b ⁻¹' A)ᶜ) = ∅ from hc] at hx'
  exact hx'

instance : SequentiallyDiscreteSpace (Y X true) where
  eventually_eq_of_tendsto u x hu := by
    have h := closed_countable (range u \ {x}) ((countable_range u).mono sdiff_subset)
    filter_upwards [hu (h.isOpen_compl.mem_nhds (by simp))] with n hn
    exact by_contra fun hne ↦ hn ⟨mem_range_self n, hne⟩

/-- A sequence with an old limit must be eventually constant. -/
private theorem unique_old {u : ℕ → Y X false} {x : X} {z : Y X false}
    (hx : Tendsto u atTop (𝓝 (incl false x))) (hz : Tendsto u atTop (𝓝 z)) :
    incl false x = z := by
  by_contra hne
  let A := incl false ⁻¹' (range u \ {incl false x})
  have hc : A.Countable := ((countable_range u).mono
    (show range u \ {incl false x} ⊆ range u from sdiff_subset)).preimage (incl_injective false)
  have ho := (embedding X false).isOpenMap _ (Base.closed _ hc).isOpen_compl
  have h1 : ∀ᶠ n in atTop, u n ∈ incl false '' Aᶜ :=
    hx (ho.mem_nhds ⟨x, by simp [A], rfl⟩)
  have h2 : ∀ᶠ n in atTop, u n ≠ incl false x :=
    hz (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne))
  obtain ⟨n, ⟨y, hy, he⟩, hn⟩ := (h1.and h2).exists
  exact hy (show incl false y ∈ range u \ {incl false x} by
    rw [he]
    exact ⟨mem_range_self n, hn⟩)

theorem unique_false : UniqueSequentialLimitsSpace (Y X false) where
  eq_of_tendsto := by
    intro u z w hz hw
    cases z with
    | point x => exact unique_old hz hw
    | tip =>
      cases w with
      | point y => exact (unique_old hw hz).symm
      | tip => rfl

theorem meet_all (z : Y X b) : ¬Disjoint (𝓝 (apex X b)) (𝓝 z) := by
  cases z with
  | tip => exact Filter.not_disjoint_self_iff.mpr nhds_neBot
  | point x => exact meet b x

instance : PreconnectedSpace (Y X b) where
  isPreconnected_univ := by
    intro U V hU hV hu
    rintro ⟨x, -, hx⟩ ⟨y, -, hy⟩
    suffices ¬Disjoint U V by
      obtain ⟨z, hz, hz'⟩ := Set.not_disjoint_iff.mp this
      exact ⟨z, mem_univ z, hz, hz'⟩
    intro hd
    rcases hu (mem_univ (apex X b)) with ha | ha
    · exact meet_all b y (disjoint_of_disjoint_of_mem hd (hU.mem_nhds ha) (hV.mem_nhds hy))
    · exact meet_all b x (disjoint_of_disjoint_of_mem hd.symm (hV.mem_nhds ha) (hU.mem_nhds hx))

instance [TotallyDisconnectedSpace X] : HasDispersionPoint (Y X b) where
  exists_point := by
    refine ⟨apex X b, ?_⟩
    rw [← range_incl, ← image_univ]
    exact (embedding X b).isEmbedding.isTotallyDisconnected_image.mpr
      TotallyDisconnectedSpace.isTotallyDisconnected_univ

variable [T2Space X]

omit [Base X] in
private theorem disjoint_old {x y : X} (hne : x ≠ y) :
    Disjoint (𝓝 (incl b x)) (𝓝 (incl b y)) := by
  rw [← (embedding X b).map_nhds_eq, ← (embedding X b).map_nhds_eq,
    Filter.disjoint_map (incl_injective b)]
  exact disjoint_nhds_nhds.mpr hne

/-- A continuous self-map moving the new point can only take two values.
Its connected image is therefore a singleton. -/
instance : FixedPointProperty (Y X b) where
  out f hf := by
    cases he : f (apex X b) with
    | tip => exact ⟨apex X b, he⟩
    | point x =>
      have hs : range f ⊆ {apex X b, incl b x} := by
        rintro _ ⟨z, rfl⟩
        cases hz : f z with
        | tip => exact .inl rfl
        | point y =>
          right
          by_cases hxy : x = y
          · subst y
            rfl
          have hd : Disjoint (𝓝 (f (apex X b))) (𝓝 (f z)) := by
            rw [he, hz]
            exact disjoint_old b hxy
          exact (meet_all b z ((hf.tendsto _).disjoint hd (hf.tendsto _))).elim
      have hfin := ((finite_singleton (incl b x)).insert (apex X b)).subset hs
      have hsub : (range f).Subsingleton :=
        not_nontrivial_iff.mp fun hn ↦ (isPreconnected_range hf).infinite_of_nontrivial hn hfin
      exact ⟨incl b x, hsub (mem_range_self _) ⟨_, he⟩⟩

variable [Nontrivial X]

/-- The apex is the unique point inseparable by disjoint neighbourhoods from every point. -/
theorem fix_apex (e : Y X b ≃ₜ Y X b) : e (apex X b) = apex X b := by
  have hm (z : Y X b) : ¬Disjoint (𝓝 (e (apex X b))) (𝓝 z) := by
    obtain ⟨w, rfl⟩ := e.surjective z
    rw [← e.map_nhds_eq, ← e.map_nhds_eq, Filter.disjoint_map e.injective]
    exact meet_all b w
  cases he : e (apex X b) with
  | tip => rfl
  | point x =>
    obtain ⟨y, hy⟩ := exists_ne x
    apply False.elim (hm (incl b y) ?_)
    rw [he]
    exact disjoint_old b hy.symm

instance [RigidSpace X] : RigidSpace (Y X b) where
  out e := by
    let S := range (incl (X := X) b)
    have hS (z : Y X b) : z ∈ S ↔ e z ∈ S := by
      simp only [S, range_incl, mem_compl_iff, mem_singleton_iff]
      exact not_congr ((e.injective.eq_iff (a := z) (b := apex X b)).symm.trans
        (by rw [fix_apex b e]))
    let f : S ≃ₜ S := e.subtype hS
    let g : X ≃ₜ S := (embedding X b).isEmbedding.toHomeomorph
    have h : f = Homeomorph.refl S := by
      have hg := RigidSpace.out ((g.trans f).trans g.symm)
      ext w
      obtain ⟨x, rfl⟩ := g.surjective w
      have hh : g.symm (f (g x)) = x := DFunLike.congr_fun hg x
      exact congrArg Subtype.val (g.symm_apply_eq.mp hh)
    ext z
    cases z with
    | tip => exact fix_apex b e
    | point x => exact congrArg Subtype.val (DFunLike.congr_fun h (g x))

end TopologyByExample.Spaces.Dispersion
