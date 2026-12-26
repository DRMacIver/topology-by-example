/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Secure

/-!
# Protection on the two sides of the isomorphism

A ladder promise in a condition has finite support in the corresponding
submodel. The combined set agrees with that condition there. Thus the
promise remains live under merging, and the uniform omission lemma
protects it against all further additions.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit

namespace Ladder

variable (T : Ladder V) {i j x y a b t u v α β γ δ e f p q z r : ZFSet.{u}}
  {θ K L h : ZFSet.{u}}

/-- All tests from the first condition are satisfied by the combined entries. -/
theorem merged_left (H : Pair T.scheme T.I θ K L h) (hp : p ∈ side T.scheme.system K)
    (ht : t ∈ p) : T.scheme.Test t (both h p) := by
  have hc := (ZFSet.mem_inter.mp hp).2
  have he : T.scheme.Test t p := (T.scheme.system.mem_conds.mp hc).2.2.2 t ht
  rcases he with ⟨hx, i, hi, x, hx', rfl, α, ha, e, he, hs⟩ |
      ⟨u, hu, f, hf, a, hA, rfl, hl, live⟩
  · have hik := (H.point_mem hp ht).1
    exact Or.inl ⟨hx, i, hi, x, hx', rfl, α, ha, e, he,
      fun y hy h ↦ hs y hy ((H.left_eq hp hi hik hy).mp h)⟩
  have hm := H.iso.model₁
  have hk := H.subset hp ht
  have huK := (hm.unpair (hm.unpair (hm.unpair (hm.unpair hk).2).2).1).1
  have hus := fin_subset hm T.labels hu huK
  refine T.scheme.promise_iff.mpr ⟨hu, hf, hA, hl, fun α ha ↦ ?_⟩
  obtain ⟨β, hb, hab, z, hz, hzf, hav⟩ := live α ha
  refine ⟨β, hb, hab, z, hz, hzf, fun y hy hyz ↦ hav y ?_ hyz⟩
  obtain ⟨e, -, rfl⟩ := T.of_rule (hl _ hzf)
  obtain ⟨i, hi, x, hx, rfl, hiu, -⟩ := T.of_ban hyz
  exact (H.left_eq hp hi (hus hiu) hx).mp hy

/-- All tests on both sides are initially satisfied after merging. -/
theorem merged (H : Pair T.scheme T.I θ K L h) (hp : p ∈ side T.scheme.system K)
    (ht : t ∈ both h p) : T.scheme.Test t (both h p) := by
  rcases ZFSet.mem_union.mp ht with ht | ht
  · exact T.merged_left H hp ht
  obtain ⟨g, G, hi⟩ := H.reverse
  have e : both g (apply h p) = both h p := by
    rw [both, both, hi _ (ZFSet.mem_inter.mp hp).1]
    ext x
    rw [ZFSet.mem_union, ZFSet.mem_union, or_comm]
  rw [← e]
  exact T.merged_left G (H.image hp) ht

/-- Each entry in the union of the two conditions can be protected against future additions. -/
theorem protect (H : Pair T.scheme T.I θ K L h) (hp : p ∈ side T.scheme.system K)
    (ht : t ∈ both h p) :
    ∃ z ∈ T.masks (Model.height V K), ∀ b ∈ V, both h p ⊆ b →
      Avoid (both h p) b z → T.scheme.Test t b := by
  have hd := H.iso.model₁.height_mem
  have hv : both h p ∈ V :=
    union_mem (H.iso.model₁.trans (ZFSet.mem_inter.mp hp).1)
      (H.iso.model₂.trans (ZFSet.mem_inter.mp (H.image hp)).1)
  have hm := T.merged H hp ht
  rcases hm with ⟨hx, i, hi, x, hx', rfl, α, ha, hc⟩ |
      ⟨u, hu, f, hf, a, hA, rfl, hl, live⟩
  · have hi' : ({i} : ZFSet.{u}) ∈ T.supports := by
      refine (mem_finSubsetsIn_iff T.labels).mpr ⟨?_, ?_⟩
      · intro j hj
        rwa [ZFSet.mem_singleton.mp hj]
      simp
    refine ⟨_, T.mask hd hi' (empty_mem_finSubsetsIn (trans aleph1In_mem hd)),
      fun b _ _ hav ↦ Or.inl ⟨hx, i, hi, x, hx', rfl, T.covered_add hi ha hd hc ?_⟩⟩
    intro y hy hby
    exact or_iff_not_imp_right.mpr fun h ↦ hav _ hby
      (T.mem_ban.mpr ⟨hi, hy, by simp, .inr h⟩)
  obtain ⟨e, he, hs⟩ := T.secure hd hv
    (T.scheme.promise_iff.mpr ⟨hu, hf, hA, hl, live⟩)
  exact ⟨_, T.mask hd hu he, fun b _ _ hav ↦
    T.scheme.promise_iff.mpr ⟨hu, hf, hA, hl, hs b hav⟩⟩

end Ladder

end TopologyByExample.Forcing.ENS
