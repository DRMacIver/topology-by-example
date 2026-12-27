/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomologyIso
public import TopologyByExample.Theorems.MayerVietorisComparison
import TopologyByExample.Theorems.AcyclicCoefficients

/-!
# Local criteria for homology equivalences

Every map between acyclic spaces is a homology equivalence with any
constant coefficients. Two open covers give another test by comparison
on their two pieces and on the overlap. The degree-zero argument uses
the presentation by generators and relations at the end of each
Mayer–Vietoris sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.HomologyIso

open Set Function

universe u

variable (R : Type) [CommRing R] {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  (f : C(X, Y))

/-- A map of nonempty path-connected spaces is an isomorphism on H₀. -/
theorem zero [PathConnectedSpace X] [PathConnectedSpace Y] :
    Bijective (singularHomologyMap R f 0) := by
  let a := pathConnectedSingularHomologyZeroEquiv (X := X) R
  let b := pathConnectedSingularHomologyZeroEquiv (X := Y) R
  apply (b.bijective.of_comp_iff' _).mp
  rw [show b ∘ (singularHomologyMap R f 0) = a from funext (singularHomologyZeroAug_naturality R f)]
  exact a.bijective

/-- Any map between integrally acyclic spaces induces isomorphisms in
every degree and for every constant coefficient ring. -/
theorem of_acyclic [hx : AcyclicSpace X] [hy : AcyclicSpace Y] : HomologyIso R f := by
  have := hx.pathConnected
  have := hy.pathConnected
  rintro (_ | n)
  · exact zero R f
  · have := AcyclicSpace.vanish_coefficients R (X := X) (n + 1) (Nat.succ_pos _)
    have := AcyclicSpace.vanish_coefficients R (X := Y) (n + 1) (Nat.succ_pos _)
    exact ⟨fun _ _ _ ↦ Subsingleton.elim _ _, fun _ ↦ ⟨0, Subsingleton.elim _ _⟩⟩

variable {R f} {U V : Set X} {S T : Set Y}

/-- A comparison of two open covers by pairs of sets which induces
isomorphisms on both sets and their intersection induces one on the union. -/
theorem of_cover (a : MapsTo f U S) (b : MapsTo f V T)
    (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = univ)
    (hS : IsOpen S) (hT : IsOpen T) (hd : S ∪ T = univ)
    (ha : HomologyIso R (mvRestriction f a)) (hb : HomologyIso R (mvRestriction f b))
    (hi : HomologyIso R (mvRestriction f (a.inter_inter b))) : HomologyIso R f := by
  rintro (_ | n)
  · constructor
    · rw [injective_iff_map_eq_zero]
      intro z hz
      obtain ⟨v, rfl⟩ := mayerVietoris_surjective_zero R hU hV hc z
      rw [mayerVietorisOut_naturality R f a b] at hz
      obtain ⟨w, hw⟩ := (mayerVietoris_exact_mid R hS hT hd 0 _).mp hz
      obtain ⟨x, rfl⟩ := (hi 0).2 w
      rw [← mayerVietorisIn_naturality R f a b] at hw
      refine (mayerVietoris_exact_mid R hU hV hc 0 _).mpr ⟨x, ?_⟩
      exact Prod.ext ((ha 0).1 (congrArg Prod.fst hw)) ((hb 0).1 (congrArg Prod.snd hw))
    · intro z
      obtain ⟨⟨x, y⟩, hxy⟩ := mayerVietoris_surjective_zero R hS hT hd z
      obtain ⟨u, rfl⟩ := (ha 0).2 x
      obtain ⟨t, rfl⟩ := (hb 0).2 y
      refine ⟨mayerVietorisOut R U V 0 (u, t), ?_⟩
      rw [mayerVietorisOut_naturality R f a b]
      exact hxy
  · exact ⟨mayerVietoris_injective R f a b hU hV hc hS hT hd n
      (ha _).1 (hb _).1 (hi _).1 (hi _).2,
      mayerVietoris_surjective R f a b hU hV hc hS hT hd n
        (ha _).2 (hb _).2 (ha _).1 (hb _).1 (hi _).2⟩

end TopologyByExample.HomologyIso
