/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Updated for Lean and Mathlib v4.37.0-rc1 by Codex (OpenAI) under the direction of David R. MacIver.
-/
module

public import Mathlib.Algebra.Homology.QuasiIso
public import DifferentialGeometry.Topology.Homology.Excision

@[expose] public section

set_option autoImplicit false
open CategoryTheory CategoryTheory.Limits AlgebraicTopology
noncomputable section
universe u
namespace DifferentialGeometry.Homology
variable (X : TopCat.{u}) (s t : Set X) {k : Type u} [Ring k] (R : ModuleCat.{u} k)

theorem quasiIso_relativeChainMap_of_openCover (hs : IsOpen s) (ht : IsOpen t)
    (hcover : s ∪ t = Set.univ) :
    QuasiIso (relativeChainMap R
      (TopCat.ofHom (⟨Subtype.val, continuous_subtypeVal⟩ : C(s, X)))
      (show Set.MapsTo Subtype.val {x : s | (x : X) ∈ t} t from fun _ hx => hx)) := by
  apply quasiIso_relativeChainMap_of_interior_cover (X := X) (s := s) (t := t) (R := R)
  rwa [hs.interior_eq, ht.interior_eq]

def relativeExcisionIso (hs : IsOpen s) (ht : IsOpen t)
    (hcover : s ∪ t = Set.univ) (n : ℕ) :
    relativeHomology (TopCat.of s) {x : s | (x : X) ∈ t} R n ≅
      relativeHomology X t R n := by
  letI := quasiIso_relativeChainMap_of_openCover X s t R hs ht hcover
  exact isoOfQuasiIsoAt (relativeChainMap R
    (TopCat.ofHom (⟨Subtype.val, continuous_subtypeVal⟩ : C(s, X)))
    (show Set.MapsTo Subtype.val {x : s | (x : X) ∈ t} t from fun _ hx => hx)) n

@[simp]
theorem relativeExcisionIso_hom (hs : IsOpen s) (ht : IsOpen t)
    (hcover : s ∪ t = Set.univ) (n : ℕ) :
    (relativeExcisionIso X s t R hs ht hcover n).hom =
      relativeHomologyMap R
        (TopCat.ofHom (⟨Subtype.val, continuous_subtypeVal⟩ : C(s, X)))
        (show Set.MapsTo Subtype.val {x : s | (x : X) ∈ t} t from fun _ hx => hx) n := rfl

end DifferentialGeometry.Homology
