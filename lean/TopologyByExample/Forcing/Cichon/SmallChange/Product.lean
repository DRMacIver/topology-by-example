/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Cardinality
public import TopologyByExample.Forcing.Cardinals.Hessenberg

/-!
# Bounding the ground product strictly below a cardinal

Take the larger of the old cardinal bound for the forcing and the old
cardinality of the index set. Its square has the same size, even when
the upper bound to preserve is singular.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.SmallChange

open ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P K A θ : ZFSet.{u}}

theorem product_lt (hp : P ∈ M) (hθ : θ ∈ M) (hc : IsCardinalIn M θ)
    (ho : omega ⊆ θ) (hq : HasInjectionIn M P θ)
    (hk : K ∈ M) (hk' : IsOrdinal K) (ht : θ ∈ K) (ha : A ∈ K) :
    ∃ δ ∈ K, HasInjectionIn M (prod P A) δ := by
  have hm := TransitiveModel.trans hk ha
  have hm' := cardIn_mem hm
  have hδ := isCardinalIn_cardIn hm
  have hi := hasInjectionIn_cardIn hm
  by_cases hs : cardIn M A ⊆ θ
  · exact ⟨θ, ht, hasInjectionIn_prod_of_bounds hθ hc ho hp hm hq
      (hasInjectionIn_trans hm hm' hθ hi (hasInjectionIn_of_subset hm' hs))⟩
  have hlt : θ ∈ cardIn M A := by
    rcases IsOrdinal.mem_trichotomous hc.1 hδ.1 with hl | he | hg
    · exact hl
    · exact (hs (he ▸ fun _ h => h)).elim
    · exact (hs (hc.1.isTransitive _ hg)).elim
  have hs' := hδ.1.isTransitive _ hlt
  have ht' := (cardIn_mem_iff hm hk hk').mpr ⟨_, ha, hasInjectionIn_refl hm⟩
  exact ⟨_, ht', hasInjectionIn_prod_of_bounds hm' hδ (fun _ h => hs' (ho h)) hp hm
    (hasInjectionIn_trans hp hθ hm' hq (hasInjectionIn_of_subset hθ hs')) hi⟩

end TopologyByExample.Forcing.Reflection.SmallChange
