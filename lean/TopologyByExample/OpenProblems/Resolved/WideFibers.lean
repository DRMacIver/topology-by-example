/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Spaces.WideLindelof
import TopologyByExample.Spaces.RealExtensions
import TopologyByExample.Theorems.LeafBundle009
import TopologyByExample.Theorems.SparseTwin042

/-!
# Hereditarily Lindelöf spaces of large weight under CH

The row space of the wide matrix has a clopen basis. To obtain a submetrizable
example, code each point by a real and replace it by all sequences eventually
equal to that real. In the product with the space of sequences, projection to
the original space is open because the allowed sequences are dense in every fiber.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Cardinal TopologicalSpace Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.WideFibers

/-- TBE-OP-9492. The rows lie in a product of two-point discrete spaces. -/
theorem zero (ch : continuum.{0} = ℵ₁) : FrontierMined.Curated100Frontier9492 := by
  have : ZeroDimensionalSpace WideLindelof.Row :=
    Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  exact ⟨WideLindelof.Space ch, inferInstance, inferInstance,
    zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal, WideLindelof.large ch⟩

variable {X : Type} [TopologicalSpace X] (e : X ↪ ℝ)

private abbrev carrier := {p : X × (ℕ → ℝ) | ∀ᶠ n in cofinite, p.2 n = e p.1}

private theorem project : IsOpenQuotientMap (fun p : carrier e ↦ p.val.1) := by
  refine ⟨fun x ↦ ⟨⟨(x, fun _ ↦ e x), by simp [carrier]⟩, rfl⟩,
    continuous_fst.comp continuous_subtypeVal, ?_⟩
  intro U hu
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  apply isOpen_iff_forall_mem_open.mpr
  rintro _ ⟨p, hp, rfl⟩
  obtain ⟨A, B, ha, hb, hx, hy, hs⟩ := isOpen_prod_iff.mp hv p.val.1 p.val.2 hp
  obtain ⟨F, u, hF, hu⟩ := isOpen_pi_iff.mp hb p.val.2 hy
  refine ⟨A, ?_, ha, hx⟩
  intro x h
  let y : ℕ → ℝ := fun n ↦ if n ∈ F then p.val.2 n else e x
  have hmem : (x, y) ∈ carrier e := by
    filter_upwards [F.finite_toSet.compl_mem_cofinite] with n hn
    exact ite_eq_right hn
  refine ⟨⟨(x, y), hmem⟩, hs ⟨h, hu ?_⟩, rfl⟩
  intro n hn
  change y n ∈ u n
  rw [show y n = p.val.2 n from ite_eq_left (show n ∈ F from hn)]
  exact (hF n hn).2

private theorem submetric : SubmetrizableSpace (carrier e) := by
  apply RealExtension.submetrizableSpace_of_continuous_injective
    (f := fun p : carrier e ↦ p.val.2) (continuous_snd.comp continuous_subtypeVal)
  intro p q h
  refine Subtype.ext (Prod.ext (e.injective ?_) h)
  have hp : ∀ᶠ n in cofinite, p.val.2 n = e p.val.1 := p.property
  have hq : ∀ᶠ n in cofinite, q.val.2 n = e q.val.1 := q.property
  obtain ⟨n, hn, hm⟩ := (hp.and hq).exists
  exact hn.symm.trans ((congrFun h n).trans hm)

/-- TBE-OP-8976. The second projection provides a continuous injection into sequence space. -/
theorem sub (ch : continuum.{0} = ℵ₁) : FrontierMined.Curated100Frontier8976 := by
  let X := WideLindelof.Space ch
  have he : #X ≤ #ℝ := mk_range_le.trans_eq
    (WideLindelof.mk_index.trans (ch.symm.trans mk_real.symm))
  obtain ⟨e⟩ := he
  have : HereditarilyLindelofSpace (X × (ℕ → ℝ)) :=
    SatW1.hereditarilyLindelofSpace_prod_of_secondCountable
  refine ⟨carrier e, inferInstance, inferInstance, submetric e, fun h ↦ ?_⟩
  obtain ⟨B, hb, hc⟩ := h.out
  exact WideLindelof.large ch ⟨_, (project e).isTopologicalBasis hb, mk_image_le.trans hc⟩

/-- TBE-OP-10104. The hereditarily Lindelöf example is in particular Lindelöf. -/
public theorem lindelof (ch : continuum.{0} = ℵ₁) : FrontierMined.Curated100Frontier10104 := by
  obtain ⟨X, t, hl, hs, hw⟩ := sub ch
  exact ⟨X, t, inferInstance, hs, hw⟩

end TopologyByExample.OpenProblems.Resolved.WideFibers
