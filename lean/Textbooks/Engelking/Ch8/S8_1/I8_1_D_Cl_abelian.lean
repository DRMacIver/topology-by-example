import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- In a commutative group the left and right translates `xH` and `Hx` coincide. -/
private theorem leftCoverOf_eq_rightCoverOf_of_commGroup {G : Type u} [CommGroup G] (H : Set G) :
    leftCoverOf H = rightCoverOf H := by
  unfold leftCoverOf rightCoverOf
  funext x
  have h : (fun h : G => x * h) = (fun h : G => h * x) := funext fun h => mul_comm x h
  rw [h]

/-- In a commutative group `xHy = H(xy)`, i.e. the double cover at `(a, b)` is the right cover at `ab`. -/
private theorem doubleCoverOf_eq_rightCoverOf_of_commGroup {G : Type u} [CommGroup G] (H : Set G)
    (p : G × G) : doubleCoverOf H p = rightCoverOf H (p.1 * p.2) := by
  unfold doubleCoverOf rightCoverOf
  have h : (fun h : G => p.1 * h * p.2) = (fun h : G => h * (p.1 * p.2)) := by
    funext h
    ac_rfl
  rw [h]

/-- Engelking 8.1.D.Cl-abelian. In a topological Abelian group `G` with a base `B` at the identity,
the collections `𝒞_l`, `𝒞_r` and `𝒞` of covers coincide: `𝒞_l = 𝒞_r`. -/
theorem collectionCl_eq_collectionCr {G : Type u} [CommGroup G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (B : Set (Set G))
    (hB : Engelking.IsBaseAt (1 : G) B) :
    collectionCl B = collectionCr B := by
  -- The hypotheses are not needed: commutativity alone identifies the covers.
  have _ := hG
  have _ := hB
  ext 𝒜
  simp only [collectionCl, collectionCr, leftCoverOf_eq_rightCoverOf_of_commGroup, Set.mem_ofPred_eq]

/-- Engelking 8.1.D.Cl-abelian. In a topological Abelian group `G` with a base `B` at the identity,
the collections `𝒞_r` and `𝒞` of covers coincide: `𝒞_r = 𝒞`. -/
theorem collectionCr_eq_collectionC {G : Type u} [CommGroup G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (B : Set (Set G))
    (hB : Engelking.IsBaseAt (1 : G) B) :
    collectionCr B = collectionC B := by
  -- The hypotheses are not needed: commutativity alone identifies the covers.
  have _ := hG
  have _ := hB
  ext 𝒜
  simp only [collectionCr, collectionC, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨hc, H, hH, href⟩
    refine ⟨hc, H, hH, fun p => ?_⟩
    rw [doubleCoverOf_eq_rightCoverOf_of_commGroup]
    exact href _
  · rintro ⟨hc, H, hH, href⟩
    refine ⟨hc, H, hH, fun x => ?_⟩
    have hx := href (x, 1)
    rw [doubleCoverOf_eq_rightCoverOf_of_commGroup] at hx
    simpa using hx

/-- Engelking 8.1.D.Cl-abelian. In a topological Abelian group `G` with a base `B` at the identity,
the collections `𝒞_l` and `𝒞_r` generate the same uniformity (via `uniformityOfCovers`). -/
theorem uniformityOfCovers_collectionCl_eq_collectionCr {G : Type u} [CommGroup G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (B : Set (Set G))
    (hB : Engelking.IsBaseAt (1 : G) B) :
    uniformityOfCovers (collectionCl B) = uniformityOfCovers (collectionCr B) := by
  rw [collectionCl_eq_collectionCr hG B hB]

/-- Engelking 8.1.D.Cl-abelian. In a topological Abelian group `G` with a base `B` at the identity,
the collections `𝒞_r` and `𝒞` generate the same uniformity (via `uniformityOfCovers`). -/
theorem uniformityOfCovers_collectionCr_eq_collectionC {G : Type u} [CommGroup G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (B : Set (Set G))
    (hB : Engelking.IsBaseAt (1 : G) B) :
    uniformityOfCovers (collectionCr B) = uniformityOfCovers (collectionC B) := by
  rw [collectionCr_eq_collectionC hG B hB]

end Engelking
