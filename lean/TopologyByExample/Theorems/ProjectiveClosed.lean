/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveImplications
public import TopologyByExample.Operators.StrategicMenger
import TopologyByExample.Theorems.DeltaSelection
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UrysohnsLemma

/-!
# Projective properties on closed Gδ subspaces

Embed a separable metrizable image of the subspace in a countable product
of lines and extend the coordinates by Tietze. Extra coordinates recording
membership in the subspace realize the desired image as a closed subspace
of a separable metrizable image of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Projectively

open CoverGames SelectionPrinciples

/-- The property tested in the range passes to closed subspaces. -/
@[expose] def ClosedHereditary (P : ∀ Y : Type, [TopologicalSpace Y] → Prop) : Prop :=
  ∀ {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] {f : Y → Z},
    IsClosedEmbedding f → P Z → P Y

/-- Closed subsets of σ-compact spaces are σ-compact. -/
theorem sigmaCompact_closed : ClosedHereditary @SigmaCompactSpace :=
  fun hf _ ↦ hf.sigmaCompactSpace

/-- Closed subspaces inherit the Menger property. -/
theorem menger_closed : ClosedHereditary (fun Y _ ↦ Wins .point .fin .sequence Y) :=
  fun hf h ↦ SumMenger.closed hf h

/-- Closed subspaces inherit the Rothberger property. -/
theorem rothberger_closed : ClosedHereditary (fun Y _ ↦ Wins .point .one .sequence Y) :=
  fun hf h ↦ SumMenger.closed hf h

/-- Closed subspaces inherit the Hurewicz property. -/
theorem hurewicz_closed : ClosedHereditary @Hurewicz :=
  fun hf h ↦ h.of_closedEmbedding hf

/-- Closed subspaces inherit the γ property. -/
theorem gamma_closed : ClosedHereditary @OmegaGamma :=
  fun hf h ↦ h.of_isInducing hf.isEmbedding.isInducing hf.isClosed_range

variable {X : Type*} [TopologicalSpace X] [NormalSpace X]
  {P : ∀ Y : Type, [TopologicalSpace Y] → Prop} {S : Set X}

private theorem zero_coordinates (hc : IsClosed S) (hg : IsGδ S) :
    ∃ z : X → ℕ → ℝ, Continuous z ∧ ∀ x, z x = 0 ↔ x ∈ S := by
  obtain ⟨U, ho, he⟩ := hg.eq_iInter_nat
  have hs (n) : S ⊆ U n := he.symm ▸ iInter_subset U n
  choose f h0 h1 _ using fun n ↦ exists_continuous_zero_one_of_isClosed hc
    (ho n).isClosed_compl (disjoint_compl_right.mono_left (hs n))
  refine ⟨fun x n ↦ f n x, continuous_pi fun n ↦ (f n).continuous, fun x ↦
    ⟨fun hx ↦ ?_, fun hx ↦ funext fun n ↦ h0 n hx⟩⟩
  rw [he]
  refine mem_iInter.mpr fun n ↦ by_contra fun hn ↦ ?_
  exact zero_ne_one ((congrFun hx n).symm.trans (h1 n hn))

private theorem embed_in_pow (Y : Type) [TopologicalSpace Y]
    [SeparableSpace Y] [MetrizableSpace Y] :
    ∃ e : Y → ℕ → ℝ, IsEmbedding e := by
  let := metrizableSpaceMetric Y
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := Y)
  have h : IsEmbedding (Pi.map fun _ : ℕ ↦ (Subtype.val : unitInterval → ℝ)) :=
    IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
  exact ⟨_, h.comp he⟩

/-- Heredity of the tested property for closed embeddings gives heredity of
the projective property for closed Gδ sets in normal spaces. -/
theorem ClosedHereditary.closed_gdelta (hp : ClosedHereditary P) (h : Projectively P X)
    (hc : IsClosed S) (hg : IsGδ S) : Projectively P S := by
  intro Y _ _ _ f hf hs
  obtain ⟨e, he⟩ := embed_in_pow Y
  obtain ⟨g, hge⟩ := ContinuousMap.exists_restrict_eq hc
    (⟨e ∘ f, he.continuous.comp hf⟩ : C(S, ℕ → ℝ))
  have hg' (s : S) : g s = e (f s) := congr($hge s)
  obtain ⟨z, hz, hzs⟩ := zero_coordinates hc hg
  let p (x : X) := (z x, g x)
  have hmem (y : Y) : (0, e y) ∈ range p := by
    obtain ⟨s, rfl⟩ := hs y
    exact ⟨s.val, Prod.ext ((hzs s).mpr s.property) (hg' s)⟩
  let j : Y → range p := fun y ↦ ⟨(0, e y), hmem y⟩
  have hj : Continuous j := (continuous_const.prodMk he.continuous).subtype_mk _
  have hi : IsEmbedding j := IsEmbedding.of_comp hj
    (continuous_snd.comp continuous_subtypeVal) he
  have hr : range j = {x : range p | x.val.1 = 0} := by
    ext x
    refine ⟨?_, ?_⟩
    · rintro ⟨y, rfl⟩
      rfl
    rcases x with ⟨_, s, rfl⟩
    intro hx
    change z s = 0 at hx
    let a : S := ⟨s, (hzs s).mp hx⟩
    exact ⟨f a, Subtype.ext (Prod.ext (show (0 : ℕ → ℝ) = z s from hx.symm) (hg' a).symm)⟩
  have hjc : IsClosed (range j) := by
    rw [hr]
    exact isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
  exact hp (f := j) ⟨hi, hjc⟩ (h.range_image (hz.prodMk g.continuous))

omit [NormalSpace X] in
/-- In perfectly normal spaces every closed subspace inherits the projective property. -/
theorem ClosedHereditary.closed (hp : ClosedHereditary P) [PerfectlyNormalSpace X]
    (h : Projectively P X) (hc : IsClosed S) : Projectively P S :=
  hp.closed_gdelta h hc hc.isGδ

end TopologyByExample.Projectively
