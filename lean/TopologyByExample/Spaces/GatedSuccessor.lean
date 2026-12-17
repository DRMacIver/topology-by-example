/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GatedStage
public import TopologyByExample.Spaces.GatedLocal
public import TopologyByExample.Spaces.GatedTests

/-!
# A monotone extension killing projected convergent sequences

The countable auxiliary block and the test coordinates together admit
a parametrisation by real-indexed interval coordinates. This parametrisation
pulls back every nonempty open set to a set with nonempty interior.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.Gated

private theorem block_size : #(ℕ ⊕ ℝ) ≤ #ℝ := by
  simp only [mk_sum, lift_id, mk_real, mk_nat]
  exact (add_le_add aleph0_le_continuum le_rfl).trans_eq continuum_add_self

private theorem separate (X : Stage) (T : Tests X ℝ) :
    ∃ g : ℝ → C(T.space, I), Function.Injective (fun p ↦ fun i ↦ g i p) := by
  have h : #(ℝ ⊕ (ℕ ⊕ ℝ)) ≤ #ℝ := by
    rw [mk_sum, lift_id, lift_id]
    exact (add_le_add le_rfl block_size).trans_eq (by rw [mk_real, continuum_add_self])
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp h
  let f : (ℝ ⊕ (ℕ ⊕ ℝ)) → C(T.space, I)
    | .inl i => (X.sep i).comp T.prev
    | .inr (.inl i) => ⟨fun x ↦ x.val.1.2 i, by fun_prop⟩
    | .inr (.inr i) => ⟨fun x ↦ x.val.2 i, by fun_prop⟩
  refine ⟨fun i ↦ f (Function.invFun e i), ?_⟩
  intro x y he
  have eq (i) : f i x = f i y := by
    simpa only [Function.leftInverse_invFun e.injective i] using congrFun he (e i)
  exact Subtype.ext (Prod.ext (Prod.ext (X.inj (funext fun i ↦ eq (.inl i)))
    (funext fun i ↦ eq (.inr (.inl i)))) (funext fun i ↦ eq (.inr (.inr i))))

private theorem params (X : Stage) (T : Tests X ℝ) :
    ∃ lift : X × (ℝ → I) → T.space, (∀ p, T.prev (lift p) = p.1) ∧
      ∀ U : Set T.space, IsOpen U → U.Nonempty → (interior (lift ⁻¹' U)).Nonempty := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp block_size
  let f (p : X × (ℝ → I)) : (X × (ℕ → I)) × (ℝ → I) :=
    ((p.1, fun i ↦ p.2 (e (.inl i))), fun j ↦ p.2 (e (.inr j)))
  have hc : Continuous f := by unfold f; fun_prop
  have hs : Function.Surjective f := by
    rintro ⟨⟨x, s⟩, z⟩
    let g := Sum.elim s z
    refine ⟨(x, g ∘ Function.invFun e), ?_⟩
    simp [f, g, Function.leftInverse_invFun e.injective _]
  refine ⟨T.raw ∘ f, fun _ ↦ rfl, fun U ho hu ↦ ?_⟩
  obtain ⟨q, hq⟩ := T.raw_dense U ho hu
  obtain ⟨p, rfl⟩ := hs q
  exact ⟨p, mem_interior_iff_mem_nhds.mpr
    (hc.continuousAt.preimage_mem_nhds (mem_interior_iff_mem_nhds.mp hq))⟩

/-- Each stage admits a monotone extension in which every convergent sequence
projects to an eventually constant one. Sequences projecting injectively have
a subsequence supporting continuous binary interpolation. -/
theorem nextStage (X : Stage) : ∃ (Y : Stage) (b : Step X Y), Nonempty (Param b) := by
  have hs : Small X := ⟨X.sep, fun _ _ he ↦ X.inj (funext he)⟩
  obtain ⟨T, ht, hcol⟩ := makeTestsStrong hs
  obtain ⟨g, hg⟩ := separate X T
  let Y : Stage := { carrier := T.space, sep := g, inj := hg }
  let b : Step X Y := ⟨T.prev, T.prev_onto, T.prev_mono, ht, hcol,
    fun S hS ↦ @Tests.locallyConnectedSpace_preimage _ _ _ T _ _ S hS⟩
  obtain ⟨f, hp, hd⟩ := params X T
  exact ⟨Y, b, ⟨⟨f, hp, hd⟩⟩⟩

end TopologyByExample.Gated
