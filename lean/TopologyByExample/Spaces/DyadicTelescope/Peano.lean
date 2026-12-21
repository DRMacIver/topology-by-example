/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicTelescope.Base
import TopologyByExample.Theorems.HahnMazurkiewicz
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Proper surjections from the closed half-line

We concatenate a sequence of paths by descending along the quotient
from the disjoint union of unit intervals onto the half-line. A height
bound on the paths implies properness. In the dyadic telescope each
path traverses one whole cylinder, with endpoints chosen compatibly
at the seams.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample

namespace Peano

/-- One may prescribe both endpoints of the surjection. -/
theorem onto_path {X : Type*} [TopologicalSpace X] [MetrizableSpace X] [CompactSpace X]
    [LocallyConnectedSpace X] [PathConnectedSpace X] (x y : X) :
    ∃ p : Path x y, Surjective p := by
  obtain ⟨f, hf⟩ := (hahn_mazurkiewicz (X := X)).mpr
    ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance⟩
  obtain ⟨a⟩ := PathConnectedSpace.joined x (f 0)
  obtain ⟨b⟩ := PathConnectedSpace.joined (f 1) y
  let p : Path (f 0) (f 1) := ⟨f, rfl, rfl⟩
  refine ⟨a.trans (p.trans b), fun z ↦ ?_⟩
  change z ∈ range (a.trans (p.trans b))
  rw [Path.trans_range, Path.trans_range]
  exact Or.inr (Or.inl (hf z))

private theorem proper_pieces {X : Type*} [TopologicalSpace X] [T2Space X]
    (g : C(ℕ × I, X)) (h : C(X, ℝ)) (bound : ∀ (n : ℕ) t, (n : ℝ) ≤ h (g (n, t))) :
    IsProperMap g := by
  refine isProperMap_of_comp_of_t2 g.continuous h.continuous ?_
  have hc := h.continuous.comp g.continuous
  refine isProperMap_iff_isCompact_preimage.mpr ⟨hc, fun K hK ↦ ?_⟩
  obtain ⟨r, hr⟩ := hK.bddAbove
  obtain ⟨N, hN⟩ := exists_nat_gt r
  refine ((finite_Iic N).isCompact.prod (isCompact_univ (X := I))).of_isClosed_subset
    (hK.isClosed.preimage hc) ?_
  rintro ⟨n, t⟩ ht
  have hn : (n : ℝ) ≤ N := (bound n t).trans ((hr ht).trans hN.le)
  exact ⟨show n ≤ N by exact_mod_cast hn, mem_univ _⟩

private def addIndex : C(ℕ × I, Ici (0 : ℝ)) where
  toFun z := ⟨(z.1 : ℝ) + z.2.val, add_nonneg (Nat.cast_nonneg _) z.2.property.1⟩
  continuous_toFun := by
    apply continuous_prod_of_discrete_left.mpr
    intro n
    refine Continuous.subtype_mk ?_ _
    exact (continuous_const (y := (n : ℝ))).add
      (continuous_subtypeVal : Continuous (Subtype.val : I → ℝ))

private theorem quotient : IsQuotientMap addIndex := by
  have hp := proper_pieces addIndex ⟨Subtype.val, continuous_subtypeVal⟩
    (fun _ t ↦ le_add_of_nonneg_right t.property.1)
  refine hp.isClosedMap.isQuotientMap addIndex.continuous fun x ↦ ?_
  let t : I := ⟨x.val - ⌊x.val⌋₊, sub_nonneg.mpr (Nat.floor_le x.property),
    by linarith [Nat.lt_floor_add_one x.val]⟩
  refine ⟨(⌊x.val⌋₊, t), Subtype.ext ?_⟩
  change (⌊x.val⌋₊ : ℝ) + (x.val - ⌊x.val⌋₊) = x.val
  abel

private theorem compatible {X : Type*} (g : ℕ × I → X)
    (seam : ∀ n, g (n, 1) = g (n + 1, 0)) : FactorsThrough g addIndex := by
  have next {m n : ℕ} {s t : I} (hmn : m < n)
      (eq : (m : ℝ) + s.val = n + t.val) : g (m, s) = g (n, t) := by
    have le : (m : ℝ) + 1 ≤ n := by exact_mod_cast hmn
    have he : (m : ℝ) + 1 = n := by linarith [s.property.2, t.property.1]
    have hs : s = 1 := Subtype.ext (show s.val = 1 by linarith [s.property.2, t.property.1])
    have ht : t = 0 := Subtype.ext (show t.val = 0 by linarith [s.property.2, t.property.1])
    have hn : m + 1 = n := by exact_mod_cast he
    rw [hs, ht, ← hn, seam]
  rintro ⟨m, s⟩ ⟨n, t⟩ h
  have eq : (m : ℝ) + s.val = n + t.val := congrArg Subtype.val h
  rcases lt_trichotomy m n with h | rfl | h
  · exact next h eq
  · rw [show s = t from Subtype.ext (add_left_cancel eq)]
  · exact (next h eq.symm).symm

/-- Concatenate paths covering a Hausdorff space. A continuous height that is
at least `n` along path `n` guarantees properness. -/
theorem proper_ray {X : Type*} [TopologicalSpace X] [T2Space X]
    (h : C(X, ℝ)) (p : ℕ → C(I, X)) (seam : ∀ n, p n 1 = p (n + 1) 0)
    (cover : ∀ x, ∃ n t, p n t = x) (bound : ∀ (n : ℕ) t, (n : ℝ) ≤ h (p n t)) :
    ∃ f : C(Ici (0 : ℝ), X), IsProperMap f ∧ Surjective f := by
  let g : C(ℕ × I, X) := ⟨fun z ↦ p z.1 z.2,
    continuous_prod_of_discrete_left.mpr fun n ↦ (p n).continuous⟩
  have hf := compatible g seam
  let f := quotient.lift g hf
  have he : f ∘ addIndex = g :=
    funext fun z ↦ DFunLike.congr_fun (quotient.lift_comp g hf) z
  refine ⟨f, isProperMap_of_comp_of_surj addIndex.continuous f.continuous ?_
    quotient.surjective, fun x ↦ ?_⟩
  · rw [he]
    exact proper_pieces g h bound
  · obtain ⟨n, t, rfl⟩ := cover x
    exact ⟨addIndex (n, t), congrFun he (n, t)⟩

end Peano

namespace DyadicTelescope

/-- Traverse each cylinder between compatible points at its ends. -/
theorem proper_ray :
    ∃ f : C(Ici (0 : ℝ), Space), IsProperMap f ∧ Surjective f := by
  have : CWComplexSpace S := CWManifolds.euclSphere_cwComplexSpace 5 (by decide)
  have := CWComplexes.cw_locallyPathConnected (X := S)
  have : PathConnectedSpace S := euclSphere_pathConnected 4
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace
  let a (n : ℕ) := step^[n] (CWManifolds.euclSphereSouthPole 5)
  choose p hp using fun n ↦ Peano.onto_path ((0 : I), a n) ((1 : I), a n)
  let g (n : ℕ) : C(I, Space) := ⟨fun t ↦ pt n (p n t).1 (p n t).2,
    (continuous_pt n).comp (p n).continuous⟩
  refine Peano.proper_ray height g (fun n ↦ ?_) (fun x ↦ ?_) (fun n t ↦ ?_)
  · change pt n (p n 1).1 (p n 1).2 = pt (n + 1) (p (n + 1) 0).1 (p (n + 1) 0).2
    rw [Path.target, Path.source]
    simpa [a, iterate_succ_apply'] using seam n (a n)
  · obtain ⟨⟨n, t, y⟩, rfl⟩ := surjective_proj x
    obtain ⟨u, hu⟩ := hp n (t, y)
    exact ⟨n, u, congrArg (fun z : I × S ↦ pt n z.1 z.2) hu⟩
  · exact le_add_of_nonneg_right (p n t).1.property.1

end DyadicTelescope

end TopologyByExample
