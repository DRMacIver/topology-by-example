/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinActive
public import TopologyByExample.Spaces.LeptinRecover

/-!
# The bidual has the product topology of discrete rows

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP

variable {I J : Type}

/-- Convergence in the bidual is eventual agreement on each whole row. -/
theorem convergence {D : Type} {l : Filter D} {u : D → Bidual I J} {Φ : Bidual I J} :
    Tendsto u l (𝓝 Φ) ↔ ∀ j, ∀ᶠ d in l, recover (u d) j = recover Φ j := by
  refine ⟨fun h j ↦ h (row_neighbourhood Φ j), fun h ↦ ?_⟩
  apply (ContinuousMonoidHom.isInducing_toContinuousMap _ _).tendsto_nhds_iff.mpr
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hk U _ hu
  filter_upwards [(active_compact hk).eventually_all.mpr (fun j _ ↦ h j)] with d hd χ hc
  change u d χ ∈ U
  have he : χ (recover (u d)) = χ (recover Φ) :=
    active_agree χ _ _ fun j hj ↦ hd j (mem_iUnion₂.mpr ⟨χ, hc, hj⟩)
  change evaluation (recover (u d)) χ = evaluation (recover Φ) χ at he
  rw [evaluation_recover, evaluation_recover] at he
  exact he.symm ▸ hu hc

/-- For finitely many rows the bidual is discrete. -/
theorem bidual_discrete [Finite J] : DiscreteTopology (Bidual I J) := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro Φ
  apply isOpen_iff_mem_nhds.mpr
  intro Ψ hΨ
  have he : Ψ = Φ := hΨ
  subst Ψ
  have h := convergence.mp (show Tendsto id (𝓝 Φ) (𝓝 Φ) from tendsto_id)
  filter_upwards [eventually_all.mpr h] with Ψ hΨ
  exact Function.LeftInverse.injective evaluation_recover (funext hΨ)

/-- Testing just one compact set of signs prevents continuity
of the evaluation homomorphism. -/
theorem not_continuous [Nonempty J] [Uncountable I] :
    ¬Continuous (evaluation (I := I) (J := J)) := by
  intro hc
  let j := Classical.arbitrary J
  obtain ⟨R, A, ha, hs⟩ := small
    (hc.continuousAt.preimage_mem_nhds (row_neighbourhood (evaluation 1) j))
  obtain ⟨i, hi⟩ : ∃ i, i ∉ A := by
    by_contra! hn
    exact not_countable_univ (α := I) ((eq_univ_of_forall hn) ▸ ha)
  let x : Power I J := fun _ ↦ ⟨{i}, finite_singleton i⟩
  have h : x ∈ window 1 R A :=
    fun _ _ a h ↦ ⟨fun e ↦ (hi ((show a = i from e) ▸ h)).elim, fun h' ↦ h'.elim⟩
  have he : recover (evaluation x) j = recover (evaluation 1) j := hs h
  rw [recover_evaluation, recover_evaluation] at he
  have hi' : i ∈ (x j).val := rfl
  rw [he] at hi'
  exact hi'

end TopologyByExample.Leptin
