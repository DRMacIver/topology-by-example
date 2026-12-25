/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Names

/-!
# Descent of names for reals along embeddings

A name for a real descends exactly when each of its coordinate
values does. The totality and disjointness conditions are reflected
along a complete embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v w

namespace Preparation

variable {B : Type u} {C : Type v} {D : Type w}
  [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C] [CompleteBooleanAlgebra D]
  {e : CompleteLatticeHom B C}

theorem mapReal_comp (e : CompleteLatticeHom B C) (f : CompleteLatticeHom C D)
    (x : RealName B) : mapReal (f.comp e) x = mapReal f (mapReal e x) := rfl

theorem mapReal_injective (he : Function.Injective e) : Function.Injective (mapReal e) := by
  intro x y h
  funext n
  apply NatName.ext
  funext k
  exact he (congrArg (fun t : NatName C => t.val k) (congrFun h n))

theorem mem_range_mapReal (he : Function.Injective e) (x : RealName C) :
    x ∈ Set.range (mapReal e) ↔ ∀ n k, (x n).val k ∈ Set.range e := by
  constructor
  · rintro ⟨y, rfl⟩ n k
    exact ⟨(y n).val k, rfl⟩
  intro h
  choose f hf using h
  have ht (n : ℕ) : (⨆ k, f n k) = ⊤ := by
    apply he
    simp only [map_iSup, hf, NatName.total, map_top]
  have hd (n : ℕ) : Pairwise fun i j => Disjoint (f n i) (f n j) := by
    intro i j hij
    apply disjoint_iff.mpr
    apply he
    rw [map_inf, hf, hf, disjoint_iff.mp ((x n).disjoint hij), map_bot]
  refine ⟨fun n => ⟨f n, ht n, hd n⟩, ?_⟩
  funext n
  exact NatName.ext (funext (hf n))

end Preparation

end TopologyByExample.Forcing
