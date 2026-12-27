/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import TopologyByExample.OpenProblems.Resolved.RouteSelections
import Mathlib.Tactic

/-!
# Hyperspaces of semi-Kelley continua are contractible

For every semi-Kelley continuum `X`, the hyperspace `C(X)` of the subcontinua of `X` is
contractible. This answers a question of J. J. Charatonik and W. J. Charatonik.

There are continuous paths `f (x, ·)` of continua from `{x}` to `X` which contain `x` and depend
continuously on `x`. The contraction maps `(K, t)` to the union of the sets `f (x, t)` with
`x ∈ K`. This union is connected, since it contains `K` and every `f (x, t)` meets `K`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SemiKelley

section Contraction

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- The union of the sets `f (x, t)` over the points `x` of `K`. -/
private def spread {f : X × I → NonemptyCompacts X} (hf : Continuous f)
    (p : NonemptyCompacts X × I) : NonemptyCompacts X where
  carrier := {y | ∃ x ∈ p.1, y ∈ f (x, p.2)}
  isCompact' := by
    have h1 : IsClosed {q : X × X | q.1 ∈ p.1 ∧ ({q.2} : NonemptyCompacts X) ≤ f (q.1, p.2)} :=
      (p.1.isCompact.isClosed.preimage continuous_fst).inter
        (isClosed_le (NonemptyCompacts.continuous_singleton.comp continuous_snd) (by fun_prop))
    convert! h1.isCompact.image continuous_snd using 1
    ext y
    constructor
    · rintro ⟨x, hx, hy⟩
      refine ⟨(x, y), ⟨hx, fun z hz ↦ ?_⟩, rfl⟩
      obtain rfl : z = y := hz
      exact hy
    · rintro ⟨⟨x, z⟩, ⟨hx, hz⟩, rfl⟩
      exact ⟨x, hx, hz (mem_singleton z)⟩
  nonempty' := by
    obtain ⟨x, hx⟩ := p.1.nonempty
    obtain ⟨y, hy⟩ := (f (x, p.2)).nonempty
    exact ⟨y, x, hx, hy⟩

private theorem mem_spread {f : X × I → NonemptyCompacts X} {hf : Continuous f}
    {p : NonemptyCompacts X × I} {y : X} : y ∈ spread hf p ↔ ∃ x ∈ p.1, y ∈ f (x, p.2) := .rfl

private theorem continuous_spread {f : X × I → NonemptyCompacts X} (hf : Continuous f) :
    Continuous (spread hf) := by
  refine Metric.continuous_iff.2 fun p ε hε ↦ ?_
  obtain ⟨δ, hδ, h⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hf) (ε / 2) (half_pos hε)
  have key {q q' : NonemptyCompacts X × I} (hq : dist q q' < δ) :
      Near (ε / 2) (spread hf q) (spread hf q') := by
    rintro z ⟨x, hx, hz⟩
    have h1 : dist q.1 q'.1 ≤ dist q q' := le_max_left _ _
    have h2 : dist q.2 q'.2 ≤ dist q q' := le_max_right _ _
    obtain ⟨x', hx', hxx⟩ := ((dist_le_iff dist_nonneg).1 h1).1 x hx
    have h3 : dist (x, q.2) (x', q'.2) < δ := max_lt (hxx.trans_lt hq) (h2.trans_lt hq)
    obtain ⟨w, hw, hzw⟩ := ((dist_le_iff (half_pos hε).le).1 (h h3).le).1 z hz
    exact ⟨w, ⟨x', hx', hw⟩, hzw⟩
  refine ⟨δ, hδ, fun q hq ↦ ((dist_le_iff (half_pos hε).le).2 ⟨key hq, key ?_⟩).trans_lt
    (half_lt_self hε)⟩
  rwa [dist_comm]

private theorem exists_contraction [ConnectedSpace X] (hX : IsSemiKelley X) :
    ∃ H : NonemptyCompacts X × I → NonemptyCompacts X, Continuous H ∧
      (∀ K ∈ Continua X, ∀ t, H (K, t) ∈ Continua X) ∧ (∀ K, H (K, 0) = K) ∧
      ∀ K, H (K, 1) = ⊤ := by
  obtain ⟨f, hf, hfx, hf0, hf1⟩ := exists_selection hX
  refine ⟨spread hf, continuous_spread hf, fun K hK t ↦ ?_, fun K ↦ ?_, fun K ↦ ?_⟩
  · obtain ⟨x₀, hx₀⟩ := K.nonempty
    refine isPreconnected_of_forall x₀ ?_
    rintro y ⟨x, hx, hy⟩
    refine ⟨K ∪ f (x, t), ?_, Or.inl hx₀, Or.inr hy,
      IsPreconnected.union x hx (hfx x t).2 hK (hfx x t).1⟩
    rintro z (hz | hz)
    · exact ⟨z, hz, (hfx z t).2⟩
    · exact ⟨x, hx, hz⟩
  · ext y
    refine mem_spread.trans ⟨?_, fun hy ↦ ⟨y, hy, (hfx y 0).2⟩⟩
    rintro ⟨x, hx, hy⟩
    rw [hf0] at hy
    obtain rfl : y = x := hy
    exact hx
  · obtain ⟨x, hx⟩ := K.nonempty
    refine top_le_iff.1 fun y _ ↦ ⟨x, hx, ?_⟩
    rw [hf1]
    exact mem_univ y

end Contraction

section Transfer

variable {X : Type} [MetricSpace X]

/-- The two models of the hyperspace of subcontinua have the same points. -/
private def modelEquiv [CompactSpace X] : Continua X ≃ SubcontinuumHyperspace X where
  toFun K := ⟨⟨K.val, K.val.isCompact.isClosed, K.val.nonempty⟩, K.val.nonempty, K.property⟩
  invFun K := ⟨⟨⟨K.val.val, K.val.property.1.isCompact⟩, K.val.property.2⟩, K.property.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

private theorem continuous_modelEquiv [CompactSpace X] : Continuous (modelEquiv (X := X)) := by
  refine Continuous.subtype_mk (continuous_generateFrom_iff.2 ?_) _
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · exact (NonemptyCompacts.isOpen_subsets_of_isOpen hU).preimage continuous_subtypeVal
  · exact (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU).preimage continuous_subtypeVal

/-- The two models of the hyperspace of subcontinua are homeomorphic. -/
private noncomputable def model [CompactSpace X] : Continua X ≃ₜ SubcontinuumHyperspace X :=
  haveI : CompactSpace (Continua X) := isCompact_iff_compactSpace.1 isClosed_continua.isCompact
  continuous_modelEquiv.homeoOfEquivCompactToT2

private theorem coe_model [CompactSpace X] (K : Continua X) :
    (model K).val.val = (K.val : Set X) := rfl

private theorem coe_model_symm [CompactSpace X] (K : SubcontinuumHyperspace X) :
    ((model.symm K).val : Set X) = K.val.val := by
  rw [← coe_model, Homeomorph.apply_symm_apply]

private theorem isSemiKelley [CompactSpace X]
    (hX : PearlTopologyProceedings1.IsSemiKelleyContinuum X) : IsSemiKelley X := by
  intro K hK M₁ M₂ h₁ h₂
  have key {M : NonemptyCompacts X} (h : IsMaxLimit K M) : ∃ hM : M ∈ Continua X,
      ((model ⟨M, hM⟩).val.val ⊆ (model ⟨K, hK⟩).val.val ∧ ∃ s : ℕ → SubcontinuumHyperspace X,
        Tendsto s atTop (𝓝 (model ⟨M, hM⟩))) ∧
      ∃ s : ℕ → SubcontinuumHyperspace X, Tendsto s atTop (𝓝 (model ⟨M, hM⟩)) ∧
        ∀ (s' : ℕ → SubcontinuumHyperspace X) (M' : SubcontinuumHyperspace X),
          (∀ n, (s n).val.val ⊆ (s' n).val.val) → Tendsto s' atTop (𝓝 M') →
          M'.val.val ⊆ (model ⟨K, hK⟩).val.val → M' = model ⟨M, hM⟩ := by
    obtain ⟨hMK, s, hs, hsM, hmax⟩ := h
    have hM : M ∈ Continua X := isClosed_continua.mem_of_tendsto hsM (.of_forall hs)
    have h1 : Tendsto (fun n ↦ model ⟨s n, hs n⟩) atTop (𝓝 (model ⟨M, hM⟩)) :=
      (model.continuous.tendsto _).comp (tendsto_subtype_rng.2 hsM)
    refine ⟨hM, ⟨hMK, _, h1⟩, _, h1, fun s' M' hss hs' hM' ↦ ?_⟩
    have h2 : (model.symm M').val = M := by
      refine hmax (fun n ↦ (model.symm (s' n)).val) _ (fun n ↦ (model.symm (s' n)).property)
        (fun n ↦ ?_) ((continuous_subtypeVal.tendsto _).comp
          ((model.symm.continuous.tendsto M').comp hs')) ?_
      · intro x hx
        have h3 : x ∈ ((model.symm (s' n)).val : Set X) := by
          rw [coe_model_symm]
          exact hss n hx
        exact h3
      · intro x hx
        have h3 : x ∈ ((model.symm M').val : Set X) := hx
        rw [coe_model_symm] at h3
        exact hM' h3
    rw [← model.apply_symm_apply M']
    exact congrArg model (Subtype.ext h2)
  obtain ⟨hM₁, h₁⟩ := key h₁
  obtain ⟨hM₂, h₂⟩ := key h₂
  exact hX.2 (model ⟨K, hK⟩) (model ⟨M₁, hM₁⟩) (model ⟨M₂, hM₂⟩) h₁ h₂

end Transfer

/-- The hyperspace of subcontinua of a semi-Kelley continuum is contractible. -/
public theorem op4476 :
    PearlTopologyProceedings1.PearlP49SemiKelleyContinuumHyperspaceContract := by
  intro X _ hX
  have := hX.1.2
  let : MetricSpace X := metrizableSpaceMetric X
  have : CompactSpace X := hX.1.1.2.1
  have : ConnectedSpace X := hX.1.1.2.2.1
  obtain ⟨H, hH, hHc, hH0, hH1⟩ := exists_contraction (isSemiKelley hX)
  have htop : (⊤ : NonemptyCompacts X) ∈ Continua X := isPreconnected_univ
  refine ⟨model ⟨⊤, htop⟩, fun p ↦ model ⟨H ((model.symm p.1).val, p.2),
    hHc _ (model.symm p.1).property p.2⟩, ?_, fun K ↦ ?_, fun K ↦ ?_⟩
  · exact model.continuous.comp (Continuous.subtype_mk (hH.comp (by fun_prop)) _)
  · rw [← model.symm.injective.eq_iff, model.symm_apply_apply]
    exact Subtype.ext (hH0 _)
  · exact congrArg model (Subtype.ext (hH1 _))

end TopologyByExample.OpenProblems.Resolved.SemiKelley
