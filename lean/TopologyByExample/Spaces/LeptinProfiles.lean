/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinRows
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.PiBases

/-!
# Spread, pseudocharacter and local π-bases

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open Cardinals

variable {I J : Type} [Nonempty J]

theorem discrete_impulses :
    ∃ D : Set (Power I J), IsDiscrete D ∧ #D = #I := by
  classical
  let j := Classical.arbitrary J
  let f (i : I) := impulse (j, i)
  have hi (i : I) : i ∈ (f i j).val := rfl
  have hj (i k : I) (h : i ∈ (f k j).val) : i = k :=
    congrArg Prod.snd (show (j, i) = (j, k) from h)
  have hinj : Function.Injective f := fun i k h ↦ hj i k (h ▸ hi i)
  refine ⟨range f, ?_, by simpa only [lift_id] using mk_range_eq_of_injective hinj⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, rfl⟩
  refine ⟨window (f i) {j} {i}, window_open _ _ (countable_singleton i),
    Set.Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨mem_window, mem_range_self _⟩)⟩
  rintro _ ⟨hx, k, rfl⟩
  exact congrArg f (hj i k ((hx j (Finset.mem_singleton_self _) i
    (mem_singleton _)).mpr (hi i))).symm

variable [Uncountable I]

theorem not_spread : ¬CountableSpread (Power I J) := by
  intro h
  obtain ⟨D, hd, he⟩ := discrete_impulses (I := I) (J := J)
  exact aleph0_lt_mk.not_ge (he.symm.trans_le (CountableSpread.out _ hd).le_aleph0)

theorem not_gdelta_points : ¬∀ x : Power I J, IsGδ ({x} : Set (Power I J)) :=
  fun h ↦ no_gdelta 1 (h _)

theorem no_isolated : ¬HasIsolatedPoint (Power I J) := by
  rintro ⟨x, hx⟩
  exact no_gdelta x hx.isGδ

theorem not_pi [Countable J] : ¬CountablePiCharacter (Power I J) := by
  intro h
  obtain ⟨B, hb, hc⟩ := CountablePiCharacter.out (1 : Power I J)
  exact aleph0_lt_mk.not_ge (density_lower.trans
    ((density_le_weight _).trans ((large_basis hb).trans hc.le_aleph0)))

end TopologyByExample.Leptin
