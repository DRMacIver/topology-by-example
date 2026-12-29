/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Widths.Power
public import TopologyByExample.OpenProblems.Resolved.WideGroups.Criterion
public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Supply
public import TopologyByExample.OpenProblems.TopologicalGroups

/-!
# Countably compactable torsion-free groups under GCH

Each nonzero element of a sequence quotient modulo constants has infinite
order when the original group is torsion-free. The identity family already
supplies the independent choices needed at each stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Widths

open TopologicalGroups WideGroups

variable {G : Type} [AddCommGroup G]

theorem torsion_free [IsAddTorsionFree G] (hCH : 𝔠 = (ℵ₁ : Cardinal.{0}))
    (hκ : 𝔠 ≤ #G) (hG : #G ^ ℵ₀ ≤ #G) :
    ∃ t : TopologicalSpace G, @IsTopologicalAddGroup G t _ ∧ @T2Space G t ∧
      @CountablyCompactSpace G t := by
  refine WideGroups.of_supply hCH hκ ?_ fun p x hx ↦ ?_
  · rwa [mk_arrow, lift_id, lift_id, mk_nat]
  have hm : addOrderOf x = 0 := by
    by_contra hn
    obtain ⟨s, hs, hk⟩ := representative x
    have hs' : s = 0 := funext fun n ↦
      eq_of_nsmul_eq_nsmul_of_addCommute hn (AddCommute.all _ _)
        ((hk n).trans (smul_zero _).symm)
    exact hx (hs.symm.trans (by rw [hs', map_zero]))
  rw [hm]
  refine MixedGroups.supply_of_family (aleph0_lt_continuum.trans_le hκ)
    le_rfl (by decide) (fun x : G ↦ x) (fun _ ↦ zero_smul _ _) ?_
  intro q hq x y he
  exact ((AddCommute.all x y).zsmul_right_inj (by simpa using hq : q ≠ 0)).mp he

/-- TBE-OP-1583. Under GCH a torsion-free abelian group with a pseudocompact
Hausdorff group topology admits a countably compact Hausdorff group topology. -/
theorem op1583_of_gch (h : Cardinals.GCH.{0}) :
    ¬ DikranjanShakhmatovTorsionFreeAbelianPseudocompactNotCC := by
  rintro ⟨G, _, hf, ⟨t, hg, ht, hp⟩, hn⟩
  apply hn
  rcases finite_or_infinite G with hi | hi
  · let : TopologicalSpace G := ⊥
    have : DiscreteTopology G := ⟨rfl⟩
    exact ⟨⊥, inferInstance, inferInstance, inferInstance⟩
  have : IsAddTorsionFree (Additive G) := by
    constructor
    intro n hn x y _ he
    apply sub_eq_zero.mp
    have hz : n • (x - y) = 0 := by rw [smul_sub, he, sub_self]
    exact Additive.toMul.injective (hf (x - y).toMul n (Nat.pos_of_ne_zero hn)
      (congrArg Additive.toMul hz))
  have : T2Space (Additive G) := ht
  have : PseudocompactSpace (Additive G) := hp
  have : Infinite (Additive G) := hi
  have hch := Cardinals.ch_of_gch h
  have hκ : 𝔠 ≤ #(Additive G) := by
    rw [hch, ← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt uncountable
  obtain ⟨u, hu, h₂, hc⟩ := torsion_free hch hκ (power_le h)
  have htop : @IsTopologicalGroup (Multiplicative (Additive G)) u _ := inferInstance
  exact ⟨u, htop, h₂, hc⟩

end TopologyByExample.OpenProblems.Resolved.Widths
