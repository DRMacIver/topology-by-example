/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.Acyclicity

/-!
# Retracts and asphericity

If `r ∘ s = id` for continuous maps `s : A → X` and `r : X → A`, then `s` induces injections on
all homotopy groups, so a retract of an aspherical space is aspherical. A simply connected
aspherical space is acyclic, so a space with a simply connected retract that is not acyclic is
not aspherical. For finite posets with the upper-set topology, monotone maps are exactly the
continuous maps, so the criterion applies to monotone retractions.

## Main results

* `TopologyByExample.subsingleton_homotopyGroup_of_retraction`
* `TopologyByExample.asphericalSpace_of_retraction`
* `TopologyByExample.not_asphericalSpace_of_retraction`
* `TopologyByExample.FinitePoset.not_asphericalSpace_of_monotone_retraction`

## References

* A. Hatcher, *Algebraic Topology*, §4.1, for homotopy groups and the injectivity induced by
  a retraction (not checked against the source).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

universe u v

variable {A : Type u} {X : Type v} [TopologicalSpace A] [TopologicalSpace X]

/-- A retraction makes the induced map on homotopy groups injective; in particular a retract
of a space with trivial `n`-th homotopy group has trivial `n`-th homotopy group. -/
theorem subsingleton_homotopyGroup_of_retraction (s : C(A, X)) (r : C(X, A))
    (hrs : ∀ a, r (s a) = a) (a : A) (n : ℕ)
    (h : Subsingleton (HomotopyGroup.Pi n X (s a))) : Subsingleton (HomotopyGroup.Pi n A a) := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨p, rfl⟩ := Quotient.exists_rep x
  obtain ⟨q, rfl⟩ := Quotient.exists_rep y
  let p' : GenLoop (Fin n) X (s a) := ⟨s.comp p.val, fun t ht ↦ congrArg s (p.property t ht)⟩
  let q' : GenLoop (Fin n) X (s a) := ⟨s.comp q.val, fun t ht ↦ congrArg s (q.property t ht)⟩
  obtain ⟨H⟩ := Quotient.exact (h.elim (Quotient.mk _ p') (Quotient.mk _ q'))
  apply Quotient.sound
  have hp : r.comp p'.val = p.val := ContinuousMap.ext fun t ↦ hrs (p t)
  have hq : r.comp q'.val = q.val := ContinuousMap.ext fun t ↦ hrs (q t)
  exact ⟨(H.compContinuousMap r).cast hp hq⟩

/-- A retract of an aspherical space is aspherical. -/
theorem asphericalSpace_of_retraction (s : C(A, X)) (r : C(X, A)) (hrs : ∀ a, r (s a) = a)
    [h : AsphericalSpace X] : AsphericalSpace A :=
  ⟨fun a n hn ↦ subsingleton_homotopyGroup_of_retraction s r hrs a n (h.out (s a) n hn)⟩

/-- A retract of a simply connected space is simply connected. -/
theorem simplyConnectedSpace_of_retraction (s : C(A, X)) (r : C(X, A)) (hrs : ∀ a, r (s a) = a)
    [SimplyConnectedSpace X] : SimplyConnectedSpace A := by
  have hsurj : Function.Surjective r := fun a ↦ ⟨s a, hrs a⟩
  have : PathConnectedSpace A := hsurj.pathConnectedSpace r.continuous
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨this, fun a γ ↦ ?_⟩
  have h1 : Subsingleton (HomotopyGroup.Pi 1 A a) :=
    subsingleton_homotopyGroup_of_retraction s r hrs a 1
      (HomotopyGroup.pi1EquivFundamentalGroup (x := s a)).injective.subsingleton
  have := (HomotopyGroup.pi1EquivFundamentalGroup (x := a)).symm.injective.subsingleton
  have he : FundamentalGroup.fromPath (⟦γ⟧ : Path.Homotopic.Quotient a a) =
      FundamentalGroup.fromPath ⟦Path.refl a⟧ := Subsingleton.elim _ _
  exact Quotient.exact (congrArg FundamentalGroup.toPath he)

/-- A space that retracts onto a simply connected space that is not acyclic is not
aspherical. -/
theorem not_asphericalSpace_of_retraction (s : C(A, X)) (r : C(X, A)) (hrs : ∀ a, r (s a) = a)
    [SimplyConnectedSpace A] (hA : ¬ AcyclicSpace A) : ¬ AsphericalSpace X := fun _ ↦
  hA (acyclic_of_simplyConnected_aspherical (asphericalSpace_of_retraction s r hrs))

/-- A simply connected space with a nonzero homology group in positive degree is not
acyclic. -/
theorem not_acyclicSpace_of_singularHomology (n : ℕ) (hn : 1 ≤ n)
    (h : ¬ Subsingleton (SingularHomology ℤ A n)) : ¬ AcyclicSpace A := fun hA ↦
  h (hA.vanish n hn)

namespace FinitePoset

variable {α : Type u} {β : Type v} [Preorder α] [Preorder β] [TopologicalSpace α]
  [TopologicalSpace β] [Topology.IsUpperSet α] [Topology.IsUpperSet β]

/-- A finite poset that retracts by monotone maps onto a simply connected poset that is not
acyclic is not aspherical (both carry the upper-set topology). -/
theorem not_asphericalSpace_of_monotone_retraction (s : β → α) (r : α → β) (hs : Monotone s)
    (hr : Monotone r) (hrs : ∀ b, r (s b) = b) [SimplyConnectedSpace β] (hβ : ¬ AcyclicSpace β) :
    ¬ AsphericalSpace α :=
  not_asphericalSpace_of_retraction (A := β)
    ⟨s, Topology.IsUpperSet.monotone_iff_continuous.mp hs⟩
    ⟨r, Topology.IsUpperSet.monotone_iff_continuous.mp hr⟩ hrs hβ

/-- A monotone retract of an aspherical poset is aspherical. -/
theorem asphericalSpace_of_monotone_retraction (s : β → α) (r : α → β) (hs : Monotone s)
    (hr : Monotone r) (hrs : ∀ b, r (s b) = b) [AsphericalSpace α] : AsphericalSpace β :=
  asphericalSpace_of_retraction
    ⟨s, Topology.IsUpperSet.monotone_iff_continuous.mp hs⟩
    ⟨r, Topology.IsUpperSet.monotone_iff_continuous.mp hr⟩ hrs

end FinitePoset

end TopologyByExample
