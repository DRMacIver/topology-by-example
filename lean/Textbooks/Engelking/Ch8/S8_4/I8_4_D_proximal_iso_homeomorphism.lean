import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.proximal-iso-homeomorphism. Let `δ` and `δ'` be proximities on `X` and `Y`, inducing the
topologies `proxTopology hδ` and `proxTopology hδ'`. A proximal isomorphism `f : X → Y` is a homeomorphism
between these two induced topological spaces. -/
theorem isHomeomorphism_of_isProximalIsomorphism {X Y : Type u}
    {δ : Set X → Set X → Prop} {δ' : Set Y → Set Y → Prop}
    (hδ : IsProximity δ) (hδ' : IsProximity δ')
    {f : X → Y} (hf : IsProximalIsomorphism δ δ' f) :
    @IsHomeomorphism X Y (proxTopology hδ) (proxTopology hδ') f := by
  obtain ⟨hbij, hpc, hinv⟩ := hf
  -- The inverse of a bijection, viewed as an equivalence.
  let e : X ≃ Y := Equiv.ofBijective f hbij
  let g : Y → X := e.symm
  -- The inverse is proximally continuous, because its images are the preimages under `f`.
  have hgpc : IsProximallyContinuous δ' δ g := by
    intro A' B' h
    have himg : ∀ C : Set Y, g '' C = f ⁻¹' C := fun C =>
      congrFun (Set.image_eq_preimage_of_inverse (f := g) (g := f) (fun y => e.apply_symm_apply y)
        (fun x => e.symm_apply_apply x)) C
    rw [himg, himg]
    exact hinv A' B' h
  refine ⟨?_, hbij, g, fun x => e.symm_apply_apply x, ?_⟩
  · exact IsProximallyContinuous.continuous hδ hδ' hpc
  · exact IsProximallyContinuous.continuous hδ' hδ hgpc

end Engelking
