import Engelking.Glossary.Ch8
import Engelking.Ch1.S1_5.I1_5_4
import Engelking.Ch8.S8_3.I8_3_10
open Set Topology
namespace Engelking

universe u v

/-- Auxiliary: the bridge `isUniformlyContinuous_iff` of S8_1, for domain and codomain in arbitrary universes. -/
private theorem isUniformlyContinuous_iff_univ {X : Type*} {Y : Type*} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V) {f : X → Y} :
    IsUniformlyContinuous U V f ↔ @UniformContinuous X Y hU.uniformSpace hV.uniformSpace f := by
  rw [@uniformContinuous_def X Y hU.uniformSpace hV.uniformSpace, hU.uniformity_eq, hV.uniformity_eq]
  constructor
  · intro h r hr
    obtain ⟨W, hW, hWr⟩ := (hV.mem_filter_iff).1 hr
    obtain ⟨W', hW', hW'f⟩ := h W hW
    exact Filter.mem_of_superset ((hU.mem_filter_iff).2 ⟨W', hW', subset_rfl⟩)
      fun p hp => hWr (hW'f p.1 p.2 hp)
  · intro h W hW
    obtain ⟨W', hW', hW'f⟩ := (hU.mem_filter_iff).1 (h W ((hV.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩))
    exact ⟨W', hW', fun x x' hx => hW'f hx⟩

/-- Engelking 8.3.11. If `(X, 𝒰)` and `(Y, 𝒱)` are complete uniform spaces, `A` is dense in `X` and `B` is dense
in `Y` (both with respect to the topologies induced by the uniformities), then every uniform isomorphism of the
subspace `(A, 𝒰_A)` onto `(B, 𝒱_B)` extends to a uniform isomorphism of `(X, 𝒰)` onto `(Y, 𝒱)`. -/
theorem exists_uniformIsomorphism_extension_of_dense_complete {X : Type u} {Y : Type v}
    (U : Set (Set (X × X))) (V : Set (Set (Y × Y))) (hU : IsUniformity U) (hV : IsUniformity V)
    (hXc : IsCompleteUniform U) (hYc : IsCompleteUniform V)
    (A : Set X) (B : Set Y) (hA : IsUniformDense U A) (hB : IsUniformDense V B)
    (f : A → B) (hf : IsUniformIsomorphism (subspaceUniformity U A) (subspaceUniformity V B) f) :
    ∃ F : X → Y, IsUniformIsomorphism U V F ∧ ∀ a : A, F a = (f a : Y) := by
  obtain ⟨g, hgl, hgr, hf1, hf2⟩ := hf
  -- Extend `f` and its inverse `g` to uniformly continuous maps of `X` and `Y` (Engelking 8.3.10).
  obtain ⟨F, hFc, hFa⟩ := exists_isUniformlyContinuous_extension_of_isUniformDense U V hU hV hYc A hA
    (fun a => (f a : Y)) (IsUniformlyContinuous.comp hf1 (isUniformlyContinuous_subspaceVal B))
  obtain ⟨G, hGc, hGb⟩ := exists_isUniformlyContinuous_extension_of_isUniformDense V U hV hU hXc B hB
    (fun b => (g b : X)) (IsUniformlyContinuous.comp hf2 (isUniformlyContinuous_subspaceVal A))
  let SX : UniformSpace X := hU.uniformSpace
  let SY : UniformSpace Y := hV.uniformSpace
  have hFcont : Continuous F := ((isUniformlyContinuous_iff_univ hU hV).1 hFc).continuous
  have hGcont : Continuous G := ((isUniformlyContinuous_iff_univ hV hU).1 hGc).continuous
  -- The topologies induced by uniformities are Hausdorff (they are `T₁`, and uniform spaces are regular).
  have hT2X : T2Space X := by
    have : T0Space X := @T1Space.t0Space X _ (topOfUniformity_t1 U hU)
    exact inferInstance
  have hT2Y : T2Space Y := by
    have : T0Space Y := @T1Space.t0Space Y _ (topOfUniformity_t1 V hV)
    exact inferInstance
  have hAd : Dense A := (isUniformDense_iff_dense hU).1 hA
  have hBd : Dense B := (isUniformDense_iff_dense hV).1 hB
  -- `G ∘ F` is the identity on `A`, hence everywhere: the agreement set is closed (Engelking 1.5.4)
  -- and contains the dense set `A`.
  have hGF : ∀ x : X, G (F x) = x := by
    have hcl := Engelking.isClosed_eq_set_of_continuous_of_t2Space (hGcont.comp hFcont) (continuous_id)
    have hsub : A ⊆ {x : X | (G ∘ F) x = id x} := by
      intro x hx
      let a : A := ⟨x, hx⟩
      have h1 : F x = (f a : Y) := hFa a
      have h2 : G (f a : Y) = ((g (f a) : A) : X) := hGb (f a)
      have h3 : g (f a) = a := hgl a
      show G (F x) = x
      calc G (F x) = G (f a : Y) := congrArg G h1
        _ = ((g (f a) : A) : X) := h2
        _ = x := congrArg Subtype.val h3
    have h := closure_minimal hsub hcl
    rw [hAd.closure_eq] at h
    intro x
    exact h (mem_univ x)
  -- `F ∘ G` is the identity on `B`, hence everywhere.
  have hFG : ∀ y : Y, F (G y) = y := by
    have hcl := Engelking.isClosed_eq_set_of_continuous_of_t2Space (hFcont.comp hGcont) (continuous_id)
    have hsub : B ⊆ {y : Y | (F ∘ G) y = id y} := by
      intro y hy
      let b : B := ⟨y, hy⟩
      have h1 : G y = ((g b : A) : X) := hGb b
      have h2 : F ((g b : A) : X) = (f (g b) : Y) := hFa (g b)
      have h3 : f (g b) = b := hgr b
      show F (G y) = y
      calc F (G y) = F ((g b : A) : X) := congrArg F h1
        _ = (f (g b) : Y) := h2
        _ = y := congrArg Subtype.val h3
    have h := closure_minimal hsub hcl
    rw [hBd.closure_eq] at h
    intro y
    exact h (mem_univ y)
  exact ⟨F, ⟨G, hGF, hFG, hFc, hGc⟩, fun a => hFa a⟩

end Engelking
