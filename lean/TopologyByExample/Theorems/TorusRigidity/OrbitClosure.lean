/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusRigidity.DenseMonoid
public import Mathlib.Topology.CompactOpen

/-!
# A compact family of iterates with dense orbit

The closure of the powers of the homeomorphism evaluates homeomorphically onto the
space at a point with dense orbit. Evaluating those limit maps at other points provides
a continuous operation extending the integer addition law on the orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function Set

namespace TopologyByExample.TorusRigidity

variable {X : Type*} [TopologicalSpace X] [T2Space X]

private theorem family {p : ℤ → C(X, X)} (o : X)
    (ha : ∀ i j x, p (i + j) x = p i (p j x)) (hd : DenseRange fun n ↦ p n o)
    (hc : IsCompact (closure (range p))) :
    ∃ F : C(X, C(X, X)), ∀ n, F (p n o) = p n := by
  let K := closure (range p)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have commute (g : K) (i : ℤ) : g.val (p i o) = p i (g.val o) := by
    have hclosed : IsClosed {u : C(X, X) | u (p i o) = p i (u o)} :=
      isClosed_eq (continuous_eval_const _) ((p i).continuous.comp (continuous_eval_const _))
    have hin : range p ⊆ {u : C(X, X) | u (p i o) = p i (u o)} := by
      rintro _ ⟨j, rfl⟩
      change p j (p i o) = p i (p j o)
      rw [← ha, ← ha, add_comm]
    exact closure_minimal hin hclosed g.property
  let ev : K → X := fun g ↦ g.val o
  have he : Continuous ev := (continuous_eval_const _).comp continuous_subtypeVal
  have hi : Injective ev := by
    intro g k h
    apply Subtype.ext
    apply ContinuousMap.ext
    have h' : (g.val : X → X) = k.val := hd.equalizer g.val.continuous k.val.continuous
      (by funext i; exact (commute g i).trans ((congrArg (p i) h).trans (commute k i).symm))
    exact congrFun h'
  let u (n : ℤ) : K := ⟨p n, subset_closure (mem_range_self n)⟩
  have hs : Surjective ev := by
    intro x
    have hin : range (fun n ↦ p n o) ⊆ range ev := by
      rintro _ ⟨n, rfl⟩
      exact ⟨u n, rfl⟩
    exact closure_minimal hin (isCompact_range he).isClosed (hd x)
  let e := Equiv.toHomeomorphOfIsInducing (Equiv.ofBijective ev ⟨hi, hs⟩)
    (he.isClosedEmbedding hi).isInducing
  refine ⟨⟨fun x ↦ (e.symm x).val, continuous_subtypeVal.comp e.symm.continuous⟩, ?_⟩
  intro n
  exact congrArg Subtype.val (e.symm_apply_apply (u n))

/-- A homeomorphism of a compact Hausdorff space with dense two-sided orbit and relatively
compact iterates in the compact-open topology acts by translation for some compatible
abelian group structure. -/
theorem translation_of_compact_iterates [CompactSpace X] (h : X ≃ₜ X) (o : X)
    (hd : DenseRange fun n : ℤ ↦ (h ^ n) o)
    (hc : IsCompact (closure (range fun n : ℤ ↦ (h ^ n).toContinuousMap))) :
    ∃ _ : CommGroup X, IsTopologicalGroup X ∧ (1 : X) = o ∧ ∀ x, h x = h o * x := by
  let p (n : ℤ) := (h ^ n).toContinuousMap
  have ha (i j : ℤ) (x : X) : p (i + j) x = p i (p j x) := by
    change (h ^ (i + j)) x = (h ^ i) ((h ^ j) x)
    rw [zpow_add, Homeomorph.mul_apply]
  obtain ⟨F, hF⟩ := family o ha hd hc
  let m := fun x y : X ↦ F x y
  have hm : Continuous m.uncurry := continuous_eval.comp (F.continuous.prodMap continuous_id)
  have hu (i j : ℤ) : m (p i o) (p j o) = p (i + j) o := by rw [ha]; simp [m, hF]
  obtain ⟨G, hG, h₁, hm'⟩ := group_of_dense_addition hd m hm hu
  refine ⟨G, hG, ?_, fun x ↦ ?_⟩
  · simpa using h₁
  · have he : F (h o) = h.toContinuousMap := by simpa [p] using hF 1
    rw [hm']
    change h x = F (h o) x
    rw [he]
    rfl

end TopologyByExample.TorusRigidity
