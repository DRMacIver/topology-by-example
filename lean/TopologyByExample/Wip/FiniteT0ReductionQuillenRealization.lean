/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.McCordLift

/-!
# Homotopies on finite order realizations

The relative lift through McCord's comparison lifts finite-space homotopies between
specified maps on order realizations. This lifts homotopy equivalences and
contractibility from finite spaces to their order realizations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.McCord.Realization

universe u v

variable {α : Type u} {β : Type v} [PartialOrder α] [Fintype α] [PartialOrder β] [Fintype β]

/-- The metric induced by the ambient space of barycentric coordinates. -/
abbrev coordinateMetric : MetricSpace (Realization α) :=
  (MetricSpace.induced Subtype.val Subtype.val_injective inferInstance).replaceTopology rfl

/-- Homotopies of maps to the finite space lift between any given lifts of their
endpoints, provided the domain is metrizable. -/
theorem homotopic_of_comparison {X : Type v} [MetricSpace X] {p q : C(X, Realization α)}
    (h : (comparison.comp p).Homotopic (comparison.comp q)) : p.Homotopic q := by
  classical
  obtain ⟨H⟩ := h
  let A₀ : Set (I × X) := Prod.fst ⁻¹' {0}
  let A₁ : Set (I × X) := Prod.fst ⁻¹' {1}
  have hc₀ : IsClosed A₀ := isClosed_singleton.preimage continuous_fst
  have hc₁ : IsClosed A₁ := isClosed_singleton.preimage continuous_fst
  let L (t : I × X) : Realization α := if t.1 = 0 then p t.2 else q t.2
  have h₀ (t : I × X) (ht : t ∈ A₀) : L t = p t.2 := by simp [L, show t.1 = 0 from ht]
  have h₁ (t : I × X) (ht : t ∈ A₁) : L t = q t.2 :=
    by simp [L, show t.1 = 1 from ht]
  have hL : ContinuousOn L (A₀ ∪ A₁) :=
    ((p.continuous.comp continuous_snd).continuousOn.congr h₀).union_of_isClosed
      ((q.continuous.comp continuous_snd).continuousOn.congr h₁) hc₀ hc₁
  let g : C((A₀ ∪ A₁ : Set (I × X)), Realization α) :=
    ⟨fun t ↦ L t.val, continuousOn_iff_continuous_domRestrict.mp hL⟩
  have hg : comparison.comp g = H.toContinuousMap.restrict (A₀ ∪ A₁) := by
    ext t
    obtain ⟨t, ht⟩ := t
    change comparison (L t) = H t
    rcases ht with ht | ht
    · rw [h₀ _ ht]
      exact (H.apply_zero t.2).symm.trans (congrArg H (Prod.ext (Eq.symm ht) rfl))
    · rw [h₁ _ ht]
      exact (H.apply_one t.2).symm.trans (congrArg H (Prod.ext (Eq.symm ht) rfl))
  obtain ⟨K, _, hK⟩ := exists_lift_metric_relative (hc₀.union hc₁) H.toContinuousMap g hg
  have hK' (t : I × X) (ht : t ∈ A₀ ∪ A₁) : K t = L t :=
    DFunLike.congr_fun hK ⟨t, ht⟩
  exact ⟨{
    toContinuousMap := K
    map_zero_left := fun t ↦ (hK' _ (Or.inl rfl)).trans (h₀ _ rfl)
    map_one_left := fun t ↦ (hK' _ (Or.inr rfl)).trans (h₁ _ rfl) }⟩

open ContinuousMap in
/-- A homotopy equivalence of finite posets with their upper-set topologies
gives a homotopy equivalence of the order realizations. -/
def homotopyEquivOfUpperSet (e : WithUpperSet α ≃ₕ WithUpperSet β) :
    Realization α ≃ₕ Realization β := by
  let : MetricSpace (Realization α) := coordinateMetric
  let : MetricSpace (Realization β) := coordinateMetric
  let F := (exists_lift_metric (e.toFun.comp comparison)).choose
  let G := (exists_lift_metric (e.invFun.comp comparison)).choose
  have hF : comparison.comp F = e.toFun.comp comparison :=
    (exists_lift_metric (e.toFun.comp comparison)).choose_spec
  have hG : comparison.comp G = e.invFun.comp comparison :=
    (exists_lift_metric (e.invFun.comp comparison)).choose_spec
  refine ⟨F, G, homotopic_of_comparison ?_, homotopic_of_comparison ?_⟩
  · have hL := e.left_inv.comp (.refl (comparison (α := α)))
    have hEq : comparison.comp (G.comp F) = (e.invFun.comp e.toFun).comp comparison := by
      ext x
      exact (DFunLike.congr_fun hG (F x)).trans
        (congrArg e.invFun (DFunLike.congr_fun hF x))
    have hId : comparison.comp (ContinuousMap.id (Realization α)) = comparison := by
      ext x
      rfl
    exact (congrArg₂ ContinuousMap.Homotopic hEq hId).mpr hL
  · have hR := e.right_inv.comp (.refl (comparison (α := β)))
    have hEq : comparison.comp (F.comp G) = (e.toFun.comp e.invFun).comp comparison := by
      ext x
      exact (DFunLike.congr_fun hF (G x)).trans
        (congrArg e.toFun (DFunLike.congr_fun hG x))
    have hId : comparison.comp (ContinuousMap.id (Realization β)) = comparison := by
      ext x
      rfl
    exact (congrArg₂ ContinuousMap.Homotopic hEq hId).mpr hR

/-- A contractible finite upper-set space has contractible order realization. -/
theorem contractibleSpace_of_upperSet [ContractibleSpace (WithUpperSet α)] :
    ContractibleSpace (Realization α) := by
  let : MetricSpace (Realization α) := coordinateMetric
  obtain ⟨b, hb⟩ := id_nullhomotopic (WithUpperSet α)
  let w : Realization α := vertex (WithUpperSet.ofUpperSet b)
  refine (contractible_iff_id_nullhomotopic _).2 ⟨w, homotopic_of_comparison ?_⟩
  have hcomp : comparison.comp (ContinuousMap.const (Realization α) w) =
      (ContinuousMap.const (WithUpperSet α) b).comp comparison := by
    ext z
    exact comparison_vertex _
  have hId : comparison.comp (ContinuousMap.id (Realization α)) = comparison := by
    ext x
    rfl
  exact (congrArg₂ ContinuousMap.Homotopic hId hcomp).mpr
    (by simpa only [ContinuousMap.id_comp] using hb.comp (.refl (comparison (α := α))))

assert_standard_axioms homotopic_of_comparison
assert_standard_axioms homotopyEquivOfUpperSet
assert_standard_axioms contractibleSpace_of_upperSet

end TopologyByExample.McCord.Realization
