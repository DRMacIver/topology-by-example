/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Cyclic

/-!
# Characters of a cyclic group with prescribed generator

Any root of unity of order dividing the cyclic order determines a
character. It has the same annihilating powers as its value on the
chosen generator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

namespace Cyc

variable {m : ℕ} [NeZero m]

theorem generates (g : Cyc m) : ∃ n : ℕ, g = gen m ^ n := by
  refine ⟨g.toAdd.val, ?_⟩
  apply Multiplicative.toAdd.injective
  rw [toAdd_pow]
  change g.toAdd = g.toAdd.val • (1 : ZMod m)
  rw [nsmul_eq_mul, mul_one, ZMod.natCast_zmod_val]

theorem character {z : Circle} (h : z ^ m = 1) :
    ∃ χ : Cyc m →* Circle, χ (gen m) = z := by
  let w : rootsOfUnity m Circle := ⟨toUnits z, by ext; simp [h]⟩
  obtain ⟨d,hd⟩ := (bijective_rootsOfUnityAddChar m).surjective w
  obtain ⟨n,hn⟩ := generates (Multiplicative.ofAdd d)
  refine ⟨phase m ^ n, ?_⟩
  rw [MonoidHom.pow_apply, ← map_pow, ← hn]
  exact congrArg (fun x : rootsOfUnity m Circle ↦ (x.val : Circle)) hd

theorem char_power {z : Circle} {χ : Cyc m →* Circle} (h : χ (gen m) = z)
    {n : ℕ} (hz : z ^ n = 1) : χ ^ n = 1 := by
  refine MonoidHom.ext fun g ↦ ?_
  obtain ⟨k,rfl⟩ := generates g
  rw [MonoidHom.pow_apply,map_pow,h,← pow_mul,mul_comm,pow_mul,hz,one_pow]
  rfl

end Cyc

end TopologyByExample.MaltsevCompact.K
