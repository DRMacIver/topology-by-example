/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Axioms.Independence.Diamond
import TopologyByExample.OpenProblems.Resolved.DiamondRetractions
import TopologyByExample.OpenProblems.Resolved.TwistedPlane
import Mathlib.Tactic

/-!
# A simply connected surface without closed copies of the space of countable ordinals

Assume the diamond principle. We construct a simply connected surface which is not compact and in
which the closures of countable sets are compact, but which has no closed subspace homeomorphic to
the space of countable ordinals. So it is consistent that a question from the Handbook of
Set-Theoretic Topology has a negative answer.

The surface is a twisted long plane: outside of a disc it is a circle bundle over the long ray. A
closed embedding `e` of the countable ordinals would have the property that `e l` lies over `l` for
many limit ordinals `l`, and that `e ξ` converges to `e l` for `ξ → l`. The diamond principle
guesses the restriction of `e` to the ordinals below `l` for some such `l`, and the twist at `l`
has been chosen such that the guessed points do not converge.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TwistedPlane

open LongRay TwistedTube
open OrdinalCombinatorics (Diamond DiamondSequence)

/-- The two standard copies of the first uncountable ordinal are isomorphic. -/
private theorem nonempty_orderIso : Nonempty (OmegaOne ≃o OrdinalCombinatorics.OmegaOne) := by
  have key : ∀ {a b : Ordinal.{0}}, a = b → Nonempty (a.ToType ≃o b.ToType) := by
    rintro a _ rfl
    exact ⟨.refl _⟩
  obtain ⟨f⟩ := key (a := Ordinal.omega 1) (b := Ordinal.omega ((0 : ℕ) + 1)) (by simp)
  exact ⟨f⟩

/-- Every set is guessed at a limit ordinal which is closed under a given function. -/
private theorem exists_guesses (d : DiamondSequence) : ∃ G : OmegaOne → Set OmegaOne,
    ∀ (A : Set OmegaOne) (φ : OmegaOne → OmegaOne),
      ∃ l, G l = A ∩ Iio l ∧ IsSuccLimit l ∧ ∀ b < l, φ b < l := by
  obtain ⟨g⟩ := nonempty_orderIso
  refine ⟨fun l ↦ g ⁻¹' d.guess (g l), fun A φ ↦ ?_⟩
  obtain ⟨l, h1, h2, h3⟩ := Retractions.guess_at_closure d (g.symm ⁻¹' A)
    fun x ↦ g (φ (g.symm x))
  refine ⟨g.symm l, ?_, g.symm.isNormal.map_isSuccLimit h2, fun b hb ↦ ?_⟩
  · change g ⁻¹' d.guess (g (g.symm l)) = _
    rw [g.apply_symm_apply, h1]
    ext x
    simp [g.lt_symm_apply]
  · rw [g.lt_symm_apply] at hb ⊢
    simpa using h3 (g b) hb

/-- The points of the surface can be coded by countable ordinals. -/
private theorem exists_code (h : Diamond) :
    ∃ c : OmegaOne × (LongRay × ℂ) →
      OmegaOne, Injective c := by
  have hω : #OmegaOne = ℵ₁ := by
    obtain ⟨g⟩ := nonempty_orderIso
    rw [Cardinal.mk_congr g.toEquiv]
    have := RudinDowker.cardinal_index 0
    rwa [Nat.cast_zero, zero_add] at this
  have hc : #OmegaOne = Cardinal.continuum.{0} := hω.trans h.continuum_hypothesis.symm
  have hI : #(Ico (0 : ℝ) 1) ≤ Cardinal.continuum.{0} :=
    (Cardinal.mk_set_le _).trans Cardinal.mk_real.le
  have hL : #LongRay ≤ Cardinal.continuum.{0} := by
    change #(OmegaOne × Ico (0 : ℝ) 1) ≤ _
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hc]
    exact Cardinal.mul_le_of_le Cardinal.aleph0_le_continuum le_rfl hI
  have h1 : #(OmegaOne × (LongRay × ℂ)) ≤ #OmegaOne := by
    rw [Cardinal.mk_prod, Cardinal.mk_prod, hc]
    simp only [Cardinal.lift_id]
    refine Cardinal.mul_le_of_le Cardinal.aleph0_le_continuum le_rfl
      (Cardinal.mul_le_of_le Cardinal.aleph0_le_continuum hL ?_)
    exact Cardinal.mk_complex.le
  obtain ⟨c⟩ := h1
  exact ⟨c, c.injective⟩

/-- A sequence tending to a limit ordinal. -/
private theorem exists_seq {l : OmegaOne} (hl : IsSuccLimit l) :
    ∃ s : ℕ → OmegaOne, (∀ n, s n < l) ∧ Tendsto s atTop (𝓝 l) := by
  have : FirstCountableTopology OmegaOne :=
    isInducing_ofOmegaOne.firstCountableTopology
  obtain ⟨s, -, -, hs, hs'⟩ := hl.isLUB_Iio.exists_seq_monotone_tendsto hl.nonempty_Iio
  exact ⟨s, hs', hs⟩

/-- Spheres are compact. -/
private theorem isCompact_unitSphere (n : ℕ) :
    IsCompact {x : Fin (n + 1) → ℝ | (∑ i : Fin (n + 1), (x i) ^ 2) = 1} := by
  refine (isCompact_Icc (a := fun _ ↦ (-1 : ℝ)) (b := fun _ ↦ 1)).of_isClosed_subset
    (isClosed_eq (by fun_prop) continuous_const) fun x hx ↦ ?_
  have h : ∀ i, x i ^ 2 ≤ 1 := fun i ↦ by
    rw [← show (∑ i, x i ^ 2) = 1 from hx]
    exact Finset.single_le_sum (f := fun i ↦ x i ^ 2) (fun _ _ ↦ sq_nonneg _) (Finset.mem_univ i)
  exact ⟨fun i ↦ (abs_le.1 (sq_le_one_iff_abs_le_one _ |>.1 (h i))).1,
    fun i ↦ (abs_le.1 (sq_le_one_iff_abs_le_one _ |>.1 (h i))).2⟩

/-- The surface given by the diamond principle. -/
private theorem exists_plane_without (d : DiamondSequence) :
    ∃ u : OmegaOne → LongRay → Circle, Coherent u ∧
      ¬ ∃ e : OmegaOne → Plane u, IsClosedEmbedding e := by
  classical
  obtain ⟨c, hc⟩ := exists_code ⟨d⟩
  obtain ⟨G, hG⟩ := exists_guesses d
  let dec : OmegaOne → OmegaOne → LongRay × ℂ := fun l ξ ↦
    if h : ∃ x, c (ξ, x) ∈ G l then h.choose else default
  let s : OmegaOne → ℕ → OmegaOne := fun l ↦
    if hl : IsSuccLimit l then (exists_seq hl).choose else fun _ ↦ l
  have hs : ∀ l, IsSuccLimit l → (∀ n, s l n < l) ∧ Tendsto (s l) atTop (𝓝 l) := fun l hl ↦ by
    have h1 : s l = (exists_seq hl).choose := dite_eq_left hl
    rw [h1]
    exact (exists_seq hl).choose_spec
  obtain ⟨u, hu, hu'⟩ := exists_angles (fun l n ↦ (dec l (s l n)).1) fun l n ↦ (dec l (s l n)).2
  refine ⟨u, hu, ?_⟩
  rintro ⟨e, he⟩
  -- bounds for the heights
  have h1 : ∀ ξ, ∃ α, height (e ξ) < ofOmegaOne α := fun ξ ↦ exists_lt_ofOmegaOne _
  have h2 : ∀ ζ, ∃ β, ∀ ξ, β < ξ → ofOmegaOne ζ < height (e ξ) := fun ζ ↦ by
    obtain ⟨β, hβ⟩ := (he.isCompact_preimage (isCompact_height_le hu (ofOmegaOne ζ))).bddAbove
    exact ⟨β, fun ξ hξ ↦ not_le.1 fun h ↦ not_le.2 hξ (hβ h)⟩
  choose a ha using h1
  choose b hb using h2
  let A : Set OmegaOne := range fun ξ ↦ c (ξ, (e ξ).val)
  obtain ⟨l, hg, hl, hF⟩ := hG A
    fun ξ ↦ max (c (ξ, (e ξ).val)) (max (a ξ) (b ξ))
  have hF1 : ∀ ξ < l, c (ξ, (e ξ).val) < l := fun ξ hξ ↦ (le_max_left _ _).trans_lt (hF ξ hξ)
  have hF2 : ∀ ξ < l, a ξ < l := fun ξ hξ ↦
    ((le_max_left _ _).trans (le_max_right _ _)).trans_lt (hF ξ hξ)
  have hF3 : ∀ ξ < l, b ξ < l := fun ξ hξ ↦
    ((le_max_right _ _).trans (le_max_right _ _)).trans_lt (hF ξ hξ)
  have hdec : ∀ ξ < l, dec l ξ = (e ξ).val := fun ξ hξ ↦ by
    have h3 : ∃ x, c (ξ, x) ∈ G l := ⟨(e ξ).val, by
      rw [hg]
      exact ⟨mem_range_self ξ, hF1 ξ hξ⟩⟩
    have h4 : dec l ξ = h3.choose := dite_eq_left h3
    have h5 := h3.choose_spec
    rw [← h4, hg] at h5
    obtain ⟨ξ', hξ'⟩ := h5.1
    have h6 := hc hξ'
    obtain rfl : ξ' = ξ := congrArg Prod.fst h6
    exact (congrArg Prod.snd h6).symm
  obtain ⟨hsl, hst⟩ := hs l hl
  have hlt : ∀ n, height (e (s l n)) < ofOmegaOne l := fun n ↦
    (ha _).trans (strictMono_ofOmegaOne (hF2 _ (hsl n)))
  have het : Tendsto (fun n ↦ e (s l n)) atTop (𝓝 (e l)) := (he.continuous.tendsto l).comp hst
  have hht : Tendsto (fun n ↦ height (e (s l n))) atTop (𝓝 (height (e l))) :=
    (continuous_height.tendsto _).comp het
  have hhl : height (e l) = ofOmegaOne l := by
    refine le_antisymm (le_of_tendsto' hht fun n ↦ (hlt n).le) ?_
    refine le_of_tendsto (continuous_ofOmegaOne.continuousAt.tendsto.comp hst) ?_
    refine .of_forall fun n ↦ ?_
    refine ge_of_tendsto hht ?_
    filter_upwards [hst.eventually (lt_mem_nhds (hF3 _ (hsl n)))] with m hm
    exact (hb _ _ hm).le
  have hrad : ∀ᶠ n in atTop, ‖(e (s l n)).val.2‖ = 1 := by
    have h3 : edge < ofOmegaOne l := strictMono_ofOmegaOne (hl.succ_lt hl.bot_lt)
    rw [hhl] at hht
    filter_upwards [hht.eventually (lt_mem_nhds h3)] with n hn
    exact (e (s l n)).property.trans (rad_eq_one hn.le)
  rw [hhl] at hht
  refine hu' l (fun n ↦ ?_) ?_ ?_ ⟨coord (succ l) (e l), ?_⟩
  · rw [hdec _ (hsl n)]
    exact hlt n
  · exact hht.congr fun n ↦ by rw [hdec _ (hsl n)]; rfl
  · filter_upwards [hrad] with n hn
    rwa [hdec _ (hsl n)]
  · have h3 : height (e l) < ofOmegaOne (succ l) := by
      rw [hhl]
      exact strictMono_ofOmegaOne (lt_succ l)
    exact ((continuousAt_coord hu h3).tendsto.comp het).congr fun n ↦ by
      rw [hdec _ (hsl n)]
      rfl

/-- Under the diamond principle some simply connected surface which is not compact and in which the
closures of countable sets are compact has no closed copy of the space of countable ordinals. -/
public theorem not_op2461 (h : Diamond) :
    ¬ EncyclopediaAndHandbook.SimplyConnectedOmegaBoundedSurfaceContainsOmegaOne := by
  intro hP
  obtain ⟨d⟩ := h
  obtain ⟨u, hu, hne⟩ := exists_plane_without d
  have := t2Space hu
  have : CompactSpace (EncyclopediaAndHandbook.UnitSphere 1) :=
    isCompact_iff_compactSpace.1 (isCompact_unitSphere 1)
  exact hne (hP (Plane u) ⟨t2Space hu, exists_plane hu⟩
    ⟨pathConnectedSpace hu, fun f hf ↦ exists_homotopy hu hf⟩
    (fun C hC ↦ isCompact_closure hu hC) not_compactSpace)

/-- The diamond principle holds in a model of ZFC. -/
@[expose] public noncomputable def diamondConsistent : Forcing.ConsistentWithZFC Diamond :=
  Forcing.diamondIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Resolved.TwistedPlane
