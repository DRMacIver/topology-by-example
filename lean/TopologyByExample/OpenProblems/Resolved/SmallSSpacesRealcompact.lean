/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation
import TopologyByExample.OpenProblems.Resolved.SmallSSpacesPlank
import TopologyByExample.OpenProblems.Resolved.SmallSSpaces

/-!
# Realcompact spaces from an S-space

The graph of an injection of a small S-space into the real line remains
hereditarily separable. Its projection onto the original space witnesses
failure of the Lindelöf property, while the projection into the real line
makes it submetrizable and hence, at this cardinality, realcompact.

For the questions about perfect normality and hereditary Lindelöfness, use
the Lindelöf Boolean cube image with a non-Gδ point instead.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SmallSSpaces

open FrontierMined

/-- A realcompact S-space exists if and only if a regular S-space exists. -/
public theorem op7156_iff_op7086 : Curated100Frontier7156 ↔ Curated100Frontier7086 := by
  constructor
  · intro h
    obtain ⟨X, t, hs, hc, hz, hu, hm⟩ := small_of_op7156 h
    obtain ⟨e⟩ : Nonempty (X ↪ ℝ) := by rw [← Cardinal.le_def, Cardinal.mk_real]; exact hm
    let G := range fun x : X ↦ (x, e x)
    let f : G → ℝ := fun z ↦ z.val.2
    have hf : Continuous f := continuous_snd.comp continuous_subtypeVal
    have hi : Function.Injective f := by
      rintro ⟨_, x, rfl⟩ ⟨_, y, rfl⟩ hxy
      have he : x = y := e.injective hxy
      subst y
      rfl
    have : SubmetrizableSpace G := by
      refine ⟨_, continuous_iff_le_induced.mp hf, ?_⟩
      let : TopologicalSpace G := induced f inferInstance
      exact (IsEmbedding.induced hi).metrizableSpace
    have : HereditarilySeparableSpace (X × ℝ) :=
      CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right
    refine ⟨G, inferInstance, HereditarilySeparableSpace.subtype G, ?_, fun _ ↦ ?_⟩
    · apply
        realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
      exact (Cardinal.mk_range_le.trans hm).trans (Cardinal.cantor _).le
    · have : LindelofSpace X := LindelofSpace.of_continuous_surjective
        (f := fun z : G ↦ z.val.1) (continuous_fst.comp continuous_subtypeVal)
        (fun x ↦ ⟨⟨(x, e x), mem_range_self x⟩, rfl⟩)
      exact not_countable (α := X) LocallyCountableSpace.countable
  · rintro ⟨X, t, hs, hr, hl⟩
    exact ⟨X, t, hs, inferInstance, hl⟩

private theorem not_perfectlyNormal {X : Type} [TopologicalSpace X] [T1Space X] {p : X}
    (hp : ∀ N : ℕ → Set X, (∀ n, N n ∈ 𝓝 p) → ∃ y, y ≠ p ∧ ∀ n, y ∈ N n) :
    ¬ PerfectlyNormalSpace X := by
  intro _
  obtain ⟨U, ho, hu⟩ := isGδ_iff_eq_iInter_nat.mp (isClosed_singleton (x := p)).isGδ
  have hm : p ∈ ⋂ i, U i := hu ▸ mem_singleton p
  obtain ⟨y, hne, hy⟩ := hp U fun i ↦ (ho i).mem_nhds (mem_iInter.mp hm i)
  exact hne (mem_singleton_iff.mp (hu.symm ▸ mem_iInter.mpr hy : y ∈ ({p} : Set X)))

/-- A realcompact hereditarily separable space failing perfect normality. -/
public theorem op7717_iff_op7156 : Curated100Frontier7717 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, hs, hr, hn⟩
    exact of_not_perfectlyNormal hn
  · intro h
    obtain ⟨Y, t, ht, hz, hl, hs, p, hp⟩ := pointed_of_op7156 h
    exact ⟨Y, t, hs, realcompactSpace_of_lindelofSpace, not_perfectlyNormal hp⟩

/-- A realcompact hereditarily separable space failing hereditary Lindelöfness. -/
public theorem op7877_iff_op7156 : Curated100Frontier7877 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, hs, hr, hn⟩
    by_contra h
    exact hn (hereditarilyLindelofSpace_of_forall_lindelofSpace fun S ↦
      Classical.byContradiction fun hl ↦ h
        ⟨S, inferInstance, HereditarilySeparableSpace.subtype S, inferInstance, hl⟩)
  · intro h
    obtain ⟨Y, t, ht, hz, hl, hs, p, hp⟩ := pointed_of_op7156 h
    exact ⟨Y, t, hs, realcompactSpace_of_lindelofSpace, fun _ ↦
      not_perfectlyNormal hp perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace⟩

/-- A fully normal hereditarily separable space failing perfect normality. -/
public theorem op7835_iff_op7156 : Curated100Frontier7835 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, ⟨hf, ht⟩, hs, hn⟩
    have : RegularSpace X := regularSpace_of_t1Space_of_normalSpace
    exact of_not_perfectlyNormal hn
  · intro h
    obtain ⟨Y, t, ht, hz, hl, hs, p, hp⟩ := pointed_of_op7156 h
    have : ParacompactSpace Y := paracompactSpace_of_regularSpace_of_lindelofSpace
    exact ⟨Y, t, ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, ht⟩, hs,
      not_perfectlyNormal hp⟩

end TopologyByExample.OpenProblems.Resolved.SmallSSpaces
