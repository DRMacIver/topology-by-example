/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Size
public import TopologyByExample.Theorems.StarUltrafilters.Compactification
public import TopologyByExample.Theorems.StarUltrafilters.Reflection

/-!
# Size, compactification and dimension for prescribed compact images

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

open StarCover

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]

/-- The compact target appears as the first factor of the Stone–Čech
compactification. The extension of the open surjection is projection.
We may prescribe any uncountable regular upper bound κ for the target. -/
theorem compact_image_with_beta [Nonempty K] (t : Scale) (hk : #K ≤ t.κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompletelyRegularSpace X ∧ T2Space X ∧
      CountableSetsClosed X ∧ StarCompact X ∧ #X = 2 ^ t.bound ∧
      (∀ (I : Type) (_ : #I ≤ t.bound) (U : I → Set X),
        (∀ i, IsOpen (U i)) → (⋂ i, U i).Nonempty → #(⋂ i, U i) = #X) ∧
      (StronglyZeroDimensionalSpace X ↔ ZeroDimensionalSpace K) ∧
      ∃ f : X → K, Continuous f ∧ IsOpenMap f ∧ Surjective f ∧
        (∀ C : Set K, IsClosed C → StarCompact (f ⁻¹' C)) ∧
        ∃ (J : Type) (_ : #J = #X) (H : StoneCech X ≃ₜ K × (J → Bool)),
          ∀ x, (H (stoneCechUnit x)).1 = f x := by
  have hb := hk.trans t.stage_le_bound
  obtain ⟨N⟩ := matrix t (hb.trans t.many_atoms.le)
  obtain ⟨H, he⟩ := Full.stone_cech (realize N) (inducing N) t.bound_infinite hb
  refine ⟨Space N, inferInstance, (tychonoff N).1, (tychonoff N).2, closed_countable N,
    star_compact N hk, mk_space N, fun _ hi U ho hn ↦ (mk_inter N hi U ho hn).trans
      (mk_space N).symm, Full.strong_iff (realize N) (inducing N) t.bound_infinite hb,
    _, (eval_continuous N).fst, Full.open_fst (realize N) t.bound_infinite (inducing N),
    onto N, fun _ ↦ star_preimage N hk, t.Column, ?_, H, fun x ↦ congrArg Prod.fst (he x)⟩
  rw [t.mk_column_eq, t.mk_atom, mk_space]

end

end TopologyByExample.StarUltrafilters
