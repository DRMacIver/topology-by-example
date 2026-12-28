/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Rows
public import TopologyByExample.Forcing.MeasuredModel.Slots.Points.Supply
public import TopologyByExample.Forcing.PointKept.Stage
import TopologyByExample.Forcing.MeasuredModel.Slots.Points.Avoiding
import TopologyByExample.Forcing.PointKept.Keeps
import TopologyByExample.Forcing.SuppliedRates.Large

/-!
# Point tests for measured splitting tasks

Use one sequence of lengths from the ground model throughout the iteration.
At stages with a splitting task, the measured splitting poset preserves the point
tests for these lengths. At the other stages we ask for this one property of
the iterand. Both arguments use the same large regular cardinal, and a single
parameter suffices by pairing the two ground parameters.

For the points recording the forbidden digits, the resulting supply of good
submodels keeps the ground family clear of narrow slaloms. This suffices to
validate every splitting task.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel CreatureModel CreatureQSet LaverAlternation PartitionTight
open ProperIteration RandomGuess RandomPoint

variable {M : CTM.{u}} {F : SplittingPoset M} {b : ZFSet.{u}} {hb : b ∈ M.carrier}
  {T : CSIterSpec M (aleph2In M.carrier)} {D : Params M.carrier}

attribute [local irreducible] OneStepR

/-- A single choice of parameters gives the one-step property for all points of each
intermediate model, provided the sequence of lengths belongs to the ground model. -/
theorem exists_mixed_point_steps {k : ℕ → ℕ}
    (hprop : CSIterAllProper M (F.withSplitting hb T))
    (hR : Supplies T (StepsFor k)) (hK : KeepsPoints M D) (hF : F.E = fullDescribed D)
    (hk : Ar (reals M.carrier) fun p : ℕ × ℕ ↦ k p.1 = p.2) :
    ∃ z ∈ M.carrier, ∃ l ∈ M.carrier,
      (∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) G
        (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) hβ) G),
        IsRegularCardinalIn (M.extend _ hG).carrier l) ∧
      ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
        (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert_of_mem _ hγ)) K),
        ∀ y : ℕ → Bool, {i | y i = true} ∈ reals (M.extend _ hG).carrier →
          OneStepR (M.extend _ hG) (PointKept.pointSystem y) (PointKept.rates k)
            ((csIterStageQ M (F.withSplitting hb T) hγ).eval hG)
            (ZFSet.pair z (heredCardLtIn (M.extend _ hG).carrier l)) := by
  obtain ⟨l, hl, -, h1, -, hlarge⟩ := SuppliedRates.exists_large_of_proper F hprop (empty_mem _)
  obtain ⟨z, hz, hstep⟩ := exists_points_step hK hF
  refine ⟨_, TransitiveModel.pair_mem hz lineParam_mem, l, hl, fun β hβ G hG ↦
    (hlarge β hβ G hG).1, fun γ hγ K hG y hy ↦ ?_⟩
  obtain ⟨hreg, hpow⟩ := hlarge γ (ZFSet.mem_insert_of_mem _ hγ) K hG
  have he := iter_aleph1 hprop _ hG
  have h1' : aleph1In (M.extend _ hG).carrier ∈ l := he ▸ h1
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  rcases F.withSplitting_stage hb
    (Φ := fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, IsIterand F N hN Q ∨ StepsFor k N Q)
    (F.E.supplies_spec hb fun _ _ _ _ hd hg _ ↦ .inl (.split hd hg rfl))
    (hR.mono fun _ _ h _ ↦ .inr h) hγ hG hMN with hQ | hQ
  · exact oneStepR_mono (hstep _ hMN he l hl hreg h1' _ hQ (hprop γ hγ K hG)
      (hpow _ hQ) k y (hMN hk) hy) fst_mem
  exact oneStepR_mono (hQ l (hMN hl) hreg h1' y hy) snd_mem

variable {ι r β : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {G : Set ZFSet.{u}}

/-- In a proper iteration with measured splitting tasks, the point tests for the
forbidden digits have good submodels at all stages. -/
theorem suppliedR_of_point_steps (hprop : CSIterAllProper M (F.withSplitting hb T))
    (hR : Supplies T (StepsFor Num.k))
    (hB : Slots.Ground M.carrier ι r U) (hD : IsMeasured M U D) (hF : F.E = fullDescribed D)
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) hβ) G) :
    SuppliedRates.SuppliedR (M.extend _ hG).carrier (Slots.pointSystems M.carrier U)
      (PointKept.rates Num.k) := by
  have ha := arithClosed_reals (V := M.carrier)
  obtain ⟨z, hz, l, hl, hreg, hstep⟩ := exists_mixed_point_steps hprop hR
    (PointKept.keepsPoints hD) hF (by arith ha [Num.primrec_k'])
  refine Slots.suppliedR_points hB hprop hz hl hreg (fun γ hγ K hK δ hδ ↦ ?_) hβ hG
  exact hstep γ hγ K hK _ (subset_genericExtension _ hK.one_mem (hB.digitPoint_mem hδ))

/-- Point tests at the lengths `Num.k` suffice for the validity of the measured
splitting parameters at every stage, including the final model. -/
theorem valid_of_point_steps (hAll : AllPic (F.withSplitting hb T))
    (hR : Supplies T (StepsFor Num.k))
    (hB : Slots.Ground M.carrier ι r U) (hD : IsMeasured M U D) (hF : F.E = fullDescribed D)
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) hβ) G) :
    D.Valid (M.extend _ hG).carrier := by
  have h1 := iter_aleph1 hAll.proper hβ hG
  refine .of_narrow h1 hD.labels (PointKept.narrow_fix hD) ?_
  rw [hD.functions]
  exact Slots.avoiding_of_points hB h1 (suppliedR_of_point_steps hAll.proper hR hB hD hF hβ hG)

end TopologyByExample.Forcing.MeasuredModel
