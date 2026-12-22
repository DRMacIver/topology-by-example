/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitFrameModels
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions

/-!
# Doubling one closed point of a rigid quotient

Choose a closed point which is a member of every pair of distinct
closed points that have a common generisation. Doubling just this
point removes the obstruction to collectionwise Hausdorffness and
gives a point with trivial stabilizer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres

universe u

/-- An exceptional doubleton above a closed point controls the action,
the closed discrete sets and the survival of cut points. -/
theorem exceptional {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    [RigidSpace X] (b : X) {C : Prop} (hf : 4 ≤ #X)
    (ha : ∃ a : X, IsOpen ({a} : Set X) ∧ ¬ IsClosed ({a} : Set X))
    (hb : IsClosed ({b} : Set X))
    (hc : ∃ x c : X, x ⤳ b ∧ x ⤳ c ∧ IsClosed ({c} : Set X) ∧ c ≠ b)
    (hj : ∀ x y z : X, x ⤳ y → x ⤳ z → IsClosed ({y} : Set X) → y ≠ b →
      IsClosed ({z} : Set X) → z ≠ b → y = z)
    (hk : (PreconnectedSpace X ∧ ∃ x : X, ¬ IsPreconnected ({x}ᶜ : Set X) ∧ x ≠ b) ↔ C) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y),
      Outcome X Y 2 True True True False False C True True := by
  obtain ⟨Y, t, p, m, q, hs, hr, hm⟩ := with_marks (fun x ↦ x ≠ b)
    (show (1 : Cardinal.{u}) < 2 from one_lt_two)
  have hn : m b ≠ 1 := fun h ↦ (hs b).mp h rfl
  have ht : ¬ T0Space Y := fun h ↦ hn (q.t0_iff.mp h b)
  obtain ⟨-, hfin, he⟩ := size q hm ⟨b, hr b hn⟩
  obtain ⟨a, ho, ha⟩ := ha
  obtain ⟨x, c, hx, hy, hc, hn'⟩ := hc
  have hu := (hs a).mpr (fun e ↦ ha (e.symm ▸ hb))
  have hv := (hs c).mpr hn'
  refine ⟨Y, t, ⟨q.quotientHomeomorph⟩, ht, hf.trans (mk_le_of_surjective q.surjective),
    hfin, he, iff_true_intro (q.endpoints.1.mpr ⟨a, ho, hu⟩),
    iff_true_intro (q.endpoints.2.mpr ⟨c, hc, hv⟩), ?_, iff_false_intro (not_dSpace q hb hn),
    ?_, ?_, ?_, iff_true_intro (fixed_rigid q hv inferInstance), ?_,
    paths q ho ha (fun _ ↦ hu) (fun _ _ _ ↦ trivial) (hm _) hr⟩
  · have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
    simpa only [q.collectionwiseHausdorff_iff, hs, iff_true] using hj
  · exact iff_false_intro ((q.trivial_stabilizer_iff ht).mpr
      ⟨fun d _ ↦ RigidSpace.out d, b, hr b hn, fun z k ↦ (hs z).mpr k⟩)
  · simpa only [q.cut_iff, hs] using hk
  · apply iff_true_intro
    rw [q.abelian_iff]
    constructor
    · intro e d _ _
      rw [RigidSpace.out e, RigidSpace.out d]
    exact fun z h ↦ ⟨hr z h, fun d _ ↦ by rw [RigidSpace.out d]; rfl⟩
  exact iff_of_false (not_pseudo q hy hx hc hb hn'.symm (hv.trans_le one_le_aleph0))
    (fun h ↦ h.2 trivial)

end TopologyByExample.MarkedFibres
