/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.ConsolidatedPart01
public import TopologyByExample.Theorems.Sapirovskii.Basic
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower

/-!
# Small π-bases and density

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology TopologicalSpace Cardinal Set Filter

namespace TopologyByExample

open Cardinals Sapirovskii

/-- A countable family refining every nonempty open set from inside. -/
class CountablePiWeight (X : Type*) [TopologicalSpace X] : Prop where
  /-- Choose a countable π-base. -/
  out : ∃ B : Set (Set X), IsPiBase B ∧ B.Countable

/-- Each point has a countable family refining its neighbourhoods from inside. -/
class CountablePiCharacter (X : Type*) [TopologicalSpace X] : Prop where
  /-- Choose a countable local π-base at each point. -/
  out : ∀ x : X, ∃ B : Set (Set X), IsLocalPiBase x B ∧ B.Countable

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CountablePiWeight

/-- Comparison with the cardinal invariant. -/
theorem iff : CountablePiWeight X ↔ piWeight X ≤ ℵ₀ := by
  rw [piWeight_le_iff le_rfl]
  simp only [le_aleph0_iff_set_countable]
  exact ⟨fun h ↦ h.out, fun h ↦ ⟨h⟩⟩

/-- An open continuous surjection carries a π-base to a π-base. -/
theorem map [h : CountablePiWeight X] {f : X → Y}
    (ho : IsOpenMap f) (hc : Continuous f) (hs : Function.Surjective f) :
    CountablePiWeight Y := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out
  refine ⟨_, ⟨?_, ?_⟩, hn.image (Set.image f)⟩
  · rintro _ ⟨b, hbb, rfl⟩
    exact ⟨ho _ (hb b hbb).1, (hb b hbb).2.image f⟩
  · rintro u hu ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨b, hbb, hsub⟩ := hr _ (hu.preimage hc) ⟨x, hy⟩
    exact ⟨_, mem_image_of_mem _ hbb, image_subset_iff.mpr hsub⟩

/-- Countable π-weight is a topological invariant. -/
theorem congr (e : X ≃ₜ Y) : CountablePiWeight X ↔ CountablePiWeight Y :=
  ⟨fun _ ↦ map e.isOpenMap e.continuous e.surjective,
    fun _ ↦ map e.symm.isOpenMap e.symm.continuous e.symm.surjective⟩

/-- A countable basis suffices. -/
theorem of_second [SecondCountableTopology X] : CountablePiWeight X :=
  iff.mpr ((piWeight_le_weight X).trans_eq (weight_eq_aleph0_iff.mpr inferInstance))

/-- A countable π-base yields a countable dense set. -/
theorem separable [h : CountablePiWeight X] : SeparableSpace X :=
  density_eq_aleph0_iff.mp ((density_le_piWeight X).trans (iff.mp h) |>.antisymm
    (aleph0_le_density X))

/-- The same family works at every point. -/
theorem character [h : CountablePiWeight X] : CountablePiCharacter X := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out
  exact ⟨fun x ↦ ⟨B, ⟨ho, fun u hu hx ↦ hr u hu ⟨x, hx⟩⟩, hc⟩⟩

/-- A countable set of isolated points meeting every nonempty open set suffices. -/
theorem of_isolated {D : Set X} (hd : D.Countable)
    (h : ∀ u : Set X, IsOpen u → u.Nonempty → ∃ x ∈ D, x ∈ u ∧ IsOpen {x}) :
    CountablePiWeight X := by
  refine ⟨_, ⟨?_, ?_⟩, (hd.mono (inter_subset_left (t := {x : X | IsOpen {x}}))).image
    (fun x ↦ ({x} : Set X))⟩
  · rintro _ ⟨x, ⟨_, hx⟩, rfl⟩
    exact ⟨hx, singleton_nonempty x⟩
  · intro u hu hn
    obtain ⟨x, hx, hxu, ho⟩ := h u hu hn
    exact ⟨_, mem_image_of_mem _ ⟨hx, ho⟩, singleton_subset_iff.mpr hxu⟩

/-- In a scattered space every nonempty open set contains an isolated point. -/
theorem of_scattered [ScatteredSpace X] [h : SeparableSpace X] : CountablePiWeight X := by
  obtain ⟨D, hd, hD⟩ := h.exists_countable_dense
  refine of_isolated hd fun u hu hn ↦ ?_
  obtain ⟨x, hx, v, hv, hs⟩ := ScatteredSpace.exists_isolated hn
  have ho : IsOpen ({x} : Set X) := isOpen_iff_mem_nhds.mpr (by
    rintro _ rfl
    exact mem_of_superset (inter_mem hv (hu.mem_nhds hx)) hs)
  obtain ⟨y, rfl, hxd⟩ := hD.inter_open_nonempty _ ho (singleton_nonempty x)
  exact ⟨y, hxd, hx, ho⟩

end CountablePiWeight

namespace CountablePiCharacter

/-- Push local π-bases through homeomorphisms. -/
theorem map (e : X ≃ₜ Y) [h : CountablePiCharacter X] : CountablePiCharacter Y := by
  constructor
  intro y
  obtain ⟨x, rfl⟩ := e.surjective y
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out x
  refine ⟨_, ⟨?_, ?_⟩, hn.image (Set.image e)⟩
  · rintro _ ⟨b, hbb, rfl⟩
    exact ⟨e.isOpenMap _ (hb b hbb).1, (hb b hbb).2.image e⟩
  · intro u hu hy
    obtain ⟨b, hbb, hsub⟩ := hr _ (hu.preimage e.continuous) hy
    exact ⟨_, mem_image_of_mem _ hbb, image_subset_iff.mpr hsub⟩

/-- Homeomorphism invariance. -/
theorem congr (e : X ≃ₜ Y) : CountablePiCharacter X ↔ CountablePiCharacter Y :=
  ⟨fun _ ↦ map e, fun _ ↦ map e.symm⟩

/-- A countable local basis suffices. -/
theorem of_first [FirstCountableTopology X] : CountablePiCharacter X := by
  constructor
  intro x
  obtain ⟨B, ho, hb, hc⟩ := exists_nhds_basis_mk_eq_localCharacter x
  exact ⟨B, ⟨fun b h ↦ ⟨(ho b h).1, x, (ho b h).2⟩, hb⟩,
    le_aleph0_iff_set_countable.mp (hc.le.trans ((localCharacter_le_character x).trans_eq
      (character_eq_aleph0_iff.mpr inferInstance)))⟩

end CountablePiCharacter

namespace CountablePiWeight

/-- Products of two countable π-bases give a countable π-base. -/
theorem prod (h : CountablePiWeight X) (k : CountablePiWeight Y) :
    CountablePiWeight (X × Y) := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out
  obtain ⟨C, ⟨hc, hs⟩, hm⟩ := k.out
  refine ⟨_, ⟨?_, ?_⟩, (hn.prod hm).image (fun p ↦ p.1 ×ˢ p.2)⟩
  · rintro _ ⟨⟨b, c⟩, ⟨hbb, hcc⟩, rfl⟩
    exact ⟨(hb b hbb).1.prod (hc c hcc).1, (hb b hbb).2.prod (hc c hcc).2⟩
  · rintro u hu ⟨⟨x, y⟩, hy⟩
    obtain ⟨v, w, hv, hw, hxv, hyw, hsub⟩ := isOpen_prod_iff.mp hu x y hy
    obtain ⟨b, hbb, hbs⟩ := hr _ hv ⟨x, hxv⟩
    obtain ⟨c, hcc, hcs⟩ := hs _ hw ⟨y, hyw⟩
    exact ⟨_, mem_image_of_mem _ (show (b, c) ∈ B ×ˢ C from ⟨hbb, hcc⟩),
      (prod_mono hbs hcs).trans hsub⟩

/-- Allow one additional point outside an open copy. -/
theorem extend [h : CountablePiWeight X] {f : X → Y} (hf : IsOpenEmbedding f)
    (y : Y) (hy : ∀ z, z = y ∨ z ∈ range f) : CountablePiWeight Y := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out
  let C := {s : Set Y | s = {y} ∧ IsOpen s}
  have hc : C.Countable := (countable_singleton {y}).mono fun _ h ↦ h.1
  refine ⟨_, ⟨?_, ?_⟩, (hn.image (Set.image f)).union hc⟩
  · rintro _ (⟨b, hbb, rfl⟩ | ⟨rfl, ho⟩)
    · exact ⟨hf.isOpenMap _ (hb b hbb).1, (hb b hbb).2.image f⟩
    · exact ⟨ho, singleton_nonempty _⟩
  · intro u hu hn
    by_cases hh : (f ⁻¹' u).Nonempty
    · obtain ⟨b, hbb, hbu⟩ := hr _ (hu.preimage hf.continuous) hh
      exact ⟨_, Or.inl (mem_image_of_mem _ hbb), image_subset_iff.mpr hbu⟩
    · have he : u = {y} := by
        have hsub : u ⊆ {y} := fun z hz ↦
          (hy z).resolve_right (by rintro ⟨x, rfl⟩; exact hh ⟨x, hz⟩)
        obtain ⟨x, hx⟩ := hn
        exact hsub.antisymm (singleton_subset_iff.mpr ((mem_singleton_iff.mp (hsub hx)) ▸ hx))
      exact ⟨u, Or.inr ⟨he, hu⟩, Subset.rfl⟩

/-- The one-point compactification adds only one point to an open copy. -/
theorem opc (h : CountablePiWeight X) : CountablePiWeight (OnePoint X) := by
  let := h
  exact extend (X := X) OnePoint.isOpenEmbedding_coe OnePoint.infty (by
    intro z
    cases z using OnePoint.rec with
    | infty => exact .inl rfl
    | coe x => exact .inr ⟨x, rfl⟩)

/-- Ordinary real intervals refine open sets meeting the real part. -/
theorem reals : CountablePiWeight RealsCocountablePoint := by
  have : CountablePiWeight ℝ := of_second
  exact extend RealsCocountablePoint.isOpenEmbedding_ofReal RealsCocountablePoint.infty
    (by
      intro z
      cases z with
      | none => exact .inl rfl
      | some x => exact .inr ⟨x, rfl⟩)

private theorem principal_open (n : ℕ) : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
  have he : ({pure n} : Set (Ultrafilter ℕ)) = {u | {n} ∈ u} := by
    ext u
    exact ⟨by rintro rfl; exact Ultrafilter.mem_pure.mpr rfl,
      KatetovSubspace.eq_pure_of_singleton_mem⟩
  rw [he]
  exact ultrafilter_isOpen_basic _

/-- Principal ultrafilters are isolated and dense. -/
theorem stone : CountablePiWeight (Ultrafilter ℕ) := by
  refine of_isolated (countable_range pure) fun u hu hn ↦ ?_
  obtain ⟨_, hx, ⟨n, rfl⟩⟩ := denseRange_pure.inter_open_nonempty _ hu hn
  exact ⟨_, mem_range_self n, hx, principal_open n⟩

/-- Principal ultrafilters remain isolated and dense in the Katětov subspace. -/
theorem katetov {v : Ultrafilter ℕ} : CountablePiWeight (KatetovSubspace v) := by
  have hd : Dense (range (KatetovSubspace.nat v)) := by
    apply Subtype.dense_iff.mpr
    rw [← range_comp]
    exact fun _ _ ↦ denseRange_pure.closure_range ▸ mem_univ _
  refine of_isolated (countable_range (KatetovSubspace.nat v)) fun u hu hn ↦ ?_
  obtain ⟨_, hx, ⟨n, rfl⟩⟩ := hd.inter_open_nonempty _ hu hn
  refine ⟨_, mem_range_self n, hx, ?_⟩
  have he : {KatetovSubspace.nat v n} =
      (Subtype.val ⁻¹' ({pure n} : Set (Ultrafilter ℕ)) : Set (KatetovSubspace v)) := by
    ext
    simp [KatetovSubspace.nat, Subtype.ext_iff]
  rw [he]
  exact (principal_open n).preimage continuous_subtypeVal

/-- The noninteger part of the line is open and dense before the identification. -/
theorem bouquet : CountablePiWeight CountableBouquet := by
  let f := Collapse.mk integerPoints
  have : CountablePiWeight ℝ := of_second
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := this.out
  let D := {s : Set ℝ | s ⊆ integerPointsᶜ}
  refine ⟨_, ⟨?_, ?_⟩, (hn.mono (inter_subset_left (t := D))).image (Set.image f)⟩
  · rintro _ ⟨b, ⟨hbb, hd⟩, rfl⟩
    exact ⟨Collapse.isOpen_image_mk (hb b hbb).1 (fun x hx he ↦ (hd hx he).elim),
      (hb b hbb).2.image f⟩
  · rintro u hu ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := Collapse.surjective_mk (A := integerPoints) y
    have ho : IsOpen (f ⁻¹' u) := hu.preimage Collapse.continuous_mk
    have hd := interior_eq_empty_iff_dense_compl.mp interior_integerPoints
    obtain ⟨b, hbb, hs⟩ := hr _ (ho.inter isClosed_integerPoints.isOpen_compl)
      (hd.inter_open_nonempty _ ho ⟨x, hy⟩)
    exact ⟨_, mem_image_of_mem _ (show b ∈ B ∩ D from ⟨hbb, hs.trans inter_subset_right⟩),
      image_subset_iff.mpr (hs.trans inter_subset_left)⟩

end CountablePiWeight

namespace SmallDensity

universe u v

private theorem transport {A : Type u} {B : Type v} [TopologicalSpace A] [TopologicalSpace B]
    (e : A ≃ₜ B) (h : density A ≤ 𝔠) : density B ≤ 𝔠 := by
  obtain ⟨D, hd, hn⟩ := (density_le_iff aleph0_le_continuum).mp h
  refine (density_le_iff aleph0_le_continuum).mpr
    ⟨_, e.surjective.denseRange.dense_image e.continuous hd, ?_⟩
  apply Cardinal.lift_le.{u}.mp
  refine mk_image_le_lift.trans ?_
  simpa only [lift_continuum] using Cardinal.lift_le.{v}.mpr hn


/-- Homeomorphism invariance. -/
theorem congr (e : X ≃ₜ Y) : density X ≤ 𝔠 ↔ density Y ≤ 𝔠 :=
  ⟨transport e, transport e.symm⟩

/-- A countable dense set suffices. -/
theorem of_separable [SeparableSpace X] : density X ≤ 𝔠 :=
  (density_eq_aleph0_iff.mpr inferInstance).le.trans aleph0_le_continuum

/-- The whole space is dense. -/
theorem of_card (h : #X ≤ 𝔠) : density X ≤ 𝔠 :=
  (density_le_card X).trans (max_le aleph0_le_continuum h)

/-- The product of two dense sets is dense. -/
theorem prod {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    (ha : density A ≤ 𝔠) (hb : density B ≤ 𝔠) : density (A × B) ≤ 𝔠 :=
  (density_prod_le A B).trans (max_le ha hb)

/-- Label traces on a finite test set to realize arbitrary finite coordinate assignments. -/
theorem naturals : density NaturalsSupercontinuumPower ≤ 𝔠 := by
  classical
  let code (F : Finset unitInterval) (s : Set unitInterval) := F.filter (· ∈ s)
  let φ : Finset unitInterval × Finset (Finset unitInterval × ℕ) → NaturalsSupercontinuumPower :=
    fun p s ↦ p.2.sup fun a ↦ if a.1 = code p.1 s then a.2 else 0
  refine (density_le_iff aleph0_le_continuum).mpr ⟨range φ, ?_, mk_range_le.trans ?_⟩
  · rw [dense_iff_inter_open]
    rintro U hU ⟨f, hf⟩
    obtain ⟨I, t, ht, hsub⟩ := isOpen_pi_iff.mp hU f hf
    have hdiff : ∀ s t : Set unitInterval, ∃ x : unitInterval, (x ∈ s ↔ x ∈ t) → s = t := by
      intro s t
      by_contra! h
      exact (h 0).2 (Set.ext fun x ↦ (h x).1)
    choose c hc using hdiff
    let F := I.biUnion fun s ↦ I.image (c s)
    let T := I.image fun s ↦ (code F s, f s)
    refine ⟨φ (F, T), hsub fun i hi ↦ ?_, mem_range_self _⟩
    have he : φ (F, T) i = f i := by
      apply le_antisymm
      · apply Finset.sup_le
        intro a ha
        obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp ha
        change (if code F j = code F i then f j else 0) ≤ f i
        split
        · rename_i heq
          have hx : c j i ∈ F :=
            Finset.mem_biUnion.mpr ⟨j, hj, Finset.mem_image_of_mem _ hi⟩
          have hji := hc j i (by
            have := Finset.ext_iff.mp heq (c j i)
            simpa only [code, Finset.mem_filter, hx, true_and] using this)
          exact (congrArg f hji).le
        · exact Nat.zero_le _
      · refine le_trans ?_ (Finset.le_sup (f := fun a : Finset unitInterval × ℕ ↦
          if a.1 = code F i then a.2 else 0)
          (show (code F i, f i) ∈ T from Finset.mem_image_of_mem _ hi))
        simp
    rw [he]
    exact (ht i hi).2
  · have : Infinite unitInterval :=
      aleph0_le_mk_iff.mp (mk_unitInterval.symm ▸ aleph0_le_continuum)
    simp only [mk_prod, lift_id, mk_finset_of_infinite, mk_unitInterval, mk_nat,
      mul_eq_left aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero,
      mul_eq_self aleph0_le_continuum, le_refl]

end SmallDensity

end TopologyByExample
