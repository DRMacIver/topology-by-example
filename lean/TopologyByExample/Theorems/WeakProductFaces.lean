/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductLimits
public import Mathlib.Topology.Separation.Regular

/-!
# Separation in the test spaces

Limits of records coming from opposite channels could only agree
with no hits. Over this section the two original sets stay disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable {L : Type} (M : ∀ i, Markers (b i) L)
variable {A B : Set (Space b)} {Q : Set I}

theorem unused (c : Bool) {v : Test X L Q} (h : v ∈ closure (test M Q c '' A))
    (p : Tags I L) (hp : p.1 ≠ c) : v.2.val p = false := by
  have hc : IsClosed {z : Test X L Q | z.2.val p = false} :=
    isClosed_eq ((continuous_coord (b := fun _ ↦ false) p).comp continuous_snd) continuous_const
  refine closure_minimal ?_ hc h
  rintro _ ⟨x, -, rfl⟩
  exact Bool.eq_false_iff.mpr fun he ↦ hp ((record_true M Q c x p).mp he).1

theorem disjoint_tests (hq : Q.Finite) (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) :
    Disjoint (closure (test M Q false '' A)) (closure (test M Q true '' B)) := by
  refine disjoint_left.mpr ?_
  intro v hv hw
  have he (p : Tags I L) : v.2.val p = false := by
    by_cases hp : p.1 = false
    · exact unused M true hw p (by simp [hp])
    exact unused M false hv p hp
  exact disjoint_left.mp hd (lift_mem M false hq ha hv he) (lift_mem M true hq hb hw he)

/-- Normality of the products of finite subproducts with a binary weak product. -/
def GoodTests (X : I → Type) [∀ i, TopologicalSpace (X i)] (L : Type) : Prop :=
  ∀ Q : Set I, Q.Finite → NormalSpace (Test X L Q)

theorem separate_tests (h : GoodTests X L) (hq : Q.Finite) (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) :
    ∃ U V : Set (Test X L Q),
      (∀ x ∈ A, U ∈ 𝓝 (test M Q false x)) ∧ (∀ y ∈ B, V ∈ 𝓝 (test M Q true y)) ∧
        Disjoint U V := by
  have := h Q hq
  obtain ⟨U, V, hu, hv, hl, hr, he⟩ := normal_separation isClosed_closure isClosed_closure
    (disjoint_tests M hq ha hb hd)
  exact ⟨U, V, fun x hx ↦ hu.mem_nhds (hl (subset_closure (mem_image_of_mem _ hx))),
    fun y hy ↦ hv.mem_nhds (hr (subset_closure (mem_image_of_mem _ hy))), he⟩

end TopologyByExample.WeakProduct
