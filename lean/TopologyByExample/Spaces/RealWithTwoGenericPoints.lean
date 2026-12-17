/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.SparseTwin014
import Mathlib.Tactic.TypeStar

/-!
# The real line with two topologically indistinguishable generic points

Adjoin to `ℝ` two new points whose only neighbourhood is the whole space. Formally the space is
`Bool ⊕ ℝ` with the topology induced by the map onto the open extension of `ℝ` that sends both
new points to the added point. The two new points are topologically indistinguishable, so the
space is not T₀. Arcs (injective paths) join any two points: a new point is the image of an
endpoint of a path which runs injectively through `ℝ` elsewhere, and any such map is continuous.
Hence the whole space is arc connected; at a real point the open arc-connected neighbourhoods of
`ℝ` are open here as well, so the space is locally arc connected. Removing the two new points and
the rationals leaves a copy of the irrationals, which is totally disconnected, so the space has a
countable dispersion set.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

/-- The underlying type: two new points (indexed by `Bool`) and the real line. -/
def RealWithTwoGenericPoints : Type := Bool ⊕ ℝ

namespace RealWithTwoGenericPoints

/-- The map onto the open extension of `ℝ` identifying the two new points with the added
point. -/
def toExt : RealWithTwoGenericPoints → OpenExtension ℝ :=
  Sum.elim (fun _ ↦ OpenExtension.point) OpenExtension.some

/-- The topology induced from the open extension of `ℝ`. -/
instance : TopologicalSpace RealWithTwoGenericPoints := TopologicalSpace.induced toExt inferInstance

/-- A new point. -/
def gen (b : Bool) : RealWithTwoGenericPoints := Sum.inl b

/-- A real point. -/
def real (r : ℝ) : RealWithTwoGenericPoints := Sum.inr r

/-- The map onto the open extension is inducing. -/
theorem isInducing_toExt : IsInducing toExt := ⟨rfl⟩

/-- On real points the map onto the open extension is the inclusion. -/
theorem toExt_real : toExt ∘ real = OpenExtension.some := rfl

/-- The real line is an open subspace. -/
theorem isOpenEmbedding_real : IsOpenEmbedding real := by
  have hi : IsInducing real := by
    rw [← isInducing_toExt.of_comp_iff, toExt_real]
    exact OpenExtension.isEmbedding_some.isInducing
  refine ⟨⟨hi, fun a b h ↦ Sum.inr_injective h⟩, ?_⟩
  rw [isOpen_induced_iff]
  refine ⟨OpenExtension.some '' univ, OpenExtension.isOpen_image_some isOpen_univ, ?_⟩
  ext (b | r)
  · constructor
    · rintro ⟨x, -, hx⟩
      exact absurd hx (OpenExtension.some_ne_point x)
    · rintro ⟨r, hr⟩
      exact absurd hr Sum.inr_ne_inl
  · exact ⟨fun _ ↦ ⟨r, rfl⟩, fun _ ↦ ⟨r, mem_univ _, rfl⟩⟩

/-- The inclusion of the real line is continuous. -/
theorem continuous_real : Continuous real := isOpenEmbedding_real.continuous

/-- A map into `RealWithTwoGenericPoints` that is a new point on a closed set and follows a
continuous real function elsewhere is continuous. -/
theorem continuous_of {Y : Type*} [TopologicalSpace Y] (f : Y → RealWithTwoGenericPoints)
    (g : Y → ℝ)
    (hg : Continuous g) (hC : IsClosed {y | f y ∈ range gen})
    (hf : ∀ y, f y ∉ range gen → f y = real (g y)) : Continuous f := by
  rw [isInducing_toExt.continuous_iff, continuous_def]
  intro s hs
  by_cases hp : OpenExtension.point ∈ s
  · rw [OpenExtension.eq_univ_of_isOpen_of_point_mem hs hp, preimage_univ]
    exact isOpen_univ
  · have : toExt ∘ f ⁻¹' s = {y | f y ∈ range gen}ᶜ ∩ g ⁻¹' (OpenExtension.some ⁻¹' s) := by
      ext y
      by_cases hy : f y ∈ range gen
      · obtain ⟨b, hb⟩ := hy
        simp only [mem_preimage, Function.comp_apply, ← hb, mem_inter_iff, mem_compl_iff,
          mem_ofPred_eq, mem_range, exists_apply_eq_apply, not_true_eq_false, false_and,
          iff_false]
        exact hp
      · change toExt (f y) ∈ s ↔ f y ∉ range gen ∧ g y ∈ OpenExtension.some ⁻¹' s
        rw [hf y hy]
        exact ⟨fun h ↦ ⟨hf y hy ▸ hy, h⟩, fun h ↦ h.2⟩
    rw [this]
    exact hC.isOpen_compl.inter ((OpenExtension.isOpen_iff.1 hs).1.preimage hg)

/-- A new point is not a real point. -/
theorem gen_ne_real (b : Bool) (r : ℝ) : gen b ≠ real r := Sum.inl_ne_inr

/-- The inclusion of the real line is injective. -/
theorem real_injective : Function.Injective real := fun _ _ h ↦ Sum.inr_injective h

/-- The two new points are distinct. -/
theorem gen_injective : Function.Injective gen := fun _ _ h ↦ Sum.inl_injective h

/-- An arc from a new point to a real point. -/
theorem exists_arc_gen_real (b : Bool) (s : ℝ) :
    ∃ p : Path (gen b) (real s), Function.Injective p := by
  classical
  let f : I → RealWithTwoGenericPoints := fun t ↦ if t = 0 then gen b else real (s + 1 - t)
  have f0 : ∀ t, t = 0 → f t = gen b := fun t h ↦ ite_eq_left h
  have f1 : ∀ t, t ≠ 0 → f t = real (s + 1 - t) := fun t h ↦ ite_eq_right h
  have hset : {t | f t ∈ range gen} = {0} := by
    ext t
    by_cases h : t = 0
    · rw [mem_ofPred_eq, f0 t h]
      exact ⟨fun _ ↦ h, fun _ ↦ ⟨b, rfl⟩⟩
    · rw [mem_ofPred_eq, f1 t h]
      exact ⟨fun ⟨c, hc⟩ ↦ absurd hc (gen_ne_real _ _), fun h' ↦ absurd h' h⟩
  have hc : Continuous f := by
    refine continuous_of f (fun t ↦ s + 1 - t) (by fun_prop) (hset ▸ isClosed_singleton) ?_
    intro t ht
    by_cases h : t = 0
    · exact absurd ⟨b, (f0 t h).symm⟩ ht
    · exact f1 t h
  refine ⟨⟨⟨f, hc⟩, f0 0 rfl, (f1 1 one_ne_zero).trans (by simp)⟩, fun t u htu ↦ ?_⟩
  change f t = f u at htu
  by_cases ht : t = 0 <;> by_cases hu : u = 0
  · exact ht.trans hu.symm
  · rw [f0 t ht, f1 u hu] at htu
    exact absurd htu (gen_ne_real _ _)
  · rw [f1 t ht, f0 u hu] at htu
    exact absurd htu.symm (gen_ne_real _ _)
  · rw [f1 t ht, f1 u hu] at htu
    have := real_injective htu
    exact Subtype.ext (by linarith)

/-- An arc joining the two new points. -/
theorem exists_arc_gen_gen (b c : Bool) (hbc : b ≠ c) :
    ∃ p : Path (gen b) (gen c), Function.Injective p := by
  classical
  let f : I → RealWithTwoGenericPoints := fun t ↦
    if t = 0 then gen b else if t = 1 then gen c else real t
  have f0 : ∀ t, t = 0 → f t = gen b := fun t h ↦ ite_eq_left h
  have f1 : ∀ t, t ≠ 0 → t = 1 → f t = gen c := fun t h h' ↦
    (ite_eq_right h).trans (ite_eq_left h')
  have f2 : ∀ t, t ≠ 0 → t ≠ 1 → f t = real t := fun t h h' ↦
    (ite_eq_right h).trans (ite_eq_right h')
  have hset : {t | f t ∈ range gen} = {0, 1} := by
    ext t
    by_cases h : t = 0
    · rw [mem_ofPred_eq, f0 t h]
      exact ⟨fun _ ↦ Or.inl h, fun _ ↦ ⟨b, rfl⟩⟩
    · by_cases h' : t = 1
      · rw [mem_ofPred_eq, f1 t h h']
        exact ⟨fun _ ↦ Or.inr h', fun _ ↦ ⟨c, rfl⟩⟩
      · rw [mem_ofPred_eq, f2 t h h']
        exact ⟨fun ⟨d, hd⟩ ↦ absurd hd (gen_ne_real _ _),
          fun h'' ↦ h''.elim (fun e ↦ absurd e h) fun e ↦ absurd e h'⟩
  have hc : Continuous f := by
    refine continuous_of f (fun t ↦ t) continuous_subtypeVal
      (hset ▸ (Set.toFinite _).isClosed) ?_
    intro t ht
    by_cases h : t = 0
    · exact absurd ⟨b, (f0 t h).symm⟩ ht
    · by_cases h' : t = 1
      · exact absurd ⟨c, (f1 t h h').symm⟩ ht
      · exact f2 t h h'
  refine ⟨⟨⟨f, hc⟩, f0 0 rfl, f1 1 one_ne_zero rfl⟩, fun t u htu ↦ ?_⟩
  change f t = f u at htu
  by_cases ht : t = 0 <;> by_cases hu : u = 0
  · exact ht.trans hu.symm
  · by_cases hu' : u = 1
    · rw [f0 t ht, f1 u hu hu'] at htu
      exact absurd (gen_injective htu) hbc
    · rw [f0 t ht, f2 u hu hu'] at htu
      exact absurd htu (gen_ne_real _ _)
  · by_cases ht' : t = 1
    · rw [f1 t ht ht', f0 u hu] at htu
      exact absurd (gen_injective htu).symm hbc
    · rw [f2 t ht ht', f0 u hu] at htu
      exact absurd htu.symm (gen_ne_real _ _)
  · by_cases ht' : t = 1 <;> by_cases hu' : u = 1
    · exact ht'.trans hu'.symm
    · rw [f1 t ht ht', f2 u hu hu'] at htu
      exact absurd htu (gen_ne_real _ _)
    · rw [f2 t ht ht', f1 u hu hu'] at htu
      exact absurd htu.symm (gen_ne_real _ _)
    · rw [f2 t ht ht', f2 u hu hu'] at htu
      exact Subtype.ext (real_injective htu)

/-- An arc between two distinct real points. -/
theorem exists_arc_real_real (r s : ℝ) (hrs : r ≠ s) :
    ∃ p : Path (real r) (real s), Function.Injective p := by
  obtain ⟨p, hp⟩ := (injectivelyPathConnectedSpace_of_real_vector_space (E
      := ℝ)).exists_injective_path r s hrs
  exact ⟨p.map continuous_real, real_injective.comp hp⟩

/-- Any two distinct points are joined by an arc. -/
instance injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace RealWithTwoGenericPoints
    := by
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases x with b | r <;> rcases y with c | s
  · exact exists_arc_gen_gen b c fun h ↦ hxy (congrArg Sum.inl h)
  · exact exists_arc_gen_real b s
  · obtain ⟨p, hp⟩ := exists_arc_gen_real c r
    exact ⟨p.symm, hp.comp (fun t u h ↦ by simpa using congrArg unitInterval.symm h)⟩
  · exact exists_arc_real_real r s fun h ↦ hxy (congrArg Sum.inr h)

/-- Every open set containing a new point is the whole space. -/
theorem eq_univ_of_isOpen_of_gen_mem {U : Set RealWithTwoGenericPoints} (hU : IsOpen U) {b : Bool}
    (hb : gen b ∈ U) : U = univ := by
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.1 hU
  have : OpenExtension.point ∈ t := hb
  rw [OpenExtension.eq_univ_of_isOpen_of_point_mem ht this, preimage_univ]

/-- The space is locally injectively path connected. -/
instance locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    RealWithTwoGenericPoints := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  rcases x with b | r
  · refine ⟨univ, isOpen_univ, mem_univ _, (eq_univ_of_isOpen_of_gen_mem hU hx).ge, ?_⟩
    exact (Homeomorph.injectivelyPathConnectedSpace_iff
        (Homeomorph.Set.univ RealWithTwoGenericPoints)).2
      inferInstance
  · let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
    obtain ⟨W, ho, hw, hs, hArc⟩ := LocallyInjectivelyPathConnectedSpace.exists_open r (real ⁻¹' U)
      (hU.preimage continuous_real) hx
    exact ⟨real '' W, isOpenEmbedding_real.isOpenMap W ho, mem_image_of_mem real hw,
      image_subset_iff.mpr hs,
      (Homeomorph.injectivelyPathConnectedSpace_iff
          (isOpenEmbedding_real.isEmbedding.homeomorphImage W)).mp
        hArc⟩

/-- The two new points are topologically indistinguishable, so the space is not T₀. -/
theorem not_t0Space : ¬ T0Space RealWithTwoGenericPoints := by
  intro h
  have : Inseparable (gen true) (gen false) := by
    rw [← isInducing_toExt.inseparable_iff]
    rfl
  exact Bool.noConfusion (gen_injective this.eq)

/-- The new points and the rationals form a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet RealWithTwoGenericPoints := by
  refine ⟨⟨range gen ∪ real '' range ((↑) : ℚ → ℝ),
    (countable_range _).union ((countable_range _).image _), fun t ht htc ↦ ?_⟩⟩
  have htr : t ⊆ range real := by
    intro z hz
    rcases z with b | r
    · exact absurd (Or.inl ⟨b, rfl⟩) (ht hz)
    · exact ⟨r, rfl⟩
  have himg : real '' (real ⁻¹' t) = t := image_preimage_eq_of_subset htr
  have hpre : IsPreconnected (real ⁻¹' t) := by
    rw [← isOpenEmbedding_real.isInducing.isPreconnected_image, himg]
    exact htc
  have hsub : (real ⁻¹' t).Subsingleton := by
    intro x hx y hy
    by_contra hxy
    rcases lt_or_gt_of_ne hxy with h | h
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
      have := hpre.Icc_subset hx hy ⟨hq1.le, hq2.le⟩
      exact ht this (Or.inr ⟨q, ⟨q, rfl⟩, rfl⟩)
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
      have := hpre.Icc_subset hy hx ⟨hq1.le, hq2.le⟩
      exact ht this (Or.inr ⟨q, ⟨q, rfl⟩, rfl⟩)
  rw [← himg]
  exact hsub.image real

end RealWithTwoGenericPoints

end TopologyByExample
