/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

/-!
# Pullback of pointwise function spaces along quotient maps

Pullback identifies the function space of a quotient with the closed set of functions
constant on its fibers. A homeomorphism respecting these two closed sets descends to
a homeomorphism between the quotient function spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

variable {X Y K L : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace K] [TopologicalSpace L]

/-- Pull a pointwise continuous real function back along a continuous map. -/
def pull (q : C(X, K)) (f : CpSpace K) : CpSpace X := ⟨f.val ∘ q, f.prop.comp q.continuous⟩

/-- Evaluation at a fixed base point is continuous in the pointwise topology. -/
theorem ceval (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

/-- Pullback is continuous for the pointwise topologies. -/
theorem continuous_pull (q : C(X, K)) : Continuous (pull q) :=
  (continuous_pi (fun x ↦ ceval (q x))).subtype_mk _

/-- A function factors through a quotient if and only if it is constant on every fiber. -/
theorem mem_pull_iff (q : C(X, K)) (hq : IsQuotientMap q) (g : CpSpace X) :
    g ∈ range (pull q) ↔ ∀ a b, q a = q b → g.val a = g.val b := by
  constructor
  · rintro ⟨f, rfl⟩ a b h; exact congrArg f.val h
  · intro h
    let s := surjInv hq.surjective
    have hs : RightInverse s q := rightInverse_surjInv _
    let f := g.val ∘ s
    have he : f ∘ q = g.val := funext fun x ↦ h _ _ (hs (q x))
    exact ⟨⟨f, hq.continuous_iff.mpr (he ▸ g.prop)⟩, Subtype.ext he⟩

/-- Functions factoring through a quotient form a closed subspace. -/
theorem closed_pull (q : C(X, K)) (hq : IsQuotientMap q) : IsClosed (range (pull q)) := by
  have hr : range (pull q) = {g | ∀ a b : X, q a = q b → g.val a = g.val b} :=
    Set.ext (mem_pull_iff q hq)
  rw [hr]
  simp_rw [Set.ofPred_forall]
  exact isClosed_iInter (fun a ↦ isClosed_iInter (fun b ↦ isClosed_iInter
    (fun _ ↦ isClosed_eq (ceval a) (ceval b))))

/-- Identify the quotient function space with the subspace of functions factoring through it. -/
noncomputable def equil (q : C(X, K)) (hq : IsQuotientMap q) :
    CpSpace K ≃ₜ range (pull q) := by
  let s := surjInv hq.surjective
  have hs : RightInverse s q := rightInverse_surjInv _
  let inv (f : range (pull q)) : CpSpace K :=
    ⟨f.val.val ∘ s, hq.continuous_iff.mpr (by
      have he : (f.val.val ∘ s) ∘ q = f.val.val := funext fun x ↦
        (mem_pull_iff q hq f.val).mp f.prop _ _ (hs (q x))
      rw [he]; exact f.val.prop)⟩
  refine ⟨⟨fun f ↦ ⟨_, mem_range_self (f := pull q) f⟩, inv, fun f ↦ ?_, fun f ↦ ?_⟩,
    (continuous_pull q).subtype_mk _,
    (continuous_pi fun y ↦ (ceval (s y)).comp continuous_subtypeVal).subtype_mk _⟩
  · exact Subtype.ext (funext fun y ↦ congrArg f.val (hs y))
  · exact Subtype.ext (Subtype.ext (funext fun x ↦
      (mem_pull_iff q hq f.val).mp f.prop _ _ (hs (q x))))

/-- A homeomorphism carrying one pullback subspace onto the other induces
t-equivalence of the quotients. -/
theorem quotient_t_equivalent (q : C(X, K)) (r : C(Y, L))
    (hq : IsQuotientMap q) (hr : IsQuotientMap r) (e : CpSpace X ≃ₜ CpSpace Y)
    (he : e '' range (pull q) = range (pull r)) : AreTEquivalent K L :=
  ⟨(equil q hq).trans ((e.image _).trans ((Homeomorph.setCongr he).trans (equil r hr).symm))⟩

end TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients
