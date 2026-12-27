/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoHomotopyPaths
public import TopologyByExample.Theorems.CommonLimitHomotopy
import TopologyByExample.Theorems.CommonLimitFilters
import TopologyByExample.Cardinals.TinyBundle006
import TopologyByExample.Theorems.ForcingBaseTwin092

/-!
# A compact source for contracting Toronto spaces

In an infinite path connected T₁ Toronto space a compact second countable
source with full-sized image suffices for contractibility. For each open
set use a continuous surjection onto that set to find a limit of the
same uniform ultrafilter with a countably generated filter witnessing
convergence. The combined filters yield a curve with every point as a limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.TorontoSpace

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X] [Infinite X] [T1Space X]
  [PathConnectedSpace X]

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [SecondCountableTopology K]

/-- A compact second countable image of full cardinality supplies a
curve converging to all points. -/
theorem exists_curve_of_compact_image {p : K → X} (hp : Continuous p)
    (h : #X ≤ #(range p)) : ∃ g : C(ℝ, X), ∀ x, Tendsto g atTop (𝓝 x) := by
  obtain ⟨e⟩ := out (range p) (Cardinal.eq.mp (le_antisymm h (mk_set_le _)))
  obtain ⟨u, hu⟩ := Cardinals.Standard.exists_uniform_ultrafilter X
  refine CommonLimit.exists_curve_of_ultrafilter (K := K) u ?_ ?_
  · intro U hU
    apply isPathConnected_of_card
    exact le_of_not_gt fun hs ↦ Ultrafilter.compl_mem_iff_notMem.mp (hu U hs) hU
  intro U ho hn
  have hsmall := small_compl_of_isOpen ho hn
  have hU : #U = #X := by simpa using mk_compl_of_infinite _ hsmall
  obtain ⟨f⟩ := out U (Cardinal.eq.mp hU.symm)
  let q := f ∘ e.symm ∘ rangeFactorization p
  have hq : Function.Surjective q :=
    f.surjective.comp (e.symm.surjective.comp rangeFactorization_surjective)
  refine ⟨by simpa using hu _ hsmall, ⟨Subtype.val ∘ q,
    continuous_subtypeVal.comp (f.continuous.comp (e.symm.continuous.comp
      hp.rangeFactorization))⟩, ?_⟩
  refine Set.ext fun x ↦ ⟨?_, fun hx ↦ (hq ⟨x, hx⟩).imp (fun _ he ↦ congrArg Subtype.val he)⟩
  rintro ⟨t, rfl⟩
  exact (q t).property

/-- Contractibility follows from a compact second countable image
of full cardinality. -/
theorem contractible_of_compact_image {p : K → X} (hp : Continuous p)
    (h : #X ≤ #(range p)) : ContractibleSpace X := by
  obtain ⟨_, hg⟩ := exists_curve_of_compact_image hp h
  exact CommonLimit.contractible hg

/-- In particular a path image of full cardinality gives a contraction. -/
theorem contractible_of_full_path {x y : X} (p : Path x y) (h : #X ≤ #(range p)) :
    ContractibleSpace X :=
  contractible_of_compact_image p.continuous h

/-- At cardinality at most ℵ₁ a path joining distinct points has full
image, since every countable T₁ space is totally path disconnected. -/
theorem contractible_of_le_aleph_one (h : #X ≤ ℵ₁) : ContractibleSpace X := by
  obtain ⟨x, y, hne⟩ := exists_pair_ne X
  let p := PathConnectedSpace.somePath x y
  apply contractible_of_full_path p
  refine h.trans (aleph_one_le_iff.mpr (aleph0_lt_mk_iff.mpr (not_countable_iff.mp ?_)))
  intro hc
  have he := PreconnectedSpace.constant_of_countable (x := 0) (y := 1)
    inferInstance p.continuous.rangeFactorization
  apply hne
  simpa using (show p 0 = p 1 from congrArg Subtype.val he)

end TopologyByExample.TorontoSpace
