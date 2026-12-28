/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpDevelopable
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GammaSize
public import Mathlib.Topology.Compactness.CountablyCompact
import TopologyByExample.Theorems.OmegaLindelofPowers

/-!
# Strict Fréchet selection in small countably compact spaces

A countable list of countable sets requires just countably many tests of membership
in separating neighbourhoods. Use these tests as a subbase on the set of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal TopologicalSpace

namespace TopologyByExample.StrictlyFrechetUrysohn

open SelectionPrinciples CoverGames CardinalCharacteristics

variable {X : Type*}

private theorem diagonal {ι : ℕ → Type*} [∀ n, Countable (ι n)]
    (h : ∀ t : TopologicalSpace X, @SecondCountableTopology X t → @OmegaGamma X t)
    (U : ∀ n, ι n → Set X) (hc : ∀ n (s : Finset X), ∃ i, (s : Set X) ⊆ U n i) :
    ∃ u : ∀ n, ι n, ∀ x, ∀ᶠ n in atTop, x ∈ U n (u n) := by
  let B := ⋃ n, range (U n)
  let : TopologicalSpace X := generateFrom B
  have hb : B.Countable := countable_iUnion fun n ↦ countable_range (U n)
  refine (h _ (SecondCountableTopology.mk' hb)).diagonal U (fun n i ↦ ?_) hc
  exact isOpen_generateFrom_of_mem (mem_iUnion.mpr ⟨n, mem_range_self i⟩)


variable [TopologicalSpace X] [CountablyCompactSpace X] [T2Space X] [CountablyTightSpace X]

/-- A countably tight countably compact Hausdorff space admits strict selection
if every second countable topology on its underlying set has the γ property. -/
theorem of_all_second_countable
    (h : ∀ t : TopologicalSpace X, @SecondCountableTopology X t → @OmegaGamma X t) :
    StrictlyFrechetUrysohn X := by
  intro A x hx
  choose C hCA hC hcl using fun n ↦ CountablyTightSpace.out (A n) x (hx n)
  have : ∀ n, Countable (C n) := fun n ↦ (hC n).to_subtype
  have sep (y : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ (y ≠ x → y ∉ closure V) := by
    by_cases he : y = x
    · exact ⟨univ, isOpen_univ, mem_univ _, fun hy ↦ (hy he).elim⟩
    obtain ⟨W, V, hw, hv, hy, hV, hd⟩ := t2_separation he
    exact ⟨V, hv, hV, fun _ hm ↦ (not_disjoint_iff_nonempty_inter.mpr
      (mem_closure_iff.mp hm W hw hy)) hd⟩
  choose V ho hv he using sep
  let U := fun n (z : C n) ↦ {y | z.val ∈ V y}
  have hc (n) (s : Finset X) : ∃ i, (s : Set X) ⊆ U n i := by
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (hcl n) (⋂ y ∈ s, V y)
      (isOpen_biInter_finset fun y _ ↦ ho y) (mem_iInter₂.mpr fun y _ ↦ hv y)
    exact ⟨⟨z, hz'⟩, fun y hy ↦ mem_iInter₂.mp hz y hy⟩
  obtain ⟨u, hu⟩ := diagonal h U hc
  refine ⟨fun n ↦ (u n).val, fun n ↦ hCA _ (u n).property, ?_⟩
  refine tendsto_nhds.mpr fun W hw hxw ↦ ?_
  by_contra hn
  obtain ⟨φ, hφ, hφ'⟩ := extraction_of_frequently_atTop (not_eventually.mp hn)
  obtain ⟨y, hy, hpt⟩ := hw.isClosed_compl.isCountablyCompact.seq_clusterPt
    (fun n ↦ (u (φ n)).val) (Eventually.of_forall hφ')
  have hy' : y ≠ x := fun e ↦ hy (e.symm ▸ hxw)
  have hf := mapClusterPt_iff_frequently.mp hpt (closure (V y))ᶜ
    (isClosed_closure.isOpen_compl.mem_nhds (he y hy'))
  obtain ⟨n, hn, hn'⟩ := (hf.and_eventually (hφ.tendsto_atTop.eventually (hu y))).exists
  exact hn (subset_closure hn')

/-- If 𝔭 = 𝔠, countable tightness suffices for strict Fréchet selection on
a countably compact Hausdorff space smaller than the continuum. -/
theorem of_small_of_p_eq_c (hp : pseudoIntersectionNumber = 𝔠) (hs : #X < 𝔠) :
    StrictlyFrechetUrysohn X := by
  refine of_all_second_countable fun t ht ↦ ?_
  let := t
  exact OmegaGamma.of_small_of_p_eq_c hp hs
    (countableSubcover_omega_iff_lindelof_fin.mpr fun _ ↦ inferInstance)

/-- If 𝔱 > ℵ₁, countably tight countably compact Hausdorff spaces of size ℵ₁
are strictly Fréchet–Urysohn. -/
theorem of_aleph_one (ht : ¬ towerNumber = aleph 1) (hs : #X = aleph 1) :
    StrictlyFrechetUrysohn X := by
  refine of_all_second_countable fun t h ↦ ?_
  let := t
  exact OmegaGamma.of_aleph_one ht hs
    (countableSubcover_omega_iff_lindelof_fin.mpr fun _ ↦ inferInstance)

end TopologyByExample.StrictlyFrechetUrysohn
