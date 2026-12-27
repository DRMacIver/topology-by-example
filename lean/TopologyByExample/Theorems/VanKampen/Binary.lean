/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VanKampen.Loops
import Mathlib.Tactic.TypeStar

/-!
# Seifert–van Kampen for the union of two open sets

For path connected open sets with path connected intersection the
fundamental group of the union is the pushout of the homomorphisms
induced by inclusion. Neither of these homomorphisms need be injective.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.VanKampen

variable {X G : Type*} [TopologicalSpace X] [Group G] {U : Bool → Set X} {r : X}

/-- The map from the fundamental group of the intersection to either factor. -/
def overlapMap (U : Bool → Set X) (hr : ∀ i, r ∈ U i) (i : Bool) :
    FundamentalGroup (U false ∩ U true : Set X) ⟨r, hr false, hr true⟩ →*
      FundamentalGroup (U i) ⟨r, hr i⟩ :=
  let h : U false ∩ U true ⊆ U i := by
    cases i
    · exact inter_subset_left
    · exact inter_subset_right
  FundamentalGroup.map ⟨Set.inclusion h, continuous_inclusion h⟩ ⟨r, hr false, hr true⟩

/-- A route to a point of a binary cover can be taken in every piece containing it. -/
theorem binary_routes (hc : U false ∪ U true = univ) (hr : ∀ i, r ∈ U i)
    (hp : ∀ i, IsPathConnected (U i)) (hi : IsPathConnected (U false ∩ U true)) (x : X) :
    ∃ p : Path r x, ∀ i, x ∈ U i → range p ⊆ U i := by
  by_cases hx : x ∈ U false ∩ U true
  · obtain ⟨p, h⟩ := hi.joinedIn _ ⟨hr false, hr true⟩ _ hx
    refine ⟨p, ?_⟩
    rintro (_ | _) _
    · exact range_subset_iff.mpr fun t ↦ (h t).1
    · exact range_subset_iff.mpr fun t ↦ (h t).2
  have hu : x ∈ U false ∪ U true := hc.symm ▸ mem_univ x
  rcases hu with h | h
  · obtain ⟨p, he⟩ := (hp false).joinedIn _ (hr false) _ h
    exact ⟨p, fun i hi ↦ by
      cases i
      · exact range_subset_iff.mpr he
      · exact (hx ⟨h, hi⟩).elim⟩
  obtain ⟨p, he⟩ := (hp true).joinedIn _ (hr true) _ h
  exact ⟨p, fun i hi ↦ by
    cases i
    · exact (hx ⟨hi, h⟩).elim
    · exact range_subset_iff.mpr he⟩

/-- **Seifert–van Kampen, universal property.** A pair of homomorphisms
agreeing after restriction to the intersection has a unique common extension. -/
theorem vanKampen (ho : ∀ i, IsOpen (U i)) (hc : U false ∪ U true = univ)
    (hr : ∀ i, r ∈ U i) (hp : ∀ i, IsPathConnected (U i))
    (hi : IsPathConnected (U false ∩ U true))
    (f : ∀ i, FundamentalGroup (U i) ⟨r, hr i⟩ →* G)
    (ha : (f false).comp (overlapMap U hr false) = (f true).comp (overlapMap U hr true)) :
    ∃! g : FundamentalGroup X r →* G, ∀ i, g.comp (inclusion (hr i)) = f i := by
  have hc' (x : X) : ∃ i, x ∈ U i := by
    have hx : x ∈ U false ∪ U true := hc.symm ▸ mem_univ x
    exact hx.elim (fun h ↦ ⟨false, h⟩) (fun h ↦ ⟨true, h⟩)
  refine glueAlongRoutes ho hc' hr (binary_routes hc hr hp hi) f ?_
  intro i j p h k
  have he (h₀ : range p ⊆ U false) (h₁ : range p ⊆ U true) :
      f false (localLoop p h₀) = f true (localLoop p h₁) :=
    DFunLike.congr_fun ha (localLoop p (subset_inter h₀ h₁))
  cases i <;> cases j
  · rfl
  · exact he h k
  · exact (he k h).symm
  · rfl

/-- **Seifert–van Kampen, pushout formula.** The isomorphism identifies the
homomorphism from either open set with its canonical map to the pushout. -/
theorem pushout (ho : ∀ i, IsOpen (U i)) (hc : U false ∪ U true = univ)
    (hr : ∀ i, r ∈ U i) (hp : ∀ i, IsPathConnected (U i))
    (hi : IsPathConnected (U false ∩ U true)) :
    ∃ e : FundamentalGroup X r ≃* Monoid.PushoutI (overlapMap U hr),
      ∀ i, e.toMonoidHom.comp (inclusion (hr i)) =
        Monoid.PushoutI.of (φ := overlapMap U hr) i := by
  let φ := overlapMap U hr
  let f (i : Bool) := Monoid.PushoutI.of (φ := φ) i
  have ha : (f false).comp (φ false) = (f true).comp (φ true) :=
    MonoidHom.ext fun g ↦ (Monoid.PushoutI.of_apply_eq_base φ false g).trans
      (Monoid.PushoutI.of_apply_eq_base φ true g).symm
  obtain ⟨F, hF, -⟩ := vanKampen ho hc hr hp hi f ha
  refine ⟨AsphericalUnion.pushoutMulEquiv U ho hc hr (binary_routes hc hr hp hi)
    F (fun _ ↦ MulEquiv.refl _) hF ?_, hF⟩
  refine MonoidHom.ext fun g ↦ ?_
  obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective g.toPath
  have hg : FundamentalGroup.fromPath (.mk p) = g := congrArg FundamentalGroup.fromPath hp
  rw [← hg]
  rfl

end TopologyByExample.VanKampen
