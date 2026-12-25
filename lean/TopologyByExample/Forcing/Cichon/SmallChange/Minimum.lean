/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.SmallChange.Bound
public import TopologyByExample.Forcing.Cichon.Reflection.SameReals

/-!
# Preserving relational minima without new reals

A ground cover still works. A putative smaller cover by new families is
contained in an old family that is still small enough, or is countable
at the preserved first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet

variable {r s : (ℕ → ℕ) → (ℕ → ℕ) → Prop} {K : ZFSet.{u}}

namespace SameReals

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

theorem covers (h : SameReals M N) (he : ∀ x y, r x y ↔ s x y) (hc : CoversIn M r K) :
    CoversIn N s K := by
  obtain ⟨T, ht, hv⟩ := hc
  refine ⟨T, ⟨h.subset ht.1, ht.2⟩, fun x hx => ?_⟩
  obtain ⟨i, hi, y, hy, hr⟩ := hv x (h.inside.mpr hx)
  exact ⟨i, hi, y, hy, (he x y).mp hr⟩

theorem minimum_aleph1 (h : SameReals M N) (ha : aleph1In N = aleph1In M)
    (he : ∀ x y, r x y ↔ s x y) (hm : MinimumIn M r (aleph1In M)) :
    MinimumIn N s (aleph1In M) := by
  have hk : IsCardinalIn N (aleph1In M) := ha ▸ isCardinalIn_aleph1In (M := N)
  refine ⟨h.subset hm.1, hk, h.covers he hm.2.2.1, fun a ha' hc => ?_⟩
  have hw : omega ∈ N := TransitiveModel.omega_mem
  have hm' := TransitiveModel.trans (h.subset hm.1) ha'
  have hi : IsCountableIn N a := isCountableIn_of_mem_aleph1In (ha.symm ▸ ha')
  obtain ⟨D, hd, hj, hs, hv⟩ := (covers_iff hm').mp hc
  refine hm.2.2.2 _ omega_mem_aleph1In (h.countable_cover he ((covers_iff hw).mpr ?_))
  exact ⟨D, hd, hasInjectionIn_trans hd hm' hw hj hi, hs, hv⟩

end SameReals

namespace SmallChange.Bound

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {θ : ZFSet.{u}}

theorem minimum_above (h : Bound M Q θ) (hg : IsGeneric Q G)
    (hr : SameReals M.carrier (M.extend Q hg).carrier) (ht : θ ∈ K)
    (he : ∀ x y, r x y ↔ s x y) (hm : MinimumIn M.carrier r K) :
    MinimumIn (M.extend Q hg).carrier s K := by
  refine ⟨hr.subset hm.1, h.preserves hg hm.1 hm.2.1 ht, hr.covers he hm.2.2.1,
    fun a ha hc => ?_⟩
  obtain ⟨D, _, hj, hs, hv⟩ := (covers_iff (TransitiveModel.trans (hr.subset hm.1) ha)).mp hc
  rw [← hr.space] at hs
  obtain ⟨δ, hδ, C, hc, hs', hc', hi⟩ :=
    h.cover hg hm.1 hm.2.1.1 ht ha omegaFunsIn_mem hs hj
  refine hm.2.2.2 δ hδ ((covers_iff (TransitiveModel.trans hm.1 hδ)).mpr
    ⟨C, hc, hi, hc', fun x hx => ?_⟩)
  obtain ⟨g, hg, y, hy, hxy⟩ := hv x (hr.inside.mp hx)
  exact ⟨g, hs' hg, y, hy, (he x y).mpr hxy⟩

theorem minimum (h : Bound M Q θ) (hg : IsGeneric Q G)
    (hr : SameReals M.carrier (M.extend Q hg).carrier)
    (ha : aleph1In (M.extend Q hg).carrier = aleph1In M.carrier)
    (ht : K = aleph1In M.carrier ∨ θ ∈ K) (he : ∀ x y, r x y ↔ s x y)
    (hm : MinimumIn M.carrier r K) : MinimumIn (M.extend Q hg).carrier s K := by
  rcases ht with rfl | ht
  · exact hr.minimum_aleph1 ha he hm
  · exact h.minimum_above hg hr ht he hm

end SmallChange.Bound

end TopologyByExample.Forcing.Reflection
