/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.LeafBundle022
import TopologyByExample.Theorems.HereditarySeparability

/-!
# Hereditary separability of compact subspaces of pointwise function spaces

If every compact subspace of a Hausdorff space is separable, then each compact
subspace has countable spread. Indeed, the closure of a discrete subset in that
compact subspace is separable and every point of the discrete subset is isolated
in the closure. Countable tightness now transfers separability from the closure
of any subset to the subset itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CpCompactaSeparability

open TkachukCpOpenProblems

private theorem spread {Y : Type} [TopologicalSpace Y] [T1Space Y]
    (h : ∀ A : Set Y, SeparableSpace (closure A)) : CountableSpread Y := by
  constructor
  intro A hd
  have := h A
  obtain ⟨D, hc, hs, hD⟩ := exists_countable_dense_subset (closure A)
  refine hc.mono fun x hx ↦ ?_
  obtain ⟨U, ho, hu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  have hxU : x ∈ U := (show x ∈ U ∩ A by rw [hu]; exact rfl).1
  obtain ⟨y, hyU, hyD⟩ := mem_closure_iff.mp (hD (subset_closure hx)) _ ho hxU
  by_cases he : y = x
  · exact he ▸ hyD
  obtain ⟨z, ⟨hz, hn⟩, hzA⟩ := mem_closure_iff.mp (hs hyD) _
    (ho.inter (isOpen_compl_singleton (x := x))) ⟨hyU, he⟩
  exact (hn (hu ▸ (show z ∈ U ∩ A from ⟨hz, hzA⟩))).elim

private theorem hereditary {Y : Type} [TopologicalSpace Y] [T2Space Y]
    (h : ∀ C : Set Y, IsCompact C → SeparableSpace C)
    (K : Set Y) (hk : IsCompact K) : HereditarilySeparableSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hs (A : Set K) : SeparableSpace (closure A) :=
    (Homeomorph.separableSpace_iff (IsEmbedding.subtypeVal.homeomorphImage (closure A))).mpr
      (h _ (isClosed_closure.isCompact.image continuous_subtypeVal))
  have := spread hs
  have : CountablyTightSpace K := CountableSpread.tight
  exact hereditarilySeparableSpace_of_separableSpace_closure hs

private theorem transfer (P : ∀ X : Type, [TopologicalSpace X] → Prop) :
    (∀ (X : Type) [TopologicalSpace X], T35Space X → P X →
      ∀ K : Set (CpSpace X), IsCompact K → HereditarilySeparableSpace K) ↔
    (∀ (X : Type) [TopologicalSpace X], T35Space X → P X →
      ∀ K : Set (CpSpace X), IsCompact K → SeparableSpace K) := by
  constructor
  · intro h X t ht hs K hk
    have := h X ht hs K hk
    exact CompactHausdorff.hereditarilySeparable_separable
  · intro h X t ht hs
    have : T2Space (CpSpace X) := inferInstanceAs (T2Space {f : X → ℝ // Continuous f})
    exact hereditary (h X ht hs)

/-- For domains of countable spread the questions TBE-OP-2299 and TBE-OP-1885 coincide. -/
public theorem op2299_iff_op1885 :
    CountableSpreadCpCompactaHereditarilySeparable ↔ CountableSpreadCpCompactaSeparable :=
  transfer (fun X [_] ↦ topSpread X ≤ Cardinal.aleph0)

/-- For hereditarily Lindelöf domains the questions TBE-OP-1465 and TBE-OP-1103 coincide. -/
public theorem op1465_iff_op1103 :
    HereditarilyLindelofCpCompactaHereditarilySeparable ↔ HereditarilyLindelofCpCompactaSeparable :=
  transfer (fun X [_] ↦ HereditarilyLindelofSpace X)

end TopologyByExample.OpenProblems.Solutions.CpCompactaSeparability
