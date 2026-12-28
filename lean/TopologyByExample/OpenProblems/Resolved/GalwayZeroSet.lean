/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.Theorems.TinyBundle003
import TopologyByExample.Theorems.TinyBundle004
import Mathlib.Topology.ContinuousMap.Compact

/-!
# A zero-set universal parametrized by a compact space times a second-countable space

Curry the function defining the universal to a continuous map
`G : X × M → C(K, ℝ)`. To pull a basic open set `U` of the metric target
back to `X`, require membership in `U` simultaneously over a nonempty basic
open set `B` of `M`, then take the interior. Joint continuity makes the sets
so obtained a base. For a fixed `B` choose any one `m ∈ B`. Each such set
lies in the ordinary preimage under `G(·, m)`, so locally finite layers of
the metric base stay locally finite.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.Galway

open Set Topology TopologicalSpace Opit2Ch57To70

/-- A second-countable family of continuous tests into a pseudometrizable
space suffices, provided each point and its neighborhood can be separated
by some test and the family is jointly continuous. -/
private theorem test_family {X M Z : Type} [TopologicalSpace X] [TopologicalSpace M]
    [TopologicalSpace Z] [SecondCountableTopology M] [PseudoMetrizableSpace Z]
    (G : X × M → Z) (hg : Continuous G)
    (hs : ∀ x : X, ∀ W : Set X, IsOpen W → x ∈ W →
      ∃ (m : M) (T : Set Z), IsOpen T ∧ G (x, m) ∈ T ∧ ∀ z, G (z, m) ∈ T → z ∈ W) :
    SigmaLocallyFiniteBase X := by
  obtain ⟨B, hb⟩ := exists_seq_basis M
  have : SigmaLocallyFiniteBase Z := sigmaLocallyFiniteBase_of_pseudoMetrizableSpace
  obtain ⟨A, ha, hlf⟩ := SigmaLocallyFiniteBase.exists_basis (X := Z)
  let V (i j : ℕ) (U : A j) :=
    interior {z : X | (B i).Nonempty ∧ ∀ m ∈ B i, G (z, m) ∈ U.val}
  refine ⟨⟨fun n ↦ range (V n.unpair.1 n.unpair.2), ?_, ?_⟩⟩
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · intro T ht
      obtain ⟨n, U, rfl⟩ := mem_iUnion.mp ht
      exact isOpen_interior
    intro x W hx hw
    obtain ⟨m, T, ht, hxt, hsub⟩ := hs x W hw hx
    obtain ⟨U, hu, hxU, hut⟩ := ha.isOpen_iff.mp ht _ hxt
    obtain ⟨R, S, hr, hs', hxr, hms, hrect⟩ :=
      isOpen_prod_iff.mp ((ha.isOpen hu).preimage hg) x m hxU
    obtain ⟨j, hj⟩ := mem_iUnion.mp hu
    obtain ⟨_, ⟨i, rfl⟩, hm, hbs⟩ := hb.isOpen_iff.mp hs' _ hms
    refine ⟨V i j ⟨U, hj⟩, mem_iUnion.mpr ⟨Nat.pair i j, ?_⟩, ?_, ?_⟩
    · rw [Nat.unpair_pair]
      exact mem_range_self _
    · apply mem_interior_iff_mem_nhds.mpr
      exact Filter.mem_of_superset (hr.mem_nhds hxr)
        (fun z hz ↦ ⟨⟨m, hm⟩, fun t h ↦ hrect (show (z, t) ∈ R ×ˢ S from ⟨hz, hbs h⟩)⟩)
    · intro z hz
      have h : (B i).Nonempty ∧ ∀ t ∈ B i, G (z, t) ∈ U := interior_subset hz
      exact hsub z (hut (h.2 m hm))
  · intro n
    apply LocallyFinite.on_range
    by_cases h : (B n.unpair.1).Nonempty
    · obtain ⟨m, hm⟩ := h
      have hc : Continuous (fun z ↦ G (z, m)) := hg.comp (continuous_id.prodMk continuous_const)
      refine ((hlf n.unpair.2).preimage_continuous hc).subset fun U z hz ↦ ?_
      have hs' : (B n.unpair.1).Nonempty ∧ ∀ t ∈ B n.unpair.1, G (z, t) ∈ U.val :=
        interior_subset hz
      exact hs'.2 m hm
    · intro x
      refine ⟨univ, Filter.univ_mem, finite_empty.subset ?_⟩
      rintro U ⟨z, hz, -⟩
      have hne : (B n.unpair.1).Nonempty ∧ ∀ t ∈ B n.unpair.1, G (z, t) ∈ U.val :=
        interior_subset hz
      exact (h hne.1).elim

/-- TBE-OP-2687. The compact coordinate gives a metrizable function-space
target, and the countable layers come from the other coordinate. -/
public theorem op2687 : GalwayZeroSetUniversalCompactTimesSecondCountableMetrizable := by
  rintro X K M tX tK tM hX hK hT hm hM ⟨_, ⟨F, rfl⟩, hu⟩
  let H : C((X × M) × K, ℝ) := ⟨fun p ↦ F ((p.2, p.1.2), p.1.1),
    F.continuous.comp ((continuous_snd.prodMk continuous_fst.snd).prodMk continuous_fst.fst)⟩
  suffices SigmaLocallyFiniteBase X from metrizableSpace_of_sigmaLocallyFiniteBase
  apply test_family H.curry H.curry.continuous
  intro x W hw hx
  obtain ⟨g, hg, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular_isOpen x W hw hx
  let f : C(X, ℝ) := ⟨fun z ↦ 1 - (g z : ℝ),
    continuous_const.sub (continuous_subtypeVal.comp hg)⟩
  obtain ⟨⟨k, m⟩, he⟩ := hu {z | f z = 0} ⟨f, rfl⟩
  have h (z : X) : H.curry (z, m) k = 0 ↔ f z = 0 := Set.ext_iff.mp he z
  refine ⟨m, {b : C(K, ℝ) | b k ≠ 0},
    isOpen_ne_fun (continuous_eval_const k) continuous_const, ?_, ?_⟩
  · exact fun hn ↦ (show f x ≠ 0 by simp [f, h₀]) ((h x).mp hn)
  · intro z hz
    by_contra hn
    have hgz : g z = 1 := h₁ hn
    exact hz ((h z).mpr (by simp [f, hgz]))

end TopologyByExample.OpenProblems.Resolved.Galway
