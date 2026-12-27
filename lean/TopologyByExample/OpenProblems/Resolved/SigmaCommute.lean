/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.BadRows
import TopologyByExample.OpenProblems.Resolved.SigmaMoscow
import TopologyByExample.OpenProblems.Resolved.SigmaLaw
import TopologyByExample.Theorems.Consolidated.GeneralLayer011

/-!
# Dieudonné completion need not commute with the countable power of a PT-group

For TBE-OP-4578 the PT hypothesis is on each factor. We use the same countably
tight abelian group H in every factor. A function on the power reads just
three coordinates. One supplies the translating element of the Σ-product,
the other two the point of H² to translate. Since the Σ-product has compact
closure in μH, a continuous extension over (μH)^ℕ would control all these
translations at once. This contradicts the clopen witness in `BadRows`.

This argument does not apply under an additional PT hypothesis on the product
itself. We use David R. MacIver's fine uniformity construction and the results
of Lucas Wiman and Deklan Webster on Σ-products and countably tight groups
credited in the imported files.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Topology UniformSpace
open TopologyByExample.OpenProblems.RecentProgress2
open TopologyByExample.OpenProblems.Solutions.DieudonneComplete

namespace TopologyByExample.OpenProblems.Resolved.Amplifier

/-- Completing the fine uniformity gives a Dieudonné completion. -/
public theorem has_completion (X : Type) [TopologicalSpace X] [T35Space X] :
    ∃ (M : Type) (_ : TopologicalSpace M) (e : X → M), IsDieudonneCompletion X M e := by
  let _ : UniformSpace X :=
    (fineUniformSpace X).replaceTopology (toTopologicalSpace_fineUniformSpace X).symm
  have : T35Space (Completion X) := {}
  refine ⟨Completion X, inferInstance, (↑),
    ⟨inferInstance, inferInstance, rfl, inferInstance⟩,
    (Completion.isUniformEmbedding_coe X).isEmbedding, Completion.denseRange_coe, ?_⟩
  rintro Y _ f ⟨ht, u, rfl, hc⟩ hf
  have hu : UniformContinuous f := uniformContinuous_of_continuous_fineUniformSpace hf
  exact ⟨Completion.extension f, Completion.continuous_extension, Completion.extension_coe hu⟩

/-- Use three coordinates of the countable power. The first coordinate varies in
a copy of the Σ-product. Its closure in the first completed factor is compact. -/
private theorem no_power {G I M : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [TopologicalSpace M] (h : Bad G I)
    (e : G × S I → M) (he : IsDieudonneCompletion (G × S I) M e) :
    ¬ IsDieudonneCompletion (ℕ → G × S I) (ℕ → M) (fun x n ↦ e (x n)) := by
  intro hp
  obtain ⟨A, ha, hout, hin⟩ := h
  let H := G × S I
  let k (s : S I) := e (1, s)
  have hk : Continuous k := he.2.1.continuous.comp (continuous_const.prodMk continuous_id)
  let t (x : ℕ → H) : H × H := ((1, (x 0).2), (1, 1)) * (x 1, x 2)
  have ht : Continuous t :=
    ((continuous_const.prodMk (continuous_apply 0).snd).prodMk continuous_const).mul
      ((continuous_apply 1).prodMk (continuous_apply 2))
  let f := A.indicator (fun _ ↦ (1 : ℝ))
  have hf : Continuous f := ha.continuous_indicator continuous_const
  obtain ⟨F, hF, hFe⟩ := hp.2.2.2 ℝ (f ∘ t)
    ⟨inferInstance, inferInstance, rfl, inferInstance⟩ (hf.comp ht)
  let r (p : M × (H × H)) : ℕ → M
    | 0 => p.1
    | 1 => e p.2.1
    | _ + 2 => e p.2.2
  have hr : Continuous r := by
    refine continuous_pi fun n ↦ ?_
    match n with
    | 0 => exact continuous_fst
    | 1 => exact he.2.1.continuous.comp continuous_snd.fst
    | _ + 2 => exact he.2.1.continuous.comp continuous_snd.snd
  have val (s : S I) (g : H × H) :
      F (r (k s, g)) = f (((1, s), (1, 1)) * g) := by
    let x : ℕ → H
      | 0 => (1, s)
      | 1 => g.1
      | _ + 2 => g.2
    have hx : r (k s, g) = fun n ↦ e (x n) := by
      funext n
      match n with
      | 0 | 1 | _ + 2 => rfl
    rw [hx, hFe]
    rfl
  let d (p : M × (H × H)) := F (r p) - F (r (p.1, 1))
  have hd : Continuous d := (hF.comp hr).sub
    ((hF.comp hr).comp (continuous_fst.prodMk continuous_const))
  have hs : closure (range k) ×ˢ ({1} : Set (H × H)) ⊆ d ⁻¹' Iio 1 := by
    rintro ⟨m, g⟩ ⟨-, hg⟩
    obtain rfl : g = 1 := hg
    change F (r (m, 1)) - F (r (m, 1)) < 1
    simp
  obtain ⟨_, V, -, hv, hu, h1, hsub⟩ := generalized_tube_lemma
    (compact_closure he.1.2 k hk) isCompact_singleton (isOpen_Iio.preimage hd) hs
  obtain ⟨g, hg, s, hsg⟩ := hin V (hv.mem_nhds (h1 (mem_singleton _)))
  have hlt : F (r (k s, g)) - F (r (k s, 1)) < 1 :=
    hsub (show (k s, g) ∈ _ ×ˢ V from ⟨hu (subset_closure (mem_range_self _)), hg⟩)
  rw [val, val, mul_one] at hlt
  simp [f, indicator_of_notMem (hout s), indicator_of_mem hsg] at hlt

/-- TBE-OP-4578. The factors are identical countably tight Hausdorff abelian groups. -/
public theorem op4578 : ¬ ArhangelskiiCountableProductPTGroupDieudonneCommutes := by
  intro h
  obtain ⟨G, I, _, _, _, _, _, hb⟩ := bad_example
  have : CountablyTightSpace (G × S I) := tight
  let _ : UniformSpace (G × S I) := IsTopologicalGroup.rightUniformSpace (G × S I)
  have : T35Space (G × S I) := {}
  obtain ⟨M, _, e, he⟩ := has_completion (G × S I)
  exact no_power hb e he (h (fun _ ↦ G × S I) (fun _ ↦ M) (fun _ ↦ e)
    (fun _ ↦ pt_of_moscow moscow_of_tight) (fun _ ↦ he))

end TopologyByExample.OpenProblems.Resolved.Amplifier
