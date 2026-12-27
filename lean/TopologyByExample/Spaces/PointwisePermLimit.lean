/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermDense

/-!
# Completing a partial limit

When the answers in a countable set eventually stabilise in both
directions and stay in that set, they describe a permutation there.
Extend by the identity on all other points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

theorem complete_on (hc : d.ContainsCountable) (S : Set d.I) (hs : S.Countable)
    (p : ℕ → d.Space)
    (hf : ∀ x ∈ S, ∃ y ∈ S, ∀ᶠ n in atTop, d.act (p n) x = y)
    (hb : ∀ y ∈ S, ∃ x ∈ S, ∀ᶠ n in atTop, d.act (p n) x = y) :
    ∃ g : d.Space, moved (d.act g) ⊆ S ∧
      ∀ x ∈ S, ∀ᶠ n in atTop, d.act (p n) x = d.act g x := by
  classical
  have he (x : d.I) : ∃ y, (x ∈ S → y ∈ S ∧ ∀ᶠ n in atTop, d.act (p n) x = y) ∧
      (x ∉ S → y = x) := by
    by_cases h : x ∈ S
    · obtain ⟨y, hy, hp⟩ := hf x h
      exact ⟨y, fun _ ↦ ⟨hy, hp⟩, fun e ↦ (e h).elim⟩
    exact ⟨x, fun e ↦ (h e).elim, fun _ ↦ rfl⟩
  choose f hp hfix using he
  have hm (x) : f x ∈ S ↔ x ∈ S := by
    by_cases h : x ∈ S
    · exact iff_of_true (hp _ h).1 h
    rw [hfix _ h]
  have hi : Function.Injective f := by
    intro x y h
    have hxy : x ∈ S ↔ y ∈ S := by rw [← hm x, ← hm y, h]
    by_cases hx : x ∈ S
    · obtain ⟨n, hn, hn'⟩ := ((hp x hx).2.and (hp y (hxy.mp hx)).2).exists
      exact (d.act (p n)).injective (hn.trans (h.trans hn'.symm))
    exact (hfix x hx).symm.trans (h.trans (hfix y (mt hxy.mpr hx)))
  have ho : Function.Surjective f := by
    intro y
    by_cases hy : y ∈ S
    · obtain ⟨x, hx, h⟩ := hb y hy
      obtain ⟨n, hn, hn'⟩ := ((hp x hx).2.and h).exists
      exact ⟨x, hn.symm.trans hn'⟩
    exact ⟨y, hfix _ hy⟩
  let g := Equiv.ofBijective f ⟨hi, ho⟩
  have hg : moved g ⊆ S := fun x hx ↦ by_contra fun h ↦ hx (hfix x h)
  exact ⟨d.ofPerm g (hc g (hs.mono hg)), hg, fun x hx ↦ (hp x hx).2⟩

end Data

end TopologyByExample.PointwisePerm
