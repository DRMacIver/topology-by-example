/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactSelection
public import TopologyByExample.Theorems.AlphaTwoBisequential
public import TopologyByExample.Theorems.AlphaGroupSelection
import TopologyByExample.Theorems.AlphaTwoCompactFibres
import TopologyByExample.Spaces.HomogeneousSigmaNormal
import TopologyByExample.Theorems.PolishSpacesExamples
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.FrechetAlpha

/-!
# The compactness and selection properties of the Boolean graph

The image and fibres of the first projection are sequential. Together with
sequential compactness this gives sequentiality, which the α₄ property
upgrades to the Fréchet–Urysohn property. Every null sequence misses a
whole row of graph images of the unit vectors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large)

namespace System

variable {r : Plan} (s : System r)

theorem group : AdmitsTopologicalGroupStructure s.G :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

theorem countably_compact : CountablyCompactSpace s.G := by
  have := s.seq_compact
  exact isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun a _ ↦ by
    obtain ⟨z, φ, hφ, hz⟩ := SeqCompactSpace.tendsto_subseq a
    exact ⟨z, mem_univ _, hz.mapClusterPt.of_comp hφ.tendsto_atTop⟩)

/-- Apply null-triangle selection after subtracting each row's own limit. -/
theorem ramsey : Ramsey s.G := by
  intro x a y ha hy
  let w : D → s.G := fun i ↦ a i.1 i.2 - y i.1
  have hw (i) : Tendsto (fun j ↦ w (i, j)) atTop (𝓝 0) := by
    simpa [w] using (ha i).sub_const (y i)
  obtain ⟨M, hi, ht⟩ := s.triangle hw
  refine ⟨M, hi, fun U hu ↦ ?_⟩
  have hm := (continuous_add.tendsto' (0, x) x (zero_add _)) hu
  obtain ⟨V, hv, W, hw, hsub⟩ := mem_nhds_prod_iff.mp hm
  obtain ⟨b, hb⟩ := pair_mem (P := fun p ↦ w p ∈ V) (ht hv)
  obtain ⟨c, hc⟩ := eventually_atTop.mp (hy hw)
  refine ⟨max b c, fun i hi j hj hki hij ↦ ?_⟩
  have hv' := hb i hi j hj ((le_max_left _ _).trans_lt (hki.trans hij)) hij
  have hw' := hc i ((le_max_right _ _).trans hki.le)
  have hvw : (w (i, j), y i) ∈ V ×ˢ W := ⟨hv', hw'⟩
  simpa [w] using (show w (i, j) + y i ∈ U from hsub hvw)

theorem alpha_three : Space .three s.G := s.ramsey.three

open HomogeneousSigma

private theorem fibres (x : K) : SequentialSpace {p : s.G // p.val.1 = x} := by
  let X := {p : s.G // p.val.1 = x}
  let b := fun i ↦ s.χ i x
  let f : X → sigmaSet b := fun p ↦ ⟨p.val.val.2, by
    change {i | p.val.val.2 i ≠ s.χ i x}.Countable
    refine Set.Countable.mono ?_ p.val.property
    intro i hi h
    exact hi (Eq.trans h (congrArg (s.χ i) p.property))⟩
  have hf : Continuous f := (continuous_snd.comp
    (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
  let g : sigmaSet b → X := fun p ↦ ⟨⟨(x, p.val), p.property⟩, rfl⟩
  have hg : Continuous g :=
    ((continuous_const.prodMk continuous_subtypeVal).subtype_mk _).subtype_mk _
  have he : g ∘ f = id := funext fun p ↦
    Subtype.ext (Subtype.ext (Prod.ext p.property.symm rfl))
  have hi : IsInducing f := IsInducing.of_comp hf hg (he.symm ▸ IsInducing.id)
  have : FrechetUrysohnSpace (sigmaSet b) := HomogeneousSigma.frechet
  have : FrechetUrysohnSpace X := hi.frechetUrysohnSpace
  exact inferInstanceAs (SequentialSpace X)

/-- Sequentiality follows using the first projection. -/
theorem sequential : SequentialSpace s.G := by
  have := s.seq_compact
  exact sequential_of_fibres (f := fun p : s.G ↦ p.val.1)
    (continuous_fst.comp continuous_subtypeVal) s.fibres

theorem frechet : FrechetUrysohnSpace s.G := by
  have := s.sequential
  have := s.group
  have := three_four s.alpha_three
  exact frechet_of_group

/-- The unmodified graph point. -/
def graph (v : K) : s.G :=
  ⟨(v, fun i ↦ s.χ i v), show {i | s.χ i v ≠ s.χ i v}.Countable from by simp⟩

/-- The graph images of the basis rows. -/
def spike (i j : ℕ) : s.G := s.graph (unit (i, j))

theorem spike_injective (i : ℕ) : Injective (s.spike i) :=
  fun _ _ h ↦ (Prod.mk.inj (unit_injective (congrArg (fun v : s.G ↦ v.val.1) h))).2

theorem spike_tends (i : ℕ) : Tendsto (s.spike i) atTop (𝓝 0) := by
  have hi : Injective (fun j : ℕ ↦ (i, j)) := fun _ _ h ↦ (Prod.mk.inj h).2
  rw [← Nat.cofinite_eq_atTop]
  have ht := null_units.comp hi.tendsto_cofinite
  refine tendsto_subtype_rng.mpr (ht.prodMk_nhds (tendsto_pi_nhds.mpr fun α ↦ ?_))
  have hn := (s.accepted α).respects (row i) (.inr (.inr (.inl (mem_range_self i))))
  exact hn.tendsto ht (Eventually.of_forall fun j ↦ mem_range_self j)

variable (s : System reservePlan)

/-- No null sequence meets all the basis rows. -/
theorem misses {v : ℕ → s.G} (hv : Tendsto v atTop (𝓝 0)) :
    ∃ n, Disjoint (range v) (range (s.spike n)) := by
  obtain ⟨α, hc⟩ := s.control (fun j ↦ (v j).property) (tendsto_subtype_rng.mp hv)
  obtain ⟨n, hn⟩ := (Good.controlled (s.accepted α).good hc).misses_row
  refine ⟨n, disjoint_left.mpr ?_⟩
  rintro _ ⟨j, rfl⟩ ⟨k, hk⟩
  exact disjoint_left.mp hn (mem_range_self j) ⟨k, congrArg (fun p : s.G ↦ p.val.1) hk⟩

theorem not_alpha_two : ¬Space .two s.G := by
  intro ha
  obtain ⟨A, -, -, -, hc, hh⟩ := ha.out 0 (fun n ↦ range (s.spike n))
    (fun n ↦ ⟨countable_range _, infinite_range_of_injective (s.spike_injective n),
      converges_range (s.spike_tends n)⟩) (by simp)
  have hex (n) : ∃ k, s.spike n k ∈ A := by
    obtain ⟨_, ⟨k, rfl⟩, hm⟩ := (hh n).nonempty
    exact ⟨k, hm⟩
  choose k hk using hex
  let v := fun n ↦ s.spike n (k n)
  have hi : Injective v := fun _ _ h ↦
    (Prod.mk.inj (unit_injective (congrArg (fun p : s.G ↦ p.val.1) h))).1
  have hv : Tendsto v atTop (𝓝 0) := by
    rw [← Nat.cofinite_eq_atTop]
    exact fun U hu ↦ mem_cofinite.mpr <|
      ((hc U hu).preimage hi.injOn).subset fun n hn ↦ ⟨hk n, hn⟩
  obtain ⟨n, hn⟩ := s.misses hv
  exact disjoint_left.mp hn (mem_range_self n) (mem_range_self (k n))

end System

end TopologyByExample.Alpha.CompactRamsey
