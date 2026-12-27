/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchSample

/-!
# Fixed label pairs in an uncountable set

An uncountable collection of off-diagonal pairs admits a large
subfamily with fixed labels. If they agree, freeze a differing
bit so all limiting pairs still represent different points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.System

open Set Filter Topology TopologicalSpace Function

variable {Y : Type} [TopologicalSpace Y] (M : System Y)

/-- Read the two codes with the given labels. -/
def liftPair (y : Bool → Y) (a : Pair) : M.Space × M.Space :=
  (M.point (a false, y false), M.point (a true, y true))

theorem lift_inj (y : Bool → Y) : Injective (M.liftPair y) := by
  intro a b h
  have he := Prod.mk.inj h
  funext i
  cases i
  · exact congrArg Prod.fst (M.point.injective he.1)
  · exact congrArg Prod.fst (M.point.injective he.2)

theorem lift_surj (z : M.Space × M.Space) : ∃ y a, M.liftPair y a = z :=
  ⟨(fun b ↦ if b then M.label z.2 else M.label z.1),
    (fun b ↦ if b then M.code z.2 else M.code z.1), rfl⟩

theorem fixed_labels [Countable Y] {H : Set (M.Space × M.Space)} (hh : ¬H.Countable) :
    ∃ y, ¬(M.liftPair y ⁻¹' H).Countable := by
  by_contra! he
  refine hh ((countable_iUnion fun y ↦ (he y).image (M.liftPair y)).mono ?_)
  intro z hz
  obtain ⟨y, a, rfl⟩ := M.lift_surj z
  exact mem_iUnion.mpr ⟨y, a, hz, rfl⟩

variable {M}

theorem distinct_labels {H : Set (M.Space × M.Space)}
    (hh : ¬(H \ diagonal M.Space).Countable) [Countable Y] :
    ∃ (y : Bool → Y) (S : Set Pair), ¬S.Countable ∧ S ⊆ M.liftPair y ⁻¹' H ∧
      ∀ a ∈ closure S, (a false, y false) ≠ (a true, y true) := by
  obtain ⟨y, hy⟩ := M.fixed_labels hh
  let B := M.liftPair y ⁻¹' (H \ diagonal M.Space)
  by_cases he : y false = y true
  · have hn (a : Pair) (ha : a ∈ B) : ∃ i, a false i ≠ a true i := by
      apply Function.ne_iff.mp
      intro h
      exact ha.2 (congrArg M.point (Prod.ext h he))
    obtain ⟨i, hi⟩ := thin hy hn
    refine ⟨y, {a ∈ B | a false i ≠ a true i}, hi, fun _ h ↦ h.1.1, ?_⟩
    have ho : IsClosed {a : Pair | a false i ≠ a true i} := by
      have hc (b : Bool) : Continuous fun a : Pair ↦ a b i :=
        (continuous_apply _).comp (continuous_apply _)
      exact (isClosed_discrete {x : Bool × Bool | x.1 ≠ x.2}).preimage
        ((hc false).prodMk (hc true))
    intro a ha hd
    have hs : {z ∈ B | z false i ≠ z true i} ⊆ {z | z false i ≠ z true i} := fun _ h ↦ h.2
    exact closure_minimal hs ho ha (congrFun (Prod.mk.inj hd).1 i)
  exact ⟨y, B, hy, fun _ h ↦ h.1, fun _ _ e ↦ he (Prod.mk.inj e).2⟩

end TopologyByExample.FibrePatches.System
