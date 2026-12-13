/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Spaces.CompactComplement
public import TopologyByExample.Spaces.DeletedDiameter
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.FreeUltrafilterTopology

/-!
# Homogeneous extensions, planes and products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem transitive_of_to_point (p : X)
    (h : ∀ x : X, ∃ e : X ≃ₜ X, e x = p) : HomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨e, he⟩ := h x
  obtain ⟨d, hd⟩ := h y
  exact ⟨e.trans d.symm, d.eq_symm_apply.mpr (hd.trans he.symm) |>.symm⟩

private theorem homogeneous_add {G : Type*} [AddCommGroup G]
    (p : X ≃ G) (hc : ∀ a : G, Continuous fun x ↦ p.symm (p x + a)) :
    HomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  let e : X ≃ X := p.trans ((Equiv.addRight (p y - p x)).trans p.symm)
  refine ⟨⟨e, hc _, ?_⟩, ?_⟩
  · change Continuous fun z ↦ e.symm z
    simp only [e, Equiv.symm_trans_apply, Equiv.addRight_symm]
    exact hc _
  change p.symm (p x + (p y - p x)) = y
  rw [add_comm, sub_add_cancel, p.symm_apply_apply]

/-- Every translation preserves compact complements. -/
theorem CompactComplement.homogeneous : HomogeneousSpace CompactComplement := by
  apply homogeneous_add toReal
  intro a
  constructor
  intro U hu
  rcases isOpen_iff.mp hu with he | hc
  · simp [he]
  refine isOpen_iff.mpr (.inr ?_)
  convert hc.image (continuous_id.sub (continuous_const (y := a))) using 1
  ext r
  change r + a ∉ (ofReal ⁻¹' U) ↔ ∃ s : ℝ, s ∉ (ofReal ⁻¹' U) ∧ s - a = r
  exact ⟨fun hr ↦ ⟨r + a, hr, by ring⟩,
    fun ⟨s, hs, he⟩ ↦ (show r + a = s by linarith) ▸ hs⟩

/-- Translations preserve discs with the prescribed horizontal deletions. -/
theorem DeletedDiscPlane.homogeneous {S : Set ℝ} : HomogeneousSpace (DeletedDiscPlane S) := by
  apply homogeneous_add (show DeletedDiscPlane S ≃ ℝ × ℝ from Equiv.refl _)
  intro a
  constructor
  intro U hu
  refine isOpen_iff.mpr fun p hp ↦ ?_
  obtain ⟨r, hr, hs⟩ := isOpen_iff.mp hu (ofPlane (toPlane p + a)) hp
  refine ⟨r, hr, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  apply hs
  exact ⟨z + a, by simpa [nbhd, disc, deleted, add_sub_add_right_eq_sub] using hz, rfl⟩

/-- Translation sends lines to lines. -/
theorem RadialPlane.homogeneous : HomogeneousSpace RadialPlane := by
  apply homogeneous_add (show RadialPlane ≃ ℝ × ℝ from Equiv.refl _)
  intro a
  constructor
  intro U hu
  refine isOpen_iff.mpr fun p v ↦ ?_
  convert isOpen_iff.mp hu (p + a) v using 1
  ext t
  change ofPlane (p + t • v + a) ∈ U ↔ ofPlane (p + a + t • v) ∈ U
  rw [add_right_comm]

open Cardinal in
/-- Group the coordinates into countable blocks and use Hilbert cube homogeneity. -/
theorem ContinuumCube.homogeneous : HomogeneousSpace ContinuumCube := by
  have he : #(unitInterval × ℕ) = #unitInterval := by
    rw [mk_prod, mk_unitInterval, mk_nat, lift_id, lift_id, continuum_mul_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let d : (unitInterval → ℕ → unitInterval) ≃ₜ ContinuumCube :=
    Homeomorph.piCurry.symm.trans
      (Homeomorph.piCongrLeft (Y := fun _ : unitInterval ↦ unitInterval) e)
  apply (Homeomorph.homogeneousSpace_iff d).mp
  refine ⟨fun x y ↦ ?_⟩
  choose g hg using fun i ↦ PolishSpaces.hilbertCube_homogeneous.out (x i) (y i)
  exact ⟨Homeomorph.piCongrRight g, funext hg⟩

/-- Every transposition preserves a free ultrafilter. -/
theorem UltrafilterTopology.homogeneous {F : Ultrafilter ℕ} (hF : (F : Filter ℕ) ≤ cofinite) :
    HomogeneousSpace (UltrafilterTopology F) := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  have hc : Continuous (Equiv.swap x y) := by
    constructor
    intro U hu
    rcases isOpen_iff.mp hu with hu | he
    · have hh : ({x, y} : Set (UltrafilterTopology F))ᶜ ∈ filter F :=
        Ultrafilter.compl_mem_iff_notMem.mpr (notMem_filter_of_finite hF (by simp))
      refine isOpen_iff.mpr (.inl (mem_of_superset (inter_mem hu hh) ?_))
      rintro z ⟨hz, hne⟩
      simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hne
      simpa [Equiv.swap_apply_of_ne_of_ne hne.1 hne.2] using hz
    simp [he]
  exact ⟨⟨Equiv.swap x y, hc, hc⟩, Equiv.swap_apply_left _ _⟩

/-- The chosen free ultrafilter gives a homogeneous topology. -/
theorem UltrafilterTopology.homogeneous_hyperfilter :
    HomogeneousSpace (UltrafilterTopology (hyperfilter ℕ)) :=
  homogeneous hyperfilter_le_cofinite

namespace PointedExtension

private theorem transfer {D : Set ℝ} {x : ℝ} {e : ℝ ≃ₜ ℝ}
    (he : ∀ t ≠ x, t ∈ D → e t ∈ D) :
    Continuous (fun z : PointedExtension D ↦
      (toReal.symm (e (toReal z)) : PointedExtension D)) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ tendsto_def.mpr fun V hv ↦ ?_
  obtain ⟨hz, U, hu, hs⟩ := mem_nhds_iff'.mp hv
  apply mem_nhds_iff'.mpr
  let W := e ⁻¹' U ∩ ({x} \ {toReal z})ᶜ
  have hw : W ∈ 𝓝 (toReal z) := by
    have hc : ({x} \ {toReal z} : Set ℝ).Finite := (finite_singleton _).subset sdiff_subset
    exact inter_mem (e.continuous.continuousAt hu) (hc.isClosed.isOpen_compl.mem_nhds (by simp))
  refine ⟨hz, W, hw, fun t ht ↦ ?_⟩
  change toReal t ∈ D ∩ W at ht
  by_cases h : t = z
  · subst t; exact hz
  exact hs (show e (toReal t) ∈ D ∩ U from
    ⟨he _ (fun h' ↦ ht.2.2 ⟨h', fun h'' ↦ h (toReal.injective h'')⟩) ht.1, ht.2.1⟩)

private theorem move_to_zero (x : ℝ) :
    ∃ e : ℝ ≃ₜ ℝ, e x = 0 ∧ ∀ t ≠ x,
      t ∈ range ((↑) : ℚ → ℝ) ↔ e t ∈ range ((↑) : ℚ → ℝ) := by
  let Q := range ((↑) : ℚ → ℝ)
  have hc : Q.Countable := countable_range _
  have hd : Dense Q := Rat.denseRange_cast
  obtain ⟨e, he⟩ := PolishSpaces.realLine_countableDenseHomogeneous.out (insert x Q) Q
    (hc.insert x) (hd.mono (subset_insert _ _)) hc hd
  obtain ⟨r, hr⟩ : e x ∈ Q := he ▸ mem_image_of_mem e (mem_insert x Q)
  refine ⟨e.trans (Homeomorph.addRight (-e x)), add_neg_cancel _, fun t ht ↦ ?_⟩
  have hh : e t ∈ Q ↔ t ∈ Q := by
    conv_lhs => rw [← he]
    rw [e.injective.mem_set_image, mem_insert_iff, or_iff_right ht]
  change t ∈ Q ↔ e t + -e x ∈ Q
  rw [← hh, ← hr]
  constructor
  · rintro ⟨a, ha⟩
    exact ⟨a - r, by push_cast; rw [ha]; ring⟩
  rintro ⟨a, ha⟩
  exact ⟨a + r, by push_cast; linarith⟩

private theorem homogeneous_of_cut (D : Set ℝ)
    (hD : ∀ t s : ℝ, (t ∈ range ((↑) : ℚ → ℝ) ↔ s ∈ range ((↑) : ℚ → ℝ)) →
      (t ∈ D ↔ s ∈ D)) : HomogeneousSpace (PointedExtension D) := by
  apply transitive_of_to_point (toReal.symm 0)
  intro x
  obtain ⟨e, hx, he⟩ := move_to_zero (toReal x)
  let d : PointedExtension D ≃ PointedExtension D :=
    (toReal (D := D)).trans (e.toEquiv.trans toReal.symm)
  have h : Continuous d := transfer (e := e) (x := toReal x)
    fun t ht ↦ (hD _ _ (he t ht)).mp
  have h' : Continuous d.symm := by
    apply transfer (e := e.symm) (x := e (toReal x))
    intro t ht
    have he' := hD _ _ (he (e.symm t) (fun h ↦ ht (e.symm_apply_eq.mp h)))
    rw [e.apply_symm_apply] at he'
    exact he'.mpr
  exact ⟨⟨d, h, h'⟩, congrArg toReal.symm hx⟩

/-- A Euclidean homeomorphism preserving rationality away from one point suffices. -/
theorem rational_homogeneous : HomogeneousSpace PointedRationalExtension :=
  homogeneous_of_cut _ fun _ _ h ↦ h

/-- The same Euclidean homeomorphism preserves irrationality away from that point. -/
theorem irrational_homogeneous : HomogeneousSpace PointedIrrationalExtension :=
  homogeneous_of_cut _ fun _ _ h ↦ not_congr h

end PointedExtension

namespace EverywhereDoubledLine

private def shift (a : ℝ) (x : EverywhereDoubledLine) := pt (coord x + a) (toProd x).2

private theorem continuous_shift (a : ℝ) : Continuous (shift a) := by
  apply continuous_iff.mpr
  intro q
  convert (continuous_chart (shift a q)).comp (continuous_id.add (continuous_const (y := a)))
    using 1
  funext t
  change shift a (chart q t) = chart (shift a q) (t + a)
  by_cases h : t = coord q
  · rw [h, chart_coord]
    exact (chart_coord (shift a q)).symm
  rw [chart_of_ne h, chart_of_ne (show t + a ≠ coord (shift a q) from
    fun he ↦ h (add_right_cancel he))]
  rfl

private def translate (a : ℝ) : EverywhereDoubledLine ≃ₜ EverywhereDoubledLine where
  toFun := shift a
  invFun := shift (-a)
  left_inv x := by
    change pt (coord x + a + -a) (toProd x).2 = x
    rw [add_neg_cancel_right, pt_coord]
  right_inv x := by
    change pt (coord x + -a + a) (toProd x).2 = x
    rw [neg_add_cancel_right, pt_coord]
  continuous_toFun := continuous_shift _
  continuous_invFun := continuous_shift _

private theorem swapContinuous (x y : EverywhereDoubledLine) (h : coord x = coord y)
    [DecidableEq EverywhereDoubledLine] : Continuous (Equiv.swap x y) := by
  have := t1Space
  apply continuous_iff_continuousAt.mpr
  intro z
  have he : coord (Equiv.swap x y z) = coord z := by
    by_cases h₁ : z = x
    · subst z; simpa using h.symm
    by_cases h₂ : z = y
    · subst z; simpa using h
    rw [Equiv.swap_apply_of_ne_of_ne h₁ h₂]
  rw [ContinuousAt, nhds_eq z, tendsto_map'_iff]
  apply (continuous_chart (Equiv.swap x y z) |>.tendsto (coord z) |>.congr' ?_).mono_right
  · rw [← he, chart_coord]
  have hev : ∀ᶠ t in 𝓝 (coord z), t ∉ ({coord x} \ {coord z} : Set ℝ) :=
    ((finite_singleton _).subset sdiff_subset).isClosed.isOpen_compl.mem_nhds (by simp)
  filter_upwards [hev] with t ht
  by_cases ht' : t = coord z
  · rw [ht', Function.comp_apply, chart_coord, ← he, chart_coord]
  have htx : t ≠ coord x := fun h' ↦ ht ⟨h', ht'⟩
  rw [Function.comp_apply, chart_of_ne ht', chart_of_ne (he ▸ ht'),
    Equiv.swap_apply_of_ne_of_ne (x := pt t false) (a := x) (b := y)
      (fun h' ↦ htx (congrArg coord h'))
      (fun h' ↦ htx ((congrArg coord h').trans h.symm))]

/-- Translations and interchanges of individual pairs act transitively. -/
theorem homogeneous : HomogeneousSpace EverywhereDoubledLine := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  let e := translate (coord y - coord x)
  have h : coord (e x) = coord y := by
    change coord x + (coord y - coord x) = _
    abel
  have hc := swapContinuous _ _ h
  exact ⟨e.trans ⟨Equiv.swap (e x) y, hc, hc⟩, Equiv.swap_apply_left _ _⟩

end EverywhereDoubledLine

end TopologyByExample
