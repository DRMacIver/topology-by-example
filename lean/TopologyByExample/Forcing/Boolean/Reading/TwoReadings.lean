/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
public import TopologyByExample.Forcing.Boolean.Reading.SmallReading
public import TopologyByExample.Forcing.Preservation.Aleph2CC

/-!
# Small ground relations for two successive forcings

Suppose all the conditions of the second forcing lie in a known
ground set. If both forcings have small antichains and the bound
remains a cardinal after the first step, one ground relation suffices
to read a small set after both steps. The relation itself satisfies
the original size bound. The second order need not be fixed in the
original ground.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IsGeneric

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {μ X T A : ZFSet.{u}}

/-- Read a small set by two successive relation readings, with a single
small ground relation on conditions and labels. -/
theorem read_small_after (hg : IsGeneric P G) {Q : ForcingPoset (M.extend _ hg).carrier}
    (hh : IsGeneric Q H) (hm : μ ∈ M.carrier) (hc : IsCardinalIn M.carrier μ)
    (hw : ZFSet.omega ⊆ μ) (hc' : IsCardinalIn (M.extend _ hg).carrier μ)
    (hp : ∀ C ∈ M.carrier, P.IsAntichain C → HasInjectionIn M.carrier C μ)
    (hq : ∀ C ∈ (M.extend _ hg).carrier, Q.IsAntichain C →
      HasInjectionIn (M.extend _ hg).carrier C μ)
    (hx : X ∈ M.carrier) (hsub : Q.P ⊆ X) (ht : T ∈ M.carrier)
    (ha : A ∈ ((M.extend _ hg).extend _ hh).carrier) (hs : A ⊆ T)
    (hb : HasInjectionIn ((M.extend _ hg).extend _ hh).carrier A μ) :
    ∃ R ∈ M.carrier, R ⊆ ZFSet.prod P.P (ZFSet.prod X T) ∧ HasInjectionIn M.carrier R μ ∧
      Q.readRelation H T (P.readRelation G (ZFSet.prod X T) R) = A := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨B, hB, hsB, hcB, he⟩ := hh.read_small (hv hm) hc' hw hq (hv ht) ha hs hb
  have hB' : B ⊆ ZFSet.prod X T := by
    intro z hz
    obtain ⟨q, hq, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hsB hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hsub hq, ht⟩
  obtain ⟨R, hr, hsR, hcR, e⟩ := hg.read_small hm hc hw hp (prod_mem hx ht) hB hB' hcB
  exact ⟨_, hr, hsR, hcR, by rw [e, he]⟩

/-- After an ℵ₂-cc preparation preserving ℵ₁ followed by ccc forcing, every
subset of a small ground set has a small two-step reading. -/
theorem read_after_ccc (hg : IsGeneric P G) {Q : ForcingPoset (M.extend _ hg).carrier}
    (hh : IsGeneric Q H) (hp : HasAleph2CC M.carrier P)
    (h₁ : aleph1In (M.extend _ hg).carrier = aleph1In M.carrier)
    (hq : HasCCC (M.extend _ hg).carrier Q)
    (hx : X ∈ M.carrier) (hsub : Q.P ⊆ X) (ht : T ∈ M.carrier)
    (hsize : HasInjectionIn M.carrier T (aleph1In M.carrier))
    (ha : A ∈ ((M.extend _ hg).extend _ hh).carrier) (hs : A ⊆ T) :
    ∃ R ∈ smallSubsetsIn M.carrier (ZFSet.prod P.P (ZFSet.prod X T)),
      Q.readRelation H T (P.readRelation G (ZFSet.prod X T) R) = A := by
  have hv : M.carrier ⊆ ((M.extend _ hg).extend _ hh).carrier :=
    (subset_genericExtension P hg.one_mem).trans (subset_genericExtension Q hh.one_mem)
  have hm := aleph1In_mem (M := M.carrier)
  have hc : IsCardinalIn (M.extend _ hg).carrier (aleph1In M.carrier) := by
    rw [← h₁]
    exact isCardinalIn_aleph1In
  have hq' : HasAleph2CC (M.extend _ hg).carrier Q :=
    fun _ hC h ↦ hasInjectionIn_trans hC omega_mem aleph1In_mem (hq _ hC h)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have hb : HasInjectionIn ((M.extend _ hg).extend _ hh).carrier A (aleph1In M.carrier) := by
    obtain ⟨f, hf, hi⟩ := hsize
    exact hasInjectionIn_trans ha (hv ht) (hv hm) (hasInjectionIn_of_subset ha hs) ⟨f, hv hf, hi⟩
  obtain ⟨R, hr, hsR, hcR, e⟩ := hg.read_small_after hh hm isCardinalIn_aleph1In
    omega_subset_aleph1In hc hp (fun _ hC h ↦ h₁ ▸ hq' _ hC h) hx hsub ht ha hs hb
  exact ⟨_, (mem_smallSubsetsIn (prod_mem P.P_mem (prod_mem hx ht))).mpr ⟨hr, hsR, hcR⟩, e⟩

end TopologyByExample.Forcing.IsGeneric
